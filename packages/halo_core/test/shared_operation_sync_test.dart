// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Shared operations' sync (docs/design/shared-operations.md §6.3, §6.5). The
// traps: account sync carrying a member's operation into the member's own
// account, where it becomes a second copy of someone else's log; a
// per-operation round moving the account's cursor, so the account's next
// pull skips or re-walks its own history; a viewer pushing what LoFi will
// only refuse; and a membership change LoFi reports never reaching
// `SharedOperations`, which the write gate reads.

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
  Map<String, dynamic> state = {SyncEngine.tombstoneRewindKey: true, 'lastSyncAccountUUID': 'acct', 'completedFullSync': true};

  @override
  Future<void> setState(Map<String, dynamic> next) async => state = next;
}

/// [inner] with each write of the sync state counted.
class _CountingSettings extends SyncSettings {
  _CountingSettings(this.inner, this.onWrite);
  final _Settings inner;
  final void Function() onWrite;

  @override
  bool get enabled => inner.enabled;

  @override
  Map<String, dynamic> get state => inner.state;

  @override
  Future<void> setState(Map<String, dynamic> next) async {
    onWrite();
    await inner.setState(next);
  }
}

class _Transport {
  final calls = <(String, Map<String, dynamic>)>[];
  Map<String, dynamic> Function(String method, Map<String, dynamic> args) answer = (_, _) => const {};

  Future<Map<String, dynamic>> call(HookRef hook, Map<String, dynamic> args) async {
    calls.add((hook.method, args));
    return answer(hook.method, args);
  }

  List<Map<String, dynamic>> payloadsOf(String method) => [
    for (final (m, args) in calls)
      if (m == method) (args['payload'] as Map<String, dynamic>?) ?? args,
  ];
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;
  late _Settings settings;
  late _Transport transport;
  late SharedOperationSync sync;
  RecordMaker? maker;

