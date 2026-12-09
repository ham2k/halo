// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a theme gives its color tokens, and how that becomes colors
// (docs/design/themes.md §7). Plain Dart with colors as ARGB integers: this
// has to run where there is no Flutter, so a theme can be checked by the same
// code that draws with it.

import 'dart:math' as math;

import 'oklch.dart';

/// The mode a theme is resolved for. Flutter's `ThemeMode` also has `system`,
/// which is a setting: it becomes one of these before any color is resolved.
enum ColorMode { light, dark }

/// The value a theme gives one token.
sealed class ThemeValue {
  const ThemeValue();
}

/// A color written `#RRGGBB`, or `#AARRGGBB` for one with its own opacity, as
/// `0xAARRGGBB`; null for anything else. The one reader of the notation, for a
/// theme and for an extension alike, so that it cannot drift between them.
int? parseHexColor(String text) {
  final hex = _hexColor.firstMatch(text)?[1];
  if (hex == null) return null;
  return int.parse(hex.length == 6 ? 'FF$hex' : hex, radix: 16);
}

final _hexColor = RegExp(r'^#([0-9a-fA-F]{6}|[0-9a-fA-F]{8})$');

/// A color, as `0xAARRGGBB`.
final class ThemeLiteral extends ThemeValue {
  const ThemeLiteral(this.argb);

  final int argb;
}

/// Whatever another token resolves to, in the mode being resolved.
final class ThemeRef extends ThemeValue {
  const ThemeRef(this.token);

  final String token;
}

/// A different value in each mode.
final class ThemeByMode extends ThemeValue {
  const ThemeByMode({required this.light, required this.dark});

  final ThemeValue light;
  final ThemeValue dark;
}

/// [from] at the opacity [alpha], from 0 to 1, in place of its own: a wash,
/// or text a step quieter than the text it is derived from.
final class ThemeAlpha extends ThemeValue {
  const ThemeAlpha(this.from, this.alpha);

  final ThemeValue from;
  final double alpha;
}

/// [from] blended toward [toward] by [amount], from 0 (all [from]) to 1 (all
/// [toward]): a wash laid on a ground, or a step half way between two colors.
/// Each channel moves on its own, the opacity among them.
final class ThemeMix extends ThemeValue {
  const ThemeMix(this.from, this.toward, this.amount);

  final ThemeValue from;
  final ThemeValue toward;
  final double amount;
}

/// [from] made lighter (a [delta] above 0) or darker (below), by that much of
/// the whole range from black to white. The hue holds, and a color too vivid
/// for its new lightness gives up chroma.
final class ThemeLightness extends ThemeValue {
  const ThemeLightness(this.from, this.delta);

  final ThemeValue from;
  final double delta;
}

/// [from] with its chroma multiplied by [factor]: 0 is the grey of the same
/// lightness, 1 leaves it alone, 2 is the most a value asks for.
final class ThemeChroma extends ThemeValue {
  const ThemeChroma(this.from, this.factor);

  final ThemeValue from;
  final double factor;
}

/// A step of a hue (docs/design/themes.md §2), named by what it adds to the
/// base's token name.
enum HueStep {
  pale('Pale'),
  lighter('Lighter'),
  light('Light'),
  bright('Bright'),
  dark('Dark'),
  darker('Darker');

  const HueStep(this.suffix);

  final String suffix;
}

/// The [step] of the hue whose base is [from], derived from it: what a hue
/// has for a step its theme does not set.
final class ThemeStep extends ThemeValue {
  const ThemeStep(this.from, this.step);

  final ThemeValue from;
  final HueStep step;
}

/// Every token [value] leads to in [mode], through any number of references
/// in [tokens].
Set<String> themeReferences(ThemeValue value, ColorMode mode, Map<String, ThemeValue> tokens) {
  final found = <String>{};
  void walk(ThemeValue value) {
    switch (value) {
      case ThemeLiteral():
        break;
      case ThemeRef(:final token):
        final next = tokens[token];
        if (found.add(token) && next != null) walk(next);
      case ThemeByMode(:final light, :final dark):
        walk(mode == ColorMode.light ? light : dark);
      case ThemeMix(:final from, :final toward):
        walk(from);
        walk(toward);
      case ThemeAlpha(:final from) || ThemeLightness(:final from) || ThemeChroma(:final from) || ThemeStep(:final from):
        walk(from);
    }
  }

  walk(value);
  return found;
}

/// What was wrong with one token of a theme.
enum ThemeProblemKind {
  /// A name that is not a token.
  unknownToken,

  /// A value that is none of the forms a token takes, or an amount out of
  /// range.
  badValue,

  /// A value that refers to a token nobody defines.
  undefinedReference,

  /// Tokens that refer to each other in a circle.
  referenceCycle,

  /// A theme that extends one that is not there, or that extends itself
  /// through others.
  unknownParent,

