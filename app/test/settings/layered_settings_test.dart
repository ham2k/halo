// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The layered settings store behind EXP SETTINGS (docs/design/settings.md):
// the settings groups read through the cascade, migrated from the flat maps
// without touching them, so turning the experiment off is a way back.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/settings/layered_settings_store.dart';
import 'package:ham2k_logger/services/settings/setting_levels.dart';
import 'package:ham2k_logger/services/settings/settings_groups.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _flat = {
  'settings.general': '{"themeMode":"dark","distanceUnits":"km","homeNavExpanded":true}',
  'settings.logging': '{"leftieMode":true}',
  'settings.privacy': '{"consentAppData":true}',
  'settings.radio': '{"volume":0.5}',
};

Future<SharedPreferences> _prefs([Map<String, Object> values = _flat]) async {
  SharedPreferences.setMockInitialValues({...values});
  return SharedPreferences.getInstance();
}

Map<String, dynamic> _scope(SharedPreferences prefs, String scope) {
  final raw = prefs.getString('levels.$scope');
  return raw == null ? {} : (jsonDecode(raw) as Map).cast<String, dynamic>();
}

String _deviceScope(SharedPreferences prefs) => 'device:${prefs.getString(settingsDeviceIdKey)}';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('turning EXP SETTINGS on', () {
    test('copies each field to the level the design gives it, and reads the same values', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);

      // Where each value lands is the classification (settings.md §3.1): a
      // theme following the device, units following the operator, a
      // consent given for the whole account, a sound card's volume on this
      // device alone. A wrong default level puts a value where the next
      // device either inherits what it should not or misses what it should.
      final device = _scope(prefs, _deviceScope(prefs));
      expect(_scope(prefs, 'profile:default').keys, containsAll(['general.distanceUnits', 'logging.leftieMode']));
      expect(device.keys, containsAll(['general.themeMode', 'radio.volume']));
      expect(_scope(prefs, 'account').keys, ['privacy.consentAppData']);

      // UI memory is pinned local: never leveled.
      expect([
        for (final scope in ['profile:default', _deviceScope(prefs), 'account']) ..._scope(prefs, scope).keys,
      ], isNot(contains('general.homeNavExpanded')));
      expect(settings.homeNavExpanded, isTrue);

      expect(settings.themeMode, ThemeMode.dark);
      expect(settings.leftieMode, isTrue);
      expect(settings.settingValue(SettingsService.privacyGroup, 'consentAppData'), isTrue);
      expect(settings.settingValue(SettingsService.radioGroup, 'volume'), 0.5);
    });

    test('writes nothing to the flat maps, so turning it off returns them as they were', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);

      await settings.setThemeMode(ThemeMode.light);
      await settings.setSettingValue(SettingsService.loggingGroup, 'leftieMode', false);
      expect(settings.themeMode, ThemeMode.light);
      expect(settings.leftieMode, isFalse);
      for (final MapEntry(:key, :value) in _flat.entries) {
        expect(prefs.getString(key), value, reason: '$key must stay as it was while the experiment is on');
      }

      await settings.setExperimentEnabled(kSettingsExperiment, false);
      expect(settings.themeMode, ThemeMode.dark);
      expect(settings.leftieMode, isTrue);
    });

    test('a pinned-local field is written to the flat map, where the experiment being off still finds it', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.setSettingValue(SettingsService.generalGroup, 'homeNavExpanded', false);
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      expect(settings.homeNavExpanded, isFalse);
    });

    test('again, brings in only what changed while it was off, keeping the edits made under it', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.setThemeMode(ThemeMode.light);
      await settings.setExperimentEnabled(kSettingsExperiment, false);

      // Off: an edit lands in the flat map, as it always has.
      await settings.setSettingValue(SettingsService.loggingGroup, 'leftieMode', false);
      await settings.setExperimentEnabled(kSettingsExperiment, true);

      expect(settings.leftieMode, isFalse, reason: 'the edit made while off is the newer choice');
      expect(settings.themeMode, ThemeMode.light, reason: 'the flat theme never changed, so the edit made under the experiment stands');
    });

    test('again, with a field the flat map no longer has, resets it rather than keeping the old copy', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.setExperimentEnabled(kSettingsExperiment, false);

      await prefs.setString('settings.general', '{"themeMode":"dark"}');
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      expect(settings.settingValue(SettingsService.generalGroup, 'distanceUnits'), isNull);
      expect(_scope(prefs, 'profile:default')['general.distanceUnits'], containsPair('x', true));
    });

    test('has every copied value in memory before it is persisted, so no read sees a group half copied', () async {
      final prefs = await _prefs();
      // Read before [ready]: a read between two scopes' writes would cache
      // the logging group without the profile-level leftieMode until its
      // next edit.
      final groups = LayeredSettingsGroups.open(prefs, FlatSettingsGroups(prefs, (key) => (jsonDecode(prefs.getString(key) ?? '{}') as Map).cast()));
      expect(groups.group('logging'), {'leftieMode': true});
      expect(groups.group('general')['themeMode'], 'dark');
      await groups.ready;
    });

    test('again, forgets an extension uninstalled while it was off', () async {
      final prefs = await _prefs({..._flat, 'settings.extension_pota': '{"a":1}'});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.updateSettingsGroup('extension_pota', {'b': 2});
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      await settings.forgetExtension('pota');
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      expect(settings.settingsGroup('extension_pota'), isEmpty, reason: 'a reinstall must start from nothing, including what was set under the experiment');
      expect(settings.extensionSettingsGroups(), isEmpty);
    });

    test('again, forgets an extension uninstalled and reinstalled while it was off', () async {
      final prefs = await _prefs({..._flat, 'settings.extension_pota': '{"a":1}'});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.updateSettingsGroup('extension_pota', {'b': 2});
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      await settings.forgetExtension('pota');
      // The reinstall writes the very string first copied: compared with
      // the record alone, nothing changed, and b would come back.
      await settings.updateSettingsGroup('extension_pota', {'a': 1});
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      expect(settings.settingsGroup('extension_pota'), {'a': 1});
    });

    test('again, leaves a flat group that does not decode alone rather than resetting every field it had', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      await prefs.setString('settings.logging', '{"leftieMo');
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      expect(settings.leftieMode, isTrue);
    });

    test('keeps one device id for the install', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      final id = prefs.getString(settingsDeviceIdKey);
      expect(id, isNotEmpty);
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      expect(prefs.getString(settingsDeviceIdKey), id);
    });

    test('stamps entries with a writer id of its own, not the device id another install may adopt', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      final writer = prefs.getString(settingsWriterIdKey);
      expect(writer, allOf(isNotEmpty, isNot(prefs.getString(settingsDeviceIdKey))));
      expect(_scope(prefs, 'profile:default')['logging.leftieMode'], containsPair('w', writer));
    });

    test('is read at load: a new SettingsService finds the layered values', () async {
      final prefs = await _prefs();
      final first = SettingsService(prefs);
      await first.setExperimentEnabled(kSettingsExperiment, true);
      await first.setThemeMode(ThemeMode.light);

      final second = SettingsService(prefs);
      await second.settingsGroupsReady;
      expect(second.themeMode, ThemeMode.light);
    });
  });

  group('reads and edits', () {
    test('a profile value outranks this device\'s', () async {
      final prefs = await _prefs({});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      // Units allow every level; written at device and at profile, the
      // profile is "how I operate" and wins (settings.md §2).
      final store = (settings.debugSettingsGroups as LayeredSettingsGroups).store;
      await store.writeAll(_deviceScope(prefs), {'general.distanceUnits': 'mi'});
      await store.writeAll('profile:default', {'general.distanceUnits': 'km'});
      expect(store.resolve('general.distanceUnits', SettingDeclaration.standard), (value: 'km', level: SettingLevel.profile));
    });

    test('an edit writes where its value comes from, so it always changes what the operator sees', () async {
      final prefs = await _prefs({});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      final store = (settings.debugSettingsGroups as LayeredSettingsGroups).store;
      // Held at the account: writing it at its default level (profile)
      // would land above the account here, and on every other device too.
      await store.writeAll('account', {'logging.leftieMode': true});
      await settings.setSettingValue(SettingsService.loggingGroup, 'leftieMode', false);
      expect(store.entryAt('account', 'logging.leftieMode')?.value, isFalse);
      expect(store.entryAt('profile:default', 'logging.leftieMode'), isNull);
    });

    test('the stored token stays the same instance until the group is written', () async {
      final prefs = await _prefs();
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      final before = settings.storedSettingsGroup(SettingsService.radioGroup);
      expect(identical(settings.storedSettingsGroup(SettingsService.radioGroup), before), isTrue);
      await settings.setSettingValue(SettingsService.radioGroup, 'volume', 0.25);
      expect(identical(settings.storedSettingsGroup(SettingsService.radioGroup), before), isFalse);
    });

    test('a caller changing the map it read does not change the store', () async {
      final prefs = await _prefs({'settings.logging': '{"bands":["20m"]}'});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      (settings.settingsGroup(SettingsService.loggingGroup)['bands'] as List).add('40m');
      expect(settings.settingValue(SettingsService.loggingGroup, 'bands'), ['20m']);
    });

    test('forgetting an extension resets what it set, so a reinstall starts from nothing', () async {
      final prefs = await _prefs({'settings.extension_pota': '{"a":1}'});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.updateSettingsGroup('extension_pota', {'b': 2});
      await settings.forgetExtension('pota');
      expect(settings.settingsGroup('extension_pota'), isEmpty);
      expect(settings.extensionSettingsGroups(), isEmpty, reason: 'a group with every field reset is not one the extension bridge lists');
      // Off, the flat copy must be gone too, or the old values come back.
      await settings.setExperimentEnabled(kSettingsExperiment, false);
      expect(settings.settingsGroup('extension_pota'), isEmpty);
    });

    test('extension groups are listed from the layered store', () async {
      final prefs = await _prefs({'settings.extension_pota': '{"a":1}'});
      final settings = SettingsService(prefs);
      await settings.setExperimentEnabled(kSettingsExperiment, true);
      await settings.updateSettingsGroup('extension_sota', {'b': 2});
      expect(settings.extensionSettingsGroups(), {
        'extension_pota': {'a': 1},
        'extension_sota': {'b': 2},
      });
    });
  });

  group('the store', () {
    test('never stamps below the value it replaces, so a device whose clock runs behind still wins with its edit', () async {
      final prefs = await _prefs({});
      final ahead = realNowMillis() + const Duration(days: 1).inMilliseconds;
      await prefs.setString(
        'levels.account',
        jsonEncode({
          'k': {'v': 1, 't': ahead, 'w': 'other'},
        }),
      );
      final store = LayeredSettingsStore.open(
        prefs,
        scopes: const SettingScopes(deviceId: 'me'),
        writerId: 'me',
      );
      await store.writeAll('account', {'k': 2});
      expect(store.entryAt('account', 'k')!.stamp, ahead + 1);
      expect(store.entryAt('account', 'k')!.writer, 'me');
    });

    test('a scope or an entry that does not decode is skipped, not fatal', () async {
      final prefs = await _prefs({
        'levels.account': 'not json',
        'levels.profile:default': jsonEncode({
          'good': {'v': 1, 't': 1, 'w': 'a'},
          'bad': 'oops',
        }),
      });
      final store = LayeredSettingsStore.open(
        prefs,
        scopes: const SettingScopes(deviceId: 'me'),
        writerId: 'me',
      );
      expect(store.entryAt('profile:default', 'good')?.value, 1);
      expect(store.entryAt('profile:default', 'bad'), isNull);
      expect(store.keys, ['good']);
    });

    test('a write is unsynced until sync says otherwise', () async {
      final prefs = await _prefs({});
      final store = LayeredSettingsStore.open(
        prefs,
        scopes: const SettingScopes(deviceId: 'me'),
        writerId: 'me',
      );
      await store.writeAll('account', {'k': 1});
      expect(_scope(prefs, 'account')['k'], containsPair('s', false));
    });

    test('panel and layout scopes apply only with a context naming them', () async {
      final prefs = await _prefs({});
      final store = LayeredSettingsStore.open(
        prefs,
        scopes: const SettingScopes(deviceId: 'me'),
        writerId: 'me',
      );
      const declaration = SettingDeclaration({SettingLevel.panel, SettingLevel.profile}, SettingLevel.profile);
      await store.writeAll('panel:default:map#1', {'k': 'panel'});
      await store.writeAll('profile:default', {'k': 'profile'});
      expect(store.resolve('k', declaration).value, 'profile');
      expect(store.resolve('k', declaration, const SettingContext(placementId: 'map#1')).value, 'panel');
    });
  });
}
