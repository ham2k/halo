// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The files imports read: the only writer to `import_files`
// (docs/design/imports.md). The contract every repository keeps is stated in
// repo_support.dart.

import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../uuid.dart';

class ImportsRepository {
  ImportsRepository(this.db);

  final HaLoDatabase db;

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
  /// them came from would read as already imported.
  Future<void> clearAll() => db.delete(db.importFiles).go();

  /// Writes one import of a file, once the operator has gone through with
  /// it and its contacts are written: those name [ImportFileDraft.uuid] in
  /// their history, so the row goes in under it. [counts] are added to the
  /// draft's.
  Future<void> recordFile(ImportFileDraft draft, {Map<String, int> counts = const {}}) async {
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
          ),
        );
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

  ImportFileDraft({
    String? uuid,
    required this.filename,
    required this.format,
    required this.byteSize,
    required this.fileSha256,
    required this.headers,
    required this.device,
    required this.counts,
  }) : uuid = uuid ?? uuidGenerator.v4();
}
