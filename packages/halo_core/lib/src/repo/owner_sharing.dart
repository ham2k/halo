// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The owner's device starting a sharing and rotating its join code
// (docs/design/shared-operations.md §3, §5.1), with or without internet. The
// change takes effect here at once: the operation record carries `sharing`,
// this device holds an owner row with the code, and the code goes on the air.
// LoFi hears of it later, from `SharedOperationSync`, which reads the
// `pendingSharing` left on the row.

import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;

import '../app_clock.dart';
import '../db/database.dart';
import '../models/models.dart';
import '../models/qson_values.dart';
import '../peer/peer_protocol.dart';
import 'operations_repository.dart';
import 'shared_operations_repository.dart';

/// Crockford's base32: the digits and the capital letters but I, L, O and U
/// (§5.1).
const joinCodeAlphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';

/// A fresh six-character join code.
String mintJoinCode([Random? random]) {
  final source = random ?? Random.secure();
  return String.fromCharCodes([for (var i = 0; i < 6; i++) joinCodeAlphabet.codeUnitAt(source.nextInt(joinCodeAlphabet.length))]);
}

/// [typed] as a join code, or null when it is not one: case, spaces and
/// hyphens aside, O read as 0 and I or L as 1 (§5.1), as LoFi reads it.
String? normalizeJoinCode(String typed) {
  final code = typed.toUpperCase().replaceAll(RegExp('[ \t-]'), '').replaceAll('O', '0').replaceAll(RegExp('[IL]'), '1');
  if (code.length != 6) return null;
  for (final unit in code.codeUnits) {
    if (!joinCodeAlphabet.contains(String.fromCharCode(unit))) return null;
  }
  return code;
}

/// The sharing call a `pendingSharing` holds (`start`, `rotate`, `end`, or
/// `autoAdmit` alone), and when it was made; and when auto-admit was last
/// turned on or off here, while a rotation waits to go up beside it.
typedef PendingSharing = ({String call, int at, int? autoAdmitAt});

/// [row]'s `pendingSharing`, or null when LoFi holds what this device did.
PendingSharing? pendingSharingOf(SharedOperationRow row) {
  final raw = row.pendingSharing;
  if (raw == null) return null;
  try {
    final decoded = jsonDecode(raw);
    if (decoded is! Map) return null;
    final (call, at, autoAdmitAt) = (decoded['call'], decoded['at'], decoded['autoAdmitAt']);
    return call is String && at is int ? (call: call, at: at, autoAdmitAt: autoAdmitAt is int ? autoAdmitAt : null) : null;
  } on FormatException {
    return null;
  }
}

/// [pending] as `pendingSharing` holds it.
String encodePendingSharing(PendingSharing pending) => jsonEncode({'call': pending.call, 'at': pending.at, 'autoAdmitAt': ?pending.autoAdmitAt});

class OwnerSharing {
  OwnerSharing({required this.operations, required this.shared, this.random});

  final OperationsRepository operations;
  final SharedOperationsRepository shared;

  /// Where codes come from; [Random.secure] when null.
  final Random? random;

