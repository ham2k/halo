// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app end of the extension dev loop (HALO-118, docs/extensions/in-repo.md#the-dev-server):
// what it accepts as a dev server, what it does with what the server says, and
// the one property that has to hold whatever the server claims — a dev-served
// extension never receives a build secret.
//
// Driven through a stubbed http.Client rather than a real server, so the
// request sequence itself is observable: it is the contract with dev-server.mjs,
// and the two are only kept honest by being asserted somewhere.

import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_dev_client.dart';
import 'package:ham2k_logger/services/extensions/extension_secrets.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Records what the client asked the service to do, and boots nothing: the
/// runtime is exercised in packages/halo_extension_host, and what matters here
/// is which bundles the client hands over.
class _SpyExtensionService extends ExtensionService {
  final List<Map<String, ({String source, ExtensionInfo info})>> devBundleSets = [];
  final List<({String key, String source, ExtensionInfo info})> applied = [];

  @override
  Future<void> setDevBundles(Map<String, ({String source, ExtensionInfo info})> bundles, {String server = ''}) async {
    devBundleSets.add({...bundles});
  }

  @override
  Future<void> applyDevBundle(String key, {required String source, required ExtensionInfo info, String server = ''}) async {
    applied.add((key: key, source: source, info: info));
  }
}

/// Fails the first `setDevBundles` and succeeds afterwards — the shape of a
/// runtime restart that throws once.
class _FailingOnceExtensionService extends _SpyExtensionService {
  bool _failed = false;

  @override
  Future<void> setDevBundles(Map<String, ({String source, ExtensionInfo info})> bundles, {String server = ''}) async {
    if (!_failed) {
      _failed = true;
      throw StateError('runtime restart failed');
    }
    await super.setDevBundles(bundles, server: server);
  }
}

/// The real dev-bundle bookkeeping with the runtime reboot stubbed out: what
/// matters here is which dev server holds which key, and which reboots are
/// asked for (each one's `fresh`).
class _NoRuntimeExtensionService extends ExtensionService {
  final restarts = <bool>[];

  @override
  Future<void> restartRuntime({bool fresh = false}) async => restarts.add(fresh);
}

/// Reads the installed extensions only once [gate] completes: the await a
/// release build's key check makes.
class _SlowIndexExtensionService extends _NoRuntimeExtensionService {
  final gate = Completer<void>();

  @override
  Future<List<ExtensionInfo>> loadAvailableExtensions({Map<String, dynamic>? index, bool force = false}) async {
    await gate.future;
    return const [];
  }
}

