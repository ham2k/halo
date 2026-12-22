// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Sync for the shared operations this device holds as a member
// (docs/design/shared-operations.md §6.3): a round per operation, under its
// owner's account, on this device's own token and with a cursor of its own,
// beside the account sync `SyncEngine` runs. Account sync never carries these
// operations (`operationInAccountSync`); this is the only way their records
// reach LoFi from a member's device, and the only way the others' reach it.
//
// It also keeps `SharedOperations` in line with what LoFi says this device
// holds, and the member rows of the operations the owner's devices share. On
// the owner's devices it carries up the sharing changes made here
// (`OwnerSharing`), and gives each of the account's shared operations an
// owner row, with its join code, wherever the record reaches.
// The push channels it names (§6.5) only bring rounds forward: sync stays the
// one thing that writes.

import 'dart:async';

import 'package:drift/drift.dart' show BooleanExpressionOperators, Value, Variable;
import 'package:meta/meta.dart' show visibleForTesting;

import '../app_clock.dart';
import '../db/database.dart';
import '../hook_names.dart';
import '../models/models.dart';
import '../models/qson_values.dart';
import '../repo/operations_repository.dart';
import '../repo/owner_sharing.dart';
import '../repo/qsos_repository.dart';
import '../repo/shared_operations_repository.dart';
import '../repo/write_policy.dart' show accessLevels;
import 'sync_engine.dart';
import 'sync_types.dart';

part 'shared_operation_end.dart';

class SharedOperationSync {
  SharedOperationSync({
    required this.db,
    required this.operations,
    required this.qsos,
    required this.transport,
    required this.settings,
    this.device,
    this.log,
    this.onError,
    this.onChannels,
    this.isOpen,
    this.onCopyOffer,
    this.onPurged,
    this.endingsEnabled,
    this.refusalQuarantine = SyncEngine.defaultRefusalQuarantine,
  });

  final HaLoDatabase db;
  final OperationsRepository operations;
  final QsosRepository qsos;
  final SyncTransportCall transport;

  /// Whether sync is on, and where each operation's cursor is kept, under
  /// [stateKey] beside the account's, which this never writes.
  final SyncSettings settings;

  /// This device's current call and name, which label its member row (§4.4).
  final Map<String, String> Function()? device;

  final void Function(String message)? log;

  /// As `SyncEngine.onError`: reached once a failure has repeated
  /// [SyncEngine.errorReportThreshold] times in a row, never on each one;
  /// and once for each purge that drops contacts LoFi never took (§6.7),
  /// which is data lost, however rare.
  final void Function(Object error, StackTrace? stackTrace, {String? context})? onError;

  /// The push channel of each shared operation this device holds, by its
  /// uuid, whenever that set changes (§6.5).
  final void Function(Map<String, String> channels)? onChannels;

  /// Whether operation uuid is open in any view: a member's device purges
  /// none that is (§6.7), and is told [notifyClosed] once it closes.
  final bool Function(String uuid)? isOpen;

  /// An ended operation whose copy this device may take, once its contacts
  /// are on LoFi (§6.7), once a launch. The answer is [SharedOperationEnd.takeCopy] or
  /// [SharedOperationEnd.declineCopy]; the operation waits for it.
  final void Function(SharedOperationEnding ending)? onCopyOffer;

  /// An operation this device has just purged (§6.7).
  final void Function(SharedOperationEnding ending)? onPurged;

  /// Whether a membership's end is acted on (§6.7): its copy offered, and
  /// the operation purged. Where it answers false, the operation stays,
  /// read-only, and nothing is said.
  final bool Function()? endingsEnabled;

  /// How long a contact LoFi refused with no copy of its own to give back
  /// waits before it is offered again, as account sync's do.
  final Duration refusalQuarantine;

  late final SharedOperationsRepository shared = SharedOperationsRepository(db);

  /// `{operation uuid: {qsoSince, qsoCursor, unknownToLofi}}` in
  /// [SyncSettings.state].
  static const stateKey = 'sharedOperationSync';

  /// Set, beside an operation's cursors, while LoFi's last answer to its
  /// rounds was a 404: it holds no grant of this device's, and may hold
  /// nothing of the operation at all, the owner's device having been lost
  /// before syncing it (§6.4). Every round then carries the operation's
  /// record, `sharing` and all, whatever this device's level: it is how
  /// LoFi learns whose log the round's contacts and member rows belong to,
  /// and without it a device with no grant hands over nothing. Kept across
  /// launches, or each one's first round would go without it.
  static const unknownToLofiKey = 'unknownToLofi';

  /// The uuids this device purged, in [SyncSettings.state] until LoFi stops
  /// listing them (§6.7).
  static const purgedKey = 'sharedOperationsPurged';

  /// How often a device holding no shared operation asks LoFi whether it
  /// holds one now. A grant normally arrives as a `shared_operation` push; this
  /// is for the one missed while the device was offline.
  static const quietRefreshPeriod = Duration(minutes: 15);

  static const pushBatchSize = SyncEngine.defaultLargeBatchSize;
  static const pullLimit = SyncEngine.mergeChunkSize;

  /// The shortest wait a cooldown buys. `cooldown_until` is LoFi's clock, and
  /// a device whose own runs ahead would otherwise read it as already past.
  static const minimumCooldownWait = Duration(seconds: 1);

  /// How long a membership learned over a peer link stands while LoFi
  /// answers 404 (§6.3), on the real clock from when it was learned. The app
  /// need not run every day of it: the next 404 after it ends the membership.
  static const unconfirmedMembershipLimit = Duration(days: 7);

  Timer? _timer;
  DateTime? _timerAt;
  bool _started = false;
  bool _disposed = false;
  bool _running = false;
  bool _rerun = false;

  bool _refreshDue = true;
  DateTime? _lastRefresh;

  /// Consecutive failures, by operation uuid, and `''` for the listing: one
  /// failing operation backs off alone, and the others go on.
  final _failures = <String, int>{};

  /// Until when each failing operation waits before its next round.
  final _heldUntil = <String, DateTime>{};

