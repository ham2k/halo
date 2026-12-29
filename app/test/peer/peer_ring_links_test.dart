// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which devices a PeerService dials (docs/design/peer-network.md §5): the
// ring of each operation it carries, not every device it hears. Real
// services, beacons and sessions over the in-memory LAN of
// `peer_network_fakes.dart`.

import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';

import '../support/fake_clock.dart';
import '../support/peer_network_fakes.dart';
import '../support/wait_for.dart';

const _owner = 'owner-account';

String _tag(int i) => '$i' * 32;

class _Device {
  _Device(this.index, this.host, {String? sharedAccount, bool signedIn = true}) {
    db = HaLoDatabase(NativeDatabase.memory());
    outbox = PeerOutbox(db);
    operations = OperationsRepository(db, onChange: outbox.notifyChanged);
    final account = signedIn ? sharedAccount ?? (index == 0 ? _owner : 'member-$index') : null;
    if (account != null) db.recordMaker = () => (deviceTag: _tag(index), accountTag: account);
    service = PeerService(
      db: db,
      outbox: outbox,
      operations: operations,
      qsos: qsos,
      localDeviceId: 'device-$index',
      localDeviceName: 'Device $index',
      beaconPort: fakeBeaconPort,
      network: host.network,
      // Short, so a higher id that dialled where the ring says not to
      // would do it within the test.
      dialFallback: const Duration(seconds: 1),
    )..localAccountTag = () => account;
    service.onPeerConnectionChanged = (deviceId, _, {required connected, left = false}) {
      if (!connected) lost.add(deviceId);
    };
  }

  /// Peers this device reported as lost or gone.
  final List<String> lost = [];

  final int index;
  final FakeHost host;
  late final HaLoDatabase db;
  late final PeerOutbox outbox;
  late final OperationsRepository operations;
  late final qsos = QsosRepository(db, onChange: outbox.notifyChanged);
  late final PeerService service;

  Set<String> get linked => {
    for (final MapEntry(key: id, value: runtime) in service.peers.entries)
      if (runtime.isConnected) id,
  };

  Future<void> dispose() async {
    await service.setEnabled(false);
    service.dispose();
    outbox.dispose();
    await db.close();
  }
}

