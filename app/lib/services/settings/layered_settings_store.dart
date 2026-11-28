// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The layered settings store (docs/design/settings.md §4): one map per scope
// in SharedPreferences, each entry a value with its stamp and writer, read
// through the cascade.

import 'dart:convert';

import 'package:halo_core/halo_core.dart' show realNowMillis;
import 'package:shared_preferences/shared_preferences.dart';

import 'setting_levels.dart';

/// One stored value at one scope (settings.md §4).
class SettingEntry {
  /// The value, already a JSON value; null for a tombstone.
  final Object? value;

  /// The stamp (settings.md §5.5).
  final int stamp;

  /// The install that wrote it: its writer id, not its device id, which
  /// two installs share once one adopts the other's (settings.md §4, §5.3).
  final String writer;

  /// A tombstone: the value was reset, and the reset must reach other
  /// devices. A read treats it as absent.
  final bool tombstone;

  /// Whether the server has this stamp. Nothing syncs yet, so every entry
  /// written here is unsynced.
  final bool synced;

  const SettingEntry({required this.value, required this.stamp, required this.writer, this.tombstone = false, this.synced = false});

  static SettingEntry? fromJson(Object? json) {
    if (json is! Map) return null;
    final stamp = json['t'];
    final writer = json['w'];
    if (stamp is! int || writer is! String) return null;
    return SettingEntry(value: json['v'], stamp: stamp, writer: writer, tombstone: json['x'] == true, synced: json['s'] != false);
  }

  Map<String, Object?> toJson() => {if (tombstone) 'x': true else 'v': value, 't': stamp, 'w': writer, if (!synced) 's': false};
}

/// What a read found: the value and the level it came from, or no level when
/// no scope in play holds one.
typedef ResolvedSetting = ({Object? value, SettingLevel? level});

class LayeredSettingsStore {
  static const prefsPrefix = 'levels.';

  final SharedPreferences _prefs;
  final String writerId;
  final SettingScopes scopes;
  final Map<String, Map<String, SettingEntry>> _scopes;

  LayeredSettingsStore._(this._prefs, this.writerId, this.scopes, this._scopes);

  /// Reads every scope from [prefs]. A scope map that does not decode is
  /// skipped, and so is an entry that does not: one bad value must not take
  /// every setting down with it.
  factory LayeredSettingsStore.open(SharedPreferences prefs, {required SettingScopes scopes, required String writerId}) {
    final loaded = <String, Map<String, SettingEntry>>{};
    for (final prefsKey in prefs.getKeys()) {
      if (!prefsKey.startsWith(prefsPrefix)) continue;
      final Object? decoded;
      try {
        final raw = prefs.get(prefsKey);
        decoded = raw is String ? jsonDecode(raw) : null;
      } on FormatException {
        continue;
      }
      if (decoded is! Map) continue;
      loaded[prefsKey.substring(prefsPrefix.length)] = {for (final MapEntry(:key, :value) in decoded.entries) '$key': ?SettingEntry.fromJson(value)};
    }
    return LayeredSettingsStore._(prefs, writerId, scopes, loaded);
  }

  /// The entry [key] has at [scope], tombstones included.
  SettingEntry? entryAt(String scope, String key) => _scopes[scope]?[key];

  /// Every key any scope holds an entry for, tombstones included.
  Iterable<String> get keys => {for (final entries in _scopes.values) ...entries.keys};

  /// Every key some scope holds a live value for.
  Iterable<String> get liveKeys => {
    for (final entries in _scopes.values)
      for (final MapEntry(:key, :value) in entries.entries)
        if (!value.tombstone) key,
  };

  /// [key] as [declaration] reads it in [context]: the narrowest level it
  /// allows that holds a live value.
  ResolvedSetting resolve(String key, SettingDeclaration declaration, [SettingContext context = SettingContext.none]) {
    for (final level in declaration.cascade) {
      final scope = scopes.scopeFor(level, context);
      if (scope == null) continue;
      final entry = entryAt(scope, key);
      if (entry != null && !entry.tombstone) return (value: entry.value, level: level);
    }
    return (value: null, level: null);
  }

  /// The level a plain edit of [key] writes to (settings.md §2.1): the one
  /// its value comes from, or the default level while it has none.
  SettingLevel editLevel(String key, SettingDeclaration declaration, [SettingContext context = SettingContext.none]) =>
      resolve(key, declaration, context).level ?? declaration.defaultLevel;

  /// Writes each of [changes] (key → value, or [reset] to tombstone it) at
  /// [scope], then persists the scope once. The value is copied through JSON
  /// so a caller changing its list afterwards does not change what is
  /// stored, and a value JSON cannot hold fails here, as it does in the flat
  /// store, before anything is written.
  Future<void> writeAll(String scope, Map<String, Object?> changes) => writeScopes({scope: changes});

  /// [writeAll] for several scopes at once. Every change is in memory, and
  /// handed to SharedPreferences, before this first yields: without that, a
  /// read between two scopes' writes sees only some of them, and a caller
  /// still writing after the store is replaced puts its stale scope map back
  /// over the new one's.
  Future<void> writeScopes(Map<String, Map<String, Object?>> byScope) {
    final copied = {
      for (final MapEntry(key: scope, value: changes) in byScope.entries)
        if (changes.isNotEmpty)
          scope: jsonDecode(jsonEncode({for (final MapEntry(:key, :value) in changes.entries) key: identical(value, reset) ? null : value})) as Map,
    };
    final now = realNowMillis();
    for (final MapEntry(key: scope, value: values) in copied.entries) {
      final entries = _scopes.putIfAbsent(scope, () => {});
      for (final MapEntry(:key, :value) in byScope[scope]!.entries) {
        final current = entries[key];
        final stamp = current == null || current.stamp < now ? now : current.stamp + 1;
        entries[key] = identical(value, reset)
            ? SettingEntry(value: null, stamp: stamp, writer: writerId, tombstone: true)
            : SettingEntry(value: values[key], stamp: stamp, writer: writerId);
      }
    }
    return Future.wait([
      for (final scope in copied.keys)
        _prefs.setString('$prefsPrefix$scope', jsonEncode({for (final MapEntry(:key, :value) in _scopes[scope]!.entries) key: value.toJson()})),
    ]);
  }

  /// Tombstones every live entry whose key [test] accepts, at every scope
  /// holding one.
  Future<void> resetWhere(bool Function(String key) test) => writeScopes({
    for (final MapEntry(key: scope, value: entries) in _scopes.entries)
      scope: {
        for (final MapEntry(:key, :value) in entries.entries)
          if (!value.tombstone && test(key)) key: reset,
      },
  });

  /// Stands for a reset in [writeAll]'s changes.
  static const Object reset = _Reset();
}

class _Reset {
  const _Reset();
}
