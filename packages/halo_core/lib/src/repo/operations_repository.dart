// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Operations: the only writer to the `operations` table, and the sync
// watermark it hands the sync engine. The contract every repository keeps is
// stated in repo_support.dart.

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../dev_log.dart';
import '../models/location_from_refs.dart';
import '../models/state_from_refs.dart';
import '../models/location_repair.dart';
import '../models/models.dart';
import '../models/operation_lifecycle.dart';
import '../models/operation_operator.dart';
import '../models/operation_station_calls.dart';
import '../models/qson_values.dart';
import '../models/segments.dart';
import '../models/transfer.dart';
import '../uuid.dart';
import 'write_policy.dart';

import 'account_sync_scope.dart';
import 'peer_intake.dart';
import 'record_makers.dart';
import 'repo_support.dart';

/// Tracks the min/max `syncedAtMillis` seen while merging one inbound sync
/// batch — see `OperationsRepository.mergeFromSync`.
class SyncWatermark {
  int? earliestSyncedAtMillis;
  int? latestSyncedAtMillis;

  void include(int? syncedAtMillis) {
    if (syncedAtMillis == null) return;
    if (earliestSyncedAtMillis == null || syncedAtMillis < earliestSyncedAtMillis!) {
      earliestSyncedAtMillis = syncedAtMillis;
    }
    if (latestSyncedAtMillis == null || syncedAtMillis > latestSyncedAtMillis!) {
      latestSyncedAtMillis = syncedAtMillis;
    }
  }
}

class OperationsRepository {
  final HaLoDatabase db;

  /// Notified after every local write so the sync engine can debounce a
  /// small-batch round (DESIGN.md §4) — kept as a plain callback rather than
  /// a direct dependency so this repository doesn't need to know the sync
  /// engine's type. Called outside any transaction the write runs in
  /// ([outsideTransaction]), so a listener's timers never inherit one.
  final void Function()? onChange;

  /// Runs after every LOCAL data write ([saveData]) but a status move, with
  /// the stored row as it was and the operation as saved. The segments model needs it: a
  /// `break`/`start` override replaces the base rather than tracking it, so
  /// an edit to what the latest segment restates (refs, location) has to be
  /// written onto that segment too, or the current stretch keeps the values
  /// from before the edit. Sync-received revisions go through
  /// `mergeFromSync` and never reach this — they carry their own event rows.
  final Future<void> Function(Operation? before, Operation after)? onLocalSave;

  /// Runs after [mergeFromSync] or [mergeFromPeer] stores a revision, with
  /// the operation as stored, outside the merge's transaction. A shared operation's event rows
  /// do NOT all come with it: a manager's save restates every segment row but
  /// the end of the log, which only the owner's devices may write
  /// (shared-operations.md §6.2), so they follow the revision here.
  final Future<void> Function(Operation after)? onReceived;

  /// Seals the segment rows of an operation whose station calls are in
  /// app-polo's shape (`QsosStationCalls.sealSegmentStationCalls`), [moving]
  /// when this write is what put them there ([movesIntoPoloShape]), [merged]
  /// when it is a revision from sync or a peer. Run
  /// inside the transaction that writes the operation — a local save, a sync
  /// or a peer revision alike — so no reader sees the new shape over rows
  /// that would read calls their stretch never had.
  final Future<void> Function(String operationUuid, {required bool moving, required bool merged})? sealSegmentRows;

  OperationsRepository(this.db, {void Function()? onChange, this.onLocalSave, this.sealSegmentRows, this.onReceived}) : onChange = outsideTransaction(onChange);

  Future<void> _sealSegmentRows(String uuid, Map<String, dynamic>? before, Map<String, dynamic> after) async {
    if (sealSegmentRows == null || !hasPoloStationCalls(after)) return;
    await sealSegmentRows!(uuid, moving: movesIntoPoloShape(before, after), merged: false);
  }

  /// [_sealSegmentRows] for a merged revision, over the [existing] row it
  /// replaced. Only a stored revision that reads out of app-polo's shape
  /// makes this the move: an operation new to this device, or one whose
  /// stored blob will not decode, may have had its calls in that shape when
  /// its rows were written, and sealing them bare would take from each
  /// stretch the calls it inherits. Decoded leniently, as
  /// [_keepingLifecycleKeys] decodes it: a throw here would roll back the
  /// whole batch and wedge sync on one bad row.
  Future<void> _sealMergedSegmentRows(String uuid, OperationRow? existing, Map<String, dynamic> after) async {
    if (sealSegmentRows == null || !hasPoloStationCalls(after)) return;
    Map<String, dynamic>? before;
    try {
      before = existing == null ? null : asQsonMap(jsonDecode(existing.data));
    } on FormatException {
      before = null;
    }
    await sealSegmentRows!(uuid, moving: before != null && movesIntoPoloShape(before, after), merged: true);
  }

  final _deletions = StreamController<String>.broadcast();

  /// The uuid of each operation deleted or restored — here, by sync, or by a
  /// peer. Its contacts leave or rejoin the log with no write to any of
  /// them, so `QsosRepository.changes` never names them; what follows the
  /// whole log hears it here (docs/design/claims.md §6).
  Stream<String> get deletions => _deletions.stream;

  final _creations = StreamController<String>.broadcast();

  /// The uuid of each operation [create] starts here, not one read from a
  /// file or another device: the operator moving on to a new one.
  Stream<String> get creations => _creations.stream;

  /// The `status` column mirrors the same key inside `data`, so every write
  /// path has to restate it — a row whose column disagrees with its blob
  /// would make the sweep and the operation list answer differently about the
  /// same operation. Written as an explicit null: a record arriving from
  /// app-polo or an older build carries no status, and leaving the column at
  /// whatever it held would keep one the sender has no idea about.
  static Value<String?> _mirroredStatus(Map<String, dynamic> data) => Value(asQsonString(data['status']));

  /// Puts the lifecycle keys an INBOUND record does not carry back into it,
  /// from the row it is replacing.
  ///
  /// A merge replaces the blob wholesale, and app-polo — plus any halo build
  /// older than the lifecycle — round-trips an operation without these keys
  /// at all. Left alone, a polo user renaming an operation would erase the
  /// operator's `completed` on every device, and the sweep would re-derive a
  /// `paused` in its place — quietly walking back a declaration nothing else
  /// is allowed to make.
  ///
  /// The presence of `status` is the whole test, and the three keys move as
  /// ONE: a record that carries a status is a device that knows about the
  /// lifecycle stating it, and its stamps are that status's — restoring an
  /// older `statusAtMillis` underneath a newer status would date a
  /// declaration the operator never made.
  /// Returns [data] ITSELF when there is nothing to restore — both merge
  /// paths tell a repair from a plain copy with `identical`, and a fresh map
  /// returned here would mark every inbound record dirty.
  Map<String, dynamic> _keepingLifecycleKeys(Map<String, dynamic> data, OperationRow? existing) {
    if (existing == null || data.containsKey('status')) return data;
    // Decoded here rather than through `_operationFromRow`, which hard-casts
    // and normalizes: this runs inside the merge transaction, for every
    // inbound record that carries no status — which is every app-polo record,
    // forever. A blob that will not decode simply loses its lifecycle keys to
    // the incoming record, the way `_keepingOwnSeatOperator` treats its own
    // unreadable input. Throwing would roll back the whole batch and wedge
    // sync on one bad row instead of letting the row heal.
    final Object? decoded;
    try {
      decoded = jsonDecode(existing.data);
    } catch (_) {
      return data;
    }
    if (decoded is! Map) return data;
    final stored = decoded;
    final restored = {
      for (final key in _lifecycleKeys)
        if (stored.containsKey(key)) key: stored[key],
    };
    if (restored.isEmpty) return data;
    // Silent, deliberately — NOT a repair the way a defended seat operator
    // is. Marking the row dirty would push it, and on the first pull after
    // an upgrade EVERY inbound record lacks a status, so a whole account's
    // operations would go back out at once. The status reaches the server
    // through the write that set it; this only stops a sender that knows
    // nothing about the lifecycle from erasing it on the way past.
    return {...restored, ...data};
  }

  /// Creating is never refused while the clock is travelled — the station call
  /// is marked instead, by [markedForTravel]. A refusal here would be
  /// unescapable: an operation is judged test data by its stored callsign, and
  /// there is nothing stored yet to judge.
  Future<Operation> create({required String stationCall, String userTitle = ''}) async {
    final operation = await createFromData({'stationCall': stationCall, 'userTitle': userTitle});
    _creations.add(operation.uuid);
    return operation;
  }

