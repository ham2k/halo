// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A membership's end on this device (shared-operations.md §6.7): the copy
// offer, and the purge once LoFi holds everything this device owes it.

part of 'shared_operation_sync.dart';

/// A shared operation whose membership ended on this device: its [uuid], its
/// [title] when it has one, [why]: `ended`, `removed` or `left`, and, once
/// purged, the contacts logged here LoFi never took ([lost]): gone with the
/// purge, which the operator is told of.
typedef SharedOperationEnding = ({String uuid, String? title, String why, List<String> lost});

extension SharedOperationEnd on SharedOperationSync {
  /// Why member row [row]'s membership is over, or null while it stands. A
  /// removal outranks an end: a removed device is offered no copy. A device
  /// whose request was pending or declined when the sharing ended never held
  /// the log: its row goes, and nothing is said of it.
  static String? endingOf(SharedOperationRow row) {
    if (row.role != 'member') return null;
    if (row.removed) return 'removed';
    if (row.status == 'left') return 'left';
    if (row.state == 'ended') return 'ended';
    return null;
  }

  /// The refusals of a copy that asking again cannot change (§4.6): a
  /// device LoFi offers none, and a log its owner deleted. Each counts as
  /// the copy declined, so the purge goes on. `no_account` is not one: the
  /// operator can sign in and ask again, and declining would purge the
  /// contacts they wanted to keep.
  static const lastingCopyRefusals = {'not_eligible', 'deleted'};

  /// Takes the copy LoFi offers of ended operation [uuid] (§4.6), into this
  /// account; the copy arrives through account sync. Returns LoFi's refusal
  /// code, or null once it is taken.
  Future<String?> takeCopy(String uuid) async {
    final response = await transport(Hooks.syncTransportCopySharedOperation, {'uuid': uuid});
    if (response['error'] != null) {
      final code = '${response['code'] ?? 'unexpected'}';
      log?.call('[sync] shared operation $uuid: copy refused: ${response['error']} ($code)');
      if (lastingCopyRefusals.contains(code)) await declineCopy(uuid);
      return code;
    }
    await shared.patch(uuid, const SharedOperationsCompanion(copy: Value('taken')));
    notifyChanged();
    return null;
  }

  /// The operator wants no copy of ended operation [uuid].
  Future<void> declineCopy(String uuid) async {
    await shared.patch(uuid, const SharedOperationsCompanion(copy: Value('declined')));
    notifyChanged();
  }

  /// After [row]'s round: offers the copy, or purges the operation, once
  /// its membership is over and this device owes LoFi nothing (§6.7).
  Future<void> _settleEnding(SharedOperationRow row) async {
    if (!(endingsEnabled?.call() ?? true)) return;
    final current = await shared.get(row.uuid);
    if (current == null) return;
    final why = endingOf(current);
    if (why == null) return;
    final deviceTag = db.recordMaker?.call()?.deviceTag;
    if (deviceTag == null || await _owesLofi(current, deviceTag)) return;
    final record = (await operations.byUuids([row.uuid])).firstOrNull;
    final ending = (uuid: row.uuid, title: record == null ? null : shareTitleOf(record), why: why, lost: const <String>[]);
    if (why == 'ended' && current.copy == 'eligible') {
      if (_offered.add(row.uuid)) onCopyOffer?.call(ending);
      return;
    }
    if (isOpen?.call(row.uuid) ?? false) {
      _waitingOnClose.add(row.uuid);
      return;
    }
    await _purge(ending, quiet: current.status == 'pending' || current.status == 'declined');
  }

  /// Whether a purge of operation [uuid] waits on a view to close.
  @visibleForTesting
  bool waitsOnClose(String uuid) => _waitingOnClose.contains(uuid);

