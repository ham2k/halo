// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the spots board knows beyond the spots themselves — each spotted
// call's note, emoji and continent, and each spot's scoring verdict against
// the open operation — worked out once and read by everything that shows the
// board: the Spots Panel, and extensions through `getSpots`.
//
// One owner because each of those costs the runtime: a lookup per spotted
// call, and a pass of every scorer over the whole board. Worked out per
// reader, every extension panel would double both on every refresh, and a
// reader asking from inside a lookup would re-enter the lookup pipeline it is
// part of. Readers here only read.

import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import 'chase_service.dart';
import 'error_reporting_service.dart';
import 'extensions/extension_service.dart';
import 'hook_payloads.dart';
import 'radio_service.dart';
import 'scoring_service.dart';
import 'settings_service.dart';
import 'spot_board.dart';
import 'spots_service.dart';

typedef SpotCallInfo = ({bool hasNote, String? emoji, String? continent, String? entityPrefix});
typedef SpotScore = ({List<String> notices, List<String> alerts});
typedef _Shown = ({Operation operation, List<Qso> qsos, String logRevision, bool chasing});

/// One viewer's hold on the board: an Operation View, a Spots Panel.
class SpotBoardSubscription {
  SpotBoardSubscription._(this._board, {required this.follower});

  final SpotBoardService _board;

  /// A follower's [show] counts only while no other viewer has shown
  /// anything (see [SpotBoardService.subscribe]).
  final bool follower;
  _Shown? _shown;
  bool _cancelled = false;

  /// This viewer now shows [operation], whose log is [qsos] and
  /// [logRevision] its fingerprint — [chasing] for the Chasing view, whose
  /// spots read chasing verdicts where an operation's read its scoring.
  /// Callable from a build or an update. A viewer covered by another records
  /// it without taking the board.
  void show(Operation operation, List<Qso> qsos, {required String logRevision, bool chasing = false}) {
    if (_cancelled) return;
    _shown = (operation: operation, qsos: qsos, logRevision: logRevision, chasing: chasing);
    _board._reconcile();
  }

  /// Guarded like SpotsService.subscribe's callback: a State that releases
  /// twice must not stop the board out from under the others.
  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    _board._release(this);
  }
}

/// The failure streak the board's own lookups count toward: it looks up every
/// spotted call at once, and a burst of timeouts it caused is not the
/// operator's lookup failing (`ExtensionHookApi.lookupCall`).
const _lookupStreakKey = 'extensions:lookup-call:spot-board';

/// How many calls one lookup crossing carries. Each call's lookup reads the
/// database (call history) and those reads queue behind one another, so a
/// batch is kept small enough that a read from anywhere else — the logging
/// panel's own lookup, the activity search's nearby parks — waits behind the
/// batches in flight, never behind the whole board. Passes can overlap, but
/// each asks only calls no other pass is asking.
const spotLookupBatchSize = 20;

/// The shortest time between two passes looking up a board's new calls. A
/// cluster in a contest changes the board several times a second; looked up
/// per change, the same calls are asked for over and over.
const spotLookupCoalesce = Duration(milliseconds: 1500);

class SpotBoardService extends ChangeNotifier {
  SpotBoardService({
    required this.extensions,
    required this.spots,
    required this.settings,
    required this.radio,
    required this.scoring,
    required this.dataRevision,
    this.chase,
  });

  final ExtensionService extensions;
  final SpotsService spots;
  final SettingsService settings;
  final RadioService radio;
  final ScoringService scoring;

  /// Ticks when the data files the offline lookups read have changed
  /// ([DataFileManager.dataRevision]): every guess the board holds was asked
  /// of the data before, and is asked again.
  final ValueListenable<int> dataRevision;

  /// Where the chasing verdicts come from; none, and spots carry scoring
  /// alone.
  final ChaseService? chase;

  /// Bumped whenever what a board reader would show may have changed: a spot
  /// refresh, new verdicts or call info, an edit to the operator's spot
  /// filters or bands, or the radio moving to another band or mode (which an
  /// "auto" filter follows). What fires an extension panel's `spots` trigger.
  int get revision => _revision;
  int _revision = 0;

  /// Each spotted call's note, marker emoji and continent, as the offline
  /// lookup answered them — the Spots Panel's "Calls of Note" and emoji, and
  /// the continent filter. Kept across refreshes: only calls not yet answered
  /// for, answered before the data files last changed, or answered with a
  /// source that failed a while ago ([_callInfoCurrent]) cost a lookup. A
  /// view, not a copy — the panel reads it per spot.
  Map<String, SpotCallInfo> get callInfo => UnmodifiableMapView(_callInfo);
  final Map<String, SpotCallInfo> _callInfo = {};

  /// The [dataRevision] each [_callInfo] entry was asked at.
  final Map<String, int> _callInfoRevision = {};

  /// The [_callInfo] entries whose answer had a lookup source fail, each to
  /// when: asked again once [_failedRetry] has passed, as guesses are, since
  /// the source (call notes swapping its file) may answer next time.
  final Map<String, int> _callInfoFailedAt = {};

  /// Whether [call]'s call info answers for the data files as they are now.
  bool _callInfoCurrent(String call, int now) =>
      _callInfoRevision[call] == dataRevision.value &&
      switch (_callInfoFailedAt[call]) {
        null => true,
        final at => now - at < _failedRetry.inMilliseconds,
      };

  /// Keeps [result] as [call]'s call info, asked at [revision].
  void _keepCallInfo(String call, Map<String, dynamic> result, int revision) {
    _callInfo[call] = _spotCallInfoFrom(result);
    _callInfoRevision[call] = revision;
    if (result['failed'] case final List<dynamic> failed when failed.isNotEmpty) {
      _callInfoFailedAt[call] = realNowMillis();
    } else {
      _callInfoFailedAt.remove(call);
    }
  }

  /// The board through the operator's Spots Panel filters, as the panel
  /// sorts it — from [bySource] when given, else everything held. The "auto"
  /// band and mode follow [vfo], radio1's when not given, as the panel's do.
  List<Map<String, dynamic>> filteredByOperator({Map<String, List<Map<String, dynamic>>>? bySource, Vfo? vfo}) {
    final filters = SpotBoardFilters.fromSettings(settings);
    final following = vfo ?? radio.vfoA;
    return filterSpotBoard(
      mergedSpotBoard(bySource ?? spots.spotsBySource, filters.disabledSources, entityOf: (call) => _callInfo[call]?.entityPrefix),
      filters,
      vfoBand: following.band,
      vfoMode: following.mode,
      enabledBands: settings.enabledBands.toSet(),
      continentOf: (call) => _callInfo[call]?.continent,
    ).filtered;
  }

