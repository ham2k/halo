// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Receives WSJT-X's own protocol (Status, Decode, QSOLogged, ...). WSJT-X's
// "UDP Server" setting is just a plain destination address, not necessarily
// multicast — its own default is the unicast 127.0.0.1; 239.239.0.2 is the
// multicast group its documentation recommends once more than one program
// listens, since a unicast datagram reaches only one of them; and (if WSJT-X
// ever supports it) the broadcast address is as valid. Only the multicast
// case needs this socket to explicitly JOIN a group; the other two are
// ordinary traffic a plain bound socket already receives.
//
// This distinction matters beyond correctness: iOS gates multicast behind
// `com.apple.developer.networking.multicast`, an entitlement Apple grants
// case-by-case on request — not something addable by editing a file. iOS
// builds carry no entitlements file until that request is approved, so a
// multicast join there fails and the operator sees "nothing heard". A
// unicast destination sidesteps that restriction entirely, at the cost of
// needing to be updated if the receiving device's address changes.
//
// A listening socket, same entitlement need as udp_broadcast_io.dart:
// `com.apple.security.network.server` on macOS, in Release too, not just
// Debug.

import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

import 'udp_datagram.dart';

/// Datagrams arriving on [port], for as long as the subscription lives,
/// joining each of [groups] that is a multicast group
/// (224.0.0.0–239.255.255.255) as it arrives — a unicast or broadcast
/// address is received by the plain bind alone. A group joined stays joined
/// until the subscription ends, and is joined again on the device's
/// networks each time they change (checked every [networkCheck]).
///
/// Errors are reported on the stream rather than thrown — same contract as
/// [udpBroadcastDatagrams] in udp_broadcast_io.dart, and for the same
/// reason: a port already held by another app, or a network that blocks
/// multicast, should leave the caller with "nothing found" and a reason. A
/// port that cannot be bound ends the stream; a group that cannot be joined
/// does not, since what arrives for the port and its other groups still
/// does: it is reported as a [MulticastJoinRefused] naming the group.
///
/// When [unicast], the caller expects datagrams addressed to this device
/// alone, which reach only one of the sockets sharing a port: a port
/// another program already listens on ends the stream with a [PortShared].
Stream<UdpDatagram> udpMulticastDatagrams({
  required int port,
  required Stream<String> groups,
  bool unicast = false,
  @visibleForTesting Duration networkCheck = const Duration(seconds: 10),
  @visibleForTesting Future<List<NetworkInterface>> Function() listInterfaces = _listInterfaces,
}) {
  RawDatagramSocket? socket;
  StreamSubscription<String>? joins;
  Timer? networkWatch;
  var cancelled = false;
  late final StreamController<UdpDatagram> controller;

  controller = StreamController<UdpDatagram>(
    onListen: () async {
      final RawDatagramSocket bound;
      try {
        final alone = !unicast || await _isFree(port);
        bound = await _bind(port);
        if (!alone) {
          bound.close();
          throw PortShared(port);
        }
      } catch (e, st) {
        if (!controller.isClosed) {
          controller.addError(e, st);
          await controller.close();
        }
        return;
      }
      if (cancelled) {
        bound.close();
        return;
      }
      socket = bound;
      try {
        // Broadcast enabled unconditionally, same as udp_broadcast_io.dart —
        // harmless when the address is unicast or multicast, and what makes
        // a broadcast destination (e.g. 255.255.255.255) work at all.
        bound.broadcastEnabled = true;
      } catch (e, st) {
        bound.close();
        if (!controller.isClosed) {
          controller.addError(e, st);
          await controller.close();
        }
        return;
      }
      bound.listen(
        (event) {
          if (event != RawSocketEvent.read) return;
          final datagram = socket?.receive();
          if (datagram != null && !controller.isClosed) controller.add((data: datagram.data, sender: datagram.address.address, senderPort: datagram.port));
        },
        onError: controller.addError,
        onDone: controller.close,
      );
      Future<List<NetworkInterface>>? interfaces;
      final joined = <InternetAddress>[];
      void join(InternetAddress group, List<NetworkInterface> listed) {
        try {
          joinMulticastOnEach(bound, group, listed);
        } catch (e, st) {
          if (!controller.isClosed) controller.addError(MulticastJoinRefused(group.address, e), st);
        }
      }

      // A membership is made on the networks there are when it is joined:
      // one the device joins later (another Wi-Fi, a cable, a VPN) hears
      // nothing sent to the group until it is joined there too, and nothing
      // says when that happens. Memberships are dropped and made again
      // rather than added to, since a network that came back may still hold
      // the old one, which refuses a second join.
      var checking = false;
      Future<void> rejoinOnNewNetworks() async {
        if (checking) return;
        checking = true;
        try {
          final List<NetworkInterface> now;
          try {
            now = await listInterfaces();
          } on SocketException catch (e) {
            debugPrint('[udp-multicast] cannot list interfaces: $e');
            return;
          }
          final before = await interfaces;
          if (cancelled || before == null || _sameNetworks(before, now)) return;
          debugPrint('[udp-multicast] networks changed: joining ${joined.map((group) => group.address).join(', ')} again');
          interfaces = Future.value(now);
          for (final group in joined) {
            _leaveEach(bound, group, before);
            join(group, now);
          }
        } finally {
          checking = false;
        }
      }

      joins = groups.where(isMulticastAddress).listen((address) async {
        // Unlike a broadcast or unicast bind, multicast delivers nothing
        // until the socket explicitly joins the group.
        try {
          final listed = await (interfaces ??= _interfacesToJoin(listInterfaces));
          // Cancelled during the enumeration: `onCancel` has closed the socket.
          if (cancelled) return;
          final group = InternetAddress(address);
          // Kept even when the join is refused: a network that comes up
          // later is where it may succeed.
          joined.add(group);
          networkWatch ??= Timer.periodic(networkCheck, (_) => unawaited(rejoinOnNewNetworks()));
          joinMulticastOnEach(bound, group, listed);
        } catch (e, st) {
          if (!controller.isClosed) controller.addError(MulticastJoinRefused(address, e), st);
        }
      });
    },
    onCancel: () {
      cancelled = true;
      networkWatch?.cancel();
      unawaited(joins?.cancel());
      socket?.close();
      socket = null;
    },
  );

  return controller.stream;
}