  /// An override that names a theme that is not there.
  unknownTheme,
}

/// Something wrong in a theme that it draws without: the token keeps the
/// value it has in the theme extended.
final class ThemeProblem {
  const ThemeProblem(this.kind, this.detail, {this.token});

  final ThemeProblemKind kind;

  /// The token it is about; null where it is about the theme as a whole.
  final String? token;

  /// In English, for the console and a theme's author: never the screen.
  final String detail;

  @override
  String toString() => '${kind.name}: $detail';
}

/// Every token of one theme in one mode, as colors.
final class ResolvedTheme {
  ResolvedTheme._(this.key, this.mode, Map<String, int> colors) : colors = Map.unmodifiable(colors);

  /// The theme [key] from [colors] kept earlier (themes.md §9's startup
  /// cache), in [base]'s mode and with exactly [base]'s tokens: one the kept
  /// colors lack, added to the table since, takes [base]'s color, and a name
  /// [base] does not have is dropped.
  factory ResolvedTheme.kept(ResolvedTheme base, {required String key, required Map<String, Object?> colors}) =>
      ResolvedTheme._(key, base.mode, {for (final token in base.colors.entries) token.key: colors[token.key] is int ? colors[token.key]! as int : token.value});

  /// The theme these colors came from.
  final String key;

  final ColorMode mode;

  /// Token name to `0xAARRGGBB`.
  final Map<String, int> colors;

  /// The color of [token]. A name that is not a token is a mistake in the
  /// caller, and throws: a fallback color would paint it over silently.
  int operator [](String token) => colors[token] ?? (throw ArgumentError.value(token, 'token', 'not a theme token'));

  /// By value: a theme resolved again from the same tokens is the same theme
  /// to whatever compares two of them to decide whether to repaint.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ResolvedTheme || other.key != key || other.mode != mode || other.colors.length != colors.length) return false;
    for (final entry in colors.entries) {
      if (other.colors[entry.key] != entry.value) return false;
    }
    return true;
  }

  @override
  late final int hashCode = Object.hash(key, mode, Object.hashAllUnordered(colors.entries.map((token) => Object.hash(token.key, token.value))));
}

/// Resolves every token in [tokens] for [mode].
///
/// Throws a [StateError] naming the tokens involved when one refers to a token
/// that is not defined, when references form a cycle, or when an amount is out
/// of range. That is right for a table written in code, where each is a
/// mistake to fix; a theme somebody else wrote goes through
/// `resolveThemeDocument`.
ResolvedTheme resolveTheme({required String key, required ColorMode mode, required Map<String, ThemeValue> tokens}) {
  final resolver = _Resolver('theme "$key"', mode, tokens);
  try {
    tokens.keys.forEach(resolver.token);
  } on _Unresolvable catch (failure) {
    throw StateError(failure.problem.detail);
  }
  return ResolvedTheme._(key, mode, resolver.colors);
}

/// What stops a theme's tokens from resolving: the tokens at fault, and why.
typedef ThemeFault = ({List<String> tokens, ThemeProblem problem});

/// [tokens] resolved for [mode], or every fault that stops them: what
/// [resolveTheme] throws on, all of them and not the first. A caller that can
/// do without the tokens at fault takes them out and asks again.
///
/// [label] is what a problem's text calls the tokens' author, where that is
/// not the theme [key].
({ResolvedTheme? theme, List<ThemeFault> faults}) tryResolveTheme({
  required String key,
  required ColorMode mode,
  required Map<String, ThemeValue> tokens,
  String? label,
}) {
  final resolver = _Resolver(label ?? 'theme "$key"', mode, tokens);
  final faults = <ThemeFault>[];
  for (final name in tokens.keys) {
    // Each fault settles at least one token, so this ends.
    while (true) {
      try {
        resolver.token(name);
        break;
      } on _Unresolvable catch (failure) {
        resolver.abandon();
        // Any color: it stands in so that what refers to a token at fault is
        // not counted as one, and the result is thrown away.
        for (final failed in failure.tokens) {
          resolver.colors[failed] = 0;
        }
        faults.add((tokens: failure.tokens, problem: failure.problem));
      }
    }
  }
  return (theme: faults.isEmpty ? ResolvedTheme._(key, mode, resolver.colors) : null, faults: faults);
}

/// What stops a token from resolving: the [tokens] at fault, and why.
class _Unresolvable implements Exception {
  _Unresolvable(this.tokens, this.problem);

  final List<String> tokens;
  final ThemeProblem problem;
}

class _Resolver {
  _Resolver(this.label, this.mode, this.tokens);

  /// What a problem's text calls the tokens' author: `theme "amber"`.
  final String label;
  final ColorMode mode;
  final Map<String, ThemeValue> tokens;
  final colors = <String, int>{};

