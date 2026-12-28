// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The rigctld driver with no daemon and no socket. This pins the protocol
// as Hamlib's rigctld documents it — extended-response reads, plain
// writes, `\n` framing — and the mode-name translation in both directions.
// It does NOT establish that a real radio behind a real Hamlib backend
// behaves; that claim rests on a live pass against an IC-705 behind
// `rigctld -m 3085`, which is what `hardwareVerified` reports.

import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/adaptive_poller.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/telemetry_poller.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/line_framer.dart';
import 'package:ham2k_logger/services/cat/drivers/rigctld_driver.dart';
import 'package:ham2k_logger/services/cat/drivers/voice_activity_tracker.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import '../support/fake_clock.dart';

class _FakeSink implements EquipmentSink, MonitorLevelSink, RadioVolumeSink, RitXitSink {
  final ritXits = <RitXit?>[];
  @override
  void reportRitXit(RitXit? ritXit) => ritXits.add(ritXit);

  final volumes = <double?>[];
  @override
  void reportRadioVolume(RadioVolume output, double? level) => volumes.add(level);

  final problems = <String?>[];
  final monitorLevels = <double?>[];

  @override
  void reportMonitorLevel(double? level) => monitorLevels.add(level);
  List<EquipmentChannel> channels = const [];
  final sent = <String>[];
  final readings = <VfoReading>[];
  final powers = <num>[];
  final diagnostics = <String?>[];

  @override
  void send(List<int> bytes) => sent.add(ascii.decode(bytes));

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

  final keyerSpeeds = <int>[];
  @override
  void reportKeyerSpeed(int wpm) => keyerSpeeds.add(wpm);
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  final voiceActivity = <VoiceActivity?>[];
  @override
  void reportVoiceActivity(VoiceActivity? activity) => voiceActivity.add(activity);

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

extension on RigctldSession {
  void feed(String text) => handleData(Uint8List.fromList(ascii.encode(text)));
}

/// A session whose TX watch is set so slow it never fires inside a test.
///
/// The tests below assert on the exact lines the STATE poll puts on the
/// wire, and the two pollers write to the same socket on different
/// cadences. Unlike flrig, nothing here would be misread — rigctld labels
/// every extended answer — so this is about keeping those assertions about
/// the poll they are describing. The watch has its own tests below.
RigctldSession _stateOnlySession(EquipmentSink sink) => RigctldSession(sink, const {telemetryIntervalConfigKey: 600000});

/// RIT and XIT, read on a connection's first poll and a fraction as often after.
const _firstPollRitXit = ['+j\n', '+z\n', '+u RIT\n', '+u XIT\n'];

void main() {
  group('mode names', () {
    test('translate between the app\'s spellings and Hamlib\'s tokens', () {
      expect(hamlibModeForAppMode('CW-R'), 'CWR');
      expect(hamlibModeForAppMode('DATA-USB'), 'PKTUSB');
      expect(hamlibModeForAppMode('usb'), 'USB', reason: 'case-insensitive');
      expect(appModeForHamlibMode('CWR'), 'CW-R');
      expect(appModeForHamlibMode('PKTLSB'), 'DATA-LSB');
    });

    test('both RTTY sidebands reach Hamlib, which spells them RTTY/RTTYR', () {
      expect(hamlibModeForAppMode('RTTY-LSB'), 'RTTY');
      expect(hamlibModeForAppMode('RTTY-USB'), 'RTTYR');
    });

    test('RTTY round-trips instead of answering back in Hamlib spelling', () {
      // Without the reverse entries, setting RTTY-USB shows raw "RTTYR" on
      // the next poll — a spelling no other surface of the app uses.
      expect(appModeForHamlibMode('RTTYR'), 'RTTY-USB');
      expect(appModeForHamlibMode('RTTY'), 'RTTY-LSB');
    });

    test('a token with no app spelling passes through instead of vanishing', () {
      // Hamlib's mode list is far longer than the table here; WFM on the
      // dial must not read as "no mode".
      expect(appModeForHamlibMode('WFM'), 'WFM');
      expect(hamlibModeForAppMode('PSK'), 'PSK');
    });

    test('a mode that cannot be a protocol token builds nothing', () {
      // A hyphenated name with no mapping would split into two arguments on
      // the wire — sending nothing is the only safe encoding.
      expect(hamlibModeForAppMode('NO-SUCH'), isNull);
      expect(hamlibModeForAppMode(null), isNull);
    });
  });

  group('reading', () {
    test('a labeled frequency line reports in kHz', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_freq:\nFrequency: 14250000\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(freqKHz: 14250)]);
    });

