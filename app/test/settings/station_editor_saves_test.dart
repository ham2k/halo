// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

class _OpenConnection implements EquipmentConnection {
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

/// A link with an address it needs and a password kept in the keychain, which records where
/// each connect went.
class _AddressTransport extends EquipmentTransport {
  final targets = <String?>[];
  @override
  String get key => 'addressed';
  @override
  Set<String> get secretFields => const {'password'};
  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [
    {'type': 'field', 'fieldType': 'text', 'key': 'host', 'label': 'Address'},
    {'type': 'field', 'fieldType': 'secret', 'key': 'password', 'label': 'Password'},
  ];
  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) =>
      key == 'host' && (value as String? ?? '').trim().isEmpty ? 'Address needed' : null;
  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async {
    targets.add(target['host'] as String?);
    return _OpenConnection();
  }
}

class _Session implements TransceiverSession {
  @override
  void handleData(Uint8List chunk) {}
  @override
  void startUpdates() {}
  @override
  void stopUpdates() {}
  @override
  void setFrequency(double freqKHz) {}
  @override
  void setMode(String mode) {}
  @override
  void setPower(num watts) {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void teardown() {}
}

class _Driver extends EquipmentDriver {
  final sinks = <EquipmentSink>[];
  @override
  String get key => 'addressed-driver';
  @override
  String get name => 'Addressed Radio';
  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) {
    sinks.add(sink);
    return _Session();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(HaLoServices, String, _AddressTransport, _Driver)> openEditor(WidgetTester tester) async {
    final transport = _AddressTransport();
    final driver = _Driver();
    final registry = EquipmentRegistry(
      models: [
        EquipmentModel(
          key: 'addressed',
          category: kCategoryTransceiver,
          name: () => 'Addressed Radio',
          variants: [EquipmentVariant(key: 'addressed-type', driver: driver, transport: transport)],
        ),
      ],
      transports: {'addressed': transport},
    );
    final harness = await makeHaLoServices(
      cat: (settings) {
        final radio = RadioService(settings.prefs, writeDelay: Duration.zero);
        addTearDown(radio.dispose);
        return CatService(settings, radio: radio, registry: registry);
      },
    );
    final services = harness.services;
    late String uuid;
    // Outside the fake clock: a connected radio keeps a watch on its link.
    await tester.runAsync(() async {
      final node = await services.cat.addNode(typeKey: 'addressed-type', name: 'Rig', config: {'host': 'old.local'});
      uuid = node.uuid;
      await services.cat.connect(uuid);
      await services.cat.setRadio1(LocalRadio(uuid));
    });
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rig').first);
    await tester.pumpAndSettle();
    return (services, uuid, transport, driver);
  }

  Color? plugColor(WidgetTester tester, IconData icon) =>
      tester.widget<Icon>(find.descendant(of: find.byType(FormRenderer).last, matching: find.byIcon(icon))).color;

  // The trap: a link edited while connected, stored but not used, leaves the editor saying one
  // address and the radio reached at another until someone thinks to reconnect.
  testWidgets('an address changed while connected is saved and connected to', (tester) async {
    final (services, uuid, transport, _) = await openEditor(tester);
    expect(transport.targets, ['old.local']);

    await tester.enterText(find.widgetWithText(TextField, 'Address').first, 'new.local');
    await tester.pump(const Duration(seconds: 2));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();

    expect(services.cat.nodeFor(uuid)!.config['host'], 'new.local');
    expect(transport.targets, ['old.local', 'new.local'], reason: 'reconnected on the address it now has');
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  // The trap: the stored node has no password (the keychain holds it) and the form holds '', so a
  // link compared against the node always reads changed, and every rename drops the session and
  // spends the radio's one remote login on a new one.
  testWidgets('a rename is saved without reconnecting', (tester) async {
    final (services, uuid, transport, _) = await openEditor(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Name').first, 'Shack');
    await tester.tap(find.text(t.common.done));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();

    expect(services.cat.nodeFor(uuid)!.name, 'Shack');
    expect(transport.targets, ['old.local'], reason: 'the link is as it was');
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  // The trap: a field that fails blocks every save, and one that is not the field just left shows
  // nothing; Done closing then reads as saved, and the edits are gone.
  testWidgets('Done stays on a field that fails, saying why, and saves once it is put right', (tester) async {
    final (services, uuid, _, _) = await openEditor(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Address').first, '');
    await tester.enterText(find.widgetWithText(TextField, 'Name').first, 'Shack');
    await tester.tap(find.text(t.common.done));
    await tester.pumpAndSettle();

    expect(find.byType(FormRenderer), findsWidgets, reason: 'still open');
    expect(find.text('Address needed'), findsOneWidget);
    expect(services.cat.nodeFor(uuid)!.name, 'Rig', reason: 'nothing saved while the address fails');

    await tester.enterText(find.widgetWithText(TextField, 'Address').first, 'new.local');
    await tester.tap(find.text(t.common.done));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();
    expect(find.text(t.common.done), findsNothing, reason: 'closed');
    expect(services.cat.nodeFor(uuid)!.name, 'Shack');
    expect(services.cat.nodeFor(uuid)!.config['host'], 'new.local');
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  // The trap: adding creates the device at once, and a new radio takes the panel's; removed again
  // in its editor, it must not leave the operator with no radio where they had one.
  testWidgets('a device added and removed in its editor gives the radio in use back', (tester) async {
    final (services, uuid, _, _) = await openEditor(tester);
    await tester.tap(find.text(t.common.done));
    await tester.pumpAndSettle();

    await openStationInventory(tester);
    await tester.tap(find.widgetWithText(FilledButton, t.settings.station.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text(t.settings.station.otherBrands));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Addressed Radio').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(services.cat.radio1, isNot(LocalRadio(uuid)), reason: 'sanity: the new radio took the panel');

    await tester.tap(find.text(t.settings.station.remove).last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.settings.station.remove));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pumpAndSettle();

    expect(services.cat.nodes, hasLength(1));
    expect(services.cat.radio1, LocalRadio(uuid));
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  // The editor's plug is the rows' link color, and the lines beside it say what no row does:
  // the whole of an error, and what the device reports of itself.
  testWidgets('the plug is green when connected, and the device\'s own details sit under it', (tester) async {
    final (services, uuid, _, driver) = await openEditor(tester);
    final theme = Theme.of(tester.element(find.byType(FormRenderer).last));
    expect(plugColor(tester, MdiIcons.powerPlug), connectedGreen(theme));

    driver.sinks.last.reportDiagnostic('Firmware 1.2.3, serial 0042');
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byType(FormRenderer).last, matching: find.textContaining('serial 0042')), findsOneWidget);
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });

  testWidgets('a failed connection shows its whole message, and the plug turns red', (tester) async {
    final (services, uuid, _, driver) = await openEditor(tester);
    const message = 'The radio refused the login: check the username and password set on the radio itself, under its network menu';
    driver.sinks.last.reportProblem(message);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    final theme = Theme.of(tester.element(find.byType(FormRenderer).last));
    expect(
      find.descendant(of: find.byType(FormRenderer).last, matching: find.textContaining('under its network menu')),
      findsOneWidget,
      reason: 'the whole message, in the editor',
    );
    expect(plugColor(tester, MdiIcons.powerPlug), theme.colorScheme.error);
    await tester.runAsync(() => services.cat.disconnect(uuid));
  });
}
