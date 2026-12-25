// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The settings whoever is at a kiosk may change, copied as it starts and put
// back as it is reset or left (docs/design/kiosk.md § The settings).

import 'package:flutter/foundation.dart' show listEquals;
import 'package:shared_preferences/shared_preferences.dart';

/// What the preferences held under every key a kiosk's visitor can reach.
///
/// An allowlist: what is not named here is left as it stands, so a value the
/// device itself moves meanwhile (sync's place in the log, which extensions
/// are installed, the radio's last frequency) is never wound back with the
/// visitor's changes.
class KioskSettingsSnapshot {
  const KioskSettingsSnapshot(this.values);

  final Map<String, Object> values;

  /// Core and extension settings groups, the layered store's levels, and
  /// panels' own settings.
  static const _prefixes = ['settings.', 'levels.', 'settingsPanel.'];

  static const _keys = {
    'settingsLevelsMigrated',
    'layout',
    'spottingFilters',
    'secondaryControlsOrder',
    'hiddenSecondaryControls',
    'keyBindings',
    'keyBindingSets',
    'mapShowCallsigns',
    'mapShowGrayline',
    'postcardGrayline',
    'mapsImagery',
    'mapsBoundaries',
    'mapsFacilities',
    'mapsHiddenActivities',
    'settingsSectionFolds',
    'setFoldersOpen',
    'inboundAdding',
  };

  /// An assistant's switch, `<id>.enabled`.
  static const _suffix = '.enabled';

  static bool covers(String key) => _keys.contains(key) || key.endsWith(_suffix) || _prefixes.any(key.startsWith);

  factory KioskSettingsSnapshot.of(SharedPreferences prefs) => KioskSettingsSnapshot({
    for (final key in prefs.getKeys())
      if (covers(key)) key: ?_kept(prefs.get(key)),
  });

  factory KioskSettingsSnapshot.fromJson(Object? json) => KioskSettingsSnapshot({
    if (json is Map)
      for (final MapEntry(:key, :value) in json.entries)
        if (key is String) key: ?_kept(value),
  });

  /// A list comes from the device, and from JSON, as one of anything:
  /// [restore] writes back only what it can tell the type of.
  static Object? _kept(Object? value) => value is List ? value.whereType<String>().toList() : value;

  Map<String, dynamic> toJson() => values;

  /// Puts every covered key back as it was, one that was not there then
  /// taken away. Only what differs is written. Every key is tried, and one
  /// the device would not keep throws once the rest are back: some platforms
  /// only answer false for a write that failed.
  Future<void> restore(SharedPreferences prefs) async {
    (Object, StackTrace)? failure;
    Future<void> kept(Future<bool> Function() write) async {
      try {
        if (!await write()) throw StateError('a setting was not kept');
      } catch (error, stack) {
        failure ??= (error, stack);
      }
    }

    for (final key in prefs.getKeys().toList()) {
      if (covers(key) && !values.containsKey(key)) await kept(() => prefs.remove(key));
    }
    for (final MapEntry(:key, :value) in values.entries) {
      if (!covers(key) || _same(prefs.get(key), value)) continue;
      await kept(
        () => switch (value) {
          final String value => prefs.setString(key, value),
          final bool value => prefs.setBool(key, value),
          final int value => prefs.setInt(key, value),
          final double value => prefs.setDouble(key, value),
          final List<String> value => prefs.setStringList(key, value),
          _ => throw StateError('a setting of a type the device does not store'),
        },
      );
    }
    if (failure case (final error, final stack)?) Error.throwWithStackTrace(error, stack);
  }

  static bool _same(Object? held, Object value) => held is List && value is List ? listEquals(held, value) : held == value;
}
