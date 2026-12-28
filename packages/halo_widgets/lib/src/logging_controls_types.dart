// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the logging panel is wired up with: the callbacks the app hands
// `LoggingControls` so the panel can look a callsign up, run a command, score
// a contact, spot it, and tell the app what the operator is composing — and
// the groups those arrive in, one per concern the panel has.
//
// Their own file because they are the panel's INTERFACE rather than any of its
// behaviour — the app reads these to know what it owes the panel, and reading
// them should not mean opening the panel itself.

import 'package:flutter/widgets.dart';
import 'package:halo_core/halo_core.dart';

import 'call_info_summary.dart';
import 'draft_suggestions.dart';
import 'inline_markdown.dart';
import 'keyboard_accessory.dart';
import 'logging_controls_controller.dart';
import 'logging_controls_esm.dart';
import 'operation_lifecycle_spec.dart';
import 'qso_list_walk.dart';
import 'ref_text_input.dart';
import 'secondary_control_row.dart' show SecondaryControlSpec;

/// Async callsign enrichment (name, location, grid…) from lookup sources —
/// the hardcoded callsign-annotation pre-step plus every registered
/// `lookup` hook, merged with locationScope-aware rules. `qso`/`operation`
/// give QSO-scoped hooks (e.g. POTA) access to refs already on the
/// in-progress QSO; `online: false` asks every hook to skip network access,
/// for a fast local-data-only preview pass. Returns `{lookups, guess}`, or
/// null meaning "nothing known". Must never throw.
///
/// `recentContext` additionally runs the lookup sources whose answer only
/// makes sense for a contact being composed right now — spot history, and
/// whatever else comes to describe what a station is doing at this moment.
/// Optional (defaulting to false in implementations) so a caller that only
/// wants to know who a callsign belongs to needn't say so.
typedef CallLookup =
    Future<Map<String, dynamic>?> Function(
      String call, {
      required Map<String, dynamic> qso,
      required Map<String, dynamic> operation,
      required bool online,
      bool recentContext,
    });

/// When the log's earlier contacts with [call] started (epoch millis) — the
/// compact call-info's worked-before pill. [excludingQsoUuid] is the QSO
/// being edited, when there is one, so its own row is not a prior contact.
/// Fetched by the app layer, which owns the log; the widget only asks.
typedef WorkedBefore = Future<List<int>> Function(String call, {String? excludingQsoUuid});

/// Tries the input as an extension-registered command (band/freq/mode
/// shortcuts, and eventually spotting/operator commands). Returns a
/// field-change map (`{freq?, band?, mode?}`) or a named `{action: ...}`
/// (e.g. `SYNCALL`), or null for "not a command". Must never throw.
/// [execute] is true only for the final call made right before actually
/// running a complete interpretation — see CommandHook.interpret's `execute`
/// doc (extensions/sdk/src/types.ts): a hook whose `commands` are expensive
/// to compute (e.g. SEED) may return a cheap describe-only result otherwise,
/// since this is also the function called on every typing-debounce preview.
typedef CommandInterpreter = Future<Map<String, dynamic>?> Function(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute]);

/// Handles a named command action — a closed set the core recognizes, not
/// arbitrary state (DESIGN.md §4). `params` carries whatever JSON payload
/// came with that action (e.g. `devNotice`'s icon/title/text).
typedef CommandActionHandler = Future<void> Function(String action, [Map<String, dynamic>? params]);

/// Applies a command's `CommandAction`s. This widget's own dispatcher is the
/// only one that can service the QSO-scoped fields — `setVfo`, `addQso`,
/// `updateQso`, `setCallField`, `sendSpots`, `autoRespot` all need the live in-progress QSO
/// and controllers — so it hands this out via
/// [CommandHooks.onDispatcherChanged] for callers outside the logging
/// panel (the ⌘K command dialog) to route through instead of reimplementing.
typedef CommandActionsDispatcher = Future<void> Function(List<dynamic> actions, {bool skipOnlineLookup});

/// Which `spots` hooks currently offer self- or other-spotting — `qso: null`
/// asks about self-spotting the operation, `qso` set asks about spotting
/// that QSO's station. Mirrors `ExtensionService.suggestSpotSources`.
typedef SuggestSpotSources = Future<List<Map<String, dynamic>>> Function({required Map<String, dynamic> operation, Map<String, dynamic>? qso});

/// Posts a spot via every hook in `sources` and returns `{hookKey:
/// PostResult}`. Mirrors `ExtensionService.sendSpot`.
typedef SendSpot =
    Future<Map<String, Map<String, dynamic>>> Function({
      required List<Map<String, dynamic>> sources,
      required Map<String, dynamic> operation,
      Map<String, dynamic>? qso,
      double? freq,
      String? mode,
      String? comment,
      String? spotterCall,
    });

/// Builds the info area's default (no-call) statistics — 0–2 preformatted
/// lines ("{n} QSOs in {time}", "{rate} Q/h for last 10"). The app layer owns
/// the i18n and number/duration formatting; it reads the current time itself,
/// so the widget's 1 Hz clock ticker keeps a live "since last" figure fresh.
/// An empty list renders nothing.
///
/// [closed] is set where the panel shows a paused or finished log's read in
/// place of the entry row — the lock decides it, not the status, since an
/// operator composing into a closed log has the live info area back.
typedef OperationStatsLines = List<String> Function(List<Qso> qsos, {bool closed});

/// Formats the call-info panel's line-1 location string from a lookup `guess`
/// — distance (and bearing, if the setting is on) plus a location label — or
/// null when there's nothing to show. The app layer owns the distance units,
/// the bearing setting, and the operation's own grid; the widget renders the
/// entity flag (`guess['flag']`) alongside whatever this returns.
typedef CallLocationLine = String? Function(Map<String, dynamic> guess);

/// Scores the in-progress QSO for the call-info notices line — returns
/// `{notices, alerts}` lists of scoring keys, or null. Mirrors
/// `ExtensionService.scoreQso`.
typedef ScoreQso =
    Future<Map<String, dynamic>?> Function({
      required Map<String, dynamic> operation,
      required Map<String, dynamic> qso,
      String? excludeUuid,
      List<Map<String, dynamic>>? segments,
    });

/// Fires when the current call-info changes (call/lookup/score), or null when
/// the call-info panel isn't showing. Deduped by the widget.
typedef CallInfoChanged = void Function(CallInfoData? info);

/// The QSO being composed, in QSON, as it stands right now — the same shape
/// that would be logged if the operator hit Enter.
typedef QsoDraftChanged = void Function(Map<String, dynamic> qso);

/// The local spot for the station being worked: [key] names it for as long
/// as the panel follows it, and [qso] is the draft it is made from, or null
/// to take the spot back — see [LoggingSession.onDraftSpot]. True when a
/// spot stands under [key] afterwards.
typedef DraftSpotChanged = bool Function(String key, Map<String, dynamic>? qso);

/// A band tag: [text] marks the band at [at] (`freq`, `band`, `mode`) — see
/// [LoggingSession.onBandTag]. True when the host took it.
typedef BandTagPosted = bool Function(String text, Map<String, dynamic> at);

/// Takes down the local spots within a signal's width of [at] (`freq`,
/// `band`, `mode`) — see [LoggingSession.onClearLocalSpots].
typedef LocalSpotsCleared = void Function(Map<String, dynamic> at);

/// One main logging field, as a peer's panel renders it: what it is called,
/// what the operator typed, and the suggestion standing in while they have
/// not. An empty [value] beside a [hint] is the app's answer; a non-empty
/// [value] is the operator's own.
typedef PeerDraftField = ({String key, String label, String value, String? hint});

/// The draft, plus the main logging fields in the order the sender's own row
/// shows them — see [LoggingSession.onPeerDraftChanged].
typedef PeerDraftChanged = void Function(Map<String, dynamic> qso, List<PeerDraftField> fields);

