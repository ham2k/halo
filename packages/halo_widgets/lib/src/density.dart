// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Layout density: how much vertical room the app's fixed furniture spends,
// chosen from the height available rather than the width (docs/design/
// layouts.md owns the width vocabulary, ShirtSize).
//
// Heights here are plain logical pixels in the UiScale-divided space
// (docs/design/ui-scaling.md rule 2), so a larger font scale genuinely fits
// less and reaches for a denser layout sooner — the same way ShirtSize
// collapses to narrower arrangements.

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'platform_chrome.dart';

/// How tightly the app spends vertical space.
///
/// Deliberately about **named dimensions**, not about every padding in the
/// app: row heights, control diameters and field padding are what the height
/// budget is actually made of. The seven `Space` rungs stay compile-time
/// constants and do not vary — see docs/design/user-interface.md § Spacing.
enum LayoutDensity {
  densest,
  dense,
  normal,
  sparse,
  sparsest;

  /// The rungs tighter than [normal]. The logging panel keeps its standard
  /// look on [normal] and above, and trades it for room only here: tighter
  /// field insides, shorter pills and panels, smaller gaps between its rows.
  bool get isDense => index < normal.index;

  /// How the secondary-control pills are compressed.
  ///
  /// A `VisualDensity`, not a [LayoutMetrics] height, because a chip's height
  /// is not something this code sets: `SecondaryControlRow` MEASURES its
  /// chips and lays the strip out from what it finds. Flutter's own knob is
  /// the only way in, and chips are one of the few widgets it genuinely
  /// reaches — its units are notional, not pixels, so it is deliberately not
  /// on the whole-pixel ladder the metrics follow.
  VisualDensity get chipVisualDensity => switch (this) {
    LayoutDensity.densest => const VisualDensity(horizontal: -1, vertical: -4),
    LayoutDensity.dense => const VisualDensity(horizontal: -1, vertical: -3),
    LayoutDensity.normal => VisualDensity.compact,
    LayoutDensity.sparse => VisualDensity.standard,
    LayoutDensity.sparsest => const VisualDensity(horizontal: 0, vertical: 2),
  };

  /// The metrics this density resolves to.
  LayoutMetrics get metrics => switch (this) {
    LayoutDensity.densest => LayoutMetrics.densest,
    LayoutDensity.dense => LayoutMetrics.dense,
    LayoutDensity.normal => LayoutMetrics.normal,
    LayoutDensity.sparse => LayoutMetrics.sparse,
    LayoutDensity.sparsest => LayoutMetrics.sparsest,
  };

  /// The band boundaries, ascending. A height below the first is [densest];
  /// at or above the last, [sparsest].
  ///
  /// Grounded in the heights the app actually meets, in the UiScale-divided
  /// space: a landscape phone is 390–430 and a large font scale divides an
  /// ordinary window into the same range, so both land in [densest]; the
  /// resizable-window floor (`minWindowSize.height`, 480) is [dense]; a
  /// laptop window is [normal], which is what the app looked like before
  /// densities existed; a maximized desktop window reaches [sparse], and a
  /// large display [sparsest].
  ///
  /// These decide only what **Auto** picks. An explicit preference is not
  /// gated by them except in the bands below [normal] — see
  /// [DensityPreference.resolve].
  static const List<double> bands = [450.0, 650.0, 1000.0, 1400.0];

  /// [bands] for a pane: a vertical dock split's pane or a Modal Pane card.
  ///
  /// Lower than the window's because a window's height includes the app
  /// header and status bar, which a pane does not carry. Judged on [bands],
  /// a pane filling a normal window's content area goes dense while the
  /// window itself stays normal.
  static const List<double> paneBands = [300.0, 500.0, 850.0, 1250.0];

  /// The density [height] alone calls for, before any user preference.
  static LayoutDensity forHeight(double height) => _onLadder(height, bands);

