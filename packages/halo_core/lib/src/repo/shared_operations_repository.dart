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

import '../app_clock.dart';
import '../db/database.dart';
import 'member_rows.dart';
import 'qsos_repository.dart';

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

  /// Every member row this device holds, of every operation, as it changes.
  Stream<List<({String operation, Map<String, dynamic> row})>> watchAllMembers() => db
      .select(db.sharedMembers)
      .watch()
      .map((rows) => [for (final held in rows) (operation: held.operation, row: jsonDecode(held.data) as Map<String, dynamic>)]);

  /// Every shared operation this device holds a role in.
  Future<List<SharedOperationRow>> all() => db.select(db.sharedOperations).get();

  /// The shared operations this device carries, open or not
  /// (peer-network.md §5): those it owns, and those whose own row is active,
  /// while their sharing stands.
  Future<Set<String>> carried() async => {
    for (final row in await all())
      if (row.state == 'shared' && (row.role == 'owner' || (row.status == 'active' && !row.removed))) row.uuid,
  };

  /// The operations of others this device is out of, by its own row or by
  /// the end of the sharing, and that hold contacts LoFi never had: it
  /// hands those to a device still in (peer-network.md §5). With the
  /// contacts, by the operation's uuid.
  Future<Map<String, Set<String>>> handingOff() async {
    final carried = await this.carried();
    return {
      for (final row in await all())
        if (row.role == 'member' && !carried.contains(row.uuid))
          if (await QsosRepository(db).neverHeldInOperation(row.uuid) case final contacts when contacts.isNotEmpty) row.uuid: contacts.toSet(),
    };
  }

  /// Every member row of operation [operationUuid], as the wire carries it.
  Future<List<Map<String, dynamic>>> members(String operationUuid) async {
    final rows = await (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid))).get();
    return [for (final row in rows) jsonDecode(row.data) as Map<String, dynamic>];
  }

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

  /// Member row [deviceTag] of operation [operationUuid], as the wire
  /// carries it, or null.
  Future<Map<String, dynamic>?> member(String operationUuid, String deviceTag) async {
    final held = await (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid) & m.deviceTag.equals(deviceTag))).getSingleOrNull();
    return held == null ? null : jsonDecode(held.data) as Map<String, dynamic>;
  }

  /// Merges member [rows] of operation [operationUuid] that came from a peer
  /// (§4.3, §6.6), each field judged by the writer it carries. What changes
  /// is kept to carry up to LoFi, from whichever device holding it syncs
  /// first. Returns whether any row changed.
  Future<bool> mergeMembers(String operationUuid, List<Map<String, dynamic>> rows) => db.transaction(() async {
    final ownerTag = await ownerTagOf(operationUuid);
    var any = false;
    for (final incoming in rows) {
      final deviceTag = incoming['deviceTag'];
      if (deviceTag is! String || deviceTag.isEmpty) continue;
      final held = await _heldMember(operationUuid, deviceTag);
      final stored = held == null ? null : jsonDecode(held.data) as Map<String, dynamic>;
      final offer = offerMemberRow(stored, incoming, ownerTag: ownerTag, nowMillis: realNowMillis());
      if (!offer.changed) {
        // Only what is shown moved: kept, but as clean as it was, since LoFi
        // keeps those itself and a row dirtied by them would go up forever.
        if (offer.shown && held != null) await putMember(operationUuid, offer.row, synced: held.synced);
        continue;
      }
      await putMember(operationUuid, offer.row, synced: false);
      any = true;
      // This device's own row is also what it is to the operation, which the
      // write gate and peer admission read: a removal heard in the room
      // takes effect here with no internet (§6.6). A removal counts alone: a
      // device that has not heard its own row yet holds none, and a removed
      // row takes no request after it, so the row may come with no status.
      final status = offer.row['status'];
      if (deviceTag == db.recordMaker?.call()?.deviceTag && (status is String || offer.row['removed'] == true)) {
        await (db.update(db.sharedOperations)..where((s) => s.uuid.equals(operationUuid) & s.role.equals('member'))).write(
          SharedOperationsCompanion(
            level: status is String ? Value(memberLevelOf(offer.row)) : const Value.absent(),
            status: status is String ? Value(status) : const Value.absent(),
            removed: Value(offer.row['removed'] == true),
          ),
        );
      }
    }
    return any;
  });

  /// This device's decision on member row [deviceTag] of operation
  /// [operationUuid]: [fields] among `status`, `level` and `removed`, as
  /// [writer] (`dev`, `level`, `acct`), judged as any other device's change
  /// is. Kept to carry up. Returns the fields refused, with their reasons.
  ///
  /// Real time, not the app clock: the stamps persist and reach LoFi. Never
  /// at or before the stamp a field already holds, which LoFi's clock wrote
  /// on a row taken from it: on a device whose clock runs behind, the
  /// decision would otherwise be no change at all, and nothing would say so.
  Future<Map<String, String>> decideMember(String operationUuid, String deviceTag, Map<String, Object?> fields, {required Map<String, String> writer}) =>
      db.transaction(() async {
        final stored = await member(operationUuid, deviceTag) ?? {'deviceTag': deviceTag};
        final stamps = stored['at'] is Map ? stored['at'] as Map : const <String, dynamic>{};
        var at = realNowMillis();
        for (final field in fields.keys) {
          final held = stamps[field];
          if (held is int && held >= at) at = held + 1;
        }
        final change = memberChange(stored, fields, writer: {...writer, 'saw': memberLevelOf(stored) ?? 'watch'}, atMillis: at);
        final offer = offerMemberRow(stored, change, ownerTag: await ownerTagOf(operationUuid), nowMillis: at);
        if (offer.changed) await putMember(operationUuid, offer.row, synced: false);
        return offer.refused;
      });

  /// The account tag operation [operationUuid] is shared from: what its row
  /// records, or failing that its record's `sharing.ownerTag`, or, on a
  /// device recovering it or on the owner's own device, this device's
  /// account. Peer admission and the
  /// member rows read it alike, or a device admitted as the owner's would
  /// have every decision it sends refused as `not_owner`.
  Future<String?> ownerTagOf(String operationUuid) async {
    final row = await get(operationUuid);
    if (row?.ownerTag case final tag? when tag.isNotEmpty) return tag;
    final record = await (db.select(db.operations)..where((o) => o.uuid.equals(operationUuid))).getSingleOrNull();
    if (record != null) {
      try {
        final data = jsonDecode(record.data);
        final sharing = data is Map ? data['sharing'] : null;
        final tag = sharing is Map ? sharing['ownerTag'] : null;
        if (tag is String && tag.isNotEmpty) return tag;
      } on FormatException {
        // An unreadable record names no owner.
      }
    }
    final account = db.recordMaker?.call()?.accountTag;
    if (await recovering(operationUuid, account)) return account;
    return row?.role == 'owner' ? db.recordMaker?.call()?.accountTag : null;
  }

  /// Whether this device's operator said to recover operation
  /// [operationUuid], one of account [accountTag]'s, from the room (§6.6).
  Future<bool> recovering(String operationUuid, String? accountTag) async =>
      accountTag != null &&
      await (db.select(db.sharedRecoveries)..where((r) => r.operation.equals(operationUuid) & r.ownerTag.equals(accountTag))).getSingleOrNull() != null;

  /// The operator's word to recover operation [operationUuid], one of
  /// account [accountTag]'s, from any peer that holds it (§6.6). Kept: the
  /// question is asked once per operation.
  Future<void> confirmRecovery(String operationUuid, String accountTag) => db
      .into(db.sharedRecoveries)
      .insertOnConflictUpdate(SharedRecoveriesCompanion.insert(operation: operationUuid, ownerTag: accountTag, confirmedAtMillis: realNowMillis()));

  /// Whether this device holds a change to member row [deviceTag] that LoFi
  /// has not taken yet.
  Future<bool> memberDirty(String operationUuid, String deviceTag) async => (await _heldMember(operationUuid, deviceTag))?.synced == false;

  Future<SharedMemberRow?> _heldMember(String operationUuid, String deviceTag) =>
      (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid) & m.deviceTag.equals(deviceTag))).getSingleOrNull();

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