  /// Starts sharing operation [uuid] from this device, the owner's, signed
  /// in to the account [ownerTag] stands for, and returns its join code. An
  /// operation already shared, from here or from another of the owner's
  /// devices, keeps its sharing: this device takes an owner row for it and
  /// answers with the code it holds, null until LoFi gives it one
  /// (`SharedOperationSync`). Starting again would mint a code that LoFi
  /// takes as a rotation, ending the one the other device shows. One whose
  /// sharing ended, or another account's, cannot be shared (§3), and throws
  /// a [StateError].
  ///
  /// The stamps are real time, not the app clock: `at` and `since` reach
  /// LoFi, which keeps the later of two changes by them.
  Future<String?> start(String uuid, {required String ownerTag, String? ownerCall}) => operations.db.transaction(() async {
    final row = await shared.get(uuid);
    if (row != null && row.role != 'owner') throw StateError('operation $uuid is held here as a member');
    if (row != null && row.state != 'shared') throw StateError('the sharing of operation $uuid ended');
    if (row != null) return row.code;
    final operation = await operations.get(uuid);
    if (operation == null) throw StateError('no operation $uuid');
    final held = asQsonMap(operation.data['sharing']);
    if (held != null) {
      if (held['ownerTag'] != ownerTag) throw StateError("operation $uuid is another account's");
      if (held['state'] != 'shared') throw StateError('the sharing of operation $uuid ended');
      await shared.put(
        SharedOperationsCompanion.insert(
          uuid: uuid,
          role: 'owner',
          state: 'shared',
          learnedFrom: 'lofi',
          ownerTag: Value(ownerTag),
          ownerCall: Value(asQsonString(held['ownerCall'])),
        ),
      );
      return null;
    }
    final at = realNowMillis();
    final code = mintJoinCode(random);
    await operations.saveData(
      Operation(
        uuid: uuid,
        data: {
          ...operation.data,
          'sharing': {
            'state': 'shared',
            'since': DateTime.fromMillisecondsSinceEpoch(at, isUtc: true).toIso8601String(),
            'endedAt': null,
            'ownerCall': ownerCall,
            'ownerTag': ownerTag,
            'autoAdmit': null,
          },
        },
      ),
      followRefs: false,
      lifecycleOnly: true,
    );
    await shared.put(
      SharedOperationsCompanion.insert(
        uuid: uuid,
        role: 'owner',
        state: 'shared',
        learnedFrom: 'lofi',
        ownerTag: Value(ownerTag),
        ownerCall: Value(ownerCall),
        code: Value(code),
        pendingSharing: Value(encodePendingSharing((call: 'start', at: at, autoAdmitAt: null))),
      ),
    );
    return code;
  });

  /// A new join code for operation [uuid], shared from this account: the
  /// old one stops admitting at once (§5.1). Returns the new code. A start
  /// LoFi has not taken yet goes up as a start with the new code.
  Future<String> rotate(String uuid) => operations.db.transaction(() async {
    final row = await shared.get(uuid);
    if (row == null || row.role != 'owner' || row.state != 'shared') throw StateError('operation $uuid is not shared from this account');
    final code = mintJoinCode(random);
    final pending = pendingSharingOf(row);
    final next = pending?.call == 'start'
        ? (call: 'start', at: realNowMillis(), autoAdmitAt: null)
        : (call: 'rotate', at: realNowMillis(), autoAdmitAt: pending?.call == 'autoAdmit' ? pending!.at : pending?.autoAdmitAt);
    await shared.patch(uuid, SharedOperationsCompanion(code: Value(code), pendingSharing: Value(encodePendingSharing(next))));
    return code;
  });

  /// Ends the sharing of operation [uuid], shared from this account (§3):
  /// terminal, and at once here. The record's `sharing` turns `ended`, which
  /// reaches the owner's other devices, the code goes off the air, and LoFi
  /// hears of it with the next sync, which tells every member device. A
  /// start LoFi never took ends here all the same, and LoFi, answering
  /// `not_shared`, never hears of it.
  Future<void> end(String uuid) => operations.db.transaction(() async {
    final row = await shared.get(uuid);
    if (row == null || row.role != 'owner' || row.state != 'shared') throw StateError('operation $uuid is not shared from this account');
    final operation = await operations.get(uuid);
    final sharing = asQsonMap(operation?.data['sharing']);
    if (operation == null || sharing == null) throw StateError('operation $uuid holds no sharing');
    final at = realNowMillis();
    await operations.saveData(
      Operation(
        uuid: uuid,
        data: {
          ...operation.data,
          'sharing': {...sharing, 'state': 'ended', 'endedAt': DateTime.fromMillisecondsSinceEpoch(at, isUtc: true).toIso8601String()},
        },
      ),
      followRefs: false,
      lifecycleOnly: true,
    );
    await shared.patch(
      uuid,
      SharedOperationsCompanion(state: const Value('ended'), pendingSharing: Value(encodePendingSharing((call: 'end', at: at, autoAdmitAt: null)))),
    );
  });

