// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Overrides (docs/design/themes.md §8): partial themes attached to scopes,
// and how a scope's colors come out of the theme, the mode and the overrides
// that reach it. A part of theme_document.dart: an override's values are read
// and laid over what is under them by what reads and lays a theme.

part of 'theme_document.dart';

/// What an override has.
const _overrideFields = ['theme', 'mode', 'colors', 'adjust'];

/// In a value read from an override, where the color it finds goes: what a
/// manipulation with no `from` is made from. No token has an empty name, so
/// no document can write it.
const _inherited = ThemeRef('');

bool _isInherited(ThemeRef ref) => ref.token.isEmpty;

/// A partial theme attached to one scope.
final class ThemeOverride {
  ThemeOverride._(this.scope, this.theme, this.mode, this._light, this._dark, this._adjust, this.problems);

  /// Reads the override of [scope] from [raw], a decoded YAML or JSON map
  /// with any of `theme`, `mode`, `colors` and `adjust`. Never throws:
  /// anything wrong in it is in [problems], and costs that field or token.
  /// Nothing of [raw] is kept: what becomes of it afterwards changes nothing
  /// here.
  factory ThemeOverride.read(String scope, Object? raw) => _readOverride(scope, raw);

  /// What it is the override of, as a problem's text names it: `view`,
  /// `pane`.
  final String scope;

  /// What was wrong in what it was read from: each one a field or a token
  /// left as if it had not been set. What only shows once the override is
  /// laid over a theme is in [resolveThemeScope]'s problems.
  final List<ThemeProblem> problems;

  /// The key of the theme this scope draws in, where it names one.
  final String? theme;

  /// The mode this scope draws in, where it names one.
  final ColorMode? mode;

  /// The values it sets for each mode, by token, with [_inherited] where one
  /// is made from the color it finds.
  final Map<String, ThemeValue> _light, _dark;

  /// What it adjusts in bulk, the broadest pattern first.
  final List<_Adjust> _adjust;

  /// What a problem's text calls it. A key in a file can be any length.
  String get _label => 'override ${_shown(scope)}';

  /// Whether it changes nothing: no theme, no mode and no color, laid over
  /// any scope, leaves it as it was.
  bool get setsNothing => theme == null && mode == null && !_setsColors;

  /// Whether it changes any color: one that only names a theme or a mode
  /// leaves the tokens as they are.
  bool get _setsColors => _light.isNotEmpty || _dark.isNotEmpty || _adjust.isNotEmpty;
}

/// One entry of an override's `adjust`: the tokens [pattern] names, each put
/// through [made].
final class _Adjust {
  _Adjust(this.pattern, this.made);

  /// A token's name, or the start of several followed by `*`.
  final String pattern;

  /// The manipulation, of [_inherited].
  final ThemeValue made;

  bool get _isPrefix => pattern.endsWith('*');

  bool matches(String token) => _names(pattern, token);

  /// Broadest first, a name after every prefix, and the same order whatever
  /// order the document has them in.
  static int broadestFirst(_Adjust a, _Adjust b) {
    if (a._isPrefix != b._isPrefix) return a._isPrefix ? -1 : 1;
    final byLength = a.pattern.length.compareTo(b.pattern.length);
    return byLength != 0 ? byLength : a.pattern.compareTo(b.pattern);
  }
}

/// Whether [pattern], a token's name or the start of several followed by
/// `*`, names [token].
bool _names(String pattern, String token) => pattern.endsWith('*') ? token.startsWith(pattern.substring(0, pattern.length - 1)) : token == pattern;

