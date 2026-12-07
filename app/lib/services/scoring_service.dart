// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Scoring flow: the extension runtime scores every QSO in an operation in
// one coarse batched call (DESIGN.md §4: "score 500 QSOs in one call, not
// 500 calls"). The core writes the per-QSO verdicts into `qsos.score_cache`
// and the day/operation summaries into `operations.local_data`, so list
// scroll and score displays both read from SQLite and never wait on the JS
// runtime.

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_i18n/halo_i18n.dart';

import 'error_reporting_service.dart';
import 'extensions/extension_scoring.dart';
import 'extensions/extension_service.dart';
import 'hook_payloads.dart';
import 'scoring_ladder.dart';
import 'status_bar_service.dart';

/// Decides whether a checkpoint — one rung of the ladder
/// ([ScoringService]), its sheets by scorer — can stand in for the log on the
/// way to scoring it, and what has to be replayed onto it. Null means it
/// cannot: a caller tries an earlier rung, or folds cold.
///
/// The rule has to be provable, because a checkpoint resumed without the
/// contacts it is missing calls the contact just logged "not a duplicate" —
/// silent, and wrong at exactly the moment the operator is typing the next
/// call. A checkpoint records the last row of the log it folded (`lastUuid`,
/// event markers and incomplete calls included) and a digest of every row up
/// to it ([checkpointDigestOf]: every uuid with its stamp). It is offered only
/// when the rows up to that same row still digest to the same value; every
/// row after it in log order is then something the checkpoint never saw, and
/// its contacts are replayed as the tail. The digest is the proof: an edit
/// changes a folded contact's stamp, a delete removes one, a contact entered
/// with an earlier manual time lands among the folded rows, and each changes
/// the digest — a checkpoint cannot un-fold a contact, so any of them rules
/// it out. A row after it may change freely: it is replayed as it now is.
/// That is what lets an earlier rung absorb an edit to a recent contact, or a
/// contact a peer logged a moment before the newest here, at the cost of
/// replaying from it rather than of folding the whole log. An undelete
/// replays when it lands after the checkpoint, which is right: it was not in
/// the log the checkpoint folded.
///
/// The fold is also a fold OF SOMETHING: the operation as it stood, and the
/// segment markers that shaped its timeline (docs/design/contests.md §5.1.3).
/// The checkpoint carries the operation's own stamp
/// ([operationScoringStampOf]), so a saved change to it — a reference
/// corrected, an exchange edited — rules it out rather than
/// judging the next call under the old reference; and the event rows go into
/// the digest and never into the tail, so a marker added after it rules it
/// out too, where a sheet folded under the old timeline would be handed the
/// new one.
///
/// The tail must also come AFTER what the checkpoint folded in time: a tail
/// contact timed at or before the checkpoint's last contact (`startAtMillis`,
/// a tie in log order) rules it out, because the batch pass folds
/// chronologically and a replay appends.
///
/// The contact being edited ([excludeUuid]) must be in the tail — the
/// harness drops it there, so it cannot flag itself as its own duplicate —
/// and a checkpoint that already folded it is ruled out.
///
/// A tail goes only to a scorer whose harness will fold it. A bundle built on
/// an SDK from before the tail existed resumes from the checkpoint and ignores
/// `qsos` — the contact just logged then reads as "not a duplicate", the one
/// failure this exists to prevent — and a third-party extension may stay on
/// that SDK indefinitely. A checkpoint is resumed with a tail only when its
/// entry says the harness folds one: `foldsTail`, written when the pass that
/// left it answered `checkpointHeld`, or a day beside the sheet
/// (`scoresheetDay`) — both only a tail-aware harness ever returns. The day
/// alone is not enough: a scorer that has folded no contact yet, every one so
/// far outside the segments it scores, ends on no day, and read as an old
/// harness it would fold the whole log again after every contact. A
/// checkpoint with neither is resumed only when there is nothing to replay.
/// A checkpoint whose sheet the app does not have is resumed only when the
/// runtime holds it by name ([canName]).
///
/// A contact with an incomplete call ([Qso.hasIncompleteCall]) is no scorer's
/// to fold, so it never enters the tail either — but it stays in the digest,
/// so one whose call is completed or broken by an edit is ruled out like any
/// other edit.
///
/// [qsos] is the list the view holds, deleted rows and event markers included.
/// A contact with no stamp cannot be proven unchanged and folds cold. The
/// proof is against that list, not the database the cold fold reads: a
/// contact the stream has not yet re-emitted (its decode still running on a
/// long log) is invisible here for that long, and a checkpoint resumed in that
/// window does not know it. The keystroke debounce is what covers the gap, not
/// this rule.
ScoringResume? resolveScoringResume({
  required Map<String, dynamic>? scoring,
  required int? operationStamp,
  required List<Qso> qsos,
  String? excludeUuid,
  bool Function(String scorerKey, String key)? canName,
}) {
  if (scoring == null || scoring.isEmpty) return null;

  final sheets = <String, ({Object? sheet, int? day})>{};
  final foldsTail = <String>{};
  Map<String, dynamic>? stamp;
  for (final entry in scoring.entries) {
    final cached = entry.value;
    if (cached is! Map) continue;
    final day = cached['scoresheetDay'];
    final cachedStamp = cached['checkpoint'];
    if (cachedStamp is! Map) continue;
    // One pass writes every entry, so their stamps agree; a disagreement means
    // a shape this code does not know, and a cold fold is the safe reading.
    final asMap = cachedStamp.cast<String, dynamic>();
    if (stamp != null && !mapEquals(stamp, asMap)) return null;
    stamp = asMap;
    final sheet = cached['scoresheet'];
    if (sheet == null && !(canName?.call(entry.key, checkpointKeyOf(asMap)) ?? false)) continue;
    sheets[entry.key] = (sheet: sheet, day: day is num ? day.toInt() : null);
    if (day is num || cached['foldsTail'] == true) foldsTail.add(entry.key);
  }
  final digest = stamp?['digest'];
  final lastUuid = stamp?['lastUuid'];
  final lastStartAt = stamp?['startAtMillis'];
  if (sheets.isEmpty || digest is! int || lastUuid is! String || lastStartAt is! int) return null;
  if (stamp?['operation'] != operationStamp) return null;
  // One name for every scorer's checkpoint: a pass writes them all at once.
  final key = checkpointKeyOf(stamp!);
  final checkpoints = <String, ScoringCheckpoint>{for (final entry in sheets.entries) entry.key: (sheet: entry.value.sheet, day: entry.value.day, key: key)};

  final tail = <Map<String, dynamic>>[];
  var sawExcluded = false;
  // A row after the checkpoint: replayed if it is a contact, refused if it is
  // something a replay cannot fold.
  bool takeAfter(Qso qso) {
    if (qso.isEvent) return false;
    if (qso.uuid == excludeUuid) {
      sawExcluded = true;
    } else if (!qso.hasIncompleteCall) {
      if ((qso.startAtMillis ?? 0) <= lastStartAt) return false;
      tail.add(qso.data);
    }
    return true;
  }

  if (qsos is QsoLog) {
    // From the end, back to the checkpoint's last row, so the cost is the
    // rows after it rather than the log. Behind that row the digest is the
    // only proof: the log carries its digest, and the folded rows' is what is
    // left once the later rows' terms leave it — with one exception the
    // digest cannot see, a row with no stamp, whose term stays put when its
    // content moves. The log counts those, and one anywhere folds cold.
    // A last row no longer there walks the whole log into the tail, and
    // leaves a digest of nothing, which no checkpoint has.
    if (qsos.unstamped > 0) return null;
    var foldedDigest = qsos.digest;
    for (var i = qsos.length - 1; i >= 0; i--) {
      final qso = qsos[i];
      if (qso.deleted) continue;
      if (qso.uuid == lastUuid) break;
      if (!takeAfter(qso)) return null;
      foldedDigest -= qsoDigestTerm(qso);
    }
    if (foldedDigest != digest) return null;
    // Collected newest first; replayed oldest first.
    for (var i = 0, j = tail.length - 1; i < j; i++, j--) {
      final swap = tail[i];
      tail[i] = tail[j];
      tail[j] = swap;
    }
  } else {
    // The same verdict as above, walked forward.
    final folded = <Qso>[];
    var found = false;
    for (final qso in qsos) {
      if (qso.deleted) continue;
      if (qso.updatedAtMillis == null) return null;
      if (found) {
        if (!takeAfter(qso)) return null;
      } else {
        folded.add(qso);
        found = qso.uuid == lastUuid;
      }
    }
    if (!found || qsoLogDigestOf(folded) != digest) return null;
  }
  if (excludeUuid != null && !sawExcluded) return null;
  if (tail.isNotEmpty) checkpoints.removeWhere((scorerKey, _) => !foldsTail.contains(scorerKey));
  if (checkpoints.isEmpty) return null;
  return (checkpoints: checkpoints, tail: tail);
}

