// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// PeerService end to end (HALO-310): two services finding each other by
// beacon, pairing, and syncing a log — the closest thing to "two devices at
// a park" this suite can run.
//
// Both run the REAL beacon socket, link handling and sessions; only the
// sockets underneath are fake (`peer_network_fakes.dart`), so the test never
// depends on the machine's network, never collides with a HaLo running on
// the standard port, and never puts a broadcast on the operator's LAN.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/peer/peer_beacon_types.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';

import '../support/fake_clock.dart';
import '../support/peer_network_fakes.dart';
import '../support/wait_for.dart';

class _Device {
  _Device(this.deviceId, this.name, this.host, {Duration dialFallback = const Duration(seconds: 30)}) {
    db = HaLoDatabase(NativeDatabase.memory());
    outbox = PeerOutbox(db);
    // Wired exactly as HaLoServices._onLocalWrite does. Without this the
    // tests drive the outbox by hand and cannot see whether a local write
    // reaches a peer on its own — which is how live push shipped unwired.
    operations = OperationsRepository(db, onChange: outbox.notifyChanged);
    qsos = QsosRepository(db, onChange: outbox.notifyChanged);
    service = PeerService(
      db: db,
      outbox: outbox,
      operations: operations,
      qsos: qsos,
      localDeviceId: deviceId,
      localDeviceName: name,
      beaconPort: fakeBeaconPort,
      network: host.network,
      dialFallback: dialFallback,
    );
    // One operator's own devices, which is what lets an operation the other
    // has never seen cross at all (`PeerSession`'s header). Wired here the
    // way main.dart wires it, from the account this device is signed in to.
    service.localAccountTag = () => accountTag;
  }

  /// Reassigned by a test about the account gate, before the service starts.
  String? accountTag = 'account-1';

  final String deviceId;
  final String name;
  final FakeHost host;
  late final HaLoDatabase db;
  late final PeerOutbox outbox;
  late final OperationsRepository operations;
  late final QsosRepository qsos;
  late final PeerService service;

  Future<void> dispose() async {
    // The master switch, not the operation: closing the operation keeps
    // sessions up by design now, and the teardown must be awaited before the
    // database goes away under the sockets.
    await service.setEnabled(false);
    service.dispose();
    await db.close();
  }
}

