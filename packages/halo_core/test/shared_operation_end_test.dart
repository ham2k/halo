// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A membership's end on a member's device (docs/design/shared-operations.md
// §6.7). The traps: a purge that runs while LoFi still lacks a contact only
// this device holds, which loses it for good; a purge that tombstones or
// syncs anything, which would delete the owner's log on every device; a
// purge under an open view, or before the copy offer is answered; the owner's
// own device purging its log when the sharing ends; and a listing taken
// before LoFi heard of the purge bringing the operation back.

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _me = (deviceTag: 'a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1', accountTag: 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2');
const _owner = 'd4d4d4d4d4d4d4d4d4d4d4d4d4d4d4d4';

class _Settings extends SyncSettings {
  @override
  bool enabled = true;

  @override
  Map<String, dynamic> state = {};

  @override
  Future<void> setState(Map<String, dynamic> next) async => state = next;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;
  late SharedOperationsRepository shared;
  late _Settings settings;
  late SharedOperationSync sync;
  late List<(String, Map<String, dynamic>)> calls;
  late Map<String, dynamic> Function(String method, Map<String, dynamic> args) answer;
  late Set<String> open;
  late List<SharedOperationEnding> offers;
  late List<SharedOperationEnding> purges;
  late List<Object> errors;
  late bool endings;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => _me;
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    shared = SharedOperationsRepository(db);
    settings = _Settings();
    calls = [];
    answer = (_, _) => const {};
    open = {};
    offers = [];
    purges = [];
    errors = [];
    endings = true;
    sync = SharedOperationSync(
      db: db,
      operations: operations,
      qsos: qsos,
      transport: (hook, args) async {
        calls.add((hook.method, args));
        return answer(hook.method, args);
      },
      settings: settings,
      isOpen: open.contains,
      onCopyOffer: offers.add,
      onPurged: purges.add,
      onError: (e, _, {context}) => errors.add(e),
      endingsEnabled: () => endings,
    );
  });
  tearDown(() async {
    sync.dispose();
    await db.close();
  });

  /// A member's operation, held here with [state], [status] and [removed]
  /// and a [copy] offer, holding one contact LoFi already has, and one it
  /// lacks for each of [pendingBands], added to [unsynced].
  Future<Operation> member({
    String state = 'ended',
    String status = 'active',
    bool removed = false,
    String? copy,
    String role = 'member',
    List<String> pendingBands = const [],
    List<Qso>? unsynced,
    String title = 'Field Day',
    String? userTitle,
  }) async {
    final operation = await operations.createFromData({
      'title': title,
      'userTitle': ?userTitle,
      'stationCall': 'KI2D',
      'sharing': {'state': state, 'ownerTag': _owner},
    });
    final contact = await qsos.add(operation.uuid, {'band': '20m'});
    await qsos.markSynced([contact]);
    for (final band in pendingBands) {
      unsynced?.add(await qsos.add(operation.uuid, {'band': band}));
    }
    await db
        .into(db.sharedOperations)
        .insert(
          SharedOperationsCompanion.insert(
            uuid: operation.uuid,
            role: role,
            state: state,
            learnedFrom: 'lofi',
            level: Value(role == 'member' ? 'log' : null),
            status: Value(role == 'member' ? status : null),
            removed: Value(removed),
            copy: Value(copy),
          ),
        );
    await operations.markSynced([operation]);
    await shared.putMember(operation.uuid, {'deviceTag': _me.deviceTag, 'status': status}, synced: true);
    await db.into(db.peerCursors).insert(PeerCursorsCompanion.insert(peerDeviceId: 'peer', operationUuid: operation.uuid));
    await db.into(db.peerEvents).insert(PeerEventsCompanion.insert(operationUuid: operation.uuid, kind: 'qso', recordUuid: contact.uuid, data: '{}'));
    return operation;
  }

  Future<bool> held(Operation operation) async => (await operations.byUuids([operation.uuid])).isNotEmpty || await shared.get(operation.uuid) != null;

  Future<int> contactsOf(Operation operation) async => (await (db.select(db.qsos)..where((q) => q.operation.equals(operation.uuid))).get()).length;

  List<String> methods() => [for (final (m, _) in calls) m];

  test('an ended operation is purged from this device, all of it and nothing else, and only LoFi hears of it', () async {
    final ended = await member();
    final other = await member(state: 'shared');

    await sync.runOnce();

    expect(await held(ended), isFalse);
    expect(await contactsOf(ended), 0, reason: 'a contact left behind outlives its operation in every call history');
    expect(await shared.watchMembers(ended.uuid).first, isEmpty);
    expect(await (db.select(db.peerCursors)..where((c) => c.operationUuid.equals(ended.uuid))).get(), isEmpty);
    expect(await (db.select(db.peerEvents)..where((e) => e.operationUuid.equals(ended.uuid))).get(), isEmpty);
    // Another operation's peer state is its own, and stays.
    expect(await held(other), isTrue);
    expect(await (db.select(db.peerCursors)..where((c) => c.operationUuid.equals(other.uuid))).get(), hasLength(1));
    expect(await (db.select(db.peerEvents)..where((e) => e.operationUuid.equals(other.uuid))).get(), hasLength(1));
    // Not a tombstone: the log is still its owner's, and nothing of the purge
    // may reach account sync or a round.
    expect(await operations.unsyncedBatch(10), isEmpty);
    expect(methods().where((m) => m != 'listSharedOperations' && m != 'syncSharedOperation'), ['leaveSharedOperation']);
    expect(calls.firstWhere((c) => c.$1 == 'leaveSharedOperation').$2, {'uuid': ended.uuid, 'purged': true});
    final purge = purges.single;
    expect((purge.uuid, purge.title, purge.why), (ended.uuid, 'Field Day', 'ended'));
    expect(purge.lost, isEmpty);
  });

  test("a contact LoFi lacks holds the purge until a round has carried it up", () async {
    final unsynced = <Qso>[];
    final operation = await member(pendingBands: ['40m'], unsynced: unsynced);
    final mine = unsynced.single;
    answer = (method, _) => method == 'syncSharedOperation' ? const {'error': 'Unavailable', 'error_status': 503} : const {};

    await sync.runOnce();
    expect(await held(operation), isTrue, reason: 'purged now, the contact exists nowhere');

    answer = (_, _) => const {'success': true};
    await sync.runOnce();
    final sent = [
      for (final (m, args) in calls)
        if (m == 'syncSharedOperation')
          for (final q in ((args['payload'] as Map)['qsos'] as List? ?? const [])) (q as Map)['uuid'],
    ];
    expect(sent, contains(mine.uuid));
    expect(await held(operation), isFalse);
  });

  test('after a 404, the operation waits until a round has carried its record, then goes', () async {
    final operation = await member();
    settings.state = {
      SharedOperationSync.stateKey: {
        operation.uuid: {SharedOperationSync.unknownToLofiKey: true},
      },
    };
    answer = (method, _) => method == 'syncSharedOperation' ? const {'error': 'Unavailable', 'error_status': 503} : const {};

    await sync.runOnce();
    expect(await held(operation), isTrue, reason: 'LoFi may hold nothing of the log but what this device carries');

    answer = (_, _) => const {'success': true};
    await sync.runOnce();
    final carried = [
      for (final (m, args) in calls)
        if (m == 'syncSharedOperation') ((args['payload'] as Map)['operations'] as List?)?.length ?? 0,
    ];
    expect(carried.last, 1);
    expect(await held(operation), isFalse);
  });

  test('a removed device, which LoFi always answers 404, hands over what it holds and then goes', () async {
    final unsynced = <Qso>[];
    final operation = await member(state: 'shared', removed: true, pendingBands: ['40m'], unsynced: unsynced);
    // LoFi's intake answer to a device with no live grant (§4.4): what it
    // took or proposed, never a success.
    answer = (method, args) {
      if (method != 'syncSharedOperation') return const {};
      final payload = args['payload'] as Map;
      return {
        'error': 'Not found',
        'error_status': 404,
        'taken': {
          'qsos': [for (final q in (payload['qsos'] as List? ?? const [])) (q as Map)['uuid']],
          'members': const [],
        },
        'proposed': {'operation': payload['operations'] != null, 'sharing': false, 'qsos': const [], 'members': const []},
      };
    };

    for (var i = 0; i < 3 && await held(operation); i++) {
      await sync.runOnce();
    }

    expect(await held(operation), isFalse, reason: 'every round is a 404: a purge waiting for a success waits forever');
    expect(purges.single.why, 'removed');
    expect(errors, isEmpty, reason: 'LoFi took the contact');
  });

  test('an open operation stays, read-only, and is purged once it closes', () async {
    final operation = await member();
    open.add(operation.uuid);

    await sync.runOnce();
    expect(await held(operation), isTrue);

    open.clear();
    await sync.runOnce();
    expect(await held(operation), isFalse);
  });

  test('closing the view a purge waits on starts a pass; closing any other starts none', () async {
    final operation = await member();
    open.add(operation.uuid);
    sync.start();
    for (var i = 0; i < 50 && !sync.waitsOnClose(operation.uuid); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    expect(sync.waitsOnClose(operation.uuid), isTrue);
    expect(await held(operation), isTrue);
    open.clear();
    calls.clear();

    sync.notifyClosed('another');
    await Future<void>.delayed(SyncEngine.debounceDelay * 3);
    expect(calls, isEmpty, reason: 'every view closed would otherwise cost a pass');
    expect(sync.waitsOnClose(operation.uuid), isTrue);

    sync.notifyClosed(operation.uuid);
    // A timer fires late, never early: wait on the outcome, not the delay.
    for (var i = 0; i < 50 && await held(operation); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    expect(await held(operation), isFalse);
  });

  test('the copy is offered once, and the operation waits for the answer; taken, it is purged', () async {
    final operation = await member(copy: 'eligible');
    answer = (method, _) => method == 'copySharedOperation' ? const {'copy': {}} : const {};

    await sync.runOnce();
    await sync.runOnce();
    expect(offers, [(uuid: operation.uuid, title: 'Field Day', why: 'ended', lost: const <String>[])]);
    expect(await held(operation), isTrue);

    expect(await sync.takeCopy(operation.uuid), isNull);
    expect(methods(), contains('copySharedOperation'));
    expect((await shared.get(operation.uuid))?.copy, 'taken');
    await sync.runOnce();
    expect(await held(operation), isFalse);
  });

  test('a declined copy is purged too', () async {
    final operation = await member(copy: 'eligible');
    await sync.runOnce();

    await sync.declineCopy(operation.uuid);
    await sync.runOnce();

    expect(await held(operation), isFalse);
    expect(methods(), isNot(contains('copySharedOperation')));
  });

  test('a copy refused for now leaves the offer standing', () async {
    final operation = await member(copy: 'eligible');
    answer = (method, _) => method == 'copySharedOperation' ? const {'error': 'Service Unavailable', 'error_status': 503} : const {};

    expect(await sync.takeCopy(operation.uuid), 'unexpected');
    await sync.runOnce();

    expect(await held(operation), isTrue);
  });

  test('a copy refused before LoFi sees the end leaves the offer standing: the end is on its way', () async {
    final operation = await member(copy: 'eligible');
    answer = (method, _) => method == 'copySharedOperation' ? const {'error': 'Forbidden', 'error_status': 403, 'code': 'not_ended'} : const {};

    expect(await sync.takeCopy(operation.uuid), 'not_ended');
    await sync.runOnce();

    expect(await held(operation), isTrue);
  });

  test('a copy refused for want of an account keeps the log: signing in and asking again still gets it', () async {
    final operation = await member(copy: 'eligible');
    answer = (method, _) => method == 'copySharedOperation' ? const {'error': 'Unauthorized', 'error_status': 401, 'code': 'no_account'} : const {};

    expect(await sync.takeCopy(operation.uuid), 'no_account');
    await sync.runOnce();

    expect(await held(operation), isTrue);
  });

  for (final code in SharedOperationEnd.lastingCopyRefusals) {
    test('a copy refused as $code counts as declined: asking again would hold the log here forever', () async {
      final operation = await member(copy: 'eligible');
      answer = (method, _) => method == 'copySharedOperation' ? {'error': 'Forbidden', 'error_status': 403, 'code': code} : const {};

      expect(await sync.takeCopy(operation.uuid), code);
      await sync.runOnce();

      expect(await held(operation), isFalse);
    });
  }

  test('a removed device is offered no copy, and purges', () async {
    final operation = await member(state: 'shared', removed: true, copy: 'eligible');

    await sync.runOnce();

    expect(offers, isEmpty);
    expect(purges.single.why, 'removed');
    expect(await held(operation), isFalse);
  });

  test('a removal heard in the room holds the purge until LoFi has it', () async {
    final operation = await member(state: 'shared', removed: true);
    await shared.putMember(operation.uuid, {'deviceTag': _me.deviceTag, 'status': 'active', 'removed': true}, synced: false);
    answer = (method, _) => method == 'syncSharedOperation' ? const {'error': 'Unavailable', 'error_status': 503} : const {};

    await sync.runOnce();
    expect(await held(operation), isTrue, reason: 'purged now, LoFi would go on serving the removed device');

    answer = (method, args) => method == 'syncSharedOperation' ? {'members': (args['payload'] as Map)['members']} : const {};
    await sync.runOnce();
    expect(await held(operation), isFalse);
  });

  test('a device that left purges', () async {
    final operation = await member(state: 'shared', status: 'left');

    await sync.runOnce();

    expect(purges.single.why, 'left');
    expect(await held(operation), isFalse);
  });

  test("the owner's device keeps its log when the sharing ends", () async {
    final operation = await member(role: 'owner');

    await sync.runOnce();

    expect(await held(operation), isTrue);
    expect(methods(), isNot(contains('leaveSharedOperation')));
  });

  test('a live membership is never purged', () async {
    final operation = await member(state: 'shared');

    await sync.runOnce();

    expect(await held(operation), isTrue);
  });

  test("after a 410, a change to a contact LoFi held died with the log, and one LoFi cannot read goes with the purge, counted in its notice", () async {
    final unsynced = <Qso>[];
    final operation = await member(state: 'shared', pendingBands: ['40m', '15m'], unsynced: unsynced);
    final [edited, unreadable] = unsynced;
    await db.customStatement("UPDATE qsos SET data = json_set(data, '\$.syncedAtMillis', 1) WHERE uuid = ?", [edited.uuid]);
    answer = (method, _) => method == 'syncSharedOperation'
        ? {
            'error': 'Gone',
            'error_status': 410,
            'code': 'deleted',
            'errors': {
              'qsos': {
                unreadable.uuid: [
                  {'error': 'unreadable'},
                ],
              },
            },
          }
        : const {};

    await sync.runOnce();
    await sync.runOnce();

    expect(await held(operation), isFalse);
    expect(purges.single.lost, [unreadable.uuid], reason: 'LoFi held the edited contact; only the edit is lost');
    expect(errors, isEmpty, reason: 'the purge notice tells of the loss; a generic error on top would say it twice');
  });

  test('a contact LoFi never held holds the purge however often it is refused, outside a 410', () async {
    final unsynced = <Qso>[];
    final operation = await member(pendingBands: ['40m'], unsynced: unsynced);
    answer = (method, _) => method == 'syncSharedOperation'
        ? {
            'errors': {
              'qsos': {
                unsynced.single.uuid: [
                  {'error': 'busy'},
                ],
              },
            },
          }
        : const {};

    await sync.runOnce();

    expect(await held(operation), isTrue, reason: 'purged now, the contact exists nowhere');
    expect(errors, isEmpty);
  });

  test('a contact deleted here before LoFi ever had it is no loss: the purge reports nothing', () async {
    final unsynced = <Qso>[];
    final operation = await member(state: 'shared', pendingBands: ['10m'], unsynced: unsynced);
    await qsos.softDelete(unsynced.single);
    await shared.patch(operation.uuid, const SharedOperationsCompanion(state: Value('ended')));
    answer = (method, _) => method == 'syncSharedOperation'
        ? {
            'errors': {
              'qsos': {
                unsynced.single.uuid: [
                  {'error': 'ended'},
                ],
              },
            },
          }
        : const {};

    await sync.runOnce();

    expect(await held(operation), isFalse);
    expect(errors, isEmpty);
    expect(purges.single.lost, isEmpty);
  });

  test('a request pending when the sharing ended goes, and nothing is said of it', () async {
    final operation = await member(status: 'pending');

    await sync.runOnce();

    expect(await held(operation), isFalse);
    expect(purges, isEmpty, reason: 'it never held the log');
  });

  test('the operation is named as on the air: the operator\'s own title first', () async {
    final operation = await member(copy: 'eligible', userTitle: 'Field Day West');

    await sync.runOnce();

    expect(offers.single.title, 'Field Day West');
    expect(operation.uuid, offers.single.uuid);
  });

  test('where endings are not acted on, the operation stays and nothing is said', () async {
    final ended = await member(copy: 'eligible');
    final removed = await member(state: 'shared', removed: true);
    endings = false;

    await sync.runOnce();

    expect(await held(ended), isTrue);
    expect(await held(removed), isTrue);
    expect([...offers, ...purges], isEmpty);
  });

  test('a purge LoFi could not be told of, thrown or refused, is told again, and the listing goes on', () async {
    final purged = await member();
    final listedAfter = await member(state: 'shared');
    var throwing = true;
    answer = (method, _) => method == 'leaveSharedOperation' ? throw StateError('host reloading') : const {};
    await sync.runOnce();
    expect(await held(purged), isFalse);

    answer = (method, _) => switch (method) {
      'leaveSharedOperation' when throwing => throw StateError('host reloading'),
      'listSharedOperations' => {
        'shared_operations': [
          for (final (uuid, level) in [(purged.uuid, 'log'), (listedAfter.uuid, 'edit')])
            {
              'operation': {
                'uuid': uuid,
                'sharing': {'state': 'shared', 'ownerTag': _owner},
              },
              'permission': {'level': level, 'status': 'active', 'removed': false},
            },
        ],
      },
      _ => const {},
    };
    await sync.refreshMemberships();
    expect((await shared.get(listedAfter.uuid))?.level, 'edit', reason: 'a throw must not cut the listing short');
    throwing = false;
    await sync.refreshMemberships();
    expect(methods().where((m) => m == 'leaveSharedOperation'), hasLength(3));
  });

  test('joined again after a purge, the new membership is taken from the listing, and LoFi is not told of the old purge', () async {
    final operation = await member();
    answer = (method, _) => method == 'leaveSharedOperation' ? const {'error': 'offline'} : const {};
    await sync.runOnce();
    expect(await held(operation), isFalse);

    await shared.put(
      SharedOperationsCompanion.insert(uuid: operation.uuid, role: 'member', state: 'shared', learnedFrom: 'lofi', status: const Value('pending')),
    );
    calls.clear();
    answer = (method, _) => method == 'listSharedOperations'
        ? {
            'shared_operations': [
              {
                'operation': {
                  'uuid': operation.uuid,
                  'sharing': {'state': 'shared', 'ownerTag': _owner},
                },
                'permission': {'level': 'log', 'status': 'active', 'removed': false},
              },
            ],
          }
        : const {};
    await sync.refreshMemberships();

    expect((await shared.get(operation.uuid))?.status, 'active');
    expect(methods(), isNot(contains('leaveSharedOperation')), reason: 'a late purged: true would end the new grant');
    expect(settings.state[SharedOperationSync.purgedKey], isEmpty);
  });

  test("a listing LoFi made before it heard of the operator's answer keeps the answer", () async {
    for (final answered in ['declined', 'taken']) {
      final operation = await member(copy: answered);
      answer = (method, _) => method == 'listSharedOperations'
          ? {
              'shared_operations': [
                {
                  'operation': {
                    'uuid': operation.uuid,
                    'sharing': {'state': 'ended', 'ownerTag': _owner},
                  },
                  'permission': {'level': 'log', 'status': 'active', 'removed': false},
                  'copy': 'eligible',
                },
              ],
            }
          : const {};
      await sync.refreshMemberships();
      expect((await shared.get(operation.uuid))?.copy, answered);
    }
  });

  test('a purged operation LoFi still lists is not brought back, and LoFi is told again until it stops', () async {
    final operation = await member();
    var listed = true;
    answer = (method, _) => switch (method) {
      'listSharedOperations' when listed => {
        'shared_operations': [
          {
            'operation': {
              'uuid': operation.uuid,
              'sharing': {'state': 'ended', 'ownerTag': _owner},
            },
            'permission': {'level': 'log', 'status': 'active', 'removed': false},
          },
        ],
      },
      'listSharedOperations' => const {'shared_operations': []},
      'leaveSharedOperation' => const {'error': 'offline'},
      _ => const {},
    };

    await sync.runOnce();
    expect(await held(operation), isFalse);
    await sync.refreshMemberships();
    expect(await shared.get(operation.uuid), isNull);
    expect(methods().where((m) => m == 'leaveSharedOperation'), hasLength(2));

    listed = false;
    await sync.refreshMemberships();
    expect(settings.state[SharedOperationSync.purgedKey], isEmpty);
  });
}
