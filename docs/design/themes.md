# Themes (RFC)

**Status:** draft. The token vocabulary (§2–§5) is settled; the questions in
§12 are open. Built so far: the token table, holding the tokens something
reads and every step of every hue, with this page's values; the resolver, with
every form of value in §7; theme documents and what they extend, the
operator's own themes, the picker and theme files (§8); the kept colors
(§9); overrides, kept with the view, the layout and the pane they are of and
edited in the layout options (§8); `ThemeScope` around each docked view and
each pane (§9); the `themes` hook, by which an extension offers themes
(§10); and the guards (§1). All of it that an operator sees is behind an
experiment. Everything else on this page is design: the rest of §10.

A theme names every color the app paints with. The operator picks one, an
extension can offer more, and any view, layout or pane can swap the theme or
adjust it. Colors come first; fonts, borders, spacing and backgrounds join as
further groups of the same documents (§11).

Related: [user-interface.md](user-interface.md) (pinned surfaces, wording),
[layouts.md](layouts.md) (pane and view options, layout files),
[settings.md](settings.md) (levels), [panel-scenes.md](panel-scenes.md) and
[../extensions/scenes.md](../extensions/scenes.md) (what a panel is told).

## 1. Three tiers

A color reaches the screen through three tiers of named **tokens**.

| Tier | Answers | Example |
|---|---|---|
| **Theme colors** | What colors does this theme have? | `primary`, `tertiaryPale`, `surface` |
| **Semantic colors** | What does this color mean? | `danger`, `veryImportant`, `band.20m`, `seriesA` |
| **Functional tokens** | What paints this place? | `header.background`, `logging.new.chip` |

A functional token is defined by pointing at a theme or semantic color, and a
semantic color may point at a theme color. Code reads functional and semantic
tokens; a theme author mostly sets theme colors and lets the rest follow. Any
token at any tier can also be given an explicit color.

**Code never names a color literal.** A `Color(0x…)`, a `Colors.*` or a
hand-written light/dark branch is a color no theme can reach. A guard test
(`app/test/guards/color_literals_test.dart`) counts them per file and lets no
count rise. Every file it lists is one that stays: a surface §6 exempts, or a
match that is not a color drawn, such as the mode read that picks a built-in
theme, or an opacity mask.

A second guard (`app/test/guards/theme_docs_test.dart`) holds this page to the
token table by name: every token in the table has a row in §2 to §5, and every
row names a token in the table, or one of the few it lists as designed and not
yet read by anything.

## 2. Theme colors

Three hues, `primary`, `secondary` and `tertiary`, each in seven **steps**:

| Step | Is |
|---|---|
| `…Pale` | The hue as a faint tint: a ground that text sits on |
| `…Lighter` | Two steps toward white |
| `…Light` | One step toward white |
| *(base)* | The hue itself |
| `…Bright` | The hue made vivid: it stands out on the base and on a surface alike |
| `…Dark` | One step toward black |
| `…Darker` | Two steps toward black |

**The steps are absolute.** `tertiaryLight` is lighter than `tertiary` in both
modes. Where the UI needs "the quieter fill", which is a lighter color in
light mode and a darker one in dark, that is a functional token picking a
different step per mode (§5), never a step whose meaning flips.

Each hue has an `on…` ink (`onPrimary`) for text on the base. Text on any other
step is the functional token's business.

A theme that sets a hue's base gets each step it does not set derived from
that base, in the mode it set the base for: the steps of the theme it extends
belong to that theme's base. A step that a new base is made from cannot be
derived from that base in turn (`primary: primaryBright`, or two hues each
made from a step of the other): it keeps the color it had. A hue the theme
leaves alone keeps the steps it had. The built-in theme sets most steps by
hand, and the rest are derived:

| Step | `primary` | `secondary` | `tertiary` |
|---|---|---|---|
| `Pale` | `#BCE9FF` | `#D2E3FC` | `#FFDCC6` |
| `Lighter` | derived | derived | `#E6AB73` |
| `Light` | `#6FC7E0` | `#5B9EDE` | `#D9904C` |
| base | `#006783` | `#005FAF` | `#964900` |
| `Bright` | `#00B4E6` | derived | derived |
| `Dark` | derived | `#3E6096` | `#8C4F20` |
| `Darker` | `#003049` | `#244462` | `#5D3918` |
| `on…` | `#F0F0F0` | `#F0F0F0` | `#F0F0F0` |

A derived step is worked out in OKLCH (§7), holding the hue. The amounts are
the built-in theme's hand-set steps, averaged:

| Step | Lightness | Chroma |
|---|---|---|
| `Pale` | 0.915, or 75% of the way to white where that is lighter | The base's, and 0.045 at most |
| `Lighter` | 60% of the way to white | × 0.65 |
| `Light` | 45% of the way to white | × 0.90 |
| `Bright` | 25% of the way to white | × 1.5 |
| `Dark` | 10% of the way to black | × 0.85 |
| `Darker` | 33% of the way to black | × 0.70 |

Material's `…Container` roles are not part of this vocabulary:
`tertiaryContainer` is `tertiaryPale` in light mode and `tertiaryDark` in dark.
The app fills Flutter's own `ColorScheme` from the tokens (§5, Stock widgets),
so stock widgets keep working.

**Neutrals** differ by mode by nature:

| Token | Light | Dark | Is |
|---|---|---|---|
| `surface` | `#FBFCFE` | `#191C1E` | Every content ground |
| `surfaceBright` | `#FFFFFF` | `#212426` | One step toward the light |
| `surfaceDim` | `#F7F8FA` | `#1E2224` | One step off, under a list |
| `surfaceContainer` | `#DCE4E9` | `#40484C` | The band: a header, a footer, the rail |
| `onSurface` | `#191C1E` | `#E1E3E5` | Body text |
| `onSurfaceVariant` | `#40484C` | `#C0C8CD` | Secondary text |
| `outline` | `#70787D` | `#8A9296` | Borders, faint text |
| `outlineVariant` | `#DCE6E8` | `#283034` | Dividers |
| `shadow` | `#4D000000` | `#4D000000` | Drop shadows |
| `scrim` | `#8A000000` | `#4DFFFFFF` | Behind a modal; dark mode takes a light veil |

The neutral names are Material's because extensions already receive them
(`environment.colors`).

## 3. Semantic colors

### Status

`positive`, `warning`, `danger`, `severe` and `neutral`, each in the same
seven steps. `danger` is the one red: it replaces both `error` and `alert`.

| Step | `positive` | `warning` | `danger` | `severe` | `neutral` |
|---|---|---|---|---|---|
| `Pale` | derived | derived | `#FFDAD6` | derived | derived |
| `Lighter` | derived | derived | `#FFB4AB` | derived | derived |
| `Light` | `#81C784` | `#FFD54F` | `#F79797` | derived | derived |
| base | `#2E9E4F` light, `#4E9A51` dark | `#C08316` | `#D04A34` | `#8B5CC7` | `#666666` |
| `Bright` | `#1AA01A` light, `#1AC81A` dark | `#FFC107` | `#FF1A1A` | derived | derived |
| `Dark` | `#2E7D32` | `#9A7B00` | `#B3261E` | derived | derived |
| `Darker` | `#005000` | `#553F00` | `#900000` | derived | derived |

