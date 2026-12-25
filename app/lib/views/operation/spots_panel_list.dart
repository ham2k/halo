// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'spots_panel.dart';

mixin _SpotsList on State<SpotsPanel> {
  Future<void> _pullRefresh();
  bool get _loading;
  String? get _error;
  Map<String, SpotCallInfo> get _callNotes;
  bool get _localSpotsOn;
  SpotsFilterState get _filterState;
  String get _sortBy;
  Set<String> get _ourBaseCalls;
  ({bool worked, bool isSelf, Set<String> notices}) _flagsFor(Map<String, dynamic> spot);
  Set<String> _newRefsFor(Map<String, dynamic> spot, Set<String> notices);
  Set<String> _unconfirmedRefsFor(Map<String, dynamic> spot);
  List<SpotIcon> _iconsFor(Map<String, dynamic> spot, Set<String> notices);
  SpotMarking? _markingFor(Map<String, dynamic> spot);
  String? _noteEmojiOf(Map<String, dynamic> spot);
  ScrollController get _scrollController;
  GlobalKey get _currentRowKey;
  GlobalKey get _calibrationKey;
  LayoutMetrics get _metrics;
  SpotRevealState get _reveal;
  SpotWorkedOverrides get _workedOverrides;
  _SlideGroup get _slideGroup;

  /// Renders [rawSections] ([_sectionsOf]) as the scrollable list — split
  /// out of `build()` just for readability.
  Widget _buildSpotsList(BuildContext context, _SpotSections rawSections) {
    final t = context.t;
    final theme = Theme.of(context);
    final sections = [
      for (final section in rawSections)
        (key: section.key, label: '${_sectionLabel(t, section.key)} - ${t.operation.spots.spotsCount(count: section.spots.length)}', spots: section.spots),
    ];
    // Same adaptive Hz-digit rule as qso_list.dart's DayHeaderRow/QSO rows —
    // computed across every currently-visible spot, not per-tile, so every
    // tile's Hz segment (if any) lines up at the same width.
    final visibleSpots = [for (final section in rawSections) ...section.spots];
    final hzDigits = hzDigitsNeeded(visibleSpots.map(_freqOf));
    // The left column is only as wide as the widest frequency (and mode)
    // actually on screen — HF-only spots pack tighter than the fixed width
    // the widest microwave frequency would need. Shared across tiles so their
    // right-aligned frequencies still line up.
    final leftWidth = _spotLeftColumnWidth(context, visibleSpots, hzDigits);

    final currentCall = widget.callInfo?.call.toUpperCase();
    final tokens = HaloTokens.fromTheme(theme);
    final highlight = widget.callInfo == null ? null : currentQsoHighlight(tokens, editing: widget.callInfo!.isEditing);
    final submit = LoggingColors.fromTokens(tokens, editing: false);
    _reveal.locate([for (final section in sections) section.spots], currentCall, declaredHeightOf: _spotRowHeightOf);
    // The height every section header is FORCED into, and the same figure
    // [SpotRevealState.locate] counts a header as — a pinned sliver states its
    // extent before its child is laid out, so the two cannot be allowed to
    // disagree.
    final headerExtent = _reveal.sectionHeaderExtent;
    // Registered before the reveal's own callback so it runs first: a reveal
    // armed this frame is then measured against a scale learned from this
    // frame, rather than spending its one arm on the previous one's.
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal.calibrate());
    _reveal.arm(currentCall);
    final rowKeys = _rowKeysOf(sections);

    return RefreshIndicator(
      // Explicit, unlike every other spinner in the app: RefreshIndicator
      // resolves `color ?? colorScheme.primary` directly and never consults
      // ProgressIndicatorTheme, so it is the one progress affordance the
      // theme cannot reach.
      color: HaloTokens.of(context)['accent'],
      onRefresh: _pullRefresh,
      // `sections`, not `filtered`: a pinned self spot must survive filters
      // that empty the rest of the board — that is when it is needed.
      child: sections.isEmpty
          // While the initial fetch is still in flight (see the progress bar
          // above), "no spots" would be misleading — none have loaded yet,
          // not necessarily none exist (matches activities_view_sections.dart's
          // own loading/empty-message split).
          ? (_loading
                ? const SizedBox.shrink()
                : ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(Space.xxl),
                        child: Center(
                          // Without assistance only the station's own spots
                          // can show, and no filter brings others in: what
                          // can is the operator spotting, with Local Spots.
                          child: Text(
                            widget.operation.assistance
                                // Only with nothing kept to show: a failed
                                // fetch leaves the spots already in place.
                                ? (_error != null ? t.operation.spots.error(error: _error!) : t.operation.spots.empty)
                                : _localSpotsOn
                                ? t.operation.spots.disabledNoLocal
                                : t.operation.spots.disabledLocalOff,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ],
                  ))
          // Scrolling deliberately leaves an open row open: the operator
          // peeking at one spot's action while scanning the rest of the board
          // is reading, not abandoning the peek, and a row that snapped shut
          // under the scroll took its suggestion out of the logging fields
          // with it.
          : CustomScrollView(
              controller: _scrollController,
              // A controller turns off the always-scrollable default the
              // empty-board ListView above gets, and a board short enough to
              // fit would then ignore the pull a longer one takes.
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                // Each section's header is grouped with its OWN rows, not
                // listed as a sibling sliver: pinning is coordinated within a
                // group, so a short section's header is pushed off by the next
                // section's instead of both staying stuck at the top at once.
                for (final (sectionIndex, section) in sections.indexed)
                  SliverMainAxisGroup(
                    slivers: [
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _SpotsSectionHeaderDelegate(label: section.label, extent: headerExtent),
                      ),
                      _SpotsSectionList(
                        section: section.key,
                        delegate: SliverChildListDelegate([
                          for (final (index, spot) in section.spots.indexed)
                            if (_flagsFor(spot) case final flags)
                              if (_workedOverrides.isWorked(spot, scored: flags.worked) case final worked)
                                // The SAME predicate the pinned section is built from,
                                // so a row under "Your Spots" can never fall through to
                                // the suggest/log affordances — and vice versa.
                                if (spotIsSelfOnly(spot, ourBaseCalls: _ourBaseCalls) case final selfOnly)
                                  // The slide wraps the tile rather than living inside it,
                                  // and carries a key of its OWN that never changes. The
                                  // tile's key does change — it takes `_currentRowKey` on
                                  // becoming the current QSO, which is exactly what a
                                  // slide causes — and a widget whose key changes has its
                                  // subtree discarded. A gesture in there dies mid-drag.
                                  _SlidableSpotRow(
                                    // Unique within the section — see [_rowKeysOf].
                                    key: ValueKey(rowKeys[sectionIndex][index]),
                                    group: _slideGroup,
                                    background: theme.colorScheme.surface,
                                    // Our own station is not a contact to log — no
                                    // slide-to-log on a row that is ours alone, same
                                    // reasoning as the tap below.
                                    leading: widget.onLogQso == null || selfOnly
                                        ? null
                                        : _SlideAction(
                                            icon: MdiIcons.upload,
                                            label: t.operation.spots.slideLogIt,
                                            // The logging area's own submit accent and
                                            // glyph, as it wears them for a new QSO: the
                                            // gesture ends in the act that button performs,
                                            // so it may not look like a different one.
                                            background: submit.accent,
                                            foreground: submit.onAccent,
                                            // The peek is SPENT here, not withdrawn (see
                                            // [_SlidableSpotRowState._fire]), so nothing
                                            // fires `onWithdrawn` on this path and the
                                            // call has to be given up by hand — otherwise
                                            // it stays this panel's peek for the session,
                                            // and meeting the same station again on
                                            // another band would silently reveal nothing.
                                            onPressed: () {
                                              _reveal.peekedCall = null;
                                              _logSpot(spot);
                                            },
                                            // Opening fills the logging fields with this
                                            // spot, so what the commit is about to log is
                                            // on screen before it is logged.
                                            onRevealed: widget.onSuggestQso == null
                                                ? null
                                                : () {
                                                    _reveal.peekedCall = _callOf(spot)?.toUpperCase();
                                                    widget.onSuggestQso!(suggestedQsoFromSpot(spot), reveal: false);
                                                  },
                                            // The fill lasts as long as the row is open —
                                            // a spot the operator dragged back or set
                                            // aside is not the station they are working,
                                            // and leaving it in the fields makes the next
                                            // Log a contact with whoever was slid last.
                                            // Scrolling is not one of those: it leaves the
                                            // row open, and so leaves the fill alone.
                                            // Unconditional, unlike the suggestion it
                                            // reports: [_reveal.peekedCall] is this panel's own
                                            // state, and hanging its clearing off an
                                            // optional callback would leave the peek
                                            // standing for good wherever that callback is
                                            // absent.
                                            onWithdrawn: () {
                                              // Only its own: dragging out through the
                                              // middle and back out the other side
                                              // withdraws before the incoming side
                                              // reveals, and a blind clear there would
                                              // drop the new peek.
                                              if (_reveal.peekedCall == _callOf(spot)?.toUpperCase()) _reveal.peekedCall = null;
                                              widget.onWithdrawSuggestion?.call(_callOf(spot));
                                            },
                                            onSettled: widget.onSuggestionSettled,
                                          ),
                                    // Always the reverse of what the row currently says, so
                                    // the gesture reads the same whether the row was dimmed
                                    // by scoring or by an earlier slide: undo puts a worked
                                    // spot back on the board, backspace takes a live one off
                                    // it. A row naming no operator has no verdict to
                                    // keep (SpotWorkedOverrides), and a slide there would
                                    // change nothing; a lone `!` takes a local one down.
                                    trailing: spotOperatorCalls(spot).isEmpty
                                        ? null
                                        : _SlideAction(
                                            icon: worked ? MdiIcons.undoVariant : MdiIcons.backspace,
                                            label: worked ? t.operation.spots.slideRestore : t.operation.spots.slideIgnore,
                                            background: theme.colorScheme.surfaceContainerHighest,
                                            foreground: theme.colorScheme.onSurface,
                                            onPressed: () => setState(() => _workedOverrides.toggle(spot, worked: worked)),
                                          ),
                                    child: _SpotTile(
                                      key: _reveal.isCurrentRow(sectionIndex, index)
                                          ? _currentRowKey
                                          : (sectionIndex == 0 && index == 0 ? _calibrationKey : null),
                                      spot: spot,
                                      noteEmoji: _noteEmojiOf(spot),
                                      hzDigits: hzDigits,
                                      leftWidth: leftWidth,
                                      sortByAge: _sortBy == 'time',
                                      icons: _iconsFor(spot, flags.notices),
                                      // A spot set aside by a slide dims like one scoring
                                      // calls worked, and a slide can equally put a scored
                                      // duplicate back on the board — but neither gesture
                                      // touches the strikethrough, which answers only
                                      // "is this call in the log" — see [SpotWorkedOverrides].
                                      worked: worked,
                                      logged: flags.worked,
                                      isSelf: flags.isSelf,
                                      notices: flags.notices,
                                      newRefs: _newRefsFor(spot, flags.notices),
                                      unconfirmedRefs: _unconfirmedRefsFor(spot),
                                      notes: _markingFor(spot)?.notes ?? const [],
                                      labelLine: _hasLabelLine(spot),
                                      highlight: spotIsCurrentQso(spot, currentCall: currentCall) ? highlight : _pickHighlightFor(theme, spot),
                                      // A spot that is ours alone suggests no QSO — there
                                      // is no one to work. Tapping it re-tunes instead:
                                      // the VFO goes back to the spotted state, which is
                                      // what the operator wants back after wandering off
                                      // to hunt.
                                      // Every tap closes whatever is open first: a tap is
                                      // the operator choosing a station outright, which
                                      // answers the question the open row was asking. The
                                      // close runs BEFORE the suggestion so the row's own
                                      // withdrawal cannot land on top of it.
                                      onTap: selfOnly
                                          ? _closingFirst(_retuneActionFor(spot))
                                          : widget.onSuggestQso == null
                                          ? null
                                          : _closingFirst(() => widget.onSuggestQso!(suggestedQsoFromSpot(spot))),
                                    ),
                                  ),
                        ]),
                      ),
                    ],
                  ),
              ],
            ),
    );
  }

  /// The sections the list lays the already-filtered [filtered] spots out
  /// in, top to bottom, per the current sort/group settings.
  ///
  /// [selfSpots] — our own station's spots, unfiltered (see
  /// [SpotsFilterState.summarize]) — pin above everything as their own
  /// section. `groupCallsWithNotes` prepends a "Calls of Note" section (spots
  /// whose callsign has a note, per `_callNotes`) ahead of everything else —
  /// those spots still also appear in their normal section below, same as
  /// app-polo's SpotsPanel.jsx (a pinned duplicate, not an exclusive move).
  /// `groupByBand` then decides band sections vs. one flat section; either
  /// way [filtered] is already sorted per `sortBy`, so that order is what
  /// shows within each band (or across the whole flat list).
  _SpotSections _sectionsOf(List<Map<String, dynamic>> filtered, List<Map<String, dynamic>> selfSpots) {
    final callsWithNotes = _filterState.groupCallsWithNotes
        ? {
            for (final entry in _callNotes.entries)
              if (entry.value.hasNote) entry.key,
          }
        : const <String>{};
    // The assistants' picks, strongest boost first and the list's own order
    // among equals.
    final boosted = [
      for (final spot in filtered)
        if (_markingFor(spot) case final marking? when marking.boost > 0) (spot: spot, boost: marking.boost),
    ];
    mergeSort(boosted, compare: (a, b) => b.boost.compareTo(a.boost));
    return sectionSpots(
      filtered,
      selfSpots: selfSpots,
      picks: [for (final pick in boosted) pick.spot],
      callsWithNotes: callsWithNotes,
      groupByBand: _filterState.groupByBand,
    );
  }

  /// Each row's list key, by section and then row: the section's key, the
  /// station, frequency, spot time and source, and `#2`, `#3`… on a repeat.
  ///
  /// Keyed on the SECTION's key, not its label: the label carries the
  /// section's spot count, so keying on it would change every row's key on
  /// any poll that adds or drops one spot — discarding the slide State of
  /// every row in the section, which is the failure [_SlidableSpotRow]'s key
  /// exists to prevent. The spot's own time separates two rows for one call
  /// on one frequency, which the merge passes allow when they are more than
  /// 30 minutes apart, and the source two rows reported by different
  /// sources, so a key follows its spot when its twin reorders or leaves. A
  /// repeat number follows only the row's place among identical twins.
  ///
  /// The repeat number is not optional: two rows sharing a key that move
  /// together (a new spot above them) are both handed the same slot by the
  /// sliver list, and the one it drops is never removed. A release build
  /// keeps that row in the list unplaced, one more on every poll, and
  /// [_RenderSpotsSectionList] then finds rows it cannot paint.
  List<List<String>> _rowKeysOf(List<({String key, String label, List<Map<String, dynamic>> spots})> sections) {
    final keys = <List<String>>[];
    for (final section in sections) {
      final seen = <String, int>{};
      keys.add([
        for (final spot in section.spots)
          if ('${section.key}|${_callOf(spot)}|${_freqOf(spot)}|${_timeOf(spot)}|${asSpotString(asSpotMap(spot['spot'])?['source'])}' case final key)
            if ((seen[key] = (seen[key] ?? 0) + 1) case final nth) nth == 1 ? key : '$key#$nth',
      ]);
    }
    return keys;
  }

  /// The headers and rows [sections] lay out, top to bottom: each as its
  /// section (and station, for a [row]), where it starts and how tall it is.
  /// Heights as [SpotRevealState] counts them, so a row that gains its second
  /// line moves the rows under it here as it does on screen.
  List<({String key, double top, double height, bool row})> _layoutOf(_SpotSections sections) {
    final scale = _reveal.rowHeightScale;
    final header = _reveal.sectionHeaderExtent;
    final layout = <({String key, double top, double height, bool row})>[];
    var y = 0.0;
    for (final section in sections) {
      layout.add((key: section.key, top: y, height: header, row: false));
      y += header;
      // A second row of one station on one frequency counted as such, or
      // the two would pass for one.
      final seen = <String, int>{};
      for (final spot in section.spots) {
        final height = _spotRowHeightOf(spot) * scale;
        final row = '${section.key}|${_rowKeyOf(spot)}';
        final nth = seen[row] = (seen[row] ?? 0) + 1;
        layout.add((key: nth == 1 ? row : '$row#$nth', top: y, height: height, row: true));
        y += height;
      }
    }
    return layout;
  }

  /// What [_SpotTile] paints for [spot], for the reveal's offset arithmetic.
  /// The note emoji is read from the same cache the tile draws it from, so a
  /// board whose note lookups have not landed yet is summed a few pixels short
  /// per noted row — which is what [SpotRevealState]'s measured correction is
  /// left to close.
  double _spotRowHeightOf(Map<String, dynamic> spot) =>
      spotRowHeightFor(metrics: _metrics, hasLabel: _hasLabelLine(spot), hasEmoji: _noteEmojiOf(spot) != null);

  /// Whether [spot]'s row draws its second line: it has a label, or an
  /// assistant's note or icon to put there. The one test the tile draws by
  /// and the reveal sums heights by.
  bool _hasLabelLine(Map<String, dynamic> spot) {
    if (_labelOf(spot) != null) return true;
    final marking = _markingFor(spot);
    return marking != null && (marking.notes.isNotEmpty || marking.icons.isNotEmpty);
  }

  /// The fill under a spot an assistant boosted: its mark's colour, faint, or
  /// the theme's primary where it names none; null for any other spot. Faint
  /// enough that the current QSO's own fill, which replaces it, still reads
  /// as the stronger.
  Color? _pickHighlightFor(ThemeData theme, Map<String, dynamic> spot) => switch (_markingFor(spot)) {
    final marking? when marking.boost > 0 => (resolveExtensionColor(marking.color) ?? theme.colorScheme.primary).withValues(alpha: 0.14),
    _ => null,
  };

  /// Slid right past the commit point, or its button pressed: hand the spot
  /// to the logging panel as the QSO to log. The panel does the logging —
  /// re-deriving RST, `our`, timestamps and the command path here would be a
  /// second implementation of the thing the operator can already see.
  void _logSpot(Map<String, dynamic> spot) {
    widget.onLogQso?.call(suggestedQsoFromSpot(spot));
  }

  /// Wraps a row's tap handler so it closes whatever row is currently open
  /// before it runs — and returns null for a row that has no handler, so a
  /// dead row stays dead rather than becoming tappable just to close another.
  VoidCallback? _closingFirst(VoidCallback? onTap) {
    if (onTap == null) return null;
    return () {
      _slideGroup.closeAll();
      onTap();
    };
  }

  /// The tap for a row that is ours alone, or null when the spot carries
  /// nothing restorable at all, or whoever is here may only look — a row must
  /// not accept a tap it cannot honor.
  VoidCallback? _retuneActionFor(Map<String, dynamic> spot) {
    if (widget.services.radio.viewOnly()) return null;
    if (_freqOf(spot) == null && _bandOf(spot) == null && _modeOf(spot) == null) return null;
    return () => _retuneToSelfSpot(spot);
  }

  /// Tapped a self row: put the VFO back in the state the spot announced —
  /// frequency (band follows it) and mode, everything the VFO holds, but
  /// nothing QSO-shaped. Through [RadioService.setVfo] like the `setVfo`
  /// command action, so CAT re-tunes a connected radio. A freq-less spot
  /// still restores what it can: its band (which clears the frequency,
  /// per setVfo's convention) and/or mode.
  ///
  /// The mode is uppercased for the same reason [spotCandidateQso] does
  /// (sources pass their API's casing through), and more than a display
  /// concern here: the VFO's mode persists and seeds every subsequently logged
  /// QSO. Absent stays null rather than `''`, which would clobber the VFO's
  /// mode where null leaves it alone.
  void _retuneToSelfSpot(Map<String, dynamic> spot) {
    final freq = _freqOf(spot);
    final mode = _modeOf(spot)?.toUpperCase();
    if (freq != null) {
      widget.services.radio.setVfo('vfoA', freq: freq, mode: mode);
    } else {
      widget.services.radio.setVfo('vfoA', band: _bandOf(spot), mode: mode);
    }
  }

  /// Maps a `sectionSpots` section key to its display label. The flat
  /// `'spots'` section reads as the actual band once the Band filter has
  /// narrowed to one — "All Spots" while filtered to a single band would
  /// misleadingly suggest the filter had no effect.
  String _sectionLabel(Translations t, String key) => switch (key) {
    'self' => t.operation.spots.yourSpots,
    'picks' => t.operation.spots.picks,
    'notes' => t.operation.spots.callsOfNote,
    'spots' => _filterState.isSingleBandFilter ? _filterState.bandFilter : t.operation.spots.allSpots,
    '?' => t.operation.spots.unknownBand,
    _ => key,
  };
}

