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

/// Whether imports keep the files they read, and skip what earlier ones
/// brought in.
bool importKeepsRecords(HaLoServices services) => services.settings.experimentEnabled(kImportVaultExperiment);

/// Sorts the file's rows against earlier imports ([triageImport]). Writes
/// nothing: [recordAdifOutcome] does, once the operator goes through with the
/// import. Without [importKeepsRecords], every row is new
/// ([ImportTriage.untracked]).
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
/// makes: an export with a contact twice, two rows folded into one. The rows
/// stay records of their own; only what they mean is one contact.
int adifRepeatedRows(ImportTriage triage, AdifImportPlan plan) {
  final contactOf = {...triage.heldContacts, ...plan.qsoForRecord};
  return contactOf.length - contactOf.values.toSet().length;
}

/// Remembers the "keep a copy" box for the next import. After the operator
/// confirmed, so it never throws: an import is worth more than the box, and
/// a throw here would abandon it, with the Logs view's dialog left on screen
/// and nothing to close it.
Future<void> rememberImportKeepsCopy(HaLoServices services, bool keep) async {
  if (keep == services.settings.importKeepsCopy) return;
  try {
    await services.settings.setImportKeepsCopy(keep);
  } catch (e, stack) {
    ErrorReportingService.report(e, stack, context: 'adifImport:keepCopy');
  }
}

/// Records the file and its rows, each naming the contact it became, with
/// [imported] in the file's counts. For an import the operator went through
/// with — confirmed, or closed with nothing to write. [unwritten] are
/// contacts a write that failed partway never reached. [keepCopy] keeps the
/// bytes of the file and of its rows ([ImportsRepository.recordFile]).
/// [onProgress] counts the rows written.
///
/// A record left naming nothing is imported again next time, and its merge
/// finds the same contact — which is how a record whose references a failed
/// hook could not read gets them: a record in a batch where any hook failed
/// ([AdifImportPlan.recordsShort]) is not named.
///
/// Never throws: the contacts are committed by now, and a failure here must
/// not read as a failed import. It says what it costs instead: the next
/// import of the file reads its rows again.
Future<void> recordAdifOutcome(
  HaLoServices services,
  ImportTriage triage,
  AdifImportPlan plan, {
  required int imported,
  required bool keepCopy,
  Set<String> unwritten = const {},
  void Function(int done, int total)? onProgress,
}) async {
  final draft = triage.draft;
  if (draft == null) return;
  try {
    await services.imports.recordFile(
      draft,
      keepBytes: keepCopy,
      onProgress: onProgress,
      // A fold made without the stacking types may have kept one reference
      // of two; named, its rows are skipped and the next import, which could
      // stack them, never reads them again.
      qsoFor: plan.mayDropReferences
          ? const {}
          : {
              for (final MapEntry(key: number, value: qso) in plan.qsoForRecord.entries)
                if (!plan.recordsShort.contains(number) && !unwritten.contains(qso)) ?triage.recordByNumber[number]: qso,
            },
      counts: {'imported': imported},
    );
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
