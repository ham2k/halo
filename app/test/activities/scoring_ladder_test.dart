// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A rescore keeps a few earlier checkpoints of the log beside its end, so an
// edit to a recent contact — the lookup landing on the one just logged — or
// a contact synced in a moment before the newest here replays from the
// nearest one instead of folding the whole log. The traps: a rung must never
// be resumed from once it has folded something that changed (the replay
// would count the change twice, or miss it); the ladder must not lose its
// near rungs as the log grows, nor grow past its memory budget; and a rung
// only the runtime holds must be named, never refolded cold for nothing.

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/hook_payloads.dart';
import 'package:ham2k_logger/services/scoring_ladder.dart';
import 'package:ham2k_logger/services/scoring_service.dart';

import '../support/error_reporting_fakes.dart';

/// A scoring harness with the SDK's checkpoint rules (extensions/sdk/src/
/// scoring.ts): it holds checkpoints by name, keeps the ones a pass lists
/// beside its end and lets the rest go, leaves the held end sheet out of its
/// answer when asked, and refuses a name it does not hold. Its sheet lists
/// the contacts folded, in order, so a replay onto the wrong checkpoint shows
/// in the sheet a pass ends with. [ladder] false is a harness from before the
/// ladder: one checkpoint per operation, and the sheet always sent.
class _Harness implements ExtensionHost {
  _Harness({this.ladder = true});

  final bool ladder;
  final List<Map<String, dynamic>> calls = [];

  /// While set, every scoring pass's call waits on it.
  Completer<void>? holdPasses;
  final Map<String, List<String>> held = {};

