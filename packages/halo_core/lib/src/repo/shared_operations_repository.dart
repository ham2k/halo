// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Shared operations: the only writer to `shared_operations` and
// `shared_members` (docs/design/shared-operations.md §6.1). What this device
// is to each shared operation it holds, and the member rows it holds for
// them. The operations and their contacts themselves stay in the ordinary
// tables.

import 'dart:convert';

import 'package:drift/drift.dart';

import '../db/database.dart';

class SharedOperationsRepository {
  SharedOperationsRepository(this.db);

  final HaLoDatabase db;

  /// Every shared operation this device holds a role in, for the operation
  /// list's Shared group (§7.4).
  Stream<List<SharedOperationRow>> watchShared() => db.select(db.sharedOperations).watch();

  /// Fires after any write to the table, from this device or from sync: a
  /// reader of one row [get]s it again. Table updates rather than a query
  /// stream, whose close outlives its last listener on a timer.
  Stream<void> get changes => db.tableUpdates(TableUpdateQuery.onTable(db.sharedOperations)).map((_) {});

  Future<SharedOperationRow?> get(String uuid) => (db.select(db.sharedOperations)..where((s) => s.uuid.equals(uuid))).getSingleOrNull();

  /// Records what this device is to operation [row.uuid]. The columns [row]
  /// carries replace what was held; the ones it leaves absent keep theirs.
  Future<void> put(SharedOperationsCompanion row) => db.into(db.sharedOperations).insertOnConflictUpdate(row);

  /// Changes the columns [changes] carries on the row operation [uuid] has.
  Future<void> patch(String uuid, SharedOperationsCompanion changes) => (db.update(db.sharedOperations)..where((s) => s.uuid.equals(uuid))).write(changes);

  /// Forgets operation [uuid] and its member rows: the local half of a purge
  /// (§6.7), which removes nothing anywhere else.
  Future<void> remove(String uuid) => db.transaction(() async {
    await (db.delete(db.sharedMembers)..where((m) => m.operation.equals(uuid))).go();
    await (db.delete(db.sharedOperations)..where((s) => s.uuid.equals(uuid))).go();
  });

  /// The member rows of operation [operationUuid], as the wire carries them.
  Stream<List<Map<String, dynamic>>> watchMembers(String operationUuid) => (db.select(
    db.sharedMembers,
  )..where((m) => m.operation.equals(operationUuid))).watch().map((rows) => [for (final row in rows) jsonDecode(row.data) as Map<String, dynamic>]);

  /// Every shared operation this device holds a role in.
  Future<List<SharedOperationRow>> all() => db.select(db.sharedOperations).get();

  /// The member rows of operation [operationUuid] that LoFi does not hold
  /// yet, as the wire carries them.
  Future<List<Map<String, dynamic>>> unsyncedMembers(String operationUuid) async {
    final rows = await (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid) & m.synced.equals(false))).get();
    return [for (final row in rows) jsonDecode(row.data) as Map<String, dynamic>];
  }

  /// Takes member rows of operation [operationUuid] as LoFi answered with
  /// them, which it holds. A row changed here since [sent] went out keeps the
  /// change, still to be carried up: LoFi's copy predates it.
  Future<void> takeMembers(String operationUuid, List<Map<String, dynamic>> rows, {List<Map<String, dynamic>> sent = const []}) => db.transaction(() async {
    final sentStamps = {for (final row in sent) row['deviceTag']: _latestStamp(row)};
    for (final row in rows) {
      final deviceTag = row['deviceTag'];
      if (deviceTag is! String || deviceTag.isEmpty) continue;
      final held = await (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid) & m.deviceTag.equals(deviceTag))).getSingleOrNull();
      if (held != null && !held.synced && (!sentStamps.containsKey(deviceTag) || held.updatedAtMillis != sentStamps[deviceTag])) continue;
      await putMember(operationUuid, row, synced: true);
    }
  });

  /// Stores member [row] of operation [operationUuid] as given. [synced]
  /// says LoFi already holds it, as for a row LoFi itself answered with.
  Future<void> putMember(String operationUuid, Map<String, dynamic> row, {required bool synced}) {
    final deviceTag = row['deviceTag'];
    if (deviceTag is! String || deviceTag.isEmpty) throw ArgumentError.value(row, 'row', 'names no deviceTag');
    return db
        .into(db.sharedMembers)
        .insertOnConflictUpdate(
          SharedMembersCompanion.insert(
            operation: operationUuid,
            deviceTag: deviceTag,
            data: Value(jsonEncode(row)),
            synced: Value(synced),
            updatedAtMillis: Value(_latestStamp(row)),
          ),
        );
  }
}

/// The latest of member [row]'s per-field `at` stamps, or null when it
/// carries none.
int? _latestStamp(Map<String, dynamic> row) {
  final at = row['at'];
  if (at is! Map) return null;
  int? latest;
  for (final value in at.values) {
    if (value is int && (latest == null || value > latest)) latest = value;
  }
  return latest;
}
