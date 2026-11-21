// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Tier 1 settings panel keeps its fields in Dart-owned storage, apart from
// the groups `host.setSettings` writes; `host.getSettings()` is the only way
// its extension reads them back (docs/extensions/settings.md). Through the
// real service, kernel and client, committed the way the Settings screen
// commits them: a read view built from the groups alone leaves the panel's
// extension blind to every value the operator set.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

const lakes = r'''
  globalThis.__halo.defineExtension({
    key: 'lakes',
    name: 'lakes',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', {
        key: 'lakes',
        hook: { read: async () => (await hostCall('getSettings', {})).extensions },
      });
    },
  });
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    extensions = ExtensionService();
    prepareExtensionServiceForTest(extensions);
    extensions.settings = await SettingsService.load();
    await extensions.start();
    await extensions.setDevBundles({
      'lakes': (source: lakes, info: ExtensionInfo(key: 'lakes', file: 'lakes.js', source: ExtensionSource.dev, core: true, name: 'lakes')),
    });
  });

  Future<Map> groups() async => await extensions.host!.invokeHook('bench', key: 'lakes', method: 'read', args: const {}) as Map;

  Future<void> commit(String panelKey, String fieldKey, dynamic value, {bool isSecret = false}) => extensions.commitSettingsFieldValue(
    kind: 'simple',
    hookKey: panelKey,
    panelKey: panelKey,
    fieldKey: fieldKey,
    value: value,
    state: const {},
    isSecret: isSecret,
  );

  test("a simple panel's committed fields read back through getSettings, in the panel's own group", () async {
    await extensions.settings!.updateSettingsGroup('extension_lakes', {'endpoint': 'https://old.example', 'cursor': 7});
    await commit('lakes', 'endpoint', 'https://lakes.example');
    await commit('lakes', 'spotHunted', false);
    await commit('lakes_spots', 'minutes', 15);

    final read = await groups();
    expect(read['extension_lakes'], {
      'endpoint': 'https://lakes.example',
      'spotHunted': false,
      'cursor': 7,
    }, reason: "the panel's field over setSettings' value of the same name, which is what Settings shows; setSettings' other values kept");
    expect(read['extension_lakes_spots'], {'minutes': 15}, reason: 'a second panel keyed <key>_<suffix> is a group of its own');
  });

  test('neither a secret nor a docked panel instance shows as a setting', () async {
    await commit('lakes', 'apiKey', 'hunter2', isSecret: true);
    // A docked panel's config form commits the same way, under its panel id.
    await commit('ext:lakes:map', 'zoom', 4);
    // A panel of an extension that is not available.
    await commit('rivers', 'endpoint', 'https://rivers.example');

    final read = await groups();
    expect(read.keys, isNot(contains('extension_lakes')), reason: 'the secret stays in secure storage, out of the read view');
    expect(read.keys.where((group) => '$group'.contains('ext:') || '$group'.contains('rivers')), isEmpty);
  });
}
