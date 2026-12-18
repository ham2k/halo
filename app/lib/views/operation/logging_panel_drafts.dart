// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The contact each set is typing, kept in the database as it is typed so a
// crash, a quit or leaving the operation does not take it with it, and put
// back when the operation opens again. Its own file for size alone; it is
// part of the panel's state.

part of 'logging_panel.dart';

/// What the operation view asks of its logging panel, through its key.
abstract interface class LoggingPanelEntries {
  /// Logs the new contact of [set], or of either set, when [holds] says it is
  /// the one meant; see [_LoggingPanelDrafts.logIfHolds].
  Future<bool?> logIfHolds(bool Function(Map<String, dynamic> entry) holds, {String? set});

  /// Whether the panel has the logging set [set]: `A` always, `B` under SO2R.
  bool hasSet(String set);

  /// [set]'s new contact, or the set the keyboard is in when [set] is null:
  /// the set it is, and what its fields hold, null while they hold nothing.
  /// Null when the panel has no such set.
  ({String set, Map<String, dynamic>? qso})? draftOf(String? set);

  /// [set]'s command dispatcher, which stamps what it logs as [set]'s: its
  /// radio, station and operating style.
  CommandActionsDispatcher? dispatcherFor(String set);
}

/// Whether the logging panel under [panelKey] has the set an extension
/// named ([LoggingPanelEntries.hasSet]); any panel when it named none.
bool panelHasSet(GlobalKey panelKey, String? set) => set == null || ((panelKey.currentState as LoggingPanelEntries?)?.hasSet(set) ?? false);

/// Whether the contact in the logging fields, [entry], is still [qso] as an
/// extension filled it: the same station, the reports, band and mode [qso]
/// names, and its grid, a finer one a lookup found inside it, or none — the fields write a
/// grid only once it is typed in. Unset reads as empty.
bool holdsContact(Map<String, dynamic> entry, Map<String, dynamic> qso) {
  String at(Map<String, dynamic> data, String side, String key) => '${(data[side] as Map?)?[key] ?? ''}'.trim().toUpperCase();
  if (at(entry, 'their', 'call') != at(qso, 'their', 'call')) return false;
  for (final (side, key) in const [('their', 'sent'), ('our', 'sent')]) {
    final named = at(qso, side, key);
    if (named.isNotEmpty && at(entry, side, key) != named) return false;
  }
  // The same station on another band or mode is another contact.
  for (final key in const ['band', 'mode']) {
    final named = '${qso[key] ?? ''}'.trim().toUpperCase();
    if (named.isNotEmpty && '${entry[key] ?? ''}'.trim().toUpperCase() != named) return false;
  }
  final grid = at(entry, 'their', 'grid');
  return grid.isEmpty || grid.startsWith(at(qso, 'their', 'grid'));
}

/// Logs a contact an extension finished (`host.logQso`) in the view whose
/// logging panel is under [panelKey]: the logging fields, as their Log
/// button does, while they still hold it, so what the operator added to it
/// (refs, notes) goes in too; on its own, through [context]'s dispatch,
/// when the operator has since made the fields another contact, which
/// stays; through [set]'s own when one is named, so the contact is that
/// set's radio's. Whether it was logged.
Future<bool> logExtensionQso(Map<String, dynamic> qso, {required GlobalKey panelKey, required OperationCommandContext context, String? set}) async {
  if (!panelHasSet(panelKey, set)) return false;
  // An extension's last change to the fields reaches them a frame or two
  // after it asks: logging ahead of it would match the contact before it.
  // Bounded: a hidden window draws no frames, and the log must not wait for
  // the operator to come back.
  for (var i = 0; i < 2; i++) {
    await WidgetsBinding.instance.endOfFrame.timeout(const Duration(milliseconds: 250), onTimeout: () {});
  }
  if (panelKey.currentState case final LoggingPanelEntries panel) {
    // Held, it is the fields' to log: refused there (an exchange a scorer
    // wants), it stays in them for the operator to finish.
    if (await panel.logIfHolds((entry) => holdsContact(entry, qso), set: set) case final logged?) return logged;
  }
  final dispatch = set == null ? context.dispatch : (panelKey.currentState as LoggingPanelEntries?)?.dispatcherFor(set);
  if (panelKey.currentState?.mounted != true || dispatch == null) return false;
  await dispatch([
    {'addQso': qso},
  ]);
  return true;
}

