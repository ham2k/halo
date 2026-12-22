// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operator hearing that a membership ended (docs/design/shared-operations.md
// §6.7). The traps: a No thanks that records nothing, so the operation
// waits on this device for an answer forever; a Keep that fails and takes
// the offer away with it, which leaves the same; and a removal notice that
// gives the wrong reason.

import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/shared_operation_ending_notices.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_harness.dart';

const _op = '7f3c2a10-0000-4000-8000-000000000004';

void main() {
  final strings = t.sharedOperations.ended;
  late StreamController<SharedOperationEnding> offers;
  late StreamController<SharedOperationEnding> purges;

  Future<HaLoServices> listening({bool experiment = true}) async {
    final services = (await makeHaLoServices()).services;
    await services.settings.setExperimentEnabled(kSharedOperationsExperiment, experiment);
    await services.sharedOperations.put(
      SharedOperationsCompanion.insert(uuid: _op, role: 'member', state: 'ended', learnedFrom: 'lofi', copy: const Value('eligible')),
    );
    offers = StreamController<SharedOperationEnding>();
    purges = StreamController<SharedOperationEnding>();
    addTearDown(offers.close);
    addTearDown(purges.close);
    listenForSharedOperationEndings(services, offers: offers.stream, purges: purges.stream);
    return services;
  }

  StatusBarNotice? notice(HaLoServices services) => services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)).firstOrNull;

  Future<StatusBarNotice?> offered(HaLoServices services, {String? title = 'Field Day'}) async {
    offers.add((uuid: _op, title: title, why: 'ended', lost: const <String>[]));
    await pumpEventQueue();
    return notice(services);
  }

  test('the copy is offered by name, or untitled, with Keep a copy and No thanks', () async {
    final services = await listening();
    final named = (await offered(services))!;
    expect(named.text, strings.offer(title: 'Field Day'));
    expect(named.actions.map((a) => a.label), [strings.keep, strings.noThanks]);
    expect((await offered(services, title: null))!.text, strings.offerAny);
  });

  test('No thanks is recorded, so the operation no longer waits for an answer', () async {
    final services = await listening();
    (await offered(services))!.actions.last.onTap();
    await pumpEventQueue();
    expect((await services.sharedOperations.get(_op))?.copy, 'declined');
    expect(notice(services), isNull);
  });

  test('a Keep that fails asks again, with both answers still there', () async {
    final services = await listening();
    // No sync extension runs here: the copy cannot be asked for.
    (await offered(services))!.actions.first.onTap();
    for (var i = 0; i < 20 && notice(services) == null; i++) {
      await pumpEventQueue();
    }
    final again = notice(services)!;
    expect(again.text, strings.notKept(title: 'Field Day'));
    expect(again.actions.map((a) => a.label), [strings.keep, strings.noThanks]);
    expect((await services.sharedOperations.get(_op))?.copy, 'eligible');
  });

  test('a removal says why, and names an untitled operation all the same', () async {
    final services = await listening();
    for (final (why, text) in [
      ('ended', strings.purgedEnded(title: 'Field Day')),
      ('removed', strings.purgedRemoved(title: 'Field Day')),
      ('left', strings.purgedLeft(title: 'Field Day')),
    ]) {
      purges.add((uuid: _op, title: 'Field Day', why: why, lost: const <String>[]));
      await pumpEventQueue();
      expect(notice(services)?.text, text, reason: why);
      services.statusBar.dismissNotice(notice(services)!.key);
    }
    purges.add((uuid: _op, title: null, why: 'ended', lost: const <String>[]));
    await pumpEventQueue();
    expect(notice(services)?.text, strings.purgedEnded(title: strings.untitled));
  });

  test("leaving writes this device's own row left, which ends the membership here and offers no copy", () async {
    final services = await listening();
    const me = 'a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1';
    services.db.recordMaker = () => (deviceTag: me, accountTag: 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2');
    await services.sharedOperations.patch(_op, const SharedOperationsCompanion(state: Value('shared'), status: Value('active'), level: Value('log')));
    await services.sharedOperations.putMember(_op, {'deviceTag': me, 'status': 'active', 'level': 'log'}, synced: true);

    expect(await services.leaveOperation(_op), isEmpty);

    final row = (await services.sharedOperations.get(_op))!;
    expect(row.status, 'left');
    expect(SharedOperationEnd.endingOf(row), 'left', reason: 'an ended sharing would offer the copy to a device that left');
    expect((await services.sharedOperations.member(_op, me))?['status'], 'left');
    expect(await services.sharedOperations.unsyncedMembers(_op), isNotEmpty, reason: 'LoFi and the room hear of it');
  });

  test('a removal takes down an offer still up, which has nothing left to answer for', () async {
    final services = await listening();
    await offered(services);

    purges.add((uuid: _op, title: 'Field Day', why: 'ended', lost: const <String>[]));
    await pumpEventQueue();

    expect(services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)).map((n) => n.text), [strings.purgedEnded(title: 'Field Day')]);
  });

  test('a purge that took contacts LoFi never had says how many, and stays until read: the operator lost part of their log', () async {
    final services = await listening();

    purges.add((uuid: _op, title: 'Field Day', why: 'removed', lost: const ['q1', 'q2', 'q3']));
    await pumpEventQueue();

    final told = notice(services)!;
    expect(told.text, strings.purgedLost(count: 3, n: '3', title: 'Field Day'));
    expect(told.persist, isTrue);
  });

  test('a copy refused for good says why, and the purge that follows leaves it up to be read', () async {
    final services = await listening();
    await offered(services);

    tellCopyRefused(services, (uuid: _op, title: 'Field Day', why: 'ended', lost: const <String>[]), 'deleted');
    purges.add((uuid: _op, title: 'Field Day', why: 'ended', lost: const <String>[]));
    await pumpEventQueue();

    final texts = services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)).map((n) => n.text);
    expect(texts, containsAll([strings.deleted(title: 'Field Day'), strings.purgedEnded(title: 'Field Day')]));
    expect(texts, isNot(contains(strings.offer(title: 'Field Day'))), reason: 'nothing is left to answer');
  });

  test('an operation open in a view, and only while it is, holds its purge', () async {
    final services = await listening();
    final isOpen = services.sharedSync.isOpen!;
    expect(isOpen(_op), isFalse);

    final view = services.openOperationContext(_op);
    expect(isOpen(_op), isTrue, reason: 'read once at startup, the open views would always be none');
    services.closeOperationContext(view);
    expect(isOpen(_op), isFalse);
  });

  test('nothing while the experiment is off', () async {
    final services = await listening(experiment: false);
    expect(await offered(services), isNull);
    purges.add((uuid: _op, title: 'Field Day', why: 'ended', lost: const <String>[]));
    await pumpEventQueue();
    expect(notice(services), isNull);
  });
}
