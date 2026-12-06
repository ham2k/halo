// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The QSO list's list-wide pass: the Number column's values and every
// column's width, worked out once over the whole log and cached between
// rebuilds.

part of 'qso_list.dart';

/// The RST column's guaranteed minimum — CW/RTTY's 3-digit RS(T) on both
/// sides.
const String _rstMinSample = '599 599';

/// The list-wide numbering, column widths and day-grouping [_QsoListState]
/// computes with an O(qsos) pass — walking every QSO plus a handful of real
/// text-layout measurements. Cached against [_QsoListMetricsKey] so an
/// unrelated rebuild (a keystroke elsewhere in the operation view, a focus
/// change) reuses the last pass instead of redoing it: on a long log this is
/// the difference between a rebuild that's free and one that stutters.
class _QsoListMetrics {
  final List<int> numbers;
  final double numberWidth;
  final double callsignWidth;
  final double dxStateWidth;
  final double freqWidth;
  final double rstWidth;
  final double exchangeWidth;
  final double sentWidth;
  final double refsWidth;

  /// Whether notes markers are all the refs column holds — what lets the
  /// column plan rank it below the exchange.
  final bool refsAreNotesOnly;
  final int hzDigits;
  final bool usesMultipleModes;
  final List<int> dayKeys;
  final List<List<int>> dayGroups;

  /// For each `restart` row, by uuid, the time of the live row before it in
  /// the whole log — what its "Restarted after" gap is measured from.
  final Map<String, int> restartedFrom;

  /// For each `stop` or `end` row, by uuid, what the whole log held when it
  /// closed — what its "Finished, with 141 QSOs in 3h 23m" reads.
  final Map<String, OperationFinishedWith> finishedWith;

  const _QsoListMetrics({
    required this.numbers,
    required this.numberWidth,
    required this.callsignWidth,
    required this.dxStateWidth,
    required this.freqWidth,
    required this.rstWidth,
    required this.exchangeWidth,
    required this.sentWidth,
    required this.refsWidth,
    required this.refsAreNotesOnly,
    required this.hzDigits,
    required this.usesMultipleModes,
    required this.dayKeys,
    required this.dayGroups,
    required this.restartedFrom,
    required this.finishedWith,
  });
}

/// Everything [_QsoListMetrics] is derived from, besides `context` itself:
/// the text styles the columns are measured in, the ambient style
/// `textWidth` folds them onto, and the text scaler, gathered here since
/// they can only be read in build. Two keys are equal exactly when a
/// recompute would produce the same metrics, so `qsos`/`activityControls`
/// compare by identity — the list-wide passes only ever care about the actual
/// objects a rebuild reused, not about deep content equality, which would
/// cost as much as the pass it's meant to skip. The styles compare by value:
/// `Theme.of` hands back a new theme on rebuilds that change nothing the
/// columns are measured in, and keyed on that, the pass would run on every
/// keystroke anywhere in the operation view.
class _QsoListMetricsKey {
  final List<Qso> qsos;
  final List<Qso>? log;
  final List<Map<String, dynamic>> activityControls;
  final String? ourEntityPrefix;
  final DxFlags dxFlags;
  final bool showQsoNumbers;
  final _MetricsStyles styles;
  final TextStyle ambient;
  final TextScaler textScaler;

  const _QsoListMetricsKey({
    required this.qsos,
    required this.log,
    required this.activityControls,
    required this.ourEntityPrefix,
    required this.dxFlags,
    required this.showQsoNumbers,
    required this.styles,
    required this.ambient,
    required this.textScaler,
  });

  bool matches(_QsoListMetricsKey other) => identical(qsos, other.qsos) && identical(log, other.log) && matchesLog(other);

  /// The log the columns are sized and the rows numbered over.
  List<Qso> get whole => log ?? qsos;

  /// Whether [other] has the same whole log and sizes it the same way,
  /// whichever of its rows are shown.
  bool matchesLog(_QsoListMetricsKey other) => identical(whole, other.whole) && sizesAlike(other);