  /// A new operation, under a fresh uuid, holding [data] — what [create]
  /// starts from, or a whole operation read from a file
  /// (`importQsonOperation`). Marked for travel the same way [create] is.
  ///
  /// [data]'s own `createdAtMillis` is kept: an imported operation was
  /// created when its original was, not when it arrived here.
  Future<Operation> createFromData(Map<String, dynamic> marked) async {
    // Unmarked here, not only where the row is encoded: the operation handed
    // back must be the one stored.
    final data = withoutContestMarks(marked);
    // Every call marked, not only `stationCall`'s: app-polo keeps the others
    // beside it, and one left unmarked is a real call on a travelled log.
    // Several calls go in app-polo's shape, as any save here writes them; one
    // already in it stays as written unless a call is marked, or its
    // `allStationCalls` would lose the list as typed.
    // Deduped once marked: "KI2D, KI2D/TEST" is one call then.
    final calls = splitStationCalls(stationCallsOfData(data).map(markedForTravel).join(','));
    final asWritten = !AppClock.instance.isTravelling && poloStationCallKeys.any((key) => data[key] != null);
    final uuid = uuidGenerator.v4();
    final operation = Operation(
      uuid: uuid,
      data: stampedBy(
        {
          ...asWritten
              ? {...data, 'stationCall': (asQsonString(data['stationCall']) ?? '').toUpperCase()}
              : withStationCalls(
                  data,
                  calls,
                  off: stationCallsOffFor(Operation(uuid: '', data: data)).map(markedForTravel),
                ),
          // A new operation starts the lifecycle; one read from a file keeps the
          // state it was exported in, and the sweep takes it from there. The
          // log-domain clock, so the thresholds line up with QSO times
          // (docs/design/time.md §1).
          'status': asQsonString(data['status']) ?? OperationStatus.fresh,
          'statusAtMillis': asQsonNum(data['statusAtMillis'])?.toInt() ?? nowMillis(),
          // The creation DATE is what the operator reads, so it travels; the
          // revision stamp is what another device compares against, so it does
          // not (realNowMillis's doc comment, docs/design/time.md §1).
          'createdAtMillis': asQsonNum(data['createdAtMillis'])?.toInt() ?? nowMillis(),
        },
        realNowMillis(),
        await makerStampFor(db, uuid),
        keepCreatedBy: true,
      ),
    );
    await db
        .into(db.operations)
        .insert(
          OperationsCompanion.insert(
            uuid: operation.uuid,
            data: Value(encodeOperationData(operation.data, 'operations:create')),
            // The column mirrors the revision stamp inside `data`, so it reads
            // the same real clock.
            updatedAtMillis: Value(asQsonNum(operation.data['updatedAtMillis'])!.toInt()),
            status: _mirroredStatus(operation.data),
          ),
        );
    onChange?.call();
    return operation;
  }

  /// [includeDeleted] adds soft-deleted operations, which the operator can
  /// still undelete — never purged ones: those are on their way to a hard
  /// delete and have their own flow ([watchReceivedPurgesPending]).
  ///
  /// [includeShared] false leaves out the operations the list's Shared group
  /// shows instead (docs/design/shared-operations.md §6.1): every one with a
  /// sharing role on this device, except the owner's own once its sharing has
  /// ended, which is an ordinary operation of theirs again. Everything else
  /// that lists operations, opening one by a link included, keeps them.
  Stream<List<Operation>> watchAll({bool includeDeleted = false, bool includeShared = true}) {
    // Sorting falls back to fields within the JSON data blob (like
    // createdAtMillis) for operations with no QSOs, so the sort happens
    // in Dart rather than SQL.
    final query = (db.select(db.operations)..where((op) => includeDeleted ? op.purged.equals(false) : op.deleted.equals(false)));
    if (!includeShared) {
      final inSharedGroup = db.selectOnly(db.sharedOperations)
        ..addColumns([db.sharedOperations.uuid])
        ..where(db.sharedOperations.role.equals('member') | db.sharedOperations.state.equals('shared'));
      query.where((op) => op.uuid.isNotInQuery(inSharedGroup));
    }
    return query.watch().map((rows) {
      final list = rows.map(_operationFromRow).toList();
      list.sort((a, b) {
        final aTime = a.startAtMillisMax ?? a.createdAtMillis ?? 0;
        final bTime = b.startAtMillisMax ?? b.createdAtMillis ?? 0;
        final cmp = bTime.compareTo(aTime);
        if (cmp != 0) return cmp;

        // Tie-breaker: createdAtMillis DESC (most recently created first)
        final aCreated = a.createdAtMillis ?? 0;
        final bCreated = b.createdAtMillis ?? 0;
        return bCreated.compareTo(aCreated);
      });
      return list;
    });
  }

  Future<Operation?> get(String uuid) async {
    final row = await (db.select(db.operations)..where((op) => op.uuid.equals(uuid))).getSingleOrNull();
    return row == null ? null : _operationFromRow(row);
  }

  /// Reactive single-operation query — emits the current row and every later
  /// version (counter refreshes, detail/activity/location edits, and the
  /// `localData` scoring summary a rescore writes). Lets views bind the
  /// operation instead of manually re-fetching after each mutating action, so
  /// there's no stale copy or hand-rolled `localData` merge to keep in sync.
  /// Emits null if the operation doesn't exist (or is hard-deleted).
  Stream<Operation?> watchOperation(String uuid) {
    return (db.select(db.operations)..where((op) => op.uuid.equals(uuid))).watchSingleOrNull().map((row) => row == null ? null : _operationFromRow(row));
  }

  /// Throws [WriteRefused] while the clock is travelled unless BOTH the stored
  /// operation and the edit are test data — see [WritePolicy].
  ///
  /// An operation with no location of its own is placed by the refs it saves
  /// ([locationFollowsRefs]), unless [followRefs] is false: a caller that
  /// already ran the rule on every edit of its own draft passes that, because
  /// re-deciding against the stored row would undo what the operator did
  /// between those edits — a location they cleared would come back.
  ///
  /// [lifecycleOnly] is for a save that moves nothing but the status and its
  /// stamps ([setStatus]), or bookkeeping read in the same transaction
  /// ([recordTransfer]): it skips [onLocalSave], whose segment pass reads
  /// none of them. That save is the one the operator waits on to log again,
  /// and on a segmented log the pass costs an extension round trip per row.
  ///
  /// Every OTHER save keeps the stored status and its stamps, whatever
  /// [operation] carries: a caller holds its copy across a screen the
  /// operator fills in, and a Finish synced in from another device meanwhile
  /// would otherwise be written back over with the state the copy was read in.
  Future<void> saveData(Operation operation, {bool followRefs = true, bool lifecycleOnly = false}) async {
    var now = realNowMillis();
    final by = await makerStampFor(db, operation.uuid);
    // Unmarked before anything reads it, not only where the row is encoded:
    // the segments restamped from it after the write would store the mark.
    var data = stampedBy(withoutContestMarks(operation.data), now, by, keepCreatedBy: true);
    // Read before anything is written, and judged on the STORED row: an edit
    // that adds /TEST to a real operation must not be the thing that lets
    // itself through. One transaction with the write: a status set between
    // the two would be written back over with the one read here.
    final existing = await db.transaction(() async {
      final existing = await get(operation.uuid);
      // Past the row this transaction writes over, which only it can read.
      final past = stampPast(existing?.updatedAtMillis);
      if (past != now) data = stampedBy(data, now = past, by, keepCreatedBy: true);
      if (existing != null && !lifecycleOnly) {
        // `sharing` with them: only the owner's sharing actions write it
        // (`OwnerSharing`, shared-operations.md §4.2), and they save as
        // bookkeeping. A screen's copy read before a sharing started would
        // otherwise end it here, and on every device the record reaches.
        for (final key in [..._lifecycleKeys, 'sharing']) {
          if (existing.data.containsKey(key)) {
            data[key] = existing.data[key];
          } else {
            data.remove(key);
          }
        }
      }
      if (followRefs) locationFollowsRefs(existing?.data, data);
      // Every save, not only the setup sheet's: a ref added from the Maps
      // tab, a deep link or an import, or a state set from anywhere, must not
      // leave a park asking for a state the operation already names.
      refsFollowOperationState(existing?.data, data);
      final status = asQsonString(data['status']);
      final refusal =
          WritePolicy.forOperation(existing) ??
          WritePolicy.forOperationStayingTest(Operation(uuid: operation.uuid, data: data)) ??
          WritePolicy.forMemberOperation(await memberAccessFor(db, operation.uuid), status: status == existing?.status ? null : status, from: existing?.status);
      if (refusal != null) throw refusal;
      var companion = OperationsCompanion(
        data: Value(encodeOperationData(data, 'operations:saveData')),
        synced: const Value(false),
        updatedAtMillis: Value(now),
        status: _mirroredStatus(data),
      );
      // A pending purge only makes sense while the operation still reads as a
      // Test Operation. If the station call was just edited away from /T or
      // /TEST — fixing a misclassification, or received an update via sync
      // that no longer flags it — cancel the purge rather than let a now-real
      // operation's QSOs get hard-deleted out from under the edit. Checked
      // against the row rather than the in-memory [operation] snapshot: this
      // must key off whatever `purged` state the DATABASE currently holds.
      //
      // Clears `deleted` too, not just `purged`/`purgedLocally`: a purged row
      // is always also tombstoned (`_writeDeleted`, `mergeFromSync`), and
      // `watchOperation` doesn't filter on `deleted` — an operation view left
      // open on this uuid can still reach this save. Leaving `deleted: true`
      // here would "fix" the misclassification while still losing the
      // operation from every list that DOES filter on it, with no path back.
      if (existing != null && existing.purged && !Operation(uuid: operation.uuid, data: data).isTestOperation) {
        companion = companion.copyWith(deleted: const Value(false), purged: const Value(false), purgedLocally: const Value(false));
      }
      await (db.update(db.operations)..where((op) => op.uuid.equals(operation.uuid))).write(companion);
      if (!lifecycleOnly) await _sealSegmentRows(operation.uuid, existing?.data, data);
      return existing;
    });
    // The row is already committed, so the change HAS to be announced —
    // without this, a throw out of the callback leaves the edit saved and
    // both the sync engine and the peer outbox unaware of it until some
    // later, unrelated write happens to wake them.
    try {
      if (!lifecycleOnly) await onLocalSave?.call(existing, Operation(uuid: operation.uuid, data: data));
    } finally {
      onChange?.call();
    }
  }

