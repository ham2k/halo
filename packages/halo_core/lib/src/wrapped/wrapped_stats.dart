// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Wrapped: the numbers behind a look back at an operator's UTC calendar year,
// app-polo's computeWrappedStats. The app draws them as slides; nothing here
// knows how.

import '../frame_yield.dart';
import '../ham/geo.dart';
import '../ham/grid.dart';
import '../ham/radio.dart';
import '../models/models.dart';
import '../models/qson_values.dart';
import '../models/segments.dart';

/// A year with fewer contacts than this makes a thin deck, and gets none.
const wrappedMinQsos = 50;

/// Gaps longer than this between two contacts count as time off the air.
const _onAirGapMillis = 30 * 60 * 1000;
const _hourMillis = 60 * 60 * 1000;

/// What makes an activation complete, as each program's extension scores it:
/// how many contacts, not counting dupes on the same band and mode, and
/// whether they must all fall on one UTC day (POTA and SOTA, however many
/// operations that day took) or in one operation. SOTA counts different
/// stations. A program not listed, or one whose threshold depends on
/// reference data this has no way to look up (ZLOTA), counts any activation
/// with a contact in it.
const _activationRules = <String, ({int Function(String ref) qsos, bool perDay, bool distinctCalls})>{
  'pota': (qsos: _ten, perDay: true, distinctCalls: false),
  'sota': (qsos: _four, perDay: true, distinctCalls: true),
  'wwff': (qsos: _fortyFour, perDay: false, distinctCalls: false),
  'blha': (qsos: _twentyFive, perDay: false, distinctCalls: false),
  'ela': (qsos: _twentyFive, perDay: false, distinctCalls: false),
  'bca': (qsos: _fifty, perDay: false, distinctCalls: false),
  'eca': (qsos: _fifty, perDay: false, distinctCalls: false),
  'wwbota': (qsos: _wwbotaQsos, perDay: false, distinctCalls: false),
};
int _four(String _) => 4;
int _ten(String _) => 10;
int _twentyFive(String _) => 25;
int _fortyFour(String _) => 44;
int _fifty(String _) => 50;

/// WWBOTA wants 10 contacts in its S5 and Z3 schemes, 25 everywhere else.
int _wwbotaQsos(String ref) {
  final parts = ref.split(RegExp(r'[/-]'));
  return parts.length > 1 && const {'S5', 'Z3'}.contains(parts[1]) ? 10 : 25;
}

/// The reference programs whose hunting counts: the location-based activity
/// extensions, by the ref type each logs for a hunted reference. A contact's
/// other refs, like the satellite it went through or a custom reference,
/// are not hunting.
const _huntedTypes = {'bca', 'blha', 'eca', 'ela', 'gma', 'llota', 'mota', 'pga', 'pota', 'siota', 'sota', 'tota', 'wca', 'wwbota', 'wwff', 'zlota'};

/// A key and how often it came up, most first in every list of them.
typedef WrappedCount = ({String key, int count});

/// A contact worth naming: whom, and when.
typedef WrappedMoment = ({String call, int startAtMillis});

/// A dot on the map: a rounded degree of latitude and longitude, and how
/// many contacts landed there.
typedef WrappedPoint = ({int lat, int lon, int count});

/// One program's references (POTA's parks, SOTA's summits…): how many
/// distinct ones, how many contacts or activations in all, and the ones
/// visited most.
typedef WrappedRefSummary = ({String program, int refCount, int count, String topRef, int topRefCount, List<WrappedCount> topRefs});

/// Wrapped covers a UTC calendar year, the way hams date their logs.
({int startMillis, int endMillis}) wrappedYearRange(int year) =>
    (startMillis: DateTime.utc(year).millisecondsSinceEpoch, endMillis: DateTime.utc(year + 1).millisecondsSinceEpoch);

/// The year Wrapped looks back on at [now]: in December the year ending,
/// and in January still the one just ended, for the stragglers.
int currentWrappedYear(DateTime now) {
  final utc = now.toUtc();
  return utc.month == DateTime.december ? utc.year : utc.year - 1;
}