/// Where a pass over [rows] — the log up to some row, in log order — ends,
/// for [resolveScoringResume]: the last of them that is not deleted, a
/// digest of them, the time of the last contact among them, and the
/// operation's own stamp. Taken from the very list the scorers are about to
/// fold, never re-read. Null for rows with nothing in them.
Map<String, dynamic>? checkpointStampOf(Operation operation, List<Qso> rows) {
  String? lastUuid;
  var lastStartAt = 0;
  for (final qso in rows) {
    if (qso.deleted) continue;
    lastUuid = qso.uuid;
    if (qso.isEvent || qso.hasIncompleteCall) continue;
    final startAt = qso.startAtMillis ?? 0;
    if (startAt > lastStartAt) lastStartAt = startAt;
  }
  if (lastUuid == null) return null;
  return {'digest': checkpointDigestOf(rows), 'lastUuid': lastUuid, 'startAtMillis': lastStartAt, 'operation': operationScoringStampOf(operation)};
}

/// The operation's own bookkeeping, which no scorer folds and which moves
/// without anyone editing the operation: the status the first contact after
/// a pause sets back to active, and the export and sync stamps. The title
/// counts, unlike for the logging controls (`_controlsIgnoredKeys`): a
/// scorer is handed it, and a title edited costs a pass, never a verdict.
const _scoringIgnoredKeys = {'status', 'statusAtMillis', 'processedAtMillis', 'updatedAtMillis', 'changedBy', 'createdAtMillis', 'syncedAtMillis'};

/// The operation as a checkpoint's stamp holds it: everything a scorer is
/// handed of it but its bookkeeping. Stamped with its `updatedAtMillis`, a
/// checkpoint would be ruled out by the status write that logging into a
/// paused operation makes, and the pass after that contact would fold a
/// long log in full.
int operationScoringStampOf(Operation operation) => jsonEncode({
  for (final entry in operation.data.entries)
    if (!_scoringIgnoredKeys.contains(entry.key)) entry.key: entry.value,
}).hashCode;

/// The name a checkpoint is held under in the runtime, from its stamp — every
/// field of it, so two sheets of one operation never share a name, not even
/// the same log folded under an edited operation. The pass that produces a
/// checkpoint names it (`checkpointKey`) and every resume names the same
/// (`resumeKey`), so the two sides agree without exchanging anything.
String checkpointKeyOf(Map<String, dynamic> stamp) => '${stamp['digest']}:${stamp['lastUuid']}:${stamp['startAtMillis']}:${stamp['operation']}';

/// The identity of a folded log for a checkpoint's stamp: every row's uuid
/// with its stamp, combined so that order does not matter. Not a secure hash —
/// it only has to notice a stamp that moved or a contact that came or went.
/// Each term and the sum stay under 2^53 so the web build's integers carry
/// them.
///
/// A [QsoLog] carries this very digest, maintained by the log stream as it
/// patches the list, so one is read in a step rather than walked: the
/// Operation View fingerprints the log by it on every emission and every
/// build. Anything else is walked, deleted rows left out as a log's are.
int checkpointDigestOf(Iterable<Qso> rows) => rows is QsoLog ? rows.digest : qsoLogDigestOf(rows);

/// The day sections after a pass resumed from a checkpoint: [cached] is what
/// the checkpoint's pass left, [fresh] what the tail's pass returned.
///
/// A resumed pass folds only the tail, so it reports sections for the tail's
/// days alone, and the harness counts a day's contacts from the tail's first
/// (`DayScoreSummary.count`). The scorer's own tallies in `scores` continue
/// the checkpoint and are whole; the count beside them is not. So a day the
/// tail continues keeps the fresh tallies and SUMS the two counts, a day the
/// tail opened is appended, and every earlier day stays as it was. Days come
/// back ascending, which is the order a full pass produces them in.
List<Map<String, dynamic>> mergeDaySections(List<dynamic>? cached, List<dynamic>? fresh) {
  final byDay = <int, Map<String, dynamic>>{};
  for (final section in (cached ?? const []).whereType<Map<dynamic, dynamic>>()) {
    final day = (section['day'] as num?)?.toInt();
    if (day != null) byDay[day] = section.cast<String, dynamic>();
  }
  for (final section in (fresh ?? const []).whereType<Map<dynamic, dynamic>>()) {
    final day = (section['day'] as num?)?.toInt();
    if (day == null) continue;
    final previous = byDay[day];
    final count = ((section['count'] as num?)?.toInt() ?? 0) + ((previous?['count'] as num?)?.toInt() ?? 0);
    byDay[day] = {...section.cast<String, dynamic>(), 'count': count};
  }
  final days = byDay.keys.toList()..sort();
  return [for (final day in days) byDay[day]!];
}

/// The most contacts one call of a full rescore folds. A full pass is one
/// hook call per scorer, under one timeout, and its time grows with the log —
/// past about 100,000 contacts on a fast machine it runs out, so no
/// checkpoint is ever written and every keystroke's dupe check folds the
/// whole log instead. Folded in chunks, no call outgrows its timeout, and a
/// keystroke's call waits at most for the one chunk running: a call that has
/// begun runs to its end. The pass takes as long in chunks this size as in
/// chunks of [kLongLog], and about a tenth longer in chunks of 1,000.
const kRescoreChunkSize = 2500;

