// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The row an import keeps for its file (docs/design/imports.md §1). The
// contacts it wrote name that row in their history before it exists: written
// under any other uuid, every link from them leads nowhere. And it is written
// after the contacts are committed, so a failure here must not read as a
// failed import.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/adif_import_plan.dart';
import 'package:ham2k_logger/services/adif_import_records.dart';
import 'package:ham2k_logger/services/halo_services.dart';

import '../support/halo_test_support.dart';

final _bytes = Uint8List.fromList(
  utf8.encode(
    '<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<EOR>\n'
    '<CALL:4>K1AB<QSO_DATE:8>20260901<TIME_ON:4>1300<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<EOR>\n',
  ),
);

Future<(HaLoServices, ImportTriage, AdifImportPlan)> _planned() async {
  final HaLoHarness(:services, :settings) = await makeHaLoServices();
  await settings.setExperimentEnabled(kImportVaultExperiment, true);
  final triage = await triageAdifFile(services, bytes: _bytes, log: parseAdifLogBytes(_bytes), filename: 'log.adi');
  final plan = planAdifImport(filename: 'log.adi', records: triage.toPlan, existing: const []);
  await services.qsos.writeBatch(
    operationUuid: '',
    inserts: plan.additions,
    source: QsoChangeSource.import('adif', file: 'log.adi', importFile: triage.draft!.uuid),
  );
  return (services, triage, plan);
}

