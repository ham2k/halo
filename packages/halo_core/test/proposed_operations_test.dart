// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

class _Settings extends SyncSettings {
  @override
  bool enabled = true;

  @override
  Map<String, dynamic> state = {'lastSyncAccountUUID': 'acct-1', 'completedFullSync': true, SyncEngine.tombstoneRewindKey: true};

  @override
  Future<void> setState(Map<String, dynamic> next) async => state = next;
}

/// An operations repository whose first read fails, as a closed or locked
/// database would.
class _FlakyOperations extends OperationsRepository {
  _FlakyOperations(super.db);

  bool fail = true;

  @override
  Future<Operation?> get(String uuid) {
    if (fail) {
      fail = false;
      throw StateError('database unavailable');
    }
    return super.get(uuid);
  }
}

const _account = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
const _other = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';

void main() {
  late HaLoDatabase db;
  late OperationsRepository operations;
  late SyncEngine engine;
  late ProposedOperations proposed;
  late List<ProposedOperation> asked;
  late List<List<String>> uploads;
  late Map<String, dynamic> Function() answer;
  Future<void> taken = Future.value();

  ProposedOperations launch() => ProposedOperations(operations: operations, onAsk: asked.add);

  Map<String, dynamic> listing(String uuid, {bool held = false}) => {
    'uuid': uuid,
    'title': 'Field Day',
    'stationCall': 'W1AW',
    'held': held,
    'sharing': true,
    'qsos': 12,
    'members': 2,
  };

  Future<void> round() async {
    await engine.runOneRound();
    await taken;
  }

  setUp(() {
    // A linked owner's device: what account sync carries is judged by the
    // shared operation's owner tag against this account's.
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => (deviceTag: 'cccccccccccccccccccccccccccccccc', accountTag: _account);
    operations = OperationsRepository(db);
    asked = [];
    uploads = [];
    answer = () => {
      'account': const {'uuid': 'acct-1'},
    };
    proposed = launch();
    engine = SyncEngine(
      operations: operations,
      qsos: QsosRepository(db),
      settings: _Settings(),
      transport: (hook, args) async {
        if (hook == Hooks.syncTransportSync) {
          uploads.add([for (final o in (args['operations'] as List? ?? const [])) (o as Map)['uuid'] as String]);
        }
        return answer();
      },
      onProposedOperations: (entries) => taken = proposed.take(entries),
    );
  });

  tearDown(() async {
    engine.dispose();
    await db.close();
  });

  test('an operation this device holds goes up again, once a launch, without asking', () async {
    // Its upload is the confirmation, and the log is the owner's already, so
    // there is nothing to ask. LoFi lists it every round until it can take
    // everything, and re-uploading on each would send the log every few
    // seconds for as long as something waits.
    final op = await operations.create(stationCall: 'W1AW');
    await round();
    expect(uploads.last, [op.uuid], reason: 'sanity: a new operation goes up once');
    expect(await operations.hasUnsynced(), isFalse);

    answer = () => {
      'account': const {'uuid': 'acct-1'},
      'proposed_operations': [listing(op.uuid, held: true)],
    };
    await round();
    await round();
    await round();

    expect([for (final u in uploads.skip(1)) u.contains(op.uuid)], [false, true, false], reason: 'listed, then uploaded on the next round, then left alone');
    expect(asked, isEmpty);
  });

  test('one this device does not hold is asked about once a launch, and again at the next', () async {
    answer = () => {
      'account': const {'uuid': 'acct-1'},
      'proposed_operations': [listing('op-away')],
    };
    await round();
    await round();

    expect(asked, hasLength(1), reason: 'Not now waits for the next launch, not the next round');
    expect(asked.single, (uuid: 'op-away', title: 'Field Day', stationCall: 'W1AW', qsos: 12, members: 2));
    expect(await operations.get('op-away'), isNull, reason: 'nothing is taken until the operator accepts');

    proposed = launch();
    await round();
    expect(asked, hasLength(2));
  });

  test('one LoFi holds is not asked about: the pull brings it, and then it goes up', () async {
    // Asking would show the operator a log that is already theirs and on its
    // way here, and an answer of Not now would stop it confirming until the
    // next launch. A backfill may bring it rounds after LoFi first lists it.
    final record = {'uuid': 'op-lofi', 'stationCall': 'W1AW', 'updatedAtMillis': 1000, 'syncedAtMillis': 1000};
    var pulled = false;
    answer = () => {
      'account': const {'uuid': 'acct-1'},
      'proposed_operations': [listing('op-lofi', held: true)],
      if (pulled) 'operations': [record],
    };
    await round();
    expect(asked, isEmpty);
    expect(await operations.get('op-lofi'), isNull, reason: 'sanity: not here yet');

    pulled = true;
    await round();
    await round();
    expect(asked, isEmpty);
    expect(uploads.last, ['op-lofi']);
  });

  test('one this device holds deleted is neither uploaded nor asked about', () async {
    // LoFi confirms nothing into a deleted log, so an upload would change
    // nothing, and the operator chose to delete it.
    final op = await operations.create(stationCall: 'W1AW');
    await operations.softDelete(op.uuid);
    await round();
    answer = () => {
      'account': const {'uuid': 'acct-1'},
      'proposed_operations': [listing(op.uuid, held: true)],
    };
    await round();
    await round();

    expect([for (final u in uploads.skip(1)) u], [isEmpty, isEmpty]);
    expect(asked, isEmpty);
  });

  Map<String, dynamic> kept({String owner = _account}) => {
    'uuid': 'op-away',
    'operation': {
      'stationCall': 'W1AW',
      'title': 'Field Day',
      'updatedAtMillis': 1000,
      'sharing': {'state': 'shared', 'ownerTag': owner, 'ownerCall': 'W1AW'},
    },
    'qsos': [
      {'uuid': 'q1'},
    ],
  };

  test('accepting takes the operation the members kept, and the next round uploads it', () async {
    // A member's copy carries its sharing, and account sync carries only
    // this account's shared operations: an Accept stored any other way
    // closes the dialog and confirms nothing.
    expect(await proposed.accept(kept()), isTrue);
    expect((await operations.get('op-away'))?.data['title'], 'Field Day');

    await round();
    expect(uploads.last, ['op-away'], reason: 'the upload is what confirms it');
  });

  test("another account's operation never goes up in this one's account sync", () async {
    await proposed.accept(kept(owner: _other));
    await round();
    expect(uploads.last, isEmpty);
  });

  test('accepting one this device took meanwhile still uploads it', () async {
    // The pull or a peer brought it clean while the dialog was open; the
    // merge skips the older copy, and without the upload nothing confirms.
    await operations.mergeFromSync([
      {...kept()['operation'] as Map<String, dynamic>, 'uuid': 'op-away', 'updatedAtMillis': 2000, 'syncedAtMillis': 2000},
    ]);
    expect(await operations.hasUnsynced(), isFalse, reason: 'sanity: held clean');

    expect(await proposed.accept(kept()), isTrue);
    await round();
    expect(uploads.last, ['op-away']);
  });

  test('a read that fails is asked about again, not left for the next launch', () async {
    final flaky = _FlakyOperations(db);
    final asks = <ProposedOperation>[];
    final once = ProposedOperations(operations: flaky, onAsk: asks.add);
    final entries = [listing('op-away')];

    await expectLater(once.take(entries), throwsStateError);
    await once.take(entries);
    expect(asks, hasLength(1));
  });

  test('what members kept that could not be shown is asked about again', () async {
    // Not now, after seeing it, waits for the next launch; a dialog that
    // could not read it gave the operator nothing to decline.
    final entries = [listing('op-away')];
    await proposed.take(entries);
    await proposed.take(entries);
    expect(asked, hasLength(1));

    proposed.askAgain('op-away');
    await proposed.take(entries);
    expect(asked, hasLength(2));
  });

  test('a proposal with no operation record has nothing to accept', () async {
    // Contacts alone: uploading anything under that uuid would make an
    // empty log LoFi then confirms into.
    expect(await proposed.accept({'uuid': 'op-away', 'operation': null, 'qsos': const []}), isFalse);
    expect(await operations.get('op-away'), isNull);
  });
}
