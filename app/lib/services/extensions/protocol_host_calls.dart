// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.protocols`: an extension listens for, and transmits, the messages of
// a protocol the app speaks (network_protocols.dart), never raw datagrams,
// and only those its manifest's `protocols` grants it, per protocol and
// direction (docs/extensions/host.md#protocols).
//
// The sockets are the app's (protocol_sockets.dart), shared with its own
// listeners, where `host.webSocket`'s live beside the engine: a port is one
// socket however many listen on it, and the app already holds every codec.
// A listener's events reach the sandbox the way a WebSocket's do, under the
// id the kernel reserved for it (`ExtensionHost.deliverSocketEvent`).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../error_reporting_service.dart';
import '../protocols/network_protocols.dart';
import '../protocols/protocol_address.dart';
import '../protocols/protocol_sockets.dart';
import '../udp_datagram.dart';
import 'extension_info.dart';

/// How many listeners one bundle may hold open at once: one per program it
/// follows, with room for a port it moved to.
const maxProtocolListenersPerBundle = 8;

/// How many datagrams one bundle may transmit in a minute: a contact a
/// second in a contest's busiest hour, or a rotator asked its heading every
/// half second, is well under it.
const maxProtocolTransmitsPerMinute = 600;

/// How many messages wait for a runtime that is not up yet: a boot's worth
/// of a busy WSJT-X. Past it, messages are dropped; an error or a close
/// still waits.
const maxHeldProtocolMessages = 256;

class ProtocolHostCalls {
  static const _methods = {'protocolListen', 'protocolClose', 'protocolTransmit'};

  static bool handles(String method) => _methods.contains(method);

  /// The app's sockets; a test stands in for the network.
  ProtocolSockets sockets;

  /// Hands one event to the running sandbox, for the listener the kernel
  /// registered under the id ([attach]).
  void Function(int socketId, Map<String, Object?> event)? _deliver;

  /// What listeners heard before [attach]: a listener opened while the
  /// runtime boots, from `onActivation`, hears from then on, and a bind that
  /// fails at once must still reach it as an error and a close.
  final List<(int, Map<String, Object?>)> _held = [];

  /// Where the platform has sockets at all; false on the web.
  final bool supported;

  ProtocolHostCalls({ProtocolSockets? sockets, this.supported = !kIsWeb}) : sockets = sockets ?? ProtocolSockets.shared;

  /// Told of each message a listener hears, by the extension listening and
  /// the address it came from: what says a program is there before it has
  /// logged anything.
  void Function(String extensionKey, String sender)? onHeard;

  /// Granted, by protocol and direction.
  Map<(String, String), CapabilityGrant> _grants = const {};
  final Map<int, _Listener> _listeners = {};
  final Map<String, RateWindow> _transmits = {};

  /// Resolved once per runtime start. Every listener is the old runtime's:
  /// the ids its events would arrive under mean nothing to the new kernel,
  /// which hands the same ids out again.
  void allow(Iterable<ExtensionInfo> loaded) {
    closeAll();
    _transmits.clear();
    _grants = {
      for (final MapEntry(key: name, value: protocol) in networkProtocols.entries)
        for (final direction in protocol.directions)
          (name, direction): CapabilityGrant.among(loaded, (info) => info.protocols[name]?.contains(direction) ?? false),
    };
  }

  /// Drops, unannounced, the listeners whose ids the kernel dropped with an
  /// unloaded extension: nobody is left to hear a close.
  void dropped(Iterable<int> socketIds) {
    for (final id in socketIds) {
      _listeners.remove(id)?.cancel();
    }
  }

  /// Drops every listener, and what they heard, for a runtime that is going
  /// away: nothing reaches a sandbox again until the next one [attach]es.
  void closeAll() {
    dropped(_listeners.keys.toList());
    _deliver = null;
    _held.clear();
  }

  /// The runtime is up: listeners' events reach it from now on, beginning
  /// with those held while it booted.
  void attach(void Function(int socketId, Map<String, Object?> event) deliver) {
    _deliver = deliver;
    final held = [..._held];
    _held.clear();
    for (final (socketId, event) in held) {
      try {
        deliver(socketId, event);
      } catch (e, st) {
        // Reported, not thrown: the rest still go, and the runtime that is
        // starting is not stopped half done by one event.
        ErrorReportingService.report(e, st, context: 'protocols:deliver-held');
      }
    }
  }

  void _send(int socketId, Map<String, Object?> event) {
    final deliver = _deliver;
    if (deliver == null) {
      if (event['type'] != 'message' || _held.length < maxHeldProtocolMessages) _held.add((socketId, event));
    } else {
      deliver(socketId, event);
    }
  }

