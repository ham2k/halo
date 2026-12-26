// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

/// One place in an operation's ring (docs/design/peer-network.md §5): [key]
/// orders it — a device tag, or a device id for a device with no account —
/// and [deviceId] is the device known to be there, null when no device
/// heard, linked or listed has that tag yet.
typedef PeerRingSeat = ({String key, String? deviceId});

/// The devices device [selfId] links to in a ring of [seats], its own seat
/// among them: the first [each] reachable devices after it, and the first
/// [each] before it.
///
/// A device that cannot be [reachable] is skipped for the next one, so a
/// pair that cannot connect costs nothing, but stays in the answer: it is
/// still dialled, at its backoff, and takes its place again once it
/// answers. A seat with no device is skipped and left out. With
/// `2 * each + 1` devices or fewer, every one is in the answer.
///
/// Every device computes the same ring from what it knows, so each link is
/// wanted from both ends; which end dials is peer-network.md §4.6's rule,
/// not this one. Two devices claiming one tag both keep a seat, ordered by
/// id: either may be the real one.
Set<String> peerRingLinks(Iterable<PeerRingSeat> seats, String selfId, {required bool Function(String deviceId) reachable, int each = 2}) {
  final ring = <String, PeerRingSeat>{for (final seat in seats) '${seat.key}\u0000${seat.deviceId ?? ''}': seat};
  final keys = ring.keys.toList()..sort();
  final self = keys.indexWhere((key) => ring[key]!.deviceId == selfId);
  if (self < 0) return const {};
  final links = <String>{};
  for (final step in const [1, -1]) {
    var found = 0;
    for (var i = 1; i < keys.length && found < each; i++) {
      final deviceId = ring[keys[(self + step * i) % keys.length]]!.deviceId;
      if (deviceId == null || deviceId == selfId) continue;
      links.add(deviceId);
      if (reachable(deviceId)) found++;
    }
  }
  return links;
}
