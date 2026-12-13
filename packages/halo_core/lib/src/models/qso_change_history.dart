// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A contact's change history, `qso.history`: where it came from when it was
// not logged as it happened, and what each later change replaced. The rules
// are docs/design/data-model.md § A contact's history, and this file is the
// one place that applies them. Not to be confused with a callsign's history
// (`QsoHistoryQueries`), which is the contacts made with a station.

import 'models.dart';
import 'qson_values.dart';
import 'transfer.dart';

/// The QSON key holding a contact's change history.
const qsoHistoryKey = 'history';

/// How long after a change entry another change from the same source folds
/// into it rather than adding its own.
const qsoHistoryFoldWindow = Duration(minutes: 10);

const _forCallsKey = 'forCalls';

/// The record's deleted flag, as a deletion's `previous` names it. Never a
/// change any other write records: the flag is the row's, not the data's.
const _deletedKey = 'deleted';

/// Keys whose changes are bookkeeping, never part of an entry's `previous`:
/// identity, revision stamps and their makers, sync and transfer records, and
/// the history itself. A write that changes only these records nothing.
const _untrackedKeys = {
  qsoHistoryKey,
  'uuid',
  'createdBy',
  'changedBy',
  'operation',
  'key',
  'createdAtMillis',
  'updatedAtMillis',
  'syncedAtMillis',
  'createdOnMillis',
  'updatedOnMillis',
  'createdOnDeviceId',
  'updatedOnDeviceId',
  'deleted',
  'purged',
  qsoTransferKey,
  Qso.serialConflictKey,
};

/// Who made a write, as the contact's history names it.
class QsoChangeSource {
  /// `n1mm`, `import:adif`, `pull:qrz:ki2d`, `halo:ab34f098:KI2D`, `lookup`.
  final String source;

  /// The file an import read, by its name.
  final String? file;

  /// The import file row of the import that made the write
  /// (`import_files`, imports.md §1): the link from a contact to each file
  /// that added or changed it. Two imports of one file never fold together.
  final String? importFile;

  /// Whether filling a field that had no value is a change worth an entry.
  /// False for a lookup: a contact logged offline gets its guess filled
  /// whenever the app is next online, and an entry for that says nothing.
  final bool recordsFills;

  /// How long after a contact is logged its changes from this source record
  /// nothing ([qsoLoggedAtMillis]). A lookup settles the guess the contact
  /// was logged with, an offline or partial one, within hours; what is
  /// worth keeping is a guess that changes days or months later.
  final Duration? quietAfterLogging;

  const QsoChangeSource(this.source, {this.file, this.importFile, this.recordsFills = true, this.quietAfterLogging});

  /// A background lookup replacing a guess.
  static const lookup = QsoChangeSource('lookup', recordsFills: false, quietAfterLogging: Duration(hours: 12));

  /// The operator editing on this device: `halo:<device>:<operator>`, with
  /// the first eight characters of [deviceId] — the length PoLo's
  /// `updatedOnDeviceId` uses — and no `:<operator>` when nobody is named.
  factory QsoChangeSource.operator({required String deviceId, String operator = ''}) {
    final device = deviceId.length > 8 ? deviceId.substring(0, 8) : deviceId;
    final call = operator.trim();
    return QsoChangeSource(call.isEmpty ? 'halo:$device' : 'halo:$device:$call');
  }

  /// A file import in [format] (`adif`, `qson`), naming [importFile] when
  /// the import keeps a row for the file.
  factory QsoChangeSource.import(String format, {String? file, String? importFile}) => QsoChangeSource('import:$format', file: file, importFile: importFile);

  /// A pull from a transfer destination, by its record key ([transferKey]):
  /// `pull:qrz:ki2d`, naming [importFile] when the pull keeps a row for the
  /// file it read.
  factory QsoChangeSource.pull(String recordKey, {String? importFile}) => QsoChangeSource('pull:$recordKey', importFile: importFile);

  /// A contact an extension's command added (`addQso`): `extension:<key>`.
  factory QsoChangeSource.extension(String? key) => QsoChangeSource(key == null || key.isEmpty ? 'extension' : 'extension:$key');

