// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Sorting a file's rows before any of them reaches the extension hooks or the
// contact matcher: the rows a logger's id already places, and whether the
// file was imported before (docs/design/imports.md §3, §7).

import 'dart:typed_data';

import '../adif/adif_to_qson.dart';
import '../db/database.dart';
import '../models/qso_merge.dart';
import '../models/models.dart';
import '../repo/imports_repository.dart';
import '../repo/operations_repository.dart';
import '../repo/qso_history_queries.dart' show QsoStanding;
import '../repo/qsos_repository.dart';
import 'logger_ids.dart';
import 'sha256_hex.dart';

/// What [triageImport] found.
class ImportTriage {
  /// What to write once the operator goes through with the import
  /// ([ImportsRepository.recordFile]). Null for an import that records
  /// nothing ([ImportTriage.untracked]).
  final ImportFileDraft? draft;

  /// The latest earlier import of this very file, byte for byte. The import
  /// goes ahead all the same, every row matched and merged again: that brings
  /// in what one whose hooks failed could not, and takes back any edit made
  /// since (imports.md §3).
  final ImportFileRow? earlier;

  /// Rows to import: every row with a callsign, less [deletedContacts],
  /// in time order. Hand to the hooks and `planAdifImport`.
  final List<AdifRecord> toPlan;

  /// Rows the file refused this time (no callsign), for the plan's
  /// `unusable`.
  final List<AdifRecord> unusable;

  /// Changed rows, by [AdifRecord.number]: a logger key names the contact
  /// an earlier version of the row became, and the row merges into it.
  final Map<int, String> pinned;

  /// The live contacts [pinned] names, for the plan's `existing`.
  final List<Qso> pinnedQsos;

  /// Rows whose logger key names a contact the operator has since deleted,
  /// by [AdifRecord.number], with that contact's uuid. Not imported again: a
  /// re-import does not undo a deletion. Rows with no key that match a
  /// deleted contact are the plan's to count.
  final Map<int, String> deletedContacts;

  int get deleted => deletedContacts.length;

  const ImportTriage({
    required this.draft,
    required this.toPlan,
    required this.unusable,
    required this.pinned,
    required this.pinnedQsos,
    required this.deletedContacts,
    this.earlier,
  });

  /// Every row of [log] new, and nothing to record.
  ImportTriage.untracked(AdifLog log)
    : draft = null,
      earlier = null,
      toPlan = log.qsos,
      unusable = log.errors,
      pinned = const {},
      pinnedQsos = const [],
      deletedContacts = const {};

  /// The same rows, recording nothing: no file row, and no contact naming
  /// one.
  ImportTriage recordingNothing() =>
      ImportTriage(draft: null, earlier: earlier, toPlan: toPlan, unusable: unusable, pinned: pinned, pinnedQsos: pinnedQsos, deletedContacts: deletedContacts);
}

/// Sorts [log]'s rows (parsed from [bytes]). Writes nothing:
/// [ImportTriage.draft] is what to write once the operator goes through with
/// the import, and a cancelled import leaves no trace.
///
/// - A row whose logger key a contact holds as an external id
///   (`QsosRepository.contactsByExternalKey`) merges into that contact
///   ([ImportTriage.pinned]), or is skipped as deleted if the operator
///   deleted it or the operation holding it. A key naming a contact this
///   device does not hold (a log replaced by another account's, a purged
///   Test Operation) is ignored.
/// - Every other row is the plan's.
///
/// [ImportTriage.earlier] is the latest import of the same bytes.
/// Reports to [onProgress] in rows.
Future<ImportTriage> triageImport({
  required ImportsRepository imports,
  required QsosRepository qsos,
  required OperationsRepository operations,
  required Uint8List bytes,
  required AdifLog log,
  required String filename,
  String? device,
  void Function(int done, int total)? onProgress,
}) async {
  // Two passes, looking up the rows' logger keys among the contacts'
  // external ids and loading the contacts those name, each half the step's
  // count, so its bar moves through both.
  final rows = [...log.qsos, ...log.errors]..sort((a, b) => a.number.compareTo(b.number));
  var pass = 0;
  void compared(int done, int total) {
    final share = total > 0 ? done / total : 1.0;
    onProgress?.call(((pass + share) * rows.length / 2).floor(), rows.length);
  }

  final fileSha256 = await sha256Hex(bytes);
  final earlier = await imports.latestOf(fileSha256);
  final keyOf = {for (final record in log.qsos) record.number: ?adifLoggerKey(record.fields)};
  final keyed = await qsos.contactsByExternalKey(keyOf.values, onChunk: compared);
  pass++;
  final contacts = <String, QsoStanding>{for (final qso in await qsos.standingsOf(keyed.values, onChunk: compared)) qso.uuid: qso};
  final parents = {for (final qso in contacts.values) qso.operationUuid}..remove('');
  final holders = {for (final operation in await operations.byUuids(parents.toList())) operation.uuid: operation};
  onProgress?.call(rows.length, rows.length);

  // A contact in a deleted operation is as hidden as a deleted one: a
  // pinned merge would land where no one sees it.
  _Held stateOf(String uuid) {
    final contact = contacts[uuid];
    final holder = holders[contact?.operationUuid];
    if (contact == null || contact.purged || holder?.purged == true) return _Held.gone;
    if (contact.deleted || holder?.deleted == true) return _Held.deleted;
    return _Held.live;
  }

  final toPlan = <AdifRecord>[];
  final pinned = <int, String>{};
  final deleted = <int, String>{};
  for (final record in log.qsos) {
    final target = keyed[keyOf[record.number]];
    // An undated row goes on to the plan, which refuses it as undated: pinned,
    // it would count as changing a contact it never touches, and skipped as
    // deleted, it would be reported for the wrong reason.
    switch (target == null || qsoStartMillis(record.qso) == null ? null : stateOf(target)) {
      case _Held.deleted:
        deleted[record.number] = target!;
        continue;
      case _Held.live:
        pinned[record.number] = target!;
      case _Held.gone || null:
        break;
    }
    toPlan.add(record);
  }
  // In time order, as `parseAdifLogBytes` hands contacts over: two records of
  // one contact fold with the later taking precedence.
  toPlan.sort((a, b) {
    final at = qsoStartMillis(a.qso) ?? 0;
    final bt = qsoStartMillis(b.qso) ?? 0;
    return at != bt ? at.compareTo(bt) : a.number.compareTo(b.number);
  });

  return ImportTriage(
    draft: ImportFileDraft(
      filename: filename,
      format: 'adif',
      byteSize: bytes.length,
      fileSha256: fileSha256,
      headers: log.headers,
      device: device,
      counts: {'rows': rows.length, 'deleted': deleted.length, 'changed': pinned.length},
      bytes: bytes,
    ),
    earlier: earlier,
    toPlan: toPlan,
    unusable: log.errors,
    pinned: pinned,
    pinnedQsos: await qsos.byUuids(pinned.values),
    deletedContacts: deleted,
  );
}

/// What became of the contact a logger key names.
enum _Held { live, deleted, gone }
