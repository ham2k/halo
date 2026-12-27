// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How peers are found past the broadcast beacon, and which of two links to
// one peer stays (docs/design/peer-network.md §4.2, §4.3, §4.6). A part of
// peer_service.dart, sharing its state.

part of 'peer_service.dart';

// One discovered peer and whatever session it currently has.
class PeerRuntime {
  PeerRuntime(this.beacon) : lastSeenMillis = realNowMillis();

  PeerBeacon beacon;
  PeerSession? session;

  /// Bumped on every connect attempt and teardown, re-checked after every
  /// await — the CAT `attemptSeq` guard, for the same reason: a dial that
  /// completes after this peer was torn down (or superseded by a newer
  /// beacon) must not install its session over the newer state.
  int attemptSeq = 0;

  int failures = 0;
  Timer? retryTimer;

  /// Dials to it that reached nothing, in a row: what the ring reads to
  /// skip it (peer-network.md §5). Unlike [failures], a link that drops
  /// does not count, and a link coming up from either side clears it.
  int dialFailures = 0;

  /// Its last session refused this device. Not redialled by the ring, nor
  /// counted as reachable in it, until it is heard at a new address or a
  /// link to it comes up: a peer refusing on its version would otherwise
  /// be dialled every beacon interval and hold its seat in the ring.
  bool refused = false;

  /// The ring closed its link while it is still here: what reaches this
  /// device from it comes through the devices between, and the Peers panel
  /// says so instead of "Not connected".
  bool indirect = false;

  /// Its session refused: a decision, not a fault, so the Link request
  /// that asked for it ends, and the ring leaves it be ([refused]).
  void refuse() {
    linkRequested = false;
    refused = true;
  }

  /// When a beacon from this peer last arrived — what [_sweepStalePeers]
  /// reads to forget a device that walked out of range.
  ///
  /// The REAL clock, deliberately (docs/design/time.md §1): this is a
  /// protocol timeout, and a developer time-travelling the app must not make
  /// every peer on the network drop off the list or linger forever.
  int lastSeenMillis;

  /// Set once the operator has been asked about this peer, so a peer that is
  /// declined (or simply left unanswered) is not re-prompted on every beacon.
  bool promptDismissed = false;

  /// The operator tapped Add or Join on this peer (`PeerService.requestLink`):
  /// this side dials it whichever id is lower, and offers it a place in its
  /// group, or asks for one ([linkJoins]), once the session is up, until it
  /// establishes or the peer refuses.
  bool linkRequested = false;

  /// The tap was Join rather than Add.
  bool linkJoins = false;

  /// This device is asking the peer to join the operation it puts on the
  /// air (`PeerService.joinNearby`): dialled whichever id is lower, and not
  /// asked about here meanwhile, since the join is what the operator asked
  /// for, not a pairing.
  bool joinWanted = false;

  /// Heard from an address the operator typed (peer-network.md §4.3):
  /// this side dials it whichever id is lower, since the far side may know
  /// this one only by the beacon it was sent.
  bool addressTyped = false;

  /// Known by the address of a link and the port its hello said, with no
  /// beacon heard (peer-network.md §4.1). Kept past the beacon timeout while
  /// a redial is pending, or the redial the hello's port is for would find
  /// it forgotten.
  bool knownByLink = false;

  /// A dial to it is under way.
  bool dialInFlight = false;

  bool get isConnected => session != null && session!.state != PeerSessionState.closed;
}

/// How a session's link came to be: what settles which of two links to one
/// peer stays (peer-network.md §4.6).
enum PeerLinkOrigin { dialled, accepted, ble }

/// Whether a session over an [incoming] link replaces one over a [filed]
/// link to the same peer, [weDial] being whether this device has the lower
/// id. Both ends must reach the same answer from what each sees, or each
/// keeps a different link and both close.
///
/// - Two LAN links: the one the lower id opened (peer-network.md §4.6).
/// - A LAN link and a BLE one: the LAN link. A BLE link does not say which
///   end connected, so the lower-id rule cannot be read off it.
/// - Two BLE links, or two LAN links opened by the same side: the one filed
///   first. Neither end can tell them apart, so this side never opens a
///   second LAN link while its first waits for its hello.
@visibleForTesting
bool peerLinkKeepsOver({required PeerLinkOrigin incoming, required PeerLinkOrigin filed, required bool weDial}) {
  if (incoming == PeerLinkOrigin.ble || filed == PeerLinkOrigin.ble) return filed == PeerLinkOrigin.ble && incoming != PeerLinkOrigin.ble;
  bool byLower(PeerLinkOrigin origin) => (origin == PeerLinkOrigin.dialled) == weDial;
  return byLower(incoming) && !byLower(filed);
}

