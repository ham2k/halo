// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Storage schema, carried over from app-polo's proven shape (DESIGN.md §6):
// a JSON `data` blob as the source of truth plus a few indexed columns for
// querying, with `deleted`/`synced` flags driving soft deletes and dirty-flag
// sync. The `data` column always holds the full QSON record; indexed columns
// are derived from it on every write.

import 'dart:convert';

import 'package:drift/drift.dart';
// The wrapper drift reports a background-isolate failure through; see
// LogFromNewerBuild.within, which exists entirely because of it.
import 'package:drift/isolate.dart' show DriftRemoteException;

import '../dev_log.dart';
import '../models/location_repair.dart';
import '../repo/record_makers.dart' show RecordMaker;
import '../repo/write_policy.dart' show KioskLock;

part 'database.g.dart';

@DataClassName('OperationRow')
class Operations extends Table {
  TextColumn get uuid => text()();
  TextColumn get data => text().withDefault(const Constant('{}'))();

  /// Device-local state that never syncs (e.g. UI preferences per operation).
  TextColumn get localData => text().nullable()();
  IntColumn get startAtMillisMin => integer().nullable()();
  IntColumn get startAtMillisMax => integer().nullable()();
  IntColumn get qsoCount => integer().withDefault(const Constant(0))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  /// Set alongside `deleted` when a Test Operation is deleted
  /// (`OperationsRepository.purge`, docs: Test Operations): the tombstone
  /// still pushes through the normal dirty-row sync, and once that push is
  /// acknowledged the row is physically removed. LoFi removes a purged
  /// record outright rather than keeping the tombstone, so no other device
  /// hears of it from there; peer sync still carries the flag. `purged`
  /// alone doesn't say WHO gets to act on it without asking — see
  /// [purgedLocally].
  BoolColumn get purged => boolean().withDefault(const Constant(false))();

  /// True only when THIS device is the one that called
  /// `OperationsRepository.purge` — never set by `mergeFromSync`, which
  /// leaves it at its default `false` no matter what the incoming record's
  /// `purged` says. `hardDeletePurged`'s auto-sweep requires this: a
  /// locally-initiated purge already went through a confirmation dialog on
  /// this device, so it's safe to remove once synced, but a `purged` flag
  /// that only ever arrived via sync has not been confirmed HERE and must
  /// wait for the operator to say so (`OperationsRepository.
  /// confirmReceivedPurges`) — the whole point of `purged` travelling to
  /// another device at all (in practice from a peer; LoFi relays none) is
  /// so every device that receives it asks, not so it silently agrees.
  BoolColumn get purgedLocally => boolean().withDefault(const Constant(false))();

  /// Mirrors `data.updatedAtMillis` (stamped on every local write, app-polo
  /// convention) so sync can compare revisions without decoding the blob:
  /// `markSynced` only flips rows whose stamp still matches what was sent,
  /// and `mergeFromSync` skips inbound records older than the local row.
  IntColumn get updatedAtMillis => integer().nullable()();

  /// Mirrors `data.status` — the lifecycle state
  /// (`operation_lifecycle.dart`). A column so the sweep can select its
  /// candidates, and the operation list can filter, without decoding every
  /// blob. Null for every operation written before the lifecycle existed and
  /// for everything app-polo writes; the sweep derives one on its first pass.
  TextColumn get status => text().nullable()();

