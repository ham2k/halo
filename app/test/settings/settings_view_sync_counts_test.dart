// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Sync panel's Synced Data row puts the server's counts directly under this
// device's. The pair is only readable if both sides count the same thing —
// the log the operator still has — so a deleted operation, a deleted QSO, or
// a QSO stranded inside a deleted operation must drop out of the local line
// exactly as LoFi drops it from the server's (see the `QSO.contacts` scope there).
// A local number that counts tombstones would read as data the server lost.

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/settings_view.dart';

import '../support/halo_test_support.dart';

/// Answers `syncAccountData` from [fetch], which a test can hold open or
/// fail, to reach the panel's in-flight and error states. Overridden rather
/// than stubbed at the hook because the real method also persists what it
/// fetched into `settings.syncState`, a write these tests are not about.
class _ExtensionsWithAccountData extends ExtensionServiceWithFakeHost {
  final Future<Map<String, dynamic>?> Function() fetch;
  _ExtensionsWithAccountData(this.fetch) : super(FakeExtensionHost({}));

  @override
  Future<Map<String, dynamic>?> syncAccountData({Duration timeout = const Duration(seconds: 10)}) => fetch();
}

/// [fetchAccountData] lets a test hold the fetch open (or fail it) to exercise
/// the panel's in-flight and error states; by default it completes at once
/// with [accountData].
Future<HaLoServices> makeServices(Map<String, dynamic>? accountData, {Future<Map<String, dynamic>?> Function()? fetchAccountData}) async {
  SharedPreferences.setMockInitialValues({'flutter.syncEnabled': true});
  final settings = SettingsService(await SharedPreferences.getInstance());
  final db = HaLoDatabase(NativeDatabase.memory());
  final extensions = _ExtensionsWithAccountData(fetchAccountData ?? (() async => accountData))..settings = settings;
  return HaLoServices(db, settings, extensions: extensions);
}

Future<void> openSyncPanel(WidgetTester tester, HaLoServices services) async {
  tester.view.physicalSize = const Size(1000, 1400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(home: SettingsView(services: services)),
    ),
  );
  await tester.pumpAndSettle();
  // `.first`: the sidebar's entry. The Settings panel showing beside it
  // carries a band of the same name.
  await tester.tap(find.text('Cloud Sync').first);
  await tester.pumpAndSettle();
}

