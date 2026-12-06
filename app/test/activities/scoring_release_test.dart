// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The extension runtime keeps a log copy and every scorer's checkpoints for
// the last few operations. Beside a very large operation's, another's run the
// engine out of memory, and every call after that fails or times out: so
// opening or leaving one lets go of the rest. The traps: letting go between
// ordinary operations, which costs a return to one its resume; letting go of
// the operation being opened; and letting go while the pass over the one left
// behind still runs, which then starts over with nothing to resume from.

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_scoring.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/scoring_service.dart';

class _StubHost implements ExtensionHost {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeExtensions extends ExtensionService {
  final ExtensionHost _host = _StubHost();
  final released = <String>[];
  final passes = <Map<String, dynamic>>[];

  /// Completed by a test to let the batch passes it holds end.
  Completer<void>? holdPasses;

  /// Completed by a test to let a checkpoint release answer.
  Completer<void>? holdRelease;

  /// What the runtime says it holds checkpoints for, by operation.
  Map<String, Set<String>> held = {};

  @override
  ExtensionHost? get host => _host;

  @override
  Future<Map<String, dynamic>?> scoreQsos({required String scorerKey, required Map<String, dynamic> args, Duration timeout = kScoreQsosTimeout}) async {
    passes.add(args);
    await holdPasses?.future;
    return {
      'qsoScores': const <String, dynamic>{},
      'daySections': const <dynamic>[],
      'operationSummary': const <String, dynamic>{},
      'scoresheet': const {'folded': true},
      'scoresheetDay': 0,
    };
  }

  @override
  Map<String, Set<String>> heldElsewhere(String keep) => {
    for (final entry in held.entries)
      if (entry.key != keep) entry.key: entry.value,
  };

  @override
  Future<void> releaseLogCopies({required String keep}) async => released.add('logs but $keep');

