// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Domain models are thin typed views over QSON maps — the JSON stays the
// source of truth (it is what syncs and what plugins see), the getters just
// give the core and UI a safe way in.

import 'dart:convert';

import '../ham/dxcc_entities.dart';
import '../ham/geo.dart';
import '../ham/grid.dart';
import '../ham/radio.dart' show isIncompleteCall;
import 'operation_title.dart';
import 'qson_values.dart';

/// Whether [call] carries `T` or `TEST` as a whole SEGMENT — `KI2D/T`,
/// `KI2D/TEST`, `KI2D/T/P`, but never `W1AW/TESTER`.
///
/// The one definition of "this is test data", shared by [Operation.isTestOperation]
/// and by the travelled clock's write gate. Segments, not a suffix: a
/// substring match would opt `W1AW/TESTER` in, and matching only the LAST
/// segment would miss `KI2D/T/P`, where the operator said `T` and then added
/// a portable modifier.
///
/// Both `T` and `TEST` count. Neither is a standard modifier — those are
/// `/P`, `/M`, `/MM`, `/AM` — so nothing a real operator signs with is
/// swept in by accident.
/// [Qso.hasIncompleteCall] for a record still in its QSON form — one that
/// crossed the extension bridge, or a draft not yet saved.
bool qsonHasIncompleteCall(Map<String, dynamic>? qso) => isIncompleteCall(asQsonString(asQsonMap(qso?['their'])?['call']) ?? '');

bool isTestCall(String call) => call.toUpperCase().split('/').any((segment) => segment == 'T' || segment == 'TEST');

/// The `gridSource` of a location an operation's refs placed — app-polo's
/// value, which it re-derives the same way (see `locationFollowsRefs`). A
/// location from any other source was stated by the operator or a device,
/// and the refs never override it.
const refsGridSource = 'refs';

/// The square a `refs` location shows for its stored [grid]: at most six
/// characters, however many an older record stored, or null when the stored
/// value is not a locator — then the reader derives one from the pair as it
/// would for any other source.
String? refsGridForDisplay(String? grid) {
  final stored = grid?.trim();
  if (stored == null || !isWellFormedGrid(stored)) return null;
  final normalized = normalizeGrid(stored);
  return normalized.length > 6 ? normalized.substring(0, 6) : normalized;
}

/// The `gridSource` of a location taken from the device's own position.
const gpsGridSource = 'gps';

/// How many decimal places a GPS fix is stored with: about a metre, which is
/// all a phone's receiver can honestly claim, and all a contact needs.
const capturedFixDecimals = 5;

/// The operation fields that state [fix] as where the station is: the
/// coordinate rounded to [capturedFixDecimals], and the locator for it at the
/// operator's [GridPrecision].
Map<String, dynamic> gpsLocationData(GridLocation fix) {
  double round(double value) => double.parse(value.toStringAsFixed(capturedFixDecimals));
  final lat = round(fix.latitude);
  final lon = round(fix.longitude);
  return {'grid': gridForLocation(lat, lon), 'gridSource': gpsGridSource, 'lat': lat, 'lon': lon};
}

/// A logging session: one station, one setup, one stretch of time.
class Operation {
  final String uuid;
  final Map<String, dynamic> data;
  final int qsoCount;
  final int? startAtMillisMin;
  final int? startAtMillisMax;
  final bool deleted;
  final bool synced;

  /// See `Operations.purged` (database.dart) — set only alongside [deleted]
  /// when this operation was purged rather than merely deleted.
  final bool purged;

  /// Device-local state that never syncs — e.g. cached day/operation scoring
  /// summaries written by `ScoringService` under the `scoring` key. Distinct
  /// from `data`, which is the QSON blob that syncs to the server.
  final Map<String, dynamic> localData;

  const Operation({
    required this.uuid,
    required this.data,
    this.qsoCount = 0,
    this.startAtMillisMin,
    this.startAtMillisMax,
    this.deleted = false,
    this.synced = false,
    this.purged = false,
    this.localData = const {},
  });