  /// Calls whose call-info lookup is out, each to the completion of the pass
  /// asking. Not yet in [_callInfo], so without this a pass starting
  /// meanwhile asks for them again — and a lookup timing out leaves its
  /// database read queued, so every repeat adds to the queue the next one
  /// times out behind. Only call-info passes wait on it: a guess pass waits on
  /// the exact question ([_guessesAsking]), which this pass registers too.
  final Map<String, Future<void>> _callInfoAsking = {};
  Timer? _callInfoSoon;
  bool _callInfoPending = false;

  /// The activities' logging controls for [operation] — what picks each
  /// spot's activity icon and tint, as the Spots Panel's rows show them — for
  /// `getSpots`' `display`. Fetched on the first read for an operation, not
  /// on opening it: only a panel drawing spots its own way needs them. Empty
  /// until they land, when the board bumps; a spot meanwhile falls back to
  /// its source's icon. A fetch that fails outright is not retried for that
  /// operation, as the Spots Panel's is not.
  List<Map<String, dynamic>> activityControlsForDisplay() {
    final operation = this.operation;
    if (operation != null && _controlsFor != operation.uuid) {
      _controlsFor = operation.uuid;
      unawaited(_loadActivityControls(operation));
    }
    return _activityControls;
  }

  List<Map<String, dynamic>> _activityControls = const [];
  String? _controlsFor;

  /// Scoring verdicts keyed by [spotCandidateKey] — what makes a spot show as
  /// worked, or accented for a new band/mode/day/reference/multiplier — for
  /// [operationUuid], or null until a pass has landed for it (it is not the
  /// operation shown, or its first pass has not answered). Within a landed
  /// pass, an absent key means "nothing to report".
  ///
  /// The chasing notices ([ChaseNotice]) ride along, folded in by
  /// [ChaseService.withNotices]: in place of scoring's for the Chasing view,
  /// beside them elsewhere.
  Map<String, SpotScore>? scoresFor(String operationUuid) => _scoredUuid != null && _scoredUuid == operationUuid ? _withChase : null;
  Map<String, SpotScore> _scores = {};

  /// Each candidate's `value` from the same pass as [scoresFor]: the most
  /// points a scorer the operation names gives it, by candidate key. A key
  /// absent is a candidate no such scorer valued.
  Map<String, num>? scoreValuesFor(String operationUuid) => _scoredUuid != null && _scoredUuid == operationUuid ? _scoreValues : null;
  Map<String, num> _scoreValues = {};

  /// The icons the scorers gave each candidate ([SpotIcon]), by
  /// [spotCandidateKey], for [operationUuid] as [scoresFor] is. None in the
  /// Chasing view, whose rows show the programs' verdicts in place of the
  /// scorers'.
  Map<String, List<SpotIcon>>? scoreIconsFor(String operationUuid) =>
      _scoredUuid != null && _scoredUuid == operationUuid ? (_shown?.chasing ?? false ? const {} : _scoreIcons) : null;
  Map<String, List<SpotIcon>> _scoreIcons = {};
  String? _scoredUuid;

  /// Each candidate's chasing verdicts, per goal in goal order, by
  /// [spotCandidateKey]; empty until judged, and for a candidate no goal
  /// applies to.
  Map<String, List<ChaseJudgement>> get judgements => _judgements;
  Map<String, List<ChaseJudgement>> _judgements = {};
  Map<String, SpotScore> _withChase = {};

  /// The operation the board is judged against: the one shown by the most
  /// recent subscription that is still open and has shown one, followers
  /// counting only when nothing else has. Operation Views stack — ⌘K and
  /// deep links push one over another — so the view on top decides, and
  /// closing it hands the board back to the one beneath rather than leaving
  /// it judging an operation nobody sees.
  Operation? get operation => _shown?.operation;
  _Shown? get _shown => _shownBy(follower: false) ?? _shownBy(follower: true);
  _Shown? _shownBy({required bool follower}) =>
      _viewers.reversed.where((viewer) => viewer.follower == follower).map((viewer) => viewer._shown).nonNulls.firstOrNull;

  final List<SpotBoardSubscription> _viewers = [];
  int get _subscribers => _viewers.length;

  /// What the board's verdicts were last asked about, to tell a switch from
  /// a moved log.
  String? _judgedUuid;
  String? _judgedRevision;
  bool? _judgedChasing;

  VoidCallback? _unsubscribeSpots;

  /// Keeps the board worked out — and the spots it reads fetched, once the
  /// operation shown allows it ([spotsAllowed]) — while at least one caller
  /// holds a subscription, through which it tells the board what it shows
  /// ([SpotBoardSubscription.show]).
  ///
  /// A [follower] — the Spots Panel inside an Operation View — shows the same
  /// operation its view does, but subscribes later and on its own schedule:
  /// a covered view's lazily mounted panel would otherwise land on top of
  /// the view in front and take the board from it. Its [show] is what feeds
  /// a board nothing else feeds, a panel standing alone.
  SpotBoardSubscription subscribe({bool follower = false}) {
    final viewer = SpotBoardSubscription._(this, follower: follower);
    _viewers.add(viewer);
    if (_viewers.length == 1) {
      spots.addListener(_onSpotsChanged);
      settings.addListener(_onSettingsChanged);
      radio.addListener(_onRadioChanged);
      chase?.addListener(_onChaseChanged);
      dataRevision.addListener(_onDataChanged);
      scoring.passesEnded.addListener(_onPassEnded);
      _filtersKey = _currentFiltersKey;
      _disabledSources = settings.disabledSpotSources;
      _vfoKey = _currentVfoKey;
      if (spots.loaded) unawaited(refreshCallInfo());
    }
    _holdSpots();
    return viewer;
  }

  /// Whether the spot sources may be asked at all: only once a viewer has
  /// shown an operation, and only one with assistance (`Operation.assistance`)
  /// — an operation that rules it out calls no spot hook, so the board stops
  /// fetching the moment it is on top, and starts again when it is not.
  bool get spotsAllowed => _shown?.operation.assistance ?? false;

  /// Takes or lets go of [spots]' fetching to match [spotsAllowed].
  void _holdSpots() {
    if (spotsAllowed) {
      _unsubscribeSpots ??= spots.subscribe();
    } else {
      _unsubscribeSpots?.call();
      _unsubscribeSpots = null;
    }
  }