  /// Whether [other] sizes its whole log the same way, whatever that log is.
  bool sizesAlike(_QsoListMetricsKey other) =>
      identical(activityControls, other.activityControls) &&
      ourEntityPrefix == other.ourEntityPrefix &&
      dxFlags == other.dxFlags &&
      showQsoNumbers == other.showQsoNumbers &&
      styles == other.styles &&
      ambient == other.ambient &&
      textScaler == other.textScaler;
}

/// How many times a [QsoList] has run its whole-log metrics pass, for a test
/// that a find's keystroke does not run it again.
@visibleForTesting
int qsoListWholeLogPasses = 0;

/// The text styles the list's columns are measured in.
typedef _MetricsStyles = ({TextStyle mono, TextStyle monoDim, TextStyle callStyle});

/// One list's metrics, in two parts cached apart: what the whole log decides
/// (numbering, column widths, event-row gaps — O(log) with text
/// measurements), and what the rows shown decide (their numbers and day
/// groups — O(shown)). A find narrowing the list changes the rows shown on
/// every keystroke and the whole log on none, so without the split each
/// keystroke walks and measures every contact in the operation.
///
/// A log that changed only by contacts edited in place or added at the end —
/// what logging one, or its lookup landing, makes of it — carries the whole
/// log's part forward ([_LogMetrics.carriedTo]) instead of walking it again.
class _QsoListMetricsCache {
  _QsoListMetricsKey? _key;
  _QsoListMetrics? _metrics;
  _QsoListMetricsKey? _logKey;
  _LogMetrics? _log;

  _QsoListMetrics of(_QsoListMetricsKey key, {required BuildContext context}) {
    final cached = _metrics;
    if (cached != null && _key!.matches(key)) return cached;
    var log = _log;
    if (log == null || !_logKey!.matchesLog(key)) {
      final carried = log != null && _logKey!.sizesAlike(key) ? log.carriedTo(key, context: context) : null;
      log = _log = carried ?? _computeLogMetrics(context: context, key: key);
      _logKey = key;
    }
    _key = key;
    return _metrics = log.shown(key.qsos);
  }
}

/// The Number column's value for each of [qsos]: a running count of real
/// contacts, so an event marker interspersed in the timeline, or a deleted
/// contact, doesn't consume a number — it repeats the one before it.
List<int> qsoListNumbers(List<Qso> qsos) {
  final numbers = List<int>.filled(qsos.length, 0);
  var runningNumber = 0;
  for (var i = 0; i < qsos.length; i++) {
    if (qsos[i].isRealContact) runningNumber++;
    numbers[i] = runningNumber;
  }
  return numbers;
}

/// How many contacts edited in place a log may differ by and still carry its
/// metrics forward. Logging one and its lookup landing touch one or two; a
/// change past this is a bulk edit — an import, a batch of lookups — which
/// is rare enough to take the whole log's pass.
const _carriedEdits = 16;

/// The whole log's part of [_QsoListMetrics]: everything but which rows are
/// shown. The numbering and widths come from the whole log so a find
/// narrowing the list never renumbers a row or shifts a column under the
/// operator.
class _LogMetrics {
  final List<Qso> log;
  final List<int> numbers;
  final _ColumnTally tally;
  final _EventWalk walk;
  final double numberWidth;
  final double callsignWidth;
  final double dxStateWidth;
  final double freqWidth;
  final double rstWidth;
  final double exchangeWidth;
  final double sentWidth;
  final double refsWidth;
  final bool refsAreNotesOnly;
  final int hzDigits;
  final bool usesMultipleModes;

  _LogMetrics({
    required this.log,
    required this.numbers,
    required this.tally,
    required this.walk,
    required this.numberWidth,
    required this.callsignWidth,
    required this.dxStateWidth,
    required this.freqWidth,
    required this.rstWidth,
    required this.exchangeWidth,
    required this.sentWidth,
    required this.refsWidth,
    required this.refsAreNotesOnly,
    required this.hzDigits,
    required this.usesMultipleModes,
    ({List<int> keys, List<List<int>> groups})? days,
  }) : _knownDays = days;