/// Whether [now] is in Wrapped's season, December and January.
bool inWrappedSeason(DateTime now) {
  final month = now.toUtc().month;
  return month == DateTime.december || month == DateTime.january;
}

class WrappedStats {
  final int year;
  final int qsoCount;

  /// Whether the year has enough contacts for a deck ([wrappedMinQsos]).
  /// Everything below is empty when the year has no contacts at all.
  final bool eligible;

  final WrappedMoment? first;
  final WrappedMoment? last;
  final int operationCount;

  /// Every call the operator used, combined into one Wrapped.
  final List<WrappedCount> ourCalls;
  final int activeDays;

  /// The UTC date (`2026-05-01`) with the most contacts.
  final WrappedCount? busiestDay;
  final int onAirMinutes;

  /// The most contacts logged within any 60 minutes, and when that hour began.
  final ({int count, int? startAtMillis}) bestHour;
  final List<WrappedCount> bands;

  /// For each band, how many contacts were made on each kHz of it.
  final Map<String, Map<int, int>> bandFrequencies;
  final List<WrappedCount> modes;

  /// `Phone`, `CW` or `Digital` ([superModeForMode]): USB and LSB are both phone.
  final List<WrappedCount> modeFamilies;

  /// Contacts by local weekday (0 Sunday … 6 Saturday) and local hour.
  final List<List<int>> hourOfWeek;
  final int uniqueCalls;
  final List<WrappedCount> topCalls;

  /// Stations worked exactly once.
  final int onceCalls;
  final int entityCount;

  /// Entity prefixes never worked before this year, in plain order.
  final List<String> newEntities;
  final List<WrappedCount> topEntities;

  /// The entity name the contacts carry for each entity prefix worked, where any did.
  final Map<String, String> entityNames;

  /// Continent codes (`EU`, `NA`…) the contacts carry, in plain order.
  final List<String> continents;
  final ({int totalKm, ({double km, String call, int startAtMillis})? longest}) distance;
  final List<WrappedPoint> mapPoints;
  final List<WrappedPoint> ourPoints;
  final int gridSquareCount;

  /// The Maidenhead fields (`AA` to `RR`) worked into, in plain order.
  final List<String> fields;
  final int ourGridSquareCount;

  /// Complete activations only, as each program scores them; largest program first.
  final List<WrappedRefSummary> activations;

  /// References hunted, largest program first; `count` is contacts, an N-fer once.
  final List<WrappedRefSummary> hunted;
  final String? longestCall;

  /// For each letter a worked station's own call ends in, the call worked most.
  final Map<String, String> endings;

  const WrappedStats({
    required this.year,
    required this.qsoCount,
    required this.eligible,
    this.first,
    this.last,
    this.operationCount = 0,
    this.ourCalls = const [],
    this.activeDays = 0,
    this.busiestDay,
    this.onAirMinutes = 0,
    this.bestHour = (count: 0, startAtMillis: null),
    this.bands = const [],
    this.bandFrequencies = const {},
    this.modes = const [],
    this.modeFamilies = const [],
    this.hourOfWeek = const [],
    this.uniqueCalls = 0,
    this.topCalls = const [],
    this.onceCalls = 0,
    this.entityCount = 0,
    this.newEntities = const [],
    this.topEntities = const [],
    this.entityNames = const {},
    this.continents = const [],
    this.distance = (totalKm: 0, longest: null),
    this.mapPoints = const [],
    this.ourPoints = const [],
    this.gridSquareCount = 0,
    this.fields = const [],
    this.ourGridSquareCount = 0,
    this.activations = const [],
    this.hunted = const [],
    this.longestCall,
    this.endings = const {},
  });
}