`severe` is beyond `danger`, a severe geomagnetic storm; `neutral` is a fact,
neither good nor bad. A status fill has an `on…` ink.

| Token | Value | Is |
|---|---|---|
| `onPositive`, `onDanger`, `onNeutral` | `#FFFFFF` | The ink on a fill of that status |

### Attention

What a spot, a suggested call or a chased reference says about itself. The
Spots panel, the suggested-call line and band-map panels all read these.

| Token | Light | Dark | Means |
|---|---|---|---|
| `veryImportant` | a neon green | same | Very rare: a DXCC all-time-new, a rare multiplier |
| `important` | `positiveBright` | `positiveBright` | Something new: a multiplier, a reference, a band, a mode, a day, or an alert the operator asked for |
| `lessImportant` | `positiveDarker` | `positive` | A reference worked but not confirmed |
| `unexpected` | `dangerBright` | `dangerLight` | A sideband wrong for the band, a duplicate |
| `self` | `tertiary` | `tertiaryLight` | The operator's own spot |
| `worked` | `onSurface` at 60% | same | Already worked |

The three levels are green and drawn bold, so luminance is what tells one
from the next: `important` and `lessImportant` sit 2.8:1 apart in light mode
and 1.5:1 in dark. The dark pair is the closer because a worked row fades
its accents to 60%: a darker `lessImportant` there (`positiveDark`, 2.3:1
from `important`) reads at 2.0:1 once faded, below the plain label beside it.

`veryImportant` has no reader yet. Nothing can say "very rare" today: a
scorer's verdict says `newMult` for any multiplier, and a chasing program's
all-time-new is the same verdict for DXCC as for a park (§12). A neon green
does not read as text on the light surface (1.3:1), so there it is a fill
behind dark ink rather than an ink of its own.

### Series

`seriesA` to `seriesD` tell apart things of one kind: radio A and radio B,
lines on a chart. Each has an `on…` ink and a `…Text` form that reads on the
surface.

| Token | Light | Dark | |
|---|---|---|---|
| `seriesA` | `#6B4BC8` | `#A08CF0` | Purple |
| `onSeriesA` | `#FFFFFF` | `#24124F` | |
| `seriesAText` | `#5A3DB0` | `#B9A9F5` | |
| `seriesB` | `#FF9A00` | `#FFB000` | Orange |
| `onSeriesB` | `#3A2A00` | | |
| `seriesBText` | `#945200` | `#FFBF1F` | |
| `seriesC` | `#D6336C` | `#F783AC` | Pink |
| `seriesD` | `#546E7A` | `#90A4AE` | Slate |

### Bands

`band.<name>` for every band the app knows (`extendedBands`), and
`band.other` for anything else. One set of values serves both modes: on a map
the marker's outline carries the contrast. `bandText.<name>` is the same color
moved toward black or white until it reads as text (4.5:1) on the surface.

The eleven colors from 160m to 6m are a sequence, purple to red, and the
sequence repeats: once more from 5m to 13cm, and a third time above that. A
repeat is exact, so 2m is 60m's blue. Where a run has fewer bands than the
sequence has colors, the skipped ones are chosen to keep the busiest bands of
the run far apart.

| Band | Color | |
|---|---|---|
| `2190m` | `#51015C` | 160m's purple, darker as the band gets longer |
| `630m` | `#70017E` | 160m's purple, darker as the band gets longer |
| `560m` | `#9002A3` | 160m's purple, darker as the band gets longer |
| `160m` | `#B402CC` |  |
| `80m` | `#6E20F5` |  |
| `60m` | `#1E3DEB` |  |
| `40m` | `#1686F0` |  |
| `30m` | `#15C2BC` |  |
| `20m` | `#49C215` |  |
| `17m` | `#B9D624` |  |
| `15m` | `#F2F211` |  |
| `12m` | `#E69119` |  |
| `11m` | `#E67919` | Halfway between 12m and 10m |
| `10m` | `#E66119` |  |
| `6m` | `#EB1018` | Red closes the first run |

| VHF and UHF | Color | Same as |
|---|---|---|
| `5m` | `#B402CC` | 160m |
| `4m` | `#6E20F5` | 80m |
| `2m` | `#1E3DEB` | 60m |
| `1.25m` | `#15C2BC` | 30m |
| `70cm` | `#49C215` | 20m |
| `33cm` | `#F2F211` | 15m |
| `23cm` | `#E69119` | 12m |
| `13cm` | `#EB1018` | 6m |

| Above UHF | Color | Same as |
|---|---|---|
| `9cm` | `#B402CC` | 160m |
| `6cm` | `#6E20F5` | 80m |
| `3cm` | `#1E3DEB` | 60m |
| `1.25cm` | `#1686F0` | 40m |
| `6mm` | `#15C2BC` | 30m |
| `4mm` | `#49C215` | 20m |
| `2.5mm` | `#B9D624` | 17m |
| `2mm` | `#F2F211` | 15m |
| `1mm` | `#E69119` | 12m |
| `submm` | `#EB1018` | 6m |

| Anything else | Color | |
|---|---|---|
| `other` | `#808080` | A grey that shows on a light ground and a dark one |

### Others

| Token | Light | Dark | Is |
|---|---|---|---|
| `link` | `secondary` | `secondaryLight` | A link |
| `notice`, `onNotice` | `#FCF4A7`, `#15140A` | same | The post-it and its ink |
| `devMode` | `#DB7204` | `#F7A145` | A developer-only setting |
| `pending` | `tertiary` | `tertiaryLight` | Something not settled yet, as an ink: a call logged incomplete, a peer mid-sync, a confirmation on a service's word |

## 4. Naming functional tokens

`place.part`, or `place.state.part` where a place has states. The part words
are `background`, `text` and `border` throughout; `text` covers icons. A token
that is the whole of its place has no part (`accent`, `divider`).

## 5. Functional tokens

Each row gives the definition for light mode, and for dark where it differs.

### Chrome

| Token | Light | Dark | Paints |
|---|---|---|---|
| `header.background` | `primary` | | App bar, pane headers, tab strips |
| `header.text` | `onPrimary` | | Titles and icons on it |
| `tab.background` | `header.background` | | An unselected tab |
| `tab.text` | `header.text` at 70% | | Its label |
| `tab.selectedBackground` | `header.background` | | The selected tab |
| `tab.selectedText` | `header.text` | | Its label |
| `tab.indicator` | `primaryPale` | | The line under the selected tab |
| `statusBar.background` | `header.background` | | |
| `statusBar.text` | `header.text` | | |
| `statusBar.warning` | `warningLight` | | Engine headroom low |
| `statusBar.critical` | `dangerLighter` | | Engine headroom critical; a status that alerts, as the audio mix muted |
| `statusBar.menu.background` | `statusBar.background` and `#FFFFFF`, mixed 10% | | The menu the bar opens: its own fill lifted, so it reads as the same chrome held off the band |
| `rail.background` | `surfaceContainer` | | Navigation rail |
| `rail.icon` | `onSurfaceVariant` | | |
| `rail.selected` | `primary` | `primaryLight` | The selected destination |
| `splitter.background` | `header.background` | | The bar between panes |
| `splitter.grip` | `header.text` | | Its grip line |
| `chrome.shadow` | `#000000` at 16% | `#FFFFFF` at 10% | What one surface casts on the next: the panes on the rail, the bottom chrome's top edge, the two sides of a surfaces split |
| `chrome.hairline` | none | `#616161` | The line down a surfaces split |
| `chrome.grip` | `textMuted` | | The grab line on a surfaces split, hovered or dragged |
| `chrome.restingGrip` | `textMuted` at 50% | `#000000` | The same line at rest |
| `operation.chip.companion` | `header.background` and `#FFFFFF`, mixed 25% | | The chips beside an operation's station chip: a step lighter, so the station reads first |

