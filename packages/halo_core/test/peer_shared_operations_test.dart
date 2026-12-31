// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation over peer links (docs/design/shared-operations.md
// §6.6): who is admitted by the member list, every change held to its
// maker's level, and what a member's device stores clean. Most tests drive
// one side by hand, so a peer can say exactly what a test needs it to.

import 'dart:async';

import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

import 'support/memory_link.dart';

const _ownerAccount = 'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
const _ownerDevice = 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0';
const _memberAccount = 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';
const _memberDevice = 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0';
const _otherDevice = 'c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0';
const _strangerAccount = 'dddddddddddddddddddddddddddddddd';

class _Device {
  _Device(this.deviceId, {required String deviceTag, required this.accountTag}) {
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => (deviceTag: deviceTag, accountTag: accountTag);
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    outbox = PeerOutbox(db);
    cursors = PeerCursorStore(db);
    groups = PeerGroupStore(db, localDeviceId: deviceId);
    shared = SharedOperationsRepository(db);
  }

  final String deviceId;
  final String accountTag;
  late final HaLoDatabase db;
  late final OperationsRepository operations;
  late final QsosRepository qsos;
  late final PeerOutbox outbox;
  late final PeerCursorStore cursors;
  late final PeerGroupStore groups;
  late final SharedOperationsRepository shared;

  final ephemeral = <PeerMessage>[];
  final states = <PeerSessionState>[];
  final taken = <String>{};

  PeerSession session(
    PeerLink link,
    String? sharing, {
    Set<String> carries = const {},
    PeerShare? share,
    PeerJoinLimit? joinLimit,
    void Function(PeerSession session, String operationUuid, String? title)? onRecoveryOffered,
    int batchLimit = PeerSession.defaultBatchLimit,
  }) => PeerSession(
    link: link,
    localDeviceId: deviceId,
    localDeviceName: deviceId,
    localAccountTag: accountTag,
    localDeviceTag: db.recordMaker!()!.deviceTag,
    sharedOperationUuid: sharing,
    carriedOperations: carries,
    share: share,
    joinLimit: joinLimit,
    outbox: outbox,
    cursors: cursors,
    groups: groups,
    operations: operations,
    qsos: qsos,
    onEphemeral: (_, message) => ephemeral.add(message),
    onChanged: (session) => states.add(session.state),
    onRecoveryOffered: onRecoveryOffered,
    onTaken: (_, _, contacts) => taken.addAll(contacts),
    batchLimit: batchLimit,
  );

  /// This device's row for [uuid]: the owner's, or a member's at [level].
  Future<void> holds(String uuid, {required String role, String level = 'log', String status = 'active', bool removed = false}) => shared.put(
    SharedOperationsCompanion.insert(
      uuid: uuid,
      role: role,
      state: 'shared',
      learnedFrom: 'lofi',
      ownerTag: const Value(_ownerAccount),
      level: Value(role == 'member' ? level : null),
      status: Value(role == 'member' ? status : null),
      removed: Value(removed),
    ),
  );

  Future<void> member(String uuid, String deviceTag, {String level = 'log', String status = 'active', bool removed = false}) =>
      shared.putMember(uuid, {'deviceTag': deviceTag, 'status': status, 'level': level, 'removed': removed}, synced: true);

  Future<void> dispose() => db.close();
}

/// A version of a contact as device [dev] made it at [level], on account
/// [acct], stamped [at].
Map<String, dynamic> _contact(
  String uuid,
  String operation, {
  required String call,
  required int at,
  String? createdBy,
  String? dev,
  String level = 'log',
  String acct = _memberAccount,
  Map<String, dynamic>? event,
}) => {
  'uuid': uuid,
  'operation': operation,
  'their': {'call': call},
  'band': event == null ? '20m' : 'event',
  'mode': 'SSB',
  'startAtMillis': 1000,
  'updatedAtMillis': at,
  'createdBy': ?createdBy,
  'event': ?event,
  if (dev != null) 'changedBy': {'dev': dev, 'acct': acct, 'level': level, 'at': at},
};

