// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The information a group's devices send round (docs/design/peer-network.md
// §5.1): which links it crosses, which devices are here though no link leads
// to them, and the direct links kept for control. A part of
// peer_service.dart, sharing its state; the rules are halo_core's
// `PeerRelay`.

part of 'peer_service.dart';

/// How often this device says it is here, in beacon intervals.
const _hereEvery = 3;

class _PeerInformationState {
  _PeerInformationState(String localDeviceId) : relay = PeerRelay(localDeviceId: localDeviceId, run: realNowMillis());

  final PeerRelay relay;
  int ticks = 0;

  /// The guest lists, as `refreshLinkedDevices` last read them.
  List<PeerGuestRow> guests = const [];

  /// The groups this device's own word was last sent under.
  Set<String> saidGroups = const {};

  /// The name each device last gave.
  final Map<String, String> names = {};

  /// The latest of each kind the guest lists had this device refuse, by its
  /// origin, for when they change ([_retryRefused]).
  final Map<(String, String), ({PeerSession session, PeerInformation info})> refused = {};

  /// When the last tick was, to tell a device that slept from one that
  /// heard nothing.
  int? tickedMillis;

  /// Whether each session was told this device wants it.
  final Expando<bool> toldHold = Expando('peer hold told');

  /// The devices that said they want their link to this one. By device and
  /// not by session: one that drops is wanted still.
  final Set<String> heldBy = {};

  /// The devices [PeerService.directDevices] named when last asked.
  Set<String> direct = const {};
}

extension PeerInformationRelay on PeerService {
  /// Sends [message] round this device's groups, and holds it for links that
  /// come up later: the latest of its kind stands. Held while peer sync is
  /// off too, for when it is back on.
  void publish(PeerMessage message) {
    final info = _information.relay.publish(message, groups: _myGroups, name: localDeviceName);
    if (_running) _spread(info);
  }

  /// Stops handing on what this device last published of [type].
  void retract(String type) => _information.relay.retract(type);

  /// Whether [deviceId], in a group with this one, is here: linked, or heard
  /// through a device that is.
  bool isPresent(String deviceId) => hasSession(deviceId) || _information.relay.isRelayed(deviceId);

  /// The devices heard through others ([isPresent]).
  Iterable<String> get relayedDevices => _information.relay.relayed;

  /// What [deviceId] calls itself, or null when nothing here has heard.
  String? nameOf(String deviceId) => [
    _peers[deviceId]?.beacon.deviceName,
    _information.names[deviceId],
    accountDeviceName(deviceId),
    _information.guests.where((row) => row.deviceId == deviceId).firstOrNull?.name,
    _book.leads[deviceId]?.via.values.firstOrNull?.deviceName,
  ].where((name) => name != null && name.isNotEmpty).firstOrNull;

  /// What [directDevices] names moved: links to the newly named are dialled
  /// at once, whichever id is lower, and each peer is told whether this
  /// device wants its link ([_tellHold]).
  void directDevicesChanged() {
    if (!_running) return;
    final wanted = directDevices?.call() ?? const {};
    final added = wanted.difference(_information.direct);
    _information.direct = wanted;
    final plan = _ringPlan();
    for (final runtime in _peers.values.toList()) {
      if (runtime.session case final session? when session.established) _tellHold(session, plan);
    }
    for (final id in added) {
      final runtime = _peers[id];
      if (runtime == null || runtime.isConnected) continue;
      runtime.retryTimer?.cancel();
      runtime.failures = 0;
      unawaited(_maybeDial(runtime));
    }
    if (added.isNotEmpty) _dialLeads();
  }

  Set<String> get _myGroups => PeerGroupStore.groupsOf(_information.guests, localDeviceId, localAccountTag?.call());

  Set<String> _groupsOfPeer(PeerHello peer) => PeerGroupStore.groupsOf(_information.guests, peer.deviceId, peer.accountTag);

  /// Those of [groups] this device shares with [origin], which claims them.
  /// A guest its own list says was removed is no longer in that one, unless
  /// it is on the account now.
  Set<String> _sharedGroups(String origin, Set<String> groups) {
    final account = _accountDevices[origin]?.account ?? _rings.accounts[origin];
    bool out(String group) =>
        group != account && _information.guests.any((row) => row.groupId == group && row.deviceId == origin && row.status != PeerGuestStatus.active);
    return {
      for (final group in groups.intersection(_myGroups))
        if (!out(group)) group,
    };
  }

  /// Sends [info] on every link it may cross but [from]'s, the device it
  /// came from, and the origin's own.
  void _spread(PeerInformation info, {String? from}) {
    for (final session in {for (final runtime in _peers.values) ?runtime.session}) {
      final id = session.peer?.deviceId;
      if (id != from && id != info.origin) _hand(session, info);
    }
  }

