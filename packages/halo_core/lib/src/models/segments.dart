// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Segments — an operation is not one set of refs (docs/design/contests.md
// §5.1.3). A `break`/`start` event row may carry `event.operation`, and from
// that point on the log belongs to a different operation: a second park, a
// rover's new grid, a contest that has ended.
//
// Segments REPLACE rather than merge, and they DO NOT carry forward from one
// another. A segment states what is true for the stretch that follows; an
// attribute it doesn't name falls back to the BASE operation, never to the
// previous segment.
//
// The base operation exists so an unsegmented log needs no segments at all —
// it is the default, not a running accumulator. Anything a user wants carried
// across segments (a grid, a contest definition) is written into each segment
// by whatever creates them, because only the user knows that "I moved to a
// second park" is not "I am now at two parks".
//
// One map per SEGMENT, never per QSO. Overrides are rare — a handful in a
// 5000-QSO log — so this stays a short list and a binary search rather than
// 5000 copies of an operation.

import 'dart:convert';

import '../repo/qso_log.dart';
import 'models.dart';
import 'operation_station_calls.dart';
import 'qson_values.dart';

/// What a `start`/`break` row restates about the operation — polo's
/// `captureOperationParameters`, plus the location keys HaLo carries
/// (docs/design/locations.md: a grid without a coordinate must clear the
/// pair, so `lat`/`lon` travel with `grid`) and the STATION CALLS: `stationCall`
/// and the keys app-polo's shape keeps beside it ([poloStationCallKeys]).
///
/// The call is here and not on the operation alone because a log that changes
/// it has changed what is true from that point on, which is what a segment
/// says. app-polo lets the call change for the whole operation at once — it
/// had no segments when that was asked for — and then cannot say which
/// stretch ran under which call. A segment can, and everything downstream
/// (the exports' per-call fan-out, the scorers) reads the segment-effective
/// operation, so it gets the right answer per stretch for free.
///
/// The operator callsign is deliberately NOT here: an operator changes mid
/// segment, hands the key over and takes it back, none of which is a
/// statement about the stretch. It lives on the operation, per position, and
/// a contact records it as it is logged (`operation_operator.dart`).
const segmentOverrideKeys = ['stationCall', ...poloStationCallKeys, 'refs', 'grid', 'gridSource', 'lat', 'lon', 'state', 'county'];

/// The override a new segment row carries for [operationData]. Every key is
/// present, absent ones as explicit nulls: a segment is a complete statement
/// of what was true, and an omitted key would fall back to the base
/// operation — which is exactly what a stretch "with a grid but no exact
/// fix" must not do.
///
/// The station calls go in as stored, app-polo's keys with them: app-polo
/// merges this row over the operation, so a joined list here would be one
/// malformed call in its exports. A row naming `stationCall` without those
/// keys, as older builds write on an app-polo operation, holds its first call
/// alone and reads the others off the base operation.
Map<String, dynamic> segmentOverrideOf(Map<String, dynamic> operationData) => {for (final key in segmentOverrideKeys) key: operationData[key]};

/// [override] with its station calls sealed against the base operation's.
///
/// A row naming several calls in `stationCall` holds its stretch's whole
/// list, and gets them in app-polo's shape: app-polo merges the row over the
/// operation, so the joined list would be one station named "K8ERS, W8BKS"
/// for that stretch.
///
/// A row naming one call without app-polo's keys is sealed only when
/// [bare]: its keys are stated as absent. Written while the operation was not
/// in that shape, its call is its stretch's whole list; once the operation's
/// other calls sit beside `stationCall`, the row would read them too, and an
/// earlier stretch would gain calls that joined after it. So the rows are
/// sealed by whatever moves the operation into that shape
/// ([movesIntoPoloShape]), and only then: written on an operation already in
/// it, as older builds did, such a row means the first call of the base's
/// list and reads the others off it.
Map<String, dynamic> withCallsSealed(Map<String, dynamic> override, {required bool bare}) {
  if (!override.containsKey('stationCall') || hasPoloStationCalls(override)) return override;
  final calls = splitStationCalls(asQsonString(override['stationCall']) ?? '');
  if (calls.length > 1) return {...override, 'stationCall': calls.first, ...poloStationCallFields(calls)};
  if (!bare || poloStationCallKeys.any(override.containsKey)) return override;
  return {...override, for (final key in poloStationCallKeys) key: null};
}

