// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The experiments state contract on SettingsService: enabling stamps
// firstEnabledAtMillis exactly once (an experiment's "first tried" date must
// survive later toggles), disabling stamps lastDisabledAtMillis every time,
// and state for experiments no longer in the catalog is kept — the catalog
// defines what CAN toggle, the state remembers what DID.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = SettingsService(await SharedPreferences.getInstance());
  });

  test('enable/disable round-trip with date stamps', () async {
    expect(settings.experimentEnabled('layouts'), isFalse);

    await settings.setExperimentEnabled('layouts', true);
    expect(settings.experimentEnabled('layouts'), isTrue);
    final state = (settings.experimentStates['layouts'] as Map).cast<String, dynamic>();
    final firstEnabled = state['firstEnabledAtMillis'] as int;
    expect(state['lastDisabledAtMillis'], isNull);

    await settings.setExperimentEnabled('layouts', false);
    expect(settings.experimentEnabled('layouts'), isFalse);
    final disabled = (settings.experimentStates['layouts'] as Map).cast<String, dynamic>();
    expect(disabled['firstEnabledAtMillis'], firstEnabled, reason: 'first-enabled stamp never moves');
    expect(disabled['lastDisabledAtMillis'], isA<int>());

    // Re-enabling keeps the ORIGINAL first-enabled stamp.
    await settings.setExperimentEnabled('layouts', true);
    final reenabled = (settings.experimentStates['layouts'] as Map).cast<String, dynamic>();
    expect(reenabled['firstEnabledAtMillis'], firstEnabled);
  });

  test('a private experiment counts as ever-enabled after its first enable, even once off again', () async {
    // The list admits a private experiment on this, so disabling it must
    // not drop it back off the list — the operator would lose the switch.
    expect(settings.experimentEverEnabled('remote'), isFalse);
    await settings.setExperimentEnabled('remote', true);
    await settings.setExperimentEnabled('remote', false);
    expect(settings.experimentEnabled('remote'), isFalse);
    expect(settings.experimentEverEnabled('remote'), isTrue);
  });

  test('state persists for experiments no longer in the catalog', () async {
    await settings.setExperimentEnabled('retired', true);
    await settings.setExperimentEnabled('layouts', true);
    // Nothing prunes 'retired' just because the catalog stopped listing it —
    // the count is what filters to the current catalog instead.
    expect(settings.experimentEnabled('retired'), isTrue);
    expect(settings.enabledExperimentCount(['layouts']), 1);
    expect(settings.enabledExperimentCount(['layouts', 'retired']), 2);
  });

  group('an experiment on by default', () {
    late SettingsService withDefault;

    setUp(() async {
      withDefault = SettingsService(await SharedPreferences.getInstance(), experimentsOnByDefault: {'nativemap'});
    });

    test('is on for an operator who never touched it, everywhere that asks', () {
      // The EXP command flips what experimentEnabled says, and the Developer
      // menu counts and extensions read the other two: reading the stored
      // state alone would show the switch off while the feature runs.
      expect(withDefault.experimentEnabled('nativemap'), isTrue);
      expect(withDefault.enabledExperimentCount(['nativemap']), 1);
      expect(withDefault.enabledExperiments, ['nativemap']);
    });

    test('stays off once the operator turns it off, and comes back when they turn it on', () async {
      // The way back from a default that misbehaves: the stored off must
      // outrank the default for good, not just until the next launch.
      await withDefault.setExperimentEnabled('nativemap', false);
      expect(withDefault.experimentEnabled('nativemap'), isFalse);
      expect(withDefault.enabledExperimentCount(['nativemap']), 0);
      expect(withDefault.enabledExperiments, isEmpty);
      final relaunched = SettingsService(await SharedPreferences.getInstance(), experimentsOnByDefault: {'nativemap'});
      expect(relaunched.experimentEnabled('nativemap'), isFalse);

      await withDefault.setExperimentEnabled('nativemap', true);
      expect(withDefault.experimentEnabled('nativemap'), isTrue);
    });
  });
}