  Map<String, int> get restartedFrom => walk.restartedFrom;
  Map<String, OperationFinishedWith> get finishedWith => walk.finishedWith;

  /// Each contact's number, by uuid: built on a find's first keystroke, and
  /// read by every keystroke after it.
  late final Map<String, int> _numberOf = {for (var i = 0; i < log.length; i++) log[i].uuid: numbers[i]};

  /// The whole log's day groups, for every time the list shows all of it:
  /// found the first time it is, then carried forward with the rest.
  ({List<int> keys, List<List<int>> groups})? _knownDays;
  ({List<int> keys, List<List<int>> groups}) get _days => _knownDays ??= _dayGroupsOf(log);

  /// The metrics with [qsos] shown: the whole log, or a find's matches in it.
  _QsoListMetrics shown(List<Qso> qsos) {
    final all = identical(qsos, log);
    final days = all ? _days : _dayGroupsOf(qsos);
    return _QsoListMetrics(
      numbers: all ? numbers : [for (final qso in qsos) _numberOf[qso.uuid] ?? 0],
      numberWidth: numberWidth,
      callsignWidth: callsignWidth,
      dxStateWidth: dxStateWidth,
      freqWidth: freqWidth,
      rstWidth: rstWidth,
      exchangeWidth: exchangeWidth,
      sentWidth: sentWidth,
      refsWidth: refsWidth,
      refsAreNotesOnly: refsAreNotesOnly,
      hzDigits: hzDigits,
      usesMultipleModes: usesMultipleModes,
      dayKeys: days.keys,
      dayGroups: days.groups,
      restartedFrom: restartedFrom,
      finishedWith: finishedWith,
    );
  }

  /// These metrics for [key]'s log, when it is this one with a few contacts
  /// replaced where they stand and rows added at the end, worked out from
  /// those rows alone: exactly what [_computeLogMetrics] would make of it.
  /// Null when the log moved any other way — a row inserted, dropped or
  /// moved, an event row edited, a contact deleted or restored or moved in
  /// time — and the whole log has to be walked again.
  _LogMetrics? carriedTo(_QsoListMetricsKey key, {required BuildContext context}) {
    final next = key.whole;
    if (next.length < log.length) return null;
    final edited = <int>[];
    for (var i = 0; i < log.length; i++) {
      if (identical(log[i], next[i])) continue;
      if (edited.length == _carriedEdits) return null;
      edited.add(i);
    }
    final tally = this.tally.copy();
    for (final i in edited) {
      final (was, now) = (log[i], next[i]);
      // Numbering, day groups and the event rows' gaps read nothing else.
      if (was.isEvent || now.isEvent || was.deleted != now.deleted || was.startAtMillis != now.startAtMillis) return null;
      tally
        ..count(was, key, -1)
        ..count(now, key, 1);
    }
    var numbers = this.numbers;
    var walk = this.walk;
    var days = _knownDays;
    if (next.length > log.length) {
      final added = next.sublist(log.length);
      numbers = List.of(numbers);
      var running = numbers.isEmpty ? 0 : numbers.last;
      walk = walk.copy();
      for (final qso in added) {
        if (qso.isRealContact) running++;
        numbers.add(running);
        walk.step(qso);
        tally.count(qso, key, 1);
      }
      if (days != null) days = _dayGroupsExtended(days, next, from: log.length);
    }
    return _finishLogMetrics(context: context, key: key, log: next, numbers: numbers, tally: tally, walk: walk, days: days);
  }
}

/// The event rows' share of the whole log's pass, walked in log order: the
/// gap each `restart` row reads, and what each `stop` or `end` row closed
/// with. Over the whole log, so a find narrowing the list never makes a gap
/// reach back to whichever match happens to precede it.
class _EventWalk {
  _EventWalk() : restartedFrom = {}, finishedWith = {};

