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

/// A shared operation this device is out of, holding contacts LoFi never
/// had, which it hands to one of the operation's devices (§5).
class _HandOff {
  _HandOff(this.uuid);

  final String uuid;
  String? ownerTag;

  /// The device tags that may take them: the operation's active members.
  /// Empty once the sharing ended, when only the owner's devices still do.
  Set<String> active = const {};

  /// The contacts LoFi has never held, and those of them a device that
  /// counts has taken.
  Set<String> lacking = const {};
  final Set<String> taken = {};

  bool get done => taken.containsAll(lacking);

  /// Whether what [peer] took is on its way to LoFi: it is still in.
  bool counts(PeerHello? peer) => active.contains(peer?.deviceTag) || (ownerTag != null && peer?.accountTag == ownerTag);

  /// Devices passed over for the next until every one has been, and when
  /// each was first linked for this or last took a contact, on the real
  /// clock (docs/design/time.md §1). Kept across links: a device that takes
  /// nothing and keeps dropping its link would otherwise start afresh on
  /// each and never be passed over.
  final Set<String> passed = {};
  final Map<String, int> since = {};
}

class _PeerRings {
  List<_Roster> rosters = const [];

  /// By operation uuid.
  final Map<String, _HandOff> handOffs = {};

  /// The account each device's last hello named: no beacon says it, and a
  /// hand-off knows an owner's device by nothing else once the link drops.
  final Map<String, String?> accounts = {};

  /// Since when each link this device dialled has gone unwanted, on the
  /// real clock (docs/design/time.md §1), by the peer's id.
  final Map<String, int> unwantedSince = {};
}

/// What this device knows of another: from its link while one is up, from
/// its beacon, and from what the address book says of it.
typedef _KnownDevice = ({String? tag, String? account, Set<String> carries, String? open});

/// [placed]: the devices some ring or link rule here speaks for. Any other
/// device is dialled as one never met, since a first link is what an approval,
/// admission and a recovery offer all start from. [own]: those of them this
/// device wants a link to. [wanted]: those, and the ones that want a link to
/// it (`hold`): the devices it dials, and closes no link to.
typedef _RingPlan = ({Set<String> placed, Set<String> own, Set<String> wanted});

extension _PeerRingLinks on PeerService {
  /// What this device carries: every shared operation it holds, open or
  /// not, those it still hands contacts over from, and the [open] one
  /// (peer-network.md §5).
  Future<Set<String>> _carriedWith(String? open) async {
    final repository = SharedOperationsRepository(db);
    return {...await repository.carried(), ...(await repository.handingOff()).keys, ?open};
  }

  /// [peer] said hello: its wait to be passed over starts here, not at the
  /// next beacon tick, which a link that drops at once is never up for.
  void _handOffHeard(PeerHello peer) {
    _rings.accounts[peer.deviceId] = peer.accountTag;
    for (final handOff in _rings.handOffs.values) {
      if (handOff.counts(peer)) handOff.since.putIfAbsent(peer.deviceId, realNowMillis);
    }
  }

