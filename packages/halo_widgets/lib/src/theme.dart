// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Ham2K HaLo visual language, ported from app-polo's style sources
// (src/styles/lightColors.json, darkColors.json, fonts.json, globalStyles.js):
//   • primary teal #006783, secondary blue #005FAF, tertiary orange #964900
//   • Roboto for body text, Roboto Slab (Black, per app-polo's
//     boldTitleFontFamily) for headers, Roboto Mono for QSO data
//   • per-band accent colors for log rows and spots
//
// Fonts are bundled as app assets (variable TTFs from the google/fonts repo,
// declared in app/pubspec.yaml under family names 'Roboto'/'RobotoSlab'/
// 'RobotoMono') rather than fetched via the google_fonts package at runtime —
// HaLo's core use case is a field operation with no connectivity, and a
// network-fetched font silently falling back to the system font on first
// launch would be a bad first impression.
//
// Tabular figures: inspecting the bundled TTFs (fontTools GSUB dump) shows
// Roboto ships both 'pnum' (proportional, its apparent default) and 'tnum'
// (tabular) figure variants, so counts/dates set in plain Roboto need
// `FontFeature.tabularFigures()` to keep digit columns aligned. RobotoMono
// has neither feature — a monospace face has no separate tabular variant to
// select, every glyph including digits is already fixed-width — so the
// feature is a documented no-op there, kept for explicitness in case the
// mono face ever changes.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart' show ColorMode;
import 'package:material_ui/material_ui.dart';

import 'covered_route_hold.dart';
import 'density.dart';
import 'layout.dart';
import 'mdi_icons.g.dart';
import 'platform_chrome.dart';
import 'spacing.dart';
import 'theme_tokens.dart';

const _tabularFigures = [FontFeature.tabularFigures()];

/// Extra Ham2K colors that don't fit Material's ColorScheme, including the
/// band color map used to accent QSO rows and spots.
@immutable
class HaLoColors extends ThemeExtension<HaLoColors> {
  final Color important;

  /// The "post-it" notice card: app-polo's `eventRow` paper
  /// (`rgb(252, 244, 167)`) and its near-black `eventContent` ink
  /// (`rgb(21, 20, 10)`). Identical in both variants, like [bands]: a post-it
  /// that inverts to yellow-on-olive at night stops reading as a note stuck to
  /// the screen and starts reading as an error banner.
  ///
  /// `AnnotationRow` starts from the same two app-polo colors but blends its
  /// paper into the surface (0.85 light, 0.65 dark), so an event row is a
  /// duller yellow than a notice — it tints a row inside a list, where this
  /// is a card overlaid on top of one.
  final Color notice;
  final Color onNotice;

  /// Unselected-chip fill for the secondary control row, matching
  /// app-polo's `LoggerChip` (`${themeColor}Light`, computed there as
  /// `Color(tertiary).lighten(1.3).desaturate(0.3)` in light mode / `.darken
  /// (0.6).desaturate(0.1)` in dark mode — the values, held by the token
  /// `logging.new.chip`, were computed with that exact formula, not eyeballed).
  final Color tertiaryLight;

  /// Same idea as [tertiaryLight] but derived from `secondary` — used when
  /// the logging panel switches to its "editing an existing QSO" accent
  /// (see `LoggingControls`'s `accentPoloColors`), so the chips keep the
  /// same amount of contrast against their container that they have in the
  /// tertiary ("new QSO") case, instead of blending into it.
  final Color secondaryLight;

  /// app-polo's `styles.colors.devMode` (`lightColors.json`/`darkColors.json`:
  /// `rgb(219,114,4)` light, `rgb(247,161,69)` dark) — the accent applied to
  /// icon/title/description of any dev-mode-only setting, matching that
  /// convention exactly rather than a badge or border.
  final Color devMode;

  /// The step below [important]: something a hunter still has reason to
  /// work, and no news — a reference a chasing program holds only as worked,
  /// not yet confirmed. A green like [important] and duller, so a board of
  /// these never outshouts one new multiplier.
  final Color lessImportant;

  /// The backdrop a list of records is laid on — the operations list on Home
  /// today. A near-neutral one step off [ColorScheme.surface], not
  /// `surfaceContainerHighest`: that role is the app's dialog/pane BAND
  /// (#DCE4E9), a blue-grey heavy enough to read as chrome, and an empty list
  /// wearing it looks like a panel that failed to load rather than a surface
  /// waiting to be filled.
  ///
  /// Deliberately close to `surface` in both variants: the rows themselves are
  /// `surface`, and this only has to be distinguishable from them where it
  /// shows through below the last one.
  final Color listBackground;

  /// The red that says danger — an alert's icon, the FYI area's pill, the
  /// Radio control's dot while the rig transmits — and what reads on it as a
  /// fill. Both modes use light mode's `colorScheme.error`. Dark mode's own
  /// error (#F79797) is a pale pink that reads as decoration where a warning
  /// is meant; this red still carries white text (3.9:1) and stands out
  /// against the dark theme's brown logging-control row, where a duller red
  /// does not.
  final Color alert;
  final Color onAlert;

  final Map<String, Color> bands;

  const HaLoColors({
    required this.important,
    required this.notice,
    required this.onNotice,
    required this.tertiaryLight,
    required this.secondaryLight,
    required this.devMode,
    required this.lessImportant,
    required this.listBackground,
    required this.alert,
    required this.onAlert,
    required this.bands,
  });

  Color bandColor(String? band) => bands[band] ?? bands['other']!;

  /// The built-in theme's colors, one instance per mode.
  static final light = HaLoColors.fromTokens(HaloTokens.light);
  static final dark = HaLoColors.fromTokens(HaloTokens.dark);

  /// These fields, filled from [tokens]. Two fields carry a name that is
  /// ANOTHER token's (docs/design/themes.md), so moving a reader from the
  /// field to the token of the same name changes its color: [tertiaryLight]
  /// reads `logging.new.chip` and [secondaryLight] reads `logging.edit.chip`;
  /// the tokens `tertiaryLight` and `secondaryLight` are steps of their hues,
  /// the same in both modes.
  HaLoColors.fromTokens(HaloTokens tokens)
    : this(
        important: tokens['important'],
        notice: tokens['notice'],
        onNotice: tokens['onNotice'],
        tertiaryLight: tokens['logging.new.chip'],
        secondaryLight: tokens['logging.edit.chip'],
        devMode: tokens['devMode'],
        lessImportant: tokens['lessImportant'],
        listBackground: tokens['list.background'],
        alert: tokens['dangerBright'],
        onAlert: tokens['onDanger'],
        bands: tokens.under('band.'),
      );

  @override
  HaLoColors copyWith({
    Color? important,
    Color? notice,
    Color? onNotice,
    Color? tertiaryLight,
    Color? secondaryLight,
    Color? devMode,
    Color? lessImportant,
    Color? listBackground,
    Color? alert,
    Color? onAlert,
    Map<String, Color>? bands,
  }) {
    return HaLoColors(
      important: important ?? this.important,
      notice: notice ?? this.notice,
      onNotice: onNotice ?? this.onNotice,
      tertiaryLight: tertiaryLight ?? this.tertiaryLight,
      secondaryLight: secondaryLight ?? this.secondaryLight,
      devMode: devMode ?? this.devMode,
      lessImportant: lessImportant ?? this.lessImportant,
      listBackground: listBackground ?? this.listBackground,
      alert: alert ?? this.alert,
      onAlert: onAlert ?? this.onAlert,
      bands: bands ?? this.bands,
    );
  }

