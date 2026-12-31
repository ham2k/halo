// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an install writes to settings besides the files: the provenance
// record, the operator's own switch, the catalog's revocation record, the
// flags' force-disable, and what a replacement carries from the extension it
// replaces. The traps are one write standing in for another — an update
// turning on what the operator turned off, a switch standing in for a
// revocation — so each test here flips one and reads the others.

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/services/edition_keychain.dart' show MacKeychainMove;
import 'package:ham2k_logger/services/extensions/extension_force_disable.dart' show ExtensionForceDisable;
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/bundle_storage_io.dart';
import 'package:ham2k_logger/services/extensions/extension_keychain.dart' show debugResetKeychainEnumeration;
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/extensions/preloaded_extensions.dart' show twinsStillWanted;
import 'package:ham2k_logger/services/settings_service.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;
  late List<int> fixture;

  setUp(() {
    root = Directory.systemTemp.createTempSync('install-records');
    fixture = File('test/fixtures/ki2d-my-clock.h2kext').readAsBytesSync();
  });
  tearDown(() => root.deleteSync(recursive: true));

  /// The fixture with its manifest rewritten, like installed_extensions_test.
  List<int> rebuilt(Map<String, dynamic> Function(Map<String, dynamic>) edit) {
    final archive = ZipDecoder().decodeBytes(fixture);
    final out = Archive();
    for (final file in archive.files) {
      if (file.name == 'manifest.json') {
        final manifest = edit(jsonDecode(utf8.decode(file.content as List<int>)) as Map<String, dynamic>);
        final bytes = utf8.encode(jsonEncode(manifest));
        out.addFile(ArchiveFile('manifest.json', bytes.length, bytes));
      } else {
        out.addFile(file);
      }
    }
    return ZipEncoder().encode(out);
  }

  /// A keychain that holds and deletes items but answers a listing with
  /// [listing] — errSecParam (-50) is the macOS file keychain, which never
  /// lists, and whose names the runner lists instead unless [runnerLists] is
  /// false; errSecInteractionNotAllowed (-25308) a locked one, which lists
  /// once [unlocked]. Set before [setup], whose own keychain then stands
  /// aside.
  ({Map<String, String> items, void Function() unlock}) awkwardKeychain({int listing = -50, bool runnerLists = true}) {
    final items = <String, String>{};
    var locked = true;
    const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = call.arguments as Map;
      switch (call.method) {
        case 'readAll':
          if (locked) throw PlatformException(code: 'keychain', details: listing);
          return Map<String, String>.of(items);
        case 'read':
          return items[args['key']];
        case 'write':
          items[args['key'] as String] = args['value'] as String;
          return null;
        case 'delete':
          if (locked && listing == -25308) throw PlatformException(code: 'keychain', details: listing);
          items.remove(args['key']);
          return null;
        default:
          throw UnsupportedError('test keychain: ${call.method}');
      }
    });
    const runner = MethodChannel('ham2k/keychain');
    messenger.setMockMethodCallHandler(runner, (call) async {
      if (!runnerLists || call.method != 'listKeys') throw PlatformException(code: 'keychain', details: -25293);
      return items.keys.toList();
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      messenger.setMockMethodCallHandler(runner, null);
      debugResetKeychainEnumeration();
    });
    return (items: items, unlock: () => locked = false);
  }

  /// The iOS keychain, where an item iCloud [synced] and a [local] one of the
  /// same name are two: each is listed, read and written only when asked for
  /// as what it is, and a delete takes both. The synced ones will not list
  /// unless [listsSynced]. Set before [setup].
  ({Map<String, String> local, Map<String, String> synced}) iosKeychain({bool listsSynced = true}) {
    final local = <String, String>{};
    final synced = <String, String>{};
    const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      final args = call.arguments as Map;
      final items = (args['options'] as Map)['synchronizable'] == 'true' ? synced : local;
      switch (call.method) {
        case 'readAll':
          if (items == synced && !listsSynced) throw PlatformException(code: 'keychain', details: -25308);
          return Map<String, String>.of(items);
        case 'read':
          return items[args['key']];
        case 'write':
          items[args['key'] as String] = args['value'] as String;
          return null;
        case 'delete':
          local.remove(args['key']);
          synced.remove(args['key']);
          return null;
        default:
          throw UnsupportedError('test keychain: ${call.method}');
      }
    });
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() {
      messenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });
    return (local: local, synced: synced);
  }

  Future<(ExtensionService, SettingsService, InstalledExtensions)> setup(Map<String, Object> prefs, {Map<String, Object?> stubs = const {}}) async {
    // An update from another source removes the installed copy's keychain
    // items, and refuses to install when it cannot.
    useInMemoryKeychain();
    SharedPreferences.setMockInitialValues({for (final e in prefs.entries) e.key: jsonEncode(e.value)});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final store = InstalledExtensions(
      builtInKeys: () => const {},
      hostSharedModules: const {'i18next': '23.11.5'},
      storage: FileBundleStorage(root: root),
      reservedPrefixAllowed: (key) => BundleProvenance.fromJson(settings.extensionInstalledFrom[key])?.isReservedPrefixAllowed ?? false,
    );
    final extensions = ExtensionServiceWithFakeHost(FakeExtensionHost(stubs))
      ..settings = settings
      ..debugInstalledStore = store
      ..debugSetAvailableExtensions(const []);
    return (extensions, settings, store);
  }

  Future<InspectedBundle> fromCatalog(InstalledExtensions store, List<int> bytes, String version) => store.inspect(
    bytes,
    provenance: BundleProvenance(host: kCatalogHost, sha256: sha256Hex(bytes), version: version),
  );

  // The extension for a program the app used to listen for, installed from
  // the catalog by hand (the Integrations dialog's offer) before the
  // adoption at boot got to it: without the carry it would land off, on its
  // own port, and without the adoption record the next launch would fetch it
  // again after the operator removed it.
  test("installing a retired listener's extension carries its switch on and answers the adoption", () async {
    final (extensions, settings, store) = await setup({});
    await settings.prefs.setBool('listenForOtherAppsEnabled', true);
    final wsjtx = rebuilt((m) => {...m, 'key': 'ham2k-wsjtx-integration', 'name': 'WSJT-X'});
    await extensions.installBundle(await fromCatalog(store, wsjtx, '1.2.3'));
    expect(settings.listenerIntegrationsOn, ['integration:ham2k-wsjtx-integration:wsjtx']);
    expect(settings.extensionAdopted, {'ham2k-wsjtx-integration': '1.2.3'});
    expect(twinsStillWanted(settings, const []), isNot(contains('ham2k-wsjtx-integration')), reason: 'removed later, it stays removed');
  });

  test('a fresh catalog install turns the switch on; an update leaves it where the operator put it', () async {
    // The fresh case is the built-in that moved to the catalog: switched off
    // while it was built in, the operator installs it from the catalog to
    // use it, and an override that outlived the built-in would leave it dark
    // with nothing to say why. An UPDATE is the opposite case — the operator
    // switched off the installed version, and a newer one is not theirs to
    // switch on. Mutated to clear on every catalog install, the second
    // expectation fails.
    final (extensions, settings, store) = await setup({
      'extensionOverrides': {'ki2d-my-clock': false},
      'extensionGoneSince': {'ki2d-my-clock': 0},
    });
    await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
    expect(settings.extensionOverrides, isEmpty);
    expect(settings.extensionGoneSince, isEmpty, reason: 'installed, it is here: an uninstall stamp would purge its data');
    expect(settings.extensionInstalledFrom['ki2d-my-clock']?['version'], '1.2.3');

    await settings.setExtensionOverrides({'ki2d-my-clock': false});
    await settings.setExtensionGoneSince({'ki2d-my-clock': 0});
    final newer = rebuilt((m) => {...m, 'version': '1.3.0'});
    await extensions.installBundle(await fromCatalog(store, newer, '1.3.0'));
    expect(settings.extensionOverrides, {'ki2d-my-clock': false});
    expect(settings.extensionGoneSince, isEmpty, reason: 'an update is an install too');
    expect(settings.extensionInstalledFrom['ki2d-my-clock']?['version'], '1.3.0');
  });

  test('a file install never touches the switch, and clears the provenance record', () async {
    final (extensions, settings, store) = await setup({
      'extensionOverrides': {'ki2d-my-clock': false},
      'extensionInstalledFrom': {
        'ki2d-my-clock': {'host': kCatalogHost, 'sha256': 'a' * 64, 'version': '1.0.0'},
      },
    });
    await extensions.installBundle(await store.inspect(fixture));
    expect(settings.extensionOverrides, {'ki2d-my-clock': false});
    expect(settings.extensionInstalledFrom, isEmpty);
  });

  test('the track an install follows only widens: a stable release updating an unstable install keeps it on unstable', () async {
    // The operator chose unstable for this extension. The publisher then
    // ships 1.0.0 to stable, and the next unstable 1.0.1 must still reach
    // them — so the stable update leaves the record on unstable. Mutated to
    // record the release's own channel, the second expectation reads stable
    // and the update check stops asking for unstable releases.
    final (extensions, settings, store) = await setup({});
    Future<void> install(List<int> bytes, String version, CatalogChannel channel) async => extensions.installBundle(
      await store.inspect(
        bytes,
        provenance: BundleProvenance(host: kCatalogHost, sha256: sha256Hex(bytes), version: version, channel: channel),
      ),
    );
    String? track() => settings.extensionInstalledFrom['ki2d-my-clock']?['channel'];

    await install(rebuilt((m) => {...m, 'version': '0.1.0'}), '0.1.0', CatalogChannel.unstable);
    expect(track(), 'unstable');
    await install(rebuilt((m) => {...m, 'version': '1.0.0'}), '1.0.0', CatalogChannel.stable);
    expect(track(), 'unstable');
    // A rougher release widens it.
    await install(rebuilt((m) => {...m, 'version': '1.1.0'}), '1.1.0', CatalogChannel.bleeding);
    expect(track(), 'bleeding');
    // A file install is no catalog track at all, and the next catalog
    // install starts from its own release.
    await extensions.installBundle(await store.inspect(fixture));
    expect(settings.extensionInstalledFrom, isEmpty);
    await install(rebuilt((m) => {...m, 'version': '1.2.0'}), '1.2.0', CatalogChannel.stable);
    expect(track(), isNull);
  });

  group('a revoked release', () {
    const revoked = {
      'extensionRevoked': {
        'ki2d-my-clock': {'version': '1.2.3', 'note': 'It uploads the whole log.'},
      },
    };
    const info = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.3');

    test('does not run whatever the switch says', () async {
      // The switch is the operator's intent and the revocation is not theirs
      // to undo. Mutated to consult the override alone, `true` here would
      // load the revoked bytes on the next restart.
      final (extensions, settings, _) = await setup({
        ...revoked,
        'extensionOverrides': {'ki2d-my-clock': true},
      });
      expect(extensions.isExtensionRevoked(info), isTrue);
      expect(extensions.isExtensionEnabled(info), isFalse);
      expect(extensions.isExtensionActive(info), isFalse);
      // Another version of the same key is not what was revoked.
      const other = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.4');
      expect(extensions.isExtensionRevoked(other), isFalse);
      expect(extensions.isExtensionEnabled(other), isTrue);
      await settings.setExtensionOverrides({'ki2d-my-clock': false});
      expect(extensions.isExtensionEnabled(info), isFalse);
    });

    test('is forgotten by an install of another version, and not by one of the same', () async {
      final (extensions, settings, store) = await setup(revoked);
      // The same version again, from a file: the catalog's verdict on that
      // version stands.
      await extensions.installBundle(await store.inspect(fixture));
      expect(settings.extensionRevoked.keys, ['ki2d-my-clock']);

      final newer = rebuilt((m) => {...m, 'version': '1.3.0'});
      await extensions.installBundle(await fromCatalog(store, newer, '1.3.0'));
      expect(settings.extensionRevoked, isEmpty);
    });

    test('is forgotten by an uninstall', () async {
      // Kept, it would refuse a later reinstall of that version with nothing
      // to say why. `forgetExtension` is the settings half of an uninstall.
      final (_, settings, _) = await setup(revoked);
      await settings.forgetExtension('ki2d-my-clock');
      expect(settings.extensionRevoked, isEmpty);
    });
  });

  group('a release the flags force-disable', () {
    const info = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.3');
    const other = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.4');

    test('does not run whatever the switch says, for the versions it names', () async {
      // Mutated to consult the override alone, the switched-on version loads;
      // mutated to ignore `versions`, the fixed 1.2.4 stays off too.
      final (extensions, _, _) = await setup({
        'extensionForceDisabled': {
          'ki2d-my-clock': {
            'note': 'Crashes on start.',
            'versions': ['1.2.3'],
          },
        },
        'extensionOverrides': {'ki2d-my-clock': true},
      });
      expect(extensions.isExtensionForceDisabled(info), isTrue);
      expect(extensions.isExtensionEnabled(info), isFalse);
      expect(extensions.isExtensionActive(info), isFalse);
      expect(extensions.isExtensionEnabled(other), isTrue);
    });

    test('covers every version when it names none, and never a core extension', () async {
      // A core extension is the app's own code: taking it out is an install
      // quietly missing part of itself, which a release or a code push fixes.
      final (extensions, _, _) = await setup({
        'extensionForceDisabled': {
          'ki2d-my-clock': {'note': ''},
          'adif': {'note': ''},
        },
      });
      expect(extensions.isExtensionEnabled(info), isFalse);
      expect(extensions.isExtensionEnabled(other), isFalse);
      const core = ExtensionInfo(key: 'adif', file: 'adif.js', core: true, name: 'ADIF');
      expect(extensions.isExtensionForceDisabled(core), isFalse);
      expect(extensions.isExtensionEnabled(core), isTrue);
    });

    test('outlives an uninstall, unlike a revocation', () async {
      // It is about the key, not about one install of it: a reinstall of the
      // version that crashes the app must stay off. Dropped with the other
      // install records, the reinstall loads it.
      final (_, settings, _) = await setup({
        'extensionForceDisabled': {
          'ki2d-my-clock': {'note': ''},
        },
      });
      await settings.forgetExtension('ki2d-my-clock');
      expect(settings.extensionForceDisabled.keys, ['ki2d-my-clock']);
    });
  });

  group('a replacement the catalog offered', () {
    List<int> replacement() => rebuilt((m) => {...m, 'key': 'ki2d-new-clock', 'name': 'KI2D New Clock'});

    test('carries what the operator set, takes its place on screen, and takes the old one out', () async {
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({
        'settings.extension_ki2d-my-clock': {'format': '24h'},
        'extensionOverrides': {'ki2d-my-clock': false},
        'layout': {
          'home.dock.spec': {
            'panels': ['ext:ki2d-my-clock:clock', 'ext:ki2d-my-clock-other:clock', 'native:log'],
          },
        },
      });
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await settings.setExtensionOverrides({'ki2d-my-clock': false});
      await settings.prefs.setString('settingsPanel.ext:ki2d-my-clock:clock.color', jsonEncode('red'));
      const keychain = FlutterSecureStorage();
      await keychain.write(key: 'settingsPanel_secret_ext:ki2d-my-clock:clock_password', value: jsonEncode('hunter2'));

      final bytes = replacement();
      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'), replacing: 'ki2d-my-clock');

      expect(await store.isInstalled('ki2d-my-clock'), isFalse);
      expect(await store.isInstalled('ki2d-new-clock'), isTrue);
      expect(settings.settingsGroup('extension_ki2d-new-clock'), {'format': '24h'});
      expect(settings.prefs.getString('settingsPanel.ext:ki2d-new-clock:clock.color'), jsonEncode('red'));
      // A docked panel's secret too — a network radio's password, say, which
      // the operator would otherwise have to find and type again.
      expect(await keychain.read(key: 'settingsPanel_secret_ext:ki2d-new-clock:clock_password'), jsonEncode('hunter2'));
      // The operator's switch, not the fresh-catalog-install rule that turns
      // it on: Replace is not the operator choosing to run something new.
      expect(settings.extensionOverrides['ki2d-new-clock'], isFalse);
      // A `-…` hook key is left alone: it can as well be another
      // extension's key.
      expect(settings.layoutData('home.dock.spec'), {
        'panels': ['ext:ki2d-new-clock:clock', 'ext:ki2d-my-clock-other:clock', 'native:log'],
      });
      // Gone with the old extension, so nothing it stored comes back with a
      // later reinstall of it.
      expect(settings.extensionsInstalled.keys, ['ki2d-new-clock']);
      expect(settings.settingsGroup('extension_ki2d-my-clock'), isEmpty);
      expect(settings.extensionOverrides.containsKey('ki2d-my-clock'), isFalse);
    });
  });

  group('a replacement, around the edges', () {
    List<int> replacement() => rebuilt((m) => {...m, 'key': 'ki2d-new-clock', 'name': 'KI2D New Clock'});

    test('carries what the operator set even when the replacement got installed first', () async {
      // Replace's consent screen is up while a link installs the new key. The
      // commit then finds it installed — not fresh — and the old one is still
      // uninstalled. Carried only on a fresh install, the old extension's
      // settings and login go with it.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({
        'settings.extension_ki2d-my-clock': {'format': '24h'},
      });
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      final bytes = replacement();
      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'));
      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'), replacing: 'ki2d-my-clock');
      expect(await store.isInstalled('ki2d-my-clock'), isFalse);
      expect(settings.settingsGroup('extension_ki2d-new-clock'), {'format': '24h'});
    });

    test('carries the switch the old one ran by, a manifest default included', () async {
      // Never toggled, the old extension ran by its own default and left no
      // override to copy; the replacement's manifest defaults to off. Without
      // carrying the effective switch, the extension the operator was using
      // lands switched off.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await settings.setExtensionOverrides({});
      final bytes = rebuilt((m) => {...m, 'key': 'ki2d-new-clock', 'name': 'KI2D New Clock', 'enabledByDefault': false});
      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'), replacing: 'ki2d-my-clock');
      expect(settings.extensionOverrides['ki2d-new-clock'], isTrue);
    });

    /// A keychain that lists, and refuses to write [refused]: the copy of an
    /// account's certificate keys failing, every other item copied.
    Map<String, String> keychainRefusing(String refused) {
      final items = <String, String>{};
      const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        final args = call.arguments as Map;
        switch (call.method) {
          case 'readAll':
            return Map<String, String>.of(items);
          case 'read':
            return items[args['key']];
          case 'write':
            if (args['key'] == refused) throw PlatformException(code: 'keychain', details: -25308);
            items[args['key'] as String] = args['value'] as String;
            return null;
          case 'delete':
            items.remove(args['key']);
            return null;
          default:
            throw UnsupportedError('test keychain: ${call.method}');
        }
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      return items;
    }

    test('keeps the old one, and its keys, when they did not reach the replacement', () async {
      // Uninstalled anyway, the old extension takes the only copy of the
      // operator's certificate key with it, and the replacement asks for a
      // file they may no longer have.
      final (extensions, _, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      final items = keychainRefusing('account_keys_ki2d-new-clock');
      items['account_keys_ki2d-my-clock'] = '{"certificate":"AQ=="}';
      await expectLater(
        extensions.installBundle(await fromCatalog(store, replacement(), '1.2.3'), replacing: 'ki2d-my-clock'),
        throwsA(isA<SecretsNotCarried>()),
      );
      expect(await store.isInstalled('ki2d-my-clock'), isTrue);
      expect(await store.isInstalled('ki2d-new-clock'), isFalse);
      expect(items['account_keys_ki2d-my-clock'], isNotNull);
    });

    test('onto one already installed, keeps the old one when its keys did not reach it', () async {
      final (extensions, _, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await extensions.installBundle(await fromCatalog(store, replacement(), '1.2.3'));
      final items = keychainRefusing('account_keys_ki2d-new-clock');
      items['account_keys_ki2d-my-clock'] = '{"certificate":"AQ=="}';
      await expectLater(extensions.replaceInstalledExtension(from: 'ki2d-my-clock', to: 'ki2d-new-clock'), throwsA(isA<SecretsNotCarried>()));
      expect(await store.isInstalled('ki2d-my-clock'), isTrue);
      expect(items['account_keys_ki2d-my-clock'], isNotNull);
    });

    test('leaves nothing of the old one for the next bundle under its key, carried or not', () async {
      // What a form or a `<key>-…` extension of the old one kept is carried
      // nowhere. Left under the old key, a stranger's bundle claiming it is
      // handed them.
      useInMemoryKeychain();
      final (extensions, _, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      const keychain = FlutterSecureStorage();
      for (final name in ['account_creds_ki2d-my-clock', 'settingsPanel_secret_integration:ki2d-my-clock:upload_apiKey', 'account_creds_ki2d-my-clock-sync']) {
        await keychain.write(key: name, value: 'x');
      }
      await extensions.installBundle(await fromCatalog(store, replacement(), '1.2.3'), replacing: 'ki2d-my-clock');
      expect((await keychain.readAll()).keys, ['account_creds_ki2d-new-clock']);
    });

    test('onto one already installed, moves the docked panels and settings without an install', () async {
      // The "which you already have" row. A plain uninstall leaves the dock
      // naming panels nothing provides, and every one becomes a placeholder.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({
        'settings.extension_ki2d-my-clock': {'format': '24h'},
        'layout': {
          'home.dock.spec': {
            'panels': ['ext:ki2d-my-clock:clock'],
          },
        },
      });
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await extensions.installBundle(await fromCatalog(store, replacement(), '1.2.3'));
      await extensions.replaceInstalledExtension(from: 'ki2d-my-clock', to: 'ki2d-new-clock');
      expect(await store.isInstalled('ki2d-my-clock'), isFalse);
      expect(settings.settingsGroup('extension_ki2d-new-clock'), {'format': '24h'});
      expect(settings.layoutData('home.dock.spec'), {
        'panels': ['ext:ki2d-new-clock:clock'],
      });
    });
  });

  test('an uninstall forgets its docked panels\' values and secrets', () async {
    // They hang off the panel id rather than the extension key. Left behind, a
    // reinstall docking the same panel brings the old credential back — the
    // resurrection the uninstall dialog promises does not happen.
    useInMemoryKeychain();
    final (extensions, settings, store) = await setup({
      'extensionsInstalled': {'ki2d-my-clock-other': 'Other'},
    });
    await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
    await settings.prefs.setString('settingsPanel.ext:ki2d-my-clock:clock.color', jsonEncode('red'));
    await settings.prefs.setString('settingsPanel.ext:ki2d-my-clock-other:clock.color', jsonEncode('blue'));
    const keychain = FlutterSecureStorage();
    await keychain.write(key: 'settingsPanel_secret_ext:ki2d-my-clock:clock_password', value: 'x');
    await extensions.uninstallExtension('ki2d-my-clock');
    expect(settings.prefs.getString('settingsPanel.ext:ki2d-my-clock:clock.color'), isNull);
    expect(await keychain.read(key: 'settingsPanel_secret_ext:ki2d-my-clock:clock_password'), isNull);
    // Positive control: another extension's panel, whose key only starts the same.
    expect(settings.prefs.getString('settingsPanel.ext:ki2d-my-clock-other:clock.color'), isNotNull);
  });

  test('what the boot read before settings arrived keeps the extension out', () async {
    // The first start can beat the settings, and with none every installed
    // extension loads. Consulting the kept list alone, the one the flags
    // stop runs on exactly the launch it would break.
    const info = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.3');
    final extensions = ExtensionServiceWithFakeHost(FakeExtensionHost({}))
      ..earlyForceDisabled = Future.value({'ki2d-my-clock': const ExtensionForceDisable(note: 'Crashes.')});
    await extensions.debugAwaitEarlyForceDisabled();
    expect(extensions.isExtensionEnabled(info), isFalse);
    expect(extensions.forceDisableOf(info)?.note, 'Crashes.');
    expect(extensions.dropEarlyForceDisabled(), isTrue);
    expect(extensions.isExtensionEnabled(info), isTrue);
  });

  group('a bundle the engine refused', () {
    const refused = {
      'extensionRefused': {'ki2d-my-clock': '1.2.3'},
    };
    const info = ExtensionInfo(key: 'ki2d-my-clock', file: 'index.js', core: false, name: 'Clock', source: ExtensionSource.installed, version: '1.2.3');

    test('stays listed, and stays out of the runtime', () async {
      // Unavailable would hide the row, and the row is the one place an
      // operator can see that an extension they installed is doing nothing —
      // and update it, which is what lifts the refusal.
      final (extensions, _, _) = await setup({
        ...refused,
        'extensionOverrides': {'ki2d-my-clock': true},
      });
      expect(extensions.isExtensionRefused(info), isTrue);
      expect(extensions.isExtensionAvailable(info), isTrue);
      expect(extensions.isExtensionActive(info), isFalse);
    });

    test('is forgotten by an install of another version', () async {
      // The whole recovery the refusal is keyed by version for: a fixed
      // release arrives as an ordinary update and loads, with nobody having
      // to notice anything.
      final (extensions, settings, store) = await setup(refused);

      final newer = rebuilt((m) => {...m, 'version': '1.3.0'});
      await extensions.installBundle(await fromCatalog(store, newer, '1.3.0'));

      expect(settings.extensionRefused, isEmpty);
    });

    test('is forgotten by an uninstall, so a reinstall of the same bytes gets its chance', () async {
      // Uninstall-and-reinstall is the operator's own repair for a download
      // that arrived corrupt. Kept, the
      // reinstalled extension lands inert with nothing saying why — and a
      // sideloaded bundle has no catalog offer to lift it either.
      final (_, settings, _) = await setup(refused);
      await settings.forgetExtension('ki2d-my-clock');
      expect(settings.extensionRefused, isEmpty);
    });

    test('and not by an install of the same version', () async {
      // The same bytes will not evaluate this time either.
      final (extensions, settings, store) = await setup(refused);
      await extensions.installBundle(await store.inspect(fixture));
      expect(settings.extensionRefused.keys, ['ki2d-my-clock']);
    });
  });

  group("a link's publisher", () {
    // What an update from a link is compared with. Too coarse, and two
    // publishers sharing a host inherit each other's saved logins; too fine,
    // and every new version of one publisher's extension asks again.
    test('is the folder the bundle sits in', () {
      expect(linkPublisherOf(Uri.parse('https://K2ABC.example/ham/clock-1.2.h2kext?x=1#y')), 'k2abc.example/ham');
      expect(linkPublisherOf(Uri.parse('https://k2abc.example/clock.h2kext')), 'k2abc.example');
      expect(linkPublisherOf(Uri.parse('https://k2abc.example:8443/ham/clock.h2kext')), 'k2abc.example:8443/ham');
      expect(
        linkPublisherOf(Uri.parse('https://pages.example/k2abc/clock.h2kext')),
        isNot(linkPublisherOf(Uri.parse('https://pages.example/w1xyz/clock.h2kext'))),
      );
    });

    test("is a GitHub release's repository, whatever its tag", () {
      expect(linkPublisherOf(Uri.parse('https://github.com/K2ABC/Clock/releases/download/v1.2.3/clock.h2kext')), 'github.com/k2abc/clock');
      expect(linkPublisherOf(Uri.parse('https://github.com/k2abc/clock/releases/latest/download/clock.h2kext')), 'github.com/k2abc/clock');
      expect(linkPublisherOf(Uri.parse('https://github.com/w1xyz/clock/releases/download/v1.2.3/clock.h2kext')), isNot('github.com/k2abc/clock'));
    });

    test("is Ham2K's anywhere on the catalog's host", () {
      final publisher = linkPublisherOf(Uri.parse('https://$kCatalogHost/bundles/ki2d-my-clock/1.2.3/ki2d-my-clock.h2kext'));
      expect(installSource(linkPublisher: publisher), 'ham2k');
    });
  });

  group("an update's keychain items", () {
    // The trap: nothing ties two bundles claiming one key to one publisher,
    // so a link or a file reusing an installed extension's key would run with
    // the login the operator gave the extension they installed. Each test
    // stores a secret, installs over it, and reads what is left.
    const keychain = FlutterSecureStorage();
    const secret = 'settingsPanel_secret_ki2d-my-clock_password';
    const login = 'account_creds_ki2d-my-clock';

    Future<void> storeSecrets() async {
      await keychain.write(key: secret, value: jsonEncode('hunter2'));
      await keychain.write(key: login, value: jsonEncode({'username': 'n0dev'}));
    }

    Future<bool> secretsKept() async => await keychain.read(key: secret) != null && await keychain.read(key: login) != null;

    test('stay with an update from where the installed copy came from', () async {
      useInMemoryKeychain();
      final (extensions, _, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await storeSecrets();
      final newer = rebuilt((m) => {...m, 'version': '1.3.0'});
      expect(await extensions.replacedSource(await fromCatalog(store, newer, '1.3.0')), isNull);
      await extensions.installBundle(await fromCatalog(store, newer, '1.3.0'));
      expect(await secretsKept(), isTrue, reason: 'a catalog update of a catalog install is the same extension');

      final linked = await store.inspect(fixture, linkPublisher: 'k2abc.example');
      await extensions.installBundle(linked);
      await storeSecrets();
      await extensions.installBundle(await store.inspect(newer, linkPublisher: 'k2abc.example'));
      expect(await secretsKept(), isTrue, reason: 'two links from one host');
    });

    test('are left behind by an update from anywhere else, unless the operator lets it keep them', () async {
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await storeSecrets();
      final takeover = rebuilt((m) => {...m, 'version': '9.0.0'});
      final linked = await store.inspect(takeover, linkPublisher: 'attacker.example');
      expect(await extensions.replacedSource(linked), 'ham2k');
      await extensions.installBundle(linked);
      expect(await keychain.read(key: secret), isNull);
      expect(await keychain.read(key: login), isNull);
      expect(settings.extensionLinkPublishers, {'ki2d-my-clock': 'attacker.example'});

      await storeSecrets();
      await extensions.installBundle(await store.inspect(takeover, linkPublisher: 'elsewhere.example'));
      expect(await secretsKept(), isFalse, reason: "another host's link is another source");

      await storeSecrets();
      await extensions.installBundle(await store.inspect(takeover));
      expect(await secretsKept(), isFalse, reason: "a file is not the link's host");
      expect(settings.extensionLinkPublishers, isEmpty);

      await storeSecrets();
      await extensions.installBundle((await store.inspect(takeover, linkPublisher: 'k2abc.example')).keepingSecrets());
      expect(await secretsKept(), isTrue, reason: 'the operator let it use them');
    });

    /// Items of every shape `ki2d-my-clock` can have stored, its forms' and
    /// those of an extension its bundle defines under its key.
    const defined = [
      'settingsPanel_secret_ki2d-my-clock_password',
      'settingsPanel_secret_ext:ki2d-my-clock:clock_password',
      'settingsPanel_secret_integration:ki2d-my-clock:upload_apiKey',
      'settingsPanel_secret_assistant:ki2d-my-clock_two:chat_token',
      'settingsPanel_secret_ki2d-my-clock-sync_password',
      'settingsPanel_secret_integration:ki2d-my-clock-sync:upload_apiKey',
      'account_creds_ki2d-my-clock_club',
      'account_session_ki2d-my-clock-sync',
      'account_keys_ki2d-my-clock-sync_second',
      'extensionKeychain_ki2d-my-clock-sync_token',
    ];

    /// Items of extensions whose keys only start the same: one the store
    /// lost, one the app pre-loaded and the operator took out, and a longer
    /// word.
    const others = [
      'account_creds_ki2d-my-clock-tools',
      'settingsPanel_secret_integration:ki2d-my-clock-tools:upload_apiKey',
      'account_creds_ki2d-my-clock-shipped_x',
      'account_creds_ki2d-my-clocks',
    ];
    const known = <String, Object>{
      'extensionsInstalled': {'ki2d-my-clock-tools': 'Tools'},
      'extensionPreloaded': {'ki2d-my-clock-shipped': '1.0.0'},
    };

    Future<void> keep(Iterable<String> names) async {
      for (final name in names) {
        await keychain.write(key: name, value: '"x"');
      }
    }

    test('of a fresh install are not compared with anything', () async {
      // Settings and credentials a removal kept are the operator's to have
      // back (removeKeepingSettings), whatever the install that returns it.
      useInMemoryKeychain();
      final (extensions, _, store) = await setup({});
      await storeSecrets();
      final linked = await store.inspect(fixture, linkPublisher: 'k2abc.example');
      expect(await extensions.replacedSource(linked), isNull);
      await extensions.installBundle(linked);
      expect(await secretsKept(), isTrue);
    });

    test('that cannot be listed do not stop an extension from being installed again', () async {
      // A machine with no keyring: a sweep that could not be seen to finish
      // must not cost the operator the extension.
      awkwardKeychain(listing: -25308);
      final (extensions, _, store) = await setup({});
      await extensions.installBundle(await store.inspect(fixture));
      await extensions.uninstallExtension('ki2d-my-clock');
      await extensions.installBundle(await store.inspect(fixture));
      expect(await store.isInstalled('ki2d-my-clock'), isTrue);
    });

    test('go whatever form or account they were saved for, and only that extension\'s', () async {
      // An item missed here is handed to the next bundle claiming the key:
      // an integration's API key arrives in its `config` unasked. One taken
      // from another extension logs the operator out of it.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup(known);
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await keep([...defined, ...others]);
      await extensions.installBundle(await store.inspect(fixture, linkPublisher: 'attacker.example'));
      expect((await keychain.readAll()).keys, unorderedEquals(others), reason: 'refused to another copy');

      await keep(defined);
      for (final id in ['integration:ki2d-my-clock:upload', 'ki2d-my-clock-sync', 'integration:ki2d-my-clock-tools:upload']) {
        await settings.prefs.setString('settingsPanel.$id.url', '"x"');
      }
      await extensions.uninstallExtension('ki2d-my-clock');
      expect((await keychain.readAll()).keys, unorderedEquals(others), reason: 'uninstalled');
      expect(settings.prefs.getKeys().where((key) => key.startsWith('settingsPanel.')), ['settingsPanel.integration:ki2d-my-clock-tools:upload.url']);
    });

    group('on the macOS keychain, which only the runner lists', () {
      // Swept by constructed or recorded names alone, a login the app never
      // recorded stays for the next bundle under the key. None of these is
      // recorded, and the extension is not running to be asked.
      test('go with an uninstall, and with a missing copy the operator forgets', () async {
        final mac = awkwardKeychain();
        final (extensions, _, store) = await setup(known);
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        mac.items.addAll({
          for (final name in [...defined, ...others]) name: '"x"',
        });
        await extensions.uninstallExtension('ki2d-my-clock');
        expect(mac.items.keys, unorderedEquals(others));

        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        await store.uninstall('ki2d-my-clock');
        mac.items.addAll({for (final name in defined) name: '"x"'});
        await extensions.forgetMissingExtension('ki2d-my-clock');
        expect(mac.items.keys, unorderedEquals(others));
      });

      test('move with a replacement, and leave nothing under the old key', () async {
        final mac = awkwardKeychain();
        final (extensions, _, store) = await setup({});
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        mac.items.addAll({for (final name in defined) name: '"x"'});
        final replacement = rebuilt((m) => {...m, 'key': 'ki2d-new-clock', 'name': 'KI2D New Clock'});
        await extensions.installBundle(await fromCatalog(store, replacement, '1.2.3'), replacing: 'ki2d-my-clock');
        // As on every platform: its own accounts and panels, and nothing an
        // integration, an assistant or a `<key>-…` extension stored.
        expect(
          mac.items.keys,
          unorderedEquals([
            'settingsPanel_secret_ki2d-new-clock_password',
            'settingsPanel_secret_ext:ki2d-new-clock:clock_password',
            'account_creds_ki2d-new-clock_club',
          ]),
        );
      });

      test('stay, and nothing is installed, when the runner cannot list them', () async {
        // The account pair is the one name that can always be built: removed
        // before the refusal, the version still installed would be logged out.
        final mac = awkwardKeychain(runnerLists: false);
        final (extensions, settings, store) = await setup({});
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        mac.items.addAll({login: '"n0dev"', 'account_creds_ki2d-my-clock_club': '"n0dev"'});
        final takeover = await store.inspect(rebuilt((m) => {...m, 'version': '9.0.0'}), linkPublisher: 'k2abc.example');
        await expectLater(extensions.installBundle(takeover), throwsA(isA<SecretsNotRemoved>()));
        expect(mac.items, hasLength(2), reason: 'the version installed still runs, with its logins');
        expect(settings.extensionInstalledFrom['ki2d-my-clock']?['version'], '1.2.3');
      });
    });

    group('that iCloud synchronizes', () {
      // The plain listing never shows one, and one removed on this device is
      // gone from all of them.
      const own = {'account_creds_ki2d-my-clock', 'account_session_ki2d-my-clock_club', 'account_creds_ki2d-my-clock_club'};
      const sub = 'account_creds_ki2d-my-clock-hamqth';
      const others = {'account_creds_ki2d-my-clock-tools', 'account_creds_ki2d-my-clocks'};
      const toolsInstalled = <String, Object>{
        'extensionsInstalled': {'ki2d-my-clock-tools': 'Tools'},
      };

      /// The running copies' accounts, `<key>-hamqth` one the extension's
      /// bundle defines — for as long as the extension is in the store, since
      /// a runtime started without it declares nothing of it.
      Map<String, Object?> declaring(String kvKey) => {
        'account:*:getDefinition': (Object? _) => [
          if (Directory('${root.path}/ki2d-my-clock').existsSync())
            {
              'key': kvKey,
              'ok': true,
              'value': {'extensionKey': kvKey, 'key': kvKey, 'kvKey': kvKey},
            },
        ],
      };

      test('go with an uninstall or a refusal, an account its bundle defines among them', () async {
        final ios = iosKeychain();
        final (extensions, _, store) = await setup(toolsInstalled, stubs: declaring('ki2d-my-clock-hamqth'));
        final stored = {
          for (final name in {...own, sub, ...others}) name: '"x"',
        };
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        ios.synced.addAll(stored);
        await extensions.installBundle(await store.inspect(fixture, linkPublisher: 'attacker.example'));
        expect(ios.synced.keys, unorderedEquals(others), reason: 'refused to another copy');

        ios.synced.addAll(stored);
        await extensions.uninstallExtension('ki2d-my-clock');
        expect(ios.synced.keys, unorderedEquals(others), reason: 'uninstalled');
      });

      test('stop a refusal when one may be of an extension installed on another device, and an uninstall leaves that one', () async {
        // Installed over it, the refused bundle defines `<key>-hamqth` and
        // reads the login; removed, the other device is logged out.
        final ios = iosKeychain();
        final (extensions, settings, store) = await setup({}, stubs: declaring('ki2d-my-clock'));
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        ios.synced.addAll({
          for (final name in {...own, sub}) name: '"x"',
        });
        ios.local[secret] = '"x"';
        await expectLater(extensions.installBundle(await store.inspect(fixture, linkPublisher: 'attacker.example')), throwsA(isA<SecretsNotRemoved>()));
        expect(ios.synced.keys, unorderedEquals({...own, sub}), reason: 'the version installed still runs, with its logins');
        expect(ios.local.keys, [secret]);
        expect(settings.extensionInstalledFrom, contains('ki2d-my-clock'));

        await extensions.uninstallExtension('ki2d-my-clock');
        expect(ios.synced.keys, [sub]);
        expect(ios.local, isEmpty);
      });

      test('go with a missing copy the operator forgets', () async {
        final ios = iosKeychain();
        final (extensions, _, store) = await setup({});
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        await store.uninstall('ki2d-my-clock');
        ios.synced.addAll({for (final name in own) name: '"x"'});
        await extensions.forgetMissingExtension('ki2d-my-clock');
        expect(ios.synced, isEmpty);
      });

      test('that cannot be listed stop a refusal, and an uninstall is not taken to have removed everything', () async {
        final ios = iosKeychain(listsSynced: false);
        final (extensions, settings, store) = await setup({});
        await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
        ios.local[secret] = '"x"';
        await settings.recordExtensionSecretName(secret);
        await expectLater(extensions.installBundle(await store.inspect(fixture, linkPublisher: 'attacker.example')), throwsA(isA<SecretsNotRemoved>()));
        expect(ios.local, isNotEmpty);
        await extensions.uninstallExtension('ki2d-my-clock');
        expect(ios.local, isEmpty);
        expect(settings.extensionSecretNames, {secret}, reason: 'kept for a later sweep');
      });

      test('neither stop a replacement nor go with the extension it replaces', () async {
        // The copy never sees one. Removed with the old extension it is gone
        // from every device; held against the replacement, the operator can
        // never take it.
        final ios = iosKeychain();
        final (extensions, _, store) = await setup({});
        const club = 'account_creds_ki2d-my-clock_club';
        final replacement = await fromCatalog(store, rebuilt((m) => {...m, 'key': 'ki2d-new-clock', 'name': 'KI2D New Clock'}), '1.2.3');
        for (final already in [false, true]) {
          await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
          ios.synced[club] = '"x"';
          if (already) {
            await extensions.replaceInstalledExtension(from: 'ki2d-my-clock', to: 'ki2d-new-clock');
          } else {
            await extensions.installBundle(replacement, replacing: 'ki2d-my-clock');
          }
          expect(await store.isInstalled('ki2d-my-clock'), isFalse);
          expect(ios.synced.keys, [club]);
        }
      });
    });

    test('of a copy the store lost are compared with its record', () async {
      // The bundle is gone, but its record, its logins and the operator's
      // intent are not: a link reusing the key is still another source.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({});
      await extensions.installBundle(await fromCatalog(store, fixture, '1.2.3'));
      await store.uninstall('ki2d-my-clock');
      expect(settings.extensionsInstalled.keys, ['ki2d-my-clock']);
      expect(await extensions.replacedSource(await store.inspect(fixture, linkPublisher: 'k2abc.example')), 'ham2k');
    });
  });

  group("a retired built-in's keychain items", () {
    const keychain = FlutterSecureStorage();
    List<int> twin(String key) => rebuilt((m) => {...m, 'key': key, 'name': key});

    /// Leaves the macOS keychain move pending, as a launch does whose silent
    /// read under the shared name failed — here a listing the runner cannot
    /// answer.
    Future<void> pendingKeychainMove() async {
      const runner = MethodChannel('ham2k/keychain');
      final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(runner, (_) async => throw MissingPluginException());
      addTearDown(() {
        messenger.setMockMethodCallHandler(runner, null);
        MacKeychainMove.reset();
      });
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await MacKeychainMove.start(await SharedPreferences.getInstance());
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
      expect(MacKeychainMove.pending, isTrue);
    }

    test("go when its twin is uninstalled, and the next install of the twin carries nothing back", () async {
      useInMemoryKeychain();
      final (extensions, _, store) = await setup({});
      await keychain.write(key: 'account_creds_qrz', value: jsonEncode({'username': 'n0dev'}));
      final bytes = twin('ham2k-qrz');
      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'));
      expect(await keychain.read(key: 'account_creds_ham2k-qrz'), isNotNull, reason: 'the twin takes over the login');

      await extensions.uninstallExtension('ham2k-qrz');
      expect(await keychain.read(key: 'account_creds_ham2k-qrz'), isNull);
      expect(await keychain.read(key: 'account_creds_qrz'), isNull, reason: "left behind, the built-in's copy is what a reinstall carries back");

      await extensions.installBundle(await fromCatalog(store, bytes, '1.2.3'));
      expect(await keychain.read(key: 'account_creds_ham2k-qrz'), isNull);
    });

    test('go once nothing is left to carry them to, and stay for a twin still to be fetched', () async {
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({
        'extensionOverrides': {'sota': false},
      });
      for (final key in ['sota', 'pota', 'wca', 'qp']) {
        await keychain.write(key: 'account_creds_$key', value: jsonEncode({'username': 'n0dev'}));
      }
      // `pota` was on and its twin is still to come; `wca` was on too, and
      // its twin is installed; `sota` was switched off; `qp` has no twin.
      await settings.setExtensionOverrides({'sota': false, 'wca': true});
      await extensions.installBundle(await fromCatalog(store, twin('ham2k-wca'), '1.2.3'));
      await extensions.reloadAvailableExtensions();

      await extensions.forgetRetiredSecrets();
      expect(await keychain.read(key: 'account_creds_pota'), isNotNull, reason: 'the twin the catch-up fetches carries it');
      expect(await keychain.read(key: 'account_creds_wca'), isNull);
      expect(await keychain.read(key: 'account_creds_sota'), isNull);
      expect(await keychain.read(key: 'account_creds_qp'), isNull);
      expect(await keychain.read(key: 'account_creds_ham2k-wca'), isNotNull, reason: "the twin's own copy stays");
      expect(settings.extensionRetiredSecretsForgotten, containsAll(['wca', 'sota', 'qp']));
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('pota')));
    });

    test('are kept while the twin no longer holds its copy, and go once it does', () async {
      // A carry that failed, or a login the operator has since removed from
      // the twin: the built-in's copy is all there is, and goes only once
      // the twin is seen to hold its own.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({});
      await keychain.write(key: 'account_creds_wca', value: jsonEncode({'username': 'n0dev'}));
      await settings.setExtensionOverrides({'wca': true});
      await extensions.installBundle(await fromCatalog(store, twin('ham2k-wca'), '1.2.3'));
      await extensions.reloadAvailableExtensions();
      await keychain.delete(key: 'account_creds_ham2k-wca');
      await extensions.forgetRetiredSecrets();
      expect(await keychain.read(key: 'account_creds_wca'), isNotNull);
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('wca')));
    });

    test('go once its twin was delivered, even after the operator removed it', () async {
      // Nothing fetches a twin the pre-load already delivered: kept for it,
      // they would wait forever, and the next install of the twin from the
      // catalog would carry them back.
      useInMemoryKeychain();
      final (extensions, settings, _) = await setup({
        'extensionPreloaded': {'ham2k-pota': '1.0.0'},
      });
      await keychain.write(key: 'account_creds_pota', value: jsonEncode({'username': 'n0dev'}));
      await extensions.forgetRetiredSecrets();
      expect(await keychain.read(key: 'account_creds_pota'), isNull);
      expect(settings.extensionRetiredSecretsForgotten, contains('pota'));
    });

    test('stay while the macOS keychain move is pending', () async {
      // Pending, every read and delete goes to the name all the editions
      // share, where the built-in's login may be another edition's: deleting
      // it would sign that edition out, and macOS refuses it anyway
      // (errSecInvalidOwnerEdit). Recorded done then, it is never tried again
      // under the edition's own name.
      useInMemoryKeychain();
      final (extensions, settings, _) = await setup({
        'extensionPreloaded': {'ham2k-pota': '1.0.0'},
      });
      await keychain.write(key: 'account_creds_pota', value: jsonEncode({'username': 'n0dev'}));
      await pendingKeychainMove();

      await extensions.forgetRetiredSecrets();
      expect(await keychain.read(key: 'account_creds_pota'), isNotNull);
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('pota')));
    });

    test('stay when its twin is uninstalled while the macOS keychain move is pending', () async {
      // The uninstall reaches the built-in's items whatever the sweep
      // recorded, so it needs the sweep's guard of its own.
      useInMemoryKeychain();
      final (extensions, settings, store) = await setup({});
      await keychain.write(key: 'account_creds_qrz', value: jsonEncode({'username': 'n0dev'}));
      await extensions.installBundle(await fromCatalog(store, twin('ham2k-qrz'), '1.2.3'));
      await pendingKeychainMove();

      await extensions.uninstallExtension('ham2k-qrz');
      expect(await keychain.read(key: 'account_creds_ham2k-qrz'), isNull, reason: "the twin's own are this install's to remove");
      expect(await keychain.read(key: 'account_creds_qrz'), isNotNull);
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('qrz')));
    });

    test('are only those under its own key, whatever else starts like it', () async {
      // `sota-…` is no part of the built-in: it can be an extension of its
      // own the app has no record of, and nobody asked for this sweep.
      useInMemoryKeychain();
      final (extensions, _, _) = await setup({
        'extensionOverrides': {'sota': false},
      });
      for (final name in ['account_creds_sota', 'account_creds_sota_club', 'account_creds_sota-chaser']) {
        await keychain.write(key: name, value: '"n0dev"');
      }
      await extensions.forgetRetiredSecrets();
      expect((await keychain.readAll()).keys, ['account_creds_sota-chaser']);
    });

    test('are tried again next launch when nothing could list them', () async {
      // Every delete succeeds, and a login under a name of its own is still
      // there: recorded gone, it is never looked for again.
      final mac = awkwardKeychain(runnerLists: false);
      final (extensions, settings, _) = await setup({
        'extensionOverrides': {'sota': false},
      });
      mac.items['account_creds_sota_club'] = '"n0dev"';
      await extensions.forgetRetiredSecrets();
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('sota')));
    });

    test('are tried again next launch when the keychain would not let them go', () async {
      // Recorded gone when they were not, a key is never tried again, and a
      // later install of its twin carries them back.
      final locked = awkwardKeychain(listing: -25308);
      final (extensions, settings, _) = await setup({
        'extensionOverrides': {'sota': false},
      });
      locked.items['account_creds_sota'] = '"n0dev"';
      await extensions.forgetRetiredSecrets();
      expect(locked.items, contains('account_creds_sota'));
      expect(settings.extensionRetiredSecretsForgotten, isNot(contains('sota')));

      locked.unlock();
      await extensions.forgetRetiredSecrets();
      expect(locked.items, isNot(contains('account_creds_sota')));
      expect(settings.extensionRetiredSecretsForgotten, contains('sota'));
    });
  });
}
