// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Purging contacts: the tombstones a purge writes, and the hard deletes that
// follow once sync has carried them.

part of 'qsos_repository.dart';

extension QsosPurges on QsosRepository {
  /// Live test contacts that belong to no operation.
  ///
  /// Purging works per operation everywhere else — `purgeTestOperations` walks
  /// operations, and the received-purge prompt is keyed on operation uuids —
  /// so a contact with no operation is reachable by none of it. The travelled
  /// clock can author exactly these (a test call is the only thing identifying
  /// one), which is what makes the omission a leak rather than a corner.
  ///
  /// Filtered in Dart, not SQL: [isTestCall] matches `/`-separated SEGMENTS,
  /// which no LIKE pattern expresses, and the set being scanned is contacts
  /// with no operation at all — every loose contact on the account, since sync
  /// carries them between devices, but still not the size of the log.
  Future<List<Qso>> testQsosWithoutOperation() async {
    final rows = await (db.select(db.qsos)..where((q) => q.operation.equals('') & q.purged.equals(false))).get();
    return (await qsosFromRows(rows)).where((qso) => isTestCall(qso.ourCall)).toList();
  }

  /// Tombstones [uuids] as purged, the same two-step [purgeForOperation]
  /// applies: the row stays until sync has carried the tombstone, and
  /// [hardDeletePurgedOrphans] removes it after that.
  ///
  /// Only ever called with contacts that have no operation, and only for TEST
  /// data — see `testQsosWithoutOperation`. A contact with no operation is
  /// ordinary data that happens to belong to nothing, and purging one is the
  /// operator's explicit act, never a consequence of having no operation.
  ///
  /// Removal is not prompt, and does not have to be: the row is `deleted` as
  /// well as `purged` from the moment this returns, so nothing shows it. The
  /// hard delete waits for a sync round that runs the gated sweep — in
  /// practice the first round of a later session — and on a device with sync
  /// switched off it never comes at all, since `synced` never becomes true.
  /// That is the same deal [purgeForOperation] and `hardDeletePurged` have
  /// always made for operations.
  Future<int> purgeQsos(Iterable<String> uuids) async {
    final ids = uuids.toList();
    if (ids.isEmpty) return 0;
    var purged = 0;
    final touched = <String>[];
    await db.transaction(() async {
      for (final uuid in ids) {
        final row = await (db.select(db.qsos)..where((q) => q.uuid.equals(uuid))).getSingleOrNull();
        if (row == null) continue;
        // Re-checked inside the transaction, not trusted from the caller's
        // list: that list is built before a confirmation dialog the operator
        // may sit on indefinitely, and sync rounds run while travelling now,
        // so an inbound edit can give a row an operation — or a real call —
        // in between. A purge is unrecoverable and invisible once done.
        final stored = qsoFromRow(row);
        if (stored.operationUuid.isNotEmpty || !isTestCall(stored.ourCall)) continue;
        final stamped = _restamped(stored, await makerStampFor(db, ''), createdBy: createdByOf(stored.data), after: row.updatedAtMillis);
        await (db.update(db.qsos)..where((q) => q.uuid.equals(uuid))).write(
          QsosCompanion(
            deleted: const Value(true),
            purged: const Value(true),
            synced: const Value(false),
            data: Value(encodeQsoData(stamped.data, 'qsos:purge')),
            updatedAtMillis: Value(stamped.updatedAtMillis),
          ),
        );
        purged++;
        touched.add(uuid);
      }
      if (touched.isNotEmpty) _touch([''], touched);
    });
    if (purged > 0) onChange?.call();
    return purged;
  }