/// An address the operator typed, as this device last reached it.
class _TypedAddress {
  /// The IPv4 address the host last resolved to: the one its beacon
  /// replies come from. Null until it first resolves.
  String? resolved;

  /// Beacon intervals since a beacon last came back from it, counted at
  /// most once per interval however often it is sent one. Two and it is
  /// dialled at the link port directly, for a network that passes TCP and
  /// not UDP.
  int unanswered = 0;
  int countedAtMillis = 0;

  /// The address leads back to this device: its own hello came back on the
  /// link. Never dialled again, so a host typed by mistake costs nothing.
  bool isThisDevice = false;

  int failures = 0;

  /// When a direct dial may next be tried, on the real clock (a protocol
  /// timer, docs/design/time.md §1). Every dial pushes it back, one that
  /// connects included: a session that is then refused must not be
  /// redialled on every round. A link that comes up resets [failures].
  int nextDialMillis = 0;
  bool dialling = false;
}

extension _PeerDiscovery on PeerService {
  void _onBeacon(PeerBeacon beacon) {
    if (beacon.deviceId == localDeviceId) return; // our own, heard back
    if (beacon.address == null) return;

    final existing = _peers[beacon.deviceId];
    if (beacon.leaving) {
      // A connected peer is left to its session, whose `bye` says the same
      // thing and ends it the right way.
      if (existing == null || existing.isConnected) return;
      _forget(beacon.deviceId);
      _changed();
      return;
    }
    if (!beacon.reply) _answer(beacon.address!, beacon.sourcePort ?? beaconPort);
    final typed = _isTyped(beacon.address);
    if (typed) {
      for (final entry in _typed.values) {
        if (entry.resolved == beacon.address) entry.unanswered = 0;
      }
    }
    if (existing == null) {
      debugPrint(
        '[peer] discovered "${beacon.deviceName}" (${beacon.deviceId}) '
        'at ${beacon.address}:${beacon.port}',
      );
      final runtime = PeerRuntime(beacon)..addressTyped = typed;
      _peers[beacon.deviceId] = runtime;
      _changed();
      unawaited(_maybeDial(runtime));
      return;
    }
    existing.knownByLink = false;
    final newlyTyped = typed && !existing.addressTyped;
    existing.addressTyped = typed;
    existing.lastSeenMillis = realNowMillis();
    // A peer that restarted is listening on a NEW ephemeral port, so a stale
    // address/port must not be dialled forever.
    final moved = existing.beacon.port != beacon.port || existing.beacon.address != beacon.address;
    // A new device tag is a device signed in anew, perhaps to this one's
    // account, which a refusal under its old one says nothing of.
    final retagged = existing.beacon.deviceTag != beacon.deviceTag;
    final shareChanged = existing.beacon.share != beacon.share;
    existing.beacon = beacon;
    if (moved || retagged) existing.refused = false;
    // [nearbyShares] reads the beacon: a share put on or taken off the air
    // must reach the operation list without waiting for a link.
    if (shareChanged) _changed();
    if ((moved || retagged || newlyTyped) && !existing.isConnected) unawaited(_maybeDial(existing));
  }

  /// [to]: the one address the beacon goes to, whose join code and device
  /// tag are left off unless it may have them ([_shareFor]).
  PeerBeacon _ownBeacon(int port, {bool reply = false, String? to}) => PeerBeacon(
    deviceId: localDeviceId,
    deviceName: localDeviceName,
    operationUuid: _openOperationUuid,
    share: _shareFor(to, _currentShare),
    deviceTag: _mayKnow(to) ? db.recordMaker?.call()?.deviceTag : null,
    port: port,
    reply: reply,
  );

  /// Answers a beacon from [address] with this device's own, sent there
  /// alone: a datagram sent to one address is acknowledged and retried on
  /// Wi-Fi where a broadcast is not, so a device that can be heard but
  /// cannot hear broadcasts is still found (peer-network.md §4.2).
  ///
  /// Back to the port it came from, from the beacon port: the return half
  /// of the sender's own flow, which a stateful filter between the two (a
  /// VPN's access rules) passes where a new flow to the beacon port is
  /// dropped.
  void _answer(String address, int fromPort) {
    final port = _linkServer?.port;
    final socket = _beaconSocket;
    if (port == null || socket == null) return;
    final now = realNowMillis();
    final last = _answeredAt[address];
    if (last != null && now - last < _announceInterval.inMilliseconds) return;
    _answeredAt[address] = now;
    socket.answer(_ownBeacon(port, reply: true, to: address), address, fromPort);
  }

