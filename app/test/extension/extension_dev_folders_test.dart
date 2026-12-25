// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A folder with a manifest.json and an index.js written by hand, linked in
// Developer settings (docs/extensions/plain-scripts.md). The app is the only
// build that file ever gets, so these hold what a build would have: the
// script runs with an SDK, a mistake in it is said in words and costs only
// that extension, and what Export writes installs anywhere as an ordinary
// bundle.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/dev_folders/extension_dev_folders.dart';
import 'package:ham2k_logger/services/extensions/dev_folders/folder_access.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

const _key = 'ki2d-by-hand';

String _script(String answer) =>
    '''
import { defineExtension, host } from "@ham2k/extension-sdk"
import manifest from "./manifest.json"

let calls = 0

defineExtension({
  key: manifest.key,
  name: manifest.name,
  version: manifest.version,
  onActivation(api) {
    api.registerHook("bench", {
      key: manifest.key,
      hook: {
        async answer() { return "$answer" },
        async count() { return ++calls },
        async remember(args) { await host.kvSet("note", args.note); return await host.kvGet("note") },
      },
    })
  },
})
''';

Map<String, dynamic> _manifest({String key = _key, String version = '1.0.0'}) => {
  'key': key,
  'name': 'By Hand',
  'version': version,
  'description': 'An extension nobody built',
  'api': kExtensionApiVersion,
};

/// Stands in for the platform: no bookmark is asked of macOS, and what it
/// was asked to open is on record.
class _Access extends FolderAccess {
  final opened = <String>[];
  final closed = <String>[];

  @override
  Future<String?> remember(String path) async => 'bookmark-of:$path';

  @override
  Future<String> open(String path, {String? bookmark}) async {
    opened.add('$path via $bookmark');
    return path;
  }

  @override
  Future<void> close(String path) async => closed.add(path);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late SettingsService settings;
  late Directory dir;
  late StreamController<void> changes;
  late _Access access;

  ExtensionDevFolders service() {
    final folders = ExtensionDevFolders(
      extensions: extensions,
      settings: settings,
      access: access,
      sdkSource: () => File('assets/extensions/sdk.js').readAsString(),
      kernelSource: () => File('assets/extensions/kernel.js').readAsString(),
      changes: (_) => changes.stream,
      settle: Duration.zero,
    );
    addTearDown(folders.dispose);
    return folders;
  }

  void write({String? script, Map<String, dynamic>? manifest}) {
    if (manifest != null) File('${dir.path}/manifest.json').writeAsStringSync(jsonEncode(manifest));
    if (script != null) File('${dir.path}/index.js').writeAsStringSync(script);
  }

  Future<Object?> ask(String method, [Map<String, dynamic> args = const {}]) =>
      extensions.host!.invokeHook('bench', key: _key, method: method, args: args, timeout: const Duration(seconds: 10));

