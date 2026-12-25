// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How the views are laid out: pane widths and dock arrangements
// (docs/design/layouts.md), one JSON map under a single prefs key. A mixin on
// SettingsService, like NetworkSettings, so readers keep the one service and
// the one ChangeNotifier.

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'extensions/extension_store_settings.dart' show renamedExtensionPanelId;

mixin LayoutSettings on ChangeNotifier {
  SharedPreferences get prefs;
  Map<String, dynamic> jsonMapPref(String key);

  static const layoutPrefsKey = 'layout';

  /// User-dragged pane widths (docs/design/layouts.md), keyed by
  /// `LayoutKeys` — one JSON map under a single prefs key, like
  /// `spottingFilters`. Callers own the defaults; a missing key returns
  /// null. Cached because layouts read this from build methods that rerun
  /// on every window-resize frame; only [setLayoutDimension] changes it.
  double? layoutDimension(String key) {
    final value = (_layoutCache ??= jsonMapPref(layoutPrefsKey))[key];
    return value is num ? value.toDouble() : null;
  }

  Future<void> setLayoutDimension(String key, double value) => setLayoutValues({key: value});

  /// A structured layout value (the dock-layout prototype's arrangement
  /// tree) riding in the same per-key layout map as the scalar dimensions.
  Map<String, dynamic>? layoutData(String key) {
    final value = (_layoutCache ??= jsonMapPref(layoutPrefsKey))[key];
    return value is Map<String, dynamic> ? value : null;
  }

  Future<void> setLayoutData(String key, Map<String, dynamic> value) => setLayoutValues({key: value});

  /// The one writer of the layout map, any number of keys per write: cache
  /// first (builds read it synchronously), then persist the map, then notify.
  Future<void> setLayoutValues(Map<String, Object> values) async {
    final updated = {...(_layoutCache ??= jsonMapPref(layoutPrefsKey)), ...values};
    _layoutCache = updated;
    await prefs.setString(layoutPrefsKey, jsonEncode(updated));
    notifyListeners();
  }

  Map<String, dynamic>? _layoutCache;

  /// The next read goes to the preferences, written from outside this service.
  @protected
  void forgetLayoutCache() => _layoutCache = null;

  /// Points every dock arrangement that names one of [from]'s panels at
  /// [to]'s, keys and values alike — so an extension replacing another
  /// (catalog SPEC §8.3 `redirects`) takes its place on screen rather than
  /// leaving a "missing panel" there. A move, not a copy: by now [from] is
  /// gone.
  Future<void> moveExtensionPanels({required String from, required String to}) async {
    Object? rename(Object? value) => switch (value) {
      String() => renamedExtensionPanelId(value, from: from, to: to) ?? value,
      // Typed as a decoded map is, which is what [layoutData] reads back.
      Map() => <String, dynamic>{for (final e in value.entries) '${rename(e.key)}': rename(e.value)},
      List() => <dynamic>[for (final item in value) rename(item)],
      _ => value,
    };
    final layout = _layoutCache ??= jsonMapPref(layoutPrefsKey);
    final moved = {
      for (final e in layout.entries)
        if (rename(e.value) case final Object value when jsonEncode(value) != jsonEncode(e.value)) e.key: value,
    };
    if (moved.isNotEmpty) await setLayoutValues(moved);
  }
}