void main() {
  late FakeLan lan;
  late List<_Device> devices;

  /// A test on fake timers (time.md §7), which spares it the seconds a ring
  /// takes to settle. The body makes [devices], and they are disposed of on
  /// the same timers.
  void ringTest(String description, Future<void> Function() body) => test(
    description,
    () => runOnFakeTimers(() async {
      devices = [];
      try {
        await body();
      } finally {
        for (final device in devices) {
          await device.dispose();
        }
      }
    }),
  );

  /// Puts a contact LoFi never had on [device], logged there.
  Future<void> lacking(_Device device, String operationUuid) => device.qsos.mergeFromPeer([
    {
      'uuid': 'lacking',
      'operation': operationUuid,
      'their': {'call': 'K1ABC'},
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': 1000,
      'updatedAtMillis': 1000,
      'createdBy': _tag(device.index),
    },
  ]);

  /// [count] devices on one LAN, every one hearing every other: device 0
  /// owns a shared operation, and the rest are its active members. Device
  /// 0 has the lowest id, so no device dials it before its link says whose
  /// it is.
  ///
  /// [offLink]: a device no other can open a link to, nor it to them,
  /// though all hear its beacons.
  ///
  /// [cannotDial]: the first cannot open a link to the second.
  ///
  /// [reachesOnly]: the first and any device but the second cannot open a
  /// link to each other.
  ///
  /// [oneAccount]: members signed in to one account together.
  ///
  /// [out]: a member removed from the operation, whose device no other can
  /// dial, holding one contact LoFi never had: `lacking`. [left]: a member
  /// that left, which only its own device knows, linked to none still in:
  /// its address book would name them to the one out, which dials whatever a
  /// book names, and hide whether the hand-off itself moves on.
  Future<void> startRoom(
    int count, {
    int? offLink,
    (int, int)? cannotDial,
    (int, int)? reachesOnly,
    Set<int> managers = const {},
    bool paired = false,
    Set<int> oneAccount = const {},
    int? out,
    int? left,
  }) async {
    lan = FakeLan();
    devices = [for (var i = 0; i < count; i++) _Device(i, lan.host(), sharedAccount: oneAccount.contains(i) ? 'member-shared' : null)];
    if (offLink != null) {
      for (final device in devices) {
        if (device.index != offLink) device.host.unreachable.add(devices[offLink].host.address);
      }
      devices[offLink].host.dialFailure = const SocketException('blocked');
    }
    if (cannotDial case (final from, final to)?) devices[from].host.unreachable.add(devices[to].host.address);
    if (reachesOnly case (final far, final near)?) {
      for (final device in devices) {
        if (device.index == far || device.index == near) continue;
        device.host.unreachable.add(devices[far].host.address);
        devices[far].host.unreachable.add(device.host.address);
      }
    }
    for (final device in devices) {
      if (out != null && device.index != out) device.host.unreachable.add(devices[out].host.address);
      if (left == null || device.index == left || device.index == out) continue;
      device.host.unreachable.add(devices[left].host.address);
      devices[left].host.unreachable.add(device.host.address);
    }
    final op = await devices[0].operations.create(stationCall: 'W1AW', userTitle: 'Field Day');
    for (final device in devices) {
      if (device.index > 0) {
        await device.operations.mergeFromPeer([
          {'uuid': op.uuid, 'stationCall': 'W1AW', 'updatedAtMillis': op.updatedAtMillis},
        ]);
      }
      final repository = SharedOperationsRepository(device.db);
      await repository.put(
        SharedOperationsCompanion.insert(
          uuid: op.uuid,
          role: device.index == 0 ? 'owner' : 'member',
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: const Value(_owner),
          level: Value(device.index == 0 ? null : 'log'),
          status: Value(device.index == 0 ? null : (device.index == left ? 'left' : 'active')),
          removed: Value(device.index == out),
        ),
      );
      for (var i = 1; i < count; i++) {
        await repository.putMember(op.uuid, {
          'deviceTag': _tag(i),
          'status': 'active',
          'level': managers.contains(i) ? 'manage' : 'log',
          'removed': i == out,
        }, synced: true);
      }
      if (device.index == out) {
        await lacking(device, op.uuid);
      }
    }
    for (final device in devices) {
      if (!paired) continue;
      for (final other in devices) {
        if (other != device) await device.service.groups.groupWith('device-${other.index}', name: 'Device ${other.index}');
      }
      await device.service.refreshLinkedDevices();
    }
    for (final device in devices) {
      // The one out has it closed: what it hands over must not need the
      // operator to have the operation on screen.
      if (device.index != out) await device.service.setOpenOperation(op.uuid);
      if (device.index == out) await device.service.setEnabled(true);
    }
  }

  Set<String> ids(Iterable<int> indexes) => {for (final i in indexes) 'device-$i'};

  ringTest('seven members link to their two neighbours each way, not to all six others', () async {
    // A full mesh is 21 links for seven devices, and every change crosses
    // each of them; the ring is 14, and grows as N.
    await startRoom(7);
    final expected = {
      for (var i = 0; i < 7; i++) i: ids([(i + 5) % 7, (i + 6) % 7, (i + 1) % 7, (i + 2) % 7]),
    };
    await waitFor('the ring settled', () => devices.every((d) => setEquals(d.linked, expected[d.index])));
    // Long enough for a fallback dial, and for a book to reach every device
    // and a ring refresh to act on it.
    await Future<void>.delayed(const Duration(seconds: 4));
    for (final device in devices) {
      expect(device.linked, expected[device.index], reason: 'device ${device.index}');
    }
    expect(lan.openLinks, 2 * 14, reason: 'each link has two ends');
    // The links the ring closed were to devices still in the room: none is
    // reported lost, and the Peers panel shows them linked indirectly.
    expect([for (final device in devices) ...device.lost], isEmpty);
    var indirect = 0;
    for (final device in devices) {
      for (final MapEntry(key: id, value: runtime) in device.service.peers.entries) {
        if (!runtime.indirect) continue;
        indirect++;
        expect(device.linked, isNot(contains(id)), reason: 'device ${device.index} shows $id indirect while linked');
      }
    }
    expect(indirect, greaterThan(0), reason: 'a room that came up a device at a time had links to close');
  });

  ringTest("the owner's device keeps a direct link to a manager's, which the ring alone would not give it", () async {
    // The join code and the rows that are not active go only to the owner's
    // and managers' devices (shared-operations.md §6.6): relayed through the
    // ring they would never arrive.
    await startRoom(7, managers: {3});
    final expected = {
      0: ids([1, 2, 3, 5, 6]),
      3: ids([0, 1, 2, 4, 5]),
    };
    await waitFor('the owner and the manager settled', () => expected.entries.every((e) => setEquals(devices[e.key].linked, e.value)));
    // Settled, not passing through on the way to closing it.
    await Future<void>.delayed(const Duration(seconds: 4));
    for (final MapEntry(key: i, value: links) in expected.entries) {
      expect(devices[i].linked, links, reason: 'device $i');
    }
  });

  ringTest('the devices of a group link to two neighbours each way, and all hear all; one needing another keeps a link to it', () async {
    // 0 and 3 are seated three apart. Their link is needed by 3 alone, and
    // opened by 0, the end that would close it for the ring and so the one
    // that has to be told. 3 cannot dial it back, or it would hide a close.
    await startRoom(7, paired: true, cannotDial: (3, 0));
    devices[3].service.directDevices = () => const {'device-0'};
    final heard = [for (final _ in devices) <String>[]];
    for (final device in devices) {
      device.service.onEphemeral = (from, message) {
        if (message.qsoDraftOrNull?.position case final position?) heard[device.index].add('$from $position');
      };
    }
    final expected = {
      for (var i = 0; i < 7; i++) i: ids([(i + 5) % 7, (i + 6) % 7, (i + 1) % 7, (i + 2) % 7, if (i == 0) 3, if (i == 3) 0]),
    };
    bool settled() => devices.every((d) => setEquals(d.linked, expected[d.index]));
    await waitFor('the ring settled', settled);
    // Long enough for a ring close to come due, were one going to.
    await Future<void>.delayed(const Duration(seconds: 4));
    for (final device in devices) {
      expect(device.linked, expected[device.index], reason: 'device ${device.index}');
      expect(
        devices.where((d) => d != device).every((d) => device.service.isPresent(d.service.localDeviceId)),
        isTrue,
        reason: 'device ${device.index} hears all',
      );
    }
    expect([for (final device in devices) ...device.lost], isEmpty, reason: 'a link the ring closed is no loss');

    devices[1].service.publish(PeerMessage.qsoDraft(qso: const {}, operationUuid: 'op', fields: const [], position: '1', operatorCall: ''));
    await waitFor('the draft all round', () => heard.indexed.every((e) => e.$1 == 1 || e.$2.isNotEmpty));
    // Every copy that came by a second path is dropped, not told again.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    for (final (i, drafts) in heard.indexed) {
      expect(drafts, i == 1 ? isEmpty : ['device-1 1'], reason: 'device $i');
    }

    await devices[5].service.setEnabled(false);
    await waitFor('every other told', () => devices.every((d) => d.index == 5 || d.lost.isNotEmpty));
    for (final device in devices) {
      if (device.index != 5) expect(device.lost, ['device-5'], reason: 'device ${device.index}');
    }
  });

  ringTest('a device that can reach only one other keeps its link, though the other does not need it', () async {
    // Device 6 is seated apart from device 3, which would close the link for
    // its own ring each time it came due, and cut 6 off until it was back.
    // 6 cannot dial 3, or the link it opened would hide the close: only the
    // end that opened one closes it.
    await startRoom(7, paired: true, reachesOnly: (6, 3), cannotDial: (6, 3));
    // The two are first in the room, when 3 has nobody better to link to.
    final others = [
      for (final device in devices)
        if (device.index != 3 && device.index != 6) device,
    ];
    for (final device in others) {
      await device.service.setEnabled(false);
    }
    await waitFor('the one link', () => devices[6].service.hasSession('device-3'), timeout: const Duration(seconds: 20));
    final session = devices[6].service.peers['device-3']!.session;
    for (final device in others) {
      await device.service.setEnabled(true);
    }
    await waitFor('3 to have its own neighbours', () => devices[3].linked.containsAll(ids([1, 2, 4, 5])), timeout: const Duration(seconds: 20));
    // Several times over what it takes for a close to come due.
    await Future<void>.delayed(const Duration(seconds: 10));
    expect(session!.state, isNot(PeerSessionState.closed));
  });

  for (final account in ['shared', null]) {
    ringTest('an unshared operation open on one device reaches all the others ${account == null ? 'of a group with no account' : 'of its account'}', () async {
      // Idle, they pass it to nobody: one seated apart from the device that
      // has it open in the group's ring would never see a contact.
      lan = FakeLan();
      devices = [for (var i = 0; i < 8; i++) _Device(i, lan.host(), sharedAccount: account, signedIn: account != null)];
      for (final device in devices) {
        if (account != null) continue;
        for (final other in devices) {
          if (other != device) await device.service.groups.groupWith('device-${other.index}', name: 'Device ${other.index}');
        }
        await device.service.refreshLinkedDevices();
      }
      final op = await devices[0].operations.create(stationCall: 'W1AW', userTitle: 'Home');
      for (final device in devices.skip(1)) {
        // With no account, devices carry only what both already hold.
        if (account != null) continue;
        await device.operations.mergeFromPeer([
          {'uuid': op.uuid, 'stationCall': 'W1AW', 'updatedAtMillis': op.updatedAtMillis},
        ]);
      }
      for (final device in devices) {
        await device.service.setEnabled(true);
      }
      await devices[0].service.setOpenOperation(op.uuid);
      // Past the ring closing the links a room coming up starts with.
      await Future<void>.delayed(const Duration(seconds: 6));
      await devices[0].qsos.add(op.uuid, {
        'their': {'call': 'K1ABC'},
      });
      await devices[0].service.pushLocal();
      await waitFor('the contact on every device', () async {
        for (final device in devices) {
          if ((await device.qsos.watchForOperation(op.uuid).first).isEmpty) return false;
        }
        return true;
      }, timeout: const Duration(seconds: 15));
    });
  }

  ringTest("two members on one account stay linked to each other, though the ring puts them apart", () async {
    // They are a group of two (peer-network.md §5.2), with a ring of its
    // own: their radios and serial claims are nobody else's to relay.
    await startRoom(7, oneAccount: {1, 4});
    final expected = {
      1: ids([6, 0, 2, 3, 4]),
      4: ids([2, 3, 5, 6, 1]),
    };
    await waitFor('the two settled', () => expected.entries.every((e) => setEquals(devices[e.key].linked, e.value)));
    await Future<void>.delayed(const Duration(seconds: 4));
    for (final MapEntry(key: i, value: links) in expected.entries) {
      expect(devices[i].linked, links, reason: 'device $i');
    }
  });

  ringTest('two members on one account that met no hello yet find each other through the book', () async {
    // Each knows the other is on its account only from the book: seated
    // apart and not yet wanted, neither would dial, and no hello would come
    // to say so.
    await startRoom(7, oneAccount: {1, 4});
    // Established, not only linked: a hello still crossing would bring the
    // other back after accountChanged forgot it.
    await waitFor(
      'the two to know each other',
      () => devices[1].service.accountDeviceIds.contains('device-4') && devices[4].service.accountDeviceIds.contains('device-1'),
    );
    await devices[1].service.accountChanged();
    await devices[4].service.accountChanged();
    expect(devices[1].service.accountDeviceIds, isEmpty, reason: 'precondition: neither remembers the other');
    await devices[1].service.peers['device-4']!.session!.link.close();
    await waitFor('the link to drop', () => !devices[1].linked.contains('device-4'));
    await waitFor('the two linked again', () => devices[1].linked.contains('device-4'), timeout: const Duration(seconds: 20));
  });

  ringTest('a neighbour that cannot be reached is skipped for the next device in the ring', () async {
    // Without the skip, a device whose neighbour's address is blocked has
    // one link on that side, and one more failure splits the room.
    await startRoom(7, offLink: 4);
    await waitFor('device 3 to reach past device 4', () => devices[3].linked.contains('device-6'), timeout: const Duration(seconds: 40));
    expect(devices[3].linked, ids([1, 2, 5, 6]));
  });

  Future<bool> tookIt(_Device device) async => (await device.qsos.byUuids(['lacking'])).isNotEmpty;

  ringTest("a removed member's device hands a contact LoFi lacks to the operation's devices, dialling them itself", () async {
    // The highest id of the room, no other able to dial it: left to wait for
    // a dial, as the higher id of a pair does, its contact would never leave
    // it.
    await startRoom(4, out: 3);
    await waitFor('a device to take the contact', () async {
      for (final device in devices.take(3)) {
        if (await tookIt(device)) return true;
      }
      return false;
    }, timeout: const Duration(seconds: 30));
    expect(devices[3].linked, hasLength(1), reason: 'it dials one, not the room');
    // Long enough for the next device to be passed on to, and dialled.
    await Future<void>.delayed(const Duration(seconds: 9));
    expect(devices[3].linked, hasLength(1), reason: 'and no other once one took it');
  });

  ringTest('a device that takes nothing is passed over for the next', () async {
    // Device 1 left too, and the one out has not heard: it links, asks for
    // nothing, and would hold the hand-off for good.
    await startRoom(4, out: 3, left: 1);
    // Well inside the 30 seconds after which a device in the address book is
    // dialled as any never met, which would bring the contact over too.
    await waitFor('the next device to take it', () => tookIt(devices[2]), timeout: const Duration(seconds: 18));
    expect(await tookIt(devices[1]), isFalse);
  });

  ringTest('a device that takes nothing and keeps dropping the link is passed over too', () async {
    // Each link would start the wait afresh, and no other device would ever
    // be tried.
    await startRoom(4, out: 3, left: 1);
    final cut = Timer.periodic(const Duration(milliseconds: 300), (_) {
      final session = devices[3].service.peers['device-1']?.session;
      if (session?.peer != null) unawaited(session!.close());
    });
    await waitFor('the next device to take it', () => tookIt(devices[2]), timeout: const Duration(seconds: 22));
    cut.cancel();
  });

  ringTest("after an end, the owner's device is dialled again once its link dropped, with no beacon naming its account", () async {
    await startRoom(2);
    await waitFor('the two linked', () => devices[1].linked.contains('device-0') && devices[0].linked.contains('device-1'));
    final op = (await SharedOperationsRepository(devices[1].db).all()).single.uuid;
    // The owner's device cannot dial the member's, whose id is higher.
    devices[0].host.unreachable.add(devices[1].host.address);
    for (final device in devices) {
      await device.service.setOpenOperation(null);
      await SharedOperationsRepository(device.db).patch(op, const SharedOperationsCompanion(state: Value('ended')));
    }
    await devices[1].service.peers['device-0']!.session!.link.close();
    await waitFor('the link to drop', () => devices[1].linked.isEmpty && devices[0].linked.isEmpty);
    await lacking(devices[1], op);
    await waitFor("the owner's device to take it", () => tookIt(devices[0]), timeout: const Duration(seconds: 18));
  });

  ringTest("after an end, what another member's device took still goes to the owner's", () async {
    // Device 1 has not heard of the end, and takes the contact: it may be as
    // long as this device in reaching LoFi. The owner's device cannot dial
    // the one that is out, so any link to it is the hand-off's.
    await startRoom(3);
    await waitFor('all linked', () => devices.every((d) => d.linked.length == 2));
    final op = (await SharedOperationsRepository(devices[2].db).all()).single.uuid;
    devices[0].host.unreachable.add(devices[2].host.address);
    await devices[2].service.setOpenOperation(null);
    for (final i in [0, 2]) {
      await SharedOperationsRepository(devices[i].db).patch(op, const SharedOperationsCompanion(state: Value('ended')));
    }
    await devices[2].service.peers['device-0']!.session!.link.close();
    await waitFor("the owner's link to drop", () => !devices[2].linked.contains('device-0'));
    await lacking(devices[2], op);
    await devices[2].service.pushLocal();
    await waitFor("the member's device to take it", () => tookIt(devices[1]));
    await waitFor("the owner's device to be linked again", () => devices[2].linked.contains('device-0'), timeout: const Duration(seconds: 18));
  });
}