  /// Contacts LoFi refused without a copy to take, until when they wait.
  final _quarantined = <String, DateTime>{};

  /// The operations whose copy was offered this launch.
  final _offered = <String>{};

  /// The purges LoFi was told of this launch.
  final _toldPurged = <String>{};

  /// The operations whose purge waits on a view to close.
  final _waitingOnClose = <String>{};

  /// Contacts LoFi refused as unreadable after a 410 (§6.7): stored
  /// nowhere, and gone with the purge.
  final _unreadable = <String>{};

  /// When this device last sent records in each operation: the push LoFi
  /// sends for them is this device's own echo, and pulls nothing new.
  final _lastSent = <String, DateTime>{};

  /// Operations whose member rows the owner's devices are to read again.
  final _membersDue = <String>{};

  /// Ended operations whose end LoFi answered `not_shared`, asked again only
  /// with the membership refresh ([_sendEnd]).
  final _endsNotShared = <String>{};

  /// When each operation's next pull may go: after the owner's loop delay
  /// while pages are left, the check period once caught up, sooner on a push.
  final _pullDue = <String, DateTime>{};

  Duration _checkPeriod = SyncEngine.defaultCheckPeriod;
  Duration _loopDelay = SyncEngine.defaultLoopDelay;

  /// The owner's plan's `realtime_sync`, as account sync reads its own: a
  /// push brings a pull forward only where the plan grants it.
  bool _realtimeSync = false;

  final _listedChannels = <String, String>{};

  /// Null until the first pass, which always hands its set on, empty or
  /// not: the listening that follows it hears a device's first membership.
  Map<String, String>? _channels;

  /// The member operations as of the last pass.
  Set<String> _memberUuids = const {};

  void start() {
    if (_started || _disposed) return;
    _started = true;
    _scheduleIn(Duration.zero);
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
  }

  /// A local write: what it made dirty goes out without waiting for a pull.
  void notifyChanged() => _scheduleIn(SyncEngine.debounceDelay);

  /// A view of operation [uuid] closed: a purge waiting on it may go.
  void notifyClosed(String uuid) {
    if (_waitingOnClose.remove(uuid)) notifyChanged();
  }

  /// LoFi said operation [uuid] changed. Returns whether it is one this
  /// syncs, a member operation; any other is account sync's. Ignored, as
  /// account sync ignores its own, where the plan grants no realtime sync,
  /// where it is the echo of what this device just sent, and while the
  /// operation's rounds are failing.
  bool notifyRemoteChanged(String uuid) {
    if (!_memberUuids.contains(uuid)) return false;
    final now = realNowUtc();
    final sentAt = _lastSent[uuid];
    if (!_realtimeSync || (sentAt != null && now.difference(sentAt) < SyncEngine.ownEchoWindow) || (_failures[uuid] ?? 0) > 0) return true;
    _pullDue[uuid] = now;
    _scheduleIn(SyncEngine.remoteChangeDelay);
    return true;
  }

  /// LoFi said this device's memberships, or the member rows of operation
  /// [uuid], changed.
  void notifyMembershipChanged({String? uuid}) {
    _refreshDue = true;
    if (uuid != null) _membersDue.add(uuid);
    _scheduleIn(SyncEngine.remoteChangeDelay);
  }

  void _scheduleIn(Duration delay) {
    if (!_started || _disposed) return;
    final at = realNowUtc().add(delay);
    if (_timer?.isActive == true && !_timerAt!.isAfter(at)) return;
    _timer?.cancel();
    _timerAt = at;
    _timer = Timer(delay, () => unawaited(runOnce()));
  }

  /// One pass: the memberships when due, then a round for each operation
  /// with something to send or a pull due. Each step fails alone.
  Future<void> runOnce() async {
    if (_disposed) return;
    if (_running) {
      _rerun = true;
      return;
    }
    _running = true;
    var next = _checkPeriod;
    void soonest(Duration? wait) {
      if (wait != null && wait < next) next = wait;
    }

    try {
      if (!settings.enabled) return;
      final now = realNowUtc();
      var rows = await shared.all();
      final quiet = !rows.any((row) => row.role == 'member');
      // Once a loop while it holds a membership, not once a pass: a local
      // write starts a pass of its own, and each logged contact would cost a
      // listing.
      final refreshEvery = quiet ? quietRefreshPeriod : _checkPeriod;
      final refreshing = _refreshDue || _lastRefresh == null || now.difference(_lastRefresh!) >= refreshEvery;
      if (refreshing) {
        soonest(await _guarded('', refreshMemberships));
        soonest(await _guarded('', _adoptOwnShares));
        rows = await shared.all();
      }
      _memberUuids = {
        for (final row in rows)
          if (row.role == 'member') row.uuid,
      };
      for (final row in rows) {
        if (_disposed || !settings.enabled) return;
        final heldUntil = _heldUntil[row.uuid];
        if (heldUntil != null && heldUntil.isAfter(now)) {
          soonest(heldUntil.difference(now));
          continue;
        }
        // One guarded step per row, never several: a step that succeeds
        // clears the backoff the one before it earned.
        if (row.role == 'member') {
          soonest(
            await _guarded(row.uuid, () async {
              final wait = await syncOperation(row);
              // A manager hands the code out too (§5.2), and only LoFi gives it.
              if (row.state == 'shared' && isActiveManager(row) && (row.code == null || refreshing)) await _readManagersCode(row.uuid);
              await _settleEnding(row);
              return wait;
            }),
          );
        } else if (row.role == 'owner' && row.state == 'ended' && pendingSharingOf(row)?.call == 'end') {
          if (refreshing || !_endsNotShared.contains(row.uuid)) soonest(await _guarded(row.uuid, () => _sendEnd(row)));
        } else if (row.role == 'owner' && row.state == 'shared' && await _endedInRecord(row)) {
          final ended = await shared.get(row.uuid);
          if (ended != null) soonest(await _guarded(row.uuid, () => _sendEnd(ended)));
        } else if (row.role == 'owner' && row.state == 'shared') {
          // The code is read again with the member rows: a rotation made on
          // another of the owner's devices reaches this one no other way.
          final refresh = _membersDue.remove(row.uuid);
          soonest(
            await _guarded(row.uuid, () async {
              // The members first: a sharing change refused below must not
              // cost the read a push or a refresh asked for.
              if (refresh) await _readMembers(row.uuid);
              // Ended: no row changes after an end (§4.4), so none goes up.
              if ((row.pendingSharing != null || row.code == null || refresh) && !await _sendSharing(row)) return null;
              await _putMembers(row.uuid);
              return null;
            }),
          );
        }
      }
      soonest(await _guarded('', () => _publishChannels(rows)));
    } on SyncTransportNotReady catch (e) {
      log?.call('[sync] shared operations: transport not ready, retrying shortly: $e');
      next = const Duration(seconds: 2);
    } catch (e, st) {
      // Outside any one step: reading what this device holds failed.
      next = _failed('', e, st);
    } finally {
      _running = false;
      if (_rerun) {
        _rerun = false;
        next = Duration.zero;
      }
      _scheduleIn(next);
    }
  }

