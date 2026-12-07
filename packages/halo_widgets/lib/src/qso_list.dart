// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Reactive QSO list, styled after app-polo's log rows: Roboto Mono data
// columns, hairline dividers, newest QSO at the edge next to the logging
// panel — the bottom, or the top when the panel sits above the list. Row layout follows ham2k/halo-dist#2's field list and
// order: Number (optional) | Time | Frequency (or Band, if no frequency) |
// Mode (only when the operation uses more than one) | Callsign |
// Emoji(s)/Name | References | RST.

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
// `_revealSelected` measures the selected row against its viewport itself,
// rather than via Scrollable.ensureVisible, whose offsets don't survive this
// list's pinned headers — see there.
import 'package:flutter/rendering.dart' show RenderAbstractViewport;

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:intl/intl.dart';

import 'call_info_summary.dart' show glyphGlow;
import 'density.dart';
import 'flags.dart';
import 'format_utils.dart';
import 'icon_resolver.dart';
import 'mdi_icons.g.dart';
import 'operation_lifecycle_controls.dart';
import 'platform_chrome.dart' show condenseToFit;
import 'qso_list_day_window.dart';
import 'qso_row_badges.dart';
import 'resizable_split_view.dart' show PaneSafeArea;
import 'semantic_id.dart';
import 'spacing.dart';
import 'theme.dart';
import 'ui_scale.dart' show isHandheldPlatform, platformBaseUiScale;

part 'qso_list_anchor.dart';
part 'qso_list_headers.dart';
part 'qso_list_event_rows.dart';
part 'qso_list_metrics.dart';

/// Horizontal gap between the row's fields (Number/Time/Frequency/Mode/
/// Callsign/Name/References/RST).
const double _columnGap = 12;

/// The freq/band column when a QSO has neither — a visible placeholder
/// rather than a blank, so "we don't know where this was worked" reads as a
/// fact about the contact instead of an empty column.
const String _noBandLabel = '???';

/// The list's UTC time-column label — `HH:MMz`, or a placeholder when the
/// record has no start time. Shared by the QSO, event, and annotation rows
/// so their time columns can never drift apart.
String _utcTimeLabel(DateTime? time) => time == null ? '--:--z' : '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}z';

/// Every time label is the same six mono characters wide, so one measurement
/// stands in for the whole column.
const _timeLabelSample = '00:00z';

/// The UTC date an [QsoList.otherQsos] row shows in the time column —
/// `YYYY-MM-DD`, every one the same ten mono characters as [_dateLabelSample].
String _utcDateLabel(DateTime? time) =>
    time == null ? '----------' : '${time.year.toString().padLeft(4, '0')}-${time.month.toString().padLeft(2, '0')}-${time.day.toString().padLeft(2, '0')}';

const _dateLabelSample = '0000-00-00';

/// The blank between the log and its [QsoList.otherQsos] section, in
/// ordinary rows.
const _otherQsosGapRows = 2;

/// The plain row's own mono font size — also [AnnotationRow]'s time label.
/// Named so [_QsoListState.didChangeDependencies]'s row-height measurement
/// can't silently drift from what the row it's sizing actually paints at.
///
/// Half a point smaller on a handheld: [platformBaseUiScale] enlarges the whole
/// UI there, which suits the logging controls, but the list's packed columns
/// read better a step under the rest. A plain logical size, not a scaled one
/// (docs/design/ui-scaling.md rule 1).
double get _rowMonoFontSize => isHandheldPlatform ? 13.5 : 14.0;

/// The vertical padding of a QSO or annotation row — NOT the day header, whose
/// own extent is [LayoutMetrics.sectionHeaderHeight].
///
/// A point tighter per side than the density's [LayoutMetrics.qsoRowPaddingV],
/// which the day header and the Logs table use as declared. Not at the
/// densest rung, where the annotation row's 2px rule already takes the whole
/// 1px-per-side padding.
///
/// Continuous between those, for the metrics a moving keyboard blends
/// ([LayoutDensity.metricsOf]): a trim that applied only from 2 up would leave
/// the blend between densest and dense untrimmed, and every row would grow
/// and then snap back on the way.
double _rowPaddingV(LayoutMetrics m) => math.max(math.min(m.qsoRowPaddingV, 1), m.qsoRowPaddingV - 1);

/// The fixed extent every row is forced into, divider included: the
/// density's declared height less whatever [_rowPaddingV] trimmed. Read this,
/// never `qsoRowHeight` — the scroll arithmetic and the box the rows paint
/// in must agree.
double _rowHeight(LayoutMetrics m) => m.qsoRowHeight - 2 * (m.qsoRowPaddingV - _rowPaddingV(m));

/// A hair of headroom in the row's width budget, absorbing the difference
/// between what `textWidth` measures and what layout then rounds to. One
/// logical pixel: far more than the fractions actually observed, and not
/// enough for the eye to find.
const double _fitSlack = 1;

// The row's fixed-size columns. Named because the width budget below has to
// agree with the layout to the pixel — the budget decides a column fits and
// then the Row lays it out, so a literal repeated in both places is a bug
// waiting for someone to change one of them.

/// The Mode column, wide enough for the longest mode name shown.
const double _modeWidth = 42;

/// Which optional columns a row actually shows.
///
/// Widths (#354, ham2k/halo-dist#186) are list-wide and content-derived —
/// the longest callsign, the longest freq — so that every row lines up. What
/// none of them consult is the width the list is actually given: in a narrow
/// split, or at a large font scale, their sum can exceed the row. Name's
/// `Expanded` collapses to zero first and then the fixed columns simply
/// overflow — yellow stripes in debug, and in release a silent clip that hides
/// real logged data with no indication at all.
///
/// So an optional column earns its place by FIT as well as by content: they
/// are added while there is room, in descending order of what the row loses
/// without them. Time, freq and callsign are never dropped (the callsign still
/// never truncates), and Name keeps absorbing whatever is left over.
enum _Column { numbers, dxState, mode, rst, refs, exchange, sent }

@immutable
class _ColumnPlan {
  final Set<_Column> _shown;

  const _ColumnPlan(this._shown);

  bool get showNumbers => _shown.contains(_Column.numbers);
  bool get showDxState => _shown.contains(_Column.dxState);
  bool get showMode => _shown.contains(_Column.mode);
  bool get showRst => _shown.contains(_Column.rst);
  bool get showRefs => _shown.contains(_Column.refs);
  bool get showExchange => _shown.contains(_Column.exchange);
  bool get showSent => _shown.contains(_Column.sent);
}

/// Country flags on contacts: [dx] only (app-polo's default), [all]
/// contacts, or [none] at all. Stored by `SettingsService.dxFlags`; the rule
/// for what it *means* lives in [_dxStateContentFor], the one surface that
/// honours it (app-polo scopes it to the log row the same way — the call
/// info and information panels always show the entity's flag beside its
/// name).
enum DxFlags { dx, all, none }

/// The DX/State column's content for [qso], if any: a flag when
/// [dxFlags] calls for one — for [DxFlags.dx] that means positive evidence
/// of a DX contact (both sides resolved and different) — falling back to the
/// contact's state whenever there's no flag to show — not just when `!isDX`
/// — so a DX contact whose entity resolved but whose flag lookup came up
/// empty (e.g. a DXCC entity present in lib-country-files but missing from
/// lib-dxcc-data's table) still shows its state instead of going blank. Null
/// when neither is available. Shared by the list-wide column-width
/// precompute and the per-row builder in `_QsoListState.build`, so they can
/// never disagree about what a QSO shows there (ham2k/halo-dist#186).
({String text, bool isFlag, bool guessed})? _dxStateContentFor(Qso qso, String? ourEntityPrefix, DxFlags dxFlags) {
  final theirEntityPrefix = qso.theirEntityPrefix;
  final isDX = theirEntityPrefix != null && ourEntityPrefix != null && theirEntityPrefix != ourEntityPrefix;
  final wantsFlag = switch (dxFlags) {
    DxFlags.all => true,
    DxFlags.dx => isDX,
    DxFlags.none => false,
  };
  final flag = qso.theirFlag;
  final state = qso.theirState;
  if (wantsFlag && flag != null && flag.isNotEmpty) {
    return (text: flag, isFlag: true, guessed: qso.theirFieldIsGuessed('flag'));
  } else if (state != null && state.isNotEmpty) {
    return (text: state, isFlag: false, guessed: qso.theirFieldIsGuessed('state'));
  }
  return null;
}