`rail.selected` is not `accent`: a destination is a large solid glyph with a
bold label on the band color, where the accent reads 3.9:1, below the
unselected destinations around it.

`chrome.shadow` is a shadow in light mode and a glow in dark, where a black
shadow disappears into the surfaces; the glow needs less strength to read as
the same weight. A fully transparent `chrome.hairline` draws no line: in light
mode the shadow does the whole job. A light line at half strength vanishes
against the glow, so in dark mode the grip rests at black.

### Content

| Token | Light | Dark | Paints |
|---|---|---|---|
| `background` | `surface` | | Any content ground |
| `text` | `onSurface` | | |
| `textMuted` | `onSurfaceVariant` | | |
| `textFaint` | `outline` | | |
| `border` | `outline` | | |
| `divider` | `outlineVariant` | | |
| `accent` | `primary` | `primaryBright` | Section titles, text buttons, progress |
| `selection` | `accent` at 14% | | The wash under a selected row or command |
| `button.background` | `primary` | | A filled button |
| `button.text` | `onPrimary` | | |
| `button.action` | `primaryBright` | | A standout action: New Operation, a sheet's OK |
| `button.action.shadow` | `#000000` at 15% | | Under the New Operation button |
| `field.label` | `textMuted` | | A field's label |
| `field.border` | `border` | | Its line |
| `field.background` | none | | Its ground |
| `field.cursor` | `accent` | | The text cursor and the selection handles |
| `field.focused.label` | `field.label` | | |
| `field.focused.border` | `#000000` | `#FFFFFF` | |
| `field.focused.background` | `field.background` | | |
| `field.disabled.label` | `field.label` | | |
| `field.disabled.border` | `text` at 12% | | |
| `field.disabled.background` | `field.background` | | |
| `field.error` | `dangerBright` | `dangerLight` | The line of a value its field does not recognize |
| `field.error.wash` | `field.error` at 10% | at 20% | Over that field's fill; stronger on a dark fill, which the same share of red barely lifts |

`primary` is a fill in this app and never ink on a surface: on the dark surface
it reads 2.67:1. `accent` is what reads against the surface.

A field is filled only where one of its three grounds is not fully
transparent: a filled field also takes different padding and paints its hover,
so the built-in theme, whose fields have no ground, leaves it off.

A field that inherits its border wears the theme's line: `field.border` at
rest, `field.disabled.border` when disabled, `field.focused.border` at 3px
when focused. Hovered it is `text`, and in error Material's error colors. Its
label is `field.label`, and `field.focused.label` while focused. A decoration
with a border of its own, a search box's rounded outline, keeps its shape and
passes that border through `haloFocusedBorder` for the focused color. A field
built with the app's own decoration takes `field.disabled.label` too, unless
its caller names a label color; a stock field's disabled label stays
Material's, `onSurface` at 38%.

Material offers no theme slot for an unfilled field's line, so the theme's
border resolves by state, and Material paints such a border as it is: ahead
of the line it draws for a filled field, which is another color at rest and
38% where the unfilled one is 12% when disabled. A field that fills itself
therefore states a plain border of its own, and its line is Material's
wherever it sets none: `haloFilledDecoration`, at rest and disabled; the
logging panel's fields, which have a resting line of their own, when
disabled. A guard test reads the source for a decoration, or a decoration
theme, that fills itself and states no border.

A field the THEME fills, because a theme gave fields a ground, is not one of
those: it inherits the border and wears `field.border`, beside a
self-filled field on Material's line. The built-in theme fills none (§12).

`button.background` and `button.text` are not built. `FilledButton.tonal`
reads the same theme as a plain filled button, so colors set there repaint
every tonal button; a filled button is `material.primary` and
`material.onPrimary`.

### Lists

| Token | Light | Dark | Paints |
|---|---|---|---|
| `list.background` | `surfaceDim` | | Under the rows of a list of records: Home's operations |
| `list.row` | `surface` | | |
| `list.rowText` | `text` and `#000000`, mixed 50% | `text` and `#FFFFFF` | What a row is scanned by: the callsign, the frequency |
| `list.rowTextMuted` | `textMuted` and `text`, mixed 50% | | Its other columns |
| `list.rowSelected` | `secondaryPale` | `secondaryDark` | |
| `list.rowSelectedText` | `#001C3A` | `secondaryPale` | |
| `list.rowSelectedBorder` | `secondary` | `secondaryLight` | 3px above and below |
| `list.rowHighlighted` | `list.row` and `list.rowSelected`, mixed 40% | | A row pointed at without being selected, inside the same border |
| `list.header.background` | `surfaceContainer` | | Column and group headers |
| `list.header.text` | `textMuted` | | |
| `list.header.border` | `outline` | | 3px under the header |
| `list.eventRow` | `surface` and `primary`, mixed 14% | mixed 22% | A break or event in the log |
| `list.eventRowBorder` | `surface` and `primary`, mixed 35% | mixed 50% | The rule along its top |
| `list.noteRow` | `surface` and `notice`, mixed 85% | mixed 65% | An annotation row |
| `log.background` | `surfaceContainer` | | Under the rows of the operation log |
| `scroll.shadow` | `#000000` at 22% | | Along the edge of a capped list with more rows past it |

A row's ground is opaque, the washes among them: each is mixed into the
surface, so the list's own ground shows only where no row is drawn. The log
fills a pane and its ground is the band its headers are drawn in; a list of
records sits on `list.background`, a step off the surface, where the band
would read as a panel that failed to load.

### Dialogs and sheets

| Token | Light | Dark | Paints |
|---|---|---|---|
| `dialog.background` | `surface` | | The body of a dialog or a Modal Pane |
| `dialog.header` | `surfaceContainer` and `primary`, mixed 11% | | A dialog's header and footer, a Modal Pane's header, a section band in a sheet |
| `dialog.headerText` | `text` | | |
| `dialog.secondaryHeader` | `surface` and `dialog.header`, mixed 50% | | A category heading inside |
| `dialog.footer` | `dialog.header` | | A footer pinned inside a Modal Pane |
| `dialog.barrier` | `scrim` | | Behind a dialog, a Modal Pane and the command palette |
| `dialog.shadow` | `#000000` at 30% | | What a modal surface casts |
| `palette.shadow` | `#000000` at 45% | | Under the command palette's bar: tight and dark, so the bar sits on top of any view |
| `palette.results.shadow` | `#000000` at 35% | | Under its results |
| `pane.fullSize.background` | `surface` and `primary`, mixed 11% | | The card of a pane opened full size |
| `sheet.background` | `surfaceDim` | | A list sheet |
| `sheet.row` | `surfaceBright` | | |

