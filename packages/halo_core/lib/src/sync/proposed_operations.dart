// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What members' devices carried up for one of this account's shared
// operations while LoFi could not attach it, waiting on one of the owner's
// devices to confirm it by uploading the operation
// (docs/design/shared-operations.md §4.4, §6.4).

import '../models/qson_values.dart';
import '../repo/operations_repository.dart';

/// One entry of account sync's `proposed_operations`: an operation of this
/// account that members' devices kept while the owner's were away, and how
/// much of it waits.
typedef ProposedOperation = ({String uuid, String? title, String? stationCall, int qsos, int members});

/// Confirms or asks about each operation account sync says is proposed,
/// once per launch: LoFi lists one on every round until it is confirmed, and
/// what it cannot take yet waits for the next upload, so answering every
/// round would upload the operation, or ask the operator, every few seconds.
class ProposedOperations {
  ProposedOperations({required this.operations, required this.onAsk});

  final OperationsRepository operations;

  /// Called for an operation this device does not hold, whose confirmation
  /// is its operator's to make: the record it would upload comes from the
  /// members' devices. Not again until the next launch.
  final void Function(ProposedOperation proposed) onAsk;

  final _answered = <String>{};

  /// Reads account sync's `proposed_operations` [entries]. An operation this
  /// device holds is confirmed without asking, by uploading it again: the
  /// log is the owner's already, and what waits is only what this device
  /// lacks. So is one LoFi holds, once account sync has brought it. One it
  /// holds deleted is neither confirmed nor asked about: LoFi confirms
  /// nothing into a deleted log, and its operator deleted it.
  Future<void> take(Object? entries) async {
    if (entries is! List) return;
    for (final entry in entries.whereType<Map<dynamic, dynamic>>()) {
      final uuid = asQsonString(entry['uuid']);
      if (uuid == null || uuid.isEmpty || !_answered.add(uuid)) continue;
      final bool held;
      try {
        held = await operations.get(uuid) != null;
        if (held) await operations.markForUpload(uuid);
      } catch (_) {
        // Left claimed, a failure here would leave it unconfirmed and unasked
        // until the next launch, while LoFi lists it every round.
        _answered.remove(uuid);
        rethrow;
      }
      if (held) continue;
      // LoFi holds the operation itself: account sync's pull brings it here,
      // and a round after that confirms it without asking.
      if (entry['held'] == true) {
        _answered.remove(uuid);
        continue;
      }
      onAsk((
        uuid: uuid,
        title: asQsonString(entry['title']),
        stationCall: asQsonString(entry['stationCall']),
        qsos: asQsonNum(entry['qsos'])?.toInt() ?? 0,
        members: asQsonNum(entry['members'])?.toInt() ?? 0,
      ));
    }
  }

  /// Asks about [uuid] again on account sync's next round: what members
  /// kept could not be read, so the operator has not seen it to decline it.
  void askAgain(String uuid) => _answered.remove(uuid);

  /// Takes the operation record LoFi's `GET proposed_operations/:uuid`
  /// [proposal] carries, to be uploaded by account sync's next round, which
  /// confirms everything waiting with it. Whether it will go up: a proposal
  /// of contacts alone has no record to upload, and waits for one.
  Future<bool> accept(Map<String, dynamic> proposal) async {
    final record = asQsonMap(proposal['operation']);
    final uuid = asQsonString(proposal['uuid']);
    if (record == null || uuid == null) return false;
    await operations.mergeFromPeer([
      {...record, 'uuid': uuid},
    ]);
    // The merge skips a record this device took meanwhile, from the pull or
    // a peer, stored clean; the upload is the confirmation all the same.
    return operations.markForUpload(uuid);
  }
}
