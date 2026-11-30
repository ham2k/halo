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

/// A port another program is listening on as well. A unicast datagram
/// reaches only one of the sockets sharing a port, and which one is the
/// kernel's choice (on macOS, always the first bound), so a listener that
/// expects unicast datagrams there refuses to start rather than hear
/// nothing.
class PortShared implements Exception {
  final int port;

  const PortShared(this.port);

  @override
  String toString() => 'port $port is in use by another program';
}

/// Whether [address] is an IPv4 multicast address — the 224.0.0.0/4 block.
/// Malformed input reads as "not multicast" rather than throwing: an
/// operator's typo in the address field should surface as "nothing
/// arrives", not a crash.
bool isMulticastAddress(String address) {
  final octets = address.split('.');
  if (octets.length != 4) return false;
  final first = int.tryParse(octets[0]);
  return first != null && first >= 224 && first <= 239;
}

/// Whether [address] is an IPv4 broadcast address: the limited one,
/// 255.255.255.255, or a network's, which ends in 255 on every network a
/// home or club has (a /24, a /16). A datagram sent to one reaches every
/// socket on its port, as a multicast one does.
bool isBroadcastAddress(String address) {
  final octets = address.split('.');
  return octets.length == 4 && octets.every((octet) => int.tryParse(octet) != null) && octets.last == '255';
}
