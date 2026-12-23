// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The write side of the peer device sync outbox (HALO-310) — see
// `PeerEvents`' doc in database.dart for the table's shape and why a row is a
// full snapshot, not a diff.
//
// Scan-based, mirroring `SyncEngine.notifyChanged`/`unsyncedBatch`, not a
// call-site hook: [notifyChanged] (wired to the SAME `onChange` callback
// repositories already fire for LoFi sync) debounces a scan of whatever
// changed in [activeOperationUuid] since the last one, rather than requiring
// every write path to remember to call something. A write path added later
// that forgets to call a call-site hook silently never reaches a peer, with
// no signal anything is missing; a scan can't be forgotten the same way, and
// it only ever reads fully-committed rows, so there's no "insert raced the
// write's own transaction" class of bug to guard against either.

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';

class PeerOutbox {
  final HaLoDatabase db;

  /// Real time, like `SyncEngine`'s — a travelled clock must not warp how
  /// long a burst of edits waits to coalesce (docs/design/time.md).
  static const debounceDelay = Duration(milliseconds: 500);
  static const debounceMaxWait = Duration(seconds: 3);

  String? _activeOperationUuid;

  /// The highest `localSeq` already scanned for [activeOperationUuid] (the
  /// stamp this device gives every store, peer-network.md §2). Reset whenever
  /// sharing (re)starts — see [activeOperationUuid]'s setter.
  int _watermark = 0;

  /// Bumped on every [activeOperationUuid] switch, checked by [scanNow]
  /// after its transaction commits — a scan started against operation A
  /// that is still in flight when sharing switches to B must not overwrite
  /// B's freshly-reset `_watermark` with A's stale one. The rows A's
  /// scan already wrote to `PeerEvents` are harmless to keep either way.
  int _generation = 0;

  /// True while a scan's transaction is in flight — [scanNow] no-ops if
  /// called again before this clears, rather than reading the same
  /// watermark twice and writing duplicate `PeerEvents` rows for the same
  /// rows. Whatever triggered the re-entrant call is not lost: every local
  /// write fires [notifyChanged] again regardless, so the next debounced
  /// scan (or [notifyChanged]'s own maxWait fallback) picks it up.
  bool _scanning = false;

  Timer? _debounceTimer;
  DateTime? _debounceStartedAt;

  /// Called after a scan that actually recorded something.
  ///
  /// This is what turns a local write into a live push: the scan is
  /// debounced, so a caller cannot simply push on every write — it would run
  /// before the events it means to send exist. Hanging the push off the scan
  /// instead means it fires exactly once per batch of new events, with the
  /// debounce intact.
  void Function()? onScanned;

  /// Diagnostic sink, set by the app layer. halo_core has no Flutter and so
  /// no `debugPrint`; without this a caught prune failure would disappear,
  /// which is the opposite of the point of catching it.
  void Function(String message)? log;

  PeerOutbox(this.db);

  /// The one operation currently shared with any peer, or null if none is:
  /// HALO-310 v1 scopes peer sync to whichever operation the operator has
  /// open, not the whole log.
  String? get activeOperationUuid => _activeOperationUuid;

  set activeOperationUuid(String? operationUuid) {
    if (_activeOperationUuid == operationUuid) return;
    _activeOperationUuid = operationUuid;
    // Reset, so the next scan re-reads the whole operation: the stamps are one
    // counter for every operation, and the newly shared one's records were
    // stored below a mark another operation's scans raised. Paid once per
    // share, not per scan, and nothing is re-sent for it: [_alreadyRecorded]
    // filters out everything the outbox already holds.
    _watermark = 0;
    _generation++;
    _debounceTimer?.cancel();
    _debounceStartedAt = null;
  }

  void dispose() => _debounceTimer?.cancel();

  /// Called after every local write (wired via the repositories' `onChange`
  /// callback, exactly like `SyncEngine.notifyChanged`) — debounces a scan so
  /// a burst of edits (e.g. typing) coalesces into one, but never waits more
  /// than [debounceMaxWait] if edits keep arriving back-to-back.
  void notifyChanged() {
    if (_activeOperationUuid == null) return;
    final now = realNowUtc();
    _debounceStartedAt ??= now;
    _debounceTimer?.cancel();

    if (now.difference(_debounceStartedAt!) >= debounceMaxWait) {
      _debounceStartedAt = null;
      unawaited(scanNow());
      return;
    }
    _debounceTimer = Timer(debounceDelay, () {
      _debounceStartedAt = null;
      unawaited(scanNow());
    });
  }

