// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The address book (docs/design/peer-network.md §4.5): what this device
// tells each peer about the devices it knows, and the leads it dials from
// what its peers tell it. A part of peer_service.dart, sharing its state.

part of 'peer_service.dart';

/// How often this device's own addresses are read again, in beacon
/// intervals: a VPN that comes up reaches the books within 30 s.
const _ownAddressesEvery = 10;

/// How often every book is rebuilt though nothing it is built from moved,
/// in beacon intervals: a member list that changes reaches what each peer
/// is told within 30 s.
const _bookRefreshEvery = 10;

/// A lead's dials before it waits: three in a row, then a minute, doubling
/// to fifteen (peer-network.md §4.5).
const _leadFreeTries = 3;
const _leadRetryAfter = Duration(minutes: 1);
const _leadRetryCap = Duration(minutes: 15);

/// The most leads kept, and the most dialled at once. A peer's book is
/// taken from anyone past hello, so what it can make this device dial is
/// bounded here rather than by the peer.
const _maxLeads = 64;
const _maxLeadDials = 4;

/// How long a lead that is heard by its beacons, and is the lower id's to
/// dial, is left to that dial before this side dials it too: long enough
/// for a dial that works, short enough for a network that passes one
/// direction only.
const _heardLeadAfter = Duration(seconds: 30);

/// A device known only from another device's address book: [viaName] is
/// the device that listed it.
typedef PeerLead = ({String deviceId, String deviceName, String viaName});

class _PeerBook {
  List<PeerOwnAddress> own = const [];

  /// Each linked device's last `peers`, by its id, without this device's
  /// own entry. Dropped with that device's session.
  final Map<String, List<PeerBookEntry>> listings = {};

  /// A book that arrived on a session not yet filed under its peer, held
  /// until it is: a session this side trusted on its hello is filed only
  /// once it establishes, and the far side sends its book once.
  final Expando<List<PeerBookEntry>> pending = Expando('peer book pending');

  final Map<String, _Lead> leads = {};

  /// Which lead each lead-dialled session was for, until its hello says
  /// who answered.
  final Expando<String> leadOf = Expando('peer lead dialled');

  /// Devices this operator declined or forgot: not dialled as leads again
  /// while peer sync runs, or every device that lists one would bring the
  /// prompt back.
  final Set<String> declined = {};

  /// What each session was last sent, as its entries' signatures. An
  /// Expando, so a closed session is not held.
  final Expando<String> sent = Expando('peer book sent');

  /// What the books were last built from ([_PeerAddressBook._bookWorld]).
  String? world;
  int ticks = 0;
  bool building = false;
  bool again = false;
  int leadDials = 0;

  void clear() {
    listings.clear();
    leads.clear();
    declined.clear();
    world = null;
    ticks = 0;
  }
}

class _Lead {
  _Lead() : createdMillis = realNowMillis();

  /// Each listing device's entry for it, by the listing device's id. The
  /// lead lasts while one of them is linked and its last `peers` lists it.
  final Map<String, PeerBookEntry> via = {};

  /// Its addresses as last listed: when they change, so does what is worth
  /// dialling, and the backoff starts over.
  String addressKey = '';

  /// Dials to it that reached nothing, in a row.
  int failures = 0;

  /// Dials to it that connected, since its addresses last changed. A
  /// session that comes of one may still be refused or closed, so each
  /// pushes the next dial back as a failure would.
  int connects = 0;

  /// `address:port` targets another device answered at.
  final Set<String> misdialled = {};

  /// On the real clock: protocol timers (docs/design/time.md §1).
  final int createdMillis;
  int nextDialMillis = 0;
  bool dialling = false;
}

