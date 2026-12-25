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
import 'package:halo_widgets/halo_widgets.dart' show ham2kMachineName;

import '../../config/version.dart';

import '../error_reporting_service.dart';
import '../kiosk/kiosk_mode.dart' show inViewingKiosk;
import '../protocols/hdxip_mdns.dart';
import '../protocols/hdxip_protocol.dart';
import '../protocols/hdxip_transport.dart';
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
  static const _methods = {'protocolListen', 'protocolClose', 'protocolTransmit', 'protocolDiscover'};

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

  /// HDXIP's sending side, its receivers and its advertisements; tests
  /// stand in for the network.
  HdxipCalls hdxip;
  final Future<HdxipReceiver> Function(int port) bindHdxip;
  final Future<int> Function({required String instance, required int port, required Map<String, String> txt}) advertise;
  final Future<void> Function(int id) stopAdvertising;

  ProtocolHostCalls({
    ProtocolSockets? sockets,
    this.supported = !kIsWeb,
    HdxipCalls? hdxip,
    Future<HdxipReceiver> Function(int port)? bindHdxip,
    Future<int> Function({required String instance, required int port, required Map<String, String> txt})? advertise,
    Future<void> Function(int id)? stopAdvertising,
  }) : sockets = sockets ?? ProtocolSockets.shared,
       hdxip = hdxip ?? HdxipCalls(),
       bindHdxip = bindHdxip ?? bindHdxipReceiver,
       advertise = advertise ?? advertiseHdxip,
       stopAdvertising = stopAdvertising ?? stopAdvertisingHdxip;

  /// Told of each message a listener hears, by the extension listening and
  /// the address it came from: what says a program is there before it has
  /// logged anything.
  void Function(String extensionKey, String sender)? onHeard;

  /// Granted, by protocol and direction.
  Map<(String, String), CapabilityGrant> _grants = const {};

  /// Each extension's manifest `domains`: where an HDXIP URL off the local
  /// network may go.
  Map<String, List<String>> _domains = const {};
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
    _domains = {for (final info in loaded) info.key: info.domains};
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
    // Finding whom to send to is part of sending.
    final direction = method == 'protocolListen' ? 'listen' : 'transmit';
    if (method == 'protocolDiscover' && protocol is! HdxipProtocol) throw ExtensionHostException('$method: $name has no discovery');
    if (!protocol.directions.contains(direction)) throw ExtensionHostException('$method blocked: $name cannot $direction');
    if (!(_grants[(name, direction)]?.allows(extensionKey) ?? false)) {
      throw ExtensionHostException("$method blocked: extension '${extensionKey ?? 'unknown'}' does not declare $name $direction in its protocols");
    }
    if (protocol is HdxipProtocol) {
      if (method == 'protocolDiscover') return _discoverHdxip();
      if (method == 'protocolTransmit') return _transmitHdxip(extensionKey!, params);
    }
    if (!supported) throw ExtensionHostException('$method: protocols are not available on the web');
    final port = params['port'];
    if (port is! int || port < 1 || port > 65535) throw ExtensionHostException('$method: port must be 1-65535');
    if (protocol is HdxipProtocol) return _listenHdxip(extensionKey!, port, params);
    return method == 'protocolListen' ? _listen(extensionKey!, name, protocol, port, params) : _transmit(extensionKey!, protocol, port, params);
  }

  /// The socket id a listen names, checked free, and the bundle's room for
  /// another listener.
  int _reserve(String extensionKey, Map<String, dynamic> params) {
    final socketId = params['socketId'];
    if (socketId is! int || _listeners.containsKey(socketId)) {
      throw ExtensionHostException('protocolListen: listener $socketId is not reserved, or already in use');
    }
    final bundle = _bundleOf(extensionKey);
    final held = _listeners.values.where((listener) => _bundleOf(listener.extensionKey) == bundle).length;
    if (held >= maxProtocolListenersPerBundle) throw ExtensionHostException('protocolListen blocked: $bundle already has $held listeners');
    return socketId;
  }

  /// HDXIP's receiving side on [port], over UDP and TCP at once: each
  /// batch a peer finishes reaches the extension as one message. With
  /// `advertise`, the port is announced over mDNS for as long as it is
  /// open, under the name it gives.
  void _listenHdxip(String extensionKey, int port, Map<String, dynamic> params) {
    final advertised = params['advertise'];
    if (advertised != null && (advertised is! Map || advertised['name'] is! String || (advertised['name'] as String).trim().isEmpty)) {
      throw ExtensionHostException('protocolListen: advertise names the instance, { name, call? }');
    }
    final call = advertised is Map ? advertised['call'] : null;
    if (call != null && call is! String) throw ExtensionHostException('protocolListen: advertise.call must be text');
    final socketId = _reserve(extensionKey, params);
    void send(Map<String, Object?> event) => _send(socketId, event);
    final listener = _Listener(extensionKey);
    _listeners[socketId] = listener;
    unawaited(() async {
      final HdxipReceiver receiver;
      try {
        receiver = await bindHdxip(port);
      } catch (e) {
        if (_listeners.remove(socketId) == null) return;
        send({'type': 'error', 'message': 'hdxip on port $port: $e'});
        send({'type': 'close'});
        return;
      }
      // Closed while the bind was under way.
      if (!identical(_listeners[socketId], listener)) return unawaited(receiver.close());
      int? advertisement;
      listener.onCancel = () async {
        await receiver.close();
        if (advertisement != null) await stopAdvertising(advertisement);
      };
      listener.subscription = receiver.batches.listen(
        (batch) {
          send({'type': 'message', 'message': hdxipBatchMessage(batch), 'sender': batch.sender, 'senderPort': batch.senderPort});
          onHeard?.call(extensionKey, batch.sender);
        },
        onError: (Object e) => send({'type': 'error', 'message': 'hdxip on port $port: $e'}),
        // A receiver whose sockets closed under it takes its advertisement
        // down too: left up, it would announce a port nobody listens on.
        onDone: () {
          if (_listeners.remove(socketId) == null) return;
          listener.cancel();
          send({'type': 'close'});
        },
      );
      if (advertised is Map) {
        try {
          advertisement = await advertise(
            instance: (advertised['name'] as String).trim(),
            port: receiver.port,
            txt: hdxipTxt(programId: ham2kMachineName, programVersion: kPublicVersion, call: call as String?),
          );
          // Closed while the advertisement went out.
          if (!identical(_listeners[socketId], listener)) await stopAdvertising(advertisement);
        } catch (e) {
          // Still listening: a peer pointed at this address reaches it. A
          // listener closed meanwhile hears nothing: its id may be a new
          // listener's by now.
          if (identical(_listeners[socketId], listener)) send({'type': 'error', 'message': 'hdxip on port $port: not advertised: $e'});
        }
      }
    }());
  }

  Future<Map<String, Object?>> _transmitHdxip(String extensionKey, Map<String, dynamic> params) async {
    final HdxipDestination to;
    try {
      to = HdxipDestination.parse(params, domains: _domains[extensionKey] ?? const []);
    } on HdxipDestinationRefused catch (e) {
      throw ExtensionHostException('protocolTransmit blocked: ${e.message}');
    }
    if (!supported && to is! HdxipUrl) throw ExtensionHostException('protocolTransmit: hdxip over udp and tcp is not available on the web');
    final message = params['message'];
    if (message is! Map) throw ExtensionHostException('protocolTransmit: message must be an object');
    final window = _transmits.putIfAbsent(_bundleOf(extensionKey), () => RateWindow(maxProtocolTransmitsPerMinute, const Duration(minutes: 1)));
    if (!window.admit()) throw ExtensionHostException('protocolTransmit blocked: $maxProtocolTransmitsPerMinute messages in the last minute');
    try {
      return await hdxip.transmit(message.cast<String, Object?>(), to);
    } on FormatException catch (e) {
      throw ExtensionHostException('protocolTransmit: ${e.message}');
    } on HdxipRefused catch (e) {
      throw ExtensionHostException('protocolTransmit: hdxip: ${e.message}');
    }
  }

  Future<List<Map<String, Object?>>> _discoverHdxip() async {
    if (!supported) return const [];
    return [for (final peer in await hdxip.discover()) peer.toJson()];
  }

  void _listen(String extensionKey, String name, NetworkProtocol protocol, int port, Map<String, dynamic> params) {
    final group = params['group'];
    if (group != null && (group is! String || !isProtocolAddress(group))) {
      throw ExtensionHostException('protocolListen blocked: group must be a multicast or local-network address');
    }
    final socketId = _reserve(extensionKey, params);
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
    if (inViewingKiosk && protocol.commands(message)) {
      throw ExtensionHostException('protocolTransmit blocked: in kiosk mode this device is only to look at, and a ${message['type']} commands another program');
    }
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

  /// What else closes with it: an HDXIP receiver's sockets and its
  /// advertisement.
  Future<void> Function()? onCancel;

  _Listener(this.extensionKey);

  void cancel() {
    unawaited(subscription?.cancel());
    final close = onCancel;
    onCancel = null;
    if (close != null) unawaited(close().catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'protocols:hdxip-close')));
  }
}
