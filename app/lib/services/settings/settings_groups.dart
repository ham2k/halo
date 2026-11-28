// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where SettingsService's settings groups are kept: today's flat
// `settings.<group>` maps, or, while EXP SETTINGS is on, the layered store
// (docs/design/settings.md), each field of a group a setting of its own.

import 'dart:convert';

import 'package:halo_core/halo_core.dart' show uuidGenerator;
import 'package:shared_preferences/shared_preferences.dart';

import '../error_reporting_service.dart';
import 'layered_settings_store.dart';
import 'setting_levels.dart';

const _flatPrefix = 'settings.';
const _extensionGroupPrefix = 'extension_';

/// The install's device id, naming its device scope (settings.md §5.3).
/// Local, and minted once.
const settingsDeviceIdKey = 'settingsDeviceId';

/// The install's writer id, stamped on every entry it writes: its own even
/// once it adopts another install's device id (settings.md §4). Local, and
/// minted once.
const settingsWriterIdKey = 'settingsWriterId';

/// Each flat group as the layered store last copied it, raw: what tells a
/// flat value changed while EXP SETTINGS was off from one that was not.
const settingsMigratedKey = 'settingsLevelsMigrated';

/// The settings groups' storage, as SettingsService reads and writes them.
abstract class SettingsGroups {
  /// [group]'s fields, decoded afresh, so a caller may keep or change what
  /// it gets.
  Map<String, dynamic> group(String group);

  /// A token for [group] as stored: the same instance until the group is
  /// written, so a hot-path reader can keep what it decoded while this stays
  /// [identical].
  Object? stored(String group);

  Future<void> update(String group, Map<String, dynamic> changes);

  /// Forgets everything [group] holds, as uninstalling an extension does.
  Future<void> remove(String group);

  /// Every extension-owned group, keyed by its bare `extension_<key>` name.
  Map<String, Map<String, dynamic>> extensionGroups();

  /// The groups' storage for [prefs] as the experiment stands, with
  /// [readMap] decoding a flat prefs key the way SettingsService does.
  /// Opening the layered one copies whatever flat values it has not seen;
  /// [SettingsGroups.ready] completes when that copy is persisted.
  static SettingsGroups open(SharedPreferences prefs, {required bool layered, required Map<String, dynamic> Function(String prefsKey) readMap}) {
    final flat = FlatSettingsGroups(prefs, readMap);
    return layered ? LayeredSettingsGroups.open(prefs, flat) : flat;
  }

  /// Completes once what opening wrote is persisted.
  Future<void> get ready => Future.value();
}

class FlatSettingsGroups extends SettingsGroups {
  final SharedPreferences _prefs;
  final Map<String, dynamic> Function(String prefsKey) _readMap;

  FlatSettingsGroups(this._prefs, this._readMap);

  @override
  Map<String, dynamic> group(String group) => {..._readMap('$_flatPrefix$group')};

  @override
  Object? stored(String group) => _prefs.get('$_flatPrefix$group');

  @override
  Future<void> update(String group, Map<String, dynamic> changes) => _prefs.setString('$_flatPrefix$group', jsonEncode({...this.group(group), ...changes}));

  /// With the experiment off, this also marks [group] forgotten in the
  /// record of what the layered store copied, so turning it on resets what
  /// the group holds there before copying whatever the flat store has by
  /// then: a reinstall writing the same values again would otherwise read
  /// as nothing changed.
  @override
  Future<void> remove(String group) {
    final record = LayeredSettingsGroups._decodeMap(_prefs.getString(settingsMigratedKey));
    return Future.wait([
      _prefs.remove('$_flatPrefix$group'),
      if (record != null && record[group] != null) _prefs.setString(settingsMigratedKey, jsonEncode({...record, group: null})),
    ]);
  }

  @override
  Map<String, Map<String, dynamic>> extensionGroups() => {
    for (final group in groupNames)
      if (group.startsWith(_extensionGroupPrefix)) group: this.group(group),
  };