  _EventWalk._(this.restartedFrom, this.finishedWith, this._liveAt, this._openedAt, this._contacts);

  final Map<String, int> restartedFrom;
  final Map<String, OperationFinishedWith> finishedWith;
  int? _liveAt;
  int? _openedAt;
  var _contacts = 0;

  /// A walk to extend: the maps a list already shows are never written into.
  _EventWalk copy() => _EventWalk._({...restartedFrom}, {...finishedWith}, _liveAt, _openedAt, _contacts);

  void step(Qso qso) {
    if (_liveAt != null && qso.isEvent && qso.eventKind == 'restart') restartedFrom[qso.uuid] = _liveAt!;
    if (qso.deleted) return;
    final at = qso.startAtMillis;
    _liveAt = at ?? _liveAt;
    if (qso.isEvent) {
      final kind = qso.eventKind;
      if (kind == 'start' && at != null && (_openedAt == null || at < _openedAt!)) _openedAt = at;
      if ((kind == 'stop' || kind == 'end') && _openedAt != null) finishedWith[qso.uuid] = (contacts: _contacts, fromMillis: _openedAt!);
    } else {
      _contacts++;
      if (at != null && (_openedAt == null || at < _openedAt!)) _openedAt = at;
    }
  }
}

/// How many rows hold each length of one column's text, with the first text
/// of each length: the column is as wide as the longest. Counted rather
/// than kept as a maximum alone, so a contact edited in place can leave the
/// tally as exactly as one added joins it. The columns are monospaced, so
/// any text of the longest length measures the same.
class _Lengths {
  _Lengths() : _counts = [], _samples = [];

  _Lengths._(this._counts, this._samples);

  final List<int> _counts;
  final List<String?> _samples;

  _Lengths copy() => _Lengths._([..._counts], [..._samples]);

  void count(String text, int by) => countValue(text.length, by, text);

  /// For a column sized by a number rather than a text: the largest held.
  void countValue(int value, int by, [String sample = '']) {
    while (_counts.length <= value) {
      _counts.add(0);
      _samples.add(null);
    }
    final held = _counts[value] += by;
    if (held == 0) {
      _samples[value] = null;
    } else {
      _samples[value] ??= sample;
    }
  }

  /// The largest length or value any row holds, 0 with none.
  int get most {
    for (var value = _counts.length - 1; value > 0; value--) {
      if (_counts[value] > 0) return value;
    }
    return 0;
  }

  /// A text of the [most] length, empty with none.
  String get longest => _samples.isEmpty ? '' : _samples[most] ?? '';
}

/// What the column widths are worked out from, over every contact the list
/// can show a row for — deleted ones included, which still show,
/// struck-through, whenever the "show deleted QSOs" toggle is on: one
/// [_Lengths] per column, plus the modes in use and the rows that turn a
/// column on.
class _ColumnTally {
  _ColumnTally()
    : call = _Lengths(),
      band = _Lengths(),
      freq = _Lengths(),
      hz = _Lengths(),
      exchange = _Lengths(),
      sent = _Lengths(),
      rst = _Lengths(),
      flag = _Lengths(),
      state = _Lengths(),
      refIcons = _Lengths(),
      refCount = _Lengths(),
      badges = _Lengths(),
      modes = {},
      unexpectedSidebands = 0,
      refsOrConflicts = 0;

  _ColumnTally._(
    this.call,
    this.band,
    this.freq,
    this.hz,
    this.exchange,
    this.sent,
    this.rst,
    this.flag,
    this.state,
    this.refIcons,
    this.refCount,
    this.badges,
    this.modes,
    this.unexpectedSidebands,
    this.refsOrConflicts,
  );

  final _Lengths call;
  final _Lengths band;

  /// The frequencies as the row draws them without their Hz part, kept by
  /// the frequency itself; the Hz part is the same length on every row.
  final _Lengths freq;
  final _Lengths hz;
  final _Lengths exchange;
  final _Lengths sent;
  final _Lengths rst;
  final _Lengths flag;
  final _Lengths state;
  final _Lengths refIcons;
  final _Lengths refCount;
  final _Lengths badges;
  final Map<String, int> modes;
  int unexpectedSidebands;
  int refsOrConflicts;