  void _release(SpotBoardSubscription viewer) {
    _viewers.remove(viewer);
    if (_viewers.isNotEmpty) {
      _reconcile();
      return;
    }
    spots.removeListener(_onSpotsChanged);
    settings.removeListener(_onSettingsChanged);
    radio.removeListener(_onRadioChanged);
    chase?.removeListener(_onChaseChanged);
    dataRevision.removeListener(_onDataChanged);
    scoring.passesEnded.removeListener(_onPassEnded);
    _unsubscribeSpots?.call();
    _unsubscribeSpots = null;
    _scoreDebounce?.cancel();
    _callInfoSoon?.cancel();
    _callInfoSoon = null;
    _callInfoPending = false;
    _judgedUuid = null;
    _judgedRevision = null;
    _scores = {};
    _scoreValues = {};
    _scoreIcons = {};
    _scoredUuid = null;
    _judgements = {};
    _withChase = {};
    _callInfo.clear();
    _callInfoRevision.clear();
    _callInfoFailedAt.clear();
    _resetGuesses();
    _loggedPlaces = const {};
    _activityControls = const [];
    _controlsFor = null;
  }

  /// Brings the verdicts in line with what the top viewer shows. Never
  /// notifies synchronously, only schedules — it runs from builds and
  /// updates.
  ///
  /// A different operation is scored straight away, since nothing on screen
  /// was judged against it; a moved log waits out the debounce.
  void _reconcile() {
    _holdSpots();
    final shown = _shown;
    if (shown == null) return;
    final switched = shown.operation.uuid != _judgedUuid || shown.chasing != _judgedChasing;
    final moved = shown.logRevision != _judgedRevision;
    _judgedUuid = shown.operation.uuid;
    _judgedRevision = shown.logRevision;
    _judgedChasing = shown.chasing;
    if (switched) {
      _scores = {};
      _scoreValues = {};
      _scoreIcons = {};
      _scoredUuid = null;
      // Judged from the station and view switched away from: merged into the
      // new scores, they would show its verdicts until the next judging.
      _judgements = {};
      _chaseCandidates = {};
      // Looked up as the operation switched away from runs, whose activities
      // answer for it alone (a contest's sections).
      _resetGuesses();
      _loggedPlaces = _placesOf(shown.qsos);
      _judgeSerial++;
      _mergeChase();
      // The pass made now answers whatever a pending debounce was waiting to.
      _scoreDebounce?.cancel();
      if (spots.loaded) scheduleMicrotask(() => unawaited(refreshScores()));
      _activityControls = const [];
      _controlsFor = null;
    } else if (moved) {
      _askAgainWhereLogged(shown.qsos);
      _scheduleScores();
    }
  }

  /// The last pass waited for a rescore to end instead of asking the
  /// scorers: the operation's first ([ScoringService.firstPassPending]), or
  /// one still running past the live paths' wait
  /// ([ScoringService.liveResumeAfterPasses]).
  bool _heldForPass = false;

  void _onPassEnded() {
    final shown = _shown;
    if (!_heldForPass || shown == null || scoring.firstPassPending(shown.operation, shown.qsos)) return;
    _heldForPass = false;
    _scheduleScores();
  }

  /// What the shown log says of each station's place, by call. The offline
  /// lookups read the log too (call history), so a contact that changes it
  /// changes what they would guess of that station.
  Map<String, String> _loggedPlaces = const {};

  static const _placeFields = ['state', 'grid', 'arrlSection', 'lat', 'lon', 'city', 'country'];

  static Map<String, String> _placesOf(List<Qso> qsos) {
    final places = <String, String>{};
    for (final qso in qsos) {
      if (qso.deleted) continue;
      final their = asQsonMap(qso.data['their']);
      final call = asQsonString(their?['call'])?.trim().toUpperCase();
      if (their == null || call == null || call.isEmpty) continue;
      places[call] = '${places[call] ?? ''}${jsonEncode([for (final field in _placeFields) their[field]])}';
    }
    return places;
  }

  /// Marks the guesses for each station whose place in [qsos] is not what it
  /// was to be asked again on the next pass, each keeping its guess until
  /// then: logged, edited, deleted or synced in, a contact can place a
  /// station no other offline source could.
  void _askAgainWhereLogged(List<Qso> qsos) {
    final places = _placesOf(qsos);
    final changed = {
      for (final call in {...places.keys, ..._loggedPlaces.keys})
        if (places[call] != _loggedPlaces[call]) call,
    };
    _loggedPlaces = places;
    if (changed.isEmpty) return;
    _candidateGuesses.updateAll((key, entry) => changed.contains(key.substring(0, key.indexOf('|'))) ? (guess: entry.guess, revision: -1) : entry);
  }

  void _onSpotsChanged() {
    _bump();
    _refreshCallInfoSoon();
    _scheduleScores(all: false);
  }

  /// [refreshCallInfo] now, unless a pass ran within [spotLookupCoalesce] —
  /// then once, when that much time has passed. Now, so a board's first
  /// spots get their notes as they appear; and never pushed back by the
  /// changes behind it, as a debounce would be, since a busy cluster never
  /// goes quiet for long enough to let one fire.
  void _refreshCallInfoSoon() {
    if (_callInfoSoon != null) {
      _callInfoPending = true;
      return;
    }
    unawaited(refreshCallInfo());
    _callInfoSoon = Timer(spotLookupCoalesce, () {
      _callInfoSoon = null;
      if (!_callInfoPending) return;
      _callInfoPending = false;
      if (_subscribers > 0) _refreshCallInfoSoon();
    });
  }

  String _filtersKey = '';
  Set<String> _disabledSources = const {};
  String get _currentFiltersKey => '${jsonEncode(settings.spottingFilters)}|${settings.enabledBands.join(',')}';

  /// Settings notify on every write; only the spot filters and the bands
  /// they narrow by change a board. A source switched on or off changes which
  /// spots merge, so which questions the scorers are asked.
  void _onSettingsChanged() {
    final key = _currentFiltersKey;
    if (key == _filtersKey) return;
    _filtersKey = key;
    final disabled = settings.disabledSpotSources;
    if (!setEquals(disabled, _disabledSources)) {
      _disabledSources = disabled;
      _scheduleScores();
    }
    _bump();
  }

  String _vfoKey = '';
  String get _currentVfoKey => '${radio.vfoA.band}|${radio.vfoA.mode}';

