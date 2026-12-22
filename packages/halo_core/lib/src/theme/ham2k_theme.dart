// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The built-in theme: the token table of docs/design/themes.md, with the value
// each token has in the theme every other theme starts from.
//
// The table holds the tokens something reads, and every step of every hue,
// which a theme may point a token at. Any other token themes.md names and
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

/// The hues that come in steps (themes.md §2 and §3): each is a token, and so
/// is each with a [HueStep]'s suffix.
const themeHues = ['primary', 'secondary', 'tertiary', 'positive', 'warning', 'danger', 'severe', 'neutral'];

const ham2kThemeTokens = <String, ThemeValue>{
  // ---- Theme colors (themes.md §2). The steps of a hue are absolute: a
  // `…Light` is lighter than its base in both modes, so none of these is a
  // ThemeByMode.
  'primary': ThemeLiteral(0xFF006783),
  'onPrimary': ThemeLiteral(0xFFF0F0F0),
  'primaryPale': ThemeLiteral(0xFFBCE9FF),
  'primaryLight': ThemeLiteral(0xFF6FC7E0),
  'primaryBright': ThemeLiteral(0xFF00B4E6),
  'primaryDarker': ThemeLiteral(0xFF003049),
  'primaryLighter': ThemeStep(ThemeRef('primary'), HueStep.lighter),
  'primaryDark': ThemeStep(ThemeRef('primary'), HueStep.dark),

  'secondary': ThemeLiteral(0xFF005FAF),
  'onSecondary': ThemeLiteral(0xFFF0F0F0),
  'secondaryPale': ThemeLiteral(0xFFD2E3FC),
  'secondaryLight': ThemeLiteral(0xFF5B9EDE),
  'secondaryDark': ThemeLiteral(0xFF3E6096),
  'secondaryDarker': ThemeLiteral(0xFF244462),
  'secondaryLighter': ThemeStep(ThemeRef('secondary'), HueStep.lighter),
  'secondaryBright': ThemeStep(ThemeRef('secondary'), HueStep.bright),

  'tertiary': ThemeLiteral(0xFF964900),
  'onTertiary': ThemeLiteral(0xFFF0F0F0),
  'tertiaryPale': ThemeLiteral(0xFFFFDCC6),
  'tertiaryLighter': ThemeLiteral(0xFFE6AB73),
  'tertiaryLight': ThemeLiteral(0xFFD9904C),
  'tertiaryDark': ThemeLiteral(0xFF8C4F20),
  'tertiaryDarker': ThemeLiteral(0xFF5D3918),
  'tertiaryBright': ThemeStep(ThemeRef('tertiary'), HueStep.bright),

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
  'warningLight': ThemeLiteral(0xFFFFD54F),
  'warning': ThemeLiteral(0xFFC08316),
  'warningBright': ThemeLiteral(0xFFFFC107),
  'warningDark': ThemeLiteral(0xFF9A7B00),
  'warningDarker': ThemeLiteral(0xFF553F00),
  'warningPale': ThemeStep(ThemeRef('warning'), HueStep.pale),
  'warningLighter': ThemeStep(ThemeRef('warning'), HueStep.lighter),
  'dangerPale': ThemeLiteral(0xFFFFDAD6),
  'dangerLighter': ThemeLiteral(0xFFFFB4AB),
  'dangerLight': ThemeLiteral(0xFFF79797),
  'danger': ThemeLiteral(0xFFD04A34),
  // The red that says danger in both modes: `dangerLight` is a pale pink that
  // reads as decoration where a warning is meant.
  'dangerBright': ThemeLiteral(0xFFFF1A1A),
  'dangerDark': ThemeLiteral(0xFFB3261E),
  'dangerDarker': ThemeLiteral(0xFF900000),
  'onDanger': ThemeLiteral(0xFFFFFFFF),
  // A status hue's base and its `Bright` are the two set per mode: each is
  // the one that reads as text on that mode's surface. A step derived from
  // such a base follows it, so it differs by mode too.
  'positiveLight': ThemeLiteral(0xFF81C784),
  'positive': ThemeByMode(light: ThemeLiteral(0xFF2E9E4F), dark: ThemeLiteral(0xFF4E9A51)),
  'positiveBright': ThemeByMode(light: ThemeLiteral(0xFF1AA01A), dark: ThemeLiteral(0xFF1AC81A)),
  'positiveDark': ThemeLiteral(0xFF2E7D32),
  'positiveDarker': ThemeLiteral(0xFF005000),
  'positivePale': ThemeStep(ThemeRef('positive'), HueStep.pale),
  'positiveLighter': ThemeStep(ThemeRef('positive'), HueStep.lighter),
  'onPositive': ThemeLiteral(0xFFFFFFFF),
  'severe': ThemeLiteral(0xFF8B5CC7),
  'severePale': ThemeStep(ThemeRef('severe'), HueStep.pale),
  'severeLighter': ThemeStep(ThemeRef('severe'), HueStep.lighter),
  'severeLight': ThemeStep(ThemeRef('severe'), HueStep.light),
  'severeBright': ThemeStep(ThemeRef('severe'), HueStep.bright),
  'severeDark': ThemeStep(ThemeRef('severe'), HueStep.dark),
  'severeDarker': ThemeStep(ThemeRef('severe'), HueStep.darker),
  'neutral': ThemeLiteral(0xFF666666),
  'neutralPale': ThemeStep(ThemeRef('neutral'), HueStep.pale),
  'neutralLighter': ThemeStep(ThemeRef('neutral'), HueStep.lighter),
  'neutralLight': ThemeStep(ThemeRef('neutral'), HueStep.light),
  'neutralBright': ThemeStep(ThemeRef('neutral'), HueStep.bright),
  'neutralDark': ThemeStep(ThemeRef('neutral'), HueStep.dark),
  'neutralDarker': ThemeStep(ThemeRef('neutral'), HueStep.darker),
  'onNeutral': ThemeLiteral(0xFFFFFFFF),

  // Series: things of one kind told apart, radio A from radio B. Each has
  // the ink that reads on it and a form that reads as text on the surface.
  'seriesA': ThemeByMode(light: ThemeLiteral(0xFF6B4BC8), dark: ThemeLiteral(0xFFA08CF0)),
  'onSeriesA': ThemeByMode(light: ThemeLiteral(0xFFFFFFFF), dark: ThemeLiteral(0xFF24124F)),
  'seriesAText': ThemeByMode(light: ThemeLiteral(0xFF5A3DB0), dark: ThemeLiteral(0xFFB9A9F5)),
  'seriesB': ThemeByMode(light: ThemeLiteral(0xFFFF9A00), dark: ThemeLiteral(0xFFFFB000)),
  'onSeriesB': ThemeLiteral(0xFF3A2A00),
  'seriesBText': ThemeByMode(light: ThemeLiteral(0xFF945200), dark: ThemeLiteral(0xFFFFBF1F)),

  // Attention: what a spot or a suggested call says about itself. Every level
  // is a green. The lower one is the duller, and no darker in dark mode than
  // reads on the surface once a worked row fades it: a darker green there is
  // an accent harder to read than the plain label beside it.
  'important': ThemeRef('positiveBright'),
  'lessImportant': ThemeByMode(light: ThemeRef('positiveDarker'), dark: ThemeRef('positive')),
  'self': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  // The ink a worked row fades to, for a panel that draws its own spots: the
  // Spots panel fades the row's every color to 60%.
  'worked': ThemeAlpha(ThemeRef('onSurface'), 0.6),
  // The post-it and its ink, the same in both modes: one that inverts to
  // yellow on olive at night reads as an error banner, not a note.
  'notice': ThemeLiteral(0xFFFCF4A7),
  'onNotice': ThemeLiteral(0xFF15140A),
  'devMode': ThemeByMode(light: ThemeLiteral(0xFFDB7204), dark: ThemeLiteral(0xFFF7A145)),
  'link': ThemeByMode(light: ThemeRef('secondary'), dark: ThemeRef('secondaryLight')),
  // Something not settled yet, as an ink on a plain surface: a call logged
  // incomplete, a peer mid-sync, a confirmation on a service's word.
  'pending': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  // A banner or a pill asking the operator to look before going on, and its
  // ink.
  'caution.background': ThemeByMode(light: ThemeRef('tertiaryPale'), dark: ThemeRef('tertiaryDark')),
  'caution.text': ThemeByMode(light: ThemeLiteral(0xFF311300), dark: ThemeRef('tertiaryPale')),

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
  // Chrome. The header is the same fill in both modes, so what sits on it is
  // chosen against it and not against the mode.
  'header.background': ThemeRef('primary'),
  'header.text': ThemeRef('onPrimary'),
  'tab.text': ThemeAlpha(ThemeRef('header.text'), 0.7),
  'tab.selectedText': ThemeRef('header.text'),
  'tab.indicator': ThemeRef('primaryPale'),
  'statusBar.background': ThemeRef('header.background'),
  'statusBar.text': ThemeRef('header.text'),
  // The yellow reads 4.55:1 on the bar. The red is the lightest that still
  // reads as red, 3.78:1.
  'statusBar.warning': ThemeRef('warningLight'),
  'statusBar.critical': ThemeRef('dangerLighter'),
  'rail.background': ThemeRef('surfaceContainer'),
  'rail.icon': ThemeRef('onSurfaceVariant'),
  // Not `accent`: a destination is a large solid glyph with a bold label on
  // the band, where the accent reads heavier than the destinations around it.
  'rail.selected': ThemeByMode(light: ThemeRef('primary'), dark: ThemeRef('primaryLight')),
  'splitter.background': ThemeRef('header.background'),
  'splitter.grip': ThemeRef('header.text'),
  // The edge one piece of chrome casts on the content beside it, at its
  // strongest. A black shadow is lost on dark surfaces, so dark mode takes a
  // white glow, which needs less strength to read as the same weight, and a
  // hairline to mark the edge the glow blurs. Fully transparent is no line.
  'chrome.shadow': ThemeByMode(light: ThemeAlpha(ThemeLiteral(0xFF000000), 0.16), dark: ThemeAlpha(ThemeLiteral(0xFFFFFFFF), 0.10)),
  'chrome.hairline': ThemeByMode(light: ThemeLiteral(0x00000000), dark: ThemeLiteral(0xFF616161)),
  // The grab line between two panes that share an edge: subdued until the
  // pointer is over it. A half-transparent light line vanishes in the dark
  // glow, so there it rests at black.
  'chrome.grip': ThemeRef('textMuted'),
  'chrome.restingGrip': ThemeByMode(light: ThemeAlpha(ThemeRef('textMuted'), 0.5), dark: ThemeLiteral(0xFF000000)),

  // Content.
  'background': ThemeRef('surface'),
  'text': ThemeRef('onSurface'),
  'textMuted': ThemeRef('onSurfaceVariant'),
  'border': ThemeRef('outline'),
  'divider': ThemeRef('outlineVariant'),
  // What reads AGAINST the surface. `primary` is a fill in this app, never
  // ink: on the dark surface it reads 2.67:1.
  'accent': ThemeByMode(light: ThemeRef('primary'), dark: ThemeRef('primaryBright')),
  // The wash under a selected row or command.
  'selection': ThemeAlpha(ThemeRef('accent'), 0.14),
  // A standout action. It has to stand out on the header and on a surface
  // alike, in both modes.
  'button.action': ThemeRef('primaryBright'),

  // A field, by state. The label keeps one color through focus, and the
  // focused underline is the plain contrast of the mode, not the accent,
  // which competes with the tinted ground some fields sit on.
  'field.label': ThemeRef('textMuted'),
  'field.border': ThemeRef('border'),
  'field.background': ThemeLiteral(0x00000000),
  'field.cursor': ThemeRef('accent'),
  'field.focused.label': ThemeRef('field.label'),
  'field.focused.border': ThemeByMode(light: ThemeLiteral(0xFF000000), dark: ThemeLiteral(0xFFFFFFFF)),
  'field.focused.background': ThemeRef('field.background'),
  'field.disabled.label': ThemeRef('field.label'),
  'field.disabled.border': ThemeAlpha(ThemeRef('text'), 0.12),
  'field.disabled.background': ThemeRef('field.background'),
  'field.error': ThemeByMode(light: ThemeRef('dangerBright'), dark: ThemeRef('dangerLight')),

  // Lists. A row's ground is opaque: the list's own shows wherever no row is
  // drawn.
  'list.background': ThemeRef('surfaceDim'),
  'list.row': ThemeRef('surface'),
  // What a row is scanned by, the callsign and the frequency: past `text`,
  // half way to the plain contrast of the mode, so they stand clear of the
  // columns beside them.
  'list.rowText': ThemeMix(ThemeRef('text'), ThemeByMode(light: ThemeLiteral(0xFF000000), dark: ThemeLiteral(0xFFFFFFFF)), 0.5),
  // The other columns. `textMuted` alone is too faint for a column of data,
  // and `text` would put them level with the callsign.
  'list.rowTextMuted': ThemeMix(ThemeRef('textMuted'), ThemeRef('text'), 0.5),
  'list.rowSelected': ThemeByMode(light: ThemeRef('secondaryPale'), dark: ThemeRef('secondaryDark')),
  'list.rowSelectedText': ThemeByMode(light: ThemeLiteral(0xFF001C3A), dark: ThemeRef('secondaryPale')),
  'list.rowSelectedBorder': ThemeByMode(light: ThemeRef('secondary'), dark: ThemeRef('secondaryLight')),
  // A row pointed at from elsewhere without being the selection: the
  // selected fill at part strength, inside the same border.
  'list.rowHighlighted': ThemeMix(ThemeRef('list.row'), ThemeRef('list.rowSelected'), 0.4),
  'list.header.background': ThemeRef('surfaceContainer'),
  'list.header.text': ThemeRef('textMuted'),
  // `outline`, not `divider`: that one is nearly the header's own ground and
  // the line all but disappears on it.
  'list.header.border': ThemeRef('outline'),
  // Opaque washes, each mixed into the surface a row sits on, so a row
  // painted with one still hides the list's ground. Dark mode needs more of
  // the header's hue to read as a break, and less of the post-it's yellow.
  'list.eventRow': ThemeByMode(light: ThemeMix(ThemeRef('surface'), ThemeRef('primary'), 0.14), dark: ThemeMix(ThemeRef('surface'), ThemeRef('primary'), 0.22)),
  // The rule along an event row's top: the same wash, deeper.
  'list.eventRowBorder': ThemeByMode(
    light: ThemeMix(ThemeRef('surface'), ThemeRef('primary'), 0.35),
    dark: ThemeMix(ThemeRef('surface'), ThemeRef('primary'), 0.5),
  ),
  'list.noteRow': ThemeByMode(light: ThemeMix(ThemeRef('surface'), ThemeRef('notice'), 0.85), dark: ThemeMix(ThemeRef('surface'), ThemeRef('notice'), 0.65)),
  // The operation log's ground, where it has no row to draw. The band, not
  // `list.background`: the log fills a pane, and its headers are this color.
  'log.background': ThemeRef('surfaceContainer'),

  // Dialogs and Modal Panes: a card in the band color, showing as a header
  // and a footer around a body on `dialog.background`.
  'dialog.background': ThemeRef('surface'),
  // The band: a dialog's own card, which shows as its header and footer, a
  // Modal Pane's header, a footer pinned inside one, a section band in a
  // sheet. A step toward `primary` off `surfaceContainer`, which is the tint
  // Material gives a surface raised to a pane's elevation: held here, so
  // that the color named is the color painted.
  'dialog.header': ThemeMix(ThemeRef('surfaceContainer'), ThemeRef('primary'), 0.11),
  'dialog.headerText': ThemeRef('text'),
  // A category heading inside: half way from the surface to the band, a
  // shelf without the weight of the header and footer.
  'dialog.secondaryHeader': ThemeMix(ThemeRef('surface'), ThemeRef('dialog.header'), 0.5),
  'dialog.footer': ThemeRef('dialog.header'),
  'dialog.barrier': ThemeRef('scrim'),
  // The shadow a dialog, a Modal Pane or a sheet casts, the same in both
  // modes.
  'dialog.shadow': ThemeLiteral(0x4D000000),
  // A pane opened full size is a card over the dock: the surface a step
  // toward `primary`, which is what Material's tint makes of it at a modal
  // surface's elevation.
  'pane.fullSize.background': ThemeMix(ThemeRef('surface'), ThemeRef('primary'), 0.11),
  'sheet.background': ThemeRef('surfaceDim'),
  'sheet.row': ThemeRef('surfaceBright'),

  // The logging area, by what it is doing: `new` while a QSO is composed,
  // `edit` while an existing one is changed. The two sets hold the same parts
  // at the same contrast, one in each hue, so the area reads the same in
  // both and only its color says which it is.
  'logging.new.background': ThemeByMode(light: ThemeRef('tertiaryPale'), dark: ThemeRef('tertiaryDark')),
  'logging.new.text': ThemeByMode(light: ThemeLiteral(0xFF311300), dark: ThemeRef('tertiaryPale')),
  'logging.new.accent': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  'logging.new.onAccent': ThemeByMode(light: ThemeRef('onTertiary'), dark: ThemeLiteral(0xFF4C2700)),
  'logging.new.chip': ThemeByMode(light: ThemeRef('tertiaryLighter'), dark: ThemeRef('tertiaryDarker')),
  // A chip that can't be used: its own color muted toward the area and
  // drained of a quarter of its chroma, so it reads as the same chip, asleep.
  // Material draws a disabled chip's label and icon at 38% opacity, so
  // onDisabledChip is the color before that fade, not the one on screen.
  'logging.new.disabledChip': ThemeChroma(ThemeMix(ThemeRef('logging.new.chip'), ThemeRef('logging.new.background'), 0.35), 0.75),
  'logging.new.onDisabledChip': ThemeByMode(
    light: ThemeChroma(ThemeMix(ThemeRef('logging.new.text'), ThemeRef('logging.new.disabledChip'), 0.15), 0.75),
    dark: ThemeChroma(ThemeMix(ThemeRef('logging.new.text'), ThemeRef('logging.new.disabledChip'), 0.3), 0.75),
  ),
  'logging.edit.background': ThemeByMode(light: ThemeRef('secondaryPale'), dark: ThemeRef('secondaryDark')),
  'logging.edit.text': ThemeByMode(light: ThemeLiteral(0xFF001C3A), dark: ThemeRef('secondaryPale')),
  'logging.edit.accent': ThemeByMode(light: ThemeRef('secondary'), dark: ThemeRef('secondaryLight')),
  'logging.edit.onAccent': ThemeByMode(light: ThemeRef('onSecondary'), dark: ThemeLiteral(0xFF002B4C)),
  'logging.edit.chip': ThemeByMode(light: ThemeRef('secondaryLight'), dark: ThemeRef('secondaryDarker')),
  'logging.edit.disabledChip': ThemeChroma(ThemeMix(ThemeRef('logging.edit.chip'), ThemeRef('logging.edit.background'), 0.35), 0.75),
  'logging.edit.onDisabledChip': ThemeByMode(
    light: ThemeChroma(ThemeMix(ThemeRef('logging.edit.text'), ThemeRef('logging.edit.disabledChip'), 0.15), 0.75),
    dark: ThemeChroma(ThemeMix(ThemeRef('logging.edit.text'), ThemeRef('logging.edit.disabledChip'), 0.3), 0.75),
  ),
  // A field in the area, in either state.
  'logging.field.background': ThemeRef('surface'),

  // The Spots panel's filter bar is the same kind of control strip as the
  // logging area's, so it starts from the area's colors; a theme can part
  // them.
  'spots.filter.background': ThemeRef('logging.new.background'),
  'spots.filter.text': ThemeRef('logging.new.text'),
  'spots.filter.chip': ThemeRef('logging.new.chip'),
  // The row of the QSO in the logging area: an echo of the area, so half its
  // ground over the list's, in the hue of what the area is doing.
  'spots.current': ThemeMix(ThemeRef('surface'), ThemeRef('logging.new.background'), 0.5),
  'spots.currentEditing': ThemeMix(ThemeRef('surface'), ThemeRef('logging.edit.background'), 0.5),
  // What an FYI line's icon takes from its category when the message names
  // no color. An operational line has no token: it wears the logging area's
  // accent, whichever state the area is in.
  'fyi.alert': ThemeRef('dangerBright'),
  'fyi.warning': ThemeByMode(light: ThemeRef('warningDark'), dark: ThemeRef('warningBright')),
  // Where a dragged pane may land while a layout is edited; the reader sets
  // how strong the wash is.
  'edit.dropTarget': ThemeByMode(light: ThemeRef('tertiary'), dark: ThemeRef('tertiaryLight')),
  'edit.frame': ThemeRef('primaryBright'),
  // On the tab strip, which is the header's fill in both modes.
  'edit.selectedTab': ThemeRef('primaryDarker'),
  // Over every pane while a layout is edited: heavy and neutral, so a map's
  // tiles and a log's table read alike as blocks to arrange.
  'edit.scrim': ThemeLiteral(0x80808080),

  // A verdict as text or a glyph: how a spot was taken, whether a radio is
  // connected, what a form's row reports. The plain form reads on the surface
  // and on the mode's quieter fills; `onAccent` reads on an accent fill, which
  // is the darker of the two in light mode and the lighter in dark.
  'tone.good': ThemeByMode(light: ThemeRef('positiveDarker'), dark: ThemeRef('positiveLight')),
  'tone.good.onAccent': ThemeByMode(light: ThemeRef('positiveLight'), dark: ThemeRef('positiveDarker')),
  'tone.partial': ThemeByMode(light: ThemeRef('warningDarker'), dark: ThemeRef('warningLight')),
  'tone.partial.onAccent': ThemeByMode(light: ThemeRef('warningLight'), dark: ThemeRef('warningDarker')),
  'tone.bad': ThemeByMode(light: ThemeRef('dangerDarker'), dark: ThemeRef('dangerLight')),
  'tone.bad.onAccent': ThemeByMode(light: ThemeRef('dangerLight'), dark: ThemeRef('dangerDarker')),
  // Something that is up: a connection, a sync, a push that went through.
  'connected': ThemeRef('positive'),
  // A small filled pill beside a call: a verdict on the contact, or a fact
  // about the station.
  'pill.positive.background': ThemeRef('positiveDark'),
  'pill.positive.text': ThemeRef('onPositive'),
  'pill.info.background': ThemeRef('neutral'),
  'pill.info.text': ThemeRef('onNeutral'),
  // An operation with no location, and the ink on any location button.
  'location.missing': ThemeRef('dangerDark'),
  'location.onPin': ThemeLiteral(0xFFFFFFFF),
  // Where a widget failed to build.
  'errorTile.text': ThemeRef('dangerDark'),
  'errorTile.background': ThemeAlpha(ThemeRef('dangerDark'), 0.08),
  'errorTile.border': ThemeAlpha(ThemeRef('dangerDark'), 0.4),
  // Propagation, from good to a severe storm.
  'solar.good': ThemeRef('positive'),
  'solar.fair': ThemeRef('warning'),
  'solar.poor': ThemeRef('danger'),
  'solar.severe': ThemeRef('severe'),
  // Over an invalid field's fill. Stronger over a dark fill, where the same
  // share of red barely lifts it.
  'field.error.wash': ThemeByMode(light: ThemeAlpha(ThemeRef('field.error'), 0.1), dark: ThemeAlpha(ThemeRef('field.error'), 0.2)),

  // A link on the post-it, which is the same paper in both modes.
  'notice.link': ThemeRef('secondary'),
  // A link in the logging area's info lines, on the area's ground.
  'logging.link': ThemeByMode(light: ThemeRef('secondary'), dark: ThemeRef('secondaryPale')),
  // The Time chip while the clock is stopped, the same in both modes.
  'logging.manualTime': ThemeRef('dangerDarker'),
  // What the Spotting chip pulses toward before an auto-respot: it colors
  // text, so each reads at 4.5:1 on its fill.
  'spotting.respotSoon': ThemeByMode(light: ThemeLiteral(0xFF001C99), dark: ThemeLiteral(0xFF7DF9FF)),
  'spotting.respotSoon.onAccent': ThemeByMode(light: ThemeLiteral(0xFF7DF9FF), dark: ThemeLiteral(0xFF001C99)),
  // A letter a suggested call adds: brighter than `important`, so it stands
  // apart from the letters typed beside it.
  'suggestion.added': ThemeByMode(light: ThemeLiteral(0xFF00B400), dark: ThemeLiteral(0xFF3CF03C)),
  // The halo behind a glyph or an emoji. Black carries further than white at
  // the same strength, so light mode takes the fainter one.
  'glyph.glow': ThemeByMode(light: ThemeAlpha(ThemeLiteral(0xFF000000), 0.25), dark: ThemeAlpha(ThemeLiteral(0xFFFFFFFF), 0.4)),
  // The operating style's pills on the FYI line. The alert's ink reads on
  // both, in both modes.
  'fyi.run': ThemeLiteral(0xFF4F8559),
  'fyi.sp': ThemeLiteral(0xFF7787A3),

  // Shadows, each the strength its surface needs.
  'scroll.shadow': ThemeAlpha(ThemeLiteral(0xFF000000), 0.22),
  'palette.shadow': ThemeAlpha(ThemeLiteral(0xFF000000), 0.45),
  'palette.results.shadow': ThemeAlpha(ThemeLiteral(0xFF000000), 0.35),
  'button.action.shadow': ThemeAlpha(ThemeLiteral(0xFF000000), 0.15),
  // The status bar's menu: the bar's own fill lifted, toward white in both
  // modes.
  'statusBar.menu.background': ThemeMix(ThemeRef('statusBar.background'), ThemeLiteral(0xFFFFFFFF), 0.1),
  // The chips beside an operation's station chip: the same hue a step
  // lighter, so the station reads first.
  'operation.chip.companion': ThemeMix(ThemeRef('header.background'), ThemeLiteral(0xFFFFFFFF), 0.25),
  // Over the last screenshot shown, counting the ones that are not.
  'screenshots.more.background': ThemeLiteral(0x8A000000),
  'screenshots.more.text': ThemeLiteral(0xFFFFFFFF),

  // An extension that names no accent, and the glyph on any accent.
  'extension.accent': ThemeLiteral(0xFF52525B),
  'extension.onAccent': ThemeLiteral(0xFFFFFFFF),

  // The postcard is light or dark by its own setting, not by the mode: a set
  // for each. The glow sets a postcard off from a pane of its own tone, so
  // each has one only in the mode where it would melt in.
  'postcard.light.band': ThemeLiteral(0xB3F2F8FA),
  'postcard.light.ink': ThemeLiteral(0xFF222222),
  'postcard.light.glow': ThemeByMode(light: ThemeAlpha(ThemeLiteral(0xFF000000), 0.35), dark: ThemeLiteral(0x00000000)),
  'postcard.dark.band': ThemeLiteral(0xB3121A20),
  'postcard.dark.ink': ThemeLiteral(0xFFEEEEEE),
  'postcard.dark.glow': ThemeByMode(light: ThemeLiteral(0x00FFFFFF), dark: ThemeAlpha(ThemeLiteral(0xFFFFFFFF), 0.35)),
  // The mark that a postcard's options differ from the defaults.
  'postcard.custom': ThemeLiteral(0xFF00BFA5),

  // Home's branding pane: a veil of the surface over the release photo,
  // heavier in dark mode where a bright photo swallows light text, and the
  // product name over it.
  'home.branding.veil': ThemeByMode(light: ThemeAlpha(ThemeRef('surface'), 0.55), dark: ThemeAlpha(ThemeRef('surface'), 0.62)),
  'home.branding.name': ThemeLiteral(0xFF212121),
  // The supporter row: the post-it's paper faded into the surface, fainter at
  // night where the same share of yellow turns olive, under a brown rule.
  'supporter.background': ThemeByMode(
    light: ThemeMix(ThemeRef('surface'), ThemeRef('notice'), 0.28),
    dark: ThemeMix(ThemeRef('surface'), ThemeRef('notice'), 0.1),
  ),
  'supporter.border': ThemeLiteral(0xFFB07B4B),
  // White in every theme: a camera reads a QR code as dark on light.
  'qr.background': ThemeLiteral(0xFFFFFFFF),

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