/// What a `shared_operations` entry (§4.4) says this device is to its
/// operation, as a member, or null when it names no operation. The level,
/// status and removal are the device's own member row's; `copy` is
/// `eligible`, or `taken` once LoFi names the copy. LoFi's answer is the
/// membership's confirmation, so it clears [SharedOperationRow.unknownToLofiSinceMillis];
/// a peer's answer is not, and [unknownToLofiSinceMillis] says since when
/// LoFi has not listed it (§6.3).
SharedOperationsCompanion? membershipFromEntry(Map<String, dynamic> entry, {String learnedFrom = 'lofi', int? unknownToLofiSinceMillis}) {
  final operation = entry['operation'];
  if (operation is! Map) return null;
  final uuid = operation['uuid'];
  if (uuid is! String || uuid.isEmpty) return null;
  final sharing = operation['sharing'] is Map ? operation['sharing'] as Map : const <String, dynamic>{};
  final member = entry['member'] is Map ? entry['member'] as Map : const <String, dynamic>{};
  final copy = entry['copy'];
  return SharedOperationsCompanion.insert(
    uuid: uuid,
    role: 'member',
    level: Value(_textOf(member['level'])),
    status: Value(_textOf(member['status'])),
    removed: Value(member['removed'] == true),
    state: _textOf(sharing['state']) ?? 'shared',
    ownerTag: Value(_textOf(sharing['ownerTag'])),
    ownerCall: Value(_textOf(sharing['ownerCall'])),
    learnedFrom: learnedFrom,
    unknownToLofiSinceMillis: Value(unknownToLofiSinceMillis),
    copy: Value(copy == 'eligible' ? 'eligible' : (copy is Map ? 'taken' : null)),
  );
}

String? _textOf(Object? value) => value is String ? value : null;
