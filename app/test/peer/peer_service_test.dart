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
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/peer/peer_beacon_types.dart';
import 'package:ham2k_logger/services/peer/peer_link_types.dart' show peerLinkPort;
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

  /// A test of the two devices on fake timers (time.md §7), which spares it the
  /// seconds they wait. The devices are made and disposed of inside it, not in
  /// a `setUp`, or their timers would be real ones.
  void peerTest(String description, Future<void> Function() body, {Duration phoneDialFallback = const Duration(seconds: 30)}) => test(
    description,
    () => runOnFakeTimers(() async {
      lan = FakeLan();
      // 'device-a' sorts below 'device-b', so A is the side that dials.
      deviceA = _Device('device-a', 'Laptop', lan.host());
      deviceB = _Device('device-b', 'Phone', lan.host(), dialFallback: phoneDialFallback);
      try {
        await body();
      } finally {
        await deviceA.dispose();
        await deviceB.dispose();
      }
    }),
  );

  /// Creates one operation on A and hands B a copy, the way LoFi sync or an
  /// earlier peer session would have.
  /// Pairing is for devices not on one account: on one, they trust each
  /// other with no prompt (peer-network.md §5.2). B signed in to nothing
  /// still syncs what both hold once paired.
  void strangers() => deviceB.accountTag = null;

  /// Both devices' sessions are up and the two have said hello, in no group
  /// together: strangers who met, neither asked anything yet.
  bool met() => [(deviceA, 'device-b'), (deviceB, 'device-a')].every((pair) => pair.$1.service.peers[pair.$2]?.session?.state == PeerSessionState.needsPairing);

  Future<String> sharedOperation() async {
    final op = await deviceA.operations.create(stationCall: 'KI2D', userTitle: 'Park');
    // The same record on both: two copies with one stamp settle the same
    // way on each, and a copy missing a field could win.
    await deviceB.operations.mergeFromPeer([
      {'uuid': op.uuid, 'stationCall': 'KI2D', 'userTitle': 'Park', 'updatedAtMillis': op.updatedAtMillis},
    ]);
    return op.uuid;
  }

  peerTest('two devices discover each other, one adds the other once, and they sync both ways', () async {
    strangers();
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

    // Meeting asks nobody anything: one operator offers the other a place.
    await waitFor('the two to meet', met);
    expect(deviceA.service.pendingPairing, isNull);
    deviceA.service.requestLink('device-b');
    await waitFor('B to be asked to join', () => deviceB.service.pendingPairing != null);
    expect(deviceB.service.pendingPairing!.session!.peer!.deviceName, 'Laptop', reason: 'the prompt has to be able to say WHICH device is asking');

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

  group('an account\'s group (peer-network.md §5.2)', () {
    peerTest('two devices on one account link and sync with no prompt, and count as linked', () async {
      final op = await sharedOperation();
      await deviceA.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);

      await waitFor('A\'s QSO to reach B', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
      expect(deviceA.service.pendingPairing, isNull);
      expect(deviceB.service.pendingPairing, isNull);
      expect(deviceA.service.groupDeviceIds, {'device-b'}, reason: 'the status bar counts it, as it counts a paired device');
      expect(await deviceA.service.groups.lists('device-b'), isFalse, reason: 'nothing stored: signing out must end it');
    });

    peerTest('a device on this account stays listed when it goes, by the name it gave', () async {
      // Dropped with its runtime, the operator's other device switched off
      // would vanish from the panel and the status bar instead of reading
      // "Not connected", as a paired one does.
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

      await deviceB.service.setEnabled(false);
      await waitFor('A to forget B', () => !deviceA.service.peers.containsKey('device-b'));
      expect(deviceA.service.accountDeviceIds, {'device-b'});
      expect(deviceA.service.accountDeviceName('device-b'), 'Phone');
    });

    peerTest('forgetting a paired device on this account leaves it linked by the account', () async {
      // The pairing goes, the account stays: the panel offers no Forget for
      // it, which would promise an end to syncing that its next hello undoes.
      final op = await sharedOperation();
      await deviceA.service.groups.groupWith('device-b', name: 'Phone');
      await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

      await deviceA.service.removeFromGroup('device-b');
      expect(await deviceA.service.groups.lists('device-b'), isFalse);
      expect(deviceA.service.groupDeviceIds, {'device-b'});
    });

    peerTest('Link on a device on this account stores no pairing', () async {
      // Stored, the pairing would outlive signing out, and keep trusting it.
      final op = await sharedOperation();
      deviceA.host.deaf = true;
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));
      deviceB.service.requestLink('device-a');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(await deviceB.service.groups.lists('device-a'), isFalse);
      expect(deviceB.service.peers['device-a']!.linkRequested, isFalse);
    });

    peerTest('a device refused as a stranger links once it signs in to this account', () async {
      // B, the higher id, declined, so A, the one that dials, holds the
      // refusal. It was about B under no account: left latched, nothing would
      // dial either way once B signs in.
      strangers();
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the two to meet', met);
      deviceA.service.requestLink('device-b');
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      await deviceB.service.rejectPairing('device-a');
      await waitFor('the refusal to reach A', () => deviceB.service.peers['device-a']?.session == null && deviceA.service.peers['device-b']?.session == null);
      expect(deviceA.service.peers['device-b']!.refused, isTrue, reason: 'precondition: A holds the refusal');
      await Future<void>.delayed(const Duration(seconds: 2));
      expect(deviceA.service.peers['device-b']!.session, isNull, reason: 'precondition: latched, nothing redials');
      expect(deviceA.service.peers['device-b']!.retryTimer?.isActive ?? false, isFalse, reason: 'precondition: no retry pending');

      deviceB.accountTag = 'account-1';
      deviceB.db.recordMaker = () => (deviceTag: 'b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0b0', accountTag: 'account-1');
      await deviceB.service.accountChanged();

      await waitFor(
        'the two to link by the account',
        () => deviceA.service.peers['device-b']?.session?.established == true,
        timeout: const Duration(seconds: 20),
      );
      expect(deviceA.service.pendingPairing, isNull);
    });

    peerTest('a device on the account whose build speaks another protocol is not listed as one of your devices', () async {
      // Its hello carries the account, but the session refuses it before
      // anything is trusted: listed, the panel would show a device that can
      // never sync, and the ring would keep dialling it.
      final op = await sharedOperation();
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to listen', () => deviceB.service.linkServerPort != null);

      final link = await lan.host().network.dial(deviceB.host.address, deviceB.service.linkServerPort!);
      final received = <String>[];
      link.inbound.listen((bytes) => received.add(utf8.decode(bytes)));
      link.send(
        utf8.encode(
          jsonEncode({
            't': 'hello',
            'v': peerProtocolVersion - 1,
            'deviceId': 'device-c',
            'deviceName': 'Old Tablet',
            'acct': 'account-1',
            'operationUuid': op,
          }),
        ),
      );

      await waitFor('B to refuse it', () => received.any((m) => m.contains(PeerRefusal.protocolVersion)));
      await pumpEventQueue();
      expect(deviceB.service.accountDeviceIds, isNot(contains('device-c')));
      expect(deviceB.service.groupDeviceIds, isNot(contains('device-c')));
    });

    peerTest("signing out drops the account's guests from the devices this one counts as linked", () async {
      // Counted still, the status bar would number them, and the ring would
      // keep dialling a device that is no longer this one's to sync with.
      await deviceA.service.groups.approve('account-1', deviceId: 'device-g', name: 'Guest', localName: 'Laptop');
      await deviceA.service.refreshLinkedDevices();
      expect(deviceA.service.linkedDeviceIds, contains('device-g'), reason: 'precondition: the guest counts while signed in');

      deviceA.accountTag = null;
      await deviceA.service.accountChanged();
      expect(deviceA.service.linkedDeviceIds, isNot(contains('device-g')));
    });

    peerTest('signing in to another account closes the link, and the device comes back a stranger', () async {
      // Left up, the link would keep trusting a device under an account it
      // no longer shares, until it happened to drop.
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

      deviceB.accountTag = 'account-2';
      await deviceB.service.accountChanged();

      await waitFor('the two to meet as strangers', met, timeout: const Duration(seconds: 20));
      expect(deviceA.service.accountDeviceIds, isEmpty);
      expect(deviceB.service.accountDeviceIds, isEmpty);
    });
  });

  peerTest('a QSO logged while live reaches the peer with NOTHING driving it by hand', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

  peerTest('a QSO logged after both are live streams across without a prompt', () async {
    strangers();
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the two to meet', met);
    deviceA.service.requestLink('device-b');
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
    await deviceB.service.acceptPairing('device-a');
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceA.qsos.add(op, {
      'their': {'call': 'EA4XYZ'},
    });
    await deviceA.service.pushLocal();

    await waitFor('the new QSO to arrive', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect((await deviceB.qsos.watchForOperation(op).first).single.theirCall, 'EA4XYZ');
  });

  peerTest('an already-trusted pair connects with no prompt at all', () async {
    // On one account the two would trust each other without the group.
    strangers();
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);

    await waitFor('sync with no operator involvement', () async => (await deviceB.qsos.watchForOperation(op).first).isNotEmpty);
    expect(deviceA.service.pendingPairing, isNull);
    expect(deviceB.service.pendingPairing, isNull);
  });

  peerTest('an approval puts the device in the linked set on both, and removing it takes it out of both', () async {
    strangers();
    // The status bar counts [linkedDeviceIds], a cache this service keeps
    // rather than a live query — so what it shows is only ever as true as the
    // refreshes on the paths that change the lists. Drop one and the
    // operator adds a device and is told nothing is linked, or removes one
    // and is told it still is, with the lists themselves perfectly correct.
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the two to meet', met);
    expect(deviceA.service.linkedDeviceIds, isEmpty);

    deviceA.service.requestLink('device-b');
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
    await deviceB.service.acceptPairing('device-a');
    await waitFor('A to list B', () => deviceA.service.linkedDeviceIds.contains('device-b'));
    await waitFor('B, the guest, to count A too', () => deviceB.service.linkedDeviceIds.isNotEmpty || deviceB.service.accountDeviceIds.contains('device-a'));

    await deviceA.service.removeFromGroup('device-b');
    expect(deviceA.service.linkedDeviceIds, isEmpty);
    await waitFor('B to learn it is out', () => !deviceB.service.groupDeviceIds.contains('device-a'));
  });

  peerTest('a guest-list read that fails leaves the count alone instead of escaping', () async {
    // [refreshLinkedDevices] runs from a fire-and-forget at construction and
    // from the middle of [removeFromGroup]'s teardown — an error thrown out of
    // there would abort the teardown, leaving a device the operator just
    // forgot connected and syncing.
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceA.service.refreshLinkedDevices();
    expect(deviceA.service.linkedDeviceIds, {'device-b'});

    await deviceA.db.close();
    await expectLater(deviceA.service.refreshLinkedDevices(), completes);
    expect(deviceA.service.linkedDeviceIds, {'device-b'}, reason: 'a failed read reports nothing new, it does not empty the set');
  });

  peerTest('devices on DIFFERENT operations each receive the other\'s, kept apart', () async {
    // Sessions bind to the paired device, and each side receives whatever
    // the other has open — so the operation B has never seen arrives whole,
    // under its own uuid. What must NOT happen is the two logs mixing: a
    // record lands under the operation it names or not at all.
    final opA = (await deviceA.operations.create(stationCall: "KI2D", userTitle: "A")).uuid;
    final opB = (await deviceB.operations.create(stationCall: "KI2D", userTitle: "B")).uuid;
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.qsos.add(opA, {
      'their': {'call': 'W1AW'},
    });

    await deviceA.service.setOpenOperation(opA);
    await deviceB.service.setOpenOperation(opB);

    await waitFor("A's operation to reach B", () async => (await deviceB.qsos.watchForOperation(opA).first).isNotEmpty);
    expect((await deviceB.operations.get(opA))?.userTitle, 'A', reason: 'the operation record travels with its log, or B has QSOs under nothing');
    expect(await deviceB.qsos.watchForOperation(opB).first, isEmpty, reason: "A's contact must not land under the operation B has open");
  });

  peerTest('an unseen operation does not cross to a device on another account', () async {
    // The wiring test for the account gate: the session decides, but only
    // because the service hands it this device's account. Without that hand-
    // off every pair reads as account-less and nothing new ever crosses —
    // or, defaulted the other way, everything would.
    deviceB.accountTag = 'account-2';
    final opA = (await deviceA.operations.create(stationCall: "KI2D", userTitle: "A")).uuid;
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

  peerTest('switching operations moves the sync without re-pairing or reconnecting', () async {
    // The park flow: the pair is already up when the laptop opens an
    // operation. The session that formed while there was nothing to carry
    // must carry it the instant there is — no new link, no prompt.
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

  peerTest('accepting stops asking, even while the other side has not answered', () async {
    strangers();
    final op = await sharedOperation();
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the two to meet', met);
    // B asks to join, so A's operator is the one asked.
    deviceB.service.requestLink('device-a', join: true);
    await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
    // B's own operator answered by asking. Until A's answer crosses, the
    // session stays at needsPairing — the state alone would make B's row
    // read as asking, and every notification would re-ask B's operator.
    expect(deviceB.service.pendingPairing, isNull);
    await deviceA.service.acceptPairing('device-b');
    expect(deviceA.service.pendingPairing, isNull);
    await waitFor('the two to link', () => deviceB.service.peers['device-a']?.session?.established == true);

    await Future<void>.delayed(const Duration(seconds: 2));
    expect(deviceA.service.pendingPairing, isNull, reason: 'beacons keep arriving; an operator who has answered must not be asked again');
  });

  peerTest("devices admitted by a shared operation's member list are asked nothing, until one operator taps Add", () async {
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
    await waitFor("B listed as A's guest", () async => deviceA.service.groups.lists('device-b'));
  });

  peerTest(
    "a member's device carries the shared operation with its own log open, until the sharing ends and LoFi holds its contacts (peer-network.md §5)",
    () async {
      // Carried only while open, contacts logged on the shared operation would
      // stay on the member's phone as soon as its operator opened another log.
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
      final own = await deviceB.operations.create(stationCall: 'K2AA');
      final logged = await deviceB.qsos.add(op, {
        'their': {'call': 'W1AW'},
      });
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(own.uuid);
      expect(deviceB.outbox.carried, {op, own.uuid});

      await waitFor('the contact to reach the owner', () async => (await deviceA.qsos.byUuids([logged.uuid])).isNotEmpty);
      expect(await deviceA.operations.get(own.uuid), isNull, reason: 'an unshared operation does not cross accounts');

      // LoFi lacks its contact: still carried, to hand it to a device that may
      // reach LoFi first (§5).
      await SharedOperationsRepository(deviceB.db).patch(op, const SharedOperationsCompanion(state: Value('ended')));
      await deviceB.service.setOpenOperation(own.uuid);
      expect(deviceB.outbox.carried, {op, own.uuid});

      await (deviceB.db.update(deviceB.db.qsos)..where((q) => q.uuid.equals(logged.uuid))).write(const QsosCompanion(synced: Value(true)));
      await deviceB.service.setOpenOperation(own.uuid);
      await waitFor('the ended sharing no longer carried', () => !deviceB.outbox.carried.contains(op));
    },
  );

  peerTest("a shared operation's join code goes on the air from the owner's device, and a new code follows it", () async {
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

  peerTest('a join goes to the device nearby with the code on the air, dialled even by the higher id, with no pairing asked', () async {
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
  peerTest('a join refused leaves no link behind to ask about', () async {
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

  peerTest('declining leaves the peer out of every group and stops asking', () async {
    strangers();
    final op = await sharedOperation();
    await deviceA.qsos.add(op, {
      'their': {'call': 'W1AW'},
    });
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the two to meet', met);
    deviceA.service.requestLink('device-b');
    await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);

    await deviceB.service.rejectPairing('device-a');

    expect(await deviceA.service.groups.lists('device-b'), isFalse);
    expect(await deviceB.service.groups.all(), isEmpty);
    // Beacons keep arriving; the operator must not be re-prompted for a
    // device they already turned down.
    await Future<void>.delayed(const Duration(seconds: 2));
    expect(deviceB.service.pendingPairing, isNull);
    expect(await deviceB.qsos.watchForOperation(op).first, isEmpty);
  });

  group('Add and Join', () {
    /// B is the higher id, so by the dial rule it waits for A. With A hearing
    /// no announcements, A never learns B is there: B lists A, and only B's
    /// tap can join them.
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

    peerTest('dials from the higher id, which the lower one cannot hear', () async {
      strangers();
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

    peerTest('is this side\'s answer: its operator is not asked as well', () async {
      strangers();
      await bHearsAOnly();
      var askedB = false;
      // Every notification, not just the end state: the prompt is raised by
      // a listener (peer_pairing_prompt.dart), so a pending request for one
      // notification already puts a dialog on screen.
      deviceB.service.addListener(() => askedB |= deviceB.service.pendingPairing != null);

      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await waitFor('B to offer', () => deviceB.service.peers['device-a']?.session?.awaitingAnswer == true);

      expect(askedB, isFalse);
      // Listed only once A answers too. Listed now, a refusal that comes
      // after B restarts, or after B sweeps A, finds nothing to say the
      // offer was provisional, and A stays B's guest having said no.
      expect(await deviceB.service.groups.lists('device-a'), isFalse);

      await deviceA.service.acceptPairing('device-b');
      await waitFor('B to list A, its guest', () async => await deviceB.service.groups.lists('device-a'));
      await waitFor('B to count A as linked', () => deviceB.service.linkedDeviceIds.contains('device-a'));
    });

    peerTest('keeps dialling until it reaches the peer', () async {
      strangers();
      await bHearsAOnly();
      deviceB.host.dialFailure = const SocketException('Connection refused');

      deviceB.service.requestLink('device-a');
      await waitFor('the first dial to fail', () => deviceB.service.peers['device-a']!.failures > 0);
      deviceB.host.dialFailure = null;

      // The ordinary retry after a failure goes through the dial rule, which
      // on its own leaves this pair to the side that cannot hear B.
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null, timeout: const Duration(seconds: 10));
    });

    peerTest('answers a question already waiting, without a prompt of its own', () async {
      strangers();
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the two to meet', met);
      deviceA.service.requestLink('device-b');
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      var askedAfter = false;
      deviceB.service.addListener(() => askedAfter |= deviceB.service.pendingPairing != null);

      // The row's Join, not the prompt's.
      deviceB.service.requestLink('device-a', join: true);

      await waitFor('B to trust A', () => deviceB.service.peers['device-a']?.session?.localTrusts == true);
      expect(askedAfter, isFalse);
    });

    peerTest('accepts only the device the row names', () async {
      strangers();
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
      await waitFor('the session to be waiting', () => deviceB.service.peers['device-x']?.session?.state == PeerSessionState.needsPairing);

      deviceB.service.requestLink('device-x');
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(deviceB.service.peers['device-x']?.session?.awaitingAnswer, isFalse, reason: 'no offer goes to a device the row does not name');
      expect(await deviceB.service.groups.lists('device-a'), isFalse);
    });

    peerTest('turned down, leaves nobody listed', () async {
      strangers();
      await bHearsAOnly();

      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await waitFor('B to offer', () => deviceB.service.peers['device-a']?.session?.awaitingAnswer == true);
      await deviceA.service.rejectPairing('device-b');

      // Otherwise B lists A among its devices after A said no, and with no
      // button left to try again.
      await waitFor('B to hear the refusal', () => deviceB.service.peers['device-a']?.session == null);
      expect(await deviceB.service.groups.lists('device-a'), isFalse);
      expect(deviceB.service.linkedDeviceIds, isNot(contains('device-a')));
    });

    peerTest('on a row whose address another device answers, does not trust that one', () async {
      strangers();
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
      await waitFor('B to reach A by device-0\'s address', () => deviceB.service.peers['device-a']?.session?.peer != null);
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(deviceA.service.pendingPairing, isNull, reason: 'the tap offered nothing to a device it did not name');
      expect(deviceB.service.peers['device-a']?.session?.awaitingAnswer, isFalse);
      expect(await deviceB.service.groups.lists('device-a'), isFalse);
    });

    peerTest('a pair it joined reconnects after a drop, from the side that hears', () async {
      strangers();
      await bHearsAOnly();
      deviceB.service.requestLink('device-a');
      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);

      // A cannot dial back: it has never heard B announce. Only B can, as
      // the fallback for a peer in its group; the tap's request ended with
      // the link.
      await deviceB.service.peers['device-a']!.session!.link.close();
      await waitFor('B to see the drop', () => deviceB.service.peers['device-a']?.session?.state != PeerSessionState.live);
      await waitFor(
        'the link to come back',
        () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live,
        timeout: const Duration(seconds: 20),
      );
    }, phoneDialFallback: const Duration(milliseconds: 500));

    peerTest('adds a device this side declined', () async {
      strangers();
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the two to meet', met);
      deviceA.service.requestLink('device-b');
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      await deviceB.service.rejectPairing('device-a');
      await waitFor('the refusal to reach A', () => deviceA.service.peers['device-b']?.session == null);

      deviceB.service.requestLink('device-a');

      await waitFor('A to be asked', () => deviceA.service.pendingPairing != null);
      await deviceA.service.acceptPairing('device-b');
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
    });

    peerTest("between two guests of an account ends at once, and links them when the account's device is back", () async {
      // The later guest knows the earlier one and trusts it; the earlier has
      // only its word. A Join left waiting on it waits forever, and the
      // refusal that ends it must not outlast the lists that link them.
      strangers();
      final deviceC = _Device('device-c', 'Tablet', lan.host())..accountTag = null;
      try {
        await deviceA.service.groups.approve('account-1', deviceId: 'device-b', name: 'Phone', localName: 'Laptop');
        Future<void> tell(_Device guest) async {
          for (final row in await deviceA.service.groups.all()) {
            await guest.db.into(guest.db.peerGuests).insertOnConflictUpdate(row);
          }
          await guest.service.refreshLinkedDevices();
        }

        await tell(deviceB);
        await deviceA.service.groups.approve('account-1', deviceId: 'device-c', name: 'Tablet', localName: 'Laptop');
        await tell(deviceC);
        await deviceB.service.setEnabled(true);
        await deviceC.service.setEnabled(true);
        await waitFor('the guests to meet', () => deviceB.service.peers['device-c']?.session?.state == PeerSessionState.needsPairing);

        deviceB.service.requestLink('device-c', join: true);
        await waitFor('the tap to end', () => deviceB.service.peers['device-c']?.linkRequested == false);
        await waitFor('the refusal to land', () => deviceB.service.peers['device-c']?.session == null);
        expect(deviceB.service.hasSession('device-c'), isFalse);

        await deviceA.service.setEnabled(true);
        await waitFor('the guests to link', () => deviceB.service.hasSession('device-c') && deviceC.service.hasSession('device-b'));
      } finally {
        await deviceC.dispose();
      }
    }, phoneDialFallback: const Duration(seconds: 1));
  });

  peerTest('the higher id\'s fallback dials only a device it trusts', () async {
    // Untrusted, A gets no dial from B however long B hears it: the fallback
    // is how a linked pair finds each other again, not a way to put a
    // pairing prompt on every device on the segment.
    final op = await sharedOperation();
    deviceA.host.deaf = true;
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));

    await Future<void>.delayed(const Duration(seconds: 2));

    expect(lan.linksDialled, 0);
    expect(deviceA.service.pendingPairing, isNull);
  }, phoneDialFallback: const Duration(milliseconds: 200));

  peerTest('removing a guest drops the live session instead of syncing until it happens to drop', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceB.service.removeFromGroup('device-a');
    expect(await deviceB.service.groups.lists('device-a'), isFalse);
    expect(deviceB.service.peers['device-a']?.session, isNull);
  });

  peerTest('forgetting the device this side dials does not dial it again', () async {
    // The close at the end of a forget is a plain close, which schedules a
    // redial like any other; cancelled before it, the redial still comes,
    // and reaches a device the operator just forgot.
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('the link to go live', () => deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live);

    await deviceA.service.removeFromGroup('device-b');
    final runtime = deviceA.service.peers['device-b'];
    expect(runtime, isNotNull, reason: 'precondition: a device still announcing stays listed');
    expect(runtime!.retryTimer?.isActive ?? false, isFalse);
  });

  peerTest('forgetting a device closes a session that claims it but never finished its handshake', () async {
    // Something on the segment dials B claiming A's id and holds back its
    // `trusted`. B trusts the id, so the session holds B's trust, but it
    // never establishes and so is never filed under A: it is in no peer
    // list, and forgetting A by its runtime alone would leave it open, free
    // to establish later.
    final op = await sharedOperation();
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

    await deviceB.service.removeFromGroup('device-a');

    await waitFor('the half-open session to close', () => closed, timeout: const Duration(seconds: 2));
    // The closed session names its peer, and would be filed under it: a
    // device never heard announcing, listed and redialled just after it was
    // forgotten.
    expect(deviceB.service.peers, isNot(contains('device-a')));
  });

  peerTest('a peer arriving and then going away announces both edges', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

  peerTest('a peer that leaves says so, and is neither reported lost nor redialled', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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

  test('two links to one peer: both ends keep the same one, whichever each filed first', () {
    // Each end sees only how its own end of each link came to be, and files
    // them in its own order. A rule that read anything else (which it filed
    // first) closes both links whenever the ends disagree; one that reads a
    // BLE link as accepted at both ends does too, since neither side opened
    // it as far as the other can tell.
    const kinds = ['lan-by-lower', 'lan-by-higher', 'ble'];
    PeerLinkOrigin seenBy(String kind, {required bool lower}) => switch (kind) {
      'ble' => PeerLinkOrigin.ble,
      'lan-by-lower' => lower ? PeerLinkOrigin.dialled : PeerLinkOrigin.accepted,
      _ => lower ? PeerLinkOrigin.accepted : PeerLinkOrigin.dialled,
    };
    String kept(String filed, String incoming, {required bool lower}) =>
        peerLinkKeepsOver(
          incoming: seenBy(incoming, lower: lower),
          filed: seenBy(filed, lower: lower),
          weDial: lower,
        )
        ? incoming
        : filed;

    for (final x in kinds) {
      for (final y in kinds) {
        if (x == y) continue;
        final atLower = {kept(x, y, lower: true), kept(y, x, lower: true)};
        final atHigher = {kept(x, y, lower: false), kept(y, x, lower: false)};
        expect(atLower, hasLength(1), reason: 'the lower id keeps $x or $y depending on order');
        expect(atHigher, hasLength(1), reason: 'the higher id keeps $x or $y depending on order');
        expect(atLower, atHigher, reason: '$x and $y: the two ends keep different links, so both close');
      }
    }
    expect(kept('ble', 'lan-by-higher', lower: true), 'lan-by-higher', reason: 'a LAN link outlasts a BLE one');
    expect(kept('lan-by-higher', 'lan-by-lower', lower: true), 'lan-by-lower');
  });

  group('discovery beyond the broadcast (peer-network.md §4)', () {
    peerTest('a device that cannot hear broadcasts finds a peer by the answer to its own beacon', () async {
      strangers();
      // A is the lower id, the side that dials, and hears no broadcast: an
      // access point filtering it, or a phone in power-save. Without B's
      // answer A never learns B is there, and B, the higher id, has no
      // trust to dial on.
      deviceA.host.hearsBroadcast = false;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);

      await waitFor('A to find B', () => deviceA.service.peers.containsKey('device-b'));
      await waitFor('the two to meet', met);
    });

    peerTest('a sender is answered once per beacon interval, and an answer is never answered', () async {
      List<int> beacon(String id, {bool reply = false}) =>
          utf8.encode(jsonEncode(PeerBeacon(deviceId: id, deviceName: 'Tablet', port: 9, reply: reply).toJson()));
      await deviceA.service.setEnabled(true);
      List<({String from, String to, int port, Map<String, dynamic>? payload})> answers() => lan.unicasts.where((u) => u.from == deviceA.host.address).toList();

      lan.sendRaw(beacon('device-y'), port: fakeBeaconPort, from: '10.0.0.200');
      lan.sendRaw(beacon('device-y'), port: fakeBeaconPort, from: '10.0.0.200');
      await waitFor('A to hear it', () => deviceA.service.peers.containsKey('device-y'));
      await waitFor('the answer to go out', () => answers().isNotEmpty);
      // An answer is itself a beacon, marked, so the far side does not answer
      // it back: two devices would otherwise answer each other forever.
      expect(answers().single.to, '10.0.0.200');
      // Back to the port the beacon left from, not the beacon port: the
      // return half of the sender's flow, which a VPN's access rules pass.
      expect(answers().single.port, 5000);
      expect(answers().single.payload?['reply'], isTrue);
      expect(answers().single.payload?['deviceId'], 'device-a');

      lan.sendRaw(beacon('device-x', reply: true), port: fakeBeaconPort, from: '10.0.0.201');
      await waitFor('A to hear the answer', () => deviceA.service.peers.containsKey('device-x'));
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(answers().where((u) => u.to == '10.0.0.201'), isEmpty);
    });

    peerTest('an answer to a sender off this network leaves the join code and device tag off', () async {
      // Any host that can reach the beacon port gets an answer. A LAN beacon
      // puts the code on the air to the whole segment already; an address
      // from anywhere else is told it only when the operator typed it.
      final op = await sharedOperation();
      deviceA.db.recordMaker = () => (deviceTag: 'a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0', accountTag: 'account-1');
      final code = await OwnerSharing(
        operations: deviceA.operations,
        shared: SharedOperationsRepository(deviceA.db),
      ).start(op, ownerTag: 'account-1', ownerCall: 'KI2D');
      await deviceA.service.setOpenOperation(op);
      final probe = utf8.encode(jsonEncode(const PeerBeacon(deviceId: 'device-y', deviceName: 'Scanner', port: 9).toJson()));

      lan.sendRaw(probe, port: fakeBeaconPort, from: '203.0.113.9');
      lan.sendRaw(probe, port: fakeBeaconPort, from: '10.0.0.200');
      Map<String, dynamic>? answerTo(String address) => lan.unicasts.where((u) => u.to == address).firstOrNull?.payload;
      await waitFor('both answers', () => answerTo('203.0.113.9') != null && answerTo('10.0.0.200') != null);

      expect(answerTo('10.0.0.200')?['share']?['code'], code, reason: 'precondition: the code is on the air on the LAN');
      expect(answerTo('10.0.0.200')?['dev'], isNotNull);
      expect(answerTo('203.0.113.9')?.containsKey('share'), isFalse);
      expect(answerTo('203.0.113.9')?.containsKey('dev'), isFalse);
    });

    peerTest('a typed address that answers its beacons is not dialled at the link port, however often it is sent one', () async {
      // A answers each sender once per interval, so beacons sent more often
      // than that go unanswered. Counted per beacon rather than per
      // interval, a few applies in a row (each sends a round) read as two
      // unanswered intervals, and B dials the fixed port beside the dial its
      // beacon already started. Every dial is held, so nothing links them
      // and only the dials themselves show.
      deviceA.host.dialFailure = const SocketException('firewalled');
      final gate = Completer<void>();
      deviceB.host.dialGate = gate.future;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setEnabled(true);
      deviceB.service.typedAddresses = [deviceA.host.address];
      await waitFor('B to find A and dial it', () => deviceB.service.peerAtAddress(deviceA.host.address) != null && deviceB.host.dialsWaiting == 1);
      for (var i = 0; i < 3; i++) {
        await deviceB.service.setOpenOperation(i.isEven ? op : null);
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(deviceB.host.dialsWaiting, 1);
      gate.complete();
    });

    peerTest('a typed address that leads back to this device is dialled once, and never listed as a peer', () async {
      // The device's own beacons are dropped, so its own address goes
      // unanswered and is dialled; the hello that comes back is its own.
      deviceA.host.deaf = true;
      await deviceA.service.setEnabled(true);
      deviceA.service.typedAddresses = [deviceA.host.address];
      await waitFor('A to see it is its own', () => deviceA.service.isThisDeviceAddress(deviceA.host.address), timeout: const Duration(seconds: 15));
      final dialled = lan.linksDialled;
      await Future<void>.delayed(const Duration(seconds: 7));

      expect(lan.linksDialled, dialled, reason: 'dialled again on every round, it loops for as long as the address is kept');
      expect(deviceA.service.peers, isNot(contains('device-a')));
      expect(deviceA.service.peerAtAddress(deviceA.host.address), isNull);
    });

    peerTest('a typed address is dialled at once, by the higher id too', () async {
      strangers();
      // A hears nothing, so it never dials. B hears A, but B is the higher
      // id and does not trust A, so without the typed address B waits
      // forever ("the higher id's fallback dials only a device it trusts").
      deviceA.host.deaf = true;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to hear A', () => deviceB.service.peers.containsKey('device-a'));

      deviceB.service.typedAddresses = [deviceA.host.address];
      await waitFor('the two to meet', () => deviceA.service.peers['device-b']?.session?.peer != null, timeout: const Duration(seconds: 10));
    });

    peerTest('a typed address that answers no beacon is dialled at the fixed link port', () async {
      strangers();
      // No datagram crosses either way: a network that passes TCP and not
      // UDP. Only the direct dial reaches A.
      deviceA.host.deaf = true;
      deviceB.host.deaf = true;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      expect(deviceA.service.linkServerPort, peerLinkPort, reason: 'precondition: the first instance on a host takes the fixed port');

      deviceB.service.typedAddresses = [deviceA.host.address];
      await waitFor('the two to meet', () => deviceA.service.peers['device-b']?.session?.peer != null, timeout: const Duration(seconds: 15));
    });

    peerTest('a peer known only by the link it opened can be dialled back, at the port its hello says', () async {
      strangers();
      // B hears nothing: it knows A only from A's link, which says nothing
      // of where A listens. Without the port in A's hello, B could never
      // redial A after a drop.
      deviceB.host.deaf = true;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('B to meet A', () => deviceB.service.peers['device-a']?.session?.peer != null);

      final known = deviceB.service.peers['device-a']!.beacon;
      expect(known.address, deviceA.host.address);
      expect(known.port, deviceA.service.linkServerPort);
    });

    peerTest('a peer known only by its link is still there when a slow redial to it completes', () async {
      // B hears nothing, and knows A only by A's link and the port its hello
      // said. A cannot dial back, so only B's redial reconnects; held past
      // two sweeps (every 15 s, the first too soon to find A stale), it
      // finds A forgotten unless the pending redial keeps A listed.
      await deviceA.service.groups.groupWith('device-b', name: 'Phone');
      await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
      await deviceB.service.refreshLinkedDevices();
      deviceB.host.deaf = true;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('the link to go live', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);

      deviceA.host.dialFailure = const SocketException('firewalled');
      final gate = Completer<void>();
      deviceB.host.dialGate = gate.future;
      await deviceB.service.peers['device-a']!.session!.link.close();
      await waitFor('B to redial', () => deviceB.host.dialsWaiting == 1);
      await Future<void>.delayed(const Duration(seconds: 32));
      expect(deviceB.service.peers, contains('device-a'));

      gate.complete();
      await waitFor('the link to come back', () => deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live);
    }, phoneDialFallback: const Duration(milliseconds: 200));

    peerTest('a pair that both dial keeps the link the lower id opened, at both ends', () async {
      // B types A's address, so both dial as each hears the other, and both
      // dials are held so they connect together. Each end keeping the link
      // it filed first would close both links, since each files its own
      // dial first.
      await deviceA.service.groups.groupWith('device-b', name: 'Phone');
      await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
      deviceB.service.typedAddresses = [deviceA.host.address];
      final gate = Completer<void>();
      deviceA.host.dialGate = gate.future;
      deviceB.host.dialGate = gate.future;
      final op = await sharedOperation();
      await deviceA.service.setOpenOperation(op);
      await deviceB.service.setOpenOperation(op);
      await waitFor('both to dial', () => deviceA.host.dialsWaiting == 1 && deviceB.host.dialsWaiting == 1);
      gate.complete();
      await waitFor(
        'both to be live',
        () =>
            deviceA.service.peers['device-b']?.session?.state == PeerSessionState.live &&
            deviceB.service.peers['device-a']?.session?.state == PeerSessionState.live,
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));

      expect(lan.linksDialled, 2, reason: 'precondition: both sides dialled');
      expect(lan.openLinks, 2, reason: 'one link left, its two ends');
      expect(linkOpenedBy(deviceA.service.peers['device-b']!.session!.link), deviceA.host.address);
      expect(linkOpenedBy(deviceB.service.peers['device-a']!.session!.link), deviceA.host.address);
    });
  });

  group('the address book (peer-network.md §4.5)', () {
    late _Device deviceC;

    void threeDeviceTest(String description, Future<void> Function() body) => peerTest(description, () async {
      deviceC = _Device('device-c', 'Tablet', lan.host());
      try {
        await body();
      } finally {
        await deviceC.dispose();
      }
    });

    Future<void> enableAll() async {
      for (final device in [deviceA, deviceB, deviceC]) {
        await device.service.setEnabled(true);
      }
    }

    threeDeviceTest('two devices that cannot hear each other link through what a third tells them, from either side', () async {
      // A and C hear no broadcast, so neither finds the other; both find B,
      // which answers them. B's book is the only way they meet. A, the
      // lower id, cannot reach C at all: a lead is often reachable one way
      // only, so C must dial although its id is higher.
      deviceA.host.hearsBroadcast = false;
      deviceC.host.hearsBroadcast = false;
      deviceA.host.unreachable.add(deviceC.host.address);
      await enableAll();

      await waitFor('A and C to link', () => deviceA.service.peers['device-c']?.isConnected == true && deviceC.service.peers['device-a']?.isConnected == true);
      expect(linkOpenedBy(deviceA.service.peers['device-c']!.session!.link), deviceC.host.address);
    });

    threeDeviceTest('a fellow member of a shared operation is told every address, a stranger only the LAN ones', () async {
      // A VPN address works from anywhere, so it goes only where its device
      // would be dialled anyway. A LAN address is on the air in every
      // beacon already.
      final op = await sharedOperation();
      deviceA.accountTag = 'owner-account';
      deviceB.accountTag = 'member-account';
      deviceC.accountTag = 'stranger-account';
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
      deviceB.host.vpnAddress = '100.100.0.2';
      await enableAll();

      PeerBookEntry? toldOfB(_Device device) => device.service.listings['device-b']?.where((entry) => entry.deviceId == 'device-b').firstOrNull;
      await waitFor(
        "B's own entry at A and at C",
        () => toldOfB(deviceA)?.addresses.any((address) => address.kind == PeerAddressKind.vpn) == true && toldOfB(deviceC)?.addresses.isNotEmpty == true,
      );
      expect(toldOfB(deviceA)!.accountTag, 'member-account');
      expect(toldOfB(deviceA)!.operations, [op]);
      expect(toldOfB(deviceC)!.addresses, [PeerAddress(deviceB.host.address, peerLinkPort, PeerAddressKind.lan)]);
      expect(toldOfB(deviceC)!.accountTag, isNull);
      expect(toldOfB(deviceC)!.operations, isEmpty);
    });

    threeDeviceTest("a device on this one's account is told every address, a stranger only the LAN ones", () async {
      // The account is a group (§5.2): how one operator's devices find each
      // other across a VPN, which carries no beacon (§6).
      deviceB.accountTag = 'stranger-account';
      deviceA.host.vpnAddress = '100.100.0.1';
      await enableAll();

      PeerBookEntry? toldOfA(_Device device) => device.service.listings['device-a']?.where((entry) => entry.deviceId == 'device-a').firstOrNull;
      await waitFor(
        "A's own entry at B and at C",
        () => toldOfA(deviceC)?.addresses.any((address) => address.kind == PeerAddressKind.vpn) == true && toldOfA(deviceB)?.addresses.isNotEmpty == true,
      );
      expect(toldOfA(deviceC)!.accountTag, 'account-1');
      expect(toldOfA(deviceB)!.addresses, [PeerAddress(deviceA.host.address, peerLinkPort, PeerAddressKind.lan)]);
      expect(toldOfA(deviceB)!.accountTag, isNull);
    });

    threeDeviceTest('a stranger reaching this device from off its network is told nothing of the devices on it', () async {
      // The LAN's device list, names and private addresses, is what a
      // beacon puts on the air to the segment; a host anywhere else that can
      // reach the link port has no claim to it.
      final outsider = _Device('device-x', 'Outsider', lan.host(address: '203.0.113.5'))..accountTag = 'stranger-account';
      await enableAll();
      await outsider.service.setEnabled(true);

      await waitFor('A to be told of C', () => deviceA.service.listings['device-b']?.any((entry) => entry.deviceId == 'device-c') == true);
      await waitFor('the outsider linked', () => outsider.service.peers.values.any((runtime) => runtime.isConnected));
      // Given time to arrive, had it been sent.
      await Future<void>.delayed(const Duration(seconds: 4));
      for (final listing in outsider.service.listings.values) {
        expect(listing, isEmpty);
      }
      await outsider.dispose();
    });

    threeDeviceTest('a stranger told only the LAN addresses is told the rest once it joins', () async {
      // B's book went to A cut to a stranger's, and changes no more once A
      // joins: resent whole when the link establishes, or A never learns
      // the VPN address that finds B away from this LAN.
      strangers();
      deviceB.host.vpnAddress = '100.100.0.2';
      await deviceA.service.setEnabled(true);
      await deviceB.service.setEnabled(true);
      PeerBookEntry? toldOfB() => deviceA.service.listings['device-b']?.where((entry) => entry.deviceId == 'device-b').firstOrNull;
      bool vpn() => toldOfB()?.addresses.any((address) => address.kind == PeerAddressKind.vpn) == true;
      await waitFor("B's own entry at A", () => toldOfB() != null && met());
      await Future<void>.delayed(const Duration(seconds: 2));
      expect(vpn(), isFalse, reason: 'precondition: a stranger is told only the LAN address');

      deviceA.service.requestLink('device-b');
      await waitFor('B to be asked', () => deviceB.service.pendingPairing != null);
      await deviceB.service.acceptPairing('device-a');

      await waitFor('A to be told the VPN address', vpn);
    });

    threeDeviceTest('a lead lasts only while the device that listed it is linked', () async {
      // Hearsay with nobody left to vouch for it would be dialled forever,
      // and listed on the Peers panel as a device nearby.
      deviceA.host.hearsBroadcast = false;
      deviceC.host.hearsBroadcast = false;
      deviceA.host.unreachable.add(deviceC.host.address);
      deviceC.host.unreachable.add(deviceA.host.address);
      await enableAll();

      await waitFor('C to be a lead at A, through B', () => deviceA.service.leads.any((lead) => lead.deviceId == 'device-c' && lead.viaName == 'Phone'));
      await deviceB.service.setEnabled(false);
      await waitFor('the lead to go with B', () => deviceA.service.leads.isEmpty);
    });
  });

  peerTest('a device known only by its beacons is dropped by its leaving one', () async {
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

  peerTest('a paused device says it left, and comes back on resume — a phone detached is not always gone', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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
    expect(events, ['connected', 'left', 'connected']);
  });

  peerTest('switched off while paused, it stays off on resume', () async {
    await deviceA.service.pause();
    // The operator's switch, landing while the app was detached: the resume
    // must not undo it.
    await deviceA.service.setEnabled(false);
    await deviceA.service.resume();
    expect(deviceA.service.running, isFalse);
  });

  peerTest('a peer that has left cannot be started again on the way out', () async {
    await deviceA.service.leave();
    await deviceA.service.setEnabled(true);
    expect(deviceA.service.running, isFalse, reason: 'an operation closing as the window goes would otherwise rebind the sockets the quit just closed');
  });

  peerTest('a disconnection the operator asked for says nothing', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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
    await deviceB.service.removeFromGroup('device-a');
    // Then the master switch, the other half of the same rule. Long enough
    // for the close to have travelled: this assertion is a negative, so a
    // check that runs before the teardown would pass on anything.
    await deviceB.service.setEnabled(false);
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(events, ['connected'], reason: 'neither the revoke nor the switch may report a loss');
  });

  peerTest('the master switch alone stops and restarts sharing, with the operation still open', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('peers to find each other', () => deviceA.service.peers.isNotEmpty);

    await deviceA.service.setEnabled(false);
    expect(deviceA.service.running, isFalse, reason: 'the switch is the whole consent — off means nothing is announced or connected');
    expect(deviceA.service.peers, isEmpty);

    await deviceA.service.setEnabled(true);
    await waitFor('sharing to resume without reopening the operation', () => deviceA.service.peers.isNotEmpty);
  });

  peerTest('the master switch releases every socket, so it can be turned back on', () async {
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
    await deviceA.service.setOpenOperation(op);
    await deviceB.service.setOpenOperation(op);
    await waitFor('peers to find each other', () => deviceA.service.peers.isNotEmpty);

    // B's, still up — so the server count below is A's alone.
    final othersServers = lan.openLinkServers - 1;

    await deviceA.service.setEnabled(false);
    expect(deviceA.service.peers, isEmpty);
    expect(deviceA.service.running, isFalse);

    // RELEASED, not merely dereferenced. Asserted as a count because over an
    // in-memory segment no later bind can fail: "starting again works" is
    // evidence on real sockets and none at all here, so a teardown that
    // leaked both would look identical without this.
    await waitFor('A\'s sockets to be released', () => lan.openSocketsOf(deviceA.host) == 0 && lan.openLinkServers == othersServers);

    await deviceA.service.setEnabled(true);
    await waitFor('discovery to work a second time', () => deviceA.service.peers.isNotEmpty);
    expect(deviceA.service.error, isNull);
  });

  peerTest('closing the operation keeps the pair connected', () async {
    // What setOpenOperation(null) means now: the durable sync idles, the
    // session — and everything ephemeral riding it — survives. The operator
    // backing out to the home screen must not drop their phone's GPS.
    final op = await sharedOperation();
    await deviceA.service.groups.groupWith('device-b', name: 'Phone');
    await deviceB.service.groups.groupWith('device-a', name: 'Laptop');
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
}
