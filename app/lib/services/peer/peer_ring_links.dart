// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which devices this one dials (docs/design/peer-network.md §5): its
// neighbours in the ring of each operation it carries, and the few links
// kept besides. A part of peer_service.dart, sharing its state.

part of 'peer_service.dart';

/// Dials to a beacon-heard peer that reached nothing, in a row, before the
/// ring skips it for the next device. It is still dialled, at its backoff.
const _ringDialTries = 3;

/// What this device holds of one carried shared operation's members.
class _Roster {
  const _Roster(this.uuid, {required this.ownerTag, required this.active, required this.managers, required this.keeper});

  final String uuid;
  final String? ownerTag;

  /// The device tags of its `active` member rows.
  final Set<String> active;

  /// Those of them at the `manage` level.
  final Set<String> managers;

  /// This device is one of the owner's or a manager's: it keeps a direct
  /// link to every other such device, besides the ring.
  final bool keeper;
}

class _PeerRings {
  List<_Roster> rosters = const [];

  /// Since when each link this device dialled has gone unwanted, on the
  /// real clock (docs/design/time.md §1), by the peer's id.
  final Map<String, int> unwantedSince = {};
}

/// What this device knows of another: from its link while one is up, from
/// its beacon, and from what the address book says of it.
typedef _KnownDevice = ({String? tag, String? account, Set<String> carries, String? open});

/// [placed]: the devices some ring or link rule here speaks for. Any other
/// device is dialled as one never met, since a first link is what an approval,
/// admission and a recovery offer all start from. [wanted]: those of them
/// this device dials.
typedef _RingPlan = ({Set<String> placed, Set<String> wanted});

extension _PeerRingLinks on PeerService {
  /// Reads the member rows of every carried shared operation, then dials
  /// any ring neighbour that is not linked and not already being dialled.
  Future<void> _refreshRings() async {
    try {
      final repository = SharedOperationsRepository(db);
      final ownTag = db.recordMaker?.call()?.deviceTag;
      final rosters = <_Roster>[];
      for (final row in await repository.all()) {
        // Seated only where every other device seats it too: a device whose
        // own row is still pending would build a ring no one else shares,
        // and close its link to the device whose join code it used.
        if (row.state != 'shared' || !(row.role == 'owner' || (row.status == 'active' && !row.removed))) continue;
        final active = <String>{};
        final managers = <String>{};
        for (final member in await repository.members(row.uuid)) {
          final tag = member['deviceTag'];
          if (tag is! String || tag.isEmpty || member['status'] != 'active' || member['removed'] == true) continue;
          active.add(tag);
          if (member['level'] == 'manage') managers.add(tag);
        }
        final keeper = row.role == 'owner' || (ownTag != null && managers.contains(ownTag));
        rosters.add(_Roster(row.uuid, ownerTag: await repository.ownerTagOf(row.uuid), active: active, managers: managers, keeper: keeper));
      }
      if (_disposed) return;
      _rings.rosters = rosters;
    } catch (e, st) {
      if (_running) ErrorReportingService.report(e, st, context: 'PeerService:rings');
      return;
    }
    _dialRing();
  }

