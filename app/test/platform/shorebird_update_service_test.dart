// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Windows and Linux ship from `flutter build`, so their updater never finds
// the Shorebird engine — and the package prints a multi-line notice each time
// that happens, on every boot. Muting it must not cost the check itself: the
// updater still has to find out for itself, with no platform list in the way,
// so a platform that starts shipping from `shorebird release` gets code pushes.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/shorebird_update_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('a build without the Shorebird engine reports the updater unavailable, without printing', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());

    // The test process has no engine, as a Windows or Linux build doesn't.
    final printed = <String>[];
    final service = runZoned(() => ShorebirdUpdateService(settings), zoneSpecification: ZoneSpecification(print: (_, _, _, line) => printed.add(line)));

    expect(service.isAvailable, isFalse);
    expect(printed, isEmpty, reason: 'the package\'s "Updater is unavailable" notice would print on every Windows and Linux boot');
  });
}
