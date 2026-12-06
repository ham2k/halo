// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What account sync may carry (docs/design/shared-operations.md §6.3): never
// an operation another account shares with this device, nor a contact of one.
// Those reach LoFi through the operation's own sync, under its owner's
// account. The whole "never into a member's own account" rule rests on these
// two expressions, in the queries that select what to push.

import 'package:drift/drift.dart';

/// An account tag is 32 hex digits (`accountTagOf`), which is what makes it
/// safe to write into the SQL below; anything else is treated as no tag.
final _tagShape = RegExp(r'^[0-9a-f]{32}$');

/// True where the operation whose row is [alias] is someone else's to sync:
/// its `sharing.ownerTag` is not [ownAccountTag], or this device holds it as
/// a member. By the operation's `sharing` first, so it holds on a device that
/// got the log without holding a grant, and by the membership too, so it
/// holds before the operation's record has reached this device. With no
/// [ownAccountTag], every shared operation is someone else's: none can be
/// shown to be this account's.
String _othersShared(String alias, String? ownAccountTag) {
  // Behind a CASE, not beside an AND: SQLite may evaluate either side of an
  // AND first, and `json_extract` on a malformed blob raises.
  final owner = "(CASE WHEN json_valid($alias.data) THEN json_extract($alias.data, '\$.sharing.ownerTag') END)";
  final notOwn = ownAccountTag != null && _tagShape.hasMatch(ownAccountTag) ? "$owner IS NOT '$ownAccountTag'" : 'TRUE';
  return '($owner IS NOT NULL AND $notOwn)';
}

String _heldAsMember(String uuid) => "EXISTS (SELECT 1 FROM shared_operations s WHERE s.uuid = $uuid AND s.role = 'member')";

/// For a query on `operations`: the row is account sync's to carry.
Expression<bool> operationInAccountSync(String? ownAccountTag) =>
    CustomExpression<bool>('NOT ${_othersShared('operations', ownAccountTag)} AND NOT ${_heldAsMember('operations.uuid')}');

/// For a query on `qsos`: the contact is account sync's to carry, its
/// operation being so, or none.
Expression<bool> qsoInAccountSync(String? ownAccountTag) => CustomExpression<bool>(
  'NOT EXISTS (SELECT 1 FROM operations o WHERE o.uuid = qsos.operation AND ${_othersShared('o', ownAccountTag)}) '
  'AND NOT ${_heldAsMember('qsos.operation')}',
);

/// For a query on `qsos`: the contact's latest version names device
/// [deviceTag] as its maker (`changedBy.dev`, shared-operations.md §2).
Expression<bool> changedByDevice(String deviceTag) {
  if (!_tagShape.hasMatch(deviceTag)) return const Constant(false);
  return CustomExpression<bool>("(CASE WHEN json_valid(qsos.data) THEN json_extract(qsos.data, '\$.changedBy.dev') END) IS '$deviceTag'");
}