  /// Turns auto-admit on or off for operation [uuid], shared from this
  /// account (§4.2): while on, a device holding the join code is let in as a
  /// viewer without asking. Takes effect here at once, in the record's
  /// `sharing`, which reaches the owner's other devices and the managers' in
  /// the room; LoFi hears of it with the next sync, beside a start or a
  /// rotation still waiting to go up, or by itself, under its own stamp.
  /// Turned on, it admits the requests waiting here as viewers, as LoFi
  /// does (§4.4), so nobody who asked before the switch waits behind someone
  /// who asked after it, internet or not.
  Future<void> setAutoAdmit(String uuid, {required bool on}) => operations.db.transaction(() async {
    final row = await shared.get(uuid);
    if (row == null || row.role != 'owner' || row.state != 'shared') throw StateError('operation $uuid is not shared from this account');
    final operation = await operations.get(uuid);
    final sharing = asQsonMap(operation?.data['sharing']);
    if (operation == null || sharing == null) throw StateError('operation $uuid holds no sharing');
    await operations.saveData(
      Operation(
        uuid: uuid,
        data: {
          ...operation.data,
          'sharing': {...sharing, 'autoAdmit': on ? 'watch' : null},
        },
      ),
      followRefs: false,
      lifecycleOnly: true,
    );
    final at = realNowMillis();
    final pending = pendingSharingOf(row);
    final PendingSharing next = switch (pending?.call) {
      'start' || 'rotate' => (call: pending!.call, at: pending.at, autoAdmitAt: at),
      _ => (call: 'autoAdmit', at: at, autoAdmitAt: null),
    };
    await shared.patch(uuid, SharedOperationsCompanion(pendingSharing: Value(encodePendingSharing(next))));
    final maker = operations.db.recordMaker?.call();
    if (!on || maker == null) return;
    for (final member in await shared.members(uuid)) {
      final deviceTag = member['deviceTag'];
      if (member['status'] != 'pending' || member['removed'] == true || deviceTag is! String) continue;
      await shared.decideMember(
        uuid,
        deviceTag,
        {'status': 'active', 'level': 'watch'},
        writer: {'dev': maker.deviceTag, 'level': 'owner', 'acct': maker.accountTag},
      );
    }
  });
}

/// The join code operation [uuid] puts on the air from this device, or null
/// when it puts none: only while the operation is shared and this device is
/// the owner's or an active manager's holding the code (§5.2).
Future<PeerShare?> shareOnAir(HaLoDatabase db, String uuid) async {
  final row = await SharedOperationsRepository(db).get(uuid);
  if (row == null || row.state != 'shared') return null;
  final code = row.code;
  if (code == null || code.isEmpty) return null;
  if (row.role != 'owner' && !isActiveManager(row)) return null;
  final operation = await OperationsRepository(db).get(uuid);
  if (operation == null) return null;
  return PeerShare(
    operationUuid: uuid,
    code: code,
    title: shareTitleOf(operation),
    call: _clipped(row.ownerCall ?? asQsonString(asQsonMap(operation.data['sharing'])?['ownerCall']), 20),
  );
}

/// The title [operation] goes on the air under: its own, the generated one,
/// or its station call, clipped short.
String? shareTitleOf(Operation operation) =>
    _clipped([operation.userTitle, operation.title, operation.stationCall].firstWhere((t) => t.isNotEmpty, orElse: () => ''), 60);

/// Whether [row] is this device's active, unremoved membership at `manage`:
/// a device that may hand the join code out (§5.2).
bool isActiveManager(SharedOperationRow row) => row.role == 'member' && row.level == 'manage' && row.status == 'active' && !row.removed;

/// [text] cut to [max] characters, or null when empty: a beacon goes to
/// every device on the segment several times a minute, and one that no
/// longer fits a datagram is dropped, or refused by the socket.
String? _clipped(String? text, int max) {
  if (text == null || text.isEmpty) return null;
  final characters = text.runes.toList();
  return characters.length <= max ? text : String.fromCharCodes(characters.take(max));
}
