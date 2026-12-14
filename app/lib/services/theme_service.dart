// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes there are, the one selected, and the app's theme built from it
// (docs/design/themes.md §8, §9). The built-in theme ships with the app;
// extensions offer more, the two that come with the app among them
// (offered_themes.dart); the operator's own are kept in the `general`
// settings group, so they follow the account, while the one selected is each
// device's.

import 'dart:async';
import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../config/experiments.dart' show kThemesExperiment;
import 'sets/offered_themes.dart';
import 'sets/set_tree.dart' show isOfferedSetId;
import 'settings_service.dart';

/// A theme as a list shows it: [ownerName] is the extension that offers it,
/// null for the built-in theme and the operator's own.
typedef ThemeSummary = ({String key, String name, String? ownerName});

/// Where in the app a theme is drawn: the overrides that reach it, each as a
/// layout keeps it (themes.md §8), with its Theme Mode option as its `mode`.
final class ThemePlace {
  ThemePlace({this.view, this.layout, this.pane, this.overView = const [], this.overLayout = const [], this.overPane = const []});

  /// What is in no view, and any place no override reaches.
  static final app = ThemePlace();

  /// The view's, for every layout of it; the one layout's; one pane's.
  final Map<String, dynamic>? view, layout, pane;

  /// The layers extensions lay over the operator's view, layout and pane
  /// (`host.themes.override`), each over the operator's at its scope and
  /// under the next scope in.
  final List<Map<String, dynamic>> overView, overLayout, overPane;

  // A layout file is YAML, which holds what JSON does not (`.nan`): the key
  // is made in a build, where a throw is a view that does not open.
  late final String _key = jsonEncode([view, overView, layout, overLayout, pane, overPane], toEncodable: (value) => '$value');

  @override
  bool operator ==(Object other) => other is ThemePlace && other._key == _key;

  @override
  int get hashCode => _key.hashCode;
}

class ThemeService {
  ThemeService(this.settings);

  final SettingsService settings;

  static const builtInKey = ham2kThemeKey;

  /// The fields of the `general` group: the key of the theme selected, and
  /// the operator's theme documents, each as its file decodes. Not `theme`,
  /// which is a name Theme Mode answers to in a typed command and in an
  /// extension's `updateSetting`.
  static const selectedField = 'colorTheme';
  static const storedField = 'themes';

  /// The prefs entry holding the selected theme's resolved colors.
  static const cachePrefsKey = 'themeCache';

  /// The bare keys a stored selection, override or `extends` may name a
  /// theme that came with the app by, with its id: without this a stored
  /// `night-ops` is a theme nothing has. One of the operator's own
  /// under such a key is found first. High Contrast is offered no longer and
  /// keeps its entry: a pick of it stored either way draws from the colors
  /// kept, and an import never takes its key to be put in use by that pick.
  static const _formerKeys = {'night-ops': 'ext:sample-themes:night-ops', 'high-contrast': 'ext:sample-themes:high-contrast'};

  /// [key] as the lists have it: the id of the theme a former key names.
  String keyOf(String key) => _themes.keyOf(key);

  bool get enabled => settings.experimentEnabled(kThemesExperiment);

  /// What the `general` group held, the themes offered, and whether themes
  /// were on, when [_read] was read from them.
  Object? _readFrom;
  OfferedThemes? _readOffered;
  bool? _readEnabled;
  _Themes? _read;

  /// Read again only when the group or the offered themes are written: every
  /// reader below is on the path of the app's root rebuild.
  _Themes get _themes {
    final stored = settings.storedSettingsGroup(SettingsService.generalGroup);
    final offered = settings.offeredThemes;
    final enabled = this.enabled;
    final read = _read;
    if (read != null && stored == _readFrom && identical(offered, _readOffered) && enabled == _readEnabled) return read;
    _readFrom = stored;
    _readOffered = offered;
    _readEnabled = enabled;
    final themes = _read = _Themes.read(settings.settingsGroup(SettingsService.generalGroup), offered, enabled: enabled);
    _keep(themes);
    return themes;
  }

