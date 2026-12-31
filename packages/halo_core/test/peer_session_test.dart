// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// PeerSession end to end: two real in-memory databases, two real sessions,
// joined by an in-memory link pair standing in for a socket. No transport
// exists yet, and the point of the session layer is that it never needs to
// know — so these are the tests that would catch a protocol change breaking
// sync, without waiting on the LAN transport to exist.

import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

/// Two [PeerLink]s wired mouth-to-ear. Delivery is asynchronous (a real
/// socket never delivers inline), which is exactly what makes the session's
/// serialization guard meaningful.
class _LinkPair {
  final _MemoryLink a;
  final _MemoryLink b;

  _LinkPair._(this.a, this.b);

  factory _LinkPair() {
    final a = _MemoryLink('a');
    final b = _MemoryLink('b');
    a.peer = b;
    b.peer = a;
    return _LinkPair._(a, b);
  }
}

class _MemoryLink implements PeerLink {
  _MemoryLink(this.label);

  final String label;
  late _MemoryLink peer;

  @override
  String? get remoteAddress => null;

  final _controller = StreamController<List<int>>();
  final _closedCompleter = Completer<void>();
  bool _isClosed = false;

  /// Observes everything this side puts on the wire. `inbound` is a plain
  /// single-subscription stream (a session listens to it exactly once, like
  /// a real socket), so a test that wants to watch traffic hooks the SENDER
  /// rather than adding a second listener to the receiver.
  void Function(List<int> message)? onSend;

  @override
  Stream<List<int>> get inbound => _controller.stream;

  @override
  void send(List<int> message) {
    if (_isClosed) return;
    onSend?.call(message);
    // Asynchronous on purpose — see _LinkPair's doc.
    scheduleMicrotask(() {
      if (peer._isClosed || peer._controller.isClosed) return;
      peer._controller.add(message);
    });
  }

  @override
  Future<void> get closed => _closedCompleter.future;

  @override
  Future<void> close() async {
    if (_isClosed) return;
    _isClosed = true;
    if (!_closedCompleter.isCompleted) _closedCompleter.complete();
    await _controller.close();
    // A real socket closing tells the far side too.
    if (!peer._isClosed) unawaited(peer.close());
  }
}

/// One device: its database, repositories, and peer-sync substrate.
class _Device {
  _Device(this.deviceId, this.name) {
    db = HaLoDatabase(NativeDatabase.memory());
    outbox = PeerOutbox(db);
    cursors = PeerCursorStore(db);
    groups = PeerGroupStore(db, localDeviceId: deviceId);
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
  }

  final String deviceId;
  final String name;

  /// Both devices are the same operator's by default — the ordinary case,
  /// and what lets an operation neither has shared before cross at all. A
  /// test about the account gate reassigns this before building its session.
  String? accountTag = 'account-1';
  late final HaLoDatabase db;
  late final PeerOutbox outbox;
  late final PeerCursorStore cursors;
  late final PeerGroupStore groups;
  late final OperationsRepository operations;
  late final QsosRepository qsos;

  PeerSession session(
    PeerLink link,
    String? sharing, {
    List<String> capabilities = const [],
    void Function(PeerSession, PeerMessage)? onEphemeral,
    void Function(PeerSession)? onEstablished,
    void Function(PeerSession)? onChanged,
  }) => PeerSession(
    link: link,
    localDeviceId: deviceId,
    localDeviceName: name,
    sharedOperationUuid: sharing,
    localAccountTag: accountTag,
    localCapabilities: capabilities,
    outbox: outbox,
    cursors: cursors,
    groups: groups,
    operations: operations,
    qsos: qsos,
    onEphemeral: onEphemeral,
    onEstablished: onEstablished,
    onChanged: onChanged,
  );

  /// Puts this device and [peerId] in one group of devices with no account,
  /// as an approval made before this session would have, on this device's
  /// lists only: the peer takes nobody's place from its own word, so a pair
  /// that trusts each other needs it on both.
  Future<void> groupWith(String peerId, {required String peerName}) =>
      groups.approve('${peerGroupPrefix}test', deviceId: peerId, name: peerName, localName: name);

  /// [peerId] is an active guest on this device's lists.
  Future<bool> lists(String peerId) async => (await groups.all()).any((r) => r.deviceId == peerId && r.status == PeerGuestStatus.active);

  Future<void> dispose() => db.close();
}

