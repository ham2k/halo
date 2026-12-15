// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An operation's ADIF import, end to end, against what earlier imports and
// the rest of the account hold (docs/design/imports.md §3, §6). The core
// tests prove each rule; these prove the import flow applies them: a deleted
// contact matched only against live ones, a match missed because it lives
// in another operation, or a row written with no station call, all pass
// every core test and still put a duplicate in the log.

import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/views/operation/adif_import_flow.dart';

import '../support/halo_test_support.dart';

const _at = '20260901';

String _row(String call, {String time = '1200', String? station, String extra = ''}) =>
    '<CALL:${call.length}>$call<QSO_DATE:8>$_at<TIME_ON:4>$time<BAND:3>20m<MODE:2>CW'
    '${station == null ? '' : '<STATION_CALLSIGN:${station.length}>$station'}$extra<EOR>\n';

XFile _file(String rows) => XFile.fromData(utf8.encode('<PROGRAMID:4>Test<EOH>\n$rows'), path: 'log.adi');

/// Real time for drift and the hooks, frames for the dialogs, until [finder]
/// shows.
Future<void> _until(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 40 && finder.evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 100));
  }
  await tester.pump(const Duration(milliseconds: 300));
}

/// Mounts a button importing into whichever operation [target] names when
/// it is tapped.
Future<HaLoServices> _mount(WidgetTester tester, HaLoHarness harness, Operation Function() target, XFile Function() file) async {
  await pumpHaLo(
    tester,
    harness: harness,
    (services) => Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => importAdifFile(context, services: services, operation: target(), file: file()),
          child: const Text('import'),
        ),
      ),
    ),
  );
  return harness.services;
}

Future<void> _confirm(WidgetTester tester) async {
  await tester.tap(find.text(t.adifImport.confirm));
  await _until(tester, find.byType(Dialog).hitTestable());
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pump(const Duration(milliseconds: 50));
  }
  // Past the status bar's "imported" message, which dismisses on a timer.
  await tester.pump(const Duration(seconds: 6));
}