/// One section's rows: a [SliverList] that settles its own leading rows when
/// its top is at or below the top of the viewport — see
/// [_RenderSpotsSectionList].
class _SpotsSectionList extends SliverList {
  /// The section's key, named in the report [_RenderSpotsSectionList] sends
  /// when it finds a row it cannot place.
  final String section;

  const _SpotsSectionList({required this.section, required super.delegate});

  @override
  RenderSliverList createRenderObject(BuildContext context) => _RenderSpotsSectionList(section: section, childManager: context as SliverMultiBoxAdaptorElement);

  @override
  void updateRenderObject(BuildContext context, _RenderSpotsSectionList renderObject) => renderObject.section = section;
}

/// A [RenderSliverList] that never asks the viewport for a scroll correction
/// while its scroll offset is zero.
///
/// A list keeps the rows it last laid out, at the offsets it measured them at.
/// When the board changes and the list is next laid out from further up — a
/// reveal or a scroll back to the top — it rebuilds the rows ahead of the ones
/// it kept, and if those come out taller than before, its first row would land
/// above zero. The stock list answers that with a scroll-offset correction and
/// fixes one leading row per answer. A section entirely below the viewport and
/// its cache extent is laid out with the same constraints on every retry, so
/// the framework skips its layout and hands the viewport the same correction
/// again, until the viewport hits its cycle limit. A release build passes that
/// limit silently and paints rows that were never laid out — a null-check in
/// `RenderSliverMultiBoxAdaptor.paint` on that frame and every repaint after.
///
/// At scroll offset zero there is nothing of this list above the viewport's
/// leading edge for a correction to keep in place, so the list lays itself out
/// again until its first row sits at zero. Each corrected pass brings one more
/// leading row in, so it takes at most as many passes as the section has rows.
/// For a section on screen this trades the stock list's choice on purpose: the
/// section's top stays put and the rows it kept move down by what the rebuilt
/// ones grew, rather than everything above the section scrolling up to keep
/// them still.
///
/// Exactly zero, not the stock list's own "near the start" test, which also
/// counts a top inside the cache extent above the viewport: there the content
/// above the leading edge is real and the correction is right, and a non-zero
/// offset moves with each correction, so the retry is not skipped.
///
/// A list can still end up holding rows it never placed: two rows sharing a
/// key leave one behind for good ([_SpotsList._rowKeysOf] keeps keys unique
/// for that reason), and the viewport can give up on a layout the list was
/// still correcting. So painting and hit testing check for one first. A list holding such a
/// row paints nothing and takes no taps on that frame, and asks for another
/// layout, which picks up the corrections where the last one stopped, up to
/// [_maxStrandedLayouts] in a row. Without the check, every repaint throws on
/// the unplaced row, and a hit test that throws drops the whole pointer
/// event, so no tap anywhere in the window lands. The first time a session
/// finds one, and again if a list stays stranded past the bound, it raises
/// the list's state, to find the path that leaves it.
class _RenderSpotsSectionList extends RenderSliverList {
  _RenderSpotsSectionList({required this.section, required super.childManager});