/// One UTC calendar day in milliseconds — QSOs are grouped by truncating
/// `startAtMillis` to this boundary, matching the scoring extension's own
/// day-sectioning (`extensions/core/scoring/src/index.ts`'s `DAY_IN_MILLIS`),
/// so a day's pinned header lines up with the `daySections` scores cached
/// for that same boundary.
const int _dayInMillis = 1000 * 60 * 60 * 24;

class QsoList extends StatefulWidget {
  /// An ordinary QSO row's height, divider included — what a caller divides
  /// its own viewport height by to size a Page Up/Down jump (APP-19; see
  /// `LoggingPanel._pageRows`).
  ///
  /// Plain logical pixels, and deliberately so: the Font Scale setting scales
  /// the whole interface from one root wrapper (see ui-scaling.md), so a row
  /// is this tall at every scale. Day headers and annotation rows are taller,
  /// which makes this an approximation for a mixed list — fine for a jump
  /// nobody counts the rows of, and never used for layout.
  static double rowHeightOf(BuildContext context) => rowHeightFor(LayoutDensity.metricsOf(context));

  /// [rowHeightOf] for metrics a caller already holds — for code that runs
  /// outside build, where looking the density up again is not allowed.
  static double rowHeightFor(LayoutMetrics metrics) => _rowHeight(metrics);

  final List<Qso> qsos;

  /// The message for an empty list — or, with [otherQsos] to show, the line
  /// that stands in for the log's rows.
  final String? noQsosLabel;

  /// Whether the empty-state message should read as a warning to check the
  /// radio (HALO-24) rather than the ordinary "nothing here" text — the
  /// caller decides this from the device VFO, mirroring the same condition
  /// that opens the Radio control on mount: no band *and* no frequency, or
  /// no mode.
  final bool needsBandOrMode;

  /// Shown instead of [noQsosLabel] when [needsBandOrMode] is true.
  final String? bandOrModeWarningLabel;

  /// The uuid of the QSO currently loaded for editing in the logging panel,
  /// if any — that row gets the secondary-colored selected treatment.
  final String? selectedUuid;

  /// A row to point at without selecting it — the Find bar's number target.
  /// Revealed the way a selection is, and drawn with the selected row's
  /// border over a lighter fill, so it never reads as the row being edited.
  final String? highlightedUuid;

  /// The whole log [qsos] is a filtered view of, when it is one. The columns
  /// are sized, and the rows numbered, as they are in the whole log — so a
  /// row keeps its number rather than its place among the matches, and
  /// narrowing the list never shifts or drops a column under the operator.
  /// Null when [qsos] is the whole log.
  final List<Qso>? log;

  /// Tap a row to select/edit it. The caller owns toggle-to-deselect
  /// semantics (tapping the already-selected row again). Deleting is
  /// handled entirely through selecting a row and using the logging
  /// panel's staged delete — there's no separate quick-delete on the row
  /// itself, so a single delete flow can't be bypassed mid-edit.
  final void Function(Qso qso) onSelect;

  /// Tap an event or annotation row (start/break/end, NOTE/TODO/SOLAR/
  /// WEATHER — see `Qso.isEvent`) to select it, distinctly from [onSelect]'s
  /// callsign-row taps. Falls back to [onSelect] when omitted — both load
  /// the same row into the editor either way.
  final void Function(Qso qso)? onSelectEvent;

  /// Tap a day header — the operation view opens the operation's own info
  /// (modal on narrow, the Info pane on wide), the counterpart to tapping a
  /// row for a contact. Null leaves the headers inert.
  final VoidCallback? onTapDayHeader;

  /// Whether to show the RST column (ham2k/halo-dist#1's logging-view
  /// menu) — the underlying data always exists, this only hides the column.
  final bool showRSTFields;

  /// Rcvd before Sent, as the operator's Swap logging fields setting asks.
  /// The cell has no labels, so the two are indistinguishable once swapped —
  /// which is why it follows the setting rather than a fixed order. By Run /
  /// S&P it stays Sent first: its rows mix both styles (logging-fields.md).
  final bool switchSentRcvd;

  /// Whether to show the Number column (ham2k/halo-dist#2's logging-view
  /// menu) — the underlying numbering always exists, this only hides it.
  final bool showQsoNumbers;

  /// The active extension logging controls (`operation.data`-scoped, same
  /// list `LoggingControls` uses) — resolved to icons for each ref's `type`
  /// via `iconForRefType`. Empty list falls back to a generic marker icon.
  final List<Map<String, dynamic>> activityControls;

  /// The station's own DXCC entity prefix (e.g. `'K'` for the US), resolved
  /// once per operation — see `OperationView._load`. The DX/State column
  /// only shows the DX flag when this AND the QSO's `theirEntityPrefix` are
  /// both known and differ — positive evidence required. Anything else
  /// (either side unresolved, e.g. this is still loading, or they match)
  /// falls back to the contact's state, same as a same-entity contact would
  /// show, rather than momentarily misflagging every QSO as DX before this
  /// lookup lands.
  final String? ourEntityPrefix;

  /// Which contacts get a country flag in the DX/State column
  /// (`SettingsService.dxFlags`) — see [DxFlags] and [_dxStateContentFor].
  final DxFlags dxFlags;

  /// Raw `daySections` from the scoring hook's last run (see
  /// `ScoringHook.scoreQsos`/`ScoringService.rescoreOperation`), cached in
  /// `Operation.localData['scoring']['daySections']` — each entry is
  /// `{day, count, scores}`, `day` truncated to the same UTC boundary as
  /// [_dayInMillis]. Matched against the locally-computed day groups below
  /// by that `day` key; empty (or a day with no matching entry, e.g. before
  /// the first rescore lands) just means that header shows no score badges.
  final List<Map<String, dynamic>> daySections;

  /// Newest first — days and the rows within them — for a list drawn BELOW
  /// its logging panel, so the live edge is still the one beside the panel.
  /// The list then rests at its top rather than its bottom.
  final bool newestFirst;

  /// Contacts from outside the log [qsos] belongs to, oldest first — the
  /// Find bar's exact callsign worked in other operations. Drawn after the
  /// log's own matches in either order, two rows' gap from them and under a
  /// pinned [otherQsosLabel] header, and the list rests on the log's newest
  /// row rather than on the section's end. With no matches in the log, its
  /// last day's header and [noQsosLabel] hold the log's place, so the
  /// section never reads as the log's own.
  ///
  /// View only: never selected, walked to or numbered. No day header groups
  /// them, so each row shows its date where the log's rows show the time.
  /// Their columns are sized among themselves, so the log's rows keep the
  /// widths they have in the whole log ([log]).
  final List<Qso> otherQsos;

  /// The [otherQsos] section's header, its count included.
  final String? otherQsosLabel;

  const QsoList({
    super.key,
    required this.qsos,
    required this.onSelect,
    this.onSelectEvent,
    this.onTapDayHeader,
    this.selectedUuid,
    this.highlightedUuid,
    this.log,
    this.noQsosLabel,
    this.needsBandOrMode = false,
    this.bandOrModeWarningLabel,
    this.showRSTFields = true,
    this.switchSentRcvd = false,
    this.showQsoNumbers = true,
    this.activityControls = const [],
    this.ourEntityPrefix,
    this.dxFlags = DxFlags.dx,
    this.daySections = const [],
    this.newestFirst = false,
    this.otherQsos = const [],
    this.otherQsosLabel,
  }) : assert(otherQsos.length == 0 || otherQsosLabel != null, 'otherQsos need a label for their header');

  @override
  State<QsoList> createState() => _QsoListState();
}

class _QsoListState extends State<QsoList> with QsoListDayWindow<QsoList> {
  late final _scrollController = _AnchoredScrollController(this);
  @override
  ScrollController get dayWindowController => _scrollController;

  @override
  double? pendingViewPixels(double viewport) => _pendingAnchorPixels(viewport);

  int _lastQsoCount = 0;
  bool _wasNearLiveEdge = true;

  /// While [_revealSelected]'s scroll runs, the list is leaving the live edge
  /// on purpose, and a viewport resized under it — the logging controls
  /// animating their height as focus moves — must not pull it back there.
  bool _revealInFlight = false;
  double? _lastMaxScrollExtent;

  /// Attached to whichever row is currently selected, so a selection made
  /// from the keyboard (APP-19 walks the list with the arrow keys) can be
  /// scrolled into view. Only one row is ever selected, so one key is enough.
  final _selectedRowKey = GlobalKey();

  /// The uuid [_selectedRowKey] was actually attached to, recorded as the row
  /// is built and cleared at the start of every build.
  ///
  /// The key alone can't be trusted: when the selected row is far enough away
  /// not to be built, `currentContext` still resolves — to something that is
  /// NOT that row — and measuring it scrolls to the wrong place, or to nowhere
  /// at all. Whether this matches the current selection is the only reliable
  /// answer to "is there a row to measure?".
  String? _keyedRowUuid;

