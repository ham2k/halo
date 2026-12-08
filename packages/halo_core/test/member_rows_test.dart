// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Member rows merging field by field (docs/design/shared-operations.md §4.3),
// as LoFi's `MemberRow#offer_member_change` merges them. A rule judged
// differently here than there leaves the room and LoFi disagreeing about who
// is in, and the devices of the room disagreeing among themselves in
// whatever order changes reach them.

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _owner = 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2';
const _ownerDevice = 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0';
const _manager = 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0';
const _logger = 'd0d0d0d0d0d0d0d0d0d0d0d0d0d0d0d0';
const _now = 1764518400000;

Map<String, String> _owners() => {'dev': _ownerDevice, 'level': 'owner', 'acct': _owner};
Map<String, String> _managers({String saw = 'watch'}) => {'dev': _manager, 'level': 'manage', 'saw': saw};
Map<String, String> _itself({String saw = 'watch'}) => {'dev': _logger, 'level': 'watch', 'saw': saw};

/// The logger's row as it stands: [status] at [level], stamped [at].
Map<String, dynamic> _row({String status = 'active', String level = 'log', bool removed = false, int at = 100, int? closed}) => {
  'deviceTag': _logger,
  'status': status,
  'level': level,
  'removed': removed,
  'at': {'status': at, 'level': at, 'removed': at, 'closed': ?closed},
  'by': <String, dynamic>{},
};

/// A change to [fields] by [writer], stamped [at].
Map<String, dynamic> _change(Map<String, Object?> fields, Map<String, String> writer, {int at = 200}) => {
  'deviceTag': _logger,
  ...fields,
  'at': {for (final f in fields.keys) f: at},
  'by': {for (final f in fields.keys) f: writer},
};

({Map<String, dynamic> row, Map<String, String> refused, bool changed, bool shown}) _offer(Map<String, dynamic>? stored, Map<String, dynamic> incoming) =>
    offerMemberRow(stored, incoming, ownerTag: _owner, nowMillis: _now);