/// Every IPv4 interface — the loop-back one and link-local-only ones (a
/// laptop cabled straight to a radio's network, no DHCP) included. Empty
/// when the system refuses to enumerate them, which [joinMulticastOnEach]
/// reads as "the kernel's default interface".
Future<List<NetworkInterface>> _interfacesToJoin(Future<List<NetworkInterface>> Function() list) async {
  try {
    return await list();
  } on SocketException catch (e) {
    debugPrint('[udp-multicast] cannot list interfaces: $e');
    return const [];
  }
}

Future<List<NetworkInterface>> _listInterfaces() => NetworkInterface.list(includeLoopback: true, includeLinkLocal: true, type: InternetAddressType.IPv4);

/// Whether two listings show the same networks: the same interfaces, with
/// the same addresses. A new Wi-Fi network shows as a new address on the
/// same interface.
bool _sameNetworks(List<NetworkInterface> a, List<NetworkInterface> b) {
  List<String> networks(List<NetworkInterface> interfaces) => [
    for (final interface in interfaces) '${interface.name} ${[for (final address in interface.addresses) address.address].join(',')}',
  ]..sort();
  return const ListEquality<String>().equals(networks(a), networks(b));
}

/// Drops [group]'s memberships on [interfaces], and the default-interface
/// one. A membership whose network is gone, or that was never made, is
/// refused, which is what dropping it wanted anyway.
void _leaveEach(RawDatagramSocket socket, InternetAddress group, List<NetworkInterface> interfaces) {
  for (final interface in [...interfaces, null]) {
    try {
      socket.leaveMulticast(group, interface);
    } on SocketException {
      // Not a member there.
    } on OSError {
      // Not a member there.
    }
  }
}

/// Joins [group] on each of [interfaces]. Membership is per interface: a
/// datagram the sender puts on lo0 (the interface WSJT-X's "Outgoing
/// interfaces" list ticks by default, and the one multicast path macOS's
/// Local Network privacy never gates) reaches only a socket joined on lo0,
/// and one sent on the LAN interface only a socket joined there. So the
/// listener joins every attached network, where a bare `joinMulticast(group)`
/// covers the default route's alone — a stranger's WSJT-X on a club LAN or a
/// VPN is thereby heard too, which is acceptable because no device's
/// contacts reach a log until the operator switches that device on
/// (`InboundQsoListenerService.addingTo`). An interface that
/// refuses (a VPN tunnel, a Linux `lo` without multicast enabled) is
/// skipped. When none
/// accepted — or there were none to try — the bare join is the fallback, and
/// its failure is the one that propagates: that error says something about
/// the platform (iOS without the multicast entitlement), not about whichever
/// interface happened to be listed last.
@visibleForTesting
void joinMulticastOnEach(RawDatagramSocket socket, InternetAddress group, List<NetworkInterface> interfaces) {
  var joined = 0;
  void refused(NetworkInterface interface, Object e) => debugPrint('[udp-multicast] join ${group.address} on ${interface.name} refused: $e');
  for (final interface in interfaces) {
    // The native join throws OSError; the Dart side throws SocketException
    // (an interface with no address of the group's family, a closed socket).
    try {
      socket.joinMulticast(group, interface);
      joined++;
    } on SocketException catch (e) {
      refused(interface, e);
    } on OSError catch (e) {
      refused(interface, e);
    }
  }
  if (joined == 0) socket.joinMulticast(group);
}

