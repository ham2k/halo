// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Kenwood driver, which has never met a radio: it is written from
// published CAT references, so these tests are the only thing standing
// between a reference-reading mistake and a shipped one.
//
// Most of the file is about ONE decision — that the mode's position inside
// the `IF` packet is learned from the radio rather than assumed. The widths
// ahead of it differ across the Kenwood line, and a wrong offset does not
// fail: it reports a plausible wrong mode, forever, silently. So the tests
// below care less about the happy path than about what happens when the
// evidence is ambiguous, stale, or contradicted.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cat_ascii_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/telemetry_poller.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_cat_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_driver.dart';
import 'package:ham2k_logger/services/cat/drivers/meter_calibration.dart';

class _FakeSink implements EquipmentSink, CwBreakInSink, MonitorLevelSink, RadioVolumeSink {
  final volumes = <double?>[];
  @override
  void reportRadioVolume(RadioVolume output, double? level) => volumes.add(level);

  final monitorLevels = <double?>[];
  @override
  void reportMonitorLevel(double? level) => monitorLevels.add(level);

  final problems = <String?>[];
  List<EquipmentChannel> channels = const [];
  final sent = <String>[];
  final readings = <VfoReading>[];
  final powers = <num>[];
  final diagnostics = <String?>[];

  /// The next send throws, as a write on a dropped link can.
  bool failNextSend = false;

  @override
  void send(List<int> bytes) {
    if (failNextSend) {
      failNextSend = false;
      throw StateError('link down');
    }
    sent.add(ascii.decode(bytes));
  }

  @override
  void report(VfoReading reading) => readings.add(reading);

  @override
  void reportPower(num watts) => powers.add(watts);

  final txReports = <bool>[];
  final meterReports = <(RadioMeter, num)>[];
  @override
  void reportTransmitting(bool transmitting) => txReports.add(transmitting);
  @override
  void reportMeter(RadioMeter meter, num value) => meterReports.add((meter, value));

  @override
  void reportKeyerSpeed(int wpm) {}

  /// What a CW keyer told the app, in order: `start`, `end`, `break-in`.
  final cwEvents = <String>[];
  @override
  void reportCwProgress(CwSendProgress? progress) => cwEvents.add(progress == null ? 'end' : 'start');
  @override
  void reportCwBreakIn() => cwEvents.add('break-in');
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}

  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}

  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);
  @override
  void reportProblem(String? message) => problems.add(message);

  @override
  void reportChannels(List<EquipmentChannel> channels) => this.channels = channels;

  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() {}
}

