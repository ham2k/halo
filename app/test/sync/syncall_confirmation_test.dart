// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// SYNCALL backs up and WIPES the local log, then refills it from the server
// — and the backfill can only return what the server holds, so any unsynced
// row is gone for good. The traps these tests exist to catch: the command
// running without asking (a `syncAll` routed straight to handleCommandAction
// wipes on the Enter keystroke with no prompt), and the dialog's count
// naming rows that are not vanishing contacts (tombstones, event markers).

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';

import '../support/halo_test_support.dart';

class _IdleExtensions extends ExtensionService {
  @override
  bool get ready => true;

  @override
  Future<void> start() async {}
}

void main() {
  testWidgets('SYNCALL asks first, names the unsynced count, and cancel leaves the log untouched', (tester) async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices(extensions: _IdleExtensions());
    await settings.setSyncEnabled(true);

    await tester.runAsync(() async {
      final operation = await services.operations.create(stationCall: 'KI2D');
      await services.qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
      });
      // Dirty rows that are NOT unsynced contacts: a tombstone (whose loss
      // direction is a resurrection, not a vanished QSO) and an event
      // marker. The dialog's count must not include either.
      final deleted = await services.qsos.add(operation.uuid, {
        'their': {'call': 'K1ABC'},
        'band': '20m',
      });
      await services.qsos.softDelete(deleted);
      await services.qsos.addEvent(operation.uuid, kind: 'start', atMillis: 1000);
    });

    late BuildContext context;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (c) {
              context = c;
              return const Scaffold();
            },
          ),
        ),
      ),
    );

    final outcome = runCommandAction(services, 'syncAll', null, context);
    await tester.pump();
    await tester.pump();

    expect(find.text(t.dialogs.syncAllTitle), findsOneWidget);
    // The freshly-logged QSO has never synced — the dialog must say so in
    // its own line, not fold it into the total.
    expect(find.text(t.dialogs.syncAllUnsynced(count: 1, n: '1')), findsOneWidget);

    await tester.tap(find.text(t.common.cancel));
    await tester.pump();
    // Cancelled: no message, and the log is exactly as it was.
    expect(await outcome, isFalse);
    final remaining = await tester.runAsync(() => services.qsos.syncCounts());
    expect(remaining!.total, 1);
  });

  testWidgets('SYNCALL with no dialog context refuses instead of wiping unprompted', (tester) async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices(extensions: _IdleExtensions());
    await settings.setSyncEnabled(true);

    await tester.runAsync(() async {
      final operation = await services.operations.create(stationCall: 'KI2D');
      await services.qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
      });
    });

    expect(await runCommandAction(services, 'syncAll'), isTrue);
    expect(services.statusBar.items.map((i) => i.text), contains(t.commands.syncAllUnavailable));
    final remaining = await tester.runAsync(() => services.qsos.syncCounts());
    expect(remaining!.total, 1);
    // The answer clears itself after a while: waited out, so no timer outlives the test.
    await tester.pump(commandOutcomeShownFor);
  });
}
