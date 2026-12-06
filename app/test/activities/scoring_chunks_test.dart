// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A full rescore of a long log folds it in chunks, each resuming from the
// checkpoint the one before it left. One call over the whole log runs out its
// timeout on an operation of 100,000 contacts, and then no checkpoint is ever
// written and every keystroke's dupe check folds the whole log cold. What
// these tests pin down is that the chunks add up to the one pass: every
// contact folded once, in order, onto the sheet the chunk before it ended
// with, and the pass's own checkpoint left where the live paths look for it.

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_scoring.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/scoring_service.dart';

import '../support/fake_extension_host.dart' show scoredUuids;

class _StubHost implements ExtensionHost {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeExtensions extends ExtensionService {
  final Map<String, dynamic>? Function(Map<String, dynamic> args) answer;
  final List<Map<String, dynamic>> calls = [];
  final List<Duration> timeouts = [];

  _FakeExtensions(this.answer);

  final ExtensionHost _host = _StubHost();

  @override
  ExtensionHost? get host => _host;

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<Map<String, dynamic>?> scoreQsos({required String scorerKey, required Map<String, dynamic> args, Duration timeout = kScoreQsosTimeout}) async {
    calls.add(args);
    timeouts.add(timeout);
    return answer(args);
  }

  @override
  Future<void> start() async {}
}

/// A harness that resumes: its sheet lists every contact folded so far, the
/// checkpoint's first, so a chunk folded onto the wrong sheet — or none —
/// shows in the sheet the pass ends with. [current] is a harness that says
/// it holds the checkpoint it was named; one from before tails never does.
Map<String, dynamic> _resuming(Map<String, dynamic> args, {bool withDay = true, bool current = true}) {
  final sent = scoredUuids(args);
  final before = ((args['resumeFrom'] as Map?)?['folded'] as List?)?.cast<String>() ?? const <String>[];
  return {
    'qsoScores': {
      for (final uuid in sent) uuid: {'value': 1},
    },
    'daySections': [
      {'day': 100, 'count': sent.length, 'scores': const <String, dynamic>{}},
    ],
    'operationSummary': {'folded': before.length + sent.length},
    'scoresheet': {
      'folded': [...before, ...sent],
    },
    if (withDay) 'scoresheetDay': 100,
    if (current && args['checkpointKey'] is String) 'checkpointHeld': true,
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
  });
  tearDown(() async => db.close());

  /// [count] contacts, logged newest first so the log's order is not the
  /// order they were written in.
  Future<Operation> operationWith(int count) async {
    final created = await operations.create(stationCall: 'N0DEV');
    for (var i = count - 1; i >= 0; i--) {
      await qsos.add(created.uuid, {
        'their': {'call': 'W1AW/$i'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': DateTime.utc(2026, 7, 15, 12, i).millisecondsSinceEpoch,
      });
    }
    return (await operations.get(created.uuid))!;
  }

  Future<Map<String, dynamic>> coreScoring(Operation operation) async =>
      (((await operations.get(operation.uuid))!.localData['scoring'] as Map)['core'] as Map).cast<String, dynamic>();

  test('each chunk resumes from the one before it, and together they fold the log once, in order', () async {
    final operation = await operationWith(5);
    final extensions = _FakeExtensions(_resuming);
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);

    final inOrder = [for (final qso in await qsos.forOperation(operation.uuid)) qso.uuid];
    expect([for (final call in extensions.calls) scoredUuids(call).length], [2, 2, 1]);
    expect(extensions.calls.first.containsKey('resumeFrom'), isFalse, reason: 'the first chunk starts from a blank sheet');
    for (var i = 1; i < extensions.calls.length; i++) {
      expect(extensions.calls[i]['resumeKey'], extensions.calls[i - 1]['checkpointKey'], reason: 'chunk $i names the checkpoint the chunk before it held');
      expect(extensions.calls[i]['resumeDay'], 100);
    }

    final core = await coreScoring(operation);
    final resume = scoring.liveResumeFor((await operations.get(operation.uuid))!, await qsos.forOperation(operation.uuid));
    expect(resume?.checkpoints['core']?.sheet, {'folded': inOrder}, reason: 'every contact folded once, oldest first, onto one running sheet');
    expect(core['operationSummary'], {'folded': 5});
    expect((core['daySections'] as List).single['count'], 5, reason: "a day split across chunks counts every chunk's contacts");
    for (final uuid in inOrder) {
      expect((await qsos.get(uuid))?.scores?['core'], {'value': 1}, reason: 'every chunk\'s verdicts are written');
    }
  });