  @override
  HaLoColors lerp(HaLoColors? other, double t) => t < 0.5 ? this : (other ?? this);

  /// By value, because [ThemeData]'s own equality compares its extensions
  /// with `==`: without this, a theme that differs from the last build's only
  /// by a fresh copy of these colours reads as changed, and `Theme` rebuilds
  /// everything under it that reads the theme — which `LoggingControls`'
  /// editing accent would do on every keystroke.
  @override
  bool operator ==(Object other) =>
      other is HaLoColors &&
      other.important == important &&
      other.notice == notice &&
      other.onNotice == onNotice &&
      other.tertiaryLight == tertiaryLight &&
      other.secondaryLight == secondaryLight &&
      other.devMode == devMode &&
      other.lessImportant == lessImportant &&
      other.listBackground == listBackground &&
      other.alert == alert &&
      other.onAlert == onAlert &&
      mapEquals(other.bands, bands);

  @override
  int get hashCode => Object.hash(
    important,
    notice,
    onNotice,
    tertiaryLight,
    secondaryLight,
    devMode,
    lessImportant,
    listBackground,
    alert,
    onAlert,
    Object.hashAllUnordered(bands.entries.map((band) => Object.hash(band.key, band.value))),
  );

  /// The fallback follows the ambient brightness rather than always being
  /// [light]: a subtree that loses the extension is exactly where a wrong
  /// answer is invisible, and `light`'s green on a dark surface is harder to
  /// read than the plain label beside it. Unreachable in
  /// the app today — every theme comes from [buildHaLoTheme] — but live in
  /// tests, which mostly pump a bare `MaterialApp`.
  static HaLoColors of(BuildContext context) => fromTheme(Theme.of(context));

  /// [of] for a theme already in hand.
  static HaLoColors fromTheme(ThemeData theme) => theme.extension<HaLoColors>() ?? (theme.brightness == Brightness.dark ? dark : light);
}

/// [context] is unused but kept so every call site doesn't need editing
/// if a context-dependent tweak (e.g. platform-specific tracking) is needed
/// later.
///
/// Font size is deliberately left unscaled here — every `Text` widget this
/// style feeds into already applies the ambient `MediaQuery.textScalerOf`
/// once on its own (Flutter's default), same as every other text style in
/// the app (`buildHaLoTheme`'s `textTheme` is never manually pre-scaled
/// either). Pre-multiplying by the scaler here double-applies it —
/// once here, once again when `Text` resolves its effective scaler — so
/// mono text would grow quadratically with the font-scale setting instead
/// of linearly like the rest of the UI.
TextStyle haloMonoStyle(BuildContext context, {double? fontSize, FontWeight? fontWeight, Color? color}) {
  return TextStyle(
    fontFamily: 'RobotoMono',
    // Named here rather than left to the ambient style, because this is used
    // as a SPAN style too (InlineMarkdownText's codeStyle). A span style that
    // names a font family tells the engine it specifies the whole list —
    // ParagraphBuilder.pushStyle builds it from that style alone — so the
    // paragraph's [Roboto, NotoColorEmoji] is replaced by [RobotoMono], and an
    // emoji inside backticks resolves to nothing. As a `Text` style it merges
    // with the ambient one and this is redundant; as a span it is the only
    // thing standing between a flag in a note and a blank.
    fontFamilyFallback: const [emojiFontFamily],
    fontSize: fontSize ?? 14.0,
    fontWeight: fontWeight,
    color: color,
    fontFeatures: _tabularFigures,
  );
}

/// The rendered width of [text] in [style], measured the way a `Text` widget
/// actually lays it out: [style] merged onto the ambient `DefaultTextStyle`
/// and scaled by the current `textScaler`. Sizing a fixed column to this keeps
/// it matching what paints — and not clipping under OS/accessibility text
/// scaling. Shared by the QSO list and the spots panel so the two can't drift.
double textWidth(BuildContext context, String text, TextStyle style) => spansWidth(context, [TextSpan(text: text)], style);

/// [textWidth] for a span tree — same ambient-style and text-scaler folding, so
/// a measurement of formatted text can't drift from the plain-text one.
///
/// Returns the intrinsic width: the widest line, as [textWidth] has always
/// measured. [placeholders] must give one entry per `WidgetSpan` in [spans], in
/// tree order — `TextPainter` asserts deep in the framework without them, so
/// the count is checked here where the message can name the caller's mistake.
double spansWidth(BuildContext context, List<InlineSpan> spans, TextStyle? style, {List<PlaceholderDimensions> placeholders = const []}) =>
    _layoutSpans(context, spans, style, placeholders: placeholders).width;

/// The rendered height of one line of [spans] in [style] — see [spansWidth]'s
/// doc for the shared ambient-style/text-scaler/placeholder contract.
///
/// [textScaler] overrides the ambient one when given — for a caller that
/// needs the UNSCALED height as a baseline to compare a real measurement
/// against (HALO-209's row-height correction: how much a style's line height
/// actually grows under the current scaler isn't derivable from its
/// unscaled height alone, so both ends of that ratio have to be measured).
double spansHeight(
  BuildContext context,
  List<InlineSpan> spans,
  TextStyle? style, {
  List<PlaceholderDimensions> placeholders = const [],
  TextScaler? textScaler,
}) => _layoutSpans(context, spans, style, placeholders: placeholders, textScaler: textScaler).height;

Size _layoutSpans(
  BuildContext context,
  List<InlineSpan> spans,
  TextStyle? style, {
  List<PlaceholderDimensions> placeholders = const [],
  TextScaler? textScaler,
}) {
  assert(() {
    var count = 0;
    void countPlaceholders(InlineSpan span) {
      if (span is PlaceholderSpan) count++;
      span.visitDirectChildren((child) {
        countPlaceholders(child);
        return true;
      });
    }

    for (final span in spans) {
      countPlaceholders(span);
    }
    return count == placeholders.length;
  }(), 'spansWidth/spansHeight need one PlaceholderDimensions per WidgetSpan, in tree order');

  final merged = DefaultTextStyle.of(context).style.merge(style);
  final painter = TextPainter(
    text: TextSpan(children: spans, style: merged),
    textDirection: TextDirection.ltr,
    textScaler: textScaler ?? MediaQuery.textScalerOf(context),
  );
  if (placeholders.isNotEmpty) painter.setPlaceholderDimensions(placeholders);
  try {
    painter.layout();
    return painter.size;
  } finally {
    // Frees the native paragraph rather than leaving it to a GC finalizer —
    // this runs a few times per build of the logging panel.
    painter.dispose();
  }
}

/// Google's Noto Color Emoji, bundled as an app asset (app/pubspec.yaml,
/// app/assets/fonts/NotoColorEmoji.ttf) specifically because Flutter's web
/// renderer (CanvasKit/Skia) does its own text shaping and doesn't fall back
/// to the browser/OS's color emoji font the way plain HTML does — emoji
/// glyphs render as nothing without an explicit bundled color-emoji font.
/// Named here, not just inline on whichever `Text` widget needs it, so the
/// next emoji use in the app doesn't have to rediscover this requirement
/// from scratch.
const String emojiFontFamily = 'NotoColorEmoji';

/// The pubspec-declared asset path backing [emojiFontFamily], shared so
/// callers that need to load it explicitly (e.g. a boot-time preload)
/// don't duplicate the literal.
const String emojiFontAssetPath = 'assets/fonts/NotoColorEmoji.ttf';

