// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A theme as a document (docs/design/themes.md §7 and §8): what a theme file
// holds once its YAML or JSON is decoded, and how it becomes colors on top of
// the theme it extends. Plain Dart, as the resolver is.

import 'ham2k_theme.dart';
import 'theme_values.dart';

part 'theme_overrides.dart';

/// The top-level key that marks a theme document, and the format version it
/// carries. A reader refuses a version it does not know rather than guessing
/// at a shape that was never written for it.
const themeDocumentMarker = 'ham2k-theme';
const themeDocumentVersion = 1;

/// Why a document is not a theme this version can read. One with a bad token
/// in it is still a theme: that is a [ThemeProblem], and the theme draws.
enum ThemeDocumentProblem { notATheme, newerVersion, malformed }

class ThemeDocumentException implements Exception {
  const ThemeDocumentException(this.problem, this.detail);

  final ThemeDocumentProblem problem;

  /// In English, for the console: never the screen.
  final String detail;

  @override
  String toString() => '${problem.name}: $detail';
}

/// A theme's colors, in the mode it drew in, and what was wrong on the way to
/// them.
typedef ThemeResolution = ({ResolvedTheme theme, List<ThemeProblem> problems});

/// Finds a theme by its key; null where there is none. The built-in theme
/// needs no finding.
typedef ThemeLookup = ThemeDocument? Function(String key);

/// A theme document, read.
final class ThemeDocument {
  ThemeDocument._({
    required this.key,
    required this.name,
    required this.parent,
    required this.modes,
    required this.light,
    required this.dark,
    required this.problems,
  });

  /// What another theme's `extends` names this one by. Never the built-in
  /// theme's key. The document's own, or the id it was read under.
  final String key;

  /// What the operator picks it by.
  final String name;

  /// The key of the theme this one extends: the built-in one unless it says
  /// otherwise.
  final String parent;

  /// The modes this theme says it is made for; null where it does not say,
  /// and the theme it extends decides ([themeModesOf]).
  final Set<ColorMode>? modes;

  /// What the document sets, in each mode. A token it leaves out is as the
  /// theme extended has it.
  final Map<String, ThemeValue> light;
  final Map<String, ThemeValue> dark;

  /// What was wrong in the document itself: each one a token, or a field,
  /// left as if the document had not set it. What only shows once the theme
  /// is laid over the one it extends is in [resolveThemeDocument]'s problems.
  final List<ThemeProblem> problems;

  /// Reads [document], a decoded YAML or JSON map. Throws
  /// [ThemeDocumentException] for what is not a theme document of this
  /// version; anything wrong inside one is in [problems].
  ///
  /// Read under [id], the theme is held by that in place of its own key: an
  /// extension's theme, whose key is only the end of what it is found by.
  factory ThemeDocument.read(Object? document, {String? id}) {
    if (document is! Map) throw const ThemeDocumentException(ThemeDocumentProblem.notATheme, 'the document is not a map');
    final version = document[themeDocumentMarker];
    if (version is! int || version < 1) throw const ThemeDocumentException(ThemeDocumentProblem.notATheme, 'no "$themeDocumentMarker" version');
    if (version > themeDocumentVersion) throw ThemeDocumentException(ThemeDocumentProblem.newerVersion, 'format $version');
    final key = document['key'];
    if (key is! String || key.isEmpty) throw const ThemeDocumentException(ThemeDocumentProblem.malformed, 'no "key"');
    // A key is in the text of every problem the theme has.
    if (key.length > themeKeyMaxLength) throw const ThemeDocumentException(ThemeDocumentProblem.malformed, 'a "key" longer than $themeKeyMaxLength characters');
    // Two themes under one key are one theme to whatever keys a cache by it,
    // and nothing could extend this one: the chain stops at that key.
    if (key == ham2kThemeKey) throw const ThemeDocumentException(ThemeDocumentProblem.malformed, '"$ham2kThemeKey" is the built-in theme\'s key');
    final reader = _Reader('theme "$key"');
    // A key nobody reads is a misspelled one, and `colour:` would be a theme
    // that changes nothing and says nothing.
    for (final field in document.keys) {
      if (!_fields.contains(field)) reader.problems.add(ThemeProblem(ThemeProblemKind.badValue, 'theme "$key": ${_shown(field)} is not part of a theme'));
    }
    for (final block in const ['colors', 'light', 'dark']) {
      final entries = document[block];
      if (entries == null) continue;
      if (entries is! Map) {
        reader.problems.add(ThemeProblem(ThemeProblemKind.badValue, 'theme "$key": "$block" is not a map of tokens'));
        continue;
      }
      for (final entry in entries.entries) {
        reader.token(block, entry.key, entry.value);
      }
    }
    return ThemeDocument._(
      key: id ?? key,
      name: reader.name(document['name'], key),
      parent: reader.parent(document['extends']),
      modes: reader.modes(document['modes']),
      light: Map.unmodifiable(reader.light),
      dark: Map.unmodifiable(reader.dark),
      problems: List.unmodifiable(reader.problems),
    );
  }
}