ThemeOverride _readOverride(String scope, Object? raw) {
  final label = 'override ${_shown(scope)}';
  final problems = <ThemeProblem>[];
  if (raw is! Map) {
    problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: is ${_shown(raw)}, which is not an override'));
    return ThemeOverride._(scope, null, null, const {}, const {}, const [], List.unmodifiable(problems));
  }
  for (final field in raw.keys) {
    if (!_overrideFields.contains(field)) problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: ${_shown(field)} is not part of an override'));
  }

  // No theme is named by anything longer, and what names it is in a
  // problem's text when no theme answers to it.
  final theme = raw['theme'];
  final named = theme is String && theme.isNotEmpty && theme.length <= themeIdMaxLength ? theme : null;
  if (theme != null && named == null) {
    problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "theme" is ${_shown(theme)}, which is not a theme\'s key'));
  }
  final mode = ColorMode.values.where((mode) => mode.name == raw['mode']).firstOrNull;
  if (raw['mode'] != null && mode == null) {
    problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "mode" is ${_shown(raw['mode'])}, which is not "light" or "dark"'));
  }
  final reader = _Reader(label, inherited: _inherited);
  final colors = raw['colors'];
  if (colors is Map) {
    for (final entry in colors.entries) {
      reader.token('colors', entry.key, entry.value);
    }
    problems.addAll(reader.problems);
  } else if (colors != null) {
    problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "colors" is not a map of tokens'));
  }

  final adjust = <_Adjust>[];
  final adjusts = raw['adjust'];
  if (adjusts is Map) {
    for (final MapEntry(key: pattern, value: operations) in adjusts.entries) {
      if (pattern is! String || !ham2kThemeTokens.keys.any((token) => _names(pattern, token))) {
        problems.add(
          ThemeProblem(ThemeProblemKind.unknownToken, '$label: ${_shown(pattern)} in "adjust" names no token', token: pattern is String ? pattern : null),
        );
        continue;
      }
      try {
        if (operations is! Map) throw _BadValue('is ${_shown(operations)}, which is not a manipulation');
        // No `from`: each token it names is made from itself.
        reader._only(operations, _operations);
        adjust.add(_Adjust(pattern, reader._value(operations, 0, byMode: false)));
      } on _BadValue catch (bad) {
        problems.add(ThemeProblem(bad.kind, '$label: "$pattern" in "adjust" ${bad.why}', token: pattern));
      }
    }
  } else if (adjusts != null) {
    problems.add(ThemeProblem(ThemeProblemKind.badValue, '$label: "adjust" is not a map of tokens'));
  }

  return ThemeOverride._(
    scope,
    named,
    mode,
    Map.unmodifiable(reader.light),
    Map.unmodifiable(reader.dark),
    List.unmodifiable(adjust..sort(_Adjust.broadestFirst)),
    List.unmodifiable(problems),
  );
}

/// The colors of one scope: the theme [theme] in [mode], as the app has them,
/// with [chain], the overrides that reach the scope, outermost first, laid
/// over it.
///
/// The innermost override that names a theme picks the theme, and what the
/// overrides above it set is gone with the theme they set it on. The
/// innermost that names a mode picks the mode, unless the theme is made for
/// one. Each override left is then laid over the colors under it.
///
/// Nothing in an override stops a scope from drawing: what cannot be
/// resolved stays as it was under it and is in the problems returned. Those
/// are the scope's and not the theme's own, and the same whichever mode the
/// scope draws in: a theme nobody has, [theme] among them, and what is wrong
/// once an override is laid over the theme, in any mode it is made for. The
/// theme returned carries the key of the theme it started from.
///
/// [kept] is [theme] as it was last resolved, by mode, where its document is
/// not here (themes.md §9): the scope starts from those colors, in a mode
/// they were kept for, and it is no problem.
ThemeResolution resolveThemeScope({
  required String theme,
  required ColorMode mode,
  List<ThemeOverride> chain = const [],
  ThemeLookup? themeOf,
  Map<ColorMode, ResolvedTheme> kept = const {},
}) {
  final problems = <ThemeProblem>[];
  // The built-in theme has no document.
  bool isHere(String key) => key == ham2kThemeKey || themeOf?.call(key) != null;

  var key = theme;
  var startsFromKept = false;
  if (!isHere(theme)) {
    startsFromKept = kept.isNotEmpty;
    // With nothing kept either, drawn as the built-in theme, as a theme is
    // over a parent that is not here.
    if (!startsFromKept) {
      problems.add(ThemeProblem(ThemeProblemKind.unknownTheme, 'the theme ${_shown(theme)} is not here'));
      key = ham2kThemeKey;
    }
  }
  var from = 0;
  var wanted = mode;
  for (final (index, override) in chain.indexed) {
    wanted = override.mode ?? wanted;
    final named = override.theme;
    if (named == null) continue;
    if (!isHere(named)) {
      problems.add(ThemeProblem(ThemeProblemKind.unknownTheme, '${override._label}: the theme ${_shown(named)} is not here'));
      continue;
    }
    key = named;
    from = index;
    startsFromKept = false;
  }

  // Kept colors are colors and no longer definitions: a table of them is
  // what there is to lay an override over.
  final laid = startsFromKept
      ? (
          tables: {
            for (final MapEntry(key: each, value: colors) in kept.entries)
              each: {for (final MapEntry(key: token, value: color) in colors.colors.entries) token: ThemeLiteral(color)},
          },
          drawn: kept.containsKey(wanted) ? wanted : kept.keys.first,
        )
      : key == ham2kThemeKey
      ? null
      : (() {
          final laid = _laidOut(themeOf!(key)!, wanted, themeOf);
          return (tables: laid.tables, drawn: laid.drawn);
        })();
  final drawn = laid?.drawn ?? wanted;
  // What is wrong with an override is the same whichever mode the scope
  // draws in, as with a theme: a cycle in its dark half is reported in light
  // too. So the chain is laid over every mode the theme is made for.
  final told = <String>{};
  late final Map<String, ThemeValue> drawnTokens;
  for (final each in laid?.tables.keys ?? ColorMode.values) {
    var tokens = laid?.tables[each] ?? ham2kThemeTokens;
    final found = <ThemeProblem>[];
    for (final override in chain.skip(from)) {
      if (override._setsColors) tokens = _overridden(tokens, override, each, found, key: key);
    }
    problems.addAll(found.where((problem) => told.add(problem.detail)));
    if (each == drawn) drawnTokens = tokens;
  }
  return (theme: resolveTheme(key: key, mode: drawn, tokens: drawnTokens), problems: problems);
}