/// A `TextStyle` for rendering a single emoji glyph (e.g. a DXCC entity's
/// flag) at [fontSize] — proportional, not `haloMonoStyle`'s monospace.
TextStyle emojiStyle({double fontSize = 16}) => TextStyle(fontSize: fontSize, fontFamily: emojiFontFamily);

/// Height cap for dropdown overlays — [DropdownMenu.menuHeight] /
/// [DropdownButton.menuMaxHeight]. Two limits, whichever is smaller: the
/// menu never spans past the app header nor closer to the bottom edge than
/// that same header height, and it never shows more than 10½ entries — the
/// half entry as a there's-more-to-scroll cue. Assumes stock entry rows
/// ([kMinInteractiveDimension] tall); plain logical pixels per
/// docs/design/ui-scaling.md (the `MediaQuery` size is already divided by
/// the UI scale).
double dropdownMenuMaxHeight(BuildContext context) {
  final headerHeight = Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight;
  final available = MediaQuery.sizeOf(context).height - 2 * headerHeight;
  return available.clamp(kMinInteractiveDimension, kMinInteractiveDimension * 10.5);
}

/// The MDI dropdown arrows every [DropdownMenu] (`trailingIcon:` /
/// `selectedTrailingIcon:`) and [DropdownButtonFormField] (`icon:`) must be
/// given — the framework's Icons.arrow_drop_down/up defaults are Material
/// glyphs in an MDI app, and neither widget has a theme slot for the icon,
/// so per-site is the only depth available. Shared here so the glyph choice
/// lives in one place.
const dropdownTrailingIcon = Icon(MdiIcons.menuDown);
const dropdownSelectedTrailingIcon = Icon(MdiIcons.menuUp);

/// The background for a modal's chrome — a dialog's header/footer bands and a
/// Modal Pane's header — framing the [ColorScheme.surface] content area.
///
/// Deliberately `surfaceContainerHighest`, NOT `surfaceContainerHigh`: this
/// scheme never sets the latter, so it falls back to `surface` itself
/// (#FBFCFE light / #191C1E dark) and banding with it would be invisible.
/// `surfaceContainerHighest` IS set (#DCE4E9 / #40484C) and is the same tone
/// the operation list and count pills already use.
Color haloDialogBandColor(BuildContext context) => Theme.of(context).colorScheme.surfaceContainerHighest;

/// The modal barrier behind a dialog. In dark mode a black scrim sits on top
/// of an already-dark backdrop, so it barely separates the backdrop from the
/// dialog's own dark surface — a light veil gives the same separation dark
/// mode's raised surfaces already rely on instead. [lightColor] lets each
/// call site keep its own existing light-mode barrier.
Color haloBarrierColor(BuildContext context, {Color? lightColor}) {
  final theme = Theme.of(context);
  return lightColor != null && theme.brightness == Brightness.light ? lightColor : HaloTokens.fromTheme(theme)['dialog.barrier'];
}

/// The drop shadow every modal surface (dialog card, Modal Pane, sheet) casts
/// — same in both brightnesses. `shadowColor` defaults to transparent on both
/// Flutter's own Material 3 [Dialog] and this app's modal surfaces, so none
/// of them casts a shadow without this.
const Color haloDialogShadowColor = Color(0x4D000000);

/// The elevation every modal surface (dialog card, Modal Pane) is raised to.
/// Content that has to match a pane's own banding from the inside must tint
/// itself to the same elevation — see [haloDialogBandColorAt].
const double modalSurfaceElevation = 6.0;

/// [haloDialogBandColor] as it actually PAINTS inside a modal surface: a
/// Material at [modalSurfaceElevation] tints its color by that elevation, so
/// content drawing its own band inside a pane has to apply the same tint or
/// it lands a shade off the pane's own header.
Color haloDialogBandColorAt(BuildContext context) {
  final theme = Theme.of(context);
  return ElevationOverlay.applySurfaceTint(
    theme.dialogTheme.backgroundColor ?? haloDialogBandColor(context),
    theme.colorScheme.surfaceTint,
    modalSurfaceElevation,
  );
}

/// The ground of a CATEGORY heading — [CategoryBand] and the Settings
/// panel's collapsible categories. Half way from the surface to the dialog
/// band, so a category reads as a shelf without the weight of a pane's own
/// header and footer, which keep [haloDialogBandColorAt].
Color haloCategoryBandColor(BuildContext context) => Color.lerp(Theme.of(context).colorScheme.surface, haloDialogBandColorAt(context), 0.5)!;

/// The two tones a sheet that presents a LIST inside a Modal Pane paints
/// with: [haloSheetListBackground] behind everything, [haloSheetRowColor] on
/// each row. Rows have to be opaque — the background shows straight through
/// wherever a section has no row to draw — and both are named here rather
/// than inlined per sheet so two list sheets can't drift a shade apart.
/// Deliberately tokens of their own, not scheme roles: no role in this scheme
/// sits between `surface` and the band color with enough contrast to separate
/// a row from the space around it.
Color haloSheetListBackground(BuildContext context) => HaloTokens.of(context)['sheet.background'];

Color haloSheetRowColor(BuildContext context) => HaloTokens.of(context)['sheet.row'];

/// All, some or none of something, in green, amber or red: a self-spot every
/// source took, a spot destination sent every spot. One palette, so the
/// Spotting chip and the settings that steer it say "some" in one color.
enum Tone {
  good,
  partial,
  bad;

  /// As text or a glyph: light pastels on a darker fill ([onDarkerFill] —
  /// dark mode's surface, or the Spotting chip's darker fills), dark
  /// saturated tones on a lighter one.
  Color color({required bool onDarkerFill}) => onDarkerFill
      ? switch (this) {
          good => const Color(0xFF81C784),
          partial => const Color(0xFFFFD54F),
          bad => const Color(0xFFFF9E9E),
        }
      : switch (this) {
          good => const Color(0xFF005000),
          partial => const Color(0xFF553F00),
          bad => const Color(0xFF900000),
        };
}

/// A vivid cyan-leaning version of colorScheme.primary (#006783, same hue,
/// lightness pushed up) — the fill for the app's standout action buttons
/// (the home screen's New Operation FAB, the operation sheet's accept
/// button), paired with onPrimary content. Deliberately NOT a ColorScheme
/// role: it must pop against primary-colored chrome and surfaces alike, in
/// both brightnesses.
const Color fabAccentColor = Color(0xFF00B4E6);

/// The width a plain prompt or confirmation gets — a line or two of text and
/// a couple of buttons. They look stranded stretched to [maxDialogWidth], so
/// that width is opt-in ([HaloDialog.wide]) for dialogs that actually carry
/// content: forms, pickers, filter panels, prose.
const double compactDialogWidth = 400.0;

/// The widest a modal surface may get: a bit roomier than a pane
/// ([idealPaneWidth]) so dialogs with side-by-side fields don't feel cramped,
/// but still far short of a wide window's full width.
const double maxDialogWidth = idealPaneWidth * 1.3;

/// How far a card floating over the window may reach up into the header:
/// enough to read as lifted over it, and no further — the window controls
/// (macOS traffic lights, Windows caption buttons) live in that header.
const double dialogHeaderOverlap = 12.0;

/// A Dialog's inset from the window's sides — Material's own default,
/// restated wherever the vertical inset is set, since an inset is set whole.
const double dialogSideInset = 40.0;

/// The least distance between the top of the window and a floating card —
/// the header's height less [dialogHeaderOverlap]. Every floating modal
/// surface keeps it, and keeps the same distance from the bottom edge.
double haloDialogEdgeClearance(BuildContext context) => (Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight) - dialogHeaderOverlap;