/// The modes [document] is made for: the ones it lists, or else those of the
/// nearest theme it extends that lists any, or else both. A theme made for one
/// mode draws in it whatever mode the app is in.
///
/// Inherited, because a theme that extends a dark-only one and adds a color
/// has nothing for a light mode either.
Set<ColorMode> themeModesOf(ThemeDocument document, {ThemeLookup? parentOf}) {
  for (final theme in _chainOf(document, parentOf).themes) {
    if (theme.modes case final modes?) return modes;
  }
  return ColorMode.values.toSet();
}

/// The colors of [document] over the themes it extends, down to the built-in
/// one, in [mode] where the theme is made for it and in the mode it is made
/// for where it is not ([themeModesOf]). The theme returned says which.
///
/// Nothing in a theme stops it from drawing. Each theme in the chain is laid
/// over the one under it, and a token it cannot resolve there stays as the one
/// under it has it; a parent that is missing, or that extends back to this
/// theme, is skipped for the built-in one. Each is in the problems returned,
/// which are those of every mode the theme is made for and not only of the
/// one drawn: this document's own first, then those of the themes it extends,
/// nearest first.
ThemeResolution resolveThemeDocument(ThemeDocument document, ColorMode mode, {ThemeLookup? parentOf}) {
  final laid = _laidOut(document, mode, parentOf);
  // Strictly: every layer left a table that resolves.
  return (theme: resolveTheme(key: document.key, mode: laid.drawn, tokens: laid.tables[laid.drawn]!), problems: laid.problems);
}

/// [document]'s tokens over those of the themes it extends, as definitions
/// and not yet colors: a table for each mode it is made for, and which of
/// them it draws in when asked for [mode].
({Map<ColorMode, Map<String, ThemeValue>> tables, ColorMode drawn, List<ThemeProblem> problems}) _laidOut(
  ThemeDocument document,
  ColorMode mode,
  ThemeLookup? parentOf,
) {
  final chain = _chainOf(document, parentOf);
  final modes = themeModesOf(document, parentOf: parentOf);
  final drawn = modes.contains(mode) ? mode : modes.first;

  // What is wrong with a theme is the same whichever mode it is drawn in: a
  // cycle in its dark half is reported in light too, where nothing shows it.
  // So every mode the theme is made for is laid out, in the same order.
  final found = [
    for (final theme in chain.themes.reversed) [...theme.problems],
  ];
  final tables = <ColorMode, Map<String, ThemeValue>>{};
  for (final each in ColorMode.values.where(modes.contains)) {
    var tokens = ham2kThemeTokens;
    for (final (index, theme) in chain.themes.reversed.indexed) {
      final problems = <ThemeProblem>[];
      tokens = _laidOver(tokens, each == ColorMode.light ? theme.light : theme.dark, each, problems, key: theme.key);
      final known = {for (final problem in found[index]) problem.detail};
      found[index].addAll(problems.where((problem) => known.add(problem.detail)));
    }
    tables[each] = tokens;
  }
  return (tables: tables, drawn: drawn, problems: [...found.last, ?chain.broken, for (final problems in found.reversed.skip(1)) ...problems]);
}

/// [document] and the themes it extends, nearest first, as far as they can be
/// followed.
({List<ThemeDocument> themes, ThemeProblem? broken}) _chainOf(ThemeDocument document, ThemeLookup? parentOf) {
  final themes = [document];
  final seen = {document.key};
  var parent = document.parent;
  while (parent != ham2kThemeKey) {
    final next = seen.contains(parent) ? null : parentOf?.call(parent);
    if (next == null) {
      final why = seen.contains(parent) ? 'which extends it in turn' : 'which is not here';
      return (
        themes: themes,
        broken: ThemeProblem(ThemeProblemKind.unknownParent, 'theme "${document.key}": "${themes.last.key}" extends ${_shown(parent)}, $why'),
      );
    }
    themes.add(next);
    seen.add(parent);
    parent = next.parent;
  }
  return (themes: themes, broken: null);
}

