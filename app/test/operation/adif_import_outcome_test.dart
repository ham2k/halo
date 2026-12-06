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
}