/// The inset a bare `showDialog` gets for a header [headerHeight] tall: the
/// same clearance from the top as [HaloDialogFrame], and from its ROUTE's
/// bottom edge, which is above the status footer. A theme that changes the
/// header height (the Layout Density does) passes the new height here too,
/// or its bare dialogs reach the wrong distance into the header.
EdgeInsets haloDialogInsetPadding(double headerHeight) => EdgeInsets.symmetric(horizontal: dialogSideInset, vertical: headerHeight - dialogHeaderOverlap);

/// One box every modal surface is held to — plain dialogs ([showHaloDialog])
/// and Modal Panes alike — so they read as one family instead of each sizing
/// itself to its content. Capped at [maxDialogWidth] and at the window height
/// less [haloDialogEdgeClearance] at each end, so a card that fills it inside
/// a [HaloDialogFrame] overlaps the header by exactly [dialogHeaderOverlap]
/// and stops the same distance above the window's bottom edge. On a phone or
/// tablet the cap is the frame's own [Space.xl] margin instead: the header
/// clearance there would bind before the frame on a screen with little safe
/// area, leaving a wider margin than every other edge. Never negative: a
/// window shorter than that clearance (no native min-size floor on web/Linux;
/// a large font scale divides the logical height further) would otherwise
/// assert on invalid constraints.
BoxConstraints haloDialogConstraints(BuildContext context) {
  final clearance = isMobilePlatform ? Space.xl : haloDialogEdgeClearance(context);
  final maxHeight = math.max(0.0, MediaQuery.sizeOf(context).height - 2 * clearance);
  return BoxConstraints(maxWidth: maxDialogWidth, maxHeight: maxHeight);
}

/// Holds a floating card [haloDialogEdgeClearance] from the WINDOW's top and
/// bottom edges, centered between them.
///
/// A route starts at the window's top but stops above the app's bottom chrome
/// (the status footer), while `MediaQuery` reports the whole window — so a
/// card sized by [haloDialogConstraints] and merely centered in its route
/// would sit half the footer's height too high at both ends. The bottom inset
/// is the clearance less whatever lies below the route.
///
/// On a phone or tablet there are no window controls to keep clear of, so the
/// frame keeps the card inside the safe area with just a [Space.xl] margin on
/// every side. The safe area is the frame's own to apply: under a `SafeArea`
/// the padding is already spent and adds nothing, and a surface without one
/// (a `showGeneralDialog`) would otherwise put the card under the status bar.
class HaloDialogFrame extends StatelessWidget {
  final Widget child;

  const HaloDialogFrame({super.key, required this.child});

  /// The frame's insets, for a surface that places itself; [area] is the size
  /// its route lays it out in.
  static EdgeInsets insetsOf(BuildContext context, Size area) {
    if (isMobilePlatform) return MediaQuery.paddingOf(context) + const EdgeInsets.all(Space.xl);
    final clearance = haloDialogEdgeClearance(context);
    final belowRoute = math.max(0.0, MediaQuery.sizeOf(context).height - area.height);
    return EdgeInsets.only(top: clearance, bottom: math.max(0.0, clearance - belowRoute));
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Padding(
      padding: insetsOf(context, constraints.biggest),
      child: Center(child: child),
    ),
  );
}

/// The style a [poloFieldDecoration] label paints at. The label always floats,
/// so there is one style rather than Material's resting/floating pair.
///
/// Public because a field narrow enough to clip its own label has to MEASURE it
/// to decide whether it fits (`mainFieldLabel`), and a measurement taken in a
/// different style than the one that paints is a measurement of nothing.
///
/// Built on the text theme's `bodyLarge`, which is what `InputDecorator`
/// builds a floating label on before merging this over it, so paint and
/// measurement share one base. Without it the measurement inherits the
/// caller's ambient `DefaultTextStyle` instead — `bodyMedium` under a
/// Scaffold, a quarter point of letter spacing tighter per glyph — and every label
/// measures narrower than it paints, and a field sized to the measurement clips
/// it.
TextStyle poloFieldLabelStyle(BuildContext context, {Color? labelColor}) {
  final theme = Theme.of(context);
  return (theme.textTheme.bodyLarge ?? const TextStyle()).merge(
    TextStyle(fontSize: 14 * MediaQuery.textScalerOf(context).scale(1.0), color: labelColor ?? HaloTokens.fromTheme(theme)['field.label']),
  );
}

/// Ham2K's compact text-field decoration, used for every text field in the
/// app: the label always floating at the top-left corner (not Material's
/// "large placeholder until focused" default), and tight, consistent
/// padding. [labelColor] defaults to a plain-background-appropriate tone;
/// pass the surrounding container's "on" color explicitly when the field
/// sits on a tinted background (e.g. LoggingControls' tertiaryContainer) —
/// setting floatingLabelStyle at all replaces the ambient
/// InputDecorationTheme's rather than merging with it, so the color has to
/// come along with the rest of the style rather than being left to inherit.
/// [labelMaxLines] caps the label at that many lines, ellipsizing the rest.
/// Worth setting for any field that can be laid out narrower than its own
/// label: `labelText` renders through a `Text` with **no `maxLines`**, which
/// wraps rather than ellipsizes, and a label on three lines makes the whole
/// decorator that much taller — which for a field in a row means every control
/// beside it moves too. Off by default, so fields with room keep Material's
/// behavior exactly.
InputDecoration poloFieldDecoration(
  BuildContext context,
  String label, {
  Color? labelColor,
  String? hintText,
  String? errorText,
  int? labelMaxLines,

  /// Drops the label slot entirely, for a field whose own surface already
  /// names it (a settings editor dialog, whose title is the field's label).
  ///
  /// Not the same as passing an empty label: an empty one still builds a
  /// label of no text, which keeps its line and the height that comes with
  /// it — which is exactly what the logging row's invisible spacer field
  /// wants, and exactly what a dialog does not.
  bool showLabel = true,
}) {
  final theme = Theme.of(context);
  final tokens = HaloTokens.fromTheme(theme);
  final color = labelColor ?? tokens['field.label'];
  final double scale = MediaQuery.textScalerOf(context).scale(1.0);
  final labelStyle = poloFieldLabelStyle(context, labelColor: labelColor);
  return InputDecoration(
    // Exactly one of these two: InputDecoration asserts on both being set.
    // The style comes from the decorator's own AnimatedDefaultTextStyle either
    // way, so the widget form looks identical to the plain text one.
    labelText: !showLabel || labelMaxLines != null ? null : label,
    label: !showLabel || labelMaxLines == null ? null : Text(label, maxLines: labelMaxLines, overflow: TextOverflow.ellipsis),
    hintText: hintText,
    // Much lighter than the label/value — a hint (e.g. a POTA "US-...")
    // must read as a faint format cue, not as if it were an actual value
    // already sitting in the field.
    hintStyle: TextStyle(fontSize: 14 * scale, color: color.withValues(alpha: 0.38)),
    errorText: errorText,
    isDense: true,
    floatingLabelBehavior: FloatingLabelBehavior.always,
    // A [labelColor] is the caller's, chosen against its own ground, and holds
    // in every state. Without one the theme says what each state wears.
    floatingLabelStyle: labelColor != null
        ? labelStyle
        : WidgetStateTextStyle.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return labelStyle.copyWith(color: tokens['field.disabled.label']);
            if (states.contains(WidgetState.focused)) return labelStyle.copyWith(color: tokens['field.focused.label']);
            return labelStyle;
          }),
    // Vertical padding is density-resolved; horizontal is not. This pair sets
    // the field's height, and through the fields row's IntrinsicHeight it also
    // sets the submit button's diameter and the information area's minimum
    // height — the single largest term in the logging panel's own height. The
    // horizontal side belongs to the width-concession ladder instead
    // (docs/design/logging-fields.md), which must not gain a second, competing
    // squeeze. The `* scale` is the OS accessibility text scaler, not the app
    // font scale (UiScale already handles that one): padding around text the
    // OS enlarged legitimately grows with it, so density scales the base and
    // the OS scales the result.
    contentPadding: EdgeInsets.fromLTRB(4 * scale, fieldPaddingTopOf(context) * scale, 4 * scale, fieldPaddingBottomOf(context) * scale),
    focusedBorder: haloFocusedInputBorder(context),
  );
}