  /// The density a pane [height] tall calls for ([paneBands]).
  static LayoutDensity forPaneHeight(double height) => _onLadder(height, paneBands);

  static LayoutDensity _onLadder(double height, List<double> ladder) {
    var index = 0;
    while (index < ladder.length && height >= ladder[index]) {
      index++;
    }
    return values[index];
  }

  /// The density in effect for [context].
  ///
  /// Defaults to [normal] with no scope above — the pre-density layout, so a
  /// widget tested or hosted outside the app root behaves as it always did.
  /// Mid-blend ([LayoutDensityScope.blending]) the nearer rung: read it for
  /// what cannot take a value between two rungs, and [positionOf], [lerpOf]
  /// or [metricsOf] for what can.
  static LayoutDensity of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<LayoutDensityScope>()?.density ?? LayoutDensity.normal;

  /// Where on the ladder [context] stands: a rung's [index], or a value
  /// between two while the route that owns the on-screen keyboard blends
  /// from one to the other as it slides ([KeyboardDensityScope]).
  static double positionOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LayoutDensityScope>()?.position ?? LayoutDensity.normal.index.toDouble();

  /// [value] at [positionOf]: a rung's own, or the two rungs' blended.
  static double lerpOf(BuildContext context, double Function(LayoutDensity density) value) => _blend(positionOf(context), value, _lerpDouble);

  /// How far [context] stands into the [isDense] rungs: 0 on [normal] and
  /// above, 1 on [dense] and below, between while blending across that
  /// boundary. What the dense-only tightening in the logging panel scales by.
  static double denseOf(BuildContext context) => (normal.index - positionOf(context)).clamp(0.0, 1.0);

  /// [chipVisualDensity] at [positionOf].
  static VisualDensity chipVisualDensityOf(BuildContext context) => _blend(positionOf(context), (density) => density.chipVisualDensity, VisualDensity.lerp);

  /// The dimensions at [positionOf] — the common case. Between two rungs, a
  /// blend of theirs: off the whole-pixel grid ([LayoutMetrics]), which is
  /// tolerable only because it lasts as long as a keyboard takes to slide.
  static LayoutMetrics metricsOf(BuildContext context) => _blend(positionOf(context), (density) => density.metrics, LayoutMetrics.lerp);

  static T _blend<T>(double position, T Function(LayoutDensity density) value, T Function(T a, T b, double t) lerp) {
    final lower = position.floor();
    final upper = position.ceil();
    if (lower == upper) return value(values[lower]);
    return lerp(value(values[lower]), value(values[upper]), position - lower);
  }

  static double _lerpDouble(double a, double b, double t) => a + (b - a) * t;

  /// [LayoutMetrics.chromeHeight], held to the tap-target minimum on the
  /// mobile PLATFORMS — `isMobilePlatform`, i.e. iOS or Android and not web.
  ///
  /// Platform, not pointer: a touch device running the web build is
  /// deliberately outside the clamp and does get the tight rungs. Widening
  /// this to every coarse pointer would also catch touchscreen laptops, which
  /// are overwhelmingly driven by trackpad.
  ///
  /// The clamp lives here rather than in the metrics so the ladder itself
  /// stays honest — `density_test` requires every metric to increase strictly,
  /// and a platform-dependent value would make that untestable. Every chrome
  /// row reads THIS, so they cannot disagree about where the floor is — all
  /// but the dock's tab strip (`DockTab.stripHeightOf`), which tightens with
  /// the density below it: its tabs span the strip's whole width, so they stay
  /// easy to hit at less than a finger's height.
  ///
  /// The floor is deliberately not conditioned on the density: a landscape
  /// phone lands in [densest], which is exactly the case where the header's
  /// controls are the app's primary navigation and a thumb still has to hit
  /// them.
  static double chromeHeightOf(BuildContext context) {
    final height = metricsOf(context).chromeHeight;
    return isMobilePlatform ? math.max(height, kMinInteractiveDimension) : height;
  }