/// A failed write, reported to the host. [context] names the write —
/// `loggingControls:log` for a contact, `loggingControls:operator` for the
/// Operator control's — and [told] says the panel showed its own failure
/// message in the info area, which it does while it is mounted; the host's
/// generic notice would stack on top of it (docs/design/error-reporting.md).
typedef WriteErrorHandler = void Function(Object error, StackTrace stackTrace, {required String context, required bool told});

/// The log the panel writes to and reads: the operation, its repository and
/// QSOs, and what the app hears when a contact lands, is deleted or restored,
/// or fails to write.
class LogHooks {
  const LogHooks({
    required this.operation,
    required this.qsosRepository,
    this.lifecycle,
    this.serialNumbers,
    this.qsos = const [],
    this.onLogged,
    this.onQsoDeleted,
    this.onQsoUndeleted,
    this.onCallListLogged,
    this.decorateQsoBeforeSave,
    this.onWriteError,
    this.operationsRepository,
    this.member,
  });

  final Operation operation;
  final QsosRepository qsosRepository;

  /// The operation's lifecycle: what state it is in and the transitions to
  /// offer (docs/design/data-model.md §The Log Data). Null leaves the panel
  /// exactly as it was before the lifecycle existed — the experiment's off
  /// state, and every test that does not ask for it.
  final OperationLifecycleSpec? lifecycle;

  /// Where a `kind: 'serial'` control gets the number it shows while a
  /// contact is composed (docs/design/contests.md §5.8.1). Null falls back to
  /// the sequence's `peek` — the single-device answer, and every test's.
  final SerialNumberSource? serialNumbers;

  /// Current QSOs in the operation, used for dupe hints.
  final List<Qso> qsos;
  final void Function(Qso qso)? onLogged;

  /// Fired after a QSO is soft-deleted / restored here (the pending-delete
  /// save path and the deleted-QSO restore button) — deletes don't go
  /// through [onLogged], so callers that track or react to them need their
  /// own signal.
  final void Function(Qso qso)? onQsoDeleted;
  final void Function(Qso qso)? onQsoUndeleted;

  /// Fires once after a comma-separated call list (issue #7) finishes
  /// saving all its QSOs — never for an ordinary single-call log, which
  /// already gets its (cheap, cached) dupe/lookup handling inline. Intended
  /// for the caller to trigger a single rescoring pass for the whole batch,
  /// rather than scoring each call as it's added.
  final VoidCallback? onCallListLogged;

  /// Last chance for an activity to shape a QSO before it is written, via the
  /// extension runtime's `processQsoBeforeSave` — a contest mirroring the
  /// exchange it keeps on its own ref into the generic `their.exchange` that
  /// the QSO row and a plain ADIF export read.
  ///
  /// Applied on EVERY save path (single, call list, call stack, edit), because
  /// a QSO decorated only when logged one way would export differently
  /// depending on how it was entered. When null the data is saved as-is.
  ///
  /// [operation] is the SEGMENT-EFFECTIVE one for the contact's own time, not
  /// the operation as it stands now: an edit of a contact made before a
  /// `break` projects the county, call and setup that were true when it was
  /// made, so a hook need not stamp anything onto a contact to keep a later
  /// edit from moving it.
  final QsoSaveDecorator? decorateQsoBeforeSave;

  /// A write failed — a contact's, or the Operator control's to the
  /// operation. This is the host's hook to report the error (Sentry/console):
  /// [WriteErrorHandler]. The error does NOT also escape to the zone
  /// handler, so a host that leaves this unwired records nothing.
  final WriteErrorHandler? onWriteError;

  /// Where the Operator control writes the operation's operator and station
  /// calls, and the Spotting control its saved comment. Null leaves the
  /// controls showing them without storing them.
  final OperationsRepository? operationsRepository;

  /// What this device may write in [operation] as a member of it
  /// (docs/design/shared-operations.md §6.2), null where it is none.
  final MemberAccess? member;

  /// Why the panel may not write right now, with [editing] loaded or a new
  /// contact composed, or null when it may: a travelled clock over a
  /// non-test operation, or a shared operation this device may not log into,
  /// or whose contact in hand it may not change, or a kiosk, held to its own
  /// rules the same way (docs/design/kiosk.md). The repositories judge the
  /// write again; this is what locks the panel before the operator types.
  WriteRefused? writeRefusal(Qso? editing) =>
      WritePolicy.forOperation(operation) ??
      WritePolicy.forKioskContact(operationsRepository?.db.kioskLock?.call(), operation: operation, eventKind: editing?.eventKind, stored: editing) ??
      (editing == null
          ? WritePolicy.forMember(member)
          : WritePolicy.forMemberContact(member, eventKind: editing.eventKind, createdBy: createdByOf(editing.data), isNew: false));

  /// The log with some of it replaced — what a caller holding one of these
  /// writes to vary a field instead of restating the rest. A null argument
  /// keeps what is here, so nothing can be cleared through it. Offered for
  /// the panel's own test helper, which merges its defaults into whatever
  /// groups a test hands it; the app builds each group outright. Construct a
  /// fresh [LogHooks] for that.
  @visibleForTesting
  LogHooks copyWith({
    Operation? operation,
    QsosRepository? qsosRepository,
    OperationLifecycleSpec? lifecycle,
    SerialNumberSource? serialNumbers,
    List<Qso>? qsos,
    void Function(Qso qso)? onLogged,
    void Function(Qso qso)? onQsoDeleted,
    void Function(Qso qso)? onQsoUndeleted,
    VoidCallback? onCallListLogged,
    QsoSaveDecorator? decorateQsoBeforeSave,
    WriteErrorHandler? onWriteError,
    OperationsRepository? operationsRepository,
    MemberAccess? member,
  }) => LogHooks(
    operation: operation ?? this.operation,
    qsosRepository: qsosRepository ?? this.qsosRepository,
    lifecycle: lifecycle ?? this.lifecycle,
    serialNumbers: serialNumbers ?? this.serialNumbers,
    qsos: qsos ?? this.qsos,
    onLogged: onLogged ?? this.onLogged,
    onQsoDeleted: onQsoDeleted ?? this.onQsoDeleted,
    onQsoUndeleted: onQsoUndeleted ?? this.onQsoUndeleted,
    onCallListLogged: onCallListLogged ?? this.onCallListLogged,
    decorateQsoBeforeSave: decorateQsoBeforeSave ?? this.decorateQsoBeforeSave,
    onWriteError: onWriteError ?? this.onWriteError,
    operationsRepository: operationsRepository ?? this.operationsRepository,
    member: member ?? this.member,
  );
}

/// What the app is doing with the panel right now: the QSO it is editing, a
/// spot it is offering or asking to log outright, how the panel tells it what
/// the operator composes, and the keyboard's way out to the QSO list.
class LoggingSession {
  const LoggingSession({
    this.editingQso,
    this.suggestedQso,
    this.logRequest,
    this.confirmLogOverwrite,
    this.onLogRequestHeld,
    this.onLogRequestRefused,
    this.suggestedQsoIsTentative = false,
    this.suggestionTakesFocus = true,
    this.draftPatch,
    this.draftSuggestions,
    this.onCallEdited,
    this.onCallTyped,
    this.suggestionSettledSerial = 0,
    this.onEditCanceled,
    this.onNavigateToQsoList,
    this.onWalkQsoList,
    this.escapeClaimed,
    this.enterSends,
    this.onEsmFacts,
    this.onQsoChanged,
    this.onEntryChanged,
    this.onPeerDraftChanged,
    this.onDraftSpot,
    this.onBandTag,
    this.onClearLocalSpots,
    this.spotAtDial,
    this.controller,
  });

  /// When set, the controls are editing this already-logged QSO rather than
  /// composing a new one — fields are populated from it, saving calls
  /// `qsosRepository.update` instead of `.add`, and Delete/Revert become
  /// available. The Time control runs on the same distinction: editing an
  /// existing entry shows *its* recorded time instead of a live clock, and
  /// has no "Now" reset (there's no "automatic" time to reset back to for a
  /// historical record).
  final Qso? editingQso;