void main() {
  /// A stub dev server. [onRequest] lets a test override any single response.
  ({List<Uri> requested, MockClient client}) devServer({
    int protocol = 1,
    String server = 'halo-ext-dev',
    List<Map<String, dynamic>> extensions = const [
      {
        'key': 'pota',
        'file': 'pota.js',
        'core': false,
        'name': 'Parks on the Air',
        'domains': ['api.pota.app'],
      },
    ],
    String bundleSource = '/* pota bundle */',
    Future<void> Function()? beforeBundle,
  }) {
    final requested = <Uri>[];
    return (
      requested: requested,
      client: MockClient((request) async {
        requested.add(request.url);
        final path = request.url.path;
        if (path.endsWith('/ping')) {
          return http.Response(
            jsonEncode({
              'server': server,
              'protocol': protocol,
              'extensions': ['pota'],
            }),
            200,
          );
        }
        if (path.endsWith('/index.json')) {
          return http.Response(jsonEncode({'extensions': extensions}), 200);
        }
        if (path.endsWith('.js')) {
          await beforeBundle?.call();
          return http.Response(bundleSource, 200);
        }
        if (path.endsWith('/events')) return http.Response('', 200); // no stream in these tests
        return http.Response('not found', 404);
      }),
    );
  }

  test('connecting takes the dev server\'s extensions over the app\'s own', () async {
    final stub = devServer();
    final service = _SpyExtensionService();
    final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
    addTearDown(client.dispose);

    await client.connect('http://192.168.1.20:8787');

    expect(client.state, DevServerState.connected, reason: client.lastError);
    expect(client.servedKeys, ['pota']);
    expect(service.devBundleSets, hasLength(1));
    final handed = service.devBundleSets.single['pota']!;
    expect(handed.source, '/* pota bundle */');
    expect(handed.info.domains, ['api.pota.app'], reason: 'the manifest travels with the bundle, so the fetch allowlist follows the code');
  });

  test('a dev-served extension is marked as such, which is what withholds build secrets', () async {
    final stub = devServer();
    final service = _SpyExtensionService();
    final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
    addTearDown(client.dispose);

    await client.connect('192.168.1.20:8787');

    // HALO-425: secret visibility follows PROVENANCE, not the key. This flag is
    // the whole of that provenance — an extension calling itself 'sota' off a
    // dev server must not inherit SOTA_*, and ExtensionService reads exactly
    // this to decide. A dev bundle arriving unflagged would silently hand a
    // credential to whatever the operator pointed the app at.
    expect(service.devBundleSets.single['pota']!.info.source, ExtensionSource.dev);
  });

  test('the request sequence is ping, index, then each bundle', () async {
    final stub = devServer();
    final service = _SpyExtensionService();
    final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
    addTearDown(client.dispose);

    await client.connect('http://host:8787');

    // Identity before content: the app must know it is talking to a dev server
    // (and to a protocol it speaks) before it fetches code it will execute.
    final paths = [for (final uri in stub.requested) uri.path];
    expect(paths.take(3).toList(), ['/ping', '/index.json', '/pota.js']);
  });

  group('what it refuses', () {
    Future<ExtensionDevClient> attempt(MockClient client, [String url = 'http://host:8787']) async {
      final dev = ExtensionDevClient(extensions: _SpyExtensionService(), httpClient: client);
      addTearDown(dev.dispose);
      await dev.connect(url);
      return dev;
    }

    test('something that is not a dev server', () async {
      // The likeliest wrong address is a real web server on the same LAN,
      // which answers 200 with something that is not this. Executing whatever
      // it served would be the worst possible reading of that.
      final client = await attempt(MockClient((_) async => http.Response('<html>hello</html>', 200)));
      expect(client.state, DevServerState.failed);
      expect(client.lastError, isNotNull);
    });

    test('a server speaking a different protocol', () async {
      final client = await attempt(devServer(protocol: 99).client);
      expect(client.state, DevServerState.failed);
      // Both numbers named: whichever side is behind, the person reading this
      // is the one who can update it.
      expect(client.lastError, allOf(contains('99'), contains('1')));
    });

    test('an unreachable host', () async {
      final client = await attempt(MockClient((_) async => throw http.ClientException('connection refused')));
      expect(client.state, DevServerState.failed);
      expect(client.lastError, contains('connection refused'));
    });

    test('an empty address', () async {
      final client = await attempt(devServer().client, '   ');
      expect(client.state, DevServerState.failed);
    });
  });

  group('addresses people actually type', () {
    for (final input in ['192.168.1.20:8787', 'http://192.168.1.20:8787', 'http://192.168.1.20:8787/']) {
      test('"$input" resolves to the same endpoints', () async {
        final stub = devServer();
        final client = ExtensionDevClient(extensions: _SpyExtensionService(), httpClient: stub.client);
        addTearDown(client.dispose);

        await client.connect(input);

        expect(client.state, DevServerState.connected, reason: client.lastError);
        // The trailing slash is the trap: `Uri.resolve` against a path-less
        // base drops the last segment, so a bare host would request `/ping`
        // from one form and something else from another.
        expect(stub.requested.first.path, '/ping');
        expect(stub.requested.first.port, 8787);
      });
    }
  });

  test('disconnecting hands back an empty set, restoring the app\'s own extensions', () async {
    final stub = devServer();
    final service = _SpyExtensionService();
    final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
    addTearDown(client.dispose);

    await client.connect('http://host:8787');
    await client.disconnect();

    expect(client.state, DevServerState.disconnected);
    expect(client.servedKeys, isEmpty);
    expect(service.devBundleSets.last, isEmpty, reason: 'an empty set is what returns the app to its built-in extensions');
  });

  group('canHotSwapDevBundle — when a reload needs a full restart', () {
    test('a key already served by the dev server swaps in place', () {
      expect(canHotSwapDevBundle(runtimeAlive: true, alreadyLoaded: true, alreadyDevServed: true, capabilitiesUnchanged: true), isTrue);
    });

    test('a key currently loaded FROM ASSETS restarts instead', () {
      // The security case, and it is reachable without anything exotic: an
      // extension that fails its first build is left out of the dev server's
      // index, so the app loads that key from its own assets — and the host
      // resolved that slot's build secrets at start and does not re-resolve
      // them on reload. Swapping dev code in there would hand real credentials
      // to code fetched over plain HTTP (HALO-425). Restarting re-resolves
      // them against the dev provenance, which is what makes them absent.
      expect(canHotSwapDevBundle(runtimeAlive: true, alreadyLoaded: true, alreadyDevServed: false, capabilitiesUnchanged: true), isFalse);
    });

    test('a key the runtime has never loaded restarts', () {
      // Its very existence changes what the app offers — an activity in
      // Operation Setup, a settings panel — and only a boot re-reads that.
      expect(canHotSwapDevBundle(runtimeAlive: true, alreadyLoaded: false, alreadyDevServed: true, capabilitiesUnchanged: true), isFalse);
    });

    test('a changed start-time capability restarts', () {
      // `domains` travels with the bundle, but requiresLocation and
      // allowUserAgentOverride are allowlists the host builds at start.
      expect(canHotSwapDevBundle(runtimeAlive: true, alreadyLoaded: true, alreadyDevServed: true, capabilitiesUnchanged: false), isFalse);
    });

    test('a dead runtime restarts', () {
      expect(canHotSwapDevBundle(runtimeAlive: false, alreadyLoaded: true, alreadyDevServed: true, capabilitiesUnchanged: true), isFalse);
    });

    test('a changed webSockets list counts as a changed start-time capability', () {
      // Unlike `domains`, the socket allowlist does not travel with a reload:
      // swapped in place, the host would go on enforcing the list the runtime
      // started with, refusing a host the author just added.
      const before = ExtensionInfo(key: 'feed', file: 'feed.js', core: false, name: 'Feed', webSockets: ['a.example.com']);
      const after = ExtensionInfo(key: 'feed', file: 'feed.js', core: false, name: 'Feed', webSockets: ['a.example.com', 'b.example.com']);
      expect(before.sameStartTimeCapabilities(after), isFalse);
      expect(before.sameStartTimeCapabilities(before), isTrue);
    });
  });

  group('visibleSecretsFor — provenance decides, not the key (HALO-425)', () {
    const secrets = {'SOTA_OAUTH_CLIENT_ID_PROD': 'real-client-id', 'POTA_API_KEY': 'real-key'};

    test('an extension baked into the app reads the secrets its name prefixes', () {
      const shipped = ExtensionInfo(key: 'sota', file: 'sota.js', core: false, name: 'SOTA');

      expect(visibleSecretsFor(shipped, secrets), {'SOTA_OAUTH_CLIENT_ID_PROD': 'real-client-id'});
    });

    test('a dev-served extension claiming that same key reads NOTHING', () {
      const impostor = ExtensionInfo(key: 'sota', file: 'sota.js', core: false, name: 'SOTA', source: ExtensionSource.dev);

      // The whole point of the rule. Without it, pointing the app at any dev
      // server on the network — yours, or one you mistyped your way onto —
      // hands over every credential whose name its extensions' keys prefix,
      // and nothing about the app's behaviour would show that it happened.
      expect(visibleSecretsFor(impostor, secrets), isEmpty);
    });

    test('an INSTALLED extension claiming that key reads nothing either', () {
      const sideloaded = ExtensionInfo(key: 'sota', file: 'sota.js', core: false, name: 'SOTA', source: ExtensionSource.installed);

      // The same rule, and it has to reach the second non-shipped source or
      // HALO-425 holds only for the dev loop: a .h2kext is a file from anyone,
      // and a key is a claim, not a credential (HALO-422).
      expect(visibleSecretsFor(sideloaded, secrets), isEmpty);
    });

    test('only what the app shipped may see a secret', () {
      // Stated as the rule rather than case by case, so a fourth source added
      // later has to opt IN rather than inherit access by forgetting to opt
      // out.
      expect(ExtensionSource.asset.maySeeBuildSecrets, isTrue);
      expect(ExtensionSource.dev.maySeeBuildSecrets, isFalse);
      expect(ExtensionSource.installed.maySeeBuildSecrets, isFalse);
    });

    test('an empty value is withheld like an absent one', () {
      const shipped = ExtensionInfo(key: 'pota', file: 'pota.js', core: false, name: 'POTA');

      // A build without the value configured must be indistinguishable from a
      // build that never had it, so the extension takes its degrade path
      // rather than sending an empty key to somebody's API.
      expect(visibleSecretsFor(shipped, const {'POTA_API_KEY': ''}), isEmpty);
    });

    test('the catalog\'s copy of a built-in reads nothing either', () {
      // The reserved prefix is what lets a bundle CLAIM a `ham2k-` key at the
      // store's door; it grants nothing here. An opening used to sit on it so
      // a twin could read what its built-in namesake did — and every value it
      // carried has since moved into the extension as a constant, because the
      // catalog serves these bundles to anyone and a `.h2kext` is a zip.
      // Reinstating it silently is the regression this catches.
      const preloaded = ExtensionInfo(key: 'ham2k-sota', file: 'index.js', core: false, name: 'SOTA', source: ExtensionSource.installed);
      expect(visibleSecretsFor(preloaded, const {'SOTA_OAUTH_CLIENT_ID_PROD': 'real-client-id'}), isEmpty);
    });
  });

  test('a failed connect stops running the previous server\'s extensions', () async {
    final service = _SpyExtensionService();
    final good = devServer();
    final client = ExtensionDevClient(extensions: service, httpClient: good.client);
    addTearDown(client.dispose);
    await client.connect('http://host:8787');
    expect(service.devBundleSets.last, isNotEmpty);

    // Retype the address wrong and reconnect. The pane will say "not
    // connected"; the app must not still be executing the previous server's
    // bundles behind that, with no server anywhere to reload them.
    final broken = ExtensionDevClient(extensions: service, httpClient: MockClient((_) async => throw http.ClientException('no route')));
    addTearDown(broken.dispose);
    await broken.connect('http://elsewhere:8787');

    expect(broken.state, DevServerState.failed);
    expect(service.devBundleSets.last, isEmpty);
  });

  test('a failed operation does not poison every later connect', () async {
    final service = _FailingOnceExtensionService();
    final stub = devServer();
    final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
    addTearDown(client.dispose);

    // The queue chains each call onto the last. Chained plainly, one error
    // future would sit at the head of it and every connect and disconnect for
    // the rest of the session would propagate that error without ever running.
    await client.disconnect();
    await client.connect('http://host:8787');

    expect(client.state, DevServerState.connected, reason: client.lastError);
  });

  test('the build-error backlog arrives with the connection', () async {
    // An extension failing its FIRST build is absent from the server's index,
    // so the app runs the version it shipped with. Nothing else would say so —
    // the author would just see their saves having no effect.
    final service = _SpyExtensionService();
    final client = ExtensionDevClient(extensions: service, httpClient: devServer().client);
    addTearDown(client.dispose);
    await client.connect('http://host:8787');

    client.debugHandleEventLine(
      'data: ${jsonEncode({
        'type': 'hello',
        'protocol': 1,
        'buildErrors': {'sota': 'sota/src/index.ts:12: Unexpected token'},
      })}',
    );

    expect(client.buildErrors['sota'], contains('Unexpected token'));
  });

  group('mergeDevExtensions', () {
    const asset = ExtensionInfo(key: 'pota', file: 'pota.js', core: false, name: 'Parks on the Air');
    const other = ExtensionInfo(key: 'sota', file: 'sota.js', core: false, name: 'Summits on the Air');

    test('a dev extension replaces the shipped one of the same key', () {
      const dev = ExtensionInfo(key: 'pota', file: 'pota.js', core: false, name: 'POTA (dev)', source: ExtensionSource.dev);

      final merged = mergeDevExtensions([asset, other], [dev]);

      // Replacing rather than appending is what lets an author iterate on an
      // extension that already ships. Appending would leave two 'pota' entries
      // and the runtime would refuse the second as a duplicate key — the dev
      // one would never load, and nothing would say why.
      expect(merged.map((i) => i.name), ['POTA (dev)', 'Summits on the Air']);
    });

    test('a dev extension with a new key is appended', () {
      const fresh = ExtensionInfo(key: 'newthing', file: 'newthing.js', core: false, name: 'New Thing', source: ExtensionSource.dev);

      expect(mergeDevExtensions([asset], [fresh]).map((i) => i.key), ['pota', 'newthing']);
    });

    test('asset order survives, so the panel does not reshuffle', () {
      const dev = ExtensionInfo(key: 'sota', file: 'sota.js', core: false, name: 'SOTA (dev)', source: ExtensionSource.dev);

      expect(mergeDevExtensions([asset, other], [dev]).map((i) => i.key), ['pota', 'sota']);
    });

    test('no dev extensions leaves the list exactly as it was', () {
      expect(mergeDevExtensions([asset, other], const []), [asset, other]);
    });
  });

  group('a release build takes from a dev server only keys the app has no extension for', () {
    // A dev bundle runs under the key it claims, and the logins, settings and
    // (for ham2k-lofi) the sync device key the app holds for that key follow
    // it. In a release build the server is whatever address was typed, so a
    // key the app already has would hand all of that to its code.
    const shipped = ExtensionInfo(key: 'pota', file: 'pota.js', core: false, name: 'Parks on the Air');
    const installed = ExtensionInfo(key: 'hota-official', file: 'hota.js', core: false, name: 'HOTA', source: ExtensionSource.installed);

    test('devKeyRefusal: reserved names and taken keys', () {
      expect(devKeyRefusal('ham2k-lofi', taken: const {}), contains('reserved'));
      expect(devKeyRefusal('ham2k', taken: const {}), contains('reserved'));
      expect(devKeyRefusal('pota', taken: const {'pota'}), contains('already an extension'));
      expect(devKeyRefusal('k2hrc-dev-loop', taken: const {'pota'}), isNull);
    });

    test('devKeyRefusal: a key under or over a taken one, whose stored logins and settings it would answer for', () {
      // An exact match alone lets a dev server claim the key an installed
      // extension stores an account under, and be handed the login.
      const taken = {'w7abc-lakes'};
      expect(devKeyRefusal('w7abc-lakes_spots', taken: taken), isNotNull);
      expect(devKeyRefusal('w7abc-lakes-spots', taken: taken), contains('overlaps "w7abc-lakes"'));
      expect(devKeyRefusal('w7abc', taken: taken), contains('overlaps "w7abc-lakes"'), reason: 'a bundle may define extensions under its own key');
      expect(devKeyRefusal('w7abc-lakeside', taken: taken), isNull, reason: 'a shared beginning is not a shared namespace');
      expect(devKeyRefusal('w7abc-notes', taken: taken), isNull, reason: 'one author may have several');
    });

    test('devKeyRefusal: a key no install could have, whatever is taken', () {
      // The app stores an extension's things under `<key>_<name>`, so a key
      // holding a `_` could name another extension's.
      for (final key in ['w7abc-lakes_spots', 'ham2k_lofi', 'W7ABC-lakes', '-lakes', 'w7abc/lakes', '']) {
        expect(devKeyRefusal(key, taken: const {}), contains('not a usable extension key'), reason: key);
      }
    });

    _SpyExtensionService releaseService() => _SpyExtensionService()
      ..devServerMayReplace = false
      ..debugSetAvailableExtensions([shipped, installed]);

    test('connecting loads the new key, and says which ones it kept', () async {
      final stub = devServer(
        extensions: [
          for (final key in ['pota', 'hota-official', 'ham2k-lofi', 'k2hrc-dev-loop']) {'key': key, 'file': '$key.js', 'core': false, 'name': key},
        ],
      );
      final service = releaseService();
      final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
      addTearDown(client.dispose);

      await client.connect('http://192.168.1.20:8787');

      expect(client.state, DevServerState.connected, reason: client.lastError);
      expect(service.devBundleSets.single.keys, ['k2hrc-dev-loop']);
      expect(client.servedKeys, ['k2hrc-dev-loop']);
      expect(client.refused.keys, unorderedEquals(['pota', 'hota-official', 'ham2k-lofi']));
      expect(stub.requested.map((u) => u.path), isNot(contains('/pota.js')), reason: 'a refused bundle is not even fetched');
    });

    test('a server offering only keys the app has fails to connect, saying why', () async {
      final service = releaseService();
      final client = ExtensionDevClient(extensions: service, httpClient: devServer().client);
      addTearDown(client.dispose);

      await client.connect('http://192.168.1.20:8787');

      expect(client.state, DevServerState.failed);
      expect(client.lastError, contains('"pota" is already an extension'));
      expect(service.devBundleSets.single, isEmpty, reason: 'back to the app\'s own extensions');
    });

    test('a reload naming a key the app has is not applied', () async {
      final stub = devServer(
        extensions: [
          {'key': 'k2hrc-dev-loop', 'file': 'k2hrc-dev-loop.js', 'core': false, 'name': 'Loop'},
        ],
      );
      final service = releaseService();
      final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
      addTearDown(client.dispose);
      await client.connect('http://192.168.1.20:8787');

      client.debugHandleEventLine('data: ${jsonEncode({'type': 'reload', 'key': 'pota', 'file': 'pota.js', 'core': false, 'name': 'pota'})}');
      await pumpEventQueue();

      expect(service.applied, isEmpty);
      expect(client.refused.keys, ['pota']);
    });

    test('a key an installed extension stores a login under is not taken, on connect or on a reload', () async {
      Map<String, dynamic> entry(String key) => {'key': key, 'file': '$key.js', 'core': false, 'name': key};
      final stub = devServer(
        extensions: [
          for (final key in ['hota-official_spots', 'hota-official-spots', 'k2hrc-dev-loop']) entry(key),
        ],
      );
      final service = releaseService();
      final client = ExtensionDevClient(extensions: service, httpClient: stub.client);
      addTearDown(client.dispose);

      await client.connect('http://192.168.1.20:8787');

      expect(service.devBundleSets.single.keys, ['k2hrc-dev-loop']);
      expect(client.refused.keys, unorderedEquals(['hota-official_spots', 'hota-official-spots']));

      // A server can wait until it is connected to name the key.
      for (final key in ['hota-official_other', 'hota-official-other']) {
        client.debugHandleEventLine('data: ${jsonEncode({'type': 'reload', ...entry(key)})}');
      }
      await pumpEventQueue();

      expect(service.applied, isEmpty);
      expect(client.refused.keys, containsAll(['hota-official_other', 'hota-official-other']));
    });

    test('the service refuses the key itself, whoever hands it the bundle', () async {
      // The client checks first; this is the check that holds when it does not.
      final service = ExtensionService()
        ..devServerMayReplace = false
        ..debugSetAvailableExtensions([shipped, installed]);
      const dev = ExtensionInfo(key: 'pota', file: 'pota.js', core: false, name: 'pota', source: ExtensionSource.dev);

      await expectLater(service.setDevBundles({'pota': (source: '', info: dev)}), throwsFormatException);
      await expectLater(service.applyDevBundle('hota-official', source: '', info: dev), throwsFormatException);
      await expectLater(service.setDevBundles({'hota-official_spots': (source: '', info: dev)}), throwsFormatException);
      await expectLater(service.applyDevBundle('hota-official-spots', source: '', info: dev), throwsFormatException);
      expect(service.isDevExtension('pota'), isFalse);
      expect(service.isDevExtension('hota-official'), isFalse);
    });

    test('a debug build may replace any of them, which the in-repo loop needs', () async {
      final service = _SpyExtensionService()..debugSetAvailableExtensions([shipped, installed]);

      expect(service.devServerMayReplace, isTrue, reason: 'tests run as a debug build');
      expect(await service.devServerRefusal('pota'), isNull);
      expect(await service.devServerRefusal('ham2k-lofi'), isNull);
    });
  });

  group('several dev servers at once', () {
    const notes = ExtensionInfo(key: 'w7abc-notes', file: 'w7abc-notes.js', core: false, name: 'notes', source: ExtensionSource.dev);
    const keyer = ExtensionInfo(key: 'w7abc-keyer', file: 'w7abc-keyer.js', core: false, name: 'keyer', source: ExtensionSource.dev);

    test('each server replaces only its own extensions, so one project connecting or leaving leaves the others running', () async {
      final service = _NoRuntimeExtensionService();
      await service.setDevBundles({'w7abc-notes': (source: 'notes', info: notes)}, server: 'link:0');
      await service.setDevBundles({'w7abc-keyer': (source: 'keyer', info: keyer)}, server: 'link:1');
      expect(service.isDevExtension('w7abc-notes'), isTrue);
      expect(service.isDevExtension('w7abc-keyer'), isTrue);

      await service.setDevBundles(const {}, server: 'link:0');
      expect(service.isDevExtension('w7abc-notes'), isFalse);
      expect(service.isDevExtension('w7abc-keyer'), isTrue, reason: 'the other project disconnecting must not take this one\'s code away');
    });

    test('a key another server holds is refused, so two projects can never take turns replacing each other\'s code', () async {
      final service = _NoRuntimeExtensionService();
      await service.setDevBundles({'w7abc-notes': (source: 'first', info: notes)}, server: 'link:0');

      expect(await service.devServerRefusal('w7abc-notes', server: 'link:1'), contains('another dev server'));
      expect(await service.devServerRefusal('w7abc-notes', server: 'link:0'), isNull, reason: 'its own server reloads it on every save');
      await expectLater(service.setDevBundles({'w7abc-notes': (source: 'second', info: notes)}, server: 'link:1'), throwsFormatException);
      await expectLater(service.applyDevBundle('w7abc-notes', source: 'second', info: notes, server: 'link:1'), throwsFormatException);

      await service.setDevBundles(const {}, server: 'link:0');
      expect(await service.devServerRefusal('w7abc-notes', server: 'link:1'), isNull, reason: 'free once its holder lets go');
    });

    test('a server\'s reboot is one begun after its bundles were added, and a server with nothing to change reboots nothing', () async {
      final service = _NoRuntimeExtensionService();
      await service.setDevBundles({'w7abc-notes': (source: 'notes', info: notes)}, server: 'link:0');
      expect(service.restarts, [
        true,
      ], reason: 'another server\'s reboot may be under way, begun before these bundles were added: joining it reports connected while the old code runs');

      await service.setDevBundles(const {}, server: 'link:1');
      expect(service.restarts, hasLength(1), reason: 'a client retrying a failed connect would restart every extension on each try');
    });

    test('two servers offering the same key at once: one takes it, the other is refused', () async {
      final service = _SlowIndexExtensionService()..devServerMayReplace = false;
      Future<String> outcome(String server) =>
          service.setDevBundles({'w7abc-notes': (source: server, info: notes)}, server: server).then((_) => 'took it', onError: (Object _) => 'refused');
      final first = outcome('link:0');
      final second = outcome('link:1');
      service.gate.complete();

      // Both pass the check made before the await; without a second look right
      // before the write, the later one takes the key and the first reports
      // connected while its saves are refused.
      expect([await first, await second], ['took it', 'refused']);
    });

    test('a save still fetching when its tool is disconnected never brings the extension back', () async {
      var holdBundles = false;
      final release = Completer<void>();
      final stub = devServer(
        extensions: [
          {'key': 'w7abc-notes', 'file': 'w7abc-notes.js', 'core': false, 'name': 'notes'},
        ],
        beforeBundle: () => holdBundles ? release.future : Future.value(),
      );
      final service = _NoRuntimeExtensionService();
      final client = ExtensionDevClient(extensions: service, server: 'link:0', httpClient: stub.client);
      addTearDown(client.dispose);
      await client.connect('http://127.0.0.1:8787');
      expect(service.isDevExtension('w7abc-notes'), isTrue);

      holdBundles = true;
      client.debugHandleEventLine('data: ${jsonEncode({'type': 'reload', 'key': 'w7abc-notes', 'file': 'w7abc-notes.js', 'core': false, 'name': 'notes'})}');
      await pumpEventQueue();
      final disconnected = client.disconnect();
      release.complete();
      await disconnected;
      await pumpEventQueue();

      expect(service.isDevExtension('w7abc-notes'), isFalse, reason: 'the operator disconnected it; nothing serves it any more');
      expect(
        await service.devServerRefusal('w7abc-notes', server: 'link:1'),
        isNull,
        reason: 'held by a server nobody runs, the key would refuse every later tool for the session',
      );
    });

    test('a client limited to the keys the operator allowed refuses the rest of what its server offers', () async {
      final stub = devServer(
        extensions: [
          {'key': 'pota', 'file': 'pota.js', 'core': false, 'name': 'pota'},
          {'key': 'w7abc-notes', 'file': 'w7abc-notes.js', 'core': false, 'name': 'notes'},
        ],
      );
      final service = _SpyExtensionService();
      final client = ExtensionDevClient(extensions: service, server: 'link:0', only: {'w7abc-notes'}, httpClient: stub.client);
      addTearDown(client.dispose);

      await client.connect('http://127.0.0.1:8787');

      expect(client.servedKeys, ['w7abc-notes']);
      expect(service.devBundleSets.single.keys, ['w7abc-notes']);
      expect(client.refused.keys, ['pota'], reason: 'a tool allowed for one extension must not slip another in beside it');

      client.debugHandleEventLine('data: ${jsonEncode({'type': 'reload', 'key': 'pota', 'file': 'pota.js', 'core': false, 'name': 'pota'})}');
      await pumpEventQueue();
      expect(service.applied, isEmpty, reason: 'nor through a reload');
    });
  });

  group('devServerAtLaunch', () {
    test('a release build connects at launch to nothing it was not told this launch', () {
      expect(devServerAtLaunch(flag: '', developerMode: true, reconnect: true, saved: '10.0.0.5:8787', debugBuild: false), '');
    });

    test('a debug build reconnects to the saved address with developer mode on and the toggle set', () {
      expect(devServerAtLaunch(flag: '', developerMode: true, reconnect: true, saved: '10.0.0.5:8787', debugBuild: true), '10.0.0.5:8787');
      expect(devServerAtLaunch(flag: '', developerMode: false, reconnect: true, saved: '10.0.0.5:8787', debugBuild: true), '');
      expect(devServerAtLaunch(flag: '', developerMode: true, reconnect: false, saved: '10.0.0.5:8787', debugBuild: true), '');
    });

    test('the launch flag outranks the saved address', () {
      expect(devServerAtLaunch(flag: 'localhost:8787', developerMode: false, reconnect: false, saved: '10.0.0.5:8787', debugBuild: true), 'localhost:8787');
    });
  });
}
