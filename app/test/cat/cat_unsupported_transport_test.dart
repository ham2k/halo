// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio this device has no way to reach. The iPad build running on a Mac
// shares the Mac build's data, so a serial radio set up there arrives in a
// build that has no serial ports. Opening it fails the same way every time:
// the trap is an attempt per retry, each one reported as a connect failure,
// with the operator told only that the connection failed.

import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/error_reporting_fakes.dart';

const _uuid = 'serial-radio';

Future<HaLoServices> _services() async {
  SharedPreferences.setMockInitialValues({
    'stationEquipment': jsonEncode({
      'version': 1,
      'radio1': _uuid,
      'nodes': {
        _uuid: {
          'typeKey': 'ft891-serial',
          'name': 'FT-891',
          'config': {'port': '/dev/cu.usbserial-1410', 'baudRate': 4800},
        },
      },
    }),
  });
  final db = HaLoDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  return HaLoServices(db, SettingsService(await SharedPreferences.getInstance()));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.iOS);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('a serial radio on iOS says why it cannot connect, and reports nothing', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(backend: backend, () async {
      final services = await _services();

      await services.cat.connect(_uuid);

      final state = services.cat.stateFor(_uuid);
      expect(state.status, EquipmentStatus.error);
      expect(
        state.error,
        t.settings.station.serialUnavailableHere,
        reason: 'the operator needs the way out — Bluetooth or the network — not "connection failed"',
      );
      expect(backend.exceptions, isEmpty, reason: 'a platform without serial ports is not a fault to report, once per retry');
    });
  });
}
