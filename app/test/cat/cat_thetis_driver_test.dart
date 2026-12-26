// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Thetis session (an ANAN, through the program that runs it), with no
// radio and no Thetis. Built from Thetis's CAT reference alone; what these
// pin is that reading, so a change that drifts from the document fails here
// rather than on the air.
//
// The traps: the shared framer reads every answer as command `ZZ`, so a
// session that switched on the frame's command would hear nothing; Thetis's
// drive is a percentage, so watts sent raw would put a 200 W radio at half
// the power asked for; and a mode code the app has no name for must not be
// reported as some other mode.

import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/rated_power_config.dart';
import 'package:ham2k_logger/services/cat/telemetry_poller.dart';
import 'package:ham2k_logger/services/cat/drivers/thetis_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/thetis_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';

class _FakeSink implements EquipmentSink, MonitorLevelSink, RitXitSink {
  final sent = <String>[];
  final ritXits = <RitXit?>[];
  @override
  void reportRitXit(RitXit? ritXit) => ritXits.add(ritXit);
  final monitorLevels = <double?>[];

  @override
  void reportMonitorLevel(double? level) => monitorLevels.add(level);
  final readings = <VfoReading>[];
  final power = <num>[];
  final txReports = <bool>[];
  final keyerSpeeds = <int>[];
  final diagnostics = <String?>[];

  @override
  void send(List<int> bytes) => sent.add(ascii.decode(bytes));
  @override
  void report(VfoReading reading) => readings.add(reading);
  @override
  void reportPower(num watts) => power.add(watts);
  @override
  void reportTransmitting(bool transmitting) => txReports.add(transmitting);
  @override
  void reportMeter(RadioMeter meter, num value) {}
  @override
  void reportKeyerSpeed(int wpm) => keyerSpeeds.add(wpm);
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}
  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);
  @override
  void reportProblem(String? message) {}
  @override
  void reportChannels(List<EquipmentChannel> channels) {}
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() {}
}

extension on ThetisSession {
  void feed(String text) => handleData(Uint8List.fromList(ascii.encode(text)));
}

