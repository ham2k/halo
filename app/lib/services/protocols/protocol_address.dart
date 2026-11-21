// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_extension_host/halo_extension_host.dart' show isLocalNetworkHost;

/// Where a protocol datagram may go, or a listener join: this device and
/// the local network ([isLocalNetworkHost]), any IPv4 multicast group, and
/// the all-hosts broadcast. Never the internet, and never IPv6: every socket
/// the protocols use is IPv4. A name passes by its spelling (`.local`,
/// `localhost`); where it is resolved (protocol_send_io.dart) the address it
/// resolves to is judged again.
bool isProtocolAddress(String address) {
  if (address.contains(':')) return false;
  if (isLocalNetworkHost(address)) return true;
  try {
    final bytes = Uri.parseIPv4Address(address);
    return (bytes[0] >= 224 && bytes[0] <= 239) || bytes.every((byte) => byte == 255);
  } on FormatException {
    return false;
  }
}