/// [under], which resolves, with [override] laid over it for [mode]: what it
/// adjusts, and over that the colors it sets.
Map<String, ThemeValue> _overridden(Map<String, ThemeValue> under, ThemeOverride override, ColorMode mode, List<ThemeProblem> problems, {required String key}) {
  // What a token is under this override, before anything in it.
  final was = resolveTheme(key: key, mode: mode, tokens: under);

  var tokens = under;
  if (override._adjust.isNotEmpty) {
    tokens = {...under};
    // Each pattern over the last, so that "everything darker, and the bands
    // more vivid" is both for a band.
    for (final adjust in override._adjust) {
      bool follows(ThemeValue value) => themeReferences(value, mode, tokens).any(adjust.matches);
      // A token an adjustment mixes toward is the color it had: as the token,
      // `"*": {mix: [surface, 0.3]}` would make the surface out of itself.
      ThemeValue adjusted(ThemeValue color) => _withRefs(adjust.made, (ref) => _isInherited(ref) ? color : ThemeLiteral(was[ref.token]));
      for (final name in under.keys.where(adjust.matches)) {
        tokens[name] = _adjusted(tokens[name]!, follows, adjusted, was);
      }
    }
  }

  final set = mode == ColorMode.light ? override._light : override._dark;
  if (set.isEmpty) return tokens;
  // Over the adjusted tokens and not among them: a value set here replaces
  // the adjustment, and a hue's base set here gets its steps from it, where
  // among them the old hue's adjusted steps would be kept as set.
  return _laidOver(
    tokens,
    {for (final MapEntry(key: name, :value) in set.entries) name: _withRefs(value, (ref) => _isInherited(ref) ? ThemeLiteral(was[name]) : ref)},
    mode,
    problems,
    key: key,
    label: override._label,
  );
}

/// [value], the definition of a token a pattern names, put through [adjust].
///
/// A token made of nothing the pattern adjusts elsewhere is one color, and
/// is adjusted whole, over whatever made it: its own opacity, or what an
/// override above did to it. One that [follows] a token the pattern adjusts,
/// however far down, keeps how it is made and has only its other colors
/// adjusted: adjusting the color it comes out as would darken twice a token
/// that is defined as another, both reached by `"*"`. And an override
/// further in that sets a token still moves what is defined from it, which a
/// table of adjusted colors would not.
ThemeValue _adjusted(ThemeValue value, bool Function(ThemeValue value) follows, ThemeValue Function(ThemeValue color) adjust, ResolvedTheme was) {
  if (!follows(value)) return adjust(value);
  ThemeValue within(ThemeValue value) => _adjusted(value, follows, adjust, was);
  return switch (value) {
    ThemeLiteral() || ThemeRef() => value,
    ThemeByMode(:final light, :final dark) => ThemeByMode(light: within(light), dark: within(dark)),
    ThemeAlpha(:final from, :final alpha) => ThemeAlpha(within(from), alpha),
    ThemeMix(:final from, :final toward, :final amount) => ThemeMix(within(from), within(toward), amount),
    ThemeLightness(:final from, :final delta) => ThemeLightness(within(from), delta),
    ThemeChroma(:final from, :final factor) => ThemeChroma(within(from), factor),
    // A step has most of its lightness from which step it is: left to follow
    // its base, "everything darker" would pass the pale steps by. It is
    // adjusted as the color it was, and a base set further in derives it
    // again.
    ThemeStep(:final from, :final step) => adjust(ThemeStep(_withRefs(from, (ref) => ThemeLiteral(was[ref.token])), step)),
  };
}

/// [value] with what [replace] gives for each reference in it.
ThemeValue _withRefs(ThemeValue value, ThemeValue Function(ThemeRef ref) replace) {
  ThemeValue within(ThemeValue value) => _withRefs(value, replace);
  return switch (value) {
    ThemeLiteral() => value,
    ThemeRef() => replace(value),
    ThemeByMode(:final light, :final dark) => ThemeByMode(light: within(light), dark: within(dark)),
    ThemeAlpha(:final from, :final alpha) => ThemeAlpha(within(from), alpha),
    ThemeMix(:final from, :final toward, :final amount) => ThemeMix(within(from), within(toward), amount),
    ThemeLightness(:final from, :final delta) => ThemeLightness(within(from), delta),
    ThemeChroma(:final from, :final factor) => ThemeChroma(within(from), factor),
    ThemeStep(:final from, :final step) => ThemeStep(within(from), step),
  };
}
