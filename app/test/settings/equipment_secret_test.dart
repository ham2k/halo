// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A keychain answering every call with [error].
class _Keychain implements FlutterSecureStorage {
  _Keychain(this.error);
  final PlatformException error;
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.error(error);
}

void main() {
  Future<SettingsService> settingsOn(PlatformException error) async {
    SharedPreferences.setMockInitialValues({});
    return SettingsService(await SharedPreferences.getInstance(), secureStorage: _Keychain(error));
  }

  const missing = -25300;

  // Taken for a failure, every save of equipment whose secret field is empty reports an error, and
  // a caller told the clear did not land keeps the secret in the stored config.
  test('clearing a secret the keychain says is not there is cleared', () async {
    final settings = await settingsOn(PlatformException(code: 'Unexpected security result code', details: missing));
    expect(await settings.setEquipmentSecret('radio-1', 'password', ''), isTrue);
    expect(await settings.setEquipmentSecret('radio-1', 'password', null), isTrue);
  });

  test('a secret that could not be written still says so, whatever the code', () async {
    final settings = await settingsOn(PlatformException(code: 'Unexpected security result code', details: missing));
    expect(await settings.setEquipmentSecret('radio-1', 'password', 'hunter2'), isFalse);
  });

  test('a clear the keychain refused for another reason still says so', () async {
    final settings = await settingsOn(PlatformException(code: 'Locked', details: -25308));
    expect(await settings.setEquipmentSecret('radio-1', 'password', ''), isFalse);
  });

  // A missing entitlement is a signing defect, not a missing item: read as "already clear", the
  // secret stays in the keychain while the stored config says it is gone.
  test('a clear refused for a missing entitlement still says so', () async {
    final settings = await settingsOn(PlatformException(code: 'Unexpected security result code', details: -34018));
    expect(await settings.setEquipmentSecret('radio-1', 'password', ''), isFalse);
  });
}
