// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Integrations panel: the integrations, each listener with the senders
// it heard and their QSOs under it, and the QSOs held for a listener no
// longer listed.

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/inbound_qso_listener_service.dart';
import 'package:ham2k_logger/services/integration_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/watcher_service.dart';
import 'package:ham2k_logger/settings/watcher_settings_rows.dart';
import 'package:ham2k_logger/views/operation/operation_integrations_panel.dart';

import '../support/halo_test_support.dart';

/// One extension offering two integrations, whose `describe` answers come
/// from [describe].
class _ClubIntegrations extends ExtensionServiceWithFakeHost {
  _ClubIntegrations(
    Object? Function(Map<dynamic, dynamic> args) describe, {
    bool withListener = false,
    bool withOperationOnly = false,
    bool listenerInChasing = true,
    this.alsoServed = const [],
  }) : super(
         FakeExtensionHost({
           'integration:*:getIntegrations': [
             {
               'key': 'k1abc',
               'extensionKey': 'k1abc',
               'ok': true,
               'value': [
                 {'key': 'stream', 'title': 'Club Stream', 'description': 'Streams contacts to the club'},
                 {'key': 'score', 'title': 'Club Score', 'description': 'Posts the score to the club'},
                 if (withOperationOnly) {'key': 'board', 'title': 'Club Board', 'description': 'Posts the run rate to the club', 'chasing': false},
                 if (withListener)
                   {
                     'key': 'hears',
                     'title': 'Club Logger',
                     'description': 'Captures what the club logger logs',
                     'listener': true,
                     if (!listenerInChasing) 'chasing': false,
                     'form': [
                       {'type': 'field', 'fieldType': 'number', 'key': 'port', 'label': 'Port', 'value': 12060},
                       {'type': 'header', 'title': 'How To'},
                       {'type': 'markdown', 'text': r'Point the club logger at ${thisDevice}.'},
                     ],
                   },
               ],
             },
           ],
           'integration:k1abc:describe': (Object? args) => describe(args! as Map),
         }),
       );

  /// Other extensions being served while they are worked on.
  final List<String> alsoServed;

  @override
  List<ExtensionInfo> get availableExtensions => [
    ExtensionInfo(key: 'k1abc', file: 'k1abc.js', source: ExtensionSource.dev, core: false, name: 'Club', hooks: const ['integration']),
    for (final key in alsoServed) ExtensionInfo(key: key, file: '$key.js', source: ExtensionSource.dev, core: false, name: key, hooks: const ['integration']),
  ];
}

const _stream = 'integration:k1abc:stream';
const _score = 'integration:k1abc:score';
const _board = 'integration:k1abc:board';

Future<void> _switchOn(HaLoHarness h, String operationUuid, List<String> ids) =>
    h.services.operations.updateLocalData(operationUuid, {IntegrationService.localDataKey: ids});

/// The catalog, the operation's writes and the answers all come over the
/// real event loop.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump();
  }
}

/// In the body: drift's stream close arms a timer that must fire before the
/// binding's pending-timer check.
Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