`dialog.header` is the color that paints. Material tints a surface toward
`primary` by its elevation, 11% at a Modal Pane's, so a band given as
`surfaceContainer` would paint as another color; the tint is in the token
instead, and a Modal Pane is raised for its shadow only. A dialog's own
card paints the same band, so a dialog and a Modal Pane read as one family.
A pane opened full size is raised the same way, and
`pane.fullSize.background` holds the tint for the same reason.

### Logging area

| Token | Light | Dark | Paints |
|---|---|---|---|
| `logging.new.background` | `tertiaryPale` | `tertiaryDark` | The area while logging a new QSO |
| `logging.new.text` | `#311300` | `tertiaryPale` | |
| `logging.new.accent` | `tertiary` | `tertiaryLight` | The focused field's border, a selected chip, the log button |
| `logging.new.onAccent` | `onTertiary` | `#4C2700` | What is drawn on an accent fill |
| `logging.new.chip` | `tertiaryLighter` | `tertiaryDarker` | Secondary-control chips |
| `logging.new.disabledChip` | `logging.new.chip` and `logging.new.background`, mixed 35%, desaturated 25% | | A chip that can't be used: the same chip, muted |
| `logging.new.onDisabledChip` | `logging.new.text` and `logging.new.disabledChip`, mixed 15%, desaturated 25% | the same, mixed 30% | Its label and icon, which Material draws at 38% opacity over the disabled chip: the color as given, before that fade |
| `logging.edit.background` | `secondaryPale` | `secondaryDark` | The area while editing an existing QSO |
| `logging.edit.text` | `#001C3A` | `secondaryPale` | |
| `logging.edit.accent` | `secondary` | `secondaryLight` | |
| `logging.edit.onAccent` | `onSecondary` | `#002B4C` | |
| `logging.edit.chip` | `secondaryLight` | `secondaryDarker` | |
| `logging.edit.disabledChip` | `logging.edit.chip` and `logging.edit.background`, mixed 35%, desaturated 25% | | |
| `logging.edit.onDisabledChip` | `logging.edit.text` and `logging.edit.disabledChip`, mixed 15%, desaturated 25% | the same, mixed 30% | |
| `logging.field.background` | `surface` | | A field, in either state |
| `logging.link` | `secondary` | `secondaryPale` | A link in the area's info lines |
| `logging.manualTime` | `dangerDarker` | | The Time chip while the clock is stopped |
| `spotting.respotSoon` | `#001C99` | `#7DF9FF` | What the Spotting chip pulses toward before an auto-respot |
| `spotting.respotSoon.onAccent` | `#7DF9FF` | `#001C99` | The same while the chip is selected |
| `suggestion.added` | `#00B400` | `#3CF03C` | A letter a suggested call adds: brighter than `important`, apart from the letters typed |
| `glyph.glow` | `#000000` at 25% | `#FFFFFF` at 40% | The halo behind a glyph or an emoji |

The two sets hold the same parts, so the area is drawn once and only its
state picks the set. In the widget tree that is `LoggingColors`, a
`ThemeExtension` the area puts in the theme around its controls:
`LoggingColors.of(context).accent` is the accent of whichever state the area
is in, and a control never asks which. Outside an area it answers with the
`new` set. The area does not change the `ColorScheme`: a stock widget inside
it paints the same roles as anywhere else.

What borrows the area's look reads the same set, with no token of its own
for it: the keyer strip and the FYI line, which sit in it; the Logs view's
edit panel, which is the `edit` set; the Spots panel's slide-to-log action,
which is the `new` accent; and the map's marker for the QSO in the area, in
the accent of the area's state. An FYI line of the `operational` category
wears the area's accent, so it follows the state too; an alert and a warning
have a token each, below, and keep it in both states.

### Spots, notices, layout editing

| Token | Light | Dark | Paints |
|---|---|---|---|
| `spots.current` | `surface` and `logging.new.background`, mixed 50% | | The row of the QSO being logged |
| `spots.currentEditing` | `surface` and `logging.edit.background`, mixed 50% | | |
| `spots.boost` | `primary` at 14% | | A row an assistant boosted |
| `spots.filter.background` | `logging.new.background` | | The filter bar above the list |
| `spots.filter.text` | `logging.new.text` | | |
| `spots.filter.chip` | `logging.new.chip` | | A pill on the bar |
| `fyi.alert` | `dangerBright` | | An alert's icon, when the message names no color |
| `fyi.warning` | `warningDark` | `warningBright` | A warning's |
| `fyi.run` | `#4F8559` | | The Run pill on the FYI line; the alert's ink reads on it |
| `fyi.sp` | `#7787A3` | | The S&P pill |
| `notice.link` | `secondary` | | A link on the post-it, the same paper in both modes |
| `caution.background` | `tertiaryPale` | `tertiaryDark` | A banner or a pill asking the operator to look before going on: an account waiting on a choice, QSOs to review, QSOs that could not be read, an extension off the stable channel |
| `caution.text` | `#311300` | `tertiaryPale` | |
| `edit.frame` | `primaryBright` | | Pane outlines while editing a layout |
| `edit.selectedTab` | `primaryDarker` | | |
| `edit.scrim` | `#80808080` | | |
| `edit.dropTarget` | `tertiary` | `tertiaryLight` | Where a dragged pane may land; the reader sets the wash's strength |

### Verdicts and states

| Token | Light | Dark | Paints |
|---|---|---|---|
| `tone.good` | `positiveDarker` | `positiveLight` | A verdict as text or a glyph: how a spot was taken, whether a radio is connected, what a form's row reports |
| `tone.good.onAccent` | `positiveLight` | `positiveDarker` | The same on an accent fill |
| `tone.partial` | `warningDarker` | `warningLight` | |
| `tone.partial.onAccent` | `warningLight` | `warningDarker` | |
| `tone.bad` | `dangerDarker` | `dangerLight` | |
| `tone.bad.onAccent` | `dangerLight` | `dangerDarker` | |
| `connected` | `positive` | | Something that is up: a connection, a sync, a push that went through |
| `pill.positive.background` | `positiveDark` | | A small filled pill beside a call: a verdict on the contact |
| `pill.positive.text` | `onPositive` | | |
| `pill.info.background` | `neutral` | | The same pill for a fact about the station |
| `pill.info.text` | `onNeutral` | | |
| `location.missing` | `dangerDark` | | The location button of an operation that has none |
| `location.onPin` | `#FFFFFF` | | The ink on a location button and a GPS avatar |
| `solar.good` | `positive` | | A propagation rating or an index reading |
| `solar.fair` | `warning` | | |
| `solar.poor` | `danger` | | |
| `solar.severe` | `severe` | | A severe storm, which the K scale reaches |
| `errorTile.text` | `dangerDark` | | The tile where a widget failed to build |
| `errorTile.background` | `dangerDark` at 8% | | |
| `errorTile.border` | `dangerDark` at 40% | | |