  /// This device's own order of writes ([kLocalSeqTriggers]): set from
  /// [LocalStamps] each time the row is stored here, from any source. Never
  /// travels. The peer outbox finds what changed by it rather than by
  /// [updatedAtMillis], which a record merged from elsewhere carries from the
  /// device that wrote it, at or below what the outbox last scanned
  /// (peer-network.md §2). Null for a row stored before v32 and not since.
  IntColumn get localSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// The characters Dart's `String.trim` strips, as SQLite `char()` arguments:
/// SQLite's own `trim` strips only spaces, and a call it leaves padded with a
/// tab or a `\r` never equals the one the matcher compares.
const _dartWhitespaceSql =
    'char(9, 10, 11, 12, 13, 32, 133, 160, 5760, 8192, 8193, 8194, 8195, 8196, 8197, 8198, 8199, 8200, 8201, 8202, 8232, 8233, 8239, 8287, 12288, 65279)';

/// `their_call` normalized as `qsosAreSameContact` normalizes a call (for
/// ASCII calls), as `qsos_their_call_matched_start` indexes it. A query
/// using that index states it in exactly these words, or SQLite does not
/// match the two.
const kTheirCallMatchedSql = 'upper(trim(their_call, $_dartWhitespaceSql))';

@DataClassName('QsoRow')
@TableIndex(name: 'qsos_operation_start', columns: {#operation, #startAtMillis})
@TableIndex(name: 'qsos_their_call_start', columns: {#theirCall, #startAtMillis})
// Covers the live counters (`refreshOperationCounters`, `_liveCount`): the
// WHERE's columns and the aggregated one, so neither query reads a row.
@TableIndex(name: 'qsos_operation_counters', columns: {#operation, #deleted, #band, #startAtMillis})
// The rows sync still owes, in the order it sends them: without this the
// unsynced batch is a scan of the whole log and a sort, three times a round.
// Not a partial index: drift binds `synced = ?` as a variable, which SQLite
// cannot match to an index's own WHERE at plan time.
@TableIndex(name: 'qsos_synced_start', columns: {#synced, #startAtMillis})
// An import's candidates (`contactsNear`), by the other station's call as the
// matcher reads it: `their_call` is stored as the contact carried it, so
// `qsos_their_call_start` misses a contact logged as `k1abc` or `K1ABC `.
@TableIndex.sql('CREATE INDEX qsos_their_call_matched_start ON qsos ($kTheirCallMatchedSql, start_at_millis)')
// The Logs view's log for one station callsign (`watchForOurCalls`), and a
// push of it (`forOurCall`), read in time order off the index. Without it
// the query scans the whole table and sorts the matches in memory
// (`SQLITE_TEMP_STORE=2`). The All filter, every callsign at once, is not
// served by it and still sorts: as many rows as the list the view decodes.
// The callsign picker (`watchDistinctOurCalls`) is kept off it, as a range
// over nearly every row with a lookup each is slower than its scan.
@TableIndex(name: 'qsos_our_call_start', columns: {#ourCall, #startAtMillis})
// The peer outbox's scan: one operation's contacts stored here since its
// watermark (`PeerOutbox.scanNow`).
@TableIndex(name: 'qsos_operation_local_seq', columns: {#operation, #localSeq})
class Qsos extends Table {
  TextColumn get uuid => text()();
  TextColumn get operation => text()();
  TextColumn get ourCall => text().nullable()();
  TextColumn get theirCall => text().nullable()();
  TextColumn get band => text().nullable()();
  TextColumn get mode => text().nullable()();
  IntColumn get startAtMillis => integer().nullable()();
  TextColumn get data => text().withDefault(const Constant('{}'))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  /// See `Operations.purged` — set on every QSO of a Test Operation when the
  /// operation is purged.
  BoolColumn get purged => boolean().withDefault(const Constant(false))();

  /// Cached plugin scoring results so list rendering never waits on the
  /// plugin runtime (DESIGN.md §4). Unused until the scoring hooks land.
  TextColumn get scoreCache => text().nullable()();

  /// See `Operations.updatedAtMillis`.
  IntColumn get updatedAtMillis => integer().nullable()();

  /// See `Operations.localSeq`.
  IntColumn get localSeq => integer().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// A snapshot of every row from `Operations`/`Qsos` taken right before a
/// "replace" sync reconciliation (or a `SYNCALL` command) wipes the live
/// tables — see `OperationsRepository.backupAndClearAll`. Not a full schema
/// mirror: only what's needed to inspect or manually recover a backup,
/// tagged with the `backupId` (a UTC timestamp) that groups one event's
/// rows together.
@DataClassName('OperationBackupRow')
class OperationsBackup extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get backupId => text()();
  IntColumn get backupAtMillis => integer()();
  TextColumn get uuid => text()();
  TextColumn get data => text()();
  IntColumn get startAtMillisMin => integer().nullable()();
  IntColumn get startAtMillisMax => integer().nullable()();
  IntColumn get qsoCount => integer().withDefault(const Constant(0))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
}

/// See `OperationsBackup`.
@DataClassName('QsoBackupRow')
class QsosBackup extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get backupId => text()();
  IntColumn get backupAtMillis => integer()();
  TextColumn get uuid => text()();
  TextColumn get operation => text()();
  TextColumn get data => text()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
}

@DataClassName('LookupRow')
class Lookups extends Table {
  TextColumn get category => text()();
  TextColumn get subCategory => text().nullable()();
  TextColumn get key => text()();
  TextColumn get name => text().nullable()();
  TextColumn get data => text().nullable()();
  RealColumn get lat => real().nullable()();
  RealColumn get lon => real().nullable()();
  IntColumn get flags => integer().nullable()();
  IntColumn get updated => integer().nullable()();

  @override
  Set<Column> get primaryKey => {category, key};
}

/// Serial-number counters, one row per (operation, label) — the sequences a
/// contest sends as part of its exchange (docs/design/contests.md §5.8).
///
/// Device-local and never synced, like `score_cache` and `local_data`: the
/// numbers themselves are data of record and live on the QSOs, while this is
/// only a high-water mark. It can always be rebuilt as `max(serial across the
/// log, including soft-deleted rows) + 1`, which is what makes every hard case
/// — a delete, an edit, a crash, an inbound sync, an ADIF import — answerable
/// with "rebuild the counter, never the numbers".
@DataClassName('SequenceRow')
class Sequences extends Table {
  TextColumn get operation => text()();

  /// `<extensionKey>/<key>` plus any scope values, e.g. `cqwpx/serial` or
  /// `rsgb/serial/2m`. Computed by the core at allocation time from the
  /// committed QSO, never by the extension — only the core knows which band
  /// the QSO actually ended up on.
  TextColumn get label => text()();

  /// The next number to issue.
  IntColumn get nextValue => integer()();

  /// First number this sequence issues; the operator can set it when they
  /// logged the first hour on paper.
  IntColumn get startValue => integer().withDefault(const Constant(1))();

  IntColumn get updatedAtMillis => integer().nullable()();

  @override
  Set<Column> get primaryKey => {operation, label};
}

/// Raw QSOs captured from another logging program (docs: "Listen for other
/// apps"), before the operator has decided whether to add them to any
/// operation's log. App-wide like `Lookups` — a capture isn't tied to an
/// operation until [addedToOperation] says so, since the listener runs
/// independently of which operation (if any) is open.
///
/// Device-local and never synced: the source program is running on THIS
/// machine, and a capture is either added to the log (where it syncs as a
/// normal QSO) or it isn't.
@DataClassName('InboundCaptureRow')
@TableIndex(name: 'inbound_captures_dedupe_key', columns: {#dedupeKey}, unique: true)
class InboundCaptures extends Table {
  TextColumn get uuid => text()();

  /// The program that sent it, e.g. `n1mm`. Only one exists today, but the
  /// buffer's shape shouldn't have to change to add a second.
  TextColumn get source => text()();

  /// A dedup key derived from the capture's own fields (call/band/mode/time),
  /// so a program that broadcasts the same contact twice doesn't queue it
  /// twice. Not the primary key: [uuid] is what the UI and
  /// `addedToOperation` reference, and re-deriving the dedup key on every
  /// query would be wasted work a plain unique index avoids.
  TextColumn get dedupeKey => text()();

  /// QSON, same shape `Qso.data` uses — built directly from the capture so
  /// accepting it is a plain `qsos.add`, not a second translation.
  TextColumn get data => text()();

  IntColumn get receivedAtMillis => integer()();

  /// Null while pending. Set to the operation's uuid once the operator adds
  /// it to a log — kept (not deleted) so a re-arriving duplicate broadcast is
  /// still recognized by [dedupeKey] as already handled. Empty for one the
  /// program deleted while it was still pending (`InboundCaptureRepository.dropped`),
  /// kept for the same reason.
  TextColumn get addedToOperation => text().nullable()();

  /// The address the program sent it from, as the network said: this device
  /// or another on its network. Null for a capture recorded before senders
  /// were, or by a caller with no network in between.
  TextColumn get sender => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// The device-local outbox for peer device sync (HALO-310) — NOT LoFi cloud
/// sync, which `synced` alone drives. One append-only row per local write to
/// an `Operations`/`Qsos` record, written here or merged from a peer, while
/// that record's operation is carried (`PeerOutbox.carried`); `seq`
/// (SQLite's native rowid) is the per-device monotonic cursor a reconnecting
/// peer catches up from. `data` is a full record snapshot shaped exactly like
/// one entry of `mergeFromSync`'s input list (i.e. it round-trips straight
/// into `mergeFromPeer`), not a diff — so a peer only ever needs the latest
/// row per `recordUuid`, never a replay of every intermediate edit.
///
/// Pruned to the newest row per [recordUuid] after every scan
/// (`PeerOutbox._pruneSuperseded`), which is what keeps this bounded at
/// roughly one row per record rather than growing with every edit. Safe
/// precisely because a row is a full snapshot: the row that superseded a
/// deleted one carries a higher [seq], so a peer catching up from any cursor
/// still receives that record's current state.
///
/// [seq] must therefore stay `AUTOINCREMENT` — SQLite would otherwise recycle
/// the rowid of a pruned row, and a peer's stored cursor (`PeerCursors`)
/// would silently start pointing into the wrong part of the log.
///
/// Neither index below is the shape it looks like it should be, and both are
/// on the path that runs after every logged contact:
///
/// - `peer_events_operation_seq` leads on `(operationUuid, seq)` because that
///   is what `PeerOutbox.eventsSince` seeks on; those two may not be
///   reordered. [recordUuid] and [updatedAtMillis] trail them purely as
///   payload, so `PeerOutbox._alreadyRecorded` is answered from the index
///   alone. Drop them and SQLite seeks into the table once per entry — and
///   since [data] is a full snapshot, only a couple of rows share a page, so
///   reading two small columns costs about what reading the whole operation
///   costs.
/// - `peer_events_operation_record` is what lets `_pruneSuperseded` seek the
///   records a scan touched. Scoping that statement to their uuids does NOT
///   by itself avoid walking the operation: an `IN` list only drives seeks if
///   [recordUuid] is indexed. Without this index the prune costs grow with
///   the operation's size rather than with the handful of records edited.
@DataClassName('PeerEventRow')
@TableIndex(name: 'peer_events_operation_seq', columns: {#operationUuid, #seq, #recordUuid, #updatedAtMillis})
@TableIndex(name: 'peer_events_operation_record', columns: {#operationUuid, #recordUuid})
class PeerEvents extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get operationUuid => text()();

  /// `'operation'` or `'qso'` — which repository's `mergeFromPeer` the
  /// catch-up reader hands this row's [data] to.
  TextColumn get kind => text()();
  TextColumn get recordUuid => text()();
  IntColumn get updatedAtMillis => integer().nullable()();
  TextColumn get data => text()();
}

/// Per-peer, per-operation receive-side bookkeeping: the highest [PeerEvents]
/// `seq` THIS device has already applied FROM [peerDeviceId]'s own outbox —
/// what a reconnect handshake reports so the peer knows how far back to
/// replay. Device-local, never synced, like `Sequences`.
@DataClassName('PeerCursorRow')
class PeerCursors extends Table {
  TextColumn get peerDeviceId => text()();
  TextColumn get operationUuid => text()();
  IntColumn get lastAppliedSeq => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {peerDeviceId, operationUuid};
}

/// The guest lists of the groups this device knows of (peer-network.md
/// §5.2), one row per group and device. A group is an account's, under its
/// account tag, or one of devices with no account, under an id its first
/// approval minted ([peerGroupPrefix]). An account's own devices are in its
/// group by their hello and are never listed here.
///
/// Device-local, never through LoFi: it travels over peer links to the
/// group's devices and to the listed devices themselves, merged a field at
/// a time, last write wins ([PeerGroupStore.merge]). [name] is self-asserted,
/// for display only; [deviceId] is the only identifier anything may key off.
///
/// [status] is `active`, `removed` or `left`, and carries [approvedBy],
/// [approvedByName] and [approvedAtMillis] with it under [statusStamp]: a
/// removal keeps who approved the guest before it. Stamps are the real
/// clock, since they outlive the session (time.md).
@DataClassName('PeerGuestRow')
class PeerGuests extends Table {
  TextColumn get groupId => text()();
  TextColumn get deviceId => text()();
  TextColumn get name => text()();
  IntColumn get nameStamp => integer()();
  TextColumn get status => text()();
  TextColumn get approvedBy => text()();
  TextColumn get approvedByName => text()();
  IntColumn get approvedAtMillis => integer()();
  IntColumn get statusStamp => integer()();

  @override
  Set<Column> get primaryKey => {groupId, deviceId};
}

/// One row per operation this device holds a sharing role in
/// (docs/design/shared-operations.md §6.1): device-local, never synced. The
/// operation and its contacts stay in `Operations` and `Qsos`, so every view,
/// export and scorer works on a shared operation unchanged; this says what
/// this device is to it.
///
/// [level], [status] and [removed] are this device's own member row as LoFi
/// or a peer last reported it, null for the owner's devices. [code] is kept
/// only on the owner's and managers' devices. [unknownToLofiSinceMillis] is
/// set while a membership learned from a peer is one LoFi does not list yet,
/// on the real clock, for the 7-day rule (§6.3).
@DataClassName('SharedOperationRow')
class SharedOperations extends Table {
  TextColumn get uuid => text()();

  /// `owner` or `member`.
  TextColumn get role => text()();
  TextColumn get level => text().nullable()();
  TextColumn get status => text().nullable()();
  BoolColumn get removed => boolean().withDefault(const Constant(false))();

  /// `shared` or `ended`.
  TextColumn get state => text()();
  TextColumn get ownerTag => text().nullable()();
  TextColumn get ownerCall => text().nullable()();
  TextColumn get code => text().nullable()();

  /// On the owner's devices, the sharing change made here that LoFi has not
  /// taken yet, as JSON: `{"call": "start" | "rotate" | "autoAdmit", "at":
  /// millis, "autoAdmitAt": millis}`, the code being [code]; `autoAdmitAt`
  /// is when auto-admit was switched beside a start or a rotation, and
  /// absent otherwise (`pendingSharingOf`). Null once LoFi holds it.
  TextColumn get pendingSharing => text().nullable()();

  /// `lofi` or `peer`.
  TextColumn get learnedFrom => text()();
  IntColumn get unknownToLofiSinceMillis => integer().nullable()();

  /// `eligible`, `taken` or `declined`; null when no copy is on offer.
  TextColumn get copy => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// The member rows of each shared operation this device holds (§4.3), with
/// the synced and dirty bookkeeping contacts have, so they go up to LoFi and
/// across peer links the way contacts do. [data] is the row as the wire
/// carries it, its per-field `at` stamps and `by` writers included: rows
/// merge field by field, so the stamps are the row. [updatedAtMillis] is the
/// latest of them, which `markSynced`-style bookkeeping compares against what
/// was sent.
@DataClassName('SharedMemberRow')
class SharedMembers extends Table {
  TextColumn get operation => text()();
  TextColumn get deviceTag => text()();
  TextColumn get data => text().withDefault(const Constant('{}'))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtMillis => integer().nullable()();

  @override
  Set<Column> get primaryKey => {operation, deviceTag};
}

/// The shared operations of this device's own account that its operator
/// said to recover from the room (shared-operations.md §6.4, §6.6): a
/// replacement for a lost owner's device takes them from any peer holding
/// them, member row or not. [ownerTag] is the account the operator said it
/// for, so signing in to another account recovers nothing.
@DataClassName('SharedRecoveryRow')
class SharedRecoveries extends Table {
  TextColumn get operation => text()();
  TextColumn get ownerTag => text()();
  IntColumn get confirmedAtMillis => integer()();

  @override
  Set<Column> get primaryKey => {operation};
}

/// The best claim per checklist slot, per source (docs/design/claims.md §5).
/// Synced through LoFi and backed up, but never over peer links: a claim is
/// about the whole log, not one shared operation.
///
/// [uuid] is derived from the slot and source (`claimUuid`), so every device
/// computing the same slot writes the same row. A slot's `log` row is
/// derivable from the log and is stored anyway, so a device holding only
/// part of the log still reads whole checklists.
///
/// `claims_qso` answers "which slots does this contact hold?", the question
/// every edit, deletion and synced change of a contact asks.
/// `claims_checklist` answers one holder's checklist.
@DataClassName('ClaimRow')
@TableIndex(name: 'claims_qso', columns: {#qso})
@TableIndex(name: 'claims_checklist', columns: {#program, #holder, #edition})
class Claims extends Table {
  TextColumn get uuid => text()();
  TextColumn get program => text()();
  TextColumn get holder => text()();

  /// Empty for a lifetime program.
  TextColumn get edition => text().withDefault(const Constant(''))();
  TextColumn get ref => text()();

  /// Null: any band.
  TextColumn get band => text().nullable()();

  /// Null: any mode.
  TextColumn get mode => text().nullable()();

  /// `log`, or `import:<batchId>`.
  TextColumn get source => text()();

  /// A `ClaimLevel` name.
  TextColumn get level => text()();

  /// When the claiming contact happened; null when an import did not say.
  IntColumn get atMillis => integer().nullable()();

  /// The claiming contact; null for an import that matched none.
  TextColumn get qso => text().nullable()();

  /// `by`, `label`, `guess`, and an import's own fields.
  TextColumn get data => text().withDefault(const Constant('{}'))();

  /// The program version that computed this row.
  IntColumn get version => integer()();

  /// Raised by a rescan; outranks the claim itself on merge (§7).
  IntColumn get epoch => integer().withDefault(const Constant(0))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtMillis => integer().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// Review Sets (`models/review_set.dart`): contacts to look at, each with a
/// note. One row per set, its items inside [data]; a set holds the contacts
/// one push or import could not take, which stays far below what a row of
/// its own per contact would pay for.
///
/// [expiresAtMillis] is a column so the sweep that tombstones expired sets
/// selects them without decoding every blob. Null for a pinned set.
@DataClassName('ReviewSetRow')
class ReviewSets extends Table {
  TextColumn get uuid => text()();
  TextColumn get source => text()();

  /// `title`, `createdAtMillis` and `items`.
  TextColumn get data => text().withDefault(const Constant('{}'))();
  IntColumn get expiresAtMillis => integer().nullable()();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtMillis => integer().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// One file an import read (docs/design/imports.md §1). Written once the
/// operator goes through with the import; a cancelled one leaves nothing.
/// The contacts it added or changed name it in their history
/// (`importFile`, data-model.md § A contact's history).
///
/// `import_files_sha256` finds an earlier import of the same file.
///
/// Synced through LoFi as an opt-in kind, as `Claims` are (imports.md §5).
@DataClassName('ImportFileRow')
@TableIndex(name: 'import_files_sha256', columns: {#sha256})
class ImportFiles extends Table {
  /// Random: the same file imported twice is two imports.
  TextColumn get uuid => text()();

  /// As the platform reported it — a label, never evidence of the format
  /// (imports.md §8).
  TextColumn get filename => text()();

  /// `adif`.
  TextColumn get format => text()();

  /// Of the whole file.
  TextColumn get sha256 => text()();
  IntColumn get byteSize => integer()();

  /// JSON: the header fields, names lowercased.
  TextColumn get headers => text().withDefault(const Constant('{}'))();

  /// The importing device's `peerDeviceId`.
  TextColumn get device => text().nullable()();

  /// App clock — a date the operator reads (time.md §1).
  IntColumn get importedAtMillis => integer()();

  /// JSON: how the file's rows were sorted, and how many were imported once
  /// the operator confirmed.
  TextColumn get counts => text().withDefault(const Constant('{}'))();
  BoolColumn get deleted => boolean().withDefault(const Constant(false))();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtMillis => integer().nullable()();

  /// The operation the file was imported into; null for one imported into
  /// the log as a whole. Purging that operation deletes the file too
  /// (imports.md §1). Last, where adding it to an older table puts it.
  TextColumn get operation => text().nullable()();

  @override
  Set<Column> get primaryKey => {uuid};
}

/// The contact being typed into a logging panel and not yet logged, one per
/// operation and radio set, so a crash, a quit or an operation switch does
/// not take it with it.
///
/// Device-local and never synced: it is this screen's unfinished input, not
/// data of record, and another device has its own. Its own table rather than
/// the operation's `local_data`, whose every write rebuilds the operation's
/// whole view.
@DataClassName('DraftRow')
class Drafts extends Table {
  TextColumn get operation => text()();

  /// The radio set the panel types for: `A`, or `B` under SO2R.
  TextColumn get radioSet => text()();

  /// The logging panel's composing entry, as JSON.
  TextColumn get data => text()();

  /// Real epoch millis — what decides whether it is still worth restoring.
  IntColumn get updatedAtMillis => integer()();

  @override
  Set<Column> get primaryKey => {operation, radioSet};
}

/// A file an import read, gzipped, kept here until the account's sync
/// service holds its copy (imports.md §2), then dropped. One per hash, as the
/// service keeps them; never synced.
@DataClassName('PendingImportCopyRow')
class PendingImportCopies extends Table {
  TextColumn get sha256 => text()();
  BlobColumn get gzip => blob()();
  IntColumn get createdAtMillis => integer()();

  @override
  Set<Column> get primaryKey => {sha256};
}

/// Every external id a contact's transfer records hold (transfer.md §2):
/// the service (`qrz`), the id, the contact, and the record holding it
/// (`qrz:ki2d`). Read to find what a pulled or imported record already is
/// here, before any matching on call and time; looked up by service and id,
/// so a reader can also look across a service's destinations.
///
/// Holds nothing of its own. The `qsos` triggers ([kExternalIdTriggers])
/// write it from each contact's `transfer`, whatever wrote the contact (an
/// edit, a push, an import, a sync), and it never syncs: each device builds
/// its own. A row outlives the contact's record and the contact itself, so
/// a deleted contact's id still finds it and the contact stays deleted; a
/// reader checks that the contact still holds the id. Two contacts holding
/// one id (a duplicate imported on two devices) each keep their row, and
/// the reader picks between them.
@DataClassName('ExternalIdRow')
class ExternalIds extends Table {
  TextColumn get service => text()();
  TextColumn get externalId => text()();
  TextColumn get qso => text()();
  TextColumn get recordKey => text()();

  @override
  Set<Column> get primaryKey => {service, externalId, qso, recordKey};
}

/// The rows of `external_ids` a contact's QSON gives, for a trigger on
/// `qsos` (`NEW`) or a backfill over it (`qsos`). A blob that is not JSON
/// gives none rather than failing the write that carries it.
String _externalIdRowsOf(String row) =>
    """
  SELECT CASE WHEN instr(t.key, ':') > 0 THEN substr(t.key, 1, instr(t.key, ':') - 1) ELSE t.key END,
         CAST(json_extract(t.value, '\$.id') AS TEXT), $row.uuid, t.key
  FROM ${row == 'NEW' ? '' : '$row, '}json_each(CASE WHEN json_valid($row.data) THEN $row.data ELSE '{}' END, '\$.transfer') AS t
  WHERE t.type = 'object' AND json_type(t.value, '\$.id') IN ('text', 'integer')
    AND CAST(json_extract(t.value, '\$.id') AS TEXT) <> ''""";

/// Keep `external_ids` written from every contact write ([ExternalIds]).
/// Only ever adding: a row is never removed.
///
/// `ON CONFLICT DO NOTHING`, never `OR REPLACE` or `OR IGNORE`: SQLite runs a
/// trigger's statements under the conflict policy of the statement that
/// fired it, so under a merge's upsert an `OR` clause becomes ABORT, and a
/// row the contact already has fails the whole page. An upsert clause in the
/// trigger body is kept.
final kExternalIdTriggers = [
  Trigger(
    'CREATE TRIGGER qsos_external_ids_insert AFTER INSERT ON qsos BEGIN '
        'INSERT INTO external_ids (service, external_id, qso, record_key) ${_externalIdRowsOf('NEW')} ON CONFLICT DO NOTHING; END',
    'qsos_external_ids_insert',
  ),
  Trigger(
    'CREATE TRIGGER qsos_external_ids_update AFTER UPDATE OF data ON qsos BEGIN '
        'INSERT INTO external_ids (service, external_id, qso, record_key) ${_externalIdRowsOf('NEW')} ON CONFLICT DO NOTHING; END',
    'qsos_external_ids_update',
  ),
];

/// The counter behind `localSeq` on `operations` and `qsos`: one row, id 1,
/// holding the last stamp given out. One counter for both tables, so one
/// watermark covers a scan of both. A counter rather than `MAX(local_seq)+1`:
/// a hard delete of the newest row would hand its stamp to the next write,
/// below a watermark that already passed it.
class LocalStamps extends Table {
  IntColumn get id => integer()();
  IntColumn get value => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Stamp `localSeq` on every store of an operation or a contact ([LocalStamps]).
/// Triggers rather than repository code: a write path added later that
/// forgot to stamp would silently keep its records off every peer.
///
/// On update, only for the columns that travel: a flag only this device
/// reads (`synced`, `local_data`) changes nothing a peer is sent. The
/// trigger's own `UPDATE` sets `local_seq` alone, outside that list, so it
/// never fires itself. The counter is bumped with an upsert clause, never
/// `OR REPLACE`: SQLite runs a trigger body under the policy of the statement
/// that fired it, and a merge's upsert would make that ABORT
/// ([kExternalIdTriggers]).
final kLocalSeqTriggers = [
  for (final (table, travels) in [('operations', 'data, deleted, purged, updated_at_millis'), ('qsos', 'operation, data, deleted, purged, updated_at_millis')])
    for (final (event, suffix) in [('INSERT', 'insert'), ('UPDATE OF $travels', 'update')])
      Trigger(
        'CREATE TRIGGER ${table}_local_seq_$suffix AFTER $event ON $table BEGIN '
            'INSERT INTO local_stamps (id, value) VALUES (1, 1) ON CONFLICT (id) DO UPDATE SET value = value + 1; '
            'UPDATE $table SET local_seq = (SELECT value FROM local_stamps WHERE id = 1) WHERE uuid = NEW.uuid; END',
        '${table}_local_seq_$suffix',
      ),
];

@DriftDatabase(
  tables: [
    Operations,
    Qsos,
    OperationsBackup,
    QsosBackup,
    Lookups,
    Sequences,
    InboundCaptures,
    PeerEvents,
    PeerCursors,
    PeerGuests,
    Claims,
    ReviewSets,
    ImportFiles,
    PendingImportCopies,
    ExternalIds,
    SharedOperations,
    SharedMembers,
    SharedRecoveries,
    Drafts,
    LocalStamps,
  ],
)
class HaLoDatabase extends _$HaLoDatabase {
  HaLoDatabase(super.executor);

  /// This device as the maker of what it writes (shared-operations.md §2),
  /// read at each write: it changes as the device signs in and out. Unset,
  /// or answering null, nothing written names a maker.
  RecordMaker? Function()? recordMaker;

  /// This device's kiosk lock, read at each write the operator makes: null,
  /// or unset, on a device not in kiosk mode.
  KioskLock? Function()? kioskLock;

  @override
  int get schemaVersion => 33;

  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [...super.allSchemaEntities, ...kExternalIdTriggers, ...kLocalSeqTriggers];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (Migrator m, int from, int to) async {
      // A file written by a NEWER build must not be quietly accepted.
      // drift routes a downgrade through here too — every `from < N`
      // guard no-ops and drift then stamps the file back down to `to`,
      // keeping whatever the newer version added. Reinstalling the newer
      // build afterwards re-runs its steps against a schema that already
      // has them, and `addColumn` is a one-way door (see below). Refusing
      // is the only outcome that keeps the log openable.
      if (from > to) throw LogFromNewerBuild(storage: from, understood: to);

      // The whole upgrade is one transaction. `addColumn` is not
      // idempotent and drift only writes `user_version` once this
      // returns, so a step that fails partway would leave the earlier
      // steps applied with the version unchanged — and the next open
      // re-runs them, hitting `duplicate column name` for reads too,
      // permanently.
      await m.database.transaction(() async {
        if (from < 2) {
          await m.createTable(operationsBackup);
          await m.createTable(qsosBackup);
        }
        if (from < 3) {
          await m.createTable(lookups);
        }
        if (from < 4) {
          await m.addColumn(operations, operations.updatedAtMillis);
          await m.addColumn(qsos, qsos.updatedAtMillis);
        }
        if (from < 5) {
          // No backfill: the counter is derived, so an operation that
          // already has serials on its QSOs rebuilds its high-water mark
          // from the log the first time it allocates.
          await m.createTable(sequences);
        }
        if (from < 6) {
          await _backfillRevisionStamps(m);
        }
        if (from < 7) {
          await m.addColumn(operations, operations.purged);
          await m.addColumn(qsos, qsos.purged);
        }
        if (from < 8) {
          await m.addColumn(operations, operations.purgedLocally);
        }
        if (from < 9) {
          await m.createTable(inboundCaptures);
        }
        // `createTable` does not create a table's own declared indexes
        // (see the migration test's note on this trap) — a device that
        // upgraded to v9 before this index existed needs its own step,
        // not just adding the annotation and leaving v9's step alone.
        if (from < 10) {
          await m.createIndex(inboundCapturesDedupeKey);
        }
        if (from < 11) {
          await m.createTable(peerEvents);
          await m.createTable(peerCursors);
          await m.createIndex(peerEventsOperationSeq);
        }
        // v12 made `peer_trust`, which v33 drops: an install still below
        // v12 skips it rather than make a table it would drop at once.
        // Widening an index means REPLACING it. `createIndex` issues a
        // bare `CREATE INDEX` with no `IF NOT EXISTS`, and every install
        // that took v11 already holds the narrow shape under this name —
        // so without the drop this step throws, and with a drop bolted on
        // later but no version bump it would never run at all.
        if (from < 13) {
          await m.drop(peerEventsOperationSeq);
          await m.createIndex(peerEventsOperationSeq);
          await m.createIndex(peerEventsOperationRecord);
        }
        if (from < 14) {
          await _repairStatedLocations(m);
        }
        if (from < 15) {
          await m.createTable(claims);
          await m.createIndex(claimsQso);
          await m.createIndex(claimsChecklist);
        }
        if (from < 16) {
          await m.createIndex(qsosTheirCallStart);
        }
        if (from < 17) {
          await m.createIndex(qsosOperationCounters);
          await m.createIndex(qsosSyncedStart);
        }
        // No backfill: every row comes out with a null status, which is
        // exactly what the sweep selects. Deriving a status is its job, not a
        // migration's — it needs the app clock, which a migration has no
        // business reading — and so is mirroring one a blob already carries,
        // synced in from a device that had the lifecycle before this one
        // did (`OperationsRepository.inferStatus`).
        if (from < 18) {
          await m.addColumn(operations, operations.status);
        }
        // From below v9 the table was created a few steps up, in its current
        // shape, `sender` included: adding it again would throw.
        if (from >= 9 && from < 19) {
          await m.addColumn(inboundCaptures, inboundCaptures.sender);
        }
        if (from < 20) {
          await m.createTable(reviewSets);
        }
        if (from < 21) {
          // Created in its current shape, and v21's `import_records` not at
          // all: v24 removes them only from a database that had v21's.
          await m.createTable(importFiles);
          await m.createIndex(qsosTheirCallMatchedStart);
        }
        if (from < 22) {
          await m.createTable(externalIds);
          for (final trigger in kExternalIdTriggers) {
            await m.createTrigger(trigger);
          }
          await m.database.customStatement('INSERT OR REPLACE INTO external_ids (service, external_id, qso, record_key) ${_externalIdRowsOf('qsos')}');
        }
        if (from < 23) {
          await m.createTable(sharedOperations);
          await m.createTable(sharedMembers);
        }
        // A database at v21–v23 holds `import_records` and the file bytes
        // beside it, which nothing reads and nothing has synced; the ids and
        // links an import keeps are in the contacts (imports.md §1). Below
        // v21 the table was created a few steps up without them: dropping
        // them would throw.
        if (from >= 21 && from < 24) {
          await m.database.customStatement('DROP TABLE import_records');
          await m.database.customStatement('ALTER TABLE import_files DROP COLUMN header_raw');
          await m.database.customStatement('ALTER TABLE import_files DROP COLUMN trailer_raw');
        }
        if (from < 24) {
          await m.createIndex(importFilesSha256);
        }
        // Below v21 the table was created above with it.
        if (from >= 21 && from < 25) {
          await m.addColumn(importFiles, importFiles.operation);
        }
        // Below v23 the table was created above with it.
        if (from >= 23 && from < 26) {
          await m.addColumn(sharedOperations, sharedOperations.pendingSharing);
        }
        if (from < 27) {
          await m.createIndex(qsosOurCallStart);
        }
        if (from < 28) {
          await m.createTable(pendingImportCopies);
        }
        if (from < 29) {
          await m.createTable(sharedRecoveries);
        }
        if (from < 30) {
          await m.createTable(drafts);
        }
        // From v22 the triggers exist in their `OR REPLACE` shape; below it
        // they were created above in this one.
        if (from >= 22 && from < 31) {
          for (final trigger in kExternalIdTriggers) {
            await m.database.customStatement('DROP TRIGGER IF EXISTS ${trigger.entityName}');
            await m.createTrigger(trigger);
          }
        }
        // No backfill: a row stored before this keeps a null stamp until it
        // is next written, and a share's first scan reads the whole
        // operation whatever its stamps.
        if (from < 32) {
          await m.addColumn(operations, operations.localSeq);
          await m.addColumn(qsos, qsos.localSeq);
          await m.createTable(localStamps);
          await m.createIndex(qsosOperationLocalSeq);
          for (final trigger in kLocalSeqTriggers) {
            await m.createTrigger(trigger);
          }
        }
        // Pairings were one device's own decision, and are not carried into
        // groups (peer-network.md §5.2): a device paired before is a
        // stranger until it is approved into one.
        if (from < 33) {
          await m.database.customStatement('DROP TABLE IF EXISTS peer_trust');
          await m.createTable(peerGuests);
        }
      });
    },
  );

  /// Reconciles the two halves of every operation's location already stored
  /// — the same repair an incoming record now gets (`repairStatedLocation`,
  /// docs/design/locations.md), applied once to what arrived before it.
  ///
  /// The repair runs where a record ENTERS, so an operation that landed from
  /// a grid-only peer earlier is otherwise fixed only by that record being
  /// delivered again, which a normal sync round has no reason to do. It keeps
  /// answering distances and map positions from a coordinate the operator
  /// moved away from, or claims a locator that places nowhere and so draws no
  /// QTH at all.
  ///
  /// Operations only, like the merge it mirrors — a contact's own two halves
  /// disagreeing is the operator stating a position, not a stale half (see
  /// [repairStatedLocation]).
  ///
  /// The stamps are deliberately untouched. This states nothing new about the
  /// record — it drops a half that was already being ignored or was never a
  /// location — and bumping the revision would push every repaired row back
  /// out, which for a long log means re-uploading it to say what the other
  /// end cannot store anyway.
  ///
  /// The SQL narrows to candidates and decides nothing: a row qualifies when
  /// it carries a coordinate (which a locator may contradict) or a grid whose
  /// first four characters are not a field pair followed by square digits
  /// (which nothing can place). That GLOB is `gridCell`'s own entry test —
  /// field letters A–R, then two digits — so no row the repair would change
  /// is filtered out. It admits a little more than that: whitespace around a
  /// locator, and a `grid` of the wrong type entirely, both fail the GLOB and
  /// are read for real in Dart.
  ///
  /// A row whose halves agree is read and left exactly as it was — the
  /// operator's log is not rewritten to say nothing.
  static Future<void> _repairStatedLocations(Migrator m) async {
    var repaired = 0;
    var after = 0;
    while (true) {
      final rows = await m.database
          .customSelect(
            "SELECT rowid AS row_id, data FROM operations WHERE rowid > ? AND json_valid(data) AND ("
            r"json_extract(data, '$.lat') IS NOT NULL OR "
            r"(json_extract(data, '$.grid') IS NOT NULL AND "
            r"json_extract(data, '$.grid') NOT GLOB '[A-Ra-r][A-Ra-r][0-9][0-9]*')"
            ") ORDER BY rowid LIMIT 500",
            variables: [Variable<int>(after)],
          )
          .get();
      if (rows.isEmpty) break;
      for (final row in rows) {
        after = row.read<int>('row_id');
        final decoded = jsonDecode(row.read<String>('data'));
        // Unreachable for a row that passed `json_valid` and holds an object,
        // which every operation record is — logged rather than skipped in
        // silence because the one way to reach it is a blob no writer of ours
        // produced, and this is the only pass that will ever look at it.
        if (decoded is! Map<String, dynamic>) {
          DevLog.instance.log('migration', {'step': 'repairStatedLocations', 'skipped': after});
          continue;
        }
        if (!repairStatedLocation(decoded)) continue;
        repaired++;
        await m.database.customStatement('UPDATE operations SET data = ? WHERE rowid = ?', [jsonEncode(decoded), after]);
      }
    }
    // The count is the only trace this pass leaves: the rows it changes keep
    // their revision stamps, so nothing else afterwards can say it ran, and
    // what it dropped is not recoverable from the record it dropped it from.
    if (repaired > 0) DevLog.instance.log('migration', {'step': 'repairStatedLocations', 'repaired': repaired});
  }

  /// Copies the revision stamp out of each row's `data` blob into the mirrored
  /// column, wherever the column is null and the blob has one.
  ///
  /// The v4 step added the column and left it null for every existing row, on
  /// the reasoning that those rows carried no stamp either. That holds for
  /// rows this app wrote — but NOT for rows that arrived by sync: v3-era
  /// `mergeFromSync` stored the inbound record verbatim, so anything imported
  /// from app-polo landed with `updatedAtMillis` (or the older
  /// `updatedOnMillis`) inside its blob.
  ///
  /// `Operation.updatedAtMillis` reads that blob while `markSynced` matches on
  /// the column, so those rows came out of the upgrade with a stamp on one
  /// side and null on the other — exactly the divergence
  /// `QsosRepository._restamped` warns about, which makes `markSynced` match
  /// zero rows and re-push the record on every sync round, forever. This runs
  /// as its own version because installs that already took the v4 step will
  /// never run that one again.
  static Future<void> _backfillRevisionStamps(Migrator m) async {
    // `json_valid` guards the blob: a malformed one would make `json_extract`
    // throw and take the whole upgrade down with it.
    await m.database.customStatement('''
      UPDATE operations SET updated_at_millis = CAST(
        COALESCE(json_extract(data, '\$.updatedAtMillis'),
                 json_extract(data, '\$.updatedOnMillis')) AS INTEGER)
      WHERE updated_at_millis IS NULL AND json_valid(data)
        AND COALESCE(json_extract(data, '\$.updatedAtMillis'),
                     json_extract(data, '\$.updatedOnMillis')) IS NOT NULL
    ''');
    // Qso reads only the current spelling, so the column must mirror only it.
    await m.database.customStatement('''
      UPDATE qsos SET updated_at_millis =
        CAST(json_extract(data, '\$.updatedAtMillis') AS INTEGER)
      WHERE updated_at_millis IS NULL AND json_valid(data)
        AND json_extract(data, '\$.updatedAtMillis') IS NOT NULL
    ''');
  }
}

/// A log file written by a build newer than this one, refused rather than
/// migrated back down (see the `from > to` guard in [HaLoDatabase.migration]).
///
/// Its own type rather than a StateError with a recognizable message: this is
/// the payload of an ErrorPolicy rule, and a rule that matches on message
/// text eventually claims a real error that merely reads the same. It also
/// carries the two versions as numbers, so a caller can say which build wrote
/// the log without parsing them back out of a sentence.
class LogFromNewerBuild implements Exception {
  const LogFromNewerBuild({required this.storage, required this.understood});

  /// The storage version the file on disk is at.
  final int storage;

  /// The highest storage version this build knows how to read.
  final int understood;

  /// This refusal, wherever it is in [error] — or null if [error] is
  /// something else entirely.
  ///
  /// The app opens its database over a background isolate
  /// (`driftDatabase(native:)` → `NativeDatabase.createBackgroundConnection`),
  /// and drift reports anything raised on the far side as a
  /// `DriftRemoteException` holding the original in `remoteCause`. So the
  /// exception this class describes NEVER arrives as itself in the running
  /// app — only in a test that opens a `NativeDatabase` in-process. Any
  /// `catch (e) if (e is LogFromNewerBuild)`, or any policy matching on the
  /// type, silently stops working the moment it leaves the test harness.
  /// Every such site goes through here instead.
  ///
  /// A loop rather than one unwrap: the request crosses the boundary in both
  /// directions, and a re-raised remote error can be wrapped again.
  static LogFromNewerBuild? within(Object? error) {
    var current = error;
    while (current is DriftRemoteException) {
      current = current.remoteCause;
    }
    return current is LogFromNewerBuild ? current : null;
  }

  @override
  String toString() =>
      'LogFromNewerBuild: this log was written by a newer version of Ham2K Logger '
      '(storage v$storage; this build understands v$understood)';
}