/// [decoration] filled with [fillColor], under the line Material draws for a
/// filled field.
///
/// A border stated on the decoration is the point. The theme's own resolves by
/// state, and Material paints one of those as it is: a field that is filled
/// and inherits it wears the UNFILLED field's line, a different color at rest
/// and fainter when disabled. So [decoration] keeps the border it has, and
/// gets a plain underline when it has none. A decoration that is filled
/// without coming through here states a `border` of its own.
InputDecoration haloFilledDecoration(InputDecoration decoration, Color fillColor) =>
    decoration.copyWith(filled: true, fillColor: fillColor, border: decoration.border ?? const UnderlineInputBorder());

/// A text field's vertical content padding: the density's
/// [LayoutMetrics.fieldPaddingTop] / [LayoutMetrics.fieldPaddingBottom]. Read
/// through these, never the metrics directly, so a dropdown sitting beside a
/// text field keeps its height.
///
/// Inside a [tightFieldsOf] theme the value line is [tightFieldLineHeight]
/// rather than `bodyLarge`'s 1.5, and the label gap is sized for the 14pt
/// label that paints; the room that gives back goes here, more of it below
/// the value, so the label clears the top edge and the caret clears the
/// focused underline while the field keeps its height on the ladder.
///
/// Elsewhere, iOS (a mobile browser on an iPhone included) takes a point off
/// each end, tuned there by eye for its own standard-density fields, 8pt
/// taller than a desktop's.
double fieldPaddingTopOf(BuildContext context) => math.max(0, LayoutDensity.metricsOf(context).fieldPaddingTop + _fieldPaddingAdjustment(context, tight: 3));
double fieldPaddingBottomOf(BuildContext context) =>
    math.max(0, LayoutDensity.metricsOf(context).fieldPaddingBottom + _fieldPaddingAdjustment(context, tight: 4.5));
double _fieldPaddingAdjustment(BuildContext context, {required double tight}) {
  final standard = Theme.of(context).platform == TargetPlatform.iOS ? -1.0 : 0.0;
  return standard + (tight - standard) * fieldTightnessOf(context);
}

/// How far the fields here use the tight vertical layout: 0 not at all, 1
/// fully, between while the logging panel blends across the dense boundary
/// ([LayoutDensity.denseOf]). A theme opts in through a [FieldTightness]
/// extension, as the logging panel's does (`LoggingPanelTheme`), along with
/// a compact input `visualDensity`, a `bodyLarge` at [tightFieldLineHeight]
/// and a 14pt resting `labelStyle`, each blended by the same amount: the
/// four together are what the padding in [fieldPaddingTopOf] is balanced
/// against.
double fieldTightnessOf(BuildContext context) => Theme.of(context).extension<FieldTightness>()?.amount ?? 0;

/// Whether the fields here are tight at all ([fieldTightnessOf]).
bool tightFieldsOf(BuildContext context) => fieldTightnessOf(context) > 0;

/// The marker a theme carries for [fieldTightnessOf]. A dedicated extension
/// rather than a reading of the input `visualDensity`: a theme pinning a
/// compact density for its own reasons must not gain the tight padding.
class FieldTightness extends ThemeExtension<FieldTightness> {
  final double amount;

  const FieldTightness(this.amount);

  @override
  FieldTightness copyWith({double? amount}) => FieldTightness(amount ?? this.amount);

  @override
  FieldTightness lerp(FieldTightness? other, double t) => FieldTightness(amount + ((other?.amount ?? 0) - amount) * t);

  /// By value: `ThemeData ==` compares its extensions, and the logging panel
  /// builds a new one on every rebuild. By identity, every rebuild of the panel
  /// would notify every theme reader inside it.
  @override
  bool operator ==(Object other) => other is FieldTightness && other.amount == amount;

  @override
  int get hashCode => amount.hashCode;
}

/// Carries the theme a subtree's tight fields ([tightFieldsOf]) were
/// tightened from, so a dialog opened from inside gets that one back
/// ([showHaloDialog]): `showDialog` hands a dialog the theme of the context it
/// opens from, and the tight layout is the logging panel's, not that of
/// whatever the panel opens. [untightened] is null where the fields are not
/// tight.
class TightFieldsScope extends InheritedWidget {
  final ThemeData? untightened;

  const TightFieldsScope({super.key, required this.untightened, required super.child});

  /// The theme to restore for a dialog opened from [context]; null when
  /// there is nothing to restore. Read once, at the call, without a
  /// dependency.
  static ThemeData? untightenedOf(BuildContext context) => context.getInheritedWidgetOfExactType<TightFieldsScope>()?.untightened;

  /// Nothing depends on the scope ([untightenedOf] reads without one), so a
  /// change never has anyone to notify.
  @override
  bool updateShouldNotify(TightFieldsScope oldWidget) => false;
}

/// The value line height of a field in a [tightFieldsOf] theme. Material's
/// `bodyLarge` asks for 1.5, which leaves a deep empty band above and below
/// the value that the dense rungs cannot spare.
const tightFieldLineHeight = 1.1;

/// The focused-field underline, in the theme's `field.focused.border`: in the
/// built-in theme a plain, high-contrast "you are here" cue, near-black in
/// light and near-white in dark, rather than Material's focus color
/// (primary), which competes with the `tertiaryContainer` tint some fields sit
/// on and is barely visible on the dark surface besides.
///
/// Deliberately NOT installed on `inputDecorationTheme` — see the comment
/// there. A theme-level `focusedBorder` reshapes every field that didn't set
/// one, so this can only be applied by a decoration that knows its own border
/// shape. A decoration that builds its own border must therefore pass its own
/// through [haloFocusedBorder]; without that, its focused border is Material's
/// `primary` indicator, which on the dark surface is 2.67:1.
///
/// Takes a [context], and it has to be one from INSIDE any theme the field's
/// subtree pins: see [haloFocusedBorder].
UnderlineInputBorder haloFocusedInputBorder(BuildContext context) => UnderlineInputBorder(borderSide: _haloFocusedSide(context));