  /// Runs the scan immediately, bypassing the debounce. [notifyChanged] is
  /// the real trigger; callers (and tests) that need the outbox caught up
  /// deterministically call this directly instead of waiting on a timer.
  ///
  /// Records are found by `localSeq`, never by the `updatedAtMillis` they
  /// carry: a record merged from a peer or from LoFi keeps the stamp its
  /// writer gave it, which can sit below anything this device wrote since,
  /// and a relay that skipped it would lose it (peer-network.md §2).
  ///
  /// Known gap: one record edited TWICE inside a single millisecond. The
  /// second edit is found, but its `updatedAtMillis` equals the one already
  /// recorded, so it reads as already out and its content waits for the next
  /// edit or re-share. A receiver holding the first would refuse it as not
  /// newer anyway.
  Future<void> scanNow() async {
    if (_scanning) return;
    final operationUuid = _activeOperationUuid;
    if (operationUuid == null) return;
    final generation = _generation;

    // Set BEFORE the first await, or two calls in one turn both pass the
    // check above and the guard protects nothing.
    _scanning = true;
    try {
      final since = _watermark;
      // One read transaction, so the counter and both queries see the same
      // moment. The new mark is the counter as read there, not the highest
      // stamp the rows carry: every row of the operation stored up to it has
      // just been read, and rows stored before v32 carry no stamp at all, so
      // a mark taken from them would stay at 0 and every scan would re-read
      // the whole operation. `notifyChanged` fires on every write anywhere in
      // the app, cloud sync of other operations included.
      final (opRows, qsoRows, newWatermark) = await db.transaction(() async {
        final counter = await (db.select(db.localStamps)..where((c) => c.id.equals(1))).getSingleOrNull();
        final opQuery = db.select(db.operations)..where((o) => o.uuid.equals(operationUuid));
        if (since > 0) opQuery.where((o) => o.localSeq.isBiggerThanValue(since));
        final qsoQuery = db.select(db.qsos)..where((q) => q.operation.equals(operationUuid));
        if (since > 0) qsoQuery.where((q) => q.localSeq.isBiggerThanValue(since));
        return (await opQuery.get(), await qsoQuery.get(), math.max(since, counter?.value ?? 0));
      });

      if (opRows.isEmpty && qsoRows.isEmpty) {
        if (_generation == generation) _watermark = newWatermark;
        return;
      }

      // The outbox is its own record of what has been emitted, so a record
      // whose current stamp is already on a row needs no second one.
      //
      // A null stamp NEVER counts as a match. `recorded[uuid]` is null both
      // for "no row exists" and for "a row exists with no stamp", so a record
      // whose own stamp is also null compares equal to both — silently
      // dropping every pre-stamp record (the ones the v6 backfill migration
      // exists for) on every scan, including a first share. Re-emitting one
      // is merely noisy: the prune collapses it and the receiver's staleness
      // gate absorbs it.
      final recorded = await _alreadyRecorded(operationUuid, since > 0 ? {...opRows.map((r) => r.uuid), ...qsoRows.map((r) => r.uuid)} : null);
      bool alreadyOut(String uuid, int? stamp) => stamp != null && recorded[uuid] == stamp;

      opRows.removeWhere((r) => alreadyOut(r.uuid, r.updatedAtMillis));
      qsoRows.removeWhere((r) => alreadyOut(r.uuid, r.updatedAtMillis));
      if (opRows.isEmpty && qsoRows.isEmpty) {
        if (_generation == generation) _watermark = newWatermark;
        return;
      }

      await db.batch((batch) {
        for (final row in opRows) {
          batch.insert(
            db.peerEvents,
            PeerEventsCompanion.insert(
              operationUuid: operationUuid,
              kind: 'operation',
              recordUuid: row.uuid,
              updatedAtMillis: Value(row.updatedAtMillis),
              data: jsonEncode({
                ...jsonDecode(row.data) as Map<String, dynamic>,
                'uuid': row.uuid,
                if (row.deleted) 'deleted': true,
                if (row.purged) 'purged': true,
              }),
            ),
          );
        }
        for (final row in qsoRows) {
          batch.insert(
            db.peerEvents,
            PeerEventsCompanion.insert(
              operationUuid: operationUuid,
              kind: 'qso',
              recordUuid: row.uuid,
              updatedAtMillis: Value(row.updatedAtMillis),
              data: jsonEncode({
                ...jsonDecode(row.data) as Map<String, dynamic>,
                'uuid': row.uuid,
                'operation': row.operation,
                if (row.deleted) 'deleted': true,
                if (row.purged) 'purged': true,
              }),
            ),
          );
        }
      });
      // Only if sharing is still on the same operation it was when this scan
      // started — see [_generation]'s doc.
      if (_generation == generation) _watermark = newWatermark;
      // AFTER the insert commits, never inside its transaction: the prune is
      // housekeeping, and a DELETE that throws (a concurrent writer holding
      // the table, a full disk) would otherwise roll back the snapshots it
      // was only meant to tidy up behind — losing a just-logged contact from
      // the outbox while `latestSeq` reports success. Failing to prune costs
      // unbounded growth, which is recoverable; failing to insert costs a QSO
      // that never reaches the other device.
      try {
        await _pruneSuperseded(operationUuid, {...opRows.map((r) => r.uuid), ...qsoRows.map((r) => r.uuid)});
      } catch (e) {
        log?.call('outbox prune failed for $operationUuid (rows will accumulate): $e');
      }
      onScanned?.call();
    } finally {
      _scanning = false;
    }
  }

