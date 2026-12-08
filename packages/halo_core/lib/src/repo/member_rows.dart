// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation's member rows merging field by field
// (docs/design/shared-operations.md §4.3), as every device and LoFi merge
// them. LoFi's `MemberRow#offer_member_change` is the other half of this
// contract: a change judged differently here than there leaves the room and
// LoFi disagreeing about who is in.
//
// Each field merges on its own, last write wins, on the stamp it was written
// at, with two exceptions: `removed` sticks until the owner clears it, and an
// `active` status beats a request the device filed itself, so a device asking
// again never loses an approval it had not heard of yet. Every change to a
// decision field (`status`, `level`, `removed`) carries its writer, judged by
// the levels it carries alone, so every receiver judges a change alike in
// whatever order changes reach it.

import '../models/qson_values.dart';

const memberStatuses = ['pending', 'active', 'declined', 'left'];
const memberLevels = ['watch', 'log', 'edit', 'manage'];
const _belowManage = ['watch', 'log', 'edit'];
const _decisionFields = ['removed', 'status', 'level'];
const _selfFields = ['call', 'deviceName', 'note'];
const _rowFields = [..._decisionFields, ..._selfFields];

/// LoFi's limits: short enough for a list, long enough for a sentence.
const _labelLimit = 100;
const _noteLimit = 200;

/// [stored] after offering it [incoming], the fields refused with their
/// reason (`invalid_value`, `not_allowed`, `owner_only`, `removed`,
/// `not_owner`), whether a field was taken ([changed]), and whether only
/// what is shown moved (`requestedAt`, `lastSeenAt`, [shown]), which LoFi
/// keeps itself and nobody carries up. [stored] is null for a row this
/// device has never held: one whose every field is refused stays unheld. Both are rows as the wire carries them, with
/// `at` stamps and `by` writers.
///
/// A writer at `owner` counts only when its `acct` is [ownerTag]: a relay
/// must not pass a member's change off as the owner's. LoFi checks the
/// writer's device instead, and serves rows without `acct`, so an owner's
/// change that reached LoFi first is taken from LoFi, never from a peer
/// passing LoFi's copy on.
///
/// A stamp later than [nowMillis] counts as [nowMillis]: a device whose clock
/// runs ahead cannot pin a value.
({Map<String, dynamic> row, Map<String, String> refused, bool changed, bool shown}) offerMemberRow(
  Map<String, dynamic>? stored,
  Map<String, dynamic> incoming, {
  required String? ownerTag,
  required int nowMillis,
}) {
  final row = _copy(stored ?? {'deviceTag': incoming['deviceTag']});
  final stamps = asQsonMap(incoming['at']) ?? const {};
  final writers = asQsonMap(incoming['by']) ?? const {};
  final refused = <String, String>{};
  var changed = false;
  var shown = false;

  if (stamps['closed'] != null) changed = _takeClosed(row, _stamp(stamps['closed'], nowMillis)) || changed;

  for (final field in _rowFields) {
    if (!stamps.containsKey(field) || !incoming.containsKey(field)) continue;
    final at = _stamp(stamps[field], nowMillis);
    final value = incoming[field];
    if (!_valid(field, value)) {
      refused[field] = 'invalid_value';
      continue;
    }
    if (!_wouldChange(row, field, value, at)) continue;
    final writer = asQsonMap(writers[field]) ?? const {};
    final reason = _decisionFields.contains(field) ? _refusal(row, field, value, writer, ownerTag) : null;
    if (reason != null) {
      refused[field] = reason;
      continue;
    }
    _take(row, field, value, at, writer);
    changed = true;
  }
  for (final key in const ['requestedAt', 'lastSeenAt']) {
    final value = incoming[key];
    if (value is String && (row[key] is! String || value.compareTo(row[key] as String) > 0)) {
      row[key] = value;
      shown = true;
    }
  }
  return (row: row, refused: refused, changed: changed, shown: shown);
}

/// The change this device makes to [stored] as [writer], at [atMillis]:
/// [fields] as an incoming row carries them, for [offerMemberRow] to judge
/// as it judges any other device's.
Map<String, dynamic> memberChange(Map<String, dynamic> stored, Map<String, Object?> fields, {required Map<String, String> writer, required int atMillis}) => {
  'deviceTag': stored['deviceTag'],
  ...fields,
  'at': {for (final field in fields.keys) field: atMillis},
  'by': {
    for (final field in fields.keys)
      if (_decisionFields.contains(field)) field: writer,
  },
};

/// The level row [row] holds, or null while it is not one that grants any:
/// a request carries none.
String? memberLevelOf(Map<String, dynamic> row) => row['status'] == null || row['status'] == 'pending' ? null : asQsonString(row['level']);