  void _onTaken(PeerSession session, String operationUuid, Set<String> contacts) {
    final handOff = _rings.handOffs[operationUuid];
    if (handOff == null || !handOff.counts(session.peer) || handOff.taken.containsAll(contacts)) return;
    handOff.taken.addAll(contacts);
    handOff.since[session.peer!.deviceId] = realNowMillis();
    if (handOff.done) debugPrint('[peer] handed over what LoFi lacks of $operationUuid');
  }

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
      final handingOff = await repository.handingOff();
      _rings.handOffs.removeWhere((uuid, _) => !handingOff.containsKey(uuid));
      for (final MapEntry(key: uuid, value: lacking) in handingOff.entries) {
        final row = await repository.get(uuid);
        if (row == null) continue;
        final active = {
          if (row.state == 'shared')
            for (final member in await repository.members(uuid))
              if (member case {'status': 'active', 'deviceTag': final String tag} when member['removed'] != true) tag,
        };
        _rings.handOffs.putIfAbsent(uuid, () => _HandOff(uuid))
          ..ownerTag = await repository.ownerTagOf(uuid)
          ..active = active
          ..lacking = lacking;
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
    final now = realNowMillis();
    _passHandOffs(now);
    final plan = _ringPlan();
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

  /// Moves each hand-off on from a device that took nothing for
  /// [PeerService.dialFallback] since it was first linked: its operator may
  /// have left the operation too, or it may fail to store what it is sent,
  /// and this device can know neither. Once every device has been passed
  /// over it starts again.
  void _passHandOffs(int now) {
    for (final handOff in _rings.handOffs.values) {
      if (handOff.done) continue;
      final target = _handOffTarget(handOff);
      if (target == null) {
        handOff.passed.clear();
        handOff.since.clear();
        continue;
      }
      if (_peers[target]?.isConnected ?? false) handOff.since.putIfAbsent(target, () => now);
      final since = handOff.since[target];
      if (since != null && now - since >= dialFallback.inMilliseconds) handOff.passed.add(target);
    }
  }

  /// The device [handOff] goes to next: the first of the operation's devices
  /// in ring order after this one that can be reached and was not passed
  /// over, or null. Whether a device carries the operation is not asked:
  /// it names it to no device it does not serve.
  String? _handOffTarget(_HandOff handOff) {
    final ownKey = db.recordMaker?.call()?.deviceTag ?? localDeviceId;
    final seats = <(String, String)>[];
    for (final id in {..._peers.keys, ..._book.leads.keys}) {
      if (id == localDeviceId || handOff.passed.contains(id) || !_ringReachable(id)) continue;
      final device = _knownOf(id);
      final tag = device.tag;
      if (tag == null) continue;
      final account = device.account;
      if (handOff.active.contains(tag) || (handOff.ownerTag != null && account == handOff.ownerTag)) seats.add((tag, id));
    }
    seats.sort((a, b) => a.$1 == b.$1 ? a.$2.compareTo(b.$2) : a.$1.compareTo(b.$1));
    return (seats.where((seat) => seat.$1.compareTo(ownKey) > 0).firstOrNull ?? seats.firstOrNull)?.$2;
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

    // Wanted and not placed: no ring includes this device, and the links it
    // has already are left alone.
    for (final handOff in _rings.handOffs.values) {
      if (!handOff.done) wanted.addAll({?_handOffTarget(handOff)});
    }

    // An unshared operation does not cross accounts: its ring is this
    // account's devices that have it open, or, with no account, the group's.
    // The others take it too but pass it to nobody, so each links to its own
    // neighbours in that ring, as if it were in it, and has them keep the
    // link (`_tellHold`).
    final accountless = _myGroups.where(isAccountlessGroup).toSet();
    bool mate(String id, _KnownDevice device) => ownAccount != null
        ? device.account == ownAccount
        : device.account == null && PeerGroupStore.groupsOf(_information.guests, id, null).any(accountless.contains);
    final opens = <String, Set<String>>{};
    for (final MapEntry(key: id, value: device) in known.entries) {
      if (device.open case final uuid? when mate(id, device)) (opens[uuid] ??= {}).add(id);
    }
    for (final MapEntry(key: uuid, value: holders) in opens.entries) {
      if (_rings.rosters.any((roster) => roster.uuid == uuid)) continue;
      ring([
        for (final id in {localDeviceId, ...holders}) (key: id, deviceId: id),
      ]);
    }
    // Each group has a ring too, whatever its devices have open: the
    // information sent round it (§5.1) reaches every one. By device id,
    // since a device with no account has no tag.
    for (final group in _myGroups) {
      ring([
        (key: localDeviceId, deviceId: localDeviceId),
        for (final MapEntry(key: id, value: device) in known.entries)
          if (PeerGroupStore.groupsOf(_information.guests, id, device.account).contains(group)) (key: id, deviceId: id),
      ]);
    }
    // And the direct links in use.
    wanted.addAll(_information.direct.where(known.containsKey));
    return (placed: placed, own: wanted, wanted: {...wanted, ..._information.heldBy.where(known.containsKey)});
  }

  _KnownDevice _knownOf(String deviceId) {
    final runtime = _peers[deviceId];
    final session = runtime != null && runtime.isConnected && runtime.session!.peer?.deviceId == deviceId ? runtime.session : null;
    final entries = _book.leads[deviceId]?.via.values ?? const <PeerBookEntry>[];
    return (
      tag: session?.peer?.deviceTag ?? runtime?.beacon.deviceTag ?? entries.map((entry) => entry.deviceTag).nonNulls.firstOrNull,
      // What its last hello said, when nothing newer does: taken for a device
      // of no known account, it would be redialled as one never met after
      // every close by the ring.
      account: session != null ? session.peer?.accountTag : entries.map((entry) => entry.accountTag).nonNulls.firstOrNull ?? _rings.accounts[deviceId],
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