  /// The denser of two densities — how [DensityPreference.resolve] holds a
  /// pick to what a genuinely short window can fit.
  LayoutDensity atMost(LayoutDensity other) => index <= other.index ? this : other;
}

/// The operator's Layout Density setting: [auto] follows the height of the
/// window, the other five name a density outright. Stored by
/// `SettingsService.densityPreference`; the rule for what it *means* lives
/// here, with the vocabulary it resolves into.
///
/// An explicit pick is honoured, with one exception: on a window short enough
/// to sit below the [LayoutDensity.normal] band, the layout has to fit, and
/// that wins. See [resolve].
enum DensityPreference {
  auto,
  densest,
  dense,
  normal,
  sparse,
  sparsest;

  /// The density this preference resolves to at [height] logical pixels.
  ///
  /// The height overrides an explicit pick **only in the bands below
  /// [LayoutDensity.normal]** — windows short enough that the fixed furniture
  /// genuinely struggles to fit. Everywhere else the pick stands, including a
  /// roomier one than the ladder would have chosen: `sparsest` on an 800pt
  /// window costs nothing but room the window has, and clamping it there
  /// would make most of the ladder unreachable on an ordinary window.
  ///
  /// A DENSER pick is always honoured, even on a short window — it can only
  /// help things fit.
  ///
  /// The band boundaries are about what suits a height by DEFAULT, not about
  /// what fits. Conflating the two is what once made every roomier rung a
  /// no-op below 1000pt.
  ///
  /// [pane] reads [height] on the pane ladder ([LayoutDensity.paneBands]),
  /// for an area that carries no app header or status bar. Without it, a
  /// pane's explicit pick resolves tighter than leaving the pane to inherit.
  LayoutDensity resolve(double height, {bool pane = false}) {
    final fromHeight = pane ? LayoutDensity.forPaneHeight(height) : LayoutDensity.forHeight(height);
    if (this == DensityPreference.auto) return fromHeight;
    final pick = LayoutDensity.values.byName(name);
    if (fromHeight.index < LayoutDensity.normal.index) return pick.atMost(fromHeight);
    return pick;
  }

  /// The densities the Settings picker offers, in order — [auto] first, since
  /// it is the default and the one most operators should stay on.
  static List<DensityPreference> get selectableValues => values;

  /// This preference stepped one rung tighter ([denser]) or roomier, as the
  /// ⌘⇧-/⌘⇧= shortcuts do. Null at the end of the ladder, so a caller can
  /// tell "nowhere further to go" from "moved" and say so rather than
  /// looking broken.
  ///
  /// [auto] steps from the density in EFFECT at [height], so the first press
  /// off it moves by exactly one visible rung. Every other value steps from
  /// ITSELF — the shortcut moves the setting, and once the setting is
  /// explicit that is the thing being stepped.
  ///
  /// Stepping from the effective density in the explicit case looks tempting
  /// and is wrong: below the `normal` band [resolve]'s ceiling holds the
  /// effective value down, so from a clamped `normal` the roomier step
  /// computed `normal` again and reported the end of the ladder with two
  /// rungs still ahead, and from a clamped `sparse` it moved the stored value
  /// DENSER while the operator pressed roomier.
  ///
  /// The ceiling still applies to the result: on a window too short for it a
  /// roomier pick is stored but does not take effect, which is what the
  /// caller's "too short" message is for.
  DensityPreference? stepped({required double height, required bool denser}) {
    final from = this == DensityPreference.auto ? resolve(height) : LayoutDensity.values.byName(name);
    final index = from.index + (denser ? -1 : 1);
    if (index < 0 || index >= LayoutDensity.values.length) return null;
    return DensityPreference.values.byName(LayoutDensity.values[index].name);
  }
}