/// [base] recolored to the focus indicator and left otherwise untouched, for
/// the `focusedBorder` of a decoration that builds its own [border].
///
/// Pass the field's own border rather than restating its shape: `focusedBorder`
/// replaces `border` outright while focused (`_InputDecoratorState.build`), so
/// any divergence between the two is the field visibly changing shape as it
/// takes focus. Copying is what makes that impossible.
///
/// Takes a [context] rather than a brightness for the same reason
/// [poloFieldDecoration] does — but note what that does and does not buy. A
/// subtree can pin its own [Theme] (the onboarding overlay pins light), and a
/// context from ABOVE that pin resolves the app's ambient brightness instead:
/// in dark mode that is a white border on a white dialog, invisible, and
/// nothing throws. Passing a context makes the correct thing the natural thing
/// to type; it does not make the incorrect thing impossible. In a method that
/// receives no context of its own, the state's `context` is exactly the
/// ancestor that gets this wrong.
///
/// Only a field with a **visible** border needs this. Material recolors a
/// focused border by copying the field's own shape too, but returns early when
/// `borderSide == BorderSide.none` (`_getDefaultBorder`) — so a border-less
/// field paints no focus indicator at all, in any color, and has nothing here
/// to correct.
InputBorder haloFocusedBorder(InputBorder base, BuildContext context) => base.copyWith(borderSide: _haloFocusedSide(context));

/// Heavier than Material's own focused weight (2.0), and stated because
/// overriding `focusedBorder` at all drops that default back to a plain
/// BorderSide's 1.0.
const double _focusedBorderWidth = 3.0;

BorderSide _haloFocusedSide(BuildContext context) => BorderSide(color: HaloTokens.of(context)['field.focused.border'], width: _focusedBorderWidth);

/// [base] as a field wears it while its value isn't one its own rules
/// recognize — a contest exchange the rules don't know, a reference that
/// fails its program's pattern: its fill tinted light red, and an
/// error-coloured underline twice the idle one's width, as heavy as its focus
/// underline while focused. Both are read off the field as it would otherwise
/// look, so a panel that themes its fields keeps its own weights. [base]
/// unchanged when the value is fine.
///
/// A tint rather than an `errorText`: a decorator with an error — even an
/// empty one styled to zero height — still reserves its error slot, making
/// the field 5px taller and, through the logging row's IntrinsicHeight,
/// moving every control and the submit button DOWN as the operator types.
/// A value is invalid for most of the keystrokes it takes to type it, so
/// that would be a jump per QSO.
InputDecoration haloInvalidDecoration(BuildContext context, InputDecoration base, {required bool invalid}) {
  if (!invalid) return base;
  final theme = Theme.of(context);
  final fields = theme.inputDecorationTheme;
  final error = HaloTokens.fromTheme(theme)['field.error'];
  final filled = base.filled ?? fields.filled;
  final fill = filled ? base.fillColor ?? fields.fillColor ?? theme.colorScheme.surfaceContainerHighest : theme.colorScheme.surface;
  final idle = (base.enabledBorder ?? fields.enabledBorder)?.borderSide.width ?? 1.0;
  final focused = (base.focusedBorder ?? fields.focusedBorder)?.borderSide.width ?? _focusedBorderWidth;
  UnderlineInputBorder underline(double width) => UnderlineInputBorder(
    borderSide: BorderSide(color: error, width: width),
  );
  return base.copyWith(
    filled: true,
    // Filled from here on, so under a filled field's line where the theme's
    // border is the one that resolves by state ([haloFilledDecoration]).
    border: base.border ?? (fields.border is WidgetStateProperty<InputBorder> ? const UnderlineInputBorder() : null),
    // Stronger over a dark fill, where the same share of red barely lifts it.
    fillColor: Color.alphaBlend(error.withValues(alpha: theme.brightness == Brightness.dark ? 0.20 : 0.10), fill),
    enabledBorder: underline(idle * 2),
    focusedBorder: underline(focused),
  );
}

/// An underline whose side follows the field's state. Material resolves a
/// border that is a [WidgetStateProperty] and paints the result as it is.
class _FieldUnderline extends UnderlineInputBorder implements WidgetStateProperty<InputBorder> {
  const _FieldUnderline(this._side, {super.borderRadius});

  final BorderSide Function(Set<WidgetState> states) _side;

  @override
  InputBorder resolve(Set<WidgetState> states) => UnderlineInputBorder(borderSide: _side(states), borderRadius: borderRadius);

  /// Reshaped, it still resolves: the inherited copy is a plain underline with
  /// one fixed side, which Material then repaints from its own defaults. Given
  /// a side, the copy is that side's.
  @override
  UnderlineInputBorder copyWith({BorderSide? borderSide, BorderRadius? borderRadius}) => borderSide != null
      ? UnderlineInputBorder(borderSide: borderSide, borderRadius: borderRadius ?? this.borderRadius)
      : _FieldUnderline(_side, borderRadius: borderRadius ?? this.borderRadius);

  // By resolver: the inherited equality compares the fixed side alone, which
  // is the same on every instance, so two themes' lines would read as one.
  @override
  bool operator ==(Object other) => identical(this, other) || (other is _FieldUnderline && other._side == _side && other.borderRadius == borderRadius);

  @override
  int get hashCode => Object.hash(_side, borderRadius);
}

// One cached instance per brightness. MaterialApp rebuilds on every settings
// change (font scale, etc.); handing it a freshly built ThemeData each time
// would start a 200ms AnimatedTheme lerp between two same-valued themes
// (closure-valued members like tabBarTheme.overlayColor never compare equal),
// and mid-lerp AppBarTheme.lerp materializes an empty iconTheme that drops
// AppBar action icons to the default black87 — a visible dark flicker on the
// teal header in light mode (HALO-77). Identical instances make those
// rebuilds theme-animation-free. The cache survives hot reload, so edits to
// this file need a hot restart to show up — and so do edits to a token's
// value, which is resolved once per mode (ham2k_theme.dart).
final Map<Brightness, ThemeData> _haloThemeCache = {};

/// The built-in theme in [brightness].
ThemeData buildHaLoTheme(Brightness brightness) =>
    _haloThemeCache[brightness] ??= buildHaLoThemeFrom(brightness == Brightness.dark ? HaloTokens.dark : HaloTokens.light);

const double _headerHeight = 48.0;

