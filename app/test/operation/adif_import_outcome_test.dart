// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which rows an import names as done (docs/design/imports.md §1). A row
// named is skipped by every later import of the file, so naming one whose
// contact was never written, or whose references a failed hook never read,
// loses that data for good.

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

/// Two rows of one contact, a minute apart: they fold into one addition.
final _folding = Uint8List.fromList(
  utf8.encode(
    '<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<EOR>\n'
    '<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1201<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<EOR>\n',
  ),
);

Future<(HaLoServices, ImportTriage, AdifImportPlan)> _planned({
  Set<String> failedHooks = const {},
  Set<int> recordsShort = const {},
  Uint8List? bytes,
  bool stackingTypesUnknown = false,
}) async {
  final HaLoHarness(:services, :settings) = await makeHaLoServices();
  await settings.setExperimentEnabled(kImportVaultExperiment, true);
  final file = bytes ?? _bytes;
  final log = parseAdifLogBytes(file);
  final triage = await triageAdifFile(services, bytes: file, log: log, filename: 'log.adi');
  final plan = planAdifImport(
    filename: 'log.adi',
    records: triage.toPlan,
    existing: const [],
    failedHooks: failedHooks,
    recordsShort: recordsShort,
    stackingTypesUnknown: stackingTypesUnknown,
  );
  await services.qsos.writeBatch(operationUuid: '', inserts: plan.additions);
  return (services, triage, plan);
}

Future<int> _skippedNextTime(HaLoServices services, [Uint8List? bytes]) async {
  final file = bytes ?? _bytes;
  final again = await triageAdifFile(services, bytes: file, log: parseAdifLogBytes(file), filename: 'log.adi');
  return again.unchanged;
}

void main() {
  test('a written row is named, and skipped next time', () async {
    final (services, triage, plan) = await _planned();
    await recordAdifOutcome(services, triage, plan, imported: 2, keepCopy: true);
    expect(await _skippedNextTime(services), 2);
  });

  test('a row whose contact a failed write never reached is not named', () async {
    final (services, triage, plan) = await _planned();
    await recordAdifOutcome(services, triage, plan, imported: 1, keepCopy: true, unwritten: {plan.additions.first['uuid'] as String});
    expect(await _skippedNextTime(services), 1);
  });

  test('a row whose references a failed hook may have missed is read again next time; the rest are not', () async {
    // Holding back every row for one failed batch would leave a file with a
    // hook that fails now and then never skipping anything.
    final short = {parseAdifLogBytes(_bytes).qsos.first.number};
    final (services, triage, plan) = await _planned(failedHooks: {'pota'}, recordsShort: short);
    await recordAdifOutcome(services, triage, plan, imported: 2, keepCopy: true);
    expect(await _skippedNextTime(services), 1);
  });

  test('rows a fold may have cost a reference are read again next time', () async {
    // Without the stacking types, two parks folded into one contact keep
    // one; the next import, merging with them known, stacks both.
    final (services, triage, plan) = await _planned(bytes: _folding, stackingTypesUnknown: true);
    expect(plan.mayDropReferences, isTrue);
    await recordAdifOutcome(services, triage, plan, imported: 1, keepCopy: true);
    expect(await _skippedNextTime(services, _folding), 0);
  });

  test('rows folded with the stacking types known are named, and skipped next time', () async {
    final (services, triage, plan) = await _planned(bytes: _folding);
    await recordAdifOutcome(services, triage, plan, imported: 1, keepCopy: true);
    expect(await _skippedNextTime(services, _folding), 2);
  });
}
