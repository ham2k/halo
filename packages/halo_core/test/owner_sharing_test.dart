// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The owner's device sharing an operation offline and carrying it up later
// (docs/design/shared-operations.md §3, §5.1). The traps: a sharing that
// never reaches LoFi, so `JOIN` through LoFi finds no code; a code LoFi
// replaced that this device keeps showing; a rotation made while the start
// was on its way lost when the start's answer clears it; and a screen's copy
// of the operation, read before the sharing started, ending it on save.

import 'dart:math';

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _account = 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2';
const _me = (deviceTag: 'a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1', accountTag: _account);

class _Settings extends SyncSettings {
  @override
  bool enabled = true;

  @override
  Map<String, dynamic> state = {};

  @override
  Future<void> setState(Map<String, dynamic> next) async => state = next;
}

class _Transport {
  final calls = <(String, Map<String, dynamic>)>[];
  Map<String, dynamic> Function(String method, Map<String, dynamic> args) answer = (_, _) => const {};
  Future<void> Function(String method)? during;

  Future<Map<String, dynamic>> call(HookRef hook, Map<String, dynamic> args) async {
    calls.add((hook.method, args));
    await during?.call(hook.method);
    return answer(hook.method, args);
  }

  List<(String, Map<String, dynamic>)> sharingCalls() => [
    for (final call in calls)
      if (const {'startSharing', 'rotateJoinCode', 'getSharing', 'setAutoAdmit', 'endSharing'}.contains(call.$1)) call,
  ];
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late OperationsRepository operations;
  late SharedOperationsRepository shared;
  late OwnerSharing sharing;
  late _Transport transport;
  late SharedOperationSync sync;
  late String op;

  setUp(() async {
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => _me;
    operations = OperationsRepository(db);
    shared = SharedOperationsRepository(db);
    sharing = OwnerSharing(operations: operations, shared: shared, random: Random(1));
    transport = _Transport();
    sync = SharedOperationSync(db: db, operations: operations, qsos: QsosRepository(db), transport: transport.call, settings: _Settings());
    op = (await operations.create(stationCall: 'KI2D', userTitle: 'Park')).uuid;
  });
  tearDown(() async {
    sync.dispose();
    await db.close();
  });

  group('a join code', () {
    test("is six of Crockford's characters, never I, L, O or U", () {
      final random = Random(7);
      final codes = [for (var i = 0; i < 500; i++) mintJoinCode(random)];
      for (final code in codes) {
        expect(code, matches(RegExp(r'^[0-9A-HJKMNP-TV-Z]{6}$')));
      }
      expect(codes.toSet().length, greaterThan(490), reason: 'drawn at random, not from a fixed list');
    });
  });

  group('starting a sharing', () {
    test('works offline: the record says shared, this device holds an owner row with the code, and LoFi is still to hear', () async {
      final code = await sharing.start(op, ownerTag: _account, ownerCall: 'KI2D');

      final record = (await operations.get(op))!.data['sharing'] as Map;
      expect(record, containsPair('state', 'shared'));
      expect(record, containsPair('ownerTag', _account));
      expect(record, containsPair('ownerCall', 'KI2D'));
      expect(record, containsPair('autoAdmit', null));
      final row = (await shared.get(op))!;
      expect((row.role, row.state, row.code), ('owner', 'shared', code));
      expect(pendingSharingOf(row)?.call, 'start');
    });

    test('a second start keeps the code: the operator tapping Share twice gets one sharing', () async {
      final first = await sharing.start(op, ownerTag: _account);
      expect(await sharing.start(op, ownerTag: _account), first);
    });

    test('an ended sharing cannot be shared again, and a member cannot share', () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(state: Value('ended')));
      await expectLater(sharing.start(op, ownerTag: _account), throwsStateError);

      final theirs = (await operations.create(stationCall: 'K1HQ')).uuid;
      await shared.put(SharedOperationsCompanion.insert(uuid: theirs, role: 'member', state: 'shared', learnedFrom: 'lofi'));
      await expectLater(sharing.start(theirs, ownerTag: _account), throwsStateError);
    });