  String section;

  /// Whether a layout is asked for and has not run yet, so the paints and
  /// hit tests before it ask once between them.
  bool _relayoutAsked = false;

  /// Layouts asked for in a row without one placing every row.
  int _strandedLayouts = 0;

  /// How many layouts in a row a stranded list asks for. A list still
  /// stranded after that stops asking, so a trigger that recurs on every
  /// layout cannot keep frames running for good: the next layout anything
  /// else asks for (the spot ages, every second) tries again.
  static const _maxStrandedLayouts = 5;

  static bool _reported = false;
  static bool _reportedStuck = false;

  /// Lets a test see a report that an earlier test already used up.
  @visibleForTesting
  static void debugResetReports() {
    _reported = false;
    _reportedStuck = false;
  }

  @override
  void performLayout() {
    _relayoutAsked = false;
    super.performLayout();
    if (constraints.scrollOffset != 0) return;
    for (var pass = 0; pass < childManager.childCount && geometry!.scrollOffsetCorrection != null; pass++) {
      super.performLayout();
    }
  }

  /// How many of the rows this list holds have no position. Normally zero:
  /// a layout that finishes places every row it keeps.
  int get _unplacedRows {
    var unplaced = 0;
    for (var child = firstChild; child != null; child = childAfter(child)) {
      if (childScrollOffset(child) == null) unplaced++;
    }
    return unplaced;
  }