/// The dimensions one [LayoutDensity] resolves to.
///
/// Every field is a **named** dimension that something's height is actually
/// made of. Two rules hold across all five instances:
///
/// - A height declared here must equal what the widget paints. The QSO list's
///   pinned day header asserts on the difference at runtime, and the row
///   heights feed scroll arithmetic that never measures
///   ([`QsoList`]'s `_estimatedTopOf`), so a row that paints taller than it
///   declares scrolls to the wrong place with nothing to catch it.
///   `density_test.dart` and `qso_list_test.dart` pin each pair.
/// - Values stay whole logical pixels. Fractional ones land off the device
///   pixel grid at most font scales and reintroduce the hairline seams
///   `PixelGrid` exists to remove (docs/design/ui-scaling.md).
@immutable
class LayoutMetrics {
  /// An ordinary QSO row, divider included. Declared rather than measured:
  /// see the class doc.
  final double qsoRowHeight;

  /// The QSO row's own vertical padding. [qsoRowHeight] is this twice, plus
  /// the mono line the row paints, plus its divider.
  final double qsoRowPaddingV;

  /// The pinned day header in the QSO list, and — because the two read as one
  /// list — the spots panel's section header.
  final double sectionHeaderHeight;

  /// A spot tile's vertical padding.
  final double spotTilePaddingV;

  /// The gap between a spot tile's two text lines.
  ///
  /// Goes to zero at the tightest rung: the two lines carry different type and
  /// sit at different indents, so they stay legible touching, and on a
  /// landscape phone every pixel is a fraction of a row.
  final double spotTileLineGap;

  /// The status footer's collapsed height, and one row of its expanded list.
  final double statusBarCollapsed;
  final double statusBarRow;

  /// The gap below the secondary-control pill strip when it is closed / open.
  final double chipStripClosedGap;
  final double chipStripOpenGap;

  /// The minimum content height of an open secondary control's panel. On
  /// the [LayoutDensity.isDense] rungs, one text field's height, so a panel
  /// holding a row of fields gets no slack above or below them — measured off
  /// a rendered field, so it moves with the field's type sizes and padding
  /// (`logging_panel_theme_test.dart` pins the two together).
  final double controlPanelMinHeight;

  /// The vertical content padding every text field gets
  /// (`poloFieldDecoration`) — top and bottom. The highest-leverage value
  /// here: it sets the main logging fields' height, the submit button's
  /// diameter, and through that the information area's minimum height.
  final double fieldPaddingTop;
  final double fieldPaddingBottom;

  /// The vertical padding around the mobile numbers row's keys.
  ///
  /// The KEY height itself does not vary: those are tap targets on a phone,
  /// already at Apple's 44pt minimum. Only the strip's padding gives, so this
  /// ladder is a narrow one by design.
  final double numbersRowPaddingV;

  /// The height of a **chrome row**: the app header, every tab strip, the
  /// wide split's pane title bar, and a dock group's header.
  ///
  /// One value for all of them on purpose. They stack and abut — the narrow
  /// tab strip sits directly under the app header, and the wide split's title
  /// bar has to line up with the TabBar across the divider — so a ladder that
  /// moved one without the other would read as a mistake at every rung but
  /// `normal`.
  ///
  /// Read it through [LayoutDensity.chromeHeightOf], never directly: on a
  /// touch device these rows carry the app's primary navigation and may not
  /// shrink below the tap-target minimum, whatever the density says.
  final double chromeHeight;

  const LayoutMetrics._({
    required this.qsoRowHeight,
    required this.qsoRowPaddingV,
    required this.sectionHeaderHeight,
    required this.spotTilePaddingV,
    required this.spotTileLineGap,
    required this.statusBarCollapsed,
    required this.statusBarRow,
    required this.chipStripClosedGap,
    required this.chipStripOpenGap,
    required this.controlPanelMinHeight,
    required this.fieldPaddingTop,
    required this.fieldPaddingBottom,
    required this.chromeHeight,
    required this.numbersRowPaddingV,
  });

