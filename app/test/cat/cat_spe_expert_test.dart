// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The SPE Expert amplifiers' control port, its session, and switching one on
// and off through CatService.
//
// What is asserted about the wire comes from SPE's Application Programmer's
// Guide rev 1.1, and its one status example is the fixture: its low checksum
// byte, printed in the guide as `%`, is what the sum of its 67 characters
// gives. No amplifier has been on the bench, so none of it is a capture.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_amplifier.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/spe_expert_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/spe_expert_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/serial_transport_config.dart' show serialDtrHighConfigKey;
import 'package:ham2k_logger/services/panel_equipment_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_secure_storage.dart';

/// The guide's example status, with its temperatures at their fixed three
/// characters: a 2K-FA in standby, receiving, on 160 m, antenna 1 through its
/// tuner, LOW, 33 degrees, nothing to warn of.
const _guideExample = ',20K,S,R,x,1,00,1a,0r,L,0000, 0.00, 0.00, 0.0, 0.0, 33,  0,  0,N,N,';

/// [csv] as the amplifier frames it: sync, count, the characters, the
/// checksum low byte then high, CR LF.
List<int> _statusFrame(String csv, {int? lowByte}) {
  final data = latin1.encode(csv);
  final sum = data.fold<int>(0, (a, b) => a + b);
  return [0xAA, 0xAA, 0xAA, data.length, ...data, lowByte ?? sum % 256, sum ~/ 256, 0x0D, 0x0A];
}

List<int> _ack(int code) => [0xAA, 0xAA, 0xAA, 1, code, code];

/// [_guideExample] with field [index] (0 for the model) set to [value], kept
/// at its width.
String _withField(int index, String value) {
  final parts = _guideExample.split(',');
  parts[index + 1] = value.padLeft(parts[index + 1].length);
  return parts.join(',');
}

class _FakeSink implements EquipmentSink, AmplifierSink {
  final sent = <List<int>>[];
  final statuses = <AmplifierStatus>[];
  var offs = 0;
  final diagnostics = <String?>[];
  var alive = 0;

  @override
  void send(List<int> bytes) => sent.add(bytes);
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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Rows for ports the amplifier in hand lacks are antennas wired to nothing, and picking one
  // would always be refused; before it says which it is, a port it might have is offered.
  test("the editor offers the antenna ports of the model the amplifier says it is", () {
    const driver = SpeExpertDriver();
    EquipmentState saying(String model) => EquipmentState(
      amplifier: AmplifierStatus(model: model, operate: false, transmitting: false, input: 1, level: AmplifierLevel.low),
    );
    expect(driver.antennaPortCountFor(const EquipmentState()), 6);
    expect(driver.antennaPortCountFor(saying('13K')), 4);
    expect(driver.antennaPortCountFor(saying('20K')), 6);
    expect(driver.antennaPortCountFor(saying('15K')), 6, reason: 'the guide gives no count for it');
  });

