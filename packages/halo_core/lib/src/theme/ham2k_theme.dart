// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The built-in theme: the token table of docs/design/themes.md, with the value
// each token has in the theme every other theme starts from.
//
// The table holds the tokens something reads. A token themes.md names and
// nothing paints with yet joins it with its first reader.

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
  'primaryBright': ThemeLiteral(0xFF00B4E6),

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
  // A status hue's base and its `Bright` are the two steps that differ by
  // mode: each is the one that reads as text on that mode's surface.
  'positive': ThemeByMode(light: ThemeLiteral(0xFF2E9E4F), dark: ThemeLiteral(0xFF4E9A51)),
  'positiveBright': ThemeByMode(light: ThemeLiteral(0xFF1AA01A), dark: ThemeLiteral(0xFF1AC81A)),
  'positiveDarker': ThemeLiteral(0xFF005000),

  // Attention: what a spot or a suggested call says about itself. Every level
  // is a green. The lower one is the duller, and no darker in dark mode than
  // reads on the surface once a worked row fades it: a darker green there is
  // an accent harder to read than the plain label beside it.
  'important': ThemeRef('positiveBright'),
  'lessImportant': ThemeByMode(light: ThemeRef('positiveDarker'), dark: ThemeRef('positive')),
  // The post-it and its ink, the same in both modes: one that inverts to
  // yellow on olive at night reads as an error banner, not a note.
  'notice': ThemeLiteral(0xFFFCF4A7),
  'onNotice': ThemeLiteral(0xFF15140A),
  'devMode': ThemeByMode(light: ThemeLiteral(0xFFDB7204), dark: ThemeLiteral(0xFFF7A145)),

  // One set of band colors serves both modes, and every band the app knows
  // (`extendedBands`) has one. The eleven colors from 160m to 6m are a
  // sequence, and the sequence repeats for VHF and UHF and once more above
  // them: a repeat is a reference, so retuning 60m retunes 2m with it.
  'band.2190m': ThemeLiteral(0xFF51015C),
  'band.630m': ThemeLiteral(0xFF70017E),
  'band.560m': ThemeLiteral(0xFF9002A3),
  'band.160m': ThemeLiteral(0xFFB402CC),
  'band.80m': ThemeLiteral(0xFF6E20F5),
  'band.60m': ThemeLiteral(0xFF1E3DEB),
  'band.40m': ThemeLiteral(0xFF1686F0),
  'band.30m': ThemeLiteral(0xFF15C2BC),
  'band.20m': ThemeLiteral(0xFF49C215),
  'band.17m': ThemeLiteral(0xFFB9D624),
  'band.15m': ThemeLiteral(0xFFF2F211),
  'band.12m': ThemeLiteral(0xFFE69119),
  'band.11m': ThemeLiteral(0xFFE67919),
  'band.10m': ThemeLiteral(0xFFE66119),
  'band.6m': ThemeLiteral(0xFFEB1018),

  'band.5m': ThemeRef('band.160m'),
  'band.4m': ThemeRef('band.80m'),
  'band.2m': ThemeRef('band.60m'),
  'band.1.25m': ThemeRef('band.30m'),
  'band.70cm': ThemeRef('band.20m'),
  'band.33cm': ThemeRef('band.15m'),
  'band.23cm': ThemeRef('band.12m'),
  'band.13cm': ThemeRef('band.6m'),

  'band.9cm': ThemeRef('band.160m'),
  'band.6cm': ThemeRef('band.80m'),
  'band.3cm': ThemeRef('band.60m'),
  'band.1.25cm': ThemeRef('band.40m'),
  'band.6mm': ThemeRef('band.30m'),
  'band.4mm': ThemeRef('band.20m'),
  'band.2.5mm': ThemeRef('band.17m'),
  'band.2mm': ThemeRef('band.15m'),
  'band.1mm': ThemeRef('band.12m'),
  'band.submm': ThemeRef('band.6m'),

  // A grey that shows on a light ground and on a dark one.
  'band.other': ThemeLiteral(0xFF808080),

  // ---- Functional tokens (themes.md §5).
  // What reads AGAINST the surface. `primary` is a fill in this app, never
  // ink: on the dark surface it reads 2.67:1.
  'accent': ThemeByMode(light: ThemeRef('primary'), dark: ThemeRef('primaryBright')),
  'tab.indicator': ThemeRef('primaryPale'),
  'list.background': ThemeRef('surfaceDim'),
  'dialog.barrier': ThemeRef('scrim'),
  'sheet.background': ThemeRef('surfaceDim'),
  'sheet.row': ThemeRef('surfaceBright'),
  'logging.new.chip': ThemeByMode(light: ThemeRef('tertiaryLighter'), dark: ThemeRef('tertiaryDarker')),
  'logging.edit.chip': ThemeByMode(light: ThemeRef('secondaryLight'), dark: ThemeRef('secondaryDarker')),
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
  'material.onSecondaryContainer': ThemeByMode(light: ThemeLiteral(0xFF001C3A), dark: ThemeRef('secondaryPale')),
  'material.tertiary': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  'material.onTertiary': ThemeByMode(light: ThemeRef('onTertiary'), dark: ThemeLiteral(0xFF4C2700)),
  'material.tertiaryContainer': ThemeByMode(light: ThemeRef('tertiaryPale'), dark: ThemeRef('tertiaryDark')),
  'material.onTertiaryContainer': ThemeByMode(light: ThemeLiteral(0xFF311300), dark: ThemeRef('tertiaryPale')),
  'material.error': ThemeByMode(light: ThemeRef('dangerBright'), dark: ThemeRef('dangerLight')),
  'material.onError': ThemeByMode(light: ThemeRef('onDanger'), dark: ThemeLiteral(0xFF680003)),
  'material.errorContainer': ThemeByMode(light: ThemeRef('dangerPale'), dark: ThemeRef('material.error')),
  'material.onErrorContainer': ThemeByMode(light: ThemeLiteral(0xFF410002), dark: ThemeRef('material.onError')),
  // What a stock menu paints with: a step off the surface it opens over,
  // darker in light mode and lighter in dark, so its edge is more than a
  // shadow. Not the band (`surfaceContainer`): on that the error red reads
  // 3.0:1 in light mode and a tag pill loses its edge.
  'material.surfaceContainer': ThemeByMode(light: ThemeLiteral(0xFFF1F3F6), dark: ThemeRef('surfaceBright')),
};