  /// True, after reporting and asking for another layout, when a row has no
  /// position.
  bool _stranded() {
    final unplaced = _unplacedRows;
    if (unplaced == 0) {
      _strandedLayouts = 0;
      return false;
    }
    if (!_reported) {
      _reported = true;
      _raise(_describe(unplaced));
    }
    if (_relayoutAsked) return true;
    if (_strandedLayouts >= _maxStrandedLayouts) {
      if (!_reportedStuck) {
        _reportedStuck = true;
        _raise('still after $_strandedLayouts layouts in a row; ${_describe(unplaced)}');
      }
    } else {
      _strandedLayouts++;
      _relayoutAsked = true;
      // Not now: layout cannot be marked dirty while painting or hit testing.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (attached) markNeedsLayout();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    }
    return true;
  }

  /// Through the framework's error hook rather than straight to the
  /// backend: a test or a debug run fails on it like any other error in
  /// painting, and a release build uploads it without a notice
  /// (`spot-rows-unplaced`).
  static void _raise(String detail) =>
      FlutterError.reportError(FlutterErrorDetails(exception: SpotRowsUnplaced(detail), stack: StackTrace.current, library: 'spots list'));

  String _describe(int unplaced) {
    final geometry = this.geometry;
    return 'section $section: $unplaced of ${childManager.childCount} rows unplaced, '
        'live ${firstChild == null ? 'none' : '${indexOf(firstChild!)}-${indexOf(lastChild!)}'}; '
        'scrollOffset ${constraints.scrollOffset}, precedingScrollExtent ${constraints.precedingScrollExtent}, '
        'remainingPaintExtent ${constraints.remainingPaintExtent}, viewport ${constraints.viewportMainAxisExtent}; '
        'correction ${geometry?.scrollOffsetCorrection}, scrollExtent ${geometry?.scrollExtent}, paintExtent ${geometry?.paintExtent}';
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_stranded()) return;
    super.paint(context, offset);
  }