  /// A change in the folder, and the service's word that it dealt with it.
  Future<void> saved(ExtensionDevFolders folders) async {
    final told = Completer<void>();
    void listener() => told.isCompleted ? null : told.complete();
    folders.addListener(listener);
    changes.add(null);
    await told.future.timeout(const Duration(seconds: 30));
    folders.removeListener(listener);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = await SettingsService.load();
    await settings.setDeveloperMode(true);
    extensions = ExtensionService()..settings = settings;
    prepareExtensionServiceForTest(extensions);
    await extensions.start();
    dir = Directory.systemTemp.createTempSync('halo-ext-folder');
    addTearDown(() => dir.deleteSync(recursive: true));
    changes = StreamController<void>.broadcast();
    access = _Access();
    write(script: _script('first'), manifest: _manifest());
  });

  group('a linked folder', () {
    test('runs its hand-written index.js with the app\'s SDK as its own', () async {
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      expect(folder.error, isNull);
      expect(folder.loaded?.key, _key);
      expect(
        await ask('remember', {'note': 'kept'}),
        'kept',
        reason: 'host.kvSet reached the host as this extension, though no build put an SDK in its index.js',
      );
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('runs only while Developer Mode is on', () async {
      // The gate is the service's, not the settings pane's: a link made once
      // must not keep running code after the operator leaves Developer Mode.
      await settings.setDeveloperMode(false);
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);
      expect(folder.loaded, isNull);
      expect(extensions.isDevExtension(_key), isFalse);

      await settings.setDeveloperMode(true);
      await folders.reload(folder);
      expect(extensions.isDevExtension(_key), isTrue);

      await settings.setDeveloperMode(false);
      await folders.unlink(folder);
      expect(extensions.isDevExtension(_key), isFalse, reason: 'leaving Developer Mode stopped the extension before the unlink');
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('is reloaded when its files change', () async {
      final folders = service();
      await folders.start();
      await folders.link(dir.path);
      expect(await ask('answer'), 'first');

      write(script: _script('second'));
      await saved(folders);

      expect(await ask('answer'), 'second');
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('a mistake in a save is said, and what ran before keeps running', () async {
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      expect(await ask('count'), 1);

      final broken = '${_script('broken')}\n}}} not javascript';
      write(script: broken);
      await saved(folders);

      final line = broken.split('\n').indexWhere((l) => l.startsWith('}}}')) + 1;
      expect(folder.error, allOf(contains('SyntaxError'), contains('index.js line $line')), reason: 'the line is the one in the file the author has open');
      expect(await ask('answer'), 'first');
      expect(await ask('count'), 2, reason: 'the running extension was not touched: evaluating it again would start its count over');

      // The trap: the service keeps the source it was last handed and every
      // start evaluates it. Left holding the broken one, the next restart —
      // any install, any settings change that needs one — stops at it and
      // takes every extension down.
      await extensions.restartRuntime(fresh: true);
      expect(extensions.ready, isTrue);
      expect(await ask('answer'), 'first');
    }, timeout: const Timeout(Duration(seconds: 90)));

    test('a watch that ends is said, and Reload watches the folder again', () async {
      // The trap: the dead subscription kept as though it were live. Nothing
      // then reads a later save, and the row still says the extension loaded.
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      final told = Completer<void>();
      void listener() => told.isCompleted ? null : told.complete();
      folders.addListener(listener);
      await changes.close();
      await told.future.timeout(const Duration(seconds: 30));
      folders.removeListener(listener);
      expect(folder.error, contains('stopped watching'));
      expect(await ask('answer'), 'first', reason: 'losing the watch stops nothing that runs');

      changes = StreamController<void>.broadcast();
      await folders.reload(folder);
      expect(folder.error, isNull);

      write(script: _script('second'));
      await saved(folders);
      expect(await ask('answer'), 'second', reason: 'a save after Reload is read: the folder is watched again');
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('a save that takes a key the app refuses changes nothing that runs', () async {
      // The trap: backing out of a key that was never applied. The refusal
      // comes before anything changes, so undoing it dropped the one thing
      // that was running, under the folder's earlier key.
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      const taken = 'ki2d-taken';
      final other = _script('other');
      await extensions.setDevBundles({
        taken: (
          source: assemblePlainScript(
            other,
            sdkSource: File('assets/extensions/sdk.js').readAsStringSync(),
            manifest: _manifest(key: taken),
          ),
          info: ExtensionInfo.fromJson({..._manifest(key: taken), 'file': 'index.js', 'core': false, 'source': 'dev'}),
        ),
      }, server: 'another dev server');
      expect(await ask('count'), 1);

      write(manifest: _manifest(key: taken));
      await saved(folders);

      expect(folder.error, contains('already served by another dev server'));
      expect(folder.loaded?.key, _key);
      expect(extensions.isDevExtension(_key), isTrue);
      expect(await ask('answer'), 'first');
      expect(await ask('count'), 2, reason: 'nothing was restarted to get back to it: the refusal came before anything was tried');
    }, timeout: const Timeout(Duration(seconds: 90)));

    test('unlinking drops whatever the folder serves, whatever its own record says', () async {
      // The trap: trusting the folder's record of what it loaded. A load
      // whose back-out also failed leaves the service holding the key with
      // no record of it, and code skipped on that record keeps running with
      // Developer Mode off, loaded again at every restart of the runtime.
      write(script: '${_script('broken')}\n}}} not javascript');
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);
      expect(folder.loaded, isNull);

      // The disagreement, made by hand: the service serves the key for this
      // folder (`folder:<path>` names it there) and the record has nothing.
      await extensions.setDevBundles({
        _key: (
          source: assemblePlainScript(_script('left behind'), sdkSource: File('assets/extensions/sdk.js').readAsStringSync(), manifest: _manifest()),
          info: ExtensionInfo.fromJson({..._manifest(), 'file': 'index.js', 'core': false, 'source': 'dev'}),
        ),
      }, server: 'folder:${dir.path}');
      expect(await ask('answer'), 'left behind');

      await folders.unlink(folder);
      expect(extensions.isDevExtension(_key), isFalse);
    }, timeout: const Timeout(Duration(seconds: 90)));

    test('one that will not evaluate when linked costs nothing else its start', () async {
      write(script: '${_script('broken')}\n}}} not javascript');
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      expect(folder.error, contains('does not run'));
      expect(folder.loaded, isNull);
      expect(extensions.ready, isTrue, reason: 'the runtime came back without the folder\'s extension');
      expect(extensions.isDevExtension(_key), isFalse);

      write(script: _script('fixed'));
      await saved(folders);
      expect(folder.error, isNull);
      expect(await ask('answer'), 'fixed');
    }, timeout: const Timeout(Duration(seconds: 90)));

    test('says what the app will not serve an import of, in words for its author', () async {
      write(script: 'import { helper } from "./helper.js"\n');
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      expect(folder.error, contains('one file'));
      expect(folder.loaded, isNull);
    });

    test('is held to the checks an install makes', () async {
      write(manifest: {..._manifest(), 'api': kExtensionApiVersion + 1});
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      expect(folder.error, contains('newer version of this app'));
    });

    test('stays linked across a restart, opened by what the platform gave for it', () async {
      final first = service();
      await first.start();
      await first.link(dir.path);
      await first.closeForExit();

      access = _Access();
      final second = service();
      expect(second.folders.single.path, dir.path);
      await second.start();

      expect(access.opened, ['${dir.path} via bookmark-of:${dir.path}'], reason: 'a sandboxed macOS build reaches the folder again only through its bookmark');
      expect(second.folders.single.loaded?.key, _key);
    }, timeout: const Timeout(Duration(seconds: 60)));
  });

  group('the export of a linked folder', () {
    test('installs as an ordinary bundle, with Developer Mode off, and runs', () async {
      Directory('${dir.path}/assets').createSync();
      File('${dir.path}/assets/icon.svg').writeAsStringSync('<svg/>');
      File('${dir.path}/assets/.DS_Store').writeAsStringSync('finder');
      File('${dir.path}/NOTES.md').writeAsStringSync('mine');
      final folders = service();
      await folders.start();
      final folder = await folders.link(dir.path);

      final built = await folders.export(folder);
      expect(built.filename, '$_key-1.0.0.h2kext');
      expect(
        ZipDecoder().decodeBytes(built.bytes).files.map((f) => f.name),
        unorderedEquals(['manifest.json', 'index.js', 'assets/icon.svg']),
        reason: 'the author\'s other files, and what a desktop leaves in a folder, are not part of the extension',
      );
      expect(isPlainScript(built.source), isFalse, reason: 'the export is a script any app evaluates as it is');

      // What the extension tools' packer and the catalog hold a bundle to:
      // every library it takes from the app is one its manifest declares.
      // The author wrote none of these, so the export has to.
      final declared = (built.bundle.manifest['sharedDependencies'] as Map?) ?? const {};
      final taken = RegExp(r"""sharedModules\s*\[\s*["']([^"']+)["']\s*\]""").allMatches(built.source).map((m) => m[1]).toSet();
      expect(taken, isNotEmpty);
      expect(declared.keys.toSet(), containsAll(taken));
      expect(jsonDecode(File('${dir.path}/manifest.json').readAsStringSync()), _manifest(), reason: 'the folder\'s own file is the author\'s');

      // Another device: nothing linked, Developer Mode never on.
      await folders.unlink(folder);
      await settings.setDeveloperMode(false);
      await extensions.installBundle(await extensions.installed!.inspect(built.bytes));
      await settings.setExtensionOverrides({_key: true});
      await extensions.reloadAvailableExtensions();
      await extensions.restartRuntime(fresh: true);

      expect(await ask('remember', {'note': 'kept'}), 'kept');
    }, timeout: const Timeout(Duration(seconds: 90)));
  });

  test('a hand-written index.js zipped as it is is refused at install, with where to take it', () async {
    final manifest = utf8.encode(jsonEncode(_manifest()));
    final source = utf8.encode(_script('zipped'));
    final bytes = ZipEncoder().encode(
      Archive()
        ..addFile(ArchiveFile(kManifestEntry, manifest.length, manifest))
        ..addFile(ArchiveFile(kBundleEntry, source.length, source)),
    );

    await expectLater(
      extensions.installed!.inspect(bytes),
      throwsA(isA<BundleException>().having((e) => e.message, 'message', allOf(contains('written by hand'), contains('Settings › Developer')))),
    );
  });
}
