// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What this device opens to the network on its own: peer device sync, and
// listening for other logging programs. Device-local prefs, every
// one off or on its program's default until the operator turns it. A mixin on
// SettingsService, like ExtensionStoreSettings, so readers keep the one service
// and the one ChangeNotifier.

import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart' show uuidGenerator;
import 'package:shared_preferences/shared_preferences.dart';

import '../config/device_identity.dart';
import '../config/user_agent.dart';

/// A listener's contacts from one sender, added to [operation] as they
/// arrive (`NetworkSettings.inboundAdding`).
typedef InboundAdding = ({String listener, String? sender, String operation, int lastMillis});

mixin NetworkSettings on ChangeNotifier {
  SharedPreferences get prefs;
  String get operatorCall;

  static const _peerSyncEnabledKey = 'peerSyncEnabled';
  static const _peerBleEnabledKey = 'peerBleEnabled';
  static const _peerScreenShareEnabledKey = 'peerScreenShareEnabled';
  static const _peerSharedScreenIdsKey = 'peerSharedScreenIds';
  static const _peerTypedAddressesKey = 'peerTypedAddresses';
  static const _peerDeviceIdKey = 'peerDeviceId';
  static const _peerDeviceNameKey = 'peerDeviceName';
  static const _inboundAddingKey = 'inboundAdding';
  static const _listenerIntegrationsOnKey = 'listenerIntegrationsOn';

  /// The master switch for peer device sync.
  ///
  /// Off by default, and the ONLY thing that opens a socket: with this off
  /// nothing binds, nothing announces, and this device is invisible to the
  /// network. On, whichever operation the operator has open is shared
  /// automatically — there is no per-operation step, so the switch itself is
  /// the whole consent, which is why it says what it does in the settings
  /// row rather than only in a help page.
  bool get peerSyncEnabled => prefs.getBool(_peerSyncEnabledKey) ?? false;

  Future<void> setPeerSyncEnabled(bool enabled) async {
    await prefs.setBool(_peerSyncEnabledKey, enabled);
    notifyListeners();
  }

  /// The Bluetooth sub-switch under [peerSyncEnabled]. Its own
  /// opt-in where location sharing has none, because turning it on does
  /// what the master switch alone never did: pops an OS Bluetooth
  /// permission prompt and keeps a radio busy. Off, BLE code touches
  /// nothing and existing LAN users see no new prompt.
  bool get peerBleEnabled => prefs.getBool(_peerBleEnabledKey) ?? false;

  Future<void> setPeerBleEnabled(bool enabled) async {
    await prefs.setBool(_peerBleEnabledKey, enabled);
    notifyListeners();
  }

  /// The screen-sharing sub-switch under [peerSyncEnabled], and
  /// its own opt-in for the same reason BLE has one: turning it on does
  /// something the master switch never implied. A shared operation is the
  /// operator's own log; a shared screen is their email, their browser and
  /// whatever else is on that display, and on macOS it also asks the OS for
  /// a Screen Recording grant that outlives the app.
  bool get peerScreenShareEnabled => prefs.getBool(_peerScreenShareEnabledKey) ?? false;

  Future<void> setPeerScreenShareEnabled(bool enabled) async {
    await prefs.setBool(_peerScreenShareEnabledKey, enabled);
    notifyListeners();
  }

  /// Which sources this device offers — nothing is shared merely because the
  /// switch above is on, so a mis-tapped switch cannot expose a screen.
  ///
  /// Ids, not names, and deliberately kept even when a source is not
  /// currently present: an application that is closed and reopened, or an
  /// external display unplugged over lunch, must come back offered rather
  /// than silently dropped from the list the operator built.
  List<String> get peerSharedScreenIds => prefs.getStringList(_peerSharedScreenIdsKey) ?? const [];

  Future<void> setPeerSharedScreenIds(List<String> ids) async {
    await prefs.setStringList(_peerSharedScreenIdsKey, ids);
    notifyListeners();
  }

  /// The addresses and hostnames the operator typed on the Peers panel,
  /// for devices no beacon reaches: one across a VPN or on another network
  /// (docs/design/peer-network.md §4.3).
  List<String> get peerTypedAddresses => prefs.getStringList(_peerTypedAddressesKey) ?? const [];

  Future<void> setPeerTypedAddresses(List<String> hosts) async {
    await prefs.setStringList(_peerTypedAddressesKey, hosts);
    notifyListeners();
  }

  /// This install's identifier for peer device sync — the only
  /// thing another device's trust is ever keyed on.
  ///
  /// Deliberately NOT `SettingsService.syncDeviceKey`. That one is a bearer credential for
  /// the account's log and lives in the platform keychain; this one is
  /// broadcast in the clear to every device on the network, so it belongs in
  /// plain prefs — and a keychain-backed id would leave peer sync dead on a
  /// headless Linux box with a locked keyring, where `ensureSyncDeviceKey`
  /// legitimately returns null.
  ///
  /// Generated on first read and persisted fire-and-forget. If that write
  /// were ever to fail the device would come back under a new id and its
  /// peers would ask to pair again — recoverable, and a much better failure
  /// than making every caller handle a null identity.
  String get peerDeviceId {
    final cached = _cachedPeerDeviceId;
    if (cached != null) return cached;
    final existing = prefs.getString(_peerDeviceIdKey);
    if (existing != null && existing.isNotEmpty) return _cachedPeerDeviceId = existing;
    final generated = uuidGenerator.v4();
    _cachedPeerDeviceId = generated;
    unawaited(prefs.setString(_peerDeviceIdKey, generated));
    return generated;
  }

  String? _cachedPeerDeviceId;

  /// What this device calls itself to peers. Shown beside [peerDeviceId] in
  /// the pairing prompt so an operator can tell their laptop from their
  /// phone — self-asserted, and never trusted as identity by the receiving
  /// side.
  String get peerDeviceName {
    final stored = prefs.getString(_peerDeviceNameKey);
    if (stored != null && stored.isNotEmpty) return stored;
    final call = operatorCall;
    final deviceName = resolvedDeviceIdentity?.name ?? '';
    final device = deviceName.isNotEmpty ? deviceName : platformName();
    return call.isEmpty ? device : '$call ($device)';
  }

  Future<void> setPeerDeviceName(String name) async {
    await prefs.setString(_peerDeviceNameKey, name.trim());
    notifyListeners();
  }

  /// Whose captured contacts are added to an operation as they arrive: by
  /// listener integration and sender address (null for those with none),
  /// the operation, and when the operator switched it on or its last
  /// contact was added. The listener service decides what has lapsed
  /// (`InboundQsoListenerService.addingTo`).
  List<InboundAdding> get inboundAdding {
    try {
      // getString inside the try: a prefs file holding another type under
      // this key throws rather than returning null, and this is read as
      // each contact arrives, where nothing catches.
      final raw = prefs.getString(_inboundAddingKey);
      if (raw == null) return const [];
      return [
        // One entry the app cannot read is skipped, not every switch with it.
        for (final entry in jsonDecode(raw) as List)
          if (entry case {
            'listener': final String listener,
            'operation': final String operation,
            'lastMillis': final int lastMillis,
          } when entry['sender'] is String?)
            (listener: listener, sender: entry['sender'] as String?, operation: operation, lastMillis: lastMillis),
      ];
    } catch (error) {
      debugPrint('[settings] inboundAdding is unreadable, every sender reads as off: $error');
      return const [];
    }
  }

  /// Sets what [listener]'s contacts from [sender] are added to, or stops
  /// adding them with null.
  Future<void> setInboundAdding(String listener, String? sender, ({String operation, int lastMillis})? adding) => _writeInboundAdding([
    for (final other in inboundAdding)
      if (other.listener != listener || other.sender != sender) other,
    if (adding != null) (listener: listener, sender: sender, operation: adding.operation, lastMillis: adding.lastMillis),
  ]);

  /// Stops adding contacts to [operation], or to any operation but [except].
  Future<void> stopInboundAdding({String? operation, String? except}) => _writeInboundAdding([
    for (final adding in inboundAdding)
      if (operation != null ? adding.operation != operation : adding.operation == except) adding,
  ]);

  /// Moves each switch forward to the time [since] has for it, after they
  /// went back to a copy taken [ago] (a kiosk's). At the copy's own time, one
  /// whose contacts came in all along would read as idle and lapse. One that
  /// was stopped meanwhile is as idle as it was in the copy: nothing says
  /// whether its contacts went on coming.
  Future<void> catchUpInboundAdding(List<InboundAdding> since, {required Duration ago}) => _writeInboundAdding([
    for (final adding in inboundAdding)
      switch (since.firstWhereOrNull((later) => later.listener == adding.listener && later.sender == adding.sender && later.operation == adding.operation)) {
        final later? => later.lastMillis > adding.lastMillis ? later : adding,
        null => (listener: adding.listener, sender: adding.sender, operation: adding.operation, lastMillis: adding.lastMillis + ago.inMilliseconds),
      },
  ]);

  Future<void> _writeInboundAdding(List<InboundAdding> adding) async {
    if (listEquals(adding, inboundAdding)) return;
    await prefs.setString(
      _inboundAddingKey,
      jsonEncode([
        for (final value in adding) {'listener': value.listener, 'sender': ?value.sender, 'operation': value.operation, 'lastMillis': value.lastMillis},
      ]),
    );
    notifyListeners();
  }

  /// The extensions' listener integrations switched on, by id
  /// (`integration:<hook key>:<key>`): what the app listens for. Off until
  /// the operator turns one on: a port bound on install would be one nobody
  /// asked for.
  List<String> get listenerIntegrationsOn => prefs.getStringList(_listenerIntegrationsOnKey) ?? const [];

  Future<void> setListenerIntegrationOn(String id, bool on) async {
    final current = listenerIntegrationsOn;
    if (current.contains(id) == on) return;
    await prefs.setStringList(_listenerIntegrationsOnKey, on ? [...current, id] : [...current.where((other) => other != id)]);
    notifyListeners();
  }

  /// What the app's own listener for [program] (`n1mm` or `wsjtx`) was set
  /// to before the extensions took the listening over, for the extension
  /// that listens for it now: null when it did not listen, else the port and
  /// multicast group the operator set, null where they kept the default.
  /// Read from the settings the app kept then, its switch for listening at
  /// all among them.
  ({int? port, String? group})? retiredListener(String program) {
    if (!(prefs.getBool('listenForOtherAppsEnabled') ?? false) || !(prefs.getBool('${program}ProtocolEnabled') ?? true)) return null;
    return (port: prefs.getInt('${program}ListenPort'), group: program == 'wsjtx' ? prefs.getString('wsjtxMulticastGroup') : null);
  }
}
