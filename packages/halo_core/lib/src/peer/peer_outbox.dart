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
// changed in the [PeerOutbox.carried] operations since the last one, rather
// than requiring every write path to remember to call something. A write path added later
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

/// One version of a record as the outbox recorded it.
typedef _Version = ({int? stamp, bool deleted, bool purged, String? maker});

class PeerOutbox {
  final HaLoDatabase db;

  /// Real time, like `SyncEngine`'s — a travelled clock must not warp how
  /// long a burst of edits waits to coalesce (docs/design/time.md).
  static const debounceDelay = Duration(milliseconds: 500);
  static const debounceMaxWait = Duration(seconds: 3);

  /// The highest `localSeq` already scanned for each operation in [carried]
  /// (the stamp this device gives every store, peer-network.md §2). One that
  /// joins starts at 0 — see [carried]'s setter.
  final Map<String, int> _watermarks = {};

  /// The [_generation] each operation in [carried] joined at, checked by
  /// [scanNow] after its transaction commits: a scan still in flight when an
  /// operation leaves and joins again must not overwrite the fresh 0 with
  /// the mark it read before. The rows that scan already wrote to
  /// `PeerEvents` are harmless to keep either way.
  final Map<String, int> _joinedAt = {};
  int _generation = 0;

  /// True while a scan's transaction is in flight. A call that arrives
  /// meanwhile sets [_again] rather than reading the same watermarks twice
  /// and writing duplicate `PeerEvents` rows for the same records; the scan
  /// in flight runs once more when it is done, so a version merged from a
  /// peer meanwhile is passed on without waiting for the next write.
  bool _scanning = false;
  bool _again = false;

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

  /// Every operation this device carries (peer-network.md §5): each shared
  /// operation it holds, open or not, and the one the operator has open.
  Set<String> get carried => Set.unmodifiable(_watermarks.keys);

  set carried(Set<String> operationUuids) {
    for (final gone in _watermarks.keys.where((uuid) => !operationUuids.contains(uuid)).toList()) {
      _watermarks.remove(gone);
      _joinedAt.remove(gone);
    }
    for (final uuid in operationUuids) {
      if (_watermarks.containsKey(uuid)) continue;
      // From 0, so the first scan reads the whole operation: the stamps are
      // one counter for every operation, and the joining one's records were
      // stored below marks the others' scans raised. Paid once per join, not
      // per scan, and nothing is re-sent for it: [_alreadyRecorded] filters
      // out everything the outbox already holds.
      _watermarks[uuid] = 0;
      _joinedAt[uuid] = ++_generation;
    }
    if (_watermarks.isEmpty) {
      _debounceTimer?.cancel();
      _debounceStartedAt = null;
    }
  }

  void dispose() => _debounceTimer?.cancel();