/// Lets every queued microtask and database future drain. The sessions talk
/// in several round trips, so a single await is not enough to reach a
/// settled state.
Future<void> settle() async {
  for (var i = 0; i < 40; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  late _Device deviceA;
  late _Device deviceB;

  setUp(() {
    deviceA = _Device('device-a', 'Laptop');
    deviceB = _Device('device-b', 'Phone');
  });

  tearDown(() async {
    await deviceA.dispose();
    await deviceB.dispose();
  });

  /// Both devices already know the operation and already trust each other —
  /// the ordinary steady state, so a test about syncing isn't also a test
  /// about pairing.
  Future<(PeerSession, PeerSession, String)> pairedSessions() async {
    final op = await deviceA.operations.create(stationCall: 'KI2D', userTitle: 'Shared');
    await deviceB.operations.mergeFromPeer([
      {'uuid': op.uuid, 'stationCall': 'KI2D', 'userTitle': 'Shared', 'updatedAtMillis': op.updatedAtMillis},
    ]);
    deviceA.outbox.carried = {op.uuid};
    deviceB.outbox.carried = {op.uuid};
    await deviceA.groupWith('device-b', peerName: 'Phone');
    await deviceB.groupWith('device-a', peerName: 'Laptop');

    final links = _LinkPair();
    final sessionA = deviceA.session(links.a, op.uuid);
    final sessionB = deviceB.session(links.b, op.uuid);
    await sessionA.start();
    await sessionB.start();
    await settle();
    return (sessionA, sessionB, op.uuid);
  }

  group('handshake', () {
    test('two already-trusted devices reach live without asking anyone', () async {
      final (sessionA, sessionB, _) = await pairedSessions();
      expect(sessionA.state, PeerSessionState.live);
      expect(sessionB.state, PeerSessionState.live);
      expect(sessionA.peer?.deviceId, 'device-b');
      expect(sessionB.peer?.deviceId, 'device-a');
    });

    /// A on account-1 and B on [bAccount] (none by default), with [op] open
    /// on both and carried, started and settled.
    Future<(PeerSession, PeerSession)> strangers(String opUuid, {String? bAccount}) async {
      deviceB.accountTag = bAccount;
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opUuid);
      final sessionB = deviceB.session(links.b, opUuid);
      await sessionA.start();
      await sessionB.start();
      await settle();
      return (sessionA, sessionB);
    }

    test('a stranger parks at needsPairing and nothing crosses until it takes the place offered', () async {
      // Signed in to nothing, and holding the operation already, so the
      // group is what lets the log cross (peer-network.md §5.2).
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceB.operations.mergeFromPeer([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
      ]);
      deviceA.outbox.carried = {op.uuid};
      deviceB.outbox.carried = {op.uuid};
      final qso = await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      final (sessionA, sessionB) = await strangers(op.uuid);

      expect(sessionA.state, PeerSessionState.needsPairing);
      expect(sessionB.state, PeerSessionState.needsPairing);
      expect(sessionA.asksToPair, isFalse, reason: 'meeting is no question: one side has to offer or ask');

      expect(await sessionA.offer(), isTrue);
      await settle();
      expect(sessionB.peerOffer, 'account-1', reason: "B's operator is asked to join A's account's group");
      expect(sessionB.asksToPair, isTrue);
      expect(sessionA.asksToPair, isFalse, reason: 'the offer was its operator’s answer already');
      expect(await deviceB.qsos.get(qso.uuid), isNull, reason: 'nothing may cross before B agrees');

      await sessionB.acceptPairing();
      await settle();
      expect(await deviceB.qsos.get(qso.uuid), isNotNull);
      expect(sessionA.state, PeerSessionState.live);
      expect(sessionB.state, PeerSessionState.live);
    });

    test('the side that offered waits on the other, and is not asked again', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final (sessionA, sessionB) = await strangers(op.uuid, bAccount: 'account-2');

      await sessionA.offer();
      await settle();

      // The trap: `needsPairing` means "not yet in a group", NOT "this
      // operator has not answered". A caller that prompts on the state alone
      // re-asks A's operator on every notification until B answers.
      expect(sessionA.state, PeerSessionState.needsPairing);
      expect(sessionA.awaitingAnswer, isTrue);
      expect(sessionA.asksToPair, isFalse, reason: 'A answered by offering');
      expect(sessionB.asksToPair, isTrue);
    });

    test('a device that asks to join is added by the other operator, and both list it', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final (sessionA, sessionB) = await strangers(op.uuid, bAccount: 'account-2');

      await sessionB.ask();
      await settle();
      expect(sessionA.peerAsks, isTrue, reason: "A's operator is asked to add B");
      expect(sessionB.asksToPair, isFalse);

      await sessionA.acceptPairing();
      await settle();
      expect(sessionA.established, isTrue);
      expect(sessionB.established, isTrue);
      final listed = (await deviceB.groups.all()).single;
      expect(
        (listed.groupId, listed.deviceId, listed.approvedBy, listed.status),
        ('account-1', 'device-b', 'device-a', PeerGuestStatus.active),
        reason: 'the guest learns of its own approval from the list, which is what it trusts by',
      );
    });

    test('an approval is remembered, so the next session asks nobody', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final (sessionA, sessionB) = await strangers(op.uuid, bAccount: 'account-2');
      await sessionA.offer();
      await settle();
      await sessionB.acceptPairing();
      await settle();

      final links2 = _LinkPair();
      final sessionA2 = deviceA.session(links2.a, op.uuid);
      final sessionB2 = deviceB.session(links2.b, op.uuid);
      await sessionA2.start();
      await sessionB2.start();
      await settle();
      expect(sessionA2.established, isTrue);
      expect(sessionB2.established, isTrue);
    });

    test('both offering at once: the lower id’s offer stands, and the other operator is asked', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final (sessionA, sessionB) = await strangers(op.uuid, bAccount: 'account-2');
      await sessionA.offer();
      await sessionB.offer();
      await settle();

      expect(sessionB.peerOffer, 'account-1');
      expect(sessionA.asksToPair, isFalse, reason: "device-a's offer stands; neither operator may be asked to join both ways");
      await sessionB.acceptPairing();
      await settle();
      expect(sessionA.established, isTrue);
      expect(await deviceA.lists('device-b'), isTrue);
      expect(await deviceB.lists('device-a'), isFalse, reason: 'one direction: B joined A’s group, A did not join B’s');
    });

    test('a declined offer refuses the far side rather than leaving it hanging', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final (sessionA, sessionB) = await strangers(op.uuid, bAccount: 'account-2');
      await sessionA.offer();
      await settle();

      await sessionB.rejectPairing();
      await settle();

      expect(sessionB.state, PeerSessionState.refused);
      expect(sessionA.state, PeerSessionState.refused);
      expect(sessionA.refusedReason, PeerRefusal.notTrusted);
      expect(await deviceA.lists('device-b'), isFalse);
    });

    test("two devices on one account reach live with no prompt, and list nothing", () async {
      // The account is the group (peer-network.md §5.2). Listed, a device
      // would stay trusted after signing out of the account.
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      final sessionB = deviceB.session(links.b, op.uuid);
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(sessionA.state, PeerSessionState.live);
      expect(sessionB.state, PeerSessionState.live);
      expect(sessionA.asksToPair, isFalse);
      expect(sessionA.sameAccount, isTrue);
      expect(await deviceA.groups.all(), isEmpty);
      expect(await deviceB.groups.all(), isEmpty);
    });

    test('a device that signs in to another account is a stranger at its next hello', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      final first = _LinkPair();
      await deviceA.session(first.a, op.uuid).start();
      await deviceB.session(first.b, op.uuid).start();
      await settle();

      final (sessionA, _) = await strangers(op.uuid, bAccount: 'account-2');
      expect(sessionA.state, PeerSessionState.needsPairing);
      expect(sessionA.pairable, isTrue);
    });

    test('an operation open on the peer reaches a device that has never seen it', () async {
      // The reason receiving follows the PEER's declaration and not a match
      // between the two: B cannot name opA — it has no such row — so a rule
      // that waited for both sides to name the same operation would leave a
      // newly created one permanently unreachable.
      //
      // The operator's own two devices, on one account (the harness default)
      // — the only pair an operation neither has shared before crosses.
      final opA = await deviceA.operations.create(stationCall: 'KI2D', userTitle: 'Field day');
      deviceA.outbox.carried = {opA.uuid};
      await deviceA.qsos.add(opA.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opA.uuid);
      // Nothing open on B at all — the case the operator actually hits when
      // they pick up a second device.
      final sessionB = deviceB.session(links.b, null);
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect((await deviceB.operations.get(opA.uuid))?.userTitle, 'Field day', reason: 'the operation itself must arrive, not just its QSOs');
      expect((await deviceB.qsos.watchForOperation(opA.uuid).first).map((q) => q.theirCall), ['W1AW']);
      expect(sessionB.state, PeerSessionState.live);
      expect(sessionA.state, PeerSessionState.live, reason: 'the device being pulled FROM is carrying a log, not idling');
    });

    test('a QSO logged after the pull keeps streaming, with nothing shared back', () async {
      // The live push is gated on the peer having ASKED for this operation,
      // never on it sharing one back — the puller shares nothing, so a gate
      // on a matching operation would hand it the backlog once and then go
      // quiet until the link dropped.
      final opA = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {opA.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opA.uuid);
      final sessionB = deviceB.session(links.b, null);
      await sessionA.start();
      await sessionB.start();
      await settle();

      // Logged AFTER catch-up finished, so only a live push can carry it.
      await deviceA.qsos.add(opA.uuid, {
        'their': {'call': 'K1ABC'},
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();

      expect((await deviceB.qsos.watchForOperation(opA.uuid).first).map((q) => q.theirCall), ['K1ABC']);
    });

    test('sync engages in place when an operation is opened mid-session', () async {
      // The whole point of device-bound sessions: opening an operation moves
      // the sync without touching the link.
      final opA = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceA.qsos.add(opA.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      // Neither side is in an operation, so there is nothing to carry yet.
      final sessionA = deviceA.session(links.a, null);
      final sessionB = deviceB.session(links.b, null);
      await sessionA.start();
      await sessionB.start();
      await settle();
      expect(sessionA.state, PeerSessionState.connected, reason: 'sanity: idle with nothing open');
      expect(sessionB.state, PeerSessionState.connected);

      // The laptop opens its operation.
      deviceA.outbox.carried = {opA.uuid};
      await deviceA.outbox.scanNow();
      await sessionA.setSharing(opA.uuid);
      await settle();

      expect(sessionB.state, PeerSessionState.live);
      final onB = await deviceB.qsos.watchForOperation(opA.uuid).first;
      expect(onB.map((q) => q.theirCall), ['W1AW'], reason: 'catch-up must run for the newly opened operation over the SAME link');
    });

    test('closing the operation on one device does not stop the other\'s log arriving', () async {
      // Closing an operation stops what this device SERVES, not what it
      // receives: the far side is still in that operation and still logging,
      // and a laptop put down mid-activation must not stop collecting what
      // the phone works.
      final (sessionA, sessionB, op) = await pairedSessions();
      expect(sessionA.state, PeerSessionState.live, reason: 'sanity');

      await sessionA.setSharing(null);
      await settle();

      await deviceB.qsos.add(op, {
        'their': {'call': 'K1ABC'},
      });
      await deviceB.outbox.scanNow();
      await sessionB.pushLocal();
      await settle();

      expect((await deviceA.qsos.watchForOperation(op).first).map((q) => q.theirCall), contains('K1ABC'));
    });

    test('with neither side in the operation the sync idles without dropping the session', () async {
      final (sessionA, sessionB, op) = await pairedSessions();
      expect(sessionA.state, PeerSessionState.live, reason: 'sanity');

      await sessionA.setSharing(null);
      await sessionB.setSharing(null);
      await settle();

      expect(sessionA.state, PeerSessionState.connected);
      expect(sessionB.state, PeerSessionState.connected, reason: 'each side hears the other\'s sharing change and idles too');

      // A QSO logged on B for the now-closed operation must not cross.
      await deviceB.qsos.add(op, {
        'their': {'call': 'K1ABC'},
      });
      await deviceB.outbox.scanNow();
      await sessionB.pushLocal();
      await settle();
      final onA = await deviceA.qsos.watchForOperation(op).first;
      expect(onA.where((q) => q.theirCall == 'K1ABC'), isEmpty);

      // Re-opening it resumes over the same link, from the cursor.
      await sessionB.setSharing(op);
      await settle();
      expect((await deviceA.qsos.watchForOperation(op).first).map((q) => q.theirCall).toSet(), contains('K1ABC'));
      expect(sessionA.state, PeerSessionState.live);
    });

    test('an unseen operation is NOT taken from a peer on another account', () async {
      // The consent line: what two operators have already shared keeps
      // flowing, but an operation one of them has never seen does not cross
      // an account boundary — that needs the owner's say-so, and there is
      // nowhere yet for them to give it.
      deviceB.accountTag = 'account-2';
      final opA = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {opA.uuid};
      await deviceA.qsos.add(opA.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opA.uuid);
      final sessionB = deviceB.session(links.b, null);
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(await deviceB.operations.get(opA.uuid), isNull);
      expect(await deviceB.qsos.watchForOperation(opA.uuid).first, isEmpty);
      expect(sessionB.state, PeerSessionState.connected, reason: 'the pair stays up for ephemeral traffic — it is the durable sync that idles');
    });

    test('an unshared operation no longer crosses accounts, even one both already have', () async {
      // Membership is the consent step between accounts
      // (shared-operations.md §6.6). Without one, a paired peer on another
      // account, from whom the owner's device would carry everything up
      // through the owner's own account, feeds nothing.
      deviceB.accountTag = 'account-2';
      final (sessionA, _, op) = await pairedSessions();

      await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();

      expect(await deviceB.qsos.watchForOperation(op).first, isEmpty);
    });

    test('two devices signed in to nothing do not read as one account', () async {
      // Null must never match null: an account-less pair cannot show they
      // belong to one operator, and treating them as if they could would
      // hand the whole gate to anyone willing to sign out.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      final opA = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {opA.uuid};
      await deviceA.qsos.add(opA.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opA.uuid);
      final sessionB = deviceB.session(links.b, null);
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(await deviceB.operations.get(opA.uuid), isNull);
    });

    test('a device hearing its own announcement refuses itself instead of syncing with itself', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};

      final links = _LinkPair();
      // Same deviceId on both ends — a broadcast reflected back to its sender.
      final one = deviceA.session(links.a, op.uuid);
      final two = deviceA.session(links.b, op.uuid);
      await one.start();
      await two.start();
      await settle();

      expect(one.state, PeerSessionState.refused);
      expect(one.refusedReason, PeerRefusal.sameDevice);
    });

    test('a protocol-version mismatch is refused with a reason the far side can show', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      await sessionA.start();

      // A peer from a future (or past) build.
      links.b.send(
        utf8.encode(jsonEncode({'t': 'hello', 'v': peerProtocolVersion + 1, 'deviceId': 'device-b', 'deviceName': 'Phone', 'operationUuid': op.uuid})),
      );
      await settle();

      expect(sessionA.state, PeerSessionState.refused);
      expect(sessionA.refusedReason, PeerRefusal.protocolVersion);
    });
  });

  group('groups (peer-network.md §5.2)', () {
    late _Device deviceC;
    setUp(() => deviceC = _Device('device-c', 'Tablet'));
    tearDown(() => deviceC.dispose());

    Future<(PeerSession, PeerSession)> meet(_Device x, _Device y) async {
      final links = _LinkPair();
      final sx = x.session(links.a, null);
      final sy = y.session(links.b, null);
      await sx.start();
      await sy.start();
      await settle();
      return (sx, sy);
    }

    Future<void> approve(_Device approver, _Device guest) async {
      final (sa, sg) = await meet(approver, guest);
      expect(await sa.offer(), isTrue);
      await settle();
      await sg.acceptPairing();
      await settle();
      expect(sa.established, isTrue, reason: 'precondition: ${guest.deviceId} approved by ${approver.deviceId}');
      await sa.close();
    }

    test("a guest one of the account's devices approved is trusted by the others, asked of nobody", () async {
      // The point of groups: one approval, not one per pair of devices.
      deviceC.accountTag = null;
      await approve(deviceA, deviceC);
      await meet(deviceA, deviceB); // the list reaches B, on the same account
      final (sb, sc) = await meet(deviceB, deviceC);
      expect(sb.established, isTrue);
      expect(sc.established, isTrue);
    });

    test('a removed guest is out at once: its live session is let go, and it learns it is out', () async {
      deviceC.accountTag = null;
      await approve(deviceA, deviceC);
      final (sa, sc) = await meet(deviceA, deviceC);
      expect(sa.established, isTrue);

      await deviceA.groups.remove('account-1', 'device-c');
      expect(await sa.groupsChanged(), isFalse, reason: 'the lists no longer allow the session');
      expect(sa.state, PeerSessionState.closed, reason: 'closed at once, before a trusted on its way can establish it');
      await settle();
      expect((await deviceC.groups.all()).single.status, PeerGuestStatus.removed, reason: 'the list goes to the guest too');
      expect(sc.state, PeerSessionState.closed, reason: 'the guest lets go itself on the list that removes it');
    });

    test('a removal sticks against an older approval arriving late', () async {
      deviceC.accountTag = null;
      await approve(deviceA, deviceC);
      await meet(deviceA, deviceB);
      await deviceA.groups.remove('account-1', 'device-c');
      // B still holds the approval, and passes it back: it is older.
      await meet(deviceB, deviceA);
      expect((await deviceA.groups.all()).single.status, PeerGuestStatus.removed);
      expect((await deviceB.groups.all()).single.status, PeerGuestStatus.removed);
    });

    test('a guest of an account approves nobody into it', () async {
      // It would pass the account's radios to a device the account never saw.
      deviceB.accountTag = null;
      deviceC.accountTag = null;
      await approve(deviceA, deviceB);
      final (sb, sc) = await meet(deviceB, deviceC);
      expect(await sb.offer(), isFalse);
      await sc.ask();
      await settle();
      expect(sb.asksToPair, isFalse);
      expect(sc.state, PeerSessionState.refused, reason: 'the asking side hears nobody here can say yes');
      // An ask may name its group, and an ask naming the account is the one
      // that would slip in if only the guest's own choice of group guarded it.
      expect(await deviceB.groups.mayApprove(deviceA.accountTag!, null), isFalse);
    });

    test('devices with no account make a group of their own, which any of them approves into', () async {
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = null;
      await approve(deviceA, deviceB);
      final group = (await deviceA.groups.all()).first.groupId;
      expect(isAccountlessGroup(group), isTrue);
      expect({for (final r in await deviceB.groups.all()) r.deviceId}, {'device-a', 'device-b'}, reason: 'the first approval lists both');

      await approve(deviceB, deviceC);
      expect(
        {
          for (final r in await deviceC.groups.all())
            if (r.groupId == group) r.deviceId,
        },
        {'device-a', 'device-b', 'device-c'},
      );
      await meet(deviceB, deviceA); // B passes on the approval A missed
      final (sa, sc) = await meet(deviceA, deviceC);
      expect(sa.established, isTrue);
      expect(sc.established, isTrue);
    });

    test('a device with no account that joins another group leaves the first', () async {
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = 'account-3';
      await approve(deviceA, deviceB);
      final first = (await deviceA.groups.all()).first.groupId;
      await approve(deviceC, deviceB);

      final mine = {
        for (final r in await deviceB.groups.all())
          if (r.deviceId == 'device-b') r.groupId: r.status,
      };
      expect(mine, {first: PeerGuestStatus.left, 'account-3': PeerGuestStatus.active});
      final (sa, sb) = await meet(deviceA, deviceB);
      expect(sa.established, isFalse);
      expect(
        (await deviceA.groups.all()).firstWhere((r) => r.deviceId == 'device-b').status,
        PeerGuestStatus.left,
        reason: 'its leaving reaches the group it left, though they are no longer in one',
      );
      expect(sb.established, isFalse);
    });

    Future<void> stampAhead(_Device device, String groupId, String deviceId) async {
      final row = (await device.groups.all()).firstWhere((r) => r.groupId == groupId && r.deviceId == deviceId);
      final ahead = realNowMillis() + const Duration(hours: 1).inMilliseconds;
      await device.db.into(device.db.peerGuests).insertOnConflictUpdate(row.copyWith(statusStamp: ahead, nameStamp: ahead));
    }

    test('a device in no group that offers to two puts the second in the group the first made', () async {
      // Each offer named a group of its own; approved as offered, the second
      // fails the one-group rule and its device waits on an answer forever.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = null;
      final (sab, sb) = await meet(deviceA, deviceB);
      final (sac, sc) = await meet(deviceA, deviceC);
      expect(await sab.offer(), isTrue);
      expect(await sac.offer(), isTrue);
      await settle();
      // Both at once: two checks before either write would leave A in two.
      await Future.wait([sb.acceptPairing(), sc.acceptPairing()]);
      await settle();
      expect(sab.established, isTrue);
      expect(sac.established, isTrue);
      final mine = {
        for (final r in await deviceA.groups.all())
          if (r.deviceId == 'device-a' && r.status == PeerGuestStatus.active) r.groupId,
      };
      expect(mine, hasLength(1));
    });

    test('an offer made before this device left its group does not put it back in', () async {
      // Accepted as made, it would list the device active again, stamped
      // past its leaving, and every member would take it back.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = null;
      await approve(deviceA, deviceB);
      final first = (await deviceA.groups.all()).first.groupId;
      final (sa, sc) = await meet(deviceA, deviceC);
      expect(await sa.offer(), isTrue);
      await settle();
      await deviceA.groups.remove(first, 'device-a');

      await sc.acceptPairing();
      await settle();
      final status = (await deviceA.groups.all()).firstWhere((r) => r.groupId == first && r.deviceId == 'device-a').status;
      expect(status, PeerGuestStatus.left);
      expect(sa.established, isTrue, reason: 'the two make a group of their own instead');
    });

    test('a removal sticks against the approval of a device whose clock runs ahead', () async {
      // Stamped with its own clock, the removal is older than the approval
      // it replaces, and the approver hands the guest straight back.
      deviceC.accountTag = null;
      await approve(deviceA, deviceC);
      await stampAhead(deviceA, 'account-1', 'device-c');
      await meet(deviceA, deviceB);
      await deviceB.groups.remove('account-1', 'device-c');
      await meet(deviceB, deviceA);
      expect((await deviceA.groups.all()).single.status, PeerGuestStatus.removed);
      expect((await deviceB.groups.all()).single.status, PeerGuestStatus.removed);
    });

    test('a device with no account stays in the group it just joined, whatever the two approvers clocks say', () async {
      // The newest stamp would keep the old group, its approver's clock
      // being ahead, and leave the new one the moment it was joined.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = 'account-3';
      await approve(deviceA, deviceB);
      final first = (await deviceA.groups.all()).first.groupId;
      await stampAhead(deviceB, first, 'device-b');
      await approve(deviceC, deviceB);
      final mine = {
        for (final r in await deviceB.groups.all())
          if (r.deviceId == 'device-b') r.groupId: r.status,
      };
      expect(mine, {first: PeerGuestStatus.left, 'account-3': PeerGuestStatus.active});
    });

    test('a guest approved by a device removed before it approved is not taken', () async {
      // The removed device had not heard yet, so its own app still let it
      // approve; the device it approved would be trusted by every member.
      final deviceD = _Device('device-d', 'Watch');
      addTearDown(deviceD.dispose);
      for (final device in [deviceA, deviceB, deviceC, deviceD]) {
        device.accountTag = null;
      }
      await approve(deviceA, deviceB);
      await approve(deviceA, deviceC);
      await meet(deviceA, deviceB); // B knows C, so D will be told of C
      final group = (await deviceA.groups.all()).first.groupId;
      await deviceA.groups.remove(group, 'device-b');
      await meet(deviceA, deviceC);
      await approve(deviceB, deviceD);

      final (sc, sd) = await meet(deviceC, deviceD);
      expect(await deviceC.lists('device-d'), isFalse);
      expect(sc.established, isFalse);
      expect(sd.established, isFalse);
    });

    test('saying yes to an ask this device can no longer approve refuses it', () async {
      // Since the ask came, A became a guest of an account's group, and a
      // guest approves nobody: dropping the yes leaves B waiting forever.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = 'account-3';
      final (sa, sb) = await meet(deviceA, deviceB);
      await sb.ask();
      await settle();
      expect(sa.asksToPair, isTrue, reason: 'precondition: A is asked');
      await approve(deviceC, deviceA);

      await sa.acceptPairing();
      await settle();
      expect(sb.state, PeerSessionState.refused);
    });

    test('a device out of a group is sent only its own row of it', () async {
      // It needs to learn it is out, not who joined after it left.
      deviceA.accountTag = null;
      deviceB.accountTag = null;
      deviceC.accountTag = null;
      await approve(deviceA, deviceB);
      final group = (await deviceA.groups.all()).first.groupId;
      await deviceA.groups.remove(group, 'device-b');
      await approve(deviceA, deviceC);
      expect({for (final r in await deviceA.groups.listFor('device-b', null)) r.deviceId}, {'device-b'});
      expect({for (final r in await deviceA.groups.listFor('device-c', null)) r.deviceId}, {'device-a', 'device-b', 'device-c'});
    });

    /// A guest list row saying [deviceId] is active in [groupId], or at
    /// [status], as anyone who can open a link may write one.
    Map<String, dynamic> row(String groupId, String deviceId, {String approvedBy = 'device-z', int? stamp, String status = PeerGuestStatus.active}) => {
      'groupId': groupId,
      'deviceId': deviceId,
      'name': deviceId,
      'nameStamp': stamp ?? 1,
      'status': status,
      'approvedBy': approvedBy,
      'approvedByName': approvedBy,
      'approvedAtMillis': 1,
      'statusStamp': stamp ?? 1,
    };

    /// A session of [device]'s with a peer that is only a link: it says
    /// hello as [as], signed in to [account], declares trust and sends
    /// [rows], and nobody taps anything.
    Future<(PeerSession, _MemoryLink)> crafted(_Device device, List<Map<String, dynamic>> rows, {String as = 'device-x', String? account}) async {
      final links = _LinkPair();
      final session = device.session(links.a, null);
      await session.start();
      for (final message in [PeerMessage.hello(deviceId: as, deviceName: 'Stranger', accountTag: account), PeerMessage.trusted(), PeerMessage.guests(rows)]) {
        links.b.send(message.encode());
      }
      await settle();
      return (session, links.b);
    }

    /// The groups [device] holds itself in, by its lists.
    Future<Set<String>> groupsOf(_Device device) async => PeerGroupStore.groupsOf(await device.groups.all(), device.deviceId, null);

    test('a list nobody asked for puts nobody in a group: its operator is asked first', () async {
      // Merged as it came, two rows and a `trusted` from anyone who can open
      // a link are an approval, radios included, and take the device out of
      // its own group.
      const forged = '${peerGroupPrefix}forged';
      for (final account in ['account-1', null]) {
        final device = _Device('device-v', 'Victim')..accountTag = account;
        addTearDown(device.dispose);
        if (account == null) await device.groupWith('device-b', peerName: 'Phone');
        final before = await device.groups.all();

        final (session, _) = await crafted(device, [
          row(forged, 'device-v'),
          row(forged, 'device-x'),
          row('${peerGroupPrefix}other', 'device-x', status: PeerGuestStatus.left),
        ]);
        expect(session.localTrusts, isFalse, reason: 'signed in to $account');
        expect(session.established, isFalse);
        expect(await device.groups.all(), before);
        expect(session.peerOffer, forged, reason: 'it is an offer, which this operator may still take');

        await session.acceptPairing();
        await settle();
        expect(session.established, isTrue);
        expect(await groupsOf(device), {forged});
      }
    });

    test('a list claiming a place in this device’s own group changes nothing there, a removed guest’s included', () async {
      // The sender's own row is no evidence of the sender: judged by it, a
      // removed guest is back with one later stamp, for every device there,
      // and any stranger may add others or remove those in it.
      deviceA.accountTag = null;
      await deviceA.groupWith('device-b', peerName: 'Phone');
      final group = (await groupsOf(deviceA)).single;
      await deviceA.groups.approve(group, deviceId: 'device-x', name: 'Gone', localName: 'Laptop');
      await deviceA.groups.remove(group, 'device-x');
      // Not the names, which follow each hello.
      Future<Map<String, String>> places() async => {for (final held in await deviceA.groups.all()) held.deviceId: held.status};
      final before = await places();
      final later = realNowMillis() + const Duration(hours: 1).inMilliseconds;

      for (final as in ['device-x', 'device-y']) {
        final (session, _) = await crafted(deviceA, [
          row(group, as, approvedBy: 'device-b', stamp: later),
          row(group, 'device-a', stamp: later),
          row(group, 'device-w', approvedBy: 'device-b', stamp: later),
          row(group, 'device-b', stamp: later, status: PeerGuestStatus.removed),
        ], as: as);
        expect(session.localTrusts, isFalse, reason: as);
        expect(session.asksToPair, isFalse, reason: 'meeting is no question');
        expect(await places(), before);
      }
    });

    test('a list from before this device left a group offers it no way back', () async {
      // Read as it stands, every device yet to hear of the leaving would
      // have the operator asked to undo it.
      deviceA.accountTag = null;
      await deviceA.groupWith('device-b', peerName: 'Phone');
      final group = (await groupsOf(deviceA)).single;
      final stale = [for (final held in await deviceA.groups.all()) held.toJson()];
      await deviceA.groups.remove(group, 'device-a');
      final (session, _) = await crafted(deviceA, stale, as: 'device-b');
      expect(session.pairable, isTrue, reason: 'precondition: a stranger again');
      expect(session.peerOffer, isNull);
    });

    test('an account tag that names an account-less group is no account', () async {
      // A hello says its own account. Read as one, the group's id, which a
      // removed guest or an offer declined still knows, is a way in.
      deviceA.accountTag = null;
      await deviceA.groupWith('device-b', peerName: 'Phone');
      final group = (await groupsOf(deviceA)).single;
      final (session, _) = await crafted(deviceA, [row(group, 'device-x')], account: group);
      expect(session.localTrusts, isFalse);
      expect(await deviceA.lists('device-x'), isFalse);
      expect(await deviceA.groups.listFor('device-x', group), isEmpty, reason: 'nor is it told who is in the group');
    });

    test('a device trusted by the account it says does not list itself as a guest', () async {
      // Its hello is trusted for as long as it says that account. A row of
      // its own would leave it trusted after it stops.
      deviceB.accountTag = null;
      await approve(deviceA, deviceB);
      for (final device in [deviceA, deviceB]) {
        final (session, _) = await crafted(device, [row('account-1', 'device-x')], account: 'account-1');
        expect(session.localTrusts, isTrue, reason: 'precondition: the account is what it is trusted by');
        expect(await device.lists('device-x'), isFalse, reason: device.name);
      }
    });

    test('one yes joins one list: a later one moves this device nowhere', () async {
      deviceA.accountTag = null;
      final (session, link) = await crafted(deviceA, [row('${peerGroupPrefix}one', 'device-a'), row('${peerGroupPrefix}one', 'device-x')]);
      await session.acceptPairing();
      await settle();
      link.send(PeerMessage.guests([row('${peerGroupPrefix}two', 'device-a', stamp: 9), row('${peerGroupPrefix}two', 'device-x', stamp: 9)]).encode());
      await settle();
      expect(await groupsOf(deviceA), {'${peerGroupPrefix}one'});
    });

    test('a Join does not let the peer into this device’s group: that is asked as an Add', () async {
      // The yes was to this device joining the peer's devices. Taken as an
      // approval, a peer that also claims this device's own group enters it.
      final (session, link) = await crafted(deviceA, [row('account-1', 'device-x')]);
      expect(await session.ask(), isFalse, reason: 'nothing to wait on');
      expect(session.awaitingAnswer, isFalse);
      expect(session.peerAsks, isTrue);
      expect(session.established, isFalse);
      expect(await deviceA.lists('device-x'), isFalse);

      // The same when the peer's offer brought the Join about.
      final (offered, link2) = await crafted(deviceB, const []);
      link2.send(PeerMessage.groupOffer('account-1').encode());
      await settle();
      await offered.acceptPairing();
      link2.send(PeerMessage.guests([row('account-1', 'device-x')]).encode());
      await settle();
      expect(await deviceB.lists('device-x'), isFalse);
      expect((offered.peerOffer, offered.peerAsks), (null, true), reason: 'the row asks Add, not Join again');
      expect(link._isClosed, isFalse);
    });

    group('approved while the other was away', () {
      // The approved device trusts the other by its list. The other has only
      // its word, and nothing the approved device still has to say yes to:
      // an Add or a Join that waits for it waits forever.

      test('is added by one tap of a device that may approve, and asked about on its Join', () async {
        deviceC.accountTag = null;
        await approve(deviceA, deviceC); // B, on the same account, is away
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(sc.localTrusts, isTrue, reason: 'precondition: C goes by its list');
        expect(sb.localTrusts, isFalse, reason: 'its word alone');
        expect(await sb.offer(), isTrue);
        await settle();
        expect((sb.established, sc.established), (true, true));
        expect((await deviceB.groups.all()).single.approvedBy, 'device-b', reason: 'an approval of its own, not the one it was told of');

        final deviceD = _Device('device-d', 'Desktop');
        addTearDown(deviceD.dispose);
        final (sd, sc2) = await meet(deviceD, deviceC);
        expect(await sd.ask(), isFalse);
        expect((sd.awaitingAnswer, sd.peerAsks), (false, true), reason: 'its operator is asked to add C');
        await sd.acceptPairing();
        await settle();
        expect((sd.established, sc2.established), (true, true));
      });

      test('is let in as soon as a device both know passes the approval on, over the link already up', () async {
        deviceC.accountTag = null;
        await approve(deviceA, deviceC);
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(sb.established, isFalse);
        await meet(deviceA, deviceB);
        expect(await sb.groupsChanged(), isTrue);
        await settle();
        expect((sb.established, sc.established), (true, true));
      });

      test('two guests of one account: neither may add the other, and a Join says so instead of waiting', () async {
        // Taken on its yes, the row would go on to the account's devices: a
        // guest approving another into the account.
        deviceB.accountTag = null;
        deviceC.accountTag = null;
        await approve(deviceA, deviceB);
        await approve(deviceA, deviceC); // B is away, and then A is
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(await sb.offer(), isFalse);
        expect(await sb.ask(), isFalse);
        await settle();
        expect(sb.awaitingAnswer, isFalse);
        expect((sb.state, sc.state), (PeerSessionState.refused, PeerSessionState.refused), reason: 'as an ask to any guest ends');
        expect(await deviceB.lists('device-c'), isFalse);

        // The account's device passes it on, and no tap is needed.
        await meet(deviceA, deviceB);
        final (sb2, sc2) = await meet(deviceB, deviceC);
        expect((sb2.established, sc2.established), (true, true));
      });

      test('two guests of one account, one signed in to another: its Add asks the other operator, as with a stranger', () async {
        deviceB.accountTag = 'account-2';
        deviceC.accountTag = null;
        await approve(deviceA, deviceB);
        await approve(deviceA, deviceC);
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(await sb.offer(), isTrue);
        await settle();
        expect(sc.peerOffer, 'account-2', reason: 'C trusts B already, and must still answer');
        await sc.acceptPairing();
        await settle();
        expect((sb.established, sc.established), (true, true));
        expect(await groupsOf(deviceC), {'account-2'});
      });

      test('two guests of one account, the other signed in: a Join asks its operator, as with a stranger', () async {
        deviceB.accountTag = null;
        deviceC.accountTag = 'account-3';
        await approve(deviceA, deviceB);
        await approve(deviceA, deviceC);
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(await sb.ask(), isTrue);
        await settle();
        expect(sc.peerAsks, isTrue, reason: 'C trusts B already, and must still answer');
        await sc.acceptPairing();
        await settle();
        expect((sb.established, sc.established), (true, true));
        expect(await groupsOf(deviceB), {'account-3'});
      });

      test('a device signed in since still adds into the group with no account it is in', () async {
        // It offers its account's group, and C, which trusts it by the other
        // one, would be made to leave that to answer.
        for (final device in [deviceA, deviceB, deviceC]) {
          device.accountTag = null;
        }
        await approve(deviceA, deviceB);
        await approve(deviceA, deviceC); // B is away
        final group = await groupsOf(deviceC);
        deviceB.accountTag = 'account-2';
        final (sb, sc) = await meet(deviceB, deviceC);
        expect(await sb.offer(), isTrue);
        await settle();
        expect((sb.established, sc.established), (true, true));
        expect(await groupsOf(deviceC), group);
      });

      test('an Add or a Join made before the list came is settled by it', () async {
        // A tap that dials acts on the hello, ahead of the list behind it.
        Future<PeerSession> tapped(_Device device, _Device guest, {required bool join}) async {
          final links = _LinkPair();
          var tapped = false;
          final session = device.session(
            links.a,
            null,
            onChanged: (s) {
              if (tapped || !s.pairable) return;
              tapped = true;
              unawaited(join ? s.ask() : s.offer());
            },
          );
          await session.start();
          await guest.session(links.b, null).start();
          await settle();
          expect(tapped, isTrue, reason: 'precondition');
          return session;
        }

        deviceC.accountTag = null;
        await approve(deviceA, deviceC);
        final joins = await tapped(deviceB, deviceC, join: true);
        expect((joins.awaitingAnswer, joins.peerAsks), (false, true));
        await joins.close();
        final adds = await tapped(deviceB, deviceC, join: false);
        expect(adds.established, isTrue);

        final earlier = _Device('device-g', 'Watch')..accountTag = null;
        final later = _Device('device-h', 'Desktop')..accountTag = null;
        addTearDown(earlier.dispose);
        addTearDown(later.dispose);
        await approve(deviceA, earlier);
        await approve(deviceA, later);
        final guests = await tapped(earlier, later, join: true);
        expect(guests.state, PeerSessionState.refused, reason: 'neither guest may say yes');
      });

      test('a question reopened on a trusted peer is not asked again once answered', () async {
        // The answer is on its way while this side still waits for the
        // peer's trust: open until then, the prompt comes back over it.
        deviceB.accountTag = null;
        deviceC.accountTag = 'account-3';
        await approve(deviceA, deviceB);
        await approve(deviceA, deviceC);
        final links = _LinkPair();
        final session = deviceC.session(links.a, null);
        await session.start();
        links.b.send(PeerMessage.hello(deviceId: 'device-b', deviceName: 'Phone').encode());
        links.b.send(PeerMessage.groupAsk().encode());
        await settle();
        expect(session.asksToPair, isTrue, reason: 'precondition');
        await session.acceptPairing();
        await settle();
        expect(session.established, isFalse, reason: 'precondition: the peer has not answered');
        expect(session.asksToPair, isFalse);
      });

      test('a list cut off before it reached this device is an offer when the two meet again', () async {
        // Its operator agreed on a link that died: the approver trusts this
        // device, and would answer neither an Add nor a Join of its own.
        deviceC.accountTag = null;
        await deviceA.groups.approve('account-1', deviceId: 'device-c', name: 'Tablet', localName: 'Laptop');
        final (sa, sc) = await meet(deviceA, deviceC);
        expect(sc.peerOffer, 'account-1');
        expect(await sc.offer(), isFalse, reason: 'the offer stands, as any does');
        await sc.acceptPairing();
        await settle();
        expect((sa.established, sc.established), (true, true));
      });
    });
  });

  group('catch-up and live sync', () {
    test('a backlog logged before connecting reaches the peer on catch-up', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D', userTitle: 'Shared');
      await deviceB.operations.mergeFromPeer([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
      ]);
      deviceA.outbox.carried = {op.uuid};
      deviceB.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'K1ABC'},
      });
      await deviceA.outbox.scanNow();

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      final sessionB = deviceB.session(links.b, op.uuid);
      await sessionA.start();
      await sessionB.start();
      await settle();

      final onB = await deviceB.qsos.watchForOperation(op.uuid).first;
      expect(onB.map((q) => q.theirCall).toSet(), {'W1AW', 'K1ABC'});
    });

    test('a QSO logged while live reaches the peer without a reconnect', () async {
      final (sessionA, _, op) = await pairedSessions();

      await deviceA.qsos.add(op, {
        'their': {'call': 'EA4XYZ'},
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();

      final onB = await deviceB.qsos.watchForOperation(op).first;
      expect(onB.map((q) => q.theirCall), ['EA4XYZ']);
    });

    test('sync is bidirectional over one link — both devices end up with both logs', () async {
      final (sessionA, sessionB, op) = await pairedSessions();

      await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceB.qsos.add(op, {
        'their': {'call': 'K1ABC'},
      });
      await deviceA.outbox.scanNow();
      await deviceB.outbox.scanNow();
      await sessionA.pushLocal();
      await sessionB.pushLocal();
      await settle();

      final onA = await deviceA.qsos.watchForOperation(op).first;
      final onB = await deviceB.qsos.watchForOperation(op).first;
      expect(onA.map((q) => q.theirCall).toSet(), {'W1AW', 'K1ABC'});
      expect(onB.map((q) => q.theirCall).toSet(), {'W1AW', 'K1ABC'});
    });

    test('a backlog larger than one batch is delivered completely, in order', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceB.operations.mergeFromPeer([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
      ]);
      deviceA.outbox.carried = {op.uuid};
      deviceB.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      for (var i = 0; i < 25; i++) {
        await deviceA.qsos.add(op.uuid, {
          'their': {'call': 'W${i}AW'},
          'startAtMillis': 1000 + i,
        });
      }
      await deviceA.outbox.scanNow();

      final links = _LinkPair();
      // A batch limit far below the backlog, so completion depends on the
      // ack-driven continuation rather than one lucky oversized message.
      final sessionA = PeerSession(
        link: links.a,
        localDeviceId: 'device-a',
        localDeviceName: 'Laptop',
        sharedOperationUuid: op.uuid,
        localAccountTag: deviceA.accountTag,
        outbox: deviceA.outbox,
        cursors: deviceA.cursors,
        groups: deviceA.groups,
        operations: deviceA.operations,
        qsos: deviceA.qsos,
        batchLimit: 4,
      );
      final sessionB = deviceB.session(links.b, op.uuid);
      await sessionA.start();
      await sessionB.start();
      await settle();

      final onB = await deviceB.qsos.watchForOperation(op.uuid).first;
      expect(onB, hasLength(25));
      expect(sessionB.state, PeerSessionState.live);
    });

    test('a serve interrupted mid-backlog does not pin the session at syncing', () async {
      // `syncing` must mean a batch is really in train. The operator closing
      // the operation between a full batch and its ack leaves the serve
      // stalled with no ack coming — and a session that reads "Syncing…"
      // forever afterwards is a healthy link the operator sees as broken.
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      for (var i = 0; i < 6; i++) {
        await deviceA.qsos.add(op.uuid, {
          'their': {'call': 'W${i}AW'},
          'startAtMillis': 1000 + i,
        });
      }
      await deviceA.outbox.scanNow();

      final links = _LinkPair();
      final sessionA = PeerSession(
        link: links.a,
        localDeviceId: 'device-a',
        localDeviceName: 'Laptop',
        sharedOperationUuid: op.uuid,
        localAccountTag: deviceA.accountTag,
        outbox: deviceA.outbox,
        cursors: deviceA.cursors,
        groups: deviceA.groups,
        operations: deviceA.operations,
        qsos: deviceA.qsos,
        // Below the backlog, so the first batch A sends says hasMore.
        batchLimit: 2,
      );
      await sessionA.start();

      // A hand-driven peer: it shares the operation and answers A's own
      // catch-up with nothing, so A's RECEIVE direction settles — then it
      // asks for the backlog and never acks a byte of it.
      links.b.send(PeerMessage.hello(deviceId: 'device-b', deviceName: 'Phone', operationUuid: op.uuid, accountTag: 'account-1').encode());
      links.b.send(PeerMessage.trusted().encode());
      links.b.send(PeerMessage.eventsBatch(op.uuid, const [], hasMore: false).encode());
      links.b.send(PeerMessage.catchUp(op.uuid, 0).encode());
      await settle();
      expect(sessionA.state, PeerSessionState.syncing, reason: 'sanity: a full batch went out and its ack is outstanding');

      await sessionA.setSharing(null);
      await settle();

      expect(sessionA.state, PeerSessionState.live, reason: 'A serves nothing now, so the abandoned batch must stop counting as in train');
    });

    test('a reconnect resumes from the cursor instead of replaying the whole log', () async {
      final (sessionA, sessionB, op) = await pairedSessions();
      await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();
      expect(await deviceB.qsos.watchForOperation(op).first, hasLength(1));

      await sessionA.close();
      await sessionB.close();
      await settle();

      // Logged while the link was down.
      await deviceA.qsos.add(op, {
        'their': {'call': 'K1ABC'},
      });
      await deviceA.outbox.scanNow();

      final links2 = _LinkPair();
      var recordsSentByA = 0;
      links2.a.onSend = (raw) {
        final message = PeerMessage.decode(raw);
        if (message?.type == PeerMessageType.events) recordsSentByA += message!.events.length;
      };
      final sessionA2 = deviceA.session(links2.a, op);
      final sessionB2 = deviceB.session(links2.b, op);
      await sessionA2.start();
      await sessionB2.start();
      await settle();

      expect(await deviceB.qsos.watchForOperation(op).first, hasLength(2));
      expect(recordsSentByA, 1, reason: 'only the QSO logged while disconnected should cross — the cursor covers the rest');
    });

    test('concurrent edits made while disconnected converge on the newer one, both sides', () async {
      final (sessionA, sessionB, op) = await pairedSessions();
      final qso = await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
        'notes': 'original',
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();
      expect((await deviceB.qsos.watchForOperation(op).first).single.notes, 'original');

      await sessionA.close();
      await sessionB.close();
      await settle();

      // Both operators edit the same contact while out of contact. The
      // revision stamps are real wall-clock milliseconds, so the delay is
      // what makes "B edited later" true rather than a coin flip on a tie —
      // a same-millisecond tie is a real (if unlikely) way for LWW to leave
      // the two devices disagreeing, and this test deliberately does not
      // pretend otherwise by asserting on one.
      final onA = (await deviceA.qsos.watchForOperation(op).first).single;
      await deviceA.qsos.update(Qso(uuid: onA.uuid, operationUuid: op, data: {...onA.data, 'notes': 'from A'}));
      await Future<void>.delayed(const Duration(milliseconds: 5));
      final onB = (await deviceB.qsos.watchForOperation(op).first).single;
      await deviceB.qsos.update(Qso(uuid: onB.uuid, operationUuid: op, data: {...onB.data, 'notes': 'from B'}));

      await deviceA.outbox.scanNow();
      await deviceB.outbox.scanNow();

      final links2 = _LinkPair();
      final sessionA2 = deviceA.session(links2.a, op);
      final sessionB2 = deviceB.session(links2.b, op);
      await sessionA2.start();
      await sessionB2.start();
      await settle();

      expect((await deviceA.qsos.watchForOperation(op).first).single.notes, 'from B', reason: "A's own older edit must lose to the newer revision it receives");
      expect((await deviceB.qsos.watchForOperation(op).first).single.notes, 'from B', reason: "B's newer edit must survive A's replay of the older one");
      expect(qso.uuid, onA.uuid);
    });
  });

  group('the cursor never runs ahead of what was committed', () {
    test('an apply that throws leaves the cursor where it was, and the batch redelivers', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceB.operations.mergeFromPeer([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
      ]);
      deviceA.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');
      await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();

      final failingQsos = _FailingQsosRepository(deviceB.db);
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      final sessionB = PeerSession(
        link: links.b,
        localDeviceId: 'device-b',
        localDeviceName: 'Phone',
        sharedOperationUuid: op.uuid,
        localAccountTag: deviceB.accountTag,
        outbox: deviceB.outbox,
        cursors: deviceB.cursors,
        groups: deviceB.groups,
        operations: deviceB.operations,
        qsos: failingQsos,
      );
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(failingQsos.attempts, 1, reason: 'the batch was delivered and the apply was attempted');
      expect(await deviceB.qsos.watchForOperation(op.uuid).first, isEmpty, reason: 'the apply threw, so nothing landed');
      expect(
        await deviceB.cursors.lastAppliedSeq('device-a', op.uuid),
        0,
        reason: 'a cursor advanced past an apply that never committed loses that record forever',
      );

      // A fresh session re-requests from the unmoved cursor, and this time
      // the apply succeeds.
      final links2 = _LinkPair();
      final sessionA2 = deviceA.session(links2.a, op.uuid);
      final sessionB2 = PeerSession(
        link: links2.b,
        localDeviceId: 'device-b',
        localDeviceName: 'Phone',
        sharedOperationUuid: op.uuid,
        localAccountTag: deviceB.accountTag,
        outbox: deviceB.outbox,
        cursors: deviceB.cursors,
        groups: deviceB.groups,
        operations: deviceB.operations,
        qsos: failingQsos,
      );
      await sessionA2.start();
      await sessionB2.start();
      await settle();

      expect(await deviceB.qsos.watchForOperation(op.uuid).first, hasLength(1));
      expect(await deviceB.cursors.lastAppliedSeq('device-a', op.uuid), greaterThan(0));
    });

    // A record that can never apply fails its batch on every reconnect: with
    // no count of the attempts, the pair loops connect, fail, reconnect and
    // the rest of the operation never arrives.
    Future<(String, List<List<PeerSkippedRecord>>, _PoisonedQsosRepository)> stuckBatch({
      required bool failAll,
      int reconnects = 3,
      bool keepLogging = false,
    }) async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceB.operations.mergeFromPeer([
        {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
      ]);
      deviceA.outbox.carried = {op.uuid};
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');
      for (final call in ['W1AW', 'BAD', 'K2ABC']) {
        await deviceA.qsos.add(op.uuid, {
          'their': {'call': call},
        });
      }
      await deviceA.outbox.scanNow();

      final poisoned = _PoisonedQsosRepository(deviceB.db, failAll: failAll);
      final failures = PeerApplyFailures();
      final skipped = <List<PeerSkippedRecord>>[];
      for (var i = 0; i < reconnects; i++) {
        if (keepLogging) {
          await deviceA.qsos.add(op.uuid, {
            'their': {'call': 'N${i}XX'},
          });
          await deviceA.outbox.scanNow();
        }
        final links = _LinkPair();
        final sessionA = deviceA.session(links.a, op.uuid);
        final sessionB = PeerSession(
          link: links.b,
          localDeviceId: 'device-b',
          localDeviceName: 'Phone',
          sharedOperationUuid: op.uuid,
          localAccountTag: deviceB.accountTag,
          outbox: deviceB.outbox,
          cursors: failAll ? _LockedCursorStore(deviceB.db) : deviceB.cursors,
          groups: deviceB.groups,
          operations: deviceB.operations,
          qsos: poisoned,
          applyFailures: failures,
          onRecordsSkipped: (_, records) => skipped.add(records),
        );
        await sessionA.start();
        await sessionB.start();
        await settle();
      }
      return (op.uuid, skipped, poisoned);
    }

    test('a batch that keeps failing skips only the record that fails, and the rest arrives', () async {
      final (op, skipped, _) = await stuckBatch(failAll: false, reconnects: 2);
      expect(skipped, isEmpty, reason: 'a failure that clears on retry, as a lock does, must cost nothing');
      expect(await deviceB.cursors.lastAppliedSeq('device-a', op), 0);

      final (op3, skipped3, _) = await stuckBatch(failAll: false);
      expect([for (final qso in await deviceB.qsos.watchForOperation(op3).first) qso.theirCall]..sort(), ['K2ABC', 'W1AW']);
      expect(skipped3.single.single.isQso, isTrue);
      final bad = (await deviceA.qsos.watchForOperation(op3).first).singleWhere((qso) => qso.theirCall == 'BAD');
      expect(skipped3.single.single.uuid, bad.uuid, reason: 'the operator and the report hear of the one record lost');
      expect(await deviceB.cursors.lastAppliedSeq('device-a', op3), greaterThan(0), reason: 'past the bad record, or it wedges the pair again');
    });

    test('a sender still logging between reconnects does not restart the count', () async {
      final (op, skipped, _) = await stuckBatch(failAll: false, keepLogging: true);
      expect(skipped.single.single.isQso, isTrue, reason: 'each reconnect serves a longer batch from the same cursor, and it is still the same stuck batch');
      expect(await deviceB.cursors.lastAppliedSeq('device-a', op), greaterThan(0));
    });

    test('a database refusing writes skips nothing', () async {
      final (op, skipped, poisoned) = await stuckBatch(failAll: true, reconnects: 4);
      expect(poisoned.attempts, greaterThan(4), reason: 'it was tried record by record');
      expect(skipped, isEmpty, reason: 'its records fail one by one too, and skipping them would lose the batch to a lock');
      expect(await deviceB.cursors.lastAppliedSeq('device-a', op), 0);
    });
  });

  group('the trust gate holds under a hostile peer', () {
    test('a catchUp arriving before the handshake completes extracts nothing', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};
      await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      await sessionA.start();

      // No hello, no trust — straight to asking for the log.
      final received = <PeerMessage>[];
      links.b.inbound.listen((raw) {
        final message = PeerMessage.decode(raw);
        if (message != null) received.add(message);
      });
      // The real uuid on purpose: beacons leak it, so an attacker has it,
      // and this test must prove the TRUST gate alone stops the extraction.
      links.b.send(PeerMessage.catchUp(op.uuid, 0).encode());
      await settle();

      expect(received.where((m) => m.type == PeerMessageType.events), isEmpty, reason: 'an unauthenticated catchUp must not be answered with the log');
    });

    /// A device on the segment claiming a trusted id, which this side has
    /// accepted, sharing an operation with one QSO in its outbox. What it
    /// sends next is up to the test.
    Future<(PeerSession, _MemoryLink, List<PeerMessage>, String)> helloFromTrustedId() async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};
      await deviceA.qsos.add(op.uuid, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await deviceA.groupWith('device-b', peerName: 'Phone');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      await sessionA.start();
      final received = <PeerMessage>[];
      links.b.inbound.listen((raw) {
        final message = PeerMessage.decode(raw);
        if (message != null) received.add(message);
      });
      links.b.send(PeerMessage.hello(deviceId: 'device-b', deviceName: 'Phone').encode());
      await settle();
      expect(sessionA.localTrusts, isTrue, reason: 'precondition: this side trusts the id it was given');
      return (sessionA, links.b, received, op.uuid);
    }

    test('a peer that sends its hello but never its trusted reads nothing', () async {
      // Trusted by this side but never established, such a session is in no
      // peer list, so nothing on screen shows it. Were this side's trust
      // alone enough to serve a catch-up, it could read the open
      // operation's log unseen.
      final (sessionA, link, received, opUuid) = await helloFromTrustedId();

      link.send(PeerMessage.catchUp(opUuid, 0).encode());
      await settle();

      expect(sessionA.established, isFalse);
      expect(received.where((m) => m.type == PeerMessageType.events), isEmpty, reason: 'a catchUp before mutual trust must not be answered with the log');
    });

    test('a peer that sends its hello but never its trusted cannot ack its way to the log', () async {
      // An ack is answered with the batch after it, from the operation this
      // side shares since before the hello, with no catch-up asked for
      // first. Gated on this side's trust alone, an ack of 0 would send the
      // whole log to a session nothing on screen shows.
      final (sessionA, link, received, opUuid) = await helloFromTrustedId();

      link.send(PeerMessage.ack(opUuid, 0).encode());
      await settle();

      expect(sessionA.established, isFalse);
      expect(received.where((m) => m.type == PeerMessageType.events), isEmpty, reason: 'an ack before mutual trust must not be answered with the log');
    });

    test('a trusted peer asking for an UNSHARED operation gets silence, not the log', () async {
      // The outbox keeps roughly one row per record of every operation ever
      // shared, indefinitely. Sharing is the operator's per-operation
      // consent, so a peer — even a trusted one — asking for an operation
      // this side is not currently sharing must extract nothing: without
      // this, closing an operation would not end its exposure.
      final opShared = await deviceA.operations.create(stationCall: 'KI2D');
      final opClosed = await deviceA.operations.create(stationCall: 'KI2D/P');
      deviceA.outbox.carried = {opClosed.uuid};
      await deviceA.qsos.add(opClosed.uuid, {
        'their': {'call': 'SECRET1'},
      });
      await deviceA.outbox.scanNow();
      deviceA.outbox.carried = {opShared.uuid};
      await deviceA.outbox.scanNow();
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opShared.uuid);
      final sessionB = deviceB.session(links.b, opShared.uuid);
      await sessionA.start();
      await sessionB.start();
      await settle();
      expect(sessionA.state, PeerSessionState.live, reason: 'sanity: fully established');

      final received = <PeerMessage>[];
      links.b.onSend = null;
      final linkB = links.b;
      // B "goes rogue" below the session: raw catch-up for the closed
      // operation, on an otherwise legitimate, fully trusted link.
      var closedOpEvents = 0;
      linkB.peer.onSend = null;
      links.a.onSend = (raw) {
        final message = PeerMessage.decode(raw);
        if (message?.type == PeerMessageType.events && message!.operationUuid == opClosed.uuid && message.events.isNotEmpty) {
          closedOpEvents += message.events.length;
        }
        if (message != null) received.add(message);
      };
      linkB.send(PeerMessage.catchUp(opClosed.uuid, 0).encode());
      await settle();

      expect(closedOpEvents, 0, reason: 'rows for an operation no longer shared must never be served');
    });

    test('a trusted peer pushing events for an UNSHARED operation writes nothing', () async {
      // The write-side twin of the catch-up guard above: a batch is applied
      // only for the operation this side ASKED for. An unsolicited one aimed
      // at an operation nobody is catching up on writes nothing — which
      // bounds a confused or stale peer, not a determined one: declaring the
      // operation first would get it in (see _onEvents' comment on what this
      // gate is and is not).
      final opShared = await deviceA.operations.create(stationCall: 'KI2D');
      final opClosed = await deviceA.operations.create(stationCall: 'KI2D/P');
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, opShared.uuid);
      final sessionB = deviceB.session(links.b, opShared.uuid);
      await sessionA.start();
      await sessionB.start();
      await settle();
      expect(sessionA.state, PeerSessionState.live, reason: 'sanity: fully established');

      links.b.send(
        PeerMessage.eventsBatch(opClosed.uuid, [
          PeerEventPayload(
            seq: 1,
            kind: PeerEventKind.qso,
            data: {
              'uuid': 'injected-into-closed',
              'operation': opClosed.uuid,
              'their': {'call': 'N0PE'},
              'updatedAtMillis': 9999999999999,
            },
          ).toJson(),
        ], hasMore: false).encode(),
      );
      await settle();

      expect(await deviceA.qsos.get('injected-into-closed'), isNull);
      expect(await deviceA.cursors.lastAppliedSeq('device-b', opClosed.uuid), 0, reason: 'nor may the rejected batch move any cursor');
    });

    test('events arriving from a peer this side has not trusted are not applied', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      deviceA.outbox.carried = {op.uuid};

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      await sessionA.start();
      await settle();

      links.b.send(
        PeerMessage.eventsBatch(op.uuid, [
          PeerEventPayload(
            seq: 1,
            kind: PeerEventKind.qso,
            data: {
              'uuid': 'injected-qso',
              'operation': op.uuid,
              'their': {'call': 'N0PE'},
              'updatedAtMillis': 9999999999999,
            },
          ).toJson(),
        ], hasMore: false).encode(),
      );
      await settle();

      expect(await deviceA.qsos.get('injected-qso'), isNull);
    });
  });

  group('the ephemeral channel', () {
    test('an established pair exchanges ephemeral messages both ways', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final seenByA = <PeerMessage>[];
      final seenByB = <PeerMessage>[];
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid, onEphemeral: (_, m) => seenByA.add(m));
      // Different operation on purpose: ephemeral traffic must not depend on
      // the durable sync being engaged.
      final sessionB = deviceB.session(links.b, null, onEphemeral: (_, m) => seenByB.add(m));
      await sessionA.start();
      await sessionB.start();
      await settle();

      sessionA.sendEphemeral(const PeerMessage('position', {'lat': 40.7, 'lon': -74.0}));
      sessionB.sendEphemeral(const PeerMessage('catStatus', {'freqKHz': 14285.0}));
      await settle();

      expect(seenByB.single.type, 'position');
      expect(seenByB.single.fields['lat'], 40.7);
      expect(seenByA.single.type, 'catStatus');
    });

    test('nothing ephemeral is sent or delivered before mutual trust', () async {
      // The security property, both directions. A peer that has not been
      // welcomed must neither feed this device positions nor receive its
      // own — an untrusted device tuning a radio is the concrete stake.
      final op = await deviceA.operations.create(stationCall: 'KI2D');

      final seenByA = <PeerMessage>[];
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid, onEphemeral: (_, m) => seenByA.add(m));
      await sessionA.start();
      await settle();

      // Inbound from a stranger mid-handshake: dropped before the callback.
      links.b.send(const PeerMessage('position', {'lat': 1.0}).encode());
      await settle();
      expect(seenByA, isEmpty);

      // Outbound while not established: dropped at the send.
      final sent = <String>[];
      links.a.onSend = (raw) {
        final message = PeerMessage.decode(raw);
        if (message != null) sent.add(message.type);
      };
      sessionA.sendEphemeral(const PeerMessage('position', {'lat': 2.0}));
      await settle();
      expect(sent, isEmpty);
    });

    test('a type from a newer build reaches the consumer instead of being eaten', () async {
      // Forward compatibility is the point of routing UNKNOWN types to the
      // callback: a consumer that cares can act, one that does not ignores
      // it, and the session itself never has to learn new features. The
      // trap this pins: a session that switched on a KNOWN-type list would
      // silently eat everything a newer build invents.
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final seenByB = <PeerMessage>[];
      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid);
      final sessionB = deviceB.session(links.b, op.uuid, onEphemeral: (_, m) => seenByB.add(m));
      await sessionA.start();
      await sessionB.start();
      await settle();

      sessionA.sendEphemeral(const PeerMessage('somethingFromTheFuture', {'x': 1}));
      await settle();

      expect(seenByB.map((m) => m.type), contains('somethingFromTheFuture'));
    });

    test('onEstablished fires exactly once, in time to send a snapshot', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final seenByB = <PeerMessage>[];
      var establishedCount = 0;
      final links = _LinkPair();
      final sessionA = deviceA.session(
        links.a,
        op.uuid,
        onEstablished: (session) {
          establishedCount++;
          // The snapshot pattern: latest-value state sent the moment the peer
          // can receive it. If this send is dropped, onEstablished fired too
          // early to be usable and the whole snapshot design is broken.
          session.sendEphemeral(const PeerMessage('position', {'lat': 40.7}));
        },
      );
      final sessionB = deviceB.session(links.b, op.uuid, onEphemeral: (_, m) => seenByB.add(m));
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(establishedCount, 1);
      expect(seenByB.map((m) => m.type), contains('position'));
    });

    test('capabilities travel in the hello and surface on the far side', () async {
      final op = await deviceA.operations.create(stationCall: 'KI2D');
      await deviceA.groupWith('device-b', peerName: 'Phone');
      await deviceB.groupWith('device-a', peerName: 'Laptop');

      final links = _LinkPair();
      final sessionA = deviceA.session(links.a, op.uuid, capabilities: const ['cat']);
      final sessionB = deviceB.session(links.b, op.uuid, capabilities: const ['gps']);
      await sessionA.start();
      await sessionB.start();
      await settle();

      expect(sessionA.peer?.capabilities, ['gps']);
      expect(sessionB.peer?.capabilities, ['cat']);
    });
  });

  group('robustness', () {
    test('a malformed frame is dropped without killing a working session', () async {
      final (sessionA, _, op) = await pairedSessions();

      linksSendGarbage(sessionA);
      await settle();
      expect(sessionA.state, PeerSessionState.live);

      await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.outbox.scanNow();
      await sessionA.pushLocal();
      await settle();
      expect(await deviceB.qsos.watchForOperation(op).first, hasLength(1));
    });

    test('a link closed for the ring says so at both ends, and neither reads it as the device leaving', () async {
      // Read as a departure, the far side would forget the device, tell its
      // operator it left, and redial it the moment its beacon came back.
      final (sessionA, sessionB, _) = await pairedSessions();
      await sessionA.closeForRing();
      await settle();
      expect(sessionA.ringClosed, isTrue);
      expect(sessionA.peerClosedForRing, isFalse);
      expect(sessionB.ringClosed, isTrue);
      expect(sessionB.peerClosedForRing, isTrue);
      expect(sessionB.peerLeft, isFalse);
    });

    test('a bye whose reason is not a string still closes the link, and throws nothing', () async {
      // Read with a cast, it would throw outside every handler's catch (an
      // uncaught error here, failing the test) on each such frame, and the
      // bye itself would be lost.
      final (sessionA, _, _) = await pairedSessions();
      (sessionA.link as _MemoryLink).peer.send(utf8.encode(jsonEncode({'t': 'bye', 'reason': 1})));
      await settle();
      expect(sessionA.state, PeerSessionState.closed);
      expect(sessionA.peerLeft, isTrue);
    });

    test('closing one side takes the other down too', () async {
      final (sessionA, sessionB, _) = await pairedSessions();
      await sessionA.close();
      await settle();
      expect(sessionA.state, PeerSessionState.closed);
      expect(sessionB.state, PeerSessionState.closed);
    });
  });
}