/// A log longer than this is long: its first pass is one the live paths
/// hold for ([ScoringService.firstPassPending]), a tail longer than it goes
/// as a full pass, and the spots board folds a scorer of its own over it in
/// chunks this size. Each call of a scorer built on an older SDK copies its
/// whole sheet, so that fold costs more the more calls it takes.
const kLongLog = 10000;

/// How long the first call of a chunked rescore may take. A runtime reads an
/// operation's log into its own copy the first time anything asks for it,
/// and on a log this long the read is most of that call: 120,000 contacts
/// take seconds on a fast machine, several times that on a slow one. The
/// read is the log's size whatever the chunk's, and a first call cut off
/// for it writes no checkpoint, so every keystroke goes on folding cold.
const kRescoreLoadTimeout = Duration(seconds: 60);

/// How long a live call waits for the pass queued ahead of it
/// ([ScoringService.liveResumeAfterPasses]). An append folds a contact or two
/// and ends well inside it, even on 120,000 contacts; a full pass runs for
/// seconds, and Enter on a call with no verdict yet waits on a live call, so
/// waiting out the whole pass would log the contact only once it ends.
const kLiveResumeWait = Duration(seconds: 1);

/// The contacts from which an operation is very large: opening one, or
/// leaving one, lets the extension runtime go of every other operation
/// ([ScoringService.operationOpened]). On a log this long the copy and the
/// scorers' checkpoints come near the engine's memory ceiling, and beside
/// another operation's they pass it.
const kVeryLargeOperation = 50000;

/// How long a full pass runs before the status bar says it is running.
/// Shorter, it is over before the operator looks for it.
const kScoringProgressAfter = Duration(seconds: 3);

/// What a full pass costs per contact before this session has timed one: a
/// fast machine's, so a slow one shows its first long pass only once the
/// pass has run [kScoringProgressAfter], and every one after that at once.
const kScoringMicrosPerContact = 80;

/// The status bar's "Scoring QSOs" for one full pass: posted at once when
/// the pass is predicted to run past [kScoringProgressAfter], otherwise once
/// it has, and taken down when the pass ends. Its bar fills as the chunks
/// land, and stays indeterminate through a pass that is one call per scorer.
class _PassProgress {
  _PassProgress(this._bar, this._key, this._total, {required Duration predicted}) {
    _timer = Timer(predicted > kScoringProgressAfter ? Duration.zero : kScoringProgressAfter, _post);
  }

  final StatusBarService _bar;
  final String _key;
  final int _total;
  late final Timer _timer;
  int _folded = 0;
  bool _shown = false;

  void folded(int count) {
    _folded += count;
    if (_shown) _post();
  }

  void _post() {
    _shown = true;
    _bar.setProgress(key: _key, title: t.operation.scoringQsos, value: _folded == 0 ? null : _folded / _total);
  }

  void end() {
    _timer.cancel();
    if (_shown) _bar.clear(_key);
  }
}

class ScoringService {
  final ExtensionService extensions;
  final QsosRepository qsos;
  final OperationsRepository operations;

  /// The operations whose whole log THIS runtime has folded and written,
  /// each with the host that folded it. A pass or a live path may resume from
  /// a cached checkpoint only for one of these, and only while that host is
  /// still the one answering ([_foldedByCurrentHost]): a checkpoint from an
  /// earlier launch, or from before an extension was installed, updated or
  /// switched off, was written by a scorer that may no longer exist or no
  /// longer agree, and resuming from it would carry its verdicts forward with
  /// no error anywhere (docs/design/contests.md §5.1.2). Added only once a
  /// full pass has WRITTEN, by the host it started under — a pass that found
  /// no scorer to run or a failing runtime spends nothing — and
  /// cleared whenever the runtime generation ticks.
  ///
  /// The host is what closes the gap the generation alone leaves: a new
  /// runtime answers hooks while its extensions activate, before the
  /// generation ticks, and a pass whose results came from the old runtime can
  /// finish writing after the tick.
  final _foldedBy = <String, ExtensionHost>{};

  /// Checkpoints for the scorers the spots board selects through the
  /// references on the spots alone — the operation's own passes never run
  /// them, so `local_data['scoring']` has none, and each would otherwise read
  /// and fold the whole log on every pass over the board, which on a long log
  /// is most of the engine's time. Shaped like `local_data['scoring']`, for
  /// [resolveScoringResume].
  ///
  /// In memory only: written to the operation, these scorers would appear in
  /// its score summaries and travel to every device. One operation at a time,
  /// the one the board shows, and only under the host that folded them, for
  /// the reason [_foldedBy] says.
  ({String uuid, ExtensionHost host, Map<String, Map<String, dynamic>> scoring})? _candidateScoring;

  /// The pass in flight per operation. A second request queues behind it and
  /// reads the operation afresh when its turn comes, so it continues the
  /// write it waited for: two passes reading the same stale checkpoint and
  /// racing to write would let the slower one persist a sheet the other had
  /// already superseded.
  final _inFlight = <String, Future<void>>{};

  /// The most contacts one call of a full rescore folds — see
  /// [kRescoreChunkSize].
  final int rescoreChunkSize;

  /// [kLongLog], short for a test.
  final int longLog;

  /// [kLiveResumeWait], short for a test.
  final Duration liveResumeWait;

  /// Where a long full pass shows its progress ([_PassProgress]); none in a
  /// test that does not ask.
  final StatusBarService? statusBar;

  /// What the last chunked pass cost per contact, to predict the next one's
  /// length ([_PassProgress]).
  int _microsPerContact = kScoringMicrosPerContact;

  ScoringService({
    required this.extensions,
    required this.qsos,
    required this.operations,
    this.statusBar,
    this.rescoreChunkSize = kRescoreChunkSize,
    this.longLog = kLongLog,
    this.liveResumeWait = kLiveResumeWait,
  }) {
    extensions.runtimeGeneration.addListener(_onRuntimeGenerationChanged);
  }

  void _onRuntimeGenerationChanged() {
    _foldedBy.clear();
    _passEndedBy.clear();
    _ladders.clear();
    _candidateScoring = null;
  }

  /// The operation the operator opened last, and how many contacts it had.
  ({String uuid, int qsos})? _opened;

  /// The release [operationOpened] runs, by the operation it keeps. A pass
  /// over that operation waits for it ([rescoreOperation]): a harness files
  /// each operation it is told to let go of as its newest, and keeps only a
  /// few, so a checkpoint the open operation's pass filed before the release
  /// would be the one it drops.
  final _releasing = <String, Future<void>>{};