  /// Runs [step] for [key], counting its failures apart from every other
  /// key's. Returns how soon to come back: the step's own answer, or the
  /// backoff its failures have earned.
  Future<Duration?> _guarded(String key, Future<Object?> Function() step) async {
    try {
      final result = await step();
      _failures.remove(key);
      _heldUntil.remove(key);
      return result is Duration ? result : null;
    } on SyncTransportNotReady {
      rethrow;
    } catch (e, st) {
      return _failed(key, e, st);
    }
  }

  /// Counts a failure of [key]'s, and returns the backoff it has earned.
  Duration _failed(String key, Object e, StackTrace st) {
    final count = (_failures[key] ?? 0) + 1;
    _failures[key] = count;
    final what = key.isEmpty ? 'memberships' : 'operation $key';
    log?.call('[sync] shared operations: $what failed (error #$count): $e');
    if (count == SyncEngine.errorReportThreshold) onError?.call(e, st, context: 'sync:shared #$count');
    final shift = count < SyncEngine.maxErrorBackoffShift ? count : SyncEngine.maxErrorBackoffShift;
    final backoff = _loopDelay + Duration(seconds: 1 << shift);
    if (key.isNotEmpty) _heldUntil[key] = realNowUtc().add(backoff);
    return backoff;
  }

  /// Brings `SharedOperations` in line with the memberships LoFi lists for
  /// this device: new, re-levelled, removed, ended and waiting alike. A row
  /// LoFi does not list is left as it is: a membership learned over a peer
  /// link stands while LoFi has not heard of it (§6.3), and an operation its
  /// owner deleted is said so by its own round. Read leniently: an entry this
  /// build cannot read is skipped, not the listing.
  Future<void> refreshMemberships() async {
    final response = await transport(Hooks.syncTransportListSharedOperations, const {});
    if (response['error'] != null) {
      log?.call('[sync] shared operations: listing refused: ${response['error']} (${response['error_status']})');
      return;
    }
    final entries = response['shared_operations'];
    if (entries is! List) return;
    final purged = _purged;
    final listed = <String>{};
    for (final entry in entries.whereType<Map<dynamic, dynamic>>()) {
      final operation = entry['operation'];
      final permission = entry['permission'];
      if (operation is! Map || permission is! Map) continue;
      final uuid = _text(operation['uuid']);
      if (uuid == null || uuid.isEmpty) continue;
      listed.add(uuid);
      final held = await shared.get(uuid);
      if (purged.contains(uuid)) {
        // Purged here, and LoFi not told yet: listed until it is.
        if (held == null) {
          await _tellPurged(uuid);
          continue;
        }
        // Joined again since: the listing is of the new membership, which
        // a late `purged` would end.
        await _rememberPurged(uuid, purged: false);
        _toldPurged.remove(uuid);
      }
      // This account's own operation, shared from one of its devices: never
      // a membership, whatever a listing says.
      if (held?.role == 'owner') continue;
      final sharing = operation['sharing'];
      // A change to this device's own row heard in the room, which LoFi has
      // not taken yet, stands over LoFi's older word until it has (§6.6).
      final deviceTag = db.recordMaker?.call()?.deviceTag;
      final ahead = deviceTag != null && await shared.memberDirty(uuid, deviceTag);
      await shared.put(
        SharedOperationsCompanion(
          uuid: Value(uuid),
          role: const Value('member'),
          level: ahead ? const Value.absent() : Value(_text(permission['level'])),
          status: ahead ? const Value.absent() : Value(_text(permission['status'])),
          removed: ahead ? const Value.absent() : Value(permission['removed'] == true),
          state: Value((sharing is Map ? _text(sharing['state']) : null) ?? held?.state ?? 'shared'),
          ownerTag: sharing is Map ? Value(_text(sharing['ownerTag'])) : const Value.absent(),
          ownerCall: sharing is Map ? Value(_text(sharing['ownerCall'])) : const Value.absent(),
          learnedFrom: const Value('lofi'),
          unknownToLofiSinceMillis: const Value(null),
        ),
      );
      // Read and written in one step: an answer to the offer made while the
      // listing was on its way must not be written over.
      await db.transaction(() async {
        final stored = (await shared.get(uuid))?.copy;
        final copy = _copyState(entry['copy'], stored);
        if (copy != stored) await shared.patch(uuid, SharedOperationsCompanion(copy: Value(copy)));
      });
      final member = entry['member'];
      if (member is Map) await shared.takeMembers(uuid, [member.cast<String, dynamic>()]);
      final channel = _text(operation['pushChannel']);
      if (channel != null && channel.isNotEmpty) {
        _listedChannels[uuid] = channel;
      } else {
        _listedChannels.remove(uuid);
      }
    }
    for (final uuid in purged.difference(listed)) {
      await _rememberPurged(uuid, purged: false);
    }
    _refreshDue = false;
    _lastRefresh = realNowUtc();
    for (final row in await shared.all()) {
      if (row.role == 'owner') _membersDue.add(row.uuid);
    }
  }

