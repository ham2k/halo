// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which operations a peer is admitted to, one operation at a time
// (docs/design/shared-operations.md §6.6). For a shared operation the member
// list decides, whether or not the two devices ever paired: membership is
// the confirmation for that operation, and only for it. For any other
// operation a confirmed pair decides, and only between devices of one
// account: an unshared operation never crosses accounts.

import 'dart:convert';

import 'package:drift/drift.dart';

import '../db/database.dart';
import '../repo/peer_intake.dart';
import '../repo/shared_operations_repository.dart';
import 'peer_protocol.dart';

/// What a session may do with one operation and one peer.
class PeerOperationAccess {
  const PeerOperationAccess({required this.serve, required this.intake, this.recovery = false, this.ended = false, this.handOff = false});

  static const none = PeerOperationAccess(serve: false, intake: null);

  /// This device's log of the operation goes to the peer.
  final bool serve;

  /// How the peer's records of the operation are taken, or null when none
  /// are.
  final PeerIntake? intake;

  /// The intake comes only from a recovery (§6.6), which takes from no peer
  /// but one that carries the operation ([PeerSession]).
  final bool recovery;

  /// This device is the owner's and the sharing ended: the intake is only of
  /// contacts it has never held (§6.6), and no member row crosses, since
  /// none changes after an end.
  final bool ended;

  /// This device is out of the operation: what it serves is only the
  /// contacts LoFi has never held (§6.7).
  final bool handOff;
}

class PeerAdmission {
  PeerAdmission(this.db);

  final HaLoDatabase db;

  /// [peer]'s access to operation [operationUuid], for a device signed in to
  /// account [localAccountTag]. [confirmed] says the two paired, which
  /// decides only for an operation that is not shared.
  ///
  /// For a shared operation X, a peer counts when its device tag names an
  /// active member row of X, or it is one of the owner's devices: on the
  /// owner's own devices one on the same account, on a member's one whose
  /// account is X's owner's. A member's other devices are strangers to X.
  /// What counts is served X and taken from; a peer with a row at any other
  /// status hands over only records this device has never held. A member's
  /// device whose own row is not active, or whose sharing ended, still
  /// serves what counts the contacts LoFi lacks (§6.7), and takes nothing.
  /// On the owner's devices an ended sharing makes X an unshared operation
  /// again, except that a peer with a row in it still hands over contacts
  /// this device has never held.
  ///
  /// On a device signed in to X's owner's account whose operator said to
  /// recover X, and that holds no row of X yet, any peer is taken from for
  /// records this device has never held (§6.6): that is how a replacement
  /// for a lost owner's device gets the log back from the room. It admits
  /// nobody by itself: the session carries X only from a peer that carries
  /// X. Once the device holds X, peers count for it by membership alone,
  /// or every stranger nearby would be let in without pairing.
  Future<PeerOperationAccess> access(PeerHello peer, String operationUuid, {required String? localAccountTag, required bool confirmed}) async {
    final shared = SharedOperationsRepository(db);
    final row = await shared.get(operationUuid);
    final owner = row?.role == 'owner';
    final recovery = row == null && await shared.recovering(operationUuid, localAccountTag)
        ? PeerOperationAccess(serve: false, intake: PeerIntake(changes: false, shared: true, ownerTag: localAccountTag), recovery: true)
        : PeerOperationAccess.none;
    if (row == null || (owner && row.state != 'shared')) {
      final unpaired = row != null && await _memberRow(operationUuid, peer.deviceTag) != null
          ? PeerOperationAccess(serve: false, intake: PeerIntake(changes: false, shared: true, ownerTag: row.ownerTag ?? localAccountTag), ended: true)
          : recovery;
      if (!confirmed) return unpaired;
      if (peer.sameAccountAs(localAccountTag)) return const PeerOperationAccess(serve: true, intake: PeerIntake.unshared);
      // A device signed in to nothing cannot show it is the same operator's
      // as its peer, nor claim another account, so a pair where either side
      // has no account carries only what both already hold, until their
      // group stands in for the pairing (peer-network.md §5.2).
      if ((localAccountTag == null || peer.accountTag == null) && await _holds(operationUuid)) {
        return const PeerOperationAccess(serve: true, intake: PeerIntake.unshared);
      }
      return unpaired;
    }
    final takes = owner || (row.status == 'active' && !row.removed && row.state == 'shared');
    final ownerTag = await shared.ownerTagOf(operationUuid) ?? (owner ? localAccountTag : null);
    final ownersDevice = owner ? peer.sameAccountAs(localAccountTag) : ownerTag != null && peer.accountTag == ownerTag;
    final memberRow = await _memberRow(operationUuid, peer.deviceTag);
    final activeMember = memberRow != null && memberRow['status'] == 'active' && memberRow['removed'] != true;
    final counts = ownersDevice || activeMember;
    if (!takes) return PeerOperationAccess(serve: counts, intake: null, handOff: true);
    if (!counts && memberRow == null) return PeerOperationAccess.none;
    return PeerOperationAccess(
      serve: counts,
      intake: PeerIntake(changes: counts, shared: true, ownerTag: ownerTag, cleanWhenHeld: !owner),
    );
  }

  /// Whether [peer] decides on operation [operationUuid]'s members: one of
  /// the owner's devices, or an active manager. Only those are sent the
  /// `call`, `deviceName` and `note` of rows that are not active (§6.6).
  Future<bool> decidesFor(PeerHello peer, String operationUuid, {required String? localAccountTag}) async {
    final row = await (db.select(db.sharedOperations)..where((s) => s.uuid.equals(operationUuid))).getSingleOrNull();
    if (row == null) return false;
    final ownerTag = await SharedOperationsRepository(db).ownerTagOf(operationUuid) ?? (row.role == 'owner' ? localAccountTag : null);
    if (row.role == 'owner' ? peer.sameAccountAs(localAccountTag) : ownerTag != null && peer.accountTag == ownerTag) return true;
    final member = await _memberRow(operationUuid, peer.deviceTag);
    return member != null && member['status'] == 'active' && member['removed'] != true && member['level'] == 'manage';
  }

  /// Whether [peer] has a part in some shared operation this device holds,
  /// so the session carries those operations with no pairing prompt: served
  /// where it counts, and taken from where it has any row at all. A row in
  /// an operation whose sharing ended is no such part: it admits the peer
  /// only while it carries that operation, which the session judges.
  Future<bool> admitsWithoutPairing(PeerHello peer, {required String? localAccountTag}) async {
    for (final row in await SharedOperationsRepository(db).all()) {
      final access = await this.access(peer, row.uuid, localAccountTag: localAccountTag, confirmed: false);
      if (access.serve || (access.intake != null && !access.ended)) return true;
    }
    return false;
  }

  Future<bool> _holds(String operationUuid) async => await (db.select(db.operations)..where((o) => o.uuid.equals(operationUuid))).getSingleOrNull() != null;

  Future<Map<String, dynamic>?> _memberRow(String operationUuid, String? deviceTag) async {
    if (deviceTag == null) return null;
    final row = await (db.select(db.sharedMembers)..where((m) => m.operation.equals(operationUuid) & m.deviceTag.equals(deviceTag))).getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.data);
      return decoded is Map ? decoded.cast<String, dynamic>() : null;
    } on FormatException {
      return null;
    }
  }
}
