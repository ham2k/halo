// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a theme gives its color tokens, and how that becomes colors
// (docs/design/themes.md §7). Plain Dart with colors as ARGB integers: this
// has to run where there is no Flutter, so a theme can be checked by the same
// code that draws with it.

/// The mode a theme is resolved for. Flutter's `ThemeMode` also has `system`,
/// which is a setting: it becomes one of these before any color is resolved.
enum ColorMode { light, dark }

/// The value a theme gives one token.
sealed class ThemeValue {
  const ThemeValue();
}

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

/// Every token of one theme in one mode, as colors.
final class ResolvedTheme {
  ResolvedTheme._(this.key, this.mode, Map<String, int> colors) : colors = Map.unmodifiable(colors);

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
/// that is not defined, or when references form a cycle.
ResolvedTheme resolveTheme({required String key, required ColorMode mode, required Map<String, ThemeValue> tokens}) {
  final resolver = _Resolver(key, mode, tokens);
  tokens.keys.forEach(resolver.token);
  return ResolvedTheme._(key, mode, resolver.colors);
}

class _Resolver {
  _Resolver(this.key, this.mode, this.tokens);

  final String key;
  final ColorMode mode;
  final Map<String, ThemeValue> tokens;
  final colors = <String, int>{};

  /// The tokens being resolved, outermost first: the chain of references that
  /// led to the one in hand.
  final _path = <String>[];

  int token(String name) {
    final resolved = colors[name];
    if (resolved != null) return resolved;
    final value = tokens[name];
    if (value == null) {
      throw StateError('theme "$key": token "${_path.last}" refers to "$name", which is not defined');
    }
    if (_path.contains(name)) {
      throw StateError('theme "$key": reference cycle ${[..._path.skipWhile((seen) => seen != name), name].join(' → ')}');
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
  };

  int _withAlpha(int argb, double alpha) {
    _checkFraction(alpha, 'an opacity');
    // Rounded to eight bits the way `Color.toARGB32` rounds an alpha.
    return (argb & 0x00FFFFFF) | ((alpha * 255).round() << 24);
  }

  int _mixed(int from, int toward, double amount) {
    _checkFraction(amount, 'a mix');
    var mixed = 0;
    for (var shift = 0; shift <= 24; shift += 8) {
      final a = (from >> shift) & 0xFF, b = (toward >> shift) & 0xFF;
      mixed |= (a + (b - a) * amount).round() << shift;
    }
    return mixed;
  }

  /// Refused here and not by an assert on the value: a fraction above 1
  /// carries into bits past its own byte and comes out as some other color,
  /// in a release build too. Written so that NaN is refused with the rest.
  void _checkFraction(double fraction, String what) {
    if (!(fraction >= 0 && fraction <= 1)) {
      throw StateError('theme "$key": token "${_path.last}" has $what of $fraction, which is not between 0 and 1');
    }
  }
}
