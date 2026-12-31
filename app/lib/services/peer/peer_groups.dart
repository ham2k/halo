// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The devices in a group with this one (docs/design/peer-network.md §5.2):
// those the guest lists put in one with it, and those signed in to its
// account. A part of
// peer_service.dart, sharing its state.

part of 'peer_service.dart';

extension PeerGroups on PeerService {
  /// The devices in a group with this one by their account (this one's, or
  /// one it is a guest of) that a link has been established with, kept
  /// while they are gone, as a guest is: an operator's other device
  /// switched off reads "Not connected", not nothing. A hello under another
  /// account, or this device signing in to another, takes one out.
  Set<String> get accountDeviceIds => _accountDevices.keys.toSet();

  /// The name [deviceId] gave in its last hello, for one of [accountDeviceIds].
  String? accountDeviceName(String deviceId) => _accountDevices[deviceId]?.name;

  /// Every device in a group with this one: by the guest lists, or on its
  /// account.
  Set<String> get groupDeviceIds => {...linkedDeviceIds, ...accountDeviceIds};

  /// This device may offer others a place in its group: any but a guest of
  /// an account's group with no account of its own, which approves nobody
  /// (`PeerGroupStore.approvingGroup`).
  bool get mayApprove => localAccountTag?.call() != null || _hostAccounts.isEmpty;

  /// [session] established. Established, not merely named in a hello: a
  /// hello refused on its version never links, and must not list its device
  /// as linked. The address book it was sent before it established was cut
  /// to a stranger's, so it is sent again, whole (§4.5).
  void _groupEstablished(PeerSession session) {
    final peer = session.peer;
    if (peer == null) return;
    if (session.sameAccount || _hostAccounts.contains(peer.accountTag)) _accountDevices[peer.deviceId] = (name: peer.deviceName, account: peer.accountTag);
    _book.sent[session] = null;
    unawaited(_sendBooks());
  }

  /// This device signed in, out, or to another account. Each session said
  /// the old account in its hello, and the far device trusted it by that,
  /// so each is closed and redialled under the new one, quietly: the
  /// devices are still here. A refusal under the old account says nothing
  /// of the new one, so every device not linked is dialled again.
  Future<void> accountChanged() async {
    if (_disposed) return;
    // The groups this device is in follow its account, and with them the
    // devices it counts as linked and the ring dials.
    await refreshLinkedDevices();
    final account = localAccountTag?.call();
    _accountDevices.clear();
    final stale = <PeerSession>[];
    for (final MapEntry(key: id, value: runtime) in _peers.entries) {
      runtime
        ..refused = false
        ..dialFailures = 0;
      final session = runtime.session;
      if (session == null || session.localAccountTag == account) continue;
      _announcedConnections.remove(id);
      stale.add(session);
    }
    stale.addAll([
      for (final session in _unidentifiedSessions)
        if (session.localAccountTag != account) session,
    ]);
    await Future.wait([for (final session in stale) session.close()]);
    for (final runtime in _peers.values.toList()) {
      if (!runtime.isConnected) unawaited(_maybeDial(runtime));
    }
    _changed();
  }

  Future<void> acceptPairing(String peerDeviceId) async {
    _book.declined.remove(peerDeviceId);
    final runtime = _peers[peerDeviceId];
    if (runtime?.session == null) return;
    runtime!.promptDismissed = false;
    await runtime.session!.acceptPairing();
    // Guarded: the service can be disposed while the session answers.
    if (!_disposed) _changed();
  }

  /// The operator tapped Add ([join] false: offer [peerDeviceId] a place in
  /// this device's group) or Join (ask it for a place in its group) on the
  /// Peers panel: the tap is this side's answer, so only the far operator
  /// is asked (peer-network.md §5.2).
  ///
  /// This side dials whichever id is lower. Waiting for the lower one is not
  /// enough: it dials only a device whose beacon it hears, and announcements
  /// can reach one way only, which leaves a device listed here that nothing
  /// will ever dial. It also clears [PeerRuntime.promptDismissed], which must
  /// not be permanent: without that, a device the operator forgot or declined
  /// could not be paired again short of restarting the app.
  void requestLink(String peerDeviceId, {bool join = false}) {
    _book.declined.remove(peerDeviceId);
    final runtime = _peers[peerDeviceId];
    if (runtime == null) return;
    runtime.linkJoins = join;
    final session = runtime.session;
    // A session carrying logs by membership is answered here too: the tap is
    // this side's Allow, and it is what asks the far operator.
    if (session != null && session.pairable) {
      // Only the device the row names. A dial to its address that another
      // device answered is filed under this row too, and accepting it would
      // trust whichever device that was.
      if (session.peer?.deviceId != peerDeviceId) return;
      runtime.linkRequested = true;
      unawaited(_answerForLink(runtime));
    } else if (!runtime.isConnected) {
      runtime.promptDismissed = false;
      runtime.linkRequested = true;
      // Now, not after whatever backoff earlier failures built up: the
      // operator is watching the row.
      runtime.retryTimer?.cancel();
      runtime.failures = 0;
      unawaited(_maybeDial(runtime));
    }
    _changed();
  }