  @override
  bool hitTestChildren(SliverHitTestResult result, {required double mainAxisPosition, required double crossAxisPosition}) {
    if (_stranded()) return false;
    return super.hitTestChildren(result, mainAxisPosition: mainAxisPosition, crossAxisPosition: crossAxisPosition);
  }

  /// Measuring a row ([RenderBox.localToGlobal], as the reveal does) asks for
  /// its transform outside painting: an unplaced row has none to give.
  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    if (childScrollOffset(child) == null) {
      transform.setZero();
    } else {
      super.applyPaintTransform(child, transform);
    }
  }
}

/// Pins a [_SpotsSectionHeader] to the top of the spots list while its own
/// section's rows scroll under it, the way `qso_list.dart` pins its day
/// headers.
class _SpotsSectionHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String label;

  /// Resolved by the caller: `minExtent`/`maxExtent` are asked for outside
  /// [build], where there is no context to read a metric from.
  final double extent;

  const _SpotsSectionHeaderDelegate({required this.label, required this.extent});

  @override
  double get minExtent => extent;

  @override
  double get maxExtent => extent;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) =>
      // Forced to exactly [extent]: a pinned header that paints taller than it
      // declared trips Flutter's "layoutExtent exceeds paintExtent" assertion.
      SizedBox(height: extent, child: _SpotsSectionHeader(label));

  @override
  bool shouldRebuild(_SpotsSectionHeaderDelegate old) => old.label != label || old.extent != extent;
}

