// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The LAN link under `PeerSession` (HALO-310): a WebSocket over TCP, one
// side listening and the other dialling.
//
// WebSocket rather than a raw socket because `PeerLink` is message-oriented
// and WebSocket already frames — a raw socket would mean writing (and
// testing) a length-prefix reassembler for no gain. Nothing in this repo
// listened on a socket before this; the CAT transports are all outbound
// clients, so the server half below has no precedent here to copy.
//
// Listening needs `com.apple.security.network.server` on macOS, present in
// both entitlement files already (added for CAT discovery). Dialling needs
// `network.client`, also present.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart' show sha1;
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import 'peer_capped_socket_io.dart';
import 'peer_link_types.dart';

/// Accepts incoming peer links on an ephemeral port.
///
/// The port is chosen by the OS (bind to 0) and published in the beacon
/// rather than fixed: two HaLo windows on one machine must both be able to
/// listen, which a hard-coded port would prevent.
class WebSocketPeerLinkServer implements PeerLinkServer {
  /// Media links upgrade at this path. Everything else on this port is the
  /// control protocol, so one bound socket and one published beacon serve
  /// both and a viewer needs nothing it did not already know.
  static const mediaPath = '/media';

  /// Keeps a media link honest. A frame stream carries no application-level
  /// heartbeat, and a link that dies without a FIN — a device roaming to
  /// another AP, a laptop lid closing — otherwise stays open for as long as
  /// the OS takes to notice, while the pane shows a perfectly sharp, frozen
  /// picture. With a ping interval the socket CLOSES, which is a state both
  /// ends already handle.
  static const Duration mediaPingInterval = Duration(seconds: 10);

  WebSocketPeerLinkServer._(this._server, this._controller, this._mediaController) {
    _server.listen(
      (request) async {
        if (!WebSocketTransformer.isUpgradeRequest(request)) {
          // Something that isn't a peer — a browser, a port scanner. Answer
          // plainly rather than hanging the connection open.
          request.response.statusCode = HttpStatus.badRequest;
          unawaited(request.response.close());
          return;
        }
        // A web page the operator merely VISITS is outside this feature's
        // threat model, and `ws://` is not subject to CORS — so a page could
        // otherwise scan localhost, upgrade, and talk the peer protocol.
        // Browsers always send Origin on a WebSocket handshake and this app
        // never does, which makes its presence a reliable "not a peer".
        if (request.headers.value('origin') != null) {
          debugPrint('[peer] refused an upgrade carrying an Origin header (a browser, not a peer)');
          request.response.statusCode = HttpStatus.forbidden;
          unawaited(request.response.close());
          return;
        }
        // Read BEFORE the upgrade: the request is consumed by it.
        final isMedia = request.uri.path == mediaPath;
        final ticket = request.uri.queryParameters['ticket'] ?? '';
        final from = request.connectionInfo?.remoteAddress.address;
        // A media upgrade with no ticket cannot be matched to anything and
        // is refused here rather than accepted and dropped later — an open
        // socket nobody owns is a socket nobody closes.
        if (isMedia && ticket.isEmpty) {
          request.response.statusCode = HttpStatus.forbidden;
          unawaited(request.response.close());
          return;
        }
        try {
          final (socket, capped) = await _upgrade(request);
          final target = isMedia ? _mediaController : _controller;
          if (target.isClosed) {
            unawaited(socket.close());
            return;
          }
          if (isMedia) socket.pingInterval = mediaPingInterval;
          final link = WebSocketPeerLink(socket, capped, remoteAddress: from);
          if (isMedia) {
            _mediaController.add(PeerMediaConnection(ticket: ticket, link: link));
          } else {
            _controller.add(link);
          }
        } catch (e) {
          debugPrint('[peer] rejected an inbound link: $e');
        }
      },
      onError: (Object e) => debugPrint('[peer] link server error: $e'),
      onDone: () {
        if (!_controller.isClosed) _controller.close();
        if (!_mediaController.isClosed) _mediaController.close();
      },
    );
  }

  /// The handshake `WebSocketTransformer.upgrade` does, done here because
  /// that one keeps the socket to itself. No extension is agreed to, whatever
  /// the peer offers: a compressed message is as large as its sender likes
  /// once unpacked.
  static Future<(WebSocket, CappedSocket)> _upgrade(HttpRequest request) async {
    final key = request.headers.value('Sec-WebSocket-Key');
    request.response
      ..statusCode = HttpStatus.switchingProtocols
      ..headers.set(HttpHeaders.connectionHeader, 'Upgrade')
      ..headers.set(HttpHeaders.upgradeHeader, 'websocket')
      ..headers.set('Sec-WebSocket-Accept', base64.encode(sha1.convert(utf8.encode('${key}258EAFA5-E914-47DA-95CA-C5AB0DC85B11')).bytes))
      ..headers.contentLength = 0;
    final capped = CappedSocket(await request.response.detachSocket());
    return (WebSocket.fromUpgradedSocket(capped, serverSide: true, compression: CompressionOptions.compressionOff), capped);
  }

  final HttpServer _server;
  final StreamController<PeerLink> _controller;
  final StreamController<PeerMediaConnection> _mediaController;

  @override
  int get port => _server.port;

  @override
  Stream<PeerLink> get connections => _controller.stream;

  @override
  Stream<PeerMediaConnection> get mediaConnections => _mediaController.stream;

  @override
  Future<void> close() async {
    if (!_controller.isClosed) await _controller.close();
    if (!_mediaController.isClosed) await _mediaController.close();
    await _server.close(force: true);
  }
}

