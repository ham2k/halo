// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which sharing item an operation's Tools menu shows
// (docs/design/shared-operations.md §7.1). The traps: sharing reaching
// everyone while the Shared Operations experiment is off; an ended sharing
// offered as private, which would undo the end; and the owner's second
// device starting the sharing over, which mints a code that ends the one
// the first device shows.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/views/operation/share_menu_entry.dart';

const _mine = 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2';

void main() {
  Operation operation({Map<String, dynamic>? sharing, bool deleted = false}) =>
      Operation(uuid: 'op', data: {'stationCall': 'KI2D', 'sharing': ?sharing}, deleted: deleted);

  SharedOperationRow row({String role = 'owner', String state = 'shared', String? level, String? status, bool removed = false, String? code = 'K7Q2XM'}) =>
      SharedOperationRow(uuid: 'op', role: role, level: level, status: status, removed: removed, state: state, code: code, learnedFrom: 'lofi');

  ShareMenuEntry entry(Operation operation, [SharedOperationRow? row, String? account = _mine, bool experiment = true]) =>
      shareMenuEntryFor(operation, row, experiment: experiment, accountTag: account);

  test('with the experiment off, only the inert row every operation showed before', () {
    expect(entry(operation(), null, _mine, false), ShareMenuEntry.placeholder);
    expect(entry(operation(), row(), _mine, false), ShareMenuEntry.placeholder);
  });

  test('a private operation offers Share, which needs an account', () {
    expect(entry(operation()), ShareMenuEntry.share);
    expect(entry(operation(), null, null), ShareMenuEntry.needsAccount);
  });

  test("shared: Sharing… on the owner's devices, its record enough before a row arrives", () {
    expect(entry(operation(sharing: {'state': 'shared', 'ownerTag': _mine}), row()), ShareMenuEntry.sharing);
    expect(entry(operation(sharing: {'state': 'shared', 'ownerTag': _mine})), ShareMenuEntry.sharing);
    expect(entry(operation(sharing: {'state': 'shared', 'ownerTag': 'someone-else'})), ShareMenuEntry.none);
  });

  test('an ended sharing offers nothing, by its row or by its record alone', () {
    expect(entry(operation(sharing: {'state': 'ended', 'ownerTag': _mine}), row(state: 'ended')), ShareMenuEntry.none);
    expect(entry(operation(sharing: {'state': 'ended', 'ownerTag': _mine})), ShareMenuEntry.none);
  });

  test('a member: Sharing… only as an active, unremoved manager holding the code', () {
    SharedOperationRow member(String level, {String status = 'active', bool removed = false, String? code = 'K7Q2XM'}) =>
        row(role: 'member', level: level, status: status, removed: removed, code: code);
    final shared = operation(sharing: {'state': 'shared', 'ownerTag': 'someone-else'});
    expect(entry(shared, member('manage')), ShareMenuEntry.sharing);
    expect(entry(shared, member('edit')), ShareMenuEntry.none);
    expect(entry(shared, member('manage', removed: true)), ShareMenuEntry.none);
    expect(entry(shared, member('manage', status: 'left')), ShareMenuEntry.none);
    expect(entry(shared, member('manage', code: null)), ShareMenuEntry.none);
  });

  test('a deleted operation offers nothing', () {
    expect(entry(operation(deleted: true)), ShareMenuEntry.none);
    expect(entry(operation(sharing: {'state': 'shared', 'ownerTag': _mine}, deleted: true), row()), ShareMenuEntry.none);
  });

  test('Leave is offered while a membership stands or waits, managers included, and never to the owner', () {
    bool leave(SharedOperationRow? row, {bool experiment = true}) => canLeaveSharedOperation(row, experiment: experiment);
    expect(leave(row(role: 'member', level: 'log', status: 'active')), isTrue);
    expect(leave(row(role: 'member', level: 'manage', status: 'active')), isTrue);
    expect(leave(row(role: 'member', status: 'pending')), isTrue);
    expect(leave(row()), isFalse, reason: "the owner ends a sharing; leaving would strand the members");
    expect(
      leave(row(role: 'member', status: 'active', state: 'ended')),
      isFalse,
      reason: 'already on its way off this device',
    );
    expect(leave(row(role: 'member', status: 'active', removed: true)), isFalse);
    expect(leave(row(role: 'member', status: 'left')), isFalse);
    expect(leave(row(role: 'member', status: 'declined')), isFalse);
    expect(leave(null), isFalse);
    expect(leave(row(role: 'member', status: 'active'), experiment: false), isFalse);
  });
}
