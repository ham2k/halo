// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The devices in a group with this one (docs/design/peer-network.md §5.2):
// those paired with it, and those signed in to its account. A part of
// peer_service.dart, sharing its state.

part of 'peer_service.dart';

extension PeerGroups on PeerService {
  /// This account's devices that a link has been established with, kept
  /// while they are gone, as a paired device is: an operator's other device
  /// switched off reads "Not connected", not nothing. A hello under another
  /// account, or this device signing in to another, takes one out.
  Set<String> get accountDeviceIds => _accountDevices.keys.toSet();

  /// The name [deviceId] gave in its last hello, for one of [accountDeviceIds].
  String? accountDeviceName(String deviceId) => _accountDevices[deviceId];

  /// Every device in a group with this one: paired, or on its account.
  Set<String> get groupDeviceIds => {...linkedDeviceIds, ...accountDeviceIds};

  /// [session] established. Established, not merely named in a hello: a
  /// hello refused on its version never links, and must not list its device
  /// as linked. The address book it was sent before it established was cut
  /// to a stranger's, so it is sent again, whole (§4.5).
  void _accountEstablished(PeerSession session) {
    final peer = session.peer;
    if (peer == null || !session.sameAccount) return;
    _accountDevices[peer.deviceId] = peer.deviceName;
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
}