/// The year's numbers from [qsos]: contacts, and each operation's start and
/// break rows, even from before the year — they say where each stretch of a
/// roving operation was, and which references it activated. [operations]
/// holds each operation's data by uuid; [priorEntities] the entity prefixes
/// worked before this year.
///
/// Hour-of-day habits use the operator's own clock (a "night owl" is about
/// their night, not UTC's): [utcOffsetMinutes] fixes it, or the device's
/// local time zone is used.
WrappedStats computeWrappedStats({
  required List<Qso> qsos,
  required int year,
  Map<String, Map<String, dynamic>> operations = const {},
  Iterable<String> priorEntities = const [],
  int? utcOffsetMinutes,
}) {
  final steps = _wrappedStatsSteps(
    qsos: qsos,
    year: year,
    operations: operations,
    priorEntities: priorEntities.toSet(),
    utcOffsetMinutes: utcOffsetMinutes,
  ).iterator;
  Object? last;
  while (steps.moveNext()) {
    last = steps.current;
  }
  return last! as WrappedStats;
}

/// [computeWrappedStats] in steps, pausing between them so the UI keeps
/// drawing while a big log is counted. [onProgress] hears how far along it
/// is, from 0 to 1. Once [isCancelled] says so it stops at the next pause and
/// returns null.
Future<WrappedStats?> computeWrappedStatsGradually({
  required List<Qso> qsos,
  required int year,
  Map<String, Map<String, dynamic>> operations = const {},
  Iterable<String> priorEntities = const [],
  int? utcOffsetMinutes,
  void Function(double fraction)? onProgress,
  bool Function()? isCancelled,
}) async {
  final steps = _wrappedStatsSteps(
    qsos: qsos,
    year: year,
    operations: operations,
    priorEntities: priorEntities.toSet(),
    utcOffsetMinutes: utcOffsetMinutes,
  ).iterator;
  final frames = FrameYield();
  while (steps.moveNext()) {
    final step = steps.current;
    if (step is WrappedStats) return step;
    onProgress?.call(step as double);
    if (frames.due) {
      await frames.pause();
      if (isCancelled?.call() ?? false) return null;
    }
  }
  throw StateError('Wrapped stats ended without a result');
}

const _qsosPerStep = 250;