An accent fill is the darker of a mode's two fills in light mode and the
lighter in dark, so a tone's `onAccent` is the step from the other end. The
plain form does not read there: `dangerLight`, dark mode's `tone.bad`, is
1.2:1 on that mode's amber accent.

The error tile reads the built-in theme's values under any selection: it is
drawn where a build failed, and takes nothing from the tree around it.

### Single places

| Token | Light | Dark | Paints |
|---|---|---|---|
| `extension.accent` | `#52525B` | | The icon tile of an extension that names no accent: the neutral the catalog site uses |
| `extension.onAccent` | `#FFFFFF` | | The glyph on any extension's accent |
| `screenshots.more.background` | `#8A000000` | | Over the last screenshot shown, counting the rest |
| `screenshots.more.text` | `#FFFFFF` | | |
| `postcard.light.band` | `#B3F2F8FA` | | The text band of a postcard on a light map |
| `postcard.light.ink` | `#222222` | | |
| `postcard.light.glow` | `#000000` at 35% | none | Around it on a pane of its own tone |
| `postcard.dark.band` | `#B3121A20` | | The same on a dark map |
| `postcard.dark.ink` | `#EEEEEE` | | |
| `postcard.dark.glow` | none | `#FFFFFF` at 35% | |
| `postcard.custom` | `#00BFA5` | | The mark that a postcard's options differ from how it comes |
| `home.branding.veil` | `surface` at 55% | at 62% | Over Home's release photo; heavier in dark mode, where a bright photo swallows light text |
| `home.branding.name` | `#212121` | | The product name over it |
| `supporter.background` | `surface` and `notice`, mixed 28% | mixed 10% | The supporter row: the post-it's paper faded into the surface |
| `supporter.border` | `#B07B4B` | | The rule along its top |
| `qr.background` | `#FFFFFF` | | Behind a QR code: a camera reads it as dark on light, in any theme |

A postcard is light or dark by its map's style, not by the mode, so it has a
set for each. Its glow sets it off from a pane of its own tone: each set's
glow is fully transparent in the mode where the postcard already stands out.

### Stock widgets

`material.<role>` is what Flutter's own widgets paint with: the `ColorScheme`
roles whose meaning is not a theme color's. Material's `secondary` is the
lighter step in dark mode, which no theme color is. App code reads the tokens
above, not these; they exist so a theme reaches a stock widget too. For the
four tertiary roles a guard holds that: they are the logging area's orange in
the built-in theme, and a control in the area that read one would stay orange
while a QSO is edited.

| Token | Light | Dark |
|---|---|---|
| `material.primary`, `material.onPrimary` | `primary`, `onPrimary` | |
| `material.primaryContainer` | `primaryPale` | `primary` |
| `material.onPrimaryContainer` | `#001F29` | `primaryPale` |
| `material.secondary` | `secondary` | `secondaryLight` |
| `material.onSecondary` | `onSecondary` | `#002B4C` |
| `material.secondaryContainer` | `secondaryPale` | `secondaryDark` |
| `material.onSecondaryContainer` | `#001C3A` | `secondaryPale` |
| `material.tertiary` | `tertiary` | `tertiaryLight` |
| `material.onTertiary` | `onTertiary` | `#4C2700` |
| `material.tertiaryContainer` | `tertiaryPale` | `tertiaryDark` |
| `material.onTertiaryContainer` | `#311300` | `tertiaryPale` |
| `material.error` | `dangerBright` | `dangerLight` |
| `material.onError` | `onDanger` | `#680003` |
| `material.errorContainer` | `dangerPale` | `material.error` |
| `material.onErrorContainer` | `#410002` | `material.onError` |
| `material.surfaceContainer` | `#F1F3F6` | `surfaceBright` |

Of the neutrals (§2), `surface`, `onSurface`, `onSurfaceVariant`, `outline`
and `outlineVariant` fill the roles of the same name, and `surfaceContainer`
fills `surfaceContainerHighest`. `surfaceBright`, `surfaceDim`, `scrim` and
`shadow` are read by the app only: the roles of those names, like every role
this list lacks, keep the value Flutter derives for them.

`surfaceContainer` does not fill the role of its own name. That role is what
stock menus paint with, and `material.surfaceContainer` fills it: a step off
the surface a menu opens over, darker in light mode and lighter in dark. On
the band itself the error red reads 3.0:1 in light mode and a tag pill loses
its edge. An extension panel naming `surfaceContainer` gets the token, the
band, not the role.

## 6. What a theme does not reach

