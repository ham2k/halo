// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:typed_data';

/// One datagram, and the address and port it came from as the network gave
/// them: a device on the local network, or this one. The port is where a
/// program that sends from its own socket, as WSJT-X does, takes replies.
typedef UdpDatagram = ({Uint8List data, String sender, int senderPort});

/// A multicast group a listening socket could not join, reported on its
/// stream: the socket still hears its port and its other groups.
class MulticastJoinRefused implements Exception {
  final String group;
  final Object cause;

  const MulticastJoinRefused(this.group, this.cause);

  @override
  String toString() => 'joining $group: $cause';
}