void main() {
  late FakeLan lan;
  late _Device deviceA;
  late _Device deviceB;

  setUp(() async {
    lan = FakeLan();
    // 'device-a' sorts below 'device-b', so A is the side that dials.
    deviceA = _Device('device-a', 'Laptop', lan.host());
    deviceB = _Device('device-b', 'Phone', lan.host());
  });

  tearDown(() async {
    await deviceA.dispose();
    await deviceB.dispose();
  });

  /// Creates one operation on A and hands B a copy, the way LoFi sync or an
  /// earlier peer session would have.
  Future<String> sharedOperation() async {
    final op = await deviceA.operations.create(stationCall: 'KI2D', userTitle: 'Park');
    await deviceB.operations.mergeFromPeer([
      {'uuid': op.uuid, 'stationCall': 'KI2D', 'updatedAtMillis': op.updatedAtMillis},
    ]);
    return op.uuid;
  }

  test('two devices discover each other, pair once, and sync both ways', () async {
    final op = await sharedOperation();
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
      'band': '20m',
    });

    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);

    // Discovery is by broadcast beacon; nobody told either side the other
    // exists.
    await waitFor('each side to see the other', () => deviceA.service.peers.containsKey('device-b') && deviceB.service.peers.containsKey('device-a'));

    // Neither has paired before, so both should be waiting on their operator.
    await waitFor('both to ask for pairing', () => deviceA.service.pendingPairing != null && deviceB.service.pendingPairing != null);
    expect(deviceB.service.pendingPairing!.session!.peer!.deviceName, 'Laptop', reason: 'the prompt has to be able to say WHICH device is asking');

    await deviceA.service.acceptPairing('device-b');
    await deviceB.service.acceptPairing('device-a');

    await waitFor('A\'s QSO to reach B', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect((await deviceB.qsos.watchForOperation(op).first).single.theirCall, 'W1AW');

    // And the reverse direction, live, with no reconnect.
    await deviceB.qsos.add(op, {
      'their': {'call': 'K1ABC'},
      'band': '40m',
    });
    await deviceB.service.pushLocal();
    await waitFor('B\'s QSO to reach A', () async => (await deviceA.qsos.watchForOperation(op).first).length == 2);

    final onA = await deviceA.qsos.watchForOperation(op).first;
    expect(onA.map((q) => q.theirCall).toSet(), {'W1AW', 'K1ABC'});
  });

  test('a QSO logged while live reaches the peer with NOTHING driving it by hand', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    // The whole point: log it and touch nothing else. No scanNow, no
    // pushLocal — just the repository write an operator's Enter key makes.
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });

    await waitFor('the QSO to arrive on its own', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect((await deviceB.qsos.watchForOperation(op).first).single.theirCall, 'W1AW');
  });

  test('a QSO logged after both are live streams across without a prompt', () async {
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('pairing prompts', () => deviceA.service.pendingPairing != null && deviceB.service.pendingPairing != null);
    await deviceA.service.acceptPairing('device-b');
    await deviceB.service.acceptPairing('device-a');
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceA.qsos.add(op, {
      'their': {'call': 'EA4XYZ'},
    });
    await deviceA.service.pushLocal();

    await waitFor('the new QSO to arrive', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect((await deviceB.qsos.watchForOperation(op).first).single.theirCall, 'EA4XYZ');
  });

  test('an already-trusted pair connects with no prompt at all', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);

    await waitFor('sync with no operator involvement', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect(deviceA.service.pendingPairing, isNull);
    expect(deviceB.service.pendingPairing, isNull);
  });

  test('accepting a pairing puts the device in the linked set, and forgetting takes it out', () async {
    // The status bar counts [linkedDeviceIds], a cache this service keeps
    // rather than a live query — so what it shows is only ever as true as the
    // refreshes on the two paths that write trust. Drop either refresh and the
    // operator pairs a device and is told nothing is linked, or forgets one
    // and is told it still is, with the store itself perfectly correct.
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('pairing prompts', () => deviceA.service.pendingPairing != null && deviceB.service.pendingPairing != null);
    expect(deviceA.service.linkedDeviceIds, isEmpty);

    await deviceA.service.acceptPairing('device-b');
    await deviceB.service.acceptPairing('device-a');
    expect(deviceA.service.linkedDeviceIds, {'device-b'});

    await deviceA.service.revokeTrust('device-b');
    expect(deviceA.service.linkedDeviceIds, isEmpty);
  });

  test('a trust-store read that fails leaves the count alone instead of escaping', () async {
    // [refreshLinkedDevices] runs from a fire-and-forget at construction and
    // from the middle of [revokeTrust]'s teardown — an error thrown out of
    // there would abort the teardown, leaving a device the operator just
    // forgot connected and syncing.
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceA.service.refreshLinkedDevices();
    expect(deviceA.service.linkedDeviceIds, {'device-b'});

    await deviceA.db.close();
    await expectLater(deviceA.service.refreshLinkedDevices(), completes);
    expect(deviceA.service.linkedDeviceIds, {'device-b'}, reason: 'a failed read reports nothing new, it does not empty the set');
  });

  test('devices on DIFFERENT operations each receive the other\'s, kept apart', () async {
    // Sessions bind to the paired device, and each side receives whatever
    // the other has open — so the operation B has never seen arrives whole,
    // under its own uuid. What must NOT happen is the two logs mixing: a
    // record lands under the operation it names or not at all.
    final opA = (await deviceA.operations.create(stationCall: "KI2D", userTitle: "A")).uuid;
    final opB = (await deviceB.operations.create(stationCall: "KI2D", userTitle: "B")).uuid;
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.qsos.add(opA, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(opA);
    await deviceB.service.setOpenOperation(opB);

    await waitFor("A's operation to reach B", () async => (await deviceB.qsos.watchForOperation(opA).first).isNotEmpty);
    expect((await deviceB.operations.get(opA))?.userTitle, 'A', reason: 'the operation record travels with its log, or B has QSOs under nothing');
    expect(await deviceB.qsos.watchForOperation(opB).first, isEmpty, reason: "A's contact must not land under the operation B has open");
  });

  test('an unseen operation does not cross to a device on another account', () async {
    // The wiring test for the account gate: the session decides, but only
    // because the service hands it this device's account. Without that hand-
    // off every pair reads as account-less and nothing new ever crosses —
    // or, defaulted the other way, everything would.
    deviceB.accountTag = 'account-2';
    final opA = (await deviceA.operations.create(stationCall: "KI2D", userTitle: "A")).uuid;
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.qsos.add(opA, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(opA);
    await deviceB.service.setOpenOperation(null);

    await waitFor('the pair to establish', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.connected);
    // Time for a wrong catch-up to have delivered before the negative.
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(await deviceB.operations.get(opA), isNull);
    expect(await deviceB.qsos.watchForOperation(opA).first, isEmpty);
  });

  test('switching operations moves the sync without re-pairing or reconnecting', () async {
    // The park flow: the pair is already up when the laptop opens an
    // operation. The session that formed while there was nothing to carry
    // must carry it the instant there is — no new link, no prompt.
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(null);
    await deviceB.service.setOpenOperation(null);
    await waitFor(
      'the pair to establish with neither side in an operation',
      () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.connected,
    );
    final sessionBefore = deviceB.service.peers['device-a']!.session;

    await deviceA.service.setOpenOperation(op);

    await waitFor('the backlog to arrive over the existing session', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect((await deviceB.qsos.watchForOperation(op).first).single.theirCall, 'W1AW');
    expect(
      identical(deviceB.service.peers['device-a']!.session, sessionBefore),
      isTrue,
      reason: 'the SAME session must carry it — reconnecting would defeat device-bound sessions',
    );
  });

  test('accepting stops asking, even while the other side has not answered', () async {
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);

    // Only B's operator answers. A's has not reached their device yet, so
    // the session stays at needsPairing — the state alone would keep B's
    // prompt eligible, and acceptPairing notifies, so B's operator would be
    // re-asked immediately and then on every beacon after it.
    await deviceB.service.acceptPairing('device-a');

    expect(deviceB.service.pendingPairing, isNull);
    await Future<void>.delayed(const Duration(seconds: 2));
    expect(deviceB.service.pendingPairing, isNull, reason: 'beacons keep arriving; an operator who has answered must not be asked again');
  });

  test("devices admitted by a shared operation's member list are not asked to pair, until one operator taps Link", () async {
    // Membership is the confirmation for the log alone (shared-operations.md
    // §6.6): pairing hands over the radios too, so it starts only from a
    // tap, and the far operator is then asked over the link already up.
    final op = await sharedOperation();
    deviceA.accountTag = 'owner-account';
    deviceB.accountTag = 'member-account';
    deviceA.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: 'owner-account');
    deviceB.db.recordMaker = () => (deviceTag: 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0', accountTag: 'member-account');
    for (final (device, role) in [(deviceA, 'owner'), (deviceB, 'member')]) {
      await SharedOperationsRepository(device.db).put(
        SharedOperationsCompanion.insert(
          uuid: op,
          role: role,
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: const Value('owner-account'),
          level: Value(role == 'member' ? 'log' : null),
          status: Value(role == 'member' ? 'active' : null),
        ),
      );
      await SharedOperationsRepository(
        device.db,
      ).putMember(op, {'deviceTag': 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0', 'status': 'active', 'level': 'log'}, synced: true);
    }
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('both admitted', () => [deviceA, deviceB].every((d) => d.service.peers.values.any((r) => r.session?.admitted == true)));
    expect(deviceA.service.pendingPairing, isNull);
    expect(deviceB.service.pendingPairing, isNull);

    deviceA.service.requestLink('device-b');
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
    await deviceB.service.acceptPairing('device-a');
    await waitFor('the pair established', () => deviceA.service.peers['device-b']?.session?.established == true);
    await waitFor("A's Link recorded", () async => deviceA.service.trust.isTrusted('device-b'));
  });

  test("a shared operation's join code goes on the air from the owner's device, and a new code follows it", () async {
    // A stranger's device nearby reads it to ask to join (shared-operations.md
    // §5.2): on the LAN beacon, and in the session's messages, which is all a
    // BLE-only peer hears.
    final op = await sharedOperation();
    deviceA.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: 'account-1');
    final sharing = OwnerSharing(operations: deviceA.operations, shared: SharedOperationsRepository(deviceA.db));
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to hear A', () => deviceB.service.peers['device-a']?.session?.peer != null);
    expect(deviceB.service.peers['device-a']!.beacon.share, isNull, reason: 'nothing on the air for a private operation');

    final code = await sharing.start(op, ownerTag: 'account-1', ownerCall: 'KI2D');
    await waitFor('the beacon to carry it', () => deviceB.service.peers['device-a']?.beacon.share?.code == code);
    await waitFor('the session to carry it', () => deviceB.service.peers['device-a']?.session?.peerShare?.code == code);

    final next = await sharing.rotate(op);
    await waitFor('the new code over the session', () => deviceB.service.peers['device-a']?.session?.peerShare?.code == next);
    expect(deviceB.service.peers['device-a']!.session!.peerShare!.title, 'Park');

    // Renamed: no sharing change moves the title, so the record is followed.
    final held = (await deviceA.operations.get(op))!;
    await deviceA.operations.saveData(Operation(uuid: op, data: {...held.data, 'userTitle': 'Summit'}));
    await waitFor('the new title over the session', () => deviceB.service.peers['device-a']?.session?.peerShare?.title == 'Summit');
    await waitFor('and on the beacon', () => deviceB.service.peers['device-a']?.beacon.share?.title == 'Summit');
  });

  test('a join goes to the device nearby with the code on the air, dialled even by the higher id, with no pairing asked', () async {
    // §5.3: no internet needed. B is the higher id and A hears no
    // announcements, so nothing would link them but the join itself.
    final op = await sharedOperation();
    deviceA.accountTag = 'owner-account';
    deviceB.accountTag = 'member-account';
    deviceA.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: 'owner-account');
    deviceB.db.recordMaker = () => (deviceTag: 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0', accountTag: 'member-account');
    final code = await OwnerSharing(
      operations: deviceA.operations,
      shared: SharedOperationsRepository(deviceA.db),
    ).start(op, ownerTag: 'owner-account', ownerCall: 'KI2D');
    deviceA.host.deaf = true;
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(null);
    await waitFor('B to hear the code', () => deviceB.service.peers['device-a']?.beacon.share?.code == code);
    expect(deviceB.service.peers['device-a']!.session, isNull, reason: 'precondition: nothing has dialled');

    final nowhere = await deviceB.service.joinNearby('ZZZZZZ', deviceName: 'Phone');
    expect((nowhere!.nearby, nowhere.answer), (false, null), reason: 'no device nearby has that code');

    final asked = (await deviceB.service.joinNearby(code!.toLowerCase(), call: 'N0CALL', deviceName: 'Phone'))!;
    expect(asked.nearby, isTrue);
    expect(((asked.answer!.fields['shared_operation'] as Map)['member'] as Map)['status'], 'pending');
    expect((await SharedOperationsRepository(deviceB.db).get(op))?.status, 'pending');
    expect((await SharedOperationsRepository(deviceA.db).member(op, 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0'))?['call'], 'N0CALL');
    expect(deviceB.service.pendingPairing, isNull, reason: 'a join is not a pairing');
    expect(deviceA.service.pendingPairing, isNull, reason: 'nor on the side asked');
    expect(deviceB.service.peers['device-a']!.joinWanted, isFalse);
  });

  // The higher id dialled only for the join: kept up after a refusal, the
  // link waits to pair, and asks the operator to link a device they meant
  // only to join through.
  test('a join refused leaves no link behind to ask about', () async {
    final op = await sharedOperation();
    deviceA.accountTag = 'owner-account';
    deviceA.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: 'owner-account');
    final code = await OwnerSharing(
      operations: deviceA.operations,
      shared: SharedOperationsRepository(deviceA.db),
    ).start(op, ownerTag: 'owner-account', ownerCall: 'KI2D');
    deviceA.host.deaf = true;
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(null);
    await waitFor('B to hear the code', () => deviceB.service.peers['device-a']?.beacon.share?.code == code);

    final refused = (await deviceB.service.joinNearby(code!, deviceName: 'Phone'))!;
    expect(refused.answer?.fields['code'], 'no_account', reason: 'precondition: B is signed in to no account');
    await waitFor('the link dialled for it to close', () => deviceB.service.peers['device-a']?.session?.state != PeerSessionState.needsPairing);
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(deviceB.service.pendingPairing, isNull);
    expect(deviceA.service.pendingPairing, isNull);
  });

  test('declining leaves the peer un-trusted and stops asking', () async {
    final op = await sharedOperation();
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);

    await deviceB.service.rejectPairing('device-a');

    expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);
    // Beacons keep arriving; the operator must not be re-prompted for a
    // device they already turned down.
    await Future<void>.delayed(const Duration(seconds: 2));
    expect(deviceB.service.pendingPairing, isNull);
    expect(await deviceB.qsos.watchForOperation(op).first, isEmpty);
  });

  group('Link', () {
    /// B is the higher id, so by the dial rule it waits for A. With A hearing
    /// no announcements, A never learns B is there: B lists A, and only B's
    /// Link can join them.
    Future<String> bHearsAOnly() async {
      final op = await sharedOperation();
      deviceA.host.deaf = true;
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));
      await Future<void>.delayed(const Duration(seconds: 1));
      expect(deviceB.service.peers['device-a']!.session, isNull, reason: 'precondition: nothing dials B, and B does not dial the lower id');
      return op;
    }

    test('dials from the higher id, which the lower one cannot hear', () async {
      await bHearsAOnly();

      deviceB.service.requestLink('device-a');

      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
      // A request that outlives its link has both sides dial after a drop
      // wherever they hear each other, and each closes the link the other
      // opened.
      expect(deviceB.service.peers['device-a']!.linkRequested, isFalse, reason: 'the dial rule takes back over once linked');
    });

    test('is this side\'s answer: its operator is not asked as well', () async {
      await bHearsAOnly();
      var askedB = false;
      // Every notification, not just the end state: the prompt is raised by
      // a listener (peer_pairing_prompt.dart), so a pending request for one
      // notification already puts a dialog on screen.
      deviceB.service.addListener(() => askedB |= deviceB.service.pendingPairing != null);

      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await waitFor('B to declare trust', () => deviceB.service.peers['device-a']?.session?.localTrusts == true);

      expect(askedB, isFalse);
      // Recorded only once A answers too. Recorded now, a refusal that comes
      // after B restarts, or after B sweeps A, finds nothing to say the trust
      // was provisional, and A stays linked here having said no.
      expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);

      await deviceA.service.acceptPairing('device-b');
      await waitFor('B to record the trust', () async => await deviceB.service.trust.isTrusted('device-a'));
      await waitFor('B to list A as linked', () => deviceB.service.linkedDeviceIds.contains('device-a'));
    });

    test('keeps dialling until it reaches the peer', () async {
      await bHearsAOnly();
      deviceB.host.dialFailure = const SocketException('Connection refused');

      deviceB.service.requestLink('device-a');
      await waitFor('the first dial to fail', () => deviceB.service.peers['device-a']!.failures > 0);
      deviceB.host.dialFailure = null;

      // The ordinary retry after a failure goes through the dial rule, which
      // on its own leaves this pair to the side that cannot hear B.
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null, timeout: const Duration(seconds: 10));
    });

    test('accepts a request already waiting, without a prompt of its own', () async {
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      var askedAfter = false;
      deviceB.service.addListener(() => askedAfter |= deviceB.service.pendingPairing != null);

      deviceB.service.requestLink('device-a');

      await waitFor('B to declare trust', () => deviceB.service.peers['device-a']?.session?.localTrusts == true);
      expect(askedAfter, isFalse);
    });

    test('accepts only the device the row names', () async {
      // A beacon naming device-x at A's address: B dials it, and A answers.
      // The session is filed under both rows, and device-x's shows A's
      // request; Link there must not trust A.
      final op = await sharedOperation();
      deviceA.host.deaf = true;
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('A to listen', () => deviceA.service.linkServerPort != null);
      lan.sendRaw(
        utf8.encode(jsonEncode(PeerBeacon(deviceId: 'device-x', deviceName: 'Laptop', port: deviceA.service.linkServerPort!).toJson())),
        port: fakeBeaconPort,
        from: deviceA.host.address,
      );
      await waitFor('B to reach A by device-x\'s address', () => deviceB.service.peers['device-x']?.session?.peer?.deviceId == 'device-a');
      await waitFor('the request to be waiting', () => deviceB.service.peers['device-x']?.session?.state == PeerSessionState.needsPairing);

      deviceB.service.requestLink('device-x');
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);
    });

    test('turned down, leaves no trust behind', () async {
      await bHearsAOnly();

      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await waitFor('B to declare trust', () => deviceB.service.peers['device-a']?.session?.localTrusts == true);
      await deviceA.service.rejectPairing('device-b');

      // Otherwise B lists A among its linked devices, trusted, after A said
      // no, and with no Link button left to try again.
      await waitFor('B to hear the refusal', () => deviceB.service.peers['device-a']?.session == null);
      expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);
      expect(deviceB.service.linkedDeviceIds, isNot(contains('device-a')));
    });

    test('on a row whose address another device answers, does not trust that one', () async {
      // A beacon naming device-0, below B, at A's address: B dials it only on
      // Link, and A answers. The tap answers for device-0, not for A.
      final op = await sharedOperation();
      deviceA.host.deaf = true;
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('A to listen', () => deviceA.service.linkServerPort != null);
      lan.sendRaw(
        utf8.encode(jsonEncode(PeerBeacon(deviceId: 'device-0', deviceName: 'Laptop', port: deviceA.service.linkServerPort!).toJson())),
        port: fakeBeaconPort,
        from: deviceA.host.address,
      );
      await waitFor('B to hear device-0', () => deviceB.service.peers.containsKey('device-0'));

      deviceB.service.requestLink('device-0');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(deviceB.service.peers['device-a']?.session?.localTrusts, isFalse);
      expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);
    });

    test('a pair it joined reconnects after a drop, from the side that hears', () async {
      await deviceB.dispose();
      deviceB = _Device('device-b', 'Phone', lan.host(), dialFallback: const Duration(milliseconds: 500));
      await bHearsAOnly();
      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);

      // A cannot dial back: it has never heard B announce. Only B can, as
      // the fallback for a peer it trusts; the Link request ended with the
      // link.
      await deviceB.service.peers['device-a']!.session!.link.close();
      await waitFor('B to see the drop', () => deviceB.service.peers['device-a']?.session?.state != PeerSessionState.live);
      await waitFor(
        'the link to come back',
        () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live,
        timeout: const Duration(seconds: 20),
      );
    });

    test('pairs again with a device this side declined', () async {
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      await deviceB.service.rejectPairing('device-a');
      await waitFor('the refusal to reach A', () => deviceA.service.peers['device-b']?.session == null);

      deviceB.service.requestLink('device-a');

      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
    });
  });

  test('the higher id\'s fallback dials only a device it trusts', () async {
    // Untrusted, A gets no dial from B however long B hears it: the fallback
    // is how a linked pair finds each other again, not a way to put a
    // pairing prompt on every device on the segment.
    await deviceB.dispose();
    deviceB = _Device('device-b', 'Phone', lan.host(), dialFallback: const Duration(milliseconds: 200));
    final op = await sharedOperation();
    deviceA.host.deaf = true;
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));

    await Future<void>.delayed(const Duration(seconds: 2));

    expect(lan.linksDialled, 0);
    expect(deviceA.service.pendingPairing, isNull);
  });

  test('a trusted higher id does not dial a peer whose link is up and waiting on its operator', () async {
    // B trusts A, so B answers A's link at once, and then waits for A's
    // operator; the session changes no state meanwhile and is filed under no
    // peer. Dialling A then only opens a link A closes as its second, again
    // on every retry.
    await deviceB.dispose();
    deviceB = _Device('device-b', 'Phone', lan.host(), dialFallback: Duration.zero);
    final op = await sharedOperation();
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceB.service.refreshLinkedDevices();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
    await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));

    await Future<void>.delayed(const Duration(seconds: 4));

    expect(lan.linksDialled, 1);
  });

  test('revoking trust drops the live session instead of syncing until it happens to drop', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceB.service.revokeTrust('device-a');
    expect(await deviceB.service.trust.isTrusted('device-a'), isFalse);
    expect(deviceB.service.peers['device-a']?.session, isNull);
  });

  test('forgetting the device this side dials does not dial it again', () async {
    // The close at the end of a forget is a plain close, which schedules a
    // redial like any other; cancelled before it, the redial still comes,
    // and reaches a device the operator just forgot.
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceA.service.revokeTrust('device-b');
    final runtime = deviceA.service.peers['device-b'];
    expect(runtime, isNotNull, reason: 'precondition: a device still announcing stays listed');
    expect(runtime!.retryTimer?.isActive ?? false, isFalse);
  });

  test('forgetting a device closes a session that claims it but never finished its handshake', () async {
    // Something on the segment dials B claiming A's id and holds back its
    // `trusted`. B trusts the id, so the session holds B's trust, but it
    // never establishes and so is never filed under A: it is in no peer
    // list, and forgetting A by its runtime alone would leave it open, free
    // to establish later.
    final op = await sharedOperation();
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to listen', () => deviceB.service.linkServerPort != null);

    final link = await lan.host().network.dial(deviceB.host.address, deviceB.service.linkServerPort!);
    var closed = false;
    unawaited(link.closed.then((_) => closed = true));
    link.inbound.listen((_) {});
    link.send(PeerMessage.hello(deviceId: 'device-a', deviceName: 'Laptop').encode());
    await pumpEventQueue();
    expect(deviceB.service.peers['device-a']?.session, isNull, reason: 'precondition: the session is not filed under the peer');
    expect(closed, isFalse);

    await deviceB.service.revokeTrust('device-a');

    await waitFor('the half-open session to close', () => closed, timeout: const Duration(seconds: 2));
    // The closed session names its peer, and would be filed under it: a
    // device never heard announcing, listed and redialled just after it was
    // forgotten.
    expect(deviceB.service.peers, isNot(contains('device-a')));
  });

  test('a peer arriving and then going away announces both edges', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    final events = <String>[];
    deviceB.service.onPeerConnectionChanged = (deviceId, deviceName, {required connected, left = false}) {
      events.add('${connected ? 'connected' : 'lost'}:$deviceId:$deviceName');
    };
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);

    await waitFor('B to report the connection', () => events.isNotEmpty);
    // The NAME, not the id: the operator is told which of their devices this
    // is, and the id is what the panel shows when they need to be sure.
    expect(events.first, 'connected:device-a:Laptop');

    // A carried out of range: its link goes with no `bye` — from B's side an
    // ordinary disappearance, and the only edge that tells B's operator
    // their devices stopped talking.
    await waitFor('A to hold the session', () => deviceA.service.peers['device-b']?.session != null);
    await deviceA.service.peers['device-b']!.session!.link.close();
    await waitFor('B to report the loss', () => events.length > 1);
    expect(events[1], 'lost:device-a:Laptop');
  });

  test('a peer that leaves says so, and is neither reported lost nor redialled', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    final events = <String>[];
    deviceB.service.onPeerConnectionChanged = (deviceId, deviceName, {required connected, left = false}) {
      events.add(connected ? 'connected' : (left ? 'left' : 'lost'));
    };
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to report the connection', () => events.isNotEmpty);

    // The quit's path. Without the `bye` this reads on B exactly like the
    // loss above: "lost connection", and a redial of a device that is gone
    // until its beacons time out.
    await deviceA.service.leave();
    await waitFor('B to hear the departure', () => events.length > 1);
    expect(events, ['connected', 'left']);
    expect(deviceB.service.peers, isNot(contains('device-a')), reason: 'a device that left is not listed, or dialled, until it announces again');
  });

  test('a device known only by its beacons is dropped by its leaving one', () async {
    // Nothing answers at that port, so B holds it with no session that
    // could carry a `bye` — only a dial to retry, for as long as it is
    // listed.
    List<int> beacon({bool leaving = false}) =>
        utf8.encode(jsonEncode(PeerBeacon(deviceId: 'device-z', deviceName: 'Tablet', port: 9, leaving: leaving).toJson()));
    await deviceB.service.setEnabled(true);
    lan.sendRaw(beacon(), port: fakeBeaconPort);
    await waitFor('B to hear it', () => deviceB.service.peers.containsKey('device-z'));

    lan.sendRaw(beacon(leaving: true), port: fakeBeaconPort);
    await waitFor('B to forget it', () => !deviceB.service.peers.containsKey('device-z'));
  });

  test('a paused device says it left, and comes back on resume — a phone detached is not always gone', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    final events = <String>[];
    deviceB.service.onPeerConnectionChanged = (deviceId, deviceName, {required connected, left = false}) {
      events.add(connected ? 'connected' : (left ? 'left' : 'lost'));
    };
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to report the connection', () => events.isNotEmpty);

    await deviceA.service.pause();
    await waitFor('B to hear the departure', () => events.length > 1);
    expect(events, ['connected', 'left']);
    // A settings write while paused must not start it early.
    await deviceA.service.setEnabled(true);
    expect(deviceA.service.running, isFalse);

    await deviceA.service.resume();
    expect(deviceA.service.running, isTrue, reason: 'a quit that turned out not to be one must not leave peer sync off for good');
    await waitFor('the pair to reconnect', () => events.length > 2);
    expect(events.last, 'connected');
  });

  test('switched off while paused, it stays off on resume', () async {
    await deviceA.service.pause();
    // The operator's switch, landing while the app was detached: the resume
    // must not undo it.
    await deviceA.service.setEnabled(false);
    await deviceA.service.resume();
    expect(deviceA.service.running, isFalse);
  });

  test('a peer that has left cannot be started again on the way out', () async {
    await deviceA.service.leave();
    await deviceA.service.setEnabled(true);
    expect(deviceA.service.running, isFalse, reason: 'an operation closing as the window goes would otherwise rebind the sockets the quit just closed');
  });

  test('a disconnection the operator asked for says nothing', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    final events = <String>[];
    deviceB.service.onPeerConnectionChanged = (deviceId, deviceName, {required connected, left = false}) {
      events.add(connected ? 'connected' : 'lost');
    };
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
    await waitFor('B to report the connection', () => events.isNotEmpty);

    // Revoking trust drops the session — the operator did that, and being
    // told the connection was lost is telling them what they just did.
    await deviceB.service.revokeTrust('device-a');
    // Then the master switch, the other half of the same rule. Long enough
    // for the close to have travelled: this assertion is a negative, so a
    // check that runs before the teardown would pass on anything.
    await deviceB.service.setEnabled(false);
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(events, ['connected'], reason: 'neither the revoke nor the switch may report a loss');
  });

  test('the master switch alone stops and restarts sharing, with the operation still open', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('peers to find each other', () => deviceA.service.peers.isNotEmpty);

    await deviceA.service.setEnabled(false);
    expect(deviceA.service.running, isFalse, reason: 'the switch is the whole consent — off means nothing is announced or connected');
    expect(deviceA.service.peers, isEmpty);

    await deviceA.service.setEnabled(true);
    await waitFor('sharing to resume without reopening the operation', () => deviceA.service.peers.isNotEmpty);
  });

  test('the master switch releases every socket, so it can be turned back on', () async {
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('peers to find each other', () => deviceA.service.peers.isNotEmpty);

    // B's, still up — so the counts below are A's alone.
    final othersSockets = lan.openSockets - 1;
    final othersServers = lan.openLinkServers - 1;

    await deviceA.service.setEnabled(false);
    expect(deviceA.service.peers, isEmpty);
    expect(deviceA.service.running, isFalse);

    // RELEASED, not merely dereferenced. Asserted as a count because over an
    // in-memory segment no later bind can fail: "starting again works" is
    // evidence on real sockets and none at all here, so a teardown that
    // leaked both would look identical without this.
    await waitFor('A\'s sockets to be released', () => lan.openSockets == othersSockets && lan.openLinkServers == othersServers);

    await deviceA.service.setEnabled(true);
    await waitFor('discovery to work a second time', () => deviceA.service.peers.isNotEmpty);
    expect(deviceA.service.error, isNull);
  });

  test('closing the operation keeps the pair connected', () async {
    // What setOpenOperation(null) means now: the durable sync idles, the
    // session — and everything ephemeral riding it — survives. The operator
    // backing out to the home screen must not drop their phone's GPS.
    final op = await sharedOperation();
    await deviceA.service.trust.trust('device-b', name: 'Phone');
    await deviceB.service.trust.trust('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    // BOTH: closing on one side alone only stops what that side serves —
    // the peer is still in the operation, and still feeding it across.
    await deviceA.service.setOpenOperation(null);
    await deviceB.service.setOpenOperation(null);
    await waitFor(
      'both sides to idle at connected',
      () =>
          deviceA.service.peers['device-b']?.session?.state == PeerSessionState.connected &&
          deviceB.service.peers['device-a']?.session?.state == PeerSessionState.connected,
    );

    // And back: the same pair resumes syncing with no prompt and no redial.
    await deviceB.service.setOpenOperation(op);
    await waitFor('the sync to resume', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);
  });

  // Any host on the network can open links, or announce devices for this one
  // to dial, and the app has few sockets to spare: at a few hundred, its
  // radios and clusters cannot connect either.
  group('links to devices not paired with this one', () {
    late _Device host;
    late FakeHost stranger;

    /// [body] on a fake clock with [host] up: what these tests ask is which
    /// links a timer left standing. Between two steps of that clock the real
    /// event loop takes a turn, which `runOnFakeClock` does not give it: a
    /// session that closes waits for `StreamSubscription.cancel`, whose future
    /// no fake zone completes.
    void onTheAir(String description, Future<void> Function() body) => test(description, () async {
      followFakeClock();
      final clock = FakeAsync();
      var done = false;
      final finished =
          clock
              .run((_) async {
                host = _Device('device-m', 'Laptop', lan.host(address: '10.0.1.7'));
                stranger = lan.host();
                try {
                  await host.service.setEnabled(true);
                  await body();
                } finally {
                  await host.dispose();
                }
              })
              .whenComplete(() => done = true)
            ..ignore();
      while (!done) {
        if (clock.elapsed > const Duration(minutes: 5)) fail('still running after ${clock.elapsed} of fake time');
        clock.elapse(const Duration(milliseconds: 10));
        await Future<void>.delayed(Duration.zero);
      }
      await finished;
    });

    /// A link the stranger opens, or [from] another host, saying hello as
    /// [deviceId] unless null.
    Future<PeerLink> open(String? deviceId, {String? deviceTag, FakeHost? from}) async {
      final link = await (from ?? stranger).network.dial('10.0.1.7', host.service.linkServerPort!);
      if (deviceId != null) link.send(PeerMessage.hello(deviceId: deviceId, deviceName: 'Visitor', deviceTag: deviceTag).encode());
      return link;
    }

    /// [count] of them, each saying hello under a name of its own, and each
    /// from a host of its own unless all come [from] one.
    Future<List<PeerLink>> crowd(String name, {int count = 72, String? Function(int i)? deviceTag, FakeHost? from}) async {
      final links = [for (var i = 0; i < count; i++) await open('$name-$i', deviceTag: deviceTag?.call(i), from: from ?? lan.host())];
      await waitFor('the last to be heard', () => host.service.peers['$name-${count - 1}']?.session != null);
      return links;
    }

    /// [deviceId] on the air, to be dialled at [port] of the stranger or of
    /// the host at [address].
    void announce(String deviceId, int port, {String? address, bool leaving = false}) => lan.sendRaw(
      utf8.encode(jsonEncode(PeerBeacon(deviceId: deviceId, deviceName: 'Visitor', port: port, leaving: leaving).toJson())),
      port: fakeBeaconPort,
      from: address ?? stranger.address,
    );

    bool Function() isUp(PeerLink link) {
      var up = true;
      unawaited(link.closed.then((_) => up = false));
      return () => up;
    }

    int held() => host.service.peers.values.where((runtime) => runtime.session != null).length;

    /// Shares an operation from [host] and gives each device in [members] a
    /// row, at the status and level it names. The operation's id.
    Future<String> sharedWith(Map<String, (String, String)> members) async {
      final op = await host.operations.create(stationCall: 'KI2D', userTitle: 'Park');
      final shared = SharedOperationsRepository(host.db);
      await shared.put(SharedOperationsCompanion.insert(uuid: op.uuid, role: 'owner', state: 'shared', learnedFrom: 'lofi'));
      for (final MapEntry(key: deviceTag, value: (status, level)) in members.entries) {
        await shared.putMember(op.uuid, {'deviceTag': deviceTag, 'status': status, 'level': level}, synced: true);
      }
      return op.uuid;
    }

    onTheAir('one that never says hello is closed, and one that does waits for the operator', () async {
      final up = isUp(await open('visitor'));
      await (await open(null)).closed;
      await Future<void>.delayed(const Duration(minutes: 1));
      expect(up(), isTrue);
      expect(host.service.peers['visitor']?.session?.state, PeerSessionState.needsPairing);
    });

    onTheAir('one that says hello keeps its link while its own operator decides', () async {
      // Trusted here, not yet there: nothing more is said until that operator
      // answers, however long it takes.
      await host.service.trust.trust('visitor', name: 'Visitor');
      final up = isUp(await open('visitor'));
      await Future<void>.delayed(const Duration(minutes: 1));
      expect(up(), isTrue);
    });

    onTheAir('no more than 64 are up at once, and it is the oldest that gives way', () async {
      final up = [for (final link in await crowd('visitor')) isUp(link)];
      await Future<void>.delayed(const Duration(seconds: 1));
      expect([for (final isUp in up) isUp()], [for (var i = 0; i < 72; i++) i >= 8]);
      expect(held(), 64);
    });

    onTheAir('no more than 8 of them to one address, and only those give way', () async {
      final before = isUp(await open('neighbour', from: lan.host()));
      final up = [for (final link in await crowd('visitor', count: 12, from: stranger)) isUp(link)];
      await Future<void>.delayed(const Duration(seconds: 1));
      expect([for (final isUp in up) isUp()], [for (var i = 0; i < 12; i++) i >= 4]);
      expect((before(), held()), (true, 9));
    });

    onTheAir('a member of a shared operation is one of them, and gives way after the rest', () async {
      await sharedWith({for (var i = 0; i < 72; i++) 'tag-$i': i.isEven ? ('pending', 'watch') : ('active', 'log')});
      final last = isUp((await crowd('member', deviceTag: (i) => 'tag-$i')).last);
      expect(host.service.peers['member-71']?.session?.admitted, isTrue);
      expect(held(), 64);
      await crowd('visitor');
      expect(held(), 64);
      expect(last(), isTrue);
    });

    onTheAir('a member that is paired after all is one of them no more', () async {
      // Its state reads connected before and after.
      await sharedWith({'tag': ('active', 'log'), for (var i = 0; i < 72; i++) 'tag-$i': ('active', 'log')});
      final member = await open('member', deviceTag: 'tag');
      final up = isUp(member);
      await waitFor('the member', () => host.service.peers['member']?.session?.admitted ?? false);
      host.service.requestLink('member');
      member.send(PeerMessage.trusted().encode());
      await waitFor('the pair', () => host.service.peers['member']!.session!.established);
      await crowd('other', deviceTag: (i) => 'tag-$i');
      expect((up(), held()), (true, 65));
    });

    onTheAir('a paired device gets in however many are up, and none of them pushes it out', () async {
      await host.service.trust.trust('friend', name: 'Friend');
      await crowd('early');

      final friend = await open('friend');
      friend.send(PeerMessage.trusted().encode());
      await waitFor('the pair', () => host.service.peers['friend']?.session?.established ?? false);
      final up = isUp(friend);
      await crowd('late');
      await crowd('beside it', count: 12, from: stranger);
      expect(up(), isTrue);
    });

    onTheAir('one the operator tapped Link on stays up, whoever else comes', () async {
      final up = isUp(await open('visitor'));
      await waitFor('the visitor', () => host.service.peers['visitor']?.session != null);
      host.service.requestLink('visitor');
      await crowd('other');
      await crowd('beside it', count: 12, from: stranger);
      expect(up(), isTrue);
    });

    onTheAir('one dialled from its beacon is held to the same', () async {
      for (var i = 0; i < 72; i++) {
        final other = lan.host();
        final server = await other.network.bindLinkServer();
        announce('visitor-$i', server.port, address: other.address);
      }
      await waitFor('all to be dialled', () => lan.linksDialled == 72);
      expect(held(), 64);
      await waitFor('the silent ones to be closed', () => held() == 0);
    });

    onTheAir('16 are dialled at once, 4 of them at one address, beside the devices the operator linked', () async {
      await host.service.trust.trust('zz-friend', name: 'Friend');
      await host.service.refreshLinkedDevices();
      announce('zz-friend', 5000);
      await waitFor('its first dial to fail', () => host.service.peers['zz-friend']?.failures == 1);
      announce('zz-friend', 5000, leaving: true);
      await waitFor('it to leave', () => host.service.peers.isEmpty);

      final answered = Completer<void>();
      host.host.dialsHeld = answered.future;
      final server = await stranger.network.bindLinkServer();
      Future<int> underWay() async {
        await Future<void>.delayed(const Duration(seconds: 5));
        return host.host.dialsUnderWay;
      }

      for (var i = 0; i < 40; i++) {
        announce('visitor-$i', 5000);
        // One device that keeps moving is dialled anew each time.
        announce('visitor', 6000 + i);
      }
      announce('latecomer', server.port);
      expect(await underWay(), 4);
      for (var i = 0; i < 40; i++) {
        announce('other-$i', 5000, address: '10.0.2.$i');
        announce('visitor', 5000, address: '10.0.3.$i');
      }
      expect(await underWay(), 16);
      for (var i = 0; i < 40; i++) {
        announce('zz-friend', 5000, address: '10.0.4.$i');
        if (i.isOdd) announce('zz-friend', 5000, leaving: true);
      }
      expect(await underWay(), 17);

      answered.complete();
      await waitFor('one that found no room to be dialled after all', () => host.service.peers['latecomer']?.session != null);
    });

    onTheAir('one closed before it was paired is redialled later each time, and soon again once paired', () async {
      Future<void> dialledAndClosed() async {
        final server = await stranger.network.bindLinkServer();
        final dialled = lan.linksDialled;
        announce('visitor', server.port);
        await waitFor('the dial', () => lan.linksDialled > dialled);
        await waitFor('the close', () => held() == 0);
      }

      await dialledAndClosed();
      await dialledAndClosed();
      expect(host.service.peers['visitor']!.failures, 2);

      await host.service.trust.trust('visitor', name: 'Visitor');
      final server = await stranger.network.bindLinkServer();
      server.connections.listen((link) {
        link.send(PeerMessage.hello(deviceId: 'visitor', deviceName: 'Visitor').encode());
        link.send(PeerMessage.trusted().encode());
      });
      announce('visitor', server.port);
      await waitFor('the pair', () => host.service.peers['visitor']!.session?.established ?? false);
      expect(host.service.peers['visitor']!.failures, 0);

      // Its next links are closed before they establish, as a duplicate of
      // one it still holds would be.
      await host.service.refreshLinkedDevices();
      await host.service.peers['visitor']!.session!.close();
      await dialledAndClosed();
      await dialledAndClosed();
      expect(host.service.peers['visitor']!.failures, 1);
    });
  });
}