  @override
  Future<dynamic> invokeHook(String category, {String? key, required String method, Object? args, Duration timeout = const Duration(seconds: 10)}) async {
    final request = (args as Map).cast<String, dynamic>();
    calls.add(request);
    final resumeKey = request['resumeKey'] as String?;
    if (method == 'scoreQso') {
      if (resumeKey != null && request['resumeFrom'] == null && !held.containsKey(resumeKey)) throw ExtensionHostException('resume-missing: $resumeKey');
      return {'notices': const <String>[], 'alerts': const <String>[], 'dupe': false, if (resumeKey != null) 'checkpointHeld': true};
    }
    if (method != 'scoreQsos') return null;
    await holdPasses?.future;
    final keep = (request['keepCheckpoints'] as List?)?.cast<String>();
    final List<String> start;
    if (request['resumeFrom'] != null) {
      start = ((request['resumeFrom'] as Map)['folded'] as List).cast<String>();
    } else if (resumeKey != null) {
      final sheet = held[resumeKey];
      if (sheet == null) throw ExtensionHostException('resume-missing: $resumeKey');
      start = sheet;
    } else {
      start = const [];
    }
    final sent = [
      if (request['qsos'] case final List tail)
        for (final qso in tail) (qso as Map)['uuid'] as String,
      if (request['qsoUuids'] case final List uuids) ...uuids.cast<String>(),
    ];
    final end = [...start, ...sent];
    final checkpointKey = request['checkpointKey'] as String?;
    if (ladder && keep != null) {
      held.removeWhere((name, _) => !keep.contains(name));
    } else if (checkpointKey != null) {
      held.clear();
    }
    if (checkpointKey != null) held[checkpointKey] = end;
    return {
      'qsoScores': {
        for (final uuid in sent) uuid: {'value': 1},
      },
      'daySections': [
        {'day': 100, 'count': sent.length, 'scores': const {}},
      ],
      'operationSummary': {'folded': end.length},
      if (!(ladder && checkpointKey != null && request['omitScoresheet'] == true)) 'scoresheet': {'folded': end},
      'scoresheetDay': 100,
      if (checkpointKey != null) 'checkpointHeld': true,
      if (ladder && keep != null) 'heldCheckpoints': held.keys.toList(),
    };
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Extensions extends ExtensionService {
  _Extensions(this.harness);

  final _Harness harness;

  @override
  ExtensionHost? get host => harness;

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<void> start() async {}
}

List<String> _sent(Map<String, dynamic> request) => [
  if (request['qsos'] case final List tail)
    for (final qso in tail) (qso as Map)['uuid'] as String,
  if (request['qsoUuids'] case final List uuids) ...uuids.cast<String>(),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ladderKeep', () {
    // A full pass over 120,000 contacts in chunks of 10,000: what an edit far
    // back can refold from, without a sheet the size of the log at every
    // chunk.
    test("a long full pass keeps a rung in every 40,000 contacts of the log, inside the budget", () {
      expect(ladderKeep([for (var p = 10000; p < 120000; p += 10000) p], 120000), {10000, 40000, 80000});
    });

    // One contact logged at a time, each pass offering the end it resumed
    // from. A rung must age from one spacing into the next: kept only while
    // it is the newest of its kind, the near rungs would all be replaced
    // before reaching the next spacing, and an edit a few hundred contacts
    // back would find nothing nearer than the start of the log. And the far
    // rungs must outlive the budget: one let go never comes back.
    test('as the log grows a contact at a time, an edit at any distance replays about that far, inside the budget', () {
      var kept = <int>{};
      // The most a pass replays for an edit at least so many contacts back.
      const replays = {5: 20, 50: 2000, 500: 2000, 5000: 50000, 30000: 80000};
      for (var end = 2; end <= 130000; end++) {
        kept = ladderKeep({...kept, end - 1}, end);
        expect(kept.where((p) => p < end - 2000).fold(0, (sum, p) => sum + p), lessThanOrEqualTo(kLadderFarBudget * end), reason: 'at $end');
        expect(kept.length, lessThanOrEqualTo(8));
        for (final MapEntry(key: distance, value: most) in replays.entries) {
          if (end < 3 * distance) continue;
          final behind = kept.where((p) => end - p >= distance);
          final nearest = behind.isEmpty ? 0 : behind.reduce((a, b) => a > b ? a : b);
          expect(end - nearest, lessThanOrEqualTo(most), reason: 'an edit $distance back at $end; kept $kept');
        }
      }
    });

    // The in-place fold: the end a pass resumed from is copied only when it
    // is kept. Keeping every one would copy the whole sheet on every
    // contact logged, which is the cost this exists to avoid.
    test('of the ends a contact at a time offers, about one in ten is kept', () {
      var kept = <int>{};
      var copies = 0;
      for (var end = 2; end <= 2000; end++) {
        kept = ladderKeep({...kept, end - 1}, end);
        if (kept.contains(end - 1)) copies++;
      }
      expect(copies, lessThan(250));
    });

    // The newest far rung is nearly a whole end sheet and sits where the near
    // rungs still reach; an old one costs little and is all an edit far back
    // has.
    test('past the far budget, the newest far rung goes first', () {
      final kept = ladderKeep([1, 40000, 80000, 120000, 160000, 199000, 199990, 199995], 200000);
      expect(kept, {1, 40000, 80000, 120000, 199000, 199990}, reason: 'the far rungs add up to just past two end sheets, and 160,000 is the newest');
      expect(kept, isNot(contains(99995)), reason: 'not the first of its stretch: kept, it would be copied on every pass');
    });
  });