**Panels with a face of their own.** Maps, the waterfall, the rotator, the
LCD clock and radio faces paint with colors that belong to the thing drawn, not
to the app. Each offers named **styles** (a map's `color`, `gray`, `muted`,
`contrast`, `teal`; a waterfall's `classic`, `heat`, `gray`), and may offer one
more, `theme`, built from the tokens: a waterfall running `surface` to
`primary` to `primaryBright`.

**Pinned surfaces.** The onboarding, release and tester overlays, the splash,
the logo and the map callout keep the built-in light theme under any selection
([user-interface.md](user-interface.md)).

**Brand colors an extension names.** A manifest's `accentColor`, an activity's
or a chasing program's `color`, and the colors a scene's layers name are that
program's own, the same in every theme. One parser reads them all
(`parseExtensionColor`), over the reader a theme's own colors go through
(`parseHexColor`), so the notation is one.

**Platform conventions.** The Windows close button lights up in the red every
Windows app uses, and a QR code sits on a white quiet zone for a camera to
read.

**A color that arrives at run time** and is moved toward black or white from
there: a pane's own header, a chip's own fill. One the theme knows by name
gets a token that mixes it.

## 7. Values

A token's value is one of:

| Form | Meaning |
|---|---|
| `"#RRGGBB"`, `"#AARRGGBB"` | A literal, in the notation extensions already use |
| `"tertiaryPale"` | Another token's value |
| `{ from, mix, lighten, darken, saturate, desaturate, alpha }` | A manipulation of `from`, a literal or a token |
| `{ light: …, dark: … }` | A different value per mode, each any of the forms above |

Operations apply in the order listed, so key order in a file never matters.
Every amount is from 0 to 1.

- `mix: [value, amount]` blends toward another color, each channel on its own
  and the opacity among them: a wash mixed into an opaque ground is opaque.
- `lighten` and `darken` move the color's lightness in OKLCH by that much of
  the whole range from black to white, so `0.1` looks like the same step on a
  yellow as on a blue. The hue holds. A color too vivid for its new lightness
  gives up chroma until sRGB can show it.
- `saturate` and `desaturate` scale its chroma by that share: `saturate: 0.5`
  is half as much again, and `desaturate: 1` is the grey of the same
  lightness. A color already as vivid as sRGB can show stays as it is:
  saturating never leaves it with less chroma than it had.
- `alpha` sets the opacity.

A theme's value names its `from`. In an override, `from` defaults to the
inherited value of the token being set, so `{ "darken": 0.1 }` reads "this, a
little darker".

**Nothing in a theme stops it from drawing.** A value that cannot be read (a
color without its quotes or its `#`, an amount out of range, a key that is not
one of the above), a name that is not a token, a reference to a token nobody
defines and a reference cycle each cost the tokens involved and nothing else.
Those stay as the theme it extends has them, by definition and not by color:
a token the parent points at `surface` follows the child's `surface`. A hue's
base that is lost this way takes none of its steps with it. The theme reports
what was wrong, in itself and in the themes it extends.

## 8. Themes and overrides

A **theme** gives values to tokens for one or both modes. It `extends` another
theme, the built-in `ham2k` one unless it says otherwise, and that one defines
every token, so every theme is complete.

```yaml
ham2k-theme: 1
key: night-ops
name: Night Ops
extends: ham2k
modes: [dark]
dark:
  surface: "#0A0000"
  onSurface: "#FF6B5E"
  primary: { from: surface, lighten: 0.08 }
  band.20m: "#7BE04A"
```

`colors` sets a token in both modes, where a value may still give each mode
its own (§7), or name one mode and leave the other alone. `light` and `dark`
set a token in that mode only, over `colors`, and a value there is one
color: one for each mode belongs in `colors`.

`modes` lists the modes a theme is made for. A theme made for one draws in it
whatever Theme Mode says, and the setting shows that the theme decides. A
theme that lists none takes the modes of the theme it extends, and one that
extends the built-in theme is made for both.

A chain of themes stops at one that is missing, or that extends a theme
already in it: the theme draws on the built-in one from there and reports it.
A document whose `ham2k-theme` is a later version than the app knows is
refused whole, and so is one that takes the key `ham2k` or a key longer than
64 characters. A key with a `:` in it, which is what an extension theme's id
is told by (§10), is refused where a theme comes in, in a file being
imported and in an extension's answer; a theme already stored under one
still reads, so that it can be picked, exported and deleted. In a document the
app can read, a key that is not one of these is reported and read past, as a
misspelled `colour` would otherwise be a theme that changes nothing. What is
reported about a theme is the same in either mode: what is wrong in its dark
half is reported while it draws in light.

The app comes with four **sample** themes beside the built-in one, Night Ops,
Park Ranger, Beachfront and Iron Oxide: one made for a single mode, and three
that give each mode its own neutrals and recolor the hues too. They
are examples as much as themes, and the first of them is of how an extension
offers one: a core extension (`extensions/core/sample-themes`) answers them
from the `themes` hook (§10), so each is `ext:sample-themes:<key>`
(`ext:sample-themes:night-ops`). A
selection, an override's `theme` or an `extends` that names Night Ops by its
bare key, as it was keyed while it shipped inside the app, finds it still, unless the operator has a theme of
their own under that key. An import never takes such a key (an exported
Night Ops comes back as `night-ops-2`): a selection stored under the bare
key would otherwise put the copy in use. High Contrast, a sample no longer,
keeps its bare key the same way: a device that had it picked, under either
key, draws from the colors kept for it and says it is not on the device,
as for any theme that is gone. Neither an extension's theme nor the built-in one
can be renamed, changed or deleted: the operator exports one, edits the file
and imports it as a theme of their own.

The operator's own themes are the list `general.themes`, each document as its
file decodes, so they follow the account as a CW message set does. They are a
set of that kind (`ThemeSetCategory`), in the same manager as one list
(`SetCategory.flat`): rename, export, delete and import, with no folders to
file a theme in and no copy made of one, since a theme is started from a
file. Unlike the other kinds, which each have a picker of their own, a theme
is picked in the manager (`SetCategory.pickInManager`): a tap on one selects
it, and its ⋮ holds the rest. A stored document this version cannot read is skipped and stays stored,
for the version that can; one under a key already taken is skipped.

There is no theme editor. A theme is changed by exporting it, editing the
file and importing it again, so a file whose key one of the operator's themes
has asks whether to replace that theme or keep both; kept beside it, it
lands under a numbered key. Exporting the built-in theme
writes a theme that extends it and sets nothing, to start one from. An
import is not put in use.

A theme file is `.h2kthm`: YAML, which takes a JSON file as it is, read like
`.h2klyt` and `.h2kkey`, and registered with each OS so that opening one
offers the import. What is not a theme, or is one of a later version, is
refused. A theme with something wrong inside it is imported and draws: the
import says how many problems it has, and its row in the manager lists them,
in the resolver's own English, since they name the file's keys and tokens.

An **override** is a partial theme attached to a scope. It can name a
different `theme`, force a `mode`, set tokens under `colors`, or `adjust`
tokens in bulk by name or by prefix (`"band.*"`, `"*"`).

```yaml
theme: night-ops
mode: dark
colors:
  surface: "#102030"
adjust:
  "band.*": { darken: 0.1 }
```

Scopes, outermost first: the app, a view, one layout of it, one pane of that
layout. The app's is no override: its theme and its mode are the two
settings. The other three are overrides, each kept with what it is of:

- **A view's**, for every layout of it, is layout data of its own
  (`operation.viewTheme`), outside any one layout.
- **A layout's** is in the layout's own options and **a pane's** in that
  pane's (`PaneLayoutOptions.themeOverride`, [layouts.md](layouts.md)). So
  they are saved and discarded with the layout, the wide arrangement's are
  not the narrow one's, a layout duplicated takes them along, and a layout
  file carries them.

There is no override for the whole app, and none for a kind of panel
wherever it is placed.

An override's mode is kept beside the rest of it, as the option Theme Mode
(`themeMode`), so that a build with themes off still draws a pane set to
Dark. Read, the two are one override (`themeLayer`), the option over a `mode`
the override itself names.

Resolving a scope:

1. Collect the overrides from the view down to the scope.
2. The innermost one naming a `theme` picks the theme and restarts the chain
   there: a whole new theme replaces what was above it.
3. The innermost one naming a `mode` picks the mode; without one, the app's.
   A theme made for one mode draws in it all the same.
4. Start from that theme and mode and lay each remaining override over the
   colors under it, in order, the one that named the theme first.

Within one override:

- **`colors`** sets tokens as a theme does, and what is defined from a token
  follows it: a hue's base set here gets its steps from it (§2). A
  manipulation with no `from` is made from the color the token has under
  this override (§7), which is neither the theme's nor the built-in one's
  once an override above has set it.
- **`adjust`** puts every token a pattern names through a manipulation that
  names no `from`. A pattern is a token's name, or the start of several
  followed by `*`. Patterns apply broadest first, each over the last, a name
  after every prefix: `"*"` and then `"band.*"` are both for a band, in
  whatever order the document has them.
- An adjustment is of a token's color, over whatever made it: its own
  opacity, and what the overrides above did to it. A token made from one
  the same pattern adjusts is the exception. It keeps how it is made and
  follows that token: under `"*"` the header, defined as `primary`, is
  darkened once, as `primary`, and not once more as itself; the selection is
  still the accent at its own opacity; and an override further in that sets
  `primary` still moves the header.
- A hue's steps are colors of their own to an adjustment. Under `"*"` or
  `"tertiary*"` each is adjusted as the color it was, set by hand or
  derived; `"tertiary"` alone moves the base, and with it only the steps the
  theme left to be derived.
- A token an adjustment mixes toward (`mix: [surface, 0.3]`) is the color
  that token had.
- A token in both is what `colors` says. The color set is the one meant, not
  that color adjusted, and `{ "darken": 0.1 }` there is of the color the
  override found. A hue's base set in `colors` gets its steps from it there
  too, and those are not adjusted.

**Nothing in an override stops a scope from drawing**, as nothing in a theme
does (§7). A field or a value that cannot be read costs that field or token,
and the rest of the override applies; what cannot be resolved once the
override is laid over a theme, a cycle among the tokens it sets, leaves those
tokens as they were under it. A `theme` nobody has (deleted, or not synced to
this device yet) leaves the scope in the theme it had, with the rest of that
override applied. Each is reported, named by its scope (`override "pane"`),
and a scope reports the same problems in either mode.

The result depends on nothing but the theme, the mode and the chain, and is
cached by them: a scope gets the identical `ThemeData` on every rebuild.
Without that, each rebuild starts a theme animation that flickers the header's
icons.

The selected theme is the setting `general.colorTheme`, beside
`general.themeMode` and each device's own as that is. Not `general.theme`:
`theme` is a name Theme Mode answers to in a typed command and in an
extension's `updateSetting`, and its row is labelled Color Theme so that
`SET THEME DARK` still names one setting. A key no theme on the device has
is not selectable. The row opens the themes' manager, its only dialog, where
a tap on a theme selects it and the manager stays open to try another; the
row keeps every theme as an option all the same, for what searches and sets
it without opening it. The command `THEME` opens that row, and `THEME <name>`
selects a theme by its name, by how that begins, or by words that each begin
a word of it (`THEME OPS`).

**Where an override is edited.** The layout options of a pane and of a view
([layouts.md](layouts.md)) have a **Color Theme** select where Theme Mode
was:

- **Same as the app**, **Light** and **Dark**, which are what Theme Mode
  offered and store what it stored.
- **Each theme**, which stores an override naming it and nothing else.
- **Override…**, which opens the override in a dialog: its theme and its
  mode picked from selects, and its `colors` and `adjust` as text, written as
  a theme file writes them. What is wrong is listed under the text as it is
  typed, in the resolver's own English, and is kept with the rest, as a
  theme's is; only text that is no map at all cannot be kept, and where the
  parser says why, its message and line are shown. A `theme` or a `mode`
  typed there is reported and dropped: the selects hold them, and a `mode` a
  layout file wrote inside the override opens in its select. A number a
  layout cannot store (`.nan`, `.inf`) is kept as its text, which the
  resolver then reports.

An override that is more than a mode or a theme shows the select at
Override…, with **Edit Override…** under it, since picking the row already
picked changes nothing.

The view's options have a second select, **Color Theme for All Layouts**,
which is the view's override. It is offered where a view can have more than
one layout, and where the view already has one to take off. Restore Defaults
there is of the one layout and leaves it alone.

Both are part of the layout being edited: drawn as they change, in the
options pane too, kept by Save and dropped by Discard, and a change to either
is a change leaving the layout asks about. With themes off the select is Theme Mode as it was,
and an override a layout keeps is kept and not drawn.

What each scope paints:

- **The app's** is the app's own theme: everything outside a docked view,
  Settings and the status bar included.
- **A view's**, with its layout's over it, is the view with its header and
  its dock: the dividers, and each pane's header. A pane's header is the
  layout's and not the pane's, since a strip of tabs is shared by several
  panes. So a layout set to Dark turns its header too. Home's is its
  operations list; Logs and Chase, which it shows in place, are views of
  their own, and Settings and Maps are the app's.
- **A pane's** is the pane's body, on that theme's ground: a pane paints
  none of its own, and its text over the view's ground would be dark on dark
  for a pane set to the other mode.
- **What opens over a view**, a dialog or a Modal Pane, draws in the view's
  theme whichever of its panes opened it, and follows it while open. A menu
  draws in the theme of where it opens.

With themes off, a layout's Theme Mode reaches its dock and not the view's
header, and a pane's wraps the pane.

## 9. In the widget tree

- One **token table**: name, tier, description and built-in definition. The
  typed accessors, the file validator, this page's tables and what extensions
  are told all come from it, and a guard fails when this page and the table
  disagree. Today it is `ham2kThemeTokens`, in
  `packages/halo_core/lib/src/theme`: name and built-in definition only, held
  to this page by name (§1).
- **`HaloTokens`** is the resolved theme in the widget tree, a `ThemeExtension`
  beside the `ColorScheme` and `HaLoColors` it fills:
  `HaloTokens.of(context)['sheet.row']`. A guard checks every name written at
  such a read against the table.
- The **resolver** is plain Dart with no Flutter import, colors as ARGB
  integers, so a command-line tool checks a theme with the code that draws it.
  The packer an extension author runs is a Node script and cannot run it: it
  needs a validator of its own, held to the same fixtures.
- `buildHaLoThemeFrom(HaloTokens)` builds the app's theme from a resolved
  one, in the mode it was resolved for; `buildHaLoTheme(Brightness)` is the
  built-in theme, one cached instance per mode.
- **`ThemeService`** holds the themes and the one selected, and hands out
  the theme of a place (`themeAt`, a `ThemePlace` being the overrides of a
  view, of its layout and of a pane): the identical `ThemeData` for as long
  as its colors are the same, whichever places share them, and Theme Mode as
  the theme decides it. The app root takes the app's (`themeFor`).
  `overrideProblems` is what the Override dialog lists.
- A **`ThemeScope`** widget wraps its child in the theme of a place, and
  follows the settings itself, since a theme imported while a view is open
  changes no widget above it. `DockHost` puts one around each docked view
  with its header (`withViewTheme`) and one around each pane's body. The
  view's sits below the view's State: what that State reads of the theme, it
  reads through the context its builder is handed, or `viewContext`.
- **`ModalTheme`** (`halo_widgets`) is how what opens over a view finds the
  view's theme: a view registers its theme there, and `showHaloDialog`, a
  Modal Pane and a picker's frame take the one of the view they were opened
  in, or of the view on screen when opened from above every view.
- The selected theme's resolved colors are kept in the device's preferences
  (`themeCache`: its key, and the colors of each mode it is made for),
  rewritten when they change, so the first frame is right before the
  extension runtime starts. A theme whose document is not on the device (not
  synced yet, deleted on another device, its extension gone) keeps drawing
  from them, and the Color Theme row says so; with none kept it draws as the built-in
  theme. A token the kept colors lack takes the built-in theme's. An override
  is laid over the kept colors as over a theme, but they are colors and no
  longer definitions: a token set there moves no other, where over the
  theme's document a hue's base would move its steps and the header.
- The map script takes resolved colors instead of a dark flag. An HTML
  panel's document gets the colors as CSS custom properties on its root,
  `--h2k-<name>` with a token's dots as dashes, in CSS's notation
  (`#RRGGBBAA`, where the app writes `#AARRGGBB`). A pane keeps one web view
  and loads another document, or the same one in another theme's colors,
  into it.
  No `color-scheme` and no default colors are set for it: the document is the
  extension's.

## 10. Extensions

New surface, in the open API level. All but the last is built
([../extensions/themes.md](../extensions/themes.md),
[../extensions/host.md](../extensions/host.md)); the last is design.

- A **`themes`** hook category: `getThemes()` returns theme documents, asked
  each time the extensions activate and kept in a device pref
  (`offeredThemes`), as `keyerSets` is, so that a theme in use has its
  document at launch, before the extensions have said it again. A hook that
  failed, or has not answered yet, keeps what it offered. A theme's id is
  `ext:<hook key>:<theme key>`, and its own key holds no `:`, so the last one
  in an id is where the key starts. An id is 200 characters at most, which is
  the longest name an override's `theme` reads; a theme whose id would be
  longer is left out as a document that is no theme is. Its `extends` of a
  bare key names another
  theme of the same hook: an extension names its own themes and cannot know
  what else a device has. It is read-only, and the operator exports it, under
  its own key, to make one of their own from it. The file keeps an `extends`
  as the id it was read as: the copy draws over the extension's theme, where
  a bare key would find a theme of the operator's by that name, or none. A
  typed `THEME` matches an extension's theme by its name and its own key,
  never by the words of its id. Wherever themes are listed
  (the manager, a scope's select and its override), an
  extension's has the extension's name in small text under its own. A core
  extension's has none: it is the app's own, never named to the operator, and
  its themes list as the built-in one does. A
  document that is no theme is left out and reported against the hook's key;
  one with something wrong inside it is offered and says what, as a file's is.
  While its extension is off, a theme in use is one whose document is not
  here (§9): it draws from the colors kept for it, and is listed by the name
  kept with them. The themes are asked for again when the language changes,
  since each is kept under the name it was given in the language asked in.
- **`environment.colors`** carries every token of the theme the pane draws
  in, its scope's overrides applied, with the theme's key as
  `environment.theme`; and `error` and `onError`, which are not tokens, as
  `material.error` and `material.onError`. One environment for every
  extension, whatever API it declares. An opaque color is `#RRGGBB`, a
  translucent one `#AARRGGBB`, except the twelve names every level tells
  (`extensionColorRoles`): a panel built before themes may put those where
  only `#RRGGBB` is read, so a translucent one is told as it looks over
  `surface`, and read by name as told. One table in `halo_core`
  (`extensionColorValues`) serves the environment, the parser,
  `host.theme.get` and the CLI host.
- **A name told is a color.** The one parser (`parseExtensionColor`) reads a
  name from that table wherever a scene, a grid or the FYI line takes a
  color. A scene's colors are read when its document is, in the theme of its
  pane, so the scene keeps that theme (`PanelScene.tokens`) and is read again
  for another, lending nothing across the two; a grid's, a layer's text and
  an FYI message's are kept as written and read where they are drawn. An
  accent (a reference's, a goal's, a program's, an activity's) stays
  `#RRGGBB`: it is the program's own color, not the theme's.
- **`host.theme.get()`** serves hooks that are not panels: the app's own
  theme in the mode it is in, with no scope and no event for a change.
- **`host.themes.override({ key, scope, patch })`** and
  **`host.themes.clear(key)`**, behind a `requiresThemeControl` grant, for
  any hook of the extension. A scope is a view, one layout of it, or the
  pane holding a panel (`ThemeLayerScope`); there is none for one operation
  and none for the whole app. A panel named by its descriptor reaches every
  pane holding an instance of it, under a layer naming that instance. A
  layer sits over the operator's override at its scope, in `ThemePlace`'s
  chain, and is held in memory only (`ExtensionThemeLayers`), sixteen to an
  extension, each patch at most 16 KB as JSON. Across a runtime restart
  every layer stays drawn, marked stale, until the new runtime has
  activated; one stated again by then is kept as it was, and the rest go,
  so the colors do not blink and a removed extension leaves none. An
  assistant states its own again when called with `open`. The status bar
  says, naming the extension, when a layer changes the colors and when one
  is taken away, as for a setting or a layout an extension changes, and a
  change that fails on the way is a notice; a layer stated again as it
  holds says nothing, and so a patch that sets nothing, or names a layout
  the view does not keep, is refused `invalid` rather than announced.
  Where the app draws no themes a layer is refused `unavailable`, and one
  taken away says nothing. A layout document an extension applies keeps a
  view's or a pane's `themeOverride` only under the same grant, read after
  the document is; otherwise it is left out and the answer says
  `themeDropped`, since what a layout stores outlives the runtime and is
  the operator's to see.
- A scorer's verdict carries how many multipliers a candidate is worth (§3).

## 11. Getting there

| # | Lands | The operator sees |
|---|---|---|
| 1 | The token table, the literals moved onto it in slices, the guard | Nothing, apart from near-duplicates merged |
| 2 | Theme documents, the resolver, `general.colorTheme`, a picker, theme files, the startup cache | A theme picker, behind an experiment |
| 3 | Overrides in the layout options, carried by layout files, and `ThemeScope` at every scope; pane Theme Mode folded in | Overrides, behind the same experiment |
| 4 | The `themes` hook, the full environment, CSS variables, `host.themes` | Extension themes, assistant control |
| 4a | The `themes` hook; the samples offered by a core extension | Extension themes in the pickers, with their extension's name |
| 4b | `environment.colors` with every token, token names as colors, `host.theme.get`, CSS variables | Panels that follow the theme |
| 4c | `host.themes.override` and `clear`, behind `requiresThemeControl` | An assistant's layers, named on the status bar |
| 4d | The three catalog panels read the tokens | |
| 5 | Fonts, borders, spacing, backgrounds as more token groups | |
| 6 | An editor for an override's colors, in place of its text | |

Slices of 1, in order: attention and bands; chrome and content; lists and
dialogs; the logging area; status, with what is left. The three catalog panels that
copy the Spots panel's colors by hand (band scope, band map, partial calls)
move to the tokens once the environment carries them (4).

## 12. Open questions

1. **`secondary` for extensions.** Settled: it is the token's.
   `environment.colors` is fed from tokens (§10), so a panel's `secondary` is
   the theme's base in both modes, where Material's `secondary`
   (`material.secondary`) is the lighter step in dark mode. `primary` and
   `onPrimary` are the tokens' too, which the built-in theme gives the same
   colors as Material's.
2. **What makes a spot `veryImportant`.** A chasing program declaring which
    of its verdicts are rare (DXCC's all-time-new, not a park's), a scorer
    naming a rare multiplier in its verdict, or both; and the neon's value and
    whether it is an ink or a fill in dark mode.
3. **The line under a filled field.** A field that fills itself is on
    Material's filled line, which no token reaches; a field the theme fills
    wears `field.border`. A theme with a field ground shows both. One line for
    every field, from the tokens, or a `field.filled.border` pair?