  /// Only the band and mode feed an "auto" filter, so a live CAT feed moving
  /// the frequency alone costs nobody a render.
  void _onRadioChanged() {
    final key = _currentVfoKey;
    if (key == _vfoKey) return;
    _vfoKey = key;
    _bump();
  }

  void _bump() {
    _revision++;
    notifyListeners();
  }

  Future<void> _loadActivityControls(Operation operation) async {
    await extensions.start();
    final result = await extensions.loggingControls(operationPayloadFor(operation));
    // Partial is kept, as the Spots Panel keeps it: one slow activity must not
    // cost the others their icons.
    if (result.controls.isEmpty || _viewers.isEmpty || operation.uuid != _controlsFor) return;
    _activityControls = result.controls;
    _bump();
  }

  /// Looks up (and caches) each currently-fetched spot's callsign info.
  /// Always runs — only calls already cached or still being asked about are
  /// skipped — so it is there from the very first fetch, not only once a
  /// reader needs it. Asked [spotLookupBatchSize] calls per crossing, one
  /// crossing at a time, and each batch lands as it answers.
  /// `online: false`: call-notes' data comes from a cached, periodically
  /// refreshed data file, and continent from the bundled DXCC country file
  /// (`annotateCallsign` in the lookups extension), so the offline pass is
  /// enough — and it skips every OTHER lookup hook's live fetch (QRZ,
  /// HamDB…) for fields nothing here uses, on a board that can easily hold
  /// far more distinct callsigns than the logging field ever looks up.
  ///
  /// Each call is asked as one of its spots, references and all, so that the
  /// answer is also that spot's guess ([_lookUpGuesses]): asked by call alone,
  /// every spot with a reference — most of a hunting board — costs a second
  /// lookup. What is kept as call info (notes, country) does not depend on
  /// the references.
  Future<void> refreshCallInfo() async {
    final now = nowMillis();
    final realNow = realNowMillis();
    final unknown = <String, Map<String, dynamic>>{};
    for (final list in spots.spotsBySource.values) {
      for (final spot in list) {
        for (final call in spotOperatorCalls(spot)) {
          // Never answered (`lookupCalls`), so asked it would only hold a
          // batch's place — and a batch of them answers nothing, which stops
          // the pass.
          if (call.length < 3 || _callInfoCurrent(call, realNow)) continue;
          unknown.putIfAbsent(call, () => spotCandidateQso(call, spot, now: now));
        }
      }
    }
    final operationData = _lookupOperation;
    final round = _currentGuesses(operationData);
    final generation = extensions.runtimeGeneration.value;
    final revision = dataRevision.value;
    // Waited on, not asked again: a caller awaiting this expects the board's
    // calls answered when it returns, whichever pass asks — another call-info
    // pass, or a guess pass asking the very question this one would.
    Future<void>? asking(String call) => _callInfoAsking[call] ?? _guessesAsking[_guessKey(unknown[call]!)];
    final elsewhere = {for (final call in unknown.keys) ?asking(call)};
    final calls = [
      for (final call in unknown.keys)
        if (asking(call) == null) call,
    ];
    final done = Completer<void>();
    for (final call in calls) {
      _callInfoAsking[call] = done.future;
      // Under the round begun above, which a later reset forgets, so a guess
      // pass in the next round never waits on answers this one will drop.
      _guessesAsking[_guessKey(unknown[call]!)] = done.future;
    }
    Future<List<Map<String, dynamic>?>> ask(List<String> batch, {required bool asSpotted}) => extensions.lookupCalls(
      [for (final call in batch) (call: call, qso: asSpotted ? unknown[call]! : const <String, dynamic>{})],
      operation: operationData,
      online: false,
      purpose: 'spots',
      streakKey: _lookupStreakKey,
    );
    try {
      for (final batch in _batches(calls)) {
        var results = await ask(batch, asSpotted: true);
        if (_subscribers == 0) return;
        var asSpotted = true;
        // Asked as spotted, every reference's own source answers too, and a
        // batch that times out on them answers nothing. The notes and country
        // do not depend on the references, so asked again by call alone they
        // still land; the spots' guesses wait for the guess pass.
        if (results.every((result) => result == null) && batch.any((call) => (unknown[call]!['refs'] as List).isNotEmpty)) {
          results = await ask(batch, asSpotted: false);
          if (_subscribers == 0) return;
          asSpotted = false;
        }
        // A batch that answered nothing is a runtime that cannot answer right
        // now, and the batches after it would only queue behind the one it
        // is still running. The next refresh asks for them.
        if (results.every((result) => result == null)) break;
        // Null is no answer at all — a runtime still booting, a lookup timed
        // out — not "nothing known", which comes back as a result. Cached, it
        // would cost that call its note and emoji for the session; left out,
        // the next refresh asks again.
        for (final (i, result) in results.indexed) {
          if (result != null) _keepCallInfo(batch[i], result, revision);
        }
        // The same answer is the guess for the spot it was asked as. Not once
        // the board has turned to another operation, or its activities have
        // changed, meanwhile.
        if (!asSpotted || round != _guessesRound || generation != extensions.runtimeGeneration.value) {
          _bump();
          continue;
        }
        var learned = false;
        for (final (i, result) in results.indexed) {
          if (result == null) continue;
          learned |= _keepGuess(_guessKey(unknown[batch[i]]!), result, revision);
        }
        if (learned && _shown != null) _scheduleScores(all: false);
        _bump();
      }
    } catch (error, stack) {
      // The crossing failed outright, which no answer says: reported once it
      // keeps happening, and the calls asked again on the next refresh.
      ErrorReportingService.reportIfRepeated(_lookupStreakKey, error, stack, context: 'Looking up spotted calls');
    } finally {
      _callInfoAsking.removeWhere((_, pass) => pass == done.future);
      _guessesAsking.removeWhere((_, pass) => pass == done.future);
      done.complete();
    }
    await Future.wait(elsewhere);
  }

  /// What the board keeps of one call's lookup. Probed, not cast: an
  /// extension answering one field with the wrong type must cost only that
  /// field, not the call's info, nor the batch it came back in.
  static SpotCallInfo _spotCallInfoFrom(Map<String, dynamic> result) {
    final guess = asQsonMap(result['guess']);
    final emoji = asQsonString(guess?['emoji']);
    // A note the call-info area would show, not merely a key: it reads
    // the note as a non-empty string, and the board's mark must agree.
    final hasNote = guess != null && (emoji != null || (asQsonString(guess['note'])?.isNotEmpty ?? false));
    return (hasNote: hasNote, emoji: emoji, continent: asQsonString(guess?['continent']), entityPrefix: asQsonString(guess?['entityPrefix']));
  }