void main() {
  group('the codec', () {
    test('frequency is ELEVEN digits, not Yaesu\'s nine', () {
      // The single likeliest way to port this protocol wrong: a nine-digit
      // command is ignored by the radio rather than rejected, so it looks
      // like a dead cable.
      expect(buildKenwoodSetFrequencyCommand(14250000), 'FA00014250000;');
      expect(encodeKenwoodFrequencyHz(14250000).length, 11);
      expect(parseKenwoodFrequencyParams('00014250000'), 14250000);
      expect(parseKenwoodFrequencyParams('014250000'), isNull, reason: 'nine digits is a Yaesu frequency');
    });

    test('MD carries no VFO selector, unlike Yaesu', () {
      // Yaesu's is MD0<code>. Sending that shape to a Kenwood sets nothing.
      expect(buildKenwoodSetModeCommand('USB'), 'MD2;');
      expect(buildKenwoodSetModeCommand('CW'), 'MD3;');
      expect(parseKenwoodModeParams('2'), 'USB');
      expect(parseKenwoodModeParams('02'), isNull, reason: 'a two-character answer is Yaesu framing, not a Kenwood mode');
    });

    test('a mode the radio has no code for sends nothing', () {
      // Rather than a malformed command it would silently reject.
      expect(buildKenwoodSetModeCommand('PSK'), isNull);
      expect(buildKenwoodSetModeCommand(null), isNull);
    });

    test('auto-information asks for level 2, which reports host changes too', () {
      // AI1 reports only what the RADIO changed. AI2 is what makes a retune
      // from the app come back as confirmation.
      expect(buildKenwoodAutoInformationCommand(true), 'AI2;');
      expect(buildKenwoodAutoInformationCommand(false), 'AI0;');
    });

    test('the IF frequency is read from the head, which is stable across the line', () {
      expect(
        parseKenwoodInfoFrequency(
          '00014250000'
          '0000'
          '+00000'
          '00',
        ),
        14250000,
      );
      expect(parseKenwoodInfoFrequency('0001425'), isNull, reason: 'truncated');
    });

    test('PC is a 3-digit level this driver treats as watts directly', () {
      expect(buildKenwoodSetPowerCommand(100), 'PC100;');
      expect(buildKenwoodSetPowerCommand(5), 'PC005;');
      expect(parseKenwoodPowerParams('100'), 100);
      expect(parseKenwoodPowerParams('05'), isNull, reason: 'PC is always 3 digits, unlike a two-digit stray');
    });

    test('a power outside the documented range is clamped, not sent malformed', () {
      expect(buildKenwoodSetPowerCommand(150), 'PC100;');
      expect(buildKenwoodSetPowerCommand(-5), 'PC000;');
      expect(buildKenwoodSetPowerCommand(250, maxWatts: 200), 'PC200;');
    });
  });

  group('learning where the mode sits in an IF packet', () {
    test('the frequency digits are never mistaken for the mode', () {
      // A mode code is one character and frequencies are full of them: '1'
      // is LSB and also the first digit of 14 MHz. Skipping the frequency
      // field is what keeps the search honest.
      const params =
          '00014250000'
          '0000'
          '+00000'
          '2';
      expect(kenwoodModeOffsetIn(params, '2'), params.length - 1);
    });

    test('an ambiguous packet teaches nothing rather than guessing', () {
      // Two fields hold the code. Picking either would be a coin flip whose
      // wrong side is silent and permanent.
      const params =
          '00014250000'
          '2000'
          '+00000'
          '2';
      expect(kenwoodModeOffsetIn(params, '2'), isNull);
    });

    test('a code that appears nowhere teaches nothing', () {
      // The radio moved between the MD answer and this packet, or this is
      // not a layout we understand.
      expect(
        kenwoodModeOffsetIn(
          '00014250000'
              '0000',
          '7',
        ),
        isNull,
      );
    });
  });

  group('the session', () {
    late _FakeSink sink;
    late KenwoodSession session;

    setUp(() {
      sink = _FakeSink();
      session = KenwoodSession(sink);
    });

    void receive(String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));

    test('startUpdates turns AI on and asks for everything once', () {
      session.startUpdates();
      expect(sink.sent, containsAll(['AI2;', 'FA;', 'MD;', 'IF;']));
    });

    test('every poll asks for IF too, or the offset can never be learned', () {
      // The pair the learner needs — an IF beside a FRESH MD — otherwise
      // cannot reliably occur: while Auto-Information pushes, the adaptive
      // poller sees data and defers, so no MD is asked for; when the radio is
      // quiet enough to poll, it is not pushing IFs. Asking for all three
      // together is what makes the pair happen at all.
      //
      // Mutation check: drop IF; from _requestState and this fails, and the
      // learning tests below keep passing while the feature never completes
      // on a real radio.
      fakeAsync((async) {
        final polled = KenwoodSession(sink)..startUpdates();
        sink.sent.clear();
        async.elapse(const Duration(seconds: 30));
        expect(sink.sent, containsAll(['FA;', 'MD;', 'IF;']));
        polled.stopUpdates();
      });
    });

    // Radio Volume is the AF knob on a model whose range is pinned (the TS-590SG's and TS-480's
    // 000–255). Elsewhere `AG` takes another range, and a slider would set the wrong level.
    group('the radio volume', () {
      test('is read at every poll on a model with its levels pinned, and reported only on a change', () {
        fakeAsync((async) {
          final ts590 = KenwoodSession(sink, setsReceiveLevels: true)..startUpdates();
          expect(sink.sent, contains('AG0;'));
          ts590.handleData(Uint8List.fromList(ascii.encode('AG0128;')));
          sink.sent.clear();
          async.elapse(const Duration(seconds: 30));
          expect(sink.sent, contains('AG0;'));
          ts590.handleData(Uint8List.fromList(ascii.encode('AG0128;AG0064;')));
          expect(sink.volumes, [128 / 255, 64 / 255]);
          ts590.setAfGain(1);
          expect(sink.sent.last, 'AG0255;');
          expect(sink.volumes.last, 1, reason: 'a MIDI knob moves the slider too');
          ts590.stopUpdates();
        });
      });

      test('is neither read nor set on a model without', () {
        fakeAsync((async) {
          session.startUpdates();
          async.elapse(const Duration(seconds: 30));
          session.setRadioVolume(RadioVolume.volume, 0.5);
          expect(sink.sent.where((c) => c.startsWith('AG')), isEmpty);
          expect(sink.volumes, isEmpty);
          session.stopUpdates();
        });
      });
    });

    test('teardown before startUpdates does not write to the connection', () {
      // A session superseded mid-handshake never configured the radio, so it
      // has nothing to put back.
      KenwoodSession(sink).teardown();
      expect(sink.sent, isEmpty);
    });

    test('stopUpdates leaves the radio quiet again', () {
      // AI persists across a disconnect, so a logger that never turns it off
      // leaves the rig chattering at whatever connects next.
      session.startUpdates();
      sink.sent.clear();
      session.stopUpdates();
      expect(sink.sent, contains('AI0;'));
    });

    group('PTT', () {
      test('keys with a bare TX; and unkeys with RX;', () {
        // The bare form on purpose: `TX1;` is DATA SEND on the TS-590/890/990,
        // which takes the rear-panel audio instead of the operator's mic.
        session.setPtt(true);
        session.setPtt(false);
        // Each followed by `IF;`: a polled radio's switch would otherwise be
        // heard at the next poll, which can be a second off.
        expect(sink.sent, ['TX;', 'IF;', 'RX;', 'IF;']);
      });

      test('the TX watch never asks with TX;', () {
        // On this line `TX;` is not a question: a watch that asked it would
        // key the radio five times a second.
        fakeAsync((async) {
          final watched = KenwoodSession(sink)..startUpdates();
          async.elapse(const Duration(seconds: 2));
          expect(sink.sent.where((c) => c == 'IF;').length, greaterThan(2), reason: 'the watch ran');
          expect(sink.sent, isNot(contains('TX;')));
          watched.teardown();
        });
      });

      test('teardown unkeys a radio the app keyed, first', () {
        // A teardown that forgets the unkey leaves the transmitter on the air
        // with nothing left to turn it off.
        session.startUpdates();
        session.setPtt(true);
        sink.sent.clear();
        session.teardown();
        expect(sink.sent.first, 'RX;');
      });

      test('an unkey that throws is sent again at teardown', () {
        // A session that forgot it keyed the moment it tried to unkey would
        // leave a radio whose unkey never went out keyed after the disconnect.
        session.startUpdates();
        session.setPtt(true);
        sink.failNextSend = true;
        expect(() => session.setPtt(false), throwsStateError);
        sink.sent.clear();
        session.teardown();
        expect(sink.sent.first, 'RX;');
      });

      // A TS-590SG set up for its mic sends the mic on a bare `TX;`, so a
      // recording played into its USB audio would never go out. And `TX1;`
      // on a radio whose reference nobody read might mean anything.
      test("with the computer's audio: DATA SEND where the entry says the radio has it, a bare TX; elsewhere", () {
        final ts590 = KenwoodSession(sink, dataSend: true);
        expect(ts590.switchesToComputerAudio, isTrue);
        ts590.setPttWithComputerAudio(true);
        ts590.setPttWithComputerAudio(false);
        expect(sink.sent, ['TX1;', 'RX;', 'IF;']);

        sink.sent.clear();
        expect(session.switchesToComputerAudio, isFalse);
        session.setPttWithComputerAudio(true);
        session.setPttWithComputerAudio(false);
        expect(sink.sent, ['TX;', 'IF;', 'RX;', 'IF;']);
      });

      test('a radio keyed with DATA SEND is unkeyed at teardown', () {
        final ts590 = KenwoodSession(sink, dataSend: true)..startUpdates();
        ts590.setPttWithComputerAudio(true);
        sink.sent.clear();
        ts590.teardown();
        expect(sink.sent.first, 'RX;');
      });

      test('only the TS-590SG entry says its TX1; is DATA SEND', () {
        final direct = [
          for (final variant in ts590sgModel.variants)
            if (variant.driver is KenwoodDriver) variant,
        ];
        expect(direct, isNotEmpty, reason: 'sanity');
        for (final variant in direct) {
          expect(variant.overrides[KenwoodDriver.dataSendKey], isTrue);
        }
        for (final model in [ts480Model, kenwoodGenericModel, elecraftGenericModel, kx2Model, kx3Model]) {
          for (final variant in model.variants) {
            expect(variant.overrides[KenwoodDriver.dataSendKey], isNull, reason: '${model.key} has no confirmed DATA SEND');
          }
        }
      });

      test('teardown sends no RX; on a radio the app never keyed', () {
        // An unkey from a session that never keyed would cut off the operator
        // transmitting from the radio's own mic.
        session.startUpdates();
        session.teardown();
        expect(sink.sent, isNot(contains('RX;')));
      });
    });

    test('a frequency and a mode arrive as readings, in kHz', () {
      receive('FA00014250000;MD2;');
      expect(sink.readings.first.freqKHz, 14250.0);
      expect(sink.readings.last.mode, 'USB');
    });

    test('a PC reply reports power upward', () {
      receive('PC100;');
      expect(sink.powers, [100]);
    });

    test('setPower sends PC, and startUpdates polls for it', () {
      session.setPower(75);
      expect(sink.sent, contains('PC075;'));

      sink.sent.clear();
      session.startUpdates();
      expect(sink.sent, contains('PC;'));
    });

    test('a command split across two chunks still reads', () {
      // Serial delivers arbitrary chunks; this is the residual buffer's whole
      // reason for existing.
      receive('FA000142');
      expect(sink.readings, isEmpty);
      receive('50000;');
      expect(sink.readings.single.freqKHz, 14250.0);
    });

    test('IF reports its frequency immediately, and no mode until the offset is known', () {
      // The safe half of the packet is usable from the first one. The unsafe
      // half waits for evidence.
      receive(
        'IF00014250000'
        '0000'
        '+00000'
        '2;',
      );
      expect(sink.readings.single.freqKHz, 14250.0);
      expect(sink.readings.single.mode, isNull, reason: 'nothing has confirmed where the mode lives yet');
      expect(session.modeOffset, isNull);
    });

    test('two IF packets agreeing against fresh MD answers settle the offset', () {
      const tail =
          '0000'
          '+00000'
          '2';
      // Each IF has to be matched against its OWN MD answer, or two packets
      // from a single reading would "agree" without proving anything.
      receive('MD2;IF00014250000$tail;');
      expect(session.modeOffset, isNull, reason: 'one sighting is a coincidence');

      receive('MD2;IF00014255000$tail;');
      expect(session.modeOffset, 21);

      // And from here IF alone carries the mode.
      sink.readings.clear();
      receive(
        'IF00014260000'
        '0000'
        '+00000'
        '3;',
      );
      expect(sink.readings.single.freqKHz, 14260.0);
      expect(sink.readings.single.mode, 'CW');
    });

    test('the transmit flag rides in IF, one place ahead of the mode', () {
      // Kenwood's `TX;` KEYS the radio — there is no readable transmit
      // status anywhere on the line — so this flag is the only way to ask,
      // and it is read against the same offset the mode is. Getting it from
      // an offset of its own would be a second unverified guess about a
      // layout this driver deliberately refuses to guess about once.
      const rx =
          '0000'
          '+0000'
          '0';
      const tx =
          '0000'
          '+0000'
          '1';
      receive(
        'MD2;IF00014250000$rx'
        '2;',
      );
      receive(
        'MD2;IF00014255000$rx'
        '2;',
      );
      expect(session.modeOffset, 21, reason: 'the offset has to be settled before the flag can be located');
      // Not from the packet that SETTLED the offset: that one is read with
      // the offset it had on arrival, which is none — the same rule the
      // mode itself follows here.
      expect(sink.txReports, isEmpty);

      receive(
        'IF00014255000$rx'
        '2;',
      );
      expect(sink.txReports, [false]);
      receive(
        'IF00014255000$tx'
        '2;',
      );
      expect(sink.txReports, [false, true]);
      receive(
        'IF00014255000$tx'
        '2;',
      );
      expect(sink.txReports, [false, true], reason: 'still transmitting is not news');
      receive(
        'IF00014255000$rx'
        '2;',
      );
      expect(sink.txReports, [false, true, false]);
    });

    group('a radio operating on VFO B', () {
      // A QMX's own packets, operating on VFO B in CW: the `1` after the mode
      // says B, and the poll's `FA;` is answered with VFO A, 112.5 kHz away.
      const ifOnB = 'IF00007030000     +00000000003100000 ;';
      const ifOnA = 'IF00007142500     +00000000003000000 ;';
      late KenwoodSession qmx;
      setUp(() => qmx = KenwoodSession(sink, declaredModeOffset: 27));
      void receiveQmx(String text) => qmx.handleData(Uint8List.fromList(ascii.encode(text)));

      test('reads one frequency, the one it is on, never alternating with VFO A', () {
        // Reported, the FA answer flips the VFO between the two on every
        // poll, and the logging panel takes each flip for a QSY that wipes
        // the callsign being typed.
        receiveQmx(ifOnB);
        for (var poll = 0; poll < 3; poll++) {
          receiveQmx('FA00007142500;MD3;$ifOnB');
        }
        expect(sink.readings.map((r) => r.freqKHz).whereType<double>().toSet(), {7030.0});
      });

      test('takes a pushed FB as the frequency, and FA again once back on A', () {
        receiveQmx(ifOnB);
        receiveQmx('FB00007031000;');
        expect(sink.readings.last.freqKHz, 7031.0);
        receiveQmx(ifOnA);
        final backOnA = sink.readings.length;
        receiveQmx('FB00007031000;FA00007143000;');
        expect(sink.readings.skip(backOnA).map((r) => r.freqKHz), [7143.0], reason: 'back on A, an FB answer is the VFO not in use');
      });

      test('is tuned on VFO B, the one the operator hears', () {
        receiveQmx(ifOnB);
        qmx.setFrequency(7025.0);
        receiveQmx(ifOnA);
        qmx.setFrequency(7140.0);
        expect(sink.sent, ['FB00007025000;', 'FA00007140000;']);
      });
    });

    group('split', () {
      // Listening on VFO A at 14.1425 MHz, transmitting on VFO B: the flag three characters past the
      // mode (P12), and FB is where the transmitter is.
      const splitOnA = 'IF00014142500     +00000000003001000 ;';
      const simplexOnA = 'IF00014142500     +00000000003000000 ;';
      late KenwoodSession radio;
      setUp(() => radio = KenwoodSession(sink, declaredModeOffset: 27));
      void receiveRadio(String text) => radio.handleData(Uint8List.fromList(ascii.encode(text)));

      test('IF says split, and the other VFO is asked where it transmits', () {
        receiveRadio(splitOnA);
        expect(sink.readings.last.split, isTrue);
        expect(sink.sent.last, 'FB;');
        receiveRadio('FB00014147500;');
        expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14147.5));
        expect(sink.readings.map((r) => r.freqKHz).whereType<double>().toSet(), {14142.5}, reason: 'the transmit VFO is never the dial');
      });

      // A and B name the radio's own VFOs, not their roles: a split set up at the radio listening on
      // B transmits on A, and saying so is what keeps A the radio's A on the operator's screen.
      test('IF on VFO B says the radio listens on B, and FA is where it transmits', () {
        receiveRadio('IF00014142500     +00000000003101000 ;');
        expect(sink.readings.last.listensOnB, isTrue);
        expect(sink.sent.last, 'FA;');
        receiveRadio(splitOnA);
        expect(sink.readings.last.listensOnB, isFalse);
      });

      test('simplex reads as split off, and the other VFO is no transmit frequency', () {
        receiveRadio(simplexOnA);
        receiveRadio('FB00014147500;');
        expect(sink.readings.where((r) => r.split != null).map((r) => r.split), [false]);
        expect(sink.readings.where((r) => r.txFreqKHz != null), isEmpty);
      });

      test('split goes out as the other VFO tuned, then transmitting on it; off as transmitting on the one heard', () {
        receiveRadio(simplexOnA);
        sink.sent.clear();
        radio.setSplit(14150);
        expect(sink.sent, ['FB00014150000;', 'FT1;', 'IF;']);
        sink.sent.clear();
        radio.setSplit(null);
        expect(sink.sent, ['FT0;', 'IF;']);
      });
    });

    test('an unlearned layout says nothing about transmitting', () {
      // The flag is located by the mode offset, so before that is settled
      // there is no character to read — and reading one anyway would report
      // a digit out of the clarifier offset as the PTT, which decides
      // whether an antenna relay may move.
      receive(
        'IF00014250000'
        '0000'
        '+0000'
        '1'
        '2;',
      );
      expect(session.modeOffset, isNull);
      expect(sink.txReports, isEmpty);
    });

    test('an IF with no MD before it teaches nothing', () {
      // Mutation check: drop the `_pendingModeCode = null` and this passes
      // while the offset gets confirmed by evidence that was never fresh.
      const tail =
          '0000'
          '+00000'
          '2';
      receive('MD2;IF00014250000$tail;');
      receive('IF00014255000$tail;');
      expect(session.modeOffset, isNull, reason: 'the second packet was never matched against a reading of its own');
    });

    test('disagreeing sightings restart the count rather than averaging', () {
      // A layout that looks like one offset once and another the next time is
      // not a layout we have understood.
      receive(
        'MD2;IF00014250000'
        '0000'
        '+00000'
        '2;',
      );
      receive(
        'MD3;IF00014250000'
        '0003'
        '+00000'
        '9;',
      );
      expect(session.modeOffset, isNull);
    });

    test('writes go out in the radio\'s own shapes', () {
      session.setFrequency(14250.0);
      session.setMode('CW');
      expect(sink.sent, ['FA00014250000;', 'MD3;']);
    });

    group('the DATA submode', () {
      late KenwoodSession ts590;
      setUp(() => ts590 = KenwoodSession(sink, dataMode: true));
      void receive590(String text) => ts590.handleData(Uint8List.fromList(ascii.encode(text)));

      // `MD` has no FT8 or DATA-USB code: without `DA1;` the rig stays in
      // whatever mode a band recall brought back, and the log takes that.
      test('a data mode is its base mode with DA1', () {
        ts590.setMode('DATA-USB');
        expect(sink.sent, ['MD2;', 'DA1;']);
      });

      test('plain USB switches it off, so a rig left in USB-DATA does not stay there', () {
        ts590.setMode('USB');
        expect(sink.sent, ['MD2;', 'DA0;']);
      });

      test('CW has no DATA submode to state', () {
        ts590.setMode('CW');
        expect(sink.sent, ['MD3;']);
      });

      // `MD2;` never says DATA; reported alone, a rig running FT8 in USB-DATA
      // would log USB.
      test('USB with DA1 reports as DATA-USB, and back to USB with DA0', () {
        receive590('MD2;DA1;');
        expect(sink.readings.last, const VfoReading(mode: 'DATA-USB'));
        receive590('DA0;');
        expect(sink.readings.last, const VfoReading(mode: 'USB'));
      });

      // The poll's `MD` answer arrives before its `DA`. Reported against the
      // flag from before the set, it says USB, and the log loses the FT8 it
      // was just told.
      test('a data mode just set is reported as set, before the radio confirms it', () {
        ts590.setMode('DATA-USB');
        receive590('MD2;');
        expect(sink.readings.last, const VfoReading(mode: 'DATA-USB'));
      });

      test('is polled with everything else', () {
        fakeAsync((async) {
          ts590.startUpdates();
          sink.sent.clear();
          async.elapse(const Duration(seconds: 30));
          expect(sink.sent, contains('DA;'));
          expect(sink.sent.indexOf('DA;'), lessThan(sink.sent.indexOf('MD;')), reason: 'MD is reported against the flag DA reads');
          ts590.stopUpdates();
        });
      });

      // A radio without it gets the base mode and nothing else: DA on a K4
      // is its digital-audio command, and elsewhere a refused question.
      test('a radio without it is still put in the base mode', () {
        session.setMode('DATA-USB');
        expect(sink.sent, ['MD2;']);
      });
    });

    test('a session polls, so it reports a poll cadence rather than claiming to push', () {
      // Smart VFO Snap uses this to tell a settled VFO from an unasked one.
      expect(session.expectedUpdateInterval, isNotNull);
      expect(session.expectedUpdateInterval, session.pollInterval);
    });

    test('a declared offset is used from the very first packet', () {
      // What a SPECIFIC radio built on this driver gets: its definition
      // already knows the layout, so nothing has to be worked out.
      final known = KenwoodSession(sink, declaredModeOffset: 21)..startUpdates();
      known.handleData(
        Uint8List.fromList(
          ascii.encode(
            'IF00014250000'
            '0000'
            '+00000'
            '2;',
          ),
        ),
      );

      expect(sink.readings.single.mode, 'USB', reason: 'no learning period for a radio we already know');
      expect(known.modeOffset, 21);
      expect(sink.diagnostics, contains('IF mode offset 21 (declared)'));
    });

    test('a declared offset the radio contradicts is reported, not trusted silently', () {
      // The reason declaring one does not switch the checking off: a wrong
      // entry in OUR table reports the wrong mode forever, and this is the
      // only place that could ever notice. It reaches a developer through the
      // row's devMode line rather than needing the radio on a bench.
      final wrong = KenwoodSession(sink, declaredModeOffset: 15);
      wrong.handleData(
        Uint8List.fromList(
          ascii.encode(
            'MD2;IF00014250000'
            '0000'
            '+00000'
            '2;',
          ),
        ),
      );

      expect(sink.diagnostics, contains('IF mode offset 15 declared, radio says 21'));
    });

    test('a contradicted declaration stops being read, rather than reporting a wrong mode forever', () {
      // The trap the previous test cannot spring: its wrong index holds a
      // character that is no mode at all, so parsing there fails safe. Here
      // index 14 holds '1' — LSB, perfectly valid — while the radio's own
      // answer is USB. Keep reading at the declared index and every later
      // packet reports LSB, silently, for the whole connection.
      final wrong = KenwoodSession(sink, declaredModeOffset: 14);
      wrong.handleData(
        Uint8List.fromList(
          ascii.encode(
            'MD2;IF00014250000'
            '0001'
            '+00000'
            '2;',
          ),
        ),
      );

      expect(sink.diagnostics, contains('IF mode offset 14 declared, radio says 21'));
      expect(sink.readings.last.mode, 'USB', reason: 'the wrong reading is corrected from where the radio says the mode is');

      // A further packet with no fresh MD to lean on: mode now comes from
      // MD; alone, which is slower and right, rather than from an index the
      // radio has already contradicted.
      wrong.handleData(
        Uint8List.fromList(
          ascii.encode(
            'IF00014250000'
            '0001'
            '+00000'
            '2;',
          ),
        ),
      );
      expect(sink.readings.last.mode, isNull, reason: 'nothing is read at the discredited index');
    });

    test('a contradiction is reported once, and policing then stops', () {
      // The layout does not change mid-session, so re-deciding it on every
      // packet forever would add nothing — and it writes through to the row.
      final known = KenwoodSession(sink, declaredModeOffset: 15);
      for (var i = 0; i < 4; i++) {
        known.handleData(
          Uint8List.fromList(
            ascii.encode(
              'MD2;IF00014250000'
              '0000'
              '+00000'
              '2;',
            ),
          ),
        );
      }
      expect(sink.diagnostics.where((d) => d!.contains('radio says')), hasLength(1));
    });

    test('a nonsense declared offset is ignored rather than trusted', () {
      // Below the frequency field it could only ever be pointing at a digit.
      final type = EquipmentRegistry().typeFor('kenwood-serial')!;
      final session = type.driver.createSession(sink, {KenwoodDriver.ifModeOffsetKey: 3}) as KenwoodSession;
      expect(session.declaredModeOffset, isNull);
    });

    test('the QMX, QCX and FX-4CR pin the layout the driver would otherwise spend a connection learning', () {
      // The override has to travel through driverConfig() to reach the
      // session: a pinned offset that never arrives costs nothing visible —
      // the radio is simply read the slow way — so nothing else here would
      // notice it going missing. The FX-4CR carries the QMX's pin because
      // that is the entry its operators proved this radio on, as does the QCX.
      for (final key in ['qmx-serial', 'qcx-serial', 'fx4cr-serial']) {
        final type = EquipmentRegistry().typeFor(key)!;
        final session = type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
        expect(session.declaredModeOffset, 27, reason: key);
      }
    });

    test('the KX2 and KX3 pin the same layout, and the generic Elecraft entry pins none', () {
      // The pin is the ONLY thing separating a named Elecraft from the
      // generic one — same driver, same transport, same baud rate. Drop it
      // and both named entries become duplicates that nothing distinguishes,
      // while still connecting, so no other test here would notice.
      for (final key in ['kx2-serial', 'kx3-serial']) {
        final type = EquipmentRegistry().typeFor(key)!;
        final session = type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
        expect(session.declaredModeOffset, 27, reason: '$key pins the offset both radios were seen using');
      }

      // The rest of the Elecraft line has not been seen, and an offset
      // asserted for a radio nobody has run is the mistake the check in the
      // driver exists to catch rather than one to ship.
      final generic = EquipmentRegistry().typeFor('elecraft-serial')!;
      final session = generic.driver.createSession(sink, generic.driverConfig(const {})) as KenwoodSession;
      expect(session.declaredModeOffset, isNull);
    });

    test('the driver declares its offset key, so a radio definition may override it', () {
      // The registry self-check refuses an override of a key no transport or
      // driver recognizes, so without this a specific radio pinning its
      // layout would fail a test rather than silently doing nothing.
      expect(const KenwoodDriver().recognizedConfigKeys, contains(KenwoodDriver.ifModeOffsetKey));
    });

    test('line noise does not throw out of the stream callback', () {
      // A noise byte becomes a replacement character in FRONT of a good
      // command; on a serial line beside a transmitting rig that is expected.
      session.handleData(Uint8List.fromList([0xFF, ...ascii.encode('FA00014250000;')]));
      expect(sink.readings.single.freqKHz, 14250.0);
    });
  });

  group('the Lab599 TX-500 line', () {
    late _FakeSink sink;

    setUp(() => sink = _FakeSink());

    KenwoodSession sessionFor(String typeKey) {
      final type = EquipmentRegistry().typeFor(typeKey)!;
      return type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
    }

    void receive(KenwoodSession session, String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));

    test('every TX-500 entry pins the LAB599 mode table, through driverConfig', () {
      // Without the pin the radio reads as a plain Kenwood: its DIG reports
      // as RTTY, a mode it does not have, and nothing fails.
      for (final key in ['tx500-serial', 'tx500mp-serial', 'tx500mp-bluetooth']) {
        expect(sessionFor(key).modeDialect, KenwoodModeDialect.lab599, reason: key);
      }
    });

    test('MD6 is DIG on the TX-500, and RTTY on any other Kenwood', () {
      final lab599 = sessionFor('tx500mp-serial');
      receive(lab599, 'MD6;');
      expect(sink.readings.last.mode, 'DATA-USB');

      sink.readings.clear();
      final kenwood = sessionFor('kenwood-serial');
      receive(kenwood, 'MD6;');
      expect(sink.readings.last.mode, 'RTTY');
    });

    test('the mode table offers DIG and no RTTY', () {
      final type = EquipmentRegistry().typeFor('tx500mp-serial')!;
      final modes = type.driver.settableModes(type.driverConfig(const {}));
      expect(modes, contains('DATA-USB'));
      expect(modes, isNot(contains('RTTY')));
      expect(modes, isNot(contains('RTTY-R')));
    });

    test('only a TX-500 is asked for its ID', () {
      // ID tells the radio's two CAT protocols apart. Asking it of the rest of
      // the line would add a question every Kenwood answers and nothing reads.
      final lab599 = sessionFor('tx500mp-serial');
      lab599.startUpdates();
      expect(sink.sent, contains('ID;'));

      sink.sent.clear();
      sessionFor('kenwood-serial').startUpdates();
      expect(sink.sent, isNot(contains('ID;')));
    });

    test('a TX-500 asks its ID until it answers, and then no more', () {
      // An ID; sent before the operator hands CAT to the LiNK500MP goes
      // unanswered. Asked once, the session runs without PT, VL or DIG.
      fakeAsync((async) {
        final session = sessionFor('tx500mp-serial');
        session.startUpdates();
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent, contains('ID;'));

        receive(session, 'ID505;');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent, contains('FA;'), reason: 'still polling');
        expect(sink.sent, isNot(contains('ID;')));
        session.teardown();
      });
    });

    test('DIG goes out as MD6 only on the LAB599 protocol', () {
      // On TS-2000 the radio refuses MD6, which would leave it in whatever
      // mode it was in. Its USB base is what a radio without DIG gets.
      final session = sessionFor('tx500mp-serial');
      session.startUpdates();

      sink.sent.clear();
      session.setMode('DATA-USB');
      expect(sink.sent, ['MD2;'], reason: 'the radio has not said which protocol it is on yet');

      receive(session, 'ID505;');
      sink.sent.clear();
      session.setMode('DATA-USB');
      expect(sink.sent, ['MD6;']);

      session.startUpdates();
      receive(session, 'ID019;');
      sink.sent.clear();
      session.setMode('DATA-USB');
      expect(sink.sent, ['MD2;'], reason: 'ID019 is the TS-2000 protocol');
    });

    test('the original TX-500 answers ID500, and that is LAB599 too', () {
      final session = sessionFor('tx500-serial');
      session.startUpdates();
      receive(session, 'ID500;');
      sink.sent.clear();
      session.setMode('DATA-USB');
      expect(sink.sent, ['MD6;']);
    });

    test('a mode the TX-500 has no code for sends nothing', () {
      final session = sessionFor('tx500mp-serial');
      session.startUpdates();
      receive(session, 'ID505;');
      sink.sent.clear();
      session.setMode('RTTY');
      expect(sink.sent, isEmpty);
    });

    test('a learned IF offset reads DIG from the LAB599 table too', () {
      // The IF path has its own lookup: miss the dialect there and a learned
      // offset reports RTTY on every packet after the MD answers that taught it.
      final session = sessionFor('tx500mp-serial');
      const tail =
          '0000'
          '+00000'
          '6';
      receive(session, 'MD6;IF00014074000$tail;');
      receive(session, 'MD6;IF00014075000$tail;');
      expect(session.modeOffset, 21);
      sink.readings.clear();
      receive(session, 'IF00014076000$tail;');
      expect(sink.readings.single.mode, 'DATA-USB');
    });

    group('GPS sentences interleaved by the LiNK500MP', () {
      // A sentence holds no `;`, so framed as CAT it fuses with the command
      // after it — `$GPRMC,…\r\nFA…;` reads as a `GP` command and the
      // frequency is lost, on every GPS fix, with nothing logged.
      const rmc =
          r'$GPRMC,123519,A,4807.038,N,01131.000,E,022.4,084.4,230394,003.1,W*6A'
          '\r\n';

      test('are dropped, so the command after one still reads', () {
        final session = sessionFor('tx500mp-ble');
        receive(session, '${rmc}FA00014074000;');
        expect(sink.readings.single.freqKHz, 14074.0);
      });

      test('are dropped when a read splits one, or the command it sits in front of', () {
        final session = sessionFor('tx500mp-bluetooth');
        receive(session, 'FA0001${rmc.substring(0, 20)}');
        receive(session, rmc.substring(20, 50));
        receive(session, '${rmc.substring(50)}4074000;');
        expect(sink.readings.single.freqKHz, 14074.0);
      });

      test('a stray dollar sign with no line end holds nothing up', () {
        // Waiting for a line end that never comes would park every command
        // behind it in the residual for good.
        final session = sessionFor('tx500mp-serial');
        receive(
          session,
          r'$'
          '${'x' * 90}FA00014074000;',
        );
        expect(sink.readings.single.freqKHz, 14074.0);
      });

      test('a stray dollar sign never swallows the replies behind it', () {
        // No sentence holds a `;`, so one ends a would-be sentence: read on to
        // the next GPS fix's line end, a noise `$` takes every reply before it.
        final session = sessionFor('tx500mp-serial');
        receive(session, '\$FA00014074000;MD2;$rmc');
        expect(sink.readings.first.freqKHz, 14074.0);
        expect(sink.readings.last.mode, 'USB');
      });

      test('only the TX-500 line drops them: a dollar sign is CAT on the K4', () {
        // The K4 marks its sub receiver with `$`. Filtered, its `MD$2;` sub
        // report would come out as `MD2;`, the main receiver's.
        expect(AsciiCatFramer().add(r'MD$2;'), [const AsciiCatCommand('MD', r'$2')]);
      });
    });

    group('power', () {
      test('PC is a share of the rated output, not watts', () {
        // Read as watts, a TX-500 at full power shows 100 W.
        final session = sessionFor('tx500mp-ble');
        receive(session, 'FA00014074000;PC100;PC055;');
        expect(sink.powers, [10, 5.5]);
      });

      test('on 6 m the rated output is 7 W', () {
        final session = sessionFor('tx500mp-serial');
        receive(session, 'FA00050313000;PC100;');
        expect(sink.powers, [7]);
      });

      test('a set goes out as a share, inside the 10–100 the radio takes, and is read back', () {
        // Sent as watts, 5 W is PC005: below 10, which the radio ignores.
        final session = sessionFor('tx500mp-ble');
        receive(session, 'FA00014074000;');
        session.setPower(5);
        session.setPower(0.5);
        session.setPower(20);
        expect(sink.sent, ['PC050;', 'PC;', 'PC010;', 'PC;', 'PC100;', 'PC;']);
      });

      test('the entries cap the power control at the radio\'s 10 W', () {
        for (final key in ['tx500-serial', 'tx500mp-serial', 'tx500mp-ble']) {
          expect(EquipmentRegistry().typeFor(key)!.driverConfig(const {})['maxWatts'], 10, reason: key);
        }
      });
    });

    group('meters', () {
      // The TX flag sits one character ahead of the mode.
      const txInfo = 'IF00014074000${'0000+00001'}2;';
      const rxInfo = 'IF00014074000${'0000+00000'}2;';

      // Learns the IF offset, then reports the radio keyed.
      void keyed(KenwoodSession session) {
        receive(session, 'FA00014074000;ID505;');
        for (final freq in ['00014074000', '00014075000']) {
          receive(session, 'MD2;IF$freq${'0000+00000'}2;');
        }
        receive(session, txInfo);
      }

      setUp(() {
        final json = File('lib/services/cat/drivers/info/lab599/tx500.json').readAsStringSync();
        MeterCalibrations.instance.setForTesting({'lab599/tx500': MeterCalibration.fromJson(jsonDecode(json) as Map<String, dynamic>)});
        addTearDown(() => MeterCalibrations.instance.setForTesting({}));
      });

      test('the TX-500 entries read the S-meter, power out and volts', () {
        // Its file has no RM tables, so RM is never asked.
        for (final key in ['tx500-serial', 'tx500mp-serial', 'tx500mp-ble']) {
          final type = EquipmentRegistry().typeFor(key)!;
          expect(type.driver.telemetryMetersWith(type.driverConfig(const {})), {
            RadioMeter.signalDbm,
            RadioMeter.powerOut,
            RadioMeter.supplyVolts,
          }, reason: key);
        }
        final kenwood = EquipmentRegistry().typeFor('kenwood-serial')!;
        expect(kenwood.driver.telemetryMetersWith(kenwood.driverConfig(const {})), isEmpty);
      });

      test('keyed, SM0 is read as power out on the calibration file\'s scale, and VL as volts', () {
        fakeAsync((async) {
          final session = sessionFor('tx500mp-ble');
          keyed(session);
          expect(sink.sent, containsAllInOrder(['SM0;', 'VL;', 'PT;', 'IF;']), reason: 'the PT or IF after SM is what confirms it');
          expect(sink.sent, isNot(contains(startsWith('RM'))), reason: 'RM changes the meter on the radio');

          receive(session, 'SM00015;VL11.7 ;$txInfo');
          expect(sink.meterReports, [(RadioMeter.supplyVolts, 11.7), (RadioMeter.powerOut, 5.0)]);
          session.teardown();
        });
      });

      test('receiving, SM0 is the S-meter, on the strength table with S9 at 15 dots', () {
        final session = sessionFor('tx500mp-ble');
        receive(session, 'ID505;');
        for (final freq in ['00014074000', '00014075000']) {
          receive(session, 'MD2;IF$freq${'0000+00000'}2;');
        }
        receive(session, 'SM00015;$rxInfo');
        expect(sink.meterReports, [(RadioMeter.signalDbm, kenwoodS9Dbm)]);
      });

      test('an SM answer while receiving is the S-meter, and is not reported as power', () {
        // Even when the PT after it finds the radio keyed: held while
        // receiving, an S9 would open the over as its first power-out.
        final session = sessionFor('tx500mp-ble');
        receive(session, 'ID505;SM00015;PT1;');
        expect(sink.meterReports, isEmpty);
      });

      test('an SM answer the next IF finds unkeyed is the S-meter, and is not reported as power', () {
        // Reported, an S9 would stand on the strip as power out for the
        // meter linger after every over the radio unkeyed mid-cycle.
        fakeAsync((async) {
          final session = sessionFor('tx500mp-ble');
          keyed(session);
          receive(session, 'SM00015;$rxInfo');
          expect(sink.meterReports, isEmpty);
          session.teardown();
        });
      });

      test('in DIG, where IF goes unanswered, PT still sees the radio keyed and confirms its meter', () {
        // Lab599's reference: IF cannot read the status in Data mode. Watched
        // through IF alone, an FT8 over is never seen, and never metered.
        fakeAsync((async) {
          final session = sessionFor('tx500mp-ble');
          session.startUpdates();
          receive(session, 'FA00014074000;MD6;ID505;');
          async.elapse(const Duration(seconds: 1));
          expect(sink.sent, contains('PT;'), reason: 'asked while receiving, or keying is never seen');

          receive(session, 'PT1;');
          expect(sink.txReports, [true]);
          sink.sent.clear();
          async.elapse(const Duration(seconds: 1));
          expect(sink.sent, containsAllInOrder(['SM0;', 'PT;']));

          receive(session, 'SM00030;PT1;');
          expect(sink.meterReports, [(RadioMeter.powerOut, 10.0)]);
          receive(session, 'SM00015;PT0;');
          expect(sink.meterReports, hasLength(1), reason: 'answered after the unkey, SM is the S-meter');
          expect(sink.txReports, [true, false]);
          session.teardown();
        });
      });

      test('only an entry with meters counts their reads in its placeholder cadence', () {
        // Every Kenwood shares the driver: counted for all, a generic Kenwood
        // at 9600 shows a slower default than it runs at.
        final kenwood = EquipmentRegistry().typeFor('kenwood-serial')!;
        expect(kenwood.defaultTelemetryIntervalFor(const {'baudRate': 9600}), kTelemetryInterval);
        final tx500 = EquipmentRegistry().typeFor('tx500mp-serial')!;
        expect(
          tx500.defaultTelemetryIntervalFor(const {'baudRate': 9600}),
          telemetryFloor(cycleBytes: kenwoodTxWatchBytes + kenwoodSMeterBytes + lab599PttBytes + lab599VoltsBytes, baudRate: 9600),
        );
      });

      test('the TS-2000 protocol, which has no VL or PT, is not asked for either', () {
        fakeAsync((async) {
          final session = sessionFor('tx500mp-ble');
          keyed(session);
          sink.sent.clear();
          receive(session, 'ID019;');
          async.elapse(const Duration(seconds: 1));
          expect(sink.sent, contains('SM0;'));
          expect(sink.sent, isNot(contains('VL;')));
          expect(sink.sent, isNot(contains('PT;')));
          session.teardown();
        });
      });
    });
  });

  group('Kenwood meters', () {
    late _FakeSink sink;

    // The TX flag sits one character ahead of the mode.
    const txInfo = 'IF00014074000${'0000+00001'}2;';
    const rxInfo = 'IF00014074000${'0000+00000'}2;';

    setUp(() {
      sink = _FakeSink();
      MeterCalibrations.instance.setForTesting({
        for (final name in ['ts-480sat', 'ts-480hx', 'ts-590s', 'ts-2000'])
          'kenwood/$name': MeterCalibration.fromJson(
            jsonDecode(File('lib/services/cat/drivers/info/kenwood/$name.json').readAsStringSync()) as Map<String, dynamic>,
          ),
        'rgo/rgo-one': MeterCalibration.fromJson(jsonDecode(File('lib/services/cat/drivers/info/rgo/rgo-one.json').readAsStringSync()) as Map<String, dynamic>),
      });
      addTearDown(() => MeterCalibrations.instance.setForTesting({}));
    });

    KenwoodSession sessionFor(String typeKey, {Map<String, dynamic> config = const {}}) {
      final type = EquipmentRegistry().typeFor(typeKey)!;
      return type.driver.createSession(sink, type.driverConfig(config)) as KenwoodSession;
    }

    void receive(KenwoodSession session, String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));

    // Learns the IF offset — the transmit flag is read against it — while
    // receiving.
    void learned(KenwoodSession session) {
      receive(session, 'FA00014074000;');
      for (final freq in ['00014074000', '00014075000']) {
        receive(session, 'MD2;IF$freq${'0000+00000'}2;');
      }
    }

    test('the TS-480s and the TS-590SG read every meter their files scale; a generic Kenwood none', () {
      // A generic entry cannot know whose scale applies, and an invented
      // SWR would be measured against the threshold the operator is warned at.
      for (final key in ['ts480-serial', 'ts480hx-serial', 'ts590sg-serial', 'ts2000-serial']) {
        final type = EquipmentRegistry().typeFor(key)!;
        expect(type.driver.telemetryMetersWith(type.driverConfig(const {})), {
          RadioMeter.signalDbm,
          RadioMeter.powerOut,
          RadioMeter.swr,
          RadioMeter.alc,
          RadioMeter.compression,
        }, reason: key);
      }
      final kenwood = EquipmentRegistry().typeFor('kenwood-serial')!;
      expect(kenwood.driver.telemetryMetersWith(kenwood.driverConfig(const {})), isEmpty);
    });

    test('keyed, a TS-480 reads SM0 as power and a bare RM as the selected meter, and never selects one', () {
      fakeAsync((async) {
        final session = sessionFor('ts480-serial')..startUpdates();
        learned(session);
        receive(session, txInfo);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, containsAllInOrder(['SM0;', 'RM;', 'IF;']), reason: 'the IF after them is what confirms them');
        // `RM1;` would switch the operator's own meter to SWR.
        expect(sink.sent.where((c) => c.startsWith('RM')), everyElement('RM;'));

        receive(session, 'SM00010;RM10004;$txInfo');
        expect(sink.meterReports, [(RadioMeter.powerOut, 50.0), (RadioMeter.swr, 1.5)]);
        session.teardown();
      });
    });

    test('the HX reads the same dots as twice the SAT\'s watts', () {
      // One entry for both would show an HX at full power as 100 W.
      fakeAsync((async) {
        final session = sessionFor('ts480hx-serial');
        learned(session);
        receive(session, '${txInfo}SM00020;$txInfo');
        expect(sink.meterReports, [(RadioMeter.powerOut, 200.0)]);
      });
    });

    test('receiving, SM0 is the S-meter in dBm and RM is not asked', () {
      fakeAsync((async) {
        final session = sessionFor('ts480-serial')..startUpdates();
        learned(session);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, contains('SM0;'));
        // The TS-590S answers ALC while receiving, during voice-memory
        // recording: read then, it would stand on the strip as the over's.
        expect(sink.sent, isNot(contains('RM;')));

        receive(session, 'SM00011;$rxInfo');
        expect(sink.meterReports, [(RadioMeter.signalDbm, kenwoodS9Dbm)], reason: 'S9 at 11 of the TS-480\'s 20 bars');
        session.teardown();
      });
    });

    test('the RGO ONE reads its S-meter on its own 0-15 and no transmit meter', () {
      // Its `RM1` is ALC, a Kenwood's SWR: read through a Kenwood table, a
      // healthy ALC would stand on the strip as an SWR the operator is
      // warned at. And what its `SM0;` reads keyed is unpublished.
      fakeAsync((async) {
        final type = EquipmentRegistry().typeFor('rgo-one-serial')!;
        expect(type.driver.telemetryMetersWith(type.driverConfig(const {})), {RadioMeter.signalDbm});

        final session = sessionFor('rgo-one-serial')..startUpdates();
        learned(session);
        receive(session, 'SM00009;$rxInfo');
        expect(sink.meterReports, [(RadioMeter.signalDbm, kenwoodS9Dbm)], reason: 'S9 at 9: S1-S9 then +10 to +60 fill its 15 steps');

        receive(session, txInfo);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, isNot(contains('RM;')));
        receive(session, 'SM00010;RM10004;$txInfo');
        expect(sink.meterReports, hasLength(1));
        session.teardown();
      });
    });

    test('an S-meter reading the next IF finds keyed is dropped, and so is power the next IF finds unkeyed', () {
      // SM0 answers with whichever the radio is doing when it reads it, so a
      // reading taken across a key or unkey is the other meter's.
      final session = sessionFor('ts480-serial');
      learned(session);
      receive(session, 'SM00015;$txInfo');
      receive(session, 'SM00015;RM10004;$rxInfo');
      expect(sink.meterReports, isEmpty);
    });

    test('an RM answered while receiving is not reported', () {
      final session = sessionFor('ts590sg-serial');
      learned(session);
      receive(session, 'RM30030;$rxInfo');
      expect(sink.meterReports, isEmpty);
    });

    test('a TS-590SG\'s RM answers all three meters, each on its own table', () {
      final session = sessionFor('ts590sg-serial');
      learned(session);
      // 17 dots is 50 W on the TS-590's curve, not the 57 W a straight
      // line to 30 would make it.
      receive(session, '${txInfo}SM00017;RM10006;RM20015;RM30030;$txInfo');
      expect(sink.meterReports, [(RadioMeter.powerOut, 50.0), (RadioMeter.swr, 1.5), (RadioMeter.compression, 15.0), (RadioMeter.alc, 1.0)]);
    });

    test('a TS-2000\'s RM answers the one meter its panel shows, and only that one is reported', () {
      fakeAsync((async) {
        final session = sessionFor('ts2000-serial')..startUpdates();
        learned(session);
        receive(session, txInfo);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, containsAllInOrder(['SM0;', 'RM;', 'IF;']));

        receive(session, 'SM00015;RM30010;$txInfo');
        expect(sink.meterReports, [(RadioMeter.powerOut, 50.0), (RadioMeter.alc, 0.5)]);
        session.teardown();
      });
    });

    test('the capture asks a generic Kenwood for its raw meters and shows them, converting nothing', () {
      // How a table gets built for a radio that has none yet.
      fakeAsync((async) {
        final session = sessionFor('kenwood-serial', config: const {KenwoodDriver.meterCaptureKey: true})..startUpdates();
        learned(session);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, contains('SM0;'));
        receive(session, 'SM00007;$txInfo');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent, containsAllInOrder(['SM0;', 'RM;']));
        receive(session, 'SM00012;RM30004;$txInfo');

        expect(sink.diagnostics, contains('TX SM=12 RM3=4'));
        // A radio answering in another shape (an Elecraft's four-digit SM,
        // a TS-2000 with no meter selected) is exactly what a capture is
        // run to find out; dropped, it looks like a radio that never answered.
        receive(session, 'SM0035;RM00000;');
        expect(sink.diagnostics.last, 'TX SM="0035" RM3=4 RM="00000"');
        expect(sink.meterReports, isEmpty);
        session.teardown();
      });
    });

    test('a TS-480 counts its S-meter, and keyed its RM, in its placeholder cadence', () {
      final ts480 = EquipmentRegistry().typeFor('ts480-serial')!;
      expect(
        ts480.defaultTelemetryIntervalFor(const {'baudRate': 9600}),
        telemetryFloor(cycleBytes: kenwoodTxWatchBytes + kenwoodSMeterBytes + kenwoodMeterReadBytes, baudRate: 9600),
      );
    });
  });

  group('Kenwood power', () {
    test('the TS-480HX is set up to its 200 W; the SAT, and any entry naming no rating, stop at 100', () {
      // Clamped at 100 for all, an HX operator asking for 150 W gets 100
      // with nothing saying so.
      for (final (key, sent) in [('ts480hx-serial', 'PC150;'), ('ts480-serial', 'PC100;'), ('kenwood-serial', 'PC100;')]) {
        final sink = _FakeSink();
        final type = EquipmentRegistry().typeFor(key)!;
        (type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession).setPower(150);
        expect(sink.sent, [sent], reason: key);
      }
    });

    test('the RGO ONE stops at its 50 W', () {
      // Past its `PC050` ceiling the radio is asked for power it cannot make.
      final sink = _FakeSink();
      final type = EquipmentRegistry().typeFor('rgo-one-serial')!;
      (type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession).setPower(100);
      expect(sink.sent, ['PC050;']);
    });
  });

  test('the paddle cutting off a long message, seen in IF, stops the rest going out', () {
    // The radio empties its `KY` buffer under the paddle and says nothing;
    // only its transmit flag shows the message stopped. Without this, the
    // next 24 characters go out on the queue's timer, seconds after the
    // operator took over — the rest of a CQ keyed into their QSO.
    fakeAsync((async) {
      final sink = _FakeSink();
      final type = EquipmentRegistry().typeFor('rgo-one-serial')!;
      final session = type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
      void receive(String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));
      receive('KS020;');
      for (final freq in ['00014074000', '00014075000']) {
        receive('MD3;IF$freq${'0000+00000'}3;');
      }
      List<String> keyed() => [
        for (final c in sink.sent)
          if (c.startsWith('KY ')) c,
      ];

      session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV N0DEV K');
      expect(keyed(), hasLength(1));
      receive('IF00014075000${'0000+00001'}3;');
      async.elapse(const Duration(seconds: 2));
      for (var poll = 0; poll < 20; poll++) {
        receive('IF00014075000${'0000+00000'}3;');
        async.elapse(const Duration(milliseconds: 200));
      }
      async.elapse(const Duration(seconds: 30));

      expect(keyed(), hasLength(1), reason: 'the second chunk never goes out');
      expect(sink.sent.last, 'KY0;', reason: 'stopped as Escape stops it, in case the radio only paused');
      expect(session.cwSending, isFalse);
      // Heard after the end, a CQ repeat's countdown would flash up before
      // the break-in cancelled it.
      expect(sink.cwEvents, ['start', 'break-in', 'end']);
    });
  });

  test('a message asks the keyer speed again, and a knob turned since connect keeps its first chunk from being judged', () {
    // Turned up from 20 to 28 after connect, the radio finishes the first
    // chunk about 3.5 s before the timer paced at 20, and stands unkeyed
    // waiting for the next — long enough to pass for a paddle, and cut the
    // CQ off with nobody touching anything.
    fakeAsync((async) {
      final sink = _FakeSink();
      final type = EquipmentRegistry().typeFor('rgo-one-serial')!;
      final session = type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
      void receive(String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));
      receive('KS020;');
      for (final freq in ['00014074000', '00014075000']) {
        receive('MD3;IF$freq${'0000+00000'}3;');
      }
      sink.sent.clear();

      session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV N0DEV K');
      expect(sink.sent.first, 'KS;', reason: 'asked before the first chunk goes out');
      receive('KS028;');
      receive('IF00014075000${'0000+00001'}3;');
      async.elapse(const Duration(seconds: 8));
      for (var poll = 0; poll < 20; poll++) {
        receive('IF00014075000${'0000+00000'}3;');
        async.elapse(const Duration(milliseconds: 200));
      }
      async.flushTimers();

      expect(sink.sent.where((c) => c.startsWith('KY ')), hasLength(2), reason: 'the rest of the CQ goes out');
      expect(sink.cwEvents, isNot(contains('break-in')));
    });
  });

  // One Monitor slider whose meaning follows the mode, on a driver whose `ML`
  // runs 0–9, 0–20, 0–60 or 0–255 by model, with the same three digits in
  // every answer. Read on the wrong range, or as the sidetone on a radio
  // whose `ML` is not, the slider moves while the operator hears nothing
  // change.
  group('the transmit monitor', () {
    late _FakeSink sink;
    setUp(() => sink = _FakeSink());

    KenwoodSession entry(String key) {
      final type = EquipmentRegistry().typeFor(key)!;
      return type.driver.createSession(sink, type.driverConfig(const {})) as KenwoodSession;
    }

    void receive(KenwoodSession session, String text) => session.handleData(Uint8List.fromList(ascii.encode(text)));

    test('each entry the references cover pins its own range, and no other is asked', () {
      // A TS-590SG read on the TS-480's 0–9 shows a half-way level as full;
      // a TX-500 or a generic Kenwood has no `ML` any reference vouches for.
      final pinned = {
        'ts590sg-serial': KenwoodMonitorDialect.ts590sg,
        'ts480-serial': KenwoodMonitorDialect.ts480,
        'ts480hx-serial': KenwoodMonitorDialect.ts480,
        'ts2000-serial': KenwoodMonitorDialect.ts480,
        'kx2-serial': KenwoodMonitorDialect.elecraft,
        'kx3-serial': KenwoodMonitorDialect.elecraft,
        'k3-serial': KenwoodMonitorDialect.elecraft,
        'k3s-serial': KenwoodMonitorDialect.elecraft,
        'kenwood-serial': null,
        'elecraft-serial': null,
        'tx500-serial': null,
        'qmx-serial': null,
      };
      for (final MapEntry(:key, :value) in pinned.entries) {
        expect(KenwoodDriver.monitorDialectFrom(EquipmentRegistry().typeFor(key)!.driverConfig(const {})), value, reason: key);
      }
    });

    test('an unpinned radio is never asked, believed or written to', () {
      // On a radio no reference covers, `ML` may be another setting
      // altogether; an answer arriving by itself is not a monitor level.
      fakeAsync((async) {
        final session = KenwoodSession(sink)..startUpdates();
        receive(session, 'MD2;ML010;');
        async.elapse(const Duration(minutes: 1));
        session.setMonitorLevel(0.5);
        expect(sink.sent.where((c) => c.startsWith('ML') || c.startsWith('MO')), isEmpty);
        expect(sink.monitorLevels, isEmpty);
        session.stopUpdates();
      });
    });

    test('an Elecraft reads ML on 0–60 in every mode, again at once on a mode change', () {
      // Its `ML` is the current mode's own — the sidetone in CW — so the
      // level read in SSB is not CW's, and must not stand after the switch.
      fakeAsync((async) {
        final session = entry('kx3-serial')..startUpdates();
        expect(sink.sent, isNot(contains('ML;')), reason: 'asked only once the mode is known');
        receive(session, 'MD2;');
        expect(sink.sent, contains('ML;'));
        receive(session, 'ML030;');
        expect(sink.monitorLevels.last, 0.5);

        sink.sent.clear();
        receive(session, 'MD3;');
        expect(sink.sent, contains('ML;'), reason: 'the sidetone is read without waiting for the poll');
        receive(session, 'ML045;');
        expect(sink.monitorLevels.last, 0.75);
        session.stopUpdates();
      });
    });

    test('reads at the passband\'s pace, not every poll', () {
      // A level read on every state poll spends a 38400-baud link's time on
      // an answer that is almost always the last one again.
      fakeAsync((async) {
        final session = entry('kx3-serial')..startUpdates();
        receive(session, 'MD2;');
        async.elapse(const Duration(minutes: 1));
        final polls = sink.sent.where((c) => c == 'MD;').length;
        final reads = sink.sent.where((c) => c == 'ML;').length;
        expect(reads, sink.sent.where((c) => c == 'BW;').length);
        expect(reads, lessThan(polls));
        session.stopUpdates();
      });
    });

    test('a Kenwood\'s monitor is hidden in CW and neither read nor set there', () {
      // The TS-590SG's sidetone is a menu of its own: a slider in CW would
      // move the voice monitor while the operator listens to the sidetone.
      fakeAsync((async) {
        final session = entry('ts590sg-serial')..startUpdates();
        receive(session, 'MD2;ML010;');
        expect(sink.monitorLevels.last, 0.5);

        sink.sent.clear();
        receive(session, 'MD3;');
        expect(sink.monitorLevels.last, isNull);
        session.setMonitorLevel(0.8);
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent.where((c) => c.startsWith('ML')), isEmpty);

        receive(session, 'MD2;');
        expect(sink.monitorLevels.last, 0.5, reason: 'the level held through CW comes straight back');
        expect(sink.sent, contains('ML;'), reason: 'and is read again');
        session.stopUpdates();
      });
    });

    test('a set sends the radio\'s own range and is shown at once', () {
      // `ML` answers nothing to the client that set it; without the
      // optimistic report the slider snaps back until the next poll.
      fakeAsync((async) {
        final session = entry('ts590sg-serial')..startUpdates();
        receive(session, 'MD2;ML010;');
        sink.sent.clear();
        session.setMonitorLevel(0.25);
        expect(sink.sent, ['ML005;']);
        expect(sink.monitorLevels.last, 0.25);
        session.stopUpdates();
      });
    });

    test('a switched monitor reads 0 while off, and a level above 0 switches it on', () {
      // The TS-890S's `MO0` switch: read without it, an off monitor shows its
      // level and the slider moves silence; set without it, the level lands
      // on a monitor nobody hears.
      fakeAsync((async) {
        final session = KenwoodSession(sink, config: const {KenwoodDriver.monitorDialectKey: 'ts890'})..startUpdates();
        receive(session, 'MD2;');
        expect(sink.sent, containsAll(['ML;', 'MO0;']));
        receive(session, 'ML010;');
        expect(sink.monitorLevels.whereType<double>(), isEmpty, reason: 'not until the switch is known');
        receive(session, 'MO00;');
        expect(sink.monitorLevels.last, 0);

        sink.sent.clear();
        session.setMonitorLevel(0);
        expect(sink.sent, ['ML000;'], reason: '0 turns it down and never switches it');
        session.setMonitorLevel(0.5);
        expect(sink.sent, ['ML000;', 'ML010;', 'MO01;']);
        expect(sink.monitorLevels.last, 0.5);
        session.setMonitorLevel(0.25);
        expect(sink.sent.last, 'ML005;', reason: 'already on');
        session.setMonitorLevel(0);
        expect(sink.sent.last, 'ML000;');
        expect(sink.monitorLevels.last, 0);
        session.stopUpdates();
      });
    });

    group('a K4 on its own CAT link', () {
      /// A K31 status: [mode] the `MD` code, [data] the DATA submode.
      String info(String mode, {String data = '0'}) => 'IF00014074000     +000000 000${mode}0000${data}1 ;';

      test('reads the level of the monitor class its status names, the sidetone in CW', () {
        // `ML` without a class is the K3 form, whose answer the K4 does not
        // document; and AFSK and FSK are both RTTY by name, but one is the
        // AF-data class and the other the sidetone's, so the class must come
        // from the status's codes, not from the mode's name.
        fakeAsync((async) {
          final session = KenwoodSession(sink, isK4: true)..startUpdates();
          receive(session, info('2'));
          expect(sink.sent, contains('ML2;'));
          receive(session, 'ML2050;');
          expect(sink.monitorLevels.last, 0.5);

          sink.sent.clear();
          receive(session, info('3'));
          expect(sink.sent, contains('ML0;'));
          expect(sink.monitorLevels.last, 0.5, reason: 'kept, not hidden, while the new class is read');
          receive(session, 'ML0080;');
          expect(sink.monitorLevels.last, 0.8);

          receive(session, info('6', data: '1'));
          receive(session, 'ML1020;');
          expect(sink.monitorLevels.last, 0.2, reason: 'AFSK A is AF data');
          receive(session, info('6', data: '2'));
          expect(sink.monitorLevels.last, 0.8, reason: 'FSK D is the sidetone\'s class');
          session.stopUpdates();
        });
      });

      test('sets the level of the class now in use', () {
        // Set without its class, the level lands on whichever class the K4
        // takes the K3 form for.
        fakeAsync((async) {
          final session = KenwoodSession(sink, isK4: true)..startUpdates();
          receive(session, '${info('3')}ML0040;');
          sink.sent.clear();
          session.setMonitorLevel(0.3);
          expect(sink.sent, ['ML0030;']);
          expect(sink.monitorLevels.last, 0.3);
          session.stopUpdates();
        });
      });

      test('a refused read hides the slider and is not asked again', () {
        // `ML0?;` names the command it refuses; asked again on every class
        // change, the K4 would answer each with another refusal.
        fakeAsync((async) {
          final session = KenwoodSession(sink, isK4: true)..startUpdates();
          receive(session, '${info('2')}ML2?;');
          expect(sink.monitorLevels.last, isNull);
          expect(sink.diagnostics, contains('K4 refuses ML2?; transmit monitor not asked again'));
          sink.sent.clear();
          receive(session, info('3'));
          async.elapse(const Duration(minutes: 1));
          session.setMonitorLevel(0.5);
          expect(sink.sent.where((c) => c.startsWith('ML')), isEmpty);
          session.stopUpdates();
        });
      });

      test('the remote K4\'s inner session asks nothing, whatever the config pins', () {
        // K4SharedSession reads the monitor for both receivers over the same
        // bytes; a second reader would double every query and take its
        // answers for another class's.
        fakeAsync((async) {
          final session = KenwoodSession(sink, isK4: true, remote: true, config: const {KenwoodDriver.monitorDialectKey: 'elecraft'})..startUpdates();
          receive(session, '${info('2')}ML2050;');
          async.elapse(const Duration(minutes: 1));
          session.setMonitorLevel(0.5);
          expect(sink.sent.where((c) => c.startsWith('ML')), isEmpty);
          expect(sink.monitorLevels, isEmpty);
          session.stopUpdates();
        });
      });
    });

    test('a radio that answers ML but refuses MO0 is seen to refuse, not left waiting', () {
      // `?;` names no command: counted as answered by the ML beside it, a
      // refused switch would hide the slider all session with nothing said.
      fakeAsync((async) {
        final session = entry('ts890s-serial')..startUpdates();
        receive(session, 'MD2;');
        receive(session, 'ML010;');
        receive(session, '?;');
        async.elapse(const Duration(seconds: 20));
        receive(session, 'ML010;');
        receive(session, '?;');
        async.elapse(const Duration(seconds: 20));
        expect(sink.diagnostics, contains('radio refuses ML; transmit monitor not asked again'));
        session.stopUpdates();
      });
    });

    test('a radio that refuses ML is not asked again, and its slider goes', () {
      // A TS-480 whose firmware lacks the command (its range is Hamlib's,
      // unverified) would otherwise draw a `?;` every few seconds forever.
      fakeAsync((async) {
        final session = entry('ts480-serial')..startUpdates();
        receive(session, 'MD2;');
        receive(session, '?;');
        async.elapse(const Duration(seconds: 20));
        receive(session, '?;');
        async.elapse(const Duration(seconds: 20));
        expect(sink.diagnostics, contains('radio refuses ML; transmit monitor not asked again'));

        sink.sent.clear();
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent, isNot(contains('ML;')));
        session.setMonitorLevel(0.5);
        expect(sink.sent.where((c) => c.startsWith('ML')), isEmpty);
        expect(sink.monitorLevels.whereType<double>(), isEmpty);
        session.stopUpdates();
      });
    });
  });
}