  /// A QSON-shaped `{their: {call}, freq?, band?, mode?, refs?}` map to
  /// prefill a new QSO's fields from — e.g. tapping a spot in the Spots
  /// Panel. Applied via the same field-population path as `editingQso`
  /// (`_applyFieldsFromData`), but never switches the panel into editing
  /// mode: Save still calls `.add`, not `.update`, and a suggestion arriving
  /// while `editingQso` is already set is ignored rather than overwriting
  /// that edit. Re-applies whenever a NEW map (by identity, not deep
  /// equality — the same convention the panel applies to
  /// [LogHooks.operation]'s `data['refs']`) is passed in.
  final Map<String, dynamic>? suggestedQso;

  /// A request to log a QSO outright, as if the submit button had been
  /// pressed — the spots list's slid-right action, which ends in a logged
  /// contact without the logging panel being looked at.
  ///
  /// Carries the QSO rather than relying on [suggestedQso] having been applied
  /// first: when the operator is mid-edit the suggestion is suppressed, so a
  /// request that trusted the fields would log whatever they happened to hold.
  /// The serial is what makes a repeat of the same spot a new request.
  final ({int serial, Map<String, dynamic> qso})? logRequest;

  /// Asked before a [logRequest] destroys work in this panel — an edit in
  /// progress ([editingQso]) or a part-typed entry. True means "clear it and
  /// log the spot"; false means the operator chose to go back to what they
  /// had, and the caller has surfaced this panel for them.
  ///
  /// The dialog belongs to the caller: this file holds no strings, and where
  /// "go back" NAVIGATES to is a question only the app can answer.
  final Future<bool> Function({required bool editing})? confirmLogOverwrite;

  /// A [logRequest] was not logged: a scorer still needs a field the spot did
  /// not carry (docs/design/logging-fields.md § An incomplete exchange). The
  /// entry stays in this panel with the cursor on that field, and the caller
  /// brings the panel forward — the operator slid the row on another surface,
  /// where neither the message nor the field is in sight.
  final VoidCallback? onLogRequestHeld;

  /// A [logRequest] logged nothing, and nobody here chose that: the message
  /// says which station ([call], empty for a spot with none) and why, worded
  /// to be read away from this panel — the operator slid a row on another
  /// surface and was promised a contact. Not called when they declined
  /// [confirmLogOverwrite], nor when [onLogRequestHeld] has brought the panel
  /// to them.
  final void Function(String call, String message)? onLogRequestRefused;

  /// Whether [suggestedQso] is a tentative offer rather than a choice already
  /// made — a spot row slid open far enough to peek, which the operator may
  /// still drag back. It fills the fields like any other suggestion, but it
  /// belongs to the open row rather than to the operator: [suggestedQso]
  /// going null takes it back out again, and nothing it put there counts as
  /// work when the next one arrives.
  ///
  /// Over an edit or a part-typed callsign it is HELD instead of applied —
  /// applying it moves the VFO (retuning a connected radio) and replaces the
  /// fields, neither of which may happen behind the operator's back — and put
  /// to them at [suggestionSettledSerial].
  final bool suggestedQsoIsTentative;

  /// Whether applying [suggestedQso] focuses the call field. False for a
  /// suggestion meant for a set the keyboard is not in: focus entering a set
  /// makes it the operator's, and their keystrokes and keyer would follow it
  /// to the other radio.
  final bool suggestionTakesFocus;

  /// The operator has changed the call field themselves — typed into it, or
  /// wiped it. Never fired for a suggestion filling it: a spot arriving is not
  /// the operator composing anything.
  ///
  /// What listens is the surface the suggestion came FROM. A slid row is an
  /// open question about which station to work, and an operator who has gone
  /// to the fields and started typing has answered it somewhere else.
  final VoidCallback? onCallEdited;

  /// Fires on the operator's own input into the callsign field — a key, the
  /// on-screen keyboard, a paste, the numbers row — and on nothing the panel
  /// writes itself: not the wipe after a log, not a suggestion, not a
  /// command's expansion. Narrower than [onCallEdited], which hears the wipe:
  /// what listens here is the keyer, stopping a CQ, and a field the panel
  /// empties after a log is no call the operator entered.
  final VoidCallback? onCallTyped;

  /// A change to the QSO being composed, from outside the panel (an
  /// extension's `host.updateDraft`): laid over the fields as they stand
  /// ([mergeDraftPatch]) when its `serial` moves, leaving everything it does
  /// not name — and the field the operator is in, caret and all — as it was.
  /// Ignored while an existing QSO is open for editing.
  final ({int serial, Map<String, dynamic> patch})? draftPatch;

  /// The draft suggestions this set shows and picks from (logging-fields.md
  /// § Draft suggestions): the set feeds it the call field's text, and picks
  /// on Alt-Y, Shift-Alt-Y and a tap on the FYI line. Null where nothing
  /// offers suggestions.
  final DraftSuggestions? draftSuggestions;

  /// Bumped when the gesture behind a tentative [suggestedQso] comes to rest:
  /// the row is open and the finger is off it. A suggestion held back over
  /// work in progress is put to the operator here, and never earlier — a
  /// dialog raised mid-drag takes the pointer while the drag runs on
  /// underneath it, and the release still commits.
  final int suggestionSettledSerial;

  /// Fires when an editing session ends without necessarily going through
  /// `onLogged` — a save of an existing QSO, a delete, or an explicit
  /// revert. The caller (which owns the selected-QSO state) clears its
  /// selection in response; the panel's own fields reset via
  /// `didUpdateWidget` once `editingQso` becomes null on the next build.
  final VoidCallback? onEditCanceled;

  /// Arrow Up on a secondary control pill walks off the top of this panel —
  /// the caller (which owns the QSO list and its selection) loads a row and
  /// puts the keyboard back in a main field, or on the list for a locked
  /// row. Returns whether it actually did (false when the list has nothing
  /// navigable — an empty operation, or one holding only event markers) so
  /// a caller that already gave up its own focus can fall back instead of
  /// leaving the keyboard stranded. Unset means the panel is
  /// the top of the ladder and Up simply stops at the pills. See APP-19.
  final bool Function()? onNavigateToQsoList;

  /// A walk key ([qsoListWalkFor]) in a main field, or an event row's text,
  /// offered to the caller first: while it has a contact from its list
  /// loaded, the keys walk that list with the keyboard staying in the field,
  /// rather than climbing the ladder. Returns whether it took the key;
  /// unset, or false, leaves the field and the ladder their keys.
  final bool Function(QsoListWalk walk)? onWalkQsoList;

  /// Asked before Escape does anything here. True means the app has just
  /// used the key for something that outranks a wipe — stopping a CW
  /// message going out — and the fields are left alone. A HardwareKeyboard
  /// handler's own "handled" answer cannot do this: the focus tree is
  /// dispatched to regardless, so the app's Escape and the panel's would
  /// otherwise both fire on one keystroke.
  final bool Function()? escapeClaimed;

  /// Asked at each keyboard Enter composing a new contact: Enter Sends
  /// Messages as it stands right now, or null when it is off. While on, the
  /// Enter keys the messages [esmStep] picks and may stop short of logging
  /// (docs/design/logging-fields.md § Enter Sends Messages). Asked rather
  /// than passed, like [escapeClaimed]: whether anything can key changes
  /// with the radio, which rebuilds nothing here. The submit button never
  /// asks — it is a deliberate "log this", not the keyboard's rhythm through
  /// an exchange.
  final EnterSends? Function()? enterSends;

  /// What the next keyboard Enter would hand [esmStep], each time it changes
  /// — so the app can show which messages that Enter keys before it is
  /// pressed. Null while no Enter would reach ESM: editing a logged contact,
  /// a command in the call field, a contact the band check would refuse.
  /// Pushed rather than asked like [enterSends]: these are the panel's own
  /// facts, and nothing outside it hears them change.
  final ValueChanged<EsmFacts?>? onEsmFacts;

