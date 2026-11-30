// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Web fallback — see udp_broadcast_web.dart for why this doesn't throw.

import 'udp_datagram.dart';

Stream<UdpDatagram> udpMulticastDatagrams({required int port, required Stream<String> groups, bool unicast = false}) => const Stream.empty();

Future<bool> isThisDevice(String address) async => false;

Future<String?> computerName(String address) async => null;

Future<List<String>> thisDeviceAddresses() async => const [];
