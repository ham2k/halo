// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Yaesu transmit monitor (`ML`), with no radio and no serial port.
// Pinned against the line's CAT manuals (and hamlib's `newcat` for the
// FT-710 and FTDX1200) — not against a radio: none of this has met one.

import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/ft891_driver.dart';
import 'package:ham2k_logger/services/cat/drivers/yaesu_cat_codec.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/telemetry_poller.dart';

class _Sink implements EquipmentSink, MonitorLevelSink {
  final sent = <String>[];
  final levels = <double?>[];

  @override
  void reportMonitorLevel(double? level) => levels.add(level);

  @override
  void send(List<int> bytes) => sent.add(ascii.decode(bytes));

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
  void reportDiagnostic(String? note) {}
  @override
  void reportProblem(String? message) {}
  @override
  void reportChannels(List<EquipmentChannel> channels) {}
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() {}
}

extension on Ft891Session {
  void feed(String text) => handleData(Uint8List.fromList(ascii.encode(text)));
}

const _ft891 = '0650';
const _ftdx5000 = '0362';

void main() {
  group('the codec', () {
    test('reads and sets the level under P1 1 and the switch under P1 0', () {
      expect(buildReadMonitorLevelCommand(), 'ML1;');
      expect(buildReadMonitorSwitchCommand(), 'ML0;');
      expect(buildSetMonitorSwitchCommand(true), 'ML0001;');
      expect(buildSetMonitorSwitchCommand(false), 'ML0000;');
      expect(buildSetMonitorLevelCommand(50, yaesuMonitorRangesById[_ft891]!), 'ML1050;');
    });

    test('a level is clamped to the radio\'s own range', () {
      // The FTDX5000's level starts at 001: an `ML1000;` is outside what its
      // manual documents, and the FT-891's 100 is not the FTDX5000's top.
      final ftdx5000 = yaesuMonitorRangesById[_ftdx5000]!;
      expect(buildSetMonitorLevelCommand(0, ftdx5000), 'ML1001;');
      expect(buildSetMonitorLevelCommand(300, ftdx5000), 'ML1255;');
      expect(buildSetMonitorLevelCommand(255, yaesuMonitorRangesById[_ft891]!), 'ML1100;');
    });

    test('an answer is read only in the manual\'s layout', () {
      expect(parseMonitorParams('1050'), (on: null, level: 50));
      expect(parseMonitorParams('0001'), (on: true, level: null));
      expect(parseMonitorParams('0000'), (on: false, level: null));
      // A switch answer that is neither off nor on, or a frame that lost or
      // gained a digit, would otherwise read as a level or a switch.
      expect(parseMonitorParams('0002'), isNull);
      expect(parseMonitorParams('105'), isNull);
      expect(parseMonitorParams('10500'), isNull);
      expect(parseMonitorParams('2050'), isNull);
    });

    test('only the radios a reference covers have a range, each its own', () {
      for (final id in ['0650', '0570', '0670', '0761', '0681', '0682', '0462', '0800', '0583']) {
        expect(yaesuMonitorRangesById[id], (low: 0, top: 100, switched: true), reason: id);
      }
      // A 0-100 table on these would set a quarter of what the operator picked.
      for (final id in ['0251', '0252', _ftdx5000]) {
        expect(yaesuMonitorRangesById[id], (low: 1, top: 255, switched: true), reason: id);
      }
      // FT-950: no reference gives its range. FT-450, FTX-1: none here at all.
      for (final id in ['0310', '0241', '0244', '0840', '9999']) {
        expect(yaesuMonitorRangesById[id], isNull, reason: id);
      }
    });
  });

  group('the session', () {
    late _Sink sink;
    late Ft891Session session;

    setUp(() {
      sink = _Sink();
      session = Ft891Session(sink, config: const {telemetryIntervalConfigKey: 600000});
    });

    List<String> monitorCommands() => sink.sent.where((c) => c.startsWith('ML')).toList();

    test('asks once the radio says what it is, and reports the level of its range', () {
      session.feed('MD02;');
      expect(monitorCommands(), isEmpty, reason: 'not before the radio has said what it is');
      session.feed('ID$_ft891;');
      expect(monitorCommands(), ['ML0;', 'ML1;']);
      session.feed('ML0001;ML1050;');
      expect(sink.levels, [0.5]);
    });

    test('asks only once the mode is known as well, whichever answers first', () {
      // Asked before the mode, a read is spent on what CW would not show,
      // and the startup's mode answer asks it all over again.
      session.feed('ID$_ft891;');
      expect(monitorCommands(), isEmpty);
      session.feed('MD02;');
      expect(monitorCommands(), ['ML0;', 'ML1;']);
    });

    test('the FTDX5000\'s level is a fraction of 255', () {
      // Read as the FT-891's 0-100, 255 would be a level the slider cannot
      // show.
      session.feed('ID$_ftdx5000;MD02;');
      expect(monitorCommands(), ['ML0;', 'ML1;']);
      session.feed('ML0001;ML1051;');
      expect(sink.levels, [0.2]);
      sink.sent.clear();
      session.setMonitorLevel(0);
      expect(sink.sent, ['ML1001;'], reason: 'its level starts at 001');
    });

    test('a monitor switched off reads as 0, whatever level it is set to', () {
      // The level alone would show a slider at 50 for a monitor nobody hears.
      session.feed('ID$_ft891;MD02;ML0000;ML1050;');
      expect(sink.levels, [0]);
      session.feed('ML0001;');
      expect(sink.levels, [0, 0.5]);
    });

    test('nothing is reported until the switch has answered as well', () {
      // A level reported alone would show a monitor that may be off.
      session.feed('ID$_ft891;MD02;ML1050;');
      expect(sink.levels, isEmpty);
    });

    test('CW reports null, and leaving it reports the voice monitor again', () {
      // No CAT manual says `ML` is the sidetone: in CW a slider over it
      // would move nothing the operator hears.
      session.feed('ID$_ft891;MD02;ML0001;ML1050;');
      sink.sent.clear();
      session.feed('MD03;');
      expect(sink.levels, [0.5, null]);
      expect(monitorCommands(), isEmpty, reason: 'nothing is read for a level that is not shown');
      session.setMonitorLevel(0.8);
      expect(monitorCommands(), isEmpty, reason: 'a set in CW would move the voice monitor unseen');
      session.feed('MD02;');
      expect(sink.levels, [0.5, null, 0.5]);
      expect(monitorCommands(), ['ML0;', 'ML1;'], reason: 'read again on leaving CW');
    });

    test('a set sends the level and shows it at once', () {
      session.feed('ID$_ft891;MD02;ML0001;ML1050;');
      sink.sent.clear();
      session.setMonitorLevel(0.3);
      expect(sink.sent, ['ML1030;'], reason: 'a monitor already on is not switched again');
      expect(sink.levels.last, 0.3, reason: 'without the report the slider jumps back until the next read');
    });

    test('a level above 0 switches on a monitor that is off; 0 never switches it off', () {
      session.feed('ID$_ft891;MD02;ML0000;ML1050;');
      sink.sent.clear();
      session.setMonitorLevel(0);
      expect(sink.sent, ['ML1000;'], reason: 'turning it down is not switching it off');
      session.setMonitorLevel(0.4);
      expect(sink.sent, ['ML1000;', 'ML1040;', 'ML0001;']);
      expect(sink.levels.last, 0.4);
      sink.sent.clear();
      session.setMonitorLevel(0);
      expect(sink.sent, ['ML1000;'], reason: 'a monitor this set switched on stays on');
      expect(sink.levels.last, 0);
    });

    test('a radio with no range is never asked, a set sends nothing, and an answer is ignored', () {
      for (final id in ['0310', '0241', '0840']) {
        fakeAsync((async) {
          final sink = _Sink();
          final session = Ft891Session(sink, config: const {telemetryIntervalConfigKey: 600000});
          session.startUpdates();
          session.feed('ID$id;MD02;');
          async.elapse(const Duration(minutes: 1));
          session.setMonitorLevel(0.5);
          // An `ML` answer on the line is another program's question.
          session.feed('ML0001;ML1050;');
          expect(sink.sent.where((c) => c.startsWith('ML')), isEmpty, reason: id);
          expect(sink.levels, isEmpty, reason: id);
          session.teardown();
        });
      }
    });

    test('is read far less often than the frequency, but still read', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ID$_ft891;MD02;ML0001;ML1050;');
        sink.sent.clear();
        async.elapse(const Duration(minutes: 2));
        final fa = sink.sent.where((c) => c == 'FA;').length;
        final ml = sink.sent.where((c) => c == 'ML1;').length;
        expect(ml, greaterThan(1), reason: 'a level turned on the front panel with AI off must still be seen');
        expect(ml, lessThanOrEqualTo(fa ~/ 4), reason: 'not riding on every state poll');
        session.teardown();
      });
    });

    test('a refused switch is seen to refuse, though the level beside it answers', () {
      // `?;` names no command: taken as answered by the ML1 after it, a
      // refused ML0 would hide the slider all session, asked every read.
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ID$_ftdx5000;MD02;');
        session.feed('?;ML1051;');
        async.elapse(const Duration(minutes: 1));
        session.feed('?;ML1051;');
        async.elapse(const Duration(minutes: 1));
        sink.sent.clear();
        async.elapse(const Duration(minutes: 2));
        expect(monitorCommands(), isEmpty, reason: 'given up, as a refused read is');
        session.teardown();
      });
    });

    test('a radio that refuses ML twice is reported as having no monitor, and is not asked again', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('ID$_ft891;MD02;ML0001;ML1050;');
        sink.sent.clear();
        async.elapse(const Duration(minutes: 1));
        session.feed('?;');
        async.elapse(const Duration(minutes: 1));
        expect(sink.levels, [0.5], reason: 'one refusal is not yet proof: `?;` names no command');
        session.feed('?;');
        async.elapse(const Duration(minutes: 1));
        expect(sink.levels.last, isNull);

        sink.sent.clear();
        async.elapse(const Duration(minutes: 2));
        session.setMonitorLevel(0.8);
        session.feed('ML1070;');
        expect(monitorCommands(), isEmpty, reason: 'asking on would put a refusal on the line every read');
        expect(sink.levels.last, isNull, reason: 'after giving up, an `ML` on the line is another program\'s');
        session.teardown();
      });
    });
  });
}
