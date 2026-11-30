// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's own N1MM and WSJT-X listeners, retired for the catalog
// extensions that listen for those programs now (docs/design/extension-install.md).
// An install that had one listening gets its extension from the catalog, as a
// retired built-in's twin, with its switch, port and multicast group carried
// across before the extension first runs.

import 'package:collection/collection.dart';

import '../settings_service.dart';

/// For each retired listener, by the program it heard: the catalog extension
/// that listens for it now, the key of the listener integration it offers,
/// and the program's name, for its contacts while that extension is not
/// installed.
const kRetiredListeners = {
  'n1mm': (extension: 'ham2k-n1mm-integration', integration: 'n1mm', name: 'N1MM Logger+'),
  'wsjtx': (extension: 'ham2k-wsjtx-integration', integration: 'wsjtx', name: 'WSJT-X'),
};

/// The listener integration whose contacts a capture made under [source]
/// counts among: its own id, or for one the app's retired listener made, its
/// twin's.
String listenerIdOf(String source) => switch (kRetiredListeners[source]) {
  (:final extension, :final integration, name: _) => 'integration:$extension:$integration',
  null => source,
};

/// The extensions that listen now for the programs the operator had the app
/// listening for.
List<String> retiredListenerTwins(SettingsService settings) => [
  for (final MapEntry(:key, :value) in kRetiredListeners.entries)
    if (settings.retiredListener(key) != null) value.extension,
];

/// The name of the program a retired listener heard, by the id of the
/// listener integration that listens for it now; null for any other id.
String? retiredProgramName(String listener) => kRetiredListeners.entries.firstWhereOrNull((entry) => listenerIdOf(entry.key) == listener)?.value.name;

/// Carries the retired listener the extension [key] replaces onto it: the
/// port and group the operator set, through [writePanelConfig], and its
/// switch on. Nothing for any other key.
Future<void> carryRetiredListener(
  String key,
  SettingsService settings, {
  required Future<void> Function({required String panelKey, required List<Map<String, dynamic>> fields, required Map<String, dynamic> values}) writePanelConfig,
}) async {
  for (final MapEntry(key: program, :value) in kRetiredListeners.entries) {
    if (value.extension != key) continue;
    final was = settings.retiredListener(program);
    if (was == null) return;
    final id = listenerIdOf(program);
    await writePanelConfig(panelKey: id, fields: const [], values: {'port': ?was.port, 'address': ?was.group});
    await settings.setListenerIntegrationOn(id, true);
  }
}
