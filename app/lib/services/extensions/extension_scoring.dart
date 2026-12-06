// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The scoring hook calls `ExtensionService` makes — the batched pass and the
// two live paths — with the failure reporting they share. A mixin rather than
// an extension so a test double can still override one call; the host-facing
// members it needs (`host`, `getScoringScopes`) are the service's own.

import 'dart:collection';
import 'dart:math' show max;

import 'package:flutter/foundation.dart' show ValueNotifier, debugPrint;
import 'package:halo_core/halo_core.dart' show HookRef, Hooks;
import 'package:halo_extension_host/halo_extension_host.dart';
// The scorer-selection helpers live beside the host, under one name here so
// a call reads as what it is.
import 'package:halo_extension_host/halo_extension_host.dart' as priority;

import '../error_reporting_service.dart';
import 'extension_info.dart';

/// One scorer's cached end-of-log checkpoint, as `ScoringService` stores it:
/// its scoresheet and the day the sheet ends on, which the harness needs back
/// beside it (`resumeDay`) to keep a scorer's per-day state honest across a
/// resume.
/// resumed fold — and the name the runtime may hold it under (`resumeKey`),
/// derived from the checkpoint's stamp by [checkpointKeyOf], so a live call can
/// name the sheet instead of sending it across the bridge every keystroke.
///
/// [sheet] is null when the app does not have it: a harness that holds the
/// app's checkpoints by name leaves the sheet out of its answer, and such a
/// checkpoint can only be named ([ExtensionScoring.holdsCheckpoint]).
typedef ScoringCheckpoint = ({Object? sheet, int? day, String key});

/// What a harness throws when a request names a checkpoint it does not hold —
/// the SDK's `RESUME_MISSING`. The one error that is answered rather than
/// reported: with the sheet, once.
const kResumeMissing = 'resume-missing';

/// The entry a `scoreCandidates` answer carries to say the named checkpoint
/// is held — the SDK's `CHECKPOINT_HELD_KEY`. Not a candidate's verdict, and
/// the verdict merge skips it as it skips anything that is not a map.
const kCheckpointHeldKey = '\$checkpointHeld';

/// What the live single-QSO path hands the scorers instead of the whole log:
/// each scorer's checkpoint, keyed like `local_data['scoring']`, and the
/// contacts logged since it. One value, because the two halves are only right
/// together — a checkpoint sent without its tail calls the contact just logged
/// "not a duplicate". `ScoringService.resolveScoringResume` is the one place
/// that builds it.
typedef ScoringResume = ({Map<String, ScoringCheckpoint> checkpoints, List<Map<String, dynamic>> tail});

/// What a batch pass resuming from a checkpoint only the runtime had meets
/// when the runtime has let it go. Nothing is wrong: the pass folds the log
/// again, and nothing is reported.
class ScoringCheckpointMissing implements Exception {
  ScoringCheckpointMissing(this.scorerKey, this.key);

  final String scorerKey;
  final String key;

  @override
  String toString() => 'ScoringCheckpointMissing: $scorerKey no longer holds $key';
}

/// A `scoring` hook that threw, timed out, or was unreachable — one scorer
/// failing a pass, never the pass itself. Classified `report` in
/// [ErrorPolicy]: a broken scorer is a defect in that extension, and there is
/// nothing the operator can do about it mid-activation, so it goes to the
/// crash backend without a notice.
///
/// What it costs is worth stating: the pass returns without that scorer's
/// verdicts, so on the spots board its contributions are simply ABSENT — no
/// duplicate strike from `core`, no multiplier accent from a contest scorer.
/// An absence looks like a quiet board rather than like a failure, which is
/// exactly why this reaches the backend rather than only the console.
class ScoringHookFailure implements Exception {
  ScoringHookFailure(this.scorerKey, this.method, this.cause);
  final String scorerKey;
  final String method;
  final Object cause;

  @override
  String toString() => 'ScoringHookFailure: scorer "$scorerKey" failed $method: $cause';
}

/// The [ErrorReportingService.reportIfRepeated] key for one scorer's failures
/// of one method. Per scorer AND per method so a contest scorer stuck on the
/// spots pass cannot mask the core scorer breaking on the logging one.
String _scorerFailureKey(String scorerKey, String method) => 'scoring:$scorerKey:$method';

/// Reports one scorer's failure to the crash backend, at most once per scorer
/// per method until it succeeds again — a pass runs every couple of minutes
/// for as long as an operation is open, so a scorer broken for a four-hour
/// activation is one event, not a hundred. [ErrorReportingService.recordSuccess]
/// on the answering path is what re-arms it, making a second event mean a
/// second outage.
void _reportScorerFailure(String scorerKey, String method, Object error, StackTrace stackTrace) {
  ErrorReportingService.reportIfRepeated(
    _scorerFailureKey(scorerKey, method),
    ScoringHookFailure(scorerKey, method, error),
    stackTrace,
    context: 'scoring:$scorerKey:$method',
    threshold: 1,
  );
}