/// Whether a write from [before] (null for a new operation) to [after] puts
/// several station calls in app-polo's shape ([hasPoloStationCalls]) — when
/// its segment rows need [withCallsSealed]. An operation that carries
/// app-polo's keys for one call is not yet in it: its rows were written
/// under one call, and the others a second call brings would reach them.
bool movesIntoPoloShape(Map<String, dynamic>? before, Map<String, dynamic> after) => hasPoloStationCalls(after) && !hasPoloStationCalls(before);

/// Whether [before] and [after] restate the same stretch, their station
/// calls compared as a list: moved into app-polo's shape, or respaced, they
/// still name the same station.
bool segmentRestatesSame(Map<String, dynamic> before, Map<String, dynamic> after) =>
    jsonEncode(segmentOverrideOf(_callsAsRead(before))) == jsonEncode(segmentOverrideOf(_callsAsRead(after)));

Map<String, dynamic> _callsAsRead(Map<String, dynamic> data) => {
  ...data,
  'stationCall': stationCallsOfData(data).join(', '),
  for (final key in poloStationCallKeys) key: null,
};

/// Whether an event row of [kind] opens a segment. `stop` (polo's kind for
/// the operation's end; `end` in older rows) closes the operation, so any
/// override it carries is ignored here — treating a stop as a boundary would
/// strand every QSO logged after it with no refs at all.
///
/// `pause` and `restart` are absent for the same reason and must stay absent:
/// stepping away and reopening a paused or completed operation resume the
/// stretch that was already running, and making either a boundary would
/// reset the log to the base operation every time the operator came back to
/// the radio.
bool eventKindOpensSegment(String? kind) => kind == 'break' || kind == 'start';

/// Whether [qso] is a row a segment starts at: a live `break`/`start` event
/// row carrying the operation that holds from it on.
bool qsoOpensSegment(Qso qso) => qso.isEvent && !qso.deleted && eventKindOpensSegment(qso.eventKind) && qso.event?['operation'] is Map<String, dynamic>;

/// One stretch of a log, and the operation that was true for it.
class OperationSegment {
  /// When this segment takes over. The first segment starts at the dawn of
  /// time so that a QSO logged before any event row still resolves.
  final int fromMillis;

  /// The full operation data for this stretch — the base operation with this
  /// segment's override applied. Not the previous segment's: overrides do not
  /// accumulate.
  final Map<String, dynamic> operation;

  const OperationSegment({required this.fromMillis, required this.operation});

  List<Map<String, dynamic>> get refs => ((operation['refs'] as List?) ?? const []).whereType<Map<String, dynamic>>().toList();

  Set<String> get refTypes => {
    for (final ref in refs)
      if (ref['type'] case final String type) type,
  };
}

/// An operation resolved into its segments.
///
/// Built once per scoring pass or export and then queried — [effectiveAt] is
/// the hot path, called once per QSO.
class SegmentedOperation {
  final List<OperationSegment> segments;

  const SegmentedOperation._(this.segments);

  /// Folds every `break`/`start` override in [qsos] over [operation].
  ///
  /// [qsos] need not be sorted; event rows are ordered by `startAtMillis`
  /// here, because the caller's list may exclude or reorder real QSOs and the
  /// segment boundaries have to be right regardless.
  ///
  /// A [QsoLog] names its segment rows itself ([QsoLog.segmentRows]), so the
  /// panel's rebuilds and every live check read a handful of rows rather
  /// than walk a log of tens of thousands each time.
  factory SegmentedOperation.from({required Map<String, dynamic> operation, required List<Qso> qsos}) {
    final overrides = [
      for (final qso in qsos is QsoLog ? qsos.segmentRows : qsos.where(qsoOpensSegment))
        (at: qso.startAtMillis ?? 0, override: qso.event!['operation'] as Map<String, dynamic>),
    ]..sort((a, b) => a.at.compareTo(b.at));

    // The base operation covers everything before the first override — and the
    // whole log when there are none, which is the overwhelmingly common case.
    final segments = <OperationSegment>[OperationSegment(fromMillis: -1 << 62, operation: operation)];
    for (final entry in overrides) {
      segments.add(
        OperationSegment(
          fromMillis: entry.at,
          // Over the BASE, not the previous segment. Each segment is an
          // independent statement of what was true; a grid set in segment one
          // does not leak into segment two just because two didn't mention it.
          operation: {...operation, ...entry.override},
        ),
      );
    }
    return SegmentedOperation._(segments);
  }

  /// Whether this operation has any segment overrides at all. Callers use it
  /// to skip segment-aware work entirely on the common single-segment log.
  bool get isSegmented => segments.length > 1;

