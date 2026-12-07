// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The live call-info path resumes from the checkpoints a rescore cached instead
// of re-folding the whole log on every keystroke. What these tests pin down is
// the one way that can go wrong silently: a checkpoint resumed over a log it
// did not fold calls the contact just logged "not a duplicate". So the rule
// that decides when a resume is offered is tested for each way the log can
// differ from the checkpoint, the stamp a rescore writes is checked against the
// list it folded, and the hook call is checked for carrying both halves.

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/error_reporting_service.dart';
import 'package:ham2k_logger/services/extensions/extension_scoring.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/scoring_service.dart';

import '../support/error_reporting_fakes.dart';
import '../support/fake_extension_host.dart';

class _RecordingHost implements ExtensionHost {
  final List<({String? key, String method, Object? args})> calls = [];
  final Map<String, Object?> answers;
  _RecordingHost([this.answers = const {}]);

  @override
  Future<dynamic> invokeHook(String category, {String? key, required String method, Object? args, Duration timeout = const Duration(seconds: 10)}) async {
    calls.add((key: key, method: method, args: args));
    final answer = answers['$key:$method'];
    if (answer is Exception) throw answer;
    return answer;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _LiveExtensions extends ExtensionService {
  final _RecordingHost recordingHost;
  _LiveExtensions(this.recordingHost);

  @override
  ExtensionHost? get host => recordingHost;

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<void> start() async {}
}

Qso _contact(String uuid, {required int updatedAt, int? startAt, bool deleted = false, bool event = false, String call = 'W1AW'}) => Qso(
  uuid: uuid,
  operationUuid: 'op-1',
  deleted: deleted,
  data: {
    'uuid': uuid,
    'their': {'call': call},
    'band': event ? 'event' : '20m',
    'mode': 'SSB',
    'startAtMillis': startAt ?? updatedAt,
    'updatedAtMillis': updatedAt,
  },
);

/// The operation's own stamp as the rescore saw it.
const _operationStamp = 5000;

/// The cache a rescore leaves behind for [folded] (contacts and markers):
/// their digest, the last of them in log order, the time of the last contact,
/// and the operation's stamp.
Map<String, dynamic> _scoring(List<Qso> folded, {bool stamped = true, int? day, int? operationStamp = _operationStamp}) => {
  'core': {
    'operationSummary': const {},
    'scoresheet': const {'worked': {}},
    'scoresheetDay': ?day,
    if (stamped)
      'checkpoint': {
        'digest': checkpointDigestOf(folded),
        'lastUuid': folded.lastWhere((q) => !q.deleted).uuid,
        'startAtMillis': folded.where((q) => !q.isEvent).map((q) => q.startAtMillis!).reduce((a, b) => a > b ? a : b),
        'operation': operationStamp,
      },
  },
};

/// Whether [_resolve] hands the resolver the log as the stream emits it — a
/// `QsoLog` carrying its digest, which the resolver answers from the end —
/// or a plain list, which it walks in full. Every case below runs both ways:
/// the two paths must agree on every verdict, or a checkpoint would resume
/// for one caller and fold cold for another over the same log.
var _carryDigest = false;

ScoringResume? _resolve(Map<String, dynamic>? scoring, List<Qso> qsos, {String? excludeUuid, int? operationStamp = _operationStamp}) => resolveScoringResume(
  scoring: scoring,
  operationStamp: operationStamp,
  qsos: _carryDigest ? QsoLog(qsos, digest: qsoLogDigestOf(qsos), unstamped: qsoLogUnstampedOf(qsos)) : qsos,
  excludeUuid: excludeUuid,
);

void main() {
  for (final carried in [false, true]) {
    group(carried ? 'resolveScoringResume over a log carrying its digest' : 'resolveScoringResume', () {
      setUp(() => _carryDigest = carried);
      tearDown(() => _carryDigest = false);
      final folded = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 2000)];

      test('a log exactly as the checkpoint folded it resumes with nothing to replay', () {
        final resume = _resolve(_scoring(folded, day: 86400000), folded);
        expect(resume, isNotNull);
        expect(resume!.tail, isEmpty);
        expect(resume.checkpoints['core']?.sheet, const {'worked': {}});
        expect(resume.checkpoints['core']?.day, 86400000);
        expect(
          resume.checkpoints['core']?.key,
          checkpointKeyOf(_scoring(folded)['core']['checkpoint'] as Map<String, dynamic>),
          reason: 'the name the runtime holds it under',
        );
      });

      test('contacts stamped after the checkpoint are the tail, oldest first', () {
        final resume = _resolve(_scoring(folded, day: 86400000), [...folded, _contact('c', updatedAt: 3000), _contact('d', updatedAt: 3500)]);
        expect(resume?.tail.map((q) => q['uuid']), ['c', 'd']);
      });

      // An edit moves a folded contact past the stamp without adding one — the
      // checkpoint already holds its old version and cannot un-fold it.
      test('an edit of a folded contact folds cold', () {
        final edited = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 2500)];
        expect(_resolve(_scoring(folded), edited), isNull);
      });

      test('a delete folds cold even when nothing else moved', () {
        final withoutB = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 2500, deleted: true)];
        expect(_resolve(_scoring(folded), withoutB), isNull);
      });

      // An append AND an edit in the same window: the edited contact leaves the
      // folded set, which no longer digests to the checkpoint's value.
      test('an append beside an edit folds cold', () {
        final mixed = [_contact('a', updatedAt: 2500), _contact('b', updatedAt: 2000), _contact('c', updatedAt: 3000)];
        expect(_resolve(_scoring(folded), mixed), isNull);
      });

      // The checkpoint never folded it, so it replays — but only from the end:
      // restored earlier in the log, it would fold out of order.
      test('an undeleted contact replays when it is last in log order, else folds cold', () {
        final restoredLast = [...folded, _contact('z', updatedAt: 2600, startAt: 2500)];
        expect(_resolve(_scoring(folded, day: 86400000), restoredLast)?.tail.map((q) => q['uuid']), ['z']);
        final restoredEarly = [_contact('z', updatedAt: 2600, startAt: 500), ...folded];
        expect(_resolve(_scoring(folded), restoredEarly), isNull);
      });

      // No scorer may see an incomplete call, and a tail goes straight to the
      // scorers. Folding cold over it instead would hand them the whole log
      // through `getQsos`, `?` and all.
      test('an incomplete call logged since the checkpoint is no part of the tail, and still resumes', () {
        final withIncomplete = [...folded, _contact('c', updatedAt: 3000), _contact('q', updatedAt: 3500, startAt: 1500, call: 'K1A?C')];
        final resume = _resolve(_scoring(folded, day: 86400000), withIncomplete);
        expect(resume, isNotNull, reason: 'its time, earlier than the last fold, does not matter: it is never replayed');
        expect(resume!.tail.map((q) => q['uuid']), ['c']);
      });

      test('a folded contact edited into an incomplete call folds cold — the sheet still counts it', () {
        final edited = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 2500, call: 'W1A?')];
        expect(_resolve(_scoring(folded), edited), isNull);
      });

      test('the contact being edited is inside the sheet, so it folds cold', () {
        expect(_resolve(_scoring(folded), folded, excludeUuid: 'b'), isNull);
      });

      test('deleted rows are neither digested nor replayed', () {
        final withNoise = [...folded, _contact('gone', updatedAt: 9000, deleted: true), _contact('gone-marker', updatedAt: 9500, event: true, deleted: true)];
        final resume = _resolve(_scoring(folded), withNoise);
        expect(resume, isNotNull);
        expect(resume!.tail, isEmpty);
      });

      test('a cache written without a stamp cannot be placed and folds cold', () {
        expect(_resolve(_scoring(folded, stamped: false), folded), isNull);
        expect(_resolve(null, folded), isNull);
        expect(_resolve(const {}, folded), isNull);
      });

      test('a contact with no stamp cannot be placed and folds cold, wherever it is', () {
        // A stampless row's digest term cannot move when its content does
        // (a peer's stampless correction is stored as it comes), so no digest
        // proves it unchanged — and a log walked from the end never reaches
        // one that sits behind the first folded row.
        final stampless = Qso(uuid: 'z', operationUuid: 'op-1', data: const {'uuid': 'z', 'band': '20m', 'startAtMillis': 500});
        expect(_resolve(_scoring(folded), [_contact('a', updatedAt: 1000), stampless]), isNull);
        // A checkpoint that folded the stampless row, with a contact since:
        // the digest matches and the tail is clean, and it still folds cold.
        final scoring = _scoring(folded, day: 86400000);
        ((scoring['core'] as Map)['checkpoint'] as Map)['digest'] = checkpointDigestOf([stampless, ...folded]);
        expect(_resolve(scoring, [stampless, ...folded, _contact('c', updatedAt: 3000, startAt: 3000)]), isNull);
      });

      // A bundle built on an SDK from before the tail existed resumes from the
      // checkpoint and ignores the tail — and only a tail-aware harness returns
      // the day beside its sheet. Nothing to replay: an old harness resumes fine.
      test('a checkpoint without a day is resumed only when there is nothing to replay', () {
        final scoring = {
          ..._scoring(folded),
          'pota': {..._scoring(folded, day: 86400000)['core'] as Map},
        };
        final current = _resolve(scoring, folded);
        expect(current?.checkpoints.keys, containsAll(['core', 'pota']));

        final appended = [...folded, _contact('c', updatedAt: 3000)];
        final withTail = _resolve(scoring, appended);
        expect(withTail?.checkpoints.keys, ['pota']);
        expect(withTail?.tail.map((q) => q['uuid']), ['c']);

        // Every scorer on an old harness: no resume at all, not an empty one.
        expect(_resolve(_scoring(folded), appended), isNull);
      });

      // A current harness ends on no day too, while every contact so far is
      // outside the segments it scores. Taken for an old one, it would fold
      // the whole log again after every contact.
      test('a checkpoint without a day whose harness folds a tail is resumed with the tail', () {
        final scoring = _scoring(folded);
        (scoring['core'] as Map)['foldsTail'] = true;
        final withTail = _resolve(scoring, [...folded, _contact('c', updatedAt: 3000)]);
        expect(withTail?.checkpoints.keys, ['core']);
        expect(withTail?.checkpoints['core']?.day, isNull);
        expect(withTail?.tail.map((q) => q['uuid']), ['c']);
      });

      // A scorer folds the operation as well as the log: an activation reference
      // corrected after the pass would leave the next call judged under the old
      // park. The operation's own stamp moves on every save and rides in the
      // checkpoint.
      test('a saved change to the operation folds cold', () {
        expect(_resolve(_scoring(folded), folded, operationStamp: _operationStamp + 1), isNull);
      });

      // Segment markers shape the timeline every contact folds under, so they
      // are part of what the checkpoint folded — in the digest, never the tail.
      test('a segment marker added or edited since the checkpoint folds cold', () {
        final marker = _contact('break', updatedAt: 1500, startAt: 1500, event: true);
        final withMarker = [folded[0], marker, folded[1]];
        expect(_resolve(_scoring(withMarker), withMarker)?.tail, isEmpty);

        final added = [...folded, _contact('start', updatedAt: 3000, startAt: 3000, event: true)];
        expect(_resolve(_scoring(folded, day: 86400000), added), isNull);

        final moved = [folded[0], _contact('break', updatedAt: 1800, startAt: 1500, event: true), folded[1]];
        expect(_resolve(_scoring(withMarker), moved), isNull);
      });

      test('scorers whose stamps disagree are from passes this code does not know: cold', () {
        final scoring = {
          ..._scoring(folded),
          'pota': {
            'scoresheet': const {},
            'checkpoint': {'digest': 1, 'updatedAtMillis': 1000, 'startAtMillis': 1000, 'operation': _operationStamp},
          },
        };
        expect(_resolve(scoring, folded), isNull);
      });

      // A peer's correction arrives through sync carrying ITS stamp, which can be
      // older than the newest one here. Nothing moved past the stamp; only the digest
      // sees the folded contact change.
      test('a synced edit landing under the newest stamp folds cold', () {
        final corrected = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 1500, startAt: 2000)];
        expect(_resolve(_scoring(folded), corrected), isNull);
      });

      // The batch pass folds in log order; a replay appends. A contact entered
      // with a manual time before the checkpoint's last would fold out of order.
      test('a tail contact timed before the last folded one folds cold', () {
        final backdated = [...folded, _contact('c', updatedAt: 3000, startAt: 1500)];
        expect(_resolve(_scoring(folded, day: 86400000), backdated), isNull);
      });

      test('a folded marker timed after a tail contact folds cold', () {
        // The checkpoint's last time counts contacts only, so a marker can
        // sit past it in log order with a contact logged to an earlier manual
        // time slotted before the marker. Replaying that contact onto the
        // checkpoint would fold it after the marker, where the batch pass
        // folds it before; the tail has to be the log's suffix.
        final marker = _contact('start', updatedAt: 1000, startAt: 5000, event: true);
        final withMarker = [...folded, marker];
        final slotted = [...folded, _contact('c', updatedAt: 3000, startAt: 4000), marker];
        expect(_resolve(_scoring(withMarker, day: 86400000), slotted), isNull);
      });

      test('a deleted row after the tail is neither replayed nor digested', () {
        // Walking from the end, a deleted row is stepped over rather than read
        // as the end of the tail — it is in the list and out of the digest.
        final deleted = _contact('z', updatedAt: 4000, startAt: 4000, deleted: true);
        final withDeleted = [...folded, _contact('c', updatedAt: 3000), deleted];
        expect(_resolve(_scoring(folded, day: 86400000), withDeleted)?.tail.map((q) => q['uuid']), ['c']);
      });
    });
  }

  test('the fingerprint reads the digest a log carries rather than walking the rows', () {
    // Recomputing it would give the same number and cost a walk of the whole
    // log per emission — the very cost the carried digest exists to avoid.
    // A carried digest that disagrees with the rows tells the two apart.
    final rows = [_contact('a', updatedAt: 1000), _contact('b', updatedAt: 2000)];
    expect(checkpointDigestOf(QsoLog(rows, digest: 7, unstamped: 0)), 7);
    expect(checkpointDigestOf(rows), qsoLogDigestOf(rows));
  });

  group('ScoringService.rescoreOperation', () {
    test('names its checkpoint after the last row, the digest and the last contact\'s time of the list it folded', () async {
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final operations = OperationsRepository(db);
      final qsos = QsosRepository(db);
      final operation = await operations.create(stationCall: 'N0DEV');
      // Two contacts and a break marker after them. The marker is the last
      // row folded (the timeline is folded too) but not the last contact's
      // time.
      final first = await qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
      });
      final second = await qsos.add(operation.uuid, {
        'their': {'call': 'K1ABC'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 2000,
      });
      final marker = await qsos.add(operation.uuid, {
        'band': 'event',
        'event': {'event': 'break'},
        'startAtMillis': 2500,
      });

      final host = _RecordingHost({
        'core:scoreQsos': {
          'qsoScores': {
            first.uuid: {'value': 1},
            second.uuid: {'value': 1},
          },
          'daySections': const [],
          'operationSummary': const {},
          'scoresheet': const {
            'worked': {'W1AW': true},
          },
          'scoresheetDay': 0,
        },
      });
      final scored = (await operations.get(operation.uuid))!;
      final scoring = ScoringService(extensions: _LiveExtensions(host), qsos: qsos, operations: operations);
      await scoring.rescoreOperation(scored);

      final rows = await qsos.forOperation(operation.uuid);
      final sent = host.calls.single.args as Map;
      expect(
        sent['checkpointKey'],
        checkpointKeyOf({'digest': checkpointDigestOf(rows), 'lastUuid': marker.uuid, 'startAtMillis': 2000, 'operation': operationScoringStampOf(scored)}),
      );

      // The stamp round-trips: the list as it stands is exactly what the pass
      // folded, so the live path may resume with nothing to replay.
      final resume = scoring.liveResumeFor((await operations.get(operation.uuid))!, rows);
      expect(resume?.tail, isEmpty);
      expect(resume?.checkpoints['core']?.day, 0);
      expect(resume?.checkpoints['core']?.sheet, {
        'worked': {'W1AW': true},
      });
    });

    // A pass that folded no contact for a scorer ends on no day, which is
    // also all a harness from before the tail says. The one that said it held
    // the checkpoint folds a tail: read by the day alone, the live paths
    // would fold the whole log for it until its first contact.
    test('a scorer that folded no contact, on a harness that held the checkpoint, resumes with the tail', () async {
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final operations = OperationsRepository(db);
      final qsos = QsosRepository(db);
      final operation = await operations.create(stationCall: 'N0DEV');
      await qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
      });

      final host = _RecordingHost({
        'core:scoreQsos': {
          'qsoScores': const {},
          'daySections': const [],
          'operationSummary': const {},
          'scoresheet': const {'worked': {}},
          'checkpointHeld': true,
        },
      });
      final scoring = ScoringService(extensions: _LiveExtensions(host), qsos: qsos, operations: operations);
      await scoring.rescoreOperation((await operations.get(operation.uuid))!);

      await Future<void>.delayed(const Duration(milliseconds: 3));
      final added = await qsos.add(operation.uuid, {
        'their': {'call': 'K1ABC'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 2000,
      });
      final resume = scoring.liveResumeFor((await operations.get(operation.uuid))!, await qsos.forOperation(operation.uuid));
      expect(resume?.checkpoints['core']?.day, isNull);
      expect(resume?.tail.map((q) => q['uuid']), [added.uuid]);
    });

    // A checkpoint is worth something only to the runtime that folded it.
    // Written to the operation, a long log's sheets would be megabytes
    // encoded, written and decoded again on every pass, on the UI isolate.
    test('writes the summaries to the operation, and no sheet', () async {
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final operations = OperationsRepository(db);
      final qsos = QsosRepository(db);
      final operation = await operations.create(stationCall: 'N0DEV');
      final contact = await qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
      });
      final host = _RecordingHost({
        'core:scoreQsos': {
          'qsoScores': {
            contact.uuid: {'value': 1},
          },
          'daySections': const [
            {'day': 0, 'count': 1, 'scores': {}},
          ],
          'operationSummary': const {
            'qsos': {'total': 1},
          },
          'scoresheet': const {
            'worked': {'W1AW': true},
          },
          'scoresheetDay': 0,
        },
      });
      await ScoringService(extensions: _LiveExtensions(host), qsos: qsos, operations: operations).rescoreOperation((await operations.get(operation.uuid))!);

      final core = ((await operations.get(operation.uuid))!.localData['scoring'] as Map)['core'] as Map;
      expect(core.keys.toSet(), {'daySections', 'operationSummary'});
    });
  });

  group('ScoringService.rescoreOperation with incomplete calls', () {
    // The letters around a `?` would claim a prefix, an entity or a dupe for
    // a station nobody heard, in every scorer the operation selects — so the
    // host keeps the contact from all of them, not each scorer on its own.
    test('an incomplete call reaches no scorer, and a log of nothing else still rescores to empty', () async {
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final operations = OperationsRepository(db);
      final qsos = QsosRepository(db);
      final operation = await operations.create(stationCall: 'N0DEV');
      final complete = await qsos.add(operation.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 1000,
      });
      await qsos.add(operation.uuid, {
        'their': {'call': 'K1A?C'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': 2000,
      });

      final host = _RecordingHost({
        'core:scoreQsos': {
          'qsoScores': const {},
          'daySections': const [],
          'operationSummary': const {'qsos': 1},
          'scoresheet': const {},
        },
      });
      final service = ScoringService(extensions: _LiveExtensions(host), qsos: qsos, operations: operations);
      await service.rescoreOperation((await operations.get(operation.uuid))!);

      Future<List<Object?>> sentCalls() async => [
        for (final q in await scoredQsos(host.calls.lastWhere((c) => c.method == 'scoreQsos').args, qsos)) (q['their'] as Map)['call'],
      ];
      expect(await sentCalls(), ['W1AW']);

      // Without this, the summary would keep counting the contact the edit
      // just made incomplete: an empty fold must still run and be written.
      await qsos.update(
        Qso(
          uuid: complete.uuid,
          operationUuid: operation.uuid,
          data: {
            ...complete.data,
            'their': {'call': 'W1A?'},
          },
        ),
      );
      host.calls.clear();
      await service.rescoreOperation((await operations.get(operation.uuid))!, full: true);
      expect(host.calls.where((c) => c.method == 'scoreQsos'), hasLength(1));
      expect(await sentCalls(), isEmpty);
    });
  });

  group('ExtensionService.scoreQso', () {
    final qso = {
      'their': {'call': 'W1AW'},
      'band': '20m',
      'mode': 'SSB',
    };
    setUp(ErrorReportingService.resetFailureStreaks);
    tearDown(ErrorReportingService.resetFailureStreaks);

    // Without the recordSuccess on the answering path the streak never clears,
    // so a scorer that broke, recovered and broke again is reported only the
    // first time, and the second outage is invisible for the session.
    test('a scorer that recovers and breaks again is reported again', () async {
      final backend = FakeErrorReportingBackend();
      final broken = _LiveExtensions(_RecordingHost({'core:scoreQso': Exception('scorer blew up')}));
      final working = _LiveExtensions(
        _RecordingHost({
          'core:scoreQso': {'notices': [], 'alerts': []},
        }),
      );
      await withErrorHooks(() async {
        for (final service in [broken, working, broken]) {
          await service.scoreQso(operation: const {'uuid': 'op-1'}, qso: qso);
        }
      }, backend: backend);
      expect(backend.exceptions.length, 2);
    });

    test('a checkpoint reaches its scorer as resumeFrom with its day, and the tail as qsos', () async {
      final host = _RecordingHost({
        'core:scoreQso': {
          'notices': [],
          'alerts': ['duplicate'],
        },
      });
      await _LiveExtensions(host).scoreQso(
        operation: const {'uuid': 'op-1'},
        qso: qso,
        resume: (
          checkpoints: {
            'core': (sheet: const {'worked': {}}, day: 86400000, key: 'k'),
          },
          tail: [
            const {
              'uuid': 'c',
              'their': {'call': 'W1AW'},
            },
          ],
        ),
      );
      final args = host.calls.single.args as Map;
      expect(args['resumeFrom'], const {'worked': {}});
      expect(args['resumeDay'], 86400000);
      expect(args['qsos'], [
        const {
          'uuid': 'c',
          'their': {'call': 'W1AW'},
        },
      ]);
    });

    // The harness branches on the KEY's presence: a null `resumeFrom` would
    // resume from nothing, and a tail beside no checkpoint is a fold from the
    // wrong starting point.
    test('without a checkpoint for the scorer none of the three keys is sent, tail or not', () async {
      final host = _RecordingHost({
        'core:scoreQso': {'notices': [], 'alerts': []},
      });
      await _LiveExtensions(host).scoreQso(
        operation: const {'uuid': 'op-1'},
        qso: qso,
        resume: (
          checkpoints: {'pota': (sheet: const {}, day: 0, key: 'k')},
          tail: [
            const {'uuid': 'c'},
          ],
        ),
      );
      final args = host.calls.single.args as Map;
      expect(args.containsKey('resumeFrom'), isFalse);
      expect(args.containsKey('resumeDay'), isFalse);
      expect(args.containsKey('qsos'), isFalse);
    });

    test('a checkpoint with no day sends no resumeDay, and an empty tail no qsos', () async {
      final host = _RecordingHost({
        'core:scoreQso': {'notices': [], 'alerts': []},
      });
      await _LiveExtensions(host).scoreQso(
        operation: const {'uuid': 'op-1'},
        qso: qso,
        resume: (
          checkpoints: {
            'core': (sheet: const {'worked': {}}, day: null, key: 'k'),
          },
          tail: const [],
        ),
      );
      final args = host.calls.single.args as Map;
      expect(args['resumeFrom'], const {'worked': {}});
      expect(args.containsKey('resumeDay'), isFalse);
      expect(args.containsKey('qsos'), isFalse);
    });
  });
}