  /// A contact another app proposed through a Ham2K link: `link`, or
  /// `link:<origin>` with the calling app's origin when the link names it
  /// (`returnpath`). Only its scheme and host are kept: the rest of a
  /// callback URL can hold a session token, and history syncs and exports.
  factory QsoChangeSource.link({String? from}) {
    final uri = Uri.tryParse(from?.trim() ?? '');
    if (uri == null || !uri.hasScheme) return const QsoChangeSource('link');
    return QsoChangeSource('link:${uri.scheme}://${uri.host}');
  }

  /// The origin entry for a contact that is not written yet, with no
  /// `atMillis`: one composed in the logging fields from another app's
  /// proposal carries it in its history, and the write that logs it stamps
  /// it ([withQsoOrigin]). With [forCalls], only a contact with one of those
  /// calls keeps it: the fields outlive the proposal, and a contact the
  /// operator typed over them is not the other app's.
  Map<String, dynamic> pendingOrigin({List<String>? forCalls}) => {'source': source, 'file': ?file, 'importFile': ?importFile, _forCallsKey: ?forCalls};

  bool _wrote(Map<String, dynamic> entry) => entry['source'] == source && entry['file'] == file && entry['importFile'] == importFile;

  Map<String, dynamic> _entry(int atMillis) => {'atMillis': atMillis, 'source': source, 'file': ?file, 'importFile': ?importFile};

  @override
  String toString() => file == null ? source : '$source ($file)';
}

/// The entries of [qsoData]'s history, oldest first as stored. Anything in
/// the list that is not an entry is left out.
List<Map<String, dynamic>> qsoHistoryOf(Map<String, dynamic> qsoData) {
  final raw = qsoData[qsoHistoryKey];
  if (raw is! List) return const [];
  return [
    for (final entry in raw)
      if (entry is Map) entry.cast<String, dynamic>(),
  ];
}

/// [qsoData] as it is first written, at [atMillis]: `createdAtMillis` stamped
/// unless a copy of a log brings its own (PoLo stamps it the same way), a
/// [QsoChangeSource.pendingOrigin] it carries stamped, and an origin entry
/// from [source] after whatever history it already carries — a copy of a log
/// keeps its own. Markers keep no history.
Map<String, dynamic> withQsoOrigin(Map<String, dynamic> qsoData, QsoChangeSource? source, {required int atMillis}) {
  if (asQsonNum(qsoData['createdAtMillis']) == null) qsoData = {...qsoData, 'createdAtMillis': atMillis};
  final their = qsoData['their'];
  final call = (their is Map ? asQsonString(their['call']) ?? '' : '').trim().toUpperCase();
  final history = [
    if (qsoData['band'] != 'event') ...[
      for (final entry in qsoHistoryOf(qsoData))
        // Pending means no `atMillis` at all: a file's entry may hold its time as a string.
        if (entry.containsKey('atMillis'))
          _deepCopyMap(entry)
        else if (entry[_forCallsKey] is! List || (entry[_forCallsKey] as List).contains(call))
          {...(_deepCopyMap(entry)..remove(_forCallsKey)), 'atMillis': atMillis},
      ?source?._entry(atMillis),
    ],
  ];
  if (history.isNotEmpty) return {...qsoData, qsoHistoryKey: history};
  return qsoData.containsKey(qsoHistoryKey) ? ({...qsoData}..remove(qsoHistoryKey)) : qsoData;
}

/// [after], the record about to replace [before], with its history: both
/// sides' entries combined ([mergeQsoHistories]) and, when [source] is
/// given, the entry for this change — folded into the latest entry when that
/// is a change from the same source less than [qsoHistoryFoldWindow] ago.
///
/// Without [source] the write is bookkeeping and adds no entry, but its
/// history still combines with the stored one: a caller's copy read before
/// an entry landed must not erase it.
Map<String, dynamic> withQsoChange({
  required Map<String, dynamic> before,
  required Map<String, dynamic> after,
  QsoChangeSource? source,
  required int atMillis,
}) {
  final history = mergeQsoHistories(qsoHistoryOf(before), qsoHistoryOf(after));
  final quiet = source?.quietAfterLogging;
  if (source != null && (quiet == null || atMillis - qsoLoggedAtMillis(before) >= quiet.inMilliseconds)) {
    _record(history, qsoChangePrevious(before, after, recordsFills: source.recordsFills), source, atMillis, current: after);
  }
  return _withHistory(after, history);
}