  /// Moves [uuid] to [status].
  ///
  /// Returns the saved operation, or null when nothing was written: the
  /// operation is gone, or its status already stands.
  ///
  /// [atMillis] is when the state being written became true, defaulting to
  /// now. An import states its own: a log of contacts from last year becomes
  /// `active` as of its newest contact, not as of the moment it was read off
  /// disk, so the sweep pauses it on the next pass instead of calling a
  /// finished log live for the next twelve hours.
  ///
  /// [restamp] false is for the edit-reverts rule alone: an edit to a
  /// processed log contradicts the operator's "I am done" rather than
  /// renewing it, and moving the stamp to now would make the edited QSO's
  /// own revision compare equal to it — hiding the very edit that caused the
  /// revert from anything asking what changed since.
  ///
  /// [evenIfUnchanged] restamps a status that is already what it is being set
  /// to, and so does nothing at all without [restamp] — the stamp is the only
  /// thing such a write has to say. It is for an EXPLICIT transition, and
  /// only for one. An
  /// operator tapping RESTART on an operation the panel shows as quiet is
  /// declaring "I am back" about a record that already says `active`, and
  /// the stamp is the only thing that carries that declaration — without it
  /// the panel measures the same silence a moment later and locks the row
  /// again, with the operator's one control doing nothing. Every inferred
  /// transition leaves this false, so a settled sweep still writes nothing.
  ///
  /// Throws [WriteRefused] under a travelled clock, like any other write
  /// ([WritePolicy]); the sweep tolerates that rather than wedging on it.
  ///
  /// Read and written in one transaction: the save writes the whole record
  /// from this read, and an operator's save landing between the two would be
  /// lost under it.
  Future<Operation?> setStatus(String uuid, String status, {bool restamp = true, bool evenIfUnchanged = false, int? atMillis}) => db.transaction(() async {
    final operation = await get(uuid);
    if (operation == null) return null;
    if (operation.status == status && !(evenIfUnchanged && restamp)) return null;

    final updated = Operation(
      uuid: uuid,
      data: _withStatus(operation.data, status, restamp: restamp, atMillis: atMillis),
    );
    await saveData(updated, lifecycleOnly: true);
    return updated;
  });

  /// A status the lifecycle INFERS — the sweep's transitions, and the status
  /// it derives for a log that carries none — written for this device alone.
  ///
  /// [decide] is handed the STORED operation, inside the write's transaction,
  /// and returns the move, or null for none. Decided from an earlier read, a
  /// pass working through a backlog would pause a log the operator finished,
  /// or lock one they just continued, while it was getting to it.
  ///
  /// Neither queued for sync nor restamped: every device infers the same from
  /// the same log and clock, so there is nothing to send — and sent, the write
  /// would carry this device's whole copy out as the newest revision, with
  /// nobody having touched it. From a device behind on sync, or one first
  /// seeing a record app-polo stripped of its status, that copy reverts every
  /// edit made elsewhere, the operator's own Finish among them.
  ///
  /// The status does leave with the operation's next real save, which keeps
  /// it ([saveData]). That save writes this device's whole copy anyway, last
  /// writer winning like every other field, so it carries no stale status the
  /// rest of its copy would not carry with it.
  ///
  /// Where no move is due, the `status` column is brought into line with the
  /// blob if it is not. A blob can carry a status the column never received:
  /// one synced in while this device ran a build that kept the key without
  /// mirroring it. Left unmirrored, the edits that should revert a sent log
  /// read the column, find nothing, and let it archive as though untouched.
  ///
  /// Throws [WriteRefused] under a travelled clock, like [setStatus].
  Future<Operation?> inferStatus(String uuid, ({String status, int? atMillis})? Function(Operation operation) decide) => db.transaction(() async {
    final row = await (db.select(db.operations)..where((op) => op.uuid.equals(uuid))).getSingleOrNull();
    if (row == null) return null;
    final operation = _operationFromRow(row);
    final next = decide(operation);
    if (next == null || next.status == operation.status) {
      final mirrored = _mirroredStatus(operation.data);
      if (row.status != mirrored.value) {
        await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(OperationsCompanion(status: mirrored));
      }
      return null;
    }
    // The owner's devices infer a shared operation's status; a member's
    // would only read its own partial log (shared-operations.md §6.2).
    if (await _onMemberDevice(uuid)) return null;
    final refusal = WritePolicy.forOperation(operation);
    if (refusal != null) throw refusal;
    final data = _withStatus(operation.data, next.status, atMillis: next.atMillis);
    await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(
      OperationsCompanion(data: Value(encodeOperationData(data, 'operations:inferStatus')), status: _mirroredStatus(data)),
    );
    return Operation(uuid: uuid, data: data);
  });

  /// [data] moved to [status], stamped [atMillis] or now.
  static Map<String, dynamic> _withStatus(Map<String, dynamic> data, String status, {bool restamp = true, int? atMillis}) => {
    ...data,
    'status': status,
    if (restamp) 'statusAtMillis': atMillis ?? nowMillis(),
    // Set on the way IN and never cleared: a revert to `completed` leaves
    // it, so what has been sent stays answerable after the log changes.
    if (status == OperationStatus.processed) 'processedAtMillis': atMillis ?? nowMillis(),
  };

  /// The lifecycle's answer to the log changing under it.
  ///
  /// A contact the operator LOGS reopens a closed operation: logging into a
  /// paused or completed log is the operator saying they are back at the
  /// radio, and it is what makes the 12-hour pause cheap. It also settles a
  /// race between devices: one uploads mid-activation while another keeps
  /// logging into the same operation, and the second device's next contact
  /// pulls it back to `active`. Stamped NOW, whatever time the contact
  /// carries: the operator entering this morning's paper log is at the radio
  /// now, and dated from the contacts the log would read as long silent, the
  /// panel locking the row and the sweep pausing it under them. An `active`
  /// log is NOT restamped per contact: that write would move the operation's
  /// revision and cost every logged contact a full rescore. The logging panel
  /// remembers its own last entry instead.
  ///
  /// A [bulk] insert is an import or a paste, which says nothing about
  /// anyone being at the radio. It brings a log not yet started to `active`,
  /// stamped from its newest contact so a year-old import pauses at the next
  /// sweep; a log already closed it only edits.
  ///
  /// LOCAL writes only — a contact that arrives by sync or from a peer never
  /// reaches this. On a member's device it writes nothing: these are the
  /// owner's device's to make (shared-operations.md §6.2), which then has to
  /// follow the contacts it RECEIVES as well; nothing does that yet.
  ///
  /// An EDIT to a `processed` or `archived` operation reverts it to
  /// `completed`, and no further: the state is a claim about the log's
  /// content, so the client that changes the content owes the correction.
  /// This is the whole of the uploaders' cheap staleness signal —
  /// `processed → completed` IS the notification that uploads went stale, at
  /// operation granularity, with nothing computed. It does not say WHICH
  /// contacts changed, so an ADIF hash still does the precision work, and it
  /// is best-effort besides: app-polo and older builds edit freely and know
  /// nothing about status.
  ///
  /// Reopening is not an edit. An operation already back on `active` is left
  /// there — the revert never drags one UP out of active, and never fires
  /// twice.
  Future<void> followContact(String operationUuid, {required bool isNewContact, int? atMillis, bool bulk = false}) async {
    if (operationUuid.isEmpty) return;
    // The mirrored columns, not the blob: this runs on every contact added,
    // edited or deleted, and the overwhelmingly common answer is "nothing to
    // do". Decoding and normalizing a whole operation to reach that answer
    // would put it on the logging hot path.
    final row =
        await (db.selectOnly(db.operations)
              ..addColumns([db.operations.status, db.operations.startAtMillisMax])
              ..where(db.operations.uuid.equals(operationUuid)))
            .getSingleOrNull();
    if (row == null) return;
    final status = row.read(db.operations.status);
    // A status a newer build wrote means something this one cannot evaluate,
    // and the sweep leaves it alone for that reason ([sweptStatusFor]).
    // Replaced by a contact here, that build's decision is undone on every
    // device the next sync reaches.
    if (status != null && status.isNotEmpty && !statusIsKnown(status)) return;

    if (isNewContact && !bulk) {
      if (status != OperationStatus.active && !await _onMemberDevice(operationUuid)) await setStatus(operationUuid, OperationStatus.active);
      return;
    }
    if (isNewContact && !_closedStatuses.contains(status)) {
      if (status != OperationStatus.active && !await _onMemberDevice(operationUuid)) {
        // Stamped from the contacts, not the clock: stamped `now`, last
        // year's log would read as active for the next twelve hours. The
        // caller's time wins over the column: a chunked import has not
        // refreshed the counters yet.
        await setStatus(operationUuid, OperationStatus.active, atMillis: atMillis ?? row.read(db.operations.startAtMillisMax));
      }
      return;
    }
    if ((status == OperationStatus.processed || status == OperationStatus.archived) && !await _onMemberDevice(operationUuid)) {
      await setStatus(operationUuid, OperationStatus.completed, restamp: false);
    }
  }