  /// Notifies the host that the QSO being composed changed — every field,
  /// not just the callsign, and no more than once per distinct draft.
  ///
  /// Expensive by nature: it fires as fast as the operator types, and the
  /// draft is rebuilt and compared to decide whether it did. A host that has
  /// nothing to tell must pass **null**, which is what keeps the whole path
  /// off the keystroke route rather than merely making it cheap.
  final QsoDraftChanged? onQsoChanged;

  /// The new contact being typed, each time it changes, for the host to keep
  /// through a crash or a quit and hand back with
  /// [LoggingControlsController.restoreEntry]. Null once nothing is composed:
  /// logged, wiped, or emptied by hand.
  ///
  /// Silent while a logged contact is open for editing: that is the record's
  /// own, and the entry stepped away from is what was last reported. Carries
  /// neither the lookup's guess nor what the radio says, which a restore
  /// takes fresh.
  final ValueChanged<Map<String, dynamic>?>? onEntryChanged;

  /// The same draft, plus the main logging fields in the order this
  /// operator's own row shows them — what a device sharing this operation
  /// sends its peers, so their panel reproduces the row rather than guessing
  /// at it.
  ///
  /// The fields are what make a block faithful to an operation the reader
  /// renders differently, or cannot render at all: a contest exchange arrives
  /// under the label its extension gave it, and the sent/rcvd order is the
  /// SENDER's, since the point is showing what they are looking at.
  ///
  /// Separate from [onQsoChanged] rather than an argument to it, for a reason
  /// that outlives the plumbing: these change INDEPENDENTLY of the draft.
  /// Typing `59` into a report whose placeholder already read `59` moves
  /// nothing in the draft — `_rstOrDefault` substitutes the placeholder for
  /// an empty field — while turning that report from the app's answer into
  /// the operator's. One shared dedupe would swallow exactly the change this
  /// callback exists to report.
  ///
  /// Null-gated like [onQsoChanged], and for the same reason.
  final PeerDraftChanged? onPeerDraftChanged;

  /// The station being worked, as a spot the host puts on its board
  /// (docs/design/logging-fields.md § Local spots). A new contact's call
  /// left behind in the call field starts one under a fresh key; from then
  /// on every change to the draft is sent under that key while the call
  /// field does not have focus, and an emptied call sends null. The
  /// operator's wipe sends null, and its undo sends the entry again under
  /// the same key. Logging a new contact sends the record as logged — under
  /// the followed key, or a fresh one when the call field was never left —
  /// and ends the follow, as any other wipe does: the key is never sent
  /// again, and the host keeps what it last had.
  ///
  final DraftSpotChanged? onDraftSpot;

  /// A band tag, "QRM!" and Enter: the text without its `!`, at the radio's
  /// frequency, band and mode, marking that place on the band rather than a
  /// station. A false answer means the host took none, and the panel says so
  /// rather than empty the field for nothing.
  final BandTagPosted? onBandTag;

  /// A lone `!` and Enter: the operator clears the local spots and band tags
  /// at the radio's frequency, band and mode.
  final LocalSpotsCleared? onClearLocalSpots;

  /// The station spotted where the entry is tuned — given its `freq` (kHz)
  /// and `mode` — as a draft to lay over the contact (`their.call`, and the
  /// references the spot names), or null where none is. What Alt-Y takes
  /// with the call field empty.
  final Map<String, dynamic>? Function(Map<String, dynamic> at)? spotAtDial;

  /// Optional imperative handle for driving the controls from outside (set the
  /// call, log, wipe) — used by the app's dev bridge. Attached on mount.
  final LoggingControlsController? controller;
}

/// See [LogHooks.decorateQsoBeforeSave]. [fromEntry] is true for a new contact composed in the
/// entry, whose power is the radio's own; a record edited, copied from one edited, or added by a
/// command states the power it was made at.
typedef QsoSaveDecorator = Future<Map<String, dynamic>> Function(Map<String, dynamic> qso, Map<String, dynamic> operation, {required bool fromEntry});

/// The amplifier a radio transmits through, as the Power control shows it. The Power field stays
/// the radio's own power: this is what becomes of it.
@immutable
class AmplifierHookup {
  const AmplifierHookup({
    required this.name,
    required this.connected,
    required this.operating,
    required this.setting,
    required this.outputFor,
    required this.onOperate,
  });

  final String name;

  /// Whether the app has it connected at all, which one that is off can also be.
  final bool connected;

  /// In operate rather than standby; null while the amplifier is not answering.
  final bool? operating;

  /// What [outputFor] depends on besides the drive, compared in place of the function: a hookup
  /// equal to the last one is not worth a rebuild.
  final Object setting;

  /// Watts to the antenna for these watts from the radio on this band, null for one not known.
  final num Function(num drive, String? band) outputFor;

  /// Presses the amplifier's Operate key, which toggles.
  final VoidCallback onOperate;

  @override
  bool operator ==(Object other) =>
      other is AmplifierHookup && other.name == name && other.connected == connected && other.operating == operating && other.setting == setting;

  @override
  int get hashCode => Object.hash(name, connected, operating, setting);
}

/// The rig the panel mirrors: the VFO store and its notifications, the
/// transceiver's status as the app resolves it, the operator's own region for
/// the band plan, and which bands and modes the dropdowns offer.
class RadioHookup {
  const RadioHookup({
    this.radioService,
    this.radioUpdates,
    this.hasConfiguredRadio = false,
    this.radioConnected = false,
    this.radioTransmitting = false,
    this.readStatus,
    this.onOpenStationConfig,
    this.onConnectRadio,
    this.radioName,
    this.ourItuRegion,
    this.ourCountryCode,
    this.enabledBands,
    this.enabledModes,
    this.trackingPower = false,
    this.amplifier,
    this.splitRunning,
  });

  /// Holds the radio's VFO state (`vfoA`) — device-global, shared by every
  /// operation, not scoped to this one. Used to seed the Radio control for
  /// a new QSO instead of resetting to a hardcoded default, and as the
  /// destination for its edits. When null, the Radio control is purely local
  /// to the panel.
  final VfoStore? radioService;

  /// Fires when [radioService]'s state changes — so the Radio control can
  /// follow a connected rig (CAT), or any other writer, live.
  ///
  /// Separate from [radioService] rather than folded into it because
  /// `VfoStore` lives in pure-Dart halo_core, which has no Flutter
  /// dependency and therefore no `Listenable`. In the app both are the same
  /// object (`RadioService`); when null the control reads the VFO only when
  /// it seeds.
  final Listenable? radioUpdates;

  /// Whether a transceiver is configured to drive this control via CAT — the
  /// Radio control's icon shows a cat glyph instead of a plain radio when so,
  /// the same pun the Station settings panel makes at its own entry.
  /// halo_widgets has no CatService of its own to ask (docs/design/cat.md),
  /// so the app resolves this and passes it straight through.
  final bool hasConfiguredRadio;

  /// Whether the [hasConfiguredRadio] radio is actually connected right now,
  /// as opposed to merely configured — the Station Configuration button's
  /// green (connected) vs red (configured but not connected). Meaningless
  /// when [hasConfiguredRadio] is false.
  final bool radioConnected;

  /// Whether the station is on the air as the operator should be told — that
  /// radio's own word (the app's PTT or the operator's mic), or a PTT key the
  /// app holds on any radio — which turns the Radio chip's glyph into a red
  /// dot.
  final bool radioTransmitting;

  /// [radioConnected] and [radioTransmitting] as they stand right now. Those
  /// two arrive with a rebuild, and a reading arrives through [radioUpdates]
  /// ahead of it — so a decision about the reading itself (is this a QSY?)
  /// asks here, or it is made against the status from before the packet that
  /// carried the reading. Null reads the two fields.
  final ({bool connected, bool transmitting}) Function()? readStatus;

  /// Opens the Station Configuration quick-access dialog (current radio pick
  /// plus the equipment inventory) from inside the expanded Radio control.
  /// Building the dialog itself is the app's job, same reasoning as
  /// [hasConfiguredRadio].
  final VoidCallback? onOpenStationConfig;