  /// [a] and [b] blended by [t]; see [LayoutDensity.metricsOf].
  static LayoutMetrics lerp(LayoutMetrics a, LayoutMetrics b, double t) => LayoutMetrics._(
    qsoRowHeight: a.qsoRowHeight + (b.qsoRowHeight - a.qsoRowHeight) * t,
    qsoRowPaddingV: a.qsoRowPaddingV + (b.qsoRowPaddingV - a.qsoRowPaddingV) * t,
    sectionHeaderHeight: a.sectionHeaderHeight + (b.sectionHeaderHeight - a.sectionHeaderHeight) * t,
    spotTilePaddingV: a.spotTilePaddingV + (b.spotTilePaddingV - a.spotTilePaddingV) * t,
    spotTileLineGap: a.spotTileLineGap + (b.spotTileLineGap - a.spotTileLineGap) * t,
    statusBarCollapsed: a.statusBarCollapsed + (b.statusBarCollapsed - a.statusBarCollapsed) * t,
    statusBarRow: a.statusBarRow + (b.statusBarRow - a.statusBarRow) * t,
    chipStripClosedGap: a.chipStripClosedGap + (b.chipStripClosedGap - a.chipStripClosedGap) * t,
    chipStripOpenGap: a.chipStripOpenGap + (b.chipStripOpenGap - a.chipStripOpenGap) * t,
    controlPanelMinHeight: a.controlPanelMinHeight + (b.controlPanelMinHeight - a.controlPanelMinHeight) * t,
    fieldPaddingTop: a.fieldPaddingTop + (b.fieldPaddingTop - a.fieldPaddingTop) * t,
    fieldPaddingBottom: a.fieldPaddingBottom + (b.fieldPaddingBottom - a.fieldPaddingBottom) * t,
    chromeHeight: a.chromeHeight + (b.chromeHeight - a.chromeHeight) * t,
    numbersRowPaddingV: a.numbersRowPaddingV + (b.numbersRowPaddingV - a.numbersRowPaddingV) * t,
  );

  /// What the app looked like before densities existed — every value here is
  /// the constant it replaced, unchanged.
  static const normal = LayoutMetrics._(
    numbersRowPaddingV: 4,
    chromeHeight: 48,
    qsoRowHeight: 29,
    qsoRowPaddingV: 4,
    sectionHeaderHeight: 28,
    spotTilePaddingV: 6,
    spotTileLineGap: 2,
    statusBarCollapsed: 28,
    statusBarRow: 36,
    chipStripClosedGap: 5,
    chipStripOpenGap: 4,
    controlPanelMinHeight: 56,
    fieldPaddingTop: 6,
    fieldPaddingBottom: 8,
  );

  static const densest = LayoutMetrics._(
    numbersRowPaddingV: 2,
    chromeHeight: 42,
    qsoRowHeight: 23,
    qsoRowPaddingV: 1,
    sectionHeaderHeight: 22,
    spotTilePaddingV: 3,
    spotTileLineGap: 0,
    statusBarCollapsed: 22,
    statusBarRow: 27,
    chipStripClosedGap: 2,
    chipStripOpenGap: 1,
    controlPanelMinHeight: 38,
    fieldPaddingTop: 3,
    fieldPaddingBottom: 4,
  );

  static const dense = LayoutMetrics._(
    numbersRowPaddingV: 3,
    chromeHeight: 44,
    qsoRowHeight: 25,
    qsoRowPaddingV: 2,
    sectionHeaderHeight: 24,
    spotTilePaddingV: 4,
    spotTileLineGap: 1,
    statusBarCollapsed: 24,
    statusBarRow: 30,
    chipStripClosedGap: 3,
    chipStripOpenGap: 2,
    controlPanelMinHeight: 40,
    fieldPaddingTop: 4,
    fieldPaddingBottom: 5,
  );

