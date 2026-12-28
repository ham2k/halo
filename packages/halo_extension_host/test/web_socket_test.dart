// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.webSocket` — a live connection an extension holds open to a host its
// manifest's `webSockets` declares.
//
// Every test here talks to a REAL server on loopback, through the host's real
// path: the allowlist, the scheme rule, the kernel's identity stamp and the
// bridge that carries frames back into the sandbox outside any hook call.
// Loopback is what makes that possible without a certificate — plain `ws://`
// to a local-network address is exactly the case the rule admits.
//
// The extension below drives the kernel's socket surface directly, the way
// the SDK's `host.webSocket` does, so the refusals are the host's and not the
// SDK's (sdk/src/webSocket.test.ts covers the wrapper).

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_extension_host/src/socket_connect_io.dart' show handshakeConnection, handshakePort;

import 'support/bundles.dart';

/// An extension that opens named sockets and records every event they get.
///
/// Wrapped in its own closure as a built bundle is: two of these sharing
/// top-level `var`s would share one `call`, and whichever activated last would
/// send every socket request under its own identity.
String _socketExtension(String key) =>
    '''
(function () {
var call = null
var sockets = {}
var events = []
__halo.defineExtension({
  key: '$key',
  name: 'Sockets',
  version: '0.0.1',
  onActivation: function (api) {
    call = api.hostCall
    api.registerHook('bench', { key: '$key', hook: {
      open: async function (args) {
        var id = __halo.registerSocket(function (e) {
          var copy = { socket: args.name }
          for (var k in e) copy[k] = e[k]
          events.push(copy)
        })
        sockets[args.name] = id
        try {
          var opening = call('webSocketOpen', { socketId: id, url: args.url })
          if (args.closeAtOnce) await call('webSocketClose', { socketId: id })
          await opening
          return 'accepted'
        } catch (e) {
          return 'refused: ' + e.message
        }
      },
      send: async function (args) {
        var id = args.socketId !== undefined ? args.socketId : sockets[args.name]
        try {
          await call('webSocketSend', args.binary !== undefined ? { socketId: id, binary: args.binary } : { socketId: id, data: args.data })
          return 'sent'
        } catch (e) {
          return 'refused: ' + e.message
        }
      },
      close: async function (args) { await call('webSocketClose', { socketId: sockets[args.name], code: 1000 }) },
      socketId: async function (args) { return sockets[args.name] },
      events: async function () { return events },
    }})
  },
})
})()
''';

/// An extension that opens a socket under an id it did not register.
const _intruderExtension = '''
(function () {
__halo.defineExtension({
  key: 'intruder',
  name: 'Intruder',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('bench', { key: 'intruder', hook: {
      reserve: async function (args) {
        var ids = []
        for (var i = 0; i < args.count; i++) ids.push(__halo.registerSocket(function () {}))
        return ids
      },
      claim: async function (args) {
        try {
          await api.hostCall('webSocketOpen', { socketId: args.socketId, url: args.url })
          return 'accepted'
        } catch (e) {
          return 'refused: ' + e.message
        }
      },
    }})
  },
})
})()
''';

/// A loopback server that records what reaches it and echoes it back, text
/// as text and bytes as bytes.
class _Server {
  final HttpServer _http;
  final connections = <WebSocket>[];
  final userAgents = <String?>[];
  final received = <Object?>[];
  final closed = <int?>[];

  _Server(this._http) {
    _http.listen((request) async {
      userAgents.add(request.headers.value('user-agent'));
      // Holds the handshake open, so a test can act while the client is
      // still connecting.
      if (request.uri.path == '/slow') await Future<void>.delayed(const Duration(milliseconds: 200));
      final socket = await WebSocketTransformer.upgrade(request);
      connections.add(socket);
      socket.listen(
        (data) {
          received.add(data);
          if (data == 'big please') {
            socket.add('x' * (maxWebSocketFrameSize + 1));
          } else if (data is String) {
            socket.add('echo:$data');
          } else {
            socket.add(data);
          }
        },
        onDone: () {
          closed.add(socket.closeCode);
          // Completes the closing handshake: without the echo the client sees
          // the connection drop, not close.
          socket.close(socket.closeCode);
        },
      );
    });
  }

  static Future<_Server> start() async => _Server(await HttpServer.bind(InternetAddress.loopbackIPv4, 0));

  String get url => 'ws://127.0.0.1:${_http.port}/feed';

  Future<void> stop() => _http.close(force: true);
}