  group('SPE Expert frames', () {
    test('a command is three 0x55, a count of one, the code, and the code as its checksum', () {
      // The guide's own example: OPERATE.
      expect(speCommand(speKeyCodes[AmplifierKey.operate]!), [0x55, 0x55, 0x55, 0x01, 0x0D, 0x0D]);
      expect(speCommand(speStatusRequestCode), [0x55, 0x55, 0x55, 0x01, 0x90, 0x90]);
    });

    test("the guide's example status checksums to the low byte it prints", () {
      // A reconstruction with the wrong field widths would fail here before
      // anything below trusted it.
      expect(_guideExample.length, speStatusLength);
      expect(latin1.encode(_guideExample).fold<int>(0, (a, b) => a + b) % 256, ascii.encode('%').single);
    });

    test('a status arriving a byte at a time is read once, whole', () {
      final framer = SpeFramer();
      final frames = <SpeFrame>[];
      for (final byte in _statusFrame(_guideExample)) {
        frames.addAll(framer.add(Uint8List.fromList([byte])));
      }
      expect(frames, hasLength(1));
      expect((frames.single as SpeStatusFrame).text, _guideExample);
    });

    test('a checksum high byte of CR does not end the frame early', () {
      // The guide's example sums to 0x0D25: its high byte IS a carriage
      // return. A framer splitting on CR LF would cut the frame there and
      // read the real CR LF as the start of the next.
      final bytes = _statusFrame(_guideExample);
      expect(bytes[bytes.length - 3], 0x0D);
      final frames = SpeFramer().add(Uint8List.fromList([...bytes, ..._statusFrame(_guideExample)]));
      expect(frames.whereType<SpeStatusFrame>(), hasLength(2));
    });

    test('a status that fails its checksum is dropped and the next one read', () {
      // A torn frame at a fast poll is what spe-remote saw on hardware.
      final frames = SpeFramer().add(Uint8List.fromList([..._statusFrame(_guideExample, lowByte: 0), ..._statusFrame(_withField(1, 'O'))]));
      expect(frames, hasLength(1));
      expect(parseSpeStatus((frames.single as SpeStatusFrame).text)!.operate, isTrue);
    });

    test('a frame torn off part-way does not swallow the one after it', () {
      final torn = _statusFrame(_guideExample).sublist(0, 30);
      final frames = SpeFramer().add(Uint8List.fromList([...torn, ..._statusFrame(_withField(1, 'O'))]));
      expect(frames, hasLength(1));
      expect(parseSpeStatus((frames.single as SpeStatusFrame).text)!.operate, isTrue);
    });

    test("a key's echo is its acknowledgement", () {
      final frames = SpeFramer().add(Uint8List.fromList(_ack(0x0D)));
      expect((frames.single as SpeAckFrame).code, 0x0D);
    });

    test("a display frame from SPE's own program is skipped, and the status after it read", () {
      // 0x6A frames carry no count; nothing here asks for them, but a port
      // Term left in that mode would still be sending them.
      final display = [0xAA, 0xAA, 0xAA, 0x6A, for (var i = 0; i < 40; i++) i];
      final frames = SpeFramer().add(Uint8List.fromList([...display, ..._statusFrame(_guideExample)]));
      expect(frames.whereType<SpeStatusFrame>(), hasLength(1));
    });

    test('a checksum of 0xAA ending a chunk is the frame it belongs to, not the next one starting', () {
      // The framer reads no field, so the model's three characters are
      // whatever brings the sum to 0xAA. Read as a sync byte, that checksum
      // would throw the frame away and misread the next.
      final csv = _guideExample.replaceFirst('20K', '~~6');
      expect(latin1.encode(csv).fold<int>(0, (a, b) => a + b) % 256, 0xAA);
      final bytes = _statusFrame(csv);
      final framer = SpeFramer();
      expect(framer.add(Uint8List.fromList(bytes.sublist(0, bytes.length - 3))), isEmpty, reason: 'its high byte has not arrived');
      expect(framer.add(Uint8List.fromList([...bytes.sublist(bytes.length - 3), ..._statusFrame(_guideExample)])), hasLength(2));
    });
  });