  /// [operation] is the one the operator has open now. When it, or the one
  /// open before it, is very large ([kVeryLargeOperation]), the runtime lets
  /// go of every other operation's log copy and scorer checkpoints, and this
  /// service of what it knew of them: reopened, such an operation is folded
  /// as a fresh runtime would fold it, its first pass and all. Between
  /// smaller operations each keeps what it has, and a return to one resumes.
  ///
  /// Once every pass over another operation has ended, the one left behind
  /// among them: let go of mid-pass, a pass's next chunk finds no checkpoint
  /// to resume from, and the scorer is missing from the whole pass. It stops wherever
  /// another operation has been opened meanwhile, which may be one it was
  /// about to let go of.
  Future<void> operationOpened(Operation operation) {
    final before = _opened;
    _opened = (uuid: operation.uuid, qsos: operation.qsoCount);
    if (before == null || before.uuid == operation.uuid) return Future<void>.value();
    if (operation.qsoCount < kVeryLargeOperation && before.qsos < kVeryLargeOperation) return Future<void>.value();
    final keep = operation.uuid;
    final release = _release(keep: keep);
    _releasing[keep] = release;
    // A block body, as in [rescoreOperation].
    return release.whenComplete(() {
      if (identical(_releasing[keep], release)) _releasing.remove(keep);
    });
  }

  Future<void> _release({required String keep}) async {
    bool open() => _opened?.uuid == keep;
    await Future.wait<void>([
      for (final MapEntry(key: uuid, value: pass) in _inFlight.entries)
        if (uuid != keep) pass.catchError((Object _) {}),
    ]);
    if (!open()) return;
    _passEndedBy.removeWhere((uuid, _) => uuid != keep);
    _ladders.removeWhere((uuid, _) => uuid != keep);
    if (_candidateScoring?.uuid != keep) _candidateScoring = null;
    await extensions.releaseLogCopies(keep: keep);
    for (final MapEntry(key: uuid, value: scorers) in extensions.heldElsewhere(keep).entries) {
      if (!open()) return;
      final other = await operations.get(uuid);
      final payload = other == null ? <String, dynamic>{'uuid': uuid} : operationQsonFor(other);
      for (final scorer in scorers) {
        if (!open()) return;
        await extensions.releaseCheckpoints(scorer, payload);
      }
    }
  }

  /// Each operation's checkpoints, oldest first, the end of the log last
  /// ([ScoringRung], scoring_ladder.dart) — for the last few operations, and
  /// only under the host whose passes built them, for the reason [_foldedBy]
  /// says. In memory only: a checkpoint is worth something only to the
  /// runtime that folded it, which a new launch never is, and written to the
  /// operation a long log's sheets would be megabytes rewritten and read back
  /// on every pass.
  final _ladders = <String, ({ExtensionHost host, List<ScoringRung> rungs})>{};

  /// How many operations' ladders are kept, as the harness keeps its own.
  static const _ladderOperations = 4;

  List<ScoringRung> _ladderOf(String uuid) {
    final ladder = _ladders[uuid];
    final host = extensions.host;
    return ladder != null && host != null && identical(ladder.host, host) ? ladder.rungs : const [];
  }

  void _setLadder(String uuid, ExtensionHost host, List<ScoringRung> rungs) {
    _ladders.remove(uuid);
    _ladders[uuid] = (host: host, rungs: rungs);
    while (_ladders.length > _ladderOperations) {
      _ladders.remove(_ladders.keys.first);
    }
  }

  /// The newest rung of [operation]'s ladder that [qsos] can resume from.
  ({int index, ScoringResume resume})? _resumeFrom(Operation operation, List<Qso> qsos, {String? excludeUuid}) => resolveLadderResume(
    rungs: _ladderOf(operation.uuid),
    operationStamp: operationScoringStampOf(operation),
    qsos: qsos,
    excludeUuid: excludeUuid,
    canName: (scorerKey, key) => extensions.holdsCheckpoint(scorerKey, operation.uuid, key),
  );

  /// The runtime that last finished a pass over each operation, whatever
  /// the pass came to — see [firstPassPending].
  final _passEndedBy = <String, ExtensionHost>{};

  /// Counts the passes that have ended, over any operation and whatever they
  /// came to: what a live path holding back for [firstPassPending] listens
  /// to. A pass that writes nothing rebuilds nothing, so nothing else says
  /// the wait is over.
  final passesEnded = ValueNotifier<int>(0);

  /// Whether a live path should wait for this runtime's first pass over
  /// [operation] rather than fold [qsos] cold: while there is no checkpoint
  /// to resume from, no pass this runtime ran over the operation has ended,
  /// and the log is long ([kLongLog]). Folded cold beside
  /// that pass, a log that long holds the engine the pass's chunks queue on
  /// for seconds at a time, once per scorer. A pass that fails ends the wait
  /// too: then a cold fold is the only answer there is. Chasing's stand-in
  /// has no stored log for a pass to fold, and nothing to wait for.
  bool firstPassPending(Operation operation, List<Qso> qsos) {
    final host = extensions.host;
    return host != null &&
        operation.uuid.isNotEmpty &&
        qsos.length > longLog &&
        !identical(_passEndedBy[operation.uuid], host) &&
        liveResumeFor(operation, qsos) == null;
  }

  bool _foldedByCurrentHost(String uuid) {
    final host = extensions.host;
    return host != null && identical(_foldedBy[uuid], host);
  }

  /// [resolveScoringResume] for the live paths — the call-info pills and the
  /// spots board — under the guard a pass uses: only for an operation whose
  /// whole log the current runtime has folded ([_foldedBy]). Without it, a scorer
  /// just installed or updated is handed a checkpoint its predecessor wrote,
  /// one it may not read or no longer agrees with. Null folds cold, which is
  /// slower and always right.
  ScoringResume? liveResumeFor(Operation operation, List<Qso> qsos, {String? excludeUuid}) {
    if (!_foldedByCurrentHost(operation.uuid)) return null;
    return _resumeFrom(operation, qsos, excludeUuid: excludeUuid)?.resume;
  }

  /// [liveResumeFor] once the passes queued for [operation] have ended, or
  /// [liveResumeWait] has passed.
  ///
  /// A live call asked while an append pass is queued would name the end that
  /// pass resumes from — and the pass folds onto that end in place and lets
  /// it go, so the runtime refuses the name and the call folds the whole log
  /// cold. After the pass the same log resolves to the end it left. A pass
  /// that fails ends the wait as well.
  ///
  /// Behind an append the wait is a call the engine would have run first
  /// anyway.
  ///
  /// [hold] says the call must not go at all, and asks again once a pass has
  /// ended ([passesEnded]). A held call has no verdict, which holds nothing
  /// back; the pass judges the contact once it is logged. It holds:
  /// - while a pass still runs past the wait — an append queued behind a slow
  ///   call, or a full pass. Either drops the end the call would name: the
  ///   append folds onto it in place, a full pass keeps only its own rungs.
  ///   The runtime then refuses the name, and the call folds the whole log
  ///   cold, for seconds on a long log;
  /// - before the runtime's first pass over a long log has ended, with
  ///   nothing to resume from ([firstPassPending]).
  /// Folded cold, every scorer reads the whole log — an extension below the
  /// frozen-log API level a copy of it besides — and on a log of a hundred
  /// thousand contacts that outgrows the engine's memory ceiling: the pass
  /// beside it fails, and starts over.
  Future<({bool hold, ScoringResume? resume})> liveResumeAfterPasses(Operation operation, List<Qso> qsos, {String? excludeUuid}) async {
    final pending = _inFlight[operation.uuid];
    var running = false;
    if (pending != null) {
      await pending
          .catchError((Object _) {})
          .timeout(
            liveResumeWait,
            onTimeout: () {
              running = true;
            },
          );
    }
    if (running) return (hold: true, resume: null);
    final resume = liveResumeFor(operation, qsos, excludeUuid: excludeUuid);
    return (hold: resume == null && firstPassPending(operation, qsos), resume: resume);
  }

