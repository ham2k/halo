// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The io-free half of peer LAN discovery (HALO-310): what a beacon says and
// what a listener hands back. Kept out of the `_io`/`_stub` pair so the stub,
// the tests and any UI can name these types without pulling in `dart:io`.

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:halo_core/halo_core.dart' show PeerAddress, PeerAddressKind, PeerShare;

/// One device announcing "I am here, dial me at this port" — plus which
/// operation it is sharing, if any. Deliberately tiny: a beacon goes out
/// every few seconds to every device on the segment, and it carries no log
/// content — only enough for a listener to decide whether to open a real
/// link, where the handshake and trust check actually happen (see
/// `PeerSession`).
///
/// [address] is never carried IN the payload; it is read from the datagram's
/// sender. A device behind NAT, or one that moved networks since it composed
/// the message, cannot report its own reachable address correctly — the
/// receiving socket always can. (FlexRadio's discovery puts an `ip=` field in
/// the payload precisely because the app's existing UDP helper throws the
/// sender away; this one doesn't, so it doesn't have to.)
class PeerBeacon {
  /// Stable per-install id — the only thing trust is ever keyed on.
  final String deviceId;

  /// Self-asserted, for display beside the id in the pairing prompt. Never
  /// treat it as identity.
  final String deviceName;

  /// Which operation this device is offering to share — null when none is
  /// open. Informational only since sessions bind to the device: nothing
  /// filters on it, and the real sharing state travels in the session's own
  /// `sharing` messages.
  final String? operationUuid;

  /// Where to dial it for the real link.
  final int port;

  /// The join code of [operationUuid], on the owner's or a manager's device
  /// while it is shared (docs/design/shared-operations.md §5.2): what lets a
  /// device nearby ask to join it.
  final PeerShare? share;

  /// This device is going away on purpose — its last beacon, sent as peer
  /// sync stops. A listener forgets it at once rather than waiting out the
  /// beacon timeout. A build that predates the field reads it as one more
  /// beacon, which a missing next one corrects within that same timeout.
  final bool leaving;

  /// The device tag (`dev`, shared-operations.md §1) of a signed-in
  /// device, null on one signed in to nothing.
  final String? deviceTag;

  /// An answer to another device's beacon, sent to that device alone
  /// (peer-network.md §4.2). Never answered itself: a received datagram does
  /// not say whether it was broadcast, so without the mark two devices would
  /// answer each other's answers forever.
  final bool reply;

  /// Filled in from the datagram's sender by [PeerBeaconSocket], not from
  /// the payload. Null on a beacon this device composed to send.
  final String? address;

  /// The port the datagram left from, filled in as [address] is: where an
  /// answer goes, as the return half of the sender's flow.
  final int? sourcePort;

  const PeerBeacon({
    required this.deviceId,
    required this.deviceName,
    this.operationUuid,
    required this.port,
    this.share,
    this.deviceTag,
    this.reply = false,
    this.address,
    this.sourcePort,
    this.leaving = false,
  });

  Map<String, dynamic> toJson() => {
    'halo': 'peer',
    'deviceId': deviceId,
    'deviceName': deviceName,
    'operationUuid': ?operationUuid,
    'port': port,
    'share': ?share?.toJson(),
    'dev': ?deviceTag,
    if (reply) 'reply': true,
    if (leaving) 'leaving': true,
  };

  /// Null for anything that isn't one of ours — the discovery port is shared
  /// with whatever else the operator runs, so a datagram that doesn't parse
  /// is ordinary traffic, not an error.
  static PeerBeacon? fromJson(Map<String, dynamic> json, {String? address, int? sourcePort}) {
    if (json['halo'] != 'peer') return null;
    final deviceId = json['deviceId'];
    final operationUuid = json['operationUuid'];
    final port = (json['port'] as num?)?.toInt();
    final deviceTag = json['dev'];
    if (deviceId is! String || deviceId.isEmpty) return null;
    if (port == null || port <= 0 || port > 65535) return null;
    return PeerBeacon(
      deviceId: deviceId,
      deviceName: (json['deviceName'] as String?) ?? '',
      operationUuid: operationUuid is String && operationUuid.isNotEmpty ? operationUuid : null,
      port: port,
      share: PeerShare.fromJson(json['share']),
      deviceTag: deviceTag is String && deviceTag.isNotEmpty ? deviceTag : null,
      reply: json['reply'] == true,
      address: address,
      sourcePort: sourcePort,
      leaving: json['leaving'] == true,
    );
  }

  PeerBeacon withAddress(String? address) => PeerBeacon(
    deviceId: deviceId,
    deviceName: deviceName,
    operationUuid: operationUuid,
    port: port,
    share: share,
    deviceTag: deviceTag,
    reply: reply,
    address: address,
    sourcePort: sourcePort,
    leaving: leaving,
  );
}

/// Whether [address] is on a private network: RFC 1918, link-local or
/// loopback. A device reaching this one from such an address is on its LAN,
/// or one hop from it, where every beacon is on the air anyway; anything
/// else (a public address, Tailscale's 100.64.0.0/10) is not, and is
/// told the join code only when the operator typed it (`PeerService`).
bool isLocalPeerAddress(String address) {
  final parts = address.split('.');
  if (parts.length != 4) return false;
  final octets = parts.map(int.tryParse).toList();
  if (octets.any((o) => o == null || o < 0 || o > 255)) return false;
  final [a, b, ...] = octets.cast<int>();
  return a == 10 || a == 127 || (a == 172 && b >= 16 && b <= 31) || (a == 192 && b == 168) || (a == 169 && b == 254);
}

