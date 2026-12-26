// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// RIT and XIT over Kenwood CAT, written from the `IF` layouts the TS-590 and K3 references give
// and Hamlib's Kenwood backends rather than a capture. The hazards: the clarifiers ride in a packet
// whose fields shift between generations, so read from the wrong place they are plausible and
// wrong; the TS-x90s and the Elecraft line set the one offset with different commands; and a
// radio that has none must not be offered controls that do nothing.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_cat_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';

class _FakeSink implements EquipmentSink, RitXitSink {
  final sent = <String>[];
  final ritXits = <RitXit?>[];

  @override
  void send(List<int> bytes) => sent.add(ascii.decode(bytes));
  @override
  void reportRitXit(RitXit? ritXit) => ritXits.add(ritXit);

  @override
  void reportDiagnostic(String? note) {}
  @override
  void report(VfoReading reading) {}
  @override
  void reportPower(num watts) {}
  @override
  void reportTransmitting(bool transmitting) {}
  @override
  void reportMeter(RadioMeter meter, num value) {}
  @override
  void reportKeyerSpeed(int wpm) {}
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}
  @override
  void reportProblem(String? message) {}
  @override
  void reportChannels(List<EquipmentChannel> channels) {}
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() {}
}

/// A TS-590 or K3 `IF`, mode at 27: the offset, RIT's and XIT's switches, then P6, the memory
/// channel and the transmit flag ahead of CW.
String _info({String offset = '+0000', bool rit = false, bool xit = false}) => 'IF00014025000     $offset${rit ? 1 : 0}${xit ? 1 : 0}000003000000 ;';

/// A K4 status packet in its K31 layout — see k4_codec.dart.
String _k4Info({String offset = '+0000', bool rit = false, bool xit = false}) => 'IF00014025000     $offset${rit ? 1 : 0}${xit ? 1 : 0} 0003000001 ;';