void main() {
  group('each field merges on its own stamp', () {
    test('a later change is taken, an older one is no change at all', () {
      expect(_offer(_row(), _change({'level': 'edit'}, _managers(saw: 'log'))).row['level'], 'edit');
      final older = _offer(_row(at: 300), _change({'level': 'edit'}, _managers(saw: 'log')));
      expect((older.row['level'], older.changed), ('log', false));
      expect(older.refused, isEmpty);
    });

    test('a stamp ahead of this clock counts as now, so a clock running fast cannot pin a value', () {
      final ahead = _offer(_row(), _change({'level': 'edit'}, _managers(saw: 'log'), at: _now + 99999));
      expect((ahead.row['at'] as Map)['level'], _now);
      final later = offerMemberRow(
        ahead.row,
        _change({'level': 'watch'}, _managers(saw: 'edit'), at: _now + 1),
        ownerTag: _owner,
        nowMillis: _now + 10,
      );
      expect(later.row['level'], 'watch', reason: 'a change made after it, by the clock, still wins');
    });

    test('a value this build does not know is refused, from any writer, and costs that field alone', () {
      final offer = _offer(_row(), {
        ..._change({'status': 'banished'}, _owners()),
        'level': 'edit',
        'at': {'status': 200, 'level': 200},
        'by': {'status': _owners(), 'level': _owners()},
      });
      expect(offer.refused, {'status': 'invalid_value'});
      expect(offer.row['level'], 'edit');
    });
  });

  test('a row this device never held, every field of it refused, stays unheld', () {
    // Stored, a status-less row would go up dirty forever, and taken as this
    // device's own it would leave the device no status in its operation.
    final offer = offerMemberRow(null, _change({'status': 'active', 'level': 'watch'}, {'dev': 'lofi', 'level': 'owner'}), ownerTag: _owner, nowMillis: _now);
    expect(offer.changed, isFalse);
    expect(offer.refused, {'status': 'not_owner', 'level': 'not_owner'});
  });

  test('a newer lastSeenAt is shown, and is no change to carry: LoFi keeps it itself', () {
    final offer = _offer(_row(), {'deviceTag': _logger, 'lastSeenAt': '2026-12-07T00:00:00Z'});
    expect((offer.changed, offer.shown, offer.row['lastSeenAt']), (false, true, '2026-12-07T00:00:00Z'));
  });

  group('who decides what', () {
    test('the device itself files a request and leaves, and decides nothing else about itself', () {
      expect(_offer(_row(status: 'left'), _change({'status': 'pending'}, _itself())).row['status'], 'pending');
      expect(_offer(_row(), _change({'status': 'left'}, _itself(saw: 'log'))).row['status'], 'left');
      expect(_offer(_row(), _change({'level': 'manage'}, _itself(saw: 'log'))).refused, {'level': 'not_allowed'});
    });

    test('a manager decides rows below manage, never a manager\'s, never manage, never clears a removal', () {
      expect(_offer(_row(status: 'pending', level: 'watch'), _change({'status': 'active'}, _managers())).row['status'], 'active');
      expect(_offer(_row(), _change({'level': 'manage'}, _managers(saw: 'log'))).refused, {'level': 'owner_only'});
      expect(_offer(_row(level: 'manage'), _change({'level': 'log'}, _managers(saw: 'manage'))).refused, {'level': 'owner_only'});
      expect(_offer(_row(removed: true), _change({'removed': false}, _managers(saw: 'log'))).refused, {'removed': 'owner_only'});
      expect(_offer(_row(), _change({'removed': true}, _managers(saw: 'log'))).row['removed'], isTrue);
    });

    test("owner counts only from the owner's account: a relay cannot pass a member's change off as the owner's", () {
      expect(_offer(_row(), _change({'level': 'manage'}, _owners())).row['level'], 'manage');
      final claimed = _offer(_row(), _change({'level': 'manage'}, {'dev': _manager, 'level': 'owner', 'acct': 'someone-else'}));
      expect(claimed.refused, {'level': 'not_owner'});
    });
  });

  group('the exceptions to last write wins', () {
    test('a removal sticks until the owner clears it, and a removed device changes only its own word', () {
      final removed = _row(status: 'left', removed: true);
      expect(_offer(removed, _change({'status': 'pending'}, _itself(saw: 'log'))).refused, {'status': 'removed'});
      expect(_offer(removed, _change({'call': ' k1abc '}, _itself())).row['call'], 'K1ABC');
      expect(_offer(removed, _change({'removed': false}, _owners())).row['removed'], isFalse);
    });

    test('an approval beats a request the device filed itself, whatever their stamps', () {
      // A device asking again never loses an approval it had not heard of.
      final asked = _offer(_row(status: 'active', at: 300), _change({'status': 'pending'}, _itself(saw: 'log'), at: 400));
      expect(asked.row['status'], 'active');
      expect(_offer(_row(status: 'pending', level: 'watch', at: 400), _change({'status': 'active'}, _managers(), at: 300)).row['status'], 'active');
    });

    test('but not an approval made before the device last left: that one it had heard of', () {
      final approvedEarlier = _offer(_row(status: 'pending', level: 'watch', at: 400, closed: 350), _change({'status': 'active'}, _managers(), at: 300));
      expect(approvedEarlier.row['status'], 'pending');
    });

    test('a request starts again from watch: an approval naming no level restores no manager', () {
      final asked = _offer(_row(status: 'left', level: 'manage'), _change({'status': 'pending'}, _itself()));
      expect(asked.row['level'], 'watch');
      expect((asked.row['at'] as Map).containsKey('level'), isFalse);
    });

    test('leaving or being declined stamps the row closed, and the later closed stamp is kept', () {
      final left = _offer(_row(), _change({'status': 'left'}, _itself(saw: 'log'), at: 500)).row;
      expect((left['at'] as Map)['closed'], 500);
      expect(
        ((_offer(left, {
              ..._change({}, _itself()),
              'at': {'closed': 400},
            }).row)['at']
            as Map)['closed'],
        500,
      );
    });
  });

  group('on this device', () {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    late HaLoDatabase db;
    late SharedOperationsRepository shared;

    setUp(() async {
      db = HaLoDatabase(NativeDatabase.memory());
      shared = SharedOperationsRepository(db);
      await shared.put(SharedOperationsCompanion.insert(uuid: 'op', role: 'owner', state: 'shared', learnedFrom: 'lofi', ownerTag: const Value(_owner)));
      await shared.putMember('op', _row(status: 'pending', level: 'watch'), synced: true);
    });
    tearDown(() => db.close());

    test("a decision here is judged as any other device's, and kept to carry up", () async {
      expect(await shared.decideMember('op', _logger, {'level': 'manage'}, writer: {'dev': _manager, 'level': 'manage'}), {'level': 'owner_only'});
      expect(
        await shared.decideMember('op', _logger, {'status': 'active', 'level': 'log'}, writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _owner}),
        isEmpty,
      );
      final row = (await shared.member('op', _logger))!;
      expect((row['status'], row['level']), ('active', 'log'));
      expect(((row['by'] as Map)['status'] as Map)['saw'], 'watch', reason: 'the level the writer saw, which a receiver judges by');
      expect(await shared.unsyncedMembers('op'), hasLength(1));
    });

    test('a decision made on a clock behind the stamp it replaces still lands', () async {
      // LoFi's clock wrote the stamp; this device's runs behind it.
      await shared.putMember('op', _row(status: 'pending', level: 'watch', at: _now * 2), synced: true);
      expect(await shared.decideMember('op', _logger, {'status': 'declined'}, writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _owner}), isEmpty);
      expect((await shared.member('op', _logger))!['status'], 'declined');
    });

    test('a lastSeenAt from a peer is kept, and the row stays as clean as it was', () async {
      expect(
        await shared.mergeMembers('op', [
          {'deviceTag': _logger, 'lastSeenAt': '2026-12-07T00:00:00Z'},
        ]),
        isFalse,
      );
      expect((await shared.member('op', _logger))!['lastSeenAt'], '2026-12-07T00:00:00Z');
      expect(await shared.unsyncedMembers('op'), isEmpty);
    });

    test("this device's own row, refused whole, leaves what it is to the operation alone", () async {
      db.recordMaker = () => (deviceTag: 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0', accountTag: 'mine');
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: 'm',
          role: 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          status: const Value('active'),
          level: const Value('watch'),
        ),
      );
      await shared.mergeMembers('m', [
        {
          'deviceTag': 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0',
          'status': 'active',
          'at': {'status': 1},
          'by': {
            'status': {'dev': 'lofi', 'level': 'owner'},
          },
        },
      ]);
      final row = (await shared.get('m'))!;
      expect((row.status, row.level), ('active', 'watch'));
      expect(await shared.member('m', 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0'), isNull);

      // Its callsign alone, which anyone carries: a row with no status yet.
      await shared.mergeMembers('m', [
        {
          'deviceTag': 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0',
          'call': 'K1ME',
          'at': {'call': 1},
        },
      ]);
      expect((await shared.get('m'))!.status, 'active', reason: 'a row that says no status says nothing about it');
    });

    test("the owner is read from the operation's record when the row does not say", () async {
      final operation = await OperationsRepository(db).createFromData({
        'stationCall': 'KI2D',
        'sharing': {'state': 'shared', 'ownerTag': 'from-record'},
      });
      await shared.put(SharedOperationsCompanion.insert(uuid: operation.uuid, role: 'member', state: 'shared', learnedFrom: 'lofi'));
      expect(await shared.ownerTagOf(operation.uuid), 'from-record');
    });

    test("rows from a peer merge field by field, and what changed is kept to carry up", () async {
      expect(
        await shared.mergeMembers('op', [
          _change({'status': 'active', 'level': 'log'}, _managers()),
        ]),
        isTrue,
      );
      expect((await shared.member('op', _logger))!['status'], 'active');
      expect(
        await shared.mergeMembers('op', [
          _change({'status': 'active'}, _managers(), at: 150),
        ]),
        isFalse,
        reason: 'already held',
      );
    });
  });
}
