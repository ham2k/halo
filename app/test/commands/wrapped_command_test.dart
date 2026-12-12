// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// WRAPPED: the real wrapped-commands extension reaching the app's action,
// and the year it opens.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/wrapped/wrapped_view.dart' show wrappedYearFor;

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SettingsService settings;
  late ExtensionService extensions;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = SettingsService(await SharedPreferences.getInstance());
    extensions = ExtensionService()..settings = settings;
    await startWithShippedExtensions(extensions);
  });

  test('WRAPPED reaches the app as its action, for any operator', () async {
    // wrapped is an app-only action: if the extension carrying it were not
    // one of the app's own, the gate would refuse it as an error, and the
    // command would open nothing.
    expect(settings.developerMode, isFalse);
    final result = await extensions.interpretCommand('wrapped');
    expect(result?['error'], isNull);
    expect(result?['commands'], [
      {'wrapped': <String, dynamic>{}},
    ]);
  });

  test('WRAPPED with a year opens that year', () async {
    final result = await extensions.interpretCommand('WRAPPED2025');
    expect(result?['commands'], [
      {
        'wrapped': {'year': 2025},
      },
    ]);
  });

  test('WRAPPEDDEMO makes up contacts only for a developer', () async {
    // Made-up contacts are for designing slides; an operator who typed it
    // must never see a year that is not theirs.
    final ordinary = await extensions.interpretCommand('WRAPPEDDEMO');
    expect('${ordinary?['commands']}', isNot(contains('demo')));

    // The runtime reads developer mode as it boots.
    await settings.setDeveloperMode(true);
    final forDeveloper = ExtensionService()..settings = settings;
    await startWithShippedExtensions(forDeveloper);
    final developer = await forDeveloper.interpretCommand('WRAPPEDDEMO');
    expect(developer?['commands'], [
      {
        'wrapped': {'demo': true},
      },
    ]);
  });

  test("a year nobody could have logged opens the season's", () {
    final season = currentWrappedYear(nowUtc());
    expect(wrappedYearFor(null), season);
    expect(wrappedYearFor(99), season, reason: 'WRAPPED0099');
    expect(wrappedYearFor(nowUtc().year + 1), season, reason: 'a year still to come');
    expect(wrappedYearFor(2024), 2024);
  });
}
