// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.captures`: a listener integration (docs/extensions/integrations.md)
// hands the contacts another program sent to the app's list of them, the one
// the app's own N1MM and WSJT-X listeners fill, follows them with the
// program's edits and deletes, and says whether it hears the program, for
// its row in the Listen for Other Apps dialog. Granted by the
// manifest's `requiresCapture`, and only for the listeners the caller's own
// bundle offers.

import 'package:flutter/foundation.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

import '../inbound_qso_listener_service.dart';
import '../watcher_service.dart';
import 'extension_info.dart';

/// Where the calls land: the listeners on offer, and the list they fill.
abstract interface class CaptureSink {
  /// The listener integrations the extensions offer now.
  Iterable<WatcherDefinition> get listeners;

  /// Whether [listener] listens now: a call from one switched off is too
  /// late, or too early.
  bool listens(WatcherDefinition listener);

  /// Adds [qso] to the list as [listener]'s, from [sender]. Null when it
  /// is taken, otherwise why not, worded for the extension's author.
  Future<String?> capture(WatcherDefinition listener, Map<String, dynamic> qso, {String? dedupeKey, String? sender});

  /// The program changed the contact [listener] captured under [dedupeKey]
  /// to [qso]. False when it captured none.
  Future<bool> replace(WatcherDefinition listener, String dedupeKey, Map<String, dynamic> qso);

  /// The program deleted the contact [listener] captured under [dedupeKey].
  /// False when it captured none.
  Future<bool> delete(WatcherDefinition listener, String dedupeKey);

  /// [listener] heard its program, or failed to, or recovered.
  void status(WatcherDefinition listener, {required bool heard, required bool setsError, String? error});
}

class CaptureHostCalls {
  static const _methods = {'captureAdd', 'captureReplace', 'captureDelete', 'captureStatus'};

  static bool handles(String method) => _methods.contains(method);

  /// Set once the app's services are up; until then a call is refused.
  CaptureSink? sink;

  /// Where the platform has sockets at all, and so anything to listen with.
  final bool supported;

  CaptureHostCalls({this.supported = !kIsWeb});

  CapabilityGrant _grant = const CapabilityGrant();

  /// Resolved once per runtime start, as every grant is.
  void allow(Iterable<ExtensionInfo> loaded) => _grant = CapabilityGrant.among(loaded, (info) => info.requiresCapture);

  Future<dynamic> handle(String method, Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (!_grant.allows(extensionKey)) {
      throw ExtensionHostException("$method blocked: extension '${extensionKey ?? 'unknown'}' does not declare requiresCapture");
    }
    if (!supported) throw ExtensionHostException('$method: there is no listening for other programs on the web');
    final sink = this.sink;
    if (sink == null) throw ExtensionHostException('$method: the app is not ready to take contacts yet');
    final key = params['integrationKey'];
    if (key is! String) throw ExtensionHostException('$method: integrationKey must be a string');
    // The caller's own bundle's listener, never another extension's: a
    // contact it adds is listed as that listener's.
    final owner = _grant.ownerOf(extensionKey);
    final listener = sink.listeners.where((offered) => offered.key == key && _grant.ownerOf(offered.hookKey) == owner).firstOrNull;
    if (listener == null) throw ExtensionHostException('$method: $key is not a listener integration your extension offers');
    if (!sink.listens(listener)) throw ExtensionHostException('$method: $key is not switched on');

    if (method == 'captureStatus') {
      final error = params['error'];
      if (error != null && error is! String) throw ExtensionHostException('captureStatus: error must be a string or null');
      sink.status(listener, heard: params['heard'] == true, setsError: params.containsKey('error'), error: error as String?);
      return null;
    }

    if (method == 'captureReplace' || method == 'captureDelete') {
      final dedupeKey = params['dedupeKey'];
      if (dedupeKey is! String || dedupeKey.isEmpty) throw ExtensionHostException('$method: dedupeKey must be a non-empty string');
      if (method == 'captureDelete') return sink.delete(listener, dedupeKey);
      final qso = _qso(method, params);
      return sink.replace(listener, dedupeKey, qso);
    }

    final qso = _qso(method, params);
    final dedupeKey = params['dedupeKey'], sender = params['sender'];
    if (dedupeKey != null && (dedupeKey is! String || dedupeKey.isEmpty)) throw ExtensionHostException('captureAdd: dedupeKey must be a non-empty string');
    if (sender != null && (sender is! String || sender.isEmpty)) throw ExtensionHostException('captureAdd: sender must be a non-empty string');
    final refused = await sink.capture(listener, qso, dedupeKey: dedupeKey as String?, sender: sender as String?);
    if (refused != null) throw ExtensionHostException('captureAdd: $refused');
    return null;
  }

  static Map<String, dynamic> _qso(String method, Map<String, dynamic> params) {
    final qso = params['qso'];
    if (qso is! Map) throw ExtensionHostException('$method: qso must be an object');
    final typed = qso.cast<String, dynamic>();
    final refused = InboundQsoListenerService.captureRefusal(typed);
    if (refused != null) throw ExtensionHostException('$method: $refused');
    return typed;
  }
}
