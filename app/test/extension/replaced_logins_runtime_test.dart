// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Against the REAL runtime: a Replace moves the operator's logins onto a key
// that a bundle whose own key begins it may be answering to at that very
// moment. The account host call goes by the key alone, so what holds that
// bundle off is that they land while nothing runs, and that only the catalog's
// copy holds the key when something does again.

import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

const _old = 'old-lakes';
const _new = 'lakes-notes';
const _login = {'username': 'n0dev'};

/// Defines [key], which answers who it is and the account it is given.
String _reader(String key, {required String who}) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key',
    name: '$key',
    version: '1.0.0',
    onActivation({ registerHook, hostCall }) {
      const read = async () => (await hostCall('getAccount', { kvKey: '$key' })).credentials;
      const first = read();
      registerHook('bench', { key: '$key', hook: { read: async () => ({ who: '$who', first: await first, now: await read() }) } });
    },
  });
''';

List<int> _bundle(String key, String source) {
  final archive = Archive();
  void add(String name, List<int> bytes) => archive.addFile(ArchiveFile(name, bytes.length, bytes));
  add(kManifestEntry, utf8.encode(jsonEncode({'key': key, 'name': key, 'version': '1.0.0', 'description': key, 'api': 35})));
  add(kBundleEntry, utf8.encode(source));
  return ZipEncoder().encode(archive);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late InstalledExtensions store;

  /// Whether a runtime was up at each write of a login under the new key.
  late List<bool> runtimeUpAtCopy;

  /// The keychain item that cannot be written.
  String? refused;

  setUp(() async {
    final keychain = <String, String>{};
    runtimeUpAtCopy = [];
    refused = null;
    const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = call.arguments as Map;
      final name = args['key'] as String?;
      switch (call.method) {
        case 'readAll':
          return Map<String, String>.of(keychain);
        case 'read':
          return keychain[name];
        case 'write':
          if (name == refused) throw PlatformException(code: 'keychain', details: -25308);
          if (name == 'account_creds_$_new') runtimeUpAtCopy.add(extensions.host != null);
          keychain[name!] = args['value'] as String;
          return null;
        case 'delete':
          keychain.remove(name);
          return null;
        default:
          throw UnsupportedError('test keychain: ${call.method}');
      }
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    SharedPreferences.setMockInitialValues({});
    extensions = ExtensionService()
      ..settings = await SettingsService.load()
      ..devServerMayReplace = false;
    prepareExtensionServiceForTest(extensions);
    store = extensions.installed!;
  });

  Future<InspectedBundle> fromCatalog(String key) {
    final bytes = _bundle(key, _reader(key, who: 'the catalog'));
    return store.inspect(
      bytes,
      provenance: BundleProvenance(host: kCatalogHost, sha256: sha256Hex(bytes), version: '1.0.0'),
    );
  }

  Future<Map<String, dynamic>> ask(String key) async =>
      (await extensions.host!.invokeHook('bench', key: key, method: 'read', timeout: const Duration(seconds: 10)) as Map).cast<String, dynamic>();

  /// The extension being replaced, from the catalog and logged in.
  Future<void> installOld() async {
    await extensions.installBundle(await fromCatalog(_old));
    await extensions.setAccountCredentials(_old, _login);
  }

  Future<void> replace() async => extensions.installBundle(await fromCatalog(_new), replacing: _old);

  test('a bundle whose key begins the new one, and so answers to it until then, never reads the logins', () async {
    // The trap: the check for other code under the new key looking at bundle
    // keys alone. This one is loaded as `lakes`.
    await installOld();
    await extensions.installBundle(await store.inspect(_bundle('lakes', _reader('lakes', who: 'a file') + _reader(_new, who: 'a file'))));
    expect(await ask(_new), {'who': 'a file', 'first': isEmpty, 'now': isEmpty}, reason: 'it holds the key while nothing is installed under it');

    await replace();

    expect(runtimeUpAtCopy, [false]);
    expect(await ask(_new), {'who': 'the catalog', 'first': _login, 'now': _login});
    expect((await ask('lakes'))['now'], isEmpty, reason: 'and it runs on, as itself alone');
  }, timeout: const Timeout(Duration(seconds: 90)));

  test('nor when they did not all copy, and the new one is taken out again with some of them under its key', () async {
    await installOld();
    await extensions.installBundle(await store.inspect(_bundle('lakes', _reader('lakes', who: 'a file') + _reader(_new, who: 'a file'))));
    const keychain = FlutterSecureStorage();
    await keychain.write(key: 'account_session_$_old', value: '{}');
    refused = 'account_session_$_new';

    await expectLater(replace(), throwsA(isA<SecretsNotCarried>()));

    expect(runtimeUpAtCopy, [false], reason: 'the case under test: some were there');
    expect(await keychain.read(key: 'account_creds_$_new'), isNull);
    expect(await store.isInstalled(_new), isFalse);
    expect(await ask(_new), {'who': 'a file', 'first': isEmpty, 'now': isEmpty});
    expect(await ask(_old), {'who': 'the catalog', 'first': _login, 'now': _login}, reason: 'and the old one runs on, logged in');
  }, timeout: const Timeout(Duration(seconds: 90)));
}