/// Binds a link listener on all interfaces, letting the OS pick the port.
///
/// Throws if the bind fails — unlike the beacon socket, which degrades to
/// "no peers found". A device that cannot listen can still dial out, but the
/// caller has to know that so it can say so; silently returning a server that
/// never accepts anything would be untestable in the field.
///
/// A top-level function rather than a static on the class, matching
/// [dialPeerLink]: the class is now an interface ([PeerLinkServer]), and a
/// static factory on the implementation cannot be swapped for a fake.
Future<PeerLinkServer> bindPeerLinkServer({int port = 0}) async {
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port, shared: false);
  return WebSocketPeerLinkServer._(server, StreamController<PeerLink>.broadcast(), StreamController<PeerMediaConnection>.broadcast());
}

/// Dials [address]:[port].
///
/// [timeout] bounds the whole attempt: a peer that has left the network
/// answers neither a SYN nor a close, and the OS default connect timeout is
/// long enough that a discovery loop would pile up attempts behind it.
Future<PeerLink> dialPeerLink(String address, int port, {Duration timeout = const Duration(seconds: 5), String? mediaTicket}) async {
  var timedOut = false;
  // A media link goes to the same host and port as the control one — same
  // bound socket, same beacon — and is told apart by its path alone.
  final url = mediaTicket == null
      ? 'ws://$address:$port'
      : 'ws://$address:$port${WebSocketPeerLinkServer.mediaPath}'
            '?ticket=${Uri.encodeQueryComponent(mediaTicket)}';
  // Whoever sent the ticket sends frames of its screen, the first of them
  // before anything here could say that it may.
  final maxMessageBytes = mediaTicket == null ? peerMaxSmallMessageBytes : peerMaxMessageBytes;
  late CappedSocket capped;
  final client = HttpClient()
    ..connectionFactory = (uri, proxyHost, proxyPort) async {
      final dial = await Socket.startConnect(proxyHost ?? uri.host, proxyPort ?? uri.port);
      final socket = dial.socket.then((socket) => capped = CappedSocket(socket, maxMessageBytes: maxMessageBytes));
      return ConnectionTask.fromSocket(socket, dial.cancel);
    };
  final pending = WebSocket.connect(url, compression: CompressionOptions.compressionOff, customClient: client).whenComplete(client.close);
  // `.timeout()` fails the future it returns; it does NOT cancel the connect
  // underneath. A slow peer that answers afterwards would leave an open
  // socket nothing holds — and an accepted session on the far side for a
  // link this side already gave up on — so the late arrival is closed.
  unawaited(
    pending.then((socket) async {
      if (timedOut) await socket.close();
    }, onError: (Object _) {}),
  );
  final socket = await pending.timeout(
    timeout,
    onTimeout: () {
      timedOut = true;
      // Or a host that takes the connection and never answers keeps it.
      client.close(force: true);
      throw TimeoutException('peer dial to $address:$port timed out', timeout);
    },
  );
  if (mediaTicket != null) socket.pingInterval = WebSocketPeerLinkServer.mediaPingInterval;
  return WebSocketPeerLink(socket, capped, remoteAddress: address);
}

/// A [PeerLink] over one WebSocket. Same contract as CAT's
/// `EquipmentConnection`: [send] never throws, liveness is reported only
/// through [closed], and [close] is idempotent.
@visibleForTesting
class WebSocketPeerLink implements PeerLink {
  WebSocketPeerLink(this._socket, this._capped, {this.remoteAddress, this.closeGrace = const Duration(seconds: 10)}) {
    _subscription = _socket.listen(
      (data) {
        _capped.messageTaken();
        if (_controller.isClosed) return;
        // A peer sending text where bytes were expected is still a valid
        // message — WebSocket carries both, and the envelope is UTF-8 JSON
        // either way.
        if (data is List<int>) {
          _controller.add(data);
        } else if (data is String) {
          _controller.add(utf8.encode(data));
        }
      },
      onError: (Object e) {
        if (!_controller.isClosed) _controller.addError(e);
      },
      onDone: _finish,
      cancelOnError: false,
    );
  }

  final WebSocket _socket;
  final CappedSocket _capped;

  /// How long what is still to be sent has to leave once the link has ended,
  /// a goodbye among it. A far end that reads nothing would keep the socket
  /// open for good.
  final Duration closeGrace;

  @override
  final String? remoteAddress;

  /// Read no faster than it is listened to: what a listener that pauses has
  /// not asked for yet stays with its sender.
  late final _controller = StreamController<List<int>>(onPause: () => _subscription?.pause(), onResume: () => _subscription?.resume());
  final _closedCompleter = Completer<void>();
  StreamSubscription<dynamic>? _subscription;
  bool _isClosed = false;

  @override
  Stream<List<int>> get inbound => _controller.stream;

  @override
  void send(List<int> message) {
    if (_isClosed) return;
    try {
      _socket.add(message);
    } catch (e) {
      // A write to a socket the far side already dropped. Never surfaced as
      // a throw: callers write from timers and message handlers, and the
      // `closed` future is what tells them the link is gone.
      debugPrint('[peer] send on a dead link: $e');
    }
  }

  @override
  Future<void> get closed => _closedCompleter.future;

  @override
  Future<void> close() async {
    if (_isClosed) {
      await _closedCompleter.future;
      return;
    }
    _finish();
    try {
      await _socket.close();
    } catch (_) {
      // Closing an already-broken socket is not a failure worth reporting.
    }
  }

  @override
  void expectLarge() => _capped.maxMessageBytes = peerMaxMessageBytes;

  void _finish() {
    if (_isClosed) return;
    _isClosed = true;
    Timer(closeGrace, _capped.destroy);
    unawaited(_subscription?.cancel());
    _subscription = null;
    if (!_controller.isClosed) unawaited(_controller.close());
    if (!_closedCompleter.isCompleted) _closedCompleter.complete();
  }
}