/// Whether no other socket is bound to [port]: one that shares it refuses
/// a bind that does not ask to share. Asked before this listener binds its
/// own, which would be one.
///
/// Asked again for half a second before answering no: a socket this app
/// just closed holds its port until the IO service gets to it, and a
/// listener started again at once (an extension runtime restarting) would
/// otherwise find its own last socket there and refuse itself.
Future<bool> _isFree(int port) async {
  const settle = Duration(milliseconds: 500);
  const step = Duration(milliseconds: 50);
  for (var waited = Duration.zero; ; waited += step) {
    try {
      (await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: false, reusePort: false)).close();
      return true;
    } on SocketException {
      if (waited >= settle) return false;
    }
    await Future<void>.delayed(step);
  }
}

/// Binds [port], sharing it.
///
/// Tried again for half a second while it is refused: the socket [_isFree]
/// asked with, and one a listener this replaces bound, hold the port alone
/// until the IO service gets to closing them, which on a busy machine comes
/// after this bind.
Future<RawDatagramSocket> _bind(int port) async {
  const settle = Duration(milliseconds: 500);
  const step = Duration(milliseconds: 50);
  for (var waited = Duration.zero; ; waited += step) {
    // Sharing the port matters here too — a second listener (JTAlert,
    // GridTracker, N1MM's own WSJT-X bridge) is routinely running alongside
    // this app on the same machine.
    try {
      return await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: true, reusePort: true);
    } on SocketException catch (e) {
      if (waited >= settle) return _bindWithoutReusePort(port, e);
    } catch (e) {
      return _bindWithoutReusePort(port, e);
    }
    await Future<void>.delayed(step);
  }
}

Future<RawDatagramSocket> _bindWithoutReusePort(int port, Object why) {
  debugPrint('[udp-multicast] SO_REUSEPORT unavailable ($why), binding $port without it');
  return RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: true);
}

/// Whether [address] is this device's own: a loopback address, or one of its
/// network interfaces'. Asked anew each time, since an interface's address
/// changes with the network it joins.
Future<bool> isThisDevice(String address) async {
  final parsed = InternetAddress.tryParse(address);
  if (parsed == null) return false;
  if (parsed.isLoopback) return true;
  try {
    final interfaces = await NetworkInterface.list(includeLoopback: true, includeLinkLocal: true);
    return interfaces.any((interface) => interface.addresses.any((own) => own.address == parsed.address));
  } on SocketException catch (e) {
    debugPrint('[udp-multicast] cannot list interfaces: $e');
    return false;
  }
}

/// The name [address]'s computer goes by on the network, as a reverse DNS
/// lookup gives it (a home router answers with the name each computer gave
/// it), without its domain; null when it has none.
Future<String?> computerName(String address) async {
  final parsed = InternetAddress.tryParse(address);
  if (parsed == null) return null;
  try {
    final host = (await parsed.reverse()).host;
    final name = host.split('.').first;
    return host == parsed.address || name.isEmpty ? null : name;
  } on SocketException {
    return null;
  } on OSError {
    return null;
  }
}

/// This device's IPv4 addresses on its local networks, the ones another
/// computer there sends to: the private ones (10/8, 172.16/12, 192.168/16)
/// when it has any, otherwise every one but the loop-back and link-local
/// ones. Empty when it has none, or the system will not list them.
Future<List<String>> thisDeviceAddresses() async {
  final List<NetworkInterface> interfaces;
  try {
    interfaces = await NetworkInterface.list(type: InternetAddressType.IPv4);
  } on SocketException catch (e) {
    debugPrint('[udp-multicast] cannot list interfaces: $e');
    return const [];
  }
  final all = [
    for (final interface in interfaces)
      for (final address in interface.addresses)
        if (!address.isLoopback && !address.isLinkLocal) address.address,
  ];
  bool private(String address) {
    final [a, b, ...] = address.split('.').map(int.parse).toList();
    return a == 10 || (a == 172 && b >= 16 && b <= 31) || (a == 192 && b == 168);
  }

  final local = all.where(private).toList();
  return local.isEmpty ? all : local;
}
