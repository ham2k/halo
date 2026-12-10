// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes there are, the one selected, and the app's theme built from it
// (docs/design/themes.md §8, §9). The built-in theme and the samples ship
// with the app; the operator's own are kept in the `general` settings group,
// so they follow the account, while the one selected is each device's.

import 'dart:async';
import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../config/experiments.dart' show kThemesExperiment;
import 'settings_service.dart';

/// A theme as a list shows it.
typedef ThemeSummary = ({String key, String name});

/// Where in the app a theme is drawn: the overrides that reach it, each as a
/// layout keeps it (themes.md §8), with its Theme Mode option as its `mode`.
final class ThemePlace {
  ThemePlace({this.view, this.layout, this.pane});

  /// What is in no view, and any place no override reaches.
  static final app = ThemePlace();

  /// The view's, for every layout of it; the one layout's; one pane's.
  final Map<String, dynamic>? view, layout, pane;

  // A layout file is YAML, which holds what JSON does not (`.nan`): the key
  // is made in a build, where a throw is a view that does not open.
  late final String _key = jsonEncode([view, layout, pane], toEncodable: (value) => '$value');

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

  /// The themes that ship beside the built-in one. Never renamed, changed or
  /// deleted: the operator exports one and imports what they make of it.
  static final List<ThemeDocument> samples = List.unmodifiable([for (final document in sampleThemeDocuments) ThemeDocument.read(document)]);

  static bool isSample(String key) => samples.any((sample) => sample.key == key);

  /// A sample as its file decodes, for an export of it.
  static Map<String, dynamic>? sampleDocument(String key) {
    for (final document in sampleThemeDocuments) {
      if (document['key'] == key) return (jsonDecode(jsonEncode(document)) as Map).cast<String, dynamic>();
    }
    return null;
  }

  bool get enabled => settings.experimentEnabled(kThemesExperiment);

  /// What the `general` group held, and whether themes were on, when [_read]
  /// was read from it.
  Object? _readFrom;
  bool? _readEnabled;
  _Themes? _read;

  /// Read again only when the group is written: every reader below is on the
  /// path of the app's root rebuild.
  _Themes get _themes {
    final stored = settings.storedSettingsGroup(SettingsService.generalGroup);
    final enabled = this.enabled;
    final read = _read;
    if (read != null && stored == _readFrom && enabled == _readEnabled) return read;
    _readFrom = stored;
    _readEnabled = enabled;
    final themes = _read = _Themes.read(settings.settingsGroup(SettingsService.generalGroup), enabled: enabled);
    _keep(themes);
    return themes;
  }

  /// The operator's themes, each as its file decodes, in the order kept.
  List<Map<String, dynamic>> get storedDocuments => _themes.raw;

  /// Whether [key] is one of the operator's own, and so theirs to change.
  bool isOwn(String key) => _themes.own.containsKey(key);

  /// The theme [key] names: a sample or one of the operator's. Null for the
  /// built-in theme, which is no document, and for a key nothing has.
  ThemeDocument? documentOf(String key) => _themes.documentOf(key);

  /// Every theme, the built-in one first, then the samples, then the
  /// operator's.
  List<ThemeSummary> get all => [
    (key: builtInKey, name: t.themes.builtIn),
    for (final sample in samples) (key: sample.key, name: _sampleName(sample)),
    for (final theme in _themes.own.values) (key: theme.key, name: theme.name),
  ];

  static String _sampleName(ThemeDocument sample) => switch (sample.key) {
    'night-ops' => t.themes.nightOps,
    'high-contrast' => t.themes.highContrast,
    _ => sample.name,
  };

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
  String uniqueKey(String wanted) {
    final taken = {builtInKey, for (final sample in samples) sample.key, ..._themes.own.keys};
    var key = wanted;
    for (var suffix = 2; taken.contains(key); suffix++) {
      // Within what a key may be: a longer one is stored and never read back.
      final number = '-$suffix';
      key = '${wanted.substring(0, wanted.length.clamp(0, themeKeyMaxLength - number.length))}$number';
    }
    return key;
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
      if (place.layout case final layout?) ThemeOverride.read('layout', layout),
      if (place.pane case final pane?) ThemeOverride.read('pane', pane),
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
    if (cache['key'] != key) return null;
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
  _Themes._(this.raw, this.unread, this.own, this.selected);

  factory _Themes.read(Map<String, dynamic> general, {required bool enabled}) {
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
        // A sample's key stays the sample's, and two under one key are one
        // theme to anything that extends it.
        if (ThemeService.isSample(document.key) || own.containsKey(document.key)) continue;
        raw.add((entry as Map).cast<String, dynamic>());
        own[document.key] = document;
      }
    }
    final selected = general[ThemeService.selectedField];
    return _Themes._(
      List.unmodifiable(raw),
      List.unmodifiable(unread),
      own,
      enabled && selected is String && selected.isNotEmpty ? selected : ThemeService.builtInKey,
    );
  }

  final List<Map<String, dynamic>> raw;

  /// What is stored among the themes and is none this version reads.
  final List<dynamic> unread;
  final Map<String, ThemeDocument> own;
  final String selected;

  final problems = <String, List<String>>{};
  Map<ColorMode, ResolvedTheme>? kept;
  final built = <(ThemePlace, Brightness), ThemeData>{};

  ThemeDocument? documentOf(String key) {
    for (final sample in ThemeService.samples) {
      if (sample.key == key) return sample;
    }
    return own[key];
  }
}
