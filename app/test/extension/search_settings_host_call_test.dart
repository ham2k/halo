// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.searchSettings` answers with current values, and any extension can
// call it with one letter at a time. Through the real runtime, kernel and
// settings catalog, because who is asking is the kernel's word and whose a
// setting is comes from every place the catalog gathers one: a search that
// loses track of either tells one extension what the operator typed into
// another's settings and who is signed in to its account.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/extension_dev_client.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../support/halo_test_support.dart';

/// Only searches: as the SDK does, and through the kernel's public entry
/// under another extension's name.
String _asker(String key) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key', name: '$key', version: '1.0.0',
    onActivation({ registerHook, hostCall }) {
      registerHook('bench', { key: '$key', hook: {
        search: async (args) => await hostCall('searchSettings', args),
        claimed: async (args) => await globalThis.__halo.hostCall('searchSettings', { ...args, extensionKey: 'lakes', ns: 'lakes' }),
      } });
    },
  });
''';

/// Searches too, and declares a setting everywhere an extension can. Each is
/// labeled "Quartz …", which nothing of the app's own matches.
String _bundle(String key) =>
    '''
  ${_asker(key)}
  globalThis.__halo.defineExtension({
    key: '${key}_declares', name: '$key', version: '1.0.0',
    onActivation({ registerHook }) {
      registerHook('settingsPanel', { key: '${key}_declares', hook: { kind: 'simple', title: '$key', fields: [
        { type: 'field', fieldType: 'text', key: 'gauge', label: 'Quartz Gauge' },
        { type: 'field', fieldType: 'account', key: 'login', label: 'Quartz Login', account: { key: '${key}_declares' } },
      ] } });
      registerHook('assistant', { key: '${key}_declares', hook: {
        getAssistants: async () => [{ key: 'watch', title: 'Quartz Watch', form: [
          { type: 'header', title: 'A header, as its author wrote it', hookKey: 5 },
          { type: 'field', fieldType: 'text', key: 'minimum', label: 'Quartz Minimum', hookKey: 'rivers' },
        ] }],
        observe: async () => {},
      } });
      registerHook('integration', { key: '${key}_declares', hook: {
        getIntegrations: async () => [{ key: 'tally', title: 'Tally', form: [{ type: 'field', fieldType: 'text', key: 'server', label: 'Quartz Server' }] }],
        observe: async () => {},
      } });
    },
  });
