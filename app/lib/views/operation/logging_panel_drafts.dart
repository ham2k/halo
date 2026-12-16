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
  Future<bool?> logIfHolds(bool Function(Map<String, dynamic> entry) holds);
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
  /// with whatever the operator added to it. Null when no set held it, else
  /// whether it was logged ([LoggingControlsController.logIfHolds]).
  @override
  Future<bool?> logIfHolds(bool Function(Map<String, dynamic> entry) holds) async =>
      await _controllerForSet('A').logIfHolds(holds) ?? await _controllerForSet('B').logIfHolds(holds);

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