  /// The stamp already on record for each of [recordUuids], or for every
  /// record of the operation when null (a first scan): what keeps a record
  /// the outbox already holds, as it stands, from being emitted again. A
  /// record merged back from a peer with the content this device sent is
  /// stored again, and so found again; without this, two devices would pass
  /// it back and forth for ever.
  ///
  /// Bounded by [_pruneSuperseded]: at most one row per record survives, so
  /// this is one small map, not the whole history.
  Future<Map<String, int?>> _alreadyRecorded(String operationUuid, Set<String>? recordUuids) async {
    // selectOnly, not select: a full row drags its whole JSON snapshot into
    // memory, and for a first scan that is every snapshot in the operation —
    // to read two small columns.
    final recordUuid = db.peerEvents.recordUuid;
    final stamp = db.peerEvents.updatedAtMillis;
    Future<List<TypedResult>> read(List<String>? slice) {
      final query = db.selectOnly(db.peerEvents)
        ..addColumns([recordUuid, stamp])
        ..where(db.peerEvents.operationUuid.equals(operationUuid))
        // Ordered so that where two rows exist for one record (an earlier
        // prune that failed), the NEWEST stamp is the one that survives into
        // the map.
        ..orderBy([OrderingTerm(expression: db.peerEvents.seq)]);
      if (slice != null) query.where(recordUuid.isIn(slice));
      return query.get();
    }

    final rows = <TypedResult>[];
    if (recordUuids == null) {
      rows.addAll(await read(null));
    } else {
      // Chunked under SQLite's bound-variable limit, as [_pruneSuperseded] is.
      final ids = recordUuids.toList();
      for (var i = 0; i < ids.length; i += 300) {
        rows.addAll(await read(ids.sublist(i, math.min(i + 300, ids.length))));
      }
    }
    return {for (final row in rows) row.read(recordUuid)!: row.read(stamp)};
  }

  /// Drops every row for [operationUuid] that a later row has superseded,
  /// keeping the newest per `recordUuid`.
  ///
  /// Safe because a row is a full snapshot, not a diff: a peer only ever
  /// needs the newest state of each record, and the row that superseded a
  /// deleted one carries a HIGHER `seq`, so a catch-up from any cursor still
  /// delivers it. `seq` is `INTEGER PRIMARY KEY AUTOINCREMENT`, so SQLite
  /// never reuses an id — a cursor held by a peer stays meaningful across
  /// this, which is the property the whole scheme rests on.
  ///
  /// What this bounds: without it the table grows with edits and with every
  /// re-share (records × edits × restarts). With it, roughly one row per
  /// record of every operation ever shared.
  Future<void> _pruneSuperseded(String operationUuid, Set<String> recordUuids) async {
    // Scoped to the records this scan just wrote, because those are the only
    // ones that can have gained a superseding row. The scoping is what makes
    // this cost scale with the records edited rather than with the operation,
    // but only because `peer_events_operation_record` exists: an `IN` list
    // over an UNindexed column drives no seeks, so without that index this
    // statement walks every outbox row of the operation — twice, once per arm
    // — per logged contact, on the same path that then pushes to peers.
    //
    // Chunked: each uuid is two bound variables here, and a first share of a
    // large operation would otherwise blow past SQLite's variable limit.
    const chunk = 300;
    final ids = recordUuids.toList();
    for (var i = 0; i < ids.length; i += chunk) {
      final slice = ids.sublist(i, math.min(i + chunk, ids.length));
      final places = List.filled(slice.length, '?').join(',');
      await db.customStatement(
        'DELETE FROM peer_events WHERE operation_uuid = ? AND record_uuid IN ($places) '
        'AND seq NOT IN (SELECT MAX(seq) FROM peer_events '
        'WHERE operation_uuid = ? AND record_uuid IN ($places) GROUP BY record_uuid)',
        [operationUuid, ...slice, operationUuid, ...slice],
      );
    }
  }

