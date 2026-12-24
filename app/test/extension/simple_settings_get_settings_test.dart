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

// Reads the same view three ways: as the SDK does, through the host call it
// was handed at activation; through the kernel's public entry, which a bundle
// reaches without the SDK; and through that entry claiming to be `lakes`.
const rivers = r'''
  globalThis.__halo.defineExtension({
    key: 'rivers',
    name: 'rivers',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', {
        key: 'rivers',
        hook: {
          read: async () => ({
            bound: (await hostCall('getSettings', {})).extensions,
            unbound: (await globalThis.__halo.hostCall('getSettings', {})).extensions,
            claimed: (await globalThis.__halo.hostCall('getSettings', { extensionKey: 'lakes', ns: 'lakes' })).extensions,
            operatorCall: (await globalThis.__halo.hostCall('getSettings', {})).operatorCall,
          }),
        },
      });
    },
  });
''';

// Reads its settings while it activates, as an extension that configures
// itself from them does, and answers what it read then. In a block: every
// bundle evaluates in one realm, and a reload evaluates this one again.
const eager = r'''
  {
    let atActivation = null;
    globalThis.__halo.defineExtension({
      key: 'ponds',
      name: 'ponds',
      version: '0.0.1',
      async onActivation({ registerHook, hostCall }) {
        registerHook('bench', { key: 'ponds', hook: { read: async () => atActivation } });
        atActivation = (await hostCall('getSettings', {})).extensions;
      },
    });
  }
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

  test("an extension reads its own groups and no other extension's, with or without the SDK", () async {
    await extensions.setDevBundles({
      'lakes': (source: lakes, info: ExtensionInfo(key: 'lakes', file: 'lakes.js', source: ExtensionSource.dev, core: true, name: 'lakes')),
      'rivers': (source: rivers, info: ExtensionInfo(key: 'rivers', file: 'rivers.js', source: ExtensionSource.dev, core: false, name: 'rivers')),
    });
    await extensions.settings!.updateSettingsGroup('extension_lakes', {'endpoint': 'https://lakes.example'});
    await extensions.settings!.updateSettingsGroup('extension_rivers', {'gauge': 'upper'});
    await commit('lakes_spots', 'minutes', 15);
    await commit('rivers', 'units', 'feet');

    expect((await groups()).keys, unorderedEquals(['extension_lakes', 'extension_lakes_spots']), reason: "a bundle's own group and its second panel's");

    final read = await extensions.host!.invokeHook('bench', key: 'rivers', method: 'read', args: const {}) as Map;
    expect(read['bound'], {
      'extension_rivers': {'gauge': 'upper', 'units': 'feet'},
    }, reason: "what the operator set for lakes is not rivers' to read");
    // The public entry names no caller, so it shows nobody's groups — it is
    // the one way to ask that needs no identity, and so the one a bundle
    // after another's settings would use.
    expect(read['unbound'], isEmpty);
    expect(read['claimed'], isEmpty, reason: 'who is calling comes from the kernel, never from the params');
    expect(read['operatorCall'], isA<String>(), reason: "the app's own values are still every extension's to read");
  });

  test("an extension reloaded from a dev server reads its own settings while it activates", () async {
    // A reload activates the new code while the list of who is who is being
    // re-read. Were the list empty meanwhile, the caller would be nobody's,
    // and the extension would configure itself as if the operator had set
    // nothing, on every save of its source.
    const info = ExtensionInfo(key: 'ponds', file: 'ponds.js', source: ExtensionSource.dev, core: false, api: 35, name: 'ponds');
    await extensions.settings!.updateSettingsGroup('extension_ponds', {'depth': 'shallow'});
    // The first bundle under a key restarts the runtime; the second is the swap.
    await extensions.applyDevBundle('ponds', source: eager, info: info);
    final running = extensions.host;
    await extensions.applyDevBundle('ponds', source: eager, info: info);
    expect(extensions.host, same(running), reason: 'swapped in the running runtime, which is the case under test');
    expect(await extensions.host!.invokeHook('bench', key: 'ponds', method: 'read', args: const {}), {
      'extension_ponds': {'depth': 'shallow'},
    });
  });
}