  /// Dials each wanted peer heard by its beacons that nothing is dialling
  /// or waiting to redial: a neighbour can become wanted with no beacon
  /// news of its own, when another drops out of reach or joins the ring.
  ///
  /// Closes each link this device dialled that the ring has not wanted for
  /// [PeerService.dialFallback]. A room comes up a device at a time, and
  /// while its ring is five devices or fewer every device links to every
  /// other: kept, those links would leave it a full mesh. The wait lets a
  /// ring that moves for a moment, as a device restarts, settle first. A
  /// LAN link the far side dialled is left to it, so the two ends never
  /// close one each; a BLE link does not say which end opened it, and
  /// either may close it. A link carrying a pairing question is left until
  /// it is answered.
  void _dialRing() {
    if (!_running) return;
    final plan = _ringPlan();
    final now = realNowMillis();
    final unwanted = <String>{};
    for (final runtime in _peers.values.toList()) {
      final id = runtime.beacon.deviceId;
      final session = runtime.session;
      if (runtime.isConnected) {
        final asked = runtime.linkRequested || runtime.joinWanted || runtime.addressTyped;
        if (asked || _origins[session!] == PeerLinkOrigin.accepted || session.peer?.deviceId != id || _pairingAsked(session)) continue;
        if (!plan.placed.contains(id) || plan.wanted.contains(id)) continue;
        unwanted.add(id);
        final since = _rings.unwantedSince.putIfAbsent(id, () => now);
        if (now - since < dialFallback.inMilliseconds) continue;
        debugPrint('[peer] closing the link to $id: the ring no longer wants it');
        unawaited(session.closeForRing());
        continue;
      }
      if (!plan.wanted.contains(id) || runtime.dialInFlight || runtime.refused) continue;
      if (runtime.retryTimer?.isActive ?? false) continue;
      unawaited(_maybeDial(runtime));
    }
    _rings.unwantedSince.removeWhere((id, _) => !unwanted.contains(id));
  }

  /// A group question is open on [session], from either end, or its answer
  /// is still crossing: closed under it, the operator's answer would find no
  /// link to carry it. [PeerSession.pairable] is no test here: every link
  /// admitted by a member list stays pairable.
  bool _pairingAsked(PeerSession session) => session.asksToPair || session.awaitingAnswer || (session.localTrusts && !session.established);

  /// Who dials a pair the ring wants linked ([_ringLets]): the
  /// lexicographically lower device id, so the two ends do not each open a
  /// link the other also opened.
  ///
  /// The lower id dials only a device it hears, though, and announcements
  /// can travel one way only. So the higher id dials too: at once for a
  /// device the operator tapped Add or Join on ([PeerService.requestLink]), asked
  /// to join, or heard from at an address the operator typed, and after
  /// [PeerService.dialFallback] for one it trusts or the ring wants that has
  /// not dialled it. Two links that result anyway are settled as any
  /// duplicate is ([_keepsOver]).
  bool _weDial(String peerDeviceId) => localDeviceId.compareTo(peerDeviceId) < 0;

  /// [session], filed under [runtime], closed: whether the ring closed it,
  /// in which case nothing failed. The device is still here, linked
  /// indirectly, and keeps what its last `peers` listed, or the devices
  /// that made the link unwanted would leave with it, the ring would want
  /// it again, and every close would bring a redial. Only a close from the
  /// far side is redialled, where this side's ring may still want it.
  bool _ringClosedLink(PeerRuntime runtime, PeerSession session) {
    if (!session.ringClosed) return false;
    runtime.indirect = true;
    if (session.peerClosedForRing) unawaited(_maybeDial(runtime));
    return true;
  }

  /// Devices a BLE link is not opened to: those the ring does not want. A
  /// LAN link it closed would otherwise come back over the radio, where it
  /// is never closed, and the room would mesh again over BLE.
  Iterable<String> _ringHeldBack() {
    final plan = _ringPlan();
    return plan.placed.difference(plan.wanted);
  }

  /// Whether [deviceId] may be dialled: it is wanted, or no rule here
  /// speaks for it.
  bool _ringLets(String deviceId, [_RingPlan? plan]) {
    plan ??= _ringPlan();
    return !plan.placed.contains(deviceId) || plan.wanted.contains(deviceId);
  }

