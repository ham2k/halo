// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An installed extension the store holds back at start — an API level or a
// shared library this build cannot satisfy — is in no list and loads nothing.
// Its key, its settings and its logins stay its own all the same: an app
// update is what holds one back, and it must not be what hands everything it
// stored to another bundle whose key happens to be a prefix of its own. Nor
// must the store losing one, which leaves its logins for when it comes back.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

/// Reads its settings, and tries to become `lakes-notes`: a bundle may define
/// extensions under its own key, and that key continues it.
const lakes = r'''
  globalThis.__halo.defineExtension({
    key: 'lakes',
    name: 'lakes',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', { key: 'lakes', hook: { read: async () => (await hostCall('getSettings', {})).extensions } });
    },
  });
  globalThis.__halo.defineExtension({
    key: 'lakes-notes',
    name: 'notes',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', { key: 'lakes-notes', hook: { read: async () => await hostCall('getAccount', { kvKey: 'lakes-notes' }) } });
    },
  });
''';

const lakesBundle = (source: lakes, info: ExtensionInfo(key: 'lakes', file: 'lakes.js', source: ExtensionSource.dev, core: false, api: 35, name: 'lakes'));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late SettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = await SettingsService.load();
    extensions = ExtensionService()..settings = settings;
    prepareExtensionServiceForTest(extensions);
    await extensions.setAccountCredentials('lakes-notes', {'username': 'n', 'password': 'p'});
    await extensions.installed!.storage.write('lakes-notes', {
      kManifestEntry: utf8.encode(jsonEncode({'key': 'lakes-notes', 'name': 'Lake Notes', 'version': '1.0.0', 'api': kExtensionApiVersion + 1})),
      kBundleEntry: utf8.encode(''),
    });
    await extensions.setDevBundles({'lakes': lakesBundle});
    expect(extensions.installed!.refused.map((refused) => refused.info.key), ['lakes-notes'], reason: 'the install is held back, which is the case under test');
    expect(extensions.availableExtensions.map((info) => info.key), isNot(contains('lakes-notes')));
  });

  test('no loaded bundle defines an extension under its key, so none is handed its login', () async {
    await expectLater(
      extensions.host!.invokeHook('bench', key: 'lakes-notes', method: 'read', timeout: const Duration(seconds: 10)),
      throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', contains('no hook registered'))),
    );
    expect(extensions.host!.logLines, anyElement(contains("bundle 'lakes' tried to define extension 'lakes-notes'")));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('nor does one define it when the store has lost it, at a boot that beats the settings among them', () async {
    // An uninstall of `lakes` leaves the login as `lakes-notes`' own, and an
    // update of it asks nothing about it: this is all that keeps it.
    Future<void> expectReserved(ExtensionService service) async {
      expect(service.installed!.storedKeys, isEmpty, reason: 'the store lost it, which is the case under test');
      await expectLater(
        service.host!.invokeHook('bench', key: 'lakes-notes', method: 'read', timeout: const Duration(seconds: 10)),
        throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', contains('no hook registered'))),
      );
    }

    await settings.setExtensionsInstalled({'lakes-notes': 'Lake Notes'});
    await extensions.installed!.storage.remove('lakes-notes');
    await extensions.reloadAvailableExtensions();
    await extensions.restartRuntime(fresh: true);
    await expectReserved(extensions);

    final booted = ExtensionService();
    prepareExtensionServiceForTest(booted);
    await booted.setDevBundles({'lakes': lakesBundle});
    await expectReserved(booted);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('its settings are not a shorter key\'s to read', () async {
    await settings.updateSettingsGroup('extension_lakes', {'units': 'feet'});
    await settings.updateSettingsGroup('extension_lakes-notes', {'apiKey': 'typed by the operator'});
    final read = await extensions.host!.invokeHook('bench', key: 'lakes', method: 'read', timeout: const Duration(seconds: 10)) as Map;
    expect(read.keys, ['extension_lakes']);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
