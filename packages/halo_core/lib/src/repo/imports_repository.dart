// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The files imports read: the only writer to `import_files`
// (docs/design/imports.md). The contract every repository keeps is stated in
// repo_support.dart.

import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../models/qson_values.dart' show asQsonBool;
import '../uuid.dart';
import 'repo_support.dart' show inClauseChunkSize, outsideTransaction;

class ImportsRepository {
  ImportsRepository(this.db, {void Function()? onChange}) : onChange = outsideTransaction(onChange);

  final HaLoDatabase db;

  /// Fired after a write that leaves a file to push, like the other
  /// repositories' — what nudges sync.
  final void Function()? onChange;

  /// The latest import of a file whose bytes hash to [sha256], or null when
  /// none was imported before (imports.md §3).
  Future<ImportFileRow?> latestOf(String sha256) {
    final f = db.importFiles;
    return (db.select(f)
          ..where((r) => r.sha256.equals(sha256) & r.deleted.equals(false))
          ..orderBy([(r) => OrderingTerm.desc(r.importedAtMillis)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Forgets every file imported, when the log is replaced with another
  /// account's: the contacts they brought in are gone, and a file one of
  /// them came from would read as already imported. Its copies waiting here
  /// go too: they are the other account's.
  Future<void> clearAll() => db.transaction(() async {
    await db.delete(db.importFiles).go();
    await db.delete(db.pendingImportCopies).go();
  });

  /// Writes one import of a file, once the operator has gone through with
  /// it and its contacts are written: those name [ImportFileDraft.uuid] in
  /// their history, so the row goes in under it. [counts] are added to the
  /// draft's. [operation]: the one it was imported into, if any.
  Future<void> recordFile(ImportFileDraft draft, {Map<String, int> counts = const {}, String? operation}) async {
    await db
        .into(db.importFiles)
        .insert(
          ImportFilesCompanion.insert(
            uuid: draft.uuid,
            filename: draft.filename,
            format: draft.format,
            sha256: draft.fileSha256,
            byteSize: draft.byteSize,
            headers: Value(jsonEncode(draft.headers)),
            device: Value(draft.device),
            importedAtMillis: nowMillis(),
            counts: Value(jsonEncode({...draft.counts, ...counts})),
            updatedAtMillis: Value(realNowMillis()),
            operation: Value(operation),
          ),
        );
    onChange?.call();
  }

  /// Deletes the files imported into [operation], when it is purged: an
  /// operation can be made a Test Operation after its import, and its
  /// files would otherwise outlive it on every device, reading as already
  /// imported. A deletion, not a purge, so it reaches the account's other
  /// devices.
  Future<void> deleteForOperation(String operation) async {
    final f = db.importFiles;
    final written = await (db.update(f)..where((r) => r.operation.equals(operation) & r.deleted.equals(false))).write(
      ImportFilesCompanion.custom(
        deleted: const Constant(true),
        synced: const Constant(false),
        updatedAtMillis: _stampOver(f.updatedAtMillis, realNowMillis()),
      ),
    );
    if (written > 0) onChange?.call();
  }

  // --- Copies (imports.md §2) ---

  /// Keeps [gzip], the file whose bytes hash to [sha256], until the sync
  /// service holds it. One already kept for the hash stays.
  Future<void> keepCopy(String sha256, Uint8List gzip) async {
    await db
        .into(db.pendingImportCopies)
        .insert(
          PendingImportCopiesCompanion.insert(sha256: sha256, gzip: gzip, createdAtMillis: realNowMillis()),
          mode: InsertMode.insertOrIgnore,
        );
  }

  /// The hashes of the copies waiting for the sync service, oldest first.
  Future<List<String>> pendingCopies() async {
    final p = db.pendingImportCopies;
    final query = db.selectOnly(p)
      ..addColumns([p.sha256])
      ..orderBy([OrderingTerm(expression: p.createdAtMillis)]);
    return [for (final row in await query.get()) row.read(p.sha256)!];
  }

  /// Whether a copy of [sha256] is kept here.
  Future<bool> keepsCopy(String sha256) async {
    final p = db.pendingImportCopies;
    final query = db.selectOnly(p)
      ..addColumns([p.sha256])
      ..where(p.sha256.equals(sha256));
    return await query.getSingleOrNull() != null;
  }

  /// The copy of [sha256] kept here, gzipped, or null.
  Future<Uint8List?> pendingCopy(String sha256) async =>
      (await (db.select(db.pendingImportCopies)..where((p) => p.sha256.equals(sha256))).getSingleOrNull())?.gzip;

  /// Drops the copy of [sha256] kept here: the sync service holds it, or
  /// never will.
  Future<void> dropCopy(String sha256) => (db.delete(db.pendingImportCopies)..where((p) => p.sha256.equals(sha256))).go();

  /// Drops every copy kept here: the sync service takes none from this
  /// device.
  Future<void> dropAllCopies() => db.delete(db.pendingImportCopies).go();

  /// Drops the copies no live file row names any longer: deleted here or by
  /// another device, every one of them. Kept, such a copy would never go up,
  /// with no row to go up through, and never be read back.
  Future<void> dropOrphanCopies() async {
    final f = db.importFiles;
    final live = db.selectOnly(f)
      ..addColumns([f.sha256])
      ..where(f.deleted.equals(false));
    await (db.delete(db.pendingImportCopies)..where((p) => p.sha256.isNotInQuery(live))).go();
  }

  /// A live file row of [sha256] the sync service holds, its copy reached
  /// through it; null until one has synced.
  Future<ImportFileRow?> syncedFileOf(String sha256) {
    final f = db.importFiles;
    return (db.select(f)
          ..where((r) => r.sha256.equals(sha256) & r.deleted.equals(false) & r.synced.equals(true))
          ..orderBy([(r) => OrderingTerm.desc(r.importedAtMillis)])
          ..limit(1))
        .getSingleOrNull();
  }

  // --- Sync (imports.md §5) ---

  /// Up to [limit] files waiting to be pushed, oldest revision first.
  Future<List<ImportFileRow>> unsyncedBatch(int limit, {Set<String> excluding = const {}}) {
    final query = db.select(db.importFiles)
      ..where((f) => excluding.isEmpty ? f.synced.equals(false) : f.synced.equals(false) & f.uuid.isNotIn(excluding))
      ..orderBy([(f) => OrderingTerm(expression: f.updatedAtMillis)])
      ..limit(limit);
    return query.get();
  }

  Future<bool> hasUnsynced() async =>
      await (db.selectOnly(db.importFiles)
            ..addColumns([db.importFiles.uuid])
            ..where(db.importFiles.synced.equals(false))
            ..limit(1))
          .getSingleOrNull() !=
      null;

  /// Marks [sent] synced, each only if it is still the revision that went
  /// out: one rewritten while the push was on the network stays dirty.
  /// [stillCurrent] as in `QsosRepository.markSynced`, which is why the batch
  /// runs inside a transaction: the check has to hold the write lock.
  Future<void> markSynced(Iterable<ImportFileRow> sent, {bool Function()? stillCurrent}) async {
    final list = sent.toList();
    if (list.isEmpty) return;
    await db.transaction(() async {
      if (stillCurrent?.call() == false) return;
      await db.batch((batch) {
        for (final row in list) {
          final stamp = row.updatedAtMillis;
          batch.update(
            db.importFiles,
            const ImportFilesCompanion(synced: Value(true)),
            where: (f) => f.uuid.equals(row.uuid) & (stamp == null ? f.updatedAtMillis.isNull() : f.updatedAtMillis.equals(stamp)),
          );
        }
      });
    });
  }

  /// Takes the files sync brought: one this device lacks, and a newer
  /// revision of one it holds, the later `updatedAtMillis` winning. An
  /// entry with no usable uuid, stamp or required field is passed over;
  /// returns how many were.
  Future<int> mergeFromSync(Iterable<Object?> incoming) async {
    var skipped = 0;
    final newest = <String, Map<String, dynamic>>{};
    for (final entry in incoming) {
      final record = entry is Map ? entry.cast<String, dynamic>() : null;
      final uuid = record?['uuid'];
      if (record == null || uuid is! String || uuid.isEmpty || record['updatedAtMillis'] is! num) {
        skipped++;
        continue;
      }
      final held = newest[uuid];
      if (held == null || _stampOf(record) > _stampOf(held)) newest[uuid] = record;
    }
    if (newest.isEmpty) return skipped;
    await db.transaction(() async {
      final held = await _heldStamps(newest.keys);
      await db.batch((batch) {
        for (final MapEntry(key: uuid, value: record) in newest.entries) {
          final stamp = _stampOf(record);
          if (held.containsKey(uuid)) {
            if (stamp <= (held[uuid] ?? -1)) continue;
            batch.update(db.importFiles, _fileUpdate(record, stamp), where: (f) => f.uuid.equals(uuid));
          } else if (_fileInsert(uuid, record, stamp) case final row?) {
            batch.insert(db.importFiles, row, mode: InsertMode.insertOrIgnore);
          } else {
            skipped++;
          }
        }
      });
    });
    return skipped;
  }

  /// Marks every file to push again: for a log combined into an account, or
  /// sync started over with the same one. The rows this device never sent
  /// exist only here.
  Future<void> resetSyncedStatus() => db.update(db.importFiles).write(const ImportFilesCompanion(synced: Value(false)));

  /// The revision each of [uuids] this device holds is at.
  Future<Map<String, int?>> _heldStamps(Iterable<String> uuids) async {
    final list = uuids.toList();
    final f = db.importFiles;
    final found = <String, int?>{};
    for (var start = 0; start < list.length; start += inClauseChunkSize) {
      final chunk = list.sublist(start, math.min(start + inClauseChunkSize, list.length));
      final query = db.selectOnly(f)
        ..addColumns([f.uuid, f.updatedAtMillis])
        ..where(f.uuid.isIn(chunk));
      for (final row in await query.get()) {
        found[row.read(f.uuid)!] = row.read(f.updatedAtMillis);
      }
    }
    return found;
  }

  static int _stampOf(Map<String, dynamic> record) => (record['updatedAtMillis'] as num).toInt();

  /// A revision stamp for a row held at [held]: [now], or past [held] when a
  /// faster clock wrote it. Not past it, the write loses to the held
  /// revision on every device and on the server, and never leaves this one.
  static Expression<int> _stampOver(Expression<int> held, int now) => FunctionCallExpression<int>('MAX', [
    Variable<int>(now),
    coalesce([held, const Constant(-1)]) + const Constant(1),
  ]);

  static ImportFilesCompanion? _fileInsert(String uuid, Map<String, dynamic> record, int stamp) {
    final (filename, format, sha256, byteSize, importedAt) = (
      record['filename'],
      record['format'],
      record['sha256'],
      record['byteSize'],
      record['importedAtMillis'],
    );
    if (filename is! String || format is! String || sha256 is! String || byteSize is! num || importedAt is! num) return null;
    return ImportFilesCompanion.insert(
      uuid: uuid,
      filename: filename,
      format: format,
      sha256: sha256,
      byteSize: byteSize.toInt(),
      headers: Value(_encodeObject(record['headers'])),
      device: Value(record['device'] is String ? record['device'] as String : null),
      importedAtMillis: importedAt.toInt(),
      counts: Value(_encodeObject(record['counts'])),
      deleted: Value(asQsonBool(record['deleted'])),
      synced: const Value(true),
      updatedAtMillis: Value(stamp),
      operation: Value(record['operation'] is String ? record['operation'] as String : null),
    );
  }

  /// A file's later revisions change only what the operator sees of it, and
  /// whether it is deleted: what was read stays what was read.
  static ImportFilesCompanion _fileUpdate(Map<String, dynamic> record, int stamp) => ImportFilesCompanion(
    filename: record['filename'] is String ? Value(record['filename'] as String) : const Value.absent(),
    counts: record['counts'] is Map ? Value(_encodeObject(record['counts'])) : const Value.absent(),
    deleted: Value(asQsonBool(record['deleted'])),
    synced: const Value(true),
    updatedAtMillis: Value(stamp),
  );

  static String _encodeObject(Object? value) => jsonEncode(value is Map ? value : const {});
}

/// [row] as sync sends it: headers and counts as objects, not the text
/// they are kept as.
Map<String, dynamic> importFileRecord(ImportFileRow row) => {
  'uuid': row.uuid,
  'filename': row.filename,
  'format': row.format,
  'sha256': row.sha256,
  'byteSize': row.byteSize,
  'headers': _decodeObject(row.headers),
  'device': row.device,
  'importedAtMillis': row.importedAtMillis,
  'counts': _decodeObject(row.counts),
  if (row.deleted) 'deleted': true,
  'updatedAtMillis': row.updatedAtMillis,
  'operation': row.operation,
};

Map<String, dynamic> _decodeObject(String json) {
  try {
    final value = jsonDecode(json);
    return value is Map<String, dynamic> ? value : const {};
  } on FormatException {
    return const {};
  }
}

/// One read of a file, not yet written: nothing is, until the operator goes
/// through with the import ([ImportsRepository.recordFile]).
class ImportFileDraft {
  /// The file row's uuid, random, given before any write: the contacts the
  /// import adds or changes name it in their history.
  final String uuid;
  final String filename;
  final String format;
  final int byteSize;
  final String fileSha256;
  final Map<String, String> headers;
  final String? device;

  /// How the file's rows were sorted.
  final Map<String, int> counts;

  /// The file as read, for the copy its account keeps (imports.md §2); never
  /// on the row.
  final Uint8List? bytes;

  ImportFileDraft({
    String? uuid,
    required this.filename,
    required this.format,
    required this.byteSize,
    required this.fileSha256,
    required this.headers,
    required this.device,
    required this.counts,
    this.bytes,
  }) : uuid = uuid ?? uuidGenerator.v4();
}