/// A section group row (a band or "Calls of Note"), styled to match
/// `qso_list.dart`'s `DayHeaderRow` (same height,
/// background, and bottom border) so the two lists read as the same kind
/// of grouping, not two different UI languages.
class _SpotsSectionHeader extends StatelessWidget {
  final String label;

  const _SpotsSectionHeader(this.label);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = HaloTokens.fromTheme(theme);
    return Container(
      // No height of its own: [_SpotsSectionHeaderDelegate] imposes the one it
      // declared to the sliver protocol, which is a QSO list day header's.
      alignment: Alignment.centerLeft,
      color: tokens['list.header.background'],
      foregroundDecoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tokens['list.header.border'], width: 3)),
      ),
      // Background stays edge-to-edge; the label insets by the split's
      // grab-strip clearance and the real device inset, like the spot rows
      // below it.
      padding: PaneSafeArea.symmetricOf(context, horizontal: Space.lg, vertical: LayoutDensity.metricsOf(context).qsoRowPaddingV),
      child: Text(
        label,
        // The band is what the operator is looking for, and the row is exactly
        // one line tall: a label too long for a narrow pane gives up its spot
        // count rather than wrapping into a second line the pinned extent
        // would clip off.
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface, fontWeight: FontWeight.w700, height: 1.0),
      ),
    );
  }
}

