// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keeping what an ADIF file said (docs/design/imports.md), for both ADIF
// imports: the operation's and the Logs view's.

import 'dart:ui' show Rect;

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart';
import 'adif_import_plan.dart';
import 'error_reporting_service.dart';
import 'import_copies.dart';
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

/// The ref types the extensions declare as stacking, for both imports' plans
/// (`multiRefTypes`). Without them a merge keeps one reference of each type:
/// a second park the file brings to a contact holding one is lost, and so is
/// one of two rows' parks when they fold into one contact.
///
/// From **loggingControls**, the per-QSO set. `operationControls` declares the
/// ACTIVATION type, and this governs the references that stay on a contact —
/// reading the operation set yields only activation types, which
/// `hoistOperationRefs` has already lifted off before any merge sees them. The
/// set would be empty exactly where it matters.
///
/// The Logs view, which imports into no one operation, passes an empty map.
/// An activity that declares its type only inside an operation activating it
/// is then absent; `mergeQsos` still stacks a type the contact already holds
/// several of.
Future<({Set<String> types, bool unknown})> stackingRefTypes(HaLoServices services, Map<String, dynamic> operationData) async {
  final result = await services.extensions.loggingControls(operationData);
  // A fan-out that failed yields the same empty-ish set as activities that
  // simply don't stack, and only one of them costs the operator a reference.
  // The caller has to be able to tell them apart.
  return (
    unknown: result.loadFailed,
    types: {
      for (final control in result.controls)
        // `refType` lives on the control's `input`, not at the top level —
        // reading it from the wrong place yields an empty set and merges that
        // quietly refuse to stack.
        if (control['allowsMultiple'] == true && (control['input'] as Map?)?['refType'] is String) (control['input'] as Map)['refType'] as String,
    },
  );
}

/// How many of the file's rows make a contact another of its rows already
/// makes: an export with a contact twice, two rows folded into one. Rows
/// skipped for naming or matching a deleted contact count too: two rows of
/// one deleted contact are still one contact. [deletedByService]: a pull's
/// rows whose service id names a deleted contact (`PullMatch.gone`).
int adifRepeatedRows(ImportTriage triage, AdifImportPlan plan, {Map<int, String> deletedByService = const {}}) {
  final contacts = {...plan.qsoForRecord, ...plan.deletedForRecord, ...triage.deletedContacts, ...deletedByService};
  return contacts.length - contacts.values.toSet().length;
}

/// The rows not imported because the operator deleted their contact, by its
/// logger id ([ImportTriage.deleted]), by matching ([AdifImportPlan.deletedCount]),
/// or, for a pull, by the service's id ([deletedByService], `PullMatch.gone`).
int adifDeletedRows(ImportTriage triage, AdifImportPlan plan, {Map<int, String> deletedByService = const {}}) =>
    triage.deleted + plan.deletedCount + deletedByService.length;

/// Saves the file [earlier] read, the way this platform saves an export: a
/// download in the browser, the share sheet on iOS, anchored at [origin]
/// (iPadOS shows none without one), a save dialog elsewhere, saying where it
/// went. Says so when there is no copy to save.
Future<void> downloadImportCopy(HaLoServices services, ImportFileRow earlier, {Rect? origin}) async {
  try {
    final copy = await importCopyOf(services.imports, services.importCopyRequests, earlier);
    final bytes = copy.bytes;
    if (bytes == null) {
      // No sync service answered: its call reports its own failures.
      services.statusBar.showNotice(
        key: 'adifImport:copy',
        text: copy.noneKept ? t.adifImport.noCopyKept(filename: earlier.filename) : t.adifImport.copyUnavailable(filename: earlier.filename),
        persist: false,
      );
      return;
    }
    final files = [
      {'filename': earlier.filename, 'content': bytes},
    ];
    if (kIsWeb) {
      await services.exports.downloadFiles(files);
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      await services.exports.shareFiles(files, sharePositionOrigin: origin);
    } else {
      // Null when the operator cancelled the dialog: nothing to say.
      final saved = await services.exports.saveToDisk(files);
      if (saved == null) return;
      services.statusBar.showNotice(
        key: 'adifImport:copy',
        // Android names the file it saved, not where: "to" a name would read
        // as a destination.
        text: saved.namesFiles ? t.adifImport.copySavedNamed(names: saved.location) : t.adifImport.copySaved(location: saved.location),
        persist: false,
      );
    }
  } catch (e, stack) {
    ErrorReportingService.report(
      e,
      stack,
      context: 'adifImport:copy',
      notice: ErrorNotice(
        services.statusBar,
        key: 'adifImport:copy',
        text: t.adifImport.copyUnavailable(filename: earlier.filename),
      ),
    );
  }
}

/// The contacts a row's logger key named that the import merges something
/// new into (imports.md §1), as planned: a write that fails partway counts
/// them all. A row the plan matched elsewhere (its contact another
/// station's) names none, and a contact left as it was (already logged, or
/// not this device's to change) changed nothing.
int adifChangedContacts(ImportTriage triage, AdifImportPlan plan) {
  final merged = {for (final qso in plan.merges) qso.uuid};
  return {
    for (final pin in triage.pinned.entries)
      if (plan.qsoForRecord[pin.key] == pin.value && merged.contains(pin.value)) pin.value,
  }.length;
}

/// Records the file, once its contacts are written: their history names it
/// ([ImportFileDraft.uuid]). For an import the operator went through with —
/// confirmed, or closed with nothing to write — with [imported] in the
/// file's counts. [operation]: the one it was imported into, whose purge
/// deletes it too. [keepCopy]: whether the account keeps a copy of the
/// file (imports.md §2); not for a pull, which a service writes anew each
/// time.
///
/// Never throws: the contacts are committed by now, and a failure here must
/// not read as a failed import. It says what it costs instead.
Future<void> recordAdifOutcome(
  HaLoServices services,
  ImportTriage triage,
  AdifImportPlan plan, {
  required int imported,
  Map<int, String> deletedByService = const {},
  String? operation,
  bool keepCopy = true,
}) async {
  final draft = triage.draft;
  if (draft == null) return;
  try {
    await services.imports.recordFile(
      draft,
      counts: {
        'imported': imported,
        'deleted': adifDeletedRows(triage, plan, deletedByService: deletedByService),
        'changed': adifChangedContacts(triage, plan),
      },
      operation: operation,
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
    return;
  }
  if (!keepCopy) return;
  try {
    await keepImportCopy(services.imports, draft);
  } catch (e, stack) {
    // The file is left with no copy, and nothing else says so.
    ErrorReportingService.report(e, stack, context: 'importCopies:keep');
  }
}