/// The failure streak for building a spots pass's own checkpoints
/// ([ExtensionScoring.scoreCandidates]'s `resumesFor`): one report until it
/// next succeeds, not one per spots refresh.
const _candidateResumesKey = 'scoring:candidateResumes';

/// How long one scorer gets to answer [ExtensionScoring.scoreQso]. Public so
/// the contest bench can tell a sample that ran out the clock from an answer.
const kScoreQsoTimeout = Duration(seconds: 4);

/// How long one call of a rescore (`ScoringHook.scoreQsos`) may take.
const kScoreQsosTimeout = Duration(seconds: 10);

/// The same for [ExtensionScoring.scoreCandidates] — longer, since it folds
/// the whole log once and then scores every candidate, where the other scores
/// one.
const kScoreCandidatesTimeout = Duration(seconds: 20);

mixin ExtensionScoring {
  ExtensionHost? get host;

  /// Every registered scorer's scope, keyed by scorer — what
  /// `ExtensionService.scorersFor` selects from.
  Future<Map<String, dynamic>> getScoringScopes();

  /// What names a scorer on a pill when scorers disagree (see [scoreQso]).
  List<ExtensionInfo> get availableExtensions;

  /// Ticks whenever the runtime is replaced; see `ExtensionService`.
  ValueNotifier<int> get runtimeGeneration;

  /// The checkpoints the running runtime has said it holds, per
  /// `scorer|operation`: the one end sheet a harness keeps for an operation,
  /// or the whole ladder one that manages checkpoints keeps
  /// (`heldCheckpoints`). A caller still naming a checkpoint the harness has
  /// let go is sent with its sheet outright rather than refused and resent. A
  /// request whose checkpoint is here crosses the bridge without its sheet —
  /// on a long log, most of the request. Emptied with the runtime: a new
  /// runtime holds nothing, whatever the old one said.
  final Map<String, Set<String>> _heldCheckpoints = {};
  int _heldGeneration = -1;

  /// The slots whose harness has said which checkpoints it holds, and so
  /// keeps more than one: a live call sending it a sheet adds to them rather
  /// than replacing the one.
  final Set<String> _ladderSlots = {};

  /// How many times a scorer has failed inside [scoreCandidates]: what a
  /// caller reads before and after a pass to tell a result that is only the
  /// surviving scorers' verdicts from a whole answer, the map alone looking
  /// the same either way.
  int get candidateScorerFailures => _candidateScorerFailures;
  int _candidateScorerFailures = 0;

  Map<String, Set<String>> get _held {
    final generation = runtimeGeneration.value;
    if (generation != _heldGeneration) {
      _heldCheckpoints.clear();
      _ladderSlots.clear();
      _heldGeneration = generation;
    }
    return _heldCheckpoints;
  }

  static String _heldSlot(String scorerKey, Map<String, dynamic> args) => '$scorerKey|${(args['operation'] as Map?)?['uuid'] ?? ''}';

  /// The operations other than [keep] the running runtime holds checkpoints
  /// for, with the scorers that hold them.
  Map<String, Set<String>> heldElsewhere(String keep) {
    final held = <String, Set<String>>{};
    for (final slot in _held.keys) {
      final at = slot.indexOf('|');
      final operationUuid = slot.substring(at + 1);
      if (operationUuid != keep) (held[operationUuid] ??= {}).add(slot.substring(0, at));
    }
    return held;
  }

  /// Has [scorerKey] let go of every checkpoint it holds for the operation
  /// [operation] describes: a pass over no contacts that names one
  /// checkpoint, a blank sheet, and keeps no other. Asked of a harness from
  /// before checkpoints, it changes nothing. A failure is only logged: the
  /// harness then keeps them until its own bound on operations lets them go.
  /// A timeout is not one: the call still runs once the engine reaches it.
  Future<void> releaseCheckpoints(String scorerKey, Map<String, dynamic> operation) async {
    final host = this.host;
    if (host == null) return;
    final slot = _heldSlot(scorerKey, {'operation': operation});
    try {
      await host.inBackground(
        () => host.invoke(
          Hooks.scoringScoreQsos,
          key: scorerKey,
          args: {'operation': operation, 'qsos': const <Object>[], 'checkpointKey': 'released', 'keepCheckpoints': const <String>[], 'omitScoresheet': true},
          timeout: kScoreQsosTimeout,
        ),
      );
    } on ExtensionHostException catch (e) {
      debugPrint('[scoring] $scorerKey did not confirm letting go of ${operation['uuid']}: ${e.message}');
    }
    _held.remove(slot);
    _ladderSlots.remove(slot);
  }

  /// Has the runtime let go of every operation's log copy but [keep]'s.
  Future<void> releaseLogCopies({required String keep}) async {
    final host = this.host;
    if (host == null) return;
    try {
      await host.inBackground(() => host.invoke(Hooks.runtimeReleaseLogCopies, key: 'kernel', args: {'keep': keep}, timeout: kScoreQsosTimeout));
    } on ExtensionHostException catch (e) {
      debugPrint('[scoring] the runtime did not confirm letting go of its log copies: ${e.message}');
    }
  }

  /// Whether the running runtime has said [scorerKey] holds the checkpoint
  /// named [key] for [operationUuid] — what a checkpoint whose sheet the app
  /// does not have needs before it can be resumed from.
  bool holdsCheckpoint(String scorerKey, String operationUuid, String key) => _held['$scorerKey|$operationUuid']?.contains(key) ?? false;

  /// Invokes a scoring method whose request may resume from a checkpoint.
  /// [args] carries the checkpoint (`resumeKey`, `resumeFrom` when the app
  /// has the sheet, `resumeDay`); the sheet is left out when the runtime
  /// holds the key. When the runtime answers that it does not — a restart
  /// the generation did not see, or one operation more than it keeps — the
  /// sheet is sent once more, or without one a live call folds cold, and a
  /// batch pass fails with [ScoringCheckpointMissing] for its caller to fold
  /// the log again. On success a held answer records what the runtime now
  /// holds: the checkpoints a batch pass says it keeps, or the one it
  /// produced (`checkpointKey`), or the one a live call named. A harness
  /// without the cache never says so, and keeps receiving the sheet. A
  /// [background] call goes in the host's background lane
  /// ([HookCalls.inBackground]), its resend too.
  Future<dynamic> _invokeResumable(
    ExtensionHost host,
    String scorerKey,
    HookRef hook,
    Map<String, dynamic> args, {
    required Duration timeout,
    bool background = false,
  }) async {
    Future<dynamic> invoke(Map<String, dynamic> sent) {
      Future<dynamic> call() => host.invoke(hook, key: scorerKey, args: sent, timeout: timeout);
      return background ? host.inBackground(call) : call();
    }

    final generation = runtimeGeneration.value;
    final slot = _heldSlot(scorerKey, args);
    final resumeKey = args['resumeKey'];
    final named = resumeKey is String && (_held[slot]?.contains(resumeKey) ?? false)
        ? ({...args}
            ..remove('resumeFrom')
            ..remove('resumeDay'))
        : args;
    dynamic result;
    try {
      result = await invoke(named);
    } on ExtensionHostException catch (e) {
      if (resumeKey is! String || !e.message.startsWith(kResumeMissing)) rethrow;
      _held[slot]?.remove(resumeKey);
      final Map<String, dynamic> again;
      if (args.containsKey('resumeFrom') && !identical(named, args)) {
        again = args;
      } else if (args.containsKey('resumeFrom')) {
        rethrow;
      } else if (hook == Hooks.scoringScoreQsos) {
        // A tail without the sheet it continues is no pass at all. Visible for
        // the reason the line below is: each one costs the caller a whole-log
        // fold.
        debugPrint('[scoring] the runtime no longer holds $resumeKey for $scorerKey — the pass folds the log again');
        throw ScoringCheckpointMissing(scorerKey, resumeKey);
      } else {
        // The live paths read the log for themselves without a checkpoint,
        // and the tail is then part of what they read.
        again = {...args}
          ..remove('resumeKey')
          ..remove('resumeDay')
          ..remove('qsos');
      }
      // Visible on purpose: a runtime and a host that keep disagreeing would
      // pay this double round trip on every keystroke, silently otherwise.
      debugPrint(
        '[scoring] the runtime no longer holds $resumeKey for $scorerKey — ${identical(again, args) ? 'sending the checkpoint again' : 'folding the log'}',
      );
      try {
        result = await invoke(again);
      } on ExtensionHostException catch (retry) {
        // A runtime refusing the sheet it was just handed is the harness's
        // bug, not the scorer's; the report has to say which.
        throw ExtensionHostException('the resend after $kResumeMissing failed: ${retry.message}');
      }
      if (!identical(again, args)) return result;
    }
    // Not for a runtime that is already gone: the answer would be filed
    // against its successor.
    if (result is! Map || runtimeGeneration.value != generation) return result;
    final listed = result['heldCheckpoints'];
    if (hook == Hooks.scoringScoreQsos && listed is List) {
      _ladderSlots.add(slot);
      _held[slot] = listed.whereType<String>().toSet();
    } else if (result['checkpointHeld'] == true || result[kCheckpointHeldKey] == true) {
      final key = hook == Hooks.scoringScoreQsos ? args['checkpointKey'] : resumeKey;
      if (key is String) {
        if (_ladderSlots.contains(slot)) {
          (_held[slot] ??= {}).add(key);
        } else {
          _held[slot] = {key};
        }
      }
    }
    return result;
  }

  /// One scorer's batched pass over an operation's QSOs. [resumeFrom] hands back
  /// that scorer's cached end-of-log scoresheet so only [qsos] — a tail — needs
  /// replaying; omit it for a full pass. No one at the keyboard waits on a
  /// pass, so it goes in the host's background lane.
  Future<Map<String, dynamic>?> scoreQsos({required String scorerKey, required Map<String, dynamic> args, Duration timeout = kScoreQsosTimeout}) async {
    final host = this.host;
    if (host == null) return null;
    try {
      final result = await _invokeResumable(host, scorerKey, Hooks.scoringScoreQsos, args, timeout: timeout, background: true);
      if (result is! Map) return null;
      ErrorReportingService.recordSuccess(_scorerFailureKey(scorerKey, Hooks.scoringScoreQsos.method));
      return result.cast<String, dynamic>();
    } on ScoringCheckpointMissing {
      // No defect anywhere: the caller folds the log again.
      return null;
    } catch (e, stackTrace) {
      // One contest's scorer blowing up must not cost the operation its core
      // scoring, so failures are per-scorer.
      _reportScorerFailure(scorerKey, Hooks.scoringScoreQsos.method, e, stackTrace);
      return null;
    }
  }

  /// Scores the single in-progress QSO — the callsign being typed, before
  /// Enter — for the logging panel's live call-info line. Returns
  /// `{notices, alerts}` of scoring keys (`duplicate`, `newBand`, `newMode`,
  /// `newDXCC`, `newState`, `newProvince`, plus whatever a contest scorer emits
  /// — the vocabulary is open), merged across every scorer relevant to the
  /// operation, and `incomplete`, the fields any of them still needs before
  /// the contact may be logged, when one does — or null when the runtime
  /// isn't up. Debounced on the caller's side.
  /// [excludeUuid] drops the record being edited so it can't flag itself as
  /// its own duplicate. [operation] must carry `uuid` (the hook reads the log
  /// via it) — pass the same uuid-folded shape command hooks get.
  ///
  /// [operation] is the CURRENT segment, not the base, so scorer selection
  /// follows what the operator is doing right now: a contest that ended at a
  /// break stops contributing pills, one that started at a break begins.
  /// [segments] (`SegmentedOperation.payload`, omitted when unsegmented) is
  /// what lets the hook fold the history under each QSO's own segment
  /// (docs/design/contests.md §5.1.3).
  ///
  /// [huntedRefTypes] are the activity types this operation has hunted —
  /// `Operation.localData['huntedRefTypes']`, cached by `ScoringService`. The
  /// candidate's OWN references are added to them here, so the first contact
  /// with a program still selects its scorer before any rescore has recorded
  /// it. Without either, an operation that activates nothing selects no
  /// activity scorer and the pills fall back to the core dupe rule alone (see
  /// `ExtensionService.scorersFor`).
  ///
  /// [resume] carries the cached end-of-log checkpoints by scorer key and the
  /// contacts logged since them — `ScoringService`'s `resolveScoringResume`
  /// is the one place that decides when they may be sent. A scorer that gets
  /// one skips reading and folding the whole log, which at a few thousand
  /// contacts is the difference between a pill that keeps up with typing and
  /// one that queues every other hook behind it. A scorer with no checkpoint
  /// (one this candidate's own refs just selected) still folds cold; the tail
  /// travels only beside a checkpoint.
  Future<Map<String, dynamic>?> scoreQso({
    required Map<String, dynamic> operation,
    required Map<String, dynamic> qso,
    String? excludeUuid,
    List<Map<String, dynamic>>? segments,
    Set<String> huntedRefTypes = const {},
    ScoringResume? resume,
  }) async {
    final host = this.host;
    if (host == null) return null;

    final scopes = await getScoringScopes();
    final scorers = [
      for (final scorer in priority.scorersFor(operation, scopes, alsoRefTypes: {...huntedRefTypes, ...priority.refTypesOf(qso)}))
        if (priority.judgesCandidate(scorer, scopes[scorer.key], qso)) scorer,
    ];
    if (scorers.isEmpty) return null;

    // Sorted by scorer key so the merged notice/alert order is stable —
    // invokeHookAll gives no ordering guarantee, and the call-info line builds
    // a dedupe signature by joining these lists.
    final notices = SplayTreeSet<String>();
    final alerts = SplayTreeSet<String>();
    // Every scorer's, the fallback's included: a field one scorer still needs
    // holds the contact back whoever else is satisfied.
    final incomplete = <String>{};
    var any = false;
    // The fallback scorer's own verdict, held back until every other scorer has
    // answered: once one of them has judged this QSO on the worked-before axis,
    // the fallback's judgement of it yields (see [Scorer],
    // [judgesWorkedBefore]).
    final fallbackNotices = SplayTreeSet<String>();
    final fallbackAlerts = SplayTreeSet<String>();
    var judgedByOther = false;
    // Each non-fallback scorer's own keys, for naming them when they disagree —
    // merged, since a scorer is invoked once per ref type that selected it.
    final byScorer = <String, List<String>>{};

    await Future.wait(
      scorers.map((scorer) async {
        try {
          final checkpoint = resume?.checkpoints[scorer.key];
          final tail = resume?.tail;
          final result = await _invokeResumable(host, scorer.key, Hooks.scoringScoreQso, {
            'operation': operation,
            'qso': qso,
            'excludeUuid': ?excludeUuid,
            'ref': ?scorer.ref,
            'segments': ?segments,
            // Absent, not null, without one: the harness branches on the key's
            // presence, and a null would resume from nothing.
            'resumeKey': ?checkpoint?.key,
            'resumeFrom': ?checkpoint?.sheet,
            'resumeDay': ?checkpoint?.day,
            if (checkpoint != null && tail != null && tail.isNotEmpty) 'qsos': tail,
          }, timeout: kScoreQsoTimeout);
          if (result is! Map) return;
          any = true;
          ErrorReportingService.recordSuccess(_scorerFailureKey(scorer.key, Hooks.scoringScoreQso.method));
          if (!scorer.fallback && judgesWorkedBefore(result)) judgedByOther = true;
          final ownNotices = ((result['notices'] as List?) ?? const []).whereType<String>();
          final ownAlerts = ((result['alerts'] as List?) ?? const []).whereType<String>();
          (scorer.fallback ? fallbackNotices : notices).addAll(ownNotices);
          (scorer.fallback ? fallbackAlerts : alerts).addAll(ownAlerts);
          incomplete.addAll(((result['incomplete'] as List?) ?? const []).whereType<String>());
          // `dupe: false` with no pills is a ruling too: "worked before, and this
          // one counts" against another scorer's duplicate is a disagreement.
          if (!scorer.fallback && (ownNotices.isNotEmpty || ownAlerts.isNotEmpty || result['dupe'] == false)) {
            byScorer.putIfAbsent(scorer.key, () => []).addAll([...ownAlerts, ...ownNotices]);
          }
        } catch (e, stackTrace) {
          // A scorer that FAILED judged nothing, so the fallback speaks for this
          // QSO after all rather than the row going bare.
          _reportScorerFailure(scorer.key, Hooks.scoringScoreQso.method, e, stackTrace);
        }
      }),
    );

    if (!any) return null;
    if (judgedByOther) {
      notices.addAll(fallbackNotices.where((n) => !kWorkedBeforeNotices.contains(n)));
      alerts.addAll(fallbackAlerts.where((a) => !kWorkedBeforeAlerts.contains(a)));
    } else {
      notices.addAll(fallbackNotices);
      alerts.addAll(fallbackAlerts);
    }
    final sources = _sourcesIfDisagreeing(byScorer);
    return {'notices': notices.toList(), 'alerts': alerts.toList(), 'sources': ?sources, if (incomplete.isNotEmpty) 'incomplete': incomplete.toList()};
  }

  /// Which scorers said each key, by short name — only when they DISAGREE:
  /// one calls the QSO a `duplicate` and another, with pills of its own, does
  /// not. "Dupe!" beside "New Day" reads as nonsense until the pills say whose
  /// rule each is ("PAQP: Dupe!", "POTA: New Day"); scorers that agree, or a
  /// lone scorer, keep the bare pills. Null otherwise. The fallback scorer is
  /// never named: whatever it says beside another scorer is not about a prior
  /// contact (see [Scorer]).
  Map<String, List<String>>? _sourcesIfDisagreeing(Map<String, List<String>> byScorer) {
    final dupes = {
      for (final entry in byScorer.entries)
        if (entry.value.contains('duplicate')) entry.key,
    };
    if (dupes.isEmpty || byScorer.keys.every(dupes.contains)) return null;
    final sources = SplayTreeMap<String, SplayTreeSet<String>>();
    for (final MapEntry(key: scorer, value: keys) in byScorer.entries) {
      for (final key in keys) {
        sources.putIfAbsent(key, SplayTreeSet.new).add(_scorerLabel(scorer));
      }
    }
    return {for (final entry in sources.entries) entry.key: entry.value.toList()};
  }

  /// A scorer's extension's short name ("PAQP", "POTA"): every scoring hook
  /// registers under its extension's own key.
  String _scorerLabel(String scorerKey) => availableExtensions.where((info) => info.key == scorerKey).firstOrNull?.effectiveShortName ?? scorerKey;

  /// The same live judgement as [scoreQso], for many not-yet-logged candidates
  /// at once — the Spots Panel annotating every spot on screen against the
  /// operation's log. Returns `{candidateKey: {notices, alerts, icons?, value?}}`
  /// merged across every scorer relevant to [operation] — `icons` the
  /// `{icon, color?}` each scorer that named one gave the candidate, in the
  /// scorers' order, each name once; `value` the most points any scorer
  /// other than a fallback gave it — or null when NO pass happened — the
  /// runtime isn't up, or no scorer applies. A scorer that ran and failed is
  /// not that case: see the return below.
  ///
  /// One bridge crossing per scorer, not per candidate: the runtime folds the
  /// log once and scores every candidate against it (DESIGN.md §4). Calling
  /// [scoreQso] in a loop instead would cost a round-trip AND a whole-log fold
  /// per spot, which is why this exists.
  ///
  /// [candidates] is keyed by whatever the caller can match up afterwards —
  /// candidates have no uuid, since a spot is not a record. Keys absent from
  /// the result had nothing to report.
  ///
  /// [operationUuid] is taken separately and folded in here rather than left to
  /// the caller: it is how the hook reaches the log, and an [operation] map
  /// without it scores every candidate against an EMPTY log — no errors, no
  /// warnings, just nothing ever reported as a duplicate.
  /// [resume] is as [scoreQso]'s: the cached checkpoints by scorer and the
  /// contacts logged since them, from `ScoringService`'s
  /// `resolveScoringResume`, which is the one place that decides when they
  /// may be sent. A scorer that gets one skips the whole-log fold, which on a
  /// long log is the dominant cost of a pass.
  ///
  /// [resumesFor] is asked for the selected scorers [resume] has no
  /// checkpoint for, and answers with a resume of their own for each it
  /// can — in practice the ones a candidate's own references brought in
  /// (`ScoringService.candidateResumesFor`). Each carries its own tail: these
  /// checkpoints are not the operation's, and stand at a different point in
  /// the log. [background] for a caller no one waits on, the spots board's
  /// refresh: each scorer's call goes in the host's background lane.
  /// [candidate] with `their.call` trimmed and uppercased, as the log
  /// spells calls: scorers key their worked-call tables on the call as
  /// spelled, so a lowercase one, from an extension or a spot, is never a
  /// duplicate of anything.
  static Map<String, dynamic> _withCallUppercased(Map<String, dynamic> candidate) => switch (candidate['their']) {
    final Map<dynamic, dynamic> their when their['call'] is String => {
      ...candidate,
      'their': {...their.cast<String, dynamic>(), 'call': (their['call'] as String).trim().toUpperCase()},
    },
    _ => candidate,
  };

  /// A scorer the operation itself names: neither a fallback nor one a
  /// hunted reference brought in, the two that carry no operation ref.
  static bool _isNamed(Scorer scorer) => !scorer.fallback && scorer.ref != null;

  Future<Map<String, Map<String, dynamic>>?> scoreCandidates({
    required Map<String, dynamic> operation,
    required String operationUuid,
    required Map<String, Map<String, dynamic>> candidates,
    List<Map<String, dynamic>>? segments,
    ScoringResume? resume,
    Future<Map<String, ScoringResume>> Function(List<Scorer> scorers)? resumesFor,
    Set<String> huntedRefTypes = const {},
    bool background = false,
  }) async {
    final host = this.host;
    if (host == null || candidates.isEmpty) return null;

    final withUuid = {...operation, 'uuid': operationUuid};
    // The candidates' own references count as well as the log's: a station
    // worked bare who is now spotted at a park is a NEW reference, and a
    // log-only rule would leave that spot struck as a plain duplicate.
    final scopes = await getScoringScopes();
    final scorers = priority.scorersFor(
      withUuid,
      scopes,
      alsoRefTypes: {...huntedRefTypes, for (final candidate in candidates.values) ...priority.refTypesOf(candidate)},
    );
    if (scorers.isEmpty) return null;

    // Sorted like scoreQso's, so a candidate's merged notice order is stable
    // across refreshes and the panel's styling doesn't flicker between two
    // scorers' orderings.
    final merged = <String, ({SplayTreeSet<String> notices, SplayTreeSet<String> alerts})>{};
    // Per CANDIDATE, not per pass: the fallback yields only on the candidates
    // another scorer has judged on the worked-before axis (see [Scorer],
    // [judgesWorkedBefore]). A whole spots board answered with
    // `missingExchange` — which is what a VHF test says about every spot, since
    // a spot carries no exchange — has been judged on no such thing, and the
    // board would otherwise lose its dupe striking outright.
    final fallbackMerged = <String, ({SplayTreeSet<String> notices, SplayTreeSet<String> alerts})>{};
    final judgedByOther = <String>{};
    // The best a scorer the operation names gives each candidate. Not a
    // fallback's: core gives every unworked station a point, and a scorer that
    // only marks spots gives every one 0 — either would decide what a 0 from
    // the contest means. Nor a hunt-only one's: POTA, brought in by a park on
    // a spot, credits a DX activator Sweepstakes counts for nothing.
    final values = <String, num>{};
    // A named scorer that failed gave no value, and the best of the others is
    // then no answer: a contest's 0 would pass over every DX spot an activation
    // it ran beside still credits.
    var namedFailed = false;
    var any = false;
    // Tracked apart from [any] because the two mean opposite things to the
    // caller. No scorer answering can be a pass that had nothing to say, or a
    // runtime not up yet; a scorer FAILING is a verdict that should exist and
    // doesn't — and the board must not keep showing the last one it had.
    var failed = false;

    // A hunt-only scorer sees only the candidates hunting its references
    // (see [priority.judgesCandidate]), and none means no call at all.
    final everyCandidate = [
      for (final entry in candidates.entries) {'key': entry.key, 'qso': _withCallUppercased(entry.value)},
    ];
    final batches = [
      for (final scorer in scorers)
        (
          scorer: scorer,
          payload: [
            for (final item in everyCandidate)
              if (priority.judgesCandidate(scorer, scopes[scorer.key], item['qso'] as Map<String, dynamic>)) item,
          ],
        ),
    ].where((batch) => batch.payload.isNotEmpty).toList();
    // Every selected scorer had nothing on this board to judge: a pass with
    // nothing to report, which un-strikes the board. Null would keep verdicts
    // no scorer computes any more.
    if (batches.isEmpty) return const {};
    // By call, read back in the batches' order: the answers land in whatever
    // order the calls finish, and a row's icons must not trade places between
    // refreshes. Per call rather than per scorer key, since one scorer runs
    // once for each type of reference it covers that the operation carries.
    final iconsByCall = [for (final _ in batches) <String, Map<String, String>>{}];
    // By call too: the candidates on which a fallback scorer said nothing but
    // worked-before, whose icon then goes if another scorer ruled on that
    // axis. Its OWN verdict, not the fallbacks' merged one: a fallback with an
    // icon and nothing to yield keeps it beside core's yielded duplicate.
    final yieldingByCall = [for (final _ in batches) <String>{}];

    final uncovered = [
      for (final batch in batches)
        if (resume?.checkpoints[batch.scorer.key] == null) batch.scorer,
    ];
    // Started beside the covered scorers' calls rather than ahead of them:
    // building a checkpoint can be a whole-log pass, and core's verdicts need
    // not wait for it. A saving, never a precondition — a failure leaves
    // those scorers to fold cold, as they would with no builder at all.
    final own = uncovered.isEmpty || resumesFor == null
        ? null
        : resumesFor(uncovered).then(
            (resumes) {
              ErrorReportingService.recordSuccess(_candidateResumesKey);
              return resumes;
            },
            onError: (Object e, StackTrace stackTrace) {
              ErrorReportingService.reportIfRepeated(_candidateResumesKey, e, stackTrace, context: _candidateResumesKey, threshold: 1);
              return const <String, ScoringResume>{};
            },
          );

    await Future.wait(
      batches.indexed.map((entry) async {
        final (index, (:scorer, :payload)) = entry;
        try {
          final shared = resume?.checkpoints[scorer.key];
          final ownResumes = shared == null ? await own : null;
          final mine = ownResumes?[scorer.key];
          final checkpoint = shared ?? mine?.checkpoints[scorer.key];
          final tail = shared != null ? resume?.tail : mine?.tail;
          final result = await _invokeResumable(
            host,
            scorer.key,
            Hooks.scoringScoreCandidates,
            {
              'operation': withUuid,
              'candidates': payload,
              'ref': ?scorer.ref,
              'segments': ?segments,
              // As scoreQso's: absent, not null, without a checkpoint, and the
              // tail only beside one.
              'resumeKey': ?checkpoint?.key,
              'resumeFrom': ?checkpoint?.sheet,
              'resumeDay': ?checkpoint?.day,
              if (checkpoint != null && tail != null && tail.isNotEmpty) 'qsos': tail,
            },
            timeout: kScoreCandidatesTimeout,
            background: background,
          );
          if (result is! Map) return;
          any = true;
          ErrorReportingService.recordSuccess(_scorerFailureKey(scorer.key, Hooks.scoringScoreCandidates.method));
          for (final entry in result.entries) {
            final key = entry.key;
            final value = entry.value;
            if (key is! String || value is! Map) continue;
            if (!scorer.fallback && judgesWorkedBefore(value)) judgedByOther.add(key);
            if (_isNamed(scorer)) {
              if (value['value'] case final num points) values[key] = max(values[key] ?? points, points);
            }
            final target = scorer.fallback ? fallbackMerged : merged;
            final into = target.putIfAbsent(key, () => (notices: SplayTreeSet<String>(), alerts: SplayTreeSet<String>()));
            final ownNotices = ((value['notices'] as List?) ?? const []).whereType<String>();
            final ownAlerts = ((value['alerts'] as List?) ?? const []).whereType<String>();
            into.notices.addAll(ownNotices);
            into.alerts.addAll(ownAlerts);
            if (scorer.fallback &&
                (ownNotices.isNotEmpty || ownAlerts.isNotEmpty) &&
                ownNotices.every(kWorkedBeforeNotices.contains) &&
                ownAlerts.every(kWorkedBeforeAlerts.contains)) {
              yieldingByCall[index].add(key);
            }
            if (value['icon'] case final String icon when icon.isNotEmpty) {
              iconsByCall[index][key] = {'icon': icon, if (value['color'] case final String color) 'color': color};
            }
          }
        } catch (e, stackTrace) {
          // Per-scorer, like scoreQso: a contest scorer that throws must not cost
          // the spots their core dupe marking.
          failed = true;
          _candidateScorerFailures++;
          if (_isNamed(scorer)) namedFailed = true;
          _reportScorerFailure(scorer.key, Hooks.scoringScoreCandidates.method, e, stackTrace);
        }
      }),
    );

    // A failure returns the surviving scorers' verdicts — an EMPTY map when
    // the only scorer was the one that failed — rather than null. Null means
    // "no pass happened", which the panel answers by keeping the verdicts it
    // has; doing that here would leave a board struck through by a scorer that
    // is no longer running. Losing the strikes is the safe direction: an
    // un-struck worked spot costs a glance, a struck unworked one costs the
    // contact.
    if (!any && !failed) return null;
    for (final entry in fallbackMerged.entries) {
      final judged = judgedByOther.contains(entry.key);
      final notices = judged ? entry.value.notices.where((n) => !kWorkedBeforeNotices.contains(n)) : entry.value.notices;
      final alerts = judged ? entry.value.alerts.where((a) => !kWorkedBeforeAlerts.contains(a)) : entry.value.alerts;
      if (notices.isEmpty && alerts.isEmpty) continue;
      final into = merged.putIfAbsent(entry.key, () => (notices: SplayTreeSet<String>(), alerts: SplayTreeSet<String>()));
      into.notices.addAll(notices);
      into.alerts.addAll(alerts);
    }
    // A fallback's icon goes with a verdict it yielded outright, as nothing
    // says what else the icon was about.
    List<Map<String, String>> iconsOf(String key) {
      final seen = <String>{};
      return [
        for (final (index, _) in batches.indexed)
          if (!(yieldingByCall[index].contains(key) && judgedByOther.contains(key)))
            if (iconsByCall[index][key] case final icon? when seen.add(icon['icon']!)) icon,
      ];
    }

    if (namedFailed) values.clear();
    return {
      for (final key in {...merged.keys, for (final icons in iconsByCall) ...icons.keys, ...values.keys})
        if ((notices: merged[key]?.notices ?? const <String>{}, alerts: merged[key]?.alerts ?? const <String>{}, icons: iconsOf(key)) case final verdict
            when verdict.notices.isNotEmpty || verdict.alerts.isNotEmpty || verdict.icons.isNotEmpty || values.containsKey(key))
          key: {
            'notices': verdict.notices.toList(),
            'alerts': verdict.alerts.toList(),
            if (verdict.icons.isNotEmpty) 'icons': verdict.icons,
            'value': ?values[key],
          },
    };
  }
}
