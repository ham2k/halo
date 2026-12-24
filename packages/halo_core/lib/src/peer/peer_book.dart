// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The address book's entries, as the `peers` message carries them
// (docs/design/peer-network.md §4.1, §4.5). What goes in an entry, and to
// whom, is the app's to decide; this is only the shape and its parsing.

/// What kind of network an address is on, read from the interface it is on
/// rather than from the address itself (peer-network.md §4.1). In the order
/// a device dials a peer's addresses.
enum PeerAddressKind {
  lan,
  vpn,
  other,
  pop;

  static PeerAddressKind? parse(Object? value) {
    for (final kind in values) {
      if (kind.name == value) return kind;
    }
    return null;
  }
}

/// One place a device can be dialled: a host (an IPv4 address or a
/// hostname) and the link port.
class PeerAddress {
  const PeerAddress(this.host, this.port, this.kind);

  final String host;
  final int port;
  final PeerAddressKind kind;

  Map<String, dynamic> toJson() => {'host': host, 'port': port, 'kind': kind.name};

  /// Null for anything that is not a usable address: a host that is not
  /// one ([isDialableHost]), a port out of range, or a kind this build does
  /// not know.
  static PeerAddress? fromJson(Object? json) {
    if (json is! Map) return null;
    final host = json['host'];
    final port = json['port'];
    final kind = PeerAddressKind.parse(json['kind']);
    if (host is! String || !isDialableHost(host)) return null;
    if (port is! int || port < 1 || port > 65535 || kind == null) return null;
    return PeerAddress(host, port, kind);
  }

  /// Whether [host] is an IPv4 address or a hostname, and not this
  /// device's own loopback. A peer's book is dialled without anyone looking
  /// at it, and a dial builds a URL from the host: anything else, a port or
  /// a path tucked into it, would send a request wherever a stranger
  /// pointed it.
  static bool isDialableHost(String host) {
    if (host.length > 253 || !_hostPattern.hasMatch(host)) return false;
    final lower = host.toLowerCase();
    return lower != 'localhost' && !lower.startsWith('127.') && !lower.startsWith('0.');
  }

  static final _hostPattern = RegExp(r'^[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?(\.[A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?)*$');

  @override
  bool operator ==(Object other) => other is PeerAddress && other.host == host && other.port == port && other.kind == kind;

  @override
  int get hashCode => Object.hash(host, port, kind);

  @override
  String toString() => '$host:$port (${kind.name})';
}

/// One device in a `peers` message: who it is, the shared operations it
/// carries, where it can be dialled, and how long ago the sender last heard
/// from it.
class PeerBookEntry {
  const PeerBookEntry({
    required this.deviceId,
    required this.deviceName,
    this.deviceTag,
    this.accountTag,
    this.operations = const [],
    this.addresses = const [],
    this.ageSeconds = 0,
  });

  /// The most a message's entries or an entry's addresses are read to: a
  /// peer's list past these is cut, not refused, so one device that knows
  /// a crowd costs the receiver no more than this.
  static const maxEntries = 64;
  static const maxAddresses = 8;

  final String deviceId;

  /// Its own word, for display only, as in its beacon.
  final String deviceName;
  final String? deviceTag;
  final String? accountTag;
  final List<String> operations;
  final List<PeerAddress> addresses;

  /// An age rather than a time, so clock skew between devices does not
  /// matter.
  final int ageSeconds;

  Map<String, dynamic> toJson() => {
    'id': deviceId,
    'name': deviceName,
    'dev': ?deviceTag,
    'acct': ?accountTag,
    if (operations.isNotEmpty) 'ops': operations,
    'addrs': [for (final address in addresses) address.toJson()],
    'age': ageSeconds,
  };

  static PeerBookEntry? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'];
    final name = json['name'];
    if (id is! String || id.isEmpty || name is! String) return null;
    final addrs = json['addrs'];
    final ops = json['ops'];
    final age = json['age'];
    return PeerBookEntry(
      deviceId: id,
      deviceName: name,
      deviceTag: json['dev'] is String ? json['dev'] as String : null,
      accountTag: json['acct'] is String ? json['acct'] as String : null,
      operations: ops is List ? ops.whereType<String>().toList() : const [],
      addresses: addrs is List ? addrs.map(PeerAddress.fromJson).nonNulls.take(maxAddresses).toList() : const [],
      ageSeconds: age is int && age >= 0 ? age : 0,
    );
  }

  /// Everything but [ageSeconds], which changes with every send: what says
  /// whether a book changed enough to send again.
  String get signature => '$deviceId|$deviceName|$deviceTag|$accountTag|${operations.join(',')}|${addresses.join(',')}';
}