  /// The operation as it stood at [startAtMillis].
  Map<String, dynamic> effectiveAt(int? startAtMillis) => segments[segmentIndexAt(startAtMillis)].operation;

  /// Which of [segments] covers [startAtMillis].
  int segmentIndexAt(int? startAtMillis) {
    if (segments.length == 1 || startAtMillis == null) return 0;

    // Rightmost segment whose boundary is at or before this instant. A QSO
    // sharing a timestamp with the event row that opens a segment belongs to
    // the NEW segment: the break is logged when the operator stops, so
    // anything at that instant is on the far side of it.
    var low = 0;
    var high = segments.length - 1;
    while (low < high) {
      final mid = (low + high + 1) ~/ 2;
      if (segments[mid].fromMillis <= startAtMillis) {
        low = mid;
      } else {
        high = mid - 1;
      }
    }
    return low;
  }

  /// The operation as it stands now — the last segment. What the logging panel
  /// gates its primary fields on, so a contest that ended at a break stops
  /// claiming the entry row.
  Map<String, dynamic> get current => segments.last.operation;

  /// The wire shape the scoring harness reads (`OperationSegmentPayload[]`).
  ///
  /// Worth sending only when [isSegmented] — the harness treats a single
  /// segment as no timeline at all, so a one-entry list is pure payload.
  List<Map<String, dynamic>> get payload => [
    for (final segment in segments) {'fromMillis': segment.fromMillis, 'operation': segment.operation},
  ];

  /// Every ref type on the base operation or any segment.
  ///
  /// Scorer selection uses this: a contest that only covers the back half of a
  /// log must still be invoked, and a scorer selected from the base operation
  /// alone never would be.
  Set<String> get allRefTypes => {for (final segment in segments) ...segment.refTypes};

  /// Every reference carried by any segment — one export is offered per
  /// entry, since an activity that supports multiple references produces a
  /// separate submission for each (§5.1.4).
  ///
  /// Deduped on `(type, ref)`: the same park across three segments is one
  /// export, not three.
  List<Map<String, dynamic>> get allRefs {
    final byIdentity = <String, Map<String, dynamic>>{};
    for (final segment in segments) {
      for (final ref in segment.refs) {
        byIdentity.putIfAbsent('${ref['type']}\u0000${ref['ref']}', () => ref);
      }
    }
    return byIdentity.values.toList();
  }

  /// Every station callsign this operation ran under, base and segments, in
  /// the order they first appear — what the exports fan out over.
  ///
  /// A log that changed call at a `break` owes each call its own files, and
  /// reading only the base operation would offer the last one's alone. Within
  /// ONE segment several calls are a multi-operator station, and each of those still claims that segment's whole
  /// log; ACROSS segments they are different stretches, and each call takes
  /// only the segments naming it.
  ///
  /// Never empty: an operation with no callsign at all yields `['']`, exactly
  /// as [Operation.stationCalls] does, so a caller fanning out over this still
  /// produces its one set of files.
  List<String> get allStationCalls {
    final seen = <String>{};
    final calls = [
      for (final segment in segments)
        for (final call in stationCallsOfData(segment.operation))
          if (call.isNotEmpty && seen.add(call)) call,
    ];
    return calls.isEmpty ? const [''] : calls;
  }

  /// Whether the segment covering [startAtMillis] was run under [stationCall].
  ///
  /// The export fan-out's per-call filter: a contact belongs in a call's files
  /// when the stretch it was made in named that call.
  bool segmentUses(int? startAtMillis, String stationCall) {
    final call = stationCall.trim().toUpperCase();
    if (call.isEmpty) return false;
    return stationCallsOfData(effectiveAt(startAtMillis)).contains(call);
  }

  /// The QSOs belonging to segments carrying [ref] — an export's default view.
  ///
  /// Matched on the REFERENCE, not its type: an operation that visited two
  /// parks yields two POTA exports, and each must contain only its own park's
  /// QSOs. Claiming contacts made at the other park, or in a stretch at
  /// neither, is a bad submission.
  List<Qso> qsosFor(List<Qso> qsos, Map<String, dynamic> ref) {
    final identity = '${ref['type']}\u0000${ref['ref']}';
    return [
      for (final qso in qsos)
        if (_refIdentitiesAt(qso.startAtMillis).contains(identity)) qso,
    ];
  }

  Set<String> _refIdentitiesAt(int? startAtMillis) => {
    for (final ref in ((effectiveAt(startAtMillis)['refs'] as List?) ?? const []).whereType<Map<String, dynamic>>()) '${ref['type']}\u0000${ref['ref']}',
  };
}