  /// Connects the main VFO's radio while [radioConnected] is false, and
  /// disconnects it while true — offered beside the Station Configuration
  /// icon wherever the app can do either from here. Null hides it: no radio,
  /// or one this device cannot reach for (a peer's, or one with no port or
  /// address).
  final VoidCallback? onConnectRadio;

  /// [hasConfiguredRadio]'s display name — shown in small type below the
  /// Station Configuration icon, past the Mode dropdown, taking what the row
  /// has left and ellipsized past it. Null when there's no radio (nothing to name) or
  /// [onOpenStationConfig] is null (nothing for tapping it to do).
  final String? radioName;

  /// The operator's own ITU region (1/2/3) and lowercase ISO country code,
  /// from the callsign-annotation guess — see
  /// `OperationRuntimeState.resolveOurEntity` (in the app), which resolves both
  /// the same way it already resolves `ourEntityPrefix`. Passed straight
  /// through to [modeForFrequency] so a typed/commanded frequency gets a
  /// mode guess scoped to where the operator actually is, not just whatever
  /// generic segment happens to cover the frequency. Null (the default)
  /// leaves the guess to [modeForFrequency]'s own default — see its doc
  /// comment.
  final int? ourItuRegion;
  final String? ourCountryCode;

  /// The band/mode options offered by the Radio control's dropdowns — the
  /// user's enabled lists from Settings (Logging → Bands/Modes). Null falls
  /// back to the full catalogs from halo_core; empty falls back to the
  /// "common" tier (`popularBands`/`mainModes`, the same subset the settings
  /// multiselect flags common) — the multiselect enforces no minimum, and
  /// deselecting everything must not leave the Band dropdown with zero
  /// entries. The current QSO's value is always offered even when it's not
  /// in the list, so editing a QSO logged on a since-disabled band/mode
  /// doesn't show an empty control.
  final List<String>? enabledBands;
  final List<String>? enabledModes;

  /// The app is capturing the current power onto every QSO it saves
  /// (Station Configuration's "Track Station Info", with `power` among the
  /// tracked fields). The panel doesn't do that capture — the app does, at
  /// save — but it has to know, because a power that is being logged has to
  /// be visible and editable whether or not the Power control is in the row.
  final bool trackingPower;

  /// The amplifier this radio transmits through, for the Power control; null for none.
  final AmplifierHookup? amplifier;

  /// Whether the operator runs split (Radio Controls' Running mode): a frequency asked for while
  /// split moves the dial and leaves the transmit side, where otherwise it moves the transmit side
  /// (docs/design/logging-fields.md § Split). Null reads false.
  final bool Function()? splitRunning;

  /// The rig with some of it replaced — what a caller holding one of these
  /// writes to vary a field instead of restating the rest. A null argument
  /// keeps what is here, so nothing can be cleared through it. Offered for
  /// the panel's own test helper, which merges its defaults into whatever
  /// groups a test hands it; the app builds each group outright. Construct a
  /// fresh [RadioHookup] for that.
  @visibleForTesting
  RadioHookup copyWith({
    VfoStore? radioService,
    Listenable? radioUpdates,
    bool? hasConfiguredRadio,
    bool? radioConnected,
    bool? radioTransmitting,
    ({bool connected, bool transmitting}) Function()? readStatus,
    VoidCallback? onOpenStationConfig,
    VoidCallback? onConnectRadio,
    String? radioName,
    int? ourItuRegion,
    String? ourCountryCode,
    List<String>? enabledBands,
    List<String>? enabledModes,
    bool? trackingPower,
    AmplifierHookup? amplifier,
    bool Function()? splitRunning,
  }) => RadioHookup(
    radioService: radioService ?? this.radioService,
    radioUpdates: radioUpdates ?? this.radioUpdates,
    hasConfiguredRadio: hasConfiguredRadio ?? this.hasConfiguredRadio,
    radioConnected: radioConnected ?? this.radioConnected,
    radioTransmitting: radioTransmitting ?? this.radioTransmitting,
    readStatus: readStatus ?? this.readStatus,
    onOpenStationConfig: onOpenStationConfig ?? this.onOpenStationConfig,
    onConnectRadio: onConnectRadio ?? this.onConnectRadio,
    radioName: radioName ?? this.radioName,
    ourItuRegion: ourItuRegion ?? this.ourItuRegion,
    ourCountryCode: ourCountryCode ?? this.ourCountryCode,
    enabledBands: enabledBands ?? this.enabledBands,
    enabledModes: enabledModes ?? this.enabledModes,
    trackingPower: trackingPower ?? this.trackingPower,
    amplifier: amplifier ?? this.amplifier,
    splitRunning: splitRunning ?? this.splitRunning,
  );

  /// The same rig with [store] as its VFO: a split entry's transmit control reads
  /// and writes the transmit side through one (logging_controls_split.dart).
  RadioHookup withStore(VfoStore store) => RadioHookup(
    radioService: store,
    radioUpdates: radioUpdates,
    hasConfiguredRadio: hasConfiguredRadio,
    radioConnected: radioConnected,
    radioTransmitting: radioTransmitting,
    readStatus: readStatus,
    onOpenStationConfig: onOpenStationConfig,
    onConnectRadio: onConnectRadio,
    radioName: radioName,
    ourItuRegion: ourItuRegion,
    ourCountryCode: ourCountryCode,
    enabledBands: enabledBands,
    enabledModes: enabledModes,
    trackingPower: trackingPower,
    amplifier: amplifier,
    splitRunning: splitRunning,
  );
}

/// Where the panel learns about a callsign and what it shows about one: the
/// lookup and its background queue, scoring and worked-before, the info
/// area's lines and labels, and the host's detail panel.
/// What the contact in hand lacks of the radio state every QSO needs: a band
/// (or a frequency to derive one from), a mode.
typedef MissingRadioState = ({bool band, bool mode});

class LookupHooks {
  const LookupHooks({
    this.lookup,
    this.settleLookup,
    this.enqueueLookup,
    this.settleSaved,
    this.enqueueAllLookups,
    this.operationStatsLines,
    this.callLocationLine,
    this.scoreQso,
    this.rescoreRequests,
    this.scoreNoticeLabel,
    this.workedBefore,
    this.workedBeforeLabel,
    this.onCallInfoChanged,
    this.onCallInfoTap,
    this.onFindCall,
    this.onOperationInfoTap,
    this.onOpenLink,
    this.onMissingRadioState,
  });

  /// Optional lookup enrichment; fired debounced, off the keystroke path.
  final CallLookup? lookup;

  /// Settles the shown lookup's guess again against the entry as it stands
  /// (`resolveCallInfo`, local only) — after the operator types a state or a
  /// grid, which the lookup already shown was settled without. Fired
  /// debounced. Null leaves the guess as the lookup answered it.
  final Future<Map<String, dynamic>?> Function(Map<String, dynamic> qso)? settleLookup;

  /// Hands a just-saved QSO to the caller's background lookup queue, so
  /// online enrichment happens after the record is on screen instead of
  /// delaying the save (no network ⇒ no stall). Fired for every newly ADDED
  /// QSO — single calls, comma-list entries, and stacked ("//") calls — but
  /// never for the record being edited (its stored data is deliberately left
  /// alone) and never for command actions (e.g. SEED), which batch through
  /// [enqueueAllLookups] instead. The queue itself skips QSOs that already
  /// carry online lookup data (e.g. a single call whose debounced preview
  /// resolved before Enter), so handing over everything is safe and lets a
  /// fast Enter that beat the preview still get enriched.
  ///
  /// Deliberately silent in the caller's status bar — a single Enter's own
  /// lookup shouldn't flash a "Callsign lookups" bar for one QSO, even when
  /// several land close together.
  final void Function(Qso qso)? enqueueLookup;

