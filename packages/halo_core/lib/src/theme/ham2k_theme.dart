// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The built-in theme: the token table of docs/design/themes.md, with the value
// each token has in the theme every other theme starts from.
//
// The table holds the tokens something reads. A token themes.md names and
// nothing paints with yet joins it with its first reader.
//
// Where themes.md defines a token by reference and the entry here is a
// literal, the two differ in value and the literal is what paints; the
// trailing comment names the definition themes.md gives.

import 'theme_values.dart';

/// The key of the built-in theme.
const ham2kThemeKey = 'ham2k';

/// The built-in theme in [mode]. One instance per mode: a caller that keys a
/// cache on the result, or compares two of them, gets identity.
///
/// Resolved once and kept across a hot reload, so an edit to a value below
/// shows after a hot restart.
ResolvedTheme ham2kTheme(ColorMode mode) => switch (mode) {
  ColorMode.light => _light,
  ColorMode.dark => _dark,
};

final _light = resolveTheme(key: ham2kThemeKey, mode: ColorMode.light, tokens: ham2kThemeTokens);
final _dark = resolveTheme(key: ham2kThemeKey, mode: ColorMode.dark, tokens: ham2kThemeTokens);

const ham2kThemeTokens = <String, ThemeValue>{
  // ---- Theme colors (themes.md §2). The steps of a hue are absolute: a
  // `…Light` is lighter than its base in both modes, so none of these is a
  // ThemeByMode.
  'primary': ThemeLiteral(0xFF006783),
  'onPrimary': ThemeLiteral(0xFFF0F0F0),
  'primaryPale': ThemeLiteral(0xFFBCE9FF),

  'secondary': ThemeLiteral(0xFF005FAF),
  'onSecondary': ThemeLiteral(0xFFF0F0F0),
  'secondaryPale': ThemeLiteral(0xFFD2E3FC),
  'secondaryLight': ThemeLiteral(0xFF5B9EDE),
  'secondaryDark': ThemeLiteral(0xFF3E6096),
  'secondaryDarker': ThemeLiteral(0xFF244462),

  'tertiary': ThemeLiteral(0xFF964900),
  'onTertiary': ThemeLiteral(0xFFF0F0F0),
  'tertiaryPale': ThemeLiteral(0xFFFFDCC6),
  'tertiaryLighter': ThemeLiteral(0xFFE6AB73),
  'tertiaryLight': ThemeLiteral(0xFFD9904C),
  'tertiaryDark': ThemeLiteral(0xFF8C4F20),
  'tertiaryDarker': ThemeLiteral(0xFF5D3918),

  // Neutrals differ by mode by nature.
  'surface': ThemeByMode(light: ThemeLiteral(0xFFFBFCFE), dark: ThemeLiteral(0xFF191C1E)),
  'surfaceBright': ThemeByMode(light: ThemeLiteral(0xFFFFFFFF), dark: ThemeLiteral(0xFF212426)),
  'surfaceDim': ThemeByMode(light: ThemeLiteral(0xFFF7F8FA), dark: ThemeLiteral(0xFF1E2224)),
  'surfaceContainer': ThemeByMode(light: ThemeLiteral(0xFFDCE4E9), dark: ThemeLiteral(0xFF40484C)),
  'onSurface': ThemeByMode(light: ThemeLiteral(0xFF191C1E), dark: ThemeLiteral(0xFFE1E3E5)),
  'onSurfaceVariant': ThemeByMode(light: ThemeLiteral(0xFF40484C), dark: ThemeLiteral(0xFFC0C8CD)),
  'outline': ThemeByMode(light: ThemeLiteral(0xFF70787D), dark: ThemeLiteral(0xFF8A9296)),
  'outlineVariant': ThemeByMode(light: ThemeLiteral(0xFFDCE6E8), dark: ThemeLiteral(0xFF283034)),
  // A black scrim over a dark backdrop barely separates it from a dialog's
  // own dark surface, so dark mode takes a light veil.
  'scrim': ThemeByMode(light: ThemeLiteral(0x8A000000), dark: ThemeLiteral(0x4DFFFFFF)),

  // ---- Semantic colors (themes.md §3).
  'dangerPale': ThemeLiteral(0xFFFFDAD6),
  'dangerLight': ThemeLiteral(0xFFF79797),
  // The red that says danger in both modes: `dangerLight` is a pale pink that
  // reads as decoration where a warning is meant.
  'dangerBright': ThemeLiteral(0xFFFF1A1A),
  'onDanger': ThemeLiteral(0xFFFFFFFF),
  'positiveBright': ThemeByMode(light: ThemeLiteral(0xFF1AA01A), dark: ThemeLiteral(0xFF1AC81A)), // themes.md: #3CF03C in dark

  'veryImportant': ThemeRef('positiveBright'),
  'important': ThemeByMode(light: ThemeLiteral(0xFFC2500F), dark: ThemeLiteral(0xFFFF8A4C)), // themes.md: positiveDarker, positive
  // The post-it and its ink, the same in both modes: one that inverts to
  // yellow on olive at night reads as an error banner, not a note.
  'notice': ThemeLiteral(0xFFFCF4A7),
  'onNotice': ThemeLiteral(0xFF15140A),
  'devMode': ThemeByMode(light: ThemeLiteral(0xFFDB7204), dark: ThemeLiteral(0xFFF7A145)),

  // One set of band colors serves both modes. themes.md gives every band the
  // app knows a color, 2m and 70cm other ones, and `band.other` a grey.
  'band.160m': ThemeLiteral(0xFFB402CC),
  'band.80m': ThemeLiteral(0xFF6E20F5),
  'band.60m': ThemeLiteral(0xFF1E3DEB),
  'band.40m': ThemeLiteral(0xFF1686F0),
  'band.30m': ThemeLiteral(0xFF15C2BC),
  'band.20m': ThemeLiteral(0xFF49C215),
  'band.17m': ThemeLiteral(0xFFB9D624),
  'band.15m': ThemeLiteral(0xFFF2F211),
  'band.12m': ThemeLiteral(0xFFE69119),
  'band.10m': ThemeLiteral(0xFFE66119),
  'band.6m': ThemeLiteral(0xFFEB1018),
  'band.2m': ThemeLiteral(0xFFEB1018),
  'band.70cm': ThemeLiteral(0xFF7E10EB),
  'band.other': ThemeLiteral(0xFF000000),

  // ---- Functional tokens (themes.md §5).
  // What reads AGAINST the surface. `primary` is a fill in this app, never
  // ink: on the dark surface it reads 2.67:1.
  'accent': ThemeByMode(light: ThemeRef('primary'), dark: ThemeLiteral(0xFF00A8D6)), // themes.md: primaryBright in dark
  'tab.indicator': ThemeRef('primaryPale'),
  'list.background': ThemeRef('surfaceDim'),
  'dialog.barrier': ThemeRef('scrim'),
  'sheet.background': ThemeByMode(light: ThemeLiteral(0xFFF3F4F6), dark: ThemeLiteral(0xFF141618)), // themes.md: surfaceDim
  'sheet.row': ThemeRef('surfaceBright'),
  'logging.new.chip': ThemeByMode(light: ThemeRef('tertiaryLighter'), dark: ThemeRef('tertiaryDarker')),
  'logging.edit.chip': ThemeByMode(light: ThemeLiteral(0xFF69A9DF), dark: ThemeRef('secondaryDarker')), // themes.md: secondaryLight in light
  // ---- What stock Material widgets paint with: the `ColorScheme` roles whose
  // meaning is not a theme color's. The neutrals keep Material's names and
  // fill their roles directly. A role Material has and this list lacks keeps
  // the value Flutter derives for it.
  'material.primary': ThemeRef('primary'),
  'material.onPrimary': ThemeRef('onPrimary'),
  'material.primaryContainer': ThemeByMode(light: ThemeRef('primaryPale'), dark: ThemeRef('primary')),
  'material.onPrimaryContainer': ThemeByMode(light: ThemeLiteral(0xFF001F29), dark: ThemeRef('primaryPale')),
  'material.secondary': ThemeByMode(light: ThemeRef('secondary'), dark: ThemeRef('secondaryLight')),
  'material.onSecondary': ThemeByMode(light: ThemeRef('onSecondary'), dark: ThemeLiteral(0xFF002B4C)),
  'material.secondaryContainer': ThemeByMode(light: ThemeRef('secondaryPale'), dark: ThemeRef('secondaryDark')),
  'material.onSecondaryContainer': ThemeByMode(light: ThemeLiteral(0xFF001C3A), dark: ThemeLiteral(0xFFD4E3FF)),
  'material.tertiary': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  'material.onTertiary': ThemeByMode(light: ThemeRef('onTertiary'), dark: ThemeLiteral(0xFF4C2700)),
  'material.tertiaryContainer': ThemeByMode(light: ThemeRef('tertiaryPale'), dark: ThemeRef('tertiaryDark')),
  'material.onTertiaryContainer': ThemeByMode(light: ThemeLiteral(0xFF311300), dark: ThemeRef('tertiaryPale')),
  'material.error': ThemeByMode(light: ThemeRef('dangerBright'), dark: ThemeRef('dangerLight')),
  'material.onError': ThemeByMode(light: ThemeRef('onDanger'), dark: ThemeLiteral(0xFF680003)),
  'material.errorContainer': ThemeByMode(light: ThemeRef('dangerPale'), dark: ThemeRef('material.error')),
  'material.onErrorContainer': ThemeByMode(light: ThemeLiteral(0xFF410002), dark: ThemeRef('material.onError')),
};