  _ColumnTally copy() => _ColumnTally._(
    call.copy(),
    band.copy(),
    freq.copy(),
    hz.copy(),
    exchange.copy(),
    sent.copy(),
    rst.copy(),
    flag.copy(),
    state.copy(),
    refIcons.copy(),
    refCount.copy(),
    badges.copy(),
    {...modes},
    unexpectedSidebands,
    refsOrConflicts,
  );

  /// One Hz precision for the whole list, enough for every frequency in it.
  int get hzDigits => hz.most;

  /// [qso] counted in, with [by] 1, or out again, with -1, exactly as it
  /// was counted in. Event rows have no columns.
  void count(Qso qso, _QsoListMetricsKey key, int by) {
    if (qso.isEvent) return;
    final refCounts = qsoRefCountsByType(qso, key.activityControls);
    refIcons.countValue(refCounts.length, by);
    badges.countValue(refCounts.length + (qso.serialConflict ? 1 : 0) + (qso.hasNotes ? 1 : 0), by);
    if (refCounts.isNotEmpty || qso.serialConflict) refsOrConflicts += by;
    var largestRefCount = 0;
    for (final entry in refCounts.values) {
      if (entry.count > largestRefCount) largestRefCount = entry.count;
    }
    refCount.countValue(largestRefCount, by);
    call.count(qso.theirCall, by);
    final khz = qso.freq;
    if (khz == null) {
      // Band only renders when the QSO has no frequency, and a QSO with
      // neither shows [_noBandLabel] there — which still has to be measured,
      // or the column collapses on a list made only of those.
      band.count(qso.band ?? _noBandLabel, by);
    } else {
      // Exactly what the row draws, grouping and the sub-MHz case included —
      // this measures the column, so anything narrower here under-reserves it.
      final parts = freqDisplayParts(khz, hzDigits: 3);
      final whole = int.parse(parts.mhz) > 0 ? '${parts.mhz}$frequencyMark${parts.khz}' : int.parse(parts.khz).toString();
      freq.count(whole, by);
      var digits = 3;
      while (digits > 0 && parts.hz![digits - 1] == '0') {
        digits--;
      }
      hz.countValue(digits, by);
    }
    exchange.count(qso.theirExchange ?? '', by);
    sent.count(_sentExchange(qso), by);
    rst.count('${qso.sentRST ?? ''} ${qso.receivedRST ?? ''}', by);
    // The DISPLAYED mode, so an operation that worked USB on 20m and LSB on
    // 40m counts as one mode and doesn't grow a Mode column repeating "SSB".
    final mode = displayMode(qso.mode, freqKHz: khz, band: qso.band);
    if (mode != null) {
      final held = (modes[mode] ?? 0) + by;
      held == 0 ? modes.remove(mode) : modes[mode] = held;
    }
    if (isUnexpectedSideband(qso.mode, freqKHz: khz, band: qso.band)) unexpectedSidebands += by;
    final dxState = _dxStateContentFor(qso, key.ourEntityPrefix, key.dxFlags);
    if (dxState != null) (dxState.isFlag ? flag : state).count(dxState.text, by);
  }
}

/// [days] — the day groups of [log]'s first [from] rows — with the rest of
/// [log] grouped onto them. The lists [days] holds are never written into: a
/// list already showing them may still be reading them.
({List<int> keys, List<List<int>> groups}) _dayGroupsExtended(({List<int> keys, List<List<int>> groups}) days, List<Qso> log, {required int from}) {
  final keys = [...days.keys];
  final groups = [...days.groups];
  if (groups.isNotEmpty) groups.last = [...groups.last];
  for (var i = from; i < log.length; i++) {
    final millis = log[i].startAtMillis ?? 0;
    final dayKey = millis - (millis % _dayInMillis);
    if (keys.isEmpty || keys.last != dayKey) {
      keys.add(dayKey);
      groups.add([]);
    }
    groups.last.add(i);
  }
  return (keys: keys, groups: groups);
}