/// [stored]'s data once deleted or restored ([deleted]), with the entry for
/// that change: `previous: {deleted: <what it was>}`, folded like any other,
/// so a delete undone within [qsoHistoryFoldWindow] leaves nothing. Markers
/// keep no history, and a contact already as [deleted] has not changed.
Map<String, dynamic> qsoDataWithDeletion(Qso stored, {required bool deleted, QsoChangeSource? source}) {
  if (stored.isEvent || source == null || stored.deleted == deleted) return stored.data;
  final history = [for (final entry in qsoHistoryOf(stored.data)) _deepCopyMap(entry)];
  _record(history, {_deletedKey: stored.deleted}, source, stored.updatedAtMillis ?? 0, current: {...stored.data, _deletedKey: deleted});
  return _withHistory(stored.data, history);
}

/// Appends to [history] the entry for a change that replaced [previous],
/// leaving the contact as [current] — or folds it into the latest entry when
/// that is a change from the same source less than [qsoHistoryFoldWindow]
/// older.
void _record(
  List<Map<String, dynamic>> history,
  Map<String, dynamic>? previous,
  QsoChangeSource source,
  int atMillis, {
  required Map<String, dynamic> current,
}) {
  final last = history.isEmpty ? null : history.last;
  final lastPrevious = last?['previous'];
  final lastAt = last == null ? null : asQsonNum(last['atMillis']);
  final folds =
      last != null &&
      lastPrevious is Map &&
      source._wrote(last) &&
      lastAt != null &&
      atMillis >= lastAt &&
      atMillis - lastAt < qsoHistoryFoldWindow.inMilliseconds;
  if (folds) {
    // The entry keeps the oldest value of each field: it already holds
    // what the field was before the first of these changes.
    final combined = _keepFirst(lastPrevious.cast<String, dynamic>(), previous ?? const {});
    final kept = _withoutRestored(combined, current);
    history.removeLast();
    if (kept.isNotEmpty) history.add({...last, 'previous': kept});
  } else if (previous != null) {
    history.add({...source._entry(atMillis), 'previous': previous});
  }
}

Map<String, dynamic> _withHistory(Map<String, dynamic> qsoData, List<Map<String, dynamic>> history) {
  final result = {...qsoData};
  if (history.isEmpty) {
    result.remove(qsoHistoryKey);
  } else {
    result[qsoHistoryKey] = history;
  }
  return result;
}

/// When [qsoData] entered this log, on the clock revisions are stamped by:
/// when it was first written (`createdAtMillis`), or when it last arrived
/// from elsewhere (its latest origin entry), whichever is later — an old log
/// imported today was logged here today, a paper log typed in today too. A
/// contact written before creation was stamped falls back to when it
/// happened.
int qsoLoggedAtMillis(Map<String, dynamic> qsoData) => [
  (asQsonNum(qsoData['createdAtMillis']) ?? asQsonNum(qsoData['createdOnMillis']) ?? asQsonNum(qsoData['startAtMillis']))?.toInt() ?? 0,
  for (final entry in qsoHistoryOf(qsoData))
    if (!entry.containsKey('previous')) _atOf(entry),
].reduce((a, b) => a > b ? a : b);

/// [written], about to replace [stored], with its history ([withQsoChange]),
/// stamped with [written]'s revision. Markers keep no history.
Qso qsoWithChange(Qso stored, Qso written, QsoChangeSource? source) {
  if (written.isEvent) return written;
  return Qso(
    uuid: written.uuid,
    operationUuid: written.operationUuid,
    data: withQsoChange(before: stored.data, after: written.data, source: source, atMillis: written.updatedAtMillis ?? 0),
    deleted: written.deleted,
    purged: written.purged,
    scoreCache: written.scoreCache,
  );
}