  void _hand(PeerSession session, PeerInformation info) {
    final peer = session.peer;
    if (peer == null || !session.established || peer.deviceId == info.origin) return;
    if (session.link is PeerBleLink && !info.crossesBle) return;
    if (_groupsOfPeer(peer).intersection(info.groups).isEmpty) return;
    session.sendEphemeral(info.toMessage());
  }

  /// [session] established: it is handed everything held. The lists are read
  /// first: the approval that established it may not be in the cache yet.
  Future<void> _informationEstablished(PeerSession session) async {
    await refreshLinkedDevices();
    if (_disposed || !_running || !session.established) return;
    if (!setEquals(_information.saidGroups, _myGroups)) _renew();
    final relay = _information.relay;
    final now = realNowMillis();
    for (final info in relay.held) {
      _hand(session, info.aged(hasSession(info.origin) ? 0 : relay.silenceOf(info.origin, now)));
    }
    _tellHold(session, _ringPlan());
  }

  /// Tells [session]'s peer whether this device wants the link, for control
  /// or for a ring: what either end wants, neither closes. The two rings may
  /// differ, where a device reaches fewer of the others than its neighbour
  /// does: closed by the end that can do without, its one link would come
  /// back and be closed again for as long as both were up. Until a link this
  /// device wants is up it wants every one it has: its neighbours may turn
  /// out not to be reachable, and by then the last link that leads anywhere
  /// would be closed.
  void _tellHold(PeerSession session, _RingPlan plan) {
    final needed = plan.own.contains(session.peer?.deviceId) || !plan.own.any(hasSession);
    // Said on every new link, wanted or not: the peer goes by the last it
    // heard, on a link before this one.
    if (_information.toldHold[session] == needed) return;
    _information.toldHold[session] = needed;
    session.sendEphemeral(PeerMessage.hold(on: needed));
  }

  /// Everything ephemeral a session brings: information to take and pass on,
  /// or a message for this device alone.
  void _onSessionEphemeral(PeerSession session, PeerMessage message) {
    final from = session.peer?.deviceId;
    if (from == null) return;
    switch (message.type) {
      case PeerMessageType.hold:
        message.holds ? _information.heldBy.add(from) : _information.heldBy.remove(from);
      case PeerMessageType.information:
        final info = PeerInformation.from(message);
        if (info != null) unawaited(_onInformation(session, info));
      default:
        onEphemeral?.call(from, message);
    }
  }

  Future<void> _onInformation(PeerSession session, PeerInformation info) async {
    if (!_takesFrom(session, info)) {
      // Sent right behind the approval that put the two in a group, before
      // this side's cache of the lists has it.
      await refreshLinkedDevices();
      if (_disposed || !_running) return;
      if (!_takesFrom(session, info)) {
        // Or ahead of the list that says so, which comes round by itself.
        // Nobody would send this again once it is here.
        final key = (info.origin, info.key);
        final before = _information.refused[key]?.info;
        if (before == null || info.run > before.run || (info.run == before.run && info.seq > before.seq)) {
          _information.refused[key] = (session: session, info: info);
        }
        return;
      }
    }
    _takeInformation(session, info);
  }

  /// Whether [info]'s origin, [session]'s peer and this device share one of
  /// the groups it was sent to.
  bool _takesFrom(PeerSession session, PeerInformation info) => _sharedGroups(info.origin, info.groups).intersection(_groupsOfPeer(session.peer!)).isNotEmpty;

  /// The lists changed: what they had this device refuse is judged again.
  void _retryRefused() {
    final waiting = _information.refused.values.toList();
    _information.refused.clear();
    for (final (:session, :info) in waiting) {
      if (session.state == PeerSessionState.closed) continue;
      if (_takesFrom(session, info)) {
        _takeInformation(session, info);
      } else {
        _information.refused[(info.origin, info.key)] = (session: session, info: info);
      }
    }
  }

  void _takeInformation(PeerSession session, PeerInformation info) {
    final from = session.peer!.deviceId;
    final relay = _information.relay;
    final news = relay.take(info, via: from, nowMillis: realNowMillis());
    if (news == PeerNews.behind) {
      info.origin == localDeviceId ? _renew() : session.sendEphemeral(relay.lastRunOf(info.origin).toMessage());
      return;
    }
    if (info.name.isNotEmpty && (news != PeerNews.stale || !_information.names.containsKey(info.origin))) _information.names[info.origin] = info.name;
    // Even when stale: a second path for a message already taken is what
    // says this device can be reached without its own link.
    // Only a `gone` says one is not here: a link that has just come up may
    // bring its peer's word before it is filed under that peer.
    final left = info.message.type == PeerMessageType.gone;
    if (left || isPresent(info.origin)) _presenceMoved(info.origin, left: left);
    if (news == PeerNews.stale) return;
    if (news == PeerNews.restarted) onInformationVoid?.call(info.origin);
    for (final each in news == PeerNews.back ? relay.heldOf(info.origin) : [info]) {
      _spread(each.aged(info.ageMillis), from: from);
      _deliver(each);
    }
  }