  /// A resume for each of [scorers] — the ones a spots pass selected that
  /// [liveResumeFor] has no checkpoint for — built from [_candidateScoring].
  ///
  /// A scorer whose checkpoint [log] cannot resume from without a tail gets a
  /// batch pass first, from its checkpoint plus the contacts logged since
  /// when [resolveScoringResume] allows, or over the whole log when it does
  /// not; its verdicts are thrown away and only the end sheet is kept. So the
  /// board folds a scorer's log once per edit, replays a logged contact once,
  /// and on a spots refresh replays nothing. The pass reads the log afresh;
  /// a [log] that has not caught up with it resumes nothing this time, and
  /// that scorer folds cold, as before.
  ///
  /// Not for a scorer the operation's own passes run — one with an entry in
  /// `local_data['scoring']`. [liveResumeFor] has nothing for it only while
  /// a rescore is due (just opened, a new runtime, an edit), and that rescore
  /// is already folding the whole log: a second whole-log pass beside it
  /// would buy one spots pass.
  ///
  /// Chasing has no stored operation: its stand-in and [log] are already
  /// narrowed to the selected station and period, so its fold uses those
  /// directly rather than reloading the whole loose-contact bucket.
  ///
  /// Missing from the result: a scorer whose pass failed, found an empty log,
  /// or answered without a sheet. It folds cold.
  Future<Map<String, ScoringResume>> candidateResumesFor(Operation operation, List<Qso> log, List<Scorer> scorers) async {
    final host = extensions.host;
    if (host == null || scorers.isEmpty) return const {};
    final held = _candidateScoring;
    final scoring = held != null && held.uuid == operation.uuid && identical(held.host, host) ? held.scoring : <String, Map<String, dynamic>>{};
    _candidateScoring = (uuid: operation.uuid, host: host, scoring: scoring);

    ScoringResume? resumeOf(String scorerKey, Operation of, List<Qso> rows) {
      final entry = scoring[scorerKey];
      return entry == null
          ? null
          : resolveScoringResume(
              scoring: {scorerKey: entry},
              operationStamp: operationScoringStampOf(of),
              qsos: rows,
              canName: (scorerKey, key) => extensions.holdsCheckpoint(scorerKey, of.uuid, key),
            );
    }

    final operationScoring = operation.localData['scoring'];
    final byKey = {
      for (final scorer in scorers)
        if (!(operationScoring is Map && operationScoring.containsKey(scorer.key))) scorer.key: scorer,
    };
    final stale = [
      for (final scorer in byKey.values)
        if (scoring[scorer.key]?['unresumable'] != true && resumeOf(scorer.key, operation, log)?.tail.isEmpty != true) scorer,
    ];
    if (stale.isNotEmpty) await _foldCandidates(operation, log, scoring, stale, resumeOf);
    return {for (final key in byKey.keys) key: ?resumeOf(key, operation, log)};
  }

  Future<void> _foldCandidates(
    Operation shown,
    List<Qso> log,
    Map<String, Map<String, dynamic>> scoring,
    List<Scorer> scorers,
    ScoringResume? Function(String scorerKey, Operation of, List<Qso> rows) resumeOf,
  ) async {
    final operation = shown.uuid.isEmpty ? shown : await operations.get(shown.uuid);
    if (operation == null) return;
    final all = shown.uuid.isEmpty ? log.where((qso) => !qso.deleted).toList() : await qsos.currentForOperation(shown.uuid);
    final qsoList = all.where((q) => !q.isEvent && !q.hasIncompleteCall).toList();
    if (qsoList.isEmpty) return;
    final checkpoint = checkpointStampOf(operation, all)!;
    final segmented = SegmentedOperation.from(operation: operation.data, qsos: all);
    // A cold fold of a long log goes in chunks, as a rescore's does: as one
    // call, its answer carries a verdict for every contact, and on a log of a
    // hundred thousand that answer alone runs the engine out of memory.
    final boundaries = shown.uuid.isEmpty || qsoList.length <= longLog ? null : _chunkBoundaries(operation, all, qsoList, every: longLog);
    // The caller's copy can predate the pass that made a scorer the
    // operation's own. A fold for one names no checkpoints to keep, and the
    // runtime then lets go of every rung of that scorer's ladder: the next
    // live call folds the whole log cold, and the next pass folds it again.
    final passScoring = operation.localData['scoring'];
    await Future.wait(
      scorers.map((scorer) async {
        if (passScoring is Map && passScoring.containsKey(scorer.key)) return;
        final resume = resumeOf(scorer.key, operation, all);
        // Already where the log is: it is the caller's view that is behind.
        if (resume != null && resume.tail.isEmpty) return;
        final from = resume?.checkpoints[scorer.key];
        final chunked = from == null && boundaries != null;
        final before = scoring[scorer.key];
        final args = {
          ..._batchArgs(operation, qsoList: qsoList, segmented: segmented, checkpoint: checkpoint, tail: from == null ? null : resume!.tail),
          'ref': ?scorer.ref,
          'resumeKey': ?from?.key,
          'resumeFrom': ?from?.sheet,
          'resumeDay': ?from?.day,
          // Only the end is worth keeping, as the board resumes from nothing
          // else, and the runtime holds it under its name: folded onto the
          // checkpoint it lets go, rather than onto a copy of it, and named
          // rather than sent back. Either is a copy of the sheet, the size of
          // the log, for a fold of a contact or two. A harness from before
          // the ladder ignores both and sends the sheet, kept below.
          if (!chunked) ...{'keepCheckpoints': const <String>[], 'omitScoresheet': true},
        };
        final result = chunked
            ? (await _scoreInChunks(scorer.key, args, qsoList, boundaries: boundaries, rungsAt: const {}))?.result
            : await extensions.scoreQsos(scorerKey: scorer.key, args: args);
        if (result == null) {
          // Another fold may have folded onto the same checkpoint first, which
          // the runtime then no longer holds: the entry it wrote is good, and
          // dropping it folds the whole log again on the next refresh.
          if (identical(scoring[scorer.key], before)) scoring.remove(scorer.key);
          return;
        }
        final held = result['checkpointHeld'] == true;
        // The sheet is optional to a scorer. One without it, and not holding
        // its end either, gives nothing to resume from, and asked again it
        // would only fold the log again, on every spots refresh, for nothing.
        if (result['scoresheet'] == null && !held) {
          scoring[scorer.key] = const {'unresumable': true};
          return;
        }
        scoring[scorer.key] = {
          'scoresheet': ?result['scoresheet'],
          'scoresheetDay': ?result['scoresheetDay'],
          if (held) 'foldsTail': true,
          'checkpoint': checkpoint,
        };
      }),
    );
  }

