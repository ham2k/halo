// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What peer sync's advertising role asks of the plugin, per platform.
//
// On Android 12+ the peripheral reports `unauthorized` until the
// advertise permission is granted, and only startAdvertising asks for it, so
// reading `unauthorized` as "cannot advertise" means the prompt never comes
// and the device never announces itself, with a problem row the operator can
// do nothing about. On Windows the plugin refuses any local name, failing the
// whole advertise call, so a name passed there leaves the device unannounced.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/peer/ble/peer_ble_io.dart';
import 'package:universal_ble/universal_ble.dart';

class _Central extends UniversalBlePlatform {
  @override
  Future<AvailabilityState> getBluetoothAvailabilityState() async => AvailabilityState.poweredOn;

  @override
  Future<bool> hasPermissions({bool withAndroidFineLocation = false}) async => true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Peripheral extends UniversalBlePeripheralPlatform {
  _Peripheral(this.state);

  final PeripheralReadinessState state;
  final advertised = <({List<String> services, String? localName})>[];

  @override
  Future<PeripheralReadinessState> getAvailabilityState() async => state;

  @override
  Future<void> clearServices() async {}

  @override
  Future<void> addService(Object service, {Duration? timeout}) async {}

  @override
  Future<void> startAdvertising({
    required List<String> services,
    String? localName,
    Duration? timeout,
    ManufacturerData? manufacturerData,
    PeripheralPlatformConfig? platformConfig,
  }) async => advertised.add((services: services, localName: localName));

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  setUp(() => UniversalBle.setInstance(_Central()));

  Future<({bool canPeripheral, String? problem})> readiness(PeripheralReadinessState state) async {
    UniversalBlePeripheral.setInstance(_Peripheral(state));
    final r = await UniversalBlePeerGateway().prepare(requestPermission: true);
    return (canPeripheral: r.canPeripheral, problem: r.problem);
  }

  test('a peripheral not yet allowed to advertise still tries, since trying is what asks', () async {
    expect(await readiness(PeripheralReadinessState.unauthorized), (canPeripheral: true, problem: null));
  });

  test('a peripheral that cannot advertise says so', () async {
    final r = await readiness(PeripheralReadinessState.unsupported);
    expect(r.canPeripheral, isFalse);
    expect(r.problem, contains('cannot announce itself'));
  });

  for (final (platform, name) in [(TargetPlatform.windows, null), (TargetPlatform.android, 'H2K:abcd')]) {
    test('on ${platform.name} the advertisement ${name == null ? 'carries no local name' : 'carries its local name'}', () async {
      final peripheral = _Peripheral(PeripheralReadinessState.ready);
      UniversalBlePeripheral.setInstance(peripheral);
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await UniversalBlePeerGateway().startServer(localName: 'H2K:abcd');
      expect(peripheral.advertised.single.localName, name);
    });
  }
}
