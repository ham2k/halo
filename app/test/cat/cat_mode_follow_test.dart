// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The mode following the frequency (cat_mode_follow.dart): what a tune that
// names no mode does to the one in force.
//
// Half of this is refusals. A mode changed under an operator who chose it, or
// under a program running the radio, costs more than one left behind.

import 'dart:async';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/vfo_keys.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_secure_storage.dart';

class _FakeConnection implements EquipmentConnection {
  final _data = StreamController<Uint8List>();
  final _closed = Completer<void>();

  @override
  Stream<Uint8List> get data => _data.stream;
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) {}
  @override
  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
    unawaited(_data.close());
  }
}

class _FakeTransport extends EquipmentTransport {
  @override
  String get key => 'fake';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _FakeConnection();
}

class _FakeSession implements TransceiverSession {
  final EquipmentSink sink;
  final List<String> commands = [];

  @override
  Duration? expectedUpdateInterval;

  _FakeSession(this.sink);

  void radioReports({double? freqKHz, String? mode}) => sink.report(VfoReading(freqKHz: freqKHz, mode: mode));

  @override
  void handleData(Uint8List chunk) {}
  @override
  void startUpdates() {}
  @override
  void stopUpdates() {}
  @override
  void setFrequency(double freqKHz) => commands.add('freq:$freqKHz');
  @override
  void setMode(String mode) => commands.add('mode:$mode');
  @override
  void setPower(num watts) => commands.add('power:$watts');
  @override
  void teardown() {}
}

class _FakeDriver extends EquipmentDriver {
  final sessions = <_FakeSession>[];

  @override
  String get key => 'fake-driver';
  @override
  String get name => 'Fake Radio';

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    final session = _FakeSession(sink);
    sessions.add(session);
    return session;
  }
}

EquipmentModel _fakeModel(EquipmentDriver driver, EquipmentTransport transport) => EquipmentModel(
  key: 'fake',
  category: kCategoryTransceiver,
  name: () => 'Fake Radio',
  variants: [EquipmentVariant(key: 'fake-type', driver: driver, transport: transport)],
);