/// What [after] replaced of [before], shaped like the contact: `our` and
/// `their` field by field, `their.guess` field by field, every other key
/// whole. `null` for a field that had no value. Null when nothing tracked
/// changed.
///
/// With [recordsFills] false, a field that had no value is not recorded.
Map<String, dynamic>? qsoChangePrevious(Map<String, dynamic> before, Map<String, dynamic> after, {bool recordsFills = true}) {
  final previous = _previousAt(before, after, _Level.top, recordsFills);
  return previous.isEmpty ? null : previous;
}

/// What writing [after] over [before] would do to the contact, as an
/// import's summary shows a merge: each field that held a value and would
/// hold another, by its path (`notes`, `their.name`), and how many fields
/// with no value it would fill. A fill loses nothing; a replacement is what
/// the operator may want to keep, and can only by not importing.
({List<({String field, Object? was, Object? now})> replaced, int filled}) qsoMergeChanges(Map<String, dynamic> before, Map<String, dynamic> after) {
  final replaced = <({String field, Object? was, Object? now})>[];
  var filled = 0;
  void walk(Map<String, dynamic> previous, Map<String, dynamic> now, String prefix, _Level level) {
    for (final MapEntry(:key, :value) in previous.entries) {
      final inner = _innerLevel(level, key);
      if (inner != null && value is Map) {
        walk(value.cast<String, dynamic>(), _mapOf(now[key]), '$prefix$key.', inner);
      } else if (value == null || _keeps(value, now[key])) {
        filled++;
      } else {
        replaced.add((field: '$prefix$key', was: value, now: now[key]));
      }
    }
  }

  walk(qsoChangePrevious(before, after) ?? const {}, after, '', _Level.top);
  return (replaced: replaced, filled: filled);
}

/// Whether [now] still holds all of [was]: a map with each of its keys kept,
/// a list with each of its elements kept. `mergeQsos` merges maps key by key
/// and adds to a list such as `refs`, so an addition there replaces nothing.
bool _keeps(Object? was, Object? now) => switch ((was, now)) {
  (Map<dynamic, dynamic> was, Map<dynamic, dynamic> now) => was.entries.every((entry) => _isBlank(entry.value) || _keeps(entry.value, now[entry.key])),
  (List<dynamic> was, List<dynamic> now) => was.every((element) => now.any((other) => _keeps(element, other))),
  _ => _deepEquals(was, now),
};

/// Where in the contact a level of `previous` sits — which keys split into
/// fields there, and which are left out.
enum _Level { top, party, their, guess }

Map<String, dynamic> _previousAt(Map<String, dynamic> before, Map<String, dynamic> after, _Level level, bool recordsFills) {
  final previous = <String, dynamic>{};
  for (final key in {...before.keys, ...after.keys}) {
    if (level == _Level.top && _untrackedKeys.contains(key)) continue;
    if (level == _Level.their && key == 'lookups') continue;
    final inner = _innerLevel(level, key);
    if (inner != null) {
      final sub = _previousAt(_mapOf(before[key]), _mapOf(after[key]), inner, recordsFills);
      if (sub.isNotEmpty) previous[key] = sub;
      continue;
    }
    final was = before[key];
    if (_same(was, after[key])) continue;
    if (_isBlank(was)) {
      if (recordsFills) previous[key] = null;
    } else {
      previous[key] = _deepCopy(was);
    }
  }
  return previous;
}

/// The level [key] splits into at [level], or null when it is one value.
_Level? _innerLevel(_Level level, String key) => switch ((level, key)) {
  (_Level.top, 'our') => _Level.party,
  (_Level.top, 'their') => _Level.their,
  (_Level.their, 'guess') => _Level.guess,
  _ => null,
};

/// [previous] without the fields [current] holds again: an edit undone
/// within the fold window leaves nothing to say about that field.
Map<String, dynamic> _withoutRestored(Map<String, dynamic> previous, Map<String, dynamic> current, [_Level level = _Level.top]) {
  final kept = <String, dynamic>{};
  for (final entry in previous.entries) {
    final inner = _innerLevel(level, entry.key);
    if (inner != null && entry.value is Map) {
      final sub = _withoutRestored((entry.value as Map).cast<String, dynamic>(), _mapOf(current[entry.key]), inner);
      if (sub.isNotEmpty) kept[entry.key] = sub;
    } else if (!_same(entry.value, current[entry.key])) {
      kept[entry.key] = entry.value;
    }
  }
  return kept;
}