  /// Hands the record just saved from an edit to the caller, to settle its
  /// stored guess again against the entries the edit may have changed — an
  /// entered state overruling the lookup's square. Local only: saving an
  /// edit never starts a network lookup.
  final void Function(Qso qso)? settleSaved;

  /// Hands every QSO added by a single command action to the caller's
  /// background lookup queue as one batch, fired once all of a command's
  /// `addQso` actions have been dispatched. Reuses the same always-on
  /// status-bar progress as the explicit "Lookup all QSOs" action, since a
  /// command batch is exactly that kind of bulk insert. Skipped entirely
  /// when the command's interpretation set `skipOnlineLookup` — SEED does,
  /// since its QSOs are fabricated test data and only ever carry the
  /// offline-only guess `lookupGuessFor` already attached extension-side.
  final void Function(Iterable<Qso> qsos)? enqueueAllLookups;

  /// The info area's three collaborators (issue #40). All optional — when
  /// null the area degrades gracefully: no stats lines, no location line, no
  /// scoring notices. See `LoggingControls`'s `_buildInfoArea`.
  final OperationStatsLines? operationStatsLines;
  final CallLocationLine? callLocationLine;
  final ScoreQso? scoreQso;

  /// Notifies when [scoreQso] may answer differently for the same entry —
  /// the host's scoring caught up with the log — and the call being typed
  /// is scored again. Without it, an entry [scoreQso] answered nothing for
  /// while the host was busy keeps no pills until the operator types again.
  final Listenable? rescoreRequests;

  /// Maps a scoring notice/alert key (`duplicate`, `newBand`, `newMode`,
  /// `newDXCC`, `newState`, `newProvince`, and any a contest scorer adds) to
  /// its localized pill text; falls back to the raw key.
  final String Function(String noticeKey)? scoreNoticeLabel;

  /// Fetches the station's prior contacts' start times for the call-info's
  /// worked-before pill. Asked once per active-call change alongside the
  /// lookup (so only when [lookup] is set, the pill being part of the
  /// call-info the lookup fills), and once when a QSO is opened for editing,
  /// with that QSO excluded. Null shows no pill.
  final WorkedBefore? workedBefore;

  /// The worked-before pill's text for those times — bucketed and
  /// pluralized by the app layer, which owns the clock. No pill without it.
  final String? Function(List<int> startTimes)? workedBeforeLabel;

  /// Notifies the host of the current call-info (for the detail panel — the
  /// Info tab on wide layouts), null when the call-info panel isn't showing.
  /// Read-only: the controls keep the maps it carries to compare the next
  /// push against.
  final CallInfoChanged? onCallInfoChanged;

  /// Fires when the user taps the info area while it shows the call-info
  /// content — the host opens the detail panel (a modal on narrow layouts, or
  /// focuses the Info tab on wide).
  final VoidCallback? onCallInfoTap;

  /// Fires when the user taps the call-info's duplicate or worked-before
  /// pill, with the call they are about — the host finds that callsign in
  /// its log. Null leaves the pills part of [onCallInfoTap]'s target.
  final void Function(String call)? onFindCall;

  /// Fires when the user taps the info area while it shows anything else —
  /// the statistics, a grid alone, a command's message — the host opens the
  /// operation's own info the same two ways, as it does for a QSO-list day
  /// header.
  final VoidCallback? onOperationInfoTap;

  /// Opens a link tapped in a call note. Null leaves the note's links styled
  /// but inert; the controls stay free of any url_launcher dependency either
  /// way — the app decides how links open.
  final InlineMarkdownOpenLink? onOpenLink;

  /// Fires once the panel is up and whenever what the contact in hand lacks
  /// of the radio state changes — the same band-OR-frequency condition the
  /// log-time refusal reads, so the two never disagree about what is
  /// missing. The host says so in its FYI area, for this set's radio. Nothing
  /// is missing on an event row (a NOTE is not a contact and needs no band)
  /// or while the fields are locked, where nothing can log; a report is
  /// made per change, never per build, so the host posts once per
  /// condition, not once per frame.
  final void Function(MissingRadioState missing)? onMissingRadioState;

  /// The lookups with some of it replaced — what a caller holding one of these
  /// writes to vary a field instead of restating the rest. A null argument
  /// keeps what is here, so nothing can be cleared through it. Offered for
  /// the panel's own test helper, which merges its defaults into whatever
  /// groups a test hands it; the app builds each group outright. Construct a
  /// fresh [LookupHooks] for that.
  @visibleForTesting
  LookupHooks copyWith({
    CallLookup? lookup,
    Future<Map<String, dynamic>?> Function(Map<String, dynamic> qso)? settleLookup,
    void Function(Qso qso)? enqueueLookup,
    void Function(Qso qso)? settleSaved,
    void Function(Iterable<Qso> qsos)? enqueueAllLookups,
    OperationStatsLines? operationStatsLines,
    CallLocationLine? callLocationLine,
    ScoreQso? scoreQso,
    Listenable? rescoreRequests,
    String Function(String noticeKey)? scoreNoticeLabel,
    WorkedBefore? workedBefore,
    String? Function(List<int> startTimes)? workedBeforeLabel,
    CallInfoChanged? onCallInfoChanged,
    VoidCallback? onCallInfoTap,
    void Function(String call)? onFindCall,
    VoidCallback? onOperationInfoTap,
    InlineMarkdownOpenLink? onOpenLink,
    void Function(MissingRadioState missing)? onMissingRadioState,
  }) => LookupHooks(
    lookup: lookup ?? this.lookup,
    settleLookup: settleLookup ?? this.settleLookup,
    enqueueLookup: enqueueLookup ?? this.enqueueLookup,
    settleSaved: settleSaved ?? this.settleSaved,
    enqueueAllLookups: enqueueAllLookups ?? this.enqueueAllLookups,
    operationStatsLines: operationStatsLines ?? this.operationStatsLines,
    callLocationLine: callLocationLine ?? this.callLocationLine,
    scoreQso: scoreQso ?? this.scoreQso,
    rescoreRequests: rescoreRequests ?? this.rescoreRequests,
    scoreNoticeLabel: scoreNoticeLabel ?? this.scoreNoticeLabel,
    workedBefore: workedBefore ?? this.workedBefore,
    workedBeforeLabel: workedBeforeLabel ?? this.workedBeforeLabel,
    onCallInfoChanged: onCallInfoChanged ?? this.onCallInfoChanged,
    onCallInfoTap: onCallInfoTap ?? this.onCallInfoTap,
    onFindCall: onFindCall ?? this.onFindCall,
    onOperationInfoTap: onOperationInfoTap ?? this.onOperationInfoTap,
    onOpenLink: onOpenLink ?? this.onOpenLink,
    onMissingRadioState: onMissingRadioState ?? this.onMissingRadioState,
  );
}

/// The activities' contribution to the panel: their declarative controls, a
/// per-QSO refresh of them, and reference decoration.
class ActivityHooks {
  const ActivityHooks({this.activityControls = const [], this.refreshActivityControls, this.decorateRef});

  /// Declarative activity control descriptors from extensions (UI catalog).
  /// v0 supports `input.kind == 'refList'`; each becomes a chip in the
  /// secondary control row alongside the built-in Time and Radio controls.
  final List<Map<String, dynamic>> activityControls;

  /// Re-fetches `activityControls` scoped to the given in-progress QSO —
  /// called once the debounced callsign lookup's fast, local-data-only
  /// offline pass resolves (not on every keystroke, and deliberately not
  /// fired again after the slower online pass — see the call site's
  /// comment), so an extension can key a QSO-scoped `placeholder`/
  /// `transforms` (e.g. a DXCC-derived reference prefix) off
  /// `qso.their.guess`. When null, or while a refresh is pending,
  /// `activityControls` is used as-is.
  ///
  /// Answering null means "I could not fetch them" — distinct from an empty
  /// list, which means the activities genuinely want no controls for this
  /// QSO. A refresh that fails must keep whatever is already displayed: an
  /// empty list installed mid-QSO takes every activity field off the panel
  /// while the operator is typing into it.
  final Future<List<Map<String, dynamic>>?> Function(Map<String, dynamic> qso)? refreshActivityControls;

