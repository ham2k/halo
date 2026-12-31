// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The groups whose devices trust each other (peer-network.md §5.2): an
// account's devices, its guests, and groups of devices with no account. See
// `PeerGuests`' doc in database.dart for what a row is.

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../repo/record_makers.dart' show stampPast;

/// What an account-less group's id starts with; an account's group is under
/// its account tag, which never does.
const peerGroupPrefix = 'group:';

bool isAccountlessGroup(String groupId) => groupId.startsWith(peerGroupPrefix);

abstract final class PeerGuestStatus {
  static const active = 'active';
  static const removed = 'removed';
  static const left = 'left';

  /// Which of two writes with one stamp stands: a removal sticks, and a
  /// device leaving outranks a re-approval made in the same millisecond.
  static int rank(String status) => switch (status) {
    removed => 2,
    left => 1,
    _ => 0,
  };
}

class PeerGroupStore {
  final HaLoDatabase db;
  final String localDeviceId;

  PeerGroupStore(this.db, {required this.localDeviceId});

  Future<List<PeerGuestRow>> all() => (db.select(db.peerGuests)..orderBy([(g) => OrderingTerm(expression: g.name)])).get();

  Stream<List<PeerGuestRow>> watchAll() => (db.select(db.peerGuests)..orderBy([(g) => OrderingTerm(expression: g.name)])).watch();

  /// The groups [deviceId] is in by this device's list: its account's, and
  /// each it is an active guest of. An [accountTag] that names an account-less
  /// group is no account: a hello says its own, and would put any device that
  /// knows the id in the group.
  static Set<String> groupsOf(Iterable<PeerGuestRow> rows, String deviceId, String? accountTag) => {
    if (accountTag != null && accountTag.isNotEmpty && !isAccountlessGroup(accountTag)) accountTag,
    for (final row in rows)
      if (row.deviceId == deviceId && row.status == PeerGuestStatus.active) row.groupId,
  };

  /// Whether this device, signed in to [localAccount], and [peerId], signed
  /// in to [peerAccount], are in a group together.
  Future<bool> inGroupWith(String peerId, {String? peerAccount, String? localAccount}) async {
    final rows = await all();
    return groupsOf(rows, localDeviceId, localAccount).intersection(groupsOf(rows, peerId, peerAccount)).isNotEmpty;
  }

  /// The group this device approves guests into, or null when it may not:
  /// its account's; with no account, the group it is in, or a new one when
  /// it is in none. A guest of an account's group approves nobody into it,
  /// which would pass the account's radios to a device it never saw.
  Future<String?> approvingGroup(String? localAccount) async {
    if (localAccount != null && localAccount.isNotEmpty) return localAccount;
    final mine = groupsOf(await all(), localDeviceId, null);
    if (mine.isEmpty) return '$peerGroupPrefix${const Uuid().v4()}';
    final own = mine.where(isAccountlessGroup);
    return own.isEmpty ? null : own.first;
  }

  /// Whether this device may approve a guest into [groupId] now: its
  /// account's, an account-less one it is in (signed in since or not), or,
  /// with no account and in no group, a new account-less one it offered. Not
  /// one this device left or was removed from: an offer made before that
  /// would otherwise list it again, with a stamp that beats the removal on
  /// every device.
  Future<bool> mayApprove(String groupId, String? localAccount) async {
    final signedIn = localAccount != null && localAccount.isNotEmpty;
    if (signedIn && groupId == localAccount) return true;
    if (!isAccountlessGroup(groupId)) return false;
    final rows = await all();
    final mine = groupsOf(rows, localDeviceId, null);
    if (signedIn || mine.isNotEmpty) return mine.contains(groupId);
    return !rows.any((r) => r.groupId == groupId);
  }

  /// [approve], when [mayApprove] says this device may, judged in the same
  /// transaction as the write: two approvals at once, by a device in no
  /// group, would otherwise each mint a group and leave it in both. False
  /// when it may not.
  Future<bool> approveIfAllowed(String groupId, {required String deviceId, required String name, required String localName, String? localAccount}) =>
      db.transaction(() async {
        if (!await mayApprove(groupId, localAccount)) return false;
        await approve(groupId, deviceId: deviceId, name: name, localName: localName);
        return true;
      });