  /// The tokens being resolved, outermost first: the chain of references that
  /// led to the one in hand.
  final _path = <String>[];

  /// Forgets the chain a failure left half walked.
  void abandon() => _path.clear();

  int token(String name) {
    final resolved = colors[name];
    if (resolved != null) return resolved;
    final value = tokens[name];
    if (value == null) {
      throw _Unresolvable([
        _path.last,
      ], ThemeProblem(ThemeProblemKind.undefinedReference, '$label: token "${_path.last}" refers to "$name", which is not defined', token: _path.last));
    }
    if (_path.contains(name)) {
      final cycle = [..._path.skipWhile((seen) => seen != name)];
      // One cycle is one problem, whichever of its tokens it is walked into
      // by: it is told from the same token every time.
      final first = cycle.reduce((a, b) => a.compareTo(b) <= 0 ? a : b);
      final told = [...cycle.skipWhile((seen) => seen != first), ...cycle.takeWhile((seen) => seen != first), first];
      throw _Unresolvable(cycle, ThemeProblem(ThemeProblemKind.referenceCycle, '$label: reference cycle ${told.join(' → ')}', token: first));
    }
    _path.add(name);
    final argb = _value(value);
    _path.removeLast();
    return colors[name] = argb;
  }

  int _value(ThemeValue value) => switch (value) {
    ThemeLiteral(:final argb) => argb,
    ThemeRef(token: final name) => token(name),
    ThemeByMode(:final light, :final dark) => _value(mode == ColorMode.light ? light : dark),
    ThemeAlpha(:final from, :final alpha) => _withAlpha(_value(from), alpha),
    ThemeMix(:final from, :final toward, :final amount) => _mixed(_value(from), _value(toward), amount),
    ThemeLightness(:final from, :final delta) => _lightened(_value(from), delta),
    ThemeChroma(:final from, :final factor) => _saturated(_value(from), factor),
    ThemeStep(:final from, :final step) => _stepped(_value(from), step),
  };

  int _withAlpha(int argb, double alpha) {
    _checkRange(alpha, 0, 1, 'an opacity');
    // Rounded to eight bits the way `Color.toARGB32` rounds an alpha.
    return (argb & 0x00FFFFFF) | ((alpha * 255).round() << 24);
  }

  int _mixed(int from, int toward, double amount) {
    _checkRange(amount, 0, 1, 'a mix');
    var mixed = 0;
    for (var shift = 0; shift <= 24; shift += 8) {
      final a = (from >> shift) & 0xFF, b = (toward >> shift) & 0xFF;
      mixed |= (a + (b - a) * amount).round() << shift;
    }
    return mixed;
  }

  int _lightened(int argb, double delta) {
    _checkRange(delta, -1, 1, 'a change of lightness');
    final color = oklchOf(argb);
    return argbOf((l: color.l + delta, c: color.c, h: color.h), argb >> 24);
  }

  int _saturated(int argb, double factor) {
    _checkRange(factor, 0, 2, 'a chroma factor');
    final color = oklchOf(argb);
    // The color's own chroma fits, so more of it never comes out as less.
    return argbOf((l: color.l, c: color.c * factor, h: color.h), argb >> 24, fitting: factor >= 1 ? color.c : 0);
  }

  /// The steps as the built-in theme's hand-set ones run, on average: the
  /// lighter ones a share of the way to white, the darker ones a share of the
  /// way to black, each with the chroma that lightness carries. `Pale` is a
  /// ground for text whatever the base, so its lightness is fixed, until the
  /// base is light enough that the fixed one would fall under the steps meant
  /// to sit below it.
  int _stepped(int argb, HueStep step) {
    final (:l, :c, :h) = oklchOf(argb);
    return argbOf(switch (step) {
      HueStep.pale => (l: math.max(0.915, l + (1 - l) * 0.75), c: math.min(c, 0.045), h: h),
      HueStep.lighter => (l: l + (1 - l) * 0.60, c: c * 0.65, h: h),
      HueStep.light => (l: l + (1 - l) * 0.45, c: c * 0.90, h: h),
      HueStep.bright => (l: l + (1 - l) * 0.25, c: c * 1.5, h: h),
      HueStep.dark => (l: l * 0.90, c: c * 0.85, h: h),
      HueStep.darker => (l: l * 0.67, c: c * 0.70, h: h),
    }, argb >> 24);
  }

  /// Refused here and not by an assert on the value: a fraction above 1
  /// carries into bits past its own byte and comes out as some other color,
  /// in a release build too. Written so that NaN is refused with the rest.
  void _checkRange(double amount, int low, int high, String what) {
    if (!(amount >= low && amount <= high)) {
      throw _Unresolvable([
        _path.last,
      ], ThemeProblem(ThemeProblemKind.badValue, '$label: token "${_path.last}" has $what of $amount, which is not between $low and $high', token: _path.last));
    }
  }
}