/// The O(log) numbering/column-width pass over [key]'s whole log — real
/// text-layout measurements, expensive enough on a long log to stutter if
/// redone on every rebuild. Called only on a cache miss the log cannot be
/// carried over; see [_QsoListMetricsCache].
_LogMetrics _computeLogMetrics({required BuildContext context, required _QsoListMetricsKey key}) {
  qsoListWholeLogPasses++;
  final whole = key.whole;
  final tally = _ColumnTally();
  final walk = _EventWalk();
  for (final qso in whole) {
    walk.step(qso);
    tally.count(qso, key, 1);
  }
  return _finishLogMetrics(context: context, key: key, log: whole, numbers: qsoListNumbers(whole), tally: tally, walk: walk);
}

/// The widths [tally] sizes the columns to, measured: a handful of real
/// text layouts, whatever the log's length.
_LogMetrics _finishLogMetrics({
  required BuildContext context,
  required _QsoListMetricsKey key,
  required List<Qso> log,
  required List<int> numbers,
  required _ColumnTally tally,
  required _EventWalk walk,
  ({List<int> keys, List<List<int>> groups})? days,
}) {
  final (:mono, :monoDim, :callStyle) = key.styles;
  // `numbers` only ever increases, so its last value is its max.
  final maxNumber = numbers.isEmpty ? 0 : numbers.last;
  final longestCall = tally.call.longest;
  // Seeded at the floor, then widened for anything longer a QSO actually holds.
  final longestRst = tally.rst.most > _rstMinSample.length ? tally.rst.longest : _rstMinSample;
  final longestFlag = tally.flag.longest;
  final longestState = tally.state.longest;
  final longestExchange = tally.exchange.longest;
  final longestSent = tally.sent.longest;

  // Column widths are computed once for the whole list so every row lines
  // up, per the issue: "wide enough to fit the largest number"/"longest
  // callsign in all qsos" — DX/State and the Name column right after it
  // are no exception (ham2k/halo-dist#186): a QSO with neither a flag
  // nor a state must still reserve that column's width, or Name starts at
  // a different x position on every row depending on its neighbors.
  // `formatNumber` adds locale thousands separators ("1,252"), wider
  // than the bare digits — measuring those instead of the string that
  // actually renders is what let a 4-digit count wrap onto a second
  // line (HALO-258).
  final numberWidth = key.showQsoNumbers ? textWidth(context, formatNumber(maxNumber), mono) : 0.0;
  final callsignWidth = longestCall.isEmpty ? 0.0 : textWidth(context, longestCall, callStyle);
  // Names the size the glyph actually paints at — qso_list's flagGlyph call
  // takes the default, so measuring emojiStyle()'s own default instead would
  // agree only by coincidence.
  final flagWidth = longestFlag.isEmpty ? 0.0 : textWidth(context, longestFlag, emojiStyle(fontSize: flagGlyphDefaultFontSize));
  final stateWidth = longestState.isEmpty ? 0.0 : textWidth(context, longestState, monoDim);
  final dxStateWidth = flagWidth > stateWidth ? flagWidth : stateWidth;

  // "decide how many digits to display based on all the qsos in the
  // operation" — one Hz precision for the whole list, not per row.
  final hzDigits = tally.hzDigits;
  // The Mode column only earns its place when the operation actually mixes
  // modes — otherwise every row would repeat the same value.
  //
  // A sideband this place does not run earns it on its own, whatever the count.
  // The whole-operation case is the one worth catching — a rig left in LSB on
  // 20m, or an import that put USB on every 40m contact — and it is exactly
  // the case a count cannot see: every row displays that one sideband, so the
  // column would be dropped and the warning with it.
  final usesMultipleModes = tally.modes.length > 1 || tally.unexpectedSidebands > 0;

  // Reserve the freq/band column at a fixed list-wide width so a QSO with
  // neither still holds it open and Mode/Callsign line up on every row
  // (#354). Mono means string length tracks width, and measuring the full
  // string in regular `mono` (the Hz part actually renders smaller) only
  // over-reserves a hair, which is safe. Bands (null-freq rows) compete for
  // the same width.
  final longestBand = tally.band.longest;
  final longestFreq = tally.freq.longest;
  final freqText = longestFreq.isEmpty || hzDigits == 0 ? longestFreq : '$longestFreq$frequencyMark${'0' * hzDigits}';
  final longestFreqOrBand = freqText.length > longestBand.length ? freqText : longestBand;
  final freqWidth = longestFreqOrBand.isEmpty ? 0.0 : textWidth(context, longestFreqOrBand, mono);
  final rstWidth = textWidth(context, longestRst, monoDim);
  // The exchange column (after the signal reports) reserves width only
  // when some QSO actually carries an exchange, like DX/State above (#354).
  final exchangeWidth = longestExchange.isEmpty ? 0.0 : textWidth(context, longestExchange, monoDim);
  final sentWidth = longestSent.isEmpty ? 0.0 : textWidth(context, longestSent, monoDim);
  // The refs column is per-row content, so what it reserves is the widest
  // any ONE row needs: per distinct type an icon plus its gap, and the "×N"
  // on the types that repeat. The duplicate-serial mark
  // (docs/design/contests.md §5.8.1) and the notes marker are badges in the
  // same column, so they count toward the same widest-row total instead of
  // each holding a slot of its own list-wide.
  //
  // Measured from the largest count actually present, so a three-figure
  // repeat is budgeted at its real width rather than a two-digit sample.
  // Reserved for EVERY icon on the widest row rather than only the ones
  // that repeat: over-reserving costs the exchange column a few pixels,
  // under-reserving costs a row that overflows.
  final largestRefCount = tally.refCount.most;
  final refCountWidth = largestRefCount > 1 ? textWidth(context, '×$largestRefCount', mono.copyWith(fontSize: 11)) : 0.0;
  // The "×N" is reserved per REF icon on the row with the most of those,
  // which need not be the row with the most badges: the sum bounds both.
  final mostBadges = tally.badges.most;
  final refsWidth = mostBadges == 0 ? 0.0 : _columnGap + mostBadges * (qsoRefIconWidth + qsoRefIconGap) + tally.refIcons.most * refCountWidth;

  return _LogMetrics(
    log: log,
    numbers: numbers,
    tally: tally,
    walk: walk,
    numberWidth: numberWidth,
    callsignWidth: callsignWidth,
    dxStateWidth: dxStateWidth,
    freqWidth: freqWidth,
    rstWidth: rstWidth,
    exchangeWidth: exchangeWidth,
    sentWidth: sentWidth,
    refsWidth: refsWidth,
    refsAreNotesOnly: tally.refsOrConflicts == 0,
    hzDigits: hzDigits,
    usesMultipleModes: usesMultipleModes,
    days: days,
  );
}

/// [qsos] bucketed into consecutive UTC-day runs, each becoming one pinned
/// header and its own sliver of rows. `qsos` arrives oldest-first
/// (QsosRepository.watchForOperation orders by startAtMillis), so same-day
/// QSOs are already contiguous and a linear scan does it; no need to build
/// then sort a day->indices map.
({List<int> keys, List<List<int>> groups}) _dayGroupsOf(List<Qso> qsos) {
  final dayKeys = <int>[];
  final dayGroups = <List<int>>[];
  for (var i = 0; i < qsos.length; i++) {
    final millis = qsos[i].startAtMillis ?? 0;
    final dayKey = millis - (millis % _dayInMillis);
    if (dayKeys.isEmpty || dayKeys.last != dayKey) {
      dayKeys.add(dayKey);
      dayGroups.add([]);
    }
    dayGroups.last.add(i);
  }
  return (keys: dayKeys, groups: dayGroups);
}