  static Iterable<List<T>> _batches<T>(List<T> items) sync* {
    for (var i = 0; i < items.length; i += spotLookupBatchSize) {
      yield items.sublist(i, i + spotLookupBatchSize < items.length ? i + spotLookupBatchSize : items.length);
    }
  }

  /// Coalesces bursts of triggers into one pass. A run of contacts logged in a
  /// pileup moves the log per QSO, and each pass scores every spot on the
  /// board on the same runtime that serves the logging panel's own call-info
  /// scoring — so scoring every intermediate state costs the operator the
  /// responsiveness of the field they are typing in. Longer than that panel's
  /// own 300ms: nothing here is per-keystroke.
  Timer? _scoreDebounce;

  /// [all] when what changed can move any spot's verdict (the log, the data
  /// the lookups read, the sources merged); otherwise the next pass asks only
  /// about the spots new to the board, or asked otherwise than last time
  /// ([_scoredAs]).
  void _scheduleScores({bool all = true}) {
    _rescoreAll |= all;
    _scoreDebounce?.cancel();
    _scoreDebounce = Timer(const Duration(milliseconds: 600), () {
      if (_subscribers > 0) unawaited(refreshScores());
    });
  }

  /// Guards against a second scoring pass while one is in flight (a spot
  /// refresh landing on a log edit) — the second would fold the same log again
  /// for the same answer. The trailing flag re-runs once, so the pass that was
  /// skipped isn't simply lost.
  bool _scoring = false;
  bool _scoresStale = false;

  /// A busy cluster changes the board every few seconds, and each scorer
  /// judges every candidate it is handed on the runtime the logging panel
  /// waits on: asked about the whole board each time, a contest's scorers
  /// keep that runtime busy for most of every minute. So a pass asks only
  /// about the candidates whose question changed, keeping the rest's
  /// verdicts, unless something that answers for every candidate moved:
  /// [_rescoreAll], the operation or its data ([_scoredOperation]), the
  /// runtime ([_scoredGeneration]), or the time ([rescoreAllEvery]).
  bool _rescoreAll = true;

  /// What each candidate in the verdicts was asked as ([_askedAs]), by key.
  Map<String, String> _scoredAs = {};

  /// The operation's data the last whole-board pass judged against: a
  /// contest or a reference added mid-session changes the scorers and what
  /// they answer for every spot, with the log the same.
  String? _scoredOperation;
  int? _scoredGeneration;
  int _scoredAllAt = 0;

  /// How long a verdict stands for a log that has not moved. A candidate is
  /// judged as worked now, and now moves on: a new UTC day is a new band for
  /// an activation, a contest ends.
  static const rescoreAllEvery = Duration(minutes: 2);

  /// A candidate's question, as [_scoredAs] keeps it: everything but the
  /// time, which differs on every pass.
  static String _askedAs(Map<String, dynamic> candidate) => jsonEncode({...candidate}..remove('startAtMillis'));