/// Both histories' entries, oldest first. An entry is identified by its
/// `atMillis`, `source`, `file` and `importFile`; one on both sides is kept once, its
/// `previous` combined field by field. A device that folded a later change
/// into an entry the other side still holds unfolded agrees with it on every
/// field both recorded, since a fold keeps the oldest value.
List<Map<String, dynamic>> mergeQsoHistories(List<Map<String, dynamic>> a, List<Map<String, dynamic>> b) {
  final byId = <String, Map<String, dynamic>>{};
  for (final entry in [...a, ...b]) {
    final id = '${_atOf(entry)}|${entry['source']}|${entry['file']}|${entry['importFile']}';
    final seen = byId[id];
    if (seen == null) {
      byId[id] = _deepCopyMap(entry);
      continue;
    }
    final seenPrevious = seen['previous'];
    final previous = entry['previous'];
    if (seenPrevious is Map && previous is Map) {
      seen['previous'] = _keepFirst(seenPrevious.cast<String, dynamic>(), previous.cast<String, dynamic>());
    } else if (seenPrevious == null && previous is Map) {
      seen['previous'] = _deepCopy(previous);
    }
  }
  // Ties keep their order: List.sort is not stable, and the latest entry is the one a change folds into.
  final merged = [...byId.values.indexed]..sort((x, y) => _atOf(x.$2) == _atOf(y.$2) ? x.$1.compareTo(y.$1) : _atOf(x.$2).compareTo(_atOf(y.$2)));
  return [for (final (_, entry) in merged) entry];
}

int _atOf(Map<String, dynamic> entry) => asQsonNum(entry['atMillis'])?.toInt() ?? 0;

/// [first] with [second]'s fields added where [first] has none, through the
/// levels `previous` splits into.
Map<String, dynamic> _keepFirst(Map<String, dynamic> first, Map<String, dynamic> second, [_Level level = _Level.top]) {
  final result = _deepCopyMap(first);
  for (final entry in second.entries) {
    final existing = result[entry.key];
    final inner = _innerLevel(level, entry.key);
    if (inner != null && existing is Map && entry.value is Map) {
      result[entry.key] = _keepFirst(existing.cast<String, dynamic>(), (entry.value as Map).cast<String, dynamic>(), inner);
    } else if (!result.containsKey(entry.key)) {
      result[entry.key] = _deepCopy(entry.value);
    }
  }
  return result;
}

/// No value: null, an empty or blank string, an empty list or map. An editor
/// that writes `''` where a field was absent has not changed it.
bool _isBlank(Object? value) =>
    value == null || (value is String && value.trim().isEmpty) || (value is Iterable && value.isEmpty) || (value is Map && value.isEmpty);

bool _same(Object? a, Object? b) => (_isBlank(a) && _isBlank(b)) || _deepEquals(a, b);

bool _deepEquals(Object? a, Object? b) {
  if (identical(a, b)) return true;
  if (a is Map && b is Map) {
    if (a.length != b.length) return false;
    for (final entry in a.entries) {
      if (!b.containsKey(entry.key) || !_deepEquals(entry.value, b[entry.key])) return false;
    }
    return true;
  }
  if (a is List && b is List) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!_deepEquals(a[i], b[i])) return false;
    }
    return true;
  }
  return a == b;
}

Map<String, dynamic> _mapOf(Object? value) => value is Map ? value.cast<String, dynamic>() : const <String, dynamic>{};

Map<String, dynamic> _deepCopyMap(Map<String, dynamic> source) => {for (final entry in source.entries) entry.key: _deepCopy(entry.value)};

Object? _deepCopy(Object? value) {
  if (value is Map) return _deepCopyMap(value.cast<String, dynamic>());
  if (value is List) return [for (final item in value) _deepCopy(item)];
  return value;
}