  /// Whether this device is a member of operation [uuid], where the
  /// lifecycle writes the app makes on its own are skipped, never refused
  /// (shared-operations.md §6.2): a refusal is for an operator who asked.
  Future<bool> _onMemberDevice(String uuid) async => await memberAccessFor(db, uuid) != null;

  /// The operations a lifecycle sweep might have something to say about:
  /// those with no status yet (everything written by a build without the
  /// lifecycle, and
  /// everything app-polo writes), the two states that age out, and a `new`
  /// or `ready` operation that has contacts in it — which is how a log
  /// filled by a bulk import, or one derived while its own QSOs were still
  /// on their way down from the server, gets picked back up.
  ///
  /// Selected on the COLUMNS so the common case reads no blobs at all: a
  /// device with hundreds of settled operations matches none of them.
  ///
  /// A status this build does not recognise is deliberately NOT selected —
  /// see [sweptStatusFor]. Deleted operations are left out: a tombstone has
  /// no lifecycle.
  ///
  /// Uuids only: the sweep decides from the row it reads inside each write
  /// ([inferStatus]), never from this one.
  Future<List<String>> lifecycleSweepCandidates() async {
    final op = db.operations;
    final query = db.selectOnly(op)
      ..addColumns([op.uuid])
      ..where(
        op.deleted.equals(false) &
            // `isNull() | equals('')`: `sweptStatusFor` derives for BOTH, and a
            // candidate query that matched only one would leave a blob carrying
            // an empty status unswept for good.
            (op.status.isNull() |
                op.status.equals('') |
                op.status.isIn([OperationStatus.active, OperationStatus.processed]) |
                (op.status.isIn([OperationStatus.fresh, OperationStatus.ready]) & op.qsoCount.isBiggerThanValue(0))),
      );
    return [for (final row in await query.get()) row.read(op.uuid)!];
  }

  /// [saveData] for the Operation Setup sheet being accepted: the save, and
  /// the lifecycle step that acceptance means.
  ///
  /// Setup accepted is what `ready` is — references and callsigns assigned —
  /// and the sheet is the only thing that can say so, which is why the rule
  /// lives here rather than there: the sheet's job is to collect the answers,
  /// not to know what accepting them does to the operation's state.
  ///
  /// Only from `new`. Reopening Setup on a log already being written, or one
  /// that was finished, says nothing about its lifecycle, and [setStatus]
  /// would happily walk it backwards.
  ///
  /// A refusal of the status write is caught on its own: the save above it is
  /// already committed, and this one re-runs [WritePolicy] and can refuse.
  /// Thrown from here it would take the caller's own "and now close the
  /// sheet" with it, stranding a sheet open over a save that succeeded. Any
  /// other failure is the database's, and the save would have met it first.
  Future<void> saveAcceptedSetup(Operation operation, {bool followRefs = true}) async {
    await saveData(operation, followRefs: followRefs);
    try {
      // The STORED status, in one transaction with the write: a contact
      // logged while the sheet sat open, or between the two, has moved the
      // log on, and walking it back to `ready` would offer START over a log
      // with contacts in it.
      await db.transaction(() async {
        if ((await get(operation.uuid))?.status == OperationStatus.fresh) await setStatus(operation.uuid, OperationStatus.ready);
      });
    } on WriteRefused catch (e) {
      DevLog.instance.log('lifecycle', {'ready': 'refused', 'operation': operation.uuid, 'error': e.toString()});
    }
  }

  /// [uuid] sent out of the app: `processed`, restamped on every send — the
  /// panel's "Last export" note reads `processedAtMillis`.
  ///
  /// Only a log that has been started. Exporting an empty or unstarted one is
  /// no "I am done": marked sent, it would lose its START and be archived a
  /// week later with nothing in it. Judged on the STORED status, in one
  /// transaction with the write, because the caller's copy can predate the
  /// first contact.
  ///
  /// Never on a member's device: the promotion is the owner's (§2), and an
  /// export from a manager's goes out without it.
  Future<Operation?> markExported(String uuid) => db.transaction(() async {
    final status = (await get(uuid))?.status;
    if (status != OperationStatus.active && !_closedStatuses.contains(status)) return null;
    if (await _onMemberDevice(uuid)) return null;
    return setStatus(uuid, OperationStatus.processed, evenIfUnchanged: true);
  });

  /// [uuid]'s contacts pushed to the destination whose record key is [key]:
  /// [summary] saved as `operation.data.transfer[key]` (docs/design/transfer.md
  /// §7). Nothing when the operation is gone.
  ///
  /// One transaction: read outside it, an edit landing before the write
  /// would be overwritten by the copy read. Saved as bookkeeping
  /// ([saveData]'s `lifecycleOnly`): no segment reads the summary, and the
  /// segment pass would rewrite and re-sync every event row per push.
  Future<void> recordTransfer(String uuid, String key, Map<String, dynamic> summary) => db.transaction(() async {
    final operation = await get(uuid);
    if (operation == null) return;
    final transfers = {...?asQsonMap(operation.data[qsoTransferKey]), key: summary};
    await saveData(Operation(uuid: uuid, data: {...operation.data, qsoTransferKey: transfers}), followRefs: false, lifecycleOnly: true);
  });

  /// Whether this device is in kiosk mode (docs/design/kiosk.md).
  bool get inKiosk => db.kioskLock?.call() != null;

  /// Throws [WriteRefused] in kiosk mode, ahead of a change the operator asked
  /// to make to an operation's record. Not in [saveData], which the app's own
  /// writes go through as well: following the GPS, a restamped segment and a
  /// sync go on in a kiosk as they do outside one.
  void refuseInKiosk() {
    if (WritePolicy.forKioskOperation(db.kioskLock?.call()) case final refusal?) throw refusal;
  }

  Future<void> softDelete(String uuid) => _writeDeleted(uuid, purged: false);

  /// Restores a soft-deleted operation, re-stamped for the same reason
  /// [_writeDeleted] is: the restore must sync as a revision newer than the
  /// tombstone. Returns whether anything was restored. A purged operation
  /// never is: its QSOs are purged too, and other devices may already have
  /// hard-deleted it.
  Future<bool> undelete(String uuid) async {
    refuseInKiosk();
    // One transaction from the read to the write: the stamp is past the row
    // read, and a write between the two could take that stamp first.
    final restored = await db.transaction(() async {
      final operation = await get(uuid);
      if (operation == null || !operation.deleted || operation.purged) return false;
      final refusal = WritePolicy.forOperation(operation) ?? WritePolicy.forMemberOperation(await memberAccessFor(db, uuid), owner: true);
      if (refusal != null) throw refusal;
      final now = stampPast(operation.updatedAtMillis);
      await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(
        OperationsCompanion(
          deleted: const Value(false),
          synced: const Value(false),
          updatedAtMillis: Value(now),
          data: Value(encodeOperationData(stampedBy(operation.data, now, await makerStampFor(db, uuid), keepCreatedBy: true), 'operations:undelete')),
        ),
      );
      return true;
    });
    if (!restored) return false;
    onChange?.call();
    _deletions.add(uuid);
    return true;
  }

  /// Deletes a Test Operation for real: soft-deletes with `purged: true`
  /// and `purgedLocally: true` (same tombstone `softDelete` writes, so it
  /// disappears from every `deleted.equals(false)` query immediately), which
  /// then pushes through the normal dirty-row sync pipeline. Once that push
  /// is acknowledged, [SyncEngine] hard-deletes the row (and its QSOs, via
  /// `QsosRepository.purgeForOperation`) — see `Operations.purged`/
  /// `purgedLocally`'s docs. Deliberately not offered for a non-test
  /// operation: an unrecoverable delete is the whole point of a Test
  /// Operation existing, not a general replacement for [softDelete].
  ///
  /// The caller (the delete-confirmation dialog, or PURGETESTS) is what
  /// makes this "confirmed" — `purgedLocally: true` records that a human
  /// said yes to it ON THIS DEVICE, which is what lets [hardDeletePurged]
  /// act on it without asking again.
  Future<void> purge(String uuid) => _writeDeleted(uuid, purged: true);

