// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Extension folders (docs/extensions/plain-scripts.md): a folder on this
// computer holding a `manifest.json` and an `index.js`, which the operator
// links in Developer settings. The app runs the extension from it, reloads it
// when its files change, and exports it as the `.h2kext` any device installs.
// An `index.js` written by hand, with its `import` lines, is given the app's
// own SDK here: no build, and nothing to install to write one.
//
// A linked folder is a dev source, beside the dev server and the dev link,
// and serves through the same seam (ExtensionService.setDevBundles): it runs
// only while Developer Mode is on, and in a release build never in place of
// an extension the app already has.
//
// Unlike a dev link's allow, a link is kept across launches. What it names is
// a folder the operator chose in the system's own picker and can see listed
// in Developer settings, not a process that asked; and nothing is fetched.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:halo_core/halo_core.dart' show nowLocal;
import 'package:halo_extension_host/halo_extension_host.dart'
    show ExtensionBundle, ExtensionHost, ExtensionHostException, PlainScriptException, assemblePlainScript, isPlainScript, plainScriptManifest;
import 'package:path/path.dart' as p;

import '../../settings_service.dart';
import '../extension_service.dart';
import '../installed_extensions.dart';
import 'folder_access.dart';

/// Why a folder is not running, in words for its author.
class ExtensionFolderException implements Exception {
  const ExtensionFolderException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// A folder made into the bundle it exports as.
class BuiltExtensionFolder {
  const BuiltExtensionFolder({required this.bytes, required this.bundle, required this.source});

  /// The `.h2kext`: what Export writes, and what [bundle] was read from.
  final Uint8List bytes;

  /// [bytes] as the install checks read them.
  final InspectedBundle bundle;

  /// The bundle's `index.js`: the script the engine evaluates.
  final String source;

  String get filename => '${bundle.key}-${bundle.version}.h2kext';
}

/// Builds the bundle the folder at [path] exports as, and holds it to every
/// check an install makes ([InstalledExtensions.inspect]) — so a folder that
/// runs here is one whose export installs.
///
/// The bundle holds the folder's `manifest.json`, its `index.js` and what is
/// under `assets/`. An `index.js` written by hand goes in with the app's SDK
/// from [sdkSource], and the manifest beside it then declares the libraries
/// that SDK takes from the app ([plainScriptManifest]). Anything else in the folder — notes, the docs a starter wrote,
/// a `.git` — is the author's and stays out.
///
/// Throws an [ExtensionFolderException].
Future<BuiltExtensionFolder> buildExtensionFolder(String path, {required InstalledExtensions store, required Future<String> Function() sdkSource}) async {
  Future<List<int>> read(String name) async {
    final file = File(p.join(path, name));
    try {
      return await file.readAsBytes();
    } on FileSystemException catch (e) {
      throw ExtensionFolderException(
        e.osError?.errorCode == 2 || !file.existsSync() ? 'The folder has no $name.' : 'The folder\'s $name cannot be read: ${e.osError?.message ?? e.message}',
      );
    }
  }

  var manifestBytes = await read(kManifestEntry);
  final scriptBytes = await read(kBundleEntry);

  var source = utf8.decode(scriptBytes, allowMalformed: true);
  if (isPlainScript(source)) {
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(manifestBytes));
    } on FormatException catch (e) {
      throw ExtensionFolderException('The folder\'s $kManifestEntry is not JSON: ${e.message}');
    }
    if (decoded is! Map) throw const ExtensionFolderException('The folder\'s $kManifestEntry is not a JSON object.');
    final manifest = decoded.cast<String, dynamic>();
    try {
      final sdk = await sdkSource();
      // The script reads the manifest as its author wrote it; the bundle's
      // own also declares what the SDK beside the script takes from the app.
      source = assemblePlainScript(source, sdkSource: sdk, manifest: manifest);
      final shipped = plainScriptManifest(manifest, sdkSource: sdk, hostSharedModules: store.hostSharedModules);
      if (!identical(shipped, manifest)) manifestBytes = utf8.encode('${const JsonEncoder.withIndent('  ').convert(shipped)}\n');
    } on PlainScriptException catch (e) {
      throw ExtensionFolderException(e.message);
    }
  }

  final archive = Archive();
  void add(String name, List<int> bytes) => archive.addFile(ArchiveFile(name, bytes.length, bytes));
  add(kManifestEntry, manifestBytes);
  add(kBundleEntry, utf8.encode(source));
  final assets = Directory(p.join(path, 'assets'));
  if (await assets.exists()) {
    final files = await assets.list(recursive: true, followLinks: false).where((e) => e is File).cast<File>().toList();
    files.sort((a, b) => a.path.compareTo(b.path));
    for (final file in files) {
      final name = p.split(p.relative(file.path, from: path)).join('/');
      // What a desktop leaves behind in every folder it shows (`.DS_Store`).
      if (name.split('/').any((segment) => segment.startsWith('.'))) continue;
      add(name, await file.readAsBytes());
    }
  }

  final bytes = Uint8List.fromList(ZipEncoder().encode(archive));
  try {
    return BuiltExtensionFolder(bytes: bytes, bundle: await store.inspect(bytes), source: source);
  } on BundleException catch (e) {
    throw ExtensionFolderException(e.message);
  }
}