  _RingPlan _ringPlan() {
    final known = <String, _KnownDevice>{
      for (final id in {..._peers.keys, ..._book.leads.keys})
        if (id != localDeviceId) id: _knownOf(id),
    };
    final ownTag = db.recordMaker?.call()?.deviceTag;
    final ownAccount = localAccountTag?.call();
    final placed = <String>{};
    final wanted = <String>{};

    void ring(Iterable<PeerRingSeat> seats) {
      final list = seats.toList();
      placed.addAll(list.map((seat) => seat.deviceId).nonNulls);
      wanted.addAll(peerRingLinks(list, localDeviceId, reachable: _ringReachable));
    }

    final ownKey = ownTag ?? localDeviceId;
    for (final roster in _rings.rosters) {
      bool ownersDevice(_KnownDevice device) => roster.ownerTag != null && device.account == roster.ownerTag && device.carries.contains(roster.uuid);
      final seats = <PeerRingSeat>[(key: ownKey, deviceId: localDeviceId)];
      final seated = <String>{};
      for (final MapEntry(key: id, value: device) in known.entries) {
        final tag = device.tag;
        if (tag == null || !(roster.active.contains(tag) || ownersDevice(device))) continue;
        seats.add((key: tag, deviceId: id));
        seated.add(tag);
      }
      // A member no device here has heard of yet holds its place empty:
      // the ring around it is the same on every device that knows of it.
      for (final tag in roster.active.difference(seated)) {
        seats.add((key: tag, deviceId: null));
      }
      ring(seats);
      if (roster.keeper) {
        for (final MapEntry(key: id, value: device) in known.entries) {
          if (roster.managers.contains(device.tag) || ownersDevice(device)) {
            placed.add(id);
            wanted.add(id);
          }
        }
      }
    }

    // An unshared operation does not cross accounts: its ring is this
    // account's devices that have it open.
    final open = _openOperationUuid;
    if (open != null && ownAccount != null && !_rings.rosters.any((roster) => roster.uuid == open)) {
      ring([
        (key: ownKey, deviceId: localDeviceId),
        for (final MapEntry(key: id, value: device) in known.entries)
          if (device.open == open && device.account == ownAccount && device.tag != null) (key: device.tag!, deviceId: id),
      ]);
    }
    // Every device in a group with this one, by the guest lists or by an
    // account (its own, or one it is a guest of), stays linked to it: serial-number claims, drafts and remote radios
    // travel only over a direct link until they are relayed (§5.1), and a
    // contest position cut off from another would hand out the serial that
    // one holds. One on such an account that no link has confirmed yet is
    // known so from a book entry: wanted, it is dialled, and its hello
    // confirms it.
    wanted.addAll(groupDeviceIds);
    final accounts = {?ownAccount, ..._hostAccounts};
    for (final MapEntry(key: id, value: device) in known.entries) {
      if (accounts.contains(device.account)) wanted.add(id);
    }
    return (placed: placed, wanted: wanted);
  }

  _KnownDevice _knownOf(String deviceId) {
    final runtime = _peers[deviceId];
    final session = runtime != null && runtime.isConnected && runtime.session!.peer?.deviceId == deviceId ? runtime.session : null;
    final entries = _book.leads[deviceId]?.via.values ?? const <PeerBookEntry>[];
    return (
      tag: session?.peer?.deviceTag ?? runtime?.beacon.deviceTag ?? entries.map((entry) => entry.deviceTag).nonNulls.firstOrNull,
      account: session?.peer?.accountTag ?? entries.map((entry) => entry.accountTag).nonNulls.firstOrNull,
      carries: session?.peerCarries ?? {for (final entry in entries) ...entry.operations},
      open: session != null ? session.peerOpen : runtime?.beacon.operationUuid,
    );
  }

  /// Linked, or worth a dial now: heard by its beacons, not refusing this
  /// device, and its dials not failing, or, heard by none, a lead not yet
  /// waiting out its backoff. A device skipped is skipped until a link to
  /// it comes up, whichever dial brings it. Dials only: a link that drops
  /// says nothing of whether the next dial will connect.
  bool _ringReachable(String deviceId) {
    final runtime = _peers[deviceId];
    if (runtime != null) {
      if (runtime.isConnected) return true;
      if (runtime.refused) return false;
      if (runtime.beacon.address != null && runtime.beacon.port > 0) return runtime.dialFailures < _ringDialTries;
    }
    final lead = _book.leads[deviceId];
    return lead != null && !_book.declined.contains(deviceId) && lead.failures < _leadFreeTries;
  }
}