  /// Lists [deviceId] as an active guest of [groupId], approved by this
  /// device. A new account-less group lists this device too.
  ///
  /// Each write is stamped past the row it replaces (as every write here
  /// is), so a removal stamped by a device whose clock runs ahead is still
  /// overridden by the approval that follows it, and the reverse.
  Future<void> approve(String groupId, {required String deviceId, required String name, required String localName}) async {
    await db.transaction(() async {
      final rows = await all();
      PeerGuestRow entry(String id, String entryName) {
        final stored = rows.where((r) => r.groupId == groupId && r.deviceId == id).firstOrNull;
        return PeerGuestRow(
          groupId: groupId,
          deviceId: id,
          name: entryName,
          nameStamp: stampPast(stored?.nameStamp),
          status: PeerGuestStatus.active,
          approvedBy: localDeviceId,
          approvedByName: localName,
          approvedAtMillis: realNowMillis(),
          statusStamp: stampPast(stored?.statusStamp),
        );
      }

      final listed = rows.any((r) => r.groupId == groupId && r.deviceId == localDeviceId && r.status == PeerGuestStatus.active);
      if (isAccountlessGroup(groupId) && !listed) await _put(entry(localDeviceId, localName));
      await _put(entry(deviceId, name));
    });
  }

  /// Marks [deviceId] removed from [groupId], or, for this device, left.
  Future<void> remove(String groupId, String deviceId) async {
    final row = await (db.select(db.peerGuests)..where((g) => g.groupId.equals(groupId) & g.deviceId.equals(deviceId))).getSingleOrNull();
    if (row == null) return;
    final status = deviceId == localDeviceId ? PeerGuestStatus.left : PeerGuestStatus.removed;
    await _put(row.copyWith(status: status, statusStamp: stampPast(row.statusStamp)));
  }

  /// A listed device said [name] in its hello: the lists it is on follow.
  Future<void> rename(String deviceId, String name) async {
    final rows = await (db.select(db.peerGuests)..where((g) => g.deviceId.equals(deviceId) & g.name.equals(name).not())).get();
    for (final row in rows) {
      await _put(row.copyWith(name: name, nameStamp: stampPast(row.nameStamp)));
    }
  }

  /// What to send [peerId]: the whole list of each group it is in, by its
  /// account or as an active guest; and of a group it is listed in but out
  /// of, only its own row, so it learns it is out without being told who
  /// joined after it.
  Future<List<PeerGuestRow>> listFor(String peerId, String? peerAccount) async {
    final rows = await all();
    final within = groupsOf(rows, peerId, peerAccount);
    return [
      for (final row in rows)
        if (within.contains(row.groupId) || row.deviceId == peerId) row,
    ];
  }

  /// What a list [senderId] (signed in to [senderAccount]) sent says beyond
  /// what this device's own lists do. It is the sender's word alone, so it
  /// puts nobody in a group: it is what this device's operator may say yes
  /// to.
  ///
  /// - `admits`: the groups the sender says it is in, that this device is in
  ///   and may approve it into itself.
  /// - `offers`: those it says both are in, that this device is not in.
  /// - `fellowGuest`: it is a guest, as this device is, of an account's
  ///   group, and has no account of its own: neither may approve the other.
  Future<({Set<String> admits, Set<String> offers, bool fellowGuest})> claims(
    List<PeerGuestRow> incoming, {
    required String senderId,
    String? senderAccount,
    String? localAccount,
  }) async {
    final local = await all();
    final mine = groupsOf(local, localDeviceId, localAccount);
    final said = groupsOf(incoming, senderId, senderAccount).difference(mine.intersection(groupsOf(local, senderId, senderAccount)));
    final admits = <String>{};
    for (final groupId in said.intersection(mine)) {
      if (await mayApprove(groupId, localAccount)) admits.add(groupId);
    }
    bool names(String groupId) {
      final row = incoming.where((r) => r.groupId == groupId && r.deviceId == localDeviceId).firstOrNull;
      if (row == null) return false;
      // Merged, so a list older than this device's leaving offers nothing.
      final held = local.where((r) => r.groupId == groupId && r.deviceId == localDeviceId).firstOrNull;
      return (_mergeRow(held, row) ?? held)?.status == PeerGuestStatus.active;
    }

    return (
      admits: admits,
      offers: said.difference(mine).where(names).toSet(),
      fellowGuest: senderAccount == null && said.intersection(mine).difference(admits).isNotEmpty,
    );
  }