  /// Scores every spot on the board against the operation's log, so readers
  /// can strike the ones already worked and accent what is new.
  ///
  /// Scored per operator (a merged multi-op spot carries several), deduped by
  /// [spotCandidateKey], and asked in ONE call per scorer — the runtime folds
  /// the log once and judges every candidate against it. The candidates are
  /// the merged board's AND every spot as its source reported it: the first
  /// is what the Spots Panel shows, the second what `getSpots`' `'all'` board
  /// hands out, and the two differ wherever a merge combined references.
  ///
  /// Scores the whole board rather than any filtered view of it: filtering is
  /// a display choice the operator changes constantly, and re-scoring on each
  /// change would refold the log to learn nothing new.
  ///
  /// Scored against the CURRENT segment, like the call-info pills
  /// (`logging_controls_call_info.dart`) and for the same reason: the spots
  /// and the entry row have to agree about which activities are running. A
  /// contest started at a `start` event is named by no ref on the base
  /// operation, so without this its scorer is never selected and no spot ever shows its multipliers; one
  /// ended at a break would keep accenting them. The timeline goes along too,
  /// so the log the candidates are judged against is folded per segment —
  /// otherwise a pre-contest contact makes a fresh station read as a duplicate.
  ///
  /// Resumes from `ScoringService`'s cached checkpoints whenever the log is
  /// what they folded plus appended contacts — the same rule the call-info
  /// pills use (`ScoringService.liveResumeFor`), so the second after working a
  /// station the new contact travels as the tail and the spot strikes at
  /// once, and the 2-minute refresh replays nothing at all. Only a log the
  /// checkpoints cannot account for (an edit, a delete, a change to the
  /// operation) costs a whole-log fold.
  Future<void> refreshScores() async {
    if (_scoring) {
      _scoresStale = true;
      return;
    }
    _scoring = true;
    try {
      do {
        _scoresStale = false;
        final shown = _shown;
        if (shown == null) return;
        final (:operation, :qsos, logRevision: _, :chasing) = shown;
        final now = nowMillis();
        final candidates = <String, Map<String, dynamic>>{};
        void ask(Map<String, dynamic> spot) {
          for (final call in spotOperatorCalls(spot)) {
            candidates.putIfAbsent(spotCandidateKey(call, spot), () => spotCandidateQso(call, spot, now: now));
          }
        }

        mergedSpotBoard(spots.spotsBySource, settings.disabledSpotSources, entityOf: (call) => _callInfo[call]?.entityPrefix).forEach(ask);
        for (final list in spots.spotsBySource.values) {
          list.forEach(ask);
        }
        _chaseCandidates = {
          for (final MapEntry(:key, :value) in candidates.entries) key: {...value, 'our': stationOfOperation(operation)},
        };
        if (candidates.isEmpty) {
          // Already judged empty: nothing a reader shows has moved.
          if (_scores.isNotEmpty || _judgements.isNotEmpty || _scoredUuid != operation.uuid) {
            _scores = {};
            _scoreValues = {};
            _scoreIcons = {};
            _scoredAs = {};
            _judgements = {};
            _scoredUuid = operation.uuid;
            _mergeChase();
            _bump();
          }
          continue;
        }

        final segmented = SegmentedOperation.from(operation: operation.data, qsos: qsos);
        // Judged with what the board already guesses of each station, and
        // looked up meanwhile for the rest, not waited on: a busy board's
        // lookups would hold back every verdict, and every pass after this
        // one, behind them. Ones that learn something judge the board again,
        // and change what `getSpots` hands out.
        _currentGuesses(segmented.current);
        unawaited(
          _lookUpGuesses(candidates.values, segmented.current).then((learned) {
            if (!learned || operation.uuid != _shown?.operation.uuid) return;
            _bump();
            _scheduleScores(all: false);
          }),
        );
        // The operation's first rescore is folding a long log; the scorers
        // asked here would fold it cold beside it and hold the engine its
        // chunks queue on (see [ScoringService.firstPassPending]). Only they
        // wait: the guesses above and the chase judgements need no fold.
        // [_onPassEnded] asks again once that pass has ended.
        _heldForPass = !chasing && scoring.firstPassPending(operation, qsos);
        if (_heldForPass) {
          _rescoreAll = true;
          await _judge();
          continue;
        }
        final generation = extensions.runtimeGeneration.value;
        final operationAs = jsonEncode(operation.data);
        final all =
            _rescoreAll ||
            _scoredUuid != operation.uuid ||
            _scoredOperation != operationAs ||
            _scoredGeneration != generation ||
            now - _scoredAllAt >= rescoreAllEvery.inMilliseconds;
        _rescoreAll = false;
        final asked = _withGuesses(candidates);
        final askedAs = {for (final MapEntry(:key, :value) in asked.entries) key: _askedAs(value)};
        final toAsk = all
            ? asked
            : {
                for (final MapEntry(:key, :value) in asked.entries)
                  if (_scoredAs[key] != askedAs[key]) key: value,
              };
        final failuresBefore = extensions.candidateScorerFailures;
        final asking = toAsk.isEmpty ? null : await scoring.liveResumeAfterPasses(operation, qsos);
        // A pass still running past the wait, or a first pass that began
        // after the check above.
        if (asking != null && asking.hold && !chasing) {
          _heldForPass = true;
          _rescoreAll = true;
          await _judge();
          continue;
        }
        final resume = asking?.resume;
        final scored = toAsk.isEmpty
            ? const <String, Map<String, dynamic>>{}
            : await extensions.scoreCandidates(
                operation: segmented.current,
                operationUuid: operation.uuid,
                candidates: toAsk,
                segments: segmented.isSegmented ? segmented.payload : null,
                resume: resume,
                resumesFor: (scorers) => scoring.candidateResumesFor(operation, qsos, scorers),
                // The whole board's references, not only those of the spots
                // asked about: they choose the scorers, and a spot asked about
                // alone must be judged by the same ones as beside the rest.
                huntedRefTypes: {..._huntedRefTypesOf(operation), for (final candidate in candidates.values) ...ExtensionService.refTypesOf(candidate)},
                // Behind the call being typed, never ahead of it.
                background: true,
              );
        // Nobody is left reading: the verdicts describe nothing on screen.
        if (_subscribers == 0) return;
        // Judged against an operation no longer shown. The switch that moved
        // it asked for a pass of its own, which found this one running and
        // left it the stale flag: go round for it rather than drop it.
        if (operation.uuid != _shown?.operation.uuid) {
          _scoresStale = true;
          continue;
        }
        // A null result means no scorer ran at all (runtime not up yet, or none
        // applies) — leave the previous verdicts alone rather than un-striking
        // every worked spot on a transient miss. A scorer that RAN and failed
        // is deliberately not that case: it comes back as the surviving
        // scorers' verdicts, empty if it was the only one, so a board never
        // keeps strikes put there by a scorer that is no longer answering.
        if (scored != null) {
          List<String> keys(dynamic list) => ((list as List?) ?? const []).whereType<String>().toList();
          // The verdicts of the candidates not asked about stand, and those
          // of candidates gone from the board go.
          bool kept(String key) => !all && candidates.containsKey(key) && !toAsk.containsKey(key);
          _scores = {
            for (final entry in _scores.entries)
              if (kept(entry.key)) entry.key: entry.value,
            for (final entry in scored.entries) entry.key: (notices: keys(entry.value['notices']), alerts: keys(entry.value['alerts'])),
          };
          _scoreValues = {
            for (final entry in _scoreValues.entries)
              if (kept(entry.key)) entry.key: entry.value,
            for (final entry in scored.entries)
              if (entry.value['value'] case final num value) entry.key: value,
          };
          _scoreIcons = {
            for (final entry in _scoreIcons.entries)
              if (kept(entry.key)) entry.key: entry.value,
            for (final entry in scored.entries)
              if (((entry.value['icons'] as List?) ?? const []).map(spotIconFrom).nonNulls.toList() case final icons when icons.isNotEmpty) entry.key: icons,
          };
          _scoredAs = {
            for (final entry in _scoredAs.entries)
              if (kept(entry.key)) entry.key: entry.value,
            for (final key in toAsk.keys) key: askedAs[key]!,
          };
          if (extensions.candidateScorerFailures != failuresBefore) {
            // Only the surviving scorers' verdicts: kept, the spots asked
            // about would miss the failed scorer's marks, and the rest keep
            // its old ones, until the next full pass. So the next pass is one.
            _rescoreAll = true;
          } else if (all) {
            _scoredOperation = operationAs;
            _scoredGeneration = generation;
            _scoredAllAt = now;
          }
          _scoredUuid = operation.uuid;
          _mergeChase();
          _bump();
        } else if (all) {
          // No scorer ran: whatever wanted the whole board judged still does.
          _rescoreAll = true;
        }
        await _judge();
      } while (_scoresStale && _subscribers > 0);
    } finally {
      _scoring = false;
    }
  }

  /// The last pass's candidates, worked from the shown station: what a change
  /// to the goals or a checklist judges again, without a scoring pass.
  Map<String, Map<String, dynamic>> _chaseCandidates = {};
  int _judgeSerial = 0;

  void _onChaseChanged() => unawaited(_judge());

  /// The data the lookups read has changed: every spotted call's info is
  /// asked again ([refreshCallInfo]), and a scoring pass asks again about
  /// every spot ([_lookUpGuesses]), each keeping what it has until its new
  /// answer lands. The call-info pass goes first, so the scoring pass waits on
  /// the questions it shares with it rather than asking them twice.
  void _onDataChanged() {
    _refreshCallInfoSoon();
    if (_shown != null) _scheduleScores();
  }