/// Yields the fraction of contacts counted so far every [_qsosPerStep], then
/// the [WrappedStats].
Iterable<Object> _wrappedStatsSteps({
  required List<Qso> qsos,
  required int year,
  required Map<String, Map<String, dynamic>> operations,
  required Set<String> priorEntities,
  int? utcOffsetMinutes,
}) sync* {
  final range = wrappedYearRange(year);
  final yearQsos = [
    for (final qso in qsos)
      if (!qso.deleted && !qso.isEvent && (qso.startAtMillis ?? -1) >= range.startMillis && qso.startAtMillis! < range.endMillis) qso,
  ]..sort((a, b) => a.startAtMillis!.compareTo(b.startAtMillis!));

  final eligible = yearQsos.length >= wrappedMinQsos;
  if (yearQsos.isEmpty) {
    yield WrappedStats(year: year, qsoCount: 0, eligible: false);
    return;
  }

  // A rover's operation keeps only its latest stop; its segments say where
  // each contact was made.
  final eventsByOperation = <String, List<Qso>>{};
  for (final qso in qsos) {
    if (qsoOpensSegment(qso)) (eventsByOperation[qso.operationUuid] ??= []).add(qso);
  }
  final segmented = <String, SegmentedOperation>{};

  final ourCalls = <String, int>{};
  final theirCalls = <String, int>{};
  final bands = <String, int>{};
  final bandFrequencies = <String, Map<int, int>>{};
  final modes = <String, int>{};
  final days = <String, int>{};
  final operationUuids = <String>{};
  final entities = <String, int>{};
  final entityNames = <String, String>{};
  final continents = <String>{};
  final hourOfWeek = List.generate(7, (_) => List.filled(24, 0));
  final hunted = <String, Map<String, int>>{};
  final huntedQsos = <String, int>{};
  final activationContacts = <String, Set<String>>{};
  final mapPoints = <String, int>{};
  final ourPoints = <String, int>{};
  final gridSquares = <String>{};
  final fields = <String>{};
  final ourGridSquares = <String>{};
  var totalKm = 0.0;
  ({double km, String call, int startAtMillis})? longest;
  String? longestCall;
  var onAirMillis = 0;

  for (var i = 0; i < yearQsos.length; i++) {
    if (i > 0 && i % _qsosPerStep == 0) yield i / yearQsos.length;
    final qso = yearQsos[i];
    final at = qso.startAtMillis!;
    final theirCall = qso.theirCall;
    final ourCall = qso.ourCall;
    final operation = segmented
        .putIfAbsent(
          qso.operationUuid,
          () => SegmentedOperation.from(operation: operations[qso.operationUuid] ?? const {}, qsos: eventsByOperation[qso.operationUuid] ?? const []),
        )
        .effectiveAt(at);

    operationUuids.add(qso.operationUuid);
    if (ourCall.isNotEmpty) _increment(ourCalls, ourCall);
    if (theirCall.isNotEmpty) {
      _increment(theirCalls, theirCall);
      if (longestCall == null || theirCall.length > longestCall.length) longestCall = theirCall;
    }
    final band = qso.band;
    if (band != null && band.isNotEmpty) {
      _increment(bands, band);
      final freq = qso.freq;
      if (freq != null && freq > 0) _increment(bandFrequencies[band] ??= {}, freq.round());
    }
    final mode = qso.mode;
    if (mode != null && mode.isNotEmpty) _increment(modes, mode);
    final day = DateTime.fromMillisecondsSinceEpoch(at, isUtc: true).toIso8601String().substring(0, 10);
    _increment(days, day);

    final entity = qso.theirEntityPrefix;
    if (entity != null && entity.isNotEmpty) {
      _increment(entities, entity);
      if (qso.theirEntityName case final name? when name.isNotEmpty) entityNames.putIfAbsent(entity, () => name);
    }
    if (qso.theirContinent case final continent? when continent.isNotEmpty) continents.add(continent.toUpperCase());

    final local = _localTime(at, utcOffsetMinutes);
    hourOfWeek[local.weekday % 7][local.hour]++;

    final huntedHere = <String>{};
    for (final ref in qso.refs) {
      final type = ref['type'], key = ref['ref'];
      if (type is! String || key is! String || key.isEmpty || !_huntedTypes.contains(type)) continue;
      _increment(hunted[type] ??= {}, key);
      huntedHere.add(type);
    }
    // A 3-fer is one contact, not three.
    for (final type in huntedHere) {
      _increment(huntedQsos, type);
    }

    if (theirCall.isNotEmpty) {
      for (final ref in (operation['refs'] as List?) ?? const []) {
        if (ref is! Map) continue;
        final type = ref['type'], key = ref['ref'];
        if (type is! String || key is! String || key.isEmpty || !type.endsWith('Activation') || type == 'customActivation') continue;
        final program = type.substring(0, type.length - 'Activation'.length);
        final rule = _activationRules[program];
        final group = [program, key, (rule?.perDay ?? false) ? day : qso.operationUuid].join('\u0001');
        (activationContacts[group] ??= {}).add((rule?.distinctCalls ?? false) ? theirCall : '$theirCall ${qso.band} ${qso.mode}');
      }
    }

    // Our end: the contact's own, else the operation's as it stood then
    // (docs/design/locations.md: a coordinate outranks its grid).
    final operationGrid = asQsonString(operation['grid']);
    final ourGrid = qso.ourGrid ?? operationGrid;
    final ourLocation =
        qso.ourLocation ?? locationFromLatLon(operation['lat'], operation['lon']) ?? (operationGrid == null ? null : gridToLocation(operationGrid));
    final theirLocation = qso.theirLocation;
    if (ourLocation != null && theirLocation != null) {
      final km = distanceOnEarthKm(ourLocation, theirLocation);
      totalKm += km;
      if (longest == null || km > longest.km) longest = (km: km, call: theirCall, startAtMillis: at);
    }
    if (theirLocation != null) {
      _increment(mapPoints, '${theirLocation.latitude.round()},${theirLocation.longitude.round()}');
      // From the location itself: the rounded dot can land in the next field over.
      fields.add(_maidenheadField(theirLocation));
    }
    // Looked-up grids count too, as everywhere else in the app.
    final theirGrid = qso.theirGrid;
    if (theirGrid != null && theirGrid.length >= 4 && !isPlaceholderGrid(theirGrid)) gridSquares.add(theirGrid.substring(0, 4).toUpperCase());
    if (ourGrid != null && ourGrid.length >= 4 && !isPlaceholderGrid(ourGrid)) ourGridSquares.add(ourGrid.substring(0, 4).toUpperCase());
    if (ourLocation != null) _increment(ourPoints, '${ourLocation.latitude.round()},${ourLocation.longitude.round()}');

    if (i + 1 < yearQsos.length) {
      final gap = yearQsos[i + 1].startAtMillis! - at;
      if (gap <= _onAirGapMillis) onAirMillis += gap;
    }
  }

  // An activation is a reference in one operation, or on one UTC day, and
  // only counts once it reaches its program's threshold.
  final activations = <String, Map<String, int>>{};
  activationContacts.forEach((group, contacts) {
    final [program, ref, _] = group.split('\u0001');
    final needed = _activationRules[program]?.qsos(ref) ?? 1;
    if (contacts.length >= needed) _increment(activations[program] ??= {}, ref);
  });

  final families = <String, int>{};
  modes.forEach((mode, count) {
    final family = superModeForMode(mode) ?? mode;
    families[family] = (families[family] ?? 0) + count;
  });

  final rankedCalls = _ranked(theirCalls);
  final first = yearQsos.first, last = yearQsos.last;
  yield WrappedStats(
    year: year,
    qsoCount: yearQsos.length,
    eligible: eligible,
    first: (call: first.theirCall, startAtMillis: first.startAtMillis!),
    last: (call: last.theirCall, startAtMillis: last.startAtMillis!),
    operationCount: operationUuids.length,
    ourCalls: _ranked(ourCalls),
    activeDays: days.length,
    busiestDay: _ranked(days).first,
    onAirMinutes: (onAirMillis / 60000).round(),
    bestHour: _bestHourRate(yearQsos),
    bands: _ranked(bands),
    bandFrequencies: bandFrequencies,
    modes: _ranked(modes),
    modeFamilies: _ranked(families),
    hourOfWeek: hourOfWeek,
    uniqueCalls: theirCalls.length,
    topCalls: rankedCalls.take(5).toList(),
    onceCalls: theirCalls.values.where((count) => count == 1).length,
    entityCount: entities.length,
    newEntities: [
      for (final key in entities.keys)
        if (!priorEntities.contains(key)) key,
    ]..sort(),
    topEntities: _ranked(entities).take(5).toList(),
    entityNames: entityNames,
    continents: continents.toList()..sort(),
    distance: (totalKm: totalKm.round(), longest: longest),
    mapPoints: _pointList(mapPoints),
    ourPoints: _pointList(ourPoints),
    gridSquareCount: gridSquares.length,
    fields: fields.toList()..sort(),
    ourGridSquareCount: ourGridSquares.length,
    activations: _summarizeRefs(activations, null),
    hunted: _summarizeRefs(hunted, huntedQsos),
    longestCall: longestCall,
    endings: _callEndings(rankedCalls),
  );
}

