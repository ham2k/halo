// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Removing Test Operations for real: one this device purges, and ones
// another device purged that the operator confirms removing here.

part of 'halo_services.dart';

mixin _TestOperationPurges {
  HaLoDatabase get db;
  OperationsRepository get operations;
  QsosRepository get qsos;
  ImportsRepository get imports;

  /// Deletes a Test Operation for real, QSOs included — see
  /// `OperationsRepository.purge`. Never call for a non-test operation:
  /// `operation_dialogs.dart`'s delete confirmation and PURGETESTS are the
  /// only two callers, and both check `Operation.isTestOperation` first.
  Future<void> purgeOperation(String uuid) async {
    // One transaction: a crash or throw between the two writes must never
    // leave the operation tombstoned while its QSOs are still live, or vice
    // versa — the orphan would then survive every future purge round, since
    // nothing revisits an operation once it isn't dirty.
    await db.transaction(() async {
      await operations.purge(uuid);
      await qsos.purgeForOperation(uuid);
      await imports.deleteForOperation(uuid);
    });
  }

  /// The operator confirmed the "these were removed elsewhere" prompt
  /// ([watchReceivedTestOperationPurges] below) for [uuids] — hard-deletes them and
  /// their QSOs. Unlike [purgeOperation], these were never purged on this
  /// device; `operations.eligibleReceivedPurges` is what actually decides
  /// which of [uuids] still qualify (re-checked against the database, not
  /// trusted from whatever was on screen when the operator tapped confirm).
  ///
  /// Isolated per operation, like `_runPurgeTests` (command_actions.dart)'s own loop, but ALSO
  /// atomic per operation (`db.transaction`): the operator confirmed
  /// removing potentially several at once, and one throwing must not
  /// silently strand the rest — nor, within a single operation, delete its
  /// QSOs and then fail before the operation row goes too (or the reverse).
  /// A transaction is what makes "delete QSOs, then the operation row"
  /// order actually safe instead of just less likely to go wrong: without
  /// it, a failure between the two steps still leaves exactly the stranded
  /// state this exists to prevent.
  ///
  /// Returns both `eligible` (how many of [uuids] were still real
  /// candidates — the rest were dropped legitimately, e.g. the
  /// callsign-edit escape hatch fired between listing and confirming) and
  /// `removed` (how many of those actually succeeded). A caller comparing
  /// `removed` against `uuids.length` instead of `eligible` would read a
  /// clean run full of legitimate drops as a batch of failures.
  Future<({int eligible, int removed})> confirmReceivedTestOperationPurges(Iterable<String> uuids) async {
    final eligibleUuids = await operations.eligibleReceivedPurges(uuids);
    var removedCount = 0;
    for (final uuid in eligibleUuids) {
      try {
        await db.transaction(() async {
          await qsos.hardDeleteAllForOperation(uuid);
          await operations.hardDeleteOperation(uuid);
          await imports.deleteForOperation(uuid);
        });
        removedCount++;
      } catch (e, st) {
        ErrorReportingService.report(e, st, context: 'confirmReceivedTestOperationPurges:$uuid');
      }
    }
    return (eligible: eligibleUuids.length, removed: removedCount);
  }
}
