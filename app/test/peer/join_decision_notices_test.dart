// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A join request decided after the joining device asked
// (docs/design/shared-operations.md §5.3, §7.3). The traps: a notice whose
// Open has no log to open yet, since a device is let in before its log
// reaches it, or whose "log" is a tombstone left from an earlier time; a
// notice at launch for a decision the operation list already shows; one for
// a join let in at once, which JOIN answered itself; one for a removal,
// which is not an answer to the request; a decision hidden behind the
// link's "waiting" notice, which the status bar shows first; and a notice
// left standing once the membership has moved on.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/join_decision_notices.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_harness.dart';

const _op = '7f3c2a10-0000-4000-8000-000000000001';

void main() {
  Future<HaLoServices> joining({String? status = 'pending', bool experiment = true}) async {
    final services = (await makeHaLoServices()).services;
    await services.settings.setExperimentEnabled(kSharedOperationsExperiment, experiment);
    if (status != null) await services.sharedOperations.put(membership(status));
    listenForJoinDecisions(services);
    await _settle();
    return services;
  }

  List<StatusBarNotice> told(HaLoServices services) => [
    for (final notice in services.statusBar.activeNotices)
      if (notice.key.endsWith(':$_op')) notice,
  ];

  Future<void> logArrives(HaLoServices services, {bool deleted = false, int at = 1000}) async {
    await services.operations.mergeFromSync([
      {'uuid': _op, 'stationCall': 'K1HQ', 'userTitle': 'Field Day', 'updatedAtMillis': at, if (deleted) 'deleted': true},
    ]);
    await _settle();
  }

  Future<void> decide(HaLoServices services, String status, {bool removed = false, String? level}) async {
    await services.sharedOperations.patch(_op, SharedOperationsCompanion(status: Value(status), removed: Value(removed), level: Value(level)));
    await _settle();
  }

  test('let in, it is told once the log has arrived, naming the operation, with Open', () async {
    final services = await joining();
    await decide(services, 'active');
    expect(told(services), isEmpty, reason: 'no log yet for Open to open');

    await logArrives(services);
    final notice = told(services).single;
    expect(notice.text, t.sharedOperations.joinedAs.watch(title: 'K1HQ Field Day'), reason: 'the station first, as the operation list names it');
    expect(notice.actions.single.label, t.sharedOperations.requestOpen);
    expect(notice.persist, isFalse, reason: 'its Open does not survive a restart');
  });

  test('a tombstone of the operation, from an earlier membership, is not the log arriving', () async {
    final services = await joining();
    await logArrives(services, deleted: true);
    await decide(services, 'active');
    expect(told(services), isEmpty);

    await logArrives(services, at: 2000);
    expect(told(services).single.text, t.sharedOperations.joinedAs.watch(title: 'K1HQ Field Day'));
  });

  test('says the level it was let in at: a logger who reads "viewer" never tries to log', () async {
    final services = await joining();
    await decide(services, 'active', level: 'log');
    await logArrives(services);
    expect(told(services).single.text, t.sharedOperations.joinedAs.log(title: 'K1HQ Field Day'));
  });

  test('declined, it is told whose operation turned it down, and the notice is kept over a restart', () async {
    final services = await joining();
    await decide(services, 'declined');
    final notice = told(services).single;
    expect(notice.text, t.sharedOperations.declinedFor(owner: 'K1HQ'));
    expect(notice.persist, isTrue, reason: 'no action to lose, and nothing else on the device says so');
  });

  test("the decision takes down the link's waiting notice, which would show in front of it", () async {
    final services = await joining();
    services.statusBar.showNotice(
      key: joinOutcomeNoticeKey,
      text: t.sharedOperations.askedTo(title: 'Field Day', owner: 'K1HQ'),
    );
    await decide(services, 'declined');
    expect(services.statusBar.activeNotices.first, told(services).single);
  });

  test('a notice the membership has moved on from is taken down: a removal, or a new request', () async {
    final joined = await joining();
    await decide(joined, 'active');
    await logArrives(joined);
    expect(told(joined), hasLength(1));
    await decide(joined, 'active', removed: true);
    expect(told(joined), isEmpty, reason: 'its Open would open an operation this device was removed from');

    final declined = await joining();
    await decide(declined, 'declined');
    expect(told(declined), hasLength(1));
    await decide(declined, 'pending');
    expect(told(declined), isEmpty, reason: 'the request it answered is no longer the one waiting');
  });

  test('a decision already known at launch, a join let in at once, and a removal are not told', () async {
    final launched = await joining(status: 'active');
    await logArrives(launched);
    expect(told(launched), isEmpty);

    final atOnce = await joining(status: null);
    await atOnce.sharedOperations.put(membership('active'));
    await _settle();
    await logArrives(atOnce);
    expect(told(atOnce), isEmpty, reason: 'JOIN answered it; a row first seen admitted is no decision');

    final removed = await joining();
    await removed.sharedOperations.patch(_op, const SharedOperationsCompanion(removed: Value(true)));
    await _settle();
    await logArrives(removed);
    expect(told(removed), isEmpty);
  });

  test('nothing while the experiment is off', () async {
    final services = await joining(experiment: false);
    await decide(services, 'active');
    await logArrives(services);
    expect(told(services), isEmpty);
  });
}

SharedOperationsCompanion membership(String status) => SharedOperationsCompanion.insert(
  uuid: _op,
  role: 'member',
  state: 'shared',
  learnedFrom: 'peer',
  level: const Value('watch'),
  status: Value(status),
  ownerCall: const Value('K1HQ'),
);

Future<void> _settle() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}