void main() {
  requireBundles();

  late _Server server;
  setUp(() async {
    server = await _Server.start();
    addTearDown(server.stop);
  });

  Future<ExtensionHost> hostWith(
    List<ExtensionBundle> extensions, {
    Map<String, List<String>> webSockets = const {},
    Map<String, List<String>> domains = const {},
    String? userAgent,
    bool developerMode = false,
  }) async {
    final host = await ExtensionHost.start(
      kernelSource: bundleSource('kernel'),
      extensions: extensions,
      fetchAllowlists: domains,
      webSocketAllowlists: webSockets,
      userAgent: userAgent,
      developerMode: developerMode,
      useIsolate: false,
    );
    addTearDown(host.dispose);
    await host.activated;
    return host;
  }

  Future<Object?> call(ExtensionHost host, String key, String method, [Map<String, Object?> args = const {}]) =>
      host.invokeHook('bench', key: key, method: method, args: args);

  Future<List<Map>> events(ExtensionHost host, String key) async => ((await call(host, key, 'events')) as List).cast<Map>();

  /// Polls until [condition] holds. Socket events arrive on the network's
  /// schedule, not the test's, so a fixed wait would either flake or waste time.
  Future<void> until(FutureOr<bool> Function() condition, {String reason = 'condition'}) async {
    final waited = Stopwatch()..start();
    while (!await condition()) {
      if (waited.elapsed > const Duration(seconds: 5)) fail('timed out waiting for $reason');
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  }

  Future<bool> sawEvent(ExtensionHost host, String key, String type) async => (await events(host, key)).any((e) => e['type'] == type);

  test('a declared local socket opens, carries frames both ways, and closes', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );

    expect(await call(host, 'socks', 'open', {'name': 'a', 'url': server.url}), 'accepted');
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    expect(await call(host, 'socks', 'send', {'name': 'a', 'data': 'hello'}), 'sent');
    // The echo reaches the extension's listener with no hook call in flight to
    // carry it: that is the bridge this feature adds, and the thing a
    // request/response-only host could not do.
    await until(() async => (await events(host, 'socks')).any((e) => e['type'] == 'message' && e['data'] == 'echo:hello'), reason: 'echo');
    expect(server.received, ['hello']);

    await call(host, 'socks', 'close', {'name': 'a'});
    await until(() => sawEvent(host, 'socks', 'close'), reason: 'close');
    final close = (await events(host, 'socks')).last;
    expect(close['type'], 'close', reason: 'close is always the last event');
    expect(close['code'], 1000);
    expect(close['wasClean'], true);
  });

  test('a host the manifest does not list is refused before any connection', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['stream.example.com'],
      },
    );

    final answer = await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});

    expect(answer, contains("'127.0.0.1' is not in extension 'socks's declared webSockets"));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(server.connections, isEmpty, reason: 'a refusal that still connects has refused nothing');
  });

  test('declaring a host under domains grants fetch, not a socket', () async {
    // The mutation this catches: the socket check reading `fetchAllowlists`.
    // Consent to requests is not consent to a standing connection.
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      domains: {
        'socks': ['127.0.0.1'],
      },
    );

    expect(await call(host, 'socks', 'open', {'name': 'a', 'url': server.url}), startsWith('refused'));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(server.connections, isEmpty);
  });

  test('plain ws:// is refused to a host off the local network, even a declared one', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['stream.example.com'],
      },
    );

    final answer = await call(host, 'socks', 'open', {'name': 'a', 'url': 'ws://stream.example.com/feed'});

    expect(answer, contains('plain ws:// is only allowed to a local-network address'));
  });

  test('one extension cannot send on a socket another opened', () async {
    // Socket ids come from one shared kernel counter, so they are trivially
    // guessable. Only the kernel-stamped caller identity keeps them apart.
    final host = await hostWith(
      [ExtensionBundle(key: 'owner', source: _socketExtension('owner')), ExtensionBundle(key: 'intruder', source: _socketExtension('intruder'))],
      webSockets: {
        'owner': ['127.0.0.1'],
        'intruder': ['127.0.0.1'],
      },
    );
    await call(host, 'owner', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'owner', 'open'), reason: 'open');
    final ownersId = await call(host, 'owner', 'socketId', {'name': 'a'});

    final answer = await call(host, 'intruder', 'send', {'socketId': ownersId, 'data': 'forged'});

    expect(answer, contains('is not open'));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(server.received, isEmpty);
  });

  test('an extension may hold only so many sockets at once', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    for (var i = 0; i < maxWebSocketsPerExtension; i++) {
      expect(await call(host, 'socks', 'open', {'name': 's$i', 'url': server.url}), 'accepted');
    }

    expect(await call(host, 'socks', 'open', {'name': 'extra', 'url': server.url}), contains('already has $maxWebSocketsPerExtension sockets open'));
  });

  /// Opens and lets go of [key]'s sockets in turns of four, waiting for each
  /// turn's closes, so the live cap never bites: what is counted is the opening.
  Future<void> openTwelve(ExtensionHost host, String key) async {
    var closed = 0;
    for (var i = 0; i < maxWebSocketConnectsPerMinute; i++) {
      expect(await call(host, key, 'open', {'name': 's$i', 'url': server.url, 'closeAtOnce': true}), 'accepted');
      if (i % maxWebSocketsPerExtension == maxWebSocketsPerExtension - 1) {
        closed += maxWebSocketsPerExtension;
        final want = closed;
        await until(() async => (await events(host, key)).where((e) => e['type'] == 'close').length >= want, reason: '$want closes');
      }
    }
  }

  test('opening more than twelve sockets in a minute is refused, however few are open', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await openTwelve(host, 'socks');

    expect(
      await call(host, 'socks', 'open', {'name': 'extra', 'url': server.url}),
      contains('has opened $maxWebSocketConnectsPerMinute sockets in the last minute'),
    );
  });

  test("a sub-extension opens on its bundle's twelve a minute, not twelve of its own", () async {
    // One bundle defining both; `domains` is the registry the host resolves
    // bundles against, so the bundle is listed there with nothing declared.
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: '${_socketExtension('socks')};${_socketExtension('socks-sub')}')],
      domains: {'socks': []},
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await openTwelve(host, 'socks');

    expect(
      await call(host, 'socks-sub', 'open', {'name': 'extra', 'url': server.url}),
      contains('bundle socks has opened $maxWebSocketConnectsPerMinute sockets in the last minute'),
    );
  });

  test('binary frames cross both ways as bytes', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    expect(await call(host, 'socks', 'send', {'name': 'a', 'binary': 'AQID'}), 'sent');

    await until(() => sawEvent(host, 'socks', 'message'), reason: 'the echo');
    // The server must see BYTES: a host that sent the base64 text instead
    // would pass a round trip through an echo server just as well.
    expect(server.received.single, [1, 2, 3]);
    expect((await events(host, 'socks')).firstWhere((e) => e['type'] == 'message')['binary'], 'AQID');
  });

  test('a binary frame past the limit is refused before it is decoded', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    // Not Base64 at all, so the answer says which check ran first: a host
    // that decodes before it measures allocates whatever a bundle sends, and
    // names the encoding instead of the size.
    final oversized = '!' * (maxWebSocketFrameSize * 2);
    expect(await call(host, 'socks', 'send', {'name': 'a', 'binary': oversized}), contains('webSocket: message too big'));
    // The largest frame still crosses: the limit is on the bytes, not on
    // their longer encoding.
    expect(await call(host, 'socks', 'send', {'name': 'a', 'binary': base64Encode(Uint8List(maxWebSocketFrameSize))}), 'sent');
  });

  test('an oversized frame closes the socket with 1009 rather than arriving cut short', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    await call(host, 'socks', 'send', {'name': 'a', 'data': 'big please'});

    await until(() => sawEvent(host, 'socks', 'close'), reason: 'close');
    final seen = await events(host, 'socks');
    expect(seen.where((e) => e['type'] == 'message'), isEmpty);
    expect(seen.last['code'], 1009);
  });

  test('a socket closed while still connecting never reports open', () async {
    // The handshake can complete after the extension has already let go; an
    // `open` then would put a closing socket back to open.
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );

    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url.replaceFirst('/feed', '/slow'), 'closeAtOnce': true});

    await until(() => sawEvent(host, 'socks', 'close'), reason: 'close');
    expect((await events(host, 'socks')).map((e) => e['type']), isNot(contains('open')));
  });

  test('the handshake carries the canonical User-Agent', () async {
    // docs/design/network.md: a call that can carry the header must. A
    // browser cannot set it, which socket_connect.dart accounts for; every
    // native build can.
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
      userAgent: 'Ham2K-Test/1.0',
    );

    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});

    await until(() => server.userAgents.isNotEmpty, reason: 'the handshake');
    expect(server.userAgents, ['Ham2K-Test/1.0']);
  });

  test("a handshake redirected off the judged host and port never connects", () async {
    // dart:io follows a redirect on the handshake GET, headers and all: the
    // allowlist would then have judged only the first hop, and the socket
    // would end wherever the admitted host pointed it.
    final redirector = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => redirector.close(force: true));
    redirector.listen((request) {
      request.response
        ..statusCode = HttpStatus.found
        ..headers.set(HttpHeaders.locationHeader, server.url.replaceFirst('ws://', 'http://'));
      request.response.close();
    });
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );

    await call(host, 'socks', 'open', {'name': 'a', 'url': 'ws://127.0.0.1:${redirector.port}/feed'});

    await until(() async => (await events(host, 'socks')).any((e) => e['type'] == 'close' || e['type'] == 'error'), reason: 'the failure');
    expect(await sawEvent(host, 'socks', 'open'), isFalse);
    expect(server.connections, isEmpty, reason: 'the redirect target is a host nobody judged');
  });

  test('a socket that names no port connects on its scheme\'s own', () {
    // Uri knows no default port for ws or wss, and dart:io rebuilds the
    // handshake as https://host:0/: pinned to the port as spelled, every
    // socket that names none would dial port 0 and never connect.
    expect(handshakePort(Uri.parse('wss://feed.example.com/x')), 443);
    expect(handshakePort(Uri.parse('https://feed.example.com:0/x')), 443);
    expect(handshakePort(Uri.parse('ws://feed.example.com/x')), 80);
    expect(handshakePort(Uri.parse('wss://feed.example.com:8443/x')), 8443);
  });

  test('and so does one whose address is judged as it connects', () async {
    final dialled = <(Object?, int)>[];
    await IOOverrides.runZoned(
      () async {
        final connecting = await handshakeConnection(Uri.parse('ws://192.0.2.7/x'), Uri.parse('http://192.0.2.7:0/x'), null, null, guarded: true);
        await expectLater(connecting.socket, throwsA(isA<SocketException>()));
      },
      socketConnect: (host, port, {sourceAddress, sourcePort = 0, timeout}) {
        dialled.add(((host as InternetAddress).address, port));
        throw const SocketException('nothing is dialled here');
      },
    );
    expect(dialled, [('192.0.2.7', 80)]);
  });

  group('the local entry', () {
    test('admits a local address the manifest never names', () async {
      final host = await hostWith(
        [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
        webSockets: {
          'socks': [localNetworkEntry],
        },
      );

      expect(await call(host, 'socks', 'open', {'name': 'a', 'url': server.url}), 'accepted');
      await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');
    });

    test('admits nothing past the local network, even over wss://', () async {
      final host = await hostWith(
        [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
        webSockets: {
          'socks': [localNetworkEntry],
        },
      );

      expect(await call(host, 'socks', 'open', {'name': 'a', 'url': 'wss://stream.example.com/feed'}), contains('is not in extension'));
    });
  });

  // What listens on the operator's own machine and network, a radio's control
  // port among it, takes orders from whoever connects. The install screen
  // shows an entry, not that it reaches there.
  group('a wildcard', () {
    test('does not reach the local network by an address or a name of its own', () async {
      final host = await hostWith(
        [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
        webSockets: {
          'socks': ['*', '*.local'],
        },
      );

      for (final url in [server.url, 'ws://radio.local:50001/', 'wss://192.168.1.50/', 'ws://[::1]/']) {
        expect(await call(host, 'socks', 'open', {'name': 'a', 'url': url}), contains('is on the local network'), reason: url);
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(server.connections, isEmpty);
    });

    // The spelling is judged before the socket opens, and does not show where a
    // name leads. A multicast address stands in for such a name: the spelling
    // rule has no range for it, and it needs no resolver.
    test('is judged again by the address it comes to', () async {
      Future<String> failure(List<String> entries, {bool developerMode = false}) async {
        final host = await hostWith(
          [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
          webSockets: {'socks': entries},
          developerMode: developerMode,
        );
        expect(await call(host, 'socks', 'open', {'name': 'a', 'url': 'wss://224.0.0.251/'}), 'accepted');
        await until(() => sawEvent(host, 'socks', 'close'), reason: 'close');
        return (await events(host, 'socks')).firstWhere((e) => e['type'] == 'error')['message'] as String;
      }

      final refused = contains('resolves to the local network');
      // Past any proxy this machine is behind: the address is the proxy's to judge there.
      await HttpOverrides.runZoned(findProxyFromEnvironment: (_, _) => 'DIRECT', () async {
        expect(await failure(['*']), refused);
        expect(await failure(['224.0.0.251']), isNot(refused), reason: 'an entry naming it');
        expect(await failure(['*', localNetworkEntry]), isNot(refused), reason: 'the local entry beside a wildcard');
        expect(await failure(['*'], developerMode: true), isNot(refused), reason: 'developer mode');
      });
    });

    test('admits every host off it', () async {
      final host = await hostWith(
        [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
        webSockets: {
          'socks': ['*'],
        },
      );

      // Refused for its scheme alone, which is judged once the host has
      // passed: an address that opened would connect.
      expect(await call(host, 'socks', 'open', {'name': 'a', 'url': 'ws://stream.example.com/feed'}), contains('plain ws:// is only allowed'));
    });

    test('reaches it beside the local entry, and in developer mode', () async {
      for (final (entries, developerMode) in [
        (['*', localNetworkEntry], false),
        (['*'], true),
      ]) {
        final host = await hostWith(
          [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
          webSockets: {'socks': entries},
          developerMode: developerMode,
        );

        expect(await call(host, 'socks', 'open', {'name': 'a', 'url': server.url}), 'accepted', reason: '$entries, developer mode $developerMode');
        await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');
      }
    });
  });

  test('reloading an extension closes the sockets its old code held', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    await host.reloadBundle(ExtensionBundle(key: 'socks', source: _socketExtension('socks')));

    // Nothing in the new code can reach the old socket, so left open it would
    // hold a connection, and a place against the cap, for the whole session.
    await until(() => server.closed.isNotEmpty, reason: 'the server to see the close');
    expect(server.closed, [1000]);
  });

  test('reloading a bundle leaves alone a separate bundle named after it', () async {
    // `foo-bar` is its own bundle, not one `foo` defined. The kernel knows
    // that; a host matching owners by key prefix would not, and would close
    // foo-bar's socket without its listener ever hearing.
    final host = await hostWith(
      [ExtensionBundle(key: 'foo', source: _socketExtension('foo')), ExtensionBundle(key: 'foo-bar', source: _socketExtension('foo-bar'))],
      webSockets: {
        'foo': ['127.0.0.1'],
        'foo-bar': ['127.0.0.1'],
      },
    );
    await call(host, 'foo', 'open', {'name': 'a', 'url': server.url});
    await call(host, 'foo-bar', 'open', {'name': 'a', 'url': server.url});
    await until(() async => await sawEvent(host, 'foo', 'open') && await sawEvent(host, 'foo-bar', 'open'), reason: 'both open');

    await host.reloadBundle(ExtensionBundle(key: 'foo', source: _socketExtension('foo')));
    await until(() => server.closed.isNotEmpty, reason: "foo's socket to close");

    expect(server.closed, hasLength(1));
    expect(await call(host, 'foo-bar', 'send', {'name': 'a', 'data': 'still here'}), 'sent');
  });

  test('another extension naming a socket id does not take over its listener', () async {
    // The intruder's open is refused by the host (the id is in use), but the
    // kernel must not have recorded it as the owner first — or reloading the
    // intruder would drop the real owner's listener and close its socket.
    final host = await hostWith(
      [ExtensionBundle(key: 'owner', source: _socketExtension('owner')), const ExtensionBundle(key: 'intruder', source: _intruderExtension)],
      webSockets: {
        'owner': ['127.0.0.1'],
        'intruder': ['127.0.0.1'],
      },
    );
    await call(host, 'owner', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'owner', 'open'), reason: 'open');
    final ownersId = await call(host, 'owner', 'socketId', {'name': 'a'});
    expect(await call(host, 'intruder', 'claim', {'socketId': ownersId, 'url': server.url}), contains('already in use'));

    await host.reloadBundle(const ExtensionBundle(key: 'intruder', source: _intruderExtension));

    expect(await call(host, 'owner', 'send', {'name': 'a', 'data': 'mine'}), 'sent');
    await until(() async => (await events(host, 'owner')).any((e) => e['data'] == 'echo:mine'), reason: 'the echo');
  });

  test('an id not yet handed out cannot be claimed ahead of its owner', () async {
    // Ids come from one counter, so the next few are predictable. Opening one
    // early would make the real owner's open fail as "already open", and the
    // squatter's socket would have no kernel owner, so its own reload would
    // never close it.
    final host = await hostWith(
      [ExtensionBundle(key: 'owner', source: _socketExtension('owner')), const ExtensionBundle(key: 'intruder', source: _intruderExtension)],
      webSockets: {
        'owner': ['127.0.0.1'],
        'intruder': ['127.0.0.1'],
      },
    );

    expect(await call(host, 'intruder', 'claim', {'socketId': 1, 'url': server.url}), contains('is not reserved'));

    expect(await call(host, 'owner', 'open', {'name': 'a', 'url': server.url}), 'accepted');
    await until(() => sawEvent(host, 'owner', 'open'), reason: 'open');
    expect(server.connections, hasLength(1), reason: "only the owner's socket may have connected");
  });

  test('ids reserved and never opened do not pile up: the oldest give way to the newest sixty-four', () async {
    // Any script can reserve an id, and a reservation keeps its listener
    // alive until something opens or closes it: reserved in a loop and never
    // opened, they are kept for good.
    final host = await hostWith(
      [ExtensionBundle(key: 'owner', source: _socketExtension('owner')), const ExtensionBundle(key: 'intruder', source: _intruderExtension)],
      webSockets: {
        'owner': ['127.0.0.1'],
        'intruder': ['127.0.0.1'],
      },
    );
    final reserved = (await call(host, 'intruder', 'reserve', {'count': 1000}) as List).cast<int>();

    expect(await call(host, 'intruder', 'claim', {'socketId': reserved.first, 'url': server.url}), contains('is not reserved'));
    expect(await call(host, 'intruder', 'claim', {'socketId': reserved[reserved.length - 65], 'url': server.url}), contains('is not reserved'));
    expect(await call(host, 'intruder', 'claim', {'socketId': reserved[reserved.length - 64], 'url': server.url}), 'accepted');
    expect(await call(host, 'intruder', 'claim', {'socketId': reserved.last, 'url': server.url}), 'accepted');

    // A socket opened as it is reserved, as the SDK opens every one, is
    // never the one that gives way.
    expect(await call(host, 'owner', 'open', {'name': 'a', 'url': server.url}), 'accepted');
    await until(() => sawEvent(host, 'owner', 'open'), reason: 'open');
  });

  test('disposing the host closes every socket', () async {
    final host = await hostWith(
      [ExtensionBundle(key: 'socks', source: _socketExtension('socks'))],
      webSockets: {
        'socks': ['127.0.0.1'],
      },
    );
    await call(host, 'socks', 'open', {'name': 'a', 'url': server.url});
    await until(() => sawEvent(host, 'socks', 'open'), reason: 'open');

    await host.dispose();

    await until(() => server.closed.isNotEmpty, reason: 'the server to see the close');
  });

  group('isLocalNetworkHost', () {
    test('admits loopback, private ranges and local names', () {
      for (final host in [
        'localhost',
        'shack.local',
        '127.0.0.1',
        '10.1.2.3',
        '172.16.0.1',
        '172.31.255.255',
        '192.168.1.20',
        '169.254.1.1',
        // Carrier NAT and overlay networks: the operator's tailnet peers.
        '100.64.0.1',
        '100.127.255.255',
        // Reserved for local protocol use, and for benchmarking.
        '192.0.0.1',
        '198.18.0.1',
        '198.19.255.255',
        '::1',
        'fd00::1',
        'fe80::1',
        // The unspecified addresses reach the device itself as a destination.
        '0.0.0.0',
        '::',
        // An IPv4 address spelled for an IPv6 socket is that address.
        '::ffff:127.0.0.1',
        '::ffff:192.168.1.1',
        '::ffff:c0a8:101',
        // A zone id, as a resolver spells it and as a URL carries it.
        'fe80::1%en0',
        'fe80::1%25en0',
        '::1%lo0',
      ]) {
        expect(isLocalNetworkHost(host), isTrue, reason: host);
      }
    });

    test('refuses public addresses and names, including near misses', () {
      // 172.15 and 172.32 sit either side of RFC 1918's /12; a prefix test on
      // "172." would admit both. `local.example.com` ends in neither suffix,
      // and `::2` is one past loopback.
      for (final host in [
        'example.com',
        'local.example.com',
        '8.8.8.8',
        '172.15.0.1',
        '172.32.0.1',
        '192.169.1.1',
        '100.63.255.255',
        '100.128.0.0',
        '192.0.1.1',
        '198.17.255.255',
        '198.20.0.0',
        '2001:db8::1',
        '::2',
        '::ffff:8.8.8.8',
      ]) {
        expect(isLocalNetworkHost(host), isFalse, reason: host);
      }
    });
  });
}
