// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which sharing items an operation's Tools menu shows
// (docs/design/shared-operations.md §7.1, §7.6).

import 'package:halo_core/halo_core.dart';

enum ShareMenuEntry {
  /// The inert Share row every operation showed before sharing existed,
  /// while the Shared Operations experiment is off: nothing can be shared.
  placeholder,

  /// Share Operation…, on a private operation of a device signed in to an
  /// account.
  share,

  /// The same row, disabled: sharing needs an account.
  needsAccount,

  /// Sharing…, which shows the code: on the owner's devices while shared,
  /// and on an active manager's holding the code.
  sharing,

  /// Nothing: a member below `manage`, a sharing that ended (it cannot be
  /// shared again, §3), or a deleted operation.
  none,
}

/// The entry for [operation], held on this device as [row] (null when it
/// holds no sharing role in it), on a device signed in to the account
/// [accountTag] stands for, or to none.
///
/// The record's own `sharing` counts as much as [row]: it reaches the
/// owner's other devices before their sync gives them a row, and one that
/// says `ended` must not be offered as private, or sharing it again would
/// undo the end.
ShareMenuEntry shareMenuEntryFor(Operation operation, SharedOperationRow? row, {required bool experiment, required String? accountTag}) {
  if (!experiment) return ShareMenuEntry.placeholder;
  if (operation.deleted) return ShareMenuEntry.none;
  if (row != null) {
    if (row.state != 'shared') return ShareMenuEntry.none;
    return row.role == 'owner' || (isActiveManager(row) && row.code != null) ? ShareMenuEntry.sharing : ShareMenuEntry.none;
  }
  if (operation.data['sharing'] == null) return accountTag == null ? ShareMenuEntry.needsAccount : ShareMenuEntry.share;
  return sharedFromAccount(operation, accountTag) ? ShareMenuEntry.sharing : ShareMenuEntry.none;
}

/// Whether [operation]'s own record says it is shared, live, from the
/// account [accountTag] stands for: the owner's word on a device whose sync
/// has not yet given it a row.
bool sharedFromAccount(Operation operation, String? accountTag) {
  final sharing = asQsonMap(operation.data['sharing']);
  return accountTag != null && sharing?['state'] == 'shared' && sharing?['ownerTag'] == accountTag;
}

/// Whether the Tools menu offers Leave Shared Operation… (§7.6): on a member
/// device, managers included, whose membership stands or waits on a
/// decision. One removed, left or declined, or of a sharing that ended, is
/// leaving already.
bool canLeaveSharedOperation(SharedOperationRow? row, {required bool experiment}) =>
    experiment && row != null && row.role == 'member' && row.state == 'shared' && !row.removed && (row.status == 'active' || row.status == 'pending');
