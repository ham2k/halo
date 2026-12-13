// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which device made a contact, and which made each version of a contact or
// an operation record (docs/design/shared-operations.md §2): `createdBy` and
// `changedBy` in the record's data. A shared operation's devices hold a
// change to its maker's level, so every version this device writes names
// this device, whether or not the operation is shared yet: one shared later
// still carries who logged what.

import 'dart:convert';
import 'dart:math' as math;

import 'package:crypto/crypto.dart';

import '../app_clock.dart' show realNowMillis;
import '../dev_log.dart';
import '../db/database.dart';
import '../models/qson_values.dart';
import 'write_policy.dart';

/// This device as a maker: its device tag and its account's tag (§1). Null,
/// from [HaLoDatabase.recordMaker], on a device signed in to no account,
/// which stamps nothing.
typedef RecordMaker = ({String deviceTag, String accountTag});

/// The device tag of LoFi client [clientUuid] (§1): what a member, and a
/// contact's creator, are recorded under.
String deviceTagOf(String clientUuid) => _tag('ham2k-device:', clientUuid);

/// The account tag of account [accountUuid] (§1): the only form in which a
/// device holds another operator's account identity.
String accountTagOf(String accountUuid) => _tag('ham2k-peer-account:', accountUuid);

String _tag(String domain, String uuid) => sha256.convert(utf8.encode('$domain$uuid')).toString().substring(0, 32);

/// This device's maker and its level in the operation it is writing.
typedef MakerStamp = ({RecordMaker maker, String level});

/// The stamp this device puts on what it writes in operation [operationUuid],
/// or null when it is signed in to no account. The level is its own member
/// row's where it is a member ([memberAccessOf]); everywhere else this device
/// writes as the owner, since an operation it holds no membership in is its
/// account's own. Receivers judge a change by this level alone.
Future<MakerStamp?> makerStampFor(HaLoDatabase db, String operationUuid) async {
  final maker = db.recordMaker?.call();
  if (maker == null) return null;
  final member = memberAccessOf(await _membershipOf(db, operationUuid), maker);
  return (maker: maker, level: member?.level ?? 'owner');
}

/// What this device may write in operation [operationUuid] as a member of it
/// (§6.2), or null when it is not one.
Future<MemberAccess?> memberAccessFor(HaLoDatabase db, String operationUuid) async =>
    memberAccessOf(await _membershipOf(db, operationUuid), db.recordMaker?.call());

/// [memberAccessFor] for the stored row [membership] and this device's
/// [maker]. A member row's level holds only while the row is active and the
/// sharing live (§4.3): a request still waiting, a device removed, one that
/// left, and every member once the sharing ends write nothing, and are
/// stamped `watch`, the level that may change nothing. A member device with
/// no maker writes nothing either: what it wrote would carry no `changedBy`,
/// which every receiver reads as the owner's.
MemberAccess? memberAccessOf(SharedOperationRow? membership, RecordMaker? maker) {
  if (membership == null || membership.role != 'member') return null;
  final blocked = membership.state != 'shared'
      ? WriteRefusalKind.sharingEnded
      : membership.status != 'active' || membership.removed
      ? WriteRefusalKind.notAdmitted
      : maker == null
      ? WriteRefusalKind.noMaker
      : null;
  // A level this build does not know writes nothing: read as `log`, it
  // would write what LoFi then refuses.
  final level = membership.level;
  return MemberAccess(
    level: blocked == null && level != null && _memberLevels.contains(level) ? level : 'watch',
    deviceTag: maker?.deviceTag,
    blocked: blocked,
  );
}

Future<SharedOperationRow?> _membershipOf(HaLoDatabase db, String operationUuid) async {
  if (operationUuid.isEmpty) return null;
  return (db.select(db.sharedOperations)..where((s) => s.uuid.equals(operationUuid))).getSingleOrNull();
}

const _memberLevels = {'watch', 'log', 'edit', 'manage'};

/// The lower of two stamps' levels: a contact moved between operations is a
/// change to both, held to the level this device has in each.
MakerStamp? lowerStamp(MakerStamp? a, MakerStamp? b) {
  if (a == null || b == null) return a ?? b;
  return accessLevels.indexOf(a.level) <= accessLevels.indexOf(b.level) ? a : b;
}

/// A local write's revision stamp: now, on the real clock, and always past
/// the [stored] row's. Two writes to one record in a millisecond would
/// otherwise share a stamp, and `markSynced`, which matches the stamp it
/// pushed, would mark the second as synced without it ever being sent.
int stampPast(int? stored) => math.max(realNowMillis(), (stored ?? -1) + 1);

/// [data] as this device's version of the record, stamped [at]:
/// `updatedAtMillis`, and `changedBy` naming [by] at that same stamp. With no
/// [by], any `changedBy` it carried goes: a version left naming another
/// maker would be judged as that maker's.
///
/// [createdBy] is the contact's creator as this write leaves it: this
/// device's tag on a contact it creates, and the stored contact's on every
/// other write, whatever the edit carries, since a creator never changes.
/// Null leaves none: the contact is the owner's. Pass [keepCreatedBy] for an
/// operation record, which names no creator, or for a write that took
/// [data] from the stored row itself.
Map<String, dynamic> stampedBy(Map<String, dynamic> data, int at, MakerStamp? by, {String? createdBy, bool keepCreatedBy = false}) {
  final stamped = {...data, 'updatedAtMillis': at};
  if (!keepCreatedBy) {
    if (createdBy == null) {
      stamped.remove('createdBy');
    } else {
      stamped['createdBy'] = createdBy;
    }
  }
  if (by == null) {
    stamped.remove('changedBy');
  } else {
    stamped['changedBy'] = {'dev': by.maker.deviceTag, 'acct': by.maker.accountTag, 'level': by.level, 'at': at};
  }
  return stamped;
}

/// The creator a stored contact names, or null for the owner's.
String? createdByOf(Map<String, dynamic>? data) {
  final createdBy = data?['createdBy'];
  return createdBy is String && createdBy.isNotEmpty ? createdBy : null;
}

/// Says so on the dev console when a version of [record] [uuid] received
/// from [from] carries a `changedBy` stamped at another time than the
/// version itself (§2). A client that saves and resends whole records, as
/// PoLo does, leaves one behind legitimately; a HaLo device that restamps
/// without stamping its maker is a bug, and this is where it shows. Called on
/// a version about to be kept, its stamps already normalized: a stale one is
/// dropped anyway.
void noteStaleChangedBy(Map<String, dynamic> data, {required String record, required String? uuid, required String from}) {
  final changedBy = data['changedBy'];
  if (changedBy is! Map) return;
  final at = asQsonNum(changedBy['at']);
  final updatedAtMillis = asQsonNum(data['updatedAtMillis']);
  if (at != null && at == updatedAtMillis) return;
  DevLog.instance.log('changedBy', {
    'stale': record,
    'uuid': uuid,
    'from': from,
    'at': at,
    'updatedAtMillis': updatedAtMillis,
    'dev': changedBy['dev'] is String ? changedBy['dev'] : null,
  });
}