  group('SPE Expert status', () {
    test("the guide's example reads as a 2K-FA in standby on 160 m", () {
      final status = parseSpeStatus(_guideExample)!;
      expect(status.model, '20K');
      expect(status.operate, isFalse);
      expect(status.transmitting, isFalse);
      expect(status.input, 1);
      expect(status.band, '160m');
      expect(status.antenna, 1);
      expect(status.tuner, AmplifierTuner.inline);
      expect(status.receiveAntenna, isNull, reason: '`0r` is no receive-only antenna');
      expect(status.level, AmplifierLevel.low);
      expect(status.temperature, 33);
      expect(status.lowerTemperature, 0, reason: 'a 2K-FA has a second heatsink');
      expect(status.warning, isNull);
      expect(status.alarm, isNull);
    });

    test('band codes run 160 m to 4 m, 60 m included', () {
      // A table without 60 m reads every band above it one band low.
      expect(parseSpeStatus(_withField(5, '02'))!.band, '60m');
      expect(parseSpeStatus(_withField(5, '05'))!.band, '20m');
      expect(parseSpeStatus(_withField(5, '10'))!.band, '6m');
      expect(parseSpeStatus(_withField(5, '11'))!.band, '4m');
      expect(parseSpeStatus(_withField(5, '99'))!.band, isNull);
    });

    test('while transmitting, its readings are read', () {
      final parts = _guideExample.split(',');
      parts[3] = 'T';
      parts[10] = '1450';
      parts[11] = ' 1.35';
      parts[12] = ' 1.10';
      parts[13] = '48.2';
      parts[14] = '42.5';
      final status = parseSpeStatus(parts.join(','))!;
      expect(status.transmitting, isTrue);
      expect(status.outputWatts, 1450);
      expect(status.swr, 1.35);
      expect(status.antennaSwr, 1.10);
      expect(status.volts, 48.2);
      expect(status.amps, 42.5);
    });

    test('only a 2K-FA reports a second heatsink and a combiner', () {
      // The 1.3K-FA sends 000 for both: shown, they would read as a combiner
      // at freezing.
      final status = parseSpeStatus(_withField(0, '13K'))!;
      expect(status.lowerTemperature, isNull);
      expect(status.combinerTemperature, isNull);
    });

    test('a reading that does not parse refuses the report rather than reading as zero', () {
      // The trap: a torn output or SWR field shown as a real 0 W, SWR 0.00
      // in the middle of an over.
      expect(parseSpeStatus(_withField(9, '0O00')), isNull);
      expect(parseSpeStatus(_withField(11, ' -.-')), isNull);
      expect(parseSpeStatus(_withField(14, ' ??')), isNull);
    });

    test('each model is named as it is sold, and one the guide does not list keeps its own name', () {
      // The trap: one catalogue entry covers all three, so this name is the
      // only thing that tells the operator which amplifier answered.
      expect(parseSpeStatus(_withField(0, '13K'))!.modelName, 'Expert 1.3K-FA');
      expect(parseSpeStatus(_withField(0, '15K'))!.modelName, 'Expert 1.5K-FA');
      expect(parseSpeStatus(_guideExample)!.modelName, 'Expert 2K-FA');
      final unknown = parseSpeStatus(_withField(0, '30K'))!;
      expect((unknown.model, unknown.modelName), ('30K', null));
    });

    test('warnings and alarms by their letters; N is none, an unknown letter is still one', () {
      expect(parseSpeStatus(_withField(17, 'R'))!.warning, AmplifierWarning.heldByRemote);
      expect(parseSpeStatus(_withField(17, 'Z'))!.warning, AmplifierWarning.other);
      expect(parseSpeStatus(_withField(18, 'D'))!.alarm, AmplifierAlarm.overdrive);
      expect(parseSpeStatus(_withField(18, 'N'))!.alarm, isNull);
    });

    test('an antenna port 0 is none, and its tuner letter means nothing', () {
      final status = parseSpeStatus(_withField(6, '0b'))!;
      expect(status.antenna, isNull);
      expect(status.tuner, isNull);
    });

    test('a report whose operate, transmit or level field is no letter of theirs is refused', () {
      // A shifted field that still passed its checksum must not read as
      // standby in the middle of an over.
      expect(parseSpeStatus(_withField(1, 'X')), isNull);
      expect(parseSpeStatus(_withField(2, ' ')), isNull);
      expect(parseSpeStatus(_withField(8, 'Q')), isNull);
      expect(parseSpeStatus(_guideExample.substring(1)), isNull, reason: 'its fields sit between commas');
    });
  });