  /// Every station call, comma-separated — app-polo's several
  /// ([stationCallsOfData]) joined with ", ", and a list stored in one field
  /// as it is stored.
  String get stationCall => _poloStationCalls(data)?.join(', ') ?? asQsonString(data['stationCall']) ?? '';

  /// The station callsigns this operation was run under, in the order they
  /// were entered. Usually one; several when a multi-operator station logs
  /// everything in a single operation and each call owes its own submission.
  /// Read by [stationCallsOfData], which takes app-polo's shape as well.
  ///
  /// Always at least one entry — an operation with no callsign at all yields
  /// `['']` rather than an empty list, so callers that fan out over this
  /// still produce their one set of results instead of silently none.
  List<String> get stationCalls => stationCallsOfData(data);

  /// True when any of [stationCalls] is a test call — the operator's own
  /// signal that this operation is for testing, not a real activation.
  /// Changes title, export filenames, spotting and deletion behavior, and is
  /// what the travelled clock may write to at all; see [isTestCall].
  bool get isTestOperation => stationCalls.any(isTestCall);

  /// The keys of the operator's own choices in [data], and the keys a ref
  /// sets to `false` to rule the same thing out (see [refsForbidding]).
  static const assistanceKey = 'assistance';
  static const selfSpottingKey = 'selfSpotting';

  /// Whether spotting services and other outside sources of information may
  /// be used. Absent means allowed: every operation set up before the choice
  /// existed was run that way. A ref that forbids it wins over the
  /// operator's choice, which stays stored for when that ref is removed.
  bool get assistance => dataAllows(data, assistanceKey);

  /// Whether features that report the operator's own frequency may be used,
  /// on the same terms as [assistance].
  bool get selfSpotting => dataAllows(data, selfSpottingKey);

  /// [assistance] or [selfSpotting], by [key], read from an operation's
  /// [data] as hook payloads carry it (`operationPayloadFor`) — for the
  /// places that hold the map rather than the [Operation].
  static bool dataAllows(Map<String, dynamic> data, String key) =>
      data[key] != false && !(asQsonList(data['refs']) ?? const []).any((ref) => ref is Map && ref[key] == false);

  /// The refs whose rules forbid [key] — an activity or contest that states
  /// `{key: false}` on its ref, as a contest's non-assisted category does.
  List<Map<String, dynamic>> refsForbidding(String key) => [
    for (final ref in refs)
      if (ref[key] == false) ref,
  ];

  /// The user's own title, entered via the operation details dialog —
  /// distinct from [title], which holds the ref-generated one. Empty when
  /// the user hasn't set one.
  String get userTitle => asQsonString(data['userTitle']) ?? '';

  /// The generated title, built from the operation's refs (activity/contest
  /// info) and persisted on save (`ActivitiesView.saveAndClose`,
  /// `app/lib/tools/operation_title.dart`). Empty until the first save after
  /// refs produce a suggestion.
  String get title => asQsonString(data['title']) ?? '';
  String? get grid => asQsonString(data['grid']);

  /// The operation's exact position, when the location it was set from knew
  /// one — a GPS fix, or the published coordinate of a park/summit ref that
  /// was adopted. Null when [grid] came from the operator typing one, which
  /// is all the precision there is in that case.
  ///
  /// Where this is set it is authoritative and [grid] is display only: a
  /// writer that states a grid replaces this pair in the same write — with
  /// the square's own center where that is all it has (see
  /// [locationForStatedGrid]) — so the two never disagree about where the
  /// station is.
  GridLocation? get exactLocation => locationFromLatLon(data['lat'], data['lon']);

  /// Where the station is, as well as this operation knows — its
  /// [exactLocation] if it has one, otherwise the center of its [grid].
  /// What distance, bearing and the map measure from.
  GridLocation? get location => exactLocation ?? gridToLocation(grid);

