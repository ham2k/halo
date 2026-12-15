// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operations open in a view: what the command palette, deep links and
// extensions reach the operation in front through, which are open, and
// where a command's answer is said.

part of 'halo_services.dart';

/// How long an action's answer stays in the status bar
/// ([_OperationStack.reportCommandOutcome]).
const commandOutcomeShownFor = Duration(seconds: 10);

mixin _OperationStack {
  StatusBarService get statusBar;
  CatService get cat;
  SharedOperationSync get sharedSync;
  void updatePeerSharing();

  /// One open Operation View's command context, for the ⌘K dialog: the
  /// operation as command hooks expect it, plus the logging panel's action
  /// dispatcher while one is mounted.
  ///
  /// These live on a STACK rather than in a single slot, because open
  /// operations nest — the palette can open operation B from inside operation
  /// A. A slot cleared on dispose leaves A silently context-less after B pops,
  /// even though A's logging panel is still mounted and visible; a stack
  /// simply reveals A's entry again. Entries are removed by identity, so the
  /// same operation opened twice is two independent entries.
  final List<OperationCommandContext> _operationStack = [];

  /// Views whose route is popped, still animating out: off the stack, so
  /// never in front, but their operations still open ([openOperationUuids])
  /// until they are disposed.
  final List<OperationCommandContext> _leavingOperations = [];

  /// The front-most open operation, as the `{...operation.data, 'uuid': …}`
  /// map command hooks expect (the uuid is what lets them reach
  /// `ctx.getOperation` / `ctx.getQsos`; see `logging_controls_fields.dart`'s
  /// `_operationDataForCommands`). Chasing's stand-in while Chasing is on
  /// screen with none open over it; null wherever else no operation is open:
  /// Home, Settings.
  ///
  /// The ⌘K command dialog reads this so operation-scoped commands (SEED,
  /// NOTE, SPOT) run against the open operation instead of coming back with
  /// their "needs an open operation" error. It exists because the operation is
  /// otherwise route-local state inside `OperationView`, which a global
  /// keyboard shortcut has no path to. When the app grows real multi-window
  /// support (docs/design/user-interface.md, "Future directions"), this
  /// becomes per-window rather than app-wide.
  Map<String, dynamic>? get currentOperationContext => _operationStack.isEmpty ? null : _operationStack.last.operation;

  /// The front-most logging panel's `CommandAction` dispatcher, or null when
  /// no operation is open.
  ///
  /// The QSO-scoped actions — `setVfo`, `addQso`, `updateQso`,
  /// `setCallField`, `sendSpots`, `autoRespot` — can only be applied by the widget that owns
  /// the in-progress QSO and its controllers. Without this a "20M" run from
  /// the ⌘K dialog interprets fine, returns `setVfo`, and then silently does
  /// nothing. Routing the whole batch through here instead makes a command
  /// from the palette behave exactly as if it had been typed into the call
  /// field — `LoggingControls`' dispatcher handles the app-scoped actions too.
  CommandActionsDispatcher? get currentCommandDispatch => _operationStack.isEmpty ? null : _operationStack.last.dispatch;

  /// The front-most open operation's stack entry, or null when none is open.
  ///
  /// How a `/qso` deep link reaches the operation the operator is already in
  /// rather than pushing a second copy of it. The whole entry, not just its
  /// `suggestQso`, because the caller also has to ask whether that operation
  /// is the visible route before deciding what to tell the operator. Same
  /// stack, same reasoning as [currentCommandDispatch].
  OperationCommandContext? get frontOperationContext => _operationStack.isEmpty ? null : _operationStack.last;

  /// The uuids of the operations open in a view, the front one last — one
  /// whose view is still animating out first. Not Chasing's stand-in: no
  /// operation has its uuid.
  List<String> get openOperationUuids => [
    for (final entry in [..._leavingOperations, ..._operationStack])
      if (!entry.chasing) entry.uuid,
  ];

  /// Where a command action's message goes: the command bar that is running a
  /// command right now, on its own response line, rather than the status bar
  /// (see [runCommandAction]). Returns whether it could show it.
  ///
  /// A sink here rather than a parameter because a command bar does NOT
  /// dispatch most commands itself: with an operation open the whole action
  /// batch goes to the front-most logging panel ([currentCommandDispatch]),
  /// whose own handler is the one that ends up calling [runCommandAction]. So
  /// the message comes back through code the bar never touches, and this is
  /// the only thing they share.
  ///
  /// Set for the duration of ONE command's dispatch by `CommandEngine`, not
  /// for a bar's lifetime: every action's message arrives inside that awaited
  /// window, and a slot held open longer catches messages from commands typed
  /// somewhere else entirely — a SPOT started in the call field, answering
  /// seconds later on a palette that has since opened, blanking the card and
  /// dismissing itself over a command the operator never typed there.
  bool Function(String message, {bool failed})? commandResponseSink;

  /// Says [outcome] where `runCommandAction` says an action's answer: the
  /// command bar waiting on it ([commandResponseSink]), else the status bar —
  /// also for an action a logging panel runs itself, such as SWAP on its key —
  /// for [commandOutcomeShownFor], as an answer to one press and not a state.
  void reportCommandOutcome(CommandActionOutcome outcome) {
    final sink = commandResponseSink;
    if (sink == null || !sink(outcome.text, failed: outcome.failed)) {
      statusBar.setMessage(key: 'commandAction', text: outcome.text, dismissAfter: commandOutcomeShownFor);
    }
  }

  /// The last command response a ⌘K palette showed, and when that palette
  /// closed — what reopening it soon after puts back (command_dialog.dart).
  /// Kept here because every open is a fresh State.
  ({String text, bool failed})? lastPaletteResponse;
  int? lastPaletteClosedAt;

  /// The Chasing view's entry, from [openChasingContext] to
  /// [closeChasingContext] — kept while the view is mounted, so its logging
  /// panel's dispatcher reaches it ([setCommandDispatchFor]) whether or not it
  /// is on screen. On the stack only while it is ([showChasingContext]).
  OperationCommandContext? _chasingContext;

  /// The entry the Chasing view fills in as an Operation View fills its own,
  /// for an operation's place in front while it is on screen.
  OperationCommandContext openChasingContext() => _chasingContext = OperationCommandContext.forChasing();

  void closeChasingContext(OperationCommandContext entry) {
    hideChasingContext(entry);
    if (identical(_chasingContext, entry)) _chasingContext = null;
  }

  /// Chasing on screen is in front as an operation is: ⌘K's commands, an
  /// extension's suggestions and draft changes, a `/qso` link, SET/SHOW, the
  /// style tracking and a peer's keying all reach it. At the BOTTOM of the
  /// stack, so an operation opened over it stays in front of it.
  void showChasingContext(OperationCommandContext entry) {
    if (_operationStack.contains(entry)) return;
    _operationStack.insert(0, entry);
    _noteFrontOperation();
  }

  void hideChasingContext(OperationCommandContext entry) {
    if (_operationStack.remove(entry)) _noteFrontOperation();
  }

  /// The operation in front, as the CAT service tracks styles and offers
  /// peers its keying by: Chasing's stand-in when it is the one. Its SO2R set
  /// becomes the operator's radio — without that, the view coming back to the
  /// front keys the radio of the set chosen in the one that just left it.
  void _noteFrontOperation() {
    final front = _operationStack.lastOrNull;
    cat.frontOperation = front?.uuid;
    if (front != null) cat.noteOperatorRadio(front.operatorSet, duringBuild: true);
  }

  /// [uuid]'s logging panel is now in SO2R set [set]: the operator's radio
  /// while its view is in front, and once it comes back there. A panel behind
  /// another view moves nothing on the air.
  ///
  /// A panel hosted by a view passes that view's own [entry]: once the view
  /// has left the stack, still animating out, the same operation may be open
  /// in another view, which a lookup by [uuid] would find instead.
  void noteOperatorSetFor(String uuid, String set, {OperationCommandContext? entry}) {
    entry ??= [..._operationStack.reversed, ?_chasingContext].where((open) => open.uuid == uuid).firstOrNull;
    // A panel no view registered — a bare panel in a test — is alone on
    // screen, so it is the one in front.
    if (entry == null) return cat.noteOperatorRadio(set);
    entry.operatorSet = set;
    if (identical(entry, _operationStack.lastOrNull)) cat.noteOperatorRadio(set);
  }

  /// An operation-only command (OPER, POSITION, START…) that found no
  /// operation under [uuid]. ⌘K offers those commands in Chasing, which is in
  /// front as an operation is but has none to change, so there the refusal
  /// says why — [inChasing] where the command has its own answer — rather
  /// than asking for an operation the operator sees one standing in for.
  CommandActionOutcome noOperationFor(String uuid, {String? inChasing}) {
    final chasing = uuid.isEmpty && (frontOperationContext?.chasing ?? false);
    return (text: chasing ? inChasing ?? t.commands.notInChasing : t.commands.noOperationOpen, failed: true);
  }

  /// Registers a newly opened Operation View and returns its entry, which the
  /// caller fills in as its operation loads, passes to [leaveOperationContext]
  /// once its route is popped, and must pass back to [closeOperationContext]
  /// on dispose.
  OperationCommandContext openOperationContext(String uuid) {
    final entry = OperationCommandContext(uuid);
    _operationStack.add(entry);
    _noteFrontOperation();
    updatePeerSharing();
    return entry;
  }

  /// Takes [entry] out of front as its route is popped: the view underneath
  /// is current from then on, and until its entry is in front its keys act
  /// on the leaving view's SO2R set. Its operation stays open — to peers,
  /// extensions and sync — until [closeOperationContext], when the view is
  /// gone: a shared operation's purge waits on that, and would otherwise run
  /// under a view still mounted.
  void leaveOperationContext(OperationCommandContext entry) {
    if (!_operationStack.remove(entry)) return;
    _leavingOperations.add(entry);
    _noteFrontOperation();
  }

  /// Removes [entry] by identity, so a disposing view can never take a
  /// still-live one's place with it.
  void closeOperationContext(OperationCommandContext entry) {
    _leavingOperations.remove(entry);
    if (_operationStack.remove(entry)) _noteFrontOperation();
    updatePeerSharing();
    if (!openOperationUuids.contains(entry.uuid)) sharedSync.notifyClosed(entry.uuid);
  }
}