/// One linked folder, and how its extension is doing.
class LinkedExtensionFolder {
  LinkedExtensionFolder._({required this.path, this.bookmark});

  /// The folder as the operator linked it: what names the link.
  final String path;

  /// What reopens [path] after a restart, where the path alone does not
  /// ([FolderAccess.remember]).
  final String? bookmark;

  /// The extension running from this folder, or null when none is.
  ({String key, String name, String version, DateTime at})? get loaded => _loaded;
  ({String key, String name, String version, DateTime at})? _loaded;

  /// Why what is in the folder now is not what is running: a file missing, a
  /// manifest the app refuses, an import it does not serve. The extension
  /// loaded before the fault, if one was, keeps running.
  String? get error => _error;
  String? _error;

  /// Where the folder is now, once opened.
  String? _opened;

  /// What of the folder is running: a digest of its manifest and script, so
  /// a change to some other file there reloads nothing.
  String? _served;

  /// The code that is running, to put back when what replaces it will not
  /// load.
  ({String source, ExtensionInfo info})? _running;

  StreamSubscription<void>? _changes;
  Timer? _settling;

  String get _server => 'folder:$path';
}

class ExtensionDevFolders extends ChangeNotifier {
  ExtensionDevFolders({
    required this.extensions,
    required this.settings,
    FolderAccess? access,
    Future<String> Function()? sdkSource,
    Future<String> Function()? kernelSource,
    Stream<void> Function(String path)? changes,
    this.settle = const Duration(milliseconds: 300),
  }) : _access = access ?? FolderAccess.platform(),
       _sdkSource = sdkSource ?? _appSdk,
       _kernelSource = kernelSource ?? _appKernel,
       _changesIn = changes ?? _watch {
    _folders = [
      for (final entry in _stored())
        if (entry['path'] case final String path) LinkedExtensionFolder._(path: path, bookmark: entry['bookmark'] as String?),
    ];
    settings.addListener(_follow);
  }

  final ExtensionService extensions;
  final SettingsService settings;
  final FolderAccess _access;
  final Future<String> Function() _sdkSource;
  final Future<String> Function() _kernelSource;
  final Stream<void> Function(String path) _changesIn;

  /// How long a folder's files are left to settle after a change before it
  /// is read: an editor's save is several writes.
  final Duration settle;

  /// The links, as a top-level pref of this device: paths mean nothing
  /// anywhere else.
  static const _prefsKey = 'extensionDevFolders';

  static Future<String>? _sdk;
  static Future<String> _appSdk() => _sdk ??= rootBundle.loadString('assets/extensions/sdk.js');

  static Future<String>? _kernel;
  static Future<String> _appKernel() => _kernel ??= () async {
    final index = jsonDecode(await rootBundle.loadString('assets/extensions/index.json')) as Map<String, dynamic>;
    return rootBundle.loadString('assets/extensions/${index['kernel']}');
  }();

  static Stream<void> _watch(String path) => Directory(path).watch().map((_) {});

  List<LinkedExtensionFolder> get folders => List.unmodifiable(_folders);
  late List<LinkedExtensionFolder> _folders;

  bool _wanted = false;
  bool _closed = false;

  List<Map<String, dynamic>> _stored() {
    try {
      final decoded = jsonDecode(settings.prefs.getString(_prefsKey) ?? '[]');
      return decoded is List ? [...decoded.whereType<Map<String, dynamic>>()] : const [];
    } on FormatException {
      return const [];
    }
  }

  Future<void> _store() => settings.prefs.setString(
    _prefsKey,
    jsonEncode([
      for (final folder in _folders) {'path': folder.path, 'bookmark': ?folder.bookmark},
    ]),
  );

  /// Serializes everything that loads or unloads: each may reboot the
  /// extension runtime, and two interleaving would race over which set of
  /// extensions wins. A failed operation does not stop the ones behind it.
  Future<void> _queue = Future<void>.value();

