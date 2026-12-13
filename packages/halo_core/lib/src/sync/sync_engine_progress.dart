// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the engine reports of how sync is going: a backfill's progress
// ([SyncEngine.onProgress]), and a sync that keeps failing
// ([SyncEngine.onStuck]).

part of 'sync_engine.dart';

extension _SyncProgressReporting on SyncEngine {
  /// Emits [onProgress] from a backfill round's response meta. Counts are
  /// read per side as `records_left`/`total_records` (either spelling) —
  /// present on real pages and cooldown responses alike. A response with no
  /// counts at all emits nothing (unless the backfill just completed, so
  /// the surface always gets its terminal update).
  void _reportProgress(Map<String, dynamic> meta, {required bool completed}) {
    if (onProgress == null) return;
    final (:qsosLeft, :qsosTotal, :operationsLeft, :operationsTotal) = serverCounts(meta);
    if (!completed && qsosLeft == null && qsosTotal == null && operationsLeft == null && operationsTotal == null) return;

    onProgress!(
      SyncProgress(
        backfilling: !completed,
        qsosTotal: qsosTotal,
        qsosLeft: completed ? 0 : qsosLeft,
        operationsTotal: operationsTotal,
        operationsLeft: completed ? 0 : operationsLeft,
      ),
    );
  }
}

extension _StuckReporting on SyncEngine {
  /// A failed round starts or extends a stretch, told of once it is
  /// [SyncEngine.stuckNotifyAfter] old — including one that failed here
  /// before asking, which leaves the log just as unbacked. One nothing
  /// answered restarts the clock, so offline hours never count toward it; a
  /// notice already up stays, as the log is still not backed up.
  void _noteRoundFailed() {
    if (_roundReachedService == false) {
      _failingSinceMillis = null;
      return;
    }
    final now = realNowMillis();
    final since = _failingSinceMillis ??= now;
    if (_stuckReported || now - since < SyncEngine.stuckNotifyAfter.inMilliseconds) return;
    _stuckReported = true;
    onStuck?.call(DateTime.fromMillisecondsSinceEpoch(since, isUtc: true));
  }

  /// Ends a stretch, taking its notice down: a good round, and anything
  /// that stops rounds from being failures of their own — sync turned off,
  /// a rejected login (whose own notice says more), an account question
  /// waiting on the operator, a log starting over.
  void _endStuckStretch() {
    _failingSinceMillis = null;
    if (!_stuckReported) return;
    _stuckReported = false;
    onStuck?.call(null);
  }
}