  /// Async ref decoration via the extension runtime.
  final RefDecorator? decorateRef;
}

/// The command shortcuts typed into the call field: who interprets them, who
/// runs their actions, and how a command typed elsewhere reaches this panel.
class CommandHooks {
  const CommandHooks({this.interpretCommand, this.interpretationUpdates, this.onCommandMessageChanged, this.onCommandAction, this.onDispatcherChanged});

  /// Extension-backed command shortcuts, tried on space in the call field.
  /// When null, space in the call field just advances focus.
  final CommandInterpreter? interpretCommand;

  /// A command hook pushing a later CommandInterpretation for an `input` it
  /// was already asked to interpret (issue #189) — e.g. SOLAR/WEATHER's
  /// background fetch resolving after their own describe-preview call
  /// already returned. `{'input': String, 'interpretation': Map}` per
  /// event; applied only while `input` still matches the live call field —
  /// see `host.updateInterpretation`'s SDK doc. Never dispatches `commands`
  /// itself; only Enter (via [interpretCommand]'s `execute:true` call) logs
  /// anything.
  final Stream<Map<String, dynamic>>? interpretationUpdates;
  final void Function(String? message)? onCommandMessageChanged;

  /// Handles a command's named `action` (e.g. `SYNCALL`), when the command
  /// returns one instead of a field change. When null, actions are ignored.
  final CommandActionHandler? onCommandAction;

  /// Called with the panel's action dispatcher when it mounts, and with
  /// null when it goes away, so a command typed somewhere else (the ⌘K
  /// dialog) can be applied to the live logging panel exactly as if it had
  /// been typed into the call field. See [CommandActionsDispatcher].
  final void Function(CommandActionsDispatcher?)? onDispatcherChanged;
}

/// The secondary control strip as the operator arranged it, and what the app
/// lays between the info area and the entry row.
class ControlStripSettings {
  const ControlStripSettings({
    this.controlOrder = const [],
    this.hiddenControlKeys = const {},
    this.onControlsSettingsChanged,
    this.infoAreaFooter,
    this.spottingAfterReferences = false,
    this.hostControls = const [],
  });

  /// The user's preferred order for the secondary control chips, by key
  /// (`'time'`, `'radio'`, an activity control's own key, `'more'`). Keys
  /// this doesn't mention are appended in their default order; keys it
  /// mentions that no longer exist (e.g. an uninstalled extension) are
  /// ignored. Persisted by the caller — see `SecondaryControlCatalog.effectiveOrder`.
  final List<String> controlOrder;

  /// Control keys hidden from the row. Time and Radio are never hidden
  /// regardless of what's in here — enforced by the panel, not the
  /// caller, so a corrupted/stale preference can't hide either.
  final Set<String> hiddenControlKeys;

  /// Fires when the user changes order or visibility in the controls
  /// settings dialog. The caller owns persisting it and feeding it back as
  /// `controlOrder`/`hiddenControlKeys` on the next build.
  final void Function(List<String> order, Set<String> hidden)? onControlsSettingsChanged;

  /// Laid at the bottom of the info area, under whatever it shows and kept
  /// across its changes ([LoggingInfoFrame.footer]) — the app's FYI area
  /// (docs/design/logging-fields.md § The FYI area), with the keyer line in
  /// it, which halo_widgets has no services to build itself. The widget owns
  /// its own size and animation, and takes no room at all while it has
  /// nothing to show.
  final Widget? infoAreaFooter;

  /// Where Spotting sits in the DEFAULT order: after every activity
  /// reference, just before Notes, rather than ahead of them. For a log made
  /// of chasing, where the reference is what each contact is about and the
  /// spot back comes after it. An order the operator saved still wins.
  final bool spottingAfterReferences;

  /// Controls the app adds to the strip, in the default order right after
  /// Radio. Listed, ordered and hidden in the strip's settings like the
  /// built-in ones.
  final List<HostControl> hostControls;
}

/// A secondary control the app builds itself — one halo_widgets has no
/// types for, as the keyer's (docs/design/cat.md § CW keying).
class HostControl {
  const HostControl({required this.key, required this.icon, required this.label, required this.spec, this.openRequests});

  final String key;
  final IconData icon;

  /// Its name in the strip's settings dialog.
  final String label;

  /// Built with the strip, every time the strip is.
  final SecondaryControlSpec Function() spec;

  /// Opens the control each time it notifies — a command asking for it.
  final Listenable? openRequests;
}

/// The Spotting control's way out to the spotting networks.
class SpottingHooks {
  const SpottingHooks({
    this.suggestSpotSources,
    this.sendSpot,
    this.respotInterval = defaultRespotInterval,
    this.autoRespotByDefault = false,
    this.pulseBeforeRespot = true,
    this.destinations = const {},
    this.onOpenSettings,
    this.onRespotDue,
  });

  /// Spotting control (ham2k/halo-dist#10) — null (either) disables the
  /// control's icon-row/send-button UI, matching how a null
  /// [RadioHookup.radioService] degrades the Radio control.
  final SuggestSpotSources? suggestSpotSources;
  final SendSpot? sendSpot;

  /// The operator's Spotting settings: how often auto-respotting repeats a
  /// self-spot, unless RESPOT names its own interval, whether a self-spot
  /// every source took starts it without offering first, and whether the
  /// chip pulses in the seconds before each respot.
  final Duration respotInterval;
  final bool autoRespotByDefault;
  final bool pulseBeforeRespot;

  /// The interval with no setting saying otherwise — the app's Spotting
  /// settings default to it too.
  static const defaultRespotInterval = Duration(minutes: 10);

  /// Which spots each destination is sent, by spot source `hookKey`; a
  /// source absent from it is sent them all.
  final Map<String, SpotDestinationPolicy> destinations;

  /// Opens those settings — the tune button at the end of the control's
  /// row, shown only when this is set.
  final VoidCallback? onOpenSettings;

  /// When the next auto-respot is due, on the real clock in milliseconds,
  /// or null once none is: called as it changes, for the host to count down
  /// to it where the operator is looking.
  final ValueChanged<int?>? onRespotDue;
}

/// Which of the operator's self-spots a spot destination is sent (Settings ›
/// Spotting › Destinations); a spot of another station reaches every one but
/// [none]. A spot command naming a source (`SPOT pota: …`) reaches it
/// whatever this says: naming it is the operator choosing it for that one
/// spot.
enum SpotDestinationPolicy {
  all,

  /// Self-spots announcing arrival or departure — a comment led by QRV or
  /// QRT — and no other self-spot, auto re-spots included.
  qrvQrt,

  /// Every self-spot the operator sends by hand; no auto re-spot.
  exceptAuto,

  /// No spot at all, of the operator or of anyone else.
  none;

  /// [raw] as stored, or [all] for anything else — a value from a newer
  /// build sends everything rather than nothing.
  static SpotDestinationPolicy parse(Object? raw) => values.asNameMap()[raw] ?? all;

  static final RegExp _qrvQrt = RegExp(r'^(QRV|QRT)\b', caseSensitive: false);

  /// Whether a self-spot with [comment] goes to this destination; [auto] for
  /// an auto re-spot's round.
  bool takesSelfSpot(String? comment, {bool auto = false}) => switch (this) {
    all => true,
    exceptAuto => !auto,
    qrvQrt => !auto && comment != null && _qrvQrt.hasMatch(comment.trim()),
    none => false,
  };

  /// Whether a spot of another station goes to this destination.
  bool get takesOtherSpot => this != none;
}

/// Manual time entry (docs/design/logging-fields.md § Manual time entry): the
/// time the next new contact is stamped with while the operator enters times
/// by hand, and how far it moves after each one.
class ManualTimeHooks {
  const ManualTimeHooks({this.startAtMillis, this.onChanged, this.increment = defaultIncrement, this.onIncrementChanged});