/// Fails the first apply, then behaves — standing in for a write that dies
/// partway (a full disk, a locked database) without needing to break one.
class _FailingQsosRepository extends QsosRepository {
  _FailingQsosRepository(super.db);

  int attempts = 0;

  @override
  Future<void> mergeFromPeer(List<Map<String, dynamic>> qsos, {PeerIntake intake = PeerIntake.unshared}) async {
    attempts++;
    if (attempts == 1) throw StateError('apply failed');
    return super.mergeFromPeer(qsos, intake: intake);
  }
}

/// Fails any apply holding the record logged with `BAD`, the way a record
/// this build can never store fails its whole batch; or, with [failAll],
/// every apply, the way a locked database does.
class _PoisonedQsosRepository extends QsosRepository {
  _PoisonedQsosRepository(super.db, {required this.failAll});

  final bool failAll;
  int attempts = 0;

  @override
  Future<void> mergeFromPeer(List<Map<String, dynamic>> qsos, {PeerIntake intake = PeerIntake.unshared}) async {
    attempts++;
    if (failAll || qsos.any((qso) => (qso['their'] as Map?)?['call'] == 'BAD')) throw StateError('cannot apply');
    return super.mergeFromPeer(qsos, intake: intake);
  }
}

/// A database taking no writes, as one locked by another process is.
class _LockedCursorStore extends PeerCursorStore {
  _LockedCursorStore(super.db);

  @override
  Future<bool> writable(String peerDeviceId, String operationUuid) async => false;
}

/// Pushes bytes that are not a valid envelope into [session]'s own link.
void linksSendGarbage(PeerSession session) {
  final link = session.link as _MemoryLink;
  link.peer.send(utf8.encode('this is not json'));
  link.peer.send(utf8.encode(jsonEncode({'no': 'type key'})));
  link.peer.send(utf8.encode(jsonEncode(['not', 'an', 'object'])));
}