/// [under], which resolves, with what a theme or an override sets for [mode]
/// ([layer]) laid over it: a table that resolves too. A token of the layer's
/// that cannot be resolved there is taken back out, so it stays as [under]
/// has it, and what was wrong with it joins [problems], told of the theme
/// [key] or of [label].
Map<String, ThemeValue> _laidOver(
  Map<String, ThemeValue> under,
  Map<String, ThemeValue> layer,
  ColorMode mode,
  List<ThemeProblem> problems, {
  required String key,
  String? label,
}) {
  final set = {...layer};
  while (true) {
    final tokens = {...under};
    // A hue whose base the theme sets gets the steps it does not set derived
    // from that base: the steps under it belong to the base under it, and a
    // red theme would keep the blue's lighter steps.
    final derived = <String>{};
    for (final hue in themeHues) {
      if (!set.containsKey(hue)) continue;
      for (final step in HueStep.values) {
        final name = '$hue${step.suffix}';
        if (set.containsKey(name)) continue;
        tokens[name] = ThemeStep(ThemeRef(hue), step);
        derived.add(name);
      }
    }
    tokens.addAll(set);

    // A derived step that a base is itself made from, its own or another
    // hue's, would be a cycle nobody wrote: `primary: primaryLighter` means
    // the lighter step there was. Such a step keeps the color it had under
    // this theme. All of them are found before any is changed, so that the
    // answer does not depend on the order of the hues.
    final kept = <String>{};
    for (final hue in themeHues) {
      final base = set[hue];
      if (base == null) continue;
      final madeFrom = themeReferences(base, mode, tokens);
      if (!madeFrom.contains(hue)) continue;
      kept.addAll(madeFrom.where((name) => derived.contains(name) && themeReferences(tokens[name]!, mode, tokens).contains(hue)));
    }
    if (kept.isNotEmpty) {
      final was = resolveTheme(key: key, mode: mode, tokens: under);
      for (final name in kept) {
        tokens[name] = ThemeLiteral(was[name]);
      }
    }
    final faults = tryResolveTheme(key: key, mode: mode, tokens: tokens, label: label).faults;
    if (faults.isEmpty) return tokens;

    // Taking a failed base out also takes its derived steps back to what was
    // under them, on the next turn.
    final before = set.length;
    for (final fault in faults) {
      problems.add(fault.problem);
      fault.tokens.forEach(set.remove);
    }
    // Every fault has one of the theme's own tokens in it, since [under]
    // resolves without them. Were one ever not to, this would never end.
    if (set.length == before) set.clear();
  }
}

/// The longest a theme's `key` may be.
const themeKeyMaxLength = 64;

/// The longest an override's `theme` may be: an extension's theme is named
/// by an id, which has its key at the end and is longer than one.
const themeIdMaxLength = 200;

/// What a theme document has at its top (themes.md §8).
const _fields = [themeDocumentMarker, 'key', 'name', 'extends', 'modes', 'colors', 'light', 'dark'];

/// The keys a manipulation takes, in the order they apply (themes.md §7).
const _operations = ['mix', 'lighten', 'darken', 'saturate', 'desaturate', 'alpha'];

/// [raw] as a problem's text can hold it. Never the whole of it: a value from
/// a file can be nested without end, or be megabytes of text.
String _shown(Object? raw) => switch (raw) {
  String() when raw.length > 40 => '"${raw.substring(0, 40)}…"',
  String() => '"$raw"',
  num() || bool() || null => '$raw',
  List() => 'a list',
  Map() => 'a map',
  _ => 'a value',
};

/// What stops one value from being read. The token it belongs to stays unset.
class _BadValue implements Exception {
  _BadValue(this.why, {this.kind = ThemeProblemKind.badValue});

  final String why;
  final ThemeProblemKind kind;
}

class _Reader {
  _Reader(this.label, {this.inherited});

  /// What a problem's text calls the document: `theme "amber"`.
  final String label;

  /// What a manipulation with no `from` is one of: in an override, the color
  /// the token has under it (themes.md §7). Null in a theme, which names its
  /// `from`.
  final ThemeValue? inherited;
  final light = <String, ThemeValue>{};
  final dark = <String, ThemeValue>{};
  final problems = <ThemeProblem>[];

  /// A value nested deeper than this is no theme anybody wrote.
  static const _maxDepth = 8;

  /// [raw] as a theme's name, or [key] where it is none.
  String name(Object? raw, String key) {
    if (raw is String && raw.isNotEmpty) return raw;
    if (raw != null) problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "name" is ${_shown(raw)}, which is not a name'));
    return key;
  }