  /// This device's outbox events for [operationUuid] with `seq` strictly
  /// after [sinceSeq] (0 catches up a peer that has never synced this
  /// operation before), oldest first. Each map is exactly the shape
  /// `OperationsRepository.mergeFromPeer`/`QsosRepository.mergeFromPeer`
  /// expect as one entry of their input list — a catch-up reply hands this
  /// straight to whichever repository [PeerEventRow.kind] names.
  Future<List<PeerEventRow>> eventsSince(String operationUuid, int sinceSeq, {int limit = 500}) {
    return (db.select(db.peerEvents)
          ..where((e) => e.operationUuid.equals(operationUuid) & e.seq.isBiggerThanValue(sinceSeq))
          ..orderBy([(e) => OrderingTerm(expression: e.seq)])
          ..limit(limit))
        .get();
  }

  /// The highest `seq` this device has ever recorded for [operationUuid], or
  /// 0 if none — what this device tells a peer to catch IT up from.
  Future<int> latestSeq(String operationUuid) async {
    final maxSeq = db.peerEvents.seq.max();
    final query = db.selectOnly(db.peerEvents)
      ..addColumns([maxSeq])
      ..where(db.peerEvents.operationUuid.equals(operationUuid));
    return (await query.getSingle()).read(maxSeq) ?? 0;
  }
}

/// Per-peer, per-operation receive-side cursor — see `PeerCursors`' doc in
/// database.dart.
class PeerCursorStore {
  final HaLoDatabase db;

  PeerCursorStore(this.db);

  /// How far into [peerDeviceId]'s outbox for [operationUuid] this device has
  /// already applied — 0 if the pair has never synced this operation, which
  /// is also the right "since" value to request a full catch-up.
  Future<int> lastAppliedSeq(String peerDeviceId, String operationUuid) async {
    final row = await (db.select(db.peerCursors)..where((c) => c.peerDeviceId.equals(peerDeviceId) & c.operationUuid.equals(operationUuid))).getSingleOrNull();
    return row?.lastAppliedSeq ?? 0;
  }

  /// Whether the database takes a write now: a cursor rewritten as it
  /// stands. What tells a batch whose records fail from a database that is
  /// failing them all — locked, or full.
  Future<bool> writable(String peerDeviceId, String operationUuid) async {
    try {
      await db.customUpdate(
        'UPDATE peer_cursors SET last_applied_seq = last_applied_seq WHERE peer_device_id = ? AND operation_uuid = ?',
        variables: [Variable.withString(peerDeviceId), Variable.withString(operationUuid)],
        updates: {db.peerCursors},
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Advances the cursor to [seq] — never backwards, so an out-of-order
  /// delivery (a retransmit racing a newer live push) can't rewind a peer
  /// that's already caught up past it. Read-then-write, but inside one
  /// `transaction()` so two concurrent calls for the same pair (a live push
  /// racing a catch-up batch) can't both read the same starting point and
  /// have the smaller `seq` win by committing last.
  Future<void> advanceTo(String peerDeviceId, String operationUuid, int seq) async {
    await db.transaction(() async {
      final current = await lastAppliedSeq(peerDeviceId, operationUuid);
      if (seq <= current) return;
      await db
          .into(db.peerCursors)
          .insertOnConflictUpdate(PeerCursorsCompanion.insert(peerDeviceId: peerDeviceId, operationUuid: operationUuid, lastAppliedSeq: Value(seq)));
    });
  }
}