  /// The operator's themes, each as its file decodes, in the order kept.
  List<Map<String, dynamic>> get storedDocuments => _themes.raw;

  /// Whether [key] is one of the operator's own, and so theirs to change.
  bool isOwn(String key) => _themes.own.containsKey(key);

  /// The themes extensions offer. Never renamed, changed or deleted: the
  /// operator exports one and imports what they make of it.
  List<OfferedTheme> get offered => _themes.offered.themes;

  /// The theme [key] names: one of the operator's or an extension's. Null
  /// for the built-in theme, which is no document, and for a key nothing has.
  ThemeDocument? documentOf(String key) => _themes.documentOf(key);

  /// Every theme, the built-in one first, then the extensions', then the
  /// operator's.
  List<ThemeSummary> get all {
    final themes = _themes;
    return [
      (key: builtInKey, name: t.themes.builtIn, ownerName: null),
      for (final theme in themes.offered.themes) (key: theme.id, name: themes.offered.documents[theme.id]!.name, ownerName: theme.ownerName),
      for (final theme in themes.own.values) (key: theme.key, name: theme.name, ownerName: null),
    ];
  }

  /// The key of the theme in use: the built-in one while themes are off.
  String get selected => _themes.selected;

  Future<void> select(String key) => settings.setSettingValue(SettingsService.generalGroup, selectedField, key);

  /// Replaces the operator's themes, and the one in use where [selected] says.
  /// What is stored and this version cannot read stays stored: the list
  /// follows the account, and a newer version on another device reads it.
  Future<void> setStored(List<Map<String, dynamic>> documents, {String? selected}) => settings.updateSettingsGroup(SettingsService.generalGroup, {
    storedField: [...documents, ..._themes.unread],
    selectedField: ?selected,
  });

  /// [wanted], or [wanted] with a number after it, as no theme's key yet.
  /// Never a former key: a selection or an override stored under one names
  /// the theme that comes with the app, and a new theme of the operator's
  /// under it would be put in use by being imported.
  String uniqueKey(String wanted) {
    final taken = {builtInKey, ..._formerKeys.keys, ..._themes.own.keys};
    var key = wanted;
    for (var suffix = 2; taken.contains(key); suffix++) {
      // Within what a key may be: a longer one is stored and never read back.
      final number = '-$suffix';
      key = '${wanted.substring(0, wanted.length.clamp(0, themeKeyMaxLength - number.length))}$number';
    }
    return key;
  }

  /// What a list calls theme [key] where it has no document: the name kept
  /// with the colors of the theme in use, or else its key — an extension's
  /// without the id around it, which is nothing an operator reads.
  String missingName(String key) {
    final cache = settings.jsonMapPref(cachePrefsKey);
    if (cache['key'] == keyOf(key) && cache['name'] is String) return cache['name'] as String;
    return isOfferedSetId(key) ? key.substring(key.lastIndexOf(':') + 1) : key;
  }

  /// Whether the theme in use is one this device has no document for: not
  /// synced here yet, or deleted elsewhere. It draws from the colors kept the
  /// last time it was resolved, or as the built-in theme where none were.
  bool get selectedIsMissing => selected != builtInKey && documentOf(selected) == null;

  /// The modes the theme in use is made for. A theme made for one draws in
  /// it whatever Theme Mode says.
  Set<ColorMode> get modes {
    final themes = _themes;
    if (themes.selected == builtInKey) return ColorMode.values.toSet();
    final document = themes.documentOf(themes.selected);
    if (document != null) return themeModesOf(document, parentOf: themes.documentOf);
    final kept = _kept(themes.selected);
    return {
      for (final mode in ColorMode.values)
        if (kept == null || kept.containsKey(mode.name)) mode,
    };
  }

  /// Theme Mode as the app draws it: the mode of a theme made for one,
  /// whatever the setting says.
  ThemeMode get themeMode {
    final modes = this.modes;
    if (modes.length != 1) return settings.themeMode;
    return ThemeMode.values.byName(modes.single.name);
  }