void main() {
  late _FakeSink sink;
  setUp(() => sink = _FakeSink());

  void receive(KenwoodSession session, String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));

  group('the codec', () {
    test('reads the clarifiers counting back from the mode', () {
      expect(parseKenwoodInfoRitXitBeforeMode(_info(offset: '-0150', rit: true).substring(2, 38), 27), (rit: true, xit: false, offsetHz: -150));
      // One place off, the switches would be read out of the offset's digits.
      expect(parseKenwoodInfoRitXitBeforeMode(_info().substring(2, 38), 26), isNull);
      expect(parseKenwoodInfoRitXitBeforeMode('00014025000', 27), isNull, reason: 'too short');
    });

    test('steps in the width each radio takes, and nothing for zero', () {
      expect(buildKenwoodStepRitXitCommand(150), 'RU00150;');
      expect(buildKenwoodStepRitXitCommand(-150, fourDigits: true), 'RD0150;');
      expect(buildKenwoodStepRitXitCommand(0), isNull);
      expect(buildElecraftSetRitXitOffsetCommand(-20), 'RO-0020;');
    });
  });

  group('a Kenwood', () {
    late KenwoodSession session;
    setUp(() => session = KenwoodSession(sink, declaredModeOffset: 27, config: {KenwoodDriver.monitorDialectKey: 'ts590sg'}));

    test('reads RIT, XIT and their one offset from every IF, and says only a change', () {
      receive(session, _info());
      receive(session, _info());
      receive(session, _info(offset: '+0150', rit: true));
      expect(sink.ritXits, [const RitXit(shared: true), const RitXit(rit: true, ritHz: 150, xitHz: 150, shared: true)]);
    });

    test('sets the offset by clearing and stepping, and switches only what differs', () {
      receive(session, _info(offset: '+0100', rit: true));
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, xit: true, ritHz: -250, xitHz: -250, shared: true));
      expect(sink.sent, ['RC;', 'RD00250;', 'XT1;']);
      expect(sink.ritXits.last, const RitXit(rit: true, xit: true, ritHz: -250, xitHz: -250, shared: true));
      // An IF asked for before the set answers after it, with the clarifiers as they were: it
      // must not snap the controls back.
      receive(session, _info(offset: '+0100', rit: true));
      expect(sink.ritXits.last, const RitXit(rit: true, xit: true, ritHz: -250, xitHz: -250, shared: true));
      // The next one is the radio's word: a refused set comes back as it was.
      receive(session, _info(offset: '+0100', rit: true));
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 100, xitHz: 100, shared: true));
    });

    test('clears to zero with RC alone, and sends nothing when nothing differs', () {
      receive(session, _info(offset: '+0100', rit: true));
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, shared: true));
      expect(sink.sent, ['RC;']);
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, shared: true));
      expect(sink.sent, isEmpty);
    });

    // A `?;` names no command, and the poll's other reads draw them too; a read-back that differs
    // is also the operator turning the knob. Either alone would tell the operator of a refusal
    // that never happened; neither said, a refused set snaps back as if the key did nothing.
    test('a set is refused when a ?; comes after it and the read-back disagrees, and only then', () {
      receive(session, _info(offset: '+0100', rit: true));
      var refusals = 0;
      void set() => session.setRitXit(const RitXit(rit: true, xit: true, ritHz: 100, xitHz: 100, shared: true), refused: () => refusals++);

      set();
      receive(session, '?;');
      receive(session, _info(offset: '+0100', rit: true));
      receive(session, _info(offset: '+0100', rit: true, xit: true));
      expect(refusals, 0, reason: 'a ?; with a read-back that agrees was some other read refused');

      receive(session, _info(offset: '+0100', rit: true));
      set();
      receive(session, _info(offset: '+0100', rit: true));
      receive(session, _info(offset: '+0100', rit: true));
      expect(refusals, 0, reason: 'a read-back that disagrees with no ?; is the knob turned');

      set();
      receive(session, '?;');
      receive(session, _info(offset: '+0100', rit: true));
      receive(session, _info(offset: '+0100', rit: true));
      expect(refusals, 1);
      receive(session, _info(offset: '+0100', rit: true));
      expect(refusals, 1, reason: 'said once');
    });

    test('sets nothing before the radio has said its clarifiers', () {
      session.setRitXit(const RitXit(rit: true, shared: true));
      expect(sink.sent.where((c) => c.startsWith('R')), isEmpty);
    });
  });

  test('a TS-890 steps in four digits', () {
    final session = KenwoodSession(sink, declaredModeOffset: 27, config: {KenwoodDriver.monitorDialectKey: 'ts890'});
    receive(session, _info());
    sink.sent.clear();
    session.setRitXit(const RitXit(ritHz: 300, xitHz: 300, shared: true));
    expect(sink.sent, ['RC;', 'RU0300;']);
  });

  test('a K3 sets the offset outright with RO', () {
    final session = KenwoodSession(sink, declaredModeOffset: 27, k3: true);
    receive(session, _info(xit: true));
    sink.sent.clear();
    session.setRitXit(const RitXit(xit: true, ritHz: 40, xitHz: 40, shared: true));
    expect(sink.sent, ['RO+0040;']);
  });

  test('a K4 on its own link reads its K31 IF and sets with RO', () {
    final session = KenwoodSession(sink, isK4: true);
    receive(session, _k4Info(offset: '-0020', xit: true));
    expect(sink.ritXits.last, const RitXit(xit: true, ritHz: -20, xitHz: -20, shared: true));
    sink.sent.clear();
    session.setRitXit(const RitXit(rit: true, xit: true, ritHz: -20, xitHz: -20, shared: true));
    expect(sink.sent, ['RT1;']);
  });

  // The generic Elecraft entry may be a K2: its RU and RD step by the radio's own increment and it
  // has no RO, so an offset sent either way lands somewhere other than shown.
  test('the generic Elecraft entry is offered none; a KX3 picked by name is', () {
    final generic = KenwoodSession(sink, declaredModeOffset: 27, passbandDialect: KenwoodPassbandDialect.elecraft);
    receive(generic, _info(rit: true));
    expect(sink.ritXits, isEmpty);
    final kx3 = KenwoodSession(
      sink,
      declaredModeOffset: 27,
      passbandDialect: KenwoodPassbandDialect.elecraft,
      config: {KenwoodDriver.monitorDialectKey: 'elecraft'},
    );
    receive(kx3, _info(rit: true));
    expect(sink.ritXits, isNotEmpty);
  });

  test('a TX-500 is offered none: its LAB599 CAT reference has no RIT or XIT', () {
    final session = KenwoodSession(sink, declaredModeOffset: 27, modeDialect: KenwoodModeDialect.lab599);
    receive(session, _info(rit: true));
    expect(sink.ritXits, isEmpty);
  });
}