/// A US operator's move, where 14.150 parts CW from phone.
String? _us(double from, String mode, double to, {String? fromMode, bool byRadio = false, bool followed = false}) =>
    modeToFollow(fromKHz: from, fromMode: fromMode ?? mode, toKHz: to, mode: mode, byRadio: byRadio, followed: followed, ituRegion: 2, countryCode: 'us');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('modeToFollow', () {
    test('a move into another segment brings its mode', () {
      expect(_us(14250, 'USB', 14030), 'CW');
      expect(_us(14030, 'CW', 14250), 'SSB');
      expect(_us(14030, 'CW', 14074), 'FT8');
      expect(_us(14074, 'FT8', 14030), 'CW');
    });

    test('a mode chosen against the band plan survives a move within the segment', () {
      // The trap: guessing at every move, as typing does, takes CW away from
      // an operator working it among the phone stations at the first nudge.
      expect(_us(14250, 'CW', 14251), isNull);
      expect(_us(14250, 'FM', 14300), isNull);
    });

    test('either sideband is already SSB', () {
      expect(_us(14030, 'LSB', 14250), isNull);
    });

    test('a mode changed on the way stands', () {
      expect(_us(14250, 'RTTY', 14030, fromMode: 'USB'), isNull);
      // FT8 and the data mode a radio runs it in are not a change.
      expect(_us(14074, 'DATA-USB', 14030, fromMode: 'FT8'), 'CW');
    });

    test('where the operator is licensed decides the segment', () {
      // Phone starts at 7.060 in Spain, and 7.070 is still CW in the US.
      expect(_us(7030, 'CW', 7070), isNull);
      expect(modeToFollow(fromKHz: 7030, fromMode: 'CW', toKHz: 7070, mode: 'CW', ituRegion: 1, countryCode: 'es'), 'SSB');
    });

    test('a radio on another band keeps the mode it recalled there', () {
      expect(_us(14250, 'USB', 7030, byRadio: true), isNull);
      expect(_us(14250, 'USB', 7030), 'CW');
    });

    test('no region, no plan', () {
      expect(modeToFollow(fromKHz: 14250, fromMode: 'USB', toKHz: 14030, mode: 'USB'), isNull);
    });

    test('a radio in a data mode is left to whatever is running it', () {
      // WSJT-X going from FT8 to WSPR lands in the CW segment.
      expect(_us(14074, 'DATA-USB', 14095.6, byRadio: true), isNull);
      // But not where this put it there: an operator pausing on 14.074 would
      // otherwise be stuck in FT8 for the rest of the band.
      expect(_us(14074, 'FT8', 14030, byRadio: true, followed: true), 'CW');
    });
  });

  group('wired to the radio', () {
    late RadioService radio;
    late SettingsService settings;
    late _FakeDriver driver;
    late CatService cat;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      radio = RadioService(prefs, writeDelay: Duration.zero)
        ..ourItuRegion = 2
        ..ourCountryCode = 'us';
      driver = _FakeDriver();
      final transport = _FakeTransport();
      settings = SettingsService(prefs, secureStorage: FakeSecureStorage());
      cat = CatService(
        settings,
        radio: radio,
        registry: EquipmentRegistry(models: [_fakeModel(driver, transport)], transports: {'fake': transport}),
      );
    });

    tearDown(() {
      cat.dispose();
      radio.dispose();
    });

    Future<_FakeSession> restingRadio({double freqKHz = 14250, String mode = 'USB'}) async {
      final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
      await cat.connect(node.uuid);
      final session = driver.sessions.single..radioReports(freqKHz: freqKHz, mode: mode);
      session.commands.clear();
      return session;
    }

    test('the knob settling in another segment sends the radio its mode, once', () async {
      final session = await restingRadio();
      fakeAsync((async) {
        for (var khz = 14240.0; khz >= 14030; khz -= 10) {
          session.radioReports(freqKHz: khz, mode: 'USB');
          async.elapse(const Duration(milliseconds: 200));
        }
        expect(session.commands, isEmpty, reason: 'still turning: the data segment on the way is not where it is going');
        async.elapse(modeFollowDialDelay);
        expect(session.commands, ['mode:CW']);
        expect(radio.vfoA.mode, 'CW');
        expect(radio.vfoA.freq, 14030);
      });
    });

    test('a polled radio\'s next answer is waited for', () async {
      final session = await restingRadio();
      session.expectedUpdateInterval = const Duration(seconds: 2);
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        async.elapse(const Duration(milliseconds: 2900));
        expect(session.commands, isEmpty);
        async.elapse(const Duration(milliseconds: 200));
        expect(session.commands, ['mode:CW']);
      });
    });

    test('a tune on screen brings the mode, a scope click and a step key alike', () async {
      final session = await restingRadio();
      fakeAsync((async) {
        radio.setVfo('vfoA', freq: 14030);
        async.elapse(modeFollowTuneDelay);
        expect(radio.vfoA.mode, 'CW');
        // The frequency again after the mode: a radio that shifts for its CW
        // pitch is otherwise left off the signal that was clicked.
        expect(session.commands.last, 'freq:14030.0');
        expect(session.commands.indexOf('mode:CW'), lessThan(session.commands.length - 1));
        radio.setVfo('vfoA', freq: 14149.99);
        async.elapse(modeFollowTuneDelay);
        stepVfoByKey(radio, 'vfoA', up: true, coarse: true);
        async.elapse(modeFollowTuneDelay);
        expect(radio.vfoA.mode, 'CW', reason: 'the edge itself is still CW');
        stepVfoByKey(radio, 'vfoA', up: true, coarse: true);
        async.elapse(modeFollowTuneDelay);
        expect(radio.vfoA.mode, 'USB');
      });
    });

    test('Radio B\'s VFO follows as Radio A\'s does, each on its own', () async {
      await restingRadio();
      fakeAsync((async) {
        radio.setVfo('vfoB', freq: 7030, mode: 'CW');
        radio.setVfo('vfoB', freq: 7200);
        async.elapse(modeFollowTuneDelay);
        expect(radio.vfo('vfoB').mode, 'LSB');
        expect(radio.vfoA.mode, 'USB');
      });
    });

    test('a tune that names its mode keeps it, the one in force included', () async {
      await restingRadio(freqKHz: 14030, mode: 'CW');
      fakeAsync((async) {
        // A CW spot among the phone stations: the mode is stated, not changed.
        radio.setVfo('vfoA', freq: 14200, mode: 'CW');
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.mode, 'CW');
      });
    });

    test('another program\'s tune keeps the mode', () async {
      await restingRadio();
      fakeAsync((async) {
        radio.setVfo('vfoA', freq: 14030, elsewhere: true);
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.mode, 'USB');
      });
    });

    test('a radio connecting says where it is, and has not moved', () async {
      // The app remembers a VFO from last time; the radio comes up elsewhere.
      radio.setVfo('vfoA', freq: 14030, mode: 'CW');
      final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
      await cat.connect(node.uuid);
      fakeAsync((async) {
        async.elapse(const Duration(seconds: 10));
        final session = driver.sessions.single;
        session.radioReports(freqKHz: 14200, mode: 'CW');
        async.elapse(const Duration(seconds: 10));
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('split: the listening side crossing a segment changes nothing', () async {
      final session = await restingRadio(freqKHz: 7180, mode: 'LSB');
      fakeAsync((async) {
        radio.setVfo('vfoA', freq: 7180, txFreq: 7180);
        session.commands.clear();
        radio.setVfo('vfoA', freq: 7070, txFreq: 7180);
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.mode, 'LSB');
      });
    });

    test('a radio put on the air keeps its mode, then and after', () async {
      final session = await restingRadio();
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        session.sink.reportTransmitting(true);
        async.elapse(modeFollowDialDelay * 2);
        session.sink.reportTransmitting(false);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('an over shorter than the move takes to settle keeps the mode too', () async {
      final session = await restingRadio();
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        async.elapse(const Duration(milliseconds: 200));
        session.sink.reportTransmitting(true);
        async.elapse(const Duration(milliseconds: 200));
        session.sink.reportTransmitting(false);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('a move begun on the air is one too, though the over ends before it settles', () async {
      final session = await restingRadio();
      session.sink.reportTransmitting(true);
      fakeAsync((async) {
        radio.setVfo('vfoA', freq: 14030);
        session.sink.reportTransmitting(false);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('a radio turned while it was not the Main VFO has not moved, back as one', () async {
      final session = await restingRadio();
      final uuid = cat.nodes.single.uuid;
      await cat.setRadio1(null);
      session.radioReports(freqKHz: 14030, mode: 'USB');
      await cat.setRadio1(LocalRadio(uuid));
      fakeAsync((async) {
        session.commands.clear();
        session.radioReports(freqKHz: 14030, mode: 'USB');
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.freq, 14030);
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('a paired device\'s radio rounding a tune made here does not end it', () async {
      radio.setVfo('vfoA', freq: 14250, mode: 'USB');
      fakeAsync((async) {
        radio.setVfo('vfoA', freq: 14030.123);
        radio.setVfo('vfoA', freq: 14030.12, origin: VfoOrigin.radio);
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.mode, 'CW');
      });
    });

    test('a split the radio does not report: its transmit frequency during an over is no move', () async {
      for (final keyedFirst in [true, false]) {
        final session = keyedFirst ? await restingRadio(freqKHz: 7070, mode: 'LSB') : driver.sessions.single;
        fakeAsync((async) {
          // Which of the two a poll reads first is the driver's.
          if (keyedFirst) session.sink.reportTransmitting(true);
          session.radioReports(freqKHz: 7180);
          session.sink.reportTransmitting(true);
          async.elapse(const Duration(seconds: 5));
          // The over's own readings are no return from it.
          session.sink.reportPower(keyedFirst ? 40 : 45);
          session.sink.reportTransmitting(false);
          session.radioReports(freqKHz: 7070);
          async.elapse(modeFollowDialDelay * 2);
          expect(session.commands.where((c) => c.startsWith('mode')), isEmpty, reason: 'keyed first: $keyedFirst');
        });
      }
    });

    test('a radio back where the app left it is heard: its next report is a move', () async {
      // Nothing changes on that first report, so the VFO says nothing of it.
      radio.setVfo('vfoA', freq: 14250, mode: 'USB');
      final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
      await cat.connect(node.uuid);
      final session = driver.sessions.single..radioReports(freqKHz: 14250, mode: 'USB');
      session.radioReports(freqKHz: 14250, mode: 'USB');
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        async.elapse(modeFollowDialDelay);
        expect(radio.vfoA.mode, 'CW');
      });
    });

    test('a power reported first does not make the frequency after it a move', () async {
      radio.setVfo('vfoA', freq: 14030, mode: 'CW');
      final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'radio.local'});
      await cat.connect(node.uuid);
      final session = driver.sessions.single..sink.reportPower(50);
      fakeAsync((async) {
        session.radioReports(freqKHz: 14200, mode: 'CW');
        async.elapse(const Duration(seconds: 10));
        expect(session.commands.where((c) => c.startsWith('mode')), isEmpty);
      });
    });

    test('the first tune on screen after a launch brings the mode', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final remembered = RadioService(prefs, writeDelay: Duration.zero)
        ..ourItuRegion = 2
        ..setVfo('vfoA', freq: 14250, mode: 'USB');
      final launched = CatService(settings, radio: remembered);
      fakeAsync((async) {
        remembered.setVfo('vfoA', freq: 14030);
        async.elapse(modeFollowTuneDelay);
        expect(remembered.vfoA.mode, 'CW');
      });
      launched.dispose();
      remembered.dispose();
    });

    test('another radio made the Main VFO mid-move is not sent the first one\'s', () async {
      final first = await restingRadio();
      final node = await cat.addNode(typeKey: 'fake-type', config: {'host': 'other.local'});
      await cat.connect(node.uuid);
      await cat.setRadio1(LocalRadio(cat.nodes.first.uuid));
      final second = driver.sessions.last;
      first.radioReports(freqKHz: 14250, mode: 'USB');
      fakeAsync((async) {
        first.radioReports(freqKHz: 14030);
        unawaited(cat.setRadio1(LocalRadio(node.uuid)));
        async.flushMicrotasks();
        second.commands.clear();
        async.elapse(modeFollowDialDelay * 2);
        expect(second.commands, isEmpty);
      });
    });

    test('the operator\'s region unknown, the worldwide plan is no guide', () async {
      // Phone from 7.060 there, where a US station may not send it.
      radio
        ..ourItuRegion = null
        ..ourCountryCode = null;
      final session = await restingRadio(freqKHz: 7050, mode: 'CW');
      fakeAsync((async) {
        session.radioReports(freqKHz: 7065);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands, isEmpty);
      });
    });

    test('a radio that shifts for its new mode is not sent back over the edge', () async {
      final session = await restingRadio(freqKHz: 14200);
      fakeAsync((async) {
        session.radioReports(freqKHz: 14149.8);
        async.elapse(modeFollowDialDelay);
        expect(session.commands, ['mode:CW']);
        session.radioReports(freqKHz: 14150.5, mode: 'CW');
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands, ['mode:CW']);
        // Nor does a change of something else, there, make a tune of it.
        radio.setVfo('vfoA', power: 50);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands.where((c) => c.startsWith('mode')), ['mode:CW']);
        session.commands.clear();
        // The knob, carried on past it, is a move.
        session.radioReports(freqKHz: 14160, mode: 'CW');
        async.elapse(modeFollowDialDelay);
        expect(session.commands, ['mode:USB']);
      });
    });

    test('left on FT8, the radio is then whatever program\'s runs it', () async {
      // WSJT-X, tuning the radio past the app to its WSPR frequency, would
      // find itself transmitting in CW.
      final session = await restingRadio(freqKHz: 14200);
      fakeAsync((async) {
        session.radioReports(freqKHz: 14074.5, mode: 'USB');
        async.elapse(modeFollowDialDelay);
        expect(radio.vfoA.mode, 'FT8');
        async.elapse(modeFollowedFor);
        session.radioReports(freqKHz: 14095.6, mode: 'DATA-USB');
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands, ['mode:DATA-USB']);
      });
    });

    test('pausing on FT8 does not keep the knob there', () async {
      final session = await restingRadio(freqKHz: 14200);
      fakeAsync((async) {
        session.radioReports(freqKHz: 14074.5, mode: 'USB');
        async.elapse(modeFollowDialDelay);
        expect(radio.vfoA.mode, 'FT8');
        expect(session.commands, ['mode:DATA-USB']);
        session.radioReports(freqKHz: 14074.5, mode: 'DATA-USB');
        session.radioReports(freqKHz: 14030, mode: 'DATA-USB');
        async.elapse(modeFollowDialDelay);
        expect(radio.vfoA.mode, 'CW');
      });
    });

    test('a snap ends the knob\'s move rather than replacing it', () async {
      await settings.setExperimentEnabled('snap', true);
      await settings.setSmartVfoSnap(true);
      final session = await restingRadio();
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030.4);
        async.elapse(const Duration(seconds: 3));
        expect(radio.vfoA.freq, 14030);
        expect(radio.vfoA.mode, 'CW');
      });
    });

    test('a snap after the radio\'s own band button leaves it the mode it recalled', () async {
      await settings.setExperimentEnabled('snap', true);
      await settings.setSmartVfoSnap(true);
      final session = await restingRadio();
      fakeAsync((async) {
        session.radioReports(freqKHz: 7070.4, mode: 'LSB');
        async.elapse(const Duration(seconds: 3));
        expect(radio.vfoA.freq, 7070, reason: 'the snap has to have had its say');
        expect(radio.vfoA.mode, 'LSB');
      });
    });

    test('switched off, tuning leaves the mode alone', () async {
      await settings.setModeFollowsFrequency(false);
      final session = await restingRadio();
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        async.elapse(modeFollowDialDelay * 2);
        radio.setVfo('vfoA', freq: 14035);
        async.elapse(modeFollowDialDelay * 2);
        expect(radio.vfoA.mode, 'USB');
      });
    });

    test('a viewer\'s app does not move the radio\'s mode', () async {
      final session = await restingRadio();
      radio.viewOnly = () => true;
      fakeAsync((async) {
        session.radioReports(freqKHz: 14030);
        async.elapse(modeFollowDialDelay * 2);
        expect(session.commands, isEmpty);
      });
    });
  });
}