  /// What is wrong in theme [key] and the themes it extends, in English as a
  /// theme's author reads it.
  List<String> problemsOf(String key) {
    final themes = _themes;
    final document = themes.documentOf(key);
    if (document == null) return const [];
    return themes.problems[key] ??= [
      for (final problem in resolveThemeDocument(document, ColorMode.light, parentOf: themes.documentOf).problems) problem.detail,
    ];
  }

  /// What is wrong in [override], an override as a layout keeps it, in
  /// English as its author reads it: what cannot be read in it, and what it
  /// does to the theme in use that the theme cannot take.
  List<String> overrideProblems(Map<String, dynamic> override) {
    final themes = _themes;
    final read = ThemeOverride.read('', override);
    final kept = _keptThemes(themes);
    // The theme in use not being here is the picker's to say.
    final theme = themes.selected == builtInKey || themes.documentOf(themes.selected) != null || kept.isNotEmpty ? themes.selected : builtInKey;
    const label = 'override "": ';
    return <String>{
      for (final problem in [
        ...read.problems,
        ...resolveThemeScope(theme: theme, mode: ColorMode.light, chain: [read], themeOf: themes.documentOf, kept: kept).problems,
      ])
        problem.detail.startsWith(label) ? problem.detail.substring(label.length) : problem.detail,
    }.toList();
  }

  /// The app's mode where [context] is: Theme Mode, or the system's under it.
  /// Not the brightness of the theme around [context], which a scope further
  /// out may have set.
  Brightness brightnessOf(BuildContext context) => switch (themeMode) {
    ThemeMode.light => Brightness.light,
    ThemeMode.dark => Brightness.dark,
    ThemeMode.system => MediaQuery.platformBrightnessOf(context),
  };

  /// The app's mode with no context to ask: Theme Mode, or the system's
  /// under it.
  Brightness get brightness => switch (themeMode) {
    ThemeMode.light => Brightness.light,
    ThemeMode.dark => Brightness.dark,
    ThemeMode.system => WidgetsBinding.instance.platformDispatcher.platformBrightness,
  };

  /// The app's own theme in [brightness].
  ThemeData themeFor(Brightness brightness) => themeAt(ThemePlace.app, brightness);

  /// The theme [place] draws in while the app is in [brightness]: the theme
  /// in use, under the overrides that reach the place (themes.md §8). The
  /// identical instance for as long as its colors are the same, since a new
  /// one on a rebuild starts a theme animation across everything under it.
  ThemeData themeAt(ThemePlace place, Brightness brightness) {
    // With themes off a layout's overrides are kept and not drawn.
    if (!enabled) place = ThemePlace.app;
    final themes = _themes;
    final built = themes.built[(place, brightness)];
    if (built != null) return built;
    // A layout being edited is a new place at every change.
    if (themes.built.length >= _builtLimit) themes.built.clear();
    return themes.built[(place, brightness)] = _build(_resolveAt(themes, place, ColorMode.values.byName(brightness.name)));
  }

  ThemeData _build(ResolvedTheme resolved) {
    // The built-in theme's own instance, which is every build's with themes
    // off.
    if (resolved == ham2kTheme(resolved.mode)) return buildHaLoTheme(Brightness.values.byName(resolved.mode.name));
    final built = _built[resolved];
    if (built != null) return built;
    if (_built.length >= _builtLimit) _built.clear();
    return _built[resolved] = buildHaLoThemeFrom(HaloTokens(resolved));
  }

  /// More than a layout's panes each in a theme of their own, in both modes.
  static const _builtLimit = 48;
  final _built = <ResolvedTheme, ThemeData>{};

  ResolvedTheme _resolveAt(_Themes themes, ThemePlace place, ColorMode mode) => resolveThemeScope(
    theme: themes.selected,
    mode: mode,
    chain: [
      if (place.view case final view?) ThemeOverride.read('view', view),
      for (final layer in place.overView) ThemeOverride.read('extension view', layer),
      if (place.layout case final layout?) ThemeOverride.read('layout', layout),
      for (final layer in place.overLayout) ThemeOverride.read('extension layout', layer),
      if (place.pane case final pane?) ThemeOverride.read('pane', pane),
      for (final layer in place.overPane) ThemeOverride.read('extension pane', layer),
    ],
    themeOf: themes.documentOf,
    kept: _keptThemes(themes),
  ).theme;