  @override
  Future<void> releaseCheckpoints(String scorerKey, Map<String, dynamic> operation) async {
    released.add('$scorerKey of ${operation['uuid']}');
    await holdRelease?.future;
  }

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<void> start() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;
  late _FakeExtensions extensions;
  late ScoringService scoring;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    extensions = _FakeExtensions();
    // Each test log is longer than a chunk: a long log, as the live paths
    // judge one.
    scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2, longLog: 2);
  });
  tearDown(() async => db.close());

  /// A stored operation with a few contacts, whose stored count says [count].
  Future<Operation> operationOf(int count) async {
    final created = await operations.create(stationCall: 'N0DEV');
    for (var i = 0; i < 3; i++) {
      await qsos.add(created.uuid, {
        'their': {'call': 'K$i'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': DateTime.utc(2026, 7, 15, 12, i).millisecondsSinceEpoch,
      });
    }
    final stored = (await operations.get(created.uuid))!;
    return Operation(uuid: stored.uuid, data: stored.data, localData: stored.localData, qsoCount: count);
  }

  Future<Operation> scored(Operation operation) async {
    await scoring.rescoreOperation(operation, full: true);
    final stored = (await operations.get(operation.uuid))!;
    return Operation(uuid: stored.uuid, data: stored.data, localData: stored.localData, qsoCount: operation.qsoCount);
  }

  test('opening a very large operation lets go of every other one, and the one left is folded afresh', () async {
    final ordinary = await scored(await operationOf(30000));
    final large = await operationOf(kVeryLargeOperation);
    await scoring.operationOpened(ordinary);
    expect(scoring.liveResumeFor(ordinary, await qsos.forOperation(ordinary.uuid)), isNotNull);
    extensions.held = {
      ordinary.uuid: {'core', 'ham2k-cqww'},
    };

    await scoring.operationOpened(large);

    expect(extensions.released, ['logs but ${large.uuid}', 'core of ${ordinary.uuid}', 'ham2k-cqww of ${ordinary.uuid}']);
    final log = await qsos.forOperation(ordinary.uuid);
    expect(scoring.liveResumeFor(ordinary, log), isNull, reason: 'the runtime no longer holds what a resume would name');
    expect(scoring.firstPassPending(ordinary, log), isTrue, reason: 'reopened, its live paths hold for its first pass, as in a fresh runtime');
    // A contact logged since: kept, the fold would replay only it.
    await Future<void>.delayed(const Duration(milliseconds: 3));
    await qsos.add(ordinary.uuid, {
      'their': {'call': 'W1AW'},
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': DateTime.utc(2026, 7, 15, 13).millisecondsSinceEpoch,
    });
    extensions.passes.clear();
    await scoring.rescoreOperation(ordinary);
    expect(extensions.passes.first.containsKey('resumeKey'), isFalse, reason: 'reopened, it is folded from its first contact, as a fresh runtime folds it');
  });

  test('leaving a very large operation lets go of it', () async {
    final large = await operationOf(kVeryLargeOperation);
    final ordinary = await operationOf(30000);
    await scoring.operationOpened(large);
    extensions.held = {
      large.uuid: {'core'},
    };

    await scoring.operationOpened(ordinary);

    expect(extensions.released, ['logs but ${ordinary.uuid}', 'core of ${large.uuid}']);
  });

  test('between ordinary operations nothing is let go of', () async {
    final first = await scored(await operationOf(kVeryLargeOperation - 1));
    final second = await operationOf(kVeryLargeOperation - 1);
    extensions.held = {
      first.uuid: {'core'},
    };

    await scoring.operationOpened(first);
    await scoring.operationOpened(second);

    expect(extensions.released, isEmpty);
    expect(scoring.liveResumeFor(first, await qsos.forOperation(first.uuid)), isNotNull, reason: 'a return to it resumes');
  });

  test('the operation left behind is let go of only once its pass has ended', () async {
    final large = await operationOf(kVeryLargeOperation);
    final ordinary = await operationOf(30000);
    await scoring.operationOpened(large);
    extensions
      ..held = {
        large.uuid: {'core'},
      }
      ..holdPasses = Completer();
    final pass = scoring.rescoreOperation(large, full: true);

    final opened = scoring.operationOpened(ordinary);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(extensions.released, isEmpty, reason: 'its next chunk would find nothing to resume from');

    extensions.holdPasses!.complete();
    await pass;
    await opened;
    expect(extensions.released, ['logs but ${ordinary.uuid}', 'core of ${large.uuid}']);
  });

  test("the open operation's first pass waits for the release", () async {
    // A harness files each operation it lets go of as its newest and keeps
    // only a few: a checkpoint the pass filed before the release would be
    // the one dropped, and its next chunk would find nothing to resume from.
    final ordinary = await operationOf(30000);
    final large = await operationOf(kVeryLargeOperation);
    await scoring.operationOpened(ordinary);
    extensions
      ..held = {
        ordinary.uuid: {'core'},
      }
      ..holdRelease = Completer();

    final opened = scoring.operationOpened(large);
    final pass = scoring.rescoreOperation(large, full: true);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(extensions.passes, isEmpty);

    extensions.holdRelease!.complete();
    await opened;
    await pass;
    expect(extensions.passes, isNotEmpty);
  });

  test('a release stops at an operation opened meanwhile, never letting go of it', () async {
    final first = await operationOf(30000);
    final second = await operationOf(30000);
    final large = await operationOf(kVeryLargeOperation);
    await scoring.operationOpened(first);
    extensions
      ..held = {
        first.uuid: {'core'},
        second.uuid: {'core'},
      }
      ..holdRelease = Completer();

    final releasing = scoring.operationOpened(large);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(extensions.released, ['logs but ${large.uuid}', 'core of ${first.uuid}']);
    final back = scoring.operationOpened(second);
    extensions.holdRelease!.complete();
    await releasing;
    await back;

    expect(extensions.released.where((r) => r.contains(second.uuid) && !r.startsWith('logs')), isEmpty);
  });

  test("chasing's stand-in holds no live path for a first pass that never runs", () async {
    // Its log is the loose contacts of a station and period, with no stored
    // operation for a pass to fold: held, its pills would never come back.
    final stored = await operationOf(30000);
    const standIn = Operation(uuid: '', data: {});
    expect(scoring.firstPassPending(standIn, await qsos.forOperation(stored.uuid)), isFalse);
  });

  test('a log longer than a chunk but short of a long log holds no live path for its first pass', () async {
    // Chunks are cut small so a keystroke waits only for a short one; a log
    // a few chunks long folds cold in a moment, and held, its pills would
    // wait out the pass for nothing.
    final short = ScoringService(extensions: extensions, qsos: qsos, operations: operations, rescoreChunkSize: 2, longLog: 10);
    final operation = await operationOf(30000);
    expect(short.firstPassPending(operation, await qsos.forOperation(operation.uuid)), isFalse);
    expect(scoring.firstPassPending(operation, await qsos.forOperation(operation.uuid)), isTrue, reason: 'past the long-log mark, it holds');
  });
}