  static const sparse = LayoutMetrics._(
    numbersRowPaddingV: 6,
    chromeHeight: 54,
    qsoRowHeight: 35,
    qsoRowPaddingV: 7,
    sectionHeaderHeight: 34,
    spotTilePaddingV: 9,
    spotTileLineGap: 3,
    statusBarCollapsed: 32,
    statusBarRow: 42,
    chipStripClosedGap: 6,
    chipStripOpenGap: 6,
    controlPanelMinHeight: 64,
    fieldPaddingTop: 9,
    fieldPaddingBottom: 11,
  );

  static const sparsest = LayoutMetrics._(
    numbersRowPaddingV: 8,
    chromeHeight: 60,
    qsoRowHeight: 41,
    qsoRowPaddingV: 10,
    sectionHeaderHeight: 40,
    spotTilePaddingV: 12,
    spotTileLineGap: 4,
    statusBarCollapsed: 36,
    statusBarRow: 48,
    chipStripClosedGap: 8,
    chipStripOpenGap: 8,
    controlPanelMinHeight: 72,
    fieldPaddingTop: 12,
    fieldPaddingBottom: 14,
  );
}

/// Publishes a [LayoutDensity] to a subtree.
///
/// Inserted once at the app root from the window height and the operator's
/// preference, and again by anything that knows its subtree is genuinely
/// shorter than the window — a vertical dock split, a Modal Pane. A pane
/// reading the window's height would spend room it doesn't have.
class LayoutDensityScope extends InheritedWidget {
  /// The rung, or mid-blend the nearer one ([LayoutDensity.of]).
  final LayoutDensity density;

  /// See [LayoutDensity.positionOf].
  final double position;

  LayoutDensityScope({super.key, required this.density, required super.child}) : position = density.index.toDouble();

  /// A scope standing [position] along the ladder, between two rungs or on
  /// one.
  LayoutDensityScope.blending({super.key, required this.position, required super.child}) : density = LayoutDensity.values[position.round()];

  /// Inserts a scope for a pane [height] logical pixels tall, on the pane
  /// ladder ([LayoutDensity.paneBands]) and never sparser than what is
  /// already in effect: a pane cannot be roomier than the window it sits in,
  /// however tall the pane itself is.
  static Widget forHeight({Key? key, required double height, required Widget child}) {
    return Builder(
      builder: (context) => LayoutDensityScope.blending(
        key: key,
        position: math.min(LayoutDensity.forPaneHeight(height).index.toDouble(), LayoutDensity.positionOf(context)),
        child: child,
      ),
    );
  }

  @override
  bool updateShouldNotify(LayoutDensityScope oldWidget) => position != oldWidget.position;
}

/// Publishes where on the ladder the on-screen keyboard puts the route that
/// owns it ([LayoutDensity.positionOf]), beside the root
/// [LayoutDensityScope]'s rung for the whole window: that rung with no
/// keyboard, the rung for what the keyboard leaves while it rests, and a
/// blend of the two while it slides.
///
/// Only the route that owns the keyboard takes it, through
/// [HoldSizeWhileCovered]: the header, or a route behind a dialog, re-laid
/// out at another rung each time a dialog's field takes focus is the work the
/// hold exists to spare. A route behind a dialog keeps the rung it had — the
/// keyboard's, if its own field had the keyboard before the dialog took it.
/// A scope of its own rather than a second field on [LayoutDensityScope], so
/// a keyboard rung changing notifies the routes alone, not every reader of
/// the density.
class KeyboardDensityScope extends InheritedWidget {
  final double position;

  const KeyboardDensityScope({super.key, required this.position, required super.child});

  /// The keyboard's position, or null with no scope above (a widget test).
  static double? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<KeyboardDensityScope>()?.position;

  @override
  bool updateShouldNotify(KeyboardDensityScope oldWidget) => position != oldWidget.position;
}