  /// The theme in use as it was last resolved, where its document is not
  /// here; none where it is, or where nothing was kept.
  Map<ColorMode, ResolvedTheme> _keptThemes(_Themes themes) => themes.kept ??= () {
    if (themes.selected == builtInKey || themes.documentOf(themes.selected) != null) return const <ColorMode, ResolvedTheme>{};
    final kept = _kept(themes.selected);
    return {
      for (final mode in ColorMode.values)
        if (kept?[mode.name] case final Map<dynamic, dynamic> colors)
          mode: ResolvedTheme.kept(ham2kTheme(mode), key: themes.selected, colors: colors.cast<String, Object?>()),
    };
  }();

  /// The colors kept for theme [key], by mode name; null where none are.
  Map<String, dynamic>? _kept(String key) {
    final cache = settings.jsonMapPref(cachePrefsKey);
    if (cache['key'] != key && _formerKeys[cache['key']] != key) return null;
    final colors = cache['colors'];
    return colors is Map && colors.isNotEmpty ? colors.cast<String, dynamic>() : null;
  }

  /// Keeps the colors of the theme in use, so that it still draws where its
  /// document is not there (themes.md §9). Written after the read that found
  /// them changed, never within it: a prefs write notifies the listeners that
  /// are in the middle of rebuilding.
  void _keep(_Themes themes) {
    if (themes.selected == builtInKey) return;
    final document = themes.documentOf(themes.selected);
    if (document == null) return;
    final cache = <String, dynamic>{
      'key': themes.selected,
      'name': document.name,
      'colors': {
        for (final mode in themeModesOf(document, parentOf: themes.documentOf))
          mode.name: resolveThemeDocument(document, mode, parentOf: themes.documentOf).theme.colors,
      },
    };
    if (jsonEncode(cache) == jsonEncode(settings.jsonMapPref(cachePrefsKey))) return;
    unawaited(Future(() => settings.setJsonMapPref(cachePrefsKey, cache)));
  }
}

/// The themes as one read of the `general` group found them.
class _Themes {
  _Themes._(this.raw, this.unread, this.own, this.offered, this.selected);

  factory _Themes.read(Map<String, dynamic> general, OfferedThemes offered, {required bool enabled}) {
    final raw = <Map<String, dynamic>>[];
    final unread = <dynamic>[];
    final own = <String, ThemeDocument>{};
    if (general[ThemeService.storedField] case final List<dynamic> stored) {
      for (final entry in stored) {
        final ThemeDocument document;
        try {
          document = ThemeDocument.read(entry);
        } on ThemeDocumentException {
          // One a newer version of the app wrote, and synced here.
          unread.add(entry);
          continue;
        }
        // Two under one key are one theme to anything that extends it.
        if (own.containsKey(document.key)) continue;
        raw.add((entry as Map).cast<String, dynamic>());
        own[document.key] = document;
      }
    }
    final selected = general[ThemeService.selectedField];
    return _Themes._(
      List.unmodifiable(raw),
      List.unmodifiable(unread),
      own,
      offered,
      enabled && selected is String && selected.isNotEmpty
          ? (own.containsKey(selected) ? selected : ThemeService._formerKeys[selected] ?? selected)
          : ThemeService.builtInKey,
    );
  }

  String keyOf(String key) => own.containsKey(key) ? key : ThemeService._formerKeys[key] ?? key;

  final List<Map<String, dynamic>> raw;

  /// What is stored among the themes and is none this version reads.
  final List<dynamic> unread;
  final Map<String, ThemeDocument> own;
  final OfferedThemes offered;
  final String selected;

  final problems = <String, List<String>>{};
  Map<ColorMode, ResolvedTheme>? kept;
  final built = <(ThemePlace, Brightness), ThemeData>{};

  ThemeDocument? documentOf(String key) => own[key] ?? offered.documents[keyOf(key)];
}
