// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which kind each of this device's addresses is, and the order a peer's are
// dialled in (docs/design/peer-network.md §4.1). The kind decides who is
// told an address at all, so a wrong one either leaks a VPN address to a
// stranger or keeps it from the device that needs it.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/peer/peer_beacon_types.dart';

void main() {
  test("a VPN's interface makes its address vpn, whatever the address", () {
    for (final name in ['utun3', 'tun0', 'wg0', 'tailscale0', 'Tailscale', 'WireGuard Tunnel']) {
      expect(peerInterfaceKind(name, '100.101.102.103'), PeerAddressKind.vpn, reason: name);
    }
    // A private address on a VPN is still the VPN's.
    expect(peerInterfaceKind('utun4', '10.8.0.2'), PeerAddressKind.vpn);
  });

  test("an address in Tailscale's range on any other interface is not vpn", () {
    // Carriers hand phones 100.64.0.0/10 addresses on cellular, where one
    // reaches nothing: read from the address, every such phone would offer
    // a dead address as a VPN one.
    expect(peerInterfaceKind('pdp_ip0', '100.70.12.34'), PeerAddressKind.other);
    expect(peerInterfaceKind('rmnet_data0', '100.70.12.34'), PeerAddressKind.other);
  });

  test('a private address on an ordinary interface is lan, and a public one other', () {
    expect(peerInterfaceKind('en0', '192.168.1.20'), PeerAddressKind.lan);
    expect(peerInterfaceKind('Ethernet', '10.0.0.5'), PeerAddressKind.lan);
    expect(peerInterfaceKind('wlan0', '172.20.1.4'), PeerAddressKind.lan);
    expect(peerInterfaceKind('eth0', '203.0.113.9'), PeerAddressKind.other);
    // Names that only start like a VPN's are not one.
    expect(peerInterfaceKind('wlan0', '203.0.113.9'), PeerAddressKind.other);
    expect(peerInterfaceKind('tunnel-free', '192.168.1.3'), PeerAddressKind.lan);
  });

  test("a peer's addresses are dialled lan on this network, then vpn, its home lan, and other", () {
    // A lan address on another subnet is the peer's home network seen from
    // elsewhere: dialled first, it only waits out a timeout before the VPN
    // address that works.
    const home = PeerAddress('192.168.7.10', 7373, PeerAddressKind.lan);
    const here = PeerAddress('10.0.0.10', 7373, PeerAddressKind.lan);
    const vpn = PeerAddress('100.100.0.3', 7373, PeerAddressKind.vpn);
    const other = PeerAddress('shack.example.net', 7373, PeerAddressKind.other);
    const pop = PeerAddress('pop.example.net', 443, PeerAddressKind.pop);
    expect(peerDialOrder([home, pop, other, vpn, here], ['10.0.0.2']), [here, vpn, home, other]);
  });
}