    test('a mode answer reports the app spelling and ignores the passband', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_mode:\nMode: PKTUSB\nPassband: 3000\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(mode: 'DATA-USB')]);
    });

    test('a response split across chunks still parses', () {
      // TCP delivers arbitrary chunks; a line straddling two reads is the
      // expected case, not a rare one.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.feed('get_freq:\nFrequen');
      expect(sink.readings, isEmpty);
      session.feed('cy: 7074000\r\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(freqKHz: 7074)]);
    });

    test('a line that never ends is dropped rather than kept', () {
      final sink = _FakeSink();
      _stateOnlySession(sink)
        ..feed('x' * (LineFramer.maxResidual + 1))
        ..feed('Frequency: 14250000\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(freqKHz: 14250)]);
    });

    test('a level reads from the bare value after its get_level header', () {
      // Hamlib labels `+f`'s answer (`Frequency: …`) but NOT `+l`'s: the value
      // is bare, told apart only by the header before it — as captured from
      // rigctld 4.7.2, and the same in 4.5. A parser waiting for
      // `VD_METER: 13.8` reads no level from a real daemon at all.
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_level: VD_METER\n13.800000\nRPRT 0\n');
      expect(sink.meterReports, [(RadioMeter.supplyVolts, 13.8)]);
    });

    test('a --vfo daemon\'s header names the VFO, and the level still reads', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_level: currVFO:VD_METER\n13.7\nRPRT 0\n');
      expect(sink.meterReports, [(RadioMeter.supplyVolts, 13.7)]);
    });

    test('a server that labels the value anyway still reads', () {
      // Emulations differ from Hamlib here; the header is what names the
      // level, whatever label the value line carries.
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_level: VD_METER\nLevel Value: 13.9\nRPRT 0\n');
      expect(sink.meterReports, [(RadioMeter.supplyVolts, 13.9)]);
    });

    test('error reports and unlabeled lines report nothing', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      // What a plain-protocol answer or a failed command would look like:
      // neither may be mistaken for a reading.
      session.feed('RPRT -1\n14250000\nUSB\nFrequency: garbage\n');
      expect(sink.readings, isEmpty);
    });
  });

  group('writing', () {
    test('frequency goes out as plain Hz on the current VFO', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).setFrequency(14250);
      expect(sink.sent, ['F 14250000\n']);
    });

    test('sub-kHz precision survives the kHz-to-Hz conversion', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).setFrequency(7074.5);
      expect(sink.sent, ['F 7074500\n']);
    });

    test('mode goes out translated, with the passband left unchanged', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).setMode('CW-R');
      // -1 = leave passband alone: retuning the mode must not clobber a
      // filter width the operator set at the radio.
      expect(sink.sent, ['M CWR -1\n']);
    });

    test('an unexpressible mode sends nothing rather than a malformed command', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).setMode('NO-SUCH');
      expect(sink.sent, isEmpty);
    });

    test('power goes out as an RFPOWER fraction, not the read-only meter level', () {
      // RFPOWER_METER_WATTS is Hamlib's read-only measured-output level —
      // set_level against it is rejected by every correct backend. RFPOWER
      // is the genuinely settable one, at the cost of an assumed 100W max.
      final sink = _FakeSink();
      _stateOnlySession(sink).setPower(75);
      expect(sink.sent, ['L RFPOWER 0.750\n']);
    });

    test('a power above the assumed maximum clamps to full scale, not over 1.0', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).setPower(150);
      expect(sink.sent, ['L RFPOWER 1.000\n']);
    });
  });

  group('split', () {
    // A split the radio was left in is the station's, and the app has no say on a backend that
    // cannot tell it: a refusal read as "simplex" would turn the radio's split off at the next tune.
    test('a split is read from get_split_vfo, then where it transmits', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.feed('get_split_vfo:\nSplit: 1\nTX VFO: VFOB\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(split: true), const VfoReading(listensOnB: false)]);
      expect(sink.sent.last, '+i\n', reason: 'the transmit frequency is asked for at once');
      session.feed('get_split_freq:\nTX Frequency: 14205000\nRPRT 0\n');
      expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14205));
    });

    test('simplex reads as split off', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_split_vfo:\nSplit: 0\nTX VFO: VFOA\nRPRT 0\n');
      expect(sink.readings, [const VfoReading(split: false, listensOnB: false)]);
    });

    // A and B are the radio's own VFOs, whatever the role: a split set up at the radio the other
    // way round, transmitting on A, has the operator listening on B, and the app must say so.
    test('a split transmitting on VFO A listens on B', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('get_split_vfo:\nSplit: 1\nTX VFO: VFOA\nRPRT 0\n');
      expect(sink.readings.last, const VfoReading(listensOnB: true));
    });

    test('a TX VFO line without a split says nothing of where the radio listens', () {
      final sink = _FakeSink();
      _stateOnlySession(sink).feed('TX VFO: VFOA\n');
      expect(sink.readings, isEmpty);
    });

    test('a backend refusing get_split_vfo is never asked again, and says nothing about split', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink)..startUpdates();
        session
          ..feed('ChkVFO: 0\n')
          ..feed('get_split_vfo:\nRPRT -11\n');
        sink.sent.clear();
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        expect(sink.sent, ['+f\n', '+m\n', '+l AF\n']);
        expect(sink.readings.where((r) => r.split != null), isEmpty);
        session.teardown();
      });
    });

    test('split goes out as VFO B transmitting, then its frequency; off as VFO A', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink)..setSplit(14205.5);
      expect(sink.sent, ['S 1 VFOB\n', 'I 14205500\n']);
      sink.sent.clear();
      session.setSplit(null);
      expect(sink.sent, ['S 0 VFOA\n']);
      sink.sent.clear();
      session.setSplitMode('CW-R');
      expect(sink.sent, ['X CWR -1\n']);
    });

    test('a radio listening on B is split with A transmitting', () {
      // Naming VFOB as the transmitter while the radio listens on B would
      // make the split a simplex one, on the receive frequency.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink)..feed('get_split_vfo:\nSplit: 1\nTX VFO: VFOA\nRPRT 0\n');
      sink.sent.clear();
      session.setSplit(14205.5);
      expect(sink.sent.first, 'S 1 VFOA\n');
    });
  });

  group('PTT', () {
    test('keys with T 1 and unkeys with T 0', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.setPtt(true);
      session.setPtt(false);
      expect(sink.sent, ['T 1\n', 'T 0\n']);
    });

    test('a --vfo daemon is told the VFO on PTT too', () {
      // Sent bare to a `--vfo` daemon, `T 1` is misparsed — its `1` taken
      // for the VFO name — and the radio silently never keys.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.feed('ChkVFO: 1\n');
      session.setPtt(true);
      expect(sink.sent, ['T currVFO 1\n']);
    });

    test('teardown unkeys a radio the app keyed', () {
      // rigctld holds the radio after we hang up: a teardown that forgets
      // the unkey leaves the transmitter on the air with nothing left to
      // turn it off.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.startUpdates();
      session.setPtt(true);
      sink.sent.clear();
      session.teardown();
      expect(sink.sent, ['T 0\n']);
    });

    test('teardown sends no PTT on a radio the app never keyed', () {
      // An unkey from a session that never keyed would cut off the operator
      // transmitting from the radio's own mic.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.startUpdates();
      sink.sent.clear();
      session.teardown();
      expect(sink.sent, isEmpty);
    });
  });

  group('polling', () {
    test('startUpdates probes the parser, then asks with self-labeling reads', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.startUpdates();
      // Nothing but the probe until it is answered: a read sent blind leaves
      // a `--vfo` daemon waiting for its VFO or level name, and it takes the
      // next line it is sent as that — running the rest of the line as
      // commands (rigctld 4.7.2 -o, captured).
      expect(sink.sent, ['+\\chk_vfo\n']);
      // The + prefix is what makes each answer parse on its own — a plain
      // `f` answers with a bare number indistinguishable from a plain `m`'s
      // passband line without order bookkeeping.
      session.feed('ChkVFO: 0\n');
      expect(sink.sent, ['+\\chk_vfo\n', '+f\n', '+m\n', ..._firstPollRitXit, '+l AF\n', '+s\n']);
      session.teardown();
    });

    test('a quiet daemon is asked again on the slow cadence', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        sink.sent.clear();
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        expect(sink.sent, ['+f\n', '+m\n', ..._firstPollRitXit, '+l AF\n', '+s\n']);
        session.teardown();
      });
    });

    test('a moving radio drops the poll to the fast cadence', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('Frequency: 14250000\n');
        expect(session.pollInterval, kPollSlow, reason: 'the first reading is the answer to startUpdates, not movement');
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        session.feed('Frequency: 14260000\n');
        expect(session.pollInterval, kPollFast);
        session.teardown();
      });
    });

    test('a ChkVFO: 1 answer switches every command to naming the VFO', () {
      // A `--vfo` daemon reads a VFO token on every command; sent bare, our
      // `+f` consumes the `+m` behind it as that token and the mode is
      // never answered again. `currVFO` addresses whatever the rig has
      // selected — the same thing plain mode addresses implicitly.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        sink.sent.clear();
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        expect(sink.sent, ['+f currVFO\n', '+m currVFO\n', '+l currVFO AF\n', '+s currVFO\n']);
        session.setFrequency(14250);
        session.setMode('CW-R');
        expect(sink.sent.sublist(4), ['F currVFO 14250000\n', 'M currVFO CWR -1\n']);
        session.teardown();
      });
    });

    test('the older CHKVFO spelling of the answer counts too', () {
      // Hamlib's reply spelling changed across versions; missing the old
      // one would read an old --vfo daemon as plain and lose its mode.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('CHKVFO 1\n');
        sink.sent.clear();
        session.setFrequency(14250);
        expect(sink.sent, ['F currVFO 14250000\n']);
        session.teardown();
      });
    });

    test('a daemon too old to know the probe answers an error, and is polled plain', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('RPRT -4\n');
        expect(sink.sent, ['+\\chk_vfo\n', '+f\n', '+m\n', ..._firstPollRitXit, '+l AF\n', '+s\n']);
        session.teardown();
      });
    });

    test('a probe nobody answers still ends in a polled connection', () {
      // Waiting forever would leave a daemon that drops the probe connected
      // and never read.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        async.elapse(const Duration(milliseconds: 1900));
        expect(sink.sent, ['+\\chk_vfo\n']);
        async.elapse(const Duration(milliseconds: 200));
        expect(sink.sent, ['+\\chk_vfo\n', '+f\n', '+m\n', ..._firstPollRitXit, '+l AF\n', '+s\n']);
        session.teardown();
      });
    });

    test('no poll of either kind reaches a daemon that has not answered the probe', () {
      // A real TX watch runs every 200 ms; a probe slower than that would have
      // the daemon parse a bare `+t` before it says how it wants addressing.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = RigctldSession(sink, const {telemetryIntervalConfigKey: 200});
        session.startUpdates();
        async.elapse(const Duration(milliseconds: 1900));
        expect(sink.sent, ['+\\chk_vfo\n']);
        session.teardown();
      });
    });

    test('an answer after the timeout still corrects the addressing', () {
      // A slow --vfo daemon is polled plain at first; left that way, every
      // command for the rest of the connection is misparsed.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        async.elapse(const Duration(seconds: 2));
        session.feed('ChkVFO: 1\n');
        sink.sent.clear();
        session.setFrequency(14250);
        expect(sink.sent, ['F currVFO 14250000\n']);
        expect(sink.diagnostics.last, contains('--vfo'));
        session.teardown();
      });
    });

    test('an answer arriving after the session stopped starts nothing', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.stopUpdates();
        session.feed('ChkVFO: 0\n');
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent, ['+\\chk_vfo\n']);
        session.teardown();
      });
    });

    test('a ChkVFO: 0 answer keeps commands bare', () {
      // The forms are mutually unintelligible: a plain daemon reads a
      // `currVFO` token as further commands and executes garbage.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        sink.sent.clear();
        session.setFrequency(14250);
        expect(sink.sent, ['F 14250000\n']);
        session.teardown();
      });
    });

    test('the parser mode is re-learned on every startUpdates', () {
      // A reconnect may reach a daemon restarted the other way; carrying
      // the old answer over would speak the wrong dialect from the start.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        session.stopUpdates();
        sink.sent.clear();
        session.startUpdates();
        expect(sink.sent, ['+\\chk_vfo\n'], reason: 'asked again, not assumed from the last connection');
        session.feed('ChkVFO: 0\n');
        expect(sink.sent, ['+\\chk_vfo\n', '+f\n', '+m\n', ..._firstPollRitXit, '+l AF\n', '+s\n']);
        session.teardown();
      });
    });

    test('teardown stops the polling', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.teardown();
        sink.sent.clear();
        async.elapse(kPollSlow * 5);
        expect(sink.sent, isEmpty);
      });
    });
  });
  group('the meters', () {
    RigctldSession watching(_FakeSink sink) => RigctldSession(sink, const {telemetryIntervalConfigKey: 200});

    test('the PTT is watched on its own cadence, and asked for nothing else', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        sink.sent.clear();
        async.elapse(const Duration(milliseconds: 450));
        expect(sink.sent, ['+t\n', '+t\n']);
        session.teardown();
      });
    });

    test('a keyed rig has every meter read, and each answer is parsed', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        async.elapse(const Duration(milliseconds: 250));
        sink.sent.clear();

        session.feed('PTT: 1\n');
        expect(sink.txReports, [true]);
        expect(sink.sent, [
          // The watch rides along with the meters: re-asking is how the
          // unkey is noticed, and dropping it would leave the strip
          // reading a transmission that ended.
          '+t\n',
          '+l RFPOWER_METER_WATTS\n',
          '+l SWR\n',
          '+l ALC\n',
          '+l VD_METER\n',
        ]);

        session.feed('get_level: SWR\n1.400000\nRPRT 0\n');
        session.feed('get_level: ALC\n0.250000\nRPRT 0\n');
        session.feed('get_level: VD_METER\n13.600000\nRPRT 0\n');
        session.feed('get_level: RFPOWER_METER_WATTS\n48.5\nRPRT 0\n');
        expect(sink.meterReports, [(RadioMeter.swr, 1.4), (RadioMeter.alc, 0.25), (RadioMeter.supplyVolts, 13.6), (RadioMeter.powerOut, 48.5)]);
        // A measurement, never the station's power: reported as power, the
        // 0 W between overs would replace the operator's on every QSO logged.
        expect(sink.powers, isEmpty);
        session.teardown();
      });
    });

    test('the state poll\'s own answer defers its next round', () {
      // The other half of the rule the starvation tests pin: the answers that
      // DO defer. Without it the poll re-asks on a schedule set before the
      // answer arrived, which is a question asked twice for nothing.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        async.elapse(kPollSlow - const Duration(milliseconds: 100));
        sink.sent.clear();
        session.feed('get_freq:\nFrequency: 14074000\nRPRT 0\n');
        async.elapse(const Duration(milliseconds: 200));
        expect(sink.sent.where((c) => c == '+f\n'), isEmpty, reason: 'the poll was due, but the frequency had just arrived');
        async.elapse(kPollSlow);
        expect(sink.sent.where((c) => c == '+f\n'), isNotEmpty);
        session.teardown();
      });
    });

    test('an idle rig\'s PTT watch does not starve the frequency poll', () {
      // A real rigctld answers each `+t` with a header and a status around the
      // value — `get_ptt:`, `PTT: 0`, `RPRT 0` — several times a second. Any
      // of those lines counted as news re-arms the state timer before it can
      // fire, and a radio tuned by hand is then read only on the 9-second
      // staleness ceiling instead of the 3-second slow poll.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        var answered = 0;
        // Answers every question the way rigctld does, the radio sitting
        // still, for [duration].
        void run(Duration duration) {
          for (var t = Duration.zero; t < duration; t += const Duration(milliseconds: 200)) {
            async.elapse(const Duration(milliseconds: 200));
            for (final command in sink.sent.skip(answered).toList()) {
              if (command == '+t\n') session.feed('get_ptt:\nPTT: 0\nRPRT 0\n');
              if (command == '+f\n') session.feed('get_freq:\nFrequency: 14074000\nRPRT 0\n');
              if (command == '+m\n') session.feed('get_mode:\nMode: USB\nPassband: 3000\nRPRT 0\n');
            }
            answered = sink.sent.length;
          }
        }

        run(const Duration(seconds: 12)); // past the first staleness ceiling, so the window below holds at most one
        final before = sink.sent.where((c) => c == '+f\n').length;
        run(const Duration(seconds: 6));
        final polls = sink.sent.where((c) => c == '+f\n').length - before;
        expect(polls, greaterThanOrEqualTo(2), reason: 'a still radio is re-read on the slow poll, not the staleness ceiling');
        session.teardown();
      });
    });

    test('a transmitting rig does not starve the frequency poll', () {
      // The half of the starvation that only bites during a transmission:
      // the meter cycle re-asks RFPOWER_METER_WATTS several times a second,
      // and that label is also what the STATE poll asks for — so an answer
      // counted as "the daemon told us something" re-arms the state timer
      // for as long as the operator holds the key.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('PTT: 1\n');
        sink.sent.clear();
        for (var i = 0; i < 20; i++) {
          async.elapse(const Duration(milliseconds: 200));
          // Each meter answered as a real rigctld answers it: header, value,
          // status.
          session.feed('get_ptt:\nPTT: 1\nRPRT 0\n');
          session.feed('get_level: RFPOWER_METER_WATTS\n48.5\nRPRT 0\n');
          session.feed('get_level: SWR\n1.4\nRPRT 0\n');
        }
        expect(sink.sent.where((c) => c == '+f\n'), isNotEmpty, reason: 'the frequency poll was starved while transmitting');
        session.teardown();
      });
    });

    test('a backend answering zero for a meter it does not have says nothing', () {
      // Hamlib answers RPRT -11 for an unsupported level, but a backend
      // that implements the level against hardware that has no such meter
      // answers 0 — and a 0.0 SWR on the strip reads as a perfect match.
      final sink = _FakeSink();
      final session = watching(sink);
      session.feed('get_level: SWR\n0.000000\nRPRT 0\n');
      expect(sink.meterReports, isEmpty);
      session.teardown();
    });
  });

  group('levels the daemon refuses', () {
    RigctldSession watching(_FakeSink sink) => RigctldSession(sink, const {telemetryIntervalConfigKey: 200});

    /// The meter reads one keyed poll puts on the wire.
    List<String> meterReads(_FakeSink sink, void Function() poll) {
      sink.sent.clear();
      poll();
      return sink.sent.where((c) => c.startsWith('+l')).toList();
    }

    test('a refused meter is not asked for again on every keyed poll', () {
      // Without this a rig with no ALC meter is asked for one several times
      // a second for as long as the operator transmits, and answers RPRT -11
      // every time.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('PTT: 1\n');
        session.feed('get_level: ALC\nRPRT -11\n');
        session.feed('get_level: VD_METER\nRPRT -4\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), ['+l RFPOWER_METER_WATTS\n', '+l SWR\n']);
        session.teardown();
      });
    });

    test('a level name the daemon does not know is retired too', () {
      // An older Hamlib has no RFPOWER_METER_WATTS and answers RPRT -1 for
      // it — several times a second, for as long as the operator transmits.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.feed('PTT: 1\n');
        session.feed('get_level: RFPOWER_METER_WATTS\nRPRT -1\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), isNot(contains('+l RFPOWER_METER_WATTS\n')));
        session.teardown();
      });
    });

    test('a refusal just after an extension\'s raw command retires nothing — and one after that does', () {
      // A raw `\get_level SWR 1` is refused under the same header as the
      // driver's own SWR read: counted, it would end the SWR meter for the
      // connection.
      followFakeClock();
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('PTT: 1\n');
        session.sendRaw(ascii.encode('+\\get_level SWR 1\n'));
        session.feed('get_level: SWR\nRPRT -1\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), contains('+l SWR\n'));

        async.elapse(rawRefusalGrace);
        session.feed('get_level: SWR\nRPRT -1\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), isNot(contains('+l SWR\n')), reason: 'the grace ends');
        session.teardown();
      });
    });

    test('a failure that could pass is not a refusal', () {
      // RPRT -5 is a timeout talking to the radio: asked again, it may answer.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('PTT: 1\n');
        session.feed('get_level: SWR\nRPRT -5\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), contains('+l SWR\n'));
        session.teardown();
      });
    });

    test('a refusal is a fact about this connection, re-learned on the next', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.feed('get_level: SWR\nRPRT -11\n');
        session.stopUpdates();
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.feed('PTT: 1\n');
        expect(
          meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))),
          contains('+l SWR\n'),
          reason: 'a reconnect may reach a different daemon or backend',
        );
        session.teardown();
      });
    });

    test('a refusal of a question the daemon misparsed retires nothing', () {
      // The reads sent before `\chk_vfo` is answered reach a `--vfo` daemon
      // with no VFO, and it answers with one of its own making (captured
      // from rigctld 4.7.2 -o). That RPRT -1 is about the parse, not the
      // level — retiring on it would lose a meter the rig does have.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        session.feed('get_level: None:SWR\nRPRT -1\n');
        session.feed('PTT: 1\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), contains('+l currVFO SWR\n'));
        session.teardown();
      });
    });

    test('what the session negotiated and was refused is one developer diagnostic', () {
      // The sink keeps a single diagnostic, so separate calls would each hide
      // the last — "why no SWR through rigctld?" needs the mode and the
      // refusals together.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        session.feed('get_level: currVFO:SWR\nRPRT -11\n');
        session.feed('get_level: currVFO:ALC\nRPRT -4\n');
        expect(sink.diagnostics.last, '--vfo · refused SWR -11, ALC -4');
        session.teardown();
      });
    });

    test('an RPRT that answers something else retires nothing', () {
      // `RPRT -11` after a refused `F` or `T` is not about any level.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = watching(sink);
        session.startUpdates();
        session.feed('PTT: 1\n');
        session.feed('get_level: SWR\n1.2\nRPRT 0\nRPRT -11\n');
        expect(meterReads(sink, () => async.elapse(const Duration(milliseconds: 200))), contains('+l SWR\n'));
        session.teardown();
      });
    });
  });

  group('CW', () {
    final registry = EquipmentRegistry();

    test('offered on the SOTAcat entry, and on a generic rigctld only when a developer says', () {
      // Whether the backend behind a daemon keys Morse cannot be asked
      // without keying it, and most answer `send_morse` with RPRT -4.
      const driver = RigctldDriver();
      expect(driver.canKeyCwWith(const {}), isFalse);
      expect(driver.canKeyCwWith(const {cwKeyerConfigKey: true}), isTrue);
      final sotacat = registry.typeFor('sotacat-tcp')!;
      expect(sotacat.driver.canKeyCwWith(sotacat.driverConfig(const {})), isTrue);
      final generic = registry.typeFor('rigctld-tcp')!;
      expect(generic.driver.canKeyCwWith(generic.driverConfig(const {})), isFalse);
    });

    test('a message goes out with b, never naming a VFO, even to a --vfo daemon', () {
      // `send_morse` takes the rest of the line as its text: a `currVFO`
      // there is keyed as Morse (captured against rigctld 4.7.2 -o).
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        sink.sent.clear();
        session.sendCw('cq test');
        expect(sink.sent, ['+b CQ TEST\n']);
        session.teardown();
      });
    });

    test('a long message is paced out in Elecraft-buffer chunks', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        sink.sent.clear();
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        expect(sink.sent.single.length, lessThanOrEqualTo('+b \n'.length + rigctldMorseChunkChars));
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent.where((c) => c.startsWith('+b ')), hasLength(2));
        session.teardown();
      });
    });

    test('stop abandons the queue and tells the daemon to stop keying, with no VFO', () {
      // A --vfo daemon reads a VFO after `\stop_morse` as a further command.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        sink.sent.clear();
        session.stopCw();
        expect(sink.sent, ['+\\stop_morse\n']);
        expect(session.cwSending, isFalse);
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent.where((c) => c.startsWith('+b ')), isEmpty, reason: 'the rest of the message must not follow the stop');
        session.teardown();
      });
    });

    test('the keyer speed is read once the probe is answered, never in the connect burst', () {
      // Sent blind, `+l KEYSPD` reaches a `--vfo` daemon behind a level read
      // that swallows its `+l`, and the daemon then runs `KEYSPD` as one-letter
      // commands — `E` is set_mem, `Y` set_ant (rigctld 4.7.2 -o, captured).
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = RigctldSession(sink, const {telemetryIntervalConfigKey: 600000, cwKeyerConfigKey: true});
        session.startUpdates();
        expect(sink.sent.where((c) => c.contains('KEYSPD')), isEmpty);
        session.feed('ChkVFO: 1\n');
        expect(sink.sent.where((c) => c.contains('KEYSPD')), ['+l currVFO KEYSPD\n']);
        session.feed('ChkVFO: 1\n');
        expect(sink.sent.where((c) => c.contains('KEYSPD')), hasLength(1), reason: 'once per connection');
        session.teardown();
      });
    });

    test('a plain daemon is asked bare, and a node that does not key is not asked', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final keys = RigctldSession(sink, const {telemetryIntervalConfigKey: 600000, cwKeyerConfigKey: true});
        keys.startUpdates();
        keys.feed('ChkVFO: 0\n');
        expect(sink.sent, contains('+l KEYSPD\n'));
        keys.teardown();

        final quiet = _FakeSink();
        final plain = _stateOnlySession(quiet);
        plain.startUpdates();
        plain.feed('ChkVFO: 0\n');
        expect(quiet.sent.where((c) => c.contains('KEYSPD')), isEmpty, reason: 'a daemon with no keyer would only refuse it');
        plain.teardown();
      });
    });

    test('the keyer speed is set on the VFO, clamped, then read back', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        sink.sent.clear();
        session.setKeyerSpeed(99);
        expect(sink.sent, ['L currVFO KEYSPD ${rigctldKeyerSpeedRange.max}\n', '+l currVFO KEYSPD\n']);
        session.feed('get_level: currVFO:KEYSPD\n25\nRPRT 0\n');
        expect(sink.keyerSpeeds, [25]);
        session.teardown();
      });
    });

    test('an entry\'s pinned range is what the speed control offers and the set clamps to', () {
      // The SOTAcat's KX2/KX3 take 8-50; offered the generic 4-60, the control
      // shows speeds the radio silently refuses.
      final sotacat = EquipmentRegistry().typeFor('sotacat-tcp')!;
      final sink = _FakeSink();
      final session = sotacat.driver.createSession(sink, sotacat.driverConfig(const {})) as RigctldSession;
      expect(session.keyerSpeedRange, (min: 8, max: 50));
      session.setKeyerSpeed(60);
      expect(sink.sent.first, 'L KEYSPD 50\n');
      session.teardown();
    });

    test('where the speed cannot be read back, the set speed paces the queue', () {
      // Paced at the 20 WPM default instead, a 12 WPM keyer is handed its next
      // chunk while the last is still going out, and overruns its buffer.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('get_level: KEYSPD\nRPRT -11\n');
        session.setKeyerSpeed(12);
        expect(sink.keyerSpeeds, isEmpty, reason: 'never reported as the radio\'s');
        sink.sent.clear();
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        // The first chunk's duration at 12 WPM is well past its duration at 20.
        final firstChunk = sink.sent.single.substring(3).trim();
        async.elapse(cwDuration(firstChunk, defaultCwSpeedWpm) + const Duration(milliseconds: 50));
        expect(sink.sent.where((c) => c.startsWith('+b ')), hasLength(1), reason: 'the second chunk waits for the 12 WPM keyer');
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent.where((c) => c.startsWith('+b ')), hasLength(2));
        session.teardown();
      });
    });

    test('a refused send keys nothing, so the strip stops showing it and the developer is told', () {
      // A backend without Morse answers `send_morse` with RPRT -4. Paced on
      // regardless, the strip animates a message nobody hears.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        session.feed('send_morse: CQ CQ CQ DE N0DEV N0DEV\nRPRT -4\n');
        expect(session.cwSending, isFalse);
        expect(sink.diagnostics.last, contains('send_morse -4'));
        async.elapse(const Duration(minutes: 1));
        expect(sink.sent.where((c) => c.startsWith('+b ')), hasLength(1), reason: 'the rest of the message must not follow');
        session.teardown();
      });
    });

    test('a refused stop is told to the developer: the chunk on the radio plays out', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        session.stopCw();
        session.feed('stop_morse: currVFO\nRPRT -11\n');
        expect(sink.diagnostics.last, contains('stop_morse -11'));
        session.teardown();
      });
    });

    test('a read-back of zero leaves the asked speed pacing the queue', () {
      // A backend that sets KEYSPD but reads it back as 0: ignoring the 0 is
      // right for the speed control, and pacing must not fall back to 20 WPM.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.setKeyerSpeed(12);
        session.feed('get_level: KEYSPD\n0\nRPRT 0\n');
        sink.sent.clear();
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        final firstChunk = sink.sent.single.substring(3).trim();
        async.elapse(cwDuration(firstChunk, defaultCwSpeedWpm) + const Duration(milliseconds: 50));
        expect(sink.sent.where((c) => c.startsWith('+b ')), hasLength(1), reason: 'the second chunk waits for the 12 WPM keyer');
        session.teardown();
      });
    });

    test('a keyer speed of zero is a backend without one, not a stopped keyer', () {
      // The dummy backend answers 0 until a speed is set. Reported, the
      // speed control would show 0 WPM and the queue would pace at it.
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.feed('get_level: KEYSPD\n0\nRPRT 0\n');
      expect(sink.keyerSpeeds, isEmpty);
      session.teardown();
    });
  });

  group('voice', () {
    final registry = EquipmentRegistry();

    /// The SOTAcat entry's session, already answered as a plain or `--vfo`
    /// daemon.
    RigctldSession sotacat(_FakeSink sink, {bool vfoMode = false}) {
      final type = registry.typeFor('sotacat-tcp')!;
      final session = type.driver.createSession(sink, {...type.driverConfig(const {}), telemetryIntervalConfigKey: 600000}) as RigctldSession;
      session.startUpdates();
      session.feed('ChkVFO: ${vfoMode ? 1 : 0}\n');
      sink.sent.clear();
      return session;
    }

    test('offered on the SOTAcat entry with the KX DVR\'s two memories, and nowhere it is not pinned', () {
      final sotacatType = registry.typeFor('sotacat-tcp')!;
      expect(sotacatType.driver.voiceMemoryCountWith(sotacatType.driverConfig(const {})), 2);
      final generic = registry.typeFor('rigctld-tcp')!;
      expect(generic.driver.voiceMemoryCountWith(generic.driverConfig(const {})), 0);
      final session = sotacat(_FakeSink());
      expect(session.voiceMemoryCount, 2);
      expect(session.canRecordVoice, isFalse, reason: 'Hamlib has no command that records');
      expect(session.voiceMemoryCeiling, const Duration(seconds: 15));
      session.teardown();
    });

    test('a memory plays with send_voice_mem, never naming a VFO, even to a --vfo daemon', () {
      // The `+` form on a `--vfo` daemon waits for an argument it never gets,
      // and a VFO there is read as the memory (rigctld 4.7.2 -o, captured).
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink, vfoMode: true);
        session.playVoiceMemory(2);
        expect(sink.sent, ['\\send_voice_mem 2\n']);
        expect(sink.voiceActivity, [const VoiceActivity(memory: 2)]);
        session.teardown();
      });
    });

    test('a memory the radio does not have is not sent', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink);
        session.playVoiceMemory(3);
        session.playVoiceMemory(0);
        expect(sink.sent, isEmpty);
        expect(sink.voiceActivity, isEmpty);
        session.teardown();
      });
    });

    test('the memory is over when the radio stops transmitting', () {
      // Hamlib has no "still playing?", so the transmitter is the answer —
      // what the KX's own TQ; is on the Kenwood driver.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink);
        session.playVoiceMemory(1);
        async.elapse(voiceActivityPollInterval);
        expect(sink.sent, contains('+t\n'), reason: 'asked while it plays, not left to the slow PTT watch');
        session.feed('get_ptt:\nPTT: 1\nRPRT 0\n');
        session.feed('get_ptt:\nPTT: 0\nRPRT 0\n');
        expect(sink.voiceActivity, [const VoiceActivity(memory: 1), null]);
        session.teardown();
      });
    });

    test('a memory the radio never keys for is shown doubtful, not as a short play', () {
      // An empty memory, or the rig not in a voice mode: refused with an
      // unlabeled RPRT nothing ties back to the play.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink);
        session.playVoiceMemory(1);
        // Past the radio's chance to key up, which the tracker waits out.
        async.elapse(voiceActivityPollInterval);
        session.feed('get_ptt:\nPTT: 0\nRPRT 0\n');
        expect(sink.voiceActivity.last, const VoiceActivity(memory: 1, doubtful: true));
        session.teardown();
      });
    });

    test('stop tells the daemon, with no VFO, and clears what showed', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink, vfoMode: true);
        session.playVoiceMemory(1);
        sink.sent.clear();
        session.stopVoice();
        expect(sink.sent, ['\\stop_voice_mem\n']);
        expect(sink.voiceActivity.last, isNull);
        session.teardown();
      });
    });

    test('a memory still showing at its 15 s length is stopped on the air', () {
      // A rig whose PTT read never comes back would otherwise show the message
      // playing forever — and one the app stops showing must not still be
      // transmitting.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = sotacat(sink);
        session.playVoiceMemory(1);
        session.feed('get_ptt:\nPTT: 1\nRPRT 0\n');
        async.elapse(const Duration(seconds: 16));
        expect(sink.sent, contains('\\stop_voice_mem\n'));
        expect(sink.voiceActivity.last, isNull);
        session.teardown();
      });
    });
  });
  // The Audio Mixing panel's Radio Volume is Hamlib's `AF`, the radio's volume knob: a slider that
  // does not follow a turn of the knob shows a level the operator is not hearing.
  group('the radio volume', () {
    test('is read every poll, and reported only on a change', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        for (final level in ['0.400000', '0.400000', '0.250000']) {
          sink.sent.clear();
          async.elapse(kPollSlow + const Duration(milliseconds: 10));
          expect(sink.sent, contains('+l AF\n'));
          session.feed('get_level: AF\n$level\nRPRT 0\n');
        }
        expect(sink.volumes, [0.4, 0.25]);
        session.teardown();
      });
    });

    test('is set as AF, and shows where a MIDI knob put it', () {
      final sink = _FakeSink();
      final session = _stateOnlySession(sink);
      session.setRadioVolume(RadioVolume.volume, 0.3);
      expect(sink.sent.last, 'L AF 0.300\n');
      expect(sink.volumes.last, 0.3);
      session.setAfGain(0.7);
      expect(sink.volumes.last, 0.7);
      session.teardown();
    });

    // A refused read asked at every poll for the life of the connection; and Hamlib reads and sets
    // a level separately, so a backend that cannot read AF still takes a MIDI knob's set.
    test('a backend that refuses reading AF is not asked again, still has it set, and has no slider', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        // A MIDI knob's set put the slider there before the read was refused.
        session.setAfGain(0.3);
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        session.feed('get_level: AF\nRPRT -11\n');
        expect(sink.volumes.last, isNull, reason: 'given up with the read: no read would move it again');
        sink.sent.clear();
        async.elapse(kPollSlow + const Duration(milliseconds: 10));
        expect(sink.sent.where((c) => c.contains('l AF')), isEmpty);
        session.setAfGain(0.5);
        expect(sink.sent.last, 'L AF 0.500\n');
        expect(sink.volumes.last, isNull, reason: 'set, and not shown');
        session.teardown();
      });
    });
  });

  group('RIT and XIT', () {
    test('are each offset, and switched by the RIT and XIT functions', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        expect(sink.sent, containsAll(['+j currVFO\n', '+z currVFO\n', '+u currVFO RIT\n', '+u currVFO XIT\n']));
        // Shown only once all four are read: a switch not yet said would read as off.
        session.feed('get_rit: currVFO\nRIT: 150\nRPRT 0\nget_xit: currVFO\nXIT: -300\nRPRT 0\nget_func: currVFO:RIT\n1\nRPRT 0\n');
        expect(sink.ritXits, isEmpty);
        session.feed('get_func: currVFO:XIT\n0\nRPRT 0\n');
        expect(sink.ritXits, [const RitXit(rit: true, ritHz: 150, xitHz: -300)]);
        session.teardown();
      });
    });

    test('a set sends only what differs, then reads them back', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nRIT: 0\nXIT: 0\nget_func: RIT\n0\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        sink.sent.clear();
        session.setRitXit(const RitXit(xit: true, xitHz: 200));
        expect(sink.sent, ['+Z 200\n', '+U XIT 1\n', ..._firstPollRitXit]);
        expect(sink.ritXits.last, const RitXit(xit: true, xitHz: 200), reason: 'reported as set, before the read-back');
        session.teardown();
      });
    });

    test('without the functions, a clarifier is on while it is offset, and off sets the offset to 0', () {
      // A backend with no RIT function switches RIT by its offset: a switch read from nothing would
      // never show it on, and an off that left the offset would leave it on.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nRIT: 120\nXIT: 0\nget_func: RIT\nRPRT -11\nget_func: XIT\nRPRT -11\n');
        // XIT off at 0 has nothing to send to come on; RIT, offset, can still be switched off.
        expect(sink.ritXits, [const RitXit(rit: true, ritHz: 120, xitSwitches: false)]);
        sink.sent.clear();
        session.setRitXit(const RitXit(ritHz: 120));
        expect(sink.sent.first, '+J 0\n');
        expect(sink.sent, isNot(contains(startsWith('+U '))));
        expect(sink.ritXits.last, const RitXit(ritSwitches: false, xitSwitches: false));
        // From 0, a nudge is how such a backend's clarifier comes on: dropped, the offset could
        // never be moved from where it starts.
        sink.sent.clear();
        session.setRitXit(const RitXit(ritHz: 10, ritSwitches: false, xitSwitches: false));
        expect(sink.sent.first, '+J 10\n');
        expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 10, xitSwitches: false));
        session.teardown();
      });
    });

    // rigctld answers in turn: the poll's +j asked before a set answers after it with the old
    // offset. Taken, it pulls the offset back, and a held key's next step starts there.
    test('an answer to a read asked before a set does not undo it', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\n');
        session.setRitXit(const RitXit());
        expect(sink.ritXits, isEmpty, reason: 'nothing read yet');
        session.feed('RIT: 0\nXIT: 0\nget_func: RIT\n1\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        expect(sink.ritXits.last, const RitXit(rit: true));
        // The next round of reads goes out with the fifth poll; a set made while they are on the
        // way is answered after them.
        sink.sent.clear();
        for (var i = 0; i < 5 && !sink.sent.contains('+j\n'); i++) {
          async.elapse(const Duration(seconds: 5));
        }
        expect(sink.sent, contains('+j\n'));
        session.setRitXit(const RitXit(rit: true, ritHz: 50));
        session.feed('RIT: 0\nXIT: 0\nget_func: RIT\n1\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 50));
        session.feed('RIT: 50\nXIT: 0\nget_func: RIT\n1\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 50));
        session.teardown();
      });
    });

    // Left showing, the row would keep values no read moves again, with every control dead.
    test('a backend that refuses a read it answered before takes the controls away', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nRIT: 150\nXIT: 0\nget_func: RIT\n1\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        expect(sink.ritXits.last, isNotNull);
        session.feed('get_rit:\nRPRT -1\n');
        expect(sink.ritXits.last, isNull);
        session.teardown();
      });
    });

    test('a set the backend refuses is said, once; one it takes is not', () {
      // Refused, the next read puts the control back: without a word, the key or knob seems to
      // do nothing. Said on an RPRT 0 too, the operator hears of a refusal on every change.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nRIT: 0\nXIT: 0\nget_func: RIT\n0\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        var refusals = 0;
        session.setRitXit(const RitXit(rit: true, ritHz: 50), refused: () => refusals++);
        session.feed('set_rit: 50\nRPRT 0\nset_func: RIT 1\nRPRT 0\n');
        expect(refusals, 0);
        session.setRitXit(const RitXit(rit: true, ritHz: 60), refused: () => refusals++);
        session.feed('set_rit: 60\nRPRT -9\n');
        expect(refusals, 1);
        session.feed('set_func: RIT 1\nRPRT -9\n');
        expect(refusals, 1, reason: "one set's refusal is said once, however many of its commands the backend refuses");
        session.teardown();
      });
    });

    test('an offset read that fails is said, and retired after a second failure; a timeout never retires it', () {
      // Neither would retire it, a backend that fails get_rit every time is asked every poll for
      // the rest of the connection, with nothing said. A timeout or a radio powered off is a radio
      // switched off, and retiring on it would lose the clarifiers for having been off a while.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nget_rit:\nRPRT -5\nget_rit:\nRPRT -20\nget_rit:\nRPRT -5\n');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 60));
        expect(sink.sent, contains('+j\n'), reason: 'timeouts and a radio off never retire the read');
        session.feed('send_morse: CQ\nRPRT -4\n');
        session.feed('get_rit:\nRPRT -8\n');
        expect(
          sink.diagnostics.last,
          allOf(contains('failed get_rit -8'), contains('refused send_morse -4')),
          reason: 'one failure is not yet a retirement, and hides no CW refusal',
        );
        session.feed('get_rit:\nRPRT -8\n');
        expect(sink.diagnostics.last, allOf(contains('refused get_rit -8'), isNot(contains('failed get_rit'))));
        sink.sent.clear();
        async.elapse(const Duration(seconds: 60));
        expect(sink.sent, isNot(contains('+j\n')));
        session.teardown();
      });
    });

    test('an offset read that fails on the air is not counted against it', () {
      // A radio may refuse reads while it transmits; counted, one long over would retire its
      // clarifiers for the rest of the connection.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nPTT: 1\nget_rit:\nRPRT -9\nget_rit:\nRPRT -9\nget_rit:\nRPRT -9\nPTT: 0\n');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 60));
        expect(sink.sent, contains('+j\n'));
        session.teardown();
      });
    });

    test('a backend that refuses either offset is offered neither, and not asked again', () {
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nRIT: 0\nget_xit:\nRPRT -11\nget_func: RIT\n0\nRPRT 0\nget_func: XIT\n0\nRPRT 0\n');
        expect(sink.ritXits, isEmpty);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 60));
        expect(sink.sent, isNot(contains('+j\n')));
        session.setRitXit(const RitXit(rit: true));
        expect(sink.sent, isNot(contains(startsWith('+J'))));
        session.teardown();
      });
    });
  });

  group('the transmit monitor', () {
    test('MONITOR_GAIN is the level, and 0 while MON is off', () {
      // The gain alone would show a level the operator cannot hear while the
      // monitor is switched off.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 1\n');
        sink.sent.clear();
        session.feed('get_mode: currVFO\nMode: USB\nPassband: 2400\nRPRT 0\n');
        expect(sink.sent, ['+u currVFO MON\n', '+l currVFO MONITOR_GAIN\n'], reason: 'read once the mode is known');
        session.feed('get_func: currVFO:MON\n1\nRPRT 0\nget_level: currVFO:MONITOR_GAIN\n0.400000\nRPRT 0\n');
        expect(sink.monitorLevels.last, 0.4);
        session.feed('get_func: currVFO:MON\n0\nRPRT 0\n');
        expect(sink.monitorLevels.last, 0);
        sink.sent.clear();
        session.feed('get_mode: currVFO\nMode: USB\nPassband: 2400\nRPRT 0\n');
        expect(sink.sent, isEmpty, reason: 'the same mode polled again is not a reason to ask');
        session.teardown();
      });
    });

    test('the monitor is read again on the poll, a fraction of as often as the frequency', () {
      // Read only on a mode change, a MONI knob turned on the radio, or one
      // failed read, would leave the slider wrong or gone all session.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nMode: USB\n');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 30));
        final frequencyPolls = sink.sent.where((line) => line == '+f\n').length;
        final monitorReads = sink.sent.where((line) => line == '+l MONITOR_GAIN\n').length;
        expect(monitorReads, greaterThan(0));
        expect(monitorReads, lessThan(frequencyPolls), reason: 'nothing moves the monitor often enough to read it every poll');
        session.teardown();
      });
    });

    test('in CW there is no slider, and leaving CW reads the monitor again', () {
      // Whether a backend's MONITOR_GAIN is the sidetone varies, so in CW the
      // slider could move nothing heard.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nMode: USB\nget_func: MON\n1\nRPRT 0\nget_level: MONITOR_GAIN\n0.5\nRPRT 0\n');
        sink.sent.clear();
        session.feed('Mode: CW\n');
        expect(sink.monitorLevels.last, isNull);
        expect(sink.sent, isEmpty, reason: 'nothing asked for a slider that is hidden');
        session.setMonitorLevel(0.8);
        expect(sink.sent, isEmpty, reason: 'a set in CW reaches nothing the operator hears');
        session.feed('Mode: PKTUSB\n');
        expect(sink.monitorLevels.last, 0.5);
        expect(sink.sent, ['+u MON\n', '+l MONITOR_GAIN\n']);
        session.teardown();
      });
    });

    test('a set switches on a monitor that is off, never off, and reads back', () {
      // A level above 0 on a switched-off monitor moves a slider that stays
      // silent; 0 must only turn it down.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nMode: LSB\nget_func: MON\n0\nRPRT 0\nget_level: MONITOR_GAIN\n0.2\nRPRT 0\n');
        sink.sent.clear();
        session.setMonitorLevel(0.6);
        expect(sink.sent, ['L MONITOR_GAIN 0.600\n', 'U MON 1\n', '+l MONITOR_GAIN\n']);
        expect(sink.monitorLevels.last, 0.6, reason: 'reported as set, before the read-back');
        sink.sent.clear();
        session.setMonitorLevel(0);
        expect(sink.sent, ['L MONITOR_GAIN 0.000\n', '+l MONITOR_GAIN\n']);
        session.teardown();
      });
    });

    test('a backend that refuses the gain is not asked again and shows no slider', () {
      // Asked on every mode change, a refused level is a refusal per change;
      // and a backend with a gain but no MON switch still has a level to show.
      fakeAsync((async) {
        final sink = _FakeSink();
        final session = _stateOnlySession(sink);
        session.startUpdates();
        session.feed('ChkVFO: 0\nMode: USB\nget_func: MON\nRPRT -11\nget_level: MONITOR_GAIN\n0.3\nRPRT 0\n');
        expect(sink.monitorLevels.last, 0.3, reason: 'no switch: the gain is the level');
        session.feed('get_level: MONITOR_GAIN\nRPRT -11\n');
        expect(sink.monitorLevels.last, isNull);
        sink.sent.clear();
        session.feed('Mode: CW\nMode: USB\n');
        session.setMonitorLevel(0.5);
        expect(sink.sent.where((c) => c.contains('MON')), isEmpty);
        session.teardown();
      });
    });
  });
}
