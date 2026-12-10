// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A backfill's progress as the engine reports it ([SyncEngine.onProgress]).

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
