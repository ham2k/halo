// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Operation view's header: the title control and its hand-off to the
// setup sheet, the operation's Exports/Integrations/Tools, and the Tools menu.

part of '../operation_view.dart';

mixin _OperationHeader on State<OperationView>, DockHost<OperationView> {
  // Owned by `_OperationSheetHost`.
  Animation<double>? get _sheetAnimation;
  Operation? get _draftOperation;
  Operation? get _operation;
  GlobalKey<OperationSheetState>? get _activeSheetKey;
  Future<void> _editActivities(Operation operation);

  /// This device's standing in the operation, for the imports and exports a
  /// member below `edit` is not offered (shared-operations.md §6.2).
  late final MemberAccessWatch _member;

  @override
  void initState() {
    super.initState();
    _member = MemberAccessWatch(widget.services, widget.operationUuid)..addListener(_onMemberChanged);
  }

  @override
  void dispose() {
    _member.dispose();
    super.dispose();
  }

  void _onMemberChanged() {
    if (mounted) setState(() {});
  }

  /// The AppBar's own `leadingWidth` — factored out so the sheet's
  /// headerTrailing can size its own (X) copy identically (see
  /// _openOperationSheet): a copy centered in a differently-sized box would
  /// land at a different x than the real one it's standing in for, and the
  /// two would visibly double up rather than the live one simply replacing
  /// the inert one underneath. Explicit 56.0 rather than null for wide's
  /// non-macOS case — AppBar's own default — so both callers agree on an
  /// actual number instead of one of them silently trusting a framework
  /// default the other can't see.
  ///
  /// A kiosk's has no back control in it, only what the window's own buttons
  /// need.
  double _leadingWidthFor(bool isTwoPane, BuildContext context) => _inKiosk
      ? (isMacOSChromelessWindow ? macOSTrafficLightClearance(context) : Space.md)
      : isTwoPane
      ? (macOSAwareLeadingWidth(context) ?? 56.0)
      : (isMacOSChromelessWindow ? 40 + macOSTrafficLightClearance(context) : 40);

  /// Whether this is the operation the device is locked to (docs/design/
  /// kiosk.md § The header).
  bool get _inKiosk => widget.services.kiosk.active;

  /// Whether that kiosk is one to look at, whose visitor sets nothing here.
  bool get _inViewingKiosk => widget.services.kiosk.lock?.canLog == false;

  /// The header's dots-and-title control — measured (not computed from
  /// theme constants) to left-align the operation sheet with it, since
  /// AppBar's actual leading width when `leadingWidth` is null varies by
  /// platform in ways not worth re-deriving here.
  final _headerTitleKey = GlobalKey();

  /// The control's left edge WITHIN this view, or null before its first layout
  /// (falls back to [showTopModalPane]'s default centering).
  ///
  /// Measured against the view rather than the window: this route slides in
  /// from the left, and the sheet opens while it is still travelling — a
  /// window-relative reading taken then is off-screen and puts the sheet
  /// wherever the animation happened to be. At rest the view's origin IS the
  /// window's, so the two agree once it lands.
  double? get _headerTitleLeftInset {
    final box = _headerTitleKey.currentContext?.findRenderObject() as RenderBox?;
    final view = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || view == null || !view.attached) return null;
    return box.localToGlobal(Offset.zero, ancestor: view).dx;
  }

  /// The sheet's accept button (headerLeading — see _openOperationSheet)
  /// draws OVER this same corner of the header, not inside its layout, so
  /// nothing here naturally makes room for it — measured so the title Row
  /// can animate its own leading gap open to match, in step with the sheet's
  /// own slide. Null before the button has ever laid out (before the first
  /// open, or between opens): [_leadingGapWidth] falls back to the dots
  /// control's own fixed width then, which is exactly correct at progress 0.
  final _sheetOkButtonKey = GlobalKey();

  double? get _sheetOkButtonWidth {
    // The `.mounted` check alone isn't reliable insurance here — this key's
    // element lives inside the pane's own route, not this state's build, and
    // a resize crossing the narrow/wide boundary can reparent that whole
    // subtree (the route re-presenting itself in place) between the check
    // and the call in ways a `mounted` read a moment earlier can't see
    // coming. `findRenderObject()` throws FlutterError on an inactive
    // element — but only in debug: the check lives inside an `assert`, which
    // release/profile builds strip, so there it just returns the (possibly
    // detached) renderObject instead of throwing. `!box.attached` below is
    // what actually catches that case; the catch only helps in debug.
    final element = _sheetOkButtonKey.currentContext;
    if (element == null || !element.mounted) return null;
    try {
      final box = element.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) return null;
      return box.size.width;
    } on FlutterError {
      debugPrint('[operation] sheet-ok-button-race: cross-route RenderBox read hit an inactive element');
      return null;
    }
  }

  /// The title Row's leading gap, animating from the dots control's own
  /// width to the accept button's — see [_sheetOkButtonWidth]'s doc on why
  /// something has to. Reuses [_sheetAnimation]'s value, not a separate
  /// AnimationController: the two need to move together exactly, and a
  /// second controller can drift out of sync with the route's own reverse
  /// transition (variable duration/curve) for no benefit.
  ///
  /// Reaches the target width on the same `progress / sheetHandoffThreshold`
  /// curve the accept button's own grow-in uses (see headerLeading in
  /// _openOperationSheet), not raw progress — the button finishes growing at
  /// that threshold and holds there while the sheet keeps sliding to 1.0, so
  /// a gap that kept widening past that point would still be making room for
  /// a button that had already stopped growing, and one still catching up on
  /// the way in (or shrinking early on the way out) reads as the button
  /// overlapping the title.
  /// Where the sheet's accept button sits on a narrow layout — the header's
  /// own leading corner, less whatever the native window controls need (see
  /// `narrowLeftInset` in [_openOperationSheet]). Shared with
  /// [_leadingGapWidth], which has to know how far LEFT of this control that
  /// button starts.
  double _narrowSheetLeftInset(BuildContext context) => isMacOSChromelessWindow ? macOSTrafficLightClearance(context) : 0;

  double _leadingGapWidth(BuildContext context, {required bool isTwoPane}) {
    const dotsWidth = _headerDotsWidth;
    final progress = _sheetAnimation?.value ?? 0.0;
    if (progress == 0.0) return dotsWidth;
    var targetWidth = _sheetOkButtonWidth ?? dotsWidth;
    if (!isTwoPane) {
      // Narrow starts that button at the header's leading corner, which is
      // the width of the (faded) chevron's own slot to the LEFT of where
      // this control begins — so only the part of it that overhangs into
      // this control needs room made here. Reserving its full width instead
      // would leave exactly that slot's width of dead space between the
      // button and the title. Wide has no overhang: the button starts at
      // this control's own left edge.
      final overhang = targetWidth - (_leadingWidthFor(false, context) - _narrowSheetLeftInset(context));
      targetWidth = math.max(dotsWidth, overhang);
    }
    return sheetLeadingGapWidth(progress, targetWidth);
  }

  /// Shared fade for the AppBar's own leading/Options/Export/layout icons
  /// while the sheet is up — same curve and threshold the falling dots use
  /// ([SheetHeaderDots]), so the whole header's hand-off to the sheet's
  /// live copies reads as one motion instead of several independently-timed
  /// ones.
  double get _headerIconsFadeOpacity {
    final progress = _sheetAnimation?.value ?? 0.0;
    return (1.0 - progress / sheetHandoffThreshold).clamp(0.0, 1.0);
  }

  /// Whether the AppBar's own leading/Options/Export/layout icons should
  /// ignore taps — true for the whole time the sheet is up or animating, not
  /// just once fully faded. The Exports/Tools copy sits exactly over the
  /// group it stands in for and is opaque from the first frame, so the real
  /// one is reachable underneath for as long as anything but this stops it —
  /// and a tap it took would act on the operation behind a sheet that is
  /// buffering edits to it.
  bool get _headerIconsInert => (_sheetAnimation?.value ?? 0.0) > 0.0;

  /// The VIEW's layout controls dim to Material's disabled opacity while the
  /// operation's setup sheet is up, on the same curve everything else in the
  /// header uses.
  ///
  /// Only those. The operation's own Exports/Integrations/Tools stay at full
  /// strength and stay pressable (see [_headerTrailingControls]) — what the
  /// sheet edits is the operation, and reaching for its exports mid-edit is
  /// a reasonable thing to do. Rearranging the view is not, so those go
  /// disabled rather than away: they do NOT fade out like the chevron,
  /// because nothing replaces them. [_headerIconsInert] is what actually
  /// stops the taps; this is only how that reads.
  double get _layoutControlsDisabledOpacity {
    final progress = _sheetAnimation?.value ?? 0.0;
    final growth = (progress / sheetHandoffThreshold).clamp(0.0, 1.0);
    return 1.0 - (1.0 - 0.38) * growth;
  }

  Future<void> _export(Operation operation) => showOperationExportPanel(context, services: widget.services, operation: operation);

  /// The Tools menu's sharing row for [entry], never [ShareMenuEntry.none].
  Widget _shareRow(BuildContext dialogContext, ShareMenuEntry entry, Operation operation, SharedOperationRow? sharing) {
    final t = context.t.activitiesView;
    void open(Future<void> Function() then) {
      Navigator.of(dialogContext).pop();
      unawaited(then());
    }

    return switch (entry) {
      ShareMenuEntry.placeholder || ShareMenuEntry.none => ListTile(enabled: false, leading: const Icon(MdiIcons.shareVariant), title: Text(t.share)),
      ShareMenuEntry.share || ShareMenuEntry.needsAccount => ListTile(
        enabled: entry == ShareMenuEntry.share,
        leading: const Icon(MdiIcons.accountGroup),
        title: Text(t.shareOperation),
        onTap: () => open(() => _share(operation.uuid)),
      ),
      // With no row yet, on another of the owner's devices: the start takes
      // one for the sharing the record carries.
      ShareMenuEntry.sharing => ListTile(
        leading: const Icon(MdiIcons.accountGroup),
        // A manager's device opens the same pane, as a member of someone
        // else's operation.
        title: Text(sharing == null || sharing.role == 'owner' ? t.sharingOperation : t.sharedOperationMenu),
        onTap: () => open(() => sharing == null ? _share(operation.uuid) : showJoinCodeDialog(context, widget.services, operation.uuid)),
      ),
    };
  }

  /// Starts the sharing and shows its code. A failure is told: the operator
  /// asked for it, and nothing else on screen would change.
  Future<void> _share(String uuid) async {
    final failed = context.t.activitiesView.shareFailed;
    try {
      await widget.services.shareOperation(uuid);
    } catch (e, st) {
      ErrorReportingService.report(
        e,
        st,
        context: 'sharing:start',
        notice: ErrorNotice(widget.services.statusBar, key: 'sharing:start', title: failed),
      );
      return;
    }
    if (!mounted) return;
    await showJoinCodeDialog(context, widget.services, uuid);
  }

  Future<void> _integrations(Operation operation) async {
    if (operation.deleted) return;
    await showOperationIntegrationsPanel(context, services: widget.services, operation: operation, importAdif: _member.imports);
  }

  /// Counted only once it has happened: a refusal throws past the `then`,
  /// and an operation something else already restored reports false.
  void _undelete(Operation operation) {
    unawaited(
      widget.services.undeleteOperation(operation.uuid).then((restored) {
        if (restored) widget.services.track('operation_undeleted');
      }),
    );
  }

  /// The header's trailing controls: the operation's own Exports/Integrations/
  /// Tools, and the view's layout controls beside them where the dock layout
  /// is live.
  ///
  /// ONE builder for both the AppBar's own row and the copy the setup sheet
  /// draws above its barrier, so the copy stands exactly over what it
  /// replaces by construction — same children, same order, same widths — with
  /// nothing measured and so nothing to go stale. Copying only the actions
  /// and pinning them to the trailing edge would land them over the layout
  /// controls wherever those are present.
  ///
  /// The copy exists because the real row cannot be pressed while a modal
  /// route is up (see [TopModalPaneRoute.headerTrailing]), and the
  /// operation's actions should still work. The layout controls should not,
  /// so they carry their own inert treatment here, in the shared builder,
  /// rather than at either call site.
  ///
  /// [layoutControlsOpacity] is which of the two rows actually PAINTS those
  /// controls. Both must hold them — they are width the actions have to
  /// clear, and dropping them from one row would misalign it — but the rows
  /// sit exactly on top of each other over an undimmed header, so painting
  /// both at Material's disabled 0.38 composites to about 0.62 and reads as
  /// merely faint. The copy passes 0 and keeps only the space.
  List<Widget> _headerTrailingControls(
    BuildContext context, {
    required bool isTwoPane,
    required bool editingHeader,
    required ({String title, String subtitle}) lines,
    required double layoutControlsOpacity,
    required VoidCallback onOptions,
    required VoidCallback onSharing,
    required VoidCallback onExport,
    required VoidCallback onIntegrations,
  }) => [
    // Operation-level actions, not scoped to the setup sheet: an operator
    // reaches for Options/Export without necessarily opening it. Gone
    // during layout editing along with the rest of the operation's own
    // identity in this header — nothing about the operation is what's
    // being arranged then. Which buttons show beside Tools is
    // [_headerGroup]'s call; each one it leaves out keeps its row in Tools.
    //
    // A kiosk's header has its own group, whose Tools holds the layout too.
    if (!editingHeader && _inKiosk)
      _kioskHeaderActions(context, isTwoPane: isTwoPane, lines: lines, onOptions: onOptions)
    else if (!editingHeader)
      _operationHeaderActions(
        context,
        isTwoPane: isTwoPane,
        headerTitle: lines.title,
        headerSubtitle: lines.subtitle,
        onOptions: onOptions,
        onSharing: onSharing,
        onExport: onExport,
        onIntegrations: onIntegrations,
      ),
    // Narrow gives the way IN to the Tools menu (see
    // [_showOperationOptions]) — the header there has room for the title
    // and one button, and the operation's own title has the better claim.
    // Once editing, the controls come back here at every width: a menu is
    // not somewhere to hide the only way out of a mode.
    if ((isTwoPane && !_inKiosk) || layoutEditing) ...[
      // The LAYOUT sheet draws its own copy of these while IT is up; two
      // would be one too many, and the one down here would be the
      // unreachable one.
      if (!layoutSheetOpen) ...[
        // Separates it from Exports/Tools rather than the two groups
        // sitting flush — they act on different things (the operation vs.
        // the view's own arrangement), and nothing about a labeled
        // TextButton.icon's own padding guarantees a gap here the way a
        // plain IconButton's did.
        if (!editingHeader) const SizedBox(width: Space.md),
        IgnorePointer(
          ignoring: _headerIconsInert,
          child: Opacity(
            opacity: layoutControlsOpacity,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ?viewOptionsButton(context, editing: editingHeader),
                ...layoutHeaderControls(context),
              ],
            ),
          ),
        ),
      ],
    ],
  ];

  /// The header's two title lines as the sheet's copy of the trailing
  /// controls last saw them (headerTrailing in [_openOperationSheet]).
  ///
  /// That copy lives in the sheet's route rather than in this build, and its
  /// own AnimatedBuilder stops ticking once the sheet is open and still — so
  /// adding or removing an activity, which retitles the operation under it,
  /// reaches it through nothing else. Without this it keeps the label fit it
  /// was built with (see [_headerActionsSlack]) while the title it was
  /// measured against changes width, and the copy and the row underneath it
  /// disagree about their own size.
  ///
  /// Pushed from a post-frame callback rather than mid-build, where
  /// notifying a listener would rebuild the route's subtree during this
  /// one's build.
  final _sheetHeaderLines = ValueNotifier<({String title, String subtitle})?>(null);

  /// The two lines the header's title control shows for [operation]. One
  /// derivation, read both by the control itself and by
  /// [_headerActionsSlack] — a second copy of this would let the labels
  /// be weighed against a title other than the one on screen.
  ///
  /// The ref-derived subtitle only exists once OperationTitleService has run
  /// at least once; until then it falls back to the raw ref labels so the
  /// header isn't blank.
  ({String title, String subtitle}) _headerTitleLines(BuildContext context, Operation operation) {
    final suggested = displaySubtitleFor(operation);
    return (
      title: '${headerCallsignFor(operation)} ${displayTitleFor(context, operation)}',
      subtitle: suggested.isNotEmpty ? suggested : operation.refs.map((r) => r['shortLabel'] ?? r['ref']).whereType<String>().join(' • '),
    );
  }

  /// The falling-dots control's own footprint in the title row — the width
  /// the leading gap rests at while the sheet is closed.
  static const double _headerDotsWidth = sheetHeaderDotsWidth;

  /// A labeled header button's own chrome beyond the 48 logical pixels an
  /// icon-only IconButton spends on the same icon — TextButton.icon's
  /// start/end padding and the gap it sets between icon and label.
  /// Approximate on purpose: it decides only WHERE the labels drop out, and
  /// being a few pixels off moves that point rather than breaking anything.
  static const double _headerLabelChrome = 12.0;

  /// The same measure for the sheet's accept button, which is a
  /// FilledButton.icon rather than a TextButton.icon and carries the heavier
  /// M3 padding of one. Separate from [_headerLabelChrome] because reusing
  /// that one under-counts this button by enough to keep labels at widths
  /// that cannot hold them — the exact failure the fit exists to prevent.
  static const double _acceptButtonChrome = 28.0;

  /// The title control's own insets: the padding either side of the text
  /// plus the dots slot and the gap after it (see the AppBar's `title`
  /// below). Derived rather than typed, so a change to [Space] or to the
  /// dots cannot silently drift the point at which labels drop out. Narrow
  /// drops the left inset, as the title control itself does.
  double _headerTitleChrome(bool isTwoPane) => (isTwoPane ? Space.xs : 0) + _headerDotsWidth + Space.xs + Space.lg;

  /// How much room the header's button group leaves beside the title.
  ///
  /// The group and the operation's own title share one header, so what the
  /// labels add over the icon-only group comes out of whatever the title
  /// does not need. Measured rather than pinned to a shirt size: the title
  /// runs as long as the operator's callsign, title and refs happen to make
  /// it, and the labels as long as the locale's words, so no fixed width is
  /// the right answer for both — an S window with a short title has room a
  /// wide one with a long title does not.
  ///
  /// The title's NATURAL width is what it is weighed at. It can survive on
  /// less (shrinkToFitText takes it to 75% before ellipsizing), but that
  /// headroom is there for a title too long for the header at any label
  /// setting — spending it to buy labels would shrink the operation's own
  /// name to pay for a word that repeats an icon.
  ///
  /// Returns what is left beside the title for the group's [labels] once
  /// their icons are placed; below zero, the icons alone do not fit.
  double _headerActionsSlack(BuildContext context, {required bool isTwoPane, required String title, required String subtitle, required List<String> labels}) {
    final theme = Theme.of(context);
    final titleStyle = theme.appBarTheme.titleTextStyle ?? theme.textTheme.titleLarge ?? const TextStyle();
    final subtitleStyle = theme.textTheme.labelMedium ?? const TextStyle();
    final labelStyle = theme.textTheme.labelLarge ?? const TextStyle();

    // What the header gives up to the setup sheet's accept button while the
    // sheet is up ([_leadingGapWidth] widens the title's leading gap to it),
    // costed the same way a labeled button above is. Reserved even while the
    // sheet is closed, and derived rather than read off the live button, so
    // this answers the same either way: a decision that swung on the sheet
    // would drop the labels partway through the opening animation and put
    // them back partway through the close, and [_sheetOkButtonWidth] reads
    // null between opens besides.
    //
    // A kiosk opens no setup sheet, and its layout controls are in Tools.
    final acceptButtonReserve = _inKiosk ? 0.0 : kMinInteractiveDimension + _acceptButtonChrome + textWidth(context, context.t.common.ok, labelStyle);

    final titleWanted = math.max(textWidth(context, title, titleStyle), subtitle.isEmpty ? 0.0 : textWidth(context, subtitle, subtitleStyle));

    // The view's layout controls sit in this same row (see
    // [_headerTrailingControls]) and take width the labels cannot also
    // spend. One button: the editing form only appears while
    // layoutEditing, and that is exactly when these actions are not built at
    // all (`editingHeader`), so it can never coincide with this measurement.
    //
    // Untested, deliberately. [acceptButtonReserve] is charged even with the
    // sheet closed and over-reserves by more than this term is worth, so
    // omitting it only misjudges a band of title widths roughly this button
    // wide, and only while the sheet is open. A test tuned to that band
    // would be measuring the placeholder font's glyph advance more than the
    // arithmetic, and would break on any padding change. It is here because
    // the budget must describe the row it is measuring.
    final layoutControlsWidth = !_inKiosk && !layoutSheetOpen && (isTwoPane || layoutEditing) ? Space.md + kMinInteractiveDimension : 0.0;

    final slack =
        MediaQuery.sizeOf(context).width -
        _leadingWidthFor(isTwoPane, context) -
        acceptButtonReserve -
        windowsCaptionClearance(context) -
        labels.length * kMinInteractiveDimension -
        layoutControlsWidth -
        _headerTitleChrome(isTwoPane) -
        titleWanted;
    return slack;
  }

  /// What [labels] add to the header group over its icons alone.
  double _headerLabelsCost(BuildContext context, List<String> labels) {
    final labelStyle = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
    return labels.fold<double>(0.0, (sum, label) => sum + _headerLabelChrome + textWidth(context, label, labelStyle));
  }

  /// Which of the header group's own buttons show, and whether they carry
  /// labels (see [_headerActionsSlack]). Tools always, and on one pane
  /// Sharing beside it as an icon, for a shared operation; on two panes, beside
  /// it, the first two that apply of Sharing, for a shared operation
  /// (shared-operations.md §7.1), Integrations, and Exports, for the owner
  /// and managers, the rest of the members having only Tools' row for it;
  /// and the third as well where the title leaves room for its icon. Each
  /// one left out has its row in Tools instead.
  ///
  /// Two are always kept, whatever the title: the title shrinks and then
  /// ellipsizes before it gives way to them. Weighed at its natural width,
  /// a long subtitle would otherwise leave room for none.
  ({bool sharing, bool integrations, bool exports, bool labeled}) _headerGroup(
    BuildContext context, {
    required bool isTwoPane,
    required String title,
    required String subtitle,
  }) {
    final t = context.t.activitiesView;
    final row = _member.membership;
    // Narrow: Tools, and Sharing beside it as an icon alone, the only
    // label in reach being Tools' own.
    if (!isTwoPane) {
      final sharing = _sharingOffered(row);
      final buttons = [if (sharing) t.sharingButton, t.tools];
      final labeled =
          _headerActionsSlack(context, isTwoPane: isTwoPane, title: title, subtitle: subtitle, labels: buttons) >= _headerLabelsCost(context, [t.tools]);
      return (sharing: sharing, integrations: false, exports: false, labeled: labeled);
    }
    final wanted = [if (_sharingOffered(row)) t.sharingButton, t.integrations, if (row == null || row.role == 'owner' || isActiveManager(row)) t.exports];
    final shown = wanted.take(2).toList();
    if (wanted.length > 2 && _headerFits(context, isTwoPane, title, subtitle, [...wanted, t.tools], labels: false)) shown.add(wanted[2]);
    return (
      sharing: shown.contains(t.sharingButton),
      integrations: shown.contains(t.integrations),
      exports: shown.contains(t.exports),
      labeled: _headerFits(context, isTwoPane, title, subtitle, [...shown, t.tools], labels: true),
    );
  }

  /// Whether the group's [buttons] fit beside the title at its natural
  /// width, as icons, or with [labels] too.
  bool _headerFits(BuildContext context, bool isTwoPane, String title, String subtitle, List<String> buttons, {required bool labels}) =>
      _headerActionsSlack(context, isTwoPane: isTwoPane, title: title, subtitle: subtitle, labels: buttons) >=
      (labels ? _headerLabelsCost(context, buttons) : 0);

  /// Whether this device has a sharing pane to open for the operation: the
  /// owner's while shared, and a member's whose membership stands or waits.
  /// With no row, the record's own word that it is shared from this
  /// device's account counts, as it does for Tools' row ([shareMenuEntryFor]):
  /// the owner's other devices hold no row until their sync brings one.
  bool _sharingOffered(SharedOperationRow? row) {
    final operation = _operation;
    if (!widget.services.settings.experimentEnabled(kSharedOperationsExperiment) || operation == null || operation.deleted) return false;
    if (row == null) return sharedFromAccount(operation, widget.services.db.recordMaker?.call()?.accountTag);
    return row.state == 'shared' && (row.role == 'owner' || canLeaveSharedOperation(row, experiment: true));
  }

  /// The header's Sharing button: the owner's and a manager's Sharing pane,
  /// as Tools' own row opens it, and the member's pane for the rest.
  Future<void> _openSharing(String uuid) async {
    final row = _member.membership;
    // Offered without a row only on the owner's word in the record: the
    // start takes one, as Tools' row does.
    if (row == null) return _share(uuid);
    if (row.role == 'owner' || (isActiveManager(row) && row.code != null)) {
      await showJoinCodeDialog(context, widget.services, uuid);
    } else {
      await showMemberSharingDialog(context, widget.services, uuid);
    }
  }

  /// The header's button group, shared between the AppBar's own actions and
  /// their live copy in headerTrailing (see _openOperationSheet): same icons,
  /// only the press handlers differ (immediate here, close-the-sheet-first
  /// there). Tools trails: being the one that's always there, narrow
  /// included, it anchors the group's trailing edge instead of shifting
  /// position as the others appear and disappear.
  ///
  /// Which of the others show is [_headerGroup]'s call: Exports and Integrations
  /// are dropped on S, where their only way in is Tools' own menu (see
  /// [_showOperationOptions]'s `includeExport`/`includeIntegrations`).
  ///
  /// Whether they carry LABELS is not a breakpoint at all — see
  /// [_headerActionsSlack], which weighs them against the title they take
  /// the room from.
  Widget _operationHeaderActions(
    BuildContext context, {
    required bool isTwoPane,
    required String headerTitle,
    required String headerSubtitle,
    required VoidCallback onOptions,
    required VoidCallback onSharing,
    required VoidCallback onExport,
    required VoidCallback onIntegrations,
  }) {
    final t = context.t.activitiesView;
    final group = _headerGroup(context, isTwoPane: isTwoPane, title: headerTitle, subtitle: headerSubtitle);
    Widget headerButton({required IconData icon, required String label, required VoidCallback? onPressed}) =>
        headerActionButton(context, icon: icon, label: label, labeled: group.labeled, onPressed: onPressed);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (group.sharing)
          headerActionButton(context, icon: MdiIcons.accountGroup, label: t.sharingButton, labeled: group.labeled && isTwoPane, onPressed: onSharing),
        if (group.exports) headerButton(icon: MdiIcons.export, label: t.exports, onPressed: _member.exports ? onExport : null),
        if (group.integrations) headerButton(icon: MdiIcons.connection, label: t.integrations, onPressed: onIntegrations),
        headerButton(icon: MdiIcons.tools, label: t.tools, onPressed: onOptions),
      ],
    );
  }

  /// A kiosk's header group: Tools, with whatever a visitor may reach of the
  /// rest of the header in it; the settings back to how the kiosk opened;
  /// and last, against the edge, the way out for whoever has the PIN.
  Widget _kioskHeaderActions(
    BuildContext context, {
    required bool isTwoPane,
    required ({String title, String subtitle}) lines,
    required VoidCallback onOptions,
  }) {
    final t = context.t;
    final (tools, reset, leave) = (t.activitiesView.tools, t.kiosk.reset, t.kiosk.leave);
    final slack = _headerActionsSlack(context, isTwoPane: isTwoPane, title: lines.title, subtitle: lines.subtitle, labels: [tools, reset, leave]);
    final labeled = isTwoPane && slack >= _headerLabelsCost(context, [tools, reset]);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        headerActionButton(context, icon: MdiIcons.tools, label: tools, labeled: labeled, onPressed: onOptions),
        headerActionButton(
          context,
          icon: MdiIcons.restore,
          label: reset,
          labeled: labeled,
          onPressed: () => unawaited(confirmKioskReset(context, widget.services.kiosk)),
        ),
        kioskLockButton(context, widget.services.kiosk),
      ],
    );
  }

  /// The operation-level actions that don't belong in the activities list
  /// itself. Share and Archive are declared but inert — the rows are here so
  /// the menu's shape is settled, and they stay disabled until each has an
  /// implementation behind it. Standalone rather than routed through the
  /// setup sheet: reached both from the AppBar's own Options button (sheet
  /// closed) and from its live copy in headerTrailing (sheet open — see
  /// _openOperationSheet), which closes the sheet first and calls this with
  /// its already-saved draft, so [operation] is always current by the time
  /// this actually shows. Editing details here saves directly either way
  /// (editOperationDetails' own `save: true` default), not through a draft.
  ///
  /// [includeExport] and [includeIntegrations] add Export Logs and Integrations as the
  /// top two rows, in that order — the header's own group reads
  /// Exports/Integrations left to right, and a menu standing in for it keeps that
  /// order rather than inventing a second one. Narrow layouts drop those
  /// icons from the header for lack of room beside the title, so this menu
  /// is their only way in there; wide layouts keep the icons and leave them
  /// out here rather than offer the same action twice.
  ///
  /// [includeEditLayout] adds Edit Layout after them, on the same terms and
  /// for the same reason: a narrow header has room for the title and one
  /// button, and the operation's own title has the better claim on it. The
  /// controls the edit ITSELF needs — the plus, Discard, Save — stay in the
  /// header at every width, because a menu is not somewhere an operator can
  /// be expected to find the way out of a mode.
  ///
  /// In a kiosk those are all it holds: every other row is about the
  /// operation as a whole, and so its owner's.
  Future<void> _showOperationOptions(
    Operation operation, {
    bool includeExport = false,
    bool includeIntegrations = false,
    bool includeEditLayout = false,
  }) async {
    final t = context.t.activitiesView;
    final theme = Theme.of(viewContext);
    final services = widget.services;
    final sharing = await services.sharedOperations.get(operation.uuid);
    if (!mounted) return;
    final kiosk = _inKiosk;
    final shareEntry = kiosk
        ? ShareMenuEntry.none
        : shareMenuEntryFor(
            operation,
            sharing,
            experiment: services.settings.experimentEnabled(kSharedOperationsExperiment),
            accountTag: services.db.recordMaker?.call()?.accountTag,
          );
    await showHaloDialog<void>(
      context: context,
      builder: (dialogContext) => HaloDialog(
        title: Text(t.toolsTitle),
        // The rows ARE the dialog's content, so they take the shell's list
        // padding: to the card's edges, with their contents inset off the
        // same SettingsList every other list in the app reads.
        list: true,
        // The body scrolls itself, because the Paired Devices band at the
        // end of it pins — which needs a sliver viewport, and the shell's
        // plain scroll view is not one.
        scrollable: false,
        content: SectionedListView(
          shrinkWrap: true,
          children: [
            if (includeExport && !kiosk)
              ListTile(
                enabled: _member.exports,
                leading: const Icon(MdiIcons.export),
                title: Text(t.exportLogs),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(_export(operation));
                },
              ),
            // All a kiosk's holds is contacts to add, which a viewer cannot.
            if (includeIntegrations && !operation.deleted && !_inViewingKiosk)
              ListTile(
                leading: const Icon(MdiIcons.connection),
                title: Text(t.integrations),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(_integrations(operation));
                },
              ),
            if (includeEditLayout)
              ListTile(
                leading: const Icon(MdiIcons.viewDashboard),
                title: Text(context.t.operation.layout.editLayout),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  startLayoutEditing();
                },
              ),
            // The header's layout switcher, for a header with no room for it.
            if (includeEditLayout && namedLayoutsOffered)
              ListTile(
                leading: const Icon(MdiIcons.viewDashboardVariantOutline),
                title: Text(context.t.operation.layout.layouts.menuTitle),
                subtitle: Text(layoutName(viewLayouts.activeLayout)),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(showLayoutsSheet(context, this));
                },
              ),
            if (!operation.deleted && !kiosk)
              ListTile(
                leading: const Icon(MdiIcons.noteEditOutline),
                title: Text(t.operationDetails),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(editOperationDetails(context, widget.services, operation));
                },
              ),
            if (shareEntry != ShareMenuEntry.none) _shareRow(dialogContext, shareEntry, operation, sharing),
            // A manager's Sharing… pane carries the same options.
            if (!kiosk &&
                shareEntry != ShareMenuEntry.sharing &&
                canLeaveSharedOperation(sharing, experiment: services.settings.experimentEnabled(kSharedOperationsExperiment)))
              ListTile(
                leading: const Icon(MdiIcons.accountGroup),
                title: Text(t.sharedOperationMenu),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(showMemberSharingDialog(context, widget.services, operation.uuid));
                },
              ),
            if (!kiosk) ListTile(enabled: false, leading: Icon(MdiIcons.archiveOutline), title: Text(t.archive)),
            if (operation.deleted && !kiosk)
              ListTile(
                leading: Icon(MdiIcons.deleteRestore, color: theme.colorScheme.error),
                title: Text(t.undeleteOperation, style: TextStyle(color: theme.colorScheme.error)),
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  _undelete(operation);
                },
              )
            else if (!kiosk)
              ListTile(
                leading: Icon(MdiIcons.delete, color: theme.colorScheme.error),
                title: Text(t.deleteOperation, style: TextStyle(color: theme.colorScheme.error)),
                // The menu closes with the confirmation: deleting is about the
                // operation as a whole, and its confirmation belongs to the
                // screen underneath, not to a menu that is going away.
                onTap: () {
                  Navigator.of(dialogContext).pop();
                  unawaited(
                    confirmDeleteOperation(context, widget.services, operation).then((deleted) {
                      if (!deleted || !mounted) return;
                      Navigator.of(context).pop();
                    }),
                  );
                },
              ),
            // Past the destructive row on purpose: it is a readout, not an
            // action, so it must not sit between two things the operator
            // taps.
            //
            // Both gate terms, not just the experiment: with peer sync off
            // every row would read "Not connected", and unlike the Settings
            // panel this dialog carries no switch to say that is the reason.
            if (!kiosk &&
                widget.services.settings.peerSyncEnabled &&
                widget.services.settings.experimentEnabled('p2p') /* stored key, see experiments.yaml */ ) ...[
              SectionHeader(dialogContext.t.settings.peers.pairedDevices),
              LinkedDevicesList(services: widget.services),
            ],
          ],
        ),
        // Every row here closes the menu itself, so this is a way out rather
        // than a confirm — and a dialog without a footer band ends on nothing,
        // which is what sets one apart from the rest.
        cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(context.t.common.done)),
      ),
    );
  }

  /// The view's AppBar: the back control, the dots-and-title control that
  /// opens the setup sheet, and the trailing controls. [editingHeader] is
  /// edit mode as the header sees it — see where [build] computes it.
  PreferredSizeWidget _headerAppBar(
    BuildContext context, {
    required Operation operation,
    required bool isTwoPane,
    required bool editingHeader,
    required ({String title, String subtitle}) headerLines,
  }) {
    return AppBar(
      // Only the window's own gestures: the setup sheet opens from the
      // title's zone ([_operationTitle]), not from the whole header, so a
      // click aimed at the window's empty middle does not open it. Within
      // the zone a drag still moves the window, and a double-click opens
      // setup rather than zooming.
      flexibleSpace: windowHeaderGestureArea(),
      leadingWidth: _leadingWidthFor(isTwoPane, context),
      // A chevron even though this view arrives over the whole window
      // (rail and mark included) with no trail to actually step back
      // along — the control closes it and nothing else. Boxed to
      // match the Options/Export/layout icons across the same header
      // (see macOSAwareBackButton's boxSize doc) rather than filling
      // the leading slot's own larger default.
      //
      // Fades out with the rest of the header's own icons while the
      // sheet is up — the falling dots and the accept button they
      // hand off to (headerLeading in _openOperationSheet) already
      // cover dismissal from that corner, so this one steps aside
      // rather than sitting duplicated beside them.
      //
      // None in a kiosk: there is nothing behind the operation to go to.
      leading: _inKiosk
          ? const SizedBox.shrink()
          : IgnorePointer(
              ignoring: _headerIconsInert,
              child: Opacity(opacity: _headerIconsFadeOpacity, child: macOSAwareBackButton(context, close: true, boxSize: 40)),
            ),
      // Tight against it — the dots-and-title control
      // supplies its own (small) inset instead of relying on the
      // theme's default gap here.
      titleSpacing: 0,
      // The logging-only settings menu travels with the logging
      // panel itself, not this AppBar (its dock tab or pane header —
      // see _buildLoggingSettingsButton), since none of its toggles
      // apply to the Info/Spots/Map tabs.
      //
      // The layout button, by contrast, is about the arrangement of
      // the whole view, so it belongs here — and only where there IS
      // an arrangement to edit: the dock layout, which is two-pane
      // and experiment-gated.
      actions: [
        // Inert as a whole while the sheet is up: its copy above the
        // barrier (headerTrailing in _openOperationSheet) is the one
        // taking taps then, drawn in this same spot from the same
        // builder. Nothing here moves, fades or duplicates visibly —
        // only the layout controls change, going dim and disabled
        // inside the shared builder.
        IgnorePointer(
          ignoring: _headerIconsInert,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: _headerTrailingControls(
              context,
              isTwoPane: isTwoPane,
              editingHeader: editingHeader,
              lines: headerLines,
              layoutControlsOpacity: _layoutControlsDisabledOpacity,
              onOptions: () => unawaited(
                _showOperationOptions(
                  _draftOperation ?? operation,
                  includeExport: !_headerGroup(context, isTwoPane: isTwoPane, title: headerLines.title, subtitle: headerLines.subtitle).exports,
                  includeIntegrations:
                      _inKiosk || !_headerGroup(context, isTwoPane: isTwoPane, title: headerLines.title, subtitle: headerLines.subtitle).integrations,
                  includeEditLayout: (!isTwoPane || _inKiosk) && !layoutEditing,
                ),
              ),
              onSharing: () => unawaited(_openSharing(operation.uuid)),
              onExport: () => unawaited(_export(_draftOperation ?? operation)),
              onIntegrations: () => unawaited(_integrations(_draftOperation ?? operation)),
            ),
          ),
        ),
        windowsCaptionSpacer(context),
      ],
      // While editing, no dots and no way into the operation's setup: the
      // operation is not what is being arranged.
      title: editingHeader
          ? Padding(
              padding: EdgeInsets.only(left: isTwoPane ? Space.xs : 0),
              child: editingLayoutTitle(context),
            )
          : _operationTitle(context, operation: operation, isTwoPane: isTwoPane, headerLines: headerLines),
    );
  }

  /// The dots-and-title control: the operation's name over its refs, and the
  /// tap that opens its setup sheet.
  Widget _operationTitle(
    BuildContext context, {
    required Operation operation,
    required bool isTwoPane,
    required ({String title, String subtitle}) headerLines,
  }) {
    final refsLine = headerLines.subtitle;
    // The zone covers header the window's own gestures would otherwise
    // have, so it carries the window's drag itself.
    return windowHeaderDragArea(
      child: InkWell(
        key: _headerTitleKey,
        onTap: _inViewingKiosk
            ? null
            : () {
                final progress = _sheetAnimation?.value ?? 0.0;
                if (progress > 0.5) {
                  _activeSheetKey?.currentState?.saveAndClose();
                } else {
                  _editActivities(operation);
                }
              },
        mouseCursor: _inViewingKiosk ? SystemMouseCursors.basic : SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(8),
        // Default M3 hover/pressed overlays are tuned for a surface-
        // colored widget and barely show up on this teal AppBar —
        // same bump as TabBar's own overlayColor (theme.dart).
        overlayColor: WidgetStateProperty.resolveWith((states) {
          final onPrimary = HaloTokens.of(context)['header.text'];
          if (states.contains(WidgetState.pressed) || states.contains(WidgetState.focused)) {
            return onPrimary.withValues(alpha: 0.20);
          }
          if (states.contains(WidgetState.hovered)) {
            return onPrimary.withValues(alpha: 0.16);
          }
          return null;
        }),
        child: _SetupZone(
          minWidth: _setupZoneMinWidth - _leadingWidthFor(isTwoPane, context),
          extra: _setupZoneMargin - Space.lg,
          child: Padding(
            // Wide keeps a small left inset so the dots control
            // doesn't sit flush against the back button. Narrow sits
            // the title right against it instead — the leading slot is
            // already sized to the button alone there (see
            // leadingWidth above), so there's no residual gap left to
            // close on that side. Both keep a small right inset — the
            // title doesn't stretch to fill the AppBar — so the
            // control's own edge doesn't sit flush against whatever's
            // to its right (actions, or the window's own edge).
            padding: EdgeInsets.only(left: isTwoPane ? Space.xs : 0, right: Space.lg, top: Space.xxs, bottom: Space.xxs),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Widens from the dots control's own footprint to
                // the accept button's as the sheet opens — that
                // button draws OVER this corner via headerLeading,
                // wider than the dots it covers, so without this the
                // title behind it would sit UNDER the button's tail
                // end instead of clear of it (see _leadingGapWidth).
                // The dots stay mounted and animating underneath
                // purely so they're not visibly stuck mid-fall for
                // the instant between the route unmounting at the
                // end of a close and their own progress catching up
                // to 0.
                // Gone where the title opens nothing.
                if (!_inViewingKiosk)
                  SizedBox(
                    width: _leadingGapWidth(context, isTwoPane: isTwoPane),
                    height: 32,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: SheetHeaderDots(progress: _sheetAnimation?.value ?? 0.0),
                    ),
                  ),
                // Separates the title from whichever control
                // precedes it — the dots, or the accept button that
                // grows out of them. Constant, not animated with the
                // gap above: what that gap corrects for is the
                // button's own left overhang, not the breathing room
                // after it, which both states want the same.
                const SizedBox(width: Space.xs),
                // Flexible (loose), not Expanded (tight): Expanded
                // forces this Column — and so the InkWell's whole
                // tap/hover area above — to stretch to the AppBar's
                // full available width regardless of how little text
                // there is. Flexible still hands shrinkToFitText below
                // a bounded max width to shrink/ellipsize against (a
                // bare, non-flexible Row child gets an UNBOUNDED main-
                // axis constraint instead — Flutter only bounds a
                // Row's main axis for Expanded/Flexible children —
                // which would overflow), without forcing
                // the Column to consume space it doesn't need.
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title and description each shrink to fit their own
                      // width independently rather than
                      // truncating — down to 75% of their natural font size,
                      // past which the line ellipsizes instead. The
                      // description tries Roboto's condensed glyph width
                      // first, before shrinking its font size at all.
                      shrinkToFitText(Text(headerLines.title)),
                      if (refsLine.isNotEmpty)
                        shrinkToFitText(
                          Text(
                            refsLine,
                            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: HaloTokens.of(context)['header.text'].withValues(alpha: 0.85)),
                          ),
                          condensed: true,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// How far from the header's leading edge a click opens the setup sheet at
/// the least, whatever the title's length: the title is a short target for
/// the one thing the header is most often clicked for.
const double _setupZoneMinWidth = 360;

/// How far past the end of the title the zone reaches, where the header has
/// the room.
const double _setupZoneMargin = 96;

/// Sizes the title control to its content plus [extra], and at least
/// [minWidth], out of whatever width the header leaves it — so the zone that
/// opens setup grows into spare room and never takes room from the title.
/// A Padding or a min-width box would be laid out first and squeeze the title
/// as the header narrows.
class _SetupZone extends SingleChildRenderObjectWidget {
  const _SetupZone({required this.minWidth, required this.extra, super.child});

  final double minWidth;
  final double extra;

  @override
  _RenderSetupZone createRenderObject(BuildContext context) => _RenderSetupZone(minWidth, extra, Directionality.of(context));

  @override
  void updateRenderObject(BuildContext context, _RenderSetupZone renderObject) => renderObject
    ..minWidth = minWidth
    ..extra = extra
    ..textDirection = Directionality.of(context);
}

class _RenderSetupZone extends RenderShiftedBox {
  _RenderSetupZone(this._minWidth, this._extra, this._textDirection) : super(null);

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  double _minWidth;
  set minWidth(double value) {
    if (value == _minWidth) return;
    _minWidth = value;
    markNeedsLayout();
  }

  double _extra;
  set extra(double value) {
    if (value == _extra) return;
    _extra = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.constrain(Size(_minWidth, 0));
      return;
    }
    child.layout(constraints.loosen(), parentUsesSize: true);
    size = constraints.constrain(Size(math.max(child.size.width + _extra, _minWidth), child.size.height));
    // Leading-aligned and vertically centred within the zone.
    final dy = (size.height - child.size.height) / 2;
    (child.parentData! as BoxParentData).offset = _textDirection == TextDirection.rtl ? Offset(size.width - child.size.width, dy) : Offset(0, dy);
  }
}
