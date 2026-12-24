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

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import 'peer_link_types.dart';

/// Accepts incoming peer links, on [peerLinkPort] when it is free and on a
/// port the OS picks otherwise ([bindPeerLinkServerPreferring]), published
/// in the beacon and in `hello` either way.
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
  /// ends already handle. One missed pong closes it, which a media link can
  /// afford: a viewer reopens it at once. A control link cannot, and keeps
  /// its own heartbeat instead ([WebSocketPeerLink.heartbeatInterval]).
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
          final socket = await WebSocketTransformer.upgrade(request);
          final target = isMedia ? _mediaController : _controller;
          if (target.isClosed) {
            unawaited(socket.close());
            return;
          }
          final link = WebSocketPeerLink(socket, remoteAddress: from, media: isMedia);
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

/// Binds [port], or one the OS picks when another program holds it: a
/// second instance on this machine, such as the other edition
/// (peer-network.md §4.4). Throws only if neither binds.
Future<PeerLinkServer> bindPeerLinkServerPreferring(int port) async {
  try {
    return await bindPeerLinkServer(port: port);
  } on SocketException catch (e) {
    debugPrint('[peer] link port $port taken (${e.osError?.message ?? e.message}), listening on one the OS picks');
    return bindPeerLinkServer();
  }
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
  final pending = WebSocket.connect(url);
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
      throw TimeoutException('peer dial to $address:$port timed out', timeout);
    },
  );
  return WebSocketPeerLink(socket, remoteAddress: address, media: mediaTicket != null);
}

/// A [PeerLink] over one WebSocket. Same contract as CAT's
/// `EquipmentConnection`: [send] never throws, liveness is reported only
/// through [closed], and [close] is idempotent.
///
/// A control link proves itself alive with a heartbeat (peer-network.md
/// §3): a [heartbeat] message every [heartbeatInterval], and it closes once
/// nothing at all has been heard from the peer for [silenceCutoff]. Not
/// dart:io's `pingInterval`, which closes on ONE late pong: the pong is
/// answered on the far side's main isolate, so a keychain prompt or a slow
/// plugin call there, or a long catch-up batch on weak Wi-Fi, would drop
/// every link it holds. The cutoff spans several heartbeats, as BLE's does.
@visibleForTesting
class WebSocketPeerLink implements PeerLink {
  WebSocketPeerLink(
    this._socket, {
    this.remoteAddress,
    bool media = false,
    this.heartbeatInterval = const Duration(seconds: 10),
    this.silenceCutoff = const Duration(seconds: 45),
  }) {
    if (media) {
      _socket.pingInterval = WebSocketPeerLinkServer.mediaPingInterval;
    } else {
      _lastTickMillis = realNowMillis();
      _heartbeatTimer = Timer.periodic(heartbeatInterval, (_) => _beat());
    }
    _subscription = _socket.listen(
      (data) {
        if (_controller.isClosed) return;
        _lastHeardMillis = realNowMillis();
        if (data is List<int> && _isHeartbeat(data)) {
          _peerBeats = true;
          return;
        }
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

  /// What a control link sends each [heartbeatInterval]. A message type no
  /// session acts on, so a build that predates the heartbeat reads it as an
  /// unknown type and ignores it ([PeerMessage.decode]); this one takes it
  /// off the link before the session sees it.
  static final List<int> heartbeat = const PeerMessage(PeerMessageType.ping).encode();

  final Duration heartbeatInterval;
  final Duration silenceCutoff;
  Timer? _heartbeatTimer;

  /// When the peer was last heard, any message at all, and when this side's
  /// heartbeat last ran. On [realNowMillis]: a protocol timeout, which a
  /// time-travelled clock must not trip on every link at once
  /// (docs/design/time.md §1).
  int _lastHeardMillis = realNowMillis();
  int _lastTickMillis = 0;

  /// Whether the peer sends heartbeats. Until it has, its silence proves
  /// nothing: a build that predates them sends none, and a link to it must
  /// not close for that.
  bool _peerBeats = false;

  static bool _isHeartbeat(List<int> data) => listEquals(data, heartbeat);

  void _beat() {
    if (_isClosed) return;
    final now = realNowMillis();
    // A tick far later than its interval means THIS side stalled, and the
    // peer's messages may be waiting behind it, unread: its silence is not
    // its own, so it gets a fresh cutoff from now.
    if (now - _lastTickMillis > heartbeatInterval.inMilliseconds * 2) _lastHeardMillis = now;
    _lastTickMillis = now;
    if (_peerBeats && now - _lastHeardMillis > silenceCutoff.inMilliseconds) {
      debugPrint('[peer] link to ${remoteAddress ?? 'peer'} silent past ${silenceCutoff.inSeconds}s; closing');
      unawaited(close());
      return;
    }
    send(heartbeat);
  }

  @override
  final String? remoteAddress;

  final _controller = StreamController<List<int>>();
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

  void _finish() {
    if (_isClosed) return;
    _isClosed = true;
    _heartbeatTimer?.cancel();
    unawaited(_subscription?.cancel());
    _subscription = null;
    if (!_controller.isClosed) unawaited(_controller.close());
    if (!_closedCompleter.isCompleted) _closedCompleter.complete();
  }
}
