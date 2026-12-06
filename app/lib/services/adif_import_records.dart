// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keeping what an ADIF file said (docs/design/imports.md), for both ADIF
// imports: the operation's and the Logs view's.

import 'dart:typed_data';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart';
import 'adif_import_plan.dart';
import 'error_reporting_service.dart';
import 'halo_services.dart';

/// Whether imports keep a row for each file they read, match across the
/// whole account and keep deleted contacts deleted.
bool importKeepsRecords(HaLoServices services) => services.settings.experimentEnabled(kImportVaultExperiment);

/// Sorts the file's rows ([triageImport]): the ones a logger's id places,
/// and whether the file was imported before. Writes nothing:
/// [recordAdifOutcome] does, once the operator goes through with the import.
/// Without [importKeepsRecords], every row is new ([ImportTriage.untracked]).
Future<ImportTriage> triageAdifFile(
  HaLoServices services, {
  required Uint8List bytes,
  required AdifLog log,
  required String filename,
  void Function(int done, int total)? onProgress,
}) async => !importKeepsRecords(services)
    ? ImportTriage.untracked(log)
    : await triageImport(
        imports: services.imports,
        qsos: services.qsos,
        operations: services.operations,
        bytes: bytes,
        log: log,
        filename: filename,
        device: services.settings.peerDeviceId,
        onProgress: onProgress,
      );

/// Gives each of [records] its logger's id as an external id
/// ([tagLoggerId]), so the contact it becomes is found by that id the next
/// time, and is never pushed there as new. Only with [importKeepsRecords].
void tagLoggerIds(HaLoServices services, Iterable<AdifRecord> records, {String? stationCall}) {
  if (!importKeepsRecords(services)) return;
  for (final record in records) {
    tagLoggerId(record, stationCall: stationCall);
  }
}

/// The contacts an import adds to [operationUuid], with the operation's
/// content in each transfer record the import learned
/// ([withImportedIdsFrom]), so a contact counted as sent stays sent until
/// the operation changes. Taken right before the write, so it is the
/// content the contacts land in. Only additions hold such a record: a merge
/// keeps the record it had, or gets the id marked never sent. The operation
/// is read only when an addition holds one.
Future<List<Map<String, dynamic>>> withOperationContent(HaLoServices services, String operationUuid, List<Map<String, dynamic>> inserts) async {
  final hash = operationUuid.isEmpty || !inserts.any(holdsImportedIds) ? null : await services.transfers.operationHashOf(operationUuid);
  return hash == null ? inserts : [for (final data in inserts) withImportedIdsFrom(data, hash)];
}

/// The records with no station call — neither `STATION_CALLSIGN` nor
/// `OPERATOR`, which the mapper takes as the station's call when it is alone.
/// The import asks which call they were made as (imports.md §6).
List<AdifRecord> recordsWithoutStationCall(Iterable<AdifRecord> records) => [
  for (final record in records)
    if (asQsonString((record.qso['our'] as Map?)?['call'])?.trim().isNotEmpty != true) record,
];

/// [records], each one with no station call given [call]. The rest keep their
/// own.
List<AdifRecord> withStationCallWhereMissing(List<AdifRecord> records, String call) {
  final missing = recordsWithoutStationCall(records).toSet();
  return [for (final record in records) missing.contains(record) ? record.withQso(qsoForStation(record.qso, call)) : record];
}

/// How many of the file's rows make a contact another of its rows already
/// makes: an export with a contact twice, two rows folded into one.
int adifRepeatedRows(AdifImportPlan plan) => plan.qsoForRecord.length - plan.qsoForRecord.values.toSet().length;

/// The rows not imported because the operator deleted their contact, by its
/// logger id ([ImportTriage.deleted]) or by matching ([AdifImportPlan.deletedCount]).
int adifDeletedRows(ImportTriage triage, AdifImportPlan plan) => triage.deleted + plan.deletedCount;

/// Records the file, once its contacts are written: their history names it
/// ([ImportFileDraft.uuid]). For an import the operator went through with —
/// confirmed, or closed with nothing to write — with [imported] in the
/// file's counts.
///
/// Never throws: the contacts are committed by now, and a failure here must
/// not read as a failed import. It says what it costs instead.
Future<void> recordAdifOutcome(HaLoServices services, ImportTriage triage, AdifImportPlan plan, {required int imported}) async {
  final draft = triage.draft;
  if (draft == null) return;
  try {
    await services.imports.recordFile(draft, counts: {'imported': imported, 'deleted': adifDeletedRows(triage, plan)});
  } catch (e, stack) {
    ErrorReportingService.report(
      e,
      stack,
      context: 'adifImport:records',
      notice: ErrorNotice(
        services.statusBar,
        key: 'adifImport:records',
        text: t.adifImport.recordFailed(filename: draft.filename),
      ),
    );
  }
}