    test("an operation whose record says shared from another of the owner's devices keeps that sharing", () async {
      // Started again here, it would go up as a later start, which LoFi
      // takes as a rotation: the code the other device shows would die.
      final other = await operations.createFromData({
        'stationCall': 'KI2D',
        'sharing': {'state': 'shared', 'ownerTag': _account, 'ownerCall': 'KI2D', 'since': '2026-12-01T00:00:00.000Z'},
      });
      expect(await sharing.start(other.uuid, ownerTag: _account), isNull, reason: 'the code comes from LoFi');
      final row = (await shared.get(other.uuid))!;
      expect((row.role, row.code, row.pendingSharing), ('owner', null, null));
      expect(((await operations.get(other.uuid))!.data['sharing'] as Map)['since'], '2026-12-01T00:00:00.000Z');
    });

    test("a record that says the sharing ended, or that it is another account's, is not shared", () async {
      for (final sharingData in [
        {'state': 'ended', 'ownerTag': _account},
        {'state': 'shared', 'ownerTag': 'someone-else'},
      ]) {
        final other = await operations.createFromData({'stationCall': 'KI2D', 'sharing': sharingData});
        await expectLater(sharing.start(other.uuid, ownerTag: _account), throwsStateError);
        expect(await shared.get(other.uuid), isNull);
      }
    });