  /// The selection [_correctRevealFor] has already run for — one measured
  /// correction per selection, never a loop of them.
  String? _correctedRevealFor;

  /// The list-wide metrics of the log, and of [QsoList.otherQsos], which are
  /// sized apart from it.
  final _metricsCache = _QsoListMetricsCache();
  final _otherMetricsCache = _QsoListMetricsCache();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final heldAnchor = _holdAnchorThroughMetrics();
    _metrics = LayoutDensity.metricsOf(context);
    // The OS accessibility text-scale preference composes on top of the
    // app's own Font Scale (ui-scaling.md §3) and can be NON-linear — unlike
    // the app's own scale, which is one multiplier applied everywhere, the
    // OS curve can grow a 12px line by a different ratio than a 14px one.
    // Sampling it at an arbitrary reference size (the previous fix's
    // `scaler.scale(100) / 100`) reads whatever that curve does at 100px,
    // which nothing in this row paints at — a flat curve above the sizes
    // that actually appear reads as no growth at all while the row's real
    // text keeps growing. Every row/header sits in an exact box (HALO-258),
    // which also rules out `spots_panel`'s own fix (measure a real mounted
    // row's rendered size): `SliverFixedExtentList` forces that size to
    // equal whatever this value already is, so measuring it back would just
    // measure this line's own previous answer. Measuring the TEXT alone via
    // [spansHeight] sidesteps both — a `Text` inside `Row` gets loose
    // cross-axis constraints from `CrossAxisAlignment.center`, so its
    // rendered size is never clamped by the row's own fixed extent, and
    // measuring at the row's OWN font sizes reads the curve where it matters.
    //
    // The growth ratio is measured directly (scaled height ÷ unscaled
    // height for the SAME style), not reconstructed from `qsoRowHeight`'s
    // declared total: that total is "declared rather than measured" (see
    // [LayoutMetrics]'s own doc) and doesn't cleanly decompose into
    // `2×padding + line height + divider` — a style whose real unscaled
    // line height already runs under what that arithmetic would assume can
    // make the reconstructed baseline read too tall, understating growth
    // below 1.0 even while the OS scale is above it.
    //
    // A style's own line-height MULTIPLIER (`AnnotationRow`'s unmodified
    // `bodyMedium` carries Material 3's 1.43×, meant for prose; the plain
    // row's `haloMonoStyle` sets none) cancels out of this ratio — scaling
    // is a function of font SIZE, not of what multiplies it afterward. What
    // actually varies across the row kinds sharing one slot is size, and
    // every row kind now sets 14px (the plain row's mono, and the
    // `bodyMedium` `AnnotationRow` and `EventRow` share). The worst case is
    // what the ONE shared slot has to fit, and what the pinned header
    // (closer to the row's own convention, but not proven identical under
    // every curve) gets sized against too, rather than risk being the one
    // under-provisioned box left after guarding the rest.
    final theme = Theme.of(context);
    double growthOf(TextStyle? style) {
      // Not a "nothing to measure" skip: [_layoutSpans] resolves a null
      // style as `DefaultTextStyle.of(context).style.merge(null)` — the
      // ambient ancestor style, which is what actually paints (same
      // resolution `AnnotationRow`'s own `bodyMedium?.copyWith(...)` relies
      // on). Short-circuiting here would silently drop that style's growth
      // from the max instead of measuring it.
      const sample = [TextSpan(text: _timeLabelSample)];
      final scaled = spansHeight(context, sample, style);
      final unscaled = spansHeight(context, sample, style, textScaler: TextScaler.noScaling);
      assert(unscaled > 0, 'unscaled height measured non-positive for style: $style');
      // Never below 1.0: an OS scale at or under the app's own baseline
      // shouldn't shrink the row below its declared height.
      return unscaled <= 0 ? 1.0 : (scaled / unscaled).clamp(1.0, double.infinity);
    }