  static String? _text(Object? value) => value is String ? value : null;

  /// LoFi's `copy` (§4.6) as `SharedOperations` keeps it. An offer the
  /// operator declined on this device stays declined, and one taken stays
  /// taken against a listing LoFi made before it heard so.
  static String? _copyState(Object? copy, String? held) {
    if (copy is Map) return 'taken';
    if (copy == 'eligible') return held == 'declined' || held == 'taken' ? held : 'eligible';
    return null;
  }

  /// Gives each operation shared from this device's account an owner row
  /// where it has none: the record reached this device by account sync or
  /// from a peer, from another of the owner's devices. Its code comes from
  /// LoFi next ([_sendSharing]). On the membership refresh's cadence, not
  /// every pass: it reads every operation's blob.
  Future<void> _adoptOwnShares() async {
    final accountTag = db.recordMaker?.call()?.accountTag;
    if (accountTag == null) return;
    final found = await db
        .customSelect(
          // Behind a CASE, never beside an AND: SQLite may evaluate either
          // side first, and `json_extract` on a malformed blob raises, which
          // would stop every adoption on one unreadable operation.
          "SELECT uuid, json_extract(sharing, '\$.ownerCall') AS owner_call FROM ("
          "SELECT uuid, CASE WHEN json_valid(data) THEN json_extract(data, '\$.sharing') END AS sharing FROM operations "
          'WHERE deleted = 0 AND uuid NOT IN (SELECT uuid FROM shared_operations)'
          ") WHERE json_valid(sharing) AND json_extract(sharing, '\$.ownerTag') = ? AND json_extract(sharing, '\$.state') = 'shared'",
          variables: [Variable.withString(accountTag)],
          readsFrom: {db.operations, db.sharedOperations},
        )
        .get();
    for (final row in found) {
      final uuid = row.read<String>('uuid');
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: uuid,
          role: 'owner',
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: Value(accountTag),
          ownerCall: Value(row.readNullable<String>('owner_call')),
        ),
      );
      _membersDue.add(uuid);
    }
  }

  /// Carries up the sharing change this device made to [row]'s operation, or
  /// reads its code from LoFi. LoFi may answer with another code than the
  /// one sent, when another live sharing holds it (§5.1), or than the one
  /// held, after a rotation on another of the owner's devices, and this
  /// device takes it. A sharing LoFi says has ended stops here: no change
  /// made after an end counts (§4.4). One LoFi holds no code for, because
  /// the device that minted it was lost before syncing, gets a new one
  /// here, as a rotation (§4.4), or as a start where LoFi holds no sharing.
  /// A refusal throws, so the row backs off and a lasting one is reported.
  /// Returns whether the sharing is still live.
  Future<bool> _sendSharing(SharedOperationRow row) async {
    final pending = pendingSharingOf(row);
    final code = row.code;
    final autoAdmit = asQsonMap((await OperationsRepository(db).get(row.uuid))?.data['sharing'])?['autoAdmit'] == 'watch' ? 'watch' : null;
    Future<Map<String, dynamic>> start(PendingSharing pending, String code) =>
        transport(Hooks.syncTransportStartSharing, {'uuid': row.uuid, 'code': code, 'autoAdmit': autoAdmit, 'at': pending.at});
    Future<Map<String, dynamic>> setAutoAdmit(int at) => transport(Hooks.syncTransportSetAutoAdmit, {'uuid': row.uuid, 'autoAdmit': autoAdmit, 'at': at});
    final Map<String, dynamic> response;
    if (pending?.call == 'autoAdmit') {
      // Needs no code: LoFi returns the one it holds. Where LoFi holds no
      // sharing, this device starts it, auto-admit and all, under a new
      // code when it holds none: the start that made it was lost.
      final set = await setAutoAdmit(pending!.at);
      response = set['code'] == 'not_shared' ? await start(pending, code ?? mintJoinCode()) : set;
    } else if (pending == null || code == null) {
      response = await transport(Hooks.syncTransportGetSharing, {'uuid': row.uuid, 'own': true});
    } else {
      final sent = pending.call == 'rotate'
          ? await transport(Hooks.syncTransportRotateJoinCode, {'uuid': row.uuid, 'code': code, 'at': pending.at})
          : await start(pending, code);
      // A start another device made has not reached LoFi: this one starts it.
      final taken = sent['code'] == 'not_shared' ? await start(pending, code) : sent;
      // The switch goes up under its own stamp, later than the start's or
      // the rotation's: under theirs, a change made since on another of the
      // owner's devices would win over it.
      final autoAdmitAt = pending.autoAdmitAt;
      response = autoAdmitAt != null && taken['error'] == null ? await setAutoAdmit(autoAdmitAt) : taken;
    }
    final sharing = response['sharing'];
    if (response['code'] == 'ended' || (sharing is Map && sharing['state'] == 'ended')) {
      await shared.patch(row.uuid, const SharedOperationsCompanion(state: Value('ended'), pendingSharing: Value(null)));
      return false;
    }
    if (response['error'] != null) {
      // A 404 is an operation LoFi does not hold yet, which account sync
      // uploads; the backoff brings the sharing round again.
      throw StateError('sharing of ${row.uuid} not taken: ${response['error']} (${response['error_status']})');
    }
    final taken = response['code'];
    if (sharing is Map && sharing['ownerCall'] is String) {
      await shared.patch(row.uuid, SharedOperationsCompanion(ownerCall: Value(sharing['ownerCall'] as String)));
    }
    // Only while the row still holds what went up: a code rotated here while
    // the call was out is the newer one, and is still to be carried.
    final sent = row.pendingSharing;
    await (db.update(db.sharedOperations)..where(
          (s) =>
              s.uuid.equals(row.uuid) &
              (code == null ? s.code.isNull() : s.code.equals(code)) &
              (sent == null ? s.pendingSharing.isNull() : s.pendingSharing.equals(sent)),
        ))
        .write(
          taken is String && taken.isNotEmpty
              ? SharedOperationsCompanion(code: Value(taken), pendingSharing: const Value(null))
              : SharedOperationsCompanion(
                  code: Value(mintJoinCode()),
                  pendingSharing: Value(encodePendingSharing((call: sharing is Map ? 'rotate' : 'start', at: realNowMillis(), autoAdmitAt: null))),
                ),
        );
    return true;
  }

  /// Tells LoFi the owner ended the sharing of [row] here
  /// ([OwnerSharing.end]). A sharing LoFi already holds as ended, or never
  /// held, needs no more; any other refusal throws, so the row backs off and
  /// the end goes up again.
  ///
  /// An end LoFi answers `not_shared` stays to go up again with each
  /// membership refresh until [unconfirmedMembershipLimit] after it was
  /// made: a member admitted in the room may still carry the sharing up as
  /// live, and LoFi take it once the owner's devices upload (§4.4), with no
  /// end to follow it.
  Future<Duration?> _sendEnd(SharedOperationRow row) async {
    final sent = row.pendingSharing!;
    final at = pendingSharingOf(row)!.at;
    final response = await transport(Hooks.syncTransportEndSharing, {'uuid': row.uuid, 'at': at});
    final code = response['code'];
    if (response['error'] != null && code != 'ended' && code != 'not_shared') {
      throw StateError('end of sharing ${row.uuid} not taken: ${response['error']} (${response['error_status']})');
    }
    if (response['error'] != null && code == 'not_shared' && realNowMillis() - at < unconfirmedMembershipLimit.inMilliseconds) {
      _endsNotShared.add(row.uuid);
      return null;
    }
    _endsNotShared.remove(row.uuid);
    await (db.update(
      db.sharedOperations,
    )..where((s) => s.uuid.equals(row.uuid) & s.pendingSharing.equals(sent))).write(const SharedOperationsCompanion(pendingSharing: Value(null)));
    return null;
  }

  /// Whether the record of [row], an owner row still `shared`, says the
  /// sharing ended: an end made on another of the owner's devices reaches
  /// this one in the record, by account sync, and LoFi says nothing more of
  /// it unless asked. Ends the row here when it does, so its code goes off
  /// the air and no room admits anyone, and queues the end to carry up as
  /// well: the device that ended it may never sync again, and LoFi would
  /// then go on admitting members to a sharing its owner ended.
  Future<bool> _endedInRecord(SharedOperationRow row) async {
    final sharing = asQsonMap((await operations.get(row.uuid))?.data['sharing']);
    if (sharing?['state'] != 'ended') return false;
    final endedAt = sharing?['endedAt'];
    final at = (endedAt is String ? DateTime.tryParse(endedAt)?.millisecondsSinceEpoch : null) ?? realNowMillis();
    await (db.update(db.sharedOperations)..where((s) => s.uuid.equals(row.uuid) & s.state.equals('shared'))).write(
      SharedOperationsCompanion(state: const Value('ended'), pendingSharing: Value(encodePendingSharing((call: 'end', at: at, autoAdmitAt: null)))),
    );
    return true;
  }

  /// Carries up the member rows the owner's device changed, or took from a
  /// peer (§6.6): the owner's devices sync no operation round of their own,
  /// so each goes up by itself, and LoFi's answer, its row as it now holds
  /// it, replaces it here. A field LoFi refused is in that answer as LoFi
  /// has it, so nothing refused stays dirty.
  Future<void> _putMembers(String uuid) async {
    for (final row in await shared.unsyncedMembers(uuid)) {
      final deviceTag = row['deviceTag'];
      if (deviceTag is! String) continue;
      final key = '$uuid/$deviceTag';
      final waiting = _quarantined[key];
      if (waiting != null && waiting.isAfter(realNowUtc())) continue;
      final response = await transport(Hooks.syncTransportPutMember, {'uuid': uuid, 'deviceTag': deviceTag, 'member': row});
      if (response['error'] != null) {
        // One row at a time: a device LoFi has not heard of yet
        // (`unknown_device`) is the usual answer, and must not hold the rest
        // back. It waits aside, still dirty, and goes again later.
        _quarantined[key] = realNowUtc().add(refusalQuarantine);
        log?.call('[sync] shared operation $uuid: member row $deviceTag not taken: ${response['error']} (${response['error_status']})');
        continue;
      }
      final member = response['member'];
      if (member is Map) await shared.takeMembers(uuid, [member.cast<String, dynamic>()], sent: [row]);
      final refused = response['refused'];
      if (refused is Map && refused.isNotEmpty) log?.call('[sync] shared operation $uuid: member row $deviceTag refused: $refused');
    }
  }

  /// The join code, on an active manager's device. A refusal is logged and
  /// left for the next refresh, never thrown: it runs in the operation's
  /// own step, whose contact sync it must not back off.
  Future<void> _readManagersCode(String uuid) async {
    final response = await transport(Hooks.syncTransportGetSharing, {'uuid': uuid});
    if (response['error'] != null) {
      log?.call('[sync] shared operation $uuid: code not read: ${response['error']} (${response['error_status']})');
      return;
    }
    final code = response['code'];
    if (code is String && code.isNotEmpty) await shared.patch(uuid, SharedOperationsCompanion(code: Value(code)));
  }

  Future<void> _readMembers(String uuid) async {
    final response = await transport(Hooks.syncTransportListMembers, {'uuid': uuid});
    if (response['error'] != null) {
      log?.call('[sync] shared operation $uuid: member rows refused: ${response['error']} (${response['error_status']})');
      return;
    }
    final members = response['members'];
    if (members is List) await shared.takeMembers(uuid, [for (final row in members.whereType<Map<dynamic, dynamic>>()) row.cast<String, dynamic>()]);
  }

  /// One round of member operation [row]. Returns how soon the next pull is
  /// due, or null when this round sent and asked for nothing.
  ///
  /// It carries up the changes this device made, contact by contact, at any
  /// level and whatever became of the membership: a contact this device
  /// logged reaches LoFi however the membership ended (§6.4), and LoFi,
  /// which judges each change by its level, refuses only changes to what it
  /// already holds, answering with its own copy, which this device takes. It
  /// never carries another device's change (§6.4), except the operation's
  /// record after a 404 ([unknownToLofiKey]), whose refusal leaves the
  /// version held here alone. Member rows go up at every level, and the log
  /// is pulled while the membership is live.
  Future<Duration?> syncOperation(SharedOperationRow row) async {
    final uuid = row.uuid;
    final deviceTag = db.recordMaker?.call()?.deviceTag;
    // No maker: nothing here was written by this device as one, and no
    // account to sync under either.
    if (deviceTag == null) return null;
    final live = row.status == 'active' && !row.removed && row.state == 'shared';
    final level = live && row.level != null && accessLevels.contains(row.level) ? row.level! : 'watch';

    final now = realNowUtc();
    _quarantined.removeWhere((_, until) => !until.isAfter(now));
    var cursors = _cursorsOf(uuid);
    final heldOperation = (await operations.byUuids([uuid])).firstOrNull;
    // The log was cleared under this cursor, by a full resync or a change of
    // account: pulled from where it left off, it would never fill again.
    if (heldOperation == null && cursors.isNotEmpty) {
      cursors = const {};
      await _saveCursors(uuid, cursors);
    }
    final due = !(_pullDue[uuid]?.isAfter(now) ?? false);
    final pull = live && due;
    final carry = cursors[unknownToLofiKey] == true;
    final pendingQsos = await qsos.unsyncedInOperation(uuid, pushBatchSize, changedBy: deviceTag, excluding: _quarantined.keys.toSet());
    final pendingOperations = [
      for (final o in await operations.byUuids([uuid], onlyUnsynced: !carry))
        if (carry || (accessLevels.indexOf(level) >= accessLevels.indexOf('manage') && _changedBy(o.data) == deviceTag)) o,
    ];
    final pendingMembers = await shared.unsyncedMembers(uuid);
    // A record carried after a 404 only rides along with a round that goes
    // anyway: LoFi answers a device with no live grant 404 for good, and a
    // round of its own would go every check period for nothing.
    // Except for a membership that is over: its purge waits on LoFi placing
    // the record (§6.7), and the one round that carries it is answered for
    // good.
    final ending = SharedOperationEnd.endingOf(row) != null;
    final pushes = pendingQsos.isNotEmpty || pendingMembers.isNotEmpty || (pendingOperations.isNotEmpty && (!carry || ending));
    if (!pull && !pushes) return null;

    final sentCursor = cursors['qsoCursor'] as String?;
    final payload = <String, dynamic>{
      if (pendingOperations.isNotEmpty)
        'operations': [
          for (final o in pendingOperations) {...o.data, 'uuid': o.uuid, if (o.deleted) 'deleted': true},
        ],
      if (pendingQsos.isNotEmpty)
        'qsos': [
          for (final q in pendingQsos) {...q.data, 'uuid': q.uuid, 'operation': uuid, if (q.deleted) 'deleted': true},
        ],
      if (pendingMembers.isNotEmpty) 'members': pendingMembers,
      if (device case final device?) 'device': device(),
      'meta': {
        if (pull) 'inboundSync': true,
        if (pull)
          'sync': {
            'qsos': {
              'syncedSinceMillis': cursors['qsoSince'] ?? 0,
              'cursor': ?sentCursor,
              'limit': pullLimit,
              // Its own contacts too: on a fresh install, or after the device
              // signed in again, the operation's log here starts empty.
              'anyClient': true,
            },
          },
      },
    };

    final response = await transport(Hooks.syncTransportSyncSharedOperation, {'uuid': uuid, 'payload': payload});
    if (pendingQsos.isNotEmpty || pendingOperations.isNotEmpty) _lastSent[uuid] = realNowUtc();

    if (response['error'] != null) {
      return _refused(row, response, sentQsos: pendingQsos, sentMembers: pendingMembers, carried: carry && pendingOperations.isNotEmpty);
    }
    if (carry) {
      cursors = {...cursors}..remove(unknownToLofiKey);
      await _saveCursors(uuid, cursors);
    }

    // Another device's contact LoFi refuses is one it holds already, or one
    // its maker may no longer change: there is nothing to carry, and LoFi's
    // copy is taken only where it is the later version or the tie's winner.
    // Its maker's own device settles a refusal of its change; replacing the
    // version held here outright would undo a newer edit that LoFi has yet
    // to hear of from that device.
    final othersQsos = {
      for (final q in pendingQsos)
        if (_changedBy(q.data) != deviceTag) q.uuid,
    };
    await _settleRefusals(uuid, response, 'qsos', [for (final q in pendingQsos) (uuid: q.uuid, stamp: q.updatedAtMillis)], merged: othersQsos);
    final othersOperations = {
      for (final o in pendingOperations)
        if (_changedBy(o.data) != deviceTag) o.uuid,
    };
    await _settleRefusals(uuid, response, 'operations', [
      for (final o in pendingOperations) (uuid: o.uuid, stamp: (o.data['updatedAtMillis'] as num?)?.toInt()),
    ], merged: othersOperations);
    final rejectedQsos = _rejected(response, 'qsos');
    final rejectedOperations = _rejected(response, 'operations');
    await qsos.markSynced([
      for (final q in pendingQsos)
        if (!rejectedQsos.contains(q.uuid) || othersQsos.contains(q.uuid)) q,
    ]);
    await operations.markSynced([
      for (final o in pendingOperations)
        if (!rejectedOperations.contains(o.uuid) || othersOperations.contains(o.uuid)) o,
    ]);
    final members = response['members'];
    if (members is List) {
      await shared.takeMembers(uuid, [for (final m in members.whereType<Map<dynamic, dynamic>>()) m.cast<String, dynamic>()], sent: pendingMembers);
    }

    final inboundOperation = response['operation'];
    if (inboundOperation is Map) await operations.mergeFromSync([inboundOperation.cast<String, dynamic>()]);
    final inboundQsos = (response['qsos'] as List?)?.whereType<Map<dynamic, dynamic>>().map((q) => q.cast<String, dynamic>()).toList() ?? const [];
    final watermark = inboundQsos.isEmpty ? null : await qsos.mergeFromSync(inboundQsos);

    final meta = (response['meta'] as Map?)?.cast<String, dynamic>() ?? const {};
    _readPacing(meta);
    if (response['cooldown'] != null) {
      final until = DateTime.tryParse('${response['cooldown_until']}');
      var wait = until == null ? _loopDelay : until.difference(now);
      if (wait < _loopDelay) wait = _loopDelay;
      if (wait < minimumCooldownWait) wait = minimumCooldownWait;
      _pullDue[uuid] = now.add(wait);
      return wait;
    }
    if (!pull) return null;

    // As account sync's forward pull reads its page (`_processResponseMeta`):
    // after a cursor page the last millisecond may hold records still to
    // come, so the watermark banks one short of it, and never moves back; a
    // cursor the page no longer names is dropped once the page brought
    // records, since LoFi pages by a cursor it is sent and not by the
    // watermark.
    final qsoMeta = (meta['qsos'] as Map?)?.cast<String, dynamic>() ?? const {};
    final updated = {...cursors};
    final latest = watermark?.latestSyncedAtMillis;
    if (latest != null) {
      final candidate = sentCursor != null ? latest - 1 : latest;
      if (candidate > ((cursors['qsoSince'] as num?)?.toInt() ?? 0)) updated['qsoSince'] = candidate;
    }
    final nextCursor = qsoMeta['next_cursor'] ?? qsoMeta['nextCursor'];
    if (nextCursor is String && nextCursor.isNotEmpty) {
      updated['qsoCursor'] = nextCursor;
    } else if (inboundQsos.isNotEmpty || _cursorRefused(response)) {
      updated.remove('qsoCursor');
    }
    if (!_sameCursors(updated, cursors)) await _saveCursors(uuid, updated);

    final left = qsoMeta['records_left'] ?? qsoMeta['recordsLeft'];
    final wait = left is num && left > 0 ? _loopDelay : _checkPeriod;
    _pullDue[uuid] = now.add(wait);
    return wait;
  }

  /// Takes LoFi's copy of each change it refused with one (§4.4): this
  /// device holds what LoFi holds, and nothing stays dirty for good. A
  /// refusal with no copy to take waits out [refusalQuarantine], so it does
  /// not crowd out what can go.
  Future<void> _settleRefusals(
    String operationUuid,
    Map<String, dynamic> response,
    String side,
    List<({String uuid, int? stamp})> sent, {
    Set<String> merged = const {},
  }) async {
    final errors = response['errors'];
    final forSide = errors is Map ? errors[side] : null;
    if (forSide is! Map || sent.isEmpty) return;
    final stamps = {for (final s in sent) s.uuid: s.stamp};
    final copies = <Map<String, dynamic>>[];
    final replacing = <String, int?>{};
    for (final entry in forSide.entries) {
      final uuid = entry.key;
      if (uuid is! String || !stamps.containsKey(uuid)) continue;
      final current = entry.value is List
          ? (entry.value as List).whereType<Map<dynamic, dynamic>>().map((e) => e['current']).whereType<Map<dynamic, dynamic>>().firstOrNull
          : null;
      if (current != null) {
        copies.add({...current.cast<String, dynamic>(), 'uuid': uuid, if (side == 'qsos') 'operation': operationUuid});
        if (!merged.contains(uuid)) replacing[uuid] = stamps[uuid];
      } else if (side == 'qsos' && !merged.contains(uuid)) {
        _quarantined[uuid] = realNowUtc().add(refusalQuarantine);
      }
    }
    log?.call('[sync] shared operation $operationUuid: LoFi refused ${forSide.length} $side; took its copy of ${copies.length}');
    if (copies.isEmpty) return;
    if (side == 'qsos') {
      await qsos.mergeFromSync(copies, replacing: replacing);
    } else {
      await operations.mergeFromSync(copies, replacing: replacing);
    }
  }

  /// A round LoFi answered with a refusal. What it says it took, or keeps as
  /// proposed, is held there either way (§4.4), and is not carried up again,
  /// except the operation's record after a 404 ([unknownToLofiKey]), which
  /// places the rest. Returns when to try again.
  Future<Duration?> _refused(
    SharedOperationRow row,
    Map<String, dynamic> response, {
    required List<Qso> sentQsos,
    required List<Map<String, dynamic>> sentMembers,
    bool carried = false,
  }) async {
    final status = response['error_status'];
    final code = response['code'];
    log?.call('[sync] shared operation ${row.uuid}: round refused: ${response['error']} ($status${code == null ? '' : ', $code'})');
    final heldQsos = {..._listed(response['taken'], 'qsos'), ..._listed(response['proposed'], 'qsos')};
    final heldMembers = {..._listed(response['taken'], 'members'), ..._listed(response['proposed'], 'members')};
    await qsos.markSynced([
      for (final q in sentQsos)
        if (heldQsos.contains(q.uuid)) q,
    ]);
    await shared.takeMembers(row.uuid, [
      for (final m in sentMembers)
        if (heldMembers.contains(m['deviceTag'])) m,
    ], sent: sentMembers);
    if (status == 410 && code == 'deleted') {
      // Nothing else it carries is wanted any more (§4.4): a change to a
      // contact LoFi held died with the log, and a contact it refuses as
      // unreadable could never be stored anywhere, and goes with the purge
      // (§6.7). Neither is carried again.
      await qsos.markSynced([
        for (final q in sentQsos)
          if (q.data['syncedAtMillis'] != null) q,
      ]);
      final rejected = _rejected(response, 'qsos');
      _unreadable.addAll([
        for (final q in sentQsos)
          if (rejected.contains(q.uuid) && q.data['syncedAtMillis'] == null) q.uuid,
      ]);
      final cursors = _cursorsOf(row.uuid);
      if (cursors.containsKey(unknownToLofiKey)) await _saveCursors(row.uuid, {...cursors}..remove(unknownToLofiKey));
      // Its owner deleted it: the membership ends as for an ended sharing,
      // with no copy (§6.3). Removing it from this device is §6.7's.
      await shared.patch(row.uuid, const SharedOperationsCompanion(state: Value('ended'), copy: Value(null)));
      return null;
    }
    if (status == 404) {
      final since = row.unknownToLofiSinceMillis;
      if (row.learnedFrom == 'peer' && row.state == 'shared' && since != null && realNowMillis() - since >= unconfirmedMembershipLimit.inMilliseconds) {
        // LoFi never heard of a membership learned in the room (§6.3): it
        // ends, as for an ended sharing, and this device still carries up
        // what LoFi lacks. A listing that names it later brings it back.
        await shared.patch(row.uuid, const SharedOperationsCompanion(state: Value('ended'), copy: Value(null)));
      }
      // A device with no live grant there is answered 404 for good, with
      // what LoFi did with the round under `proposed` (§4.4): the record it
      // carried is held there now, as the operation LoFi already had or as
      // one proposed to its owner, and is not carried again. So is one
      // carried for a membership that is over, whose rounds would otherwise
      // go every check period for nothing.
      final cursors = _cursorsOf(row.uuid);
      if (carried && (response['proposed'] is Map || SharedOperationEnd.endingOf(row) != null)) {
        await _saveCursors(row.uuid, {...cursors}..remove(unknownToLofiKey));
        _pullDue[row.uuid] = realNowUtc().add(_checkPeriod);
        return _checkPeriod;
      }
      // The first 404 is answered at once, with the record LoFi needs to
      // place what the round carries.
      if (cursors[unknownToLofiKey] != true) {
        await _saveCursors(row.uuid, {...cursors, unknownToLofiKey: true});
        _pullDue[row.uuid] = realNowUtc();
        return _loopDelay;
      }
    }
    // LoFi's word on this device's membership may have moved since the
    // listing it was read from.
    if (status == 403) _refreshDue = true;
    _pullDue[row.uuid] = realNowUtc().add(_checkPeriod);
    return _checkPeriod;
  }

  static Set<String> _listed(Object? block, String key) {
    final list = block is Map ? block[key] : null;
    return list is List ? list.whereType<String>().toSet() : const {};
  }

  static String? _changedBy(Map<String, dynamic> data) {
    final by = data['changedBy'];
    return by is Map ? _text(by['dev']) : null;
  }

  /// The owner's plan paces every member's rounds (§6.3): the same flags,
  /// under the same names, as account sync reads.
  void _readPacing(Map<String, dynamic> meta) {
    final flags = (meta['flags'] as Map?)?.cast<String, dynamic>() ?? const {};
    int? knob(String camel, String snake) {
      final value = meta[camel] ?? meta[snake] ?? flags[snake];
      return value is num ? value.toInt() : (value is String ? int.tryParse(value) : null);
    }

    final loopDelay = knob('suggestedSyncLoopDelay', 'suggested_sync_loop_delay');
    if (loopDelay != null && loopDelay >= 0) _loopDelay = Duration(milliseconds: loopDelay);
    final checkPeriod = knob('suggestedSyncCheckPeriod', 'suggested_sync_check_period');
    if (checkPeriod != null && checkPeriod > 0) _checkPeriod = Duration(milliseconds: checkPeriod);
    if (flags.isNotEmpty) _realtimeSync = flags['realtime_sync'] == true || flags['realtime_sync'] == 'true';
  }

  /// Hands the channels on whenever the set changes: the listed channel of
  /// each membership LoFi lets through, and for the owner's devices the
  /// channel each shared operation's record names.
  Future<void> _publishChannels(List<SharedOperationRow> rows) async {
    final channels = <String, String>{};
    for (final row in rows) {
      if (row.state != 'shared') continue;
      if (row.role == 'member') {
        if (row.status != 'active' || row.removed) continue;
        final listed = _listedChannels[row.uuid];
        if (listed != null) {
          channels[row.uuid] = listed;
          continue;
        }
      }
      final operation = (await operations.byUuids([row.uuid])).firstOrNull;
      final channel = operation?.data['push_channel'];
      if (channel is String && channel.isNotEmpty) channels[row.uuid] = channel;
    }
    if (_channels case final held? when _sameChannels(channels, held)) return;
    _channels = channels;
    onChannels?.call(channels);
  }

  static bool _sameChannels(Map<String, String> a, Map<String, String> b) => a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

  static bool _sameCursors(Map<String, dynamic> a, Map<String, dynamic> b) => a.length == b.length && a.entries.every((e) => b[e.key] == e.value);

  Map<String, dynamic> _cursorsOf(String uuid) {
    final all = settings.state[stateKey];
    final mine = all is Map ? all[uuid] : null;
    return mine is Map ? mine.cast<String, dynamic>() : const {};
  }

  /// Read and written in one step, as every writer of the sync state does:
  /// the account's keys beside these must come through untouched.
  Future<void> _saveCursors(String uuid, Map<String, dynamic> cursors) {
    final state = settings.state;
    final all = state[stateKey];
    return settings.setState({
      ...state,
      stateKey: {if (all is Map) ...all.cast<String, dynamic>(), uuid: cursors},
    });
  }
}

/// Which records of [side] LoFi refused, by uuid.
Set<String> _rejected(Map<String, dynamic> response, String side) {
  final errors = response['errors'];
  final forSide = errors is Map ? errors[side] : null;
  if (forSide is! Map) return const {};
  return {
    for (final key in forSide.keys)
      if (key is String && key != 'pagination' && key != '_malformed') key,
  };
}

bool _cursorRefused(Map<String, dynamic> response) {
  final errors = response['errors'];
  final forSide = errors is Map ? errors['qsos'] : null;
  final pagination = forSide is Map ? forSide['pagination'] : null;
  return pagination is Map && pagination['cursor'] != null;
}
