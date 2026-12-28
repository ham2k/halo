// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Elecraft's KPA500 and KPA1500 amplifiers: their command set, the session's
// polling, keys and power, and both through CatService.
//
// What is asserted about the wire comes from Elecraft's KPA500 Programmer's
// Reference rev A2 and the KPA1500 Programming Reference revised 5/5/2024 for
// firmware 03.02, and their examples are the fixtures. No amplifier has been
// on the bench, so none of it is a capture.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_amplifier.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/elecraft_amp_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/elecraft_amp_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/serial_transport_config.dart' show serialDtrHighConfigKey;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_secure_storage.dart';

Uint8List _bytes(String text) => Uint8List.fromList(ascii.encode(text));

class _FakeSink implements EquipmentSink, AmplifierSink {
  final sent = <String>[];
  final statuses = <AmplifierStatus>[];
  var offs = 0;
  final diagnostics = <String?>[];
  var alive = 0;

  @override
  void send(List<int> bytes) => sent.add(ascii.decode(bytes));
  @override
  void reportAmplifier(AmplifierStatus? status) => status == null ? offs++ : statuses.add(status);
  @override
  void reportAlive() => alive++;
  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);

  @override
  void report(VfoReading reading) => fail('an amplifier has no VFO');
  @override
  void reportPower(num watts) => fail('an amplifier reports its output in its status');
  @override
  void reportTransmitting(bool transmitting) => fail('an amplifier is not the radio the app keys');
  @override
  void reportMeter(RadioMeter meter, num value) => fail('an amplifier has no radio meters');
  @override
  void reportKeyerSpeed(int wpm) => fail('an amplifier has no keyer');
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}
  @override
  void reportProblem(String? message) {}
  @override
  void reportChannels(List<EquipmentChannel> channels) => fail('an amplifier has no channels');
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) => fail('an amplifier is not a switch');
}

/// What a KPA1500 in operate on 20 m, ANT 2 through its tuner, receiving, answers to each GET.
const _kpa1500Answers = {
  '^ON;': '^ON1;',
  '^OS;': '^OS1;',
  '^BN;': '^BN05;',
  '^AN;': '^AN2;',
  '^AI;': '^AI1;',
  '^WS;': '^WS0000 000;',
  '^TM;': '^TM031;',
  // The reference's own example: 51.3 V at 61 A.
  '^VI;': '^VI513 061;',
  '^FL;': '^FL00;',
};