  group('SPE Expert session', () {
    test('asks for its status at connect and every second after', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = SpeExpertSession(sink)..startUpdates();
        expect(sink.sent, [speCommand(speStatusRequestCode)]);
        async.elapse(const Duration(milliseconds: 2500));
        expect(sink.sent, hasLength(3));
        session.teardown();
      });
    });

    test('asks five times a second while the amplifier transmits, and slows again after', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = SpeExpertSession(sink)..startUpdates();
        session.handleData(Uint8List.fromList(_statusFrame(_withField(2, 'T'))));
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent.length, inInclusiveRange(4, 5));
        session.handleData(Uint8List.fromList(_statusFrame(_guideExample)));
        sink.sent.clear();
        async.elapse(const Duration(seconds: 2));
        expect(sink.sent.length, inInclusiveRange(1, 2));
        session.teardown();
      });
    });

    test('a key goes out as its code, and the status is asked for again soon after', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = SpeExpertSession(sink)..startUpdates();
        sink.sent.clear();
        session.pressKey(AmplifierKey.operate);
        expect(sink.sent, [speCommand(0x0D)]);
        async.elapse(speAfterKeyPoll);
        expect(sink.sent.last, speCommand(speStatusRequestCode), reason: 'the operator is watching for the key to take');
        session.teardown();
      });
    });

    test('each key sends the code the guide gives it, and Power Off with no line to move is the OFF key', () async {
      final sink = _FakeSink();
      final session = SpeExpertSession(sink);
      for (final (key, code) in [
        (AmplifierKey.input, 0x01),
        (AmplifierKey.bandDown, 0x02),
        (AmplifierKey.bandUp, 0x03),
        (AmplifierKey.antenna, 0x04),
        (AmplifierKey.tune, 0x09),
        (AmplifierKey.level, 0x0B),
      ]) {
        session.pressKey(key);
        expect(sink.sent.last, speCommand(code), reason: '$key');
      }
      expect(session.canPowerOn, isFalse, reason: 'a sink with no control lines');
      expect(await session.powerOff(), isTrue);
      expect(sink.sent.last, speCommand(0x0A));
    });

    test('a status is reported and counts as the amplifier answering; so does an echo', () {
      final sink = _FakeSink();
      SpeExpertSession(sink).handleData(Uint8List.fromList([..._statusFrame(_guideExample), ..._ack(0x0D)]));
      expect(sink.statuses.single.model, '20K');
      expect(sink.alive, 2);
    });

    test('a status the guide does not describe is said, not dropped in silence', () {
      final sink = _FakeSink();
      final session = SpeExpertSession(sink)..handleData(Uint8List.fromList(_statusFrame(_withField(1, 'X'))));
      expect(sink.statuses, isEmpty);
      expect(sink.alive, 1, reason: 'the amplifier answered');
      expect(sink.diagnostics.single, contains('not understood'));
      // A torn frame now and then is expected; the complaint must not
      // outlive the next good report.
      session.handleData(Uint8List.fromList(_statusFrame(_guideExample)));
      expect(sink.diagnostics.last, isNull);
    });

    test('frames that fail their checksum leave a trace', () {
      // The trap: an amplifier whose every frame is dropped reads as off,
      // with nothing anywhere saying it is talking.
      final sink = _FakeSink();
      final frame = _statusFrame(_guideExample);
      frame[4 + speStatusLength] ^= 0xFF;
      SpeExpertSession(sink).handleData(Uint8List.fromList(frame));
      expect(sink.statuses, isEmpty);
      expect(sink.diagnostics.single, contains('checksum'));
    });
  });

  group('switching an amplifier on and off', () {
    late _FakeAmpLine line;
    late CatService cat;
    late EquipmentNode node;

    Future<void> connected({bool lines = true, Map<String, dynamic> config = const {}}) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      line = _FakeAmpLine(lines: lines);
      cat = CatService(SettingsService(prefs, secureStorage: FakeSecureStorage()), registry: line.registry);
      node = await cat.addNode(typeKey: _fakeAmpTypeKey, name: 'Amp 1', config: config);
      await cat.connect(node.uuid);
    }

    tearDown(() => cat.dispose());

    test('on holds DTR high, after taking it low first, and the amplifier keeps it for the next connect', () async {
      await connected();
      expect(await cat.setAmplifierPower(node.uuid, on: true), isNull);
      // Low first: an amplifier only switches on at a rise.
      expect(line.dtr, [false, true]);
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isTrue, reason: 'a reconnect that lowered it would switch the amplifier off');
      expect(cat.stateFor(node.uuid).status, EquipmentStatus.connected, reason: 'storing it must not drop the connection');
    });

    test('off lowers DTR before pressing OFF, and forgets the hold', () async {
      await connected();
      await cat.setAmplifierPower(node.uuid, on: true);
      line.dtr.clear();
      line.sent.clear();
      expect(await cat.setAmplifierPower(node.uuid, on: false), isNull);
      expect(line.dtr, [false]);
      expect(line.sent.last, speCommand(speSwitchOffCode), reason: 'an amplifier switched on at its own panel goes off only at the key');
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isFalse);
    });

    test('a connection with no live lines cannot switch it on, but can switch it off', () async {
      // A serial bridge's lines are the bridge's.
      await connected(lines: false);
      expect(cat.canPowerAmplifier(node.uuid), isFalse);
      expect(await cat.setAmplifierPower(node.uuid, on: true), 'unsupported');
      expect(await cat.setAmplifierPower(node.uuid, on: false), isNull);
      expect(line.sent.last, speCommand(speSwitchOffCode));
    });

    test('on, for an amplifier already answering, raises the line without taking it low', () async {
      // The trap: half a second low switches a held amplifier off — in the
      // middle of an over, if it is transmitting.
      await connected();
      line.say(_statusFrame(_guideExample));
      await pumpEventQueue();
      expect(await cat.setAmplifierPower(node.uuid, on: true), isNull);
      expect(line.dtr, [true]);
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isTrue);
    });

    test('off pressed while on is still taking the line low lands after it', () async {
      // The trap: On resuming after Off, leaving the amplifier held on — and
      // stored held on — when the operator's last word was Off.
      await connected();
      final on = cat.setAmplifierPower(node.uuid, on: true);
      final off = cat.setAmplifierPower(node.uuid, on: false);
      expect(await on, isNull);
      expect(await off, isNull);
      expect(line.dtr, [false, true, false]);
      expect(line.sent.last, speCommand(speSwitchOffCode));
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isFalse);
    });

    test('a port that refuses the line fails the command, and off still presses OFF', () async {
      // The trap: a refusal swallowed as "done", or an OFF never sent to an
      // amplifier the key alone would have switched off.
      await connected();
      line.refuse = true;
      expect(await cat.setAmplifierPower(node.uuid, on: true), 'failed');
      expect(cat.nodeFor(node.uuid)!.config[serialDtrHighConfigKey], isNot(isTrue), reason: 'nothing was held');
      expect(await cat.setAmplifierPower(node.uuid, on: false), 'failed');
      expect(line.sent.last, speCommand(speSwitchOffCode));
    });

    // The trap: contacts worked barefoot for half a minute after it is switched off are logged at a
    // kilowatt, from a report nothing has confirmed.
    test('one that stops answering is believed for a few polls, not for half a minute', () {
      fakeAsync((async) {
        connected();
        async.flushMicrotasks();
        line.say(_statusFrame(_withField(1, 'O')));
        async.elapse(const Duration(seconds: 3));
        expect(cat.stateFor(node.uuid).amplifier?.operate, isTrue, reason: 'an answer or two lost is not a silence');
        async.elapse(const Duration(seconds: 3));
        expect(cat.stateFor(node.uuid).amplifier, isNull);
        expect(cat.stateFor(node.uuid).stale, isTrue);
        cat.disconnect(node.uuid);
        async.flushMicrotasks();
      });
    });

    test('off forgets a hold stored on a node now reached without live lines', () async {
      // The trap: a node held on over USB and moved to a bridge keeps a hold
      // nothing can clear, and raises the line again once moved back.
      await connected(lines: false, config: {serialDtrHighConfigKey: true});
      expect(cat.amplifierHeldOn(node.uuid), isTrue);
      expect(await cat.setAmplifierPower(node.uuid, on: false), isNull);
      expect(cat.amplifierHeldOn(node.uuid), isFalse);
    });

    test("an amplifier's status lands in its state, and a key reaches it", () async {
      await connected();
      line.say(_statusFrame(_withField(1, 'O')));
      await pumpEventQueue();
      expect(cat.stateFor(node.uuid).amplifier!.operate, isTrue);
      line.sent.clear();
      expect(cat.pressAmplifierKey(node.uuid, AmplifierKey.tune), isNull);
      expect(line.sent.single, speCommand(0x09));
    });

    group('to an extension', () {
      late PanelEquipmentService equipment;

      Future<void> answering({bool lines = true}) async {
        await connected(lines: lines);
        equipment = PanelEquipmentService(cat);
        line.say(_statusFrame(_guideExample));
        await pumpEventQueue();
      }

      test("lists an amplifier with its report, whether it is held on, and whether it can be", () async {
        await answering();
        final listed = equipment.list().single;
        expect(listed['kind'], kCategoryAmplifier);
        expect(listed['amplifier'], containsPair('band', '160m'));
        expect(listed['amplifier'], containsPair('level', 'low'));
        expect(listed['heldOn'], isFalse);
        expect(listed['canPowerOn'], isTrue);
        await cat.setAmplifierPower(node.uuid, on: true);
        expect(equipment.list().single['heldOn'], isTrue);
      });

      test('presses a key by its name, and refuses one it does not have, or a key and power at once', () async {
        await answering();
        line.sent.clear();
        expect((await equipment.setAmplifier({'id': node.uuid, 'key': 'operate'}))['accepted'], isTrue);
        expect(line.sent.first, speCommand(0x0D));
        expect((await equipment.setAmplifier({'id': node.uuid, 'key': 'display'}))['reason'], 'invalid', reason: 'not a key the API offers');
        expect((await equipment.setAmplifier({'id': node.uuid, 'key': 'tune', 'power': true}))['reason'], 'invalid');
        expect((await equipment.setAmplifier({'id': node.uuid, 'power': 'on'}))['reason'], 'invalid');
      });

      test('switches it on where the connection holds the line, and says unsupported where it cannot', () async {
        await answering();
        expect((await equipment.setAmplifier({'id': node.uuid, 'power': true}))['accepted'], isTrue);
        expect(line.dtr.last, isTrue);
        cat.dispose();
        await answering(lines: false);
        expect(equipment.list().single['canPowerOn'], isFalse);
        expect((await equipment.setAmplifier({'id': node.uuid, 'power': true}))['reason'], 'unsupported');
      });

      test('the equipment trigger moves with operate, not with every watt on the air', () async {
        // Output and SWR change several times a second while it transmits:
        // a trigger on each would re-render every panel watching the station.
        await answering();
        final before = equipmentSignature(cat);
        final onAir = _guideExample.split(',')
          ..[3] = 'T'
          ..[10] = '1450';
        line.say(_statusFrame(onAir.join(',')));
        await pumpEventQueue();
        expect(equipmentSignature(cat), before);
        line.say(_statusFrame(_withField(1, 'O')));
        await pumpEventQueue();
        expect(equipmentSignature(cat), isNot(before));
      });
    });
  });
}