  /// The locator to show for this operation, at the operator's
  /// [GridPrecision] when it holds a real coordinate, its stored [grid]
  /// otherwise (see [gridForDisplay]).
  ///
  /// A location its refs placed ([refsGridSource]) shows the stored grid
  /// whatever the setting: its pair is the park's published point, which says
  /// where the park is, not where in it the station stands, so it claims no
  /// more than the six characters stored beside it.
  String? get displayGrid {
    if (data['gridSource'] == refsGridSource) {
      if (refsGridForDisplay(grid) case final stated?) return stated;
    }
    return gridForDisplay(lat: data['lat'], lon: data['lon'], grid: grid);
  }

  List<Map<String, dynamic>> get refs =>
      (asQsonList(data['refs']) ?? const []).whereType<Map<dynamic, dynamic>>().map((r) => r.cast<String, dynamic>()).toList();

  /// The ref-derived title/subtitle fragments `OperationTitleService` cached
  /// under `localData['titleSuggestion']` — device-
  /// local like `scoring`, since it's cheaply regenerable from `refs`. A UI
  /// layer localizes the "for"/"at" prepositions and assembles the final
  /// sentence (this model has no BuildContext to do that itself) — that
  /// assembled result is what gets persisted into [title] on save.
  OperationTitleFragments get titleFragments {
    final cached = localData['titleSuggestion'];
    if (cached is! Map) return const OperationTitleFragments();
    return OperationTitleFragments(
      title: asQsonString(cached['title']) ?? '',
      forText: asQsonString(cached['for']) ?? '',
      atText: asQsonString(cached['at']) ?? '',
      subtitle: asQsonString(cached['subtitle']) ?? '',
    );
  }

  DateTime? get startAtMax => startAtMillisMax == null ? null : DateTime.fromMillisecondsSinceEpoch(startAtMillisMax!, isUtc: true);

  /// Falls back to app-polo's older `createdOnMillis` spelling, which
  /// operations synced from a long-lived polo install still carry (polo does
  /// the same on read — `operationsDB.js`). Without the fallback an
  /// operation with no QSOs has no date at all to sort by, so every legacy
  /// empty operation collapses to the bottom of the home list together.
  int? get createdAtMillis => asQsonNum(data['createdAtMillis'] ?? data['createdOnMillis'])?.toInt();

  /// Revision stamp, set by the repositories on every local write (app-polo
  /// convention: it lives in the QSON so it round-trips through sync). Same
  /// legacy fallback as [createdAtMillis] — this one decides which side of a
  /// sync merge wins, so a null would make a legacy record look revision-less.
  int? get updatedAtMillis => asQsonNum(data['updatedAtMillis'] ?? data['updatedOnMillis'])?.toInt();

  /// The lifecycle status (`operation_lifecycle.dart`), mirrored to the
  /// `status` column. Null for every operation written by a build without
  /// the lifecycle and for everything app-polo writes; the sweep derives one on its first pass.
  String? get status => asQsonString(data['status']);

  /// When [status] was last written — the app clock, since it lines up with
  /// QSO times. Stands in for "last sign of life" on an operation that was
  /// started but never logged into.
  ///
  /// The edit-reverts rule deliberately does NOT restamp it: the stamp
  /// records when the operator declared the log done, and an edit
  /// contradicts that declaration rather than renewing it.
  int? get statusAtMillis => asQsonNum(data['statusAtMillis'])?.toInt();

  /// When an export or upload last left the app — restamped on every send,
  /// so a re-export also restarts the week before the sweep archives the
  /// log. Kept in `data` only — the
  /// archive sweep's candidate set is `status = 'processed'`, a handful of
  /// rows, so decoding those blobs is free.
  ///
  /// Survives a revert to [OperationStatus.completed], so a later comparison
  /// can still ask what changed since the log was sent.
  int? get processedAtMillis => asQsonNum(data['processedAtMillis'])?.toInt();
}