void main() {
  late _Device owner;
  late _Device member;
  late String op;

  setUp(() async {
    owner = _Device('owner-laptop', deviceTag: _ownerDevice, accountTag: _ownerAccount);
    member = _Device('member-phone', deviceTag: _memberDevice, accountTag: _memberAccount);
    final created = await owner.operations.createFromData({
      'stationCall': 'K1HQ',
      'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
    });
    op = created.uuid;
    await owner.holds(op, role: 'owner');
    await owner.member(op, _memberDevice);
    await member.operations.mergeFromSync([
      {...(await owner.operations.get(op))!.data, 'uuid': op},
    ]);
    await member.holds(op, role: 'member');
    await member.member(op, _memberDevice);
  });

  tearDown(() async {
    await owner.dispose();
    await member.dispose();
  });

  /// [device]'s session for [op], with a hand-driven peer on the other end
  /// saying hello as [deviceTag] on [accountTag] with [op] open.
  Future<(PeerSession, MemoryLinkPair)> handDriven(
    _Device device, {
    required String? deviceTag,
    required String? accountTag,
    bool paired = false,
    PeerShare? share,
    PeerJoinLimit? joinLimit,
  }) async {
    if (paired) await device.groups.approve(device.accountTag, deviceId: 'peer', name: 'Peer', localName: device.deviceId);
    final links = MemoryLinkPair();
    links.b.inbound.listen((_) {});
    final session = device.session(links.a, op, share: share, joinLimit: joinLimit);
    await session.start();
    links.b.send(PeerMessage.hello(deviceId: 'peer', deviceName: 'Peer', operationUuid: op, accountTag: accountTag, deviceTag: deviceTag).encode());
    if (paired) links.b.send(PeerMessage.trusted().encode());
    await settle();
    return (session, links);
  }

  /// The hand-driven peer answers the catch-up [device] asked for with
  /// [events].
  Future<void> feed(MemoryLinkPair links, List<(String, Map<String, dynamic>)> events, {Set<String> held = const {}}) async {
    links.b.send(
      PeerMessage.eventsBatch(op, [
        for (final (i, (kind, data)) in events.indexed) PeerEventPayload(seq: i + 1, kind: kind, data: data, held: held.contains(data['uuid'])).toJson(),
      ], hasMore: false).encode(),
    );
    await settle();
  }

  Future<Qso?> contact(_Device device, String uuid) async => (await device.qsos.byUuids([uuid])).firstOrNull;

  /// Every record [links]' near side has served.
  List<PeerEventPayload> served(MemoryLinkPair links) => [...links.a.sent.where((m) => m.type == PeerMessageType.events).expand((m) => m.events)];

  /// A refusal to serve still answers with a last, empty batch: silence
  /// would leave the asking side reading "Syncing" for as long as the link
  /// lives.
  void expectDeclined(MemoryLinkPair links) {
    expect(served(links), isEmpty);
    expect(links.a.sent.where((m) => m.type == PeerMessageType.events).map((m) => m.hasMore), [false]);
  }

  group('admission', () {
    test('an active member is admitted with no pairing prompt, and nothing ephemeral rides it', () async {
      // Membership is the confirmation for this operation and for nothing
      // else: pairing would hand the member this station's radios too.
      final (session, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      expect(session.admitted, isTrue);
      // Never, not even on the way: the app asks its operator to pair the
      // moment a session reads needsPairing.
      expect(owner.states, isNot(contains(PeerSessionState.needsPairing)));
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isNotEmpty, reason: "the member's log is asked for");

      links.b.send(PeerMessage.position(latitude: 40, longitude: -74, atMillis: 1).encode());
      await feed(links, [('qso', _contact('q1', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice))]);

      expect((await contact(owner, 'q1'))?.theirCall, 'W1AW');
      expect(owner.ephemeral, isEmpty);
    });

    test('a device outside the member list, on another account, is neither served nor taken from', () async {
      final (session, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount, paired: true);
      expect(session.established, isTrue, reason: 'paired as before');
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isEmpty);

      links.b.send(PeerMessage.catchUp(op, 0).encode());
      await settle();
      expectDeclined(links);
    });

    test("a member's other device on the same account is a stranger to the operation", () async {
      // Access belongs to the device that joined, not to its account (§1).
      await member.outbox.scanNow();
      final (_, links) = await handDriven(member, deviceTag: _otherDevice, accountTag: _memberAccount, paired: true);
      links.b.send(PeerMessage.catchUp(op, 0).encode());
      await settle();
      expectDeclined(links);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isEmpty);
    });

    test("a removed member still hands over what nobody else may hold, and changes nothing", () async {
      // Every contact reaches LoFi as long as some device holding it gets
      // online (§6.4): a removed logger's contacts are taken, its edits not.
      await owner.member(op, _memberDevice, removed: true);
      await owner.qsos.mergeFromPeer([_contact('held', op, call: 'K1ABC', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      links.b.send(PeerMessage.catchUp(op, 0).encode());
      await settle();
      expectDeclined(links);

      await feed(links, [
        ('qso', _contact('new', op, call: 'W1AW', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
        ('qso', _contact('held', op, call: 'K1XYZ', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
      ]);
      expect((await contact(owner, 'new'))?.theirCall, 'W1AW');
      expect((await contact(owner, 'held'))?.theirCall, 'K1ABC');
    });

    test("a member's device whose own row is no longer active still serves the owner's devices, and takes nothing", () async {
      // What LoFi lacks reaches it as long as some device holding it meets
      // one that gets online (§6.7): a removed logger offline in a park
      // still hands its contacts to the owner's laptop.
      await member.qsos.mergeFromPeer([_contact('mine', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
      member.outbox.carried = {op};
      await member.outbox.scanNow();
      await member.holds(op, role: 'member', removed: true);
      final (session, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      expect(session.admitted, isTrue, reason: 'served with no pairing prompt');
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isEmpty, reason: 'takes nothing');

      links.b.send(PeerMessage.catchUp(op, 0).encode());
      await settle();
      expect(served(links).map((e) => e.data['uuid']), contains('mine'));

      await feed(links, [('qso', _contact('pushed', op, call: 'K1ABC', at: 200, dev: _ownerDevice, acct: _ownerAccount, level: 'owner'))]);
      expect(await contact(member, 'pushed'), isNull);
    });

    group('a device out of the operation', () {
      /// [uuid] logged on the member's device, held by LoFi or not.
      Future<void> logged(String uuid, {bool held = false}) async {
        await member.qsos.mergeFromPeer([_contact(uuid, op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
        if (held) await (member.db.update(member.db.qsos)..where((q) => q.uuid.equals(uuid))).write(const QsosCompanion(synced: Value(true)));
        await member.outbox.scanNow();
      }

      setUp(() => member.outbox.carried = {op});

      test('hands over only the contacts LoFi has never held', () async {
        // The rest of the log reaches the room from LoFi or from those still
        // in it, and an edit or a deletion made here would be refused.
        await logged('on-lofi', held: true);
        await logged('lacking');
        await logged('deleted');
        await member.qsos.softDelete((await contact(member, 'deleted'))!);
        await member.outbox.scanNow();
        await member.holds(op, role: 'member', removed: true);
        expect(await member.shared.handingOff(), {
          op: {'lacking'},
        });

        final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
        links.b.send(PeerMessage.catchUp(op, 0).encode());
        await settle();
        expect(served(links).map((e) => (e.kind, e.data['uuid'])), [('qso', 'lacking')]);

        expect(member.taken, isEmpty, reason: 'sent is not taken');
        // Written, and not in the outbox yet: the ack says nothing of it.
        await member.qsos.mergeFromPeer([_contact('unscanned', op, call: 'K1ABC', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
        links.b.send(PeerMessage.ack(op, served(links).single.seq, handOff: true).encode());
        await settle();
        expect(member.taken, {'lacking'});
      });

      test('let back in over the same link, sends what the hand-off left out', () async {
        // The hand-off skips most of the log: gone on from where it ended,
        // the peer would never get the rest from this device.
        await logged('on-lofi', held: true);
        await logged('lacking');
        await member.holds(op, role: 'member', status: 'left');
        final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
        links.b.send(PeerMessage.catchUp(op, 0).encode());
        await settle();
        final handed = served(links).single;

        await member.holds(op, role: 'member');
        await settle();
        // The ack that was still crossing answers nothing sent since: an
        // empty batch in reply would end the catch-up under way.
        final batches = links.a.sent.where((m) => m.type == PeerMessageType.events).length;
        links.b.send(PeerMessage.ack(op, handed.seq, handOff: true).encode());
        await settle();
        expect(links.a.sent.where((m) => m.type == PeerMessageType.events), hasLength(batches));
        expect(served(links).skip(1).map((e) => e.data['uuid']), containsAll(['on-lofi', 'lacking']));
      });

      test('to a peer recovering the operation, sends the whole log and the operation with it', () async {
        await logged('on-lofi', held: true);
        await logged('lacking');
        await member.holds(op, role: 'member', removed: true);
        final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
        links.b.send(PeerMessage.catchUp(op, 0, whole: true).encode());
        await settle();
        expect(served(links).map((e) => e.data['uuid']), unorderedEquals([op, 'on-lofi', 'lacking']));
      });

      test('passes over a full batch LoFi already holds to what follows it', () async {
        // Filtered after the limit, that batch would go out empty and never
        // be acked, and the contact after it would never be asked for.
        for (var i = 0; i < 5; i++) {
          await logged('on-lofi-$i', held: true);
        }
        await logged('lacking');
        await member.holds(op, role: 'member', removed: true);
        final links = MemoryLinkPair();
        links.b.inbound.listen((_) {});
        await member.session(links.a, op, batchLimit: 2).start();
        links.b.send(PeerMessage.hello(deviceId: 'peer', deviceName: 'Peer', operationUuid: op, accountTag: _ownerAccount, deviceTag: _ownerDevice).encode());
        await settle();
        links.b.send(PeerMessage.catchUp(op, 0).encode());
        await settle();
        expect(served(links).map((e) => e.data['uuid']), ['lacking']);
      });

      test('has nothing to hand over once LoFi holds it all', () async {
        await logged('on-lofi', held: true);
        await member.holds(op, role: 'member', removed: true);
        expect(await member.shared.handingOff(), isEmpty);
      });

      test('still in the operation, it is not handing off', () async {
        await logged('lacking');
        expect(await member.shared.handingOff(), isEmpty);
      });
    });

    test('a hand-off moves no cursor, and its ack says it was one', () async {
      // Moved past what the hand-off left out, the cursor would never ask
      // for it once the peer is let back in.
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      links.b.send(
        PeerMessage.eventsBatch(
          op,
          [
            PeerEventPayload(
              seq: 101,
              kind: 'qso',
              data: _contact('a', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice),
            ).toJson(),
          ],
          hasMore: false,
          handOff: true,
        ).encode(),
      );
      await settle();
      expect(await contact(owner, 'a'), isNotNull);
      expect(await owner.cursors.lastAppliedSeq('peer', op), 0);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.ack).map((m) => (m.intSeq, m.handOff)), [(101, true)]);
    });

    group('once the owner ends the sharing', () {
      setUp(() => owner.shared.patch(op, const SharedOperationsCompanion(state: Value('ended'))));

      test("its devices take a member's contacts they have never held, and none of its changes", () async {
        // The operation is an ordinary one of the owner's again (§6.7): a
        // late edit taken here would go up through the owner's account and
        // override the end, but a contact nobody else holds would be lost.
        await owner.qsos.mergeFromPeer([_contact('known', op, call: 'K1ABC', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
        final before = (await owner.operations.get(op))!.data;
        final rows = await owner.shared.members(op);
        final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
        links.b.send(PeerMessage.catchUp(op, 0).encode());
        links.b.send(
          PeerMessage.members(op, [
            // Claims the owner made it, which any peer can.
            memberChange(
              {'deviceTag': _otherDevice},
              {'status': 'active', 'level': 'manage'},
              writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _ownerAccount},
              atMillis: 300,
            ),
          ], ownerTag: _ownerAccount).encode(),
        );
        await settle();
        expectDeclined(links);
        expect(await owner.shared.members(op), rows, reason: 'no member row changes after an end');
        expect(links.a.sent.where((m) => m.type == PeerMessageType.members), isEmpty);

        await feed(links, [
          ('operation', {...before, 'uuid': op, 'stationCall': 'N0PE', 'updatedAtMillis': 1 << 50}),
          ('qso', _contact('late', op, call: 'W1AW', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
          ('qso', _contact('known', op, call: 'K1XYZ', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
        ]);
        expect((await contact(owner, 'late'))?.theirCall, 'W1AW');
        expect((await contact(owner, 'known'))?.theirCall, 'K1ABC');
        expect((await owner.operations.get(op))!.data['stationCall'], 'K1HQ');
      });

      test("a deletion, or a contact LoFi holds, is not taken even where its devices never held the contact", () async {
        // Stored, either would go up as the owner's own: a member's late
        // deletion would delete the contact on LoFi, after the end.
        final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
        await feed(
          links,
          [
            ('qso', {..._contact('gone', op, call: 'W1AW', at: 200, createdBy: _memberDevice, dev: _memberDevice), 'deleted': true}),
            ('qso', _contact('on-lofi', op, call: 'K1ABC', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
            ('qso', _contact('late', op, call: 'K1XYZ', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
          ],
          held: {'on-lofi'},
        );
        expect([for (final row in await owner.db.select(owner.db.qsos).get()) row.uuid], ['late']);
      });

      test('a past member that does not carry the operation waits to pair, as any stranger', () async {
        // Its row is kept for good: admitted by it alone, everyone ever in a
        // shared operation would be let in from then on.
        final links = MemoryLinkPair();
        links.b.inbound.listen((_) {});
        final session = owner.session(links.a, op);
        await session.start();
        links.b.send(PeerMessage.hello(deviceId: 'peer', deviceName: 'Peer', accountTag: _memberAccount, deviceTag: _memberDevice).encode());
        await settle();
        expect(session.admitted, isFalse);
        expect(session.state, PeerSessionState.needsPairing);
      });

      test('a device never in the operation hands over nothing', () async {
        final (session, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount);
        expect(session.admitted, isFalse);
        await feed(links, [('qso', _contact('late', op, call: 'W1AW', at: 100, createdBy: _otherDevice, dev: _otherDevice))]);
        expect(await contact(owner, 'late'), isNull);
      });
    });

    test('a member approved while the session is up is admitted then, with no pairing prompt left standing', () async {
      // §6.6: a member approved while the owner's device sits on a slow link
      // gets the log from the room. Decided only at hello, it would wait for
      // the link to drop.
      final (session, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount);
      expect(session.state, PeerSessionState.needsPairing);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isEmpty);

      await owner.member(op, _otherDevice);
      await settle();
      expect(session.admitted, isTrue);
      expect(session.asksToPair, isFalse);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp), isNotEmpty);
    });

    test('a catch-up cut off by a membership change is asked for again from the cursor once admitted again', () async {
      // The peer's live pushes go on from where it last sent: applied over
      // a gap, they would move the cursor past contacts never taken here.
      final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp).map((m) => m.intSinceSeq), [0]);

      await member.holds(op, role: 'member', status: 'left');
      await settle();
      await feed(links, [('qso', _contact('gap', op, call: 'W1AW', at: 100, dev: _ownerDevice, acct: _ownerAccount, level: 'owner'))]);
      expect(await contact(member, 'gap'), isNull);

      await member.holds(op, role: 'member');
      await settle();
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp).map((m) => m.intSinceSeq), [0, 0], reason: 'asked again from where it stood');
      await feed(links, [('qso', _contact('gap', op, call: 'W1AW', at: 100, dev: _ownerDevice, acct: _ownerAccount, level: 'owner'))]);
      expect(await contact(member, 'gap'), isNotNull);
    });

    test('a peer that loses its admission waits to pair, and is asked again from the cursor once admitted again', () async {
      // Batches dropped meanwhile must not be skipped by the first live
      // push after: the request is reset so the cursor decides.
      final (session, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      await owner.db.delete(owner.db.sharedMembers).go();
      await settle();
      expect(session.admitted, isFalse);
      expect(session.state, PeerSessionState.needsPairing);
      await feed(links, [('qso', _contact('gap', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice))]);
      expect(await contact(owner, 'gap'), isNull);

      await owner.member(op, _memberDevice);
      await settle();
      expect(links.a.sent.where((m) => m.type == PeerMessageType.catchUp).map((m) => m.intSinceSeq), [0, 0]);
    });

    test('a peer admitted for one operation writes nothing of another', () async {
      // On the owner's device what it takes goes up through the owner's own
      // account, where LoFi accepts anything.
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      await feed(links, [
        ('operation', {'uuid': 'private', 'stationCall': 'K1HQ', 'updatedAtMillis': 100}),
        ('qso', _contact('elsewhere', 'private', call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice)),
        ('qso', _contact('here', op, call: 'K1ABC', at: 100, createdBy: _memberDevice, dev: _memberDevice)),
      ]);
      expect(await owner.operations.get('private'), isNull);
      expect(await contact(owner, 'elsewhere'), isNull);
      expect(await contact(owner, 'here'), isNotNull);
    });

    test('a pair where either side has no account carries the unshared operations both hold, and nothing else', () async {
      // An operator's phone signed in and a Field Day laptop that never was:
      // the laptop can claim no other account, so what both already hold
      // still flows; what only one holds never crosses.
      final held = (await owner.operations.createFromData({'stationCall': 'K1HQ'})).uuid;
      final admission = PeerAdmission(owner.db);
      const laptop = PeerHello(deviceId: 'laptop', deviceName: 'Laptop', protocolVersion: peerProtocolVersion);
      const phone = PeerHello(deviceId: 'phone', deviceName: 'Phone', protocolVersion: peerProtocolVersion, accountTag: _strangerAccount);
      Future<PeerIntake?> intake(PeerHello peer, String uuid, String? account, {bool confirmed = true}) async =>
          (await admission.access(peer, uuid, localAccountTag: account, confirmed: confirmed)).intake;

      expect(await intake(laptop, held, _ownerAccount), isNotNull, reason: 'the peer has no account');
      expect(await intake(phone, held, null), isNotNull, reason: 'this device has none');
      expect(await intake(laptop, 'never-held', _ownerAccount), isNull);
      expect(await intake(phone, held, _ownerAccount), isNull, reason: 'two accounts: membership is the consent step');
      expect(await intake(laptop, held, _ownerAccount, confirmed: false), isNull, reason: 'paired, not merely met');
    });
  });

  group('the join code on the air', () {
    // It crosses before any confirmation (§5.2): a stranger's device reads it
    // to ask to join, and a rotation reaches a BLE-only peer, which hears a
    // hello once, by the sharing message alone.
    test("a stranger's hello and sharing messages carry it, and the session keeps the latest", () async {
      final (session, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount);
      expect(session.peerShare, isNull);
      final changes = owner.states.length;

      final share = PeerShare(operationUuid: op, code: 'K7Q2XM', title: 'Park', call: 'K1HQ');
      links.b.send(PeerMessage.sharing(op, share: share).encode());
      await settle();
      expect(session.peerShare, share);
      expect(owner.states.length, greaterThan(changes), reason: 'the app hears of it');

      links.b.send(PeerMessage.sharing(op).encode());
      await settle();
      expect(session.peerShare, isNull, reason: 'a code no longer on the air is gone');
    });

    test('this side says it in its hello, and a new code in a sharing message on the same operation', () async {
      final links = MemoryLinkPair();
      links.b.inbound.listen((_) {});
      const first = PeerShare(operationUuid: 'x', code: 'AAAAAA');
      final session = owner.session(links.a, 'x', share: first);
      await session.start();
      await settle();
      expect(links.a.sent.first.share, first);

      const second = PeerShare(operationUuid: 'x', code: 'BBBBBB');
      await session.setSharing('x', share: second);
      await settle();
      final sharing = links.a.sent.where((m) => m.type == PeerMessageType.sharing).single;
      expect((sharing.operationUuid, sharing.share), ('x', second));
    });
  });

  group('member rows across the link', () {
    // They cross before any confirmation (§6.6): a removal must reach a
    // device no longer admitted to the log itself, and a request reach every
    // device that may decide it.
    Map<String, dynamic> request(String deviceTag, {String call = 'W1AW'}) => {
      'deviceTag': deviceTag,
      'status': 'pending',
      'level': 'watch',
      'call': call,
      'at': {'status': 100, 'call': 100},
      'by': {
        'status': {'dev': deviceTag, 'level': 'watch', 'saw': 'watch'},
      },
    };
    List<Map<String, dynamic>> sentRows(MemoryLinkPair links) => [
      for (final m in links.a.sent.where((m) => m.type == PeerMessageType.members)) ...m.memberRows,
    ];

    test("go out to a member, without the self-report of rows not yet in, which only a decider sees", () async {
      await owner.shared.putMember(op, request(_otherDevice), synced: true);
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      final rows = {for (final row in sentRows(links)) row['deviceTag']: row};
      expect(rows.keys, containsAll([_memberDevice, _otherDevice]));
      expect(rows[_otherDevice]!.containsKey('call'), isFalse);
      expect((rows[_otherDevice]!['at'] as Map).containsKey('call'), isFalse);
    });

    test("go to the owner's other device whole", () async {
      await owner.shared.putMember(op, request(_otherDevice), synced: true);
      final (_, links) = await handDriven(owner, deviceTag: 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0', accountTag: _ownerAccount);
      expect({for (final row in sentRows(links)) row['deviceTag']: row['call']}, containsPair(_otherDevice, 'W1AW'));
    });

    test('go nowhere near a device with no part in the operation, and nothing from it is taken', () async {
      final (_, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount);
      expect(sentRows(links), isEmpty);
      links.b.send(PeerMessage.members(op, [request('f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0')]).encode());
      await settle();
      expect(await owner.shared.member(op, 'f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0'), isNull);
    });

    test("a decision from the owner's device is taken here, and a removal too, even from a link not admitted to the log", () async {
      await member.shared.putMember(op, request(_otherDevice), synced: true);
      final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      Map<String, dynamic> byOwner(Map<String, Object?> fields) => memberChange(
        {'deviceTag': _otherDevice},
        fields,
        writer: {'dev': _ownerDevice, 'level': 'owner', 'saw': 'watch', 'acct': _ownerAccount},
        atMillis: 200,
      );
      links.b.send(
        PeerMessage.members(op, [
          byOwner({'status': 'active', 'level': 'log'}),
        ]).encode(),
      );
      await settle();
      expect(memberGrants((await member.shared.member(op, _otherDevice))!), isTrue);

      // The member's own removal, after which it is admitted to nothing.
      links.b.send(
        PeerMessage.members(op, [
          memberChange({'deviceTag': _memberDevice}, {'removed': true}, writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _ownerAccount}, atMillis: 300),
        ]).encode(),
      );
      await settle();
      expect((await member.shared.member(op, _memberDevice))!['removed'], isTrue);
      expect((await member.shared.get(op))!.removed, isTrue, reason: 'what the write gate and admission read');
    });
  });

  group('joining over the link', () {
    // A join works with neither device online (§5.3): the device that puts
    // the code on the air files the request, or admits it at once with
    // auto-admit on, and answers; whoever decides later, the room's member
    // rows carry the decision to the joining device.
    late _Device joiner;
    late PeerShare share;

    setUp(() {
      joiner = _Device('joiner-phone', deviceTag: _otherDevice, accountTag: _strangerAccount);
      share = PeerShare(operationUuid: op, code: 'K7Q2XM', title: 'Park', call: 'K1HQ');
    });

    tearDown(() => joiner.dispose());

    /// The owner's device putting [share] on the air, linked to the joiner's.
    Future<PeerSession> room() async {
      owner.outbox.carried = {op};
      await owner.outbox.scanNow();
      final links = MemoryLinkPair();
      await owner.session(links.a, op, share: share).start();
      final session = joiner.session(links.b, null);
      await session.start();
      await settle();
      return session;
    }

    Future<void> autoAdmit() async {
      final record = (await owner.operations.get(op))!;
      await owner.operations.saveData(
        Operation(
          uuid: op,
          data: {
            ...record.data,
            'sharing': {...asQsonMap(record.data['sharing'])!, 'autoAdmit': 'watch'},
          },
        ),
        followRefs: false,
        lifecycleOnly: true,
      );
    }

    /// What the owner's device answered a hand-driven `join` with.
    String? refusal(MemoryLinkPair links) => links.a.sent.where((m) => m.type == PeerMessageType.joined).lastOrNull?.fields['code'] as String?;

    test("files the request under the joiner's own word, answered at once, and the owner's decision reaches the joiner from the room", () async {
      final session = await room();
      // Typed as a person types it: LoFi reads it the same way.
      final answer = await session.join(code: 'k7q-2xm', call: 'n0call', deviceName: 'Phone');
      expect(((answer!.fields['shared_operation'] as Map)['member'] as Map)['status'], 'pending');
      final filed = (await owner.shared.member(op, _otherDevice))!;
      expect((filed['status'], filed['call'], filed['deviceName']), ('pending', 'N0CALL', 'Phone'));
      expect((filed['by'] as Map)['status'], containsPair('dev', _otherDevice), reason: "the joiner's own request, judged as one");

      final held = (await joiner.shared.get(op))!;
      expect((held.role, held.status, held.learnedFrom), ('member', 'pending', 'peer'));
      expect(held.unknownToLofiSinceMillis, isNotNull, reason: 'LoFi has not listed it yet (§6.3)');

      await owner.shared.decideMember(
        op,
        _otherDevice,
        {'status': 'active', 'level': 'log'},
        writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _ownerAccount},
      );
      await settle();
      expect((await joiner.shared.get(op))!.status, 'active');
      expect(await joiner.operations.get(op), isNotNull, reason: 'admitted, it is served the log');
    });

    // The joining device takes the room's rows only from the owner's devices
    // and members it knows as active, and holds no row but its own: without
    // the manager's row in the answer, it never hears the manager's
    // decision, nor gets the log, and is asked to pair instead.
    test("through a manager's device, with the owner away, the manager's decision and the log reach the joiner", () async {
      // As LoFi serves it: a writer with no `acct`, which a row judged by
      // its writer fails.
      final byOwner = {'dev': _ownerDevice, 'level': 'owner', 'saw': 'watch'};
      await member.holds(op, role: 'member', level: 'manage');
      await member.shared.putMember(op, {
        'deviceTag': _memberDevice,
        'status': 'active',
        'level': 'manage',
        'removed': false,
        'at': {'status': 100, 'level': 100},
        'by': {'status': byOwner, 'level': byOwner},
      }, synced: true);
      member.outbox.carried = {op};
      await member.outbox.scanNow();
      final links = MemoryLinkPair();
      await member.session(links.a, op, share: share).start();
      final session = joiner.session(links.b, null);
      await session.start();
      await settle();

      final answer = await session.join(code: 'K7Q2XM', deviceName: 'Phone');
      expect(((answer!.fields['shared_operation'] as Map)['member'] as Map)['status'], 'pending');
      await member.shared.decideMember(
        op,
        _otherDevice,
        {'status': 'active', 'level': 'watch'},
        writer: {'dev': _memberDevice, 'level': 'manage', 'acct': _memberAccount},
      );
      await settle();
      expect((await joiner.shared.get(op))!.status, 'active');
      expect(await joiner.operations.get(op), isNotNull, reason: 'admitted, it is served the log');
      expect(session.state, isNot(PeerSessionState.needsPairing));
    });

    // §5.3 step 4: a request decided while the joining device is away
    // reaches it from the room's member rows the next time it meets a device
    // that decides, whichever one decided. The trap is a removal: a waiting
    // device holds no row of its own, and a removed row takes no request
    // after it, so the row arrives with no status; read only by its status,
    // it leaves the device waiting.
    group('decided after the link drops', () {
      final byOwner = <String, String>{'dev': _ownerDevice, 'level': 'owner', 'acct': _ownerAccount};

      /// Asks [by], which puts the code on the air, to join, and drops the
      /// link while the request waits.
      Future<void> askAndLeave(_Device by) async {
        by.outbox.carried = {op};
        await by.outbox.scanNow();
        final links = MemoryLinkPair();
        await by.session(links.a, op, share: share).start();
        final session = joiner.session(links.b, null);
        await session.start();
        await settle();
        final answer = await session.join(code: 'K7Q2XM', deviceName: 'Phone');
        expect(((answer!.fields['shared_operation'] as Map)['member'] as Map)['status'], 'pending');
        await session.close();
        await settle();
        expect((await joiner.shared.get(op))!.status, 'pending');
      }

      /// The joiner meeting [by] again, with no code on the air.
      Future<PeerSession> meet(_Device by) async {
        by.outbox.carried = {op};
        await by.outbox.scanNow();
        final links = MemoryLinkPair();
        await by.session(links.a, op).start();
        final session = joiner.session(links.b, null);
        await session.start();
        await settle();
        return session;
      }

      test("an approval reaches it when the two meet again, with the log, and no pairing asked", () async {
        await askAndLeave(owner);
        await owner.shared.decideMember(op, _otherDevice, {'status': 'active', 'level': 'log'}, writer: byOwner);
        final session = await meet(owner);
        final held = (await joiner.shared.get(op))!;
        expect((held.status, held.level), ('active', 'log'));
        expect(await joiner.operations.get(op), isNotNull);
        expect(session.state, isNot(PeerSessionState.needsPairing));
      });

      test('a decline reaches it', () async {
        await askAndLeave(owner);
        await owner.shared.decideMember(op, _otherDevice, {'status': 'declined'}, writer: byOwner);
        await meet(owner);
        expect((await joiner.shared.get(op))!.status, 'declined');
      });

      test('a removal of a request still waiting reaches it', () async {
        await askAndLeave(owner);
        await owner.shared.decideMember(op, _otherDevice, {'removed': true}, writer: byOwner);
        await meet(owner);
        final held = (await joiner.shared.get(op))!;
        expect((held.removed, held.status), (true, 'pending'), reason: 'removed overrides the status it waits under (§4.3)');
        expect(await joiner.operations.get(op), isNull);
      });

      test("asking again after a decline LoFi lists, the request stands over LoFi's word until LoFi has it", () async {
        // The trap: LoFi still lists the earlier decline, and its listing
        // would put it back over the request, which only the owner's device
        // offline holds, so the device reads as declined while it waits.
        await owner.shared.decideMember(op, _otherDevice, {'status': 'pending'}, writer: {'dev': _otherDevice});
        await owner.shared.decideMember(op, _otherDevice, {'status': 'declined'}, writer: byOwner);
        await joiner.shared.put(
          SharedOperationsCompanion.insert(
            uuid: op,
            role: 'member',
            state: 'shared',
            learnedFrom: 'lofi',
            status: const Value('declined'),
            ownerTag: const Value(_ownerAccount),
          ),
        );
        await joiner.shared.takeMembers(op, [(await owner.shared.member(op, _otherDevice))!]);

        await askAndLeave(owner);
        final lofi = SharedOperationSync(
          db: joiner.db,
          operations: joiner.operations,
          qsos: joiner.qsos,
          settings: _SyncSettings(),
          transport: (hook, args) async => {
            'shared_operations': [
              {
                'operation': {
                  'uuid': op,
                  'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
                },
                'permission': {'level': null, 'status': 'declined', 'removed': false},
              },
            ],
          },
        );
        addTearDown(lofi.dispose);
        await lofi.refreshMemberships();
        expect((await joiner.shared.get(op))!.status, 'pending');
        expect((await joiner.shared.unsyncedMembers(op)).single['status'], 'pending', reason: 'the request goes up to LoFi from this device too');
      });

      test("the owner's other device, which heard the decision, carries it as well as the device asked", () async {
        final tablet = _Device('owner-tablet', deviceTag: 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0', accountTag: _ownerAccount);
        addTearDown(tablet.dispose);
        await askAndLeave(owner);
        await owner.shared.decideMember(op, _otherDevice, {'status': 'active', 'level': 'watch'}, writer: byOwner);
        await tablet.operations.mergeFromSync([
          {...(await owner.operations.get(op))!.data, 'uuid': op},
        ]);
        await tablet.holds(op, role: 'owner');
        await tablet.shared.mergeMembers(op, await owner.shared.members(op));
        await meet(tablet);
        expect((await joiner.shared.get(op))!.status, 'active');
        expect(await joiner.operations.get(op), isNotNull);
      });
    });

    // Filed and admitted apart, the request reaches the room as pending
    // first, and the devices that decide ring for a request already let in.
    test('with auto-admit on, the request is never seen waiting', () async {
      await autoAdmit();
      final statuses = <Object?>[];
      final watching = owner.shared.watchMembers(op).listen((rows) {
        for (final row in rows) {
          if (row['deviceTag'] == _otherDevice) statuses.add(row['status']);
        }
      });
      addTearDown(watching.cancel);
      final session = await room();
      await session.join(code: 'K7Q2XM', deviceName: 'Phone');
      await settle();
      expect(statuses, isNotEmpty);
      expect(statuses, everyElement('active'));
    });

    // One that hears nothing waits out its time and asks LoFi, which may not
    // know a code made offline.
    test('a join that fails on the device asked is still answered', () async {
      final (_, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount, share: share);
      await owner.db.customStatement('DROP TABLE shared_members');
      links.b.send(PeerMessage.join(code: 'K7Q2XM', deviceName: 'Phone').encode());
      await settle();
      expect(refusal(links), 'unexpected');
    });

    test('with auto-admit on, lets the joiner in at watch at once', () async {
      await autoAdmit();
      final session = await room();
      final answer = await session.join(code: 'K7Q2XM', deviceName: 'Phone');
      final member = (answer!.fields['shared_operation'] as Map)['member'] as Map;
      expect((member['status'], member['level']), ('active', 'watch'));
      expect((member['by'] as Map)['status'], containsPair('dev', _ownerDevice), reason: "the owner's device admitted it");
      await settle();
      expect(await joiner.operations.get(op), isNotNull);
    });

    test('a device already in gets its row back unchanged, not let in again at watch', () async {
      await autoAdmit();
      await owner.member(op, _otherDevice, level: 'edit');
      final session = await room();
      final answer = await session.join(code: 'K7Q2XM', deviceName: 'Phone');
      expect(((answer!.fields['shared_operation'] as Map)['member'] as Map)['level'], 'edit');
      expect((await owner.shared.member(op, _otherDevice))!['level'], 'edit');
    });

    test('refuses a code not on the air here, a device with no account, one of the owner\'s, and a removed one', () async {
      Future<String?> asked({String code = 'K7Q2XM', String? deviceTag = _otherDevice, String? accountTag = _strangerAccount}) async {
        final (_, links) = await handDriven(owner, deviceTag: deviceTag, accountTag: accountTag, share: share);
        links.b.send(PeerMessage.join(code: code, deviceName: 'Phone').encode());
        await settle();
        return refusal(links);
      }

      expect(await asked(code: 'K7Q2XN'), 'unknown_code');
      expect(await asked(accountTag: null), 'no_account');
      expect(await asked(accountTag: _ownerAccount, deviceTag: 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0'), 'own_operation');
      await owner.member(op, _otherDevice, removed: true);
      expect(await asked(), 'removed');
      expect(await owner.shared.member(op, 'e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0e0'), isNull, reason: 'nothing refused is filed');
    });

    test('a manager that stopped managing no longer takes joins, whatever code it still says', () async {
      await member.member(op, _memberDevice, level: 'log');
      await member.holds(op, role: 'member', level: 'log');
      final (_, links) = await handDriven(member, deviceTag: _otherDevice, accountTag: _strangerAccount, share: share);
      links.b.send(PeerMessage.join(code: 'K7Q2XM', deviceName: 'Phone').encode());
      await settle();
      expect(refusal(links), 'unknown_code');
    });

    test('takes 10 joins an hour from one device, across its sessions, and then says how long to wait', () async {
      final limit = PeerJoinLimit();
      Future<String?> ask() async {
        final (_, links) = await handDriven(owner, deviceTag: _otherDevice, accountTag: _strangerAccount, share: share, joinLimit: limit);
        links.b.send(PeerMessage.join(code: 'K7Q2XM', deviceName: 'Phone').encode());
        await settle();
        return refusal(links);
      }

      for (var i = 0; i < 10; i++) {
        expect(await ask(), isNull);
      }
      expect(await ask(), 'rate_limited');
    });

    test('the limit frees each join an hour after it was taken', () {
      final limit = PeerJoinLimit(limit: 2);
      expect(limit.take('d', 0), isNull);
      expect(limit.take('d', 1000), isNull);
      expect(limit.take('d', 2000), const Duration(milliseconds: 3600000 - 2000));
      expect(limit.take('e', 2000), isNull, reason: 'another device counts apart');
      expect(limit.take('d', 3600000), isNull);
    });

    test('takes no answer it did not ask for, nor one for another operation than the one asked', () async {
      final (session, links) = await handDriven(joiner, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      Map<String, dynamic> entry(String uuid) => {
        'operation': {
          'uuid': uuid,
          'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
        },
        'member': {'deviceTag': _otherDevice, 'status': 'active', 'level': 'manage'},
      };
      links.b.send(PeerMessage.joinedAs(entry(op)).encode());
      await settle();
      expect(await joiner.shared.get(op), isNull);

      links.b.send(PeerMessage.sharing(op, share: share).encode());
      await settle();
      unawaited(session.join(code: 'K7Q2XM', deviceName: 'Phone'));
      await settle();
      links.b.send(PeerMessage.joinedAs(entry('another-operation')).encode());
      await settle();
      expect(await joiner.shared.get('another-operation'), isNull);
    });

    /// What [device]'s join comes to when the peer it asks, which chose the
    /// operation it has on the air, answers for [uuid] with [sharing] and
    /// [member].
    Future<PeerMessage?> joinedWith(_Device device, String uuid, {Map<String, dynamic> sharing = const {}, Map<String, dynamic> member = const {}}) async {
      final (session, links) = await handDriven(device, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      links.b.send(
        PeerMessage.sharing(
          uuid,
          share: PeerShare(operationUuid: uuid, code: 'K7Q2XM'),
        ).encode(),
      );
      await settle();
      final answer = session.join(code: 'K7Q2XM', deviceName: 'Phone');
      await settle();
      links.b.send(
        PeerMessage.joinedAs({
          'operation': {
            'uuid': uuid,
            'sharing': {'state': 'shared', 'ownerTag': _ownerAccount, ...sharing},
          },
          'member': {'deviceTag': _otherDevice, 'status': 'active', 'level': 'log', ...member},
        }).encode(),
      );
      return answer.timeout(const Duration(seconds: 1), onTimeout: () => null);
    }

    test('an answer that ends the sharing, or says this device is out of it, is dropped', () async {
      // Kept, either takes the log off the device (§6.7).
      await joiner.holds(op, role: 'member');
      for (final (sharing, member) in [
        ({'state': 'ended'}, <String, dynamic>{}),
        (<String, dynamic>{}, {'removed': true}),
        (<String, dynamic>{}, {'status': 'declined'}),
        (<String, dynamic>{}, {'status': 'left'}),
      ]) {
        final answer = await joinedWith(joiner, op, sharing: sharing, member: member);
        expect(answer?.fields['code'], 'unexpected', reason: '$sharing $member');
        final row = (await joiner.shared.get(op))!;
        expect((row.state, row.status, row.removed), ('shared', 'active', false), reason: '$sharing $member');
      }
    });

    test('a device already in keeps its level, and is not put back to waiting', () async {
      // Either would stop it logging until its own row came round again.
      await joiner.holds(op, role: 'member');
      for (final member in <Map<String, dynamic>>[
        {
          'status': 'pending',
          'at': {'status': realNowMillis()},
          'by': {
            'status': {'dev': _otherDevice},
          },
        },
        {'level': 'watch'},
      ]) {
        final answer = await joinedWith(joiner, op, member: member);
        final row = (await joiner.shared.get(op))!;
        expect((row.status, row.level), ('active', 'log'), reason: '$member');
        expect(((answer!.fields['shared_operation'] as Map)['member'] as Map)['status'], 'active', reason: 'the operator hears that the device is in');
      }
    });

    test('a copy held under no sharing does not keep the device from joining', () async {
      // Two accounts can hold one log from before it was shared. Refused as
      // this device's own, the join would be possible only through LoFi.
      final copy = await joiner.operations.createFromData({'stationCall': 'N0CALL'});
      expect((await joinedWith(joiner, copy.uuid))?.fields['shared_operation'], isNotNull);
      expect((await joiner.shared.get(copy.uuid))?.ownerTag, _ownerAccount);
    });

    test("an operation of this account's stays its own, and the operator hears that it is", () async {
      // Held as a member's, it would leave account sync.
      expect((await joinedWith(joiner, 'on-another-device', sharing: {'ownerTag': _strangerAccount}))?.fields['code'], 'own_operation');
      expect(await joiner.shared.get('on-another-device'), isNull);
    });

    test("an operation shared from one account does not become another's", () async {
      await joiner.holds(op, role: 'member');
      expect((await joinedWith(joiner, op, sharing: {'ownerTag': _memberAccount}))?.fields['code'], 'unexpected');
      expect((await joiner.shared.get(op))!.ownerTag, _ownerAccount);
    });

    test("a membership that ended is a new one when joined again, and LoFi's 7 days start over", () async {
      // Kept with its old clock, a membership the 7-day rule ended (§6.3)
      // would end again at the first 404 after the join, and no join in the
      // room could bring the log back.
      final week = const Duration(days: 8).inMilliseconds;
      Future<int?> clockAfterJoining(String state) async {
        await joiner.holds(op, role: 'member');
        await joiner.shared.patch(
          op,
          SharedOperationsCompanion(state: Value(state), learnedFrom: const Value('peer'), unknownToLofiSinceMillis: Value(realNowMillis() - week)),
        );
        final (session, links) = await handDriven(joiner, deviceTag: _ownerDevice, accountTag: _ownerAccount);
        links.b.send(PeerMessage.sharing(op, share: share).encode());
        await settle();
        unawaited(session.join(code: 'K7Q2XM', deviceName: 'Phone'));
        await settle();
        links.b.send(
          PeerMessage.joinedAs({
            'operation': {
              'uuid': op,
              'sharing': {'state': 'shared', 'ownerTag': _ownerAccount},
            },
            'member': {'deviceTag': _otherDevice, 'status': 'active', 'level': 'log'},
          }).encode(),
        );
        await settle();
        final row = (await joiner.shared.get(op))!;
        expect(row.state, 'shared');
        return row.unknownToLofiSinceMillis;
      }

      expect(await clockAfterJoining('ended'), greaterThan(realNowMillis() - 60000));
      expect(await clockAfterJoining('shared'), lessThan(realNowMillis() - week + 60000), reason: 'a live membership keeps its clock');
    });

    test('reads a code as LoFi does', () {
      expect(normalizeJoinCode('k7q 2xm'), 'K7Q2XM');
      expect(normalizeJoinCode('K7Q-2XM'), 'K7Q2XM');
      expect(normalizeJoinCode('OIL234'), '011234');
      expect(normalizeJoinCode('K7Q2X'), isNull);
      expect(normalizeJoinCode('K7Q2XU'), isNull, reason: 'U is not in the alphabet');
    });
  });

  group("recovering a lost owner's device", () {
    // §6.4, §6.6: a replacement for the owner's lost device gets the log back
    // from the room. Any peer can name an account tag, so the traps are a
    // device that takes an operation before its operator says to, one that
    // takes an operation it knows is someone else's, and one asked to pair
    // with a stranger, which would hand it the radios.
    const replacementDevice = 'f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0';
    late _Device replacement;
    final offers = <String>[];

    setUp(() async {
      replacement = _Device('owner-new-laptop', deviceTag: replacementDevice, accountTag: _ownerAccount);
      offers.clear();
      // The member's row as the room holds it: filed by the member, let in
      // by the owner.
      await owner.shared.putMember(op, {'deviceTag': _memberDevice}, synced: true);
      await owner.shared.decideMember(op, _memberDevice, {'status': 'pending'}, writer: {'dev': _memberDevice});
      await owner.shared.decideMember(
        op,
        _memberDevice,
        {'status': 'active', 'level': 'log'},
        writer: {'dev': _ownerDevice, 'level': 'owner', 'acct': _ownerAccount},
      );
      await member.shared.putMember(op, (await owner.shared.member(op, _memberDevice))!, synced: true);
      await member.qsos.mergeFromPeer([_contact('logged-here', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
      member.outbox.carried = {op};
      await member.outbox.scanNow();
    });
    tearDown(() => replacement.dispose());

    final meetings = <PeerSession>[];
    tearDown(() async {
      for (final session in meetings) {
        await session.close();
      }
      meetings.clear();
    });

    /// The replacement meets the member's device, which has the operation
    /// open, the meeting before it over.
    Future<PeerSession> meet({bool asks = true}) async {
      for (final session in meetings) {
        await session.close();
      }
      meetings.clear();
      final links = MemoryLinkPair();
      final theirs = member.session(links.a, op);
      await theirs.start();
      final session = replacement.session(links.b, null, onRecoveryOffered: asks ? (_, uuid, title) => offers.add('$uuid $title') : null);
      meetings.addAll([theirs, session]);
      await session.start();
      await settle();
      return session;
    }

    /// The replacement's session with a hand-driven peer, [deviceTag] on
    /// [accountTag], which has the operation open.
    Future<(PeerSession, MemoryLinkPair)> stranger({
      String deviceTag = 'd0d0d0d0d0d0d0d0d0d0d0d0d0d0d0d0',
      String accountTag = _strangerAccount,
      bool open = true,
    }) async {
      final links = MemoryLinkPair();
      links.b.inbound.listen((_) {});
      final session = replacement.session(links.a, null, onRecoveryOffered: (_, uuid, title) => offers.add('$uuid $title'));
      meetings.add(session);
      await session.start();
      links.b.send(
        PeerMessage.hello(deviceId: 'peer', deviceName: 'Peer', operationUuid: open ? op : null, accountTag: accountTag, deviceTag: deviceTag).encode(),
      );
      await settle();
      return (session, links);
    }

    test('from a member that is out by now, brings the operation with its contacts', () async {
      // Contacts alone would hang on an operation the replacement never got,
      // listed nowhere, and the recovery would never end.
      await member.holds(op, role: 'member', status: 'left');
      await meet();
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await settle();
      expect(await contact(replacement, 'logged-here'), isNotNull);
      expect(await replacement.operations.get(op), isNotNull);
    });

    test('it asks its operator before it takes anything, and not to pair', () async {
      final session = await meet();
      expect(offers, ['$op ${shareTitleOf((await member.operations.get(op))!)}']);
      expect(await replacement.operations.get(op), isNull);
      expect(await contact(replacement, 'logged-here'), isNull);
      expect(await replacement.shared.members(op), isEmpty);
      expect(session.asksToPair, isFalse);
    });

    test('once its operator says to recover, the same meeting brings the log and the member rows', () async {
      final session = await meet();
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await settle();
      expect(await replacement.operations.get(op), isNotNull);
      expect((await contact(replacement, 'logged-here'))?.theirCall, 'W1AW');
      expect((await replacement.shared.member(op, _memberDevice))?['status'], 'active', reason: 'judged by its writer, the owner');
      expect(session.admitted, isTrue);
      expect(session.asksToPair, isFalse);
    });

    test('a peer that carries the operation with another one open brings the log, once its operator says to recover', () async {
      // Members' devices carry the owner's operation whatever they have open
      // (peer-network.md §5). Taken only from a peer with it open, the
      // replacement is asked, says yes, and waits for an operator who may
      // never open it again.
      final own = await member.operations.create(stationCall: 'K2AA');
      final links = MemoryLinkPair();
      final theirs = member.session(links.a, own.uuid, carries: {op});
      await theirs.start();
      final session = replacement.session(links.b, null, onRecoveryOffered: (_, uuid, title) => offers.add(uuid));
      meetings.addAll([theirs, session]);
      await session.start();
      await settle();
      expect(offers, [op]);

      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await settle();
      expect((await contact(replacement, 'logged-here'))?.theirCall, 'W1AW');
      expect(session.asksToPair, isFalse);
    });

    test('unanswered, it is asked again the next time they meet; once answered, never', () async {
      await meet();
      await meet();
      expect(offers, hasLength(2));
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await meet();
      expect(offers, hasLength(2));
      expect(await contact(replacement, 'logged-here'), isNotNull);
    });

    test('a device that already holds the operation is never asked: it lost nothing', () async {
      // The owner's working laptop meets a member let in while it was away,
      // and has no row for it. Asking it to recover reads as if it lost the
      // log; it takes what it lacks from LoFi instead.
      await replacement.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await replacement.holds(op, role: 'owner');
      await meet();
      expect(offers, isEmpty);
      expect(await contact(replacement, 'logged-here'), isNull);
    });

    test('nor is one holding only the operation record, as account sync can leave it', () async {
      await replacement.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await meet();
      expect(offers, isEmpty);
    });

    test('asked once a meeting, however often the rows change', () async {
      final (_, links) = await stranger();
      for (final at in [1, 2]) {
        links.b.send(
          PeerMessage.members(op, [
            {
              'deviceTag': _memberDevice,
              'status': 'active',
              'at': {'status': at},
            },
          ], ownerTag: _ownerAccount).encode(),
        );
        await settle();
      }
      expect(offers, hasLength(1));
    });

    test('a recovery admits only a peer that carries the operation, never every stranger nearby', () async {
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      final links = MemoryLinkPair();
      links.b.inbound.listen((_) {});
      final session = replacement.session(links.a, null);
      meetings.add(session);
      await session.start();
      links.b.send(PeerMessage.hello(deviceId: 'peer', deviceName: 'Peer', accountTag: _strangerAccount, deviceTag: _otherDevice).encode());
      await settle();
      expect(session.admitted, isFalse);
      expect(session.pairable, isTrue, reason: 'a stranger like any other, to be offered a place or not');
    });

    test('once it holds the operation, the recovery is over: a stranger with it open is asked to pair, and gives nothing', () async {
      // Without this, the kept Recover lets every stranger nearby in with
      // no pairing prompt, for as long as the device holds the operation.
      await replacement.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await replacement.holds(op, role: 'owner');
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      final (session, links) = await stranger();
      expect(session.admitted, isFalse);
      expect(session.pairable, isTrue);
      await feed(links, [('qso', _contact('new', op, call: 'W1AW', at: 200, createdBy: _otherDevice, dev: _otherDevice))]);
      expect(await contact(replacement, 'new'), isNull);
    });

    test('member rows come only from the peer that has the operation open', () async {
      // Any peer can claim the owner's account as a row's writer: one that
      // merely names the operation would write itself in as a member.
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      final (_, links) = await stranger(open: false);
      links.b.send(PeerMessage.members(op, [(await owner.shared.member(op, _memberDevice))!], ownerTag: _ownerAccount).encode());
      await settle();
      expect(await replacement.shared.member(op, _memberDevice), isNull);
      expect(offers, isEmpty, reason: 'a recovery already said is not asked again');
    });

    test('two operations offered in one meeting each keep their rows until answered', () async {
      final (_, links) = await stranger();
      links.b.send(PeerMessage.members(op, [(await owner.shared.member(op, _memberDevice))!], ownerTag: _ownerAccount).encode());
      await settle();
      links.b.send(PeerMessage.members('9c1f0e2a-0000-4000-8000-000000000002', const [], ownerTag: _ownerAccount).encode());
      await settle();
      expect(offers, hasLength(2));
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await settle();
      expect((await replacement.shared.member(op, _memberDevice))?['status'], 'active');
    });

    test('a peer that names one operation after another is heard for the first few only', () async {
      // Any device on the network may offer, with uuids it makes up, and
      // each offer is held with its rows until its operation is recovered.
      final (_, links) = await stranger();
      for (var i = 0; i < 200; i++) {
        links.b.send(PeerMessage.members('operation-$i', const [], ownerTag: _ownerAccount).encode());
      }
      await settle();
      expect(offers, hasLength(5));

      // A member handing over its operations one by one is heard for each.
      await replacement.shared.confirmRecovery('operation-0', _ownerAccount);
      await settle();
      links.b.send(PeerMessage.members('operation-200', const [], ownerTag: _ownerAccount).encode());
      await settle();
      expect(offers, hasLength(6));
    });

    test('nor is it heard for more rows than a mebibyte holds, whether in one offer or in several', () async {
      final (_, links) = await stranger();
      final row = {'name': 'x' * 1000};
      Future<List<String>> offered(String operation, int rows) async {
        links.b.send(PeerMessage.members(operation, List.filled(rows, row), ownerTag: _ownerAccount).encode());
        await settle();
        return [for (final offer in offers) offer.split(' ').first];
      }

      expect(await offered('one-too-large', 1100), isEmpty);
      expect(await offered('large', 600), ['large']);
      expect(await offered('another', 600), ['large']);
      expect(await offered('ordinary', 2), ['large', 'ordinary']);
    });

    test('from a peer with no row it takes only records it has never held', () async {
      // The owner's own devices take changes only from the owner's devices
      // and active members: a removed member's edit, laundered up through
      // the owner's account, is the trap.
      await replacement.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await replacement.qsos.mergeFromSync([_contact('held', op, call: 'K1ABC', at: 100, createdBy: _otherDevice)]);
      await replacement.shared.confirmRecovery(op, _ownerAccount);
      final (_, links) = await stranger();
      await feed(links, [
        ('qso', _contact('new', op, call: 'W1AW', at: 200, createdBy: _otherDevice, dev: _otherDevice)),
        // Its own contact, which a logger may edit: only the missing row
        // refuses it.
        ('qso', _contact('held', op, call: 'K1XYZ', at: 200, createdBy: _otherDevice, dev: _otherDevice)),
      ]);
      expect((await contact(replacement, 'new'))?.theirCall, 'W1AW');
      expect((await contact(replacement, 'held'))?.theirCall, 'K1ABC');
    });

    test('an ended sharing is not offered, and a recovery said before the end takes nothing after it', () async {
      await replacement.operations.mergeFromSync([
        {...(await owner.operations.get(op))!.data, 'uuid': op},
      ]);
      await replacement.holds(op, role: 'owner');
      await replacement.shared.patch(op, const SharedOperationsCompanion(state: Value('ended')));
      await meet();
      expect(offers, isEmpty);

      await replacement.shared.confirmRecovery(op, _ownerAccount);
      await meet();
      expect(await contact(replacement, 'logged-here'), isNull);
    });

    test("one of the account's own devices offers no recovery: it is in this device's group already", () async {
      // Offered, the operator would be asked to recover from a device that
      // gets the log anyway, as the account's own (peer-network.md §5.2).
      final (sameAccount, links) = await stranger(accountTag: _ownerAccount);
      links.b.send(PeerMessage.members(op, const [], ownerTag: _ownerAccount).encode());
      await settle();
      expect(offers, isEmpty);
      expect(sameAccount.asksToPair, isFalse);
      expect(sameAccount.localTrusts, isTrue);
    });

    test('any peer is a stranger as ever while recovery is off', () async {
      final off = await meet(asks: false);
      expect(off.pairable, isTrue);
    });

    test("an operation it knows is another account's is not offered, whatever the peer says", () async {
      await replacement.operations.mergeFromSync([
        {
          ...(await owner.operations.get(op))!.data,
          'uuid': op,
          'sharing': {'state': 'shared', 'ownerTag': _strangerAccount},
        },
      ]);
      await meet();
      expect(offers, isEmpty);
    });

    test('a recovery said under another account recovers nothing', () async {
      await replacement.shared.confirmRecovery(op, _strangerAccount);
      await meet();
      expect(await replacement.operations.get(op), isNull);
      expect(offers, hasLength(1));
    });
  });

  group('grouping a peer admitted by membership', () {
    // Membership never prompts, so putting a member's device in a group for
    // its radios has to start from an operator's tap. Without it, a device
    // admitted on one side leaves the far operator's offer unanswered.
    test("the far operator's offer asks this one, and a yes puts them in a group", () async {
      final (session, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      expect(session.pairable, isTrue);
      expect(session.asksToPair, isFalse);
      final changes = owner.states.length;

      links.b.send(PeerMessage.groupOffer(_memberAccount).encode());
      await settle();
      expect(session.peerOffer, _memberAccount);
      expect(owner.states.length, greaterThan(changes), reason: 'the app re-reads the prompt on a change');

      await session.acceptPairing();
      await settle();
      expect(links.a.sent.where((m) => m.type == PeerMessageType.groupAsk).single.groupId, _memberAccount);
      links.b.send(
        PeerMessage.guests([
          {
            'groupId': _memberAccount,
            'deviceId': owner.deviceId,
            'name': 'Owner',
            'nameStamp': 1,
            'status': PeerGuestStatus.active,
            'approvedBy': 'peer',
            'approvedByName': 'Peer',
            'approvedAtMillis': 1,
            'statusStamp': 1,
          },
        ]).encode(),
      );
      links.b.send(PeerMessage.trusted().encode());
      await settle();
      expect(session.established, isTrue);
      expect(session.asksToPair, isFalse);
    });

    test("this operator's Add is its offer, sent over the link already up", () async {
      final (session, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      expect(await session.offer(), isTrue);
      await settle();
      expect(links.a.sent.where((m) => m.type == PeerMessageType.groupOffer).single.groupId, _ownerAccount);
      expect(session.awaitingAnswer, isTrue);
      expect(session.established, isFalse, reason: 'the far operator has not answered');
    });

    test('a Join between two guests of one account ends here, and keeps the log flowing', () async {
      // Neither may add the other. Its refusal would take the link the
      // membership carries, and the far side, a member too, answers nothing.
      const host = 'eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee';
      await owner.groups.approve(host, deviceId: owner.deviceId, name: 'Owner', localName: 'Host');
      final (session, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: null);
      expect(session.admitted, isTrue, reason: 'precondition: admitted by the member list');
      links.b.send(
        PeerMessage.guests([
          for (final row in await owner.groups.all()) ...[row.toJson(), row.copyWith(deviceId: 'peer', name: 'Peer').toJson()],
        ]).encode(),
      );
      await settle();

      expect(await session.ask(), isFalse);
      await settle();
      expect(session.awaitingAnswer, isFalse);
      expect(links.a.sent.where((m) => m.type == PeerMessageType.groupAsk || m.type == PeerMessageType.refuse), isEmpty);
      expect((session.admitted, session.refusedReason), (true, null));
    });
  });

  group('every change held to its maker', () {
    late MemoryLinkPair links;

    setUp(() async {
      (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      await owner.qsos.mergeFromPeer([
        _contact('ownerQso', op, call: 'K1ABC', at: 100),
        _contact('loggerQso', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice),
      ]);
    });

    test("a logger's edit to another device's contact is dropped, and its edit to its own taken", () async {
      await feed(links, [
        ('qso', _contact('ownerQso', op, call: 'K1XYZ', at: 200, dev: _memberDevice)),
        ('qso', _contact('loggerQso', op, call: 'W1AX', at: 200, createdBy: _memberDevice, dev: _memberDevice)),
      ]);
      expect((await contact(owner, 'ownerQso'))?.theirCall, 'K1ABC');
      expect((await contact(owner, 'loggerQso'))?.theirCall, 'W1AX');
    });

    test("an editor's fix passed along by a logger is taken: the maker's level counts, not the sender's", () async {
      await feed(links, [('qso', _contact('ownerQso', op, call: 'K1XYZ', at: 200, dev: _otherDevice, level: 'edit'))]);
      expect((await contact(owner, 'ownerQso'))?.theirCall, 'K1XYZ');
    });

    test('a change may not take a contact away from its creator', () async {
      await feed(links, [('qso', _contact('loggerQso', op, call: 'W1AW', at: 200, createdBy: _otherDevice, dev: _otherDevice, level: 'edit'))]);
      expect(createdByOf((await contact(owner, 'loggerQso'))!.data), _memberDevice);
    });

    test("owner claimed from another account is no owner's level", () async {
      await feed(links, [('qso', _contact('ownerQso', op, call: 'K1XYZ', at: 200, dev: _memberDevice, level: 'owner'))]);
      expect((await contact(owner, 'ownerQso'))?.theirCall, 'K1ABC');
    });

    test("a manager's end of the log is dropped, and its break taken", () async {
      await owner.qsos.mergeFromPeer([
        _contact('end', op, call: '', at: 100, event: {'event': 'stop'}),
        _contact('break', op, call: '', at: 100, event: {'event': 'break'}),
      ]);
      await feed(links, [
        ('qso', _contact('end', op, call: '', at: 200, dev: _memberDevice, level: 'manage', event: {'event': 'stop', 'note': 'x'})),
        ('qso', _contact('break', op, call: '', at: 200, dev: _memberDevice, level: 'manage', event: {'event': 'break', 'note': 'x'})),
      ]);
      expect((await contact(owner, 'end'))!.data['event'], {'event': 'stop'});
      expect((await contact(owner, 'break'))!.data['event'], {'event': 'break', 'note': 'x'});
    });

    test("the operation record takes a manager's change, but no logger's and no end status, and keeps its own sharing", () async {
      final stored = (await owner.operations.get(op))!.data;
      Map<String, dynamic> version(Map<String, dynamic> change, String level, int at) => {
        ...stored,
        ...change,
        'uuid': op,
        'updatedAtMillis': at,
        'changedBy': {'dev': _memberDevice, 'acct': _memberAccount, 'level': level, 'at': at},
      };
      final base = (stored['updatedAtMillis'] as num).toInt();

      await feed(links, [
        ('operation', version({'userTitle': 'Logger'}, 'log', base + 1)),
      ]);
      expect((await owner.operations.get(op))!.data['userTitle'], isNot('Logger'));

      links.b.send(
        PeerMessage.eventsBatch(op, [
          PeerEventPayload(seq: 2, kind: 'operation', data: version({'userTitle': 'Manager'}, 'manage', base + 2)).toJson(),
        ], hasMore: false).encode(),
      );
      await settle();
      expect((await owner.operations.get(op))!.data['userTitle'], 'Manager');

      for (final (i, change) in [
        {'status': 'completed'},
        // Devices hold `sharing` as LoFi last served it to each, so two can
        // differ at one stamp: the rename still lands, the sharing stays.
        {
          'userTitle': 'Renamed',
          'sharing': {'state': 'ended', 'ownerTag': _ownerAccount},
        },
      ].indexed) {
        links.b.send(
          PeerMessage.eventsBatch(op, [
            PeerEventPayload(seq: 3 + i, kind: 'operation', data: version(change, 'manage', base + 3 + i)).toJson(),
          ], hasMore: false).encode(),
        );
        await settle();
      }
      final after = (await owner.operations.get(op))!.data;
      expect(after['status'], isNot('completed'));
      expect(after['userTitle'], 'Renamed');
      expect(after['sharing'], {'state': 'shared', 'ownerTag': _ownerAccount});
    });
  });

  group("a member's device stores clean what LoFi holds", () {
    test('a held record merges clean; one LoFi never held merges dirty, and its operation sync carries it up', () async {
      final (_, links) = await handDriven(member, deviceTag: _ownerDevice, accountTag: _ownerAccount);
      await feed(
        links,
        [
          ('qso', _contact('held', op, call: 'K1ABC', at: 100, dev: _ownerDevice, acct: _ownerAccount, level: 'owner')),
          ('qso', _contact('fresh', op, call: 'W1AW', at: 100, createdBy: _otherDevice, dev: _otherDevice)),
        ],
        held: {'held'},
      );

      expect((await member.db.select(member.db.qsos).get()).map((r) => (r.uuid, r.synced)), unorderedEquals([('held', true), ('fresh', false)]));
      expect((await member.qsos.unsyncedInOperation(op, 10, changedBy: _memberDevice)).map((q) => q.uuid), ['fresh']);
    });

    test("the owner's device stores everything to be carried up through the owner's account", () async {
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      await feed(
        links,
        [('qso', _contact('q', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice))],
        held: {'q'},
      );
      expect((await owner.db.select(owner.db.qsos).get()).single.synced, isFalse);
    });

    test('a record goes out saying whether LoFi holds it', () async {
      await owner.qsos.mergeFromSync([_contact('synced', op, call: 'K1ABC', at: 100)]);
      await owner.qsos.mergeFromPeer([_contact('local', op, call: 'W1AW', at: 100, createdBy: _memberDevice, dev: _memberDevice)]);
      owner.outbox.carried = {op};
      await owner.outbox.scanNow();
      final (_, links) = await handDriven(owner, deviceTag: _memberDevice, accountTag: _memberAccount);
      links.b.send(PeerMessage.catchUp(op, 0).encode());
      await settle();

      final sent = links.a.sent.where((m) => m.type == PeerMessageType.events).expand((m) => m.events);
      final held = {for (final e in sent) e.data['uuid']: e.held};
      expect(held, containsPair('synced', true));
      expect(held, containsPair('local', false));
    });
  });

  test("a version LoFi serves again in PoLo's spelling ties with itself and is not written again", () async {
    // Compared raw against the row's normalized copy, `updatedOnMillis`
    // would sort above `updatedAtMillis` and the same version would win
    // against itself, rewriting the row on every pull that re-serves it.
    final polo = {
      'uuid': 'polo',
      'operation': op,
      'their': {'call': 'K1ABC'},
      'band': '20m',
      'createdOnMillis': 50,
      'updatedOnMillis': 100,
    };
    await member.qsos.mergeFromSync([polo]);
    var writes = 0;
    final watch = member.db.tableUpdates(TableUpdateQuery.onTable(member.db.qsos)).listen((_) => writes++);
    addTearDown(watch.cancel);
    await member.qsos.mergeFromSync([polo]);
    await settle();
    expect(writes, 0);
  });

  test('two versions at one stamp settle alike on every device: the higher maker wins whichever arrives first', () async {
    // Keeping whichever arrived first would leave two devices that met the
    // pair in opposite orders split for good (§6.4).
    final low = _contact('q', op, call: 'K1LOW', at: 100, dev: _memberDevice, level: 'edit');
    final high = _contact('q', op, call: 'K1HIGH', at: 100, dev: _otherDevice, level: 'edit');
    await owner.qsos.mergeFromPeer([low]);
    await owner.qsos.mergeFromPeer([high]);
    await member.qsos.mergeFromSync([high]);
    await member.qsos.mergeFromSync([low]);
    expect((await contact(owner, 'q'))?.theirCall, 'K1HIGH');
    expect((await contact(member, 'q'))?.theirCall, 'K1HIGH');
  });
}

class _SyncSettings extends SyncSettings {
  @override
  bool get enabled => true;

  @override
  Map<String, dynamic> state = {};

  @override
  Future<void> setState(Map<String, dynamic> next) async => state = next;
}
