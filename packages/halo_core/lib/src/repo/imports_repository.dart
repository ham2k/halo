// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Import files and their rows: the only writer to `import_files` and
// `import_records` (docs/design/imports.md). The
// contract every repository keeps is stated in repo_support.dart.

import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../frame_yield.dart';
import '../imports/import_rows.dart';
import '../uuid.dart';
import 'repo_support.dart';

/// Records written per batch: small enough that progress moves on a slow
/// device, large enough that a whole-log file is not thousands of round trips
/// to a browser's database worker. A prime, so the saved count does not read
/// as round numbers.
const _recordBatchSize = 487;

class ImportsRepository {
  ImportsRepository(this.db);

  final HaLoDatabase db;

  /// What the records already holding any of [uuids] say, by uuid: the
  /// contact each became, or why it was refused. Never their bytes — a
  /// re-import asks this of every row it carries. [onChunk] counts uuids
  /// looked up.
  Future<Map<String, ({String? qso, String? refused})>> records(Iterable<String> uuids, {void Function(int done, int total)? onChunk}) async {
    final list = uuids.toSet().toList();
    final found = <String, ({String? qso, String? refused})>{};
    final r = db.importRecords;
    for (var start = 0; start < list.length; start += inClauseChunkSize) {
      final chunk = list.sublist(start, math.min(start + inClauseChunkSize, list.length));
      final query = db.selectOnly(r)
        ..addColumns([r.uuid, r.qso, r.refused])
        ..where(r.uuid.isIn(chunk) & r.deleted.equals(false));
      for (final row in await query.get()) {
        found[row.read(r.uuid)!] = (qso: row.read(r.qso), refused: row.read(r.refused));
      }
      onChunk?.call(start + chunk.length, list.length);
    }
    return found;
  }

  /// The contact each of [keys] names, by logger key — from the live record
  /// carrying that key and a contact that was written last (imports.md §3):
  /// a key's earlier versions can name a contact its later ones left.
  /// [onChunk] counts keys looked up.
  Future<Map<String, String>> qsosByLoggerKey(Iterable<String> keys, {void Function(int done, int total)? onChunk}) async {
    final list = keys.toSet().toList();
    final found = <String, String>{};
    for (var start = 0; start < list.length; start += inClauseChunkSize) {
      final chunk = list.sublist(start, math.min(start + inClauseChunkSize, list.length));
      // Two columns, never the row: each record carries its bytes.
      final r = db.importRecords;
      final query = db.selectOnly(r)
        ..addColumns([r.loggerKey, r.qso])
        ..where(r.loggerKey.isIn(chunk) & r.qso.isNotNull() & r.deleted.equals(false))
        ..orderBy([OrderingTerm.asc(r.updatedAtMillis), OrderingTerm.asc(r.rowId)]);
      for (final row in await query.get()) {
        found[row.read(r.loggerKey)!] = row.read(r.qso)!;
      }
      onChunk?.call(start + chunk.length, list.length);
    }
    return found;
  }

  /// Writes one import of a file, once the operator has gone through with
  /// it: its row, a record for each of [ImportFileDraft.rows], and the
  /// contact each row became. Returns the new file's uuid.
  ///
  /// [keepBytes] keeps the bytes of each new record and of the file around
  /// them, never those of a row an earlier import holds (imports.md §4).
  /// Without it the records still carry their hash, logger key and contact,
  /// which is all a re-import needs to skip them (imports.md §1).
  ///
  /// [qsoFor] and the draft's own are by record uuid. A held record — one
  /// this file shares with an earlier import — keeps everything but its
  /// contact, which [qsoFor] replaces: a row whose contact this device no
  /// longer holds became another. [counts] are added to the draft's.
  /// [onProgress] counts the draft's rows written.
  ///
  /// Each batch of rows commits on its own, with frames between them: one
  /// transaction around a whole export-all would hold every other reader and
  /// writer of the database for the length of the save. A save that stops
  /// partway leaves rows unwritten, and those are new again next time. The
  /// file's own row goes in last, with the final batch: written first, one
  /// save that stopped would leave a file whose header, rows and trailer
  /// claim to rebuild it with rows missing (imports.md §4).
  Future<String> recordFile(
    ImportFileDraft draft, {
    required bool keepBytes,
    Map<String, String> qsoFor = const {},
    Map<String, int> counts = const {},
    void Function(int done, int total)? onProgress,
  }) async {
    final uuid = uuidGenerator.v4();
    final stamp = realNowMillis();
    final named = {...draft.qsoFor, ...qsoFor};
    final rows = draft.rows;
    final pace = FrameYield();
    for (var start = 0; start < rows.length; start += _recordBatchSize) {
      final end = math.min(start + _recordBatchSize, rows.length);
      await db.batch((batch) {
        for (final row in rows.sublist(start, end)) {
          batch.insert(
            db.importRecords,
            ImportRecordsCompanion.insert(
              uuid: row.uuid,
              sha256: row.sha256,
              raw: Value(keepBytes ? row.raw : null),
              file: uuid,
              position: row.record.number,
              loggerKey: Value(row.loggerKey),
              qso: Value(named[row.uuid]),
              refused: Value(draft.refusedFor[row.uuid]),
              updatedAtMillis: Value(stamp),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      });
      onProgress?.call(end, rows.length);
      if (pace.due) await pace.pause();
    }
    final inserted = {for (final row in rows) row.uuid};
    await db.batch((batch) {
      for (final MapEntry(key: record, value: qso) in named.entries) {
        if (inserted.contains(record)) continue;
        batch.update(
          db.importRecords,
          ImportRecordsCompanion(qso: Value(qso), synced: const Value(false), updatedAtMillis: Value(stamp)),
          where: (r) => r.uuid.equals(record),
        );
      }
      batch.insert(
        db.importFiles,
        ImportFilesCompanion.insert(
          uuid: uuid,
          filename: draft.filename,
          format: draft.format,
          sha256: draft.fileSha256,
          byteSize: draft.byteSize,
          headerRaw: Value(keepBytes ? draft.headerRaw : null),
          trailerRaw: Value(keepBytes ? draft.trailerRaw : null),
          headers: Value(jsonEncode(draft.headers)),
          device: Value(draft.device),
          importedAtMillis: nowMillis(),
          counts: Value(jsonEncode({...draft.counts, ...counts})),
          updatedAtMillis: Value(stamp),
        ),
      );
    });
    return uuid;
  }
}

/// One read of a file, sorted against earlier imports but not yet written:
/// nothing is, until the operator goes through with the import
/// ([ImportsRepository.recordFile]).
class ImportFileDraft {
  final String filename;
  final String format;
  final int byteSize;

  /// The file's bytes before its first row and after its last.
  final Uint8List headerRaw;
  final Uint8List trailerRaw;
  final String fileSha256;
  final Map<String, String> headers;
  final String? device;

  /// How the file's rows were sorted.
  final Map<String, int> counts;

  /// The rows no earlier import holds, each to become a record.
  final List<ImportRow> rows;

  /// By record uuid: rows already known to name a contact, before the plan
  /// names any.
  final Map<String, String> qsoFor;

  /// By record uuid: why a row is not a contact.
  final Map<String, String> refusedFor;

  const ImportFileDraft({
    required this.filename,
    required this.format,
    required this.byteSize,
    required this.headerRaw,
    required this.trailerRaw,
    required this.fileSha256,
    required this.headers,
    required this.device,
    required this.counts,
    required this.rows,
    this.qsoFor = const {},
    this.refusedFor = const {},
  });
}