extension _PeerAddressBook on PeerService {
  /// Every beacon interval: reads this device's addresses now and then,
  /// sends any book that changed, and dials the leads that are due.
  Future<void> _bookTick() async {
    final book = _book;
    try {
      if (book.ticks++ % _ownAddressesEvery == 0) {
        final own = await network.ownAddresses();
        if (!_running) return;
        book.own = own;
      }
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'PeerService:ownAddresses');
    }
    await _refreshRings();
    await _sendBooks();
    _dialLeads();
  }

  /// Sends each linked peer this device's book, as much as it is to be told,
  /// where that differs from what it was last sent. One build at a time: a
  /// call during one runs another after it.
  Future<void> _sendBooks() async {
    final book = _book;
    if (!_running) return;
    if (book.building) {
      book.again = true;
      return;
    }
    book.building = true;
    try {
      do {
        book.again = false;
        await _buildAndSendBooks();
      } while (book.again && _running);
    } catch (e, st) {
      if (_running) ErrorReportingService.report(e, st, context: 'PeerService:addressBook');
    } finally {
      book.building = false;
    }
  }

  Future<void> _buildAndSendBooks() async {
    final book = _book;
    final sessions = [
      for (final runtime in _peers.values)
        if (runtime.session case final session? when session.peer != null && runtime.isConnected) session,
    ];
    if (sessions.isEmpty) return;
    final world = _bookWorld();
    final unsent = sessions.any((session) => book.sent[session] == null);
    if (!unsent && world == book.world && book.ticks % _bookRefreshEvery != 0) return;

    final rows = await SharedOperationsRepository(db).all();
    final admission = PeerAdmission(db);
    final accountTag = localAccountTag?.call();
    // The shared operations this device holds that [hello]'s device counts
    // for: an active member's, or one of the owner's devices. Once per
    // device a build: each is several reads per operation.
    final counted = <String, Set<String>>{};
    Future<Set<String>> countsFor(PeerHello hello) async {
      final key = '${hello.deviceId}|${hello.accountTag}|${hello.deviceTag}';
      if (counted[key] case final known?) return known;
      final uuids = <String>{};
      for (final row in rows) {
        if (!_running) return uuids;
        if ((await admission.access(hello, row.uuid, localAccountTag: accountTag, confirmed: false)).serve) uuids.add(row.uuid);
      }
      return counted[key] = uuids;
    }

    final now = realNowMillis();
    final port = _linkServer?.port;
    // The VPN addresses first, and as many as a receiver reads: a machine
    // with a row of virtual adapters would otherwise push the one address
    // worth passing on past the cut.
    final own = [
      for (final kind in [PeerAddressKind.vpn, PeerAddressKind.lan, PeerAddressKind.other])
        for (final address in book.own)
          if (address.kind == kind && port != null) PeerAddress(address.host, port, kind),
    ].take(PeerBookEntry.maxAddresses).toList();
    final self = (
      entry: PeerBookEntry(
        deviceId: localDeviceId,
        deviceName: localDeviceName,
        deviceTag: db.recordMaker?.call()?.deviceTag,
        accountTag: accountTag,
        operations: [for (final row in rows) row.uuid],
        addresses: own,
      ),
      operations: {for (final row in rows) row.uuid},
    );
    final others = <({PeerBookEntry entry, Set<String> operations})>[];
    for (final runtime in _peers.values.toList()) {
      final beacon = runtime.beacon;
      // A session filed here that another device answered on is that
      // device's: its hello and address say nothing of this one.
      final session = runtime.isConnected && runtime.session!.peer?.deviceId == beacon.deviceId ? runtime.session : null;
      // Only addresses reached: the far end of a live link, or a beacon's
      // sender. Never one this device was only told about, which would
      // travel round the group forever once stale.
      final address = session?.link.remoteAddress ?? beacon.address;
      final hello = session?.peer;
      final linkPort = hello?.linkPort ?? beacon.port;
      if (address == null || linkPort <= 0) continue;
      final operations = await countsFor(
        hello ?? PeerHello(protocolVersion: peerProtocolVersion, deviceId: beacon.deviceId, deviceName: beacon.deviceName, deviceTag: beacon.deviceTag),
      );
      others.add((
        entry: PeerBookEntry(
          deviceId: beacon.deviceId,
          deviceName: hello?.deviceName ?? beacon.deviceName,
          deviceTag: hello?.deviceTag ?? beacon.deviceTag,
          accountTag: hello?.accountTag,
          operations: operations.toList(),
          addresses: [PeerAddress(address, linkPort, _reachedKind(beacon.deviceId, address))],
          ageSeconds: session != null ? 0 : (now - runtime.lastSeenMillis) ~/ 1000,
        ),
        operations: operations,
      ));
    }
    // The freshest first, so the cut a receiver makes drops the stalest.
    others.sort((a, b) => a.entry.ageSeconds.compareTo(b.entry.ageSeconds));

    for (final session in sessions) {
      final recipient = session.peer;
      if (!_running || recipient == null || session.state == PeerSessionState.closed) continue;
      final theirs = await countsFor(recipient);
      // A BLE link carries this device's own entry only: its frames queue
      // behind a small window, and what a device in radio range needs from
      // the book is where to reach this one over the LAN.
      final ble = _origins[session] == PeerLinkOrigin.ble;
      final mayKnow = _mayKnow(session.link.remoteAddress);
      // A device in this one's group is told everything (§4.5, §5.2): an
      // established session is one.
      final group = session.established;
      final entries = [
        for (final item in [self, if (!ble) ...others])
          if (item.entry.deviceId != recipient.deviceId)
            ?(group ? item.entry : _bookEntryFor(item.entry, item.operations.intersection(theirs), mayKnow: mayKnow)),
      ].take(PeerBookEntry.maxEntries).toList();
      final signature = entries.map((entry) => entry.signature).join('\n');
      if (book.sent[session] == signature) continue;
      book.sent[session] = signature;
      session.sendPeers(entries);
    }
    // Only now: a build that threw must not leave the next ticks thinking
    // nothing has moved.
    book.world = world;
  }

  /// [entry] as a peer is told it (peer-network.md §4.5): whole, with only
  /// [shared] for its operations, to a peer that counts for one of the
  /// operations it is a device of. Otherwise its `lan` addresses only, with
  /// no account tag, and only to a peer that may know what a beacon puts on
  /// the air ([mayKnow], [_mayKnow]): one on this network, over BLE, or at
  /// an address the operator typed. A stranger reaching this device from
  /// anywhere else is told nothing of the devices here. `vpn` and `other`
  /// addresses work from anywhere, so they go only where the device would
  /// be dialled anyway.
  PeerBookEntry? _bookEntryFor(PeerBookEntry entry, Set<String> shared, {required bool mayKnow}) {
    if (shared.isNotEmpty) {
      return PeerBookEntry(
        deviceId: entry.deviceId,
        deviceName: entry.deviceName,
        deviceTag: entry.deviceTag,
        accountTag: entry.accountTag,
        operations: shared.toList(),
        addresses: entry.addresses,
        ageSeconds: entry.ageSeconds,
      );
    }
    if (!mayKnow) return null;
    final lan = [
      for (final address in entry.addresses)
        if (address.kind == PeerAddressKind.lan) address,
    ];
    if (lan.isEmpty) return null;
    return PeerBookEntry(deviceId: entry.deviceId, deviceName: entry.deviceName, deviceTag: entry.deviceTag, addresses: lan, ageSeconds: entry.ageSeconds);
  }

  /// The kind of [host], where device [deviceId] was reached: the kind its
  /// own book gives that address, which its interface decided. An address
  /// its own book leaves out is one it keeps from this device, a VPN's
  /// most likely, and stays `other`. With no book from it, `lan` for a
  /// private address and `other` for the rest.
  PeerAddressKind _reachedKind(String deviceId, String host) {
    final own = _book.listings[deviceId]?.where((entry) => entry.deviceId == deviceId).firstOrNull;
    if (own != null) {
      return own.addresses.where((address) => address.host == host).firstOrNull?.kind ?? PeerAddressKind.other;
    }
    return isLocalPeerAddress(host) ? PeerAddressKind.lan : PeerAddressKind.other;
  }

  /// Everything a book is built from but the member lists, which
  /// [_bookRefreshEvery] covers: when it is unchanged, so is every book.
  String _bookWorld() => [
    _linkServer?.port,
    for (final own in _book.own) '${own.host}/${own.kind.name}',
    for (final runtime in _peers.values)
      '${runtime.beacon.deviceId}@${runtime.beacon.address}:${runtime.beacon.port}'
          '/${runtime.isConnected ? '${runtime.session!.peer?.deviceId}@${runtime.session!.link.remoteAddress}' : '-'}',
    for (final MapEntry(key: id, value: entries) in _book.listings.entries)
      for (final entry in entries)
        if (entry.deviceId == id) entry.signature,
  ].join('|');

  /// A peer's book. Kept once its session is filed under the peer, and
  /// held until then ([_PeerBook.pending]).
  void _onPeers(PeerSession session, List<PeerBookEntry> entries) {
    final peer = session.peer;
    if (peer == null) return;
    final listing = [
      for (final entry in entries)
        if (entry.deviceId != localDeviceId) entry,
    ];
    if (!identical(_peers[peer.deviceId]?.session, session)) {
      _book.pending[session] = listing;
      return;
    }
    _book.listings[peer.deviceId] = listing;
    _rebuildLeads();
    _changed();
    _dialLeads();
  }

  /// [session] is now filed under its peer: it is sent this device's book,
  /// and a book it sent before is taken.
  void _bookSessionFiled(PeerSession session) {
    if (session.peer case final peer?) {
      _peers[peer.deviceId]
        ?..dialFailures = 0
        ..refused = false
        ..indirect = false;
      // A hello under another account: no longer in a group by its account.
      if (!session.sameAccount && !_hostAccounts.contains(peer.accountTag)) _accountDevices.remove(peer.deviceId);
    }
    unawaited(_sendBooks());
    final listing = _book.pending[session];
    final peer = session.peer;
    if (listing == null || peer == null) return;
    _book.pending[session] = null;
    _book.listings[peer.deviceId] = listing;
    _rebuildLeads();
    _dialLeads();
  }

  /// A lead-dialled session's hello is in. When another device answered,
  /// that address is not the lead's, and its other addresses are tried.
  void _leadAnswered(PeerSession session, PeerHello peer) {
    final id = _book.leadOf[session];
    if (id == null) return;
    _book.leadOf[session] = null;
    final lead = _book.leads[id];
    final target = _dialTargets[session];
    if (id == peer.deviceId || lead == null || target == null) return;
    lead
      ..misdialled.add(target)
      ..connects = 0
      ..nextDialMillis = 0;
  }

  /// [deviceId]'s session ended: what it listed goes with it.
  void _dropListing(String deviceId) {
    if (_book.listings.remove(deviceId) == null) return;
    _rebuildLeads();
  }

  void _rebuildLeads() {
    final next = <String, Map<String, PeerBookEntry>>{};
    for (final MapEntry(key: lister, value: entries) in _book.listings.entries) {
      for (final entry in entries) {
        if (next.length >= _maxLeads && !next.containsKey(entry.deviceId)) continue;
        (next[entry.deviceId] ??= {})[lister] = entry;
      }
    }
    _book.leads.removeWhere((id, _) => !next.containsKey(id));
    for (final MapEntry(key: id, value: via) in next.entries) {
      final lead = _book.leads.putIfAbsent(id, _Lead.new);
      lead.via
        ..clear()
        ..addAll(via);
      final key = ([for (final entry in via.values) ...entry.addresses.map((address) => '$address')]..sort()).join(',');
      if (key == lead.addressKey) continue;
      // New addresses: what failed before says nothing of these.
      lead
        ..addressKey = key
        ..failures = 0
        ..connects = 0
        ..nextDialMillis = 0
        ..misdialled.clear();
    }
  }

  /// Whether a lead dial to [deviceId] is under way, or one connected and
  /// waits for its hello: a second link to it from this side would tie
  /// with the first (peer-network.md §4.6).
  bool _leadDialPending(String deviceId) =>
      _book.leads[deviceId]?.dialling == true ||
      _unidentifiedSessions.any((session) => session.state != PeerSessionState.closed && _book.leadOf[session] == deviceId);

  /// Dials each lead that is due, whichever id is lower: a lead is often
  /// reachable one way only, across a VPN. Admission happens on the link,
  /// as for any other peer.
  ///
  /// Left alone: a lead the ring does not want ([_ringLets]), one linked
  /// over the LAN, one declined here, and one heard by its beacons that the
  /// lower id dials as any peer, until that has had [_heardLeadAfter] to
  /// work. One linked over BLE only is
  /// dialled, since a LAN link replaces that (§4.6).
  void _dialLeads() {
    if (!_running) return;
    final now = realNowMillis();
    final ownHosts = {for (final own in _book.own) own.host};
    final ownLan = [
      for (final own in _book.own)
        if (own.kind == PeerAddressKind.lan) own.host,
    ];
    final plan = _ringPlan();
    for (final MapEntry(key: id, value: lead) in _book.leads.entries) {
      if (_book.leadDials >= _maxLeadDials) return;
      if (lead.dialling || now < lead.nextDialMillis || _book.declined.contains(id) || _leadDialPending(id)) continue;
      if (!_ringLets(id, plan)) continue;
      if (_peers[id] case final runtime?) {
        if (runtime.isConnected && _origins[runtime.session!] != PeerLinkOrigin.ble) continue;
        if (!runtime.isConnected) {
          if (runtime.dialInFlight || (runtime.retryTimer?.isActive ?? false)) continue;
          final heard = runtime.beacon.address != null && !runtime.knownByLink;
          if (heard && (_weDial(id) || now - lead.createdMillis < _heardLeadAfter.inMilliseconds)) continue;
        }
      }
      final addresses = [
        for (final address in peerDialOrder({for (final entry in lead.via.values) ...entry.addresses}, ownLan))
          if (!ownHosts.contains(address.host) &&
              !lead.misdialled.contains('${address.host}:${address.port}') &&
              !_dialPending('${address.host}:${address.port}'))
            address,
      ];
      if (addresses.isNotEmpty) unawaited(_dialLead(id, lead, addresses));
    }
  }

  /// Tries [addresses] in order until one answers. All failing counts one
  /// failed dial.
  Future<void> _dialLead(String deviceId, _Lead lead, List<PeerAddress> addresses) async {
    lead.dialling = true;
    _book.leadDials++;
    try {
      for (final address in addresses) {
        if (!_running || !identical(_book.leads[deviceId], lead)) return;
        final target = '${address.host}:${address.port}';
        final PeerLink link;
        try {
          link = await network.dial(address.host, address.port);
        } catch (_) {
          continue;
        }
        // Linked while this dialled, by a dial of this side's or the
        // peer's own: a second link from this side would tie with it.
        final linked = _peers[deviceId]?.isConnected == true && _origins[_peers[deviceId]!.session!] != PeerLinkOrigin.ble;
        final waiting = _unidentifiedSessions.any((session) => session.state != PeerSessionState.closed && _book.leadOf[session] == deviceId);
        if (!_running || !identical(_book.leads[deviceId], lead) || linked || waiting || _dialPending(target)) {
          await link.close();
          return;
        }
        debugPrint('[peer] dialled lead $deviceId at $address');
        final session = _attach(null, link, origin: PeerLinkOrigin.dialled, target: target);
        if (session != null) _book.leadOf[session] = deviceId;
        // Pushed back as a failure would be: the session that comes of it
        // may be refused or closed, and a device that is then redialled
        // every minute asks its operator again every minute.
        lead
          ..connects += 1
          ..nextDialMillis = realNowMillis() + _leadWait(_leadFreeTries + lead.connects - 1).inMilliseconds;
        return;
      }
      lead.failures++;
      if (lead.failures == _leadFreeTries) debugPrint('[peer] lead $deviceId did not answer at ${addresses.join(', ')}');
      lead.nextDialMillis = lead.failures < _leadFreeTries ? 0 : realNowMillis() + _leadWait(lead.failures).inMilliseconds;
    } finally {
      lead.dialling = false;
      _book.leadDials--;
    }
  }

  List<PeerLead> _leadsForPanel() => [
    for (final MapEntry(key: id, value: lead) in _book.leads.entries)
      if (!_peers.containsKey(id) && lead.via.isNotEmpty)
        (deviceId: id, deviceName: lead.via.values.first.deviceName, viaName: _bookNameOf(lead.via.keys.first)),
  ];

  String _bookNameOf(String deviceId) {
    final runtime = _peers[deviceId];
    return runtime?.session?.peer?.deviceName ?? runtime?.beacon.deviceName ?? deviceId;
  }
}

/// How long a lead waits after its [failures]th failed dial in a row, from
/// the [_leadFreeTries]th on.
Duration _leadWait(int failures) {
  final doubled = _leadRetryAfter * (1 << (failures - _leadFreeTries).clamp(0, 10));
  return doubled > _leadRetryCap ? _leadRetryCap : doubled;
}
