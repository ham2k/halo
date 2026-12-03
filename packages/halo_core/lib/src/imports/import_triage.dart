// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Sorting a file's rows against what earlier imports already hold, before
// any of them reaches the extension hooks or the contact matcher
// (docs/design/imports.md §3, §7).

import 'dart:typed_data';

import '../adif/adif_to_qson.dart';
import '../models/qso_merge.dart';
import '../models/models.dart';
import '../repo/imports_repository.dart';
import '../repo/operations_repository.dart';
import '../repo/qso_history_queries.dart' show QsoStanding;
import '../repo/qsos_repository.dart';
import 'import_rows.dart';

/// What [triageImport] found.
class ImportTriage {
  /// What to write once the operator goes through with the import
  /// ([ImportsRepository.recordFile]). Null for an import that records
  /// nothing ([ImportTriage.untracked]).
  final ImportFileDraft? draft;

  /// Rows to import as today: contacts no earlier import holds, plus the
  /// changed rows in [pinned]. Hand to the hooks and `planAdifImport`.
  final List<AdifRecord> toPlan;

  /// Rows the file refused this time (no callsign), for the plan's
  /// `unusable`.
  final List<AdifRecord> unusable;

  /// Changed rows, by [AdifRecord.number]: a logger key names the contact
  /// an earlier version of the row became, and the row merges into it.
  final Map<int, String> pinned;

  /// The live contacts [pinned] names, for the plan's `existing`.
  final List<Qso> pinnedQsos;

  /// The record uuid of every row, by [AdifRecord.number].
  final Map<int, String> recordByNumber;

  /// The contact each row not imported again names, by [AdifRecord.number]:
  /// the [unchanged] and [deleted] rows. With the plan's, it is how many
  /// contacts the file's rows make, rows that repeat one another counted
  /// once.
  final Map<int, String> heldContacts;

  /// Rows an earlier import already brought in. Not imported again.
  final int unchanged;

  /// Rows whose contact the operator has since deleted. Not imported again:
  /// a re-import does not undo a deletion.
  final int deleted;

  /// Rows an earlier import refused. Not imported again.
  final int refusedBefore;

  const ImportTriage({
    required this.draft,
    required this.toPlan,
    required this.unusable,
    required this.pinned,
    required this.pinnedQsos,
    required this.recordByNumber,
    required this.heldContacts,
    required this.unchanged,
    required this.deleted,
    required this.refusedBefore,
  });

  /// Every row of [log] new, and nothing to record: an import that keeps no
  /// files reads none of them either.
  ImportTriage.untracked(AdifLog log)
    : draft = null,
      toPlan = log.qsos,
      unusable = log.errors,
      pinned = const {},
      pinnedQsos = const [],
      recordByNumber = const {},
      heldContacts = const {},
      unchanged = 0,
      deleted = 0,
      refusedBefore = 0;

  /// Rows this file did not need to import at all.
  int get skipped => unchanged + deleted + refusedBefore;
}