  /// Sends a beacon to each typed address, and dials one that has stopped
  /// answering. One round at a time: a hostname that does not resolve can
  /// hold a round longer than the beacon interval.
  Future<void> _probeTyped() async {
    final port = _linkServer?.port;
    final socket = _beaconSocket;
    if (_probing || port == null || socket == null || _typed.isEmpty) return;
    _probing = true;
    try {
      for (final MapEntry(key: host, value: typed) in _typed.entries.toList()) {
        if (typed.isThisDevice) continue;
        // Sent before the address is known, and with everything a LAN
        // beacon says: every host here is one the operator typed.
        final resolved = await socket.sendTo(_ownBeacon(port), host);
        if (!_running || !identical(_typed[host], typed)) continue;
        if (resolved == null) continue;
        if (resolved != typed.resolved) {
          typed
            ..resolved = resolved
            ..unanswered = 0
            ..countedAtMillis = 0;
        }
        final now = realNowMillis();
        if (now - typed.countedAtMillis >= _announceInterval.inMilliseconds) {
          typed
            ..unanswered += 1
            ..countedAtMillis = now;
        }
        _maybeDialTyped(host, typed, resolved);
      }
    } finally {
      _probing = false;
    }
  }

  /// A typed address whose beacons go unanswered is dialled at the fixed
  /// link port, for a network that passes TCP and not UDP (peer-network.md
  /// §4.3). Its session files itself under the device its hello names.
  void _maybeDialTyped(String host, _TypedAddress typed, String address) {
    if (_linkedFrom(address)) {
      typed.failures = 0;
      return;
    }
    final target = '$address:$peerLinkPort';
    if (typed.isThisDevice || typed.unanswered < 2 || typed.dialling || _dialPending(target)) return;
    if (realNowMillis() < typed.nextDialMillis) return;
    typed
      ..dialling = true
      ..failures += 1
      ..nextDialMillis = realNowMillis() + exponentialBackoff(typed.failures, cap: _reconnectCap).inMilliseconds;
    unawaited(() async {
      try {
        final link = await network.dial(address, peerLinkPort);
        if (!_running || !identical(_typed[host], typed) || _linkedFrom(address)) {
          await link.close();
          return;
        }
        debugPrint('[peer] dialled typed address $host at $target');
        _attach(null, link, origin: PeerLinkOrigin.dialled, target: target);
      } catch (e) {
        if (typed.failures == 1) debugPrint('[peer] typed address $host did not answer at $target: $e');
      } finally {
        typed.dialling = false;
      }
    }());
  }

  /// Whether a live session already runs over a link to or from [address].
  bool _linkedFrom(String address) =>
      _peers.values.any((runtime) => runtime.isConnected && (runtime.beacon.address == address || runtime.session!.link.remoteAddress == address)) ||
      _unidentifiedSessions.any((session) => session.state != PeerSessionState.closed && session.link.remoteAddress == address);

  bool _isTyped(String? address) => address != null && _typed.values.any((typed) => typed.resolved == address);

  /// [share], for a link from [address], or null when the join code stays
  /// off it. A LAN beacon puts it on the air to everyone on the segment
  /// already, so it crosses before any trust there; a device reaching this
  /// one from anywhere else, which only a fixed, typeable port makes easy,
  /// gets it only from an address the operator typed. A BLE link (no
  /// address) is a device in radio range. shared-operations.md §6.6.
  PeerShare? _shareFor(String? address, PeerShare? share) => _mayKnow(address) ? share : null;

  bool _mayKnow(String? address) => address == null || isLocalPeerAddress(address) || _isTyped(address);

  /// Whether [incoming] replaces [filed], two sessions with peer
  /// [peerDeviceId] ([peerLinkKeepsOver]).
  bool _keepsOver(PeerSession incoming, PeerSession filed, String peerDeviceId) => peerLinkKeepsOver(
    incoming: _origins[incoming] ?? PeerLinkOrigin.accepted,
    filed: _origins[filed] ?? PeerLinkOrigin.accepted,
    weDial: _weDial(peerDeviceId),
  );

  /// Whether a dial of this device's to [target] is still waiting for its
  /// hello. A second one would tie with it, and the two ends could keep
  /// different links.
  bool _dialPending(String target) => _unidentifiedSessions.any((session) => session.state != PeerSessionState.closed && _dialTargets[session] == target);

  /// A peer known only by its link, with a redial still pending and not yet
  /// given up on: a few minutes of backoff, then it goes as any other.
  bool _redialPending(PeerRuntime runtime) => runtime.knownByLink && runtime.failures < 6 && (runtime.dialInFlight || (runtime.retryTimer?.isActive ?? false));
}