  /// Every group the flat store holds.
  Iterable<String> get groupNames => [
    for (final prefsKey in _prefs.getKeys())
      if (prefsKey.startsWith(_flatPrefix)) prefsKey.substring(_flatPrefix.length),
  ];
}

/// The settings groups over the layered store: field `key` of `group` is the
/// setting `group.key`, at the levels [declarationFor] allows. A field
/// pinned local stays in the flat group, which this otherwise leaves exactly
/// as it was, so turning the experiment off returns to it.
class LayeredSettingsGroups extends SettingsGroups {
  final LayeredSettingsStore store;
  final SharedPreferences _prefs;
  final FlatSettingsGroups _flat;
  final Map<String, String> _encoded = {};
  @override
  final Future<void> ready;

  LayeredSettingsGroups._(this.store, this._prefs, this._flat, this.ready);

  /// Opens the store and copies in what it has not seen. Every copied value
  /// is in memory when this returns, so nothing reads a group half copied;
  /// [ready] waits for it to be persisted, and a write that fails is
  /// reported rather than taking the app's start down with it: the record of
  /// what was copied is not written, so the next start copies it again.
  factory LayeredSettingsGroups.open(SharedPreferences prefs, FlatSettingsGroups flat) {
    final pending = <Future<void>>[];
    String minted(String prefsKey) {
      final existing = prefs.getString(prefsKey);
      if (existing != null && existing.isNotEmpty) return existing;
      final id = uuidGenerator.v4();
      pending.add(prefs.setString(prefsKey, id));
      return id;
    }

    final store = LayeredSettingsStore.open(
      prefs,
      scopes: SettingScopes(deviceId: minted(settingsDeviceIdKey)),
      writerId: minted(settingsWriterIdKey),
    );
    final ready = _migrate(
      prefs,
      store,
      flat,
      Future.wait(pending),
    ).then<void>((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'settings:levels-migrate'));
    return LayeredSettingsGroups._(store, prefs, flat, ready);
  }

  /// Copies into [store] every flat value it has not seen (settings.md §6):
  /// a group never copied goes whole; a group changed since it was copied —
  /// an edit made with the experiment off — brings each changed field in as
  /// an edit made now, and resets one it no longer has. A group forgotten
  /// while the experiment was off — an extension uninstalled, and perhaps
  /// installed again — loses every field it holds here, then is copied as a
  /// new one. Each field lands where an edit of it would. A flat group that
  /// does not decode is left for a later copy, not read as one with no
  /// fields. The record of what was copied is written last, and only once
  /// [ids] are persisted: without them, the next start mints new ones and
  /// finds its device scope empty, with nothing left to copy into it.
  static Future<void> _migrate(SharedPreferences prefs, LayeredSettingsStore store, FlatSettingsGroups flat, Future<void> ids) async {
    final migrated = _decodeMap(prefs.getString(settingsMigratedKey)) ?? {};
    final record = {...migrated};
    final forgotten = {
      for (final MapEntry(key: group, :value) in migrated.entries)
        if (value == null || prefs.get('$_flatPrefix$group') == null) group,
    };
    // Applied before the copy below reads edit levels, and before its stamps.
    final writes = [for (final group in forgotten) store.resetWhere((setting) => setting.startsWith('$group.'))];
    record.removeWhere((group, _) => forgotten.contains(group));
    final byScope = <String, Map<String, Object?>>{};
    for (final group in flat.groupNames) {
      final raw = prefs.get('$_flatPrefix$group');
      if (!forgotten.contains(group) && migrated[group] == raw) continue;
      final current = raw is String ? _decodeMap(raw) : null;
      if (current == null) continue;
      final copied = !forgotten.contains(group) && migrated[group] is String ? _decodeMap(migrated[group] as String) : null;
      for (final key in {...current.keys, ...?copied?.keys}) {
        final declaration = declarationFor(group, key);
        if (declaration.local) continue;
        final had = copied != null && copied.containsKey(key);
        final has = current.containsKey(key);
        if (had && has && jsonEncode(copied[key]) == jsonEncode(current[key])) continue;
        final setting = '$group.$key';
        final scope = store.scopes.scopeFor(store.editLevel(setting, declaration))!;
        (byScope[scope] ??= {})[setting] = has ? current[key] : LayeredSettingsStore.reset;
      }
      record[group] = raw;
    }
    writes.add(store.writeScopes(byScope));
    await Future.wait([ids, ...writes]);
    if (record.length != migrated.length || record.entries.any((e) => migrated[e.key] != e.value)) {
      await prefs.setString(settingsMigratedKey, jsonEncode(record));
    }
  }