  /// Shared by [softDelete] and [purge]. Re-stamps `data.updatedAtMillis`
  /// too (not just the flags): the delete must sync as a revision newer than
  /// the record it tombstones, or other devices' merge comparison would
  /// discard it as stale.
  Future<void> _writeDeleted(String uuid, {required bool purged}) async {
    refuseInKiosk();
    // One transaction from the read to the write, as in [undelete].
    final operation = await db.transaction(() async {
      final operation = await get(uuid);
      // Deleting a real operation is a write to real data like any other, so it
      // is refused while travelling. The Test Operation purge flow is unaffected
      // — everything it touches is test data by definition. Deleting a shared
      // operation is its owner's alone (shared-operations.md §2).
      final refusal = WritePolicy.forOperation(operation) ?? WritePolicy.forMemberOperation(await memberAccessFor(db, uuid), owner: true);
      if (refusal != null) throw refusal;
      final now = stampPast(operation?.updatedAtMillis);
      var companion = OperationsCompanion(
        deleted: const Value(true),
        purged: Value(purged),
        purgedLocally: Value(purged),
        synced: const Value(false),
        updatedAtMillis: Value(now),
      );
      if (operation != null) {
        final data = stampedBy(operation.data, now, await makerStampFor(db, uuid), keepCreatedBy: true);
        companion = companion.copyWith(data: Value(encodeOperationData(data, 'operations:delete')));
      }
      await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(companion);
      return operation;
    });
    onChange?.call();
    if (operation != null && !operation.deleted) _deletions.add(uuid);
  }

  /// The deferred half of a locally-confirmed [purge]: physically removes
  /// every row that is `purged`, `synced`, AND `purgedLocally` — called by
  /// [SyncEngine] after every successful round, not scoped to whatever that
  /// round just pushed. Scoping it to the round's own batch would leave a
  /// row stranded forever the moment the app dies between `markSynced`
  /// committing `synced: true` and this running: a row that isn't dirty
  /// never appears in a future batch again, so a batch-scoped sweep would
  /// have no path back to it. An unconditional sweep instead catches it on
  /// the very next round that succeeds at all.
  ///
  /// `purgedLocally` is the whole reason this can run with no further
  /// confirmation: it's only ever set by [purge] on THIS device, which
  /// already went through the delete-confirmation dialog or PURGETESTS. A
  /// row this device only received via `mergeFromSync` has `purgedLocally:
  /// false` and is never touched here — see [watchReceivedPurgesPending].
  Future<List<String>> hardDeletePurged() async {
    final rows = await (db.select(db.operations)..where((op) => op.purged.equals(true) & op.synced.equals(true) & op.purgedLocally.equals(true))).get();
    if (rows.isEmpty) return const [];
    final purgedUuids = rows.map((r) => r.uuid).toList();
    await (db.delete(db.operations)..where((op) => op.uuid.isIn(purgedUuids))).go();
    return purgedUuids;
  }

  /// Operations flagged `purged` that arrived via sync rather than being
  /// purged on this device (`purgedLocally: false`) — candidates for the
  /// "these were removed elsewhere" confirmation prompt, never acted on
  /// without the operator saying so here too. Row-shaped like every other
  /// read: `deleted` stays true on these (a purged operation is tombstoned
  /// like any other delete on receipt), so this deliberately does NOT filter
  /// on `deleted` the way [watchAll] does.
  Stream<List<Operation>> watchReceivedPurgesPending() {
    final query = (db.select(db.operations)..where((op) => op.purged.equals(true) & op.synced.equals(true) & op.purgedLocally.equals(false)));
    return query.watch().map((rows) => rows.map(_operationFromRow).toList());
  }

  /// Received purges with nothing left for the operator to decide about:
  /// this device holds no QSO of the operation, and the operation row
  /// itself is a tombstone nothing displays, so confirming the prompt
  /// would delete nothing anyone can see. Removing the row silently is what
  /// keeps a purge for an operation this device never really had from
  /// raising the "removed on another device" notice on every sync round,
  /// forever. [mergeFromSync] and [mergeFromPeer]'s create guards keep new
  /// ones from appearing; this clears whatever a build without them left
  /// behind.
  ///
  /// `deleted` and `isTestOperation` are checked even though [purge] never
  /// writes `purged` without both: on the inbound paths the two flags are
  /// independent fields off the wire, so a record carrying `purged: true`
  /// with no `deleted` — an older build, a peer on another dialect — leaves
  /// a row `watchAll` still SHOWS. This is the one purge path with no human
  /// in front of it, so it refuses anything that is visible or is not test
  /// data rather than hard-deleting on a flag a peer controls.
  ///
  /// Counts EVERY QSO row of the operation, tombstones included: a purge is
  /// what `confirmReceivedTestOperationPurges` would hard-delete, and a
  /// device still holding rows of any kind has something real to be asked
  /// about. Transactional, unlike [hardDeletePurged] — that one is followed
  /// straight away by `hardDeletePurgedForOperation`, so a QSO written into
  /// its window is still reclaimable, while a QSO written into this one is
  /// not `purged` and [QsosRepository.hardDeletePurgedOrphans] can never
  /// reach it again.
  ///
  /// Returns the uuids removed, which the caller logs: this is the only
  /// irreversible delete in a sync round that no operator confirmed.
  Future<List<String>> hardDeleteEmptyReceivedPurges() async {
    return db.transaction(() async {
      final rows = await (db.select(
        db.operations,
      )..where((op) => op.purged.equals(true) & op.synced.equals(true) & op.purgedLocally.equals(false) & op.deleted.equals(true))).get();
      if (rows.isEmpty) return const <String>[];
      final uuids = [
        for (final r in rows)
          if (_operationFromRow(r).isTestOperation) r.uuid,
      ];
      if (uuids.isEmpty) return const <String>[];
      final held =
          await (db.selectOnly(db.qsos)
                ..addColumns([db.qsos.operation])
                ..where(db.qsos.operation.isIn(uuids))
                ..groupBy([db.qsos.operation]))
              .get();
      final withQsos = {for (final r in held) r.read(db.qsos.operation)};
      final empty = [
        for (final uuid in uuids)
          if (!withQsos.contains(uuid)) uuid,
      ];
      if (empty.isEmpty) return const <String>[];
      await (db.delete(db.operations)..where((op) => op.uuid.isIn(empty))).go();
      return empty;
    });
  }

  /// The operator confirmed removing [uuids] after seeing them in the
  /// "removed elsewhere" prompt — which of them are still real candidates.
  /// Re-checks `purged`/`synced`/`purgedLocally` against the database rather
  /// than trusting the caller's list: a row [saveData] un-marked in the
  /// meantime (the callsign-edit escape hatch) must not be deleted just
  /// because it was still on screen when the operator tapped confirm.
  ///
  /// Read-only, deliberately: it does NOT delete anything itself. The
  /// caller (`HaLoServices.confirmReceivedTestOperationPurges`) deletes each
  /// operation's QSOs first, then its row, one uuid at a time — if this
  /// method deleted every row up front instead, a QSO-deletion failure for
  /// ANY uuid would stand its operation row already gone while its QSOs
  /// stayed behind, with no operation left for `watchReceivedPurgesPending`
  /// to ever surface again. [hardDeleteOperation] is the second half.
  Future<List<String>> eligibleReceivedPurges(Iterable<String> uuids) async {
    final list = uuids.toList();
    if (list.isEmpty) return const [];
    final rows = await (db.select(
      db.operations,
    )..where((op) => op.uuid.isIn(list) & op.purged.equals(true) & op.synced.equals(true) & op.purgedLocally.equals(false))).get();
    return rows.map((r) => r.uuid).toList();
  }

  /// Physically removes operation [uuid] — see [eligibleReceivedPurges]'s
  /// doc for why the caller must delete this operation's QSOs BEFORE
  /// calling this, never after.
  Future<void> hardDeleteOperation(String uuid) async {
    await (db.delete(db.operations)..where((op) => op.uuid.equals(uuid))).go();
  }

  /// Up to `limit` dirty operations, most-recently-active first — the same
  /// selection app-polo's sync loop uses for its "large batch" round
  /// (`sync.js`'s `queryOperations('WHERE synced IS false ...')`). Never one
  /// another account shares with this device ([operationInAccountSync]).
  Future<List<Operation>> unsyncedBatch(int limit, {Set<String> excluding = const {}}) async {
    final query = (db.select(db.operations)
      ..where((op) => op.synced.equals(false) & operationInAccountSync(db.recordMaker?.call()?.accountTag))
      ..where((op) => excluding.isEmpty ? const Constant(true) : op.uuid.isNotIn(excluding.toList()))
      ..orderBy([(op) => OrderingTerm(expression: op.startAtMillisMax, mode: OrderingMode.desc, nulls: NullsOrder.first)])
      ..limit(limit));
    return (await query.get()).map(_operationFromRow).toList();
  }