  /// Whether this device still holds something LoFi lacks (§6.4): a
  /// contact it has to carry up, a member row heard in the room, such as
  /// this device's own removal, or, after a 404, the operation record that
  /// places the rest. Once the sharing ended LoFi takes no row change
  /// (§4.4), so none is owed. A contact LoFi never held is owed however
  /// often it was refused, but one LoFi refused as unreadable after a 410
  /// could never be stored anywhere, and goes with the purge. A change to a
  /// contact LoFi holds that it refused with nothing to give back costs
  /// only that change (§6.4): it waits out its quarantine, and is not owed.
  Future<bool> _owesLofi(SharedOperationRow row, String deviceTag) async {
    if (_cursorsOf(row.uuid)[SharedOperationSync.unknownToLofiKey] == true) return true;
    if (row.state != 'ended' && (await shared.unsyncedMembers(row.uuid)).isNotEmpty) return true;
    if ((await qsos.neverHeldInOperation(row.uuid)).any((uuid) => !_unreadable.contains(uuid))) return true;
    _quarantined.removeWhere((_, until) => !until.isAfter(realNowUtc()));
    final pending = await qsos.unsyncedInOperation(row.uuid, 1, changedBy: deviceTag, excluding: {..._quarantined.keys, ..._unreadable});
    return pending.isNotEmpty;
  }

  /// Removes operation [ending] from this device: its contacts, its record
  /// and import files, its peer cursors and events, its member rows and its
  /// `SharedOperations` row. A local removal, never a tombstone: nothing of
  /// it syncs, since the log is still its owner's. Then LoFi is told, and
  /// [onPurged] hears of it, with the contacts lost, unless [quiet]: then
  /// [onError] hears of any lost, as nobody else will.
  Future<void> _purge(SharedOperationEnding ending, {required bool quiet}) async {
    final uuid = ending.uuid;
    final dropped = await qsos.neverHeldInOperation(uuid);
    if (dropped.isNotEmpty && quiet) {
      onError?.call(
        StateError('purged ${dropped.length} contact(s) of $uuid LoFi never took: ${dropped.join(', ')}'),
        StackTrace.current,
        context: 'sync:shared purge',
      );
    }
    await _rememberPurged(uuid, purged: true);
    await db.transaction(() async {
      await qsos.hardDeleteAllForOperation(uuid);
      await operations.hardDeleteOperation(uuid);
      await (db.delete(db.importFiles)..where((f) => f.operation.equals(uuid))).go();
      await (db.delete(db.peerEvents)..where((e) => e.operationUuid.equals(uuid))).go();
      await (db.delete(db.peerCursors)..where((c) => c.operationUuid.equals(uuid))).go();
      await shared.remove(uuid);
    });
    operations.onChange?.call();
    _offered.remove(uuid);
    _pullDue.remove(uuid);
    _unreadable.removeAll(dropped);
    log?.call('[sync] shared operation $uuid: purged (${ending.why})');
    if (!quiet) onPurged?.call((uuid: uuid, title: ending.title, why: ending.why, lost: dropped));
    await _tellPurged(uuid);
  }

  /// Says to LoFi that this device purged [uuid], which ends its listing.
  /// Once a launch: a failure, refused or thrown, is tried again by the
  /// next listing that still names it, and never stops the listing.
  Future<void> _tellPurged(String uuid) async {
    if (!_toldPurged.add(uuid)) return;
    try {
      final response = await transport(Hooks.syncTransportLeaveSharedOperation, {'uuid': uuid, 'purged': true});
      if (response['error'] == null) return;
      log?.call('[sync] shared operation $uuid: purge not told: ${response['error']} (${response['error_status']})');
    } catch (e) {
      log?.call('[sync] shared operation $uuid: purge not told: $e');
    }
    _toldPurged.remove(uuid);
  }

  /// The uuids this device purged, kept until LoFi stops listing them, so a
  /// listing taken before LoFi heard of the purge never brings one back.
  Set<String> get _purged {
    final held = settings.state[SharedOperationSync.purgedKey];
    return held is List ? {...held.whereType<String>()} : {};
  }

  Future<void> _rememberPurged(String uuid, {required bool purged}) {
    final state = settings.state;
    final cursors = state[SharedOperationSync.stateKey];
    final held = _purged;
    if (purged) {
      held.add(uuid);
    } else {
      held.remove(uuid);
    }
    return settings.setState({
      ...state,
      // A purged operation's cursors would start its log mid-way, were it
      // ever shared with this device again.
      if (purged && cursors is Map) SharedOperationSync.stateKey: {...cursors.cast<String, dynamic>()}..remove(uuid),
      SharedOperationSync.purgedKey: held.toList(),
    });
  }
}