  /// Soft-deletes with `purged: true` every QSO of [operationUuid],
  /// regardless of its current `deleted` state — the QSO-side half of
  /// `OperationsRepository.purge`. Unlike a normal operation delete (which
  /// deliberately leaves QSOs alone, see [historyForCall]'s doc), a purge is
  /// unrecoverable by design, so touching every QSO row directly is safe:
  /// there's no "undelete" state left to lose track of.
  Future<void> purgeForOperation(String operationUuid) async {
    await _refuseWholeLog(operationUuid);
    await db.transaction(() async {
      final rows = await (db.select(db.qsos)..where((q) => q.operation.equals(operationUuid))).get();
      final by = await makerStampFor(db, operationUuid);
      for (final row in rows) {
        // The mirrored column must match `stamped.data`'s own
        // `updatedAtMillis`, not a separately-captured timestamp — a
        // divergence here is exactly what makes `markSynced`'s stamp
        // comparison fail forever and the row re-push in a loop.
        final stored = qsoFromRow(row);
        final stamped = _restamped(stored, by, createdBy: createdByOf(stored.data), after: row.updatedAtMillis);
        await (db.update(db.qsos)..where((q) => q.uuid.equals(stamped.uuid))).write(
          QsosCompanion(
            deleted: const Value(true),
            purged: const Value(true),
            synced: const Value(false),
            data: Value(encodeQsoData(stamped.data, 'qsos:purge')),
            updatedAtMillis: Value(stamped.updatedAtMillis),
          ),
        );
      }
      if (rows.isNotEmpty) _touch([operationUuid], [for (final row in rows) row.uuid]);
    });
    onChange?.call();
  }

  /// See `OperationsRepository.hardDeletePurged` — the QSO-side half, run
  /// after a purged operation's row has already been hard-deleted so an
  /// orphaned QSO never outlives its operation.
  Future<void> hardDeletePurgedForOperation(String operationUuid) => db.transaction(() async {
    final removed = await (db.delete(db.qsos)..where((q) => q.operation.equals(operationUuid) & q.purged.equals(true) & q.synced.equals(true))).go();
    if (removed > 0) _touchAllTombstones();
  });

  /// Removes every QSO of [operationUuid], no flags checked — for a
  /// confirmed RECEIVED purge (`OperationsRepository.confirmReceivedPurges`),
  /// where [hardDeletePurgedForOperation]'s `purged && synced` predicate
  /// isn't reliable: operations and QSOs arrive in separate sync batches, so
  /// an operator can confirm as soon as the operation record lands, before
  /// this operation's QSOs' own purge tombstones have. A QSO left behind by
  /// that predicate would have no operation row to belong to any more, yet
  /// would keep surfacing in call history and dupe checks forever. Once the
  /// operator has agreed the whole operation goes, every QSO under it goes
  /// too — there is no partial-purge state left to preserve.
  Future<void> hardDeleteAllForOperation(String operationUuid) => db.transaction(() async {
    final removed = await (db.delete(db.qsos)..where((q) => q.operation.equals(operationUuid))).go();
    if (removed > 0) _touchAll();
  });

  /// Removes every purged QSO whose operation no longer exists on this
  /// device — QSOs whose own purge tombstone arrived after the operation
  /// they belong to was already gone (removed here through the
  /// received-purge confirmation, or hard-deleted by
  /// `OperationsRepository.hardDeletePurged` after this device's own purge
  /// synced). Nothing else can ever reach them: every other purge sweep is
  /// keyed by an operation uuid that has to still be there to be found, so
  /// without this they are unreclaimable — invisible (a purged QSO always
  /// carries `deleted: true`, which every read filters on) yet growing the
  /// database for the life of the install, with no operation left to name
  /// them in any future sweep.
  ///
  /// Safe precisely because a QSO is only ever purged as part of its whole
  /// operation ([purgeForOperation] is the only writer of `purged`): an
  /// orphaned purged QSO always belongs to an operation someone confirmed
  /// removing. Still gated on `synced`, so a local purge that hasn't
  /// reached the server yet keeps its tombstone to push.
  /// "Orphan" here means PURGED and already pushed — never merely
  /// operation-less. All three conditions are load-bearing, and the name
  /// invites dropping the first one: a contact with no operation, or one
  /// whose operation was deleted, is ordinary data and must survive this
  /// however long it sits there. Only an explicit purge marks a contact for
  /// removal, and `synced` is what proves the other devices have been told.
  Future<int> hardDeletePurgedOrphans() => db.transaction(() async {
    final liveOperations = db.selectOnly(db.operations)..addColumns([db.operations.uuid]);
    final removed = await (db.delete(db.qsos)..where((q) => q.purged.equals(true) & q.synced.equals(true) & q.operation.isNotInQuery(liveOperations))).go();
    if (removed > 0) _touchAllTombstones();
    return removed;
  });
}
