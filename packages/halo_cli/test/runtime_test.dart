// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The integration this whole package rests on: a plain Dart VM booting the
// real QuickJS host against the real built bundles.
//
// It is worth a slow test. Everything else here is argument shuffling; if
// this stops working — a Flutter import creeping back into
// halo_extension_host, an engine library that no longer loads outside
// `flutter test` — every command fails at once and no unit test would say so.

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:halo_cli/src/bundles.dart';
import 'package:halo_cli/src/config.dart';
import 'package:halo_cli/src/host_calls.dart';
import 'package:halo_cli/src/runtime.dart';
import 'package:test/test.dart';

void main() {
  late BundleIndex index;
  late ExtRuntime runtime;

  setUpAll(() {
    // A missing bundle is a FAILURE, not a skip: scripts/test.sh builds them
    // first precisely so these can rely on it, so a guard that skipped could
    // only fire once that ordering had already broken — when a green run is
    // most misleading.
    index = BundleIndex.load();
  });

  Future<ExtRuntime> start({Set<String> only = const {'radio-commands', 'dev-commands'}}) async {
    final config = CliConfig(settings: const {'developerMode': true});
    final calls = CliHostCalls(config: config, index: index);
    return runtime = await ExtRuntime.start(index: index, config: config, onHostCall: calls.call, only: only);
  }

  tearDown(() async => runtime.stop());

  test('boots the real engine and runs a hook', () async {
    await start();
    expect(runtime.host.engine, contains('quickjs'));

    final results = await runtime.host.invokeHookAll('command', method: 'interpret', args: {'input': '14285'});
    final matched = results.where((entry) => entry['ok'] == true && entry['value'] != null);
    expect(matched, hasLength(1), reason: 'exactly one command hook should claim a frequency');
    expect((matched.single['value'] as Map)['commands'], [
      {
        'setVfo': {'freq': 14285},
      },
    ]);
  });

  test('--only loads exactly what was asked for, core included or not', () async {
    // Debugging one extension means running that extension, not it plus
    // fifteen others whose hooks also answer the same category.
    await start(only: const {'radio-commands'});
    expect([for (final entry in runtime.loaded) entry.key], ['radio-commands']);

    final results = await runtime.host.invokeHookAll('command', method: 'interpret', args: {'input': 'DEVMODE'});
    expect(results.where((entry) => entry['value'] != null), isEmpty, reason: 'dev-commands was not loaded, so nothing should interpret DEVMODE');
  });

  test('an unknown --only key is named rather than silently ignored', () async {
    expect(
      () => start(only: const {'radio-commands', 'no-such-extension'}),
      throwsA(isA<CliUsageError>().having((e) => e.message, 'message', contains('no-such-extension'))),
    );
    // Nothing booted, so tearDown has nothing to stop.
    runtime = await start(only: const {'radio-commands'});
  });

  test('the kernel reports the hooks that actually registered', () async {
    // The manifest's `hooks` array is a claim; this is the fact. They differ
    // exactly when something went wrong (an activation that threw halfway, a
    // key the namespacing rule refused), which is when somebody asks.
    await start(only: const {'radio-commands'});
    final hooks = await runtime.host.invokeHook('runtime', key: 'kernel', method: 'listHooks') as List;
    final commandHooks = hooks.cast<Map>().where((hook) => hook['category'] == 'command');
    expect(commandHooks, isNotEmpty);
    expect(commandHooks.first['methods'], contains('interpret'));
    expect(commandHooks.every((hook) => hook['extensionKey'] == 'radio-commands'), isTrue);
  });

  test('the extensions the app pre-loads run here too, on and off as an install has them', () async {
    // The app builds in only its core; POTA, the lookups and the rest reach it
    // as pre-loaded catalog bundles. A CLI that read only the built bundles
    // would exercise none of the extensions operators actually use, and one
    // that loaded every pre-load would run SOTA on a default boot the app
    // never makes.
    BundleEntry entry(String key) => index.extensions.singleWhere((e) => e.key == key);
    expect(entry('ham2k-pota').preloaded, isTrue);
    expect(entry('ham2k-pota').enabledByDefault, isTrue);
    expect(entry('ham2k-sota').enabledByDefault, isFalse, reason: 'off by default as a built-in, off by default here');
    expect(entry('ham2k-lookup').enabledByDefault, isTrue, reason: 'no built-in behind it, so on like any install');

    await start(only: const {'ham2k-pota'});
    expect(
      await runtime.host.invokeHook(
        'ref:pota',
        key: 'ham2k-pota',
        method: 'linkForRef',
        args: {
          'ref': {'type': 'pota', 'ref': 'US-1234'},
        },
      ),
      isNotNull,
    );
  });

  List<int> realPreload() => Directory(
    '${index.directory.parent.path}/preloaded-extensions',
  ).listSync().whereType<File>().firstWhere((f) => f.path.endsWith('.h2kext')).readAsBytesSync();

  /// Offset of [name]'s central directory header in [zip].
  int centralHeader(List<int> zip, String name) {
    final bytes = utf8.encode(name);
    for (var i = 0; i + 46 + bytes.length <= zip.length; i++) {
      if (zip[i] == 0x50 &&
          zip[i + 1] == 0x4b &&
          zip[i + 2] == 1 &&
          zip[i + 3] == 2 &&
          List.generate(bytes.length, (j) => zip[i + 46 + j]).join(',') == bytes.join(',')) {
        return i;
      }
    }
    throw StateError('no central header for $name');
  }

  /// A real pre-loaded bundle plus a link entry declaring nearly 2 GB.
  List<int> linkPreload() {
    final zip = ZipEncoder().encode(ZipDecoder().decodeBytes(realPreload())..addFile(ArchiveFile.symlink('index.link', '/etc/passwd')));
    final at = centralHeader(zip, 'index.link');
    return zip..setRange(at + 24, at + 28, [0xf0, 0xff, 0xff, 0x7f]);
  }

  /// A real pre-loaded bundle whose index.js header claims a zip64 size, with
  /// its extra field rewritten to a zip64 field longer than what follows.
  List<int> unlistablePreload() {
    final zip = realPreload();
    final at = centralHeader(zip, 'index.js');
    final extra = at + 46 + 'index.js'.length;
    if (zip[at + 30] | zip[at + 31] << 8 != 9) throw StateError('index.js no longer carries a 9-byte extra field');
    zip.setRange(at + 24, at + 28, [0xff, 0xff, 0xff, 0xff]);
    return zip..setRange(extra, extra + 4, [1, 0, 8, 0]);
  }

  /// A real pre-loaded bundle with one byte of its index.js data flipped.
  List<int> damagedPreload() {
    final real = Directory('${index.directory.parent.path}/preloaded-extensions').listSync().whereType<File>().firstWhere((f) => f.path.endsWith('.h2kext'));
    final zip = real.readAsBytesSync();
    final name = 'index.js'.codeUnits;
    for (var i = 0; i + 30 + name.length <= zip.length; i++) {
      if (zip[i] == 0x50 &&
          zip[i + 1] == 0x4b &&
          zip[i + 2] == 3 &&
          zip[i + 3] == 4 &&
          List.generate(name.length, (j) => zip[i + 30 + j]).join(',') == name.join(',')) {
        return zip..[i + 30 + name.length + (zip[i + 28] | zip[i + 29] << 8) + 20] ^= 0xff;
      }
    }
    throw StateError('no index.js in ${real.path}');
  }

  // A damaged entry is not refused by the decoder unless asked to verify:
  // without that it reads as an empty index.js, and the extension loads with
  // no code and no error. The link claims far more than it holds, which the
  // decoder would refuse as damage rather than as a link: only a refusal made
  // before decoding, which never unpacks it, names the link. The unlistable
  // header throws an Error from the listing, which `on Exception` lets
  // through as a crash.
  for (final (what, bytes, says) in [
    ('not a zip', () => 'not a zip'.codeUnits, 'cannot be read'),
    ('damaged entry data', damagedPreload, 'cannot be read'),
    ('a link entry', linkPreload, '"index.link", a link'),
    ('a header that does not list', unlistablePreload, 'does not read'),
  ]) {
    test('a damaged pre-load is named, rather than failing some later command: $what', () {
      // One unreadable bundle in a checkout otherwise breaks every command —
      // core-only ones included — with an error that names no file.
      final root = Directory.systemTemp.createTempSync('halo-ext-preloads');
      addTearDown(() => root.deleteSync(recursive: true));
      final built = Directory('${root.path}/extensions')..createSync();
      File('${built.path}/index.json').writeAsStringSync(File('${index.directory.path}/index.json').readAsStringSync());
      final preloads = Directory('${root.path}/preloaded-extensions')..createSync();
      File('${preloads.path}/index.json').writeAsStringSync('{"preloaded": [{"key": "ham2k-x", "file": "ham2k-x-1.0.0.h2kext"}]}');
      File('${preloads.path}/ham2k-x-1.0.0.h2kext').writeAsBytesSync(bytes());

      expect(
        () => BundleIndex.load(dir: built),
        throwsA(isA<BundlesNotBuilt>().having((e) => e.message, 'message', allOf(contains('ham2k-x-1.0.0.h2kext'), contains(says)))),
      );
    });
  }

  test('the user agent names halo-ext, not the app', () {
    // Third-party APIs see this traffic. A debugging CLI must be
    // distinguishable from the product hitting the same endpoint.
    final agent = cliUserAgent(index);
    expect(agent, startsWith('Ham2K halo-ext/'));
    expect(agent, contains(Platform.operatingSystem));
  });

  test('a socket the manifest declares opens under the CLI too', () async {
    // The CLI builds its own host from index.json, so a capability it never
    // reads is one every author's extension is silently denied here while
    // the app grants it.
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final connected = <WebSocket>[];
    server.transform(WebSocketTransformer()).listen(connected.add);
    addTearDown(() => server.close(force: true));

    final dir = Directory.systemTemp.createTempSync('halo-cli-socket');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/kernel.js').writeAsStringSync(index.kernelSource);
    File('${dir.path}/socks.js').writeAsStringSync("""
__halo.defineExtension({
  key: 'socks',
  name: 'Socks',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('bench', { key: 'socks', hook: {
      open: async function (args) {
        await api.hostCall('webSocketOpen', { socketId: __halo.registerSocket(function () {}), url: args.url })
        return 'accepted'
      },
    }})
  },
})
""");
    final socketIndex = BundleIndex(
      directory: dir,
      kernelFile: 'kernel.js',
      extensions: [
        BundleEntry.fromJson(const {
          'key': 'socks',
          'file': 'socks.js',
          'name': 'Socks',
          'webSockets': ['127.0.0.1'],
        }),
      ],
    );
    runtime = await ExtRuntime.start(index: socketIndex, config: CliConfig(), only: const {'socks'});

    final answer = await runtime.host.invokeHook('bench', key: 'socks', method: 'open', args: {'url': 'ws://127.0.0.1:${server.port}/'});

    expect(answer, 'accepted');
    final waited = Stopwatch()..start();
    while (connected.isEmpty && waited.elapsed < const Duration(seconds: 5)) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(connected, hasLength(1));
  });

  // An extension that limits itself to contests must read the same log the
  // same way under halo-ext as in the app; unmarked here, a contest reads as
  // a park.
  test('hook args mark the refs a loaded contest extension handles, and only those, as the app marks them', () async {
    final dir = Directory.systemTemp.createTempSync('halo-cli-contest');
    addTearDown(() => dir.deleteSync(recursive: true));
    File('${dir.path}/kernel.js').writeAsStringSync(index.kernelSource);
    File('${dir.path}/cqww.js').writeAsStringSync("""
__halo.defineExtension({
  key: 'cqww',
  name: 'CQ WW',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('bench', { key: 'cqww', hook: { refs: async function (args) { return args.operation.refs } } })
  },
})
""");
    File('${dir.path}/pota.js').writeAsStringSync("__halo.defineExtension({ key: 'pota', name: 'POTA', version: '0.0.1', onActivation: function () {} })");
    final contestIndex = BundleIndex(
      directory: dir,
      kernelFile: 'kernel.js',
      extensions: [
        BundleEntry.fromJson(const {
          'key': 'cqww',
          'file': 'cqww.js',
          'name': 'CQ WW',
          'category': 'contest',
          'hooks': ['ref:cqww', 'bench'],
        }),
        // Loaded too, and owning its type: owning a type is not being a contest.
        BundleEntry.fromJson(const {
          'key': 'pota',
          'file': 'pota.js',
          'name': 'POTA',
          'category': 'activity',
          'hooks': ['ref:potaActivation'],
        }),
      ],
    );
    runtime = await ExtRuntime.start(index: contestIndex, config: CliConfig(), only: const {'cqww', 'pota'});

    final refs = await runtime.host.invokeHook(
      'bench',
      key: 'cqww',
      method: 'refs',
      args: {
        'operation': {
          'refs': [
            {'type': 'cqww'},
            // A mark kept from a log a contest extension once handled.
            {'type': 'potaActivation', 'ref': 'US-0001', 'contest': true},
          ],
        },
      },
    );
    expect(refs, [
      {'type': 'cqww', 'contest': true},
      {'type': 'potaActivation', 'ref': 'US-0001'},
    ]);
  });
}
