// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A contact logged through an amplifier: its power is what the amplifier puts
// out, and the radio's own is kept beside it.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/capability.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/spe_expert_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/placeholder_transport.dart';
import 'package:ham2k_logger/views/device_row.dart';
import 'package:ham2k_logger/views/operation/logging_panel.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:ham2k_logger/views/station_rows.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

/// An SPE that says what the test has it say.
class _AmpSession implements AmplifierSession {
  _AmpSession(this.sink);

  final EquipmentSink sink;
  bool operate = true;

  void report() {
    sink.reportAlive();
    (sink as AmplifierSink).reportAmplifier(
      AmplifierStatus(model: '13K', modelName: '1.3K-FA', operate: operate, transmitting: false, input: 1, level: AmplifierLevel.high, band: '20m', antenna: 1),
    );
  }

  @override
  void startUpdates() => report();
  @override
  void pressKey(AmplifierKey key) {
    if (key == AmplifierKey.operate) operate = !operate;
    report();
  }

  @override
  bool get canPowerOn => false;
  @override
  Future<bool> powerOn({bool answering = false}) async => false;
  @override
  Future<bool> powerOff() async => false;
  @override
  void stopUpdates() {}
  @override
  void teardown() {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void handleData(Uint8List chunk) {}
}

class _AmpDriver extends SpeExpertDriver {
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => _AmpSession(sink);
}

class _Connection implements EquipmentConnection {
  final _closed = Completer<void>();
  @override
  Stream<Uint8List> get data => const Stream.empty();
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) {}
  @override
  Future<void> close() async {
    if (!_closed.isCompleted) _closed.complete();
  }
}

class _Transport extends EquipmentTransport {
  @override
  String get key => 'fake-amp-line';
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async => _Connection();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late Operation operation;
  late EquipmentNode amp;