  /// Merges a list [senderId] (signed in to [senderAccount]) sent, a field
  /// at a time, last write wins. Taken only for a group both devices are in
  /// by what this device already holds, never by what the list says of
  /// either: anyone who can open a link can send one, and a device removed
  /// while away still lists itself. A sender out of the group may still
  /// write its own `left`. In a group taken so, the list makes neither
  /// device active: this one joins only when its operator asked to, and the
  /// sender is not vouched for by its own word. An approval made by a device
  /// this one holds out of the group since before it is dropped: the
  /// approver had not yet heard it was removed. True when anything changed.
  ///
  /// [joining] names the groups this device's operator agreed to join on the
  /// sender's word ([claims]), whose lists are taken as the sender has them.
  ///
  /// Beyond that, who approved a guest is not checked: a stock app that may
  /// not approve offers no place, and a modified app is out of scope
  /// (shared-operations.md §8).
  Future<bool> merge(List<PeerGuestRow> incoming, {required String senderId, String? senderAccount, String? localAccount, Set<String> joining = const {}}) {
    return db.transaction(() async {
      final local = await all();
      final byKey = {for (final row in local) (row.groupId, row.deviceId): row};
      final shared = groupsOf(local, localDeviceId, localAccount).intersection(groupsOf(local, senderId, senderAccount));
      var changed = false;
      String? joined;
      for (final groupId in {for (final row in incoming) row.groupId}) {
        final rows = incoming.where((r) => r.groupId == groupId).toList();
        bool lists(String id) => local.any((r) => r.groupId == groupId && r.deviceId == id);
        final joins = joining.contains(groupId);
        if (!joins && groupId != localAccount && !lists(localDeviceId) && !lists(senderId)) continue;
        final senderIn = joins || shared.contains(groupId);
        for (final row in rows) {
          if (!senderIn && !(row.deviceId == senderId && row.status == PeerGuestStatus.left)) continue;
          final approver = byKey[(groupId, row.approvedBy)];
          if (row.status == PeerGuestStatus.active && approver != null && approver.status != PeerGuestStatus.active && approver.statusStamp < row.statusStamp) {
            continue;
          }
          final before = byKey[(row.groupId, row.deviceId)];
          if (!joins &&
              (row.deviceId == localDeviceId || row.deviceId == senderId) &&
              row.status == PeerGuestStatus.active &&
              before?.status != PeerGuestStatus.active) {
            continue;
          }
          final merged = _mergeRow(before, row);
          if (merged == null) continue;
          await _put(merged);
          byKey[(row.groupId, row.deviceId)] = merged;
          changed = true;
          if (merged.deviceId == localDeviceId && merged.status == PeerGuestStatus.active && before?.status != PeerGuestStatus.active) {
            joined = merged.groupId;
          }
        }
      }
      if (changed && (localAccount == null || localAccount.isEmpty)) await _keepOneGroup(byKey.values, joined: joined);
      return changed;
    });
  }

  /// A device with no account is in at most one group: [joined], the one
  /// this merge just put it in, leaving the rest. Not the newest stamp: two
  /// groups' rows are stamped on two approvers' clocks, and a slow one would
  /// leave the group just joined. With no [joined], the newest stands.
  Future<void> _keepOneGroup(Iterable<PeerGuestRow> rows, {String? joined}) async {
    final mine = rows.where((r) => r.deviceId == localDeviceId && r.status == PeerGuestStatus.active).toList()
      ..sort((a, b) => b.statusStamp.compareTo(a.statusStamp));
    if (mine.length < 2) return;
    final keep = joined ?? mine.first.groupId;
    for (final row in mine) {
      if (row.groupId == keep) continue;
      await _put(row.copyWith(status: PeerGuestStatus.left, statusStamp: stampPast(row.statusStamp)));
    }
  }

  /// [current] with what of [incoming] is newer, or null when nothing is.
  static PeerGuestRow? _mergeRow(PeerGuestRow? current, PeerGuestRow incoming) {
    if (current == null) return incoming;
    var merged = current;
    if (incoming.nameStamp > current.nameStamp || (incoming.nameStamp == current.nameStamp && incoming.name.compareTo(current.name) > 0)) {
      merged = merged.copyWith(name: incoming.name, nameStamp: incoming.nameStamp);
    }
    final newer =
        incoming.statusStamp > current.statusStamp ||
        (incoming.statusStamp == current.statusStamp && PeerGuestStatus.rank(incoming.status) > PeerGuestStatus.rank(current.status));
    if (newer) {
      merged = merged.copyWith(
        status: incoming.status,
        approvedBy: incoming.approvedBy,
        approvedByName: incoming.approvedByName,
        approvedAtMillis: incoming.approvedAtMillis,
        statusStamp: incoming.statusStamp,
      );
    }
    return merged == current ? null : merged;
  }

  Future<void> _put(PeerGuestRow row) => db.into(db.peerGuests).insertOnConflictUpdate(row);
}