const _fakeAmpTypeKey = 'fake-spe-expert';

class _FakeAmpConnection implements EquipmentConnection {
  final _FakeAmpLine line;
  final _data = StreamController<Uint8List>();
  final _closed = Completer<void>();

  _FakeAmpConnection(this.line);

  @override
  Stream<Uint8List> get data => _data.stream;
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) => line.sent.add(bytes);
  @override
  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
    unawaited(_data.close());
  }
}

class _FakeLinesConnection extends _FakeAmpConnection implements ControlLinesConnection {
  _FakeLinesConnection(super.line);

  @override
  Future<bool> setDtr(bool high) async {
    if (line.refuse) throw StateError('the port refused DTR');
    line.dtr.add(high);
    return true;
  }
}

class _FakeAmpTransport extends EquipmentTransport {
  final _FakeAmpLine line;

  _FakeAmpTransport(this.line);

  @override
  String get key => 'fake-amp-line';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async =>
      line._connection = line.lines ? _FakeLinesConnection(line) : _FakeAmpConnection(line);
}

/// The real SPE driver on a line the test speaks for, recording what it was
/// sent and every DTR level it was set to.
class _FakeAmpLine {
  /// Whether the connection moves DTR while open, as a serial port does.
  final bool lines;

  _FakeAmpLine({required this.lines});

  final sent = <List<int>>[];
  final dtr = <bool>[];

  /// Whether the port refuses to move DTR, as a dying one does.
  bool refuse = false;
  _FakeAmpConnection? _connection;

  late final _transport = _FakeAmpTransport(this);

  late final EquipmentRegistry registry = EquipmentRegistry(
    models: [
      EquipmentModel(
        key: 'fake-spe',
        category: kCategoryAmplifier,
        name: () => 'Fake Amplifier',
        variants: [EquipmentVariant(key: _fakeAmpTypeKey, driver: const SpeExpertDriver(), transport: _transport)],
      ),
    ],
    transports: {_transport.key: _transport},
  );

  void say(List<int> bytes) => _connection!._data.add(Uint8List.fromList(bytes));
}