void main() {
  setUp(() => adifImportInFlight = false);

  testWidgets('a file imported before says so, and its contacts name the import that wrote them', (tester) async {
    final harness = await makeHaLoServices(stubs: coreAdifReaderStubs);
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV'));
    final file = _row('W1AW') + _row('K1AB', time: '1300');
    await _mount(tester, harness, () => operation, () => _file(file));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    await _confirm(tester);

    final db = harness.services.imports.db;
    await tester.runAsync(() async {
      final row = await db.select(db.importFiles).getSingle();
      final contacts = await harness.services.qsos.forOperation(operation.uuid);
      expect([for (final qso in contacts) qsoHistoryOf(qso.data).single['importFile']], [row.uuid, row.uuid]);
    });

    await tester.runAsync(() async {
      final row = await db.select(db.importFiles).getSingle();
      expect(await harness.services.imports.pendingCopies(), [row.sha256], reason: 'the file is kept until the sync service has it');
    });

    await tester.tap(find.text('import'));
    await _until(tester, find.byType(Dialog));
    expect(find.textContaining(t.adifImport.importedBefore(date: '')), findsOneWidget);
    expect(find.text(t.adifImport.downloadCopy), findsOneWidget, reason: 'what the earlier import read can be had back');
    expect(find.text(t.adifImport.alreadyLogged(count: 2, formatted: '2')), findsOneWidget);
    expect(find.text(t.adifImport.nothingToImport), findsNothing, reason: 'the file was recognized, all of it');
    expect(find.text(t.adifImport.confirm), findsNothing, reason: 'nothing in it changed');
  });

  testWidgets('a contact the operator deleted stays deleted, though its row carries no id', (tester) async {
    final harness = await makeHaLoServices(stubs: coreAdifReaderStubs);
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV'));
    await _mount(tester, harness, () => operation, () => _file(_row('W1AW') + _row('K1AB', time: '1300')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    await _confirm(tester);
    await tester.runAsync(() async {
      final w1aw = (await harness.services.qsos.forOperation(operation.uuid)).singleWhere((qso) => qso.theirCall == 'W1AW');
      await harness.services.qsos.softDelete(w1aw);
    });

    await tester.tap(find.text('import'));
    await _until(tester, find.byType(Dialog));
    expect(find.text(t.adifImport.deletedSkipped(count: 1, formatted: '1')), findsOneWidget);
    expect(find.text(t.adifImport.newContacts(count: 1, formatted: '1')), findsNothing, reason: 'the deleted contact is not new');
  });

  testWidgets('without the vault, an import keeps nothing', (tester) async {
    // Gated (EXP VAULT): off, an import is matched afresh every time, as
    // before the vault existed, and leaves no file behind.
    final harness = await makeHaLoServices();
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV'));
    await _mount(tester, harness, () => operation, () => _file(_row('W1AW')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    await _confirm(tester);

    await tester.tap(find.text('import'));
    await _until(tester, find.byType(Dialog));
    expect(find.textContaining(t.adifImport.importedBefore(date: '')), findsNothing);
    final db = harness.services.imports.db;
    await tester.runAsync(() async => expect(await db.select(db.importFiles).get(), isEmpty));
  });

  testWidgets('without the vault, an import matches only its own operation and asks for no station call', (tester) async {
    // Account-wide matching and the station-call question ship with the
    // vault: off, the import does what it did before either existed.
    final harness = await makeHaLoServices();
    late Operation earlier;
    late Operation target;
    await tester.runAsync(() async {
      earlier = await harness.services.operations.create(stationCall: 'N0DEV');
      target = await harness.services.operations.create(stationCall: 'N0DEV, W1AW');
      await harness.services.qsos.add(earlier.uuid, {
        'our': {'call': 'N0DEV'},
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'CW',
        'startAtMillis': DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch,
      });
    });
    await _mount(tester, harness, () => target, () => _file(_row('W1AW')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    expect(find.text(t.adifImport.stationCallConfirm), findsNothing);
    await _confirm(tester);

    await tester.runAsync(() async {
      expect(await harness.services.qsos.forOperation(target.uuid), hasLength(1));
      expect(await harness.services.qsos.forOperation(earlier.uuid), hasLength(1));
    });
  });

  testWidgets('a contact logged in another operation is merged there, not duplicated here', (tester) async {
    final harness = await makeHaLoServices();
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation earlier;
    late Operation target;
    late Qso logged;
    await tester.runAsync(() async {
      earlier = await harness.services.operations.create(stationCall: 'N0DEV');
      target = await harness.services.operations.create(stationCall: 'N0DEV');
      logged = await harness.services.qsos.add(earlier.uuid, {
        'our': {'call': 'N0DEV'},
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'CW',
        'startAtMillis': DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch,
      });
    });
    await _mount(tester, harness, () => target, () => _file(_row('W1AW', extra: '<NAME:5>Hiram')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    expect(find.text(t.adifImport.merging(count: 1, formatted: '1')), findsOneWidget);
    await _confirm(tester);

    await tester.runAsync(() async {
      expect((await harness.services.qsos.get(logged.uuid))!.data['their']['name'], 'Hiram');
      expect(await harness.services.qsos.forOperation(target.uuid), isEmpty);
    });
  });

  testWidgets('the summary shows, on request, each value in the log a merge replaces, and the file still wins', (tester) async {
    // The operator's one chance to keep a value the file overwrites is to
    // cancel here, so a replacement has to be visible before the import —
    // and told apart from a fill, which loses nothing.
    final harness = await makeHaLoServices();
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    late Qso logged;
    await tester.runAsync(() async {
      operation = await harness.services.operations.create(stationCall: 'N0DEV');
      logged = await harness.services.qsos.add(operation.uuid, {
        'our': {'call': 'N0DEV'},
        'their': {'call': 'W1AW', 'name': 'Hiram'},
        'band': '20m',
        'mode': 'CW',
        'startAtMillis': DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch,
      });
    });
    await _mount(tester, harness, () => operation, () => _file(_row('W1AW', extra: '<NAME:5>Hyrum<STATE:2>CT')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    final replaced = find.text(t.adifImport.replacedValue(field: 'their.name', was: 'Hiram', now: 'Hyrum'));
    expect(replaced, findsNothing);
    await tester.tap(find.text(t.adifImport.showChanges));
    await tester.pump();
    expect(replaced, findsOneWidget);
    // The state, and the end time the import gives a contact that had none.
    expect(find.text(t.adifImport.filledFields(count: 2, formatted: '2')), findsOneWidget);
    expect(find.text(t.adifImport.replacedValue(field: 'their.state', was: t.adifImport.emptyValue, now: 'CT')), findsNothing);
    await _confirm(tester);

    await tester.runAsync(() async {
      expect((await harness.services.qsos.get(logged.uuid))!.data['their']['name'], 'Hyrum');
    });
  });

  testWidgets("a QRZ row imported into an operation is sent there as of the operation's content", (tester) async {
    // Without the operation's content in its record, the push reads the
    // contact as written from other content and offers it to QRZ again,
    // with every other contact the file brought into the operation.
    final harness = await makeHaLoServices(stubs: coreAdifReaderStubs);
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV'));
    await _mount(tester, harness, () => operation, () => _file(_row('W1AW', station: 'N0DEV', extra: '<APP_QRZLOG_LOGID:3>111')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    await _confirm(tester);

    await tester.runAsync(() async {
      final imported = (await harness.services.qsos.forOperation(operation.uuid)).single;
      final record = transferRecordOf(imported.data, 'qrz:n0dev');
      expect(record?['id'], '111');
      final hash = await harness.services.transfers.operationHashOf(operation.uuid);
      expect(hash, isNotNull, reason: 'an operation that cannot be read stamps nothing, and proves nothing here');
      expect(record?['operationHash'], hash);
      expect(transferIsBehind(imported.data, 'qrz:n0dev'), isFalse);
    });
  });

  testWidgets('a QRZ row imported with its activation is sent as of the operation the activation makes', (tester) async {
    // Added after the contacts were written, the park, the title it gives
    // and the grid it moves change the operation's content, and every
    // contact the file brought is offered to QRZ again.
    final harness = await makeHaLoServices(
      stubs: {
        ...coreAdifReaderStubs,
        'adifImport:*:refsForRecords': (Object? args) => [
          {
            'key': 'pota',
            'ok': true,
            'value': [
              for (final _ in (args as Map)['records'] as List)
                {
                  'refs': [
                    {'type': 'potaActivation', 'ref': 'K-0001', 'for': 'operation'},
                  ],
                },
            ],
          },
        ],
      },
    );
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV'));
    await _mount(tester, harness, () => operation, () => _file(_row('W1AW', station: 'N0DEV', extra: '<APP_QRZLOG_LOGID:3>111')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.confirm));
    await tester.tap(find.text(t.adifImport.addActivation));
    await tester.pump();
    await _confirm(tester);

    await tester.runAsync(() async {
      expect([for (final ref in (await harness.services.operations.get(operation.uuid))!.refs) ref['ref']], ['K-0001']);
      final imported = (await harness.services.qsos.forOperation(operation.uuid)).single;
      final hash = await harness.services.transfers.operationHashOf(operation.uuid);
      expect(hash, isNotNull);
      expect(transferRecordOf(imported.data, 'qrz:n0dev')?['operationHash'], hash);
    });
  });

  testWidgets('rows with no station call get the one the operator names', (tester) async {
    // A multi-operator operation imposes no call, so the rows that carry none
    // would land with none and match any contact by anyone.
    final harness = await makeHaLoServices();
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV, W1AW'));
    await _mount(tester, harness, () => operation, () => _file(_row('K1AB') + _row('K2CD', time: '1300', station: 'W1AW')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.stationCallConfirm));
    expect(find.text(t.adifImport.stationCallTitle(count: 1, formatted: '1')), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'N0DEV');
    await tester.tap(find.text(t.adifImport.stationCallConfirm));
    await _until(tester, find.text(t.adifImport.confirm));
    await _confirm(tester);

    await tester.runAsync(() async {
      final calls = {for (final qso in await harness.services.qsos.forOperation(operation.uuid)) qso.theirCall: qso.ourCall};
      expect(calls, {'K1AB': 'N0DEV', 'K2CD': 'W1AW'});
    });
  });

  testWidgets('cancelling the station-call question imports nothing', (tester) async {
    final harness = await makeHaLoServices();
    await harness.settings.setExperimentEnabled(kImportVaultExperiment, true);
    late Operation operation;
    await tester.runAsync(() async => operation = await harness.services.operations.create(stationCall: 'N0DEV, W1AW'));
    await _mount(tester, harness, () => operation, () => _file(_row('K1AB')));

    await tester.tap(find.text('import'));
    await _until(tester, find.text(t.adifImport.stationCallConfirm));
    await tester.tap(find.text(t.common.cancel));
    await _until(tester, find.text(t.adifImport.confirm));

    expect(find.byType(Dialog), findsNothing);
    await tester.runAsync(() async => expect(await harness.services.qsos.forOperation(operation.uuid), isEmpty));
  });

  // Every imported contact carries a station call (imports.md §6). An empty
  // answer would end the import without a word, and two calls typed into the
  // field would be written onto every row.
  testWidgets('the station-call question takes only a callsign', (tester) async {
    final harness = await makeHaLoServices();
    String? answer;
    await pumpHaLo(
      tester,
      harness: harness,
      (services) => Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async => answer = await askAdifStationCall(context, count: 3, proposal: ''),
            child: const Text('ask'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
    FilledButton save() => tester.widget<FilledButton>(find.widgetWithText(FilledButton, t.adifImport.stationCallConfirm));

    expect(save().onPressed, isNull);
    await tester.enterText(find.byType(TextField), 'n0dev w1aw');
    await tester.pump();
    expect(save().onPressed, isNull);
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.byType(Dialog), findsOneWidget, reason: 'submitting from the keyboard is held to the same rule');

    await tester.enterText(find.byType(TextField), 'n0dev');
    await tester.pump();
    await tester.tap(find.text(t.adifImport.stationCallConfirm));
    await tester.pumpAndSettle();
    expect(answer, 'N0DEV');
  });
}