  // The live paths name the pass's checkpoint, which the runtime holds only
  // if the LAST chunk filed its sheet under it — filed under a chunk's own
  // name, every keystroke would resend the whole sheet.
  test("the last chunk holds the pass's checkpoint under the name the live paths ask for", () async {
    final operation = await operationWith(5);
    final extensions = _FakeExtensions(_resuming);
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);

    final resume = scoring.liveResumeFor((await operations.get(operation.uuid))!, await qsos.forOperation(operation.uuid));
    expect(resume, isNotNull);
    expect(extensions.calls.last['checkpointKey'], resume?.checkpoints['core']?.key);
    expect({for (final call in extensions.calls) call['checkpointKey']}.length, 3, reason: "each chunk's checkpoint has a name of its own");
  });

  // The runtime reads the whole log into its copy on the first call that
  // asks for it, and that read is the log's size whatever the chunk's: cut
  // off at a chunk's timeout, it fails the pass, and no checkpoint is ever
  // written. Only that call may wait for it, so a chunk that hangs still
  // fails as soon as one call would have.
  test("each scorer's first chunk may wait out the log's load; the rest keep a chunk's timeout", () async {
    final operation = await operationWith(5);
    final extensions = _FakeExtensions(_resuming);
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);
    expect(extensions.timeouts, [kRescoreLoadTimeout, kScoreQsosTimeout, kScoreQsosTimeout]);
  });

  test('a log no longer than one chunk is one call, as before', () async {
    final operation = await operationWith(2);
    final extensions = _FakeExtensions(_resuming);
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);
    expect(extensions.calls, hasLength(1));
  });

  // A harness from before tails existed ignores a checkpoint it is handed,
  // so the next chunk would fold onto a blank sheet and its score would be
  // that chunk's alone.
  test('a harness that cannot resume folds the whole log in one call', () async {
    final operation = await operationWith(5);
    final extensions = _FakeExtensions((args) => _resuming(args, withDay: false, current: false));
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);

    expect(scoredUuids(extensions.calls.last).length, 5);
    expect(extensions.calls, hasLength(2), reason: 'the first chunk tells it apart; the pass is then one call');
    expect((await coreScoring(operation))['operationSummary'], {'folded': 5});
  });

  // A scorer scoped to segments folds nothing in a chunk outside them, and
  // reports no day for it. Taken for a harness that cannot resume, its pass
  // becomes the one call over the whole log — the timeout chunks exist to
  // stay inside.
  test('a chunk that folds nothing still leaves the pass in chunks', () async {
    final operation = await operationWith(5);
    var calls = 0;
    final extensions = _FakeExtensions((args) => _resuming(args, withDay: ++calls > 1));
    final scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2);

    await scoring.rescoreOperation(operation);

    expect([for (final call in extensions.calls) scoredUuids(call).length], [2, 2, 1]);
  });

  test('a chunk that fails fails the pass, and the score it would have replaced stays', () async {
    final operation = await operationWith(5);
    final working = _FakeExtensions(_resuming);
    await ScoringService(extensions: working, qsos: qsos, operations: operations).rescoreOperation(operation);
    final before = await coreScoring(operation);

    var calls = 0;
    final failing = _FakeExtensions((args) => ++calls == 2 ? null : _resuming(args));
    await ScoringService(extensions: failing, qsos: qsos, operations: operations, rescoreChunkSize: 2).rescoreOperation(operation, full: true);

    expect(failing.calls, hasLength(2), reason: 'nothing folds onto a chunk that never came back');
    expect(await coreScoring(operation), before, reason: "a pass with a chunk missing would score only the chunks that came back");
  });
}