  /// Judges [_chaseCandidates] under every goal that is on. Asks the programs
  /// only about candidates they have not seen ([ChaseService.judge] keeps
  /// their claims), so a checklist changing costs a reread of the table, not
  /// a crossing into the runtime per spot.
  Future<void> _judge() async {
    final chase = this.chase;
    final shown = _shown;
    if (chase == null || shown == null || _subscribers == 0) return;
    final serial = ++_judgeSerial;
    final judging = shown.chasing || chase.enabled;
    final guessing = judging && chase.goals.any((goal) => goal.on);
    if (guessing) await _lookUpGuesses(_chaseCandidates.values, _lookupOperation);
    if (serial != _judgeSerial || _subscribers == 0) return;
    // The state alone: what the programs chase by. The rest of the guess
    // would have them claim a grid or a place no one reported.
    final candidates = guessing ? _withGuesses(_chaseCandidates, only: const {'state'}) : _chaseCandidates;
    final judged = judging ? await chase.judge(candidates) : const <String, List<ChaseJudgement>>{};
    if (serial != _judgeSerial || _subscribers == 0) return;
    // Nothing judged before or now, as on every pass with chasing off: no
    // reader has anything to rebuild.
    if (judged.isEmpty && _judgements.isEmpty) return;
    _judgements = judged;
    _mergeChase();
    _bump();
  }

  /// What an offline lookup guesses of each candidate's station, by its call
  /// and refs ([_guessKey]): from call history for a station worked before,
  /// from its park for a park spot, from a contest's own data for its
  /// stations ([_spotGuessFrom] keeps which parts). A spot carries none of
  /// it, so without this a program that chases states judges no spot at all,
  /// a scorer cannot tell a spot's section, and a panel cannot place it. A
  /// null guess: the lookup knew nothing.
  ///
  /// Each is kept with the [dataRevision] it was asked at, and asked again
  /// once that has ticked (a parks list or a contest's call history that was
  /// still downloading may know the station now), once a contact changes
  /// what the log says of the station ([_askAgainWhereLogged]), and a while
  /// after a lookup source failed answering ([_guessesFailedAt]). Not
  /// otherwise, as most of a board's stations no offline lookup will ever
  /// place better (a DX station, known by its country alone), and a board
  /// can hold hundreds. All of it is dropped when the extensions runtime restarts,
  /// when the board turns to another operation, and when the activities the
  /// shown one runs change ([_currentGuesses]): a contest's lookups answer
  /// for an operation running it alone.
  final Map<String, ({Map<String, dynamic>? guess, int revision})> _candidateGuesses = {};
  int? _guessesGeneration;
  String? _guessesContext;

  /// Counts the times [_candidateGuesses] was emptied. A pass asking keeps
  /// the round it began in, and writes nothing once it has moved on: its
  /// answers are for an operation, or a runtime, no longer there.
  int _guessesRound = 0;

  /// The [_guessKey]s a pass is still asking about, each to the pass's
  /// completion. A pass starting meanwhile waits on it rather than asking
  /// again — the same reason as [_callInfoAsking] — and rather than judging
  /// without the guess, which the pass asking would land too late to show.
  final Map<String, Future<void>> _guessesAsking = {};

  /// The [_candidateGuesses] whose last answer had a lookup source fail, each
  /// to when: asked again once [_failedRetry] has passed rather than when
  /// the data changes, since the source may answer next time.
  final Map<String, int> _guessesFailedAt = {};
  static const _failedRetry = Duration(minutes: 5);

  /// Keeps [result] as what the board guesses of [key]'s station, asked at
  /// [revision]. Whether it knows something.
  ///
  /// A result with a source that threw (`failed`) may know less than the
  /// sources do, so it replaces no guess the board already has.
  bool _keepGuess(String key, Map<String, dynamic> result, int revision) {
    final guess = _spotGuessFrom(result);
    if (result['failed'] case final List<dynamic> failed when failed.isNotEmpty) {
      _guessesFailedAt[key] = realNowMillis();
      _candidateGuesses[key] = (guess: guess ?? _candidateGuesses[key]?.guess, revision: revision);
    } else {
      _guessesFailedAt.remove(key);
      _candidateGuesses[key] = (guess: guess, revision: revision);
    }
    return guess != null;
  }

  /// What an offline lookup's answer depends on: the call and the refs, not
  /// the band or mode a spot was on.
  static String _guessKey(Map<String, dynamic> candidate) {
    final refs = [
      for (final ref in (candidate['refs'] as List?) ?? const [])
        if (ref is Map) '${ref['type']}:${ref['ref']}',
    ]..sort();
    return '${asQsonString(asQsonMap(candidate['their'])?['call'])?.toUpperCase() ?? ''}|${refs.join(',')}';
  }

  static String _candidateCall(Map<String, dynamic> candidate) => asQsonString(asQsonMap(candidate['their'])?['call']) ?? '';

  /// What the board keeps of one call's offline guess, or null for nothing:
  /// its state, its ARRL section, and where it is — a grid and coordinates
  /// only where a lookup placed the station, never the country file's
  /// centroid for its whole entity (`locSource: 'prefix'`). Probed, not cast,
  /// as [_spotCallInfoFrom] is.
  static Map<String, dynamic>? _spotGuessFrom(Map<String, dynamic> result) {
    final guess = asQsonMap(result['guess']);
    if (guess == null) return null;
    String? text(Object? value) => switch (asQsonString(value)?.trim()) {
      final text? when text.isNotEmpty => text,
      _ => null,
    };
    // Placed as the app's own readers place a station: no centroid, no
    // coordinate out of range, no placeholder a source sends for "unknown".
    final location = locationFromGuess(guess);
    final grid = guess['locSource'] == 'prefix' ? null : text(guess['grid']);
    final kept = <String, dynamic>{
      'state': ?text(guess['state']),
      'arrlSection': ?text(guess['arrlSection']),
      if (grid != null && !isPlaceholderGrid(grid)) 'grid': grid,
      if (location != null) ...{'lat': location.latitude, 'lon': location.longitude},
    };
    return kept.isEmpty ? null : kept;
  }

  /// The offline guess for [spot]'s station, for `getSpots`: its first
  /// operator's that the board has one for. Null until the board's lookups
  /// have answered for it, and where they found nothing.
  Map<String, dynamic>? guessFor(Map<String, dynamic> spot) {
    for (final call in spotOperatorCalls(spot)) {
      if (_candidateGuesses[_guessKey(spotCandidateQso(call, spot, now: 0))]?.guess case final guess?) return guess;
    }
    return null;
  }

  /// What the board's lookups ask as: the current segment of the operation
  /// shown, as the scorers judge it, so a contest started at a `start` event
  /// is asked about as running. Empty with nothing shown.
  Map<String, dynamic> get _lookupOperation {
    final shown = _shown;
    if (shown == null) return const {};
    return SegmentedOperation.from(operation: shown.operation.data, qsos: shown.qsos).current;
  }