void main() {
  test('the file is recorded under the uuid its contacts name, and the next import finds it', () async {
    final (services, triage, plan) = await _planned();
    await recordAdifOutcome(services, triage, plan, imported: 2);

    final row = await services.db.select(services.db.importFiles).getSingle();
    final contact = (await services.qsos.byUuids([plan.additions.first['uuid'] as String])).single;
    expect(qsoHistoryOf(contact.data).single['importFile'], row.uuid);
    expect(jsonDecode(row.counts), containsPair('imported', 2));

    final again = await triageAdifFile(services, bytes: _bytes, log: parseAdifLogBytes(_bytes), filename: 'log.adi');
    expect(again.earlier?.uuid, row.uuid);
  });

  test("purging the operation a file was imported into deletes the file, and only that one", () async {
    // An operation can be made a Test Operation after its import. Kept, its
    // file would read as already imported on every device the account
    // syncs to, naming contacts that are gone.
    final (services, triage, plan) = await _planned();
    final purged = await services.operations.create(stationCall: 'N0DEV/T');
    final kept = await services.operations.create(stationCall: 'N0DEV');
    await recordAdifOutcome(services, triage, plan, imported: 2, operation: purged.uuid);
    final other = await triageAdifFile(services, bytes: Uint8List.fromList([..._bytes, 10]), log: parseAdifLogBytes(_bytes), filename: 'other.adi');
    await recordAdifOutcome(services, other, plan, imported: 2, operation: kept.uuid);

    await services.purgeOperation(purged.uuid);

    final rows = {for (final row in await services.db.select(services.db.importFiles).get()) row.uuid: row};
    expect(rows[triage.draft!.uuid]!.deleted, isTrue);
    expect(rows[triage.draft!.uuid]!.synced, isFalse, reason: 'the deletion reaches the other devices');
    expect(rows[other.draft!.uuid]!.deleted, isFalse);
    expect((await triageAdifFile(services, bytes: _bytes, log: parseAdifLogBytes(_bytes), filename: 'log.adi')).earlier, isNull);
  });

  test('a file row that cannot be written says so, and the import stands', () async {
    final (services, triage, plan) = await _planned();
    await services.db.customStatement('DROP TABLE import_files');

    await recordAdifOutcome(services, triage, plan, imported: 2);
    expect(services.statusBar.activeNotices.map((n) => n.key), contains('adifImport:records'));
    expect(await services.qsos.byUuids([for (final data in plan.additions) data['uuid'] as String]), hasLength(2));
  });

  test("a pull's rows whose deleted contact its service id names count as deleted rows, and as one contact", () async {
    // Left out, the file row would count fewer deleted rows than the summary
    // shows, and two rows of one deleted contact would read as two QSOs.
    final (services, triage, _) = await _planned();
    const plan = AdifImportPlan(filename: 'log.adi', deletedForRecord: {1: 'gone'});
    expect(adifRepeatedRows(triage, plan, deletedByService: const {2: 'gone'}), 1);

    await recordAdifOutcome(services, triage, plan, imported: 0, deletedByService: const {2: 'gone'});
    final row = await services.db.select(services.db.importFiles).getSingle();
    expect(jsonDecode(row.counts), containsPair('deleted', 2));
  });

  test('without the experiment, nothing is recorded', () async {
    final HaLoHarness(:services) = await makeHaLoServices();
    final triage = await triageAdifFile(services, bytes: _bytes, log: parseAdifLogBytes(_bytes), filename: 'log.adi');
    await recordAdifOutcome(services, triage, planAdifImport(filename: 'log.adi', records: triage.toPlan, existing: const []), imported: 2);
    expect(await services.db.select(services.db.importFiles).get(), isEmpty);
  });

  // Triage counts every row whose logger key names a contact. A pin the plan
  // refuses (another station's contact) makes the row a new contact, and a
  // row already logged as it reads leaves its contact alone; counted as
  // changed, the file would say it changed contacts it never touched.
  test('a row counts as changed only when it merged something new into the contact its key named', () async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setExperimentEnabled(kImportVaultExperiment, true);
    Uint8List file(String station, {String extra = '', String more = ''}) => Uint8List.fromList(
      utf8.encode(
        '<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW'
        '<STATION_CALLSIGN:${station.length}>$station<APP_QRZLOG_LOGID:3>111$extra<EOR>\n$more',
      ),
    );
    Future<Object?> changed(Uint8List bytes) async {
      final triage = await triageAdifFile(services, bytes: bytes, log: parseAdifLogBytes(bytes), filename: 'log.adi');
      final plan = planAdifImport(
        filename: 'log.adi',
        records: triage.toPlan,
        existing: await services.qsos.forOperation(''),
        pinned: loggerKeyPins(triage, triage.toPlan),
      );
      await services.qsos.writeBatch(operationUuid: '', inserts: plan.additions, updates: plan.merges);
      await recordAdifOutcome(services, triage, plan, imported: plan.importCount);
      final db = services.imports.db;
      final row = await (db.select(db.importFiles)..where((f) => f.uuid.equals(triage.draft!.uuid))).getSingle();
      return (jsonDecode(row.counts) as Map<String, dynamic>)['changed'];
    }

    // The contact QRZ's record 111 became, as a pull or an earlier import
    // leaves it (transfer.md §2).
    await services.qsos.add('', {
      'their': {'call': 'W1AW'},
      'our': {'call': 'N0DEV'},
      'band': '20m',
      'mode': 'CW',
      'startAtMillis': DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch,
      'transfer': {
        'qrz:n0dev': {'id': '111'},
      },
    });
    expect(await changed(file('N0DEV', extra: '<RST_SENT:3>599')), 1);
    expect(await changed(file('N0DEV', extra: '<RST_SENT:3>599')), 0, reason: 'the same row again is already logged');
    expect(await changed(file('W9XX', extra: '<RST_RCVD:3>579')), 0, reason: "another station's contact is not merged into");
    // The contact changes, but by a row its key does not name: the refused
    // pin is still no change of the keyed contact's.
    expect(
      await changed(
        file(
          'W9XX',
          extra: '<RST_RCVD:3>559',
          more: '<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<NAME:5>HIRAM<EOR>\n',
        ),
      ),
      0,
    );
    // Two rows naming one contact change one contact.
    final twice = '<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<APP_QRZLOG_LOGID:3>111<QTH:6>BOSTON<EOR>\n';
    expect(await changed(file('N0DEV', extra: '<COMMENT:2>hi', more: twice)), 1);
  });
}