/// The app's theme painted with [tokens], in the mode they were resolved for.
/// A new instance on every call: see the cache above for what handing
/// `MaterialApp` one of those on each rebuild costs.
ThemeData buildHaLoThemeFrom(HaloTokens tokens) {
  final isDark = tokens.resolved.mode == ColorMode.dark;
  final brightness = isDark ? Brightness.dark : Brightness.light;

  // The roles the theme fills: the `material.*` tokens and six neutrals.
  // `surfaceContainer`, the app's band, fills `surfaceContainerHighest` and
  // NOT the role of its own name: that role is what stock menus paint with,
  // and it has a token of its own, `material.surfaceContainer`.
  // Every other role keeps what `ColorScheme.light`/`.dark` derive for it,
  // which differs between the two — including `surfaceBright`, `surfaceDim`
  // and `scrim`, whose tokens are read by the app and do not fill the roles
  // of the same name.
  final colorScheme = (isDark ? ColorScheme.dark : ColorScheme.light)(
    primary: tokens['material.primary'],
    onPrimary: tokens['material.onPrimary'],
    primaryContainer: tokens['material.primaryContainer'],
    onPrimaryContainer: tokens['material.onPrimaryContainer'],
    secondary: tokens['material.secondary'],
    onSecondary: tokens['material.onSecondary'],
    secondaryContainer: tokens['material.secondaryContainer'],
    onSecondaryContainer: tokens['material.onSecondaryContainer'],
    tertiary: tokens['material.tertiary'],
    onTertiary: tokens['material.onTertiary'],
    tertiaryContainer: tokens['material.tertiaryContainer'],
    onTertiaryContainer: tokens['material.onTertiaryContainer'],
    error: tokens['material.error'],
    onError: tokens['material.onError'],
    errorContainer: tokens['material.errorContainer'],
    onErrorContainer: tokens['material.onErrorContainer'],
    surface: tokens['surface'],
    onSurface: tokens['onSurface'],
    surfaceContainer: tokens['material.surfaceContainer'],
    surfaceContainerHighest: tokens['surfaceContainer'],
    onSurfaceVariant: tokens['onSurfaceVariant'],
    outline: tokens['outline'],
    outlineVariant: tokens['outlineVariant'],
  );

  // Every theme-derived style names the bundled color-emoji font as a
  // fallback, so an emoji anywhere in the app resolves to a glyph.
  //
  // This is NOT invisible to text that already rendered. The bundled Roboto is
  // a 927-codepoint subset, and NotoColorEmoji covers 168 BMP codepoints it
  // lacks — ⌚ ▶ ☀ ⚠ ✅ ✈ ❌ ➡ ⬅ ⭐ among them. Those used to fall through to
  // whatever the platform served, monochrome and in text metrics; this entry
  // jumps that queue, so they now paint as colour bitmaps with emoji metrics,
  // taller and wider on the line. A variation selector does not opt out: VS15
  // asks for text presentation, and a font that only has the colour glyph
  // still wins the fallback. So a symbol used as decoration renders
  // differently, which is why the app uses MDI icons for that job.
  //
  // It reaches further than the styles built from here. `Text` merges its own
  // style onto the ambient DefaultTextStyle, so a bare `TextStyle` that names a
  // fontFamily and leaves fontFamilyFallback null KEEPS this one — haloMonoStyle
  // included, which is why the QSO list's mono columns resolve emoji without
  // naming the font. _layoutSpans folds in the same ambient style, so
  // textWidth/spansWidth measure with the fallback that paints. Only
  // `inherit: false`, which nothing here uses, opts out.
  //
  // Two things escape it. A TextPainter built directly has no widget tree to
  // merge from, so it gets exactly the style it is handed: the emoji-font
  // preload passes emojiStyle deliberately, and the logo title and caution-tape
  // label measure fixed app-authored strings. shrinkToFitText looks like one
  // and is not — it merges the ambient style itself before measuring, which is
  // what keeps the operation titles and extension panel titles it sizes
  // correct, so that merge is load-bearing rather than incidental.
  //
  // The other is a SPAN style that names a font family. ParagraphBuilder
  // .pushStyle builds the family list from that style alone, so naming a
  // family replaces the paragraph's list rather than extending it, and the
  // widget-level merge never enters into it. haloMonoStyle names the fallback
  // itself for exactly this reason.
  //
  // HaloMarkdown is the other half, for markdown: flutter_markdown builds its
  // stylesheet from `theme.textTheme` and inherits this, but a call site that
  // overrides a block style with a hand-built TextStyle replaces it outright,
  // so HaloMarkdown adds the fallback back after the call site's style.
  final textTheme = ThemeData(brightness: brightness).textTheme.apply(
    fontFamily: 'Roboto',
    // Replacing rather than appending would silently drop a fallback added
    // later — a CJK face, say — from every style at once.
    fontFamilyFallback: const [emojiFontFamily],
    // Tabular figures keep digit runs (QSO counts, dates) aligned. `apply`
    // replaces each style's list, which the base typography doesn't set
    // (theme_test.dart pins that).
    fontFeatures: _tabularFigures,
  );

  final haloColors = HaLoColors.fromTokens(tokens);

  // A field is filled only where the theme gives one of its states a ground.
  // `filled` also changes a field's default padding and paints its hover, so
  // a theme whose fields have no ground must leave it off.
  final fieldFills = [tokens['field.background'], tokens['field.focused.background'], tokens['field.disabled.background']];
  final fieldsFilled = fieldFills.any((fill) => fill.a > 0);

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: tokens['background'],
    extensions: [haloColors, tokens],
    // Flutter's own transitions, each inside a HoldSizeWhileCovered — see it
    // for why a page behind a dialog's keyboard must not relayout.
    pageTransitionsTheme: haloPageTransitionsTheme,
    // showHaloDialog zeroes this inset inside its frame, which already holds it.
    dialogTheme: DialogThemeData(insetPadding: haloDialogInsetPadding(_headerHeight)),
    // The app's icon language is MDI; framework widgets default to built-in
    // Icons.* glyphs in a different visual style. These builders re-point
    // the framework's own buttons (including the BackButton an AppBar
    // auto-injects) at MDI. A newly adopted Material widget with a built-in
    // glyph gets the same treatment: an explicit MDI icon, here if it
    // themes, per-site if not — see docs/design/user-interface.md §Icons
    // for the canonical list of widgets needing per-site overrides.
    actionIconTheme: ActionIconThemeData(
      backButtonIconBuilder: (_) => const Icon(MdiIcons.arrowLeft),
      closeButtonIconBuilder: (_) => const Icon(MdiIcons.close),
      drawerButtonIconBuilder: (_) => const Icon(MdiIcons.menu),
      endDrawerButtonIconBuilder: (_) => const Icon(MdiIcons.menu),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: tokens['header.background'],
      foregroundColor: tokens['header.text'],
      // Explicit, not left to the foregroundColor fallback: during a genuine
      // theme animation (light↔dark toggle) AppBarTheme.lerp turns two null
      // iconThemes into an empty non-null one, which shadows foregroundColor
      // in AppBar's resolution chain and drops header icons to the default
      // black87 mid-animation. Real endpoints lerp onPrimary→onPrimary.
      iconTheme: IconThemeData(color: tokens['header.text']),
      actionsIconTheme: IconThemeData(color: tokens['header.text']),
      // Explicit, not left to the foregroundColor fallback: during a genuine
      // theme animation (light↔dark toggle) AppBarTheme.lerp turns two null
      // iconThemes into an empty non-null one, which shadows foregroundColor
      // in AppBar's resolution chain and drops header icons to the default
      // black87 mid-animation. Real endpoints lerp onPrimary→onPrimary.
      // Every AppBar reads like a windowed title bar, left-aligned next to
      // any leading content — including on mobile, which otherwise centers
      // per each platform's own convention.
      centerTitle: false,
      elevation: 0,
      toolbarHeight: _headerHeight,
      titleSpacing: 4.0,
      titleTextStyle: TextStyle(
        // HaloDialog titles read from here, and they carry extension- and
        // notice-authored text — a notice titled "🇺🇸 US operators" would
        // otherwise render its body's flag and not its title's. AppBar and
        // DefaultTextStyle REPLACE rather than merge, so the textTheme
        // fallback above does not reach this.
        fontFamilyFallback: const [emojiFontFamily],
        fontFamily: 'RobotoSlab',
        fontSize: 18,
        fontWeight: FontWeight.w900, // "Roboto Slab Black" in app-polo's globalStyles.js
        color: tokens['header.text'],
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: colorScheme.primaryContainer, foregroundColor: colorScheme.onPrimaryContainer),
    // The next four themes all correct the same Material 3 default: an
    // unstyled TextButton, OutlinedButton, progress indicator and text cursor
    // each paint `colorScheme.primary` DIRECTLY ON `surface`, which this
    // scheme's dark variant cannot support: `primary` is a fill here, the same
    // in both modes, and the `accent` token is what reads on a surface. Set at the
    // theme rather than per call site because the failing widgets are the ones
    // nobody styled: `FilledButton` (Save) is unaffected, so a dialog's Cancel
    // sitting beside a perfectly legible Save is what makes it obvious.
    //
    // A call site's own `styleFrom` still wins over these PROPERTY BY
    // PROPERTY, not style by style — ButtonStyle resolves widget.style before
    // themeStyleOf, one property at a time. So the deliberate exceptions keep
    // their colors (form_renderer's `destructive` error red, status_bar's
    // `onNotice` ink on the post-it), but a call site that passes a style
    // setting only padding or a background still takes the foreground below.
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: tokens['accent'])),
    outlinedButtonTheme: OutlinedButtonThemeData(
      // copyWith rather than styleFrom's own `side:`, which takes a single
      // BorderSide for every state — the point here is to change exactly one
      // state and leave the other two as Material has them.
      style: OutlinedButton.styleFrom(foregroundColor: tokens['accent']).copyWith(
        // Restating `_OutlinedButtonDefaultsM3.side` (Flutter 3.44.6) with
        // only the focused color changed: ButtonStyle resolves a property as
        // a whole, so overriding one state means supplying the other two.
        // Without this, focusing an outlined button in dark mode swaps a
        // clearly visible `outline` grey for a dark teal — a focus cue with
        // LESS contrast than the resting state, which is backwards.
        //
        // Being a copy, it goes stale silently if a future SDK adds a state
        // (the framework already resolves `WidgetState.error` on other
        // properties); the SDK version above is what it was checked against.
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return BorderSide(color: colorScheme.onSurface.withValues(alpha: 0.12));
          }
          if (states.contains(WidgetState.focused)) {
            return BorderSide(color: tokens['accent']);
          }
          return BorderSide(color: colorScheme.outline);
        }),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(color: tokens['accent']),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: tokens['field.cursor'],
      selectionHandleColor: tokens['field.cursor'],
      // `selectionColor` is deliberately NOT moved to the accent, and it is
      // the one member of this group where `primary`'s darkness is an asset.
      // A selection wash is read THROUGH: what matters is the selected text's
      // contrast against the composite, and every surface carrying a text
      // field in dark mode carries LIGHT text. Darkening the background under
      // it helps; lightening it hurts. Against `tertiaryContainer` — the
      // logging panel's fields, where most of the app's typing happens —
      // `onSurface` reads at 5.63:1 through primary's wash and only 4.05:1
      // through the accent's, i.e. under AA. Material's default is what this
      // wants, so it goes unset.
      //
      // The cursor and handles above are the opposite case: they are read ON
      // the surface, not through, so they take the accent like everything else.
    ),
    // Material3's default TabBar theming assumes a surface-colored bar and
    // sets the selected label to colorScheme.primary — invisible when the
    // bar itself sits inside our teal (primary-colored) AppBar, as every
    // TabBar in this app does.
    tabBarTheme: TabBarThemeData(
      labelColor: tokens['tab.selectedText'],
      unselectedLabelColor: tokens['tab.text'],
      // A light blue marker reads as a deliberate active-tab indicator
      // against the teal AppBar; an onPrimary indicator would be the same
      // near-white as the label text itself and barely register as its
      // own element. A token of its own, `tab.indicator`, not a ColorScheme
      // role — onPrimaryContainer looks right in dark mode by coincidence
      // (it's #BCE9FF there) but is a near-black #001F29 in light mode,
      // since that role flips meaning across brightness; this exact blue
      // reads well in both, so it isn't tied to either.
      indicatorColor: tokens['tab.indicator'],
      // Default M3 hover/focus/pressed overlays are tuned for a
      // surface-colored bar and read as barely-there on this teal
      // background — a bit more opacity so hovering a tab is actually
      // visible.
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed) || states.contains(WidgetState.focused)) {
          return tokens['header.text'].withValues(alpha: 0.20);
        }
        if (states.contains(WidgetState.hovered)) {
          return tokens['header.text'].withValues(alpha: 0.16);
        }
        return null;
      }),
      // M3's TabBar paints its own 1px divider below itself by default
      // (colorScheme.outlineVariant) — a stray hairline under a bar that
      // otherwise sits flush against the AppBar/pane color.
      dividerHeight: 0,
    ),
    dividerTheme: DividerThemeData(color: tokens['divider'], thickness: 0.5, space: 0.5),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      // The underline by state. Material draws an unfilled field's line from
      // its own defaults and consults no theme slot for it, so a border that
      // resolves by state is the one way a theme reaches the resting and
      // disabled lines. The states, their order and the error colors restate
      // `_InputDecoratorDefaultsM3.outlineBorder` (material_ui 1.11.1), and
      // the hovered line is `text` where Material's is `onSurface`.
      // `theme_test.dart` holds the built-in theme against what Material
      // paints, in the states it names: a state a later version adds is not
      // one of them.
      //
      // The colors are this theme's, fixed when it is built: a subtree that
      // swaps the color scheme around a field keeps these.
      //
      // Material takes such a border as it is, ahead of the line it draws for
      // a FILLED field (a different color at rest, and 38% where this is 12%
      // when disabled). So a decoration that is filled states a plain `border`
      // of its own, which puts it back on Material's: [haloFilledDecoration],
      // and `filled_field_border_test.dart` holds the rule.
      //
      // Only a field that inherits its border wears this one, focused line
      // included: a decoration with a border of its own keeps its shape.
      border: _FieldUnderline((states) {
        if (states.contains(WidgetState.disabled)) return BorderSide(color: tokens['field.disabled.border']);
        if (states.contains(WidgetState.error)) {
          if (states.contains(WidgetState.focused)) return BorderSide(width: 2.0, color: colorScheme.error);
          if (states.contains(WidgetState.hovered)) return BorderSide(color: colorScheme.onErrorContainer);
          return BorderSide(color: colorScheme.error);
        }
        if (states.contains(WidgetState.focused)) return BorderSide(width: _focusedBorderWidth, color: tokens['field.focused.border']);
        if (states.contains(WidgetState.hovered)) return BorderSide(color: tokens['text']);
        return BorderSide(color: tokens['field.border']);
      }),
      filled: fieldsFilled,
      fillColor: !fieldsFilled
          ? null
          : WidgetStateColor.resolveWith((states) {
              if (states.contains(WidgetState.disabled)) return tokens['field.disabled.background'];
              if (states.contains(WidgetState.focused)) return tokens['field.focused.background'];
              return tokens['field.background'];
            }),
      // No `focusedBorder` here, and there must not be one. It replaces a
      // field's border outright rather than recoloring it
      // (`_InputDecoratorState.build` selects it INSTEAD of `border` while
      // focused), and it reaches every decoration that didn't set its own. The
      // hand-built decorations in this app use `OutlineInputBorder`, so a
      // theme-level underline turns each rounded box into a bare line the
      // moment it takes focus — and gives the command bar's deliberately
      // border-less field a permanent one, since that field is focused for the
      // dialog's whole life. The focused line above reaches only the fields
      // that inherit `border`; a decoration that builds its own border passes
      // it through [haloFocusedBorder]. `theme_test.dart` holds this line.
      //
      // Every state here is respecified, not just the focused one:
      // `WidgetStateTextStyle.resolveWith` cannot return null to defer, so
      // omitting a state overrides it with the fallback — which would leave a
      // disabled field's label at full strength, no longer reading as
      // disabled, and an errored one no longer reading as an error.
      floatingLabelStyle: WidgetStateTextStyle.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.38));
        }
        if (states.contains(WidgetState.error)) {
          return TextStyle(color: states.contains(WidgetState.hovered) ? colorScheme.onErrorContainer : colorScheme.error);
        }
        if (states.contains(WidgetState.focused)) {
          return TextStyle(color: tokens['field.focused.label']);
        }
        return TextStyle(color: tokens['field.label']);
      }),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
