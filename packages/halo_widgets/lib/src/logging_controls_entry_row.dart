// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The logging panel's entry row: the callsign, the fields that follow it
// (the reports, the contest exchanges, state, grid) and the log button, laid
// out against whatever width the panel has — or, while an event row is being
// edited, [EventFieldRow] in the fields' place. The panel owns the
// controllers and focus nodes, decides which fields are on and builds the
// button; this widget decides where everything sits and how wide it is
// (docs/design/logging-fields.md § "The three parts", and the squeeze
// concessions [resolveMainFieldLayout] makes when the row is short of room).

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:halo_i18n/halo_i18n.dart';

import 'call_field_text.dart';
import 'keyboard_accessory.dart';
import 'keyboard_dismiss.dart';
import 'logging_controls_command.dart';
import 'logging_controls_autoadvance.dart';
import 'logging_controls_exchange.dart';
import 'logging_controls_metrics.dart';
import 'platform_chrome.dart';
import 'rebuild_between_frames.dart';
import 'semantic_id.dart';
import 'text_formatters.dart';

/// A main field as the panel hands it over: its text and its focus. Which
/// controller is which never changes; only whether and where it is drawn.
typedef MainFieldSlot = ({TextEditingController controller, FocusNode focus});

/// A report field, with the label the panel resolved for it.
typedef RstFieldSlot = ({FocusNode focus, TextEditingController controller, String label});

/// The entry row. See the file comment.
class LoggingEntryRow extends StatefulWidget {
  const LoggingEntryRow({
    super.key,
    required this.call,
    required this.sent,
    required this.rcvd,
    required this.rstPlaceholder,
    required this.rstAdvanceWhen,
    required this.onRstComplete,
    required this.numericKeyboardType,
    required this.exchange,
    required this.textControls,
    this.ourControls = const [],
    this.theirsFirst = false,
    required this.state,
    required this.stateHint,
    required this.onStateChanged,
    required this.grid,
    required this.gridHint,
    required this.onGridChanged,
    required this.command,
    required this.virtualSpace,
    required this.commandVirtualSpace,
    required this.enabled,
    required this.leftieMode,
    required this.buttonWidth,
    required this.submitButton,
    required this.eventFields,
    required this.onSubmitted,
    required this.onExchangeSubmitted,
    this.onCallTyped,
    this.autofocus = true,
  });

  /// The callsign field — `Expanded` over whatever the others leave it, and
  /// never squeezed.
  final MainFieldSlot call;

  /// The report fields, each null when the panel shows none.
  final RstFieldSlot? sent;
  final RstFieldSlot? rcvd;

  /// The hint a blank report field shows, or null while editing a saved
  /// record (there a blank field is stored data, not a stand-in).
  final String? rstPlaceholder;

  /// The reports' `autoadvanceWhen`, or null when they don't move on by
  /// themselves (the setting is off, or the mode's reports have no complete
  /// length); [onRstComplete] moves focus on when one matches.
  final RegExp? rstAdvanceWhen;
  final VoidCallback onRstComplete;

  /// The keyboard for the numeric-leaning fields (the reports, numeric
  /// exchanges) where the platform wants one — null keeps the field's
  /// default. See the panel's `_numbersAndPunctuationOnIOS`.
  final TextInputType? numericKeyboardType;

  /// The contest exchange fields, and the controls of theirs that declare
  /// them, drawn with Rcvd, State and Grid — see the panel's `_textControls`
  /// for why they are primary fields.
  final ExchangeFieldsModel exchange;
  final Iterable<Map<String, dynamic>> textControls;

  /// The exchange controls that are ours rather than theirs — our serial
  /// ([isOurLoggingControl]) — drawn with Sent.
  final Iterable<Map<String, dynamic>> ourControls;

  /// Their fields — Rcvd, State, Grid and [textControls] — before ours —
  /// Sent and [ourControls] — rather than after
  /// ([LoggingPreferences.switchSentRcvd]).
  final bool theirsFirst;

