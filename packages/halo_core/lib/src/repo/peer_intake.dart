// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a device takes from a peer for one operation
// (docs/design/shared-operations.md §6.6), record by record. A peer only
// passes a change along; the change is held to the level of the device that
// made it, the level its `changedBy` carries (§2). That matters most on the
// owner's devices: what they take goes up through the owner's own account,
// where LoFi accepts anything, so a change dropped nowhere else is
// laundered there.

import '../db/database.dart';
import '../dev_log.dart';
import '../models/models.dart';
import '../models/qson_values.dart';
import 'record_makers.dart';
import 'repo_support.dart';
import 'write_policy.dart';

/// How `mergeFromPeer` takes one batch.
class PeerIntake {
  const PeerIntake({this.changes = true, this.shared = false, this.ownerTag, this.cleanWhenHeld = false, this.held = const {}});

  /// What a same-account or account-less pair carries for an operation that
  /// is not shared: everything, unjudged, merged to be carried up.
  static const unshared = PeerIntake();

  /// Changes to records this device holds are taken. Without it only records
  /// it has never held are: a peer with a row in a shared operation at any
  /// status still hands over what nobody else may hold (§6.4).
  final bool changes;

  /// The operation is shared: each change is held to its maker's level.
  final bool shared;

  /// The operation's `sharing.ownerTag`: a maker's `owner` level counts only
  /// from that account.
  final String? ownerTag;

  /// This device is a member of the operation, so a record LoFi already holds
  /// merges clean: it is the maker's to carry up, or one of the owner's
  /// devices', never a member's (§6.4).
  final bool cleanWhenHeld;

  /// The records the sender knows LoFi holds (`held` on each event).
  final Set<String> held;

  /// Whether record [uuid] is stored as LoFi holds it.
  bool mergesClean(String uuid) => cleanWhenHeld && held.contains(uuid);
}

/// The level version [data] was made at, in an operation owned by
/// [ownerTag] (§2). A version with no `changedBy`, or one stamped at another
/// time than the version itself, left by a client such as PoLo that writes
/// only on the owner's account, is the owner's. `owner` from any other
/// account, or a level this build does not know, may change nothing.
String makerLevel(Map<String, dynamic> data, String? ownerTag) {
  final by = data['changedBy'];
  if (by is! Map) return 'owner';
  if (asQsonNum(by['at']) != asQsonNum(data['updatedAtMillis'])) return 'owner';
  final level = by['level'];
  if (level == 'owner') return ownerTag != null && by['acct'] == ownerTag ? 'owner' : 'watch';
  return level is String && accessLevels.contains(level) ? level : 'watch';
}

MemberAccess _makerAccess(Map<String, dynamic> data, String level) {
  final by = data['changedBy'];
  final dev = by is Map ? by['dev'] : null;
  return MemberAccess(level: level, deviceTag: dev is String ? dev : null);
}

/// Whether a peer's version [incoming] of a contact may replace [stored],
/// both in operation form (`event` and `createdBy` in the data). A contact
/// moved into or out of the operation is a change to both logs, which only
/// the owner's level is known to hold here.
bool peerContactChangeAllowed({required Map<String, dynamic> stored, required Map<String, dynamic> incoming, required bool moved, String? ownerTag}) {
  final level = makerLevel(incoming, ownerTag);
  if (level == 'owner') return true;
  if (moved) return false;
  final createdBy = createdByOf(stored);
  if (createdByOf(incoming) != createdBy) return false;
  final access = _makerAccess(incoming, level);
  for (final data in [stored, incoming]) {
    final kind = Qso(uuid: '', operationUuid: '', data: data).eventKind;
    if (WritePolicy.forMemberContact(access, eventKind: kind, createdBy: createdBy, isNew: false) != null) return false;
  }
  return true;
}

/// Whether a peer's version [incoming] of an operation record may replace
/// [stored]. Deleting the operation is the owner's alone, as is a status on
/// the far side of the end. `sharing` is not judged here: it is LoFi's and
/// the owner's to change, and [peerMayChangeOperation] keeps the stored one.
bool peerOperationChangeAllowed({
  required Map<String, dynamic> stored,
  required Map<String, dynamic> incoming,
  required bool deletedBefore,
  required bool deletedAfter,
  String? ownerTag,
}) {
  final level = makerLevel(incoming, ownerTag);
  if (level == 'owner') return true;
  if (deletedBefore != deletedAfter) return false;
  final from = asQsonString(stored['status']);
  final status = asQsonString(incoming['status']);
  return WritePolicy.forMemberOperation(_makerAccess(incoming, level), status: status == from ? null : status, from: from) == null;
}

/// Whether [intake] lets a peer's version [data] of a contact in
/// [operationUuid] replace the stored row [existing]
/// (`peerContactChangeAllowed`).
bool peerMayChangeContact(PeerIntake intake, QsoRow existing, Map<String, dynamic> data, String operationUuid) {
  if (!intake.changes) return false;
  if (!intake.shared) return true;
  final allowed = peerContactChangeAllowed(
    stored: storedRecord(existing.uuid, existing.data, deleted: existing.deleted),
    incoming: data,
    moved: existing.operation != operationUuid,
    ownerTag: intake.ownerTag,
  );
  if (!allowed) DevLog.instance.log('peerIntake', {'dropped': 'qso', 'uuid': existing.uuid, 'level': makerLevel(data, intake.ownerTag)});
  return allowed;
}

/// Whether [intake] lets a peer's version [data] replace the stored row
/// [existing]: changes taken at all, and, in a shared operation, the
/// change one its maker's level allows (`peerOperationChangeAllowed`).
///
/// A taken change by anyone but the owner carries the stored `sharing` in
/// place of its own, as LoFi ignores the one a client echoes back. Devices
/// hold `sharing` as LoFi last served it to each, so two of them can differ
/// at one stamp; judging it would drop a manager's rename over an auto-admit
/// setting the owner's device has not pulled yet.
bool peerMayChangeOperation(PeerIntake intake, OperationRow existing, Map<String, dynamic> data, {required bool deleted}) {
  if (!intake.changes) return false;
  if (!intake.shared) return true;
  final stored = storedRecord(existing.uuid, existing.data, deleted: existing.deleted);
  final level = makerLevel(data, intake.ownerTag);
  final allowed = peerOperationChangeAllowed(stored: stored, incoming: data, deletedBefore: existing.deleted, deletedAfter: deleted, ownerTag: intake.ownerTag);
  if (!allowed) {
    DevLog.instance.log('peerIntake', {'dropped': 'operation', 'uuid': existing.uuid, 'level': level});
  } else if (level != 'owner') {
    if (stored['sharing'] case final sharing?) {
      data['sharing'] = sharing;
    } else {
      data.remove('sharing');
    }
  }
  return allowed;
}
