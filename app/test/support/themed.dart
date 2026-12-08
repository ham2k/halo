// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// The built-in theme with [colors] in place of the tokens they name.
///
/// For a test of which token a widget paints from. Give the token a color
/// nothing else in the theme has and expect that color: an expected value read
/// back through the token matches whatever token the widget reads, so it
/// passes on the wrong one — and many tokens share a color in the built-in
/// theme (`statusBar.background` is the header's, `accent` is `primary` in
/// light), where the right color proves nothing either.
ThemeData haloThemeWith(Map<String, int> colors, {ColorMode mode = ColorMode.light}) => buildHaLoThemeFrom(
  HaloTokens(
    resolveTheme(key: 'test', mode: mode, tokens: {...ham2kThemeTokens, for (final MapEntry(:key, :value) in colors.entries) key: ThemeLiteral(value)}),
  ),
);
