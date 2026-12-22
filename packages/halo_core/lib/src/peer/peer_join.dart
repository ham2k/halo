// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Joining a shared operation over a peer link, on the device asked
// (docs/design/shared-operations.md §5.3): the owner's or a manager's, which
// puts the operation's join code on the air. It files the request as the
// joining device's own member row, admits it at once while auto-admit is on,
// and answers. Whoever decides later, the row reaches the joining device in
// the room's `members` messages (§6.6), so the answer is sent once.
//
// LoFi's `join` (§4.4) is the other half of this contract: the same checks,
// the same refusal codes and the same answer, so the app reads both alike.

import 'dart:collection';

import '../app_clock.dart';
import '../db/database.dart';
import '../models/qson_values.dart';
import '../repo/member_rows.dart';
import '../repo/operations_repository.dart';
import '../repo/owner_sharing.dart';
import '../repo/shared_operations_repository.dart';
import 'peer_protocol.dart';

/// At most [limit] joins in [window] from one device (§5.1), counted across
/// every session with it: a device that drops the link and dials again
/// starts from the count it left. A right code counts as much as a wrong
/// one, since a link has no code to guess and nothing else to limit.
class PeerJoinLimit {
  PeerJoinLimit({this.limit = 10, this.window = const Duration(hours: 1)});

  final int limit;
  final Duration window;
  final Map<String, Queue<int>> _taken = {};

  /// Counts a join from device [deviceId] at [nowMillis], on the real clock.
  /// Null when it is taken; otherwise how long until the device may ask
  /// again, and nothing is counted.
  Duration? take(String deviceId, int nowMillis) {
    final taken = _taken.putIfAbsent(deviceId, Queue.new);
    while (taken.isNotEmpty && taken.first <= nowMillis - window.inMilliseconds) {
      taken.removeFirst();
    }
    if (taken.length >= limit) return Duration(milliseconds: taken.first + window.inMilliseconds - nowMillis);
    taken.addLast(nowMillis);
    return null;
  }
}

/// This device's answer to [request], a `join` from [peer], while it puts
/// [share] on the air: [PeerMessage.joinedAs] with the joining device's row,
/// or [PeerMessage.joinRefused]. This device is [localDeviceTag], signed in
/// to the account [localAccountTag] stands for.
///
/// Refused when [peer] is past [limit] (`rate_limited`); when the code is not
/// the one on the air here, or this device no longer hands it out
/// (`unknown_code`); when [peer] is signed in to no account (`no_account`);
/// when it is one of the owner's devices (`own_operation`); and when it was
/// removed (`removed`). A device already in gets its row back unchanged.
Future<PeerMessage> answerJoin(
  HaLoDatabase db,
  PeerMessage request, {
  required PeerHello peer,
  required PeerShare? share,
  required String? localAccountTag,
  required String? localDeviceTag,
  required PeerJoinLimit limit,
}) async {
  final wait = limit.take(peer.deviceId, realNowMillis());
  if (wait != null) return PeerMessage.joinRefused('rate_limited', retryAfter: (wait.inMilliseconds / 1000).ceil());

  final typed = request.fields['code'];
  final code = typed is String ? normalizeJoinCode(typed) : null;
  if (share == null || code == null || code != normalizeJoinCode(share.code)) return PeerMessage.joinRefused('unknown_code');
  final uuid = share.operationUuid;
  final shared = SharedOperationsRepository(db);
  final row = await shared.get(uuid);
  final owner = row?.role == 'owner';
  if (row == null || row.state != 'shared' || (!owner && !isActiveManager(row)) || localDeviceTag == null) {
    return PeerMessage.joinRefused('unknown_code');
  }

  final deviceTag = peer.deviceTag;
  if (peer.accountTag == null || deviceTag == null || deviceTag.isEmpty) return PeerMessage.joinRefused('no_account');
  final ownerTag = await shared.ownerTagOf(uuid);
  if (ownerTag != null && peer.accountTag == ownerTag) return PeerMessage.joinRefused('own_operation');

  final held = await shared.member(uuid, deviceTag);
  if (held != null && held['removed'] == true) return PeerMessage.joinRefused('removed');
  if (held == null || !memberGrants(held)) {
    String? text(String key) => asQsonString(request.fields[key]);
    // Filed and let in as one change: the room never hears of a request
    // auto-admit already decided, and nothing rings for it.
    final refused = await db.transaction(() async {
      final refused = await shared.decideMember(
        uuid,
        deviceTag,
        {'status': 'pending', 'call': text('call'), 'deviceName': text('deviceName') ?? peer.deviceName, 'note': text('note')},
        writer: {'dev': deviceTag},
      );
      if (refused['status'] == 'removed') return refused;
      final sharing = asQsonMap((await OperationsRepository(db).get(uuid))?.data['sharing']);
      // A refusal here leaves the request filed and waiting, which the
      // answer says.
      if (sharing?['autoAdmit'] == 'watch') {
        await shared.decideMember(
          uuid,
          deviceTag,
          {'status': 'active', 'level': 'watch'},
          writer: {'dev': localDeviceTag, 'level': owner ? 'owner' : 'manage', 'acct': ?localAccountTag},
        );
      }
      return refused;
    });
    if (refused['status'] == 'removed') return PeerMessage.joinRefused('removed');
  }

  final stationCall = asQsonString((await OperationsRepository(db).get(uuid))?.data['stationCall']);
  return PeerMessage.joinedAs(
    {
      'operation': {
        'uuid': uuid,
        'title': ?share.title,
        if (stationCall != null && stationCall.isNotEmpty) 'stationCall': stationCall,
        'sharing': {'state': 'shared', 'ownerTag': ?ownerTag, 'ownerCall': ?share.call},
      },
      'member': await shared.member(uuid, deviceTag),
    },
    // A manager's own row: the joining device takes the room's rows only
    // from one of the owner's devices or a member it knows as active, and
    // holds no member row yet.
    rows: [if (!owner) ?await shared.member(uuid, localDeviceTag)],
  );
}