/// Answers every GET [sink] has been sent and not answered yet from [answers], one at a time,
/// as the amplifier would: the session sends the next only once the last is in.
void _answerAll(ElecraftAmpSession session, _FakeSink sink, Map<String, String> answers) {
  var answered = 0;
  while (answered < sink.sent.length) {
    final command = sink.sent[answered++];
    if (answers[command] case final reply?) session.handleData(_bytes(reply));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Elecraft amplifier replies', () {
    test('are cut at each semicolon, letters apart from data, and what is not a reply is dropped', () {
      final framer = ElecraftAmpFramer();
      // A bare `;` is echoed, and the KPA1500's boot block answers in lower case; neither is a
      // reading. A reply split across chunks is read once it is whole.
      final replies = [...framer.add(_bytes(';^OS1;^kpa1500;^WS1204 0')), ...framer.add(_bytes('14;\n^RVM01.04;'))];
      expect(replies, [(command: 'OS', data: '1'), (command: 'WS', data: '1204 014'), (command: 'RVM', data: '01.04')]);
    });

    test("power and SWR read both models' widths, SWR in tenths", () {
      // The KPA1500 reference's example, and a KPA500's three-digit watts.
      expect(parseElecraftAmpPowerSwr('1204 014'), (watts: 1204, swr: 1.4));
      expect(parseElecraftAmpPowerSwr('500 015'), (watts: 500, swr: 1.5));
      expect(parseElecraftAmpPowerSwr('0000 000'), (watts: 0, swr: 0.0));
      expect(parseElecraftAmpPowerSwr('garbage'), isNull);
    });

    test("current is in tenths on a KPA500 and whole amps on a KPA1500", () {
      // The trap: one parse for both reads a KPA1500's 61 A as 6.1 A, or a KPA500's 16.0 A as 160.
      expect(parseElecraftAmpVoltsAmps('513 061', ampsInTenths: false), (volts: 51.3, amps: 61.0));
      expect(parseElecraftAmpVoltsAmps('480 160', ampsInTenths: true), (volts: 48.0, amps: 16.0));
    });

    test("a KPA1500's fault codes name the alarm; a KPA500's are only 'other'", () {
      expect(elecraftAmpAlarm('00', kpa1500: true), isNull);
      expect(elecraftAmpAlarm('91', kpa1500: true), AmplifierAlarm.swr);
      expect(elecraftAmpAlarm('40', kpa1500: true), AmplifierAlarm.overheating);
      expect(elecraftAmpAlarm('C1', kpa1500: true), AmplifierAlarm.overdrive);
      expect(elecraftAmpAlarm('20', kpa1500: true), AmplifierAlarm.protection);
      expect(elecraftAmpAlarm('00', kpa1500: false), isNull);
      // The KPA500 reference lists no codes: naming one would be a guess.
      expect(elecraftAmpAlarm('05', kpa1500: false), AmplifierAlarm.other);
    });
  });

  group('the session', () {
    late _FakeSink sink;
    late ElecraftAmpSession session;

    ElecraftAmpSession start(ElecraftAmp amp, {bool overNetwork = false}) {
      sink = _FakeSink();
      session = ElecraftAmpSession(sink, amp: amp, overNetwork: overNetwork);
      session.startUpdates();
      return session;
    }

    test('sends one GET at a time, the next only once the last is answered', () {
      // The trap: a burst of GETs overflows the amplifier's input buffer, which has no flow
      // control, and the readings it drops never come.
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        expect(sink.sent, ['^ON;']);
        session.handleData(_bytes('^ON1;'));
        expect(sink.sent, ['^ON;', '^OS;']);
        session.teardown();
      });
    });

    test('a round of answers is one report, read as the references give each field', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, _kpa1500Answers);
        expect(sink.sent, ['^ON;', '^OS;', '^BN;', '^AN;', '^AI;', '^WS;', '^TM;', '^FL;']);
        final status = sink.statuses.single;
        expect(status.model, 'KPA1500');
        expect(status.operate, isTrue);
        expect(status.transmitting, isFalse);
        expect(status.band, '20m');
        expect(status.antenna, 2);
        expect(status.tuner, AmplifierTuner.inline);
        expect(status.volts, 0, reason: 'supply volts and amps are zero while receiving, as AmplifierStatus says');
        expect(status.amps, 0);
        expect(status.temperature, 31);
        expect(status.alarm, isNull);
        expect(status.level, AmplifierLevel.high, reason: 'no level of its own; it reads as the highest');
        session.teardown();
      });
    });

    test('a GET never answered is let go after a second, and the round goes on', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa500);
        expect(sink.sent, ['^OS;']);
        async.elapse(elecraftAmpAnswerTimeout);
        expect(sink.sent.last, '^BN;');
        session.teardown();
      });
    });

    test('a KPA500 is not asked for antennas or a tuner it lacks, and transmits on its one output', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa500);
        final keyed = {..._kpa1500Answers, '^WS;': '^WS500 012;', '^VI;': '^VI480 160;'};
        _answerAll(session, sink, keyed);
        expect(sink.sent, isNot(contains('^ON;')), reason: 'an off KPA500 answers nothing, so there is no need to ask');
        expect(sink.sent, isNot(contains('^AN;')));
        expect(sink.sent, isNot(contains('^AI;')));
        expect(sink.statuses.single.antenna, 1);
        expect(sink.statuses.single.tuner, isNull);
        async.elapse(elecraftAmpTransmitPollInterval);
        _answerAll(session, sink, keyed);
        expect(sink.statuses.last.volts, 48.0);
        expect(sink.statuses.last.amps, 16.0);
        session.teardown();
      });
    });

    test('reads again each second, and four times a second while it transmits, for what moves on the air', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, {..._kpa1500Answers, '^WS;': '^WS1204 014;'});
        expect(sink.statuses.single.transmitting, isTrue);
        expect(sink.statuses.single.outputWatts, 1204);
        sink.sent.clear();
        async.elapse(elecraftAmpTransmitPollInterval);
        expect(sink.sent, ['^WS;']);
        _answerAll(session, sink, {..._kpa1500Answers, '^WS;': '^WS0000 000;'});
        expect(sink.sent, ['^WS;', '^OS;', '^VI;', '^TM;', '^FL;'], reason: 'on the air, only what moves there');
        sink.sent.clear();
        async.elapse(elecraftAmpTransmitPollInterval);
        expect(sink.sent, isEmpty, reason: 'unkeyed, it slows again');
        async.elapse(elecraftAmpIdlePollInterval - elecraftAmpTransmitPollInterval);
        expect(sink.sent, ['^ON;']);
        session.teardown();
      });
    });

    test('Operate toggles from what it last read, and is read back and reported', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, _kpa1500Answers);
        sink.sent.clear();
        session.pressKey(AmplifierKey.operate);
        expect(sink.sent, ['^OS0;', '^OS;']);
        session.handleData(_bytes('^OS0;'));
        expect(sink.statuses.last.operate, isFalse, reason: 'what the key did shows without waiting for the next round');
        session.teardown();
      });
    });

    test('a second press before the first is read back steps on from the first', () {
      // The trap: building the SET from the last READ sends the first press's SET again, so two
      // Band Ups land one band up and two Operates cancel out.
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, _kpa1500Answers);
        sink.sent.clear();
        session.pressKey(AmplifierKey.bandUp);
        session.pressKey(AmplifierKey.bandUp);
        session.handleData(_bytes('^BN06;'));
        session.handleData(_bytes('^BN07;'));
        expect(sink.sent, ['^BN06;', '^BN;', '^BN07;', '^BN;']);
        sink.sent.clear();
        session.pressKey(AmplifierKey.operate);
        session.pressKey(AmplifierKey.operate);
        expect(sink.sent.first, '^OS0;');
        session.handleData(_bytes('^OS0;'));
        expect(sink.sent, ['^OS0;', '^OS;', '^OS1;', '^OS;']);
        session.teardown();
      });
    });

    test('a sleeping KPA1500 reads as not answering, not as standby', () {
      // The trap: the polls themselves wake its processor, which answers them with its power
      // supplies off, and an amplifier that answers is taken to be on.
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        session.handleData(_bytes('^ON0;'));
        expect(sink.sent, ['^ON;'], reason: 'the rest of the round would read a sleeping amplifier');
        expect(sink.alive, 0);
        expect(sink.statuses, isEmpty);
        // The report from before it was switched off would go on being logged at.
        expect(sink.offs, 1);
        async.elapse(elecraftAmpIdlePollInterval);
        sink.sent.clear();
        session.handleData(_bytes('^ON1;'));
        _answerAll(session, sink, _kpa1500Answers);
        expect(sink.statuses.single.operate, isTrue, reason: 'switched on at its panel, it reads again');
        session.teardown();
      });
    });

    test('band keys step the band number and stop at 160 m and 6 m', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa500);
        _answerAll(session, sink, {..._kpa1500Answers, '^BN;': '^BN10;'});
        sink.sent.clear();
        session.pressKey(AmplifierKey.bandUp);
        expect(sink.sent, isEmpty, reason: '6 m is the top');
        session.pressKey(AmplifierKey.bandDown);
        expect(sink.sent, ['^BN09;', '^BN;']);
        session.teardown();
      });
    });

    test("a KPA1500's Antenna and Tune are its panel's; a KPA500 has neither, and sends nothing", () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, _kpa1500Answers);
        sink.sent.clear();
        session.pressKey(AmplifierKey.antenna);
        expect(sink.sent, ['^AN0;', '^AN;']);
        session.handleData(_bytes('^AN1;'));
        sink.sent.clear();
        session.pressKey(AmplifierKey.tune);
        expect(sink.sent, ['^FT;']);
        session.teardown();

        start(ElecraftAmp.kpa500);
        _answerAll(session, sink, _kpa1500Answers);
        sink.sent.clear();
        session.pressKey(AmplifierKey.antenna);
        session.pressKey(AmplifierKey.tune);
        session.pressKey(AmplifierKey.level);
        expect(sink.sent, isEmpty);
        session.teardown();
      });
    });

    test('a KPA1500 is woken with semicolons before ^ON1, whether or not it seemed to answer', () {
      // The trap: trusting the service's answering, which holds for half a minute after the amp
      // is switched off, and so switches nothing on.
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        _answerAll(session, sink, _kpa1500Answers);
        sink.sent.clear();
        bool? done;
        unawaited(session.powerOn(answering: true).then((value) => done = value));
        expect(sink.sent, [';;;;'], reason: 'a sleeping KPA1500 may miss the first characters while it wakes');
        async.elapse(elecraftAmpWakeTime);
        expect(sink.sent, [';;;;', '^ON1;', '^ON;']);
        expect(done, isTrue);
        session.teardown();
      });
    });

    test('a KPA500 is sent its boot block\'s P only when ^ON goes unanswered', () {
      // The trap: a P reaching its running firmware joins the next GET and garbles it.
      fakeAsync((async) {
        start(ElecraftAmp.kpa500);
        sink.sent.clear();
        bool? done;
        unawaited(session.powerOn().then((value) => done = value));
        expect(sink.sent, isEmpty, reason: 'the round\'s ^OS is still out; nothing goes until it is answered');
        session.handleData(_bytes('^OS1;'));
        expect(sink.sent, ['^ON;']);
        session.handleData(_bytes('^ON1;'));
        async.flushMicrotasks();
        expect(done, isTrue);
        expect(sink.sent.where((c) => !c.startsWith('^')), isEmpty);
        session.teardown();

        start(ElecraftAmp.kpa500);
        async.elapse(elecraftAmpAnswerTimeout);
        sink.sent.clear();
        unawaited(session.powerOn());
        async.elapse(elecraftAmpAnswerTimeout * 2);
        expect(sink.sent.first, '^ON;');
        expect(sink.sent, contains('P'), reason: 'once the GET then out is let go, as any command waits for one');
        session.teardown();
      });
    });

    test('Power Off waits its turn behind a GET still out', () {
      // The trap: an ^ON0 sent over an unanswered GET can be lost in the amplifier's buffer.
      fakeAsync((async) {
        start(ElecraftAmp.kpa500);
        sink.sent.clear();
        unawaited(session.powerOff());
        expect(sink.sent, isEmpty);
        session.handleData(_bytes('^OS1;'));
        expect(sink.sent.first, '^ON0;');
        session.teardown();
      });
    });

    test('Power On says the connection is gone when it closes while the KPA1500 wakes', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500);
        bool? done;
        unawaited(session.powerOn().then((value) => done = value));
        session.teardown();
        async.elapse(elecraftAmpWakeTime);
        expect(done, isFalse);
        expect(sink.sent, isNot(contains('^ON1;')));
      });
    });

    test('over the network it cannot be switched on: a sleeping amplifier answers nothing there', () {
      fakeAsync((async) {
        start(ElecraftAmp.kpa1500, overNetwork: true);
        expect(session.canPowerOn, isFalse);
        expect(start(ElecraftAmp.kpa1500).canPowerOn, isTrue);
        session.teardown();
      });
    });
  });

  group('through CatService', () {
    late CatService cat;
    late EquipmentNode node;
    late _Line line;

    Future<void> connected(ElecraftAmp amp, {Map<String, dynamic> config = const {}}) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      line = _Line(amp);
      cat = CatService(SettingsService(prefs, secureStorage: FakeSecureStorage()), registry: line.registry);
      node = await cat.addNode(typeKey: _typeKey, name: 'Amp 1', config: config);
      await cat.connect(node.uuid);
    }

    tearDown(() => cat.dispose());

    test('a key the amplifier does not have is unsupported, and nothing is sent', () async {
      await connected(ElecraftAmp.kpa500);
      line.sent.clear();
      expect(cat.pressAmplifierKey(node.uuid, AmplifierKey.level), 'unsupported');
      expect(cat.pressAmplifierKey(node.uuid, AmplifierKey.antenna), 'unsupported');
      expect(line.sent, isEmpty);
    });

    test('Power On stores no DTR hold: a command switches it on, and nothing holds it', () async {
      // The trap: the SPE's stored hold raising DTR on every connect to an amplifier that never
      // asked for it.
      await connected(ElecraftAmp.kpa500);
      expect(await cat.setAmplifierPower(node.uuid, on: true), isNull);
      expect(line.sent, contains('P'));
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isNull);
      expect(cat.amplifierHeldOn(node.uuid), isFalse);
    });

    test("an operator's own DTR high is not a hold, and Power Off leaves it", () async {
      // The trap: reading any amplifier's DTR high as the SPE's hold, so the editor says it is
      // held on and Power Off unpowers the interface the operator powers from DTR.
      await connected(ElecraftAmp.kpa500, config: {serialDtrHighConfigKey: true});
      expect(cat.amplifierHeldOn(node.uuid), isFalse);
      expect(await cat.setAmplifierPower(node.uuid, on: false), isNull);
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isTrue);
    });
  });
}

const _typeKey = 'fake-kpa';

class _Line {
  final ElecraftAmp amp;
  _Line(this.amp);

  final sent = <String>[];

  late final _transport = _Transport(this);

  late final EquipmentRegistry registry = EquipmentRegistry(
    models: [
      EquipmentModel(
        key: 'fake-kpa-model',
        category: kCategoryAmplifier,
        name: () => 'Fake KPA',
        variants: [EquipmentVariant(key: _typeKey, driver: ElecraftAmpDriver(amp), transport: _transport)],
      ),
    ],
    transports: {_transport.key: _transport},
  );
}

class _Connection implements EquipmentConnection {
  final _Line line;
  final _data = StreamController<Uint8List>();
  final _closed = Completer<void>();

  _Connection(this.line);

  @override
  Stream<Uint8List> get data => _data.stream;
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) => line.sent.add(ascii.decode(bytes));
  @override
  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
    unawaited(_data.close());
  }
}

class _Transport extends EquipmentTransport {
  final _Line line;

  _Transport(this.line);

  @override
  String get key => 'fake-kpa-line';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _Connection(line);
}