void main() {
  late _FakeSink sink;
  late ThetisSession session;

  setUp(() {
    sink = _FakeSink();
    session = ThetisSession(sink);
  });

  tearDown(() => session.teardown());

  test('the telemetry field sets how often Thetis is asked whether it is on air', () {
    // The driver offers the field; a poller built without it would keep
    // asking every 200 ms whatever the operator typed.
    fakeAsync((async) {
      final quiet = _FakeSink();
      final slow = ThetisSession(quiet, config: const {telemetryIntervalConfigKey: 1000});
      slow.startUpdates();
      quiet.sent.clear();
      async.elapse(const Duration(milliseconds: 2500));
      expect(quiet.sent.where((c) => c.startsWith('ZZXV')), hasLength(2));
      slow.teardown();
    });
  });

  group('reading', () {
    test('a ZZFA answer is a frequency, even split across reads', () {
      session.feed('ZZFA0001407');
      session.feed('4150;');
      expect(sink.readings, [const VfoReading(freqKHz: 14074.15)]);
    });

    test('data sidebands read as the app names them, not as RTTY', () {
      session.feed('ZZMD07;ZZMD09;');
      expect(sink.readings.map((r) => r.mode), ['DATA-USB', 'DATA-LSB']);
    });

    test('CWU is CW and CWL is CW-R, the pairing Thetis makes for TS-2000', () {
      session.feed('ZZMD04;ZZMD03;');
      expect(sink.readings.map((r) => r.mode), ['CW', 'CW-R']);
    });

    test('a mode the app has no name for is not reported as another one', () {
      // DSB, SPEC, DRM: reporting any of them as USB or AM would overwrite a
      // logged mode with one the radio is not in.
      session.feed('ZZMD02;ZZMD08;ZZMD11;');
      expect(sink.readings, isEmpty);
      session.feed('ZZMD10;');
      expect(sink.readings.single.mode, 'AM', reason: 'SAM is AM in a log');
    });

    test('a truncated frequency is not read as a frequency', () {
      session.feed('ZZFA14074000;');
      expect(sink.readings, isEmpty);
    });
  });

  group('split', () {
    test('ZZSP says split, and VFO B is asked where it transmits — never the dial', () {
      session.feed('ZZSP1;');
      expect(sink.readings.last, const VfoReading(split: true));
      expect(sink.sent.last, 'ZZFB;');
      session.feed('ZZFB00014205000;');
      expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14205));
      session.feed('ZZSP0;');
      expect(sink.readings.last, const VfoReading(split: false));
      expect(sink.readings.where((r) => r.freqKHz != null), isEmpty);
    });

    test('split goes out as VFO B, then split on, read back', () {
      session.setSplit(14205);
      expect(sink.sent, ['ZZFB00014205000;', 'ZZSP1;', 'ZZSP;']);
      sink.sent.clear();
      session.setSplit(null);
      expect(sink.sent, ['ZZSP0;', 'ZZSP;']);
    });
  });

  group('power is a share of the rated output', () {
    test('drive reads back as watts of the configured rating', () {
      session = ThetisSession(sink, config: {ratedWattsConfigKey: 200});
      session.feed('ZZPC050;');
      expect(sink.power, [100]);
    });

    test('a set sends the percentage, not the watts', () {
      session = ThetisSession(sink, config: {ratedWattsConfigKey: 200});
      session.setPower(50);
      // ZZPC050 would put a 200 W ANAN at 100 W.
      expect(sink.sent, ['ZZPC025;', 'ZZPC;']);
    });

    test('a stored rating that came back from JSON as a string still counts', () {
      session = ThetisSession(sink, config: {ratedWattsConfigKey: '10'});
      session.setPower(5);
      expect(sink.sent.first, 'ZZPC050;');
    });

    test('no rating, or a nonsense one, is the 100 W of most ANANs', () {
      for (final rated in [null, 0, -5, 'lots']) {
        sink.sent.clear();
        session = ThetisSession(sink, config: {ratedWattsConfigKey: rated});
        session.setPower(30);
        expect(sink.sent.first, 'ZZPC030;', reason: 'rated $rated');
      }
    });
  });

  group('transmit state', () {
    test('MOX and TUNE are both on the air; split alone is not', () {
      session.feed('ZZXV0064;'); // MOX
      session.feed('ZZXV0008;'); // split only
      session.feed('ZZXV0128;'); // TUNE: a carrier, nothing may switch under it
      expect(sink.txReports, [true, false, true]);
    });

    test('the three-digit width the reference draws is read too', () {
      session.feed('ZZXV064;');
      expect(sink.txReports, [true]);
    });

    test('a teardown while keyed unkeys first', () {
      session.setPtt(true);
      expect(sink.sent, ['ZZTX1;']);
      session.teardown();
      expect(sink.sent[1], 'ZZTX0;');
    });

    test('a teardown after an unkey sends no second unkey', () {
      session.setPtt(true);
      session.setPtt(false);
      sink.sent.clear();
      session.teardown();
      expect(sink.sent, isEmpty);
    });
  });

  group('commands', () {
    test('a retune is eleven digits of Hz on VFO A', () {
      session.setFrequency(7074.5);
      expect(sink.sent, ['ZZFA00007074500;']);
    });

    test('a mode Thetis has no code for sends nothing', () {
      session.setMode('DATA-USB');
      session.setMode('PSK');
      expect(sink.sent, ['ZZMD07;']);
    });

    test('settable modes are exactly the ones a set can send', () {
      final modes = const ThetisDriver().settableModes(const {});
      for (final mode in modes) {
        expect(buildThetisSetModeCommand(mode), isNotNull, reason: mode);
      }
      expect(modes, containsAll(['LSB', 'USB', 'CW', 'AM', 'FM', 'DATA-USB', 'DATA-LSB']));
    });
  });

  group('CW through CWX', () {
    test('text goes out padded to 24, and a stop is ZZSS', () {
      session.sendCw('CQ');
      expect(sink.sent.single, 'ZZKY CQ${' ' * 22};');
      session.stopCw();
      expect(sink.sent.last, 'ZZSS;');
    });

    test('a speed set reads back, and the answer is reported', () {
      session.setKeyerSpeed(150);
      expect(sink.sent, ['ZZKS099;', 'ZZKS;'], reason: 'clamped to CWX range');
      session.feed('ZZKS025;');
      expect(sink.keyerSpeeds, [25]);
    });
  });

  group('the transmit monitor', () {
    test('ZZTM is the level of 100, and 0 while ZZMO says MON is off', () {
      // The gain alone would show a level the operator cannot hear while MON
      // is off; read raw, 040 would be 40 times full scale.
      session.feed('ZZMD01;ZZMO1;ZZTM040;');
      expect(sink.monitorLevels.last, 0.4);
      session.feed('ZZMO0;');
      expect(sink.monitorLevels.last, 0);
    });

    test('in CW there is no slider, and it comes back on leaving CW', () {
      // ZZTM is the voice monitor; Thetis's sidetone is a setting of its own,
      // so a slider in CW would move nothing heard.
      session.feed('ZZMD00;ZZMO1;ZZTM050;ZZMD04;');
      expect(sink.monitorLevels.last, isNull);
      sink.sent.clear();
      session.setMonitorLevel(0.8);
      expect(sink.sent, isEmpty, reason: 'a set in CW reaches nothing the operator hears');
      session.feed('ZZMD07;');
      expect(sink.monitorLevels.last, 0.5);
    });

    test('a set switches on MON when it is off, never off, and reads back', () {
      // A level above 0 with MON off moves a slider that stays silent; 0 must
      // only turn it down.
      session.feed('ZZMD01;ZZMO0;ZZTM010;');
      sink.sent.clear();
      session.setMonitorLevel(0.25);
      expect(sink.sent, ['ZZTM025;', 'ZZMO1;', 'ZZTM;']);
      expect(sink.monitorLevels.last, 0.25, reason: 'reported as set, before the read-back');
      sink.sent.clear();
      session.setMonitorLevel(0);
      expect(sink.sent, ['ZZTM000;', 'ZZTM;']);
    });

    test('a Thetis that answers ?; is not asked again, and shows no slider', () {
      // Asked on every state poll, a refused ZZTM would be a refusal a poll for
      // the life of the connection. One ?; alone is not enough: it names no
      // command, and may be another read's.
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ZZMD01;?;?;');
        async.elapse(const Duration(seconds: 10));
        session.feed('?;?;');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent.where((c) => c.startsWith('ZZTM') || c.startsWith('ZZMO')), isEmpty);
        expect(sink.diagnostics, contains(contains('ZZTM')));
        expect(sink.monitorLevels.last, isNull);
        session.teardown();
      });
    });

    test('an answered ZZTM keeps being asked whatever else is refused', () {
      // A ?; for another command in the same poll must not cost the monitor
      // its read once ZZTM has answered.
      fakeAsync((async) {
        session.startUpdates();
        for (var i = 0; i < 4; i++) {
          session.feed('?;ZZMO1;ZZTM030;?;');
          async.elapse(const Duration(seconds: 5));
        }
        sink.sent.clear();
        async.elapse(const Duration(seconds: 5));
        expect(sink.sent, contains('ZZTM;'));
        session.teardown();
      });
    });
  });

  group('RIT and XIT', () {
    // XIT is ZZXS: Thetis's ZZXT is the X2TR switch, and setting it would key a transverter.
    test('are ZZRT and ZZXS, each with its own offset, once all four are said', () {
      session.startUpdates();
      // Shown before all four are known, a switch not yet said would read as off.
      session.feed('ZZRT1;ZZRF-00150;ZZXS0;');
      expect(sink.ritXits, isEmpty);
      session.feed('ZZXF+00300;');
      expect(sink.ritXits, [const RitXit(rit: true, ritHz: -150, xitHz: 300)]);
      session.feed('ZZXS1;');
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: -150, xit: true, xitHz: 300));
    });

    test('a set sends only what differs, signed and five digits, and reads each back', () {
      session.startUpdates();
      session.feed('ZZRT0;ZZRF+00000;ZZXS0;ZZXF+00000;');
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, ritHz: -75));
      expect(sink.sent, ['ZZRT1;', 'ZZRT;', 'ZZRF-00075;', 'ZZRF;']);
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: -75), reason: 'reported as set, before the read-back');
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, ritHz: -75));
      expect(sink.sent, isEmpty);
    });

    // Thetis answers in turn: the poll's ZZRF; asked before a set answers after it with the old
    // offset. Taken, it pulls the offset back, and a held key's next step starts there.
    test('an answer to a read asked before a set does not undo it', () {
      session.startUpdates();
      session.feed('ZZRT1;ZZRF+00000;ZZXS0;ZZXF+00000;');
      sink.sent.clear();
      session.setRitXit(const RitXit(rit: true, ritHz: 50));
      session.setRitXit(const RitXit(rit: true, ritHz: 100));
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 100));
      // The two read-backs, in turn: the first predates the second set.
      session.feed('ZZRF+00050;');
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 100));
      session.feed('ZZRF+00100;');
      expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 100));
      expect(sink.sent, ['ZZRF+00050;', 'ZZRF;', 'ZZRF+00100;', 'ZZRF;']);
    });

    // RIT's answers reset the one read every poll: judged together, a refused XIT is asked
    // forever, and RIT is never shown, its fourth value never coming.
    test('a Thetis that refuses XIT keeps RIT, with XIT off and never set', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ZZMO1;ZZTM030;ZZRT1;ZZRF+00050;?;?;');
        async.elapse(const Duration(seconds: 10));
        session.feed('ZZMO1;ZZTM030;ZZRT1;ZZRF+00050;?;?;');
        async.elapse(const Duration(seconds: 10));
        expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 50, xitSwitches: false));
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent, contains('ZZRT;'));
        expect(sink.sent.where((c) => c.startsWith('ZZXS') || c.startsWith('ZZXF')), isEmpty);
        session.setRitXit(const RitXit(rit: true, ritHz: 50, xit: true, xitHz: 100, xitSwitches: false));
        expect(sink.sent.where((c) => c.startsWith('ZZXS') || c.startsWith('ZZXF')), isEmpty);
        session.teardown();
      });
    });

    test('a Thetis that refuses only the XIT switch still gives XIT up, and keeps RIT', () {
      // The offset's answer lands beside the switch's `?;`: reset by it, the XIT read would never
      // be given up, and with its switch never known RIT would stay hidden too.
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ZZMO1;ZZTM030;ZZRT1;ZZRF+00050;?;ZZXF+00000;');
        async.elapse(const Duration(seconds: 10));
        session.feed('ZZMO1;ZZTM030;ZZRT1;ZZRF+00050;?;ZZXF+00000;');
        async.elapse(const Duration(seconds: 10));
        expect(sink.ritXits.last, const RitXit(rit: true, ritHz: 50, xitSwitches: false));
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent.where((c) => c.startsWith('ZZXS') || c.startsWith('ZZXF')), isEmpty);
        session.teardown();
      });
    });

    test('a Thetis that answers ?; to them is not asked again, and offers neither', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ZZMO1;ZZTM030;?;?;?;?;');
        async.elapse(const Duration(seconds: 10));
        session.feed('ZZMO1;ZZTM030;?;?;?;?;');
        sink.sent.clear();
        async.elapse(const Duration(seconds: 10));
        expect(sink.sent.where((c) => c.startsWith('ZZRT') || c.startsWith('ZZXF')), isEmpty);
        expect(sink.sent, contains('ZZTM;'), reason: "the monitor's own read is not the clarifiers' refusal");
        session.setRitXit(const RitXit(rit: true));
        expect(sink.sent.where((c) => c.startsWith('ZZRT')), isEmpty);
        session.teardown();
      });
    });
  });

  test('connecting asks for the version, the state and the keyer speed', () {
    session.startUpdates();
    expect(sink.sent, ['ZZVN;', 'ZZFA;', 'ZZMD;', 'ZZPC;', 'ZZSP;', 'ZZMO;', 'ZZTM;', 'ZZRT;', 'ZZRF;', 'ZZXS;', 'ZZXF;', 'ZZKS;']);
    session.feed('ZZVN2.10.3.9;');
    session.feed('ZZVN2.10.3.9;');
    expect(sink.diagnostics, ['Thetis 2.10.3.9'], reason: 'said once a connection');
  });

  test('the rated power field refuses what is not a rating', () {
    const driver = ThetisDriver();
    expect(driver.validateField(ratedWattsConfigKey, '', const {}), isNull);
    expect(driver.validateField(ratedWattsConfigKey, '200', const {}), isNull);
    expect(driver.validateField(ratedWattsConfigKey, '0', const {}), isNotNull);
    expect(driver.validateField(ratedWattsConfigKey, '12.5', const {}), isNotNull);
    expect(driver.validateField(ratedWattsConfigKey, '1000', const {}), isNotNull, reason: "an amplifier's output would shrink every drive share fivefold");
  });

  test('the ANAN entry connects to Thetis on its own default port', () {
    final type = EquipmentRegistry().typeFor('anan-thetis-tcp');
    expect(type, isNotNull);
    expect(type!.driver, isA<ThetisDriver>());
    expect(type.defaultConfig['port'], 13013);
  });
}