/// The callsigns in one operation's `stationCall` field — see
/// [Operation.stationCalls], whose contract this is. Split out so a field
/// still being TYPED can be read by the same rules as a stored one.
///
/// Commas and spaces both separate calls, as app-polo reads its list: a call
/// holds no space, and one typed with a space in it would otherwise read as
/// one station here and two there.
List<String> splitStationCalls(String raw) {
  final parts = [
    for (final part in raw.split(_stationCallSeparators))
      if (part.trim().isNotEmpty) part.trim().toUpperCase(),
  ];
  // Deduped, order preserved: "N0DEV, N0DEV" is a typo, not a request for
  // two identical sets of files that would then collide on filename.
  final seen = <String>{};
  final unique = [
    for (final call in parts)
      if (seen.add(call)) call,
  ];
  return unique.isEmpty ? const [''] : unique;
}

/// The station calls an operation's (or a segment's) [data] lists — the
/// contract of [Operation.stationCalls].
///
/// Two shapes. app-polo writes the first call in `stationCall` and the rest
/// in `stationCallPlusArray`, with the whole list as typed in
/// `allStationCalls`, and HaLo writes several calls the same way
/// ([withStationCalls]). The other shape holds them all in `stationCall`,
/// comma-separated: an operation still stored that way, or a segment row
/// restating a joined list, reads correctly through this too. Read as
/// `stationCall` alone, an operation in app-polo's shape is the first call's
/// only: the other calls get no files, and the first call's files claim the
/// contacts the operators made with each other, as QSOs with itself.
List<String> stationCallsOfData(Map<String, dynamic>? data) => _poloStationCalls(data) ?? splitStationCalls(asQsonString(data?['stationCall']) ?? '');

/// app-polo's several calls, or null when [data] is not in its shape.
///
/// Only while `stationCall` holds one call and `allStationCalls` still
/// starts with it, as app-polo writes the three keys together. A segment
/// inherits the base operation's keys it does not restate, and a
/// `stationCallPlusArray` read under a segment's own call would put the
/// base's calls on a stretch run under another.
List<String>? _poloStationCalls(Map<String, dynamic>? data) {
  final plus = asQsonList(data?['stationCallPlusArray']);
  if (plus == null || plus.isEmpty) return null;
  final first = splitStationCalls(asQsonString(data?['stationCall']) ?? '');
  if (first.length != 1 || first.single.isEmpty) return null;
  final all = splitStationCalls(asQsonString(data?['allStationCalls']) ?? '');
  if (all.first != first.single) return null;
  return splitStationCalls([first.single, ...plus.whereType<String>()].join(','));
}

final _stationCallSeparators = RegExp(r'[,\s]+');

/// Whether [data] holds several station calls in app-polo's shape
/// ([poloStationCallKeys]), as [stationCallsOfData] reads them.
bool hasPoloStationCalls(Map<String, dynamic>? data) => _poloStationCalls(data) != null;

/// The keys app-polo keeps beside `stationCall` for an operation's station
/// calls ([stationCallsOfData]). It writes them on every change to the calls,
/// one call included; HaLo writes them for several calls, and keeps them on
/// an operation that has them ([withStationCalls]).
const poloStationCallKeys = ['stationCallPlusArray', 'allStationCalls', 'stationCallPlus'];

/// [data] with every station call in `stationCall`, comma-separated, and
/// app-polo's keys gone: the one shape a hook reads, however the operation
/// stores them. [data] itself when those keys hold nothing, as a segment's
/// explicit nulls do: rebuilt, a list stored in one field would come back
/// re-spaced and a missing call as `''`. With app-polo's keys left in, a hook splitting
/// `stationCall` sees its first call alone, and one reading both shapes
/// counts the others twice.
Map<String, dynamic> withJoinedStationCalls(Map<String, dynamic> data) {
  if (!poloStationCallKeys.any((key) => data[key] != null)) return data;
  return {
    for (final MapEntry(:key, :value) in data.entries)
      if (!poloStationCallKeys.contains(key)) key: value,
    'stationCall': stationCallsOfData(data).join(', '),
  };
}

