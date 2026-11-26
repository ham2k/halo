// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Core settings live in per-group JSON maps (`settings.general`,
// `settings.logging`, `settings.privacy`) that back the declarative
// settings registry. Unset values must fall back to the documented
// defaults (app-polo parity for the new logging/privacy keys).

import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('group storage', () {
    test('setSettingValue round-trips through the group map and notifies', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      var notified = 0;
      settings.addListener(() => notified++);

      await settings.setSettingValue(SettingsService.loggingGroup, 'leftieMode', true);
      expect(settings.leftieMode, isTrue);
      expect(settings.settingValue(SettingsService.loggingGroup, 'leftieMode'), isTrue);
      expect(notified, 1);

      // Writing one key leaves the group's other keys alone.
      await settings.setSettingValue(SettingsService.loggingGroup, 'dxFlags', 'none');
      expect(settings.leftieMode, isTrue);
      expect(settings.dxFlags, DxFlags.none);
    });

    test('typed wrappers write to group storage', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());

      await settings.setThemeMode(ThemeMode.dark);
      await settings.setShowRSTFields(false);

      expect(settings.settingValue(SettingsService.generalGroup, 'themeMode'), 'dark');
      expect(settings.settingValue(SettingsService.loggingGroup, 'showRSTFields'), isFalse);
      expect(settings.themeMode, ThemeMode.dark);
      expect(settings.showRSTFields, isFalse);
    });

    test('unset values fall back to defaults (app-polo parity)', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());

      expect(settings.themeMode, ThemeMode.system);
      expect(settings.showRSTFields, isTrue);
      expect(settings.showQsoNumbers, isTrue);
      expect(settings.leftieMode, isFalse);
      expect(settings.dxFlags, DxFlags.dx);
      expect(settings.showBearing, isFalse);
      expect(settings.loggingFieldOrder, LoggingFieldOrder.oursFirst);
      expect(settings.autoAdvanceFields, isFalse);
      expect(settings.enabledBands, SettingsService.defaultBands);
      expect(settings.enabledModes, SettingsService.defaultModes);
      expect(settings.consentAppData, isFalse);
      expect(settings.consentOpData, isFalse);
    });

    test('Auto-advance Fields starts from the jump-after-RST choice it replaced', () async {
      // An operator who turned the old setting on would otherwise find their
      // reports no longer moving on after an update, with nothing to tell
      // them the setting had been renamed. Once set, the new key is what
      // counts — the old one is never written again.
      SharedPreferences.setMockInitialValues({
        'settings.logging': jsonEncode({'jumpAfterRST': true}),
      });
      final settings = SettingsService(await SharedPreferences.getInstance());
      expect(settings.autoAdvanceFields, isTrue);

      await settings.setSettingValue(SettingsService.loggingGroup, 'autoAdvanceFields', false);
      expect(settings.autoAdvanceFields, isFalse);
    });

    test('Swap Logging Fields starts from the report order it replaced', () async {
      // An operator who had Rcvd first would otherwise find Sent first again
      // after an update. Its own key: a build still reading `switchSentRcvd`
      // as a bool would throw on a string written there.
      SharedPreferences.setMockInitialValues({
        'settings.logging': jsonEncode({'switchSentRcvd': true}),
      });
      final settings = SettingsService(await SharedPreferences.getInstance());
      expect(settings.loggingFieldOrder, LoggingFieldOrder.theirsFirst);

      await settings.setSettingValue(SettingsService.loggingGroup, 'swapLoggingFields', 'byStyle');
      expect(settings.loggingFieldOrder, LoggingFieldOrder.byStyle);
      expect(settings.settingValue(SettingsService.loggingGroup, 'switchSentRcvd'), isTrue, reason: 'the old key is left for older builds');
    });

    test('updateSettingsGroup batches writes and extension groups enumerate', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      var notified = 0;
      settings.addListener(() => notified++);

      // One notify for the whole batch — the extension bridge's setSettings
      // writes many keys at once.
      await settings.updateSettingsGroup('extension_myext', {'foo': 1, 'bar': 'two'});
      expect(notified, 1);
      expect(settings.settingValue('extension_myext', 'foo'), 1);
      expect(settings.settingValue('extension_myext', 'bar'), 'two');

      // Merges over existing values instead of replacing the group.
      await settings.updateSettingsGroup('extension_myext', {'foo': 3});
      expect(settings.settingValue('extension_myext', 'foo'), 3);
      expect(settings.settingValue('extension_myext', 'bar'), 'two');

      // Extension groups enumerate for getSettings' read view; core groups
      // stay out of that map.
      await settings.setSettingValue(SettingsService.loggingGroup, 'leftieMode', true);
      expect(settings.extensionSettingsGroups(), {
        'extension_myext': {'foo': 3, 'bar': 'two'},
      });
    });

    test('corrupt group JSON reads as defaults, never throws', () async {
      SharedPreferences.setMockInitialValues({'settings.logging': 'not json {'});
      final settings = SettingsService(await SharedPreferences.getInstance());
      expect(settings.showRSTFields, isTrue);
      expect(settings.enabledBands, SettingsService.defaultBands);
      // Self-heals on the next write.
      await settings.setShowRSTFields(false);
      expect(settings.showRSTFields, isFalse);
    });
  });

  group('extension overrides', () {
    test('round-trips as a top-level pref, excluded from the extension-facing view', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());

      expect(settings.extensionOverrides, isEmpty);
      await settings.setExtensionOverrides({'pota': true, 'sota': false});
      expect(settings.extensionOverrides, {'pota': true, 'sota': false});

      // NOT part of what getSettings exposes to extensions.
      await settings.updateSettingsGroup('extension_qrz', {'foo': 1});
      expect(settings.extensionSettingsGroups().keys, ['extension_qrz']);
    });
  });
}
