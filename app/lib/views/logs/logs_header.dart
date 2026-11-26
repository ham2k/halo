// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Logs view's header: its title, which opens the sheet, and the search
// field beside or below it.

part of '../logs_view.dart';

extension _LogsHeader on _LogsViewState {
  /// The search field's own row, shown only below the two-pane boundary —
  /// the title row (see [_buildTitle]) drops it there rather than shrinking
  /// it away, since a search box too narrow to read from isn't worth the
  /// horizontal space it would still take.
  PreferredSizeWidget _narrowSearchRow(BuildContext context) {
    const height = 48.0;
    return PreferredSize(
      preferredSize: const Size.fromHeight(height),
      // Below the header's own line, where the rail starts — so held
      // clear of it like the body.
      child: BesideRail(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Space.xl, 0, Space.lg, Space.sm),
          child: SizedBox(height: 36, child: _searchField(context)),
        ),
      ),
    );
  }

  /// The title that opens the sheet, then the search field, all in the
  /// view's own AppBar rather than the QSO table pane's header — the pane
  /// stays genuinely headerless (see [defaultHeaderlessModules]) so it reads
  /// as one continuous list. Two lines, like an operation's: what is shown,
  /// then how many QSOs and over what span. "Logs" carries the AppBar's usual
  /// Roboto Slab, but at regular weight rather than the app-wide Black — the
  /// callsign next to it is what's meant to read as the emphasized part, in
  /// mono to match every other callsign display in the app.
  Widget _buildTitle(BuildContext context, List<Qso>? filtered, {required bool includeSearch}) {
    final theme = Theme.of(context);
    final t = context.t;
    final baseStyle = (theme.appBarTheme.titleTextStyle ?? const TextStyle()).copyWith(fontWeight: FontWeight.w400);
    final foreground = theme.appBarTheme.foregroundColor ?? theme.colorScheme.onPrimary;
    final call = _filter.stationCall;
    final reviewing = _filter.reviewSet != null;
    final lead = reviewing
        ? [t.home.logs.review.title, ?_reviewSet?.title].join(': ')
        : call != null
        ? '${t.home.logs.titleFor} '
        : _filter.allCalls
        ? t.home.logs.titleAll
        : t.home.logs.title;
    // Blank while the callsign list is still loading — the list pane itself
    // carries the loading spinner (see [_QsoListPanel]), so this stays quiet
    // rather than doubling it up in the header.
    final periodTitle = _period.titleLabel(context, nowUtc());
    final inPeriod = periodTitle == null || reviewing ? null : t.home.logs.periodTitle.inSpan(span: periodTitle);
    final subtitle = (_callsignsLoaded && !_filter.isEmpty && filtered != null) ? _countAndSpan(context, filtered) : '';
    final titleControl = InkWell(
      key: _headerTitleKey,
      onTap: _sheetProgress > 0 ? null : () => _openSheet(context),
      mouseCursor: SystemMouseCursors.click,
      borderRadius: BorderRadius.circular(8),
      // The operation header's own bump: M3's default overlays barely
      // show on the teal bar.
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed) || states.contains(WidgetState.focused)) return foreground.withValues(alpha: 0.20);
        if (states.contains(WidgetState.hovered)) return foreground.withValues(alpha: 0.16);
        return null;
      }),
      // The visible title alone names the button: Flutter web lays the
      // name out as DOM text inside this box with its overflow showing,
      // and a name long enough to wrap spills below the AppBar, where
      // its lines take the clicks meant for the table header underneath.
      child: Semantics(
        label: [
          [if (call != null) '$lead$call' else lead, ?inPeriod].join(' '),
          if (subtitle.isNotEmpty) subtitle,
        ].join(', '),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.only(left: Space.xs, right: Space.lg, top: Space.xxs, bottom: Space.xxs),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: sheetLeadingGapWidth(_sheetProgress, _sheetOkButtonWidth),
                height: 32,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SheetHeaderDots(progress: _sheetProgress),
                ),
              ),
              const SizedBox(width: Space.xs),
              // The operation header's two lines. The first ellipsizes rather
              // than going through shrinkToFitText, which paints plain text
              // and would drop the callsign's own style.
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: lead),
                          if (call != null)
                            TextSpan(
                              text: call,
                              style: const TextStyle(fontFamily: 'RobotoMono', fontWeight: FontWeight.w800),
                            ),
                          if (inPeriod != null) TextSpan(text: ' $inPeriod'),
                        ],
                      ),
                      style: baseStyle.copyWith(color: foreground),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle.isNotEmpty)
                      shrinkToFitText(Text(subtitle, style: theme.textTheme.labelMedium?.copyWith(color: foreground.withValues(alpha: 0.85))), condensed: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!includeSearch) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [Flexible(child: titleControl)],
      );
    }
    // The search field at the middle of the title slot, between two equal
    // sides: the title takes the left one and ellipsizes there rather than
    // pushing the field off center.
    return LayoutBuilder(
      builder: (context, constraints) => Row(
        children: [
          Expanded(
            child: Align(alignment: AlignmentDirectional.centerStart, child: titleControl),
          ),
          const SizedBox(width: Space.xxl),
          SizedBox(width: math.min(_LogsViewState._searchFieldWidth, constraints.maxWidth / 3), height: 36, child: _searchField(context)),
          const SizedBox(width: Space.xxl),
          const Spacer(),
        ],
      ),
    );
  }

  /// The search field itself, shared between the title row (two-pane) and
  /// [_narrowSearchRow]'s own row (narrow) — one controller, one set of
  /// formatting/decoration rules, wherever it's drawn.
  ///
  /// A Material search bar in the header's height: a filled pill with no
  /// outline, the magnifier leading and a clear button trailing once there
  /// is something to clear — the same shape as Home's Quick Lookup.
  Widget _searchField(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t;
    // Rebuilt with the text, not with the search: the clear button follows
    // what is typed, which runs ahead of [_searchQuery] by the debounce.
    return ListenableBuilder(
      listenable: _searchController,
      // Escape clears a search, and the keyboard goes on to the list; with
      // nothing to clear it keeps whatever meaning it has further up.
      builder: (context, _) => Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent || event.logicalKey != LogicalKeyboardKey.escape || _searchController.text.isEmpty) return KeyEventResult.ignored;
          _searchController.clear();
          _searchNow('');
          _listFocus.requestFocus();
          return KeyEventResult.handled;
        },
        child: TextField(
          controller: _searchController,
          focusNode: _searchFocus,
          onChanged: _searchTyped,
          onSubmitted: _searchNow,
          enabled: !_filter.isEmpty,
          inputFormatters: const [UpperCaseTextFormatter()],
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: theme.colorScheme.surface,
            contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg),
            prefixIcon: const Icon(MdiIcons.magnify),
            suffixIcon: _searchController.text.isEmpty
                ? null
                : IconButton(
                    icon: Icon(MdiIcons.close, semanticLabel: t.common.clear),
                    onPressed: () {
                      _searchController.clear();
                      _searchNow('');
                    },
                  ),
            hintText: t.home.logs.searchHint,
            // Dimmed by hand: nothing themed does it for a hand-built
            // decoration, and at full strength the hint reads as a search
            // already typed.
            hintStyle: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.38)),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
          ),
        ),
      ),
    );
  }

  /// The count and the exact days of the period the title names in months
  /// or years: "1,234 QSOs · 2026-08-01 – 2026-10-13". Over all time, which
  /// has no days of its own, the span the QSOs themselves cover.
  String _countAndSpan(BuildContext context, List<Qso> list) {
    final info = context.t.loggingControls.info;
    final count = list.length == 1 ? info.qsoCountOne : info.qsoCountOther(count: formatNumber(list.length));
    // A set is not filtered by the period, so only its contacts' own dates say anything.
    if (_filter.reviewSet == null) {
      if (_period.dateSpan(nowUtc(), range: _customRange) case final span?) return '$count · $span';
    }
    final range = _cachedMillisRange(list);
    return range == null ? count : '$count · ${_dateRangeLabel(range.$1, range.$2)}';
  }
}