/// The 20° by 10° Maidenhead field a location is in, like `FN`.
String _maidenheadField(GridLocation location) {
  final col = ((location.longitude + 180) / 20).floor().clamp(0, 17);
  final row = ((location.latitude + 90) / 10).floor().clamp(0, 17);
  return String.fromCharCodes([65 + col, 65 + row]);
}

/// The most contacts logged within any 60 minutes, and when that hour began.
({int count, int? startAtMillis}) _bestHourRate(List<Qso> sorted) {
  ({int count, int? startAtMillis}) best = (count: 0, startAtMillis: null);
  var start = 0;
  for (var end = 0; end < sorted.length; end++) {
    while (sorted[end].startAtMillis! - sorted[start].startAtMillis! >= _hourMillis) {
      start++;
    }
    final count = end - start + 1;
    if (count > best.count) best = (count: count, startAtMillis: sorted[start].startAtMillis);
  }
  return best;
}

/// For each program (POTA, SOTA…): how many distinct references, the one
/// visited most, and the few visited most after it. [counts] replaces the
/// sum of visits as `count`, where a visit is not the unit (an N-fer hunted).
List<WrappedRefSummary> _summarizeRefs(Map<String, Map<String, int>> byProgram, Map<String, int>? counts) {
  final summaries = <WrappedRefSummary>[
    for (final MapEntry(key: program, value: refs) in byProgram.entries)
      if (_ranked(refs) case final top)
        (
          program: program,
          refCount: refs.length,
          count: counts?[program] ?? refs.values.fold<int>(0, (sum, count) => sum + count),
          topRef: top.first.key,
          topRefCount: top.first.count,
          topRefs: top.take(9).toList(),
        ),
  ];
  return summaries..sort((a, b) => b.refCount.compareTo(a.refCount));
}