  String parent(Object? raw) {
    if (raw is String && raw.isNotEmpty) return raw;
    if (raw != null) problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "extends" is ${_shown(raw)}, which is not a theme\'s key'));
    return ham2kThemeKey;
  }

  Set<ColorMode>? modes(Object? raw) {
    if (raw == null) return null;
    final modes = {
      if (raw is List)
        for (final mode in ColorMode.values)
          if (raw.contains(mode.name)) mode,
    };
    if (raw is! List) {
      problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "modes" is ${_shown(raw)}, which is not a list of "light" and "dark"'));
    } else if (modes.isEmpty || raw.length != modes.length) {
      problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "modes" lists something other than "light" and "dark", once each'));
    }
    return modes.isEmpty ? null : Set.unmodifiable(modes);
  }

  /// One entry of [block]: `colors` sets both modes, and a value there that
  /// names only one mode sets only that one.
  void token(String block, Object? name, Object? raw) {
    if (name is! String || !ham2kThemeTokens.containsKey(name)) {
      problems.add(ThemeProblem(ThemeProblemKind.unknownToken, '$label: ${_shown(name)} in "$block" is not a token', token: name is String ? name : null));
      return;
    }
    try {
      if (block == 'colors' && raw is Map && (raw.containsKey('light') || raw.containsKey('dark'))) {
        _only(raw, const ['light', 'dark']);
        // Read both before setting either: a bad half leaves the whole entry out.
        final lightValue = raw.containsKey('light') ? _value(raw['light'], 1, byMode: false) : null;
        final darkValue = raw.containsKey('dark') ? _value(raw['dark'], 1, byMode: false) : null;
        if (lightValue != null) light[name] = lightValue;
        if (darkValue != null) dark[name] = darkValue;
        return;
      }
      // A value for each mode belongs in `colors`: in a mode's own block,
      // half of it could never be drawn.
      final value = _value(raw, 0, byMode: block == 'colors');
      if (block != 'dark') light[name] = value;
      if (block != 'light') dark[name] = value;
    } on _BadValue catch (bad) {
      problems.add(ThemeProblem(bad.kind, '$label: "$name" in "$block" ${bad.why}', token: name));
    }
  }

  ThemeValue _value(Object? raw, int depth, {bool byMode = true}) {
    if (depth > _maxDepth) throw _BadValue('is nested too deeply');
    if (raw is String) {
      if (raw.startsWith('#')) {
        final argb = parseHexColor(raw);
        if (argb == null) throw _BadValue('is ${_shown(raw)}, which is not #RRGGBB or #AARRGGBB');
        return ThemeLiteral(argb);
      }
      // Here and not when the theme is resolved, which is one mode at a time:
      // a misspelled name in the dark half would say nothing until dark.
      if (!ham2kThemeTokens.containsKey(raw)) throw _BadValue('refers to ${_shown(raw)}, which is not a token', kind: ThemeProblemKind.undefinedReference);
      return ThemeRef(raw);
    }
    // In YAML an unquoted `#0A0000` starts a comment, and the token has no value.
    if (raw == null) throw _BadValue('has no value: a color is written in quotes, "#RRGGBB"');
    if (raw is! Map) throw _BadValue('is ${_shown(raw)}, which is not a color, a token or a map');
    if (raw.containsKey('light') || raw.containsKey('dark')) {
      if (!byMode) throw _BadValue('names a mode inside a mode');
      _only(raw, const ['light', 'dark']);
      if (!raw.containsKey('light') || !raw.containsKey('dark')) throw _BadValue('names one mode where it needs both');
      return ThemeByMode(light: _value(raw['light'], depth + 1, byMode: false), dark: _value(raw['dark'], depth + 1, byMode: false));
    }
    _only(raw, const ['from', ..._operations]);
    if (!raw.containsKey('from')) {
      if (inherited == null) throw _BadValue('has no "from"');
      // Nothing done to the color that was there is no value: read as one,
      // it would hold the token at that color and say nothing of it.
      if (raw.isEmpty) throw _BadValue('names no "from" and no operation');
    }
    var value = raw.containsKey('from') ? _value(raw['from'], depth + 1, byMode: byMode) : inherited!;
    for (final operation in _operations) {
      if (!raw.containsKey(operation)) continue;
      final argument = raw[operation];
      if (operation == 'mix') {
        if (argument is! List || argument.length != 2) throw _BadValue('has a "mix" that is not [value, amount]');
        value = ThemeMix(value, _value(argument[0], depth + 1, byMode: byMode), _amount(operation, argument[1]));
        continue;
      }
      final amount = _amount(operation, argument);
      value = switch (operation) {
        'lighten' => ThemeLightness(value, amount),
        'darken' => ThemeLightness(value, -amount),
        'saturate' => ThemeChroma(value, 1 + amount),
        'desaturate' => ThemeChroma(value, 1 - amount),
        _ => ThemeAlpha(value, amount),
      };
    }
    return value;
  }

  double _amount(String operation, Object? raw) {
    if (raw is! num || !(raw >= 0 && raw <= 1)) throw _BadValue('has a "$operation" of ${_shown(raw)}, which is not between 0 and 1');
    return raw.toDouble();
  }

  /// A key nobody reads is a misspelled one, and reading past it would draw
  /// the value without the change its author asked for.
  void _only(Map<dynamic, dynamic> map, List<String> keys) {
    for (final key in map.keys) {
      if (!keys.contains(key)) throw _BadValue('has ${_shown(key)}, which is not one of ${keys.join(', ')}');
    }
  }
}
