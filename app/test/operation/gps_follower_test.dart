// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Following GPS while an operation is open (docs/design/locations.md,
// "Following GPS"). The traps: a move that carries earlier contacts along
// with it, an operation opened somewhere new that waits a whole interval to
// catch up, and following that silently does nothing without permission.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/views/operation/gps_follower.dart';

import '../support/halo_test_support.dart';

/// A fix whose permission the test decides.
class _Gps extends FakeGpsLocation {
  bool permitted = true;

  @override
  Future<bool> startIfPermitted() async => permitted;
}

const _home = GridLocation(41.71234, -72.72781);
const _away = GridLocation(42.35, -71.06);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late _Gps gps;
  late GpsFollower follower;

  setUp(() async {
    gps = _Gps();
    final harness = await makeHaLoServices(location: gps);
    services = harness.services;
    follower = GpsFollower(services: services);
  });

  tearDown(() => follower.dispose());

  /// An operation at [_home], followed by this device.
  Future<Operation> following() async {
    final created = await services.operations.create(stationCall: 'N0DEV');
    await services.operations.saveData(Operation(uuid: created.uuid, data: {...created.data, ...gpsLocationData(_home)}));
    await services.operations.updateLocalData(created.uuid, {followGpsKey: true});
    return (await services.operations.get(created.uuid))!;
  }

  Future<void> until(Future<bool> Function() done) async {
    for (var i = 0; i < 200; i++) {
      if (await done()) return;
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    fail('never happened');
  }

  Future<String?> storedGrid(String uuid) async => asQsonString((await services.operations.get(uuid))?.data['grid']);

  test('opening an operation somewhere new moves it, once the first fix arrives', () async {
    final operation = await following();
    follower.update(operation);
    gps.setFix(_away);

    await until(() async => await storedGrid(operation.uuid) == gpsLocationData(_away)['grid']);
  });

  test('a move first pins the earlier contacts to where they were made', () async {
    final operation = await following();
    await services.qsos.add(operation.uuid, {
      'startAtMillis': 1000,
      'band': '20m',
      'mode': 'SSB',
      'their': {'call': 'K1ABC'},
    });
    gps.fix = _away;
    follower.update(operation);

    await until(() async => await storedGrid(operation.uuid) == gpsLocationData(_away)['grid']);
    final contact = (await services.qsos.forOperation(operation.uuid)).single;
    expect(contact.ourLocation, isNotNull, reason: 'without a place of its own it would move with the operation');
    expect(contact.ourLocation!.latitude, closeTo(_home.latitude, 1e-6));
  });

  test('without location permission, says so instead of following nothing', () async {
    gps.permitted = false;
    final operation = await following();
    gps.fix = _away;
    follower.update(operation);

    await until(() async => services.statusBar.activeNotices.any((n) => n.key == GpsFollower.noPermissionNoticeKey));
    expect(await storedGrid(operation.uuid), gpsLocationData(_home)['grid']);
  });

  test('stamps new contacts only while following', () async {
    gps.fix = _away;
    final draft = {'band': '20m'};
    expect(follower.stamp(draft), same(draft));

    follower.update(await following());
    expect(asQsonMap(follower.stamp(draft)['our'])?['lat'], gpsLocationData(_away)['lat']);
  });
}
