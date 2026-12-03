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

import 'package:flutter/foundation.dart';

import 'udp_datagram.dart';

/// Datagrams arriving on [port], for as long as the subscription lives,
/// joining each of [groups] that is a multicast group
/// (224.0.0.0–239.255.255.255) as it arrives — a unicast or broadcast
/// address is received by the plain bind alone. Until the subscription ends,
/// each group follows the device's networks, retrying missing memberships
/// every [networkCheck].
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
  @visibleForTesting Future<RawDatagramSocket> Function(int) bindSocket = _bind,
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
        bound = await bindSocket(port);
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
      Map<_InterfaceKey, NetworkInterface>? interfaces;
      final memberships = <InternetAddress, _MulticastMemberships>{};
      void reconcile(_MulticastMemberships group, Map<_InterfaceKey, NetworkInterface> desired, {bool requested = false, bool networksChanged = false}) {
        final reportFailure = requested || networksChanged || group.isJoined;
        try {
          group.reconcile(desired, networksChanged: networksChanged);
        } catch (e, st) {
          if (reportFailure) controller.addError(MulticastJoinRefused(group.address.address, e), st);
        }
      }

      // Group requests and polling reconcile synchronously once a snapshot
      // is available. A slow enumeration cannot overlap another one.
      var checking = false;
      Future<void> checkNetworks() async {
        if (checking) return;
        checking = true;
        try {
          final before = interfaces;
          List<NetworkInterface> listed;
          try {
            listed = await listInterfaces();
          } on SocketException catch (e) {
            debugPrint('[udp-multicast] cannot list interfaces: $e');
            // An initial failure still allows the default-interface join.
            // A failed poll says nothing about memberships already in use.
            if (before != null) return;
            listed = const [];
          }
          if (cancelled || controller.isClosed) return;
          final now = {for (final interface in listed) _interfaceKey(interface): interface};
          final networksChanged = before != null && (before.length != now.length || !before.keys.every(now.containsKey));
          interfaces = now;
          for (final group in memberships.values) {
            reconcile(group, now, requested: before == null, networksChanged: networksChanged);
          }
        } finally {
          checking = false;
        }
      }

      joins = groups.where(isMulticastAddress).listen((address) {
        if (cancelled || controller.isClosed) return;
        // Unlike a broadcast or unicast bind, multicast delivers nothing
        // until the socket explicitly joins the group.
        final group = InternetAddress.tryParse(address);
        if (group == null) {
          controller.addError(MulticastJoinRefused(address, FormatException('Invalid Internet address', address)));
          return;
        }
        final membership = memberships.putIfAbsent(group, () => _MulticastMemberships(bound, group));
        final listed = interfaces;
        if (listed != null && !membership.isJoined) reconcile(membership, listed, requested: true);
        if (networkWatch == null) {
          networkWatch = Timer.periodic(networkCheck, (_) => unawaited(checkNetworks()));
          unawaited(checkNetworks());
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

/// Includes loopback and link-local networks, such as a laptop cabled
/// directly to a radio without DHCP.
Future<List<NetworkInterface>> _listInterfaces() => NetworkInterface.list(includeLoopback: true, includeLinkLocal: true, type: InternetAddressType.IPv4);

typedef _InterfaceKey = ({int index, String addresses});

// An interface can move to another network without changing index.
_InterfaceKey _interfaceKey(NetworkInterface interface) {
  final addresses = [
    for (final address in interface.addresses)
      if (address.type == InternetAddressType.IPv4) address.address,
  ]..sort();
  return (index: interface.index, addresses: addresses.join(','));
}

void _leaveInterface(RawDatagramSocket socket, InternetAddress group, NetworkInterface interface) {
  if (Platform.isMacOS || Platform.isIOS) {
    // Darwin's address-based drop can match another membership once that
    // address is gone. MCAST_LEAVE_GROUP takes an interface index and
    // fails if it no longer exists (netinet/in.h, packed struct group_req).
    const mcastLeaveGroup = 81;
    const afInet = 2;
    final request = ByteData(4 + 128)
      ..setUint32(0, interface.index, Endian.host)
      ..setUint8(4, 16) // sockaddr_in length
      ..setUint8(5, afInet);
    final bytes = request.buffer.asUint8List();
    bytes.setRange(8, 12, group.rawAddress);
    socket.setRawOption(RawSocketOption(RawSocketOption.levelIPv4, mcastLeaveGroup, bytes));
  } else {
    socket.leaveMulticast(group, interface);
  }
}

/// One group's memberships on a socket. Membership is per interface: a
/// datagram the sender puts on lo0 (the interface WSJT-X's "Outgoing
/// interfaces" list ticks by default, and the one multicast path macOS's
/// Local Network privacy never gates) reaches only a socket joined on lo0,
/// and one sent on the LAN interface only a socket joined there. A bare
/// `joinMulticast(group)` covers the default route's alone, and looks
/// healthy all the same, so the group is joined on every attached network —
/// a stranger's WSJT-X on a club LAN or a VPN is thereby heard too, which is
/// acceptable because no device's contacts reach a log until the operator
/// switches that device on (`InboundQsoListenerService.addingTo`).
///
/// An interface that refuses (a VPN tunnel, a Linux `lo` without multicast
/// enabled) is skipped, and tried again on each poll. When none accepts —
/// or there are none to try — the bare join is the fallback, and its
/// failure is the one that propagates: that error says something about the
/// platform (iOS without the multicast entitlement), not about whichever
/// interface happened to be listed last. While the group is on the
/// fallback, each poll only probes the interfaces, stopping at the first
/// that accepts; once one does, the fallback is dropped and every interface
/// joined. A fallback the kernel will not drop yet (Linux with no route)
/// holds off the probes and the joins until it does.
class _MulticastMemberships {
  final RawDatagramSocket socket;
  final InternetAddress address;
  final _joined = <_InterfaceKey, NetworkInterface>{};
  var _defaultJoined = false;
  var _refreshDefault = false;

  /// The last refusal printed for each listed interface: one that keeps
  /// refusing for the same reason is printed once, not once per poll, and
  /// again when the reason changes or after it has left the listing.
  final _refusalPrinted = <_InterfaceKey, String>{};

  _MulticastMemberships(this.socket, this.address);

  bool get isJoined => _joined.isNotEmpty || _defaultJoined;

  void reconcile(Map<_InterfaceKey, NetworkInterface> desired, {required bool networksChanged}) {
    _refusalPrinted.removeWhere((key, _) => !desired.containsKey(key));
    if (_defaultJoined) {
      _refreshDefault = _refreshDefault || networksChanged || desired.values.any(_probeInterface);
      if (!_refreshDefault || !_leave()) return;
      _defaultJoined = false;
      _refreshDefault = false;
    }
    _joined.removeWhere((key, interface) {
      if (desired.containsKey(key)) return false;
      _leave(interface);
      return true;
    });
    for (final MapEntry(:key, value: interface) in desired.entries) {
      if (!_joined.containsKey(key) && _join(interface)) _joined[key] = interface;
    }
    if (_joined.isEmpty) {
      socket.joinMulticast(address);
      _defaultJoined = true;
    }
  }

  bool _probeInterface(NetworkInterface interface) {
    // A probe prints nothing. The listing is unchanged since the fallback
    // was made, when each interface's refusal was printed; and a probe on
    // the fallback's own interface is refused by the app's own membership
    // (EADDRINUSE), which would report a working interface as refused.
    if (!_join(interface, quiet: true)) return false;
    // A bare leave can drop any membership for the group. Undo the probe
    // first so the fallback is the sole membership when it is dropped.
    _leave(interface);
    return true;
  }

  bool _join(NetworkInterface interface, {bool quiet = false}) {
    void refused(Object e) {
      final key = _interfaceKey(interface);
      final reason = '$e';
      if (quiet || _refusalPrinted[key] == reason) return;
      _refusalPrinted[key] = reason;
      debugPrint('[udp-multicast] join ${address.address} on ${interface.name} refused: $reason');
    }

    try {
      socket.joinMulticast(address, interface);
      return true;
    } on SocketException catch (e) {
      refused(e);
    } on OSError catch (e) {
      refused(e);
    }
    return false;
  }

  bool _leave([NetworkInterface? interface]) {
    try {
      if (interface == null) {
        socket.leaveMulticast(address);
      } else {
        _leaveInterface(socket, address, interface);
      }
    } on SocketException {
      // The network may already be gone.
    } on OSError catch (e) {
      // Linux can refuse to drop a default membership while there is no
      // route, even if that membership is still on the socket.
      const noDevice = 19; // ENODEV
      if (interface == null && e.errorCode == noDevice) return false;
    }
    return true;
  }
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