    test("a save from a copy read before the sharing started keeps it", () async {
      final before = (await operations.get(op))!;
      await sharing.start(op, ownerTag: _account);
      await operations.saveData(Operation(uuid: op, data: {...before.data, 'userTitle': 'Renamed'}));
      final after = (await operations.get(op))!.data;
      expect(after['userTitle'], 'Renamed');
      expect((after['sharing'] as Map)['state'], 'shared');
    });
  });

  group('a new code', () {
    test('replaces the old one at once, and goes up as a rotation', () async {
      final first = await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
      final second = await sharing.rotate(op);
      final row = (await shared.get(op))!;
      expect(second, isNot(first));
      expect(row.code, second);
      expect(pendingSharingOf(row)?.call, 'rotate');
    });

    test('made before LoFi heard of the start, goes up as the start, with the new code', () async {
      await sharing.start(op, ownerTag: _account);
      await sharing.rotate(op);
      expect(pendingSharingOf((await shared.get(op))!)?.call, 'start');
    });
  });

  group('carrying it up', () {
    test("starts the sharing on LoFi with this device's code and when it was made", () async {
      final code = await sharing.start(op, ownerTag: _account);
      final at = pendingSharingOf((await shared.get(op))!)!.at;
      transport.answer = (method, args) => {
        'sharing': {'state': 'shared'},
        'code': args['code'],
      };

      await sync.runOnce();

      final call = transport.sharingCalls().single;
      expect(call.$1, 'startSharing');
      expect(call.$2, {'uuid': op, 'code': code, 'autoAdmit': null, 'at': at});
      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    test('takes the code LoFi answers with, when another sharing held this one', () async {
      await sharing.start(op, ownerTag: _account);
      transport.answer = (method, args) => {
        'sharing': {'state': 'shared'},
        'code': 'ZZZ999',
      };
      await sync.runOnce();
      expect((await shared.get(op))!.code, 'ZZZ999');
    });

    test('a rotation goes up as one, and falls back to a start LoFi never had', () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
      final code = await sharing.rotate(op);
      transport.answer = (method, args) =>
          method == 'rotateJoinCode' ? {'error': 'not shared', 'error_status': 409, 'code': 'not_shared'} : {'code': args['code']};

      await sync.runOnce();

      expect(transport.sharingCalls().map((c) => (c.$1, c.$2['code'])), [('rotateJoinCode', code), ('startSharing', code)]);
      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    test('a rotation made while the start was on its way is still to go up', () async {
      await sharing.start(op, ownerTag: _account);
      String? rotated;
      transport.answer = (method, args) => {'code': args['code']};
      transport.during = (method) async {
        if (method == 'startSharing') rotated = await sharing.rotate(op);
      };
      await sync.runOnce();
      final row = (await shared.get(op))!;
      expect(row.code, rotated);
      expect(pendingSharingOf(row), isNotNull);
    });

    test('a refusal keeps the change to carry, and backs off rather than asking again on every pass', () async {
      // A pass starts on every logged contact: without the backoff, a lasting
      // refusal is one request per contact, forever.
      await sharing.start(op, ownerTag: _account);
      transport.answer = (method, args) => {'error': 'Not Found', 'error_status': 404};
      await sync.runOnce();
      await sync.runOnce();
      expect(transport.sharingCalls(), hasLength(1));
      expect((await shared.get(op))!.pendingSharing, isNotNull, reason: 'account sync uploads the operation, and a later pass carries the sharing');
    });

    test('a sharing LoFi says has ended stops here', () async {
      await sharing.start(op, ownerTag: _account);
      transport.answer = (method, args) => {'error': 'ended', 'error_status': 409, 'code': 'ended'};
      await sync.runOnce();
      final row = (await shared.get(op))!;
      expect((row.state, row.pendingSharing), ('ended', null));
    });

    test("LoFi saying the sharing ended, in an answer that is no refusal, stops it too", () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
      transport.answer = (method, args) => method == 'listSharedOperations'
          ? {'shared_operations': <Object>[]}
          : method == 'getSharing'
          ? {
              'sharing': {'state': 'ended'},
              'code': null,
            }
          : const {};
      await sync.runOnce();
      expect((await shared.get(op))!.state, 'ended');
    });

    test("a code rotated on another of the owner's devices replaces the one held here", () async {
      // Read again with the member rows; nothing else would tell this
      // device, and it would go on putting a dead code on the air.
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
      transport.answer = (method, args) => method == 'listSharedOperations'
          ? {'shared_operations': <Object>[]}
          : method == 'getSharing'
          ? {
              'sharing': {'state': 'shared'},
              'code': 'NEW123',
            }
          : const {};
      await sync.runOnce();
      expect((await shared.get(op))!.code, 'NEW123');
    });

    test('LoFi holding no code gets a new one as a rotation, and holding no sharing, a start', () async {
      // The device that minted the code was lost before syncing (§4.4).
      for (final (answer, call) in [
        (
          <String, dynamic>{
            'sharing': {'state': 'shared'},
            'code': null,
          },
          'rotate',
        ),
        (<String, dynamic>{'sharing': null, 'code': null}, 'start'),
      ]) {
        final other = await operations.createFromData({
          'stationCall': 'KI2D',
          'sharing': {'state': 'shared', 'ownerTag': _account},
        });
        await sharing.start(other.uuid, ownerTag: _account);
        transport.answer = (method, args) => method == 'getSharing' && args['uuid'] == other.uuid ? answer : const {};
        final pass = SharedOperationSync(db: db, operations: operations, qsos: QsosRepository(db), transport: transport.call, settings: _Settings());
        addTearDown(pass.dispose);
        await pass.runOnce();
        final row = (await shared.get(other.uuid))!;
        expect(row.code, matches(RegExp(r'^[0-9A-HJKMNP-TV-Z]{6}$')), reason: call);
        expect(pendingSharingOf(row)?.call, call);
      }
    });
  });

  group('auto-admit', () {
    // A device holding the code is let in at once while it is on (§4.3):
    // the switch takes effect here at once, for joins in the room, and must
    // still reach LoFi, beside whatever sharing change is waiting, for joins
    // through it.
    Future<Object?> held() async => asQsonMap((await operations.get(op))!.data['sharing'])?['autoAdmit'];
    void answerShared() => transport.answer = (method, args) => {
      'sharing': {'state': 'shared'},
      'code': args['code'] ?? 'K7Q2XM',
    };

    test('turned on with nothing else waiting takes effect here at once, and goes up by itself', () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
      await sharing.setAutoAdmit(op, on: true);
      expect(await held(), 'watch');
      final at = pendingSharingOf((await shared.get(op))!)!.at;
      answerShared();

      await sync.runOnce();

      final call = transport.sharingCalls().single;
      expect(call.$1, 'setAutoAdmit');
      expect(call.$2, {'uuid': op, 'autoAdmit': 'watch', 'at': at});
      expect((await shared.get(op))!.pendingSharing, isNull);

      await sharing.setAutoAdmit(op, on: false);
      expect(await held(), isNull);
    });

    // Under the start's stamp alone, a change made since on another of the
    // owner's devices would win over this switch.
    test('a start still waiting carries it, and the switch follows under its own stamp', () async {
      await sharing.start(op, ownerTag: _account);
      final startedAt = pendingSharingOf((await shared.get(op))!)!.at;
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sharing.setAutoAdmit(op, on: true);
      answerShared();
      await sync.runOnce();
      final calls = transport.sharingCalls();
      expect(calls.map((c) => (c.$1, c.$2['autoAdmit'])), [('startSharing', 'watch'), ('setAutoAdmit', 'watch')]);
      expect(calls.last.$2['at'] as int, greaterThan(startedAt));
      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    // A switch whose pending sharing reads the same as before would be
    // cleared by the start's answer, and never reach LoFi.
    test('switched while the start is on its way, it goes up on the next pass', () async {
      await sharing.start(op, ownerTag: _account);
      answerShared();
      transport.during = (method) async {
        if (method == 'startSharing') await sharing.setAutoAdmit(op, on: true);
      };
      await sync.runOnce();
      transport.during = null;
      expect((await shared.get(op))!.pendingSharing, isNotNull);
      transport.calls.clear();
      await sync.runOnce();
      expect(transport.sharingCalls().map((c) => (c.$1, c.$2['autoAdmit'])), contains(('setAutoAdmit', 'watch')));
      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    test('with no code here and no sharing on LoFi, it starts the sharing under a new code', () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(code: Value(null), pendingSharing: Value(null)));
      await sharing.setAutoAdmit(op, on: true);
      transport.answer = (method, args) => method == 'setAutoAdmit'
          ? {'error': 'Not shared', 'code': 'not_shared'}
          : {
              'sharing': {'state': 'shared'},
              'code': args['code'],
            };
      await sync.runOnce();
      final started = transport.sharingCalls().last;
      expect((started.$1, started.$2['autoAdmit']), ('startSharing', 'watch'));
      final row = (await shared.get(op))!;
      expect((row.code, row.pendingSharing), (started.$2['code'], null));
    });

    // LoFi admits the waiting requests when it hears of the switch (§4.4);
    // with no internet, only this device can, or an early asker waits
    // behind every device that asks after the switch.
    test('turned on, it admits the requests waiting here as viewers; a removed device stays out', () async {
      await sharing.start(op, ownerTag: _account);
      Map<String, dynamic> request(String tag, {bool removed = false}) => {
        'deviceTag': tag,
        'status': 'pending',
        'removed': removed,
        'at': {'status': 100, 'removed': 100},
      };
      await shared.putMember(op, request('c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1'), synced: true);
      await shared.putMember(op, request('c2c2c2c2c2c2c2c2c2c2c2c2c2c2c2c2', removed: true), synced: true);

      await sharing.setAutoAdmit(op, on: false);
      expect((await shared.member(op, 'c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1'))!['status'], 'pending', reason: 'turned off admits nobody');

      await sharing.setAutoAdmit(op, on: true);
      final admitted = (await shared.member(op, 'c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1c1'))!;
      expect((admitted['status'], admitted['level']), ('active', 'watch'));
      expect((await shared.member(op, 'c2c2c2c2c2c2c2c2c2c2c2c2c2c2c2c2'))!['status'], 'pending');
      expect(await shared.unsyncedMembers(op), hasLength(1), reason: 'the admission goes up to LoFi');
    });

    test('beside a rotation, both go up, whichever came first', () async {
      await sharing.start(op, ownerTag: _account);
      for (final rotateFirst in [false, true]) {
        transport.calls.clear();
        await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
        if (rotateFirst) await sharing.rotate(op);
        await sharing.setAutoAdmit(op, on: true);
        if (!rotateFirst) await sharing.rotate(op);
        answerShared();
        await sync.runOnce();
        expect(transport.sharingCalls().map((c) => c.$1), ['rotateJoinCode', 'setAutoAdmit'], reason: rotateFirst ? 'rotated first' : 'switched first');
        expect((await shared.get(op))!.pendingSharing, isNull);
      }
    });

    test("is the owner's alone", () async {
      await shared.put(SharedOperationsCompanion.insert(uuid: op, role: 'member', state: 'shared', learnedFrom: 'lofi'));
      expect(() => sharing.setAutoAdmit(op, on: true), throwsStateError);
    });
  });

  group('ending it', () {
    Future<void> sharedOnLofi() async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null)));
    }

    test('ends here at once: the record says so for the owner\'s other devices, and the code goes off the air', () async {
      await sharedOnLofi();

      await sharing.end(op);

      final record = asQsonMap((await operations.get(op))!.data['sharing'])!;
      expect(record['state'], 'ended');
      expect(record['endedAt'], isA<String>());
      expect((await shared.get(op))!.state, 'ended');
      expect(await shareOnAir(db, op), isNull, reason: 'an ended sharing admits nobody, so its code must not be handed out');
    });

    test('goes up to LoFi under the stamp it was made at, once', () async {
      await sharedOnLofi();
      await sharing.end(op);
      final at = pendingSharingOf((await shared.get(op))!)!.at;
      transport.answer = (method, args) => {
        'sharing': {'state': 'ended'},
        'code': null,
      };

      await sync.runOnce();
      await sync.runOnce();

      expect(transport.sharingCalls().map((c) => (c.$1, c.$2['uuid'], c.$2['at'])), [('endSharing', op, at)]);
      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    test('LoFi answering ended needs nothing more', () async {
      await sharedOnLofi();
      await sharing.end(op);
      transport.answer = (method, args) => {'error': 'Conflict', 'error_status': 409, 'code': 'ended'};

      await sync.runOnce();

      final row = (await shared.get(op))!;
      expect((row.state, row.pendingSharing), ('ended', null));
    });

    test('an end LoFi answers not_shared goes up again with the refresh: a member admitted in the room may still carry the sharing up live', () async {
      await sharing.start(op, ownerTag: _account);
      await sharing.end(op);
      transport.answer = (method, args) =>
          method == 'listSharedOperations' ? {'shared_operations': <Object>[]} : {'error': 'Conflict', 'error_status': 409, 'code': 'not_shared'};

      await sync.runOnce();
      await sync.runOnce();
      expect(transport.sharingCalls(), hasLength(1), reason: 'not once per logged contact');
      expect(pendingSharingOf((await shared.get(op))!)?.call, 'end');

      sync.notifyMembershipChanged();
      await sync.runOnce();
      expect(transport.sharingCalls(), hasLength(2));
    });

    test('an end LoFi still answers not_shared once the carrying window is over needs nothing more', () async {
      await sharing.start(op, ownerTag: _account);
      await sharing.end(op);
      final old = realNowMillis() - SharedOperationSync.unconfirmedMembershipLimit.inMilliseconds - 1;
      await shared.patch(op, SharedOperationsCompanion(pendingSharing: Value(encodePendingSharing((call: 'end', at: old, autoAdmitAt: null)))));
      transport.answer = (method, args) => {'error': 'Conflict', 'error_status': 409, 'code': 'not_shared'};

      await sync.runOnce();

      expect((await shared.get(op))!.pendingSharing, isNull);
    });

    test("an end made on another of the owner's devices, arriving in the record, ends the sharing here too", () async {
      await sharedOnLofi();
      final operation = (await operations.get(op))!;
      await operations.saveData(
        Operation(
          uuid: op,
          data: {
            ...operation.data,
            'sharing': {...asQsonMap(operation.data['sharing'])!, 'state': 'ended'},
          },
        ),
        followRefs: false,
        lifecycleOnly: true,
      );

      await sync.runOnce();

      final row = (await shared.get(op))!;
      expect((row.state, row.pendingSharing), ('ended', null));
      expect(await shareOnAir(db, op), isNull, reason: 'its code would go on admitting devices in the room');
      expect(transport.sharingCalls().map((c) => c.$1), [
        'endSharing',
      ], reason: 'the device that ended it may never sync again, and LoFi would go on admitting members');
    });

    test('any other refusal keeps the end to carry: members would keep logging into a sharing the owner ended', () async {
      await sharedOnLofi();
      await sharing.end(op);
      transport.answer = (method, args) => {'error': 'Bad Gateway', 'error_status': 502};

      await sync.runOnce();

      expect(pendingSharingOf((await shared.get(op))!)?.call, 'end');
    });

    test('an ended sharing ends no further, and a member cannot end it', () async {
      await sharedOnLofi();
      await sharing.end(op);
      expect(() => sharing.end(op), throwsStateError);
      expect(() => sharing.rotate(op), throwsStateError);

      final other = (await operations.create(stationCall: 'KI2D', userTitle: 'Theirs')).uuid;
      await shared.put(SharedOperationsCompanion.insert(uuid: other, role: 'member', state: 'shared', learnedFrom: 'lofi'));
      expect(() => sharing.end(other), throwsStateError);
    });
  });

  group('member rows', () {
    // The owner's devices run no operation round, so a decision made here,
    // or a row taken from a peer, reaches LoFi only by PUT members.
    test("the owner's device carries a changed row up, and LoFi's answer replaces it", () async {
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null), code: Value('K7Q2XM')));
      await shared.putMember(op, {
        'deviceTag': 'dev1',
        'status': 'pending',
        'at': {'status': 1},
      }, synced: true);
      await shared.decideMember(op, 'dev1', {'status': 'active', 'level': 'log'}, writer: {'dev': _me.deviceTag, 'level': 'owner', 'acct': _account});
      transport.answer = (method, args) => method == 'putMember'
          ? {
              'member': {...(args['member'] as Map), 'lastSeenAt': '2026-12-07T00:00:00Z'},
              'refused': <String, Object>{},
            }
          : const {};

      await sync.runOnce();

      final put = transport.calls.where((c) => c.$1 == 'putMember').single.$2;
      expect((put['uuid'], put['deviceTag'], (put['member'] as Map)['status']), (op, 'dev1', 'active'));
      expect(await shared.unsyncedMembers(op), isEmpty);
    });

    test('a refused row waits aside, still to carry, and holds back none of the others', () async {
      // `unknown_device` is LoFi's usual answer for a device it has not
      // heard of yet; thrown, it would keep a removal behind it off LoFi.
      await sharing.start(op, ownerTag: _account);
      await shared.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null), code: Value('K7Q2XM')));
      await shared.putMember(op, {
        'deviceTag': 'dev1',
        'status': 'active',
        'at': {'status': 1},
      }, synced: false);
      await shared.putMember(op, {
        'deviceTag': 'dev2',
        'status': 'active',
        'removed': true,
        'at': {'removed': 1},
      }, synced: false);
      transport.answer = (method, args) => method == 'putMember'
          ? (args['deviceTag'] == 'dev1' ? {'error': 'unknown device', 'error_status': 404} : {'member': args['member'], 'refused': <String, Object>{}})
          : const {};
      await sync.runOnce();
      await sync.runOnce();
      expect(transport.calls.where((c) => c.$1 == 'putMember').map((c) => c.$2['deviceTag']), ['dev1', 'dev2']);
      expect((await shared.unsyncedMembers(op)).map((r) => r['deviceTag']), ['dev1']);
    });

    test('a sharing change LoFi refuses costs the member read nothing', () async {
      await sharing.start(op, ownerTag: _account);
      transport.answer = (method, args) => switch (method) {
        'listSharedOperations' => {'shared_operations': <Object>[]},
        'startSharing' => {'error': 'Not Found', 'error_status': 404},
        _ => const <String, dynamic>{},
      };
      await sync.runOnce();
      expect(transport.calls.where((c) => c.$1 == 'listMembers'), hasLength(1));
    });

    test('an ended sharing sends no rows up', () async {
      await sharing.start(op, ownerTag: _account);
      await shared.putMember(op, {
        'deviceTag': 'dev1',
        'status': 'active',
        'at': {'status': 1},
      }, synced: false);
      transport.answer = (method, args) => method == 'startSharing' ? {'error': 'ended', 'error_status': 409, 'code': 'ended'} : const {};
      await sync.runOnce();
      expect(transport.calls.where((c) => c.$1 == 'putMember'), isEmpty);
    });

    test("a manager's code that cannot be read backs nothing off: the contact sync goes on", () async {
      final theirs = (await operations.create(stationCall: 'K1HQ')).uuid;
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: theirs,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          level: const Value('manage'),
          status: const Value('active'),
        ),
      );
      transport.answer = (method, args) => method == 'getSharing' ? {'error': 'Not Found', 'error_status': 404} : const {};
      await sync.runOnce();
      // Something to carry: a backed-off operation would sit on it.
      db.recordMaker = () => _me;
      await QsosRepository(db).add(theirs, {
        'their': {'call': 'W1AW'},
        'band': '20m',
      });
      final before = transport.calls.where((c) => c.$1 == 'syncSharedOperation').length;
      await sync.runOnce();
      expect(transport.calls.where((c) => c.$1 == 'syncSharedOperation').length, before + 1);
    });

    test("a change to this device's own row heard in the room stands over LoFi's older listing", () async {
      // Until LoFi has the removal, its listing still says active: taken,
      // it would let the removed device write and be served again.
      final theirs = (await operations.create(stationCall: 'K1HQ')).uuid;
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: theirs,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          level: const Value('log'),
          status: const Value('active'),
          removed: const Value(true),
        ),
      );
      await shared.putMember(theirs, {
        'deviceTag': _me.deviceTag,
        'status': 'active',
        'removed': true,
        'at': {'removed': 5},
      }, synced: false);
      transport.answer = (method, args) => method == 'listSharedOperations'
          ? {
              'shared_operations': [
                {
                  'operation': {'uuid': theirs},
                  'permission': {'level': 'log', 'status': 'active', 'removed': false},
                },
              ],
            }
          : const {};
      await sync.runOnce();
      expect((await shared.get(theirs))!.removed, isTrue);
    });

    test("an active manager's device reads the code, since it hands it out too", () async {
      final theirs = (await operations.create(stationCall: 'K1HQ')).uuid;
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: theirs,
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          level: const Value('manage'),
          status: const Value('active'),
        ),
      );
      transport.answer = (method, args) => method == 'getSharing'
          ? {
              'sharing': {'state': 'shared'},
              'code': 'MGR123',
            }
          : const {};
      await sync.runOnce();
      expect((await shared.get(theirs))!.code, 'MGR123');
      expect(transport.calls.where((c) => c.$1 == 'getSharing').single.$2, {'uuid': theirs}, reason: "a member's own route, not the owner's");
    });
  });

  test("another of the owner's devices takes an owner row and the code for a sharing it hears of", () async {
    // The record arrives by account sync or from a peer. Without the row
    // this device admits no member (peer_admission.dart), and without the
    // code it puts nothing on the air.
    final other = await operations.createFromData({
      'stationCall': 'KI2D',
      'sharing': {'state': 'shared', 'ownerTag': _account, 'ownerCall': 'KI2D'},
    });
    await operations.createFromData({
      'stationCall': 'K1HQ',
      'sharing': {'state': 'shared', 'ownerTag': 'someone-else'},
    });
    transport.answer = (method, args) => method == 'getSharing'
        ? {
            'sharing': {'state': 'shared'},
            'code': 'K7Q2XM',
          }
        : const {};
    // One unreadable blob must not stop the rest being found.
    await db.customStatement("INSERT INTO operations (uuid, data, deleted, purged, synced) VALUES ('broken', '{not json', 0, 0, 1)");

    await sync.runOnce();

    final rows = await shared.all();
    expect(rows.map((r) => (r.uuid, r.role, r.code, r.ownerCall)), [(other.uuid, 'owner', 'K7Q2XM', 'KI2D')]);
    final call = transport.sharingCalls().single;
    expect(call.$1, 'getSharing');
    expect(call.$2, {'uuid': other.uuid, 'own': true});
  });

  test('what goes on the air: the code, the title and the owner call, only from the owner or an active manager', () async {
    final code = (await sharing.start(op, ownerTag: _account, ownerCall: 'KI2D'))!;
    expect(await shareOnAir(db, op), PeerShare(operationUuid: op, code: code, title: 'Park', call: 'KI2D'));

    final theirs = (await operations.create(stationCall: 'K1HQ')).uuid;
    Future<void> hold(String level) => shared.put(
      SharedOperationsCompanion.insert(
        uuid: theirs,
        role: 'member',
        state: 'shared',
        learnedFrom: 'lofi',
        level: Value(level),
        status: const Value('active'),
        code: const Value('ABC123'),
      ),
    );
    await hold('edit');
    expect(await shareOnAir(db, theirs), isNull);
    await hold('manage');
    expect((await shareOnAir(db, theirs))?.code, 'ABC123');

    await shared.patch(op, const SharedOperationsCompanion(state: Value('ended')));
    expect(await shareOnAir(db, op), isNull);
  });

  test('a long title is cut short on the air: a beacon that outgrows a datagram is dropped, or refused', () async {
    final long = (await operations.create(stationCall: 'KI2D', userTitle: 'Field Day ' * 30)).uuid;
    await sharing.start(long, ownerTag: _account, ownerCall: 'KI2D');
    expect((await shareOnAir(db, long))!.title, hasLength(60));
  });
}