  /// Fetches specific operations by uuid (e.g. the parents of a QSO batch),
  /// optionally narrowed to ones still unsynced. In chunks of
  /// [inClauseChunkSize]: the Logs view asks for every operation its table
  /// spans, which can pass SQLite's bound-variable limit.
  Future<List<Operation>> byUuids(List<String> uuids, {bool onlyUnsynced = false}) async {
    final found = <Operation>[];
    for (var start = 0; start < uuids.length; start += inClauseChunkSize) {
      final chunk = uuids.skip(start).take(inClauseChunkSize).toList();
      final query = db.select(db.operations)..where((op) => op.uuid.isIn(chunk));
      if (onlyUnsynced) query.where((op) => op.synced.equals(false));
      found.addAll((await query.get()).map(_operationFromRow));
    }
    return found;
  }

  /// Of [uuids], the operations account sync never carries
  /// ([operationInAccountSync]): another account's, shared with this device.
  /// What this account keeps of its own, an import's file among it, never
  /// names one of them.
  Future<Set<String>> outsideAccountSync(Iterable<String> uuids) async {
    final all = uuids.toSet().toList();
    final outside = <String>{};
    for (var start = 0; start < all.length; start += inClauseChunkSize) {
      final chunk = all.skip(start).take(inClauseChunkSize).toList();
      final query = db.selectOnly(db.operations)
        ..addColumns([db.operations.uuid])
        ..where(db.operations.uuid.isIn(chunk) & operationInAccountSync(db.recordMaker?.call()?.accountTag).not());
      outside.addAll([for (final row in await query.get()) row.read(db.operations.uuid)!]);
    }
    return outside;
  }

