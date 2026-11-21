// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The one socket the app sends protocol datagrams from: bound to an
// ephemeral port with broadcast on, so N1MM's broadcast address and a
// program on this machine or the LAN are all reachable from it. A
// multicast datagram goes out on the default route's interface.

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import '../cat/os_error_detail.dart';
import 'protocol_address.dart';

/// The bind in flight or done, shared so two first sends bind one socket.
Future<RawDatagramSocket>? _binding;
RawDatagramSocket? _bound;

/// The ports of sockets dropped in the last [_echoWindow], by when: a
/// datagram of the app's own may still be on its way back after the socket
/// that sent it is gone. Kept no longer, since the system hands a port it
/// has back out, and another program here sending from it would be taken
/// for the app.
final _droppedPorts = <int, int>{};
const _echoWindow = Duration(seconds: 5);

/// Why a socket failed, which reaches its listener a moment after the send.
final _failures = Expando<Object>();

bool isSendingPort(int port) {
  if (_bound?.port == port) return true;
  final now = realNowMillis();
  _droppedPorts.removeWhere((_, droppedAt) => now - droppedAt > _echoWindow.inMilliseconds);
  return _droppedPorts.containsKey(port);
}

Future<void> sendDatagram(Uint8List data, String address, int port) async {
  var target = InternetAddress.tryParse(address);
  if (target == null) {
    target = (await InternetAddress.lookup(address, type: InternetAddressType.IPv4)).first;
    if (!isProtocolAddress(target.address)) throw SocketException('$address is ${target.address}, which is not on the local network');
  }
  final socket = await (_binding ??= _bind());
  if (socket.send(data, target, port) == 0) {
    // The reason arrives at the socket's listener, after the send returns.
    await Future<void>.delayed(Duration.zero);
    _drop(socket);
    final why = _failures[socket];
    throw SocketException('the datagram to $address:$port was not sent${why == null ? '' : ': ${osErrorDetail(why) ?? why}'}');
  }
}

Future<RawDatagramSocket> _bind() => RawDatagramSocket.bind(InternetAddress.anyIPv4, 0).then(
  (socket) {
    _bound = socket;
    socket
      ..broadcastEnabled = true
      ..listen(
        (event) {
          // Nothing is sent to it; whatever arrives is read and dropped.
          if (event == RawSocketEvent.read) socket.receive();
        },
        onError: (Object e) {
          debugPrint('[protocols] sending socket failed: $e');
          _failures[socket] = e;
          _drop(socket);
        },
        onDone: () => _drop(socket),
      );
    return socket;
  },
  onError: (Object e, StackTrace st) {
    // A failed bind is not kept: the next send tries again.
    _binding = null;
    Error.throwWithStackTrace(e, st);
  },
);

/// A socket that failed is not kept, and the next send binds another: a
/// failed send arrives at the listener and the SDK closes the socket after
/// it, so one unanswered ARP (the program's PC asleep) or a Local Network
/// grant not given would otherwise end every later transmit.
void _drop(RawDatagramSocket socket) {
  socket.close();
  if (!identical(_bound, socket)) return;
  _droppedPorts[socket.port] = realNowMillis();
  _bound = null;
  _binding = null;
}