  /// The State and Grid fields, null when the panel doesn't show them, with
  /// the guessed value (from a callsign lookup) each shows as a faint
  /// placeholder while empty — never pre-filled as a real value.
  final MainFieldSlot? state;
  final String? stateHint;
  final ValueChanged<String> onStateChanged;
  final MainFieldSlot? grid;
  final String? gridHint;
  final ValueChanged<String> onGridChanged;

  /// Whether the call field is in a command's free-text mode, which changes
  /// what it accepts and how it capitalizes.
  final CommandInterpretationModel command;

  /// The on-screen-keyboard Space interceptors: [virtualSpace] on every
  /// primary field, [commandVirtualSpace] on the call field in command
  /// free-text mode — see [VirtualSpaceFormatter].
  final VirtualSpaceFormatter virtualSpace;
  final VirtualSpaceFormatter commandVirtualSpace;

  /// False while the form is locked (a staged or already-deleted row).
  final bool enabled;

  /// Log button on the left, for a left-handed operator.
  final bool leftieMode;

  /// The log button's width — its measured diameter, or the first-frame
  /// fallback — which the row is reserved against.
  final double buttonWidth;

  /// The log button itself, built by the panel (it measures it, decides
  /// whether it is enabled and colours it).
  final Widget submitButton;

  /// When set, an event row is being edited: it takes the fields' place, and
  /// none of the QSO fields are built. See [EventFieldRow].
  final Widget? eventFields;

  /// Enter in the call field or a fixed field: log.
  final VoidCallback onSubmitted;

  /// Enter in an exchange field, which may be picking a suggestion instead.
  final VoidCallback onExchangeSubmitted;

  /// The operator's own edit of the call field — see
  /// [LoggingSession.onCallTyped].
  final VoidCallback? onCallTyped;

  /// Whether the callsign field takes the default focus on mount. Under SO2R
  /// only set A's does: two autofocused fields would leave it with whichever
  /// mounted last.
  final bool autofocus;

  @override
  State<LoggingEntryRow> createState() => _LoggingEntryRowState();
}

class _LoggingEntryRowState extends State<LoggingEntryRow> with RebuildsBetweenFrames {
  /// Whether the last layout left some main field under its ideal width
  /// ([resolveMainFieldLayout]). A squeezed row hands the focused field its
  /// ideal back, which only happens if a focus change
  /// rebuilds — and off a squeezed row it would be a rebuild that changes
  /// nothing, so the focus listener is gated on this.
  bool _squeezed = false;

  /// The trailing fields' focus nodes this row listens to. They are the
  /// panel's and the exchange model's — never disposed here.
  final _watched = <FocusNode>{};

  @override
  void dispose() {
    _watchFields(const []);
    super.dispose();
  }

  /// Re-registered from inside layout, over the fields the row is about to
  /// build — never from a widget update. A layout is the only place a field
  /// is known to exist: asking the exchange model for a node outside one
  /// mints an orphan with no context (a panel kept alive in a hidden tab
  /// updates without laying out), which focus traversal null-checks while
  /// sorting. The set is small and the listener only marks dirty, so it is
  /// replaced whole rather than diffed.
  void _watchFields(List<MainField> fields) {
    for (final node in _watched) {
      node.removeListener(_onFieldFocusChanged);
    }
    _watched
      ..clear()
      ..addAll(fields.map((f) => f.focusNode));
    for (final node in _watched) {
      node.addListener(_onFieldFocusChanged);
    }
  }

  void _onFieldFocusChanged() {
    if (_squeezed) rebuildBetweenFrames();
  }

  /// The geometry the row was last laid out against, so a change in the space
  /// available can be told apart from a change in what wants it — see
  /// [_widthDuration].
  (double, double)? _lastRowGeometry;