/// The panel's spots list as [SpotRevealState] sees it.
class _SpotsListView implements SpotListView {
  _SpotsListView(this._panel, this._rebuild);

  final _SpotsPanelState _panel;
  final VoidCallback _rebuild;

  @override
  void rebuild() => _rebuild();

  ScrollController get _scroll => _panel._scrollController;

  @override
  bool get onScreen => _panel._onScreen;

  @override
  bool get canScroll => _panel.mounted && _scroll.hasClients && _panel._onScreen;

  @override
  ({double pixels, double viewport, double minExtent, double maxExtent})? get geometry {
    if (!_scroll.hasClients) return null;
    final position = _scroll.position;
    if (!position.hasContentDimensions || !position.hasViewportDimension) return null;
    return (pixels: position.pixels, viewport: position.viewportDimension, minExtent: position.minScrollExtent, maxExtent: position.maxScrollExtent);
  }

  @override
  double get sectionHeaderHeight => _panel._metrics.sectionHeaderHeight;

  @override
  Future<void> animateTo(double target) => _scroll.animateTo(target, duration: const Duration(milliseconds: 120), curve: Curves.easeOut);

  @override
  ({double top, double height})? measureCurrentRow() {
    final box = _panel._currentRowKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    final RenderObject? viewport = RenderAbstractViewport.maybeOf(box);
    if (viewport is! RenderBox || !viewport.attached) return null;
    final top = box.localToGlobal(Offset.zero, ancestor: viewport).dy;
    // Not finite for a row its list holds unplaced ([_RenderSpotsSectionList]).
    if (!top.isFinite) return null;
    return (top: top, height: box.size.height);
  }

