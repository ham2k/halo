// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A device that is a member of a shared operation below `manage` imports no
// file into it (docs/design/shared-operations.md §6.2). The traps: refused
// only after reading, a whole log is read and planned for nothing, and its
// file recorded on an account that holds none of the operation; refused on
// the picker alone, a file dropped on the window still goes in; and refused
// for a manager, the one member who may.

import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/views/operation/adif_import_flow.dart';

import '../support/halo_test_support.dart';

final _file = XFile.fromData(utf8.encode('<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>\n'), path: 'log.adi');

/// A file whose reading fails the import: refused after reading, it would
/// say the read failed instead.
class _Unreadable extends XFile {
  _Unreadable() : super('log.adi');

  @override
  Future<Uint8List> readAsBytes() => throw StateError('read');

  @override
  Stream<Uint8List> openRead([int? start, int? end]) => throw StateError('read');

  @override
  Future<int> length() => throw StateError('read');
}

/// Drops [file] on a shared operation this device holds as a member at
/// [level], or, with none, holds with no grant: as its owner, unless
/// [ownerTag] names another account.
Future<(HaLoHarness, Operation)> _drop(WidgetTester tester, String? level, XFile file, {bool vault = false, String? ownerTag}) async {
  final harness = await makeHaLoServices(stubs: coreAdifReaderStubs);
  final services = harness.services;
  if (vault) await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
  late Operation operation;
  await tester.runAsync(() async {
    services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
    operation = await services.operations.createFromData({
      'stationCall': 'N0DEV',
      'sharing': {'state': 'shared', 'ownerTag': ownerTag ?? (level == null ? 'b' * 32 : 'c' * 32)},
    });
    if (level == null) return;
    await services.db
        .into(services.db.sharedOperations)
        .insert(
          SharedOperationsCompanion.insert(
            uuid: operation.uuid,
            role: 'member',
            state: 'shared',
            learnedFrom: 'lofi',
            level: Value(level),
            status: const Value('active'),
          ),
        );
  });
  await pumpHaLo(
    tester,
    harness: harness,
    (services) => Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => importAdifFile(context, services: services, operation: operation, file: file),
          child: const Text('import'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('import'));
  for (var i = 0; i < 20 && find.byType(Dialog).evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pump(const Duration(milliseconds: 500));
  return (harness, operation);
}

/// Confirms the summary and waits out the write.
Future<void> _confirm(WidgetTester tester) async {
  await tester.tap(find.text(t.adifImport.confirm));
  for (var i = 0; i < 20; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump(const Duration(milliseconds: 100));
  }
  // Past the status bar's "imported" message, which dismisses on a timer.
  await tester.pump(const Duration(seconds: 6));
}

void main() {
  setUp(() => adifImportInFlight = false);

  for (final level in ['log', 'edit']) {
    testWidgets('a file dropped on a shared operation by a member at $level is refused before it is read', (tester) async {
      await _drop(tester, level, _Unreadable());
      expect(find.text(t.adifImport.needsManage), findsOneWidget);
      expect(find.text(t.adifImport.confirm), findsNothing);
    });
  }

  // A file row goes up through account sync into the device's own account,
  // which holds none of another account's operation
  // (shared-operations.md §6.3); its copy would go with it.
  testWidgets('a manager imports into the shared operation, and records no file', (tester) async {
    final (harness, operation) = await _drop(tester, 'manage', _file, vault: true);
    expect(find.text(t.adifImport.needsManage), findsNothing);
    await _confirm(tester);

    await tester.runAsync(() async {
      final contacts = await harness.services.qsos.forOperation(operation.uuid);
      expect(contacts, hasLength(1));
      expect(qsoHistoryOf(contacts.single.data).single['importFile'], isNull, reason: 'a contact names no file the account lacks');
      final db = harness.services.imports.db;
      expect(await db.select(db.importFiles).get(), isEmpty);
      expect(await harness.services.imports.pendingCopies(), isEmpty);
    });
  });

  // A device can hold another account's log with no grant of its own (a
  // member's other device, from a peer); the operation's owner, not the
  // grant, says whose log it is.
  testWidgets('a device holding another account\'s log without a grant records no file', (tester) async {
    final (harness, operation) = await _drop(tester, null, _file, vault: true, ownerTag: 'c' * 32);
    await _confirm(tester);

    await tester.runAsync(() async {
      expect(await harness.services.qsos.forOperation(operation.uuid), hasLength(1));
      final db = harness.services.imports.db;
      expect(await db.select(db.importFiles).get(), isEmpty);
    });
  });

  // The owner's shared operation is its own account's log, and its files
  // are kept like any other's.
  testWidgets('the owner records the file and keeps its copy', (tester) async {
    final (harness, operation) = await _drop(tester, null, _file, vault: true);
    await _confirm(tester);

    await tester.runAsync(() async {
      final contacts = await harness.services.qsos.forOperation(operation.uuid);
      final db = harness.services.imports.db;
      final row = await db.select(db.importFiles).getSingle();
      expect(qsoHistoryOf(contacts.single.data).single['importFile'], row.uuid);
      expect(await harness.services.imports.pendingCopies(), [row.sha256]);
    });
  });

  // Below `manage` a member may still add contacts, so the write itself
  // would take what the summary planned; only asking again stops it.
  testWidgets('a manager lowered to edit while the summary is open imports nothing', (tester) async {
    final (harness, operation) = await _drop(tester, 'manage', _file);
    final db = harness.services.db;
    await tester.runAsync(
      () => (db.update(db.sharedOperations)..where((s) => s.uuid.equals(operation.uuid))).write(const SharedOperationsCompanion(level: Value('edit'))),
    );
    await _confirm(tester);

    expect(find.text(t.adifImport.needsManage), findsOneWidget);
    expect(await tester.runAsync(() => harness.services.qsos.forOperation(operation.uuid)), isEmpty);
  });

  // Matched across the account, a row merges into its contact wherever it
  // is, and the merge names the file. Into a shared operation's contact
  // that is the file import the menu refuses, carried in by the back door.
  for (final level in ['edit', 'manage']) {
    testWidgets(
      'a file imported into its own operation ${level == 'edit' ? 'merges nothing into a shared one it edits' : 'merges into a shared one it manages, naming no file there'}',
      (tester) async {
        final harness = await makeHaLoServices(stubs: coreAdifReaderStubs);
        final services = harness.services;
        await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
        late Operation own;
        late Qso sharedContact;
        await tester.runAsync(() async {
          services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
          own = await services.operations.create(stationCall: 'N0DEV');
          final shared = await services.operations.create(stationCall: 'N0DEV');
          await services.db
              .into(services.db.sharedOperations)
              .insert(
                SharedOperationsCompanion.insert(
                  uuid: shared.uuid,
                  role: 'member',
                  state: 'shared',
                  learnedFrom: 'lofi',
                  level: Value(level),
                  status: const Value('active'),
                ),
              );
          sharedContact = await services.qsos.add(shared.uuid, {
            'their': {'call': 'W1AW'},
            'our': {'call': 'N0DEV'},
            'band': '20m',
            'mode': 'CW',
            'startAtMillis': DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch,
          });
        });
        final file = XFile.fromData(
          utf8.encode('<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<RST_SENT:3>599<EOR>\n'),
          path: 'log.adi',
        );
        await pumpHaLo(
          tester,
          harness: harness,
          (services) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => importAdifFile(context, services: services, operation: own, file: file),
                child: const Text('import'),
              ),
            ),
          ),
        );
        await tester.tap(find.text('import'));
        for (var i = 0; i < 40 && find.byType(Dialog).evaluate().isEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.pump(const Duration(milliseconds: 500));

        if (level == 'edit') {
          expect(find.text(t.adifImport.alreadyLogged(count: 1, formatted: '1')), findsOneWidget);
          expect(find.text(t.adifImport.confirm), findsNothing, reason: 'the RST it would bring is not merged in');
          return;
        }
        // The file's row is this account's alone; named in the shared contact,
        // whose history reaches the operation's owner, it names nothing there.
        await _confirm(tester);
        await tester.runAsync(() async {
          final merged = (await services.qsos.byUuids([sharedContact.uuid])).single;
          final history = qsoHistoryOf(merged.data);
          expect(history.last['source'], 'import:adif');
          expect(history.last['importFile'], isNull);
          final db = services.imports.db;
          expect(await db.select(db.importFiles).get(), hasLength(1), reason: 'the import into its own operation is recorded');
        });
      },
    );
  }
}