  /// Called after every local write (wired via the repositories' `onChange`
  /// callback, exactly like `SyncEngine.notifyChanged`) — debounces a scan so
  /// a burst of edits (e.g. typing) coalesces into one, but never waits more
  /// than [debounceMaxWait] if edits keep arriving back-to-back.
  void notifyChanged() {
    if (_watermarks.isEmpty) return;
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
  /// the real trigger for a local write; a batch merged from a peer is
  /// scanned at once (peer-network.md §5.1), and tests that need the outbox
  /// caught up deterministically call this directly too.
  ///
  /// Records are found by `localSeq`, never by the `updatedAtMillis` they
  /// carry: a record merged from a peer or from LoFi keeps the stamp its
  /// writer gave it, which can sit below anything this device wrote since,
  /// and a relay that skipped it would lose it (peer-network.md §2).
  ///
  /// Known gap: one record edited TWICE inside a single millisecond by the
  /// same device. The second edit is found, but it carries the stamp, maker
  /// and deletion already recorded, so it reads as already out and its
  /// content waits for the next edit or re-share. A receiver holding the
  /// first would refuse it as not newer anyway.
  Future<void> scanNow() async {
    if (_scanning) {
      _again = true;
      return;
    }
    if (_watermarks.isEmpty) return;

    // Set BEFORE the first await, or two calls in one turn both pass the
    // check above and the guard protects nothing.
    _scanning = true;
    try {
      do {
        _again = false;
        await _scanOnce();
        // After each pass, not once at the end: a catch-up whose batches
        // keep merging while a scan runs keeps this loop going, and this
        // operator's own contacts would wait for it to pause.
        _announce();
      } while (_again && _watermarks.isNotEmpty);
    } finally {
      _scanning = false;
      // Also when a later operation's write throws: an earlier one's rows
      // are recorded and its mark is past them, so no later scan would
      // announce them.
      _announce();
    }
  }

  /// Rows recorded and not yet announced through [onScanned].
  bool _unannounced = false;

  void _announce() {
    if (!_unannounced) return;
    _unannounced = false;
    onScanned?.call();
  }

  /// One pass over every carried operation, each in a transaction of its
  /// own, so what a scan holds in memory and how long it holds the database
  /// are one operation's, however many a device carries.
  Future<void> _scanOnce() async {
    for (final MapEntry(key: operationUuid, value: since) in Map.of(_watermarks).entries) {
      final joined = _joinedAt[operationUuid];
      if (joined == null) continue;
      // One read transaction, so the counter and both queries see the same
      // moment. The new mark is the counter as read there, not the highest
      // stamp the rows carry: every row of the operation stored up to it has
      // just been read, and rows stored before v32 carry no stamp at all, so
      // a mark taken from them would stay at 0 and every scan would re-read
      // the whole operation. `notifyChanged` fires on every write anywhere in
      // the app, cloud sync of other operations included.
      final (opRows, qsoRows, counter) = await db.transaction(() async {
        final counter = await (db.select(db.localStamps)..where((c) => c.id.equals(1))).getSingleOrNull();
        final opQuery = db.select(db.operations)..where((o) => o.uuid.equals(operationUuid));
        if (since > 0) opQuery.where((o) => o.localSeq.isBiggerThanValue(since));
        final qsoQuery = db.select(db.qsos)..where((q) => q.operation.equals(operationUuid));
        if (since > 0) qsoQuery.where((q) => q.localSeq.isBiggerThanValue(since));
        return (await opQuery.get(), await qsoQuery.get(), counter?.value ?? 0);
      });
      await _record(operationUuid, opRows, qsoRows, firstScan: since == 0);
      // Only if the operation is still carried since the same join — see
      // [_joinedAt]'s doc.
      if (_joinedAt[operationUuid] == joined) _watermarks[operationUuid] = math.max(since, counter);
    }
  }

  /// Writes the versions of [opRows] and [qsoRows] the outbox does not hold
  /// yet for [operationUuid].
  Future<void> _record(String operationUuid, List<OperationRow> opRows, List<QsoRow> qsoRows, {required bool firstScan}) async {
    if (opRows.isEmpty && qsoRows.isEmpty) return;

    // The outbox is its own record of what has been emitted, so a record
    // whose current version is already on a row needs no second one. A
    // version is its stamp, its deletion and its maker, not the stamp alone:
    // a version that wins a tie (`winsTie`) and a tombstone LoFi repairs
    // over the live copy are both stored at the stamp already recorded, and
    // matched on it alone neither would ever be passed on (§5.1).
    //
    // A null stamp NEVER counts as a match. `recorded[uuid]` is null both
    // for "no row exists" and for "a row exists with no stamp", so a record
    // whose own stamp is also null compares equal to both — silently
    // dropping every pre-stamp record (the ones the v6 backfill migration
    // exists for) on every scan, including a first share. Re-emitting one
    // is merely noisy: the prune collapses it and the receiver's staleness
    // gate absorbs it.
    final recorded = await _alreadyRecorded(operationUuid, firstScan ? null : {...opRows.map((r) => r.uuid), ...qsoRows.map((r) => r.uuid)});
    bool alreadyOut(String uuid, int? stamp, bool deleted, bool purged, String data) {
      final held = recorded[uuid];
      if (stamp == null || held == null || held.stamp != stamp || held.deleted != deleted || held.purged != purged) return false;
      return held.maker == _makerOf(data);
    }

    opRows = [...opRows.where((r) => !alreadyOut(r.uuid, r.updatedAtMillis, r.deleted, r.purged, r.data))];
    qsoRows = [...qsoRows.where((r) => !alreadyOut(r.uuid, r.updatedAtMillis, r.deleted, r.purged, r.data))];
    if (opRows.isEmpty && qsoRows.isEmpty) return;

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
    _unannounced = true;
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
  }

  /// The device that made version [data] (`changedBy.dev`), or null.
  static String? _makerOf(String data) {
    try {
      final decoded = jsonDecode(data);
      final by = decoded is Map ? decoded['changedBy'] : null;
      final dev = by is Map ? by['dev'] : null;
      return dev is String ? dev : null;
    } on FormatException {
      return null;
    }
  }

  /// The version already on record for each of [recordUuids], or for every
  /// record of the operation when null (a first scan): what keeps a record
  /// the outbox already holds, as it stands, from being emitted again. A
  /// record merged back from a peer with the content this device sent is
  /// stored again, and so found again; without this, two devices would pass
  /// it back and forth for ever.
  ///
  /// Bounded by [_pruneSuperseded]: at most one row per record survives, so
  /// this is one small map, not the whole history.
  Future<Map<String, _Version>> _alreadyRecorded(String operationUuid, Set<String>? recordUuids) async {
    // selectOnly, not select, and the snapshot's fields read by SQLite: a
    // full row drags its whole JSON snapshot into memory, and for a first
    // scan that is every snapshot in the operation — to read a few small
    // values.
    final recordUuid = db.peerEvents.recordUuid;
    final stamp = db.peerEvents.updatedAtMillis;
    const deleted = CustomExpression<bool>("json_extract(peer_events.data, '\$.deleted') IS 1");
    const purged = CustomExpression<bool>("json_extract(peer_events.data, '\$.purged') IS 1");
    const maker = CustomExpression<String>("json_extract(peer_events.data, '\$.changedBy.dev')");
    Future<List<TypedResult>> read(List<String>? slice) {
      final query = db.selectOnly(db.peerEvents)
        ..addColumns([recordUuid, stamp, deleted, purged, maker])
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
    return {
      for (final row in rows)
        row.read(recordUuid)!: (stamp: row.read(stamp), deleted: row.read(deleted) ?? false, purged: row.read(purged) ?? false, maker: row.read(maker)),
    };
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
  ///
  /// [contacts]: only the events of these contacts, and none of the
  /// operation's own. Chosen here, not from the rows a [limit] let through:
  /// a batch emptied afterwards is never acked, and what follows it would
  /// not be asked for.
  Future<List<PeerEventRow>> eventsSince(String operationUuid, int sinceSeq, {int limit = 500, List<String>? contacts}) {
    return (db.select(db.peerEvents)
          ..where((e) => e.operationUuid.equals(operationUuid) & e.seq.isBiggerThanValue(sinceSeq))
          ..where((e) => contacts == null ? const Constant(true) : e.kind.equals('qso') & e.recordUuid.isIn(contacts))
          ..orderBy([(e) => OrderingTerm(expression: e.seq)])
          ..limit(limit))
        .get();
  }

  /// Which of [contacts] this outbox has an event for, at or before [seq].
  Future<Set<String>> recordedThrough(String operationUuid, int seq, List<String> contacts) async {
    final rows = await (db.select(
      db.peerEvents,
    )..where((e) => e.operationUuid.equals(operationUuid) & e.seq.isSmallerOrEqualValue(seq) & e.kind.equals('qso') & e.recordUuid.isIn(contacts))).get();
    return {for (final row in rows) row.recordUuid};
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