/// One contact. QSON shape (same as app-polo):
/// `{our: {call, sent}, their: {call, sent}, freq, band, mode,
///   startAtMillis, notes, refs: [...]}`
class Qso {
  final String uuid;
  final String operationUuid;
  final Map<String, dynamic> data;
  final bool deleted;

  /// See `Operation.purged`.
  final bool purged;

  /// Cached scoring results (DESIGN.md §4: the `scoring` hook runs batched
  /// and caches its per-QSO verdicts here, keyed by rule — e.g. `dupe`,
  /// `dxcc`, `bandsAndModes` — so list rendering never waits on the JS
  /// runtime). `null` until `ScoringService` has scored this operation.
  final String? scoreCache;

  const Qso({required this.uuid, required this.operationUuid, required this.data, this.deleted = false, this.purged = false, this.scoreCache});

  Map<String, dynamic>? get scores {
    if (scoreCache == null) return null;
    try {
      final decoded = jsonDecode(scoreCache!);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> get _our => asQsonMap(data['our']) ?? const {};
  Map<String, dynamic> get _their => asQsonMap(data['their']) ?? const {};

  Map<String, dynamic> get _theirGuess => asQsonMap(_their['guess']) ?? const {};

  String get ourCall => asQsonString(_our['call']) ?? '';

  /// Our own grid at the time of this QSO, when captured — QSON allows the
  /// station to move mid-operation (e.g. a location change across a break),
  /// so consumers like the Map tab prefer this over `Operation.grid` when
  /// present. The operator states it in either QSO editor's Our Grid field;
  /// imports and sync carry it too.
  String? get ourGrid => asQsonString(_our['grid']);

  /// Our exact position at the time of this QSO, when captured — the same
  /// relationship to [ourGrid] that [Operation.location] has to
  /// `Operation.grid`, and the same precedence: where it is set it is what
  /// distance, bearing and the map use. ADIF's `MY_LAT`/`MY_LON` land here on
  /// import.
  GridLocation? get ourExactLocation => locationFromLatLon(_our['lat'], _our['lon']);

  /// Where we were for this QSO as well as the QSO itself knows — its own
  /// coordinate, else the center of its own [ourGrid]. Null when the QSO
  /// records no location of its own, which is the usual case: the operation's
  /// location answers for it then.
  GridLocation? get ourLocation => ourExactLocation ?? gridToLocation(ourGrid);

  /// The locator to show for our end of this QSO — at the operator's
  /// [GridPrecision] when it carries a real coordinate (see
  /// [gridForDisplay]).
  String? get ourDisplayGrid => gridForDisplay(lat: _our['lat'], lon: _our['lon'], grid: ourGrid);

  /// Station Configuration's "Track Station Info for each QSO" — the
  /// transceiver/antenna/CW key display name captured at log time, when the
  /// operator has that field turned on. Null whenever tracking is off, the
  /// field isn't selected, or nothing was designated to capture from.
  String? get ourRig => asQsonString(_our['rig']);
  String? get ourAntenna => asQsonString(_our['antenna']);
  String? get ourKey => asQsonString(_our['key']);

  /// Who was at the key, and in which operating position, when this contact
  /// was made — both empty on a contact made by a plain single-operator
  /// station, which names no operator apart from [ourCall] and sits in no
  /// position. See `operation_operator.dart` for what a position is.
  String get ourOperatorCall => asQsonString(_our['operatorCall']) ?? '';
  String get ourMultiIdentifier => asQsonString(_our['multiIdentifier']) ?? '';

  /// The SO2R radio — `A` or `B` — this contact was logged from, or null
  /// for one logged outside SO2R.
  String? get ourRadio => asQsonString(_our['radio']);

  String get theirCall => asQsonString(_their['call']) ?? '';
  // `guess` (the merged lookup result) stays nested rather than flattened
  // onto `their`,
  // matching lib-qson-tools' `AnnotatedCallInfo` type; a manually
  // entered/edited top-level value always wins over the guess.
  String? get theirName => asQsonString(_their['name']) ?? asQsonString(_theirGuess['name']);
  String? get theirGrid => asQsonString(_their['grid']) ?? asQsonString(_theirGuess['grid']);

  /// The other station's exact position, when something knew one — imported
  /// ADIF `LAT`/`LON`, or a callsign lookup that reported coordinates
  /// (`their.guess.lat`/`.lon`, which QRZ and the Ham2K lookup both fill in).
  ///
  /// An ENTERED grid suppresses a guessed coordinate, rather than the usual
  /// entered-beats-guess coalescing done field by field: an operator who
  /// types `their.grid` is correcting the lookup, and pairing their square
  /// with the lookup's coordinate would put the station back at the address
  /// they just overrode. An entered coordinate still wins over an entered
  /// grid — same precedence as everywhere else.
  ///
  /// A country-file centroid is not a coordinate at either level — see
  /// [locationFromGuess]. A synced QSO carries one on `their` itself, not only
  /// on `their.guess`, so the top-level pair goes through the same rule rather
  /// than being trusted for being top-level.
  GridLocation? get theirExactLocation {
    if (locationFromGuess(_their) case final entered?) return entered;
    if (asQsonString(_their['grid']) != null) return null;
    return locationFromGuess(_theirGuess);
  }

  /// Where the other station was: [theirExactLocation], else [theirGrid]'s
  /// square, else [theirState]'s centroid, else the entity's. Which of the
  /// lookup's fields still stand beside the operator's entries, the refs and
  /// a portable call is settled where the guess is made
  /// (extensions/core/lookups/src/resolveGuess.ts) — never here.
  GridLocation? get theirLocation => locationForQsoInfo(exact: theirExactLocation, grid: theirGrid, entityPrefix: theirEntityPrefix, state: theirState);

  String? get theirState => asQsonString(_their['state']) ?? asQsonString(_theirGuess['state']);
  // Both set by the callsign-annotation lookup step (`annotateCallsign`) —
  // `entityPrefix` identifies the DXCC entity for the QSO row's DX/domestic
  // column, `flag` is that entity's emoji flag, resolved JS-side
  // (extensions/core/lookups/src/annotate.ts). A record written elsewhere
  // names the entity by `dxccCode` alone (an ADIF record, or one imported
  // before the importer read it) or names it and stores no flag (a guess
  // synced from app-polo); both are read against dxcc_entities.dart, so a
  // record shows the same entity and flag whoever wrote it.

  /// The stored entity prefix when it is one, else the entity the record's
  /// DXCC code names, else the stored value as it stands.
  String? get theirEntityPrefix => _entityField == 'dxccCode' ? entityPrefixByDxccCode[_theirDxccCode] : _storedEntityPrefix;

  /// The stored flag, or the flag of the entity [theirEntityPrefix] names.
  String? get theirFlag =>
      asQsonString(_their['flag']) ??
      asQsonString(_theirGuess['flag']) ??
      switch (_entityField) {
        'dxccCode' => entityFlagByDxccCode[_theirDxccCode],
        'entityPrefix' => entityFlagByDxccCode[dxccCodeByEntityPrefix[_storedEntityPrefix]],
        _ => null,
      };

  String? get _storedEntityPrefix => asQsonString(_their['entityPrefix']) ?? asQsonString(_theirGuess['entityPrefix']);

  /// A DXCC code is an integer by definition: a fractional or exponent value is
  /// junk a peer wrote, and truncating it would land on a neighbouring entity.
  int? get _theirDxccCode => _integralDxccCode(_their['dxccCode']) ?? _integralDxccCode(_theirGuess['dxccCode']);

  static int? _integralDxccCode(Object? value) {
    final n = asQsonNum(value);
    return n != null && n == n.truncateToDouble() ? n.toInt() : null;
  }

  /// Which stored field names the entity. The code first: an ADIF PFX is a
  /// WPX prefix, and one with a digit can coincide with another entity's
  /// prefix (PFX "KP4" on a station in DXCC 291 is in the US, not Puerto
  /// Rico). Null when neither names a known entity.
  String? get _entityField {
    if (entityPrefixByDxccCode.containsKey(_theirDxccCode)) return 'dxccCode';
    if (dxccCodeByEntityPrefix.containsKey(_storedEntityPrefix)) return 'entityPrefix';
    return null;
  }

  /// The DXCC entity's name and two-letter continent code (`NA`, `EU`…), from
  /// the same callsign annotation — or, for an ADIF import, its COUNTRY and
  /// CONT fields.
  String? get theirEntityName => asQsonString(_their['entityName']) ?? asQsonString(_theirGuess['entityName']);
  String? get theirContinent => asQsonString(_their['continent']) ?? asQsonString(_theirGuess['continent']);

  /// The marker emoji the Callsign Notes lookup reported for this station,
  /// as looked up at logging time — only ever a guess (nothing enters one),
  /// and the FIRST note's marker alone, even when the call appears in
  /// several (`combineNotes` keeps the run across notes in the note text,
  /// not here).
  String? get theirNoteEmoji => asQsonString(_theirGuess['emoji']);
  String? get sentRST => asQsonString(_our['sent']);
  String? get receivedRST => asQsonString(_their['sent']);

  /// The contest/activity exchange the other station sent (QSON `their.exchange`,
  /// alongside their RST) — a serial number, name, zone, etc. HaLo has no
  /// exchange input field yet, so today this is populated only via import/sync
  /// or a lookup guess; the QSO row shows it after the signal reports.
  String? get theirExchange => asQsonString(_their['exchange']) ?? asQsonString(_theirGuess['exchange']);

  /// The exchange we sent (QSON `our.exchange`) — a contest's serial number,
  /// or a serial-plus-grid. Only a contest whose exchange varies per QSO
  /// projects one here (a fixed exchange lives on the operation, not the
  /// QSO); the QSO row shows it ahead of [theirExchange] when present.
  String? get ourExchange => asQsonString(_our['exchange']);

  /// The other station's transmit power in watts — nested under `their`
  /// (unlike [power], which is ours and lives top-level), matching how
  /// `sentRST`/`receivedRST` split. Nothing in HaLo captures this at log
  /// time; the ADIF import target for `RX_PWR` (`adif_to_qson.dart`) is the
  /// only writer today.
  num? get theirPower => asQsonNum(_their['power']);

  /// Whether the value returned for `their[field]` (e.g. `'name'`, `'grid'`,
  /// `'state'`, `'entityPrefix'`, `'flag'`) is coming from the nested `guess`
  /// rather than an entered value — true exactly when the coalescing getters
  /// above fell back to the guess (no top-level value). Callers like the QSO
  /// row use it to render guessed-but-unconfirmed values more faintly.
  ///
  /// A value derived from the entity (a [theirFlag] with none stored, a
  /// [theirEntityPrefix] read off the DXCC code) is as sure as the field
  /// naming the entity: guessed when that field is itself only guessed.
  bool theirFieldIsGuessed(String field) {
    final derived = switch (field) {
      'flag' => asQsonString(_their['flag']) == null && asQsonString(_theirGuess['flag']) == null && theirFlag != null,
      'entityPrefix' => _entityField == 'dxccCode',
      _ => false,
    };
    if (!derived) return asQsonString(_their[field]) == null && asQsonString(_theirGuess[field]) != null;
    // Judged by the same parse the getter read it with: a malformed entered
    // value the getter skipped must not pass as the entered one here.
    return switch (_entityField) {
      'dxccCode' => _integralDxccCode(_their['dxccCode']) == null,
      'entityPrefix' => asQsonString(_their['entityPrefix']) == null,
      _ => false,
    };
  }

  double? get freq => asQsonNum(data['freq'])?.toDouble();
  String? get band => asQsonString(data['band']);
  String? get mode => asQsonString(data['mode']);
  String? get notes => asQsonString(data['notes']);

  /// Whether [notes] says anything. A blank note is no note: an edit form
  /// saves its untouched field as `''`.
  bool get hasNotes => (notes ?? '').trim().isNotEmpty;

  /// Our transmit power in watts — top-level, alongside [freq]/[band]/[mode],
  /// matching QSON convention elsewhere in the ecosystem (app-polo) rather
  /// than nesting under `our`. Station Configuration's "Track Station Info
  /// for each QSO" captures it at log time; the ADIF import target for
  /// `TX_PWR` (`adif_to_qson.dart`) writes here too, so an imported QSO may
  /// carry this even when HaLo's own tracking is off.
  ///
  /// A QSO imported by an older build, or synced from a client that never
  /// converted `TX_PWR`, stores this as a raw String, which
  /// [asQsonNum] parses rather than rejecting.
  num? get power => asQsonNum(data['power']);

  int? get startAtMillis => asQsonNum(data['startAtMillis'])?.toInt();
  DateTime? get startAt => startAtMillis == null ? null : DateTime.fromMillisecondsSinceEpoch(startAtMillis!, isUtc: true);

  /// See `Operation.updatedAtMillis`.
  int? get updatedAtMillis => asQsonNum(data['updatedAtMillis'])?.toInt();

  List<Map<String, dynamic>> get refs =>
      (asQsonList(data['refs']) ?? const []).whereType<Map<dynamic, dynamic>>().map((r) => r.cast<String, dynamic>()).toList();

  /// The QSON key under which a QSO says a contest serial it carries was
  /// also sent by another position (docs/design/contests.md §5.8.1). Set at
  /// commit, kept through edits and sync like any other field; nothing
  /// clears it, since the number that went out cannot be unsent.
  static const serialConflictKey = 'serialConflict';

  /// See [serialConflictKey].
  bool get serialConflict => data[serialConflictKey] == true;

  /// Start/break/end markers ride the QSO timeline as pseudo-QSOs with
  /// `band == 'event'`, same convention as web-lofi/app-polo — see
  /// `event`/`eventKind`. They interleave with real QSOs via `startAtMillis`
  /// and are excluded from scoring, export, and the operation's QSO count.
  bool get isEvent => band == 'event';

  /// Whether this counts as an actual contact for QSO counts/numbering/
  /// per-band/per-mode stats — excludes event markers and soft-deleted QSOs.
  bool get isRealContact => !isEvent && !deleted;

  /// Whether [theirCall] was logged as not fully copied ([isIncompleteCall]).
  /// A real contact still — it counts, numbers and exports — but no scorer
  /// ever sees it (`ScoringService`).
  bool get hasIncompleteCall => qsonHasIncompleteCall(data);

  Map<String, dynamic>? get event => asQsonMap(data['event']);

  /// The event's kind, e.g. `'start'`, `'break'`, `'stop'` (`'end'` in older
  /// rows). Null for real QSOs.
  String? get eventKind => asQsonString(event?['event']);
}

/// Whether a TODO [event] is checked off: `data.done` when it is set, the
/// bare `done` older logs carry only when it is not — app-polo's
/// `event.data?.done ?? event.done`. OR-ing the two instead disagrees with
/// polo on the record polo writes when it unchecks an older TODO (`done:
/// true` left beside `data: {done: false}`), which polo shows open.
bool eventTodoDone(Map<String, dynamic>? event) => (asQsonMap(event?['data'])?['done'] ?? event?['done']) == true;