/// Room for every row: the list builds only what is on screen, and the
/// Listening for QSOs band sits below the integrations and the extensions offered.
void _tall(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 3000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<Operation> _openWith(WidgetTester tester, HaLoHarness h, List<String> on) async {
  final created = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
  if (on.isNotEmpty) await tester.runAsync(() => _switchOn(h, created.uuid, on));
  final operation = (await tester.runAsync(() => h.services.operations.get(created.uuid)))!;
  await pumpHaLo(
    tester,
    (services) => Scaffold(
      body: OperationIntegrationsPanel(services: services, operation: operation),
    ),
    harness: h,
  );
  await _settle(tester);
  return operation;
}

void main() {
  // Every row a kiosk leaves out may be every row there is, and an empty
  // sheet reads as a broken one.
  testWidgets('in kiosk mode, with nothing heard and nothing installed, it says so', (tester) async {
    _tall(tester);
    final h = await makeHaLoServices();
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    await tester.runAsync(() => h.services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: true));
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);
    expect(find.text(t.kiosk.nothingWaiting), findsOneWidget);
    await _unmount(tester);
  });

  // A kiosk's visitor claims the contacts that came in, and changes nothing
  // about what runs or how it is set (docs/design/kiosk.md).
  testWidgets('in kiosk mode only the QSOs heard can be worked, no switch, setting, file or extension', (tester) async {
    _tall(tester);
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    await tester.runAsync(
      () => h.services.inboundCaptures.capture(
        source: wsjtxSource,
        dedupeKey: 'W1AW',
        qsoData: {
          'their': {'call': 'W1AW'},
          'band': '20m',
          'mode': 'FT8',
        },
      ),
    );
    await tester.runAsync(() => h.services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: true));
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);

    expect(find.text(t.operation.import.importAdifAction), findsNothing);
    expect(find.text(t.operation.import.manageIntegrationExtensions), findsNothing);
    expect(find.byIcon(MdiIcons.tune), findsNothing);
    final switches = tester.widgetList<Switch>(find.byType(Switch));
    expect(switches, isNotEmpty);
    expect(switches.map((row) => row.onChanged), everyElement(isNull));

    await tester.tap(find.text(t.operation.import.senderAddToOperation));
    await _settle(tester);
    expect(h.services.inboundQsos.addingTo(wsjtxSource, null), operation.uuid);
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await _unmount(tester);
  });

  // Contacts the app's own WSJT-X listener held, with no WSJT-X extension to
  // list them under, are still the operator's to add or discard.
  testWidgets("a listener no longer listed has its QSOs under the Listening for QSOs band, pinned over them", (tester) async {
    _tall(tester);
    final h = await makeHaLoServices();
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    await tester.runAsync(
      () => h.services.inboundCaptures.capture(
        source: wsjtxSource,
        dedupeKey: 'W1AW',
        qsoData: {
          'their': {'call': 'W1AW'},
          'band': '20m',
          'mode': 'FT8',
        },
      ),
    );
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);

    expect(tester.takeException(), isNull);
    expect(
      find.ancestor(of: find.byType(SectionHeader), matching: find.byType(PinnedHeaderSliver)),
      findsOneWidget,
      reason: 'a band the list cannot see is not pinned, and its rows join the section above',
    );
    expect(find.text(t.operation.import.senderAppsNetwork(apps: 'WSJT-X')), findsOneWidget);
    expect(find.text('W1AW · 20m · FT8'), findsOneWidget);
    await _unmount(tester);
  });

  // Two programs on one computer are two switches: adding what N1MM logs
  // there must not start adding what WSJT-X logs there too.
  testWidgets("a listener's senders sit under its row, and Add all adds only that listener's QSOs from that sender", (tester) async {
    _tall(tester);
    const neighbour = '192.0.2.35';
    const hears = 'integration:k1abc:hears';
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    await tester.runAsync(() => h.settings.setListenerIntegrationOn('integration:k1abc:hears', true));
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    for (final (source, call) in [(hears, 'K3TN'), (wsjtxSource, 'N0CALL')]) {
      await tester.runAsync(
        () => h.services.inboundCaptures.capture(
          source: source,
          dedupeKey: call,
          qsoData: {
            'their': {'call': call},
            'band': '20m',
            'mode': 'FT8',
          },
          sender: neighbour,
        ),
      );
    }
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);

    final strings = t.operation.import;
    final listenerRow = find.ancestor(
      of: find.text(t.operation.import.listenFor(program: 'Club Logger')),
      matching: find.byType(ListTile),
    );
    final senderRow = find.ancestor(of: find.text(neighbour), matching: find.byType(ListTile));
    final elsewhere = find.ancestor(
      of: find.text(strings.senderApps(apps: 'WSJT-X', address: neighbour)),
      matching: find.byType(ListTile),
    );
    expect(senderRow, findsOneWidget, reason: 'under its listener, named by its address alone');
    expect(elsewhere, findsOneWidget);
    final listenerAt = tester.getTopLeft(listenerRow);
    final senderAt = tester.getTopLeft(senderRow);
    expect(senderAt.dy, greaterThan(listenerAt.dy));
    expect(senderAt.dx, greaterThan(listenerAt.dx), reason: 'set in under its listener');
    expect(tester.getTopLeft(find.ancestor(of: find.text('K3TN · 20m · FT8'), matching: find.byType(ListTile))).dx, greaterThan(senderAt.dx));

    await tester.tap(find.descendant(of: senderRow, matching: find.widgetWithText(TextButton, strings.senderAddToOperation)));
    await _settle(tester);
    final logged = (await tester.runAsync(() => h.services.qsos.watchForOperation(operation.uuid).first))!;
    expect(logged.map((q) => (q.data['their'] as Map)['call']), ['K3TN']);
    expect(h.services.inboundQsos.addingTo(hears, neighbour), operation.uuid);
    expect(h.services.inboundQsos.addingTo(wsjtxSource, neighbour), isNull, reason: "the other program's contacts from the same address");
    expect(find.descendant(of: elsewhere, matching: find.widgetWithText(TextButton, strings.senderAddToOperation)), findsOneWidget);

    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await _unmount(tester);
  });

  // Nothing in a datagram says who sent it, so each device's contacts wait
  // under its own address until the operator, who knows their own devices,
  // switches it on: one switch must never reach another's contacts.
  testWidgets("each sender heard has its row and its QSOs under it, and its Add all adds only its own here", (tester) async {
    _tall(tester);
    const stranger = '203.0.113.5';
    final h = await makeHaLoServices();
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    for (final (call, sender) in [('W1AW', null), ('K3TN', stranger), ('N0CALL', stranger)]) {
      await tester.runAsync(
        () => h.services.inboundCaptures.capture(
          source: wsjtxSource,
          dedupeKey: call,
          qsoData: {
            'their': {'call': call},
            'band': '20m',
            'mode': 'FT8',
          },
          sender: sender,
        ),
      );
    }
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    // The captures come from the database, and whether an address is this
    // device's own from the network: both on the real event loop.
    Future<void> settle() async {
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
        await tester.pump();
      }
    }

    await settle();
    final strings = t.operation.import;
    // Named by the listener the contacts came through, then the address.
    final strangerRow = strings.senderApps(apps: 'WSJT-X', address: stranger);
    Finder row(String title) => find.ancestor(of: find.text(title), matching: find.byType(ListTile));
    Finder buttonOf(String title, String label) => find.descendant(of: row(title), matching: find.widgetWithText(TextButton, label));
    expect(row(strings.senderAppsNetwork(apps: 'WSJT-X')), findsOneWidget);
    expect(row(strangerRow), findsOneWidget);
    expect(find.text('K3TN · 20m · FT8'), findsOneWidget);

    await tester.tap(buttonOf(strangerRow, strings.senderAddToOperation));
    await settle();

    final logged = (await tester.runAsync(() => h.services.qsos.watchForOperation(operation.uuid).first))!;
    expect(logged.map((q) => (q.data['their'] as Map)['call']), unorderedEquals(['K3TN', 'N0CALL']));
    expect(h.services.inboundQsos.addingTo(wsjtxSource, stranger), operation.uuid);
    expect(h.services.inboundQsos.addingTo(wsjtxSource, null), isNull, reason: "the network's contacts are not the stranger's");
    expect(find.text('W1AW · 20m · FT8'), findsOneWidget, reason: 'still waiting under its own row');
    expect(buttonOf(strangerRow, strings.senderStopAdding), findsOneWidget, reason: 'its row stays, with nothing waiting, so adding can be stopped');
    expect(find.descendant(of: row(strangerRow), matching: find.text(strings.senderAdded(count: 2))), findsOneWidget);

    await tester.tap(buttonOf(strangerRow, strings.senderStopAdding));
    await settle();
    expect(h.services.inboundQsos.addingTo(wsjtxSource, stranger), isNull);
    // Were what it added enough to keep a row, a computer gone from the
    // network, or one the router gave another address, would stay listed for
    // good.
    expect(row(strangerRow), findsNothing, reason: 'nothing waiting, not adding and not heard: its row goes, though its contacts stay added');

    // The added contacts' lookups wait out the extension runtime this test
    // never starts.
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await _unmount(tester);
  });

  // A program announces itself long before it logs a contact: its address
  // is there to switch on from the first message, so the first contact is
  // added as it arrives rather than waiting for the operator.
  testWidgets('an address heard with nothing logged yet has its row, and Add to operation starts adding it here', (tester) async {
    _tall(tester);
    const neighbour = '192.0.2.35';
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true, withOperationOnly: true));
    await tester.runAsync(() => h.settings.setListenerIntegrationOn('integration:k1abc:hears', true));
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    h.services.inboundQsos.heardFrom('k1abc', neighbour);
    // The sweep that drops a quiet address runs for the app's life.
    addTearDown(h.services.inboundQsos.closeForExit);
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);

    final strings = t.operation.import;
    expect(find.text('Club Board'), findsOneWidget, reason: 'what works only in an operation is offered in one');
    final row = find.ancestor(of: find.text(neighbour), matching: find.byType(ListTile));
    expect(find.descendant(of: row, matching: find.text(strings.senderWaiting(count: 0))), findsOneWidget);
    await tester.tap(find.descendant(of: row, matching: find.widgetWithText(TextButton, strings.senderAddToOperation)));
    await _settle(tester);
    expect(h.services.inboundQsos.addingTo('integration:k1abc:hears', neighbour), operation.uuid);
    expect(find.descendant(of: row, matching: find.widgetWithText(TextButton, strings.senderStopAdding)), findsOneWidget);

    await _unmount(tester);
  });

  // The row is what the operator matches against the computers in the
  // shack, and an address is the one thing about a computer nobody
  // remembers; it stays beside the name, as what the program is set to send to.
  testWidgets("a heard address's row names its computer when the network knows it", (tester) async {
    _tall(tester);
    const neighbour = '192.0.2.40';
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    await tester.runAsync(() => h.settings.setListenerIntegrationOn('integration:k1abc:hears', true));
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    h.services.inboundQsos.lookUpName = (address) async => address == neighbour ? 'mochima' : null;
    h.services.inboundQsos.heardFrom('k1abc', neighbour);
    // The sweep that drops a quiet address runs for the app's life.
    addTearDown(h.services.inboundQsos.closeForExit);
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);

    expect(find.text(t.operation.import.senderComputer(name: 'mochima', address: neighbour)), findsOneWidget);
    expect(find.text(neighbour), findsNothing);
    await _unmount(tester);
  });

  testWidgets("a sender's row folds its QSOs away, and each QSO can be removed", (tester) async {
    _tall(tester);
    const stranger = '203.0.113.5';
    final h = await makeHaLoServices();
    final operation = (await tester.runAsync(() => h.services.operations.create(stationCall: 'KI2D')))!;
    for (final call in ['K3TN', 'N0CALL']) {
      await tester.runAsync(
        () => h.services.inboundCaptures.capture(
          source: wsjtxSource,
          dedupeKey: call,
          qsoData: {
            'their': {'call': call},
            'band': '20m',
            'mode': 'FT8',
          },
          sender: stranger,
        ),
      );
    }
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: operation),
      ),
      harness: h,
    );
    await _settle(tester);
    final strangerRow = t.operation.import.senderApps(apps: 'WSJT-X', address: stranger);

    await tester.tap(find.text(strangerRow));
    await _settle(tester);
    expect(find.text('K3TN · 20m · FT8'), findsNothing);
    await tester.tap(find.text(strangerRow));
    await _settle(tester);
    expect(find.text('K3TN · 20m · FT8'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.ancestor(of: find.text('K3TN · 20m · FT8'), matching: find.byType(ListTile)),
        matching: find.byType(IconButton),
      ),
    );
    await _settle(tester);
    final waiting = (await tester.runAsync(() => h.services.inboundCaptures.watchPending().first))!;
    expect([for (final row in waiting) (row.qso['their'] as Map)['call']], ['N0CALL']);
    expect(find.text('K3TN · 20m · FT8'), findsNothing);

    await _unmount(tester);
  });

  // Switching an integration on in an operation is the operator's consent to
  // what it does there: one that is off is never handed the operation, not
  // even to say what it would do with it.
  testWidgets('an integration off in the operation is never asked about it, and says what it does there once on', (tester) async {
    final asked = <String>[];
    final h = await makeHaLoServices(
      extensions: _ClubIntegrations((args) {
        asked.add(args['integrationKey'] as String);
        return '${args['integrationKey']} answers';
      }),
    );
    final operation = await _openWith(tester, h, const []);
    expect(find.text('Streams contacts to the club'), findsOneWidget);
    expect(asked, isEmpty);

    await tester.runAsync(() => _switchOn(h, operation.uuid, [_stream]));
    await _settle(tester);
    expect(asked, ['stream']);
    expect(find.text('stream answers'), findsOneWidget);
    expect(find.text('Posts the score to the club'), findsOneWidget);

    await tester.runAsync(() => _switchOn(h, operation.uuid, const []));
    await _settle(tester);
    expect(asked, ['stream']);
    expect(find.text('Streams contacts to the club'), findsOneWidget, reason: 'what it said is about an operation it is no longer on in');
    await _unmount(tester);
  });

  // Chasing has no operation row to hold a switch: the view keeps them in its
  // own options and hands the dialog a stand-in operation carrying them. A
  // dialog that watched the stand-in by its empty uuid would never see a
  // switch it wrote.
  testWidgets("Chasing's dialog lists the integrations without Import ADIF, and a switch it writes reaches its stand-in operation", (tester) async {
    final asked = <String>[];
    final h = await makeHaLoServices(
      extensions: _ClubIntegrations((args) {
        asked.add('${args['integrationKey']} in ${(args['operation'] as Map)['stationCall']}');
        return 'stream answers';
      }),
    );
    List<String> on() => [...?(h.settings.layoutData(LayoutKeys.chaseOptions)?['integrations'] as List?)?.cast<String>()];
    Operation standIn() => Operation(uuid: '', data: const {'stationCall': 'N0DEV'}, localData: {IntegrationService.localDataKey: on()});
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(
          services: services,
          operation: standIn(),
          standIn: standIn,
          setOn: (integration, value) => h.settings.setLayoutData(LayoutKeys.chaseOptions, {
            'integrations': [...on().where((id) => id != integration.id), if (value) integration.id],
          }),
        ),
      ),
      harness: h,
    );
    await _settle(tester);
    expect(find.text('Import QSOs from ADIF'), findsNothing, reason: 'Chasing imports through its own sheet');
    expect(find.text('Club Stream'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.ancestor(of: find.text('Club Stream'), matching: find.byType(ListTile)).first,
        matching: find.byType(Switch),
      ),
    );
    await _settle(tester);
    expect(on(), [_stream]);
    expect(asked, ['stream in N0DEV']);
    expect(find.text('stream answers'), findsOneWidget);
    await _unmount(tester);
  });

  // A listener hears for the whole app, so Chasing offers it as an
  // operation does, its senders switched on there adding to the Chasing log.
  // An integration that works only in an operation is neither listed nor
  // run there, even switched on there before it said so.
  testWidgets("Chasing's dialog lists the listeners, adds a sender to Chasing, and leaves out what works only in an operation", (tester) async {
    _tall(tester);
    const neighbour = '192.0.2.36';
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true, withOperationOnly: true));
    await tester.runAsync(() => h.settings.setListenerIntegrationOn('integration:k1abc:hears', true));
    await tester.runAsync(
      () => h.services.inboundCaptures.capture(
        source: 'integration:k1abc:hears',
        dedupeKey: 'K3TN',
        qsoData: {
          'their': {'call': 'K3TN'},
          'our': {'call': 'KI2D'},
          'band': '20m',
          'mode': 'CW',
        },
        sender: neighbour,
      ),
    );
    h.services.inboundQsos.heardFrom('k1abc', neighbour);
    // The sweep that drops a quiet address runs for the app's life.
    addTearDown(h.services.inboundQsos.closeForExit);
    Operation standIn() => Operation(
      uuid: '',
      data: const {'stationCall': 'N0DEV'},
      localData: const {
        IntegrationService.localDataKey: [_board],
      },
    );
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: standIn(), standIn: standIn, setOn: (_, _) async {}),
      ),
      harness: h,
    );
    await _settle(tester);

    final strings = t.operation.import;
    expect(find.text('Club Stream'), findsOneWidget);
    expect(find.text('Club Board'), findsNothing);
    final board = h.services.integrations.catalog.singleWhere((integration) => integration.id == _board);
    expect(IntegrationService.isOnIn(board, standIn()), isFalse, reason: 'Chasing must not run it either');
    expect(find.text(strings.listenFor(program: 'Club Logger')), findsOneWidget);

    // Chasing has no operation for the contact to belong to.
    expect(find.text(strings.stationMismatchChasing(call: 'KI2D')), findsOneWidget);
    final row = find.ancestor(of: find.text(neighbour), matching: find.byType(ListTile)).first;
    expect(find.descendant(of: row, matching: find.widgetWithText(TextButton, strings.senderAddToOperation)), findsNothing);
    await tester.tap(find.descendant(of: row, matching: find.widgetWithText(TextButton, strings.senderAddToChasing)));
    await _settle(tester);
    expect(h.services.inboundQsos.addingTo('integration:k1abc:hears', neighbour), InboundCaptureRepository.chasing);
    expect(find.descendant(of: row, matching: find.widgetWithText(TextButton, strings.senderStopAdding)), findsOneWidget);
    final logged = (await tester.runAsync(() => h.services.qsos.forOperation('')))!;
    expect(logged.map((q) => (q.data['their'] as Map)['call']), ['K3TN'], reason: 'the waiting contact joins the Chasing log');

    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await _unmount(tester);
  });

  // A contest's listener left in Chasing would let its senders' contacts
  // into a log that belongs to no operation.
  testWidgets("a listener that works only in operations has no row in Chasing's dialog", (tester) async {
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true, listenerInChasing: false));
    await tester.runAsync(() => h.settings.setListenerIntegrationOn('integration:k1abc:hears', true));
    Operation standIn() => const Operation(uuid: '', data: {'stationCall': 'N0DEV'});
    await pumpHaLo(
      tester,
      (services) => Scaffold(
        body: OperationIntegrationsPanel(services: services, operation: standIn(), standIn: standIn, setOn: (_, _) async {}),
      ),
      harness: h,
    );
    await _settle(tester);

    expect(find.text('Club Stream'), findsOneWidget);
    expect(find.text(t.operation.import.listenFor(program: 'Club Logger')), findsNothing);
    await _unmount(tester);
  });

  // A listener is the whole app's, so its switch is the same in every
  // operation's list; and the programs the app no longer listens for
  // without their extension are offered there, where they would be.
  testWidgets("a listener sits among the operation's integrations with its own switch, and a missing program's extension is offered", (tester) async {
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    await _openWith(tester, h, const []);

    final row = find.ancestor(
      of: find.text(t.operation.import.listenFor(program: 'Club Logger')),
      matching: find.byType(ListTile),
    );
    expect(find.descendant(of: row, matching: find.text('Captures what the club logger logs')), findsOneWidget);
    expect(find.descendant(of: row, matching: find.byIcon(MdiIcons.tune)), findsOneWidget);
    await tester.tap(find.descendant(of: row, matching: find.byType(Switch)));
    await _settle(tester);
    expect(h.settings.listenerIntegrationsOn, ['integration:k1abc:hears'], reason: 'an app-wide switch, not the operation\'s');

    // A light by the switch says something was heard, not which of the
    // shack's computers it was: each computer heard has its own, and with
    // none heard the row says so. The lights follow every message, with
    // nothing else on the panel asked again.
    final strings = t.operation.import;
    expect(find.text(strings.senderNothingHeard), findsOneWidget);
    // A row reads as one: a light's word is part of its row's label.
    expect(find.bySemanticsLabel(RegExp(RegExp.escape(strings.protocolStatusNoData))), findsNothing);
    h.services.inboundQsos.heardFrom('k1abc', '192.0.2.50');
    // The sweep that drops a quiet address runs for the app's life.
    addTearDown(h.services.inboundQsos.closeForExit);
    await _settle(tester);
    expect(find.text(strings.senderNothingHeard), findsNothing);
    expect(
      find.bySemanticsLabel(
        RegExp(
          '${RegExp.escape(strings.protocolStatusReceiving)}.*192\\.0\\.2\\.50|192\\.0\\.2\\.50.*${RegExp.escape(strings.protocolStatusReceiving)}',
          dotAll: true,
        ),
      ),
      findsOneWidget,
    );

    // Off, the listener hears nothing: what it heard is out of the way.
    await tester.tap(find.descendant(of: row, matching: find.byType(Switch)));
    await _settle(tester);
    expect(find.text('192.0.2.50'), findsNothing);
    expect(find.text(strings.senderNothingHeard), findsNothing);
    await tester.tap(find.descendant(of: row, matching: find.byType(Switch)));
    await _settle(tester);

    for (final program in ['N1MM Logger+', 'WSJT-X']) {
      final offer = find.ancestor(
        of: find.text(t.operation.import.listenFor(program: program)),
        matching: find.byType(ListTile),
      );
      expect(
        find.descendant(of: offer, matching: find.text(t.operation.layout.missingExtensionInstall)),
        findsOneWidget,
        reason: program,
      );
    }
    await _unmount(tester);
  });

  // The port-in-use message is the whole explanation; behind "Couldn't
  // start listening:" it reads as a socket fault. Any other error says only
  // what failed, and needs that prefix to say it stopped the listener.
  testWidgets("a listener's port in use reads alone on its row, and any other error after what it stopped", (tester) async {
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    await _openWith(tester, h, const []);
    final row = find.ancestor(
      of: find.text(t.operation.import.listenFor(program: 'Club Logger')),
      matching: find.byType(ListTile),
    );
    await tester.tap(find.descendant(of: row, matching: find.byType(Switch)));
    await _settle(tester);

    final strings = t.operation.import;
    final listener = h.services.integrations.listeners.single;
    h.services.integrations.setListenerError(listener, strings.protocolPortShared);
    await tester.pump();
    expect(find.descendant(of: row, matching: find.text(strings.protocolPortShared)), findsOneWidget);

    h.services.integrations.setListenerError(listener, 'no route to host');
    await tester.pump();
    expect(
      find.descendant(
        of: row,
        matching: find.text(strings.protocolBindError(error: 'no route to host')),
      ),
      findsOneWidget,
    );
    await _unmount(tester);
  });

  // A copy served while it is worked on is the extension the offer is for:
  // offering the catalog's beside it would install a second one.
  testWidgets('an extension served for development is not offered from the catalog', (tester) async {
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, alsoServed: const ['ham2k-n1mm-integration']));
    await _openWith(tester, h, const []);
    expect(find.text(t.operation.import.listenFor(program: 'N1MM Logger+')), findsNothing);
    expect(find.text(t.operation.import.listenFor(program: 'WSJT-X')), findsOneWidget);
    await _unmount(tester);
  });

  // What a listener's form says about setting its program up is part of its
  // settings: a field's description shows only while the field is empty.
  // Setting a program up is reading the steps while typing what they say:
  // fields that each open a dialog of their own hide the steps at the
  // moment they are needed. And the address the program is told to send
  // to is this device's as it is now, not as it was when the extension
  // described itself.
  testWidgets("a listener's settings open as a form to type into, its steps naming this device's address", (tester) async {
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => null, withListener: true));
    await _openWith(tester, h, const []);

    final row = find.ancestor(
      of: find.text(t.operation.import.listenFor(program: 'Club Logger')),
      matching: find.byType(ListTile),
    );
    await tester.tap(find.descendant(of: row, matching: find.byIcon(MdiIcons.tune)));
    await _settle(tester);
    final port = find.widgetWithText(TextField, 'Port');
    expect(port, findsOneWidget, reason: 'typed into where it stands, not a row opening another dialog');
    expect(find.text('How To'), findsOneWidget);
    expect(find.textContaining('Point the club logger at', findRichText: true), findsOneWidget);
    expect(find.textContaining(r'${thisDevice}', findRichText: true), findsNothing);

    await tester.enterText(port, '12070');
    await tester.tap(find.widgetWithText(FilledButton, t.common.save));
    await _settle(tester);
    final listener = h.services.integrations.listeners.single;
    final stored = await tester.runAsync(() => h.services.extensions.readPanelConfig(panelKey: listener.id, fields: listener.formFields));
    expect(stored?['port'], 12070);
    await _unmount(tester);
  });

  test("a listener's settings dialog holds its form's markdown with its fields, in order", () {
    final listener = WatcherDefinition.fromEntry({
      'hookKey': 'k1abc',
      'key': 'hears',
      'title': 'Club Logger',
      'listener': true,
      'form': [
        {'type': 'markdown', 'text': 'Point the club logger here.'},
        {'type': 'field', 'fieldType': 'number', 'key': 'port', 'label': 'Port'},
        {'type': 'header', 'title': 'Advanced'},
      ],
    }, kind: 'integration')!;
    expect(watcherFormRowKeys(listener), ['integration:k1abc:hears/#0', 'integration:k1abc:hears/port']);
  });

  // Every contact logged writes the operation (its count, its time range):
  // asking again for each would throw away answers still on their way. And
  // an answer about the operation as it was must never land over one about
  // it as it is.
  testWidgets('a contact logged asks no integration again; an edit to the operation does, and only its answer shows', (tester) async {
    final answers = <Completer<String>>[];
    final h = await makeHaLoServices(extensions: _ClubIntegrations((_) => (answers..add(Completer<String>())).last.future));
    final operation = await _openWith(tester, h, [_stream]);
    expect(answers, hasLength(1));

    // What logging a contact writes to the operation row: its count and time
    // range (`QsosRepository`'s counters). Logged through the repository, its
    // lifecycle follow-up waits on this test's fake clock.
    await tester.runAsync(
      () => (h.db.update(h.db.operations)..where((row) => row.uuid.equals(operation.uuid))).write(
        const OperationsCompanion(qsoCount: Value(1), startAtMillisMin: Value(1700000000000), startAtMillisMax: Value(1700000000000)),
      ),
    );
    await _settle(tester);
    expect(answers, hasLength(1));

    // An edit to the operation, as one synced in writes it. Saved through the
    // repository, its segment restamp waits on this test's fake clock too.
    await tester.runAsync(
      () => (h.db.update(
        h.db.operations,
      )..where((row) => row.uuid.equals(operation.uuid))).write(OperationsCompanion(data: Value(jsonEncode({...operation.data, 'userTitle': 'Field Day'})))),
    );
    await _settle(tester);
    expect(answers, hasLength(2));

    answers[1].complete('Streams Field Day');
    await tester.pump();
    answers[0].complete('Streams the operation as it was');
    await tester.pump();
    expect(find.text('Streams Field Day'), findsOneWidget);
    expect(find.text('Streams the operation as it was'), findsNothing);
    await _unmount(tester);
  });

  // Each integration is asked on its own: one asked again, or switched off,
  // must not throw away another's answer still on its way.
  testWidgets("switching one integration off keeps another's answer coming", (tester) async {
    final score = Completer<String>();
    final h = await makeHaLoServices(extensions: _ClubIntegrations((args) => args['integrationKey'] == 'score' ? score.future : 'Streams'));
    final operation = await _openWith(tester, h, [_stream, _score]);
    expect(find.text('Streams'), findsOneWidget);

    await tester.runAsync(() => _switchOn(h, operation.uuid, [_score]));
    await _settle(tester);
    score.complete('Posts the score');
    await tester.pump();
    expect(find.text('Posts the score'), findsOneWidget);
    expect(find.text('Streams contacts to the club'), findsOneWidget);
    await _unmount(tester);
  });
}