  void _deliver(PeerInformation info) {
    switch (info.message.type) {
      case PeerMessageType.here:
        _noteAccount(info);
      case PeerMessageType.gone:
        _information.heldBy.remove(info.origin);
        onInformationVoid?.call(info.origin);
      default:
        onEphemeral?.call(info.origin, info.message);
    }
  }

  /// Keeps [accountDeviceIds] by what a device never linked says of itself.
  /// Its groups cannot tell: a guest's name the account it is a guest of.
  void _noteAccount(PeerInformation info) {
    final account = info.message.hereAccount;
    final now = account != null && _myGroups.contains(account) ? (name: info.name, account: account) : null;
    if (_accountDevices[info.origin] == now) return;
    now == null ? _accountDevices.remove(info.origin) : _accountDevices[info.origin] = now;
    _changed();
  }

  /// Every beacon interval.
  void _informationTick() {
    final state = _information;
    if (!setEquals(state.saidGroups, _myGroups)) _renew();
    if (state.ticks++ % _hereEvery == 0) publish(PeerMessage.here(accountTag: localAccountTag?.call()));
    final now = realNowMillis();
    final slept = now - (state.tickedMillis ?? now) > _announceInterval.inMilliseconds * _hereEvery;
    state.tickedMillis = now;
    if (slept) state.relay.wasAsleep(now);
    for (final id in state.relay.expire(now - presenceTimeout.inMilliseconds)) {
      if (hasSession(id)) continue;
      state.relay.outOfReach(id, now);
      _presenceMoved(id);
    }
    directDevicesChanged();
  }

  /// This device's word again, to the groups it is in now.
  void _renew() {
    _information.saidGroups = _myGroups;
    _information.relay.renewed(groups: _myGroups, name: localDeviceName).forEach(_spread);
  }

  /// Tells the operator [deviceId] came or went, once each: linked or heard
  /// through others is one presence, whichever link carries it.
  void _presenceMoved(String deviceId, {String? name, bool left = false}) {
    final present = isPresent(deviceId);
    if (present == _announcedConnections.contains(deviceId)) return;
    present ? _announcedConnections.add(deviceId) : _announcedConnections.remove(deviceId);
    onPeerConnectionChanged?.call(deviceId, name ?? nameOf(deviceId) ?? deviceId, connected: present, left: !present && left);
    _changed();
  }

  /// [session], filed under its peer until now, closed.
  void _linkEnded(PeerSession session) {
    final peer = session.peer;
    if (peer == null) return;
    final relay = _information.relay;
    if (session.ringClosed) {
      relay.stillHere(peer.deviceId, realNowMillis());
      return;
    }
    if (session.peerLeft || !relay.isRelayed(peer.deviceId)) relay.outOfReach(peer.deviceId, realNowMillis());
    // One already taken out was let go here, on purpose: nothing to tell.
    if (!_announcedConnections.contains(peer.deviceId)) {
      if (isPresent(peer.deviceId)) _announcedConnections.add(peer.deviceId);
      return;
    }
    _presenceMoved(peer.deviceId, name: peer.deviceName, left: session.peerLeft);
  }

  /// Lets go of what devices no longer in a group with this one said.
  void _pruneInformation() {
    for (final id in _information.relay.prune((id, groups) => _sharedGroups(id, groups).isNotEmpty)) {
      _announcedConnections.remove(id);
      onInformationVoid?.call(id);
    }
  }

  /// Peer sync is stopping: the group is told, and what the others said goes
  /// with them. This device's own word is kept for when it is back.
  void _informationStopped() {
    _spread(_information.relay.publish(PeerMessage.gone(), groups: _myGroups, name: localDeviceName));
    // Numbered past the goodbye, or whoever heard it would take it for old
    // once this device is back.
    _information.relay.renewed(groups: _myGroups, name: localDeviceName);
    _information
      ..saidGroups = _myGroups
      ..ticks = 0
      ..tickedMillis = null
      ..direct = const {}
      ..heldBy.clear()
      ..refused.clear();
    for (final id in _information.relay.clearOthers()) {
      onInformationVoid?.call(id);
    }
  }
}
