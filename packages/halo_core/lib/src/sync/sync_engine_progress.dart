// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the engine reports of how sync is going: a backfill's progress
// ([SyncEngine.onProgress]), a sync that keeps failing
// ([SyncEngine.onStuck]), and a pull stuck on one request ([SyncPullStuck]).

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

  /// A pull that failed, on the wire or in its merge: counted against its
  /// request. The generic streak report is a bare timeout, which says nothing
  /// a slow link would not also say. Counted from the first failure rather
  /// than from the page floor: the cap lives in memory, so a phone opened for
  /// a couple of minutes at a time never reaches the floor, and would never
  /// report. Rounds nothing answered count too: a page too slow to arrive
  /// fails exactly that way, and telling it from an outage is ErrorPolicy's
  /// call. Only a failure on the wire shrinks the page: one that arrived and
  /// would not merge fails on a record, not on its size, and a smaller page
  /// that happened to stop short of it would land and hide it.
  void _notePullFailed(({bool backfilling, Map<String, Object?> position, int pushing}) request, Object e, StackTrace st) {
    final key = '${request.backfilling} ${request.position}';
    _requestFailures = key == _failedRequest ? _requestFailures + 1 : 1;
    _failedRequest = key;
    if (_requestFailures == SyncEngine.errorReportThreshold) {
      log?.call('[sync] pull stuck on one request: $request');
      onError?.call(
        SyncPullStuck(backfilling: request.backfilling, limit: _pullLimit, position: request.position, pushing: request.pushing, cause: e),
        st,
        context: 'sync:pull-stuck',
      );
    }
    if (_pullInFlight && _pullLimit > SyncEngine.mergeChunkSize) {
      _pullPageCap = _pullLimit ~/ 2;
      log?.call('[sync] pull failed; shrinking the page to $_pullLimit');
    }
  }

  /// A pulled page merged: its request completed, whatever the rest of the
  /// round does.
  void _notePullMerged() {
    _pullMerging = false;
    _requestFailures = 0;
  }
}