  Future<T> _enqueue<T>(Future<T> Function() operation) {
    final result = _queue.then((_) => operation());
    _queue = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  /// Loads the linked folders if Developer Mode is on. Called once at boot;
  /// after that the folders follow the setting.
  Future<void> start() => _enqueue(_sync);

  void _follow() {
    if (_closed || settings.developerMode == _wanted) return;
    unawaited(_enqueue(_sync));
  }

  Future<void> _sync() async {
    final wanted = settings.developerMode;
    if (wanted == _wanted) return;
    _wanted = wanted;
    for (final folder in _folders) {
      await (wanted ? _load(folder) : _unload(folder));
    }
    notifyListeners();
  }

  /// Links the folder at [path], which the operator just picked, and loads
  /// it. Throws an [ExtensionFolderException] for one already linked; a
  /// folder whose extension does not load is linked all the same, with its
  /// [LinkedExtensionFolder.error] to say why.
  Future<LinkedExtensionFolder> link(String path) => _enqueue(() async {
    if (_folders.any((folder) => folder.path == path)) throw const ExtensionFolderException('That folder is already linked.');
    final String? bookmark;
    try {
      bookmark = await _access.remember(path);
    } on FolderAccessException catch (e) {
      throw ExtensionFolderException(e.message);
    }
    final folder = LinkedExtensionFolder._(path: path, bookmark: bookmark).._opened = path;
    _folders = [..._folders, folder];
    await _store();
    if (_wanted) await _load(folder);
    notifyListeners();
    return folder;
  });

  /// Stops [folder]'s extension and forgets the link.
  Future<void> unlink(LinkedExtensionFolder folder) => _enqueue(() async {
    await _unload(folder);
    _folders = [..._folders.where((other) => !identical(other, folder))];
    await _store();
    notifyListeners();
  });

  /// Reads [folder] again now, whatever changed.
  Future<void> reload(LinkedExtensionFolder folder) => _enqueue(() async {
    if (!_wanted || !_folders.contains(folder)) return;
    await _load(folder, force: true);
    notifyListeners();
  });

  /// The `.h2kext` [folder] makes as it is on disk now. Throws an
  /// [ExtensionFolderException].
  Future<BuiltExtensionFolder> export(LinkedExtensionFolder folder) => _enqueue(() async => _build(await _open(folder)));

  Future<String> _open(LinkedExtensionFolder folder) async {
    try {
      return folder._opened ??= await _access.open(folder.path, bookmark: folder.bookmark);
    } on FolderAccessException catch (e) {
      throw ExtensionFolderException('The folder cannot be opened again (${e.message}). Unlink it and link it again.');
    }
  }

  Future<BuiltExtensionFolder> _build(String path) => buildExtensionFolder(
    path,
    store: extensions.installed ?? (throw StateError('extension folders need the installed-extension store')),
    sdkSource: _sdkSource,
  );

  Future<void> _load(LinkedExtensionFolder folder, {bool force = false}) async {
    String? trying;
    try {
      final path = await _open(folder);
      _watchFolder(folder, path);
      final built = await _build(path);
      final served = sha256.convert([...utf8.encode(jsonEncode(built.bundle.manifest)), 0, ...utf8.encode(built.source)]).toString();
      if (!force && served == folder._served) {
        folder._error = null;
        return;
      }
      final key = built.bundle.key;
      final bundle = (source: built.source, info: ExtensionInfo.fromJson({...built.bundle.manifest, 'file': kBundleEntry, 'core': false, 'source': 'dev'}));
      // Asked before anything is tried: a key the service will not take from
      // here changes nothing, and what was running under another key stays.
      final fault =
          await extensions.devServerRefusal(key, server: folder._server) ??
          await _tryOut(ExtensionBundle(key: key, source: bundle.source, api: bundle.info.runtimeApi));
      if (fault != null) {
        folder._error = fault;
        return;
      }
      trying = key;
      if (folder._loaded?.key == key) {
        await extensions.applyDevBundle(key, source: bundle.source, info: bundle.info, server: folder._server);
      } else {
        await extensions.setDevBundles({key: bundle}, server: folder._server);
      }
      // A start that fails is retried, not thrown.
      if (!extensions.ready) throw StateError('the extension runtime does not start with it');
      folder
        .._served = served
        .._running = bundle
        .._loaded = (key: key, name: built.bundle.name, version: built.bundle.version, at: nowLocal())
        .._error = null;
    } on ExtensionFolderException catch (e) {
      folder._error = e.message;
    } catch (e) {
      // A key the service will not take from a dev source, or a script the
      // engine will not evaluate.
      folder._error = e is FormatException ? e.message : 'The extension did not load: ${_describe(e)}';
      if (trying != null) await _backOut(folder, trying);
    }
  }

  /// Watches [folder]'s files at [path], unless it is watched already.
  ///
  /// A watch can end while the link stands: the folder is deleted and made
  /// again, the system runs out of watches, a burst of changes overflows its
  /// buffer. Kept, the dead subscription would stand in for a live one and
  /// every later save would go unread, so it is dropped, the row says so, and
  /// the next load (Reload, or Developer Mode turned on again) watches anew.
  void _watchFolder(LinkedExtensionFolder folder, String path) {
    if (folder._changes != null) return;
    late final StreamSubscription<void> watching;
    void stopped() {
      if (!identical(folder._changes, watching)) return;
      folder._changes = null;
      unawaited(watching.cancel());
      folder._error ??= 'The app stopped watching this folder for changes. Reload it to read the files again.';
      if (!_closed) notifyListeners();
    }

    watching = _changesIn(path).listen((_) => _changed(folder), onError: (Object _) => stopped(), onDone: stopped);
    folder._changes = watching;
  }

  /// Evaluates [bundle] alone, in an engine of its own, and answers what it
  /// throws there — a syntax error, a throw at its top level — or null.
  ///
  /// Before it goes near the running extensions, because that is where a
  /// hand-written file fails most: evaluated among them it costs a restart
  /// that stops at it, every other extension down until it is backed out.
  /// Only the evaluation is judged. What its activation does in an engine
  /// with no app behind it says nothing.
  Future<String?> _tryOut(ExtensionBundle bundle) async {
    try {
      // No second try in-process: that one would evaluate the same file on
      // this isolate, the one drawing the app.
      final host = await ExtensionHost.start(
        kernelSource: await _kernelSource(),
        extensions: [bundle],
        userAgent: 'Ham2K-Extension-Check',
        inProcessFallback: false,
      );
      await host.dispose();
      return null;
    } on ExtensionHostException catch (e) {
      final prefix = 'evaluating ${bundle.key}: ';
      final at = e.message.indexOf(prefix);
      if (at < 0) return null;
      final lines = e.message.substring(at + prefix.length).trim().split('\n');
      final line = RegExp('at ${RegExp.escape(bundle.key)}:(\\d+)').firstMatch(lines.skip(1).join('\n'))?.group(1);
      return '$kBundleEntry does not run: ${lines.first}${line == null ? '' : ' ($kBundleEntry line $line)'}';
    }
  }

  /// After [key]'s code from [folder] failed to load: puts back what ran
  /// before it, under whichever key that was, or gives the key up.
  ///
  /// The service keeps the source it was last handed, and every start of the
  /// runtime evaluates it. A start stops at the first script that will not
  /// evaluate, so one typo left there takes every other extension down at
  /// the next start, whatever caused it.
  ///
  /// A back-out that itself fails leaves the folder's record as it was: the
  /// service may still hold the key, and [_unload] removes what the record
  /// names.
  Future<void> _backOut(LinkedExtensionFolder folder, String key) async {
    final running = folder._running;
    final was = folder._loaded?.key;
    try {
      if (running != null && was != null) {
        if (was == key && extensions.isExtensionLoaded(key)) {
          await extensions.applyDevBundle(key, source: running.source, info: running.info, server: folder._server);
        } else {
          await extensions.setDevBundles({was: running}, server: folder._server);
        }
        if (extensions.ready) return;
      }
      await extensions.setDevBundles(const {}, server: folder._server);
    } catch (e) {
      debugPrint('[extensions] folder ${folder.path}: could not back out of a failed load: $e');
      return;
    }
    folder
      .._loaded = null
      .._running = null
      .._served = null;
  }

  static String _describe(Object error) {
    final text = '$error';
    final colon = text.indexOf(': ');
    // `SomeException: what happened` reads better without its type.
    return colon > 0 && !text.substring(0, colon).contains(' ') ? text.substring(colon + 2) : text;
  }

  Future<void> _unload(LinkedExtensionFolder folder) async {
    folder._settling?.cancel();
    folder._settling = null;
    await folder._changes?.cancel();
    folder._changes = null;
    // Whatever the record says is loaded: the service is asked to drop all
    // this folder serves, which costs nothing when it serves none.
    await extensions.setDevBundles(const {}, server: folder._server);
    folder
      .._loaded = null
      .._running = null
      .._served = null
      .._error = null;
    if (folder._opened case final opened?) {
      folder._opened = null;
      await _access.close(opened);
    }
  }

  void _changed(LinkedExtensionFolder folder) {
    folder._settling?.cancel();
    folder._settling = Timer(settle, () {
      folder._settling = null;
      unawaited(
        _enqueue(() async {
          if (!_wanted || !_folders.contains(folder)) return;
          final before = (folder._served, folder._error);
          await _load(folder);
          if (before != (folder._served, folder._error)) notifyListeners();
        }),
      );
    });
  }

  /// The app is quitting: stops watching, and nothing else. Unloading would
  /// reboot the extension runtime mid-quit.
  Future<void> closeForExit() async {
    _closed = true;
    settings.removeListener(_follow);
    for (final folder in _folders) {
      folder._settling?.cancel();
      await folder._changes?.cancel();
      folder._changes = null;
    }
  }

  @override
  void dispose() {
    unawaited(closeForExit());
    super.dispose();
  }
}
