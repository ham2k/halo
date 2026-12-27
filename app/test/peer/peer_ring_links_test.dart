// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which devices a PeerService dials (docs/design/peer-network.md §5): the
// ring of each operation it carries, not every device it hears. Real
// services, beacons and sessions over the in-memory LAN of
// `peer_network_fakes.dart`.

import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';

import '../support/peer_network_fakes.dart';
import '../support/wait_for.dart';

const _owner = 'owner-account';

String _tag(int i) => '$i' * 32;

class _Device {
  _Device(this.index, this.host, {String? sharedAccount}) {
    db = HaLoDatabase(NativeDatabase.memory());
    outbox = PeerOutbox(db);
    operations = OperationsRepository(db, onChange: outbox.notifyChanged);
    final account = sharedAccount ?? (index == 0 ? _owner : 'member-$index');
    db.recordMaker = () => (deviceTag: _tag(index), accountTag: account);
    service = PeerService(
      db: db,
      outbox: outbox,
      operations: operations,
      qsos: QsosRepository(db, onChange: outbox.notifyChanged),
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

  tearDown(() async {
    for (final device in devices) {
      await device.dispose();
    }
  });

  /// [count] devices on one LAN, every one hearing every other: device 0
  /// owns a shared operation, and the rest are its active members. Device
  /// 0 has the lowest id, so no device dials it before its link says whose
  /// it is.
  ///
  /// [offLink]: a device no other can open a link to, nor it to them,
  /// though all hear its beacons.
  ///
  /// [oneAccount]: members signed in to one account together.
  Future<void> startRoom(int count, {int? offLink, Set<int> managers = const {}, bool paired = false, Set<int> oneAccount = const {}}) async {
    lan = FakeLan();
    devices = [for (var i = 0; i < count; i++) _Device(i, lan.host(), sharedAccount: oneAccount.contains(i) ? 'member-shared' : null)];
    if (offLink != null) {
      for (final device in devices) {
        if (device.index != offLink) device.host.unreachable.add(devices[offLink].host.address);
      }
      devices[offLink].host.dialFailure = const SocketException('blocked');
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
          status: Value(device.index == 0 ? null : 'active'),
        ),
      );
      for (var i = 1; i < count; i++) {
        await repository.putMember(op.uuid, {'deviceTag': _tag(i), 'status': 'active', 'level': managers.contains(i) ? 'manage' : 'log'}, synced: true);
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
      await device.service.setOpenOperation(op.uuid);
    }
  }

  Set<String> ids(Iterable<int> indexes) => {for (final i in indexes) 'device-$i'};

  test('seven members link to their two neighbours each way, not to all six others', () async {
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

  test("the owner's device keeps a direct link to a manager's, which the ring alone would not give it", () async {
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

  test('members paired with each other stay linked to every other, whatever the ring', () async {
    // Serial-number claims, drafts and remote radios travel only over a
    // direct link until they are relayed: two contest positions the ring
    // kept apart could hand out the same serial.
    await startRoom(7, paired: true);
    await waitFor('every pair linked', () => devices.every((d) => d.linked.length == 6));
    // Long enough for a ring close to come due, were one going to.
    await Future<void>.delayed(const Duration(seconds: 4));
    for (final device in devices) {
      expect(device.linked, hasLength(6), reason: 'device ${device.index}');
    }
    expect([for (final device in devices) ...device.lost], isEmpty);
  });

  test("two members on one account stay linked to each other, though the ring puts them apart", () async {
    // They are in one group (peer-network.md §5.2), so their radios and
    // serial claims cross with no pairing, and only over a direct link
    // until they are relayed.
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

  test('two members on one account that met no hello yet find each other through the book', () async {
    // Each knows the other is on its account only from the book: seated
    // apart and not yet wanted, neither would dial, and no hello would come
    // to say so.
    await startRoom(7, oneAccount: {1, 4});
    await waitFor('the two linked', () => devices[1].linked.contains('device-4'));
    await devices[1].service.accountChanged();
    await devices[4].service.accountChanged();
    expect(devices[1].service.accountDeviceIds, isEmpty, reason: 'precondition: neither remembers the other');
    await devices[1].service.peers['device-4']!.session!.link.close();
    await waitFor('the link to drop', () => !devices[1].linked.contains('device-4'));
    await waitFor('the two linked again', () => devices[1].linked.contains('device-4'), timeout: const Duration(seconds: 20));
  });

  test('a neighbour that cannot be reached is skipped for the next device in the ring', () async {
    // Without the skip, a device whose neighbour's address is blocked has
    // one link on that side, and one more failure splits the room.
    await startRoom(7, offLink: 4);
    await waitFor('device 3 to reach past device 4', () => devices[3].linked.contains('device-6'), timeout: const Duration(seconds: 40));
    expect(devices[3].linked, ids([1, 2, 5, 6]));
  }, timeout: const Timeout(Duration(minutes: 1)));
}
