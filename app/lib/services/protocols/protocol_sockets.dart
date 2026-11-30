// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's UDP sockets for the protocols it speaks (network_protocols.dart),
// shared by every extension's `host.protocols` listener. One port is one
// bound socket, however many listen on it and whichever groups they join —
// a second bind would get its own copy of a broadcast or a multicast, but
// WSJT-X's default unicast datagram reaches only one socket on the port,
// and which one is the kernel's choice.
//
// What the app sends is never heard back: an extension broadcasting the
// log's contacts to N1MM's port would otherwise have an extension listening
// on it take each for one this device logged, and log it again.

import 'dart:async';
import 'dart:typed_data';

import '../udp_datagram.dart';
import '../udp_multicast.dart';
import 'protocol_send.dart' as protocol_send;

class ProtocolSockets {
  /// The app's: what every `host.protocols` listener shares.
  static final shared = ProtocolSockets();

  /// Opens the socket for a port, joining each group as it arrives on
  /// [groups] that is a multicast one, and refusing a port another program
  /// shares when [unicast]; tests stand in for the network.
  final Stream<UdpDatagram> Function(int port, Stream<String> groups, bool unicast) _open;

  /// Sends one datagram; tests stand in for the network.
  final Future<void> Function(Uint8List data, String address, int port) _send;

  /// Whether [send] has sent from a port, and whether an address is this
  /// device's: a datagram from both is the app's own. Tests stand in for
  /// them.
  final bool Function(int port) _isSendingPort;
  final Future<bool> Function(String address) _isOwnAddress;

  ProtocolSockets({
    Stream<UdpDatagram> Function(int port, Stream<String> groups, bool unicast)? open,
    Future<void> Function(Uint8List data, String address, int port)? send,
    bool Function(int port)? isSendingPort,
    Future<bool> Function(String address)? isOwnAddress,
  }) : _open = open ?? ((port, groups, unicast) => udpMulticastDatagrams(port: port, groups: groups, unicast: unicast)),
       _send = send ?? protocol_send.sendDatagram,
       _isSendingPort = isSendingPort ?? protocol_send.isSendingPort,
       _isOwnAddress = isOwnAddress ?? isThisDevice;

  final Map<int, _Port> _ports = {};

  /// Every datagram arriving on [port] for as long as the subscription
  /// lives, [group] joined when it is a multicast one. The socket is bound
  /// with the first subscriber and closed with the last, and a group stays
  /// joined until then. A failure to bind reaches every subscriber as an
  /// error and ends the stream; a failure to join [group] reaches only the
  /// subscribers that asked for it, as an error, and the next to ask tries
  /// again.
  ///
  /// The first subscriber decides whether the port must be this app's
  /// alone: one with no multicast or broadcast [group] hears datagrams
  /// addressed to this device, which another program sharing the port
  /// would get instead, so its bind fails with a [PortShared] when one does.
  Stream<UdpDatagram> datagrams({required int port, String? group}) {
    final shared = _ports[port] ??= _openPort(port, unicast: group == null || !(isMulticastAddress(group) || isBroadcastAddress(group)));
    if (group != null && shared.groups.add(group)) shared.joins.add(group);
    return shared.datagrams.stream.transform(
      StreamTransformer.fromHandlers(
        handleError: (error, stack, sink) {
          // The cause as the socket gave it, for the error rules that know
          // its kind.
          if (error is! MulticastJoinRefused) return sink.addError(error, stack);
          if (error.group == group) sink.addError(error.cause, stack);
        },
      ),
    );
  }

  _Port _openPort(int port, {required bool unicast}) {
    // Buffered until the socket is bound and asks for them.
    final joins = StreamController<String>();
    StreamSubscription<UdpDatagram>? socket;
    late final _Port opened;
    void forget() {
      if (identical(_ports[port], opened)) _ports.remove(port);
      unawaited(joins.close());
    }

    late final StreamController<UdpDatagram> datagrams;
    void hear(UdpDatagram datagram) {
      // Only a datagram from a sending port is asked about, so every other
      // one arrives in order, at once.
      if (!_isSendingPort(datagram.senderPort)) return datagrams.add(datagram);
      unawaited(
        _isOwnAddress(datagram.sender).catchError((Object _) => false).then((own) {
          if (!own && !datagrams.isClosed) datagrams.add(datagram);
        }),
      );
    }

    void failed(Object error, StackTrace stack) {
      if (error is MulticastJoinRefused) opened.groups.remove(error.group);
      datagrams.addError(error, stack);
    }

    datagrams = StreamController<UdpDatagram>.broadcast(
      onListen: () {
        socket = _open(port, joins.stream, unicast).listen(
          hear,
          onError: failed,
          onDone: () {
            forget();
            unawaited(datagrams.close());
          },
        );
      },
      onCancel: () {
        forget();
        unawaited(socket?.cancel());
        socket = null;
        unawaited(datagrams.close());
      },
    );
    return opened = _Port(datagrams, joins);
  }

  /// Sends [data] to [address]:[port] from the app's sending socket, which
  /// may broadcast.
  Future<void> send(Uint8List data, {required String address, required int port}) => _send(data, address, port);
}

class _Port {
  final StreamController<UdpDatagram> datagrams;
  final StreamController<String> joins;

  /// Every group asked for on the port, each sent to [joins] once.
  final Set<String> groups = {};

  _Port(this.datagrams, this.joins);
}