/// One of this device's own addresses, as its interface says what kind it
/// is (peer-network.md §4.1).
typedef PeerOwnAddress = ({String host, PeerAddressKind kind});

/// The kind of [address] on the interface named [interfaceName]: `vpn` for
/// a VPN's interface, whatever its address, then `lan` for a private one
/// and `other` for the rest. Every platform's VPN names are matched on
/// every platform, since none of them names anything else.
///
/// Never from the address alone: Tailscale's `100.64.0.0/10` is also the
/// range carriers give phones on a cellular network.
PeerAddressKind peerInterfaceKind(String interfaceName, String address) {
  final name = interfaceName.toLowerCase();
  if (_vpnInterface.hasMatch(name) || name.contains('tailscale') || name.contains('wireguard')) return PeerAddressKind.vpn;
  return isLocalPeerAddress(address) ? PeerAddressKind.lan : PeerAddressKind.other;
}

final _vpnInterface = RegExp(r'^(tun|wg|utun)\d*$|^tailscale');

/// Whether [address] is on one of the subnets of [own]. Read as the /24
/// around each: Dart reports no interface's netmask, and a home network
/// wider than a /24 is rare enough that dialling its far half a little late
/// costs less than dialling another network's /24 first.
bool peerOnSubnet(String address, Iterable<String> own) {
  final prefix = _slash24(address);
  return prefix != null && own.any((host) => _slash24(host) == prefix);
}

String? _slash24(String address) {
  final parts = address.split('.');
  return parts.length == 4 ? parts.take(3).join('.') : null;
}

/// [addresses] in the order a device dials them (peer-network.md §4.1):
/// `lan` on one of this device's own subnets ([ownLan]), `vpn`, the
/// remaining `lan` ones, a peer's home network seen from elsewhere, then
/// `other`. `pop` is left out until relays are built (§8).
List<PeerAddress> peerDialOrder(Iterable<PeerAddress> addresses, Iterable<String> ownLan) {
  int rank(PeerAddress address) => switch (address.kind) {
    PeerAddressKind.lan => peerOnSubnet(address.host, ownLan) ? 0 : 2,
    PeerAddressKind.vpn => 1,
    PeerAddressKind.other => 3,
    PeerAddressKind.pop => 4,
  };
  final ordered = addresses.where((address) => address.kind != PeerAddressKind.pop).toList();
  // A stable sort: within a rank, the order the entry listed them in.
  return [for (var r = 0; r < 4; r++) ...ordered.where((address) => rank(address) == r)];
}

/// Whether [text] is something the Peers panel can reach: an IPv4 address
/// or a hostname, with no port, scheme or path. A typed `host:7373` would
/// otherwise be kept, never resolve, and read "Not found yet" forever.
bool isTypeablePeerHost(String text) => _hostPattern.hasMatch(text.trim());

final _hostPattern = RegExp(r'^[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?(\.[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*\.?$');

/// The default UDP port peer beacons go out on. Not registered with IANA and
/// not configurable yet — if it ever collides with something an operator
/// runs, it becomes a setting rather than a different constant.
const int peerBeaconPort = 7373;

/// The ceiling on how long a socket-less beacon listener waits between
/// attempts. It climbs from a second, so an ordinary blip recovers within
/// one beacon interval; the cap is what stops a port that is never going to
/// bind — a sandbox denial, another app holding it — from costing an attempt
/// every few seconds for the length of a field day.
///
/// The cost is at the tail: coming back from a long outage can take this
/// long to notice. One constant, if the field says otherwise.
const rebindBackoffCap = Duration(seconds: 60);

/// Sends and receives [PeerBeacon]s on one shared socket.
///
/// One socket for broadcasts and answers on purpose: they leave FROM the
/// port they are received on, so an answer is the return half of the
/// sender's own flow. Beacons to a typed address leave from a second socket
/// ([sendTo]), whose answers come back to it the same way.
abstract class PeerBeaconSocket {
  Stream<PeerBeacon> get beacons;

  /// Whether a socket is currently bound. False between losing one and
  /// getting it back — what lets a caller retire a failure it reported once
  /// discovery is working again. Says nothing about whether sends are
  /// getting anywhere; nothing about a UDP send can.
  bool get healthy;

  /// Every delay this socket has waited between attempts to get one, in
  /// order. Exposed because the ladder is a decision — attempts space out,
  /// and cap — that nothing else about the socket's behaviour reveals: a
  /// fixed interval and a growing one are indistinguishable from the
  /// outside, and both look correct.
  @visibleForTesting
  List<Duration> get retryDelays;

  /// Broadcasts [beacon] to the local segment. Never throws — a send on a
  /// downed interface is normal, and discovery is retried on a timer anyway.
  void announce(PeerBeacon beacon);

  /// Sends [beacon] to [host] alone, at the beacon port, from a port of its
  /// own: a typed address (peer-network.md §4.3).
  /// [host] may be a hostname. Completes with the IPv4 address it went to,
  /// the one a reply arrives from, or null when the name does not resolve
  /// or there is no socket to send on. Never throws.
  Future<String?> sendTo(PeerBeacon beacon, String host);

  /// Sends [beacon] to [address]:[port] from the beacon port: the answer to
  /// a beacon that came from there (peer-network.md §4.2). Never throws.
  void answer(PeerBeacon beacon, String address, int port);

  Future<void> close();
}