mixin _LoggingPanelDrafts on State<LoggingPanel> implements LoggingPanelEntries {
  /// How long typing settles before the entry is written: a write per
  /// keystroke is a database transaction per keystroke, and a crash inside
  /// this window loses only what was typed in it.
  static const _saveAfter = Duration(milliseconds: 500);

  final _unsaved = <String, Map<String, dynamic>?>{};
  Timer? _saveTimer;
  AppLifecycleListener? _lifecycle;
  late final String _draftsOperation = widget.operation.uuid;

  /// The chase view's panel stands in an operation with no uuid, one for
  /// every station profile; an entry kept there would come back under
  /// another profile's station.
  bool get _keepsDrafts => _draftsOperation.isNotEmpty;

  late final String _exitCloserKey = 'drafts:${identityHashCode(this)}';

  LoggingControlsController _controllerForSet(String radio);

  /// Logs the set whose new contact [holds] names, as its Log button does,
  /// leaving the keyboard where it is: a contact another surface finished,
  /// with whatever the operator added to it. Only [set]'s, when named. Null
  /// when no set held it, else whether it was logged
  /// ([LoggingControlsController.logIfHolds]).
  @override
  Future<bool?> logIfHolds(bool Function(Map<String, dynamic> entry) holds, {String? set}) async {
    for (final radio in set == null ? const ['A', 'B'] : [set]) {
      if (await _controllerForSet(radio).logIfHolds(holds) case final logged?) return logged;
    }
    return null;
  }

  @override
  ({String set, Map<String, dynamic>? qso})? draftOf(String? set) {
    if (set != null && !hasSet(set)) return null;
    final radio = set ?? _focusedSet;
    return (set: radio, qso: _controllerForSet(radio).composing);
  }

  /// The set the keyboard is in.
  String get _focusedSet;

  @override
  void initState() {
    super.initState();
    // Anything short of the foreground may be the last moment this process
    // gets: a phone evicts a backgrounded app without another word.
    if (!_keepsDrafts) return;
    // A desktop quit closes the database without a lifecycle change first;
    // the closers run ahead of that close.
    widget.services.exitClosers[_exitCloserKey] = _flushDrafts;
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        if (state != AppLifecycleState.resumed) unawaited(_flushDrafts());
      },
    );
    unawaited(_restoreDrafts());
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    widget.services.exitClosers.remove(_exitCloserKey);
    unawaited(_flushDrafts());
    super.dispose();
  }

  /// [LoggingSession.onEntryChanged] for [radio]'s set.
  void _onEntryChanged(String radio, Map<String, dynamic>? entry) {
    if (!_keepsDrafts) return;
    _unsaved[radio] = entry;
    _saveTimer?.cancel();
    _saveTimer = Timer(_saveAfter, () => unawaited(_flushDrafts()));
  }

  /// Forgets [radio]'s entry at once, without waiting for typing to settle.
  void _forgetDraft(String radio) {
    if (!_keepsDrafts) return;
    _unsaved[radio] = null;
    unawaited(_flushDrafts());
  }

  Future<void> _flushDrafts() async {
    _saveTimer?.cancel();
    _saveTimer = null;
    if (_unsaved.isEmpty) return;
    final drafts = widget.services.drafts;
    final pending = Map.of(_unsaved);
    _unsaved.clear();
    await Future.wait([
      for (final MapEntry(key: radio, value: entry) in pending.entries)
        Future.sync(
          () => entry == null ? drafts.clear(_draftsOperation, radio) : drafts.save(_draftsOperation, radio, entry),
        ).catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'drafts:save')),
    ]);
  }

  Future<void> _restoreDrafts() async {
    if (!_keepsDrafts) return;
    for (final radio in const ['A', 'B']) {
      final Map<String, dynamic>? entry;
      try {
        entry = await widget.services.drafts.load(_draftsOperation, radio);
      } catch (e, st) {
        ErrorReportingService.report(e, st, context: 'drafts:restore');
        continue;
      }
      if (entry == null || !mounted) continue;
      // After the frame: the controls attach to their controller as they
      // mount, and a set's controls may mount after this panel's first frame.
      WidgetsBinding.instance
        ..addPostFrameCallback((_) {
          if (mounted) _controllerForSet(radio).restoreEntry(entry!);
        })
        // The first frame has usually drawn by now, and a panel with nothing
        // ticking draws no other until the operator types — into the entry
        // the restore then refuses to replace.
        ..scheduleFrame();
    }
  }
}
