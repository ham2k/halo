// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Placeholder Radio pairing: a rig that isn't there, for exercising
// everything above a driver on a build with no socket and no serial port.
//
// What these tests defend is the pairing's usefulness rather than a
// protocol, because there is no protocol. Three of its properties are load
// bearing and each fails silently: it must connect on EVERY platform (a
// placeholder borrowing the TCP transport would be absent from the one
// build it exists for), it must report every set straight back (a rig that
// stores and stays quiet looks exactly like a dead one), and it must be
// findable in the Add dialog, which is the only way an operator meets it.

import 'package:fake_async/fake_async.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show HaLoColors;
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/cat/drivers/placeholder_radio_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/telemetry_poller.dart';
import 'package:ham2k_logger/services/cat/transports/placeholder_transport.dart';

import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final registry = EquipmentRegistry();
  final type = registry.typeFor('placeholder-radio')!;

  group('the catalogue entry', () {
    test('is a transceiver on a transport of its own', () {
      expect(type.category, kCategoryTransceiver);
      expect(type.transportKey, PlaceholderTransport.transportKey);
      expect(type.driver.key, 'placeholder-radio');
    });

    test('connects on every platform, unlike every other socket-shaped rig', () {
      // The reason this pairing has its own transport instead of borrowing
      // TCP: the TCP stub reports false on web, so a placeholder built on
      // it would be filtered out of the Add dialog in the build that has no
      // other way to connect a radio at all.
      expect(type.isSupportedOnThisPlatform, isTrue);
      expect(const PlaceholderTransport().isSupportedOnThisPlatform, isTrue);
    });

    test('is in the searchable catalogue, like a radio with a name on it', () {
      // Not [EquipmentModel.hiddenFromCatalog] like the generic antenna and
      // key nodes: an operator with no rig on the desk is the audience, and
      // an entry they cannot find in the Add dialog reaches none of them.
      final model = registry.modelFor('placeholder-radio')!;
      expect(model.hiddenFromCatalog, isFalse);
      expect(registry.typeFor('placeholder-radio'), isNotNull);
      expect(registry.models.map((m) => m.key), contains('placeholder-radio'));
    });

    test('comes up somewhere plausible rather than reporting nothing', () {
      expect(type.defaultConfig['placeholderFreq'], placeholderRadioDefaultFreqKHz);
      expect(type.defaultConfig['placeholderMode'], placeholderRadioDefaultMode);
      expect(type.defaultConfig['placeholderPower'], placeholderRadioDefaultWatts);
    });

    test('every simulation knob it offers is a key it actually reads', () {
      // A field whose key nothing reads renders, validates, saves — and
      // changes nothing, which is indistinguishable from the simulation not
      // working.
      final fieldKeys = {
        for (final e in type.configElements())
          if (e['type'] == 'field') e['key'] as String,
      };
      expect(fieldKeys, {
        'placeholderConnectDelay',
        'placeholderDropAfter',
        'placeholderFailConnect',
        'placeholderFreq',
        'placeholderMode',
        'placeholderPower',
        'placeholderReplyDelay',
        'placeholderSwr',
        telemetryIntervalConfigKey,
      });
      expect(type.validate(type.defaultConfig), isNull, reason: 'the prefilled form must be submittable as it opens');
    });

    test('every numeric knob is prefilled, because a blank one is refused', () {
      // The two halves are one rule. A `number` field hands `validate` the
      // SAME null for a cleared box and for an entry no parse accepts —
      // `1.5.0`, `3-`, a lone `-`, all of which the field's `[0-9.-]`
      // formatter lets through. Accepting null would silently ignore a knob
      // the operator did set; refusing it without a prefill would make an
      // untouched form refuse to submit. This is the reachable case, not the
      // String 'abc' the form can never produce.
      const numericKeys = ['placeholderConnectDelay', 'placeholderDropAfter', 'placeholderReplyDelay', 'placeholderPower', 'placeholderFreq'];
      for (final key in numericKeys) {
        expect(type.defaultConfig, contains(key), reason: '$key would open blank and refuse to submit');
        expect(type.validate({...type.defaultConfig, key: null}), isNotNull, reason: '$key accepts the null an unparseable entry arrives as');
      }
      expect(type.validate({...type.defaultConfig, 'placeholderConnectDelay': -1}), isNotNull);
      expect(type.validate({...type.defaultConfig, 'placeholderFreq': 0}), isNotNull);
      // The mode is a `text` field, so its blank really is blank — no
      // ambiguity to refuse, and the default covers it.
      expect(type.validate({...type.defaultConfig, 'placeholderMode': ''}), isNull);
      // But a typo must not reach a reading: it goes through RadioService
      // onto logged QSOs and out to ADIF.
      expect(type.validate({...type.defaultConfig, 'placeholderMode': 'US B'}), isNotNull);
    });

    test('a mode stored as something other than a String does not throw', () {
      // CatService does not guard createSession, so a TypeError here escapes
      // with the connection already open and its drop timer running. Config
      // is round-tripped through JSON, which is why nothing else in this
      // layer casts.
      expect(modeFromConfig(const {'placeholderMode': 7200}), '7200');
      expect(modeFromConfig(const {}), placeholderRadioDefaultMode);
      expect(freqFromConfig(const {'placeholderFreq': '7200'}), 7200.0);
      expect(freqFromConfig(const {'placeholderFreq': 'nonsense'}), isNull);
    });
  });

  group('the radio that is only ever this object', () {
    _RecordingSink sinkFor() => _RecordingSink();

    test('reports back every set, or it looks like a rig that has stopped answering', () {
      final sink = sinkFor();
      // A transceiver's session, so the tuning half of the interface is
      // reachable — createSession answers with the connection half alone.
      final session = const PlaceholderRadioDriver().createSession(sink, type.driverConfig(type.defaultConfig)) as TransceiverSession;
      session.startUpdates();
      expect(sink.readings.last, const VfoReading(freqKHz: 7200.0, mode: 'LSB'));
      expect(sink.watts.last, 75);

      session.setFrequency(7040.5);
      expect(sink.readings.last, const VfoReading(freqKHz: 7040.5, mode: 'LSB'));

      session.setMode('CW');
      expect(sink.readings.last, const VfoReading(freqKHz: 7040.5, mode: 'CW'));

      session.setPower(100);
      expect(sink.watts.last, 100);

      // What tells a placeholder rig from a real one in developer mode: a
      // green row cycling through frequencies is exactly what a working
      // radio looks like.
      expect(sink.diagnostic, isNotNull);
      session.teardown();
    });

    test('claims to push, which is a claim Smart VFO Snap acts on', () {
      // Null is not "unknown" here: `_snapQuietPeriod` adds a polling
      // session's interval to the operator's debounce and adds nothing for a
      // pushing one. A stand-in interval would silently lengthen every snap.
      final session = const PlaceholderRadioDriver().createSession(sinkFor(), const {});
      expect(session.expectedUpdateInterval, isNull);
      session.teardown();
    });

    test('keeps restating itself, so a rig left alone never reads as silent', () {
      // CatService marks a connected radio stale after 30s without a
      // reading. A placeholder rig is precisely the one an operator leaves
      // connected while checking something else on screen.
      fakeAsync((async) {
        final sink = sinkFor();
        final session = const PlaceholderRadioDriver().createSession(sink, const {});
        session.startUpdates();
        final atStart = sink.readings.length;
        async.elapse(const Duration(seconds: 29));
        expect(sink.readings.length, greaterThan(atStart));
        expect(sink.readings.last.freqKHz, placeholderRadioDefaultFreqKHz);

        // And stops the moment the session is done: a heartbeat outliving
        // its connection reports a reading for a radio that is gone.
        session.teardown();
        final atEnd = sink.readings.length;
        async.elapse(const Duration(minutes: 1));
        expect(sink.readings.length, atEnd);
      });
    });

    test('a reply delay defers the reading rather than dropping it', () {
      fakeAsync((async) {
        final sink = sinkFor();
        final session = const PlaceholderRadioDriver().createSession(sink, {'placeholderReplyDelay': 500}) as TransceiverSession;
        session.setFrequency(10136.0);
        expect(sink.readings, isEmpty, reason: 'the whole point of the knob is the round trip taking time');
        async.elapse(const Duration(milliseconds: 500));
        expect(sink.readings.last.freqKHz, 10136.0);
        session.teardown();
      });
    });
  });

  group('the meters, which are the only ones reachable with no radio', () {
    test('keying a message puts the rig on the air and reads its meters', () {
      // The whole reason the placeholder reports telemetry at all: on a
      // machine with no radio, a CW message is the only thing in the app
      // that can key anything, so it is the only way the TX annunciator,
      // the meter strip and the SWR alert are ever reachable by hand.
      fakeAsync((async) {
        final sink = _RecordingSink();
        final session = const PlaceholderRadioDriver().createSession(sink, {...type.defaultConfig, 'placeholderSwr': 2.4}) as CwKeyerSession;
        session.startUpdates();
        expect(sink.txReports, [false], reason: 'a rig that KNOWS it is receiving says so');

        session.sendCw('CQ TEST');
        expect(sink.txReports.last, isTrue);
        // On the transition, not an interval later — see
        // cat_telemetry_poller_test.dart.
        expect(sink.meterReports.map((m) => m.$1), contains(RadioMeter.swr));
        expect(sink.meterReports.firstWhere((m) => m.$1 == RadioMeter.swr).$2, 2.4);
        expect(sink.meterReports.firstWhere((m) => m.$1 == RadioMeter.powerOut).$2, 75);

        final duringFirstPoll = sink.meterReports.length;
        async.elapse(const Duration(milliseconds: 250));
        expect(sink.meterReports.length, greaterThan(duringFirstPoll), reason: 'the meters are re-read for as long as the message keys');

        // Long enough for any message to finish keying.
        async.elapse(const Duration(minutes: 1));
        expect(sink.txReports.last, isFalse);
        final atUnkey = sink.meterReports.length;
        async.elapse(const Duration(minutes: 1));
        expect(sink.meterReports.length, atUnkey, reason: 'a receiving rig has no meters worth reading');
        (session as EquipmentSession).teardown();
      });
    });

    test('recording a voice memory does not key the rig', () {
      // A real radio records into a memory off the air. A placeholder that
      // keyed for it would light a meter strip for a transmission that never
      // happened — and the strip is the thing these readings exist to feed.
      fakeAsync((async) {
        final sink = _RecordingSink();
        final session = const PlaceholderRadioDriver().createSession(sink, type.driverConfig(type.defaultConfig)) as VoiceKeyerSession;
        (session as EquipmentSession).startUpdates();
        sink.txReports.clear();

        session.recordVoiceMemory(1);
        expect(sink.txReports, isEmpty);
        expect(sink.meterReports, isEmpty);

        session.stopVoice();
        session.playVoiceMemory(1);
        expect(sink.txReports.last, isTrue, reason: 'playing a memory DOES put the rig on the air');
        async.elapse(const Duration(seconds: 10));
        expect(sink.txReports.last, isFalse);
        (session as EquipmentSession).teardown();
      });
    });

    test('PTT keys the rig at once and unkeys it, and teardown lets go', () {
      // The only way to reach Phone keying — the ['] key, the TX annunciator
      // during a hand-held over — on a machine with no radio. A torn-down
      // session left "transmitting" would hold the antenna gate shut after
      // the rig was gone.
      fakeAsync((async) {
        final sink = _RecordingSink();
        final session = const PlaceholderRadioDriver().createSession(sink, type.driverConfig(type.defaultConfig)) as PttSession;
        session.startUpdates();
        sink.txReports.clear();

        session.setPtt(true);
        expect(sink.txReports, [true]);
        expect(sink.meterReports, isNotEmpty, reason: 'keyed means metered, the same as a played memory');
        session.setPtt(false);
        expect(sink.txReports, [true, false]);

        session.setPtt(true);
        session.teardown();
        expect(sink.txReports, [true, false, true, false]);
      });
    });

    test('teardown reports nothing for a rig the operator never keyed', () {
      // A session superseded before it started: a "receiving" on its way out
      // would be the first word ever heard from a connection that is gone.
      final sink = _RecordingSink();
      final session = const PlaceholderRadioDriver().createSession(sink, type.driverConfig(type.defaultConfig));
      session.teardown();
      expect(sink.txReports, isEmpty);
    });

    test('an SWR the operator cannot set is an alert they cannot see', () {
      // The knob exists for exactly one reason, so it is worth pinning: the
      // panel's warning threshold is [swrAlertThreshold], and without a way
      // to cross it nobody — tester or developer — can check that the alert
      // renders at all.
      expect(placeholderRadioDefaultSwr, lessThan(swrAlertThreshold));
      expect(const PlaceholderRadioDriver().validateField('placeholderSwr', 2.5, const {}), isNull);
      expect(const PlaceholderRadioDriver().validateField('placeholderSwr', 0.5, const {}), isNotNull, reason: 'an SWR below 1 is not a match, it is a typo');
    });
  });

  group('the failures it can be told to have', () {
    test('a refused connect is tagged as the equipment being unreachable', () {
      // Untagged, ErrorPolicy treats a connect failure as a bug of ours and
      // reports it — so a knob meant to exercise the silent retry loop would
      // instead exercise the crash backend.
      expect(() => const PlaceholderTransport().connect({'placeholderFailConnect': true}, cancel: CatCancelToken()), throwsA(isA<CatUnreachable>()));
    });

    test('a cancelled connect gives up instead of holding the attempt open', () async {
      final cancel = CatCancelToken();
      final pending = const PlaceholderTransport().connect({'placeholderConnectDelay': 60000}, cancel: cancel);
      cancel.cancel();
      await expectLater(pending, throwsA(isA<CatCancelledException>()));
    });

    test('a drop closes the connection on its own', () {
      fakeAsync((async) {
        var closed = false;
        const PlaceholderTransport()
            .connect({'placeholderDropAfter': 5}, cancel: CatCancelToken())
            .then((connection) => connection.closed.then((_) => closed = true));
        async.elapse(const Duration(seconds: 4));
        expect(closed, isFalse);
        async.elapse(const Duration(seconds: 2));
        expect(closed, isTrue);
      });
    });
  });

  group('the node left behind by the rename', () {
    // This change renamed the stored key with no migration, so an operator
    // who had the old entry configured keeps a node nothing can resolve.
    // That is approved — orphaning it QUIETLY is not, and the error the app
    // shows for it is not merely a diagnostic: the Radio panel renders
    // `EquipmentState.error` as its primary text and its Semantics label, in
    // the slot a frequency belongs in.
    test('reports an unrecognized type in the operator\'s own language', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = SettingsService(prefs);
      final cat = CatService(settings, radio: RadioService(prefs, writeDelay: Duration.zero));
      addTearDown(cat.dispose);

      final node = await cat.addNode(typeKey: 'fake-radio', config: const {});
      await cat.connect(node.uuid);

      final state = cat.stateFor(node.uuid);
      expect(state.status, EquipmentStatus.error);
      expect(state.error, t.settings.station.unknownType(typeKey: 'fake-radio'));
      // The raw key is what an equipment report needs, and what the operator
      // must not be handed instead of a sentence.
      expect(state.errorDetail, contains('fake-radio'));
    });
  });

  group('the Add dialog, which is where an operator actually meets it', () {
    // The registry assertions above prove nothing about what the dialog
    // shows: station_panel.dart filters the catalogue itself, so a filter
    // that dropped this entry would leave every one of them green while the
    // operator it exists for never sees it.
    late HaLoServices services;

    setUp(() async {
      final harness = await makeHaLoServices();
      services = harness.services;
    });

    /// Fixed pumps, never `pumpAndSettle`: the Add dialog runs a discovery
    /// spinner while it looks for a FlexRadio, and an animation that never
    /// ends is a settle that never arrives.
    Future<void> openAddDialog(WidgetTester tester) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(body: StationPanel(services: services)),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await openStationInventory(tester);
      await tester.tap(find.text(t.settings.station.add));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    // An operator who picked it to log with would be logging a rig that does
    // not exist, so it is a developer's tool and offered to nobody else.
    testWidgets('offers it only in developer mode, with the other development tools', (tester) async {
      await openAddDialog(tester);
      // Narrowed to ONE match at a time rather than scrolled: the catalogue
      // is a lazy list only a few rows deep here, so a query matching
      // several entries pushes the last of them out of the built range and
      // the assertion fails for the fold rather than for the catalogue.
      await tester.enterText(find.byType(TextField).last, 'simulated radio');
      await tester.pump();
      expect(find.text(t.settings.station.models.placeholderRadio), findsNothing);

      // A dialog showing nothing at all would pass the line above only by
      // accident, so one real rig, reached the same way, anchors it.
      await tester.enterText(find.byType(TextField).last, 'rigctld');
      await tester.pump();
      expect(find.text(t.settings.station.models.rigctld), findsOneWidget);

      Navigator.of(tester.element(find.byType(TextField).last)).pop();
      await services.settings.setDeveloperMode(true);
      await openAddDialog(tester);
      for (final name in [t.settings.station.models.placeholderRadio, t.settings.station.models.simulatedRotator, t.settings.station.models.simulatedSwitch]) {
        await tester.enterText(find.byType(TextField).last, name);
        await tester.pump();
        // In the developer-mode orange: a stand-in for equipment, marked as one.
        // The row, not the search box that now holds the same words.
        final row = find.descendant(of: find.byType(ListTile), matching: find.text(name));
        expect(tester.widget<Text>(row).style?.color, HaLoColors.of(tester.element(row)).devMode, reason: name);
      }
    });

    Future<void> pickPlaceholder(WidgetTester tester) async {
      await services.settings.setDeveloperMode(true);
      await openAddDialog(tester);
      await tester.enterText(find.byType(TextField).last, 'simulated radio');
      await tester.pump();
      await tester.tap(find.text(t.settings.station.models.placeholderRadio));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    testWidgets('one added from the dialog can connect', (tester) async {
      await pickPlaceholder(tester);
      await tester.tap(find.text(t.common.done));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final node = services.cat.nodes.single;
      // The trap: a node added with only what a form rendered lacks a number
      // the placeholder validates and no field prefilled, and fails its own
      // check at connect.
      expect(registry.typeFor(node.typeKey)!.validate(node.config), isNull);
    });

    testWidgets('developer mode shows the simulator\'s knobs in the form', (tester) async {
      await pickPlaceholder(tester);
      expect(find.text(t.settings.station.placeholderPower), findsOneWidget);
    });
  });
}

class _RecordingSink implements EquipmentSink {
  final problems = <String?>[];
  List<EquipmentChannel> channels = const [];
  final readings = <VfoReading>[];
  final watts = <num>[];
  String? diagnostic;

  @override
  void send(List<int> bytes) => fail('the placeholder radio must not put bytes on a wire');

  @override
  void report(VfoReading reading) => readings.add(reading);

  @override
  void reportPower(num w) => watts.add(w);

  final txReports = <bool>[];
  final meterReports = <(RadioMeter, num)>[];
  @override
  void reportTransmitting(bool transmitting) => txReports.add(transmitting);
  @override
  void reportMeter(RadioMeter meter, num value) => meterReports.add((meter, value));

  @override
  void reportKeyerSpeed(int wpm) {}
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}

  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}

  @override
  void reportDiagnostic(String? note) => diagnostic = note;
  @override
  void reportProblem(String? message) => problems.add(message);

  @override
  void reportChannels(List<EquipmentChannel> channels) => this.channels = channels;

  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() {}
}