  group('a rescore over the ladder', () {
    late HaLoDatabase db;
    late OperationsRepository operations;
    late QsosRepository qsos;

    setUp(() {
      db = HaLoDatabase(NativeDatabase.memory());
      operations = OperationsRepository(db);
      qsos = QsosRepository(db);
    });
    tearDown(() async => db.close());

    Future<Qso> logAt(String operationUuid, int minute) => qsos.add(operationUuid, {
      'their': {'call': 'W1AW/$minute'},
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': DateTime.utc(2026, 7, 15, 12).add(Duration(minutes: minute)).millisecondsSinceEpoch,
    });

    Future<Operation> current(String uuid) async => (await operations.get(uuid))!;

    Future<List<String>> logOrder(String uuid) async => [for (final qso in await qsos.forOperation(uuid)) qso.uuid];

    /// [count] contacts, folded in full, then [logged] more each folded as it
    /// is logged — the ladder a session of logging leaves.
    Future<(Operation, ScoringService, _Harness)> session({
      int count = 5,
      int logged = 25,
      bool ladder = true,
      int chunk = kRescoreChunkSize,
      int longLog = kLongLog,
      Duration liveWait = kLiveResumeWait,
    }) async {
      final created = await operations.create(stationCall: 'N0DEV');
      for (var i = 0; i < count; i++) {
        await logAt(created.uuid, i * 2);
      }
      final harness = _Harness(ladder: ladder);
      final scoring = ScoringService(
        extensions: _Extensions(harness),
        qsos: qsos,
        operations: operations,
        rescoreChunkSize: chunk,
        longLog: longLog,
        liveResumeWait: liveWait,
      );
      await scoring.rescoreOperation(await current(created.uuid));
      for (var i = count; i < count + logged; i++) {
        await logAt(created.uuid, i * 2);
        await scoring.rescoreOperation(await current(created.uuid));
      }
      return (await current(created.uuid), scoring, harness);
    }

    Future<void> edit(String uuid) async {
      final qso = (await qsos.get(uuid))!;
      await qsos.update(
        Qso(
          uuid: qso.uuid,
          operationUuid: qso.operationUuid,
          data: {
            ...qso.data,
            'their': {...qso.data['their'] as Map, 'name': 'Looked Up'},
          },
        ),
      );
    }

    /// The sheet the end of the log now holds, as the next pass would resume
    /// from it.
    Future<List<String>?> endSheet(ScoringService scoring, _Harness harness, String uuid) async {
      final resume = scoring.liveResumeFor(await current(uuid), await qsos.forOperation(uuid));
      final checkpoint = resume?.checkpoints['core'];
      if (checkpoint == null) return null;
      return ((checkpoint.sheet as Map?)?['folded'] as List?)?.cast<String>() ?? harness.held[checkpoint.key];
    }

    // The lookup landing on the contact just logged: it re-stamps a contact
    // the end checkpoint has folded.
    test('an edit to the newest contact replays from a rung a few contacts back, naming it', () async {
      final (operation, scoring, harness) = await session();
      final order = await logOrder(operation.uuid);
      await edit(order.last);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      final pass = harness.calls.single;
      expect(pass.containsKey('qsoUuids'), isFalse, reason: 'not a pass over the whole log');
      expect(_sent(pass).length, inInclusiveRange(1, 20));
      expect(_sent(pass).last, order.last);
      expect(pass.containsKey('resumeFrom'), isFalse, reason: 'the runtime holds the rung: its name is enough');
      expect(pass['omitScoresheet'], isTrue, reason: 'and the end sheet need not come back');
      expect(await endSheet(scoring, harness, operation.uuid), order, reason: 'every contact folded once, in order, the edited one as it now is');
    });

    // A peer's contact synced in with a time a little before the newest here:
    // the end checkpoint folded what comes after it, so only an earlier rung
    // can take it in order.
    test('a contact synced in before the newest replays in its place from a rung before it', () async {
      final (operation, scoring, harness) = await session();
      await logAt(operation.uuid, 2 * 28 + 1);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(harness.calls.single.containsKey('qsoUuids'), isFalse);
      expect(await endSheet(scoring, harness, operation.uuid), await logOrder(operation.uuid));
    });

    // The first contact after a pause sets the operation back to active, a
    // write to the operation. Stamped with its update time, every rung would
    // be ruled out, and the pass after that contact would fold a long log in
    // full.
    test('a contact that reopens a paused operation is replayed onto the end', () async {
      final (operation, scoring, harness) = await session();
      await operations.setStatus(operation.uuid, OperationStatus.paused);
      await operations.setStatus(operation.uuid, OperationStatus.active);
      final reopened = await current(operation.uuid);
      expect(reopened.updatedAtMillis, isNot(operation.updatedAtMillis), reason: 'the reopening must write the operation, or this tests nothing');
      final logged = await logAt(operation.uuid, 2 * 40);
      harness.calls.clear();

      await scoring.rescoreOperation(reopened);

      expect(_sent(harness.calls.single), [logged.uuid]);
    });

    // A rescore asked for while a pass ran, which read the log as it is now:
    // folding it again would cost a long log a whole pass for nothing.
    test('a rescore of the log the last pass ended on asks no scorer', () async {
      final (operation, scoring, harness) = await session();
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(harness.calls, isEmpty);
    });

    test('a full pass in chunks leaves a rung at a chunk end, and an edit after it replays from there', () async {
      final (operation, scoring, harness) = await session(count: 9, logged: 0, chunk: 5);
      final order = await logOrder(operation.uuid);
      final firstChunkKey = harness.calls.first['checkpointKey'];
      await edit(order[6]);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      final pass = harness.calls.single;
      expect(pass['resumeKey'], firstChunkKey, reason: 'the first chunk end is the rung the ladder keeps');
      expect(_sent(pass), order.sublist(5));
      expect(await endSheet(scoring, harness, operation.uuid), order);
    });

    // Chunk ends alone leave the nearest rung a chunk or more behind the
    // end, and the lookup landing on the contact just logged would replay
    // all of that.
    test('a full pass in chunks leaves a rung a few contacts from the end', () async {
      final (operation, scoring, harness) = await session(count: 1015, logged: 0, chunk: 500);
      final order = await logOrder(operation.uuid);
      await edit(order.last);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(_sent(harness.calls.single), order.sublist(1010));
      expect(await endSheet(scoring, harness, operation.uuid), order);
    });

    // As one call, a tail of a long log's length risks the timeout a chunk
    // stays inside, and leaves no rung near the end it reaches.
    test("a tail of a long log's length goes as a full pass, in chunks", () async {
      final (operation, scoring, harness) = await session(count: 9, logged: 0, chunk: 2, longLog: 2);
      final order = await logOrder(operation.uuid);
      await edit(order[6]);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(harness.calls.first.containsKey('resumeKey'), isFalse);
      expect([for (final call in harness.calls) ..._sent(call)], order);
      expect(harness.calls.every((call) => _sent(call).length <= 2), isTrue);
    });

    // Chunks are cut small so a keystroke waits only for a short one; a tail
    // a few chunks long is still far cheaper replayed than the whole log.
    test('a tail longer than a chunk but short of a long log is replayed in one call', () async {
      final (operation, scoring, harness) = await session(count: 25, logged: 0, chunk: 2, longLog: 8);
      final order = await logOrder(operation.uuid);
      await edit(order[22]);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(harness.calls.single.containsKey('resumeKey'), isTrue);
      expect(_sent(harness.calls.single), order.sublist(20), reason: 'from the rung at 20, five contacts: more than a chunk');
    });

    // A harness from before the ladder holds one checkpoint and always sends
    // its sheet back, so the app holds the rungs' sheets itself.
    test("a harness without the ladder is sent the rung's sheet", () async {
      final (operation, scoring, harness) = await session(ladder: false);
      final order = await logOrder(operation.uuid);
      await edit(order.last);
      harness.calls.clear();

      await scoring.rescoreOperation(await current(operation.uuid));

      expect(harness.calls.single['resumeFrom'], isNotNull);
      expect(await endSheet(scoring, harness, operation.uuid), order);
    });

    // The runtime lets go of an operation's checkpoints when more operations
    // than it keeps are scored. Nothing is wrong, and nothing to report: the
    // pass folds the log again.
    test('a rung the runtime has let go folds the whole log, and reports nothing', () async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        final (operation, scoring, harness) = await session();
        final order = await logOrder(operation.uuid);
        await edit(order.last);
        harness.held.clear();
        harness.calls.clear();

        await scoring.rescoreOperation(await current(operation.uuid));

        expect(harness.calls.last['qsoUuids'], order);
        expect(await endSheet(scoring, harness, operation.uuid), order);
      });
      expect(backend.exceptions, isEmpty);
    });

    // The app has no sheet to send for a rung only the runtime held, and the
    // keystroke must still be judged: against the log, read cold.
    test('a live call naming a rung the runtime has let go is judged against the whole log', () async {
      final (operation, scoring, harness) = await session();
      final scored = await current(operation.uuid);
      final resume = scoring.liveResumeFor(scored, await qsos.forOperation(operation.uuid));
      harness.held.clear();
      harness.calls.clear();

      final result = await (scoring.extensions).scoreQso(
        operation: {...operationQsonFor(scored), 'uuid': scored.uuid},
        qso: {
          'their': {'call': 'K1ABC'},
          'band': '20m',
          'mode': 'SSB',
        },
        resume: resume,
      );

      expect(result, isNotNull);
      expect(harness.calls, hasLength(2));
      expect(harness.calls.first['resumeKey'], resume?.checkpoints['core']?.key);
      expect(harness.calls.last.containsKey('resumeKey'), isFalse);
      expect(harness.calls.last.containsKey('qsos'), isFalse, reason: 'cold, the scorer reads the tail with the rest of the log');
    });

    // A pass resuming from the end folds onto it in place and lets it go: a
    // keystroke that names that end while the pass is queued is refused, and
    // folds the whole log cold. Asked after the pass, it names the end the
    // pass left, with nothing to replay.
    test('a live call asked while a pass is queued resumes from the end that pass leaves', () async {
      final (operation, scoring, harness) = await session();
      await logAt(operation.uuid, 200);
      final log = await qsos.forOperation(operation.uuid);

      final pass = scoring.rescoreOperation(await current(operation.uuid));
      final (:hold, :resume) = await scoring.liveResumeAfterPasses(await current(operation.uuid), log);
      await pass;

      expect(hold, isFalse);

      expect(resume, isNotNull);
      expect(resume!.tail, isEmpty, reason: 'the contact just logged is already folded into the end');
      expect(harness.held.keys, contains(resume.checkpoints['core']?.key));
    });

    // Enter on a call with no verdict yet waits for its live check: held
    // behind a full pass of a long log, the contact would be logged only
    // once the whole pass ends.
    test('a live call waits for a queued pass only so long', () async {
      final (operation, scoring, harness) = await session(liveWait: const Duration(milliseconds: 50));
      harness.holdPasses = Completer();
      final pass = scoring.rescoreOperation(await current(operation.uuid), full: true);
      final asked = scoring.liveResumeAfterPasses(await current(operation.uuid), await qsos.forOperation(operation.uuid));

      await expectLater(asked.timeout(const Duration(seconds: 5)), completes, reason: 'answered while the pass still runs');
      // The pass still running will drop the end the call would name, and a
      // call naming it then folds the whole log cold.
      final (:hold, :resume) = await asked;
      expect(hold, isTrue);
      expect(resume, isNull);
      harness.holdPasses!.complete();
      await pass;
    });

    // A fresh runtime's first pass over a long log: asked now, every scorer
    // would fold the whole log cold beside it, which on a log of a hundred
    // thousand contacts runs the engine out of memory and fails the pass.
    test('a live call during the first pass over a long log asks no scorer, and resumes once it ends', () async {
      final created = await operations.create(stationCall: 'N0DEV');
      for (var i = 0; i < 9; i++) {
        await logAt(created.uuid, i * 2);
      }
      final harness = _Harness()..holdPasses = Completer();
      final scoring = ScoringService(
        extensions: _Extensions(harness),
        qsos: qsos,
        operations: operations,
        rescoreChunkSize: 2,
        longLog: 2,
        liveResumeWait: const Duration(milliseconds: 50),
      );
      final log = await qsos.forOperation(created.uuid);
      final pass = scoring.rescoreOperation(await current(created.uuid), full: true);

      final during = await scoring.liveResumeAfterPasses(await current(created.uuid), log);
      expect(during.hold, isTrue, reason: 'nothing to resume from, and the first pass still running');

      harness.holdPasses!.complete();
      await pass;
      final after = await scoring.liveResumeAfterPasses(await current(created.uuid), log);
      expect(after.hold, isFalse);
      expect(after.resume?.tail, isEmpty, reason: 'resumes from the end the pass left');
    });

    // The pills under the callsign being typed, between the edit and the
    // rescore that follows it: from a rung with a short tail, not cold.
    test('the live paths resume from a rung while the rescore after an edit is pending', () async {
      final (operation, scoring, _) = await session();
      final order = await logOrder(operation.uuid);
      await edit(order.last);

      final resume = scoring.liveResumeFor(await current(operation.uuid), await qsos.forOperation(operation.uuid));
      expect(resume, isNotNull);
      expect(resume!.tail.map((qso) => qso['uuid']).last, order.last);
      expect(resume.tail.length, lessThanOrEqualTo(20));
    });
  });
}
