// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Two versions of a record under one revision stamp are two edits made in the
// same millisecond, and every device and LoFi keep the same one
// (docs/design/shared-operations.md §6.4). Keeping whichever arrived first
// instead leaves a room that relays versions split for good. LoFi's
// `RecordRules#tie_key` and `canonical_json_test.rb` are the other half of
// this contract: a byte written differently here picks a different winner
// there.

import 'dart:convert';

import '../models/qson_values.dart';

/// What LoFi adds to a record it serves, left out so a device holding LoFi's
/// copy and LoFi holding its own compare alike.
const _servedKeys = {'syncedAtMillis', 'qsoCount', 'startAtMillisMin', 'startAtMillisMax', 'sharing', 'push_channel', 'account'};

/// Whether [incoming] wins a tie with [stored], both whole records as synced
/// and stamped alike. False for two that are the same version: the one held
/// stays.
bool winsTie(Map<String, dynamic> incoming, Map<String, dynamic> stored) => _compareTieKeys(_tieKey(incoming), _tieKey(stored)) > 0;

/// A deletion first, then the version whose `changedBy.dev` sorts higher, a
/// version without one lowest, then the higher [canonicalJson].
(int, int, String, String) _tieKey(Map<String, dynamic> data) {
  final changedBy = data['changedBy'];
  final dev = changedBy is Map ? changedBy['dev'] : null;
  final deleted = asQsonBool(data['deleted']) || data['status'] == 'deleted';
  return (deleted ? 1 : 0, dev is String ? 1 : 0, dev is String ? dev : '', canonicalJson(data));
}

int _compareTieKeys((int, int, String, String) a, (int, int, String, String) b) {
  if (a.$1 != b.$1) return a.$1.compareTo(b.$1);
  if (a.$2 != b.$2) return a.$2.compareTo(b.$2);
  final dev = compareUtf8(a.$3, b.$3);
  if (dev != 0) return dev;
  return compareUtf8(a.$4, b.$4);
}

/// [data] as one string every device and LoFi write alike: keys sorted by
/// their UTF-8 bytes at every level, no whitespace, what LoFi serves left
/// out, deletion said only as `deleted: true`, and a `status` of `active` or
/// `deleted` left out, since LoFi serves `active` for a record with none and
/// `deleted` is its report of a deletion.
String canonicalJson(Map<String, dynamic> data) {
  final trimmed = Map<String, dynamic>.of(data)..removeWhere((key, _) => _servedKeys.contains(key));
  if (trimmed['status'] == 'active' || trimmed['status'] == 'deleted') trimmed.remove('status');
  if (asQsonBool(trimmed['deleted'])) {
    trimmed['deleted'] = true;
  } else {
    trimmed.remove('deleted');
  }
  final out = StringBuffer();
  _write(out, trimmed);
  return out.toString();
}

void _write(StringBuffer out, Object? value) {
  switch (value) {
    case Map():
      final keys = [for (final key in value.keys) key.toString()]..sort(compareUtf8);
      out.write('{');
      for (final (i, key) in keys.indexed) {
        if (i > 0) out.write(',');
        out.write(jsonEncode(key));
        out.write(':');
        _write(out, value[key]);
      }
      out.write('}');
    case List():
      out.write('[');
      for (final (i, item) in value.indexed) {
        if (i > 0) out.write(',');
        _write(out, item);
      }
      out.write(']');
    case num():
      out.write(_number(value));
    default:
      out.write(jsonEncode(value));
  }
}

/// A whole-valued number as an integer, any other in plain decimals, the
/// shortest that reads back as the same double, never with an exponent:
/// `7074`, never `7074.0`; `0.00001`, never `1e-5`. On the web every number
/// is a double, so an int and a whole double must print alike.
String _number(num value) {
  if (!value.isFinite) return 'null';
  if (value == value.truncateToDouble()) return BigInt.from(value).toString();
  final shortest = value.toString();
  final e = shortest.indexOf('e');
  if (e < 0) return shortest;
  final exponent = int.parse(shortest.substring(e + 1));
  var mantissa = shortest.substring(0, e);
  final negative = mantissa.startsWith('-');
  if (negative) mantissa = mantissa.substring(1);
  final point = mantissa.indexOf('.');
  final digits = point < 0 ? mantissa : mantissa.substring(0, point) + mantissa.substring(point + 1);
  final shifted = (point < 0 ? mantissa.length : point) + exponent;
  final String plain;
  if (shifted <= 0) {
    plain = '0.${'0' * -shifted}$digits';
  } else if (shifted >= digits.length) {
    plain = digits + '0' * (shifted - digits.length);
  } else {
    plain = '${digits.substring(0, shifted)}.${digits.substring(shifted)}';
  }
  return negative ? '-$plain' : plain;
}

/// [a] against [b] by their UTF-8 bytes, as Ruby compares strings. Dart's
/// own `compareTo` goes by UTF-16 code units, which orders a character past
/// U+FFFF below one from U+E000 up, and LoFi above it.
int compareUtf8(String a, String b) {
  final x = utf8.encode(a);
  final y = utf8.encode(b);
  final n = x.length < y.length ? x.length : y.length;
  for (var i = 0; i < n; i++) {
    if (x[i] != y[i]) return x[i].compareTo(y[i]);
  }
  return x.length.compareTo(y.length);
}