/// Whether [row] lets its device in: `removed` overrides `status`
/// everywhere (§4.3).
bool memberGrants(Map<String, dynamic> row) => row['status'] == 'active' && row['removed'] != true;

int _stamp(Object? value, int nowMillis) {
  final at = asQsonNum(value)?.toInt();
  return at == null || at > nowMillis ? nowMillis : at;
}

Map<String, dynamic> _copy(Map<String, dynamic> row) => {
  ...row,
  'at': {...?asQsonMap(row['at'])},
  'by': {...?asQsonMap(row['by'])},
};

int? _stampOf(Map<String, dynamic> row, String field) => asQsonNum((row['at'] as Map)[field])?.toInt();

bool _valid(String field, Object? value) => switch (field) {
  'status' => memberStatuses.contains(value),
  'level' => value == null || memberLevels.contains(value),
  'removed' => value is bool,
  _ => value == null || value is String,
};

Object? _normalized(String field, Object? value) {
  String? trimmed(int limit, {bool upper = false}) {
    if (value is! String) return null;
    var text = value.trim();
    if (upper) text = text.toUpperCase();
    final runes = text.runes.toList();
    if (runes.length > limit) text = String.fromCharCodes(runes.take(limit));
    return text.isEmpty ? null : text;
  }

  return switch (field) {
    'removed' => value == true,
    'call' => trimmed(_labelLimit, upper: true),
    'deviceName' => trimmed(_labelLimit),
    'note' => trimmed(_noteLimit),
    _ => value,
  };
}

Object? _storedValue(Map<String, dynamic> row, String field) => switch (field) {
  'level' => memberLevelOf(row),
  'removed' => row['removed'] == true,
  _ => row[field],
};

/// Whether this change would make a difference, before asking whether it
/// may: a row relayed whole carries every field, and one held already, or
/// no newer than here, is a no-op rather than a refusal.
bool _wouldChange(Map<String, dynamic> row, String field, Object? raw, int at) {
  final value = _normalized(field, raw);
  if (field == 'level' && value == null) return false;
  if (value == _storedValue(row, field)) return false;
  if (field == 'status') {
    // An approval stands against a request the device files itself, whatever
    // their stamps. Not one made before the device last left or was
    // declined: that one it had heard of, and acted after.
    if (row['status'] == 'active' && value == 'pending') return false;
    if (row['status'] == 'pending' && value == 'active') return at > (_stampOf(row, 'closed') ?? 0);
  }
  final held = _stampOf(row, field);
  return held == null || at > held;
}

bool _takeClosed(Map<String, dynamic> row, int at) {
  if ((_stampOf(row, 'closed') ?? 0) >= at) return false;
  (row['at'] as Map)['closed'] = at;
  return true;
}

void _take(Map<String, dynamic> row, String field, Object? raw, int at, Map<String, dynamic> writer) {
  final value = _normalized(field, raw);
  final stamps = row['at'] as Map;
  final writers = row['by'] as Map;
  switch (field) {
    case 'status':
      row['status'] = value;
      if (value == 'pending') {
        row['requestedAt'] = DateTime.fromMillisecondsSinceEpoch(at, isUtc: true).toIso8601String();
        // A request starts again from `watch`: a former manager asking back
        // in must not be restored to `manage` by an approval that names no
        // level, and only the owner grants that (§2).
        row['level'] = 'watch';
        stamps.remove('level');
        writers.remove('level');
      }
      if (value == 'declined' || value == 'left') _takeClosed(row, at);
    default:
      row[field] = value;
  }
  stamps[field] = at;
  if (_decisionFields.contains(field)) {
    writers[field] = {
      for (final key in const ['dev', 'level', 'saw', 'acct'])
        if (writer[key] != null) key: '${writer[key]}',
    };
  }
}

/// §2 and §4.3, for one decision field. Null when [writer] may make this
/// change.
String? _refusal(Map<String, dynamic> row, String field, Object? raw, Map<String, dynamic> writer, String? ownerTag) {
  final value = _normalized(field, raw);
  final level = '${writer['level'] ?? ''}';
  if (level == 'owner') return ownerTag != null && writer['acct'] == ownerTag ? null : 'not_owner';
  final dev = writer['dev'];
  if (dev is String && dev.isNotEmpty && dev == row['deviceTag']) {
    if (row['removed'] == true) return 'removed';
    if (field == 'status' && (value == 'pending' || value == 'left')) return null;
    return 'not_allowed';
  }
  if (level != 'manage') return 'not_allowed';
  // Managers are the owner's to manage: a manager runs rows below `manage`,
  // and only below it.
  if (!_belowManage.contains('${writer['saw'] ?? ''}')) return 'owner_only';
  return switch (field) {
    'status' => value == 'active' || value == 'declined' ? null : 'not_allowed',
    'level' => _belowManage.contains(value) ? null : 'owner_only',
    _ => value == true ? null : 'owner_only',
  };
}