  @override
  double? measureCalibrationRow() {
    if (!_panel.mounted) return null;
    final box = _panel._calibrationKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return null;
    return box.size.height;
  }

  @override
  void afterFrame(VoidCallback callback) => WidgetsBinding.instance.addPostFrameCallback((_) => callback());
}

/// Under the filter pill while assistants hide spots the filters would show:
/// how many, by whom, and a tap that shows them anyway. A spot leaving the
/// list without a word is one the operator never learns was there.
class _HiddenSpotsBar extends StatelessWidget {
  final int count;

  /// The names of the extensions that hid them.
  final List<String> by;
  final bool showing;
  final VoidCallback onToggle;

  const _HiddenSpotsBar({required this.count, required this.by, required this.showing, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.spots;
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerHigh,
      child: InkWell(
        onTap: onToggle,
        child: Padding(
          padding: PaneSafeArea.symmetricOf(context, horizontal: Space.lg, vertical: Space.sm),
          child: Row(
            children: [
              Icon(showing ? MdiIcons.eyeOutline : MdiIcons.eyeOffOutline, size: 16, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: Space.md),
              Expanded(
                child: Text(
                  t.hiddenByAssistants(count: count, names: by.join(', ')),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(width: Space.md),
              Text(
                showing ? t.hideHidden : t.showHidden,
                style: theme.textTheme.bodySmall?.copyWith(color: HaloTokens.of(context)['accent'], fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// [_RenderSpotsSectionList.debugResetReports], for tests outside this
/// library: the reports are once a session, and a test file is one session.
@visibleForTesting
void debugResetSpotRowsUnplacedReports() => _RenderSpotsSectionList.debugResetReports();