  /// The operation's manual time as last stored, or null for live time. Read
  /// once, when the panel is built — the panel owns it from then on and
  /// reports every change through [onChanged].
  final int? startAtMillis;

  /// Stores the manual time for the operation; null leaves manual entry.
  final ValueChanged<int?>? onChanged;

  /// How far the manual time moves on after each logged contact.
  final Duration increment;

  /// Stores a new [increment] — the settings button in the Time control is
  /// offered only when this is set.
  final ValueChanged<Duration>? onIncrementChanged;

  /// The choices the settings dialog offers, [Duration.zero] being "None".
  static const increments = [Duration.zero, Duration(minutes: 1), Duration(minutes: 2), Duration(minutes: 5), Duration(minutes: 10)];

  static const defaultIncrement = Duration(minutes: 1);
}

/// The operator's logging preferences — which fields the row shows, what an
/// untouched report stands for, how the keyboard moves, and the mobile
/// affordances.
class LoggingPreferences {
  const LoggingPreferences({
    this.defaultOperatorCall = '',
    this.defaultPosition = '',
    this.showPositionField = false,
    this.showRSTFields = true,
    this.showStateField = false,
    this.showGridField = false,
    this.showOptionalFields = true,
    this.includeOurExchange = true,
    this.defaultReport = '',
    this.defaultReportCW = '',
    this.defaultReportFT8 = '',
    this.switchSentRcvd = false,
    this.autoAdvanceFields = false,
    this.showNumbersRow = false,
    this.showExtraInNumbersRow = true,
    this.vibrateNumbersRow = true,
    this.leftieMode = false,
    this.aboveLog = false,
    this.keyboardAccessory,
  });

  /// Who the operation says is at the key, and which position this device is
  /// logging as — what the full-edit pane offers as the placeholder for a
  /// contact that carries neither, since that is what the stamp at save time
  /// would put on it.
  final String defaultOperatorCall;
  final String defaultPosition;

  /// Whether the pane offers a Position field at all. Only an operation
  /// actually run by operating positions has seats to choose between; on any
  /// other, the field is a number that means nothing.
  final bool showPositionField;

  /// Logging view "..." menu toggles (ham2k/halo-dist#1) — gate the
  /// Sent/Rcvd RST fields and add optional inline State/Grid fields. The
  /// underlying data (State/Grid) is always editable via the "More" pane
  /// regardless of these flags; they only control the primary controls'
  /// permanent footprint.
  final bool showRSTFields;
  final bool showStateField;
  final bool showGridField;

  /// Whether the row offers the exchange fields an extension marks optional
  /// (`isOptionalLoggingControl`) at all. On, they still leave a row too
  /// narrow for them.
  final bool showOptionalFields;

  /// Whether a field declaring `ourExchange` draws it after its value
  /// (`withOurExchange`). On, what we send is on the row to read off; off,
  /// the field narrows to its value alone.
  final bool includeOurExchange;

  /// What an untouched Sent/Rcvd stands for, per mode band — the operator's
  /// own overrides from Logging settings ([defaultReport] for phone,
  /// [defaultReportCW] for CW/RTTY and the other data modes,
  /// [defaultReportFT8] for the FT modes).
  ///
  /// Empty means "the standard report", which is [defaultRSTFor]'s own
  /// fallback, so an unconfigured app and one whose settings were cleared
  /// behave identically and neither has to name `59`/`599`/`+0` here.
  final String defaultReport;
  final String defaultReportCW;
  final String defaultReportFT8;

  /// Their fields before ours, for an operator who copies what they hear
  /// before sending their own. The main row and the keyboard's order through
  /// it, which are one list, keep each side together — ours, Sent and our
  /// serial ([isOurLoggingControl]); theirs, Rcvd, State, Grid and their
  /// exchange — and this puts theirs first.
  ///
  /// The QSO list and the More pane, which show the reports as a pair, swap
  /// the pair, so no surface disagrees with the one the operator is typing
  /// into.
  final bool switchSentRcvd;

  /// Move focus on once a report is complete, so a full exchange takes no
  /// Spaces at all. "Complete" is [rstLengthFor]: two characters on phone,
  /// three elsewhere.
  final bool autoAdvanceFields;

  /// The mobile numbers row (issue #27) — a bar of digit keys floated above
  /// the on-screen keyboard while a logging field has focus. Only ever shown
  /// on mobile platforms with the keyboard up (the panel's
  /// `_shouldShowNumbersRow` is the gate, `_syncNumbersRow` the publisher).
  /// [showExtraInNumbersRow] adds the contextual "/" (callsign) / "."
  /// (numeric) key; [vibrateNumbersRow] toggles the key-press haptic.
  final bool showNumbersRow;
  final bool showExtraInNumbersRow;
  final bool vibrateNumbersRow;

  /// When true, the submit button is rendered on the left of the main logging
  /// controls row and the text fields on the right.
  final bool leftieMode;

  /// Whether the panel sits ABOVE the QSO list rather than below it — the
  /// Chasing view's arrangement. The tinted divider moves to the panel's
  /// bottom edge, the one it shares with the list, and no home-indicator
  /// strip is reserved: the list below is what reaches the window's edge.
  final bool aboveLog;

  /// Where the numbers row is published for drawing. The row has to be painted
  /// below the status footer and directly on the keyboard, which is one level
  /// up from here — see [KeyboardAccessoryController]. Null (tests, and any
  /// host that doesn't draw one) simply means no row appears.
  final KeyboardAccessoryController? keyboardAccessory;

  /// The preferences with some of it replaced — what a caller holding one of these
  /// writes to vary a field instead of restating the rest. A null argument
  /// keeps what is here, so nothing can be cleared through it. Offered for
  /// the panel's own test helper, which merges its defaults into whatever
  /// groups a test hands it; the app builds each group outright. Construct a
  /// fresh [LoggingPreferences] for that.
  @visibleForTesting
  LoggingPreferences copyWith({
    String? defaultOperatorCall,
    String? defaultPosition,
    bool? showPositionField,
    bool? showRSTFields,
    bool? showStateField,
    bool? showGridField,
    bool? showOptionalFields,
    bool? includeOurExchange,
    String? defaultReport,
    String? defaultReportCW,
    String? defaultReportFT8,
    bool? switchSentRcvd,
    bool? autoAdvanceFields,
    bool? showNumbersRow,
    bool? showExtraInNumbersRow,
    bool? vibrateNumbersRow,
    bool? leftieMode,
    bool? aboveLog,
    KeyboardAccessoryController? keyboardAccessory,
  }) => LoggingPreferences(
    defaultOperatorCall: defaultOperatorCall ?? this.defaultOperatorCall,
    defaultPosition: defaultPosition ?? this.defaultPosition,
    showPositionField: showPositionField ?? this.showPositionField,
    showRSTFields: showRSTFields ?? this.showRSTFields,
    showStateField: showStateField ?? this.showStateField,
    showGridField: showGridField ?? this.showGridField,
    showOptionalFields: showOptionalFields ?? this.showOptionalFields,
    includeOurExchange: includeOurExchange ?? this.includeOurExchange,
    defaultReport: defaultReport ?? this.defaultReport,
    defaultReportCW: defaultReportCW ?? this.defaultReportCW,
    defaultReportFT8: defaultReportFT8 ?? this.defaultReportFT8,
    switchSentRcvd: switchSentRcvd ?? this.switchSentRcvd,
    autoAdvanceFields: autoAdvanceFields ?? this.autoAdvanceFields,
    showNumbersRow: showNumbersRow ?? this.showNumbersRow,
    showExtraInNumbersRow: showExtraInNumbersRow ?? this.showExtraInNumbersRow,
    vibrateNumbersRow: vibrateNumbersRow ?? this.vibrateNumbersRow,
    leftieMode: leftieMode ?? this.leftieMode,
    aboveLog: aboveLog ?? this.aboveLog,
    keyboardAccessory: keyboardAccessory ?? this.keyboardAccessory,
  );
}