/// Sorts [log]'s rows (parsed from [bytes]) against what [imports] holds.
/// Writes nothing: [ImportTriage.draft] is what to write once the operator
/// goes through with the import, and a cancelled import leaves no trace.
///
/// - A row already held is skipped: counted [ImportTriage.unchanged], or
///   [ImportTriage.deleted] if the operator deleted its contact or the
///   operation holding it, or [ImportTriage.refusedBefore]. One held with
///   neither a contact nor a refusal was read by an import whose reference
///   hooks failed or whose write stopped short of it, and one naming a
///   contact this device does not hold (a log
///   replaced by another account's, a purged Test Operation — gone even
///   while its tombstones wait for sync) has nothing to skip in favour of:
///   both are new again.
/// - A new row whose logger key a contact holds as an external id
///   (`QsosRepository.contactsByExternalKey`) merges into that contact
///   ([ImportTriage.pinned]), or is skipped as deleted if the operator
///   deleted it. A key no contact on this device holds is ignored.
/// - Everything else is new.
///
/// Pauses for the UI's frames, and reports to [onProgress] in rows.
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
  // Comparing is five passes: naming the rows, looking them up among earlier
  // imports, loading the contacts those name, looking up the new rows'
  // logger keys among the contacts' external ids, and loading the contacts
  // those name. Each takes an equal
  // share of the step's count, so its bar moves through all of them — on a
  // re-import the contacts take longest, and a bar that stopped with the
  // naming would sit full while they load.
  const passes = 5;
  final rowCount = log.qsos.length + log.errors.length;
  var pass = 0;
  void compared(int done, int total) {
    final share = total > 0 ? done / total : 1.0;
    onProgress?.call(((pass + share) * rowCount / passes).floor(), rowCount);
  }

  final (:rows, :headerRaw, :trailerRaw, :fileSha256) = await importRowsOf(bytes, log, onProgress: compared);
  pass++;
  final held = await imports.records(rows.map((row) => row.uuid), onChunk: compared);
  pass++;

  final fresh = <ImportRow>[];
  final named = <ImportRow, String>{};
  var refusedBefore = 0;
  for (final row in rows) {
    final record = held[row.uuid];
    if (record == null || (record.qso == null && record.refused == null)) {
      fresh.add(row);
    } else if (record.refused != null) {
      refusedBefore++;
    } else {
      named[row] = record.qso!;
    }
  }

  final contacts = <String, QsoStanding>{};
  final holders = <String, Operation>{};
  Future<void> load(Iterable<String> uuids) async {
    final found = await qsos.standingsOf(uuids, onChunk: compared);
    contacts.addAll({for (final qso in found) qso.uuid: qso});
    final parents = {for (final qso in found) qso.operationUuid}..removeWhere((uuid) => uuid.isEmpty || holders.containsKey(uuid));
    holders.addAll({for (final operation in await operations.byUuids(parents.toList())) operation.uuid: operation});
  }

  // A contact in a deleted operation is as hidden as a deleted one: counted
  // live, its rows would read "already imported" while nothing shows, and a
  // pinned merge would land where no one sees it.
  _Held stateOf(String uuid) {
    final contact = contacts[uuid];
    final holder = holders[contact?.operationUuid];
    if (contact == null || contact.purged || holder?.purged == true) return _Held.gone;
    if (contact.deleted || holder?.deleted == true) return _Held.deleted;
    return _Held.live;
  }

  await load(named.values);
  pass++;
  var unchanged = 0;
  var deleted = 0;
  final heldContacts = <int, String>{};
  final deletedBytes = <String, String>{};
  for (final MapEntry(key: row, value: uuid) in named.entries) {
    switch (stateOf(uuid)) {
      case _Held.gone:
        fresh.add(row);
      case _Held.deleted:
        deleted++;
        heldContacts[row.record.number] = uuid;
        deletedBytes[row.sha256] = uuid;
      case _Held.live:
        unchanged++;
        heldContacts[row.record.number] = uuid;
    }
  }
  fresh.sort((a, b) => a.record.number.compareTo(b.record.number));

  final keyed = await qsos.contactsByExternalKey([
    for (final row in fresh)
      if (row.loggerKey != null) row.loggerKey!,
  ], onChunk: compared);
  pass++;
  await load(keyed.values);
  onProgress?.call(rowCount, rowCount);

  final toPlan = <AdifRecord>[];
  final unusable = <AdifRecord>[];
  final pinned = <int, String>{};
  final qsoFor = <String, String>{};
  final refusedFor = <String, String>{};
  for (final row in fresh) {
    final record = row.record;
    if (record.problems.contains(AdifRecordProblem.noCallsign)) {
      unusable.add(record);
      refusedFor[row.uuid] = AdifRecordProblem.noCallsign.name;
      continue;
    }
    // A further copy of a row whose contact the operator deleted is that
    // contact too: planned, it matches no live contact and brings the
    // deleted one back as new.
    final target = deletedBytes[row.sha256] ?? keyed[row.loggerKey];
    final targetState = target == null ? null : stateOf(target);
    if (targetState == _Held.deleted) {
      // Named with the file, so a later import skips this row as deleted.
      // A live target is named only by the plan: a row named before its
      // merge lands would be skipped without ever merging.
      qsoFor[row.uuid] = target!;
      heldContacts[record.number] = target;
      deleted++;
      continue;
    }
    if (qsoStartMillis(record.qso) == null) {
      // Refused by the plan too; recorded with the file so a later import
      // does not ask again.
      refusedFor[row.uuid] = AdifRecordProblem.noTimestamp.name;
    } else if (targetState == _Held.live) {
      pinned[record.number] = target!;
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
      headerRaw: headerRaw,
      trailerRaw: trailerRaw,
      fileSha256: fileSha256,
      headers: log.headers,
      device: device,
      counts: {'rows': rows.length, 'unchanged': unchanged, 'deleted': deleted, 'refusedBefore': refusedBefore, 'changed': pinned.length},
      rows: [
        for (final row in rows)
          if (!held.containsKey(row.uuid)) row,
      ],
      qsoFor: qsoFor,
      refusedFor: refusedFor,
    ),
    toPlan: toPlan,
    unusable: unusable,
    pinned: pinned,
    // Decoded only here: every other contact a row names is asked only
    // where it stands.
    pinnedQsos: await qsos.byUuids(pinned.values),
    recordByNumber: {for (final row in rows) row.record.number: row.uuid},
    heldContacts: heldContacts,
    unchanged: unchanged,
    deleted: deleted,
    refusedBefore: refusedBefore,
  );
}

/// What became of the contact a row names.
enum _Held { live, deleted, gone }