  Future<dynamic> handle(String method, Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (method == 'protocolClose') return _close(extensionKey, params['socketId']);
    final name = params['protocol'];
    final protocol = networkProtocols[name];
    if (name is! String || protocol == null) throw ExtensionHostException('$method: unknown protocol ${name ?? ''}');
    final direction = method == 'protocolListen' ? 'listen' : 'transmit';
    if (!protocol.directions.contains(direction)) throw ExtensionHostException('$method blocked: $name cannot $direction');
    if (!(_grants[(name, direction)]?.allows(extensionKey) ?? false)) {
      throw ExtensionHostException("$method blocked: extension '${extensionKey ?? 'unknown'}' does not declare $name $direction in its protocols");
    }
    if (!supported) throw ExtensionHostException('$method: protocols are not available on the web');
    final port = params['port'];
    if (port is! int || port < 1 || port > 65535) throw ExtensionHostException('$method: port must be 1-65535');
    return method == 'protocolListen' ? _listen(extensionKey!, name, protocol, port, params) : _transmit(extensionKey!, protocol, port, params);
  }

  void _listen(String extensionKey, String name, NetworkProtocol protocol, int port, Map<String, dynamic> params) {
    final socketId = params['socketId'];
    if (socketId is! int || _listeners.containsKey(socketId)) {
      throw ExtensionHostException('protocolListen: listener $socketId is not reserved, or already in use');
    }
    final group = params['group'];
    if (group != null && (group is! String || !isProtocolAddress(group))) {
      throw ExtensionHostException('protocolListen blocked: group must be a multicast or local-network address');
    }
    final bundle = _bundleOf(extensionKey);
    final held = _listeners.values.where((listener) => _bundleOf(listener.extensionKey) == bundle).length;
    if (held >= maxProtocolListenersPerBundle) throw ExtensionHostException('protocolListen blocked: $bundle already has $held listeners');
    void send(Map<String, Object?> event) => _send(socketId, event);
    final listener = _Listener(extensionKey);
    _listeners[socketId] = listener;
    listener.subscription = sockets
        .datagrams(port: port, group: group as String?)
        .listen(
          (datagram) {
            final Map<String, Object?>? message;
            try {
              message = protocol.decode(datagram.data);
            } catch (e, st) {
              // A codec reads what is not its protocol as nothing, so one
              // that throws is a bug of ours; the next datagram is read as
              // usual.
              ErrorReportingService.report(e, st, context: 'protocols:decode-$name');
              return;
            }
            if (message == null) return;
            send({'type': 'message', 'message': message, 'sender': datagram.sender, 'senderPort': datagram.senderPort});
            onHeard?.call(extensionKey, datagram.sender);
          },
          // Worded for the operator: the extension shows it on its row, and
          // only the app knows the port is someone else's.
          onError: (Object e) => send({'type': 'error', 'message': e is PortShared ? t.operation.import.protocolPortShared : '$name on port $port: $e'}),
          onDone: () {
            if (_listeners.remove(socketId) != null) send({'type': 'close'});
          },
        );
  }

  Future<void> _transmit(String extensionKey, NetworkProtocol protocol, int port, Map<String, dynamic> params) async {
    final address = params['address'];
    if (address is! String || !isProtocolAddress(address)) {
      throw ExtensionHostException('protocolTransmit blocked: address must be on the local network, a broadcast or a multicast address');
    }
    final message = params['message'];
    if (message is! Map) throw ExtensionHostException('protocolTransmit: message must be an object');
    final Uint8List datagram;
    try {
      datagram = protocol.encode(message.cast<String, Object?>());
    } on FormatException catch (e) {
      throw ExtensionHostException('protocolTransmit: ${e.message}');
    }
    final window = _transmits.putIfAbsent(_bundleOf(extensionKey), () => RateWindow(maxProtocolTransmitsPerMinute, const Duration(minutes: 1)));
    if (!window.admit()) throw ExtensionHostException('protocolTransmit blocked: $maxProtocolTransmitsPerMinute datagrams in the last minute');
    await sockets.send(datagram, address: address, port: port);
  }

  void _close(String? extensionKey, Object? socketId) {
    final listener = _listeners[socketId];
    if (listener == null || listener.extensionKey != extensionKey) throw ExtensionHostException('protocolClose: listener $socketId is not open');
    _listeners.remove(socketId);
    listener.cancel();
    _send(socketId as int, {'type': 'close'});
  }

  /// Whose budget and listeners a key counts toward, as the host's other
  /// limits count: a bundle's sub-extensions share them.
  String _bundleOf(String extensionKey) => _grants.values.firstOrNull?.ownerOf(extensionKey) ?? extensionKey;
}

class _Listener {
  /// Kernel-stamped: the only extension whose close reaches this.
  final String extensionKey;
  StreamSubscription<Object?>? subscription;

  _Listener(this.extensionKey);

  void cancel() => unawaited(subscription?.cancel());
}