  /// Scores the QSOs logged for the operation [operation] names and caches
  /// the results. Degrades silently if the extension runtime isn't ready or
  /// the hook call fails — scoring is a display enhancement, never
  /// load-bearing, so callers don't need to handle a thrown error.
  ///
  /// A pass folds the whole log only when it has to. When the log is exactly
  /// what the cached checkpoints folded plus appended contacts
  /// ([resolveScoringResume], the one rule the live paths use too), every
  /// scorer gets its checkpoint and just those contacts to replay, and only
  /// their verdicts are written: a fold is forward-only, so an append never
  /// changes an earlier contact's verdict. The whole log goes over when the
  /// rule says cold; when this runtime has not yet folded the operation in
  /// full ([_foldedBy]); when a scorer the log just started needing has no
  /// checkpoint, or one fails on the tail — a pass writes every scorer's
  /// verdict for a contact together, and a contact carrying half of them
  /// would render without the rest; when the tail is longer than a long log
  /// ([kLongLog]), which then runs in chunks; when there is nothing to replay
  /// onto any rung but the last pass's end; and when the caller asks with
  /// [full]. A log that is exactly what the last pass ended on is not folded
  /// again at all.
  ///
  /// The operation is read afresh when the pass runs, not taken from the
  /// caller's copy: the caller's may predate a pass that just wrote.
  Future<void> rescoreOperation(Operation operation, {bool full = false}) {
    final uuid = operation.uuid;
    // A release that fails is reported by whoever awaits it, and holds no
    // pass back.
    final previous = Future.wait<void>([?_inFlight[uuid], ?_releasing[uuid]?.catchError((Object _) {})]);
    final next = previous.then((_) async {
      final host = extensions.host;
      try {
        await _run(uuid, full: full);
      } finally {
        if (host != null) _passEndedBy[uuid] = host;
        passesEnded.value++;
      }
    });
    _inFlight[uuid] = next;
    // A block body, deliberately: `whenComplete` waits on a future its
    // callback returns, and `Map.remove` returns the very future being
    // completed.
    return next.whenComplete(() {
      if (identical(_inFlight[uuid], next)) _inFlight.remove(uuid);
    });
  }

  /// A batch pass's request, but for the scorer's own `ref` and checkpoint:
  /// the whole log, or only [tail] when the pass resumes.
  static Map<String, dynamic> _batchArgs(
    Operation operation, {
    required List<Qso> qsoList,
    required SegmentedOperation segmented,
    required Map<String, dynamic>? checkpoint,
    List<Map<String, dynamic>>? tail,
  }) => {
    'operation': operationQsonFor(operation),
    // A tail is a handful of contacts and goes as itself. A full pass names
    // the contacts it read, and the runtime folds them from its copy of the
    // log (`withLoggedQsos` in the SDK kernel). Chasing has no operation ID
    // through which to read that copy, so its filtered log travels in full.
    if (tail != null || operation.uuid.isEmpty) 'qsos': tail ?? [for (final qso in qsoList) qso.data] else 'qsoUuids': [for (final qso in qsoList) qso.uuid],
    // The runtime keeps this pass's end sheet under this name, so the live
    // paths can name it rather than send it back on every keystroke.
    if (checkpoint != null) 'checkpointKey': checkpointKeyOf(checkpoint),
    // Only when there is something to resolve — an unsegmented operation
    // sends nothing extra and the harness takes its existing path.
    if (segmented.isSegmented) 'segments': segmented.payload,
  };

  /// [args]' full pass over [qsoList], folded in chunks that end at
  /// [boundaries]: each chunk resumes from the checkpoint the one before it
  /// left, held in the runtime under the name of its own stamp, and the last
  /// one, past every boundary, leaves the pass's own. Answers
  /// as the one call would have — every chunk's verdicts, their day sections
  /// merged as a tail's are, and the last chunk's summary and sheet — with
  /// what a rung at each boundary in [rungsAt] needs. Null when a chunk
  /// fails, as the one call's failure would be.
  Future<({Map<String, dynamic> result, Map<int, Map<String, dynamic>> rungs})?> _scoreInChunks(
    String scorerKey,
    Map<String, dynamic> args,
    List<Qso> qsoList, {
    required List<({int position, Map<String, dynamic> stamp})> boundaries,
    required Set<int> rungsAt,
    _PassProgress? progress,
  }) async {
    final passKey = args['checkpointKey'] as String;
    final qsoScores = <String, dynamic>{};
    final rungs = <int, Map<String, dynamic>>{};
    List<Map<String, dynamic>>? daySections;
    Map<String, dynamic>? last;
    String? lastKey;
    for (var chunk = 0; chunk <= boundaries.length; chunk++) {
      final start = chunk == 0 ? 0 : boundaries[chunk - 1].position;
      final end = chunk < boundaries.length ? boundaries[chunk].position : qsoList.length;
      final key = chunk < boundaries.length ? checkpointKeyOf(boundaries[chunk].stamp) : passKey;
      final result = await extensions.scoreQsos(
        scorerKey: scorerKey,
        timeout: start == 0 ? kRescoreLoadTimeout : kScoreQsosTimeout,
        args: {
          ...args,
          'qsoUuids': [for (var i = start; i < end; i++) qsoList[i].uuid],
          'checkpointKey': key,
          if (last != null) ...{'resumeKey': lastKey, 'resumeFrom': ?last['scoresheet'], 'resumeDay': ?last['scoresheetDay']},
        },
      );
      if (result == null) return null;
      // A harness from before tails existed ignores a checkpoint and would
      // fold the next chunk onto a blank sheet, so its pass is the one call,
      // over the whole log. It never says it holds the checkpoint it was
      // named, and never reports the day its sheet ended on. The day alone
      // cannot tell it apart: a chunk that folds nothing for a scorer — all
      // outside the segments it scores — leaves no day either.
      if (result['checkpointHeld'] != true && result['scoresheetDay'] == null) {
        if (start != 0) return null;
        final whole = await extensions.scoreQsos(scorerKey: scorerKey, args: args);
        return whole == null ? null : (result: whole, rungs: const <int, Map<String, dynamic>>{});
      }
      qsoScores.addAll(((result['qsoScores'] as Map?) ?? const {}).cast<String, dynamic>());
      daySections = mergeDaySections(daySections, result['daySections'] as List?);
      if (rungsAt.contains(end)) {
        rungs[end] = {
          'scoresheet': ?result['scoresheet'],
          'scoresheetDay': result['scoresheetDay'],
          if (result['checkpointHeld'] == true) 'foldsTail': true,
          'daySections': daySections,
        };
      }
      last = result;
      lastKey = key;
      progress?.folded(end - start);
    }
    return (result: {...last!, 'qsoScores': qsoScores, 'daySections': daySections}, rungs: rungs);
  }