/// For each letter a worked station's own call ends in, the call worked most
/// ([ranked] is most first). A portable prefix or suffix isn't theirs:
/// VE3/K1ABC/P ends in C.
Map<String, String> _callEndings(List<WrappedCount> ranked) {
  final endings = <String, String>{};
  for (final (:key, count: _) in ranked) {
    final base = baseCallOf(key);
    final letter = (base.isEmpty ? key : base).substring((base.isEmpty ? key : base).length - 1);
    if (RegExp('^[A-Z]\$').hasMatch(letter)) endings.putIfAbsent(letter, () => key);
  }
  return endings;
}

List<WrappedPoint> _pointList(Map<String, int> counts) => [
  for (final MapEntry(:key, value: count) in counts.entries)
    if (key.split(',') case [final lat, final lon]) (lat: int.parse(lat), lon: int.parse(lon), count: count),
];

/// The weekday (1 Monday … 7 Sunday) and hour of [millis] on the operator's clock.
({int weekday, int hour}) _localTime(int millis, int? utcOffsetMinutes) {
  final time = utcOffsetMinutes == null
      ? DateTime.fromMillisecondsSinceEpoch(millis)
      : DateTime.fromMillisecondsSinceEpoch(millis + utcOffsetMinutes * 60000, isUtc: true);
  return (weekday: time.weekday, hour: time.hour);
}

void _increment<K>(Map<K, int> counts, K key) => counts[key] = (counts[key] ?? 0) + 1;

/// Most first, ties in plain character order, so the same log always ranks
/// the same way.
List<WrappedCount> _ranked(Map<String, int> counts) {
  final list = [for (final MapEntry(:key, value: count) in counts.entries) (key: key, count: count)];
  return list..sort((a, b) => b.count != a.count ? b.count.compareTo(a.count) : a.key.compareTo(b.key));
}

/// Which kind of operator the clock says they are, from [hourOfWeek]'s
/// weekday × hour grid of local times: `nightOwl`, `earlyBird`, `lunchBreak`,
/// `weekendWarrior` or `anytime`, or null for no contacts at all. The first
/// rule that fits wins, so the more specific ones come first: a weekend
/// night owl is still a night owl.
String? wrappedTimePersona(List<List<int>> hourOfWeek) {
  final total = hourOfWeek.fold(0, (sum, hours) => sum + hours.fold(0, (sum, count) => sum + count));
  if (total == 0) return null;
  for (final rule in _timeRules) {
    var count = 0;
    for (final (weekday, hours) in hourOfWeek.indexed) {
      if (rule.weekdays != null && !rule.weekdays!.contains(weekday)) continue;
      for (final (hour, n) in hours.indexed) {
        if (rule.hours == null || rule.hours!.contains(hour)) count += n;
      }
    }
    if (count / total >= rule.share) return rule.key;
  }
  return 'anytime';
}

const _timeRules = <({String key, Set<int>? hours, Set<int>? weekdays, double share})>[
  (key: 'nightOwl', hours: {21, 22, 23, 0, 1, 2, 3}, weekdays: null, share: 0.35),
  (key: 'earlyBird', hours: {4, 5, 6, 7, 8}, weekdays: null, share: 0.3),
  (key: 'lunchBreak', hours: {11, 12, 13}, weekdays: null, share: 0.35),
  (key: 'weekendWarrior', hours: null, weekdays: {0, 6}, share: 0.6),
];