  // [simulated] also dials the placeholder link, over which the Simulated Amplifier connects, and
  // the radio with it, at its own 75 W.
  Future<void> launch({bool simulated = false}) async {
    final transport = _Transport();
    SharedPreferences.setMockInitialValues({});
    final rig = RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero)..setVfo('vfoA', power: 20);
    services = (await makeHaLoServices(
      prefs: null,
      cat: (settings) => CatService(
        settings,
        radio: rig,
        registry: EquipmentRegistry(
          models: [
            placeholderRadioModel,
            simulatedAmplifierModel,
            EquipmentModel(
              key: 'fake-amp',
              category: kCategoryAmplifier,
              name: () => 'Fake Amp',
              variants: [EquipmentVariant(key: 'fake-amp-type', driver: _AmpDriver(), transport: transport)],
            ),
          ],
          transports: {transport.key: transport, if (simulated) PlaceholderTransport.transportKey: const PlaceholderTransport()},
        ),
      ),
    )).services;
    operation = await services.operations.create(stationCall: 'N0CALL', userTitle: 'Test Op');
    final cat = services.cat;
    final radio = await cat.addNode(
      typeKey: placeholderRadioModel.variants.single.key,
      name: 'Rig',
      config: placeholderRadioModel.variants.single.defaultConfig,
    );
    amp = await cat.addNode(typeKey: 'fake-amp-type', name: 'Big Amp');
    await cat.setRadio1(LocalRadio(radio.uuid));
    await cat.updateNode(amp.copyWith(config: {...amp.config, 'portFeeds_1': '${radio.uuid}/switch:$radioSwitchKey/in:$radioSingleJack'}));
    await cat.connect(amp.uuid);
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'power'});
  }

  setUp(launch);

  Future<void> pumpPanel(WidgetTester tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 800,
              child: LoggingPanel(
                operation: operation,
                services: services,
                qsos: const [],
                loggingControls: const [],
                onCommandAction: (action, [params]) async {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }

  LoggingControls controls(WidgetTester tester) => tester.widget<LoggingControls>(find.byType(LoggingControls));
  Future<Map<String, dynamic>> save(WidgetTester tester, Map<String, dynamic> qso, {bool fromEntry = true}) =>
      controls(tester).log.decorateQsoBeforeSave!(qso, controls(tester).log.operation.data, fromEntry: fromEntry);

  testWidgets("a new contact's power is the amplifier's output, with the radio's own beside it", (tester) async {
    await pumpPanel(tester);
    final captured = await save(tester, {'our': <String, dynamic>{}});
    expect(captured['power'], 800);
    expect(captured['our']['drivePower'], 20);
    expect(captured['our']['amplifier'], 'Big Amp');

    final typed = await save(tester, {'our': <String, dynamic>{}, 'power': 10});
    expect((typed['power'], typed['our']['drivePower']), (400, 10), reason: "the Power field is the radio's power, whoever put it there");
  });

  // The trap: a correction to an old contact multiplies its power again on every save.
  testWidgets('an edited contact, and an event row, keep the power they have', (tester) async {
    await pumpPanel(tester);
    final edited = await save(tester, {'uuid': 'logged-before', 'our': <String, dynamic>{}, 'power': 100});
    expect(edited['power'], 100);
    expect(edited['our'], isNot(contains('amplifier')));
    expect((await save(tester, {'band': 'event', 'our': <String, dynamic>{}, 'power': 100}))['power'], 100);
  });

  // A call added to an edited contact, and one an extension's command adds, state the power they
  // were made at. One that states none has it captured from the radio, so through the amplifier.
  testWidgets('only the entry, or a power read from the radio, goes through the amplifier', (tester) async {
    await pumpPanel(tester);
    final stated = await save(tester, {'our': <String, dynamic>{}, 'power': 100}, fromEntry: false);
    expect(stated['power'], 100);
    expect(stated['our'], isNot(contains('amplifier')));
    expect((await save(tester, {'our': <String, dynamic>{}}, fromEntry: false))['power'], 800);
  });

  testWidgets("a contact on a band the amplifier does not cover is logged at the radio's power", (tester) async {
    await pumpPanel(tester);
    final vhf = await save(tester, {'our': <String, dynamic>{}, 'band': '2m', 'power': 50});
    expect(vhf['power'], 50);
    expect(vhf['our'], isNot(contains('amplifier')));
    expect(controls(tester).radio.amplifier!.outputFor(50, '2m'), 50, reason: 'the Power control says the same');
  });

  testWidgets('Operate and Standby move the hookup the Power control reads, and what is logged', (tester) async {
    await pumpPanel(tester);
    expect(controls(tester).radio.amplifier?.operating, isTrue);
    controls(tester).radio.amplifier!.onOperate();
    await tester.pump();
    expect(controls(tester).radio.amplifier?.operating, isFalse, reason: 'the panel follows the amplifier, whatever moved it');
    final logged = await save(tester, {'our': <String, dynamic>{}});
    expect(logged['power'], 20);
    expect(logged['our'], isNot(contains('amplifier')), reason: 'in standby it did nothing for this contact');
    // The report above armed the staleness timer, which outlives the test while connected.
    await tester.runAsync(() => services.cat.disconnect(amp.uuid));
  });

  testWidgets("one that is not connected leaves the radio's own power", (tester) async {
    await tester.runAsync(() => services.cat.disconnect(amp.uuid));
    await pumpPanel(tester);
    expect(controls(tester).radio.amplifier?.name, 'Big Amp');
    expect(controls(tester).radio.amplifier?.operating, isNull);
    expect((await save(tester, {'our': <String, dynamic>{}}))['power'], 20);
  });

  testWidgets("Station Configuration's Radio Controls show it under the radio's own power, and switch it", (tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: StationPanel(services: services, compact: true, onMoreSettings: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    final field = find.widgetWithText(TextFormField, 'Power');
    // The trap: the output in the field, which leaving it would send to the radio.
    expect(tester.widget<TextFormField>(field).controller!.text, '20');
    expect(find.descendant(of: find.byType(AmplifierControls), matching: find.text('Big Amp')), findsOneWidget);
    expect(find.text('About 800 W'), findsOneWidget);

    await tester.ensureVisible(field);
    await tester.enterText(field, '10');
    await tester.pump();
    expect(find.text('About 400 W'), findsOneWidget, reason: 'follows the field before it is committed');

    await tester.ensureVisible(find.byKey(const ValueKey('amplifierOperateSwitch')));
    await tester.tap(find.byKey(const ValueKey('amplifierOperateSwitch')));
    await tester.pump();
    expect(tester.widget<Switch>(find.byKey(const ValueKey('amplifierOperateSwitch'))).value, isFalse, reason: 'where the amplifier says it is');
    expect(find.text('About 10 W'), findsOneWidget);

    await tester.runAsync(() => services.cat.disconnect(amp.uuid));
    await tester.pump();
    expect(find.text('Not connected'), findsOneWidget);
    expect(find.byKey(const ValueKey('amplifierOperateSwitch')), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(services.radio.flushPendingWrites);
  });

  testWidgets("the amplifier's own page reads it, and works none of its keys", (tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pump();
    await openStationInventory(tester);
    await tester.ensureVisible(find.text('Big Amp').last);
    await tester.tap(find.text('Big Amp').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Disconnect'), findsOneWidget, reason: 'precondition: its page is open');
    // One catalogue entry covers three models, and only the report says which this is.
    expect(find.textContaining('1.3K-FA: Operate, 20m', findRichText: true), findsOneWidget);
    for (final key in ['Operate', 'Standby', 'Antenna', 'Band Up', 'Power Off']) {
      expect(find.text(key), findsNothing);
    }
    await tester.pumpWidget(const SizedBox());
  });

  // Left for the operator to connect, the amplifier would go unread and contacts be logged at the
  // radio's own watts.
  testWidgets('wiring an amplifier in gives it a row in Current Configuration and connects it', (tester) async {
    late CatService cat;
    late EquipmentNode sim;
    late String radio;
    await tester.runAsync(() async {
      await services.cat.disconnect(amp.uuid);
      await launch(simulated: true);
      cat = services.cat;
      await cat.disconnect(amp.uuid);
      await cat.removeNode(amp.uuid);
      sim = await cat.addNode(typeKey: 'simulated-amplifier', name: 'Pretend Amp', config: simulatedAmplifierModel.variants.single.defaultConfig);
      radio = (cat.radio1! as LocalRadio).uuid;
      await cat.addNode(typeKey: 'simulated-amplifier', name: 'Spare Amp', config: simulatedAmplifierModel.variants.single.defaultConfig);
    });
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: StationPanel(services: services, compact: true, onMoreSettings: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    final row = find.widgetWithText(EquipmentTile, 'Pretend Amp');
    expect(row, findsNothing);
    unawaited(cat.updateNode(sim.copyWith(config: {...sim.config, 'portFeeds_1': '$radio/switch:$radioSwitchKey/in:$radioSingleJack'})));
    // The connect follows the save, whose writes finish only in real time.
    for (var i = 0; i < 40 && cat.stateFor(sim.uuid).status != EquipmentStatus.connected; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 25)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(row, findsOneWidget);
    expect(find.text('Spare Amp'), findsNothing, reason: 'wired to nothing');
    expect(tester.getTopLeft(find.byType(RadioModeField)).dx, lessThan(tester.getTopLeft(find.widgetWithText(TextFormField, 'Power')).dx));
    expect(tester.getTopLeft(row).dy, lessThan(tester.getTopLeft(find.text('Radio Controls')).dy));

    await tester.ensureVisible(find.byKey(const ValueKey('amplifierOperateSwitch')));
    await tester.tap(find.byKey(const ValueKey('amplifierOperateSwitch')));
    await tester.pump();
    expect(find.text('About 1000 W'), findsOneWidget);
    // Past the staleness mark, still answering.
    await tester.pump(const Duration(seconds: 45));
    expect(find.text('About 1000 W'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() => cat.disconnect(cat.nodes.firstWhere((n) => n.name == 'Pretend Amp').uuid));
  });

  // An amplifier left off while the operator runs barefoot is not a fault, and red says it is one.
  testWidgets('a silent amplifier reads as off, and a silent radio still as a failure', (tester) async {
    const silent = EquipmentState(status: EquipmentStatus.connected, stale: true);
    late BuildContext context;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (at) {
              context = at;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    final line = deviceStatusLine(context, silent, category: kCategoryAmplifier)! as Text;
    expect(line.data, 'Off, or not answering');
    expect(line.style!.color, isNot(Theme.of(context).colorScheme.error));
    expect(deviceLinkOf(silent, category: kCategoryAmplifier), DeviceLink.idle);
    expect(deviceLinkOf(silent, category: kCategoryTransceiver), DeviceLink.failed);
  });

  // The mode picker draws nothing with no radio to set, and its gap would indent the field.
  testWidgets('the Power field starts its row when there is no mode to set', (tester) async {
    await tester.runAsync(() => services.cat.disconnect((services.cat.radio1! as LocalRadio).uuid));
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: StationPanel(services: services, compact: true, onMoreSettings: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(RadioModeField), findsNothing);
    final field = find.widgetWithText(TextFormField, 'Power');
    expect(tester.getTopLeft(field).dx, tester.getTopLeft(find.ancestor(of: field, matching: find.byType(Wrap)).first).dx);
  });
}