  /// Where each chunk of a full pass over [qsoList] but the last ends, and
  /// the stamp of the log up to there: every row of [all] before the next
  /// chunk's first contact, event markers and incomplete calls included, as
  /// [checkpointStampOf] would stamp them. One walk of the log for them all.
  ///
  /// Every [rescoreChunkSize] contacts, or [every], and where each of [ladderKeep]'s
  /// near stretches opens: without those, the rung nearest the end is a
  /// whole chunk or more back, and an edit to a recent contact replays all
  /// of that.
  List<({int position, Map<String, dynamic> stamp})> _chunkBoundaries(Operation operation, List<Qso> all, List<Qso> qsoList, {int? every}) {
    final count = qsoList.length;
    final size = every ?? rescoreChunkSize;
    final positions = <int>{
      for (var position = size; position < count; position += size) position,
      for (final spacing in kLadderSpacings)
        for (final stretch in [count ~/ spacing - 1, count ~/ spacing])
          if (stretch * spacing > 0 && stretch * spacing < count) stretch * spacing,
    }.toList()..sort();
    final boundaries = <({int position, Map<String, dynamic> stamp})>[];
    var digest = 0;
    var lastStartAt = 0;
    String? lastUuid;
    var next = 0;
    for (final qso in all) {
      if (next >= positions.length) break;
      if (identical(qso, qsoList[positions[next]])) {
        boundaries.add((
          position: positions[next],
          stamp: {'digest': digest, 'lastUuid': lastUuid!, 'startAtMillis': lastStartAt, 'operation': operationScoringStampOf(operation)},
        ));
        next++;
      }
      if (qso.deleted) continue;
      digest += qsoDigestTerm(qso);
      lastUuid = qso.uuid;
      if (qso.isEvent || qso.hasIncompleteCall) continue;
      final startAt = qso.startAtMillis ?? 0;
      if (startAt > lastStartAt) lastStartAt = startAt;
    }
    return boundaries;
  }

