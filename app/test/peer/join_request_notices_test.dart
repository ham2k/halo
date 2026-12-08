// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A join request reaching the devices that decide on it while the sharing
// dialog is closed (docs/design/shared-operations.md §7.2). The traps: a
// notice on every change to a row, so one request rings again with each
// last-seen time; a burst at launch for requests the dialog already lists;
// and a notice on a device that cannot decide anything, a member's.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/join_request_notices.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/join_code_dialog.dart';

import '../support/halo_harness.dart';

const _account = 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2';

void main() {
  Map<String, dynamic> request(String tag, String call, {String? requestedAt}) => {
    'deviceTag': tag,
    'status': 'pending',
    'level': 'watch',
    'call': call,
    'requestedAt': requestedAt ?? '2026-12-07T10:00:00Z',
    'at': {'status': 100, 'call': 100},
  };

  Future<(HaLoServices, String)> listening({String role = 'owner', String level = 'manage'}) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled(kSharedOperationsExperiment, true);
    services.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: _account);
    final op = (await services.operations.create(stationCall: 'KI2D', userTitle: 'Field Day')).uuid;
    await services.sharedOperations.put(
      SharedOperationsCompanion.insert(
        uuid: op,
        role: role,
        state: 'shared',
        learnedFrom: 'lofi',
        ownerTag: const Value(_account),
        level: Value(role == 'member' ? level : null),
        status: Value(role == 'member' ? 'active' : null),
      ),
    );
    await services.sharedOperations.putMember(op, request('d1', 'W1OLD'), synced: true);
    listenForJoinRequests(services);
    await _settle();
    return (services, op);
  }

  List<String> told(HaLoServices services) => [
    for (final notice in services.statusBar.activeNotices)
      if (notice.key.startsWith('sharing:request:')) notice.text,
  ];

  test('a new request is told once, naming its call and the operation; one already waiting at launch is not', () async {
    final (services, op) = await listening();
    expect(told(services), isEmpty, reason: 'the dialog lists W1OLD already');

    await services.sharedOperations.putMember(op, request('d2', 'W2NEW'), synced: false);
    await _settle();
    expect(told(services), [t.sharedOperations.requestTo(call: 'W2NEW', title: 'Field Day')]);

    services.statusBar.dismissNotice('sharing:request:$op');
    await services.sharedOperations.putMember(op, {...request('d2', 'W2NEW'), 'lastSeenAt': '2026-12-07T11:00:00Z'}, synced: false);
    await _settle();
    expect(told(services), isEmpty, reason: 'the same request, seen again');

    await services.sharedOperations.putMember(op, request('d2', 'W2NEW', requestedAt: '2026-12-07T12:00:00Z'), synced: false);
    await _settle();
    expect(told(services), hasLength(1), reason: 'asking again is a new request');
  });

  // A notice left up for a request someone else already let in sends the
  // operator to a dialog with nothing to decide; one kept across a restart
  // comes back without its Open.
  test('the notice goes once no request waits, decided wherever, and is never kept across a restart', () async {
    final (services, op) = await listening();
    await services.sharedOperations.putMember(op, request('d2', 'W2NEW'), synced: false);
    await _settle();
    expect(services.statusBar.activeNotices.where((n) => n.key == 'sharing:request:$op').single.persist, isFalse);

    await services.sharedOperations.putMember(op, {...request('d2', 'W2NEW'), 'status': 'active'}, synced: true);
    await _settle();
    expect(told(services), hasLength(1), reason: 'W1OLD still waits');

    await services.sharedOperations.putMember(op, {...request('d1', 'W1OLD'), 'removed': true}, synced: true);
    await _settle();
    expect(told(services), isEmpty);
  });

  test("a manager's device is told too; a member's below manage is not", () async {
    final (manager, managed) = await listening(role: 'member');
    await manager.sharedOperations.putMember(managed, request('d2', 'W2NEW'), synced: false);
    await _settle();
    expect(told(manager), hasLength(1));

    final (logger, logged) = await listening(role: 'member', level: 'log');
    await logger.sharedOperations.putMember(logged, request('d2', 'W2NEW'), synced: false);
    await _settle();
    expect(told(logger), isEmpty);
  });

  test('not while the sharing dialog for the operation is open: it shows the request itself', () async {
    final (services, op) = await listening();
    joinCodeDialogOpenFor = op;
    addTearDown(() => joinCodeDialogOpenFor = null);
    await services.sharedOperations.putMember(op, request('d2', 'W2NEW'), synced: false);
    await _settle();
    expect(told(services), isEmpty);
  });
}

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}