    _rowHeightScale = [growthOf(haloMonoStyle(context, fontSize: _rowMonoFontSize)), growthOf(theme.textTheme.bodyMedium)].reduce((a, b) => a > b ? a : b);
    heldAnchor();
  }

  /// The resolved dimensions, refreshed by [didChangeDependencies].
  ///
  /// Cached rather than read where it is used because [_estimatedTopOf] and
  /// [_scrollTo] run from key handlers and post-frame callbacks — outside
  /// build, where depending on an inherited widget is not allowed. The cache
  /// is also what keeps the row height the scroll math uses identical to the
  /// one the rows actually paint with, which is the whole contract — always
  /// read alongside [_rowHeightScale], never `qsoRowHeight`/`sectionHeaderHeight`
  /// alone.
  late LayoutMetrics _metrics;

  /// See [didChangeDependencies]'s doc — the row-height correction factor
  /// [_estimatedTopOf], [_scrollTo] and every fixed sliver extent below
  /// multiply a declared height by, so all four keep agreeing with what the
  /// rows actually paint.
  late double _rowHeightScale;

  @override
  void initState() {
    super.initState();
    _lastQsoCount = widget.qsos.length;
    _wasNearLiveEdge = true;
    _revealedUuid = widget.highlightedUuid ?? widget.selectedUuid;
    _scrollController.addListener(followDayWindow);
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToLiveEdge());
  }

  @override
  void didUpdateWidget(covariant QsoList oldWidget) {
    super.didUpdateWidget(oldWidget);
    final grew = widget.qsos.length > _lastQsoCount;
    _lastQsoCount = widget.qsos.length;
    // Only follow new QSOs when the user is already looking at the live
    // edge — someone scrolled away to review earlier contacts shouldn't get
    // yanked back by the next logged QSO.
    // Against the list the position was laid out for: the rest point moves
    // with the other contacts, and closing a find that showed them would
    // otherwise measure the log's end against where the section's ended.
    final atLiveEdge = _isNearLiveEdge(oldWidget);
    if (grew && atLiveEdge) {
      _wasNearLiveEdge = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToLiveEdge());
    } else if (grew && widget.newestFirst) {
      _holdPlaceOverTopInsert(oldWidget.qsos);
    }
    final revealed = _revealedUuid;
    if (widget.selectedUuid != oldWidget.selectedUuid && widget.selectedUuid != null) {
      _revealedUuid = widget.selectedUuid;
    } else if (widget.highlightedUuid != oldWidget.highlightedUuid && widget.highlightedUuid != null) {
      _revealedUuid = widget.highlightedUuid;
    } else if (_revealedUuid != widget.selectedUuid && _revealedUuid != widget.highlightedUuid) {
      // What it marked went away (deselected, or the find cleared). Marked,
      // not scrolled to: stepping off the newest row back to composing must
      // not throw the list back to a number typed long before.
      _revealedUuid = widget.highlightedUuid ?? widget.selectedUuid;
      return;
    }
    if (_revealedUuid != null && _revealedUuid != revealed) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _revealSelected());
    }
  }

  /// The row [_revealSelected] keeps in view and [_selectedRowKey] marks:
  /// whichever of the selection and the highlight moved last. A number
  /// typed with a row loaded scrolls to that number; walking on from it
  /// scrolls to the walk, with the number's highlight still up.
  String? _revealedUuid;

  /// Brings the selected row into view, scrolling the least that does it — a
  /// row already fully visible doesn't move at all, so selecting one with the
  /// pointer never yanks the list out from under the operator, while walking
  /// the log with the arrow keys (APP-19) follows it, and a page or Home/End
  /// jump lands on it however far away it was.
  ///
  /// Works out where the row *is* arithmetically, from the fixed row and
  /// header heights, rather than measuring it. Measuring can't answer this:
  /// a row outside the viewport either isn't built, or is built with a stale
  /// paint transform from wherever it last sat — and both read as a confident,
  /// wrong position. (`Scrollable.ensureVisible`/`getOffsetToReveal` don't
  /// survive these slivers either: with a pinned day header above the row,
  /// revealing it at the trailing edge comes back one header-height short.)
  ///
  /// [_correctRevealFor] then fixes up whatever the arithmetic got wrong, once
  /// the row is close enough to measure honestly.
  void _revealSelected() {
    if (!mounted || !_scrollController.hasClients) return;
    final selectedUuid = _revealedUuid;
    if (selectedUuid == null) return;
    final index = widget.qsos.indexWhere((qso) => qso.uuid == selectedUuid);
    if (index < 0) return;

    final top = _estimatedTopOf(index);
    final scroll = _scrollTo(top, top + _rowHeight(_metrics) * _rowHeightScale);
    if (scroll != null) {
      _revealInFlight = true;
      scroll.whenComplete(() => _revealInFlight = false);
    }
    if (scroll != null && _correctedRevealFor != selectedUuid) {
      // Landing is not arriving: annotation rows are taller than the nominal
      // height, so a long log can drift. One measured pass straightens it out
      // — chained to the scroll's own completion, because measuring a row
      // mid-flight reads a position it is about to leave, and only once, so a
      // drift the correction can't close can't become a loop.
      _correctedRevealFor = selectedUuid;
      scroll.whenComplete(() => _correctRevealFor(selectedUuid));
    }
  }

  /// The scroll offset at which the row for [index] begins: every entry above
  /// it counted as an ordinary row, plus a day header at each day boundary.
  ///
  /// Exact for a log of plain contacts, which is the overwhelming majority of
  /// one; annotation and event rows can be taller, and cost accuracy rather
  /// than correctness — see [_correctRevealFor].
  ///
  /// [qsos] measures in a log other than the one on screen — the one it
  /// replaced, for [_holdPlaceOverTopInsert].
  double _estimatedTopOf(int index, {List<Qso>? qsos}) {
    final log = qsos ?? widget.qsos;
    var offset = 0.0;
    int? lastDay;
    // In display order: oldest down to [index], or newest up to it.
    final last = log.length - 1;
    final steps = widget.newestFirst ? last - index : index;
    for (var step = 0; step <= steps; step++) {
      final i = widget.newestFirst ? last - step : step;
      final millis = log[i].startAtMillis ?? 0;
      final day = millis - (millis % _dayInMillis);
      if (day != lastDay) {
        offset += _metrics.sectionHeaderHeight * _rowHeightScale;
        lastDay = day;
      }
      if (step < steps) offset += _rowHeight(_metrics) * _rowHeightScale;
    }
    return offset;
  }

  /// Scrolls the least that puts the span [top]..[bottom] (in scroll offsets)
  /// fully on screen. Returns the scroll's future, or null when the span was
  /// already there and nothing moved.
  ///
  /// The leading edge is inset by a day header, because those headers are
  /// **pinned**: a row flush against the top of the viewport sits underneath
  /// one, which would leave the selection somewhere the operator can't see.
  Future<void>? _scrollTo(double top, double bottom) {
    final position = _scrollController.position;
    final headerHeight = _metrics.sectionHeaderHeight * _rowHeightScale;
    final double target;
    if (top - headerHeight < position.pixels) {
      target = top - headerHeight;
    } else if (bottom > position.pixels + position.viewportDimension) {
      target = bottom - position.viewportDimension;
    } else {
      return null; // already fully visible
    }
    final clamped = target.clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((clamped - position.pixels).abs() < 0.5) return null;
    return _scrollController.animateTo(clamped, duration: const Duration(milliseconds: 120), curve: Curves.easeOut);
  }

  /// One measured pass over what [_revealSelected]'s arithmetic left behind.
  ///
  /// Only runs against a row the list actually built this frame — that's what
  /// [_keyedRowUuid] answers, and the plausibility check below covers the rest:
  /// a built-but-not-laid-out row reports a position from wherever it last sat,
  /// which is worth ignoring rather than acting on.
  void _correctRevealFor(String selectedUuid) {
    if (!mounted || !_scrollController.hasClients) return;
    if (_revealedUuid != selectedUuid || _keyedRowUuid != selectedUuid) return;
    final box = _selectedRowKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final RenderObject? viewportObject = RenderAbstractViewport.maybeOf(box);
    if (viewportObject is! RenderBox || !viewportObject.attached) return;

    final position = _scrollController.position;
    final top = box.localToGlobal(Offset.zero, ancestor: viewportObject).dy;
    // A position further than a viewport outside the viewport is a stale
    // transform, not a row waiting to be nudged.
    if (top < -position.viewportDimension || top > position.viewportDimension * 2) return;
    _scrollTo(position.pixels + top, position.pixels + top + box.size.height);
  }

  /// Whether the newest QSO is in view, or nearly — see [_liveEdgeOf].
  bool _isNearLiveEdge([QsoList? list]) {
    if (!_scrollController.hasClients) return true;
    final position = _scrollController.position;
    return (position.pixels - _liveEdgeOf(position, list ?? widget)).abs() < 120;
  }

  /// The offset the list rests at: its top when it runs
  /// [QsoList.newestFirst], otherwise its bottom — or, with
  /// [QsoList.otherQsos] drawn below the log, the log's newest row at the
  /// bottom of the viewport. Resting on the list's end there would open a
  /// find on the other contacts with the log's own matches scrolled away.
  double _liveEdgeOf(ScrollPosition position, QsoList list) {
    if (list.newestFirst) return position.minScrollExtent;
    if (list.otherQsos.isEmpty) return position.maxScrollExtent;
    final log = list.qsos;
    final row = _rowHeight(_metrics) * _rowHeightScale;
    // An empty log is held by a day header and one line.
    final logEnd = (log.isEmpty ? _metrics.sectionHeaderHeight * _rowHeightScale : _estimatedTopOf(log.length - 1, qsos: log)) + row;
    return (logEnd - position.viewportDimension).clamp(position.minScrollExtent, position.maxScrollExtent);
  }

  /// Contacts arrived at the TOP of a newest-first list while the operator
  /// was reading further down it: everything below them moves down by what
  /// they added, so the list scrolls by the same amount, once this frame has
  /// laid them out, and the rows under the pointer stay where they were.
  ///
  /// Worked out from where the row at the top of the viewport sat in the log
  /// [before] and sits now, the same arithmetic [_revealSelected] trusts —
  /// not from the scroll extent, which a group growing above the viewport
  /// does not report. Anchored on that row rather than on the previous
  /// newest: a contact synced or imported from earlier in the day lands
  /// BETWEEN the two, above the rows being read but below the newest.
  void _holdPlaceOverTopInsert(List<Qso> before) {
    if (!_scrollController.hasClients || before.isEmpty) return;
    final pixels = _scrollController.position.pixels;
    final anchor = _rowAtOrBelow(before, pixels);
    if (anchor == null) return;
    final index = widget.qsos.indexWhere((qso) => qso.uuid == anchor.uuid);
    if (index < 0) return;
    final added = _estimatedTopOf(index) - anchor.top;
    if (added <= 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollController.hasClients) _scrollController.jumpTo(_scrollController.position.pixels + added);
    });
  }

  /// The first row of [log] whose top is at or below the scroll offset
  /// [pixels], with that top — [_estimatedTopOf]'s arithmetic in one pass.
  ({String uuid, double top})? _rowAtOrBelow(List<Qso> log, double pixels) {
    var offset = 0.0;
    int? lastDay;
    final last = log.length - 1;
    for (var step = 0; step <= last; step++) {
      final i = widget.newestFirst ? last - step : step;
      final millis = log[i].startAtMillis ?? 0;
      final day = millis - (millis % _dayInMillis);
      if (day != lastDay) {
        offset += _metrics.sectionHeaderHeight * _rowHeightScale;
        lastDay = day;
      }
      if (offset >= pixels) return (uuid: log[i].uuid, top: offset);
      offset += _rowHeight(_metrics) * _rowHeightScale;
    }
    return null;
  }

  void _jumpToLiveEdge() {
    if (!_scrollController.hasClients) return;
    _scrollController.jumpTo(_liveEdgeOf(_scrollController.position, widget));
    _wasNearLiveEdge = true;
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.depth == 0) {
      _wasNearLiveEdge = _isNearLiveEdge();
    }
    return false;
  }

  bool _onScrollMetricsNotification(ScrollMetricsNotification notification) {
    if (notification.depth == 0) {
      final metrics = notification.metrics;
      final previous = _lastMaxScrollExtent;
      if (previous != null && metrics.maxScrollExtent > previous) {
        // If maxScrollExtent increased (e.g. secondary controls expanded,
        // layout resized) and user was near the live edge, keep the newest
        // QSO in view.
        if (_wasNearLiveEdge && !_revealInFlight) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToLiveEdge());
        }
      }
      _lastMaxScrollExtent = metrics.maxScrollExtent;
    }
    return false;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// The log's place in a list holding only [QsoList.otherQsos]: the whole
  /// log's last day under its header, and [QsoList.noQsosLabel] where its
  /// rows would be.
  Widget _noLogQsos(BuildContext context, {required double headerExtent, required double rowExtent}) {
    final theme = Theme.of(context);
    final millis = widget.log?.lastOrNull?.startAtMillis ?? nowMillis();
    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _DayHeaderDelegate(
            extent: headerExtent,
            child: DayHeaderRow(dayMillis: millis - (millis % _dayInMillis), onTap: widget.onTapDayHeader),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: rowExtent,
            child: Material(
              color: theme.colorScheme.surface,
              child: Padding(
                padding: PaneSafeArea.symmetricOf(context, horizontal: Space.lg, vertical: _rowPaddingV(LayoutDensity.metricsOf(context))),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.noQsosLabel ?? '',
                    style: _headerRowStyle(theme)?.copyWith(color: theme.colorScheme.outline),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final qsos = widget.qsos;
    final onSelect = widget.onSelect;
    final onSelectEvent = widget.onSelectEvent;
    final selectedUuid = widget.selectedUuid;
    final highlightedUuid = widget.highlightedUuid;
    final revealedUuid = _revealedUuid;
    final showRSTFields = widget.showRSTFields;
    final showQsoNumbers = widget.showQsoNumbers;
    final activityControls = widget.activityControls;
    final ourEntityPrefix = widget.ourEntityPrefix;
    final dxFlags = widget.dxFlags;

    // Cleared here and set again by `buildRow` if — and only if — the selected
    // row is among the ones layout actually builds this frame.
    _keyedRowUuid = null;

    final theme = Theme.of(context);
    final others = widget.otherQsos;
    if (qsos.isEmpty && others.isEmpty) {
      // The warning only fires while the VFO actually needs attention (the
      // same signal that opens the Radio control on mount) — a band picked
      // by hand with no frequency, or a frequency with no band, already
      // satisfies HALO-24, so it isn't something to warn about here either.
      // Red, unlike the app's other empty-list messages (spots, activities,
      // search), which stay in the dimmed `outline`: this one means "check
      // the radio before you start", because a contact logged on the wrong
      // band is only discovered long after the station is gone.
      final warn = widget.needsBandOrMode;
      return Container(
        color: theme.colorScheme.surfaceContainerHighest,
        child: Center(
          child: Text(
            warn ? (widget.bandOrModeWarningLabel ?? 'Please make sure your band and mode are correct') : (widget.noQsosLabel ?? 'No QSOs yet — work someone!'),
            style: theme.textTheme.bodyLarge?.copyWith(color: warn ? theme.colorScheme.error : theme.colorScheme.outline),
          ),
        ),
      );
    }

    // The callsign and frequency — the two columns a row is scanned by —
    // paint past onSurface, halfway to pure black (white in dark mode), so
    // they stand clear of the dim columns beside them without the dim ones
    // dropping back to outline. Local to this list: the theme's onSurface
    // is untouched.
    final strong = Color.lerp(theme.colorScheme.onSurface, theme.brightness == Brightness.dark ? Colors.white : Colors.black, 0.5);
    final mono = haloMonoStyle(context, fontSize: _rowMonoFontSize, color: strong);
    // Halfway from `onSurfaceVariant` to `onSurface`: the
    // variant alone reads too faint for a column of data, while the full
    // onSurface would put the columns level with the callsign they sit
    // behind.
    final monoDim = mono.copyWith(color: Color.lerp(theme.colorScheme.onSurfaceVariant, theme.colorScheme.onSurface, 0.5));
    // Bold, but the same base size as every other field per the issue: "All
    // fields use the same base font size (except for frequency, see below)."
    final callStyle = mono.copyWith(fontWeight: FontWeight.w700);

    // The list-wide numbering, column widths and day-grouping below are an
    // O(qsos) pass with real text-layout measurements — expensive enough on
    // a long log to stutter if redone on every rebuild, including ones this
    // widget's own inputs didn't change (a keystroke elsewhere in the
    // operation view still rebuilds this StreamBuilder subtree). Reused
    // as-is whenever the last pass's inputs still match, and the whole log's
    // part of it whenever only a find's matches changed: see
    // [_QsoListMetricsCache].
    final metrics = _metricsCache.of(
      _QsoListMetricsKey(
        qsos: qsos,
        log: widget.log,
        activityControls: activityControls,
        ourEntityPrefix: ourEntityPrefix,
        dxFlags: dxFlags,
        showQsoNumbers: showQsoNumbers,
        styles: (mono: mono, monoDim: monoDim, callStyle: callStyle),
        ambient: DefaultTextStyle.of(context).style,
        textScaler: MediaQuery.textScalerOf(context),
      ),
      context: context,
    );
    final numbers = metrics.numbers;
    final dayKeys = metrics.dayKeys;
    final dayGroups = metrics.dayGroups;

    // The other contacts' own pass, unnumbered and cached the same way.
    final otherMetrics = others.isEmpty
        ? null
        : _otherMetricsCache.of(
            _QsoListMetricsKey(
              qsos: others,
              log: null,
              activityControls: activityControls,
              ourEntityPrefix: ourEntityPrefix,
              dxFlags: dxFlags,
              showQsoNumbers: false,
              styles: (mono: mono, monoDim: monoDim, callStyle: callStyle),
              ambient: DefaultTextStyle.of(context).style,
              textScaler: MediaQuery.textScalerOf(context),
            ),
            context: context,
          );

    // See [_rowHeightScale]'s doc — every row/header below is forced into an
    // exact box (HALO-258), so its extent has to grow with the OS text
    // scale the same way the scroll math using [_metrics] elsewhere does.
    final rowExtent = _rowHeight(_metrics) * _rowHeightScale;
    final headerExtent = _metrics.sectionHeaderHeight * _rowHeightScale;

    // Matched against each local day bucket by the same UTC-day key the
    // scoring hook uses — see `_dayInMillis`'s doc comment. Absent (or a
    // bucket with no matching entry, e.g. before the first rescore lands
    // for QSOs just logged) just means that header shows no score badges.
    final scoresByDay = <int, Map<String, dynamic>?>{
      for (final section in widget.daySections)
        if (section['day'] is num) (section['day'] as num).toInt(): section['scores'] as Map<String, dynamic>?,
    };

    /// A row of the log, by its [chronologicalIndex] in [qsos] — or, with
    /// [other] set, of [QsoList.otherQsos]: dated rather than timed, and inert.
    Widget buildRowContent(BuildContext context, int chronologicalIndex, _ColumnPlan plan, {bool other = false}) {
      final qso = (other ? others : qsos)[chronologicalIndex];
      final _QsoListMetrics(:numberWidth, :callsignWidth, :dxStateWidth, :freqWidth, :rstWidth, :exchangeWidth, :sentWidth, :hzDigits) = other
          ? otherMetrics!
          : metrics;

      if (qso.isEvent) {
        // Operation segment markers keep their centered-label treatment;
        // every other event kind (note/todo/solar/weather — the annotation
        // commands, ham2k/halo-dist#64) renders as a yellow annotation
        // row in the timeline, following app-polo's QSOList dispatch.
        final kind = qso.eventKind;
        // `pause` and `restart` belong here with the rest of them: stepping
        // away from an operation and reopening it are markers in its
        // timeline, not annotations somebody attached to it, and rendering
        // them yellow would put them in the wrong family of rows entirely.
        if (kind == 'start' || kind == 'break' || kind == 'end' || kind == 'stop' || kind == 'pause' || kind == 'restart') {
          return EventRow(
            qso: qso,
            label: operationMarkerLabel(
              qso,
              previousAtMillis: (other ? otherMetrics! : metrics).restartedFrom[qso.uuid],
              finished: (other ? otherMetrics! : metrics).finishedWith[qso.uuid],
            ),
            selected: qso.uuid == selectedUuid,
            onTap: () => (onSelectEvent ?? onSelect)(qso),
            leadingWidth: plan.showNumbers ? numberWidth + _columnGap : 0,
          );
        }
        return AnnotationRow(
          qso: qso,
          selected: qso.uuid == selectedUuid,
          onTap: () => (onSelectEvent ?? onSelect)(qso),
          leadingWidth: plan.showNumbers ? numberWidth + _columnGap : 0,
        );
      }

      final number = other ? 0 : numbers[chronologicalIndex];
      final timeLabel = other ? _utcDateLabel(qso.startAt) : _utcTimeLabel(qso.startAt);
      final selected = qso.uuid == selectedUuid;
      final highlighted = !selected && qso.uuid == highlightedUuid;

      // Selected treatment matches app-polo's QSOList: secondaryContainer
      // fill with a secondary top/bottom border accent, text tinted
      // toward onSecondaryContainer so it doesn't wash out.
      var rowMono = selected ? mono.copyWith(color: theme.colorScheme.onSecondaryContainer) : mono;
      var rowMonoDim = selected ? monoDim.copyWith(color: theme.colorScheme.onSecondaryContainer.withValues(alpha: 0.75)) : monoDim;
      var rowCall = selected ? callStyle.copyWith(color: theme.colorScheme.onSecondaryContainer) : callStyle;
      // A call logged with a `?` scores nothing until it is completed, and
      // the list is where the operator goes looking for the ones to fix — so
      // it stands out in the theme's orange even when selected.
      if (qso.hasIncompleteCall) rowCall = rowCall.copyWith(color: theme.colorScheme.tertiary);
      // Deleted QSOs only ever show up here when the "show deleted QSOs"
      // menu toggle is on — struck-through and faded so they read as
      // gone without disappearing from the timeline.
      if (qso.deleted) {
        rowMono = rowMono.copyWith(color: rowMono.color?.withValues(alpha: 0.5), decoration: TextDecoration.lineThrough);
        rowMonoDim = rowMonoDim.copyWith(color: rowMonoDim.color?.withValues(alpha: 0.5), decoration: TextDecoration.lineThrough);
        rowCall = rowCall.copyWith(color: rowCall.color?.withValues(alpha: 0.5), decoration: TextDecoration.lineThrough);
      }
      // The name is the one proportional column: Roboto rather than the
      // mono the data columns line up in, since it never needs to align
      // digit-for-digit with the row above, in the same dim gray as the
      // time and RST. Its size is the row's base size (never smaller): the
      // row height is measured against bodyMedium, so this stays inside it.
      final rowNameDim = theme.textTheme.bodyMedium!.copyWith(fontSize: _rowMonoFontSize, color: rowMonoDim.color, decoration: rowMonoDim.decoration);
      // Time and a bare band: the dim gray at the 80% a looked-up name and
      // state paint at, so the only full-strength text in a row is what it
      // is scanned by — the callsign, and the frequency when there is one.
      final rowMonoFaint = rowMonoDim.copyWith(color: rowMonoDim.color?.withValues(alpha: (rowMonoDim.color?.a ?? 1.0) * 0.8));

      // DX/State column — see _dxStateContentFor's doc for the flag-vs-state
      // rule, shared with the list-wide width precompute above. Emoji use a
      // proportional font per the issue ("emoji and name...use a
      // proportional font"), so this deliberately doesn't use
      // rowMono/rowMonoDim for the flag case — see theme.dart's emojiStyle
      // for why it also needs an explicit fontFamily.
      final dxState = _dxStateContentFor(qso, ourEntityPrefix, dxFlags);
      Widget? dxStateField;
      if (dxState != null) {
        dxStateField = dxState.isFlag ? flagGlyph(dxState.text, shadows: glyphGlow(theme)) : Text(dxState.text, style: rowMonoDim);
        // Values coming from the callsign guess rather than an entered field
        // paint a touch fainter (80%) so guessed-but-unconfirmed reads as
        // such — the flag is an emoji, whose color the text style can't
        // fade, so the dimming is applied as an Opacity here instead of via
        // the text color.
        if (dxState.guessed) dxStateField = Opacity(opacity: 0.8, child: dxStateField);
      }

      // Frequency bolded-MHz/regular-kHz/smaller-Hz, dot-separated; falls
      // back to the band when the QSO has no frequency at all, and to
      // [_noBandLabel] when it has neither.
      final freqKHz = qso.freq;
      // Red whenever the contact has no band — nothing recorded at all, or a
      // frequency that falls outside every ham band. The stored band is not
      // consulted for a QSO that has a frequency: the frequency is what the
      // column shows, so a band field disagreeing with it must not vouch for
      // what's on screen.
      final bandKnown = freqKHz != null ? bandForFrequency(freqKHz) != null : qso.band != null;
      // Carries the row's own alpha across, so a deleted QSO's bad band
      // stays faded rather than snapping back to full strength.
      final freqStyle = bandKnown ? rowMono : rowMono.copyWith(color: theme.colorScheme.error.withValues(alpha: rowMono.color?.a ?? 1.0));
      final Widget freqField;
      // Right-aligned within the column's fixed width, so the kHz digits of
      // a 7 MHz row sit under those of a 14 MHz row, band-only rows included.
      if (freqKHz == null) {
        freqField = Text(qso.band ?? _noBandLabel, style: bandKnown ? rowMonoFaint : freqStyle, textAlign: TextAlign.right);
      } else {
        final parts = freqDisplayParts(freqKHz, hzDigits: hzDigits);
        freqField = Row(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            // Below 1 MHz there is no thousands group at all: 630m sits at
            // 472 kHz, and drawing the parts unconditionally would show
            // `0.472` — a reading that is not a number anyone writes.
            if (int.parse(parts.mhz) > 0) ...[
              Text(
                // Whole MHz, ungrouped past a GHz the way [fmtFreq] writes it
                // (`1296.000`), and never through `formatNumber`: intl also
                // translates the DIGITS into the locale's own script, and the
                // kHz and Hz parts beside this one are plain ASCII — so on fa
                // the reading would come out half in Eastern Arabic numerals
                // and half not.
                parts.mhz,
                style: freqStyle.copyWith(fontWeight: FontWeight.w700),
              ),
              // The row is a kHz reading, like the spots panel and the radio
              // controls — so this is a thousands mark and the one below is a
              // decimal point, both [frequencyMark].
              Text(frequencyMark, style: freqStyle),
              Text(parts.khz, style: freqStyle),
            ] else
              Text(
                // Unpadded: `khz` is zero-filled to three digits so it can
                // follow a thousands mark, and nothing precedes it here.
                int.parse(parts.khz).toString(),
                style: freqStyle.copyWith(fontWeight: FontWeight.w700),
              ),
            if (parts.hz != null) ...[
              Text(frequencyMark, style: freqStyle),
              Text(parts.hz!, style: freqStyle.copyWith(fontSize: (freqStyle.fontSize ?? 14) * 0.8)),
            ],
          ],
        );
      }

      // One icon per distinct ref type, "×N" appended when the QSO carries
      // more than one of that type — see [qsoRefCountsByType], which the width
      // budget uses to reserve this column.
      final refCountsByType = qsoRefCountsByType(qso, activityControls);

      // #236: stable id for agent/browser tooling — per-callsign so a specific
      // logged QSO's row is targetable.
      return semanticId(
        // Apart from the log's rows, whose ids tooling expects to be unique
        // per call.
        other ? 'qso.otherRow.${qso.theirCall}' : 'qso.row.${qso.theirCall}',
        Container(
          // foregroundDecoration paints over the already-laid-out child
          // instead of insetting it (unlike Container's `decoration`,
          // which turns a BoxDecoration's border into padding) — the
          // selected-row accent border can't add any height on top of the
          // hairline row/divider spacing the issue calls for.
          foregroundDecoration: BoxDecoration(
            border: selected || highlighted ? Border.symmetric(horizontal: BorderSide(color: theme.colorScheme.secondary, width: 3)) : null,
          ),
          child: Material(
            color: selected
                ? theme.colorScheme.secondaryContainer
                : highlighted
                ? Color.alphaBlend(theme.colorScheme.secondaryContainer.withValues(alpha: 0.4), theme.colorScheme.surface)
                : theme.colorScheme.surface,
            child: InkWell(
              onTap: other ? null : () => onSelect(qso),
              mouseCursor: other ? MouseCursor.defer : SystemMouseCursors.click,
              child: Padding(
                padding: PaneSafeArea.symmetricOf(context, horizontal: Space.lg, vertical: _rowPaddingV(LayoutDensity.metricsOf(context))),
                child: Row(
                  children: [
                    if (plan.showNumbers) ...[
                      SizedBox(
                        width: numberWidth,
                        child: Text(
                          qso.deleted ? '' : formatNumber(number),
                          style: rowMonoDim,
                          textAlign: TextAlign.right,
                          // [numberWidth] is measured to fit exactly, but every
                          // row sits in a fixed-height sliver slot (HALO-258),
                          // which can't grow to absorb a wrapped second line —
                          // forcing one line trades a rounding-error's worth of
                          // horizontal clipping for that, which is far less
                          // visible.
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.clip,
                        ),
                      ),
                      const SizedBox(width: _columnGap),
                    ],
                    Text(timeLabel, style: rowMonoFaint),
                    const SizedBox(width: _columnGap),
                    // Fixed width so an empty freq/band still holds the column
                    // open and the columns after it stay aligned (#354).
                    SizedBox(width: freqWidth, child: freqField),
                    const SizedBox(width: _columnGap),
                    if (plan.showMode) ...[
                      SizedBox(
                        width: _modeWidth,
                        child: Text(
                          displayMode(qso.mode, freqKHz: freqKHz, band: qso.band) ?? '',
                          // Same alpha-preserving error color as the frequency
                          // above: a sideband the band doesn't run is the one
                          // thing [displayMode] spells out, and it is spelled
                          // out to be noticed.
                          style: isUnexpectedSideband(qso.mode, freqKHz: freqKHz, band: qso.band)
                              ? rowMonoDim.copyWith(color: theme.colorScheme.error.withValues(alpha: rowMonoDim.color?.a ?? 1.0))
                              : rowMonoDim,
                        ),
                      ),
                      const SizedBox(width: _columnGap),
                    ],
                    // The callsign never truncates; the name absorbs the squeeze.
                    SizedBox(
                      width: callsignWidth,
                      child: Text(qso.theirCall, style: rowCall),
                    ),
                    const SizedBox(width: _columnGap),
                    // Fixed-width, like callsign/number above — reserved
                    // whenever ANY row in the list has a flag/state to show,
                    // even on rows with neither, so Name always starts at the
                    // same x position (ham2k/halo-dist#186).
                    if (plan.showDxState) ...[SizedBox(width: dxStateWidth, child: dxStateField), const SizedBox(width: _columnGap)],
                    Expanded(
                      // A guessed name paints at 80% too (see the DX/state note).
                      child: Opacity(
                        opacity: qso.theirFieldIsGuessed('name') ? 0.8 : 1.0,
                        child: condenseToFit(
                          text: [if (qso.theirNoteEmoji case final emoji? when emoji.isNotEmpty) emoji, qso.theirName ?? ''].join(' '),
                          style: rowNameDim,
                          builder: (nameStyle) => Text.rich(
                            TextSpan(
                              children: [
                                // A noted station leads with its marker.
                                if (qso.theirNoteEmoji case final emoji? when emoji.isNotEmpty) ...[
                                  flagSpan(emoji, style: rowNameDim, shadows: glyphGlow(theme)),
                                  const TextSpan(text: ' '),
                                ],
                                TextSpan(text: qso.theirName ?? ''),
                              ],
                            ),
                            style: nameStyle,
                            // The mono columns' line box, not Roboto's shorter one:
                            // the row centres every column, and centred in its
                            // own box the name's baseline sits visibly above
                            // theirs. Built from the style those columns
                            // actually resolve to — the ambient line height
                            // included, which a bare Roboto Mono strut misses by
                            // a fraction of a point. Not baseline alignment on
                            // the row, which lets a flag emoji's taller ascent
                            // push the whole row down.
                            strutStyle: StrutStyle.fromTextStyle(DefaultTextStyle.of(context).style.merge(rowMono), forceStrutHeight: true),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                    if (plan.showRefs && (refCountsByType.isNotEmpty || qso.serialConflict || qso.hasNotes)) ...[
                      const SizedBox(width: _columnGap),
                      QsoRowBadges(qso: qso, refCounts: refCountsByType, activityControls: activityControls, dimStyle: rowMonoDim),
                    ],
                    if (plan.showRst)
                      SizedBox(
                        width: rstWidth,
                        child: Text(
                          widget.switchSentRcvd ? '${qso.receivedRST ?? ''} ${qso.sentRST ?? ''}' : '${qso.sentRST ?? ''} ${qso.receivedRST ?? ''}',
                          style: rowMonoDim,
                          textAlign: TextAlign.right,
                        ),
                      ),
                    // The exchanges, after the signal reports, each in a
                    // column of its own and in the RST cell's order, so a
                    // serial contest shows the number that went out beside
                    // the one that came back. Each is reserved list-wide only
                    // when some QSO carries one, so it costs no space in the
                    // common (RST-only) case.
                    for (final column in widget.switchSentRcvd ? const [_Column.exchange, _Column.sent] : const [_Column.sent, _Column.exchange])
                      if (column == _Column.sent && plan.showSent) ...[
                        const SizedBox(width: _columnGap),
                        SizedBox(
                          width: sentWidth,
                          child: Text(_sentExchange(qso), style: rowMonoDim),
                        ),
                      ] else if (column == _Column.exchange && plan.showExchange) ...[
                        const SizedBox(width: _columnGap),
                        SizedBox(
                          width: exchangeWidth,
                          child: Opacity(
                            opacity: qso.theirFieldIsGuessed('exchange') ? 0.8 : 1.0,
                            child: Text(
                              qso.theirExchange ?? '',
                              // A `?` is a part of their exchange logged as not
                              // copied, past a scorer that asked for it: orange
                              // like an incomplete call, for the same reason.
                              style: (qso.theirExchange ?? '').contains('?')
                                  ? rowMonoDim.copyWith(color: theme.colorScheme.tertiary.withValues(alpha: rowMonoDim.color?.a ?? 1.0))
                                  : rowMonoDim,
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ),
                      ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    /// The selected row carries [_selectedRowKey], so [_revealSelected] has
    /// something to measure; every other row is built exactly as before.
    ///
    /// Rows are built lazily, during layout rather than here, so attaching the
    /// key is also the moment we learn the row exists at all — recorded in
    /// [_keyedRowUuid], which `build` cleared on the way past.
    Widget buildRow(BuildContext context, int chronologicalIndex, _ColumnPlan plan) {
      final row = buildRowContent(context, chronologicalIndex, plan);
      if (qsos[chronologicalIndex].uuid != revealedUuid) return row;
      _keyedRowUuid = revealedUuid;
      return KeyedSubtree(key: _selectedRowKey, child: row);
    }

    // Time, freq and callsign, with the gaps they carry — the columns a row
    // is not allowed to drop, so the narrowest a row can honestly be. The
    // list refuses to lay out below this (see the LayoutBuilder), which is
    // what keeps a Row from ever being handed less than it needs.
    //
    // Carries [_fitSlack]: every width here is a text MEASUREMENT, and the
    // layout that follows it rounds independently, so the two need not agree
    // to the pixel. Budgeting to the exact measurement leaves a row one
    // rounding difference away from overflowing by a fraction of a pixel —
    // still a logged error.
    //
    // The other contacts' rows lead with a date, and are sized by their own
    // pass.
    double mandatoryWidthOf(_QsoListMetrics m, String timeSample) =>
        textWidth(context, timeSample, monoDim) + _columnGap + m.freqWidth + _columnGap + m.callsignWidth + _columnGap + _fitSlack;
    final mandatoryWidth = mandatoryWidthOf(metrics, _timeLabelSample);
    final otherMandatoryWidth = otherMetrics == null ? 0.0 : mandatoryWidthOf(otherMetrics, _dateLabelSample);

    // What each optional column costs, INCLUDING the [_columnGap] it brings
    // with it, and whether it has earned its place on content at all (#354,
    // ham2k/halo-dist#186 decide that part).
    //
    // ORDER IS THE PRIORITY: the first entry is the last column given up.
    // It is a list, not the argument order of a constructor, precisely so
    // that reordering it is a deliberate act rather than something a tidy-up
    // can do by accident.
    List<({_Column id, bool earned, double width})> columnsOf(_QsoListMetrics m, {required bool numbered}) => [
      (id: _Column.numbers, earned: numbered, width: m.numberWidth + _columnGap),
      (id: _Column.dxState, earned: m.dxStateWidth > 0, width: m.dxStateWidth + _columnGap),
      (id: _Column.mode, earned: m.usesMultipleModes, width: _modeWidth + _columnGap),
      (id: _Column.rst, earned: showRSTFields, width: m.rstWidth),
      // A reference or a duplicate serial is logged data and outranks the
      // exchange; a notes marker only says the edit pane holds more, so a
      // column of nothing else yields to it. Without the split, one note in
      // a contest log costs every row its exchange in a narrow pane.
      if (!m.refsAreNotesOnly) (id: _Column.refs, earned: m.refsWidth > 0, width: m.refsWidth),
      (id: _Column.exchange, earned: m.exchangeWidth > 0, width: m.exchangeWidth + _columnGap),
      // Ours is the operator's own record, which the logging row keeps
      // counting: the first of the two to give up.
      (id: _Column.sent, earned: m.sentWidth > 0, width: m.sentWidth + _columnGap),
      if (m.refsAreNotesOnly) (id: _Column.refs, earned: m.refsWidth > 0, width: m.refsWidth),
    ];

    /// Keeps the optional columns that still fit, best-earned first. The
    /// running total is what the [Row] will actually lay out, so a column
    /// that survives here is one the row has room to draw.
    /// [other] plans the other contacts' rows.
    _ColumnPlan planFor(double available, {bool other = false}) {
      var used = other ? otherMandatoryWidth : mandatoryWidth;
      final shown = <_Column>{};
      for (final column in other ? columnsOf(otherMetrics!, numbered: false) : columnsOf(metrics, numbered: showQsoNumbers)) {
        if (!column.earned) continue;
        if (used + column.width > available) continue;
        used += column.width;
        shown.add(column.id);
      }
      return _ColumnPlan(shown);
    }

    return ClipRect(
      // Rows lay out fixed-width columns sized from the longest value seen
      // across the whole list, not from the pane's actual width, so a narrow
      // split or a long callsign/exchange can overflow a row horizontally.
      // The CustomScrollView's own viewport only clips when it judges itself
      // to have vertical overflow, so a short list with room to spare lets
      // that horizontal overflow paint straight past the pane into whatever
      // sits next to it — this ClipRect contains it unconditionally instead.
      // [planFor] keeps rows inside the pane in the first place; this stays
      // as the backstop for the residue (a ref badge wider than its estimate)
      // and for a pane narrower than [minWidth] below.
      child: LayoutBuilder(
        builder: (context, constraints) {
          final padding = PaneSafeArea.symmetricOf(context, horizontal: 12);
          // Below this the list has nothing left to drop — time, freq and
          // callsign are what a log row means. So it stops shrinking and lays
          // out at its minimum instead, letting the ClipRect above trim the
          // right edge: rows that are cut off but internally consistent, rather
          // than rows whose columns overflow and land on top of each other.
          final minWidth = (otherMandatoryWidth > mandatoryWidth ? otherMandatoryWidth : mandatoryWidth) + padding.horizontal;
          final width = constraints.maxWidth < minWidth ? minWidth : constraints.maxWidth;
          // Each section plans against the width it is actually seen at: the
          // log's own minimum, not the section's wider one, so a column the
          // pane cannot show never pushes the log's callsign out of it.
          final logWidth = constraints.maxWidth < mandatoryWidth + padding.horizontal ? mandatoryWidth + padding.horizontal : constraints.maxWidth;
          final plan = planFor(logWidth - padding.horizontal);
          final otherPlan = otherMetrics == null ? null : planFor(width - padding.horizontal, other: true);
          // Blank list background between the log and the section.
          final otherSection = [
            if (otherPlan != null) ...[
              SliverToBoxAdapter(child: SizedBox(height: _otherQsosGapRows * rowExtent)),
              // A group of its own, so the header pins over its own rows only.
              SliverMainAxisGroup(
                slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: _DayHeaderDelegate(
                      extent: headerExtent,
                      child: _OtherQsosHeaderRow(label: widget.otherQsosLabel ?? ''),
                    ),
                  ),
                  SliverFixedExtentList(
                    itemExtent: rowExtent,
                    delegate: SliverChildBuilderDelegate((context, i) {
                      final index = widget.newestFirst ? others.length - 1 - i : i;
                      return _RowDivider(draw: i < others.length - 1, child: buildRowContent(context, index, otherPlan, other: true));
                    }, childCount: others.length),
                  ),
                ],
              ),
            ],
          ];
          // Groups each day's header with its own rows so Flutter's sliver
          // protocol coordinates pinning *between* groups — without this,
          // sibling `SliverPersistentHeader`s pin independently of each
          // other and a short day's header never gets pushed off by the
          // next day's, so both stay stuck on screen at once instead of
          // only the current day's header showing. Keyed by its day, so the
          // window moving or a find narrowing the list keeps each day's
          // group rather than handing it to whichever day now sits there.
          Widget dayGroup(int g) => SliverMainAxisGroup(
            key: ValueKey(dayKeys[g]),
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _DayHeaderDelegate(
                  extent: headerExtent,
                  child: DayHeaderRow(
                    dayMillis: dayKeys[g],
                    count: dayGroups[g].where((i) => qsos[i].isRealContact).length,
                    scores: scoresByDay[dayKeys[g]],
                    onTap: widget.onTapDayHeader,
                  ),
                ),
              ),
              // Fixed extent, not a plain SliverList: it gives
              // RenderSliverFixedExtentList's maxScrollExtent as
              // itemExtent * childCount, an O(1) computation —
              // instead of the O(n) layout walk a variable-extent
              // sliver needs to find where the list ends, which is
              // what made jumping to the newest QSO in a large
              // operation block the UI thread for up to 1.5s
              // (HALO-258). Every row is forced into this exact
              // height regardless of kind — see EventRow's and
              // AnnotationRow's padding, matched to the ordinary
              // row's for exactly this reason.
              SliverFixedExtentList(
                itemExtent: rowExtent,
                delegate: SliverChildBuilderDelegate((context, i) {
                  final group = dayGroups[g];
                  final index = group[widget.newestFirst ? group.length - 1 - i : i];
                  return _RowDivider(
                    // The last row of a day already meets the
                    // next day's pinned header — a divider there
                    // would just be a hairline under the header,
                    // not between two rows. A selected row paints
                    // its own accent border on the same edge
                    // (buildRow, above) — the divider would paint
                    // over it, since foreground decorations paint
                    // in child-to-ancestor order.
                    draw: i < group.length - 1 && qsos[index].uuid != selectedUuid && qsos[index].uuid != highlightedUuid,
                    child: buildRow(context, index, plan),
                  );
                }, childCount: dayGroups[g].length),
              ),
            ],
          );
          // Each day group's extent in display order, and which to build ([DayRun]).
          final order = widget.newestFirst ? [for (var d = dayGroups.length - 1; d >= 0; d--) d] : [for (var d = 0; d < dayGroups.length; d++) d];
          final extents = [for (final g in order) headerExtent + dayGroups[g].length * rowExtent];
          final runs = layDayWindow(extents, constraints.maxHeight, others.isEmpty ? 0 : (_otherQsosGapRows + others.length) * rowExtent + headerExtent);
          return OverflowBox(
            alignment: Alignment.topLeft,
            minWidth: width,
            maxWidth: width,
            child: Container(
              // Shows through wherever the list doesn't reach (e.g. below the
              // newest row when there are few QSOs) — rows themselves stay opaque
              // on the normal surface color below.
              color: theme.colorScheme.surfaceContainerHighest,
              child: NotificationListener<ScrollNotification>(
                onNotification: _onScrollNotification,
                child: NotificationListener<ScrollMetricsNotification>(
                  onNotification: _onScrollMetricsNotification,
                  child: CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      if (qsos.isEmpty) _noLogQsos(context, headerExtent: headerExtent, rowExtent: rowExtent),
                      for (final run in runs)
                        if (!run.built)
                          SliverToBoxAdapter(
                            key: ValueKey(('gap', dayKeys[order[run.first]])),
                            child: SizedBox(height: run.extent),
                          )
                        else
                          for (var k = run.first; k < run.first + run.count; k++) dayGroup(order[k]),
                      ...otherSection,
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// The Sent column's text: the serial we sent, where the contest's ref on
/// [qso] carries one (`ourSerial`, the same field message templates read),
/// else what the contest stored as our exchange (`our.exchange`). The serial
/// alone, not the rest of the exchange: everything else in it is the same on
/// every row, and repeated down the column it only pushes the rest aside.
String _sentExchange(Qso qso) {
  for (final ref in qso.refs) {
    switch (ref['ourSerial']) {
      case final num serial:
        return serial.toString();
      case final String serial when serial.trim().isNotEmpty:
        return serial.trim();
    }
  }
  return qso.ourExchange ?? '';
}

/// Draws the hairline between [QsoList] rows as [child]'s own bottom edge
/// instead of a separate list item — every row sits in a fixed-height sliver
/// slot (HALO-258), which can't alternate a shorter divider slot in between
/// the way `ListView.separated` does.
class _RowDivider extends StatelessWidget {
  final Widget child;

  /// False for the last row of a day (meets the pinned header, not another
  /// row) and for the selected row (its own accent border, painted by
  /// [buildRow], already marks that edge — this would paint over it, since
  /// foreground decorations paint in child-to-ancestor order).
  final bool draw;

  const _RowDivider({required this.child, required this.draw});

  @override
  Widget build(BuildContext context) {
    if (!draw) return child;
    return DecoratedBox(
      // foreground: the row's own Material background is opaque and fills
      // this whole box, so a background-position border would paint
      // underneath it and never show.
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        // What a plain `Divider` resolves its own color to — matching it
        // here since this replaces one (see class doc).
        border: Border(bottom: BorderSide(width: 1, color: DividerTheme.of(context).color ?? Theme.of(context).dividerColor)),
      ),
      child: child,
    );
  }
}