  /// This side's offer or ask, on the session filed under [runtime], for an
  /// Add or a Join tap. An Add from a device that may approve nobody (a
  /// guest of an account's group) offers nothing, nor does a Join ask
  /// another guest of the same group, and the tap is let go.
  Future<void> _answerForLink(PeerRuntime runtime) async {
    runtime.promptDismissed = false;
    final session = runtime.session;
    if (session == null) return;
    final open = runtime.linkJoins ? await session.ask() : await session.offer();
    if (!open) runtime.linkRequested = false;
    if (!_disposed) _changed();
  }

  Future<void> rejectPairing(String peerDeviceId) async {
    final runtime = _peers[peerDeviceId];
    if (runtime == null) return;
    runtime.promptDismissed = true;
    runtime.linkRequested = false;
    _book.declined.add(peerDeviceId);
    await runtime.session?.rejectPairing();
    _changed();
  }

  /// Removes [peerDeviceId] from every group it is a guest of with this
  /// device, tells the devices concerned, and lets it go ([_letGo]).
  Future<void> removeFromGroup(String peerDeviceId) async {
    final rows = await groups.all();
    final mine = PeerGroupStore.groupsOf(rows, localDeviceId, localAccountTag?.call());
    for (final row in rows) {
      if (row.deviceId == peerDeviceId && row.status == PeerGuestStatus.active && mine.contains(row.groupId)) {
        await groups.remove(row.groupId, peerDeviceId);
      }
    }
    // Told on its own link, then cut off at once: through the queue, its
    // sync and its control of this station's radio would run on behind
    // every batch already waiting there.
    await Future.wait([
      for (final session in {_peers[peerDeviceId]?.session, ..._unidentifiedSessions})
        if (session != null && session.peer?.deviceId == peerDeviceId) session.sendGuestsNow(),
    ]);
    await _letGo(peerDeviceId, operatorChose: true);
    await _onGroupsChanged(null);
  }

  /// This device leaves [groupId], whose devices it is a guest of, and says
  /// so to them; links the lists no longer allow are let go.
  Future<void> leaveGroup(String groupId) async {
    await groups.remove(groupId, localDeviceId);
    await _onGroupsChanged(null);
  }

  /// The guest lists changed, by [origin]'s approval or a list it merged, or
  /// here ([origin] null): every other session is told, sends its peer the
  /// lists it is on, and trusts a peer now in a group with this device. One
  /// the lists no longer allow is let go. A device newly in a group may be
  /// one the ring wants.
  Future<void> _onGroupsChanged(PeerSession? origin) async {
    if (_disposed) return;
    final sessions = {
      for (final runtime in _peers.values) ?runtime.session,
      ..._unidentifiedSessions,
    }.where((session) => !identical(session, origin) && session.state != PeerSessionState.closed);
    await Future.wait([
      for (final session in sessions.toList())
        session.groupsChanged().then((keep) async {
          final peer = session.peer;
          if (!keep && peer != null) await _letGo(peer.deviceId);
        }),
    ]);
    await refreshLinkedDevices();
    if (_disposed) return;
    // The accounts this device is a guest of may have changed under links
    // already up: one it joined counts its devices now, and one it left or
    // was removed from no longer does.
    final account = localAccountTag?.call();
    _accountDevices.removeWhere((_, device) => device.account != account && !_hostAccounts.contains(device.account));
    for (final runtime in _peers.values) {
      final session = runtime.session;
      final peer = session?.peer;
      if (session != null && peer != null && session.established && _hostAccounts.contains(peer.accountTag)) {
        _accountDevices[peer.deviceId] = (name: peer.deviceName, account: peer.accountTag);
      }
    }
    _retryRefused();
    for (final runtime in _peers.values.toList()) {
      if (!runtime.isConnected) unawaited(_maybeDial(runtime));
    }
    _changed();
  }
}