  /// How long the fields take to reach a new width: [fieldWidthDuration] when
  /// the space available hasn't changed, and **instantly** when it has.
  ///
  /// Animating a resize would be worse, not better. The callsign is `Expanded`
  /// and so is never animated — it takes whatever the others leave, the moment
  /// they leave it. Animate the others through a window drag and the callsign
  /// spends the whole gesture absorbing their lag, jittering while every field
  /// beside it glides. A focus change is the opposite case: nothing else about
  /// the row is moving, so the one field that is should be followed rather than
  /// snapped at.
  ///
  /// [buttonWidth] counts as much as [rowWidth]: it is measured off the
  /// rendered row, so the first frame of a freshly opened panel always resolves
  /// against the fallback and the second against the real thing. Left out, that
  /// correction would animate — the whole row visibly gliding a few pixels
  /// every time the panel appears.
  Duration _widthDuration(double rowWidth, double buttonWidth) {
    final geometry = (rowWidth, buttonWidth);
    final changed = _lastRowGeometry != geometry;
    _lastRowGeometry = geometry;
    return changed ? Duration.zero : fieldWidthDuration;
  }

  /// One of the narrow secondary logging fields — Sent, Rcvd, State, Grid —
  /// which share everything but their controller/label and a couple of
  /// input-shaping knobs. Amateur-radio codes, not prose: stop the
  /// soft keyboard from autocorrecting, spell-checking, suggesting, or
  /// smart-punctuating the value into garbage (autocorrect:false also turns
  /// off iOS spell check; the smart types stop "-" → "–"). Uppercased like
  /// all logging input, and Enter logs.
  ///
  /// [width] and [padding] are resolved by [resolveMainFieldLayout], not
  /// chosen here: the field's ideal ([FieldChars]) whenever the row has room,
  /// up to its max when it has more, and down to its min when it doesn't.
  Widget _fixedField(
    BuildContext context, {
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required double width,
    required double padding,
    required Duration duration,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.none,
    TextInputFormatter? filter,
    TextInputFormatter? advance,
    String? hintText,

    /// Only for a field that tracks whether the operator has touched it.
    /// Typing already reaches the controller's own listeners, so a field with
    /// nothing extra to record omits this rather than passing a no-op.
    ValueChanged<String>? onChanged,
  }) {
    return AnimatedContainer(
      duration: duration,
      curve: Curves.easeOut,
      width: width,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        selectAllOnFocus: false,
        enabled: widget.enabled,
        style: mainFieldStyle(context, fontWeight: FontWeight.w500),
        cursorHeight: mainFieldCursorHeight(context),
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        autocorrect: false,
        enableSuggestions: false,
        smartDashesType: SmartDashesType.disabled,
        smartQuotesType: SmartQuotesType.disabled,
        inputFormatters: [widget.virtualSpace, ?filter, const UpperCaseTextFormatter(), ?advance],
        decoration: mainFieldDecoration(context, label, hintText: hintText, horizontalPadding: padding),
        onChanged: onChanged,
        onEditingComplete: () => finishEditingWithoutBlur(controller),
        onSubmitted: (_) => widget.onSubmitted(),
      ),
    );
  }

  /// A report field, Sent or Rcvd.
  MainField _rstMainField(BuildContext context, RstFieldSlot field) => (
    gapBefore: mainFieldGap,
    chars: rstFieldChars,
    focusNode: field.focus,
    build: (width, padding, duration) => _fixedField(
      context,
      controller: field.controller,
      focusNode: field.focus,
      label: autoAdvanceLabel(field.label, advances: widget.rstAdvanceWhen != null),
      width: width,
      padding: padding,
      duration: duration,
      advance: switch (widget.rstAdvanceWhen) {
        final complete? => AdvanceWhenFormatter(complete, widget.onRstComplete),
        null => null,
      },
      // Letters are legitimate in RSTs (CW's "5NN" shorthand, aurora
      // "59A") and the Edit QSO pane accepts them — a digits-only
      // filter here would silently strip a pane-saved letter on the
      // next keystroke, since filtering formatters re-run over the
      // whole text.
      keyboardType: widget.numericKeyboardType,
      filter: FilteringTextInputFormatter.allow(RegExp(r'[0-9a-zA-Z+\-]')),
      hintText: widget.rstPlaceholder,
    ),
  );

  /// [controls] as main fields. Consecutive controls sharing a `group` make
  /// one pill: a hairline between them — the panel showing through — and
  /// corners only at its ends.
  List<MainField> _exchangeMainFields(List<Map<String, dynamic>> controls) => [
    for (final (index, control) in controls.indexed)
      (
        gapBefore: index > 0 && joinsGroup(controls[index - 1], control) ? segmentDividerWidth : mainFieldGap,
        chars: exchangeFieldChars(control['input'] as Map?, key: control['key'] as String?),
        focusNode: widget.exchange.focusFor(control['key'] as String),
        build: (width, padding, duration) => ExchangeField(
          model: widget.exchange,
          control: control,
          joinsPrevious: index > 0 && joinsGroup(controls[index - 1], control),
          joinsNext: index + 1 < controls.length && joinsGroup(control, controls[index + 1]),
          enabled: widget.enabled,
          width: width,
          padding: padding,
          duration: duration,
          virtualSpace: widget.virtualSpace,
          numericKeyboardType: widget.numericKeyboardType,
          onSubmitted: widget.onExchangeSubmitted,
        ),
      ),
  ];

  /// State or Grid.
  MainField _theirFixedField(
    BuildContext context,
    MainFieldSlot slot, {
    required FieldChars chars,
    required String label,
    required String? hint,
    required ValueChanged<String> onChanged,
  }) => (
    gapBefore: mainFieldGap,
    chars: chars,
    focusNode: slot.focus,
    build: (width, padding, duration) => _fixedField(
      context,
      controller: slot.controller,
      focusNode: slot.focus,
      label: label,
      width: width,
      padding: padding,
      duration: duration,
      textCapitalization: TextCapitalization.characters,
      hintText: hint,
      onChanged: onChanged,
    ),
  );

  /// The main logging fields that follow the callsign, in row order: ours —
  /// Sent and our serial — and theirs — Rcvd, State, Grid and their
  /// exchange — each kept together, in the order [theirsFirst] says.
  ///
  /// The single source of truth for both [resolveMainFieldLayout] and the row
  /// that renders them in [build], so a field can never be in the layout
  /// arithmetic and missing from the row (or the reverse) — the same drift
  /// the panel's `_primaryFields` exists to prevent for the keyboard, and the
  /// same order.
  ///
  /// The gaps belong to the POSITION, not to the field: whichever field opens
  /// a group sits a group gap along from what precedes it, and the rest a
  /// plain field gap — swapping the groups alone would carry the wide gap
  /// into the middle of one.
  ///
  /// The callsign is deliberately not here: it is `Expanded` over whatever
  /// these leave it, and it is never squeezed.
  List<MainField> _trailingMainFields(BuildContext context) {
    final ours = [if (widget.sent case final sent?) _rstMainField(context, sent), ..._exchangeMainFields(widget.ourControls.toList())];
    final theirs = [
      if (widget.rcvd case final rcvd?) _rstMainField(context, rcvd),
      if (widget.state case final state?)
        _theirFixedField(context, state, chars: stateFieldChars, label: t.qsoEditForm.theirState, hint: widget.stateHint, onChanged: widget.onStateChanged),
      if (widget.grid case final grid?)
        _theirFixedField(context, grid, chars: gridFieldChars, label: t.qsoEditForm.theirGrid, hint: widget.gridHint, onChanged: widget.onGridChanged),
      ..._exchangeMainFields(widget.textControls.toList()),
    ];
    return [
      for (final group in widget.theirsFirst ? [theirs, ours] : [ours, theirs])
        for (final (index, field) in group.indexed)
          index == 0 ? (gapBefore: mainFieldGroupGap, chars: field.chars, focusNode: field.focusNode, build: field.build) : field,
    ];
  }

  @override
  Widget build(BuildContext context) {
    // A LayoutBuilder OUTSIDE the IntrinsicHeight below, never within it: a
    // LayoutBuilder cannot answer an intrinsic-dimension query, and
    // IntrinsicHeight asks its whole subtree one. Out here it sees exactly
    // the width the Row will get, which is all `resolveMainFieldLayout`
    // needs.
    return LayoutBuilder(
      builder: (context, constraints) {
        final command = widget.command;

        // An event/annotation row has no callsign or exchange — just a kind
        // label and, for NOTE/TODO, the text (and done state) the annotation
        // commands wrote. Swap the whole main-fields row for that instead of
        // running it through `_trailingMainFields`/`resolveMainFieldLayout`,
        // which only make sense for a QSO's field set.
        if (widget.eventFields case final eventFields?) {
          _watchFields(const []);
          return _withButton([Expanded(child: eventFields)], gapScale: 1);
        }

        var trailingFields = _trailingMainFields(context);
        _watchFields(trailingFields);
        ({MainFieldLayout layout, bool squeezed}) resolve({bool honorFocus = true}) => resolveMainFieldLayout(
          fields: trailingFields,
          maxWidth: constraints.maxWidth,
          buttonWidth: widget.buttonWidth,
          metrics: mainFieldMetrics(context),
          honorFocus: honorFocus,
        );
        // A field declaring `min: 0` is optional: it asks for its ideal as its
        // min, and stays on the row while every field still has its min. Past
        // that it leaves altogether — gap, padding and all — rather than
        // taking the row into the gaps and padding (the first thing given up
        // under min) for a field the operator never types into.
        //
        // Decided with focus set aside: a focused field taking its ideal
        // squeezes the others like any concession, and the optional field
        // shrinks with them — leaving instead would reflow the row under the
        // operator's next keystroke.
        final optional = {
          for (final field in trailingFields)
            if (field.chars.min == 0) field.focusNode,
        };
        if (optional.isNotEmpty) {
          trailingFields = [
            for (final field in trailingFields)
              if (optional.contains(field.focusNode))
                (
                  gapBefore: field.gapBefore,
                  chars: (min: field.chars.ideal, ideal: field.chars.ideal, max: field.chars.max),
                  focusNode: field.focusNode,
                  build: field.build,
                )
              else
                field,
          ];
          if (resolve(honorFocus: false).layout.gapScale < 1) {
            trailingFields = [
              for (final field in trailingFields)
                if (!optional.contains(field.focusNode)) field,
            ];
          }
        }
        final resolved = resolve();
        final (layout: fieldLayout, :squeezed) = resolved;
        _squeezed = squeezed;
        final widthDuration = _widthDuration(constraints.maxWidth, widget.buttonWidth);

        return _withButton(gapScale: fieldLayout.gapScale, [
          Expanded(
            // #236: stable id for agent/browser tooling.
            child: semanticId(
              'field.call',
              // See keyboard_dismiss.dart for which fields opt in.
              TapToDismissEmptyField(
                focusNode: widget.call.focus,
                controller: widget.call.controller,
                // "/" only once a letter makes it a partial callsign: a bare
                // number here is a serial typed ahead or a frequency, which
                // want the decimal separator. Mirrors app-polo's callsign vs
                // numbers mode split (H2kCallsignInput / H2kRSTInput).
                child: NumbersRowExtraKey(
                  extraKey: RegExp('[A-Za-z]').hasMatch(widget.call.controller.text) ? '/' : null,
                  child: TextField(
                    controller: widget.call.controller,
                    focusNode: widget.call.focus,
                    // Desktop platforms (see selectAllOnFocus's default)
                    // select-all on focus by default, which runs *after* the
                    // panel's own focus listener and silently overwrites its
                    // cursor-at-end placement — this is the only way to
                    // actually suppress it.
                    selectAllOnFocus: false,
                    enabled: widget.enabled,
                    // The callsign field is the default focus — except on
                    // mobile with no physical keyboard, where the view starts
                    // unfocused so the operator isn't met with a virtual
                    // keyboard covering half the screen
                    // (docs/design/logging-fields.md). Read per build, not
                    // watched: the channel's answer normally beats navigation
                    // into an operation, and losing that race only costs one
                    // tap.
                    autofocus: widget.autofocus && (!isMobilePlatform || hardwareKeyboardAttached.value),
                    autocorrect: command.mixedCase,
                    enableSuggestions: command.mixedCase,
                    // A command awaiting parameters (expectsParams) switches
                    // the field to free-text entry — spaces allowed, no
                    // callsign character restriction — but stays
                    // uppercase-only unless the command itself declared
                    // `mixedCase: true` (e.g. NOTE, whose parameter is free
                    // prose): all logging input is uppercase unless explicitly
                    // mixed-case.
                    textCapitalization: command.mixedCase ? TextCapitalization.sentences : TextCapitalization.characters,
                    // In command free-text modes a space is a literal parameter
                    // character, so those modes take the narrower interceptor:
                    // it stands aside for every space but the double-space that
                    // leaves the field. Normal callsign mode routes every space
                    // to focus/command handling. Asked via
                    // [CommandInterpretationModel.fieldAcceptsSpaces], the same
                    // getter the panel's Space handler uses to decide the exit —
                    // the two must never disagree about the field's mode.
                    inputFormatters: !command.fieldAcceptsSpaces
                        ? [
                            widget.virtualSpace,
                            FilteringTextInputFormatter.allow(RegExp('[$callsignCharacters]')),
                            if (isMobilePlatform) MobileDotToSlashFormatter(),
                            const UpperCaseTextFormatter(),
                          ]
                        : command.mixedCase
                        ? [widget.commandVirtualSpace]
                        : [widget.commandVirtualSpace, const UpperCaseTextFormatter()],
                    style: mainFieldStyle(context, fontWeight: FontWeight.w500),
                    cursorHeight: mainFieldCursorHeight(context),
                    decoration: mainFieldDecoration(context, t.loggingControls.theirCall, horizontalPadding: fieldLayout.fieldPadding),
                    // `onChanged`, not the controller: it hears only what the
                    // operator entered, never the panel's own writes.
                    onChanged: widget.onCallTyped == null ? null : (_) => widget.onCallTyped!(),
                    onEditingComplete: () => finishEditingWithoutBlur(widget.call.controller),
                    onSubmitted: (_) => widget.onSubmitted(),
                  ),
                ),
              ),
            ),
          ),
          // Declared and sized in `_trailingMainFields` /
          // `resolveMainFieldLayout` above, so the row and the width
          // arithmetic can't disagree about which fields are on and how
          // much room they take. The gaps carry the same scale as the
          // padding inside the fields — they are given up together, as one
          // concession.
          for (var i = 0; i < trailingFields.length; i++) ...[
            SizedBox(width: trailingFields[i].gapBefore * fieldLayout.gapScale),
            // Keyed by field, so a field leaving the row (an optional one)
            // never hands its slot's state — a focused text field — to the
            // field after it.
            KeyedSubtree(
              key: ObjectKey(trailingFields[i].focusNode),
              child: trailingFields[i].build(fieldLayout.widths[i], fieldLayout.fieldPadding, widthDuration),
            ),
          ],
        ]);
      },
    );
  }

  /// The row's frame around [fields]: the log button at the trailing end, or
  /// the leading one for a left-handed operator, a gap along from them.
  ///
  /// IntrinsicHeight + stretch, rather than a guessed pixel height, so the
  /// submit button (an AspectRatio circle) is guaranteed to exactly match
  /// whatever height the text fields actually render at — not an eyeballed
  /// constant that drifts if their font size, padding, or text scale ever
  /// changes.
  ///
  /// The button is keyed HERE, on the widget actually sitting in
  /// `Row.children`, because leftieMode moves it between the Row's first and
  /// last slot: without that key Flutter's positional matching sees a plain,
  /// unkeyed widget at each slot and treats the move as two unrelated widgets
  /// (drop one, mount another) rather than one widget relocating. Harmless on
  /// its own, but doing it while a Dialog route is simultaneously open above
  /// this screen (the settings dialog, for one) corrupts the semantics tree —
  /// `identical(childRenderObject, parentRenderObject)` asserting in
  /// RenderObject.computeChildGeometry — a live crash toggling Leftie Mode
  /// from that dialog. A key the panel put on the button would not do: it is
  /// this Row that moves it.
  Widget _withButton(List<Widget> fields, {required double gapScale}) {
    final button = KeyedSubtree(key: const ValueKey('logging-controls-submit-button'), child: widget.submitButton);
    final gap = SizedBox(width: logButtonGap * gapScale);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.leftieMode) ...[button, gap],
          ...fields,
          if (!widget.leftieMode) ...[gap, button],
        ],
      ),
    );
  }
}