  setUp(() {
    maker = _me;
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => maker;
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    settings = _Settings();
    transport = _Transport();
    sync = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings);
  });
  tearDown(() async {
    sync.dispose();
    await db.close();
  });

  /// An operation whose `sharing` names [ownerTag], held here as [role] when
  /// given, at [level].
  Future<Operation> shared({String ownerTag = _owner, String? role = 'member', String level = 'log'}) async {
    final operation = await operations.createFromData({
      'stationCall': 'KI2D',
      'sharing': {'state': 'shared', 'ownerTag': ownerTag},
    });
    if (role != null) {
      await db
          .into(db.sharedOperations)
          .insert(
            SharedOperationsCompanion.insert(
              uuid: operation.uuid,
              role: role,
              state: 'shared',
              learnedFrom: 'lofi',
              level: Value(role == 'member' ? level : null),
              status: Value(role == 'member' ? 'active' : null),
            ),
          );
    }
    return operation;
  }

  group('account sync', () {
    test("never carries another account's shared operation, or a contact of one", () async {
      final theirs = await shared();
      final theirContact = await qsos.add(theirs.uuid, {'band': '20m'});
      final mine = await shared(ownerTag: _me.accountTag, role: 'owner');
      final myContact = await qsos.add(mine.uuid, {'band': '40m'});
      final loose = await qsos.add('', {'band': '15m'});

      final engine = SyncEngine(operations: operations, qsos: qsos, transport: transport.call, settings: settings);
      addTearDown(engine.dispose);
      await engine.runOneRound(smallBatch: true);

      final payload = transport.payloadsOf('sync').single;
      expect([for (final q in payload['qsos'] as List) q['uuid']], unorderedEquals([myContact.uuid, loose.uuid]));
      expect([for (final o in payload['operations'] as List) o['uuid']], [mine.uuid]);
      expect([for (final q in await qsos.unsyncedBatch(10)) q.uuid], isNot(contains(theirContact.uuid)));
    });

    test('goes by the operation as well as the membership', () async {
      // A device that got the log without a grant holds no member row; one
      // whose record has not arrived yet holds no `sharing`. Either alone
      // must keep the log out of this account.
      final noGrant = await shared(role: null);
      final noRecord = await operations.createFromData({'stationCall': 'KI2D'});
      await db
          .into(db.sharedOperations)
          .insert(
            SharedOperationsCompanion.insert(
              uuid: noRecord.uuid,
              role: 'member',
              state: 'shared',
              learnedFrom: 'lofi',
              level: const Value('log'),
              status: const Value('active'),
            ),
          );
      final plain = await operations.createFromData({'stationCall': 'KI2D'});
      await qsos.add(noGrant.uuid, {'band': '20m'});
      await qsos.add(noRecord.uuid, {'band': '20m'});
      final kept = await qsos.add(plain.uuid, {'band': '20m'});

      expect([for (final o in await operations.unsyncedBatch(10)) o.uuid], [plain.uuid]);
      expect([for (final q in await qsos.unsyncedBatch(10)) q.uuid], [kept.uuid]);
    });

    test('tells the account only of what it carries', () async {
      // The pending counts go to LoFi with every account round, as what this
      // account still owes it.
      final theirs = await shared();
      await qsos.add(theirs.uuid, {'band': '20m'});
      expect((await qsos.syncCounts()).pending, 0);
      expect((await operations.syncCounts()).pending, 0);
    });

    test("holds back this account's own shared operation while it cannot tell whose it is", () async {
      // Signed in to no account, or before its data has loaded: no shared
      // operation can be shown to be this account's.
      await shared(ownerTag: _me.accountTag, role: 'owner');
      maker = null;
      expect(await operations.unsyncedBatch(10), isEmpty);
    });
  });

  group('a member operation round', () {
    Future<SharedOperationRow> rowOf(Operation operation) async => (await SharedOperationsRepository(db).get(operation.uuid))!;
    Future<List<String>> pending(Operation operation) async => [
      for (final q in await qsos.unsyncedInOperation(operation.uuid, 10, changedBy: _me.deviceTag)) q.uuid,
    ];
    Map<String, dynamic> pullOf(Map<String, dynamic> payload) =>
        (((payload['meta'] as Map)['sync'] as Map?)?['qsos'] as Map?)?.cast<String, dynamic>() ?? const {};

    test('pushes what this device logged, at log, and pulls under its own cursor', () async {
      final operation = await shared();
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      transport.answer = (method, args) => {
        'success': true,
        'qsos': [
          {'uuid': 'theirs', 'operation': operation.uuid, 'band': '40m', 'updatedAtMillis': 5, 'syncedAtMillis': 7000, 'createdBy': _owner},
        ],
        'meta': {
          'qsos': {'next_cursor': 'c1', 'records_left': 0},
        },
      };

      await sync.syncOperation(await rowOf(operation));

      final payload = transport.payloadsOf('syncSharedOperation').single;
      expect([for (final q in payload['qsos'] as List) q['uuid']], [mine.uuid]);
      expect(payload['operations'], isNull, reason: 'below manage the record is not this device to change');
      expect((payload['meta'] as Map)['inboundSync'], isTrue);
      expect(await pending(operation), isEmpty, reason: 'what LoFi took is marked sent');
      expect((await qsos.getMany(['theirs'])).single.operationUuid, operation.uuid);

      final cursors = (settings.state[SharedOperationSync.stateKey] as Map)[operation.uuid] as Map;
      expect(cursors, {'qsoSince': 7000, 'qsoCursor': 'c1'});
      // The account's own cursor and watermark: a round that moved them would
      // have the account's next pull skip its own history.
      expect(settings.state['latestQSOSyncedAtMillis'], isNull);
      expect(settings.state[SyncEngine.forwardCursorKeys['qsos']], isNull);
    });

    test('carries up what this device logged whatever became of the membership, and never another device\'s change to what LoFi holds', () async {
      // Left behind, a demoted, removed or ended device's contacts would
      // never reach LoFi, and it may be the only device holding them. Another
      // device's change is its maker's to carry, or the owner's devices'
      // (§6.4): LoFi would refuse it from here.
      for (final change in const [
        SharedOperationsCompanion(level: Value('watch')),
        SharedOperationsCompanion(removed: Value(true)),
        SharedOperationsCompanion(state: Value('ended')),
      ]) {
        transport.calls.clear();
        final operation = await shared();
        final mine = await qsos.add(operation.uuid, {'band': '20m'});
        await qsos.mergeFromPeer([
          {
            'uuid': 'relayed-${operation.uuid}',
            'operation': operation.uuid,
            'band': '40m',
            'updatedAtMillis': 3,
            'syncedAtMillis': 2,
            'changedBy': {'dev': _owner, 'level': 'edit', 'at': 3},
          },
        ]);
        await SharedOperationsRepository(db).patch(operation.uuid, change);

        await sync.syncOperation(await rowOf(operation));

        final payload = transport.payloadsOf('syncSharedOperation').single;
        expect([for (final q in payload['qsos'] as List) q['uuid']], [mine.uuid], reason: '$change');
        expect((payload['meta'] as Map)['inboundSync'], change.level.present ? isTrue : isNull, reason: 'pulls only while the membership is live');
      }
    });

    test("a refused change takes LoFi's copy, and is not offered again", () async {
      final operation = await shared();
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      transport.answer = (method, args) => {
        'success': true,
        'errors': {
          'qsos': {
            mine.uuid: [
              {
                'qso': [
                  {'error': 'forbidden'},
                ],
                'current': {...mine.data, 'band': '40m', 'updatedAtMillis': 1},
              },
            ],
          },
        },
      };

      await sync.syncOperation(await rowOf(operation));

      expect((await qsos.getMany([mine.uuid])).single.data['band'], '40m');
      expect(await pending(operation), isEmpty);
    });

    test("another device's contact LoFi never served goes up, and a refusal of it keeps the version held here", () async {
      // A member's device carries up every contact LoFi lacks (§6.4). LoFi
      // refusing one says it holds it already, or its maker may no longer
      // change it; an older copy taken here would undo a fix still on its
      // way from its maker.
      final operation = await shared();
      final theirs = {
        'uuid': 'theirs',
        'operation': operation.uuid,
        'band': '20m',
        'updatedAtMillis': 500,
        'createdBy': 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0',
        'changedBy': {'dev': 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0', 'acct': _owner, 'level': 'edit', 'at': 500},
      };
      await qsos.mergeFromPeer([theirs]);
      transport.answer = (method, args) => {
        'success': true,
        'errors': {
          'qsos': {
            'theirs': [
              {
                'qso': [
                  {'error': 'forbidden'},
                ],
                'current': {...theirs, 'band': '40m', 'updatedAtMillis': 400},
              },
            ],
          },
        },
      };

      await sync.syncOperation(await rowOf(operation));

      expect(transport.payloadsOf(Hooks.syncTransportSyncSharedOperation.method).single['qsos'], [containsPair('uuid', 'theirs')]);
      expect((await qsos.getMany(['theirs'])).single.data['band'], '20m');
      expect(await pending(operation), isEmpty);
    });

    test("a refusal of another device's contact takes LoFi's copy where it won the tie at one stamp", () async {
      // LoFi answers `same_revision` with the version every device keeps
      // (§6.4). Keeping the loser here, marked synced, would leave it past
      // the pull cursor for good, served to every peer this device meets.
      final operation = await shared();
      final loser = {
        'uuid': 'tied',
        'operation': operation.uuid,
        'band': '20m',
        'updatedAtMillis': 500,
        'createdBy': 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0',
        'changedBy': {'dev': 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0', 'acct': _owner, 'level': 'edit', 'at': 500},
      };
      await qsos.mergeFromPeer([loser]);
      transport.answer = (method, args) => {
        'success': true,
        'errors': {
          'qsos': {
            'tied': [
              {
                'qso': [
                  {'error': 'same_revision'},
                ],
                'current': {
                  ...loser,
                  'band': '40m',
                  'changedBy': {'dev': 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0', 'acct': _owner, 'level': 'edit', 'at': 500},
                },
              },
            ],
          },
        },
      };

      await sync.syncOperation(await rowOf(operation));

      expect((await qsos.getMany(['tied'])).single.data['band'], '40m');
      expect(await pending(operation), isEmpty);
    });

    test('a refusal with no copy to take waits aside, and what came after it still goes', () async {
      // Re-offered at the head of every batch, refused contacts would fill it
      // and keep this device's new ones from LoFi for good.
      final operation = await shared();
      final refused = await qsos.add(operation.uuid, {'band': '20m', 'startAtMillis': 1000});
      transport.answer = (method, args) => {
        'success': true,
        'errors': {
          'qsos': {
            refused.uuid: [
              {'error': 'invalid'},
            ],
          },
        },
      };
      await sync.syncOperation(await rowOf(operation));
      final later = await qsos.add(operation.uuid, {'band': '20m', 'startAtMillis': 2000});
      transport.answer = (method, args) => const {'success': true};

      await sync.syncOperation(await rowOf(operation));

      final second = transport.payloadsOf('syncSharedOperation').last;
      expect([for (final q in second['qsos'] as List) q['uuid']], [later.uuid]);
      expect(await pending(operation), [refused.uuid], reason: 'refused, never marked sent');
    });

    test('what a refused round says LoFi took is not carried up again', () async {
      final operation = await shared();
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      transport.answer = (method, args) => {
        'error': 'Not found',
        'error_status': 404,
        'taken': {
          'qsos': [mine.uuid],
        },
      };

      await sync.syncOperation(await rowOf(operation));

      expect(await pending(operation), isEmpty);
    });

    group('after a 404', () {
      // The owner's device may have died before syncing (§6.4): LoFi holds
      // no grant of this device's and maybe nothing of the operation. It
      // learns whose log a round's contacts belong to only from the record's
      // `sharing`, so a round without the record hands over nothing.
      const notFound = {'error': 'Not found', 'error_status': 404};
      List<Object?> carried(Map<String, dynamic> payload) => [for (final o in (payload['operations'] as List?) ?? const []) (o as Map)['uuid']];

      /// The record as the owner last changed it, taken from LoFi: synced,
      /// and not this device's change.
      Future<void> ownersRecord(Operation operation, {String title = 'Field Day'}) async {
        final at = (operation.updatedAtMillis ?? 0) + 1000;
        await operations.mergeFromSync([
          {
            ...operation.data,
            'uuid': operation.uuid,
            'title': title,
            'updatedAtMillis': at,
            'changedBy': {'dev': _owner, 'level': 'owner', 'at': at},
          },
        ]);
      }

      test('every round carries the record and its sharing, whatever the level and whoever changed it, until LoFi answers one', () async {
        final operation = await shared(level: 'watch');
        await ownersRecord(operation);
        // Rounds that go for what they send, whenever the next pull is due.
        Future<void> roundWithARow(String call) async {
          await SharedOperationsRepository(db).putMember(operation.uuid, {'deviceTag': _me.deviceTag, 'call': call}, synced: false);
          await sync.syncOperation(await rowOf(operation));
        }

        // A pull just answered: the next one is a check period away.
        transport.answer = (method, args) => const {'success': true};
        await sync.syncOperation(await rowOf(operation));
        transport.answer = (method, args) => {
          ...notFound,
          'taken': {
            'members': [_me.deviceTag],
          },
        };
        await roundWithARow('KI2D');
        expect(carried(transport.payloadsOf('syncSharedOperation').last), isEmpty);
        transport.answer = (method, args) => notFound;

        // At once, not at the next check.
        await sync.syncOperation(await rowOf(operation));
        final carrying = transport.payloadsOf('syncSharedOperation').last;
        expect(carried(carrying), [operation.uuid]);
        final record = (carrying['operations'] as List).single as Map;
        expect(record['sharing'], containsPair('ownerTag', _owner));
        expect(record['changedBy'], containsPair('dev', _owner));

        transport.answer = (method, args) => const {'success': true};
        await roundWithARow('KI2D');
        expect(carried(transport.payloadsOf('syncSharedOperation').last), [operation.uuid]);
        transport.calls.clear();
        await roundWithARow('N0DEV');
        expect(carried(transport.payloadsOf('syncSharedOperation').single), isEmpty, reason: 'LoFi knows the grant again');
      });

      test('the record rides along with a round, and never costs one of its own', () async {
        final operation = await shared();
        transport.answer = (method, args) => notFound;
        await sync.syncOperation(await rowOf(operation));
        await sync.syncOperation(await rowOf(operation));

        transport.calls.clear();
        await sync.syncOperation(await rowOf(operation));
        expect(transport.calls, isEmpty, reason: 'nothing to send, and the next round not due yet');

        final mine = await qsos.add(operation.uuid, {'band': '20m'});
        await sync.syncOperation(await rowOf(operation));
        final payload = transport.payloadsOf('syncSharedOperation').single;
        expect(carried(payload), [operation.uuid]);
        expect([for (final q in payload['qsos'] as List) q['uuid']], [mine.uuid]);
      });

      test('a membership that is not live asks nothing of LoFi once what it carries is taken', () async {
        // LoFi answers a device with no live grant 404 for good: a record
        // that made rounds of its own would ask every check period, all day.
        final operation = await shared();
        final mine = await qsos.add(operation.uuid, {'band': '20m'});
        await SharedOperationsRepository(db).patch(operation.uuid, const SharedOperationsCompanion(removed: Value(true)));
        transport.answer = (method, args) => notFound;
        await sync.syncOperation(await rowOf(operation));
        transport.answer = (method, args) => {
          ...notFound,
          'taken': {
            'qsos': [mine.uuid],
          },
        };
        await sync.syncOperation(await rowOf(operation));
        expect(carried(transport.payloadsOf('syncSharedOperation').last), [operation.uuid]);

        // A relaunch, which finds every round due at once, as the next check
        // period would.
        transport.calls.clear();
        final relaunched = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings);
        addTearDown(relaunched.dispose);
        await sync.syncOperation(await rowOf(operation));
        await relaunched.syncOperation(await rowOf(operation));
        expect(transport.calls, isEmpty);
      });

      test("a refusal of the carried record leaves the version held here, as for another device's contact", () async {
        // The owner's newer edit, heard in the room, which LoFi has yet to
        // hear of: LoFi's older copy must not write over it.
        final operation = await shared();
        transport.answer = (method, args) => notFound;
        await sync.syncOperation(await rowOf(operation));
        await ownersRecord(operation, title: 'Field Day, renamed');
        transport.answer = (method, args) => {
          'success': true,
          'errors': {
            'operations': {
              operation.uuid: [
                {
                  'error': 'not_allowed',
                  'current': {...operation.data, 'title': 'Field Day'},
                },
              ],
            },
          },
        };
        await sync.syncOperation(await rowOf(operation));
        expect(carried(transport.payloadsOf('syncSharedOperation').last), [operation.uuid]);
        expect((await operations.byUuids([operation.uuid])).single.data['title'], 'Field Day, renamed');
      });

      test('the next launch carries the record from its first round', () async {
        // Forgotten at a restart, each launch's first round would go without
        // it, and LoFi could not place what that round carries.
        final operation = await shared();
        transport.answer = (method, args) => notFound;
        await sync.syncOperation(await rowOf(operation));

        final relaunched = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings);
        addTearDown(relaunched.dispose);
        await relaunched.syncOperation(await rowOf(operation));
        expect(carried(transport.payloadsOf('syncSharedOperation').last), [operation.uuid]);
      });

      test('a membership learned in the room ends once LoFi has not heard of it in 7 days, and not before', () async {
        // Ended early, a member admitted offline loses the log while the
        // owner's device is merely slow to sync; never ended, a device
        // declined in a room it never meets again keeps a log nobody shares.
        Future<String?> stateAfter404(Duration known, {String learnedFrom = 'peer'}) async {
          final operation = await shared();
          await SharedOperationsRepository(db).patch(
            operation.uuid,
            SharedOperationsCompanion(learnedFrom: Value(learnedFrom), unknownToLofiSinceMillis: Value(realNowMillis() - known.inMilliseconds)),
          );
          transport.answer = (method, args) => notFound;
          await sync.syncOperation(await rowOf(operation));
          return (await rowOf(operation)).state;
        }

        expect(await stateAfter404(const Duration(days: 6, hours: 23)), 'shared');
        expect(await stateAfter404(const Duration(days: 7, minutes: 1)), 'ended');
        expect(await stateAfter404(const Duration(days: 30), learnedFrom: 'lofi'), 'shared', reason: 'only a membership LoFi never confirmed');
      });
    });

    test('a log cleared under its cursor is pulled from the start again', () async {
      // A full resync wipes every log, a member's included, and keeps the
      // sync state: from the old cursor, the log would never fill again.
      final operation = await shared();
      settings.state = {
        ...settings.state,
        SharedOperationSync.stateKey: {
          operation.uuid: {'qsoSince': 9000, 'qsoCursor': 'c9'},
        },
      };
      await (db.delete(db.operations)..where((o) => o.uuid.equals(operation.uuid))).go();

      await sync.syncOperation(await rowOf(operation));

      final pull = pullOf(transport.payloadsOf('syncSharedOperation').single);
      expect(pull['syncedSinceMillis'], 0);
      expect(pull.containsKey('cursor'), isFalse);
    });

    test('pages forward as account sync does: a cursor no page names is dropped, and the watermark never moves back', () async {
      final operation = await shared();
      settings.state = {
        ...settings.state,
        SharedOperationSync.stateKey: {
          operation.uuid: {'qsoSince': 5000, 'qsoCursor': 'c1'},
        },
      };
      Map<String, dynamic> page(int syncedAt) => {
        'success': true,
        'qsos': [
          {'uuid': 'q$syncedAt', 'operation': operation.uuid, 'band': '40m', 'updatedAtMillis': syncedAt, 'syncedAtMillis': syncedAt},
        ],
      };
      Map<dynamic, dynamic> cursors() => (settings.state[SharedOperationSync.stateKey] as Map)[operation.uuid] as Map;

      transport.answer = (method, args) => page(6000);
      await sync.syncOperation(await rowOf(operation));
      // One short of the page's last millisecond, which a cursor page may
      // not have finished.
      expect(cursors(), {'qsoSince': 5999});

      // A pull at once, as after a restart, rather than at the next check.
      final restarted = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings);
      addTearDown(restarted.dispose);
      transport.answer = (method, args) => page(4000);
      await restarted.syncOperation(await rowOf(operation));
      expect(transport.payloadsOf('syncSharedOperation').last['meta'], containsPair('inboundSync', true));
      expect(cursors(), {'qsoSince': 5999});
    });

    test('a page that moves nothing writes nothing', () async {
      // Every write of the sync state wakes every settings listener.
      final operation = await shared();
      settings.state = {
        ...settings.state,
        SharedOperationSync.stateKey: {
          operation.uuid: {'qsoSince': 5000},
        },
      };
      var writes = 0;
      final counted = _CountingSettings(settings, () => writes++);
      final quiet = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: counted);
      addTearDown(quiet.dispose);
      transport.answer = (method, args) => const {'success': true};

      await quiet.syncOperation(await rowOf(operation));

      expect(writes, 0);
    });

    test("a cooldown read on a clock ahead of LoFi's still waits", () async {
      final operation = await shared();
      // A plan with no loop delay leaves nothing else between two requests.
      transport.answer = (method, args) => {
        'success': true,
        'cooldown': 'Please wait',
        'cooldown_until': '2000-01-01T00:00:00Z',
        'meta': {
          'flags': {'suggested_sync_loop_delay': 0},
        },
      };

      final wait = await sync.syncOperation(await rowOf(operation));

      expect(wait, greaterThanOrEqualTo(SharedOperationSync.minimumCooldownWait));
    });

    test('one failing operation leaves the others syncing', () async {
      final failing = await shared();
      final working = await shared();
      final mine = await qsos.add(working.uuid, {'band': '20m'});
      transport.answer = (method, args) {
        if (method == 'syncSharedOperation' && args['uuid'] == failing.uuid) throw StateError('500');
        return const {'success': true};
      };

      await sync.runOnce();

      expect(transport.calls.where((c) => c.$1 == 'syncSharedOperation' && c.$2['uuid'] == working.uuid), isNotEmpty);
      expect(await pending(working), isNot(contains(mine.uuid)));
    });

    test('an operation its owner deleted ends the membership', () async {
      final operation = await shared();
      transport.answer = (method, args) => {'error': 'Gone', 'error_status': 410, 'code': 'deleted'};

      await sync.syncOperation(await rowOf(operation));

      final row = await SharedOperationsRepository(db).get(operation.uuid);
      expect(row?.state, 'ended');
      expect(row?.copy, isNull);
    });
  });

  group('memberships', () {
    test("LoFi's listing lands in SharedOperations: a new level, a removal, a new membership", () async {
      final relevelled = await shared();
      transport.answer = (method, args) => {
        'shared_operations': [
          {
            'operation': {
              'uuid': relevelled.uuid,
              'pushChannel': 'operation-1',
              'sharing': {'state': 'shared', 'ownerTag': _owner, 'ownerCall': 'K1ABC'},
            },
            'permission': {'level': 'edit', 'status': 'active', 'removed': false},
          },
          {
            'operation': {
              'uuid': 'new-op',
              'sharing': {'state': 'shared', 'ownerTag': _owner},
            },
            'permission': {'level': null, 'status': 'pending', 'removed': false},
          },
        ],
      };

      await sync.refreshMemberships();

      final repo = SharedOperationsRepository(db);
      expect((await repo.get(relevelled.uuid))?.level, 'edit');
      expect((await repo.get(relevelled.uuid))?.ownerCall, 'K1ABC');
      expect((await repo.get('new-op'))?.status, 'pending');
    });

    test('never turns an operation this account shares into a membership', () async {
      final mine = await shared(ownerTag: _me.accountTag, role: 'owner');
      transport.answer = (method, args) => {
        'shared_operations': [
          {
            'operation': {'uuid': mine.uuid},
            'permission': {'level': 'watch', 'status': 'active'},
          },
        ],
      };

      await sync.refreshMemberships();

      expect((await SharedOperationsRepository(db).get(mine.uuid))?.role, 'owner');
    });

    test("hands on each shared operation's push channel as rows come and go", () async {
      final channels = <Map<String, String>>[];
      final watched = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings, onChannels: channels.add);
      addTearDown(watched.dispose);
      final operation = await shared();
      final entry = {
        'operation': {'uuid': operation.uuid, 'pushChannel': 'operation-1'},
        'permission': {'level': 'log', 'status': 'active'},
      };
      transport.answer = (method, args) => method == 'listSharedOperations'
          ? {
              'shared_operations': [entry],
            }
          : const {};

      await watched.runOnce();
      expect(channels.last, {operation.uuid: 'operation-1'});

      transport.answer = (method, args) => method == 'listSharedOperations'
          ? {
              'shared_operations': [
                {
                  ...entry,
                  'permission': {'level': 'log', 'status': 'active', 'removed': true},
                },
              ],
            }
          : const {};
      // As the removal's push reaches it.
      watched.notifyMembershipChanged();
      await watched.runOnce();
      expect(channels.last, isEmpty, reason: 'a removed device is told nothing more of the operation');
    });

    test('a device holding nothing still hands on its first, empty set', () async {
      // The listening that follows it is how a device hears its first
      // membership at all.
      final channels = <Map<String, String>>[];
      final watched = SharedOperationSync(db: db, operations: operations, qsos: qsos, transport: transport.call, settings: settings, onChannels: channels.add);
      addTearDown(watched.dispose);
      await watched.runOnce();
      expect(channels, [<String, String>{}]);
    });
  });

  test("a revision from a peer reaches onReceived too: the owner's device follows a manager's save however it arrives", () async {
    final received = <Operation>[];
    final watching = OperationsRepository(db, onReceived: (operation) async => received.add(operation));
    await watching.mergeFromPeer([
      {
        'uuid': 'op',
        'stationCall': 'KI2D',
        'updatedAtMillis': 5,
        'changedBy': {'dev': _owner, 'level': 'manage', 'at': 5},
      },
    ]);
    expect([for (final o in received) o.uuid], ['op']);
  });

  test("a merged revision reaches onReceived, so the owner's device can follow a manager's save", () async {
    final received = <Operation>[];
    final watching = OperationsRepository(db, onReceived: (operation) async => received.add(operation));
    await watching.mergeFromSync([
      {
        'uuid': 'op',
        'stationCall': 'KI2D',
        'updatedAtMillis': 5,
        'changedBy': {'dev': _owner, 'level': 'manage', 'at': 5},
      },
    ]);
    expect([for (final o in received) o.uuid], ['op']);
  });
}