  Future<void> _run(String uuid, {required bool full}) async {
    final host = extensions.host;
    if (host == null) return;
    final operation = await operations.get(uuid);
    if (operation == null) return;

    // The log the Operation View's stream already holds, when it holds every
    // write: a pass runs because that stream emitted, and a read of the whole
    // log again costs most of a tail pass on a long one.
    final all = await qsos.currentForOperation(operation.uuid);
    // An incomplete call scores nothing until it is completed: no scorer may
    // judge the letters around its `?` as a station, so none is shown it.
    final qsoList = all.where((q) => !q.isEvent && !q.hasIncompleteCall).toList();

    // The activities this log HUNTS, which the operation's own refs never name
    // — a chaser activates nothing (docs/design/activities.md §4). Written
    // before any of the early returns below, and from an empty log as an empty
    // list: the live paths select their scorers from this, so a stale entry
    // makes them invoke a scorer for a program the log no longer contains,
    // paying a whole-log fold per pass to be told nothing.
    //
    // ONLY when it actually changes. Every `local_data` write pushes an event
    // down the operation stream and rebuilds the Operation View; an
    // unconditional one per rescore is a rebuild per rescore that tells the UI
    // nothing, and the value moves perhaps once in an operation's life.
    final huntedRefTypes = ExtensionService.huntedRefTypesOf(qsoList);
    final checkpoint = checkpointStampOf(operation, all);
    final cached = ((operation.localData['huntedRefTypes'] as List?) ?? const []).whereType<String>().toSet();
    if (!setEquals(cached, huntedRefTypes)) {
      await operations.updateLocalData(operation.uuid, {'huntedRefTypes': huntedRefTypes.toList()..sort()});
    }

    // Not on `qsoList`: a log of nothing but incomplete calls is not empty
    // here, so its summary drops to zeros instead of keeping what those
    // contacts scored before an edit put a `?` in them.
    final hasContacts = all.any((q) => q.isRealContact);

    // Resolved from the FULL list — the event rows carrying the segment
    // overrides are exactly what `qsoList` just filtered out
    // (docs/design/contests.md §5.1.3).
    final segmented = SegmentedOperation.from(operation: operation.data, qsos: all);

    try {
      // Only the scorers this operation actually needs: `always` scorers (core
      // dupe/DXCC/bands) plus any whose declared refTypes match a ref on the
      // operation. A user with dozens of extensions enabled never pays for the
      // ones this operation doesn't reference (docs/design/contests.md §5.1).
      final scopes = await extensions.getScoringScopes();
      // An empty log is still scored, so whatever a scorer summarizes for no
      // contacts (a contest's "0 points") is on screen from the start. Not by an
      // `always` scorer: its tallies are bookkeeping of what was logged (QSOs,
      // DXCC, bands), and a column of zeros says nothing.
      final scorers = [
        for (final scorer in ExtensionService.scorersFor(operation.data, scopes, segments: segmented, alsoRefTypes: huntedRefTypes))
          if (hasContacts || !scorer.fallback) scorer,
      ];
      final cachedScoring = operation.localData['scoring'] as Map<String, dynamic>?;
      if (scorers.isEmpty) {
        // Without this, deleting the last contact leaves its scores on screen.
        // Not on empty scopes: a running runtime always has core's, so none
        // means the read failed, and clearing then would erase a good score.
        if (!hasContacts && scopes.isNotEmpty && (cachedScoring?.isNotEmpty ?? false)) {
          await operations.updateLocalData(operation.uuid, {'scoring': <String, dynamic>{}});
        }
        return;
      }

      final found = full || !_foldedByCurrentHost(uuid) ? null : _resumeFrom(operation, all);
      final resume = found?.resume;
      // Exactly the log the last pass ended on, every scorer's end kept: a
      // request queued behind that pass, which read the log as it is now. A
      // pass here would fold a long log in full for nothing.
      if (found != null &&
          resume!.tail.isEmpty &&
          found.index == _ladderOf(uuid).length - 1 &&
          scorers.every((scorer) => resume.checkpoints.containsKey(scorer.key))) {
        return;
      }
      // A tail of a long log's length goes as a full pass, which is folded
      // in chunks: as one call it would risk the timeout chunks exist to
      // stay inside, and leave no rung near the end it reaches.
      final append =
          resume != null && resume.tail.isNotEmpty && resume.tail.length <= longLog && scorers.every((scorer) => resume.checkpoints.containsKey(scorer.key));
      final ladder = _ladderOf(uuid);
      final from = append ? ladder[found!.index] : null;

      final chunked = !append && operation.uuid.isNotEmpty && qsoList.length > rescoreChunkSize;
      // The rungs this pass leaves beside its end: of the ones up to where it
      // resumes, or of its own chunks' ends on a full pass. A rung after the
      // one it resumes from folded something that has since changed.
      final boundaries = chunked ? _chunkBoundaries(operation, all, qsoList) : const <({int position, Map<String, dynamic> stamp})>[];
      final candidates = append ? ladder.sublist(0, found!.index + 1) : const <ScoringRung>[];
      final keepAt = ladderKeep([for (final rung in candidates) rung.position, for (final boundary in boundaries) boundary.position], qsoList.length);
      final keptRungs = [
        for (final rung in candidates)
          if (keepAt.contains(rung.position)) rung,
      ];
      final keptBoundaries = [
        for (final boundary in boundaries)
          if (keepAt.contains(boundary.position)) boundary,
      ];

      final payload = {
        ..._batchArgs(operation, qsoList: qsoList, segmented: segmented, checkpoint: checkpoint, tail: append ? resume.tail : null),
        // What the runtime keeps beside this pass's end, and that it need
        // not send the end back: the app names its checkpoints rather than
        // reads them. A harness without the ladder ignores both.
        'keepCheckpoints': [for (final rung in keptRungs) rung.key, for (final boundary in keptBoundaries) checkpointKeyOf(boundary.stamp)],
        'omitScoresheet': true,
      };
      final bar = statusBar;
      final progress = append || bar == null
          ? null
          : _PassProgress(
              bar,
              'operation:scoring:$uuid',
              qsoList.length * scorers.length,
              predicted: Duration(microseconds: qsoList.length * _microsPerContact),
            );
      final startedAt = realNowMillis();
      // Independent per-scorer calls — a contest scorer that throws must not
      // cost the operation its core scoring, so each result is collected on its
      // own and a failed one is simply absent below.
      final List<({String key, bool fallback, Scorer scorer, Map<String, dynamic>? result, Map<int, Map<String, dynamic>> rungs})> results;
      final rungsAt = {for (final boundary in keptBoundaries) boundary.position};
      try {
        results = await Future.wait(
          scorers.map((scorer) async {
            final resumedFrom = append ? resume.checkpoints[scorer.key] : null;
            final args = {...payload, 'ref': ?scorer.ref, 'resumeKey': ?resumedFrom?.key, 'resumeFrom': ?resumedFrom?.sheet, 'resumeDay': ?resumedFrom?.day};
            if (chunked) {
              final chunks = await _scoreInChunks(scorer.key, args, qsoList, boundaries: boundaries, rungsAt: rungsAt, progress: progress);
              return (
                key: scorer.key,
                fallback: scorer.fallback,
                scorer: scorer,
                result: chunks?.result,
                rungs: chunks?.rungs ?? const <int, Map<String, dynamic>>{},
              );
            }
            final result = await extensions.scoreQsos(scorerKey: scorer.key, args: args);
            return (key: scorer.key, fallback: scorer.fallback, scorer: scorer, result: result, rungs: const <int, Map<String, dynamic>>{});
          }),
        );
      } finally {
        progress?.end();
      }
      if (chunked && results.every((entry) => entry.result != null)) {
        _microsPerContact = math.max(1, (realNowMillis() - startedAt) * 1000 ~/ qsoList.length);
      }
      // On a full pass a scorer that failed is absent from every contact
      // alike; on a tail it would be absent from the newest contact alone.
      if (append && results.any((entry) => entry.result == null)) return await _run(uuid, full: true);

      // Per-QSO verdicts are namespaced by scorer — `{core: {...}, cqww: {...}}`
      // — so several scorers can annotate the same QSO without colliding.
      final scoresByUuid = <String, Map<String, dynamic>>{};
      final scoringByScorer = <String, dynamic>{};
      // A fallback scorer's verdicts are held back per QSO: on a contact
      // another scorer has judged on the worked-before axis, only what it says
      // apart from that is written (see [Scorer],
      // [ExtensionService.judgesWorkedBefore]). Per QSO rather than per
      // operation because a contest skips whole SEGMENTS it wasn't running for,
      // and those contacts still need core's dupe rule.
      final fallbackScores = <String, Map<String, dynamic>>{};
      final judgedByOther = <String>{};
      // Built only if a hunt-only scorer's verdicts are read (see
      // [judgedVerdicts]).
      late final refsByUuid = {
        for (final qso in qsoList) qso.uuid: {'refs': qso.refs},
      };

      final endScorers = <String, Map<String, dynamic>>{};
      for (final entry in results) {
        final result = entry.result;
        if (result == null) continue;

        final qsoScores = judgedVerdicts(entry.scorer, scopes[entry.key], (result['qsoScores'] as Map?) ?? const {}, (uuid) => refsByUuid[uuid]);
        for (final score in qsoScores.entries) {
          // A verdict that isn't a map is one this scorer never made: the live
          // paths read it the same way, and the three must agree about which
          // QSOs a scorer has spoken for.
          if (score.key is! String || score.value is! Map) continue;
          final uuid = score.key as String;
          final verdict = (score.value as Map).cast<String, dynamic>();
          if (entry.fallback) {
            (fallbackScores[uuid] ??= <String, dynamic>{})[entry.key] = verdict;
          } else {
            if (judgesWorkedBefore(verdict)) judgedByOther.add(uuid);
            (scoresByUuid[uuid] ??= <String, dynamic>{})[entry.key] = verdict;
          }
        }
        final daySections = append
            ? mergeDaySections(from!.scorers[entry.key]?['daySections'] as List?, result['daySections'] as List?)
            : result['daySections'];
        scoringByScorer[entry.key] = {'daySections': daySections, 'operationSummary': result['operationSummary']};
        // The end-of-log checkpoint, kept so a later append and the live
        // paths can resume from it instead of re-folding the whole log; the
        // sheet only when the harness sent it, which one that holds it by
        // name does not.
        endScorers[entry.key] = {
          'scoresheet': ?result['scoresheet'],
          'scoresheetDay': ?result['scoresheetDay'],
          if (result['checkpointHeld'] == true) 'foldsTail': true,
          'daySections': daySections,
        };
      }
      if (scoringByScorer.isEmpty) return;

      for (final entry in fallbackScores.entries) {
        final judged = judgedByOther.contains(entry.key);
        for (final verdict in entry.value.entries) {
          final value = judged ? withoutWorkedBefore(verdict.value as Map) : verdict.value;
          if (value == null) continue;
          (scoresByUuid[entry.key] ??= <String, dynamic>{})[verdict.key] = value;
        }
      }

      await qsos.updateScoreCache(operation.uuid, {for (final entry in scoresByUuid.entries) entry.key: jsonEncode(entry.value)});
      await operations.updateLocalData(operation.uuid, {'scoring': scoringByScorer});
      if (!append) _foldedBy[uuid] = host;
      _setLadder(uuid, host, [
        ...keptRungs,
        for (final boundary in keptBoundaries)
          if (results.every((entry) => entry.result == null || entry.rungs.containsKey(boundary.position)))
            ScoringRung(position: boundary.position, stamp: boundary.stamp, scorers: {for (final entry in results) entry.key: ?entry.rungs[boundary.position]}),
        if (checkpoint != null) ScoringRung(position: qsoList.length, stamp: checkpoint, scorers: endScorers),
      ]);
    } catch (e, st) {
      debugPrint('[scoring] rescoreOperation failed: $e');
      ErrorReportingService.report(e, st, context: 'scoring:rescore-operation');
    }
  }
}
