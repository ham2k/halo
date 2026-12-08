// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:material_ui/material_ui.dart';

/// The resolved theme a subtree paints with: every token of
/// `ham2kThemeTokens`, by name. That table holds the tokens something reads
/// and the steps of every hue, which is fewer than docs/design/themes.md
/// names: any other token joins it with its first reader.
///
/// This is where a color comes from. A `Color(0x…)`, a `Colors.*` or a branch
/// on the brightness in a widget is a color no theme can reach, and
/// `color_literals_test.dart` refuses a new one.
///
/// A token is read with its name written at the read, on a `HaloTokens`
/// expression or a local called `tokens`: `theme_token_names_test.dart` finds
/// those names in the source and checks each against the table, so a
/// misspelled one fails the build instead of the first paint of its screen.
@immutable
class HaloTokens extends ThemeExtension<HaloTokens> {
  const HaloTokens(this.resolved);

  final ResolvedTheme resolved;

  /// The built-in theme, one instance per mode.
  static final light = HaloTokens(ham2kTheme(ColorMode.light));
  static final dark = HaloTokens(ham2kTheme(ColorMode.dark));

  /// The color of [token]. Throws for a name that is not a token.
  Color operator [](String token) => Color(resolved[token]);

  /// Every token under [prefix], keyed by the rest of its name:
  /// `under('band.')` is the band colors by band. Unmodifiable: the built-in
  /// theme is one instance per mode, and a write would reach every reader.
  ///
  /// Throws for a prefix no token has, as [operator []] does for a name: an
  /// empty map would paint every band the fallback color and say nothing.
  Map<String, Color> under(String prefix) {
    final colors = {
      for (final token in resolved.colors.entries)
        if (token.key.startsWith(prefix)) token.key.substring(prefix.length): Color(token.value),
    };
    if (colors.isEmpty) throw ArgumentError.value(prefix, 'prefix', 'no theme token starts with');
    return Map.unmodifiable(colors);
  }

  static HaloTokens of(BuildContext context) => fromTheme(Theme.of(context));

  /// [of] for a theme already in hand. A theme that carries no tokens — a
  /// test's bare `MaterialApp` — gets the built-in theme in its own
  /// brightness, since light tokens on a dark surface is the wrong answer
  /// that is hardest to see.
  ///
  /// So does a theme whose tokens were resolved for the other mode. A subtree
  /// can swap its `ColorScheme` for one of the other brightness and keep the
  /// extensions it inherited (the Information panel's faces do): the tokens it
  /// carries are then the app's, not its own, and a dark face would take the
  /// light theme's sheet and barrier.
  static HaloTokens fromTheme(ThemeData theme) {
    final mode = theme.brightness == Brightness.dark ? ColorMode.dark : ColorMode.light;
    final tokens = theme.extension<HaloTokens>();
    if (tokens != null && tokens.resolved.mode == mode) return tokens;
    return mode == ColorMode.dark ? dark : light;
  }

  @override
  HaloTokens copyWith() => this;

  @override
  HaloTokens lerp(HaloTokens? other, double t) => t < 0.5 ? this : (other ?? this);

  /// By value, because [ThemeData]'s own equality compares its extensions
  /// with `==`: a theme resolved again to the same colors has to read as
  /// unchanged, or `Theme` rebuilds everything under it.
  @override
  bool operator ==(Object other) => other is HaloTokens && other.resolved == resolved;

  @override
  int get hashCode => resolved.hashCode;
}
