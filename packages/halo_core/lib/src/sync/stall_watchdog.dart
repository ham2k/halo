// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The sync loop's watchdog. Without it, a loop that ends up scheduling
// nothing leaves contacts unsent until the app restarts, and nothing that
// outlives the console says which state the engine was in.
//
// A stall is: sync on, rows waiting to go up, and no round under way or due —
// one round running past [SyncEngine.stallAfter] on two checks in a row, or
// no loop timer pending and the next round missing or more than that overdue.
// "Overdue", never "quiet for N minutes": the server tunes the gap between
// rounds and nothing bounds it. Both tests read the wall clock, which a
// sleeping device advances while its timers wait: a pending timer is never
// lost, only late, and a round caught mid-flight by a sleep gets a waking
// check's worth of time before it counts. A change of account awaiting the
// operator is not a stall: nothing may go up until they answer, and Settings
// asks them.
//
// Reported once per engine through [SyncEngine.onStalled], with the engine's
// state; the loop is restarted on every stall seen. A round still running is
// left to finish, since `runOneRound` never starts beside one.

part of 'sync_engine.dart';

class _StallWatchdog {
  final SyncEngine engine;
  Timer? _timer;
  bool _reported = false;

  /// The round seen running past [SyncEngine.stallAfter] at the last check.
  DateTime? _staleRound;

  /// When the latest round began, on the real clock.
  DateTime? roundStarted;

  _StallWatchdog(this.engine);

  // Real time, as the loop's own timers are (docs/design/time.md §1).
  void start() => _timer ??= Timer.periodic(engine.stallCheckEvery, (_) => unawaited(_check()));

  void dispose() => _timer?.cancel();

  /// Whether the engine is stalled as of now, and why. Read again after any
  /// await: a late timer may have started a round meanwhile.
  ({bool stuckRound, bool lostLoop}) _state(DateTime now) {
    final e = engine;
    final started = roundStarted;
    final next = e._nextAttemptAt;
    return (
      stuckRound: e._running && started != null && now.difference(started) > e.stallAfter,
      lostLoop: !e._running && !(e._loopTimer?.isActive ?? false) && (next == null || now.difference(next) > e.stallAfter),
    );
  }

  Future<void> _check() async {
    final e = engine;
    if (!e._mayRun || e._disposed || e.settings.state['pendingAccountUUID'] != null) return;
    final seen = _state(realNowUtc());
    final started = roundStarted;
    if (seen.stuckRound && _staleRound != started) {
      _staleRound = started;
      return;
    }
    if (!seen.stuckRound && !seen.lostLoop) return;
    if (!await e.operations.hasUnsynced() && !await e.qsos.hasUnsynced()) return;
    if (e._disposed || !e._mayRun) return;
    final now = realNowUtc();
    final (:stuckRound, :lostLoop) = _state(now);
    if (!stuckRound && !lostLoop) return;
    final next = e._nextAttemptAt;
    final engineState = <String, Object?>{
      'roundRunning': e._running,
      if (e._running) 'roundSmallBatch': e._runningSmallBatch,
      'roundStartedSecondsAgo': started == null ? null : now.difference(started).inSeconds,
      'nextRoundDueSecondsAgo': next == null ? null : now.difference(next).inSeconds,
      'loopTimerActive': e._loopTimer?.isActive ?? false,
      'debounceTimerActive': e._debounceTimer?.isActive ?? false,
      'periodicRoundDeferred': e._periodicRoundDeferred,
      'smallBatchDeferred': e._smallBatchDeferred,
      'errorCount': e._errorCount,
      'authErrorStreak': e._authErrorStreak,
      'requestFailures': e._requestFailures,
    };
    e.log?.call('[sync] stalled: $engineState');
    if (!_reported) {
      _reported = true;
      e.onStalled?.call(engineState);
    }
    e._scheduleLoop(Duration.zero);
  }
}