/// Seeds through bare repositories rather than `services.operations`/`.qsos`:
/// those notify the sync engine, which schedules a retry timer the widget
/// tester then fails on.
Future<void> seed(HaLoServices services) async {
  final operations = OperationsRepository(services.db);
  final qsos = QsosRepository(services.db);

  Future<void> addQso(String operation, String call, {bool deleted = false}) async {
    final qso = await qsos.add(operation, {
      'their': {'call': call},
    });
    if (deleted) await qsos.softDelete(qso);
  }

  final live = await operations.create(stationCall: 'N0DEV');
  final gone = await operations.create(stationCall: 'N0DEV');
  await addQso(live.uuid, 'W1AW');
  await addQso(live.uuid, 'K2ABC');
  // Its own tombstone.
  await addQso(live.uuid, 'K3DEF', deleted: true);
  // Not a contact — a start/break/end marker, which shares the qsos table.
  await qsos.addEvent(live.uuid, kind: 'start', atMillis: 1000);
  // No tombstone of its own — but its operation gets one.
  await addQso(gone.uuid, 'K4GHI');
  await operations.softDelete(gone.uuid);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the local count leaves out deletions, including QSOs of a deleted operation', (tester) async {
    final services = await makeServices(null);
    addTearDown(services.db.close);

    await seed(services);

    await openSyncPanel(tester, services);

    // A count labelled "QSOs" means contacts: the seeded start marker is a
    // row in the same table but is not one, so 2 rather than 3.
    expect(find.text('This device: 2 QSOs · 1 operation'), findsOneWidget);
  });

  testWidgets('a QSO with no band is a contact, not an event, and still counts', (tester) async {
    // `band` is nullable, so the event filter cannot be a bare `!= 'event'` —
    // in SQL that is NULL, not true, and would silently drop this QSO.
    final services = await makeServices(null);
    addTearDown(services.db.close);

    final operations = OperationsRepository(services.db);
    final qsos = QsosRepository(services.db);
    final operation = await operations.create(stationCall: 'N0DEV');
    await qsos.add(operation.uuid, {
      'their': {'call': 'W1AW'},
    });

    await openSyncPanel(tester, services);

    expect(find.text('This device: 1 QSO · 1 operation'), findsOneWidget);
  });

  testWidgets('a backlog waiting to upload is named, not left to be inferred from two totals', (tester) async {
    // Two totals that differ is not a statement about pending work — a device
    // holding a large import reads exactly like an idle one whose numbers
    // happen to disagree, which is how a 20,000-QSO backlog goes unnoticed
    // while the operator watches the row that should have shown it.
    final services = await makeServices(null);
    addTearDown(services.db.close);

    await seed(services);
    await openSyncPanel(tester, services);

    // Contacts and held operations, not dirty rows. The seed leaves a QSO
    // tombstone, a start marker and a deleted operation all pending a push,
    // and counting any of them here would put this line above the totals it
    // sits under — the seeded log HAS one operation and 2 QSOs, so "waiting"
    // can never exceed that.
    expect(find.text('Waiting to upload: 2 QSOs · 1 operation'), findsOneWidget);
    expect(find.text('This device: 2 QSOs · 1 operation'), findsOneWidget);
  });

  testWidgets('nothing pending says nothing at all', (tester) async {
    // The other half of the rule. A line reading "0 QSOs" on an idle device
    // is a permanent fixture that means nothing, and a row that always says
    // something stops being read at all.
    final services = await makeServices(null);
    addTearDown(services.db.close);

    await seed(services);
    final operations = OperationsRepository(services.db);
    final qsos = QsosRepository(services.db);
    await operations.markSynced(await operations.unsyncedBatch(1000));
    await qsos.markSynced(await qsos.unsyncedBatch(1000));

    await openSyncPanel(tester, services);

    expect(find.textContaining('Waiting to upload'), findsNothing);
  });

  testWidgets('the server count comes from the account payload', (tester) async {
    final services = await makeServices({
      'current_account': {'uuid': 'acct-1', 'email': 'me@example.com'},
      'operations': {'total': 13, 'active': 12, 'syncable': 40},
      'qsos': {'total': 1885, 'contacts': 1234, 'syncable': 90},
    });
    addTearDown(services.db.close);

    await openSyncPanel(tester, services);

    // `contacts`/`active` are the device's own rule; `total` and `syncable`
    // count tombstones by design and must not be what's shown beside it.
    expect(find.text('Server: 1,234 QSOs · 12 operations'), findsOneWidget);
    expect(find.text('This device: 0 QSOs · 0 operations'), findsOneWidget);
  });

  testWidgets('a payload with only raw totals still shows them', (tester) async {
    // A LoFi that predates `contacts`/`active`: the raw totals are the only
    // server number there is, and "not available" would be a false claim.
    final services = await makeServices({
      'current_account': {'uuid': 'acct-1', 'email': 'me@example.com'},
      'operations': {'total': 12, 'syncable': 40},
      'qsos': {'total': 1234, 'syncable': 90},
    });
    addTearDown(services.db.close);

    await openSyncPanel(tester, services);

    expect(find.text('Server: 1,234 QSOs · 12 operations'), findsOneWidget);
  });

  testWidgets('a payload without counts says so rather than claiming an empty server log', (tester) async {
    // An account payload from a LoFi that predates these fields. Showing 0
    // here would read as "the server lost everything".
    final services = await makeServices({
      'current_account': {'uuid': 'acct-1', 'email': 'me@example.com'},
    });
    addTearDown(services.db.close);

    await openSyncPanel(tester, services);

    expect(find.text('Server: not available'), findsOneWidget);
  });

  testWidgets('half a payload is not enough — one side alone never stands in for the other', (tester) async {
    // Substituting 0 for the missing half reads as "the account lost every
    // QSO" and would push the operator toward Replace.
    final services = await makeServices({
      'current_account': {'uuid': 'acct-1', 'email': 'me@example.com'},
      'operations': {'total': 12},
    });
    addTearDown(services.db.close);

    await openSyncPanel(tester, services);

    expect(find.text('Server: not available'), findsOneWidget);
    expect(find.text('Server: 0 QSOs · 12 operations'), findsNothing);
  });

  testWidgets('while the fetch is in flight the server line does not claim unavailability', (tester) async {
    // "not available" is a statement about the server, and the request that
    // would answer it has not come back yet. The local line, meanwhile, is a
    // database query that must not wait on the network at all.
    final completer = Completer<Map<String, dynamic>?>();
    final services = await makeServices(null, fetchAccountData: () => completer.future);
    addTearDown(services.db.close);

    await seed(services);
    await openSyncPanel(tester, services);

    expect(find.text('Server: checking…'), findsOneWidget);
    expect(find.text('Server: not available'), findsNothing);
    expect(find.text('This device: 2 QSOs · 1 operation'), findsOneWidget);

    completer.complete({
      'current_account': {'uuid': 'acct-1', 'email': 'me@example.com'},
      'operations': {'total': 12},
      'qsos': {'total': 1234},
    });
    await tester.pumpAndSettle();

    expect(find.text('Server: 1,234 QSOs · 12 operations'), findsOneWidget);
  });

  testWidgets('a fetch that throws still releases the panel instead of stranding it', (tester) async {
    // `syncAccountData` only swallows ExtensionHostException; anything else
    // reaches here. Without the finally, `_loadingSyncAccount` stays true and
    // both lines sit on "checking…" forever — Refresh just re-enters.
    final services = await makeServices(null, fetchAccountData: () async => throw StateError('host is gone'));
    addTearDown(services.db.close);

    await seed(services);

    // The panel deliberately does NOT swallow this — ErrorPolicy is the one
    // place that decides what an escaped exception deserves (see
    // docs/design/error-reporting.md), and in the app the zone guard carries
    // it there. A child zone catches it here so the escape doesn't abort the
    // pump before the assertions below can run.
    final escaped = <Object>[];
    await runZonedGuarded(() => openSyncPanel(tester, services), (e, _) => escaped.add(e));
    expect(escaped.single, isStateError);

    expect(find.text('This device: 2 QSOs · 1 operation'), findsOneWidget);
    expect(find.text('Server: not available'), findsOneWidget);
    expect(find.text('Server: checking…'), findsNothing);
  });
}