  /// [raw] as a map, or null when it is not one.
  static Map<String, dynamic>? _decodeMap(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      return switch (jsonDecode(raw)) {
        final Map<dynamic, dynamic> map => map.cast<String, dynamic>(),
        _ => null,
      };
    } on FormatException {
      return null;
    }
  }

  String _resolvedGroup(String group) => _encoded[group] ??= jsonEncode(_resolve(group));

  Map<String, dynamic> _resolve(String group) {
    final prefix = '$group.';
    final resolved = <String, dynamic>{
      for (final MapEntry(:key, :value) in _flat.group(group).entries)
        if (declarationFor(group, key).local) key: value,
    };
    for (final setting in store.keys) {
      if (!setting.startsWith(prefix)) continue;
      final key = setting.substring(prefix.length);
      final declaration = declarationFor(group, key);
      if (declaration.local) continue;
      final found = store.resolve(setting, declaration);
      if (found.level != null) resolved[key] = found.value;
    }
    return resolved;
  }

  @override
  Map<String, dynamic> group(String group) => (jsonDecode(_resolvedGroup(group)) as Map).cast<String, dynamic>();

  @override
  Object? stored(String group) => _resolvedGroup(group);

  /// Writes each field where a plain edit lands (settings.md §2.1): the
  /// level its value comes from, or its default level.
  @override
  Future<void> update(String group, Map<String, dynamic> changes) async {
    final local = <String, dynamic>{};
    final byScope = <String, Map<String, Object?>>{};
    for (final MapEntry(:key, :value) in changes.entries) {
      final declaration = declarationFor(group, key);
      if (declaration.local) {
        local[key] = value;
        continue;
      }
      final setting = '$group.$key';
      final scope = store.scopes.scopeFor(store.editLevel(setting, declaration))!;
      (byScope[scope] ??= {})[setting] = value;
    }
    _encoded.remove(group);
    try {
      // The store first: a leveled value JSON cannot hold fails there before
      // anything is written.
      await Future.wait([store.writeScopes(byScope), if (local.isNotEmpty) _flat.update(group, local)]);
    } finally {
      _encoded.remove(group);
    }
  }

  /// Resets every field of [group] at every level, and drops it from the
  /// flat store and from the record of what was copied, so turning the
  /// experiment off or on again does not bring it back.
  @override
  Future<void> remove(String group) async {
    final record = _decodeMap(_prefs.getString(settingsMigratedKey)) ?? {};
    _encoded.remove(group);
    try {
      await Future.wait([
        store.resetWhere((setting) => setting.startsWith('$group.')),
        _flat.remove(group),
        if (record.remove(group) != null) _prefs.setString(settingsMigratedKey, jsonEncode(record)),
      ]);
    } finally {
      _encoded.remove(group);
    }
  }

  @override
  Map<String, Map<String, dynamic>> extensionGroups() => {
    for (final group in {..._flat.groupNames, for (final setting in store.liveKeys) setting.split('.').first})
      if (group.startsWith(_extensionGroupPrefix)) group: this.group(group),
  };
}