  /// Whether [unsyncedBatch] has anything to offer.
  Future<bool> hasUnsynced() async {
    final row =
        await (db.select(db.operations)
              ..where((op) => op.synced.equals(false) & operationInAccountSync(db.recordMaker?.call()?.accountTag))
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  }

  /// Flips the sent rows to `synced = true` — but only those whose revision
  /// stamp still matches what was actually sent. A row edited while the
  /// sync round's network call was in flight has a newer stamp (and
  /// `synced = false` again); marking it unconditionally would silently
  /// swallow that edit forever.
  ///
  /// [stillCurrent], asked inside the write's own transaction, refuses the
  /// whole write once it answers false: a sync round overtaken by an account
  /// change must not mark synced what that change has just marked to send
  /// again. Asked there and not before, because a reset waits on this
  /// transaction — either it has bumped the round's generation already and
  /// the check refuses, or it runs after and re-dirties these rows.
  Future<void> markSynced(Iterable<Operation> sent, {bool Function()? stillCurrent}) async {
    final list = sent.toList();
    if (list.isEmpty) return;
    await db.transaction(() async {
      if (stillCurrent?.call() == false) return;
      for (final o in list) {
        final stamp = o.updatedAtMillis;
        await (db.update(db.operations)
              ..where((op) => op.uuid.equals(o.uuid) & (stamp == null ? op.updatedAtMillis.isNull() : op.updatedAtMillis.equals(stamp))))
            .write(const OperationsCompanion(synced: Value(true)));
      }
    });
  }

  /// Sends operation [uuid] up again unchanged, as account sync's next
  /// round, which is how one of the owner's devices confirms what members
  /// carried up for it (shared-operations.md §4.4). Not a deleted one: LoFi
  /// confirms nothing into a deleted log. Whether there was one to send.
  Future<bool> markForUpload(String uuid) async {
    final changed = await (db.update(
      db.operations,
    )..where((op) => op.uuid.equals(uuid) & op.deleted.equals(false))).write(const OperationsCompanion(synced: Value(false)));
    if (changed > 0) onChange?.call();
    return changed > 0;
  }

  /// Total and pending-sync counts, reported in the sync payload's `meta`
  /// (mirrors `getSyncCounts()` in app-polo's `sync.js`).
  ///
  /// `total` is what this device HOLDS, so tombstones don't count — they're
  /// records that no longer exist as far as the user is concerned. `pending`
  /// is what it still owes the server, so tombstones DO count: a delete only
  /// reaches other devices by being pushed. Only what account sync carries
  /// ([operationInAccountSync]): the account is told it.
  Future<({int total, int pending})> syncCounts() async {
    final count = db.operations.uuid.count();
    Future<int> countWhere(Expression<bool> predicate) async {
      final query = db.selectOnly(db.operations)
        ..addColumns([count])
        ..where(predicate);
      return (await query.getSingle()).read(count) ?? 0;
    }

    return (
      total: await countWhere(db.operations.deleted.equals(false)),
      pending: await countWhere(db.operations.synced.equals(false) & operationInAccountSync(db.recordMaker?.call()?.accountTag)),
    );
  }

  /// The operations side of `QsosRepository.unsyncedContactCount` — what this
  /// device still owes the server, counting only operations it still HOLDS.
  ///
  /// Distinct from [syncCounts]'s `pending`, which counts every dirty row
  /// including tombstones because it answers the sync loop's "anything to
  /// push?". An operator reading "N operations waiting to upload" beside a
  /// total that excludes deleted ones would see the pending figure overtake
  /// the total after a few offline deletions, which is not a thing that can
  /// be true.
  Future<int> unsyncedOperationCount() async {
    final count = db.operations.uuid.count();
    final query = db.selectOnly(db.operations)
      ..addColumns([count])
      ..where(db.operations.synced.equals(false) & db.operations.deleted.equals(false));
    return (await query.getSingle()).read(count) ?? 0;
  }

  /// The revision stamp a repaired record goes back out under: this device's
  /// real clock, but never below the stamp it is rejecting. A sender whose
  /// clock runs ahead would otherwise get a repair that compares OLDER than
  /// what it sent, and `inboundIsStale` drops it on arrival — the seat's own
  /// operator would be corrected here and nowhere else. Real clock, not the
  /// app's: a revision stamp persists, so it must not travel (time.md §1).
  int _repairedStamp(int? incomingUpdatedAtMillis) {
    final now = realNowMillis();
    if (incomingUpdatedAtMillis == null || incomingUpdatedAtMillis < now) return now;
    return incomingUpdatedAtMillis + 1;
  }

  /// [data] with this device's own operator restored, when the device sits in
  /// an operating position and [existing] already names somebody in it.
  ///
  /// An operation's `data` merges whole-blob, last writer wins: two seats that
  /// name their operators inside one sync window each push a full copy built
  /// from their own snapshot, and the later push carries the other seat's slot
  /// as it was BEFORE that seat was filled. Whoever loses that race would find
  /// their own seat empty again, and every contact logged afterwards stamped
  /// with nobody. Who is at THIS key is the one thing this device knows better
  /// than any record arriving from elsewhere, so it survives the merge.
  ///
  /// Only the seat this device occupies, and only where the stored row HAS
  /// that slot — presence, not a non-empty value, exactly as `operatorCallFor`
  /// reads it. Every other seat is somebody else's to state, a device that has
  /// never named its own has nothing to defend and takes what the record
  /// brings, and a seat deliberately emptied here stays empty rather than
  /// having the name it just removed pushed back onto it.
  ///
  /// Returns the same map, unchanged and identical, when nothing was defended
  /// — the callers compare by identity to decide whether the row now differs
  /// from what the sender has.
  Map<String, dynamic> _keepingOwnSeatOperator(Map<String, dynamic> data, OperationRow? existing) {
    if (existing == null || existing.localData == null) return data;
    final Object? localData;
    try {
      localData = jsonDecode(existing.localData!);
    } catch (_) {
      return data;
    }
    if (localData is! Map) return data;
    final position = normalizedMultiIdentifier(asQsonString(localData['multiIdentifier']) ?? '');
    if (position.isEmpty) return data;
    final key = operatorCallKeyFor(position);
    final existingData = jsonDecode(existing.data);
    if (existingData is! Map || !existingData.containsKey(key)) return data;
    final ours = existingData[key];
    if (data.containsKey(key) && data[key] == ours) return data;
    return {...data, key: ours};
  }

  /// Upserts operations received from the sync server. Leaves the locally
  /// derived counters (`qsoCount`, `startAtMillisMin/Max`) alone — they get
  /// recomputed from this device's own QSOs once any of this operation's
  /// QSOs are merged in too, and shouldn't be clobbered by the server's view
  /// of them in the meantime.
  ///
  /// Returns the min/max `syncedAtMillis` seen in this batch — a server-side
  /// watermark distinct from `startAtMillis`, carried on every inbound
  /// record — so `SyncEngine` can track "synced since" for the next pull,
  /// mirroring app-polo's `mergeSyncOperations`.
  ///
  /// [replacing] as for `QsosRepository.mergeFromSync`: an operation record
  /// whose change LoFi refused takes LoFi's copy.
  Future<SyncWatermark> mergeFromSync(List<Map<String, dynamic>> operations, {Map<String, int?> replacing = const {}}) async {
    final watermark = SyncWatermark();
    // Whether anything in this batch came out of the merge differing from
    // what the sender sent — see the seat-operator splice below.
    var repaired = false;
    final deletionsChanged = <String>{};
    final received = <Operation>[];
    final incomingUuids = [for (final m in operations) m['uuid']].whereType<String>().toList();
    await db.transaction(() async {
      final existingRows = incomingUuids.isEmpty ? const <OperationRow>[] : await (db.select(db.operations)..where((op) => op.uuid.isIn(incomingUuids))).get();
      final existingByUuid = {for (final r in existingRows) r.uuid: r};

      for (final incoming in operations) {
        final uuid = asQsonString(incoming['uuid']);
        if (uuid == null) continue;
        final data = Map<String, dynamic>.from(incoming)..remove('uuid');
        final deleted = asQsonBool(data.remove('deleted'));
        // Carried through for informational parity with the sending
        // device's row, but never acted on here: this device never
        // hard-deletes on receipt of a sync record, purged or not — only
        // the device that itself purged the operation ever removes the row
        // (`SyncEngine`, after its own push is acknowledged).
        //
        // Read strictly, unlike `deleted` beside it, and that difference is
        // deliberate: `purged` is this app's own key, written by nothing else
        // and stored by LoFi as the JSON boolean it was pushed as. There is
        // no second dialect for it to arrive in.
        final purged = data.remove('purged') == true;
        normalizeLegacyStamps(data);
        // A peer that stores a locator and no coordinate edits only half of
        // a location, and the half it leaves outranks the half it wrote (see
        // [repairStatedLocation]). Reconciled here, where an incoming record
        // is brought into this app's shape, rather than at each of the
        // readers that would otherwise have to distrust what they read.
        //
        // This path only, not [mergeFromPeer]: a row that arrives over the
        // peer channel is stored dirty and pushed on, so repairing one there
        // would send this device's deletion out under the SENDER's revision
        // stamp — which `inboundIsStale` drops at every other device, leaving
        // the server stripped and the fleet disagreeing. A record that came
        // by peer reaches the server on its own and comes back through here.
        repairStatedLocation(data);
        watermark.include(asQsonNum(data['syncedAtMillis'])?.toInt());

        final existing = existingByUuid[uuid];
        // A purge tombstone for an operation this device doesn't have
        // describes nothing to remove, so it must never CREATE a row. The
        // server keeps a purged record for good and re-delivers it (its
        // `syncedAtMillis` lands within a millisecond of the watermark
        // tracked for the next pull), so inserting one resurrects the very
        // operation whose removal the operator just confirmed here — a
        // notice that comes back every sync round, forever. It would also
        // ask a device that never had the operation to confirm removing
        // it. Updating an EXISTING row is still right: that is what raises
        // the prompt in the first place.
        if (existing == null && purged) continue;
        final incomingUpdatedAtMillis = asQsonNum(data['updatedAtMillis'])?.toInt();
        final replaced = existing != null && replacing.containsKey(uuid) && existing.updatedAtMillis == replacing[uuid];
        if (existing != null &&
            !replaced &&
            inboundIsStale(
              existingUpdatedAtMillis: existing.updatedAtMillis,
              existingSynced: existing.synced,
              incomingUpdatedAtMillis: incomingUpdatedAtMillis,
              tied: (incoming: syncedRecord(uuid, data, deleted: deleted), stored: () => storedRecord(uuid, existing.data, deleted: existing.deleted)),
            )) {
          // The one thing a stale record still settles: a tombstone this
          // device resurrected. The flag alone — the rest of the record is
          // older than what this row holds, which is why it was rejected.
          if (inboundRepairsTombstone(
            existingDeleted: existing.deleted,
            existingSynced: existing.synced,
            existingUpdatedAtMillis: existing.updatedAtMillis,
            incomingDeleted: deleted,
            incomingUpdatedAtMillis: incomingUpdatedAtMillis,
          )) {
            await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(const OperationsCompanion(deleted: Value(true)));
            deletionsChanged.add(uuid);
          }
          continue;
        }

        // A defended seat operator is a CHANGE this device is making to the
        // record the sender holds, not a copy of it: written `synced: true`
        // it would never reach `pendingOperations`, so the server and every
        // other device would keep naming the operator this device just
        // rejected — for good, and into their exports. It goes out as this
        // device's own newer revision instead, which is what the stamp bump
        // says (a revision stamp reads the real clock — time.md §1).
        if ((existing?.deleted ?? false) != deleted) deletionsChanged.add(uuid);
        noteStaleChangedBy(data, record: 'operation', uuid: uuid, from: 'sync');
        final kept = _keepingLifecycleKeys(data, existing);
        var merged = _keepingOwnSeatOperator(kept, existing);
        // Against `kept`, not `data`: a lifecycle key restored above is not a
        // change this device is asserting, and must not turn an ordinary
        // inbound record into an outbound push.
        final defended = !identical(merged, kept);
        if (defended) {
          merged = stampedBy(merged, _repairedStamp(asQsonNum(data['updatedAtMillis'])?.toInt()), await makerStampFor(db, uuid), keepCreatedBy: true);
        }
        repaired = repaired || defended;
        await db
            .into(db.operations)
            .insertOnConflictUpdate(
              OperationsCompanion(
                uuid: Value(uuid),
                data: Value(encodeOperationData(merged, 'operations:mergeFromSync')),
                deleted: Value(deleted),
                purged: Value(purged),
                status: _mirroredStatus(merged),
                synced: Value(!defended),
                updatedAtMillis: Value(asQsonNum(merged['updatedAtMillis'])?.toInt()),
              ),
            );
        if (!deleted) await _sealMergedSegmentRows(uuid, existing, merged);
        if (!deleted) received.add(Operation(uuid: uuid, data: merged));
      }
    });
    deletionsChanged.forEach(_deletions.add);
    await _announceReceived(received);
    // Only when a row came out dirty: everything merged untouched is already
    // marked synced, and there is nothing new for the outbound side to react
    // to (which is why this path stays silent in the ordinary case).
    if (repaired) onChange?.call();
    return watermark;
  }

  /// Applies operation records received from a peer device over the direct
  /// LAN/BLE/relay channel (HALO-310) — sibling to [mergeFromSync], NOT a
  /// caller of it: same uuid-keyed upsert and [inboundIsStale] staleness
  /// gate, but stored to be carried up, unless [intake] says otherwise, and
  /// DOES fire [onChange]. A record a
  /// peer originated has not reached the LoFi server from ANY device yet —
  /// the device that logged it may never regain internet access itself, so
  /// this device must still offer to push it once its own turn to sync
  /// comes, which is exactly what LoFi cloud sync's dirty-flag machinery
  /// already does for free once `synced` is false here too.
  ///
  /// [intake] says what this device takes from the peer for the operation
  /// (`PeerIntake`): only records it has never held, or changes too, each
  /// held to its maker's level when the operation is shared; and, on a
  /// member's device, a record LoFi holds stored clean.
  Future<void> mergeFromPeer(List<Map<String, dynamic>> operations, {PeerIntake intake = PeerIntake.unshared}) async {
    final deletionsChanged = <String>{};
    final received = <Operation>[];
    final incomingUuids = [for (final m in operations) m['uuid']].whereType<String>().toList();
    await db.transaction(() async {
      final existingRows = incomingUuids.isEmpty ? const <OperationRow>[] : await (db.select(db.operations)..where((op) => op.uuid.isIn(incomingUuids))).get();
      final existingByUuid = {for (final r in existingRows) r.uuid: r};

      for (final incoming in operations) {
        final uuid = asQsonString(incoming['uuid']);
        if (uuid == null) continue;
        final data = Map<String, dynamic>.from(incoming)..remove('uuid');
        final deleted = asQsonBool(data.remove('deleted'));
        // Same as mergeFromSync: informational only, never acted on by a
        // receiving device — only the device that itself purged the
        // operation ever removes the row.
        final purged = data.remove('purged') == true;
        normalizeLegacyStamps(data);

        final existing = existingByUuid[uuid];
        // Never create a row from a purge tombstone, same as [mergeFromSync]
        // — and load-bearing here for a reason of its own: a row this path
        // creates starts `synced: false`, so it is invisible to
        // [watchReceivedPurgesPending] until this device's own next push
        // flips it true, and only THEN does an operation this device never
        // had start asking the operator to confirm removing it, every round,
        // forever.
        if (existing == null && purged) continue;
        if (existing != null &&
            inboundIsStale(
              existingUpdatedAtMillis: existing.updatedAtMillis,
              existingSynced: existing.synced,
              incomingUpdatedAtMillis: asQsonNum(data['updatedAtMillis'])?.toInt(),
              tied: (incoming: syncedRecord(uuid, data, deleted: deleted), stored: () => storedRecord(uuid, existing.data, deleted: existing.deleted)),
            )) {
          continue;
        }
        if (existing != null && !peerMayChangeOperation(intake, existing, data, deleted: deleted)) continue;

        // The row already goes out dirty on this path, but a DEFENDED seat
        // still needs its own revision stamp: left at the sender's, this
        // device's version compares equal everywhere it lands, and
        // `inboundIsStale` (>=) drops it — the repair would never leave here.
        if ((existing?.deleted ?? false) != deleted) deletionsChanged.add(uuid);
        noteStaleChangedBy(data, record: 'operation', uuid: uuid, from: 'peer');
        final kept = _keepingLifecycleKeys(data, existing);
        var merged = _keepingOwnSeatOperator(kept, existing);
        // See `mergeFromSync`: only a DEFENDED seat earns a new stamp, and a
        // restored lifecycle key is not one — so this compares against the
        // restore's own output rather than the record as it arrived.
        if (!identical(merged, kept)) {
          merged = stampedBy(merged, _repairedStamp(asQsonNum(data['updatedAtMillis'])?.toInt()), await makerStampFor(db, uuid), keepCreatedBy: true);
        }
        await db
            .into(db.operations)
            .insertOnConflictUpdate(
              OperationsCompanion(
                uuid: Value(uuid),
                data: Value(encodeOperationData(merged, 'operations:mergeFromPeer')),
                deleted: Value(deleted),
                purged: Value(purged),
                status: _mirroredStatus(merged),
                // A defended seat is this device's own change, to carry up.
                synced: Value(identical(merged, kept) && intake.mergesClean(uuid)),
                updatedAtMillis: Value(asQsonNum(merged['updatedAtMillis'])?.toInt()),
              ),
            );
        if (!deleted) await _sealMergedSegmentRows(uuid, existing, merged);
        if (!deleted) received.add(Operation(uuid: uuid, data: merged));
      }
    });
    onChange?.call();
    deletionsChanged.forEach(_deletions.add);
    await _announceReceived(received);
  }

  /// Which of [uuids] LoFi is known to hold: a row it took from this device
  /// or served to it (`syncedAtMillis`, which only LoFi writes, survives
  /// later local edits). What a peer is told as `held` (shared-operations.md
  /// §6.4); a record missed here only goes up once more, as a no-op.
  Future<Set<String>> heldByLofi(Iterable<String> uuids) async {
    final wanted = uuids.toSet().toList();
    if (wanted.isEmpty) return {};
    final served = CustomExpression<bool>("(CASE WHEN json_valid(operations.data) THEN json_extract(operations.data, '\$.syncedAtMillis') END) IS NOT NULL");
    final rows = await (db.select(db.operations)..where((r) => r.uuid.isIn(wanted) & (r.synced.equals(true) | served))).get();
    return {for (final row in rows) row.uuid};
  }

  Future<void> _announceReceived(List<Operation> received) async {
    if (onReceived case final onReceived?) {
      for (final operation in received) {
        await onReceived(operation);
      }
    }
  }

  /// Marks every operation dirty, deleted ones included — used when
  /// "combining" local data into a newly linked account (DESIGN.md's sync
  /// reconciliation flow): the account has no idea this device's data
  /// exists yet, so all of it needs to go out, not just whatever changed
  /// since the last (different-account) sync. Mirrors app-polo's
  /// `resetSyncedStatus`.
  Future<void> resetSyncedStatus() async {
    await db.update(db.operations).write(const OperationsCompanion(synced: Value(false)));
  }

  /// Copies every operation (deleted ones included) into `OperationsBackup`
  /// under `backupId`, then deletes all of them from the live table — used
  /// when "replacing" local data with a different account's, or by the
  /// `SYNCALL` command. Mirrors app-polo's `clearAllOperationData`, but as a
  /// portable copy-then-delete instead of its SQLite-specific `ALTER TABLE
  /// RENAME` trick.
  Future<void> backupAndClearAll(String backupId) async {
    final now = nowMillis();
    await db.transaction(() async {
      final rows = await db.select(db.operations).get();
      for (final row in rows) {
        await db
            .into(db.operationsBackup)
            .insert(
              OperationsBackupCompanion.insert(
                backupId: backupId,
                backupAtMillis: now,
                uuid: row.uuid,
                data: row.data,
                startAtMillisMin: Value(row.startAtMillisMin),
                startAtMillisMax: Value(row.startAtMillisMax),
                qsoCount: Value(row.qsoCount),
                deleted: Value(row.deleted),
              ),
            );
      }
      await db.delete(db.operations).go();
    });
  }

  /// Normalizes on the way out as well as on the way in ([encodeOperationData]):
  /// a row stored before the writers coerced anything still holds whatever
  /// type it was given, and the writers cannot reach a row nothing writes to.
  ///
  /// NOT every reader comes through here — `_operationFor`, `sequences.dart`
  /// and `peer_outbox.dart` each decode the same blob raw, so a record can
  /// still be seen un-normalized by those. They survive on the model's
  /// probing getters rather than on this.
  ///
  /// `localData` is device-local rather than QSON, so it is decoded as-is.
  Operation _operationFromRow(OperationRow row) {
    // Never off-isolate, unlike the QSO decoder, so it reports in place.
    final violations = <QsonTypeViolation>[];
    final operation = _operationRowToModel(row, violations);
    for (final violation in violations) {
      onQsonTypeViolation?.call('operations:read', violation);
    }
    return operation;
  }

  Operation _operationRowToModel(OperationRow row, List<QsonTypeViolation> violations) => Operation(
    uuid: row.uuid,
    data: normalizeOperationQson(jsonDecode(row.data) as Map<String, dynamic>, violations: violations),
    qsoCount: row.qsoCount,
    startAtMillisMin: asQsonMillis(row.startAtMillisMin),
    startAtMillisMax: asQsonMillis(row.startAtMillisMax),
    deleted: row.deleted,
    synced: row.synced,
    purged: row.purged,
    localData: row.localData == null ? const {} : jsonDecode(row.localData!) as Map<String, dynamic>,
  );

  /// Names [operatorCall] as who is at this device's key in [uuid] — at
  /// [position], this device's own when null — and returns whether the
  /// operation's record was written.
  ///
  /// The record's seat slot holds it wherever this device may write the
  /// record. A shared operation's member below `manage` may not, and LoFi
  /// would refuse the change at the next sync, so there it stays on this
  /// device ([ownOperatorCallKey]) (shared-operations.md §6.2). So does a
  /// kiosk's, whoever's operation it is: a visitor's call is not the
  /// operation's, and leaving kiosk mode puts back the one it covered.
  Future<bool> setOperatorCall(String uuid, String operatorCall, {String? position}) async {
    final operation = await get(uuid);
    if (operation == null) return false;
    if (inKiosk || WritePolicy.forMemberOperation(await memberAccessFor(db, uuid)) != null) {
      if (asQsonString(operation.localData[ownOperatorCallKey]) != operatorCall) await updateLocalData(uuid, {ownOperatorCallKey: operatorCall});
      return false;
    }
    if (operation.localData[ownOperatorCallKey] != null) await updateLocalData(uuid, {ownOperatorCallKey: null});
    final key = operatorCallKeyFor(position ?? multiIdentifierFor(operation));
    // An absent seat is not an empty one: blanked, it must still be written,
    // or `operatorCallFor` reads the legacy local operator back.
    if (operation.data.containsKey(key) && (asQsonString(operation.data[key]) ?? '').trim() == operatorCall) return false;
    await saveData(Operation(uuid: uuid, data: {...operation.data, key: operatorCall}));
    return true;
  }

  /// Merges [patch] into this operation's device-local, never-synced state
  /// (e.g. `ScoringService` writing its `scoring` summary blob under that
  /// key). Never touches `synced` — `localData` isn't part of what syncs.
  Future<void> updateLocalData(String uuid, Map<String, dynamic> patch) => updateLocalDataWith(uuid, (_) => patch);

  /// [updateLocalData] with a patch made from the local data as it stands
  /// inside the write's own transaction, for a value built on what is
  /// already there: built from a copy read earlier, two writes in quick
  /// succession each start from the same copy, and the second undoes the
  /// first. A null patch writes nothing.
  Future<void> updateLocalDataWith(String uuid, Map<String, dynamic>? Function(Map<String, dynamic> localData) patchFor) async {
    await db.transaction(() async {
      final operation = await get(uuid);
      if (operation == null) return;
      final patch = patchFor(operation.localData);
      if (patch == null) return;
      final merged = {...operation.localData, ...patch};
      await (db.update(db.operations)..where((op) => op.uuid.equals(uuid))).write(OperationsCompanion(localData: Value(jsonEncode(merged))));
    });
  }
}

/// The statuses a [OperationsRepository.followContact] bulk insert does not reopen.
const _closedStatuses = {OperationStatus.paused, OperationStatus.completed, OperationStatus.processed, OperationStatus.archived};

/// The keys only [OperationsRepository.setStatus] writes.
const _lifecycleKeys = ['status', 'statusAtMillis', 'processedAtMillis'];