  /// The round [_candidateGuesses] answers for, as asked as [operation]:
  /// begun anew first if the runtime has restarted, or the operation or the
  /// activities it runs are not the ones it was filled for.
  int _currentGuesses(Map<String, dynamic> operation) {
    final generation = extensions.runtimeGeneration.value;
    final context = jsonEncode([operation['uuid'], operation['refs']]);
    if (generation != _guessesGeneration || context != _guessesContext) {
      _resetGuesses();
      _guessesGeneration = generation;
      _guessesContext = context;
    }
    return _guessesRound;
  }

  /// Empties [_candidateGuesses] and begins a new round. The passes still
  /// asking are forgotten too, so a pass starting now asks rather than waits
  /// on answers that will be dropped.
  void _resetGuesses() {
    _candidateGuesses.clear();
    _guessesFailedAt.clear();
    _guessesAsking.clear();
    _guessesContext = null;
    _guessesRound++;
  }

  /// Asks the offline lookups about every one of [candidates] the board holds
  /// no current guess for, as the [operation] at hand runs: a contest's own
  /// lookups answer only for an operation running it. Whether any of them
  /// came back knowing something new, or the data changed while it asked,
  /// either of which is worth judging (and asking) the board again.
  Future<bool> _lookUpGuesses(Iterable<Map<String, dynamic>> candidates, Map<String, dynamic> operation) async {
    final round = _currentGuesses(operation);
    final generation = extensions.runtimeGeneration.value;
    bool stale() => _subscribers == 0 || round != _guessesRound || generation != extensions.runtimeGeneration.value;
    final revision = dataRevision.value;
    final now = realNowMillis();
    bool known(String key) =>
        _candidateGuesses[key]?.revision == revision &&
        switch (_guessesFailedAt[key]) {
          null => true,
          final at => now - at < _failedRetry.inMilliseconds,
        };
    Map<String, Map<String, dynamic>> stillUnknown() => {
      for (final candidate in candidates)
        // As in [refreshCallInfo]: a call too short to be asked stops a pass.
        if (!known(_guessKey(candidate)) && _candidateCall(candidate).length >= 3) _guessKey(candidate): candidate,
    };
    // A question the call-info pass ([refreshCallInfo]) is asking is in
    // [_guessesAsking] too, so it is waited on below rather than asked again;
    // the call's other references, and a merged spot's, are asked at once.
    final unknown = stillUnknown();
    final elsewhere = {for (final key in unknown.keys) ?_guessesAsking[key]};
    final asking = [
      for (final entry in unknown.entries)
        if (!_guessesAsking.containsKey(entry.key)) entry,
    ];
    final done = Completer<void>();
    for (final entry in asking) {
      _guessesAsking[entry.key] = done.future;
    }
    var learned = false;
    try {
      for (final batch in _batches(asking)) {
        final results = await extensions.lookupCalls(
          [for (final entry in batch) (call: _candidateCall(entry.value), qso: entry.value)],
          operation: operation,
          online: false,
          purpose: 'spots',
          streakKey: _lookupStreakKey,
        );
        // Released while asking: what was found describes a board nobody
        // reads, and would outlive the release that cleared the cache.
        if (stale()) return false;
        if (results.every((result) => result == null)) break;
        // Null is no answer at all, as in [refreshCallInfo]: asked again
        // on the next pass rather than cached as knowing nothing.
        for (final (i, result) in results.indexed) {
          if (result == null) continue;
          learned |= _keepGuess(batch[i].key, result, revision);
          // The call info is the same answer, whatever references it was
          // asked with: kept, a call-info pass need not ask the call again.
          final call = _candidateCall(batch[i].value);
          if (!_callInfoCurrent(call, now)) _keepCallInfo(call, result, revision);
        }
      }
    } catch (error, stack) {
      // The crossing failed outright, which no answer says: reported once it
      // keeps happening, and the calls asked again on the next pass.
      ErrorReportingService.reportIfRepeated(_lookupStreakKey, error, stack, context: 'Looking up spotted stations');
      return false;
    } finally {
      _guessesAsking.removeWhere((_, pass) => pass == done.future);
      done.complete();
    }
    await Future.wait(elsewhere);
    return (learned || revision != dataRevision.value) && !stale();
  }

  /// [candidates], each carrying what the board guesses of its station as
  /// the lookup's guess (`their.guess`), as a contact typed in the logging
  /// panel does: [only] those parts of it, where named.
  Map<String, Map<String, dynamic>> _withGuesses(Map<String, Map<String, dynamic>> candidates, {Set<String>? only}) => {
    for (final MapEntry(:key, :value) in candidates.entries)
      key: switch (_candidateGuesses[_guessKey(value)]?.guess) {
        final guess? when only == null || guess.keys.any(only.contains) => {
          ...value,
          'their': {
            ...?asQsonMap(value['their']),
            'guess': {
              ...?asQsonMap(asQsonMap(value['their'])?['guess']),
              for (final MapEntry(:key, :value) in guess.entries)
                if (only == null || only.contains(key)) key: value,
            },
          },
        },
        _ => value,
      },
  };

  /// Folds [_judgements] into [_scores] ([ChaseService.withNotices]).
  void _mergeChase() {
    final chase = this.chase;
    final chasing = _shown?.chasing ?? false;
    if (chase == null || _judgements.isEmpty && !chasing) {
      _withChase = _scores;
      return;
    }
    _withChase = {
      for (final key in {..._scores.keys, ..._judgements.keys}) key: chase.withNotices(_scores[key], _judgements[key] ?? const [], chasing: chasing),
    };
  }

  /// The activity types this operation has hunted, cached by `ScoringService`.
  /// What makes POTA's rules apply to a chaser's spots at all — an operation
  /// that activates nothing names no activity on its own refs.
  static Set<String> _huntedRefTypesOf(Operation operation) => ((operation.localData['huntedRefTypes'] as List?) ?? const []).whereType<String>().toSet();

  @override
  void dispose() {
    _scoreDebounce?.cancel();
    _callInfoSoon?.cancel();
    if (_subscribers > 0) {
      spots.removeListener(_onSpotsChanged);
      settings.removeListener(_onSettingsChanged);
      radio.removeListener(_onRadioChanged);
      chase?.removeListener(_onChaseChanged);
      dataRevision.removeListener(_onDataChanged);
      _unsubscribeSpots?.call();
    }
    super.dispose();
  }
}