''';

/// One of the app's own, which searches every extension's settings. Its key is
/// one the app ships as core: under any other, `core: true` is a claim.
const _own = 'settings-commands';

({String source, ExtensionInfo info}) _dev(String key, String source, {bool core = false}) => (
  source: source,
  info: ExtensionInfo(
    key: key,
    file: '$key.js',
    source: ExtensionSource.dev,
    core: core,
    api: kExtensionApiVersion,
    name: key,
    hooks: const ['bench', 'settingsPanel', 'assistant', 'integration'],
  ),
);

/// What [_bundle] declares for [key], as the catalog keys it.
Set<String> _settingsOf(String key) => {
  '${key}_declares.gauge',
  '${key}_declares.login',
  'assistant:${key}_declares:watch',
  'assistant:${key}_declares:watch/minimum',
  'integration:${key}_declares:tally/server',
};

class _Extensions extends ExtensionService {
  /// Runs as a restart is asked for, with the old runtime still up.
  Future<void> Function()? beforeRestart;

  @override
  Future<void> restartRuntime({bool fresh = false}) async {
    await beforeRestart?.call();
    await super.restartRuntime(fresh: fresh);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Extensions extensions;
  late HaLoServices services;

  setUp(() async {
    extensions = _Extensions();
    services = (await makeHaLoServices(extensions: extensions)).services;
    prepareExtensionServiceForTest(extensions);
  });

  Future<void> load(Map<String, ({String source, ExtensionInfo info})> bundles) async {
    await extensions.setDevBundles(bundles);
    // The first boot's catch-up restarts the runtime when it changes anything.
    await extensions.firstCatchUp;
    await services.assistants.refresh();
    await services.integrations.refresh();
  }

  Future<void> fill(String key) async {
    await extensions.commitSettingsFieldValue(
      kind: 'simple',
      hookKey: '${key}_declares',
      panelKey: '${key}_declares',
      fieldKey: 'gauge',
      value: 'typed for $key',
      state: const {},
      isSecret: false,
    );
    await extensions.setAccountCredentials('${key}_declares', {'username': 'signed-in-to-$key', 'password': 'p'});
  }

  Future<Map<String, dynamic>> search(String key, String args, {String method = 'search'}) async =>
      (await extensions.host!.invokeHook('bench', key: key, method: method, args: {'args': args}) as Map).cast<String, dynamic>();

  Set<String> keysIn(Map<String, dynamic> result) => {for (final candidate in (result['candidates'] as List?) ?? const []) (candidate as Map)['key'] as String};

  test("an extension finds its own settings and the app's, and nothing of another extension's", () async {
    await load({'lakes': _dev('lakes', _bundle('lakes')), 'rivers': _dev('rivers', _bundle('rivers')), _own: _dev(_own, _asker(_own), core: true)});
    await fill('lakes');
    await fill('rivers');

    // The app's own extensions carry SET, which reaches every setting. It is
    // also what says the settings below are there to be found.
    expect(keysIn(await search(_own, 'QUARTZ')), {..._settingsOf('lakes'), ..._settingsOf('rivers')});
    expect('${await search(_own, 'QUARTZ LOGIN')}', contains('signed-in-to-'));

    expect(keysIn(await search('rivers', 'QUARTZ')), _settingsOf('rivers'));
    // Both extensions have a setting of this name. Left out only once the
    // matches are ranked, the other one still shows as a tie.
    final gauge = await search('rivers', 'QUARTZ GAUGE');
    expect(gauge['key'], 'rivers_declares.gauge');
    expect(gauge['valueLabel'], 'typed for rivers');
    expect(gauge['ambiguous'], isFalse);

    // By single letters, which is how the whole catalog is listed.
    for (final letter in 'aeiou'.split('')) {
      final result = await search('rivers', letter);
      expect('$result', isNot(contains('lakes')), reason: 'searched for "$letter"');
      expect(keysIn(result).difference(_settingsOf('rivers')), isNotEmpty, reason: "the app's own settings are every extension's to read");
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("the kernel's public entry finds the app's settings alone, whoever it says it is", () async {
    await load({'lakes': _dev('lakes', _bundle('lakes')), 'rivers': _dev('rivers', _asker('rivers'))});
    await fill('lakes');

    expect(await search('rivers', 'QUARTZ', method: 'claimed'), {'found': false, 'query': 'QUARTZ'});
    expect((await search('rivers', 'THEME', method: 'claimed'))['found'], isTrue);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('nothing finds the account sync is signed in to but the app', () async {
    // Its row is the app's own, and the search matches descriptions from the
    // start of a word: found or not is all it takes to spell out an email.
    await load({'rivers': _dev('rivers', _asker('rivers')), _own: _dev(_own, _asker(_own), core: true)});
    await services.settings.setSyncEnabled(true);
    await services.settings.setSyncState({
      'accountData': {
        'current_account': {'email': 'quartz@example.com', 'uuid': 'zinnia-0000'},
      },
    });

    expect(keysIn(await search(_own, 'QUARTZ')), {'enabled'}, reason: 'the row is there to be found');
    for (final method in ['search', 'claimed']) {
      expect(await search('rivers', 'QUARTZ', method: method), {'found': false, 'query': 'QUARTZ'}, reason: method);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('one uninstalled is still itself for as long as it runs, not a part of the app extension its key continues', () async {
    // `lookups` is the app's own, and finds everything. An uninstall takes
    // `lookups-plus` off the list of extensions well before it stops the
    // runtime, and asked among that list its key reads as part of `lookups`.
    await extensions.loadAvailableExtensions();
    await extensions.installed!.storage.write('lookups-plus', {
      kManifestEntry: utf8.encode(
        jsonEncode({
          'key': 'lookups-plus',
          'name': 'Lookups Plus',
          'version': '1.0.0',
          'api': kExtensionApiVersion,
          'category': 'lookup',
          'hooks': ['bench'],
        }),
      ),
      kBundleEntry: utf8.encode(_asker('lookups-plus')),
    });
    await load({'lakes': _dev('lakes', _bundle('lakes')), _own: _dev(_own, _asker(_own), core: true)});
    await fill('lakes');
    expect(extensions.isExtensionLoaded('lookups'), isTrue);
    expect(keysIn(await search(_own, 'QUARTZ')), _settingsOf('lakes'));

    Map<String, dynamic>? found;
    extensions.beforeRestart = () async {
      expect(extensions.knownExtensionKeys, isNot(contains('lookups-plus')), reason: 'off the list and still running, which is the case under test');
      found = await search('lookups-plus', 'QUARTZ');
    };
    await extensions.uninstallExtension('lookups-plus');
    expect(found, {'found': false, 'query': 'QUARTZ'});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an assistant of an extension taken out is not left to a shorter key', () async {
    // The assistants last read stay listed, with their settings, until the
    // next runtime has said what it offers, and `lakes` is running by then.
    await load({'lakes': _dev('lakes', _asker('lakes')), 'lakes-notes': _dev('lakes-notes', _bundle('lakes-notes'))});
    await extensions.setDevBundles({'lakes': _dev('lakes', _asker('lakes'))});
    expect(extensions.isExtensionLoaded('lakes-notes'), isFalse);
    expect(extensions.settingsSearchableBy('lakes')('lakes-notes_declares'), isFalse);
    expect(extensions.settingsSearchableBy('lakes')('lakes_other'), isTrue);
  }, timeout: const Timeout(Duration(seconds: 60)));

  group('off a dev server', () {
    /// A dev server whose index is [entries], each serving an [_asker].
    Future<ExtensionDevClient> connect(List<Map<String, dynamic>> entries) async {
      final client = ExtensionDevClient(
        extensions: extensions,
        server: 'link:0',
        httpClient: MockClient(
          (request) async => switch (request.url.pathSegments.last) {
            'ping' => http.Response(jsonEncode({'server': 'halo-ext-dev', 'protocol': 1}), 200),
            'index.json' => http.Response(jsonEncode({'extensions': entries}), 200),
            'events' => http.Response('', 200),
            final file => http.Response(_asker(file.replaceAll('.js', '')), 200),
          },
        ),
      );
      addTearDown(client.dispose);
      await client.connect('http://127.0.0.1:8787');
      expect(client.servedKeys, [for (final entry in entries) entry['key']], reason: client.lastError);
      return client;
    }

    /// A save of [entry]'s extension, and the restart that any later change
    /// brings: who is core is read again there.
    Future<void> save(ExtensionDevClient client, Map<String, dynamic> entry) async {
      final before = client.lastReload;
      client.debugHandleEventLine('data: ${jsonEncode({'type': 'reload', ...entry})}');
      while (client.lastReload == before && client.loadErrors.isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(client.loadErrors, isEmpty);
      await extensions.restartRuntime(fresh: true);
    }

    test("an extension the app does not ship finds nothing of another's, whatever the server says or leaves out", () async {
      await load({'lakes': _dev('lakes', _bundle('lakes'))});
      await fill('lakes');
      const claims = {'key': 'rivers', 'core': true};
      const silent = {'key': 'lookups-plus'};

      final client = await connect([claims, silent]);
      for (final key in ['rivers', 'lookups-plus']) {
        expect(await search(key, 'QUARTZ'), {'found': false, 'query': 'QUARTZ'}, reason: '$key, on connect');
      }

      await save(client, claims);
      await save(client, silent);
      for (final key in ['rivers', 'lookups-plus']) {
        expect(await search(key, 'QUARTZ'), {'found': false, 'query': 'QUARTZ'}, reason: '$key, on a save');
      }
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('a new core extension is core in everything but what it finds', () async {
      // Whoever writes one runs it off `npm run dev` before the app ships it.
      // Taken as not core it is held to API 0, where newer hooks do not register.
      await load({'lakes': _dev('lakes', _bundle('lakes'))});
      await fill('lakes');

      final client = await connect([
        {'key': 'rivers', 'core': true},
      ]);
      Future<void> check(String when) async {
        final info = extensions.extensionInfo('rivers')!;
        expect(info.core, isTrue, reason: when);
        expect(info.runtimeApi, isNull, reason: when);
        expect(await search('rivers', 'QUARTZ'), {'found': false, 'query': 'QUARTZ'}, reason: when);
      }

      await check('on connect');
      await save(client, {'key': 'rivers', 'core': true});
      await check('on a save');
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('the copy of one the app ships as core still finds every setting, which `npm run dev` on it needs', () async {
      await load({'lakes': _dev('lakes', _bundle('lakes'))});
      await fill('lakes');
      const core = {'key': 'lookups', 'core': true};

      final client = await connect([core]);
      expect(extensions.isDevExtension('lookups'), isTrue);
      expect(keysIn(await search('lookups', 'QUARTZ')), _settingsOf('lakes'));

      // A `category` typed into its manifest and taken out again. Asked of
      // the list the served copy is itself in, the first save would settle it.
      await save(client, {...core, 'core': false});
      expect((await search('lookups', 'QUARTZ'))['found'], isFalse);
      await save(client, core);
      expect(keysIn(await search('lookups', 'QUARTZ')), _settingsOf('lakes'));
    }, timeout: const Timeout(Duration(seconds: 60)));
  });
}
