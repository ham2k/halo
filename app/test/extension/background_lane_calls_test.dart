// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which of the app's calls into the engine take the background lane
// (HookCalls.inBackground). A rescore's chunks, the spots board's scoring
// and its batched lookups go one at a time, so the call being typed reaches
// the engine behind the one running rather than behind every one queued. The
// traps: a keystroke's call put in the lane, which then waits behind the
// whole pass; a background caller left out of it, which queues beside the
// pass and puts the keystroke behind both; and an extension's own
// ctx.scoreCandidates sent to wait behind the board.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';

class _HeldHost implements ExtensionHost {
  /// The calls that have reached the engine, by `category.method`.
  final started = <String>[];

  /// Completed by a test to let the batch passes it holds answer.
  final passes = Completer<void>();

  @override
  Future<dynamic> invokeHook(String category, {String? key, required String method, Object? args, Duration timeout = const Duration(seconds: 10)}) async {
    started.add('$category.$method');
    if (method == 'scoreQsos') {
      await passes.future;
      return {'qsoScores': const <String, dynamic>{}};
    }
    if (method == 'scoreCandidates') return {'scores': const <String, dynamic>{}};
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async => const [];

  @override
  Future<List<Map<String, dynamic>>> invokeHookBatch(
    List<HookCall> calls, {
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async {
    started.add('batch');
    return [
      for (final _ in calls) {'ok': true, 'value': null},
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Service extends ExtensionService {
  final _HeldHost held;
  _Service(this.held);

  @override
  ExtensionHost? get host => held;

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<void> start() async {}
}

const _operation = {'uuid': 'op', 'stationCall': 'N0DEV'};

Map<String, dynamic> _pass() => {
  'operation': _operation,
  'qsoUuids': const ['q1'],
};

Future<Map<String, Map<String, dynamic>>?> _board(_Service service, {required bool background}) => service.scoreCandidates(
  operation: _operation,
  operationUuid: 'op',
  candidates: {
    'spot': {
      'their': {'call': 'K1ABC'},
      'band': '20m',
      'mode': 'CW',
    },
  },
  background: background,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _HeldHost host;
  late _Service service;

  setUp(() {
    host = _HeldHost();
    service = _Service(host);
  });

  test("a rescore's calls reach the engine one at a time", () async {
    final first = service.scoreQsos(scorerKey: 'core', args: _pass());
    final second = service.scoreQsos(scorerKey: 'core', args: _pass());
    await pumpEventQueue();
    expect(host.started, ['scoring.scoreQsos'], reason: 'the second chunk would queue in the engine, and a keystroke behind both');

    host.passes.complete();
    await first;
    await second;
    expect(host.started, ['scoring.scoreQsos', 'scoring.scoreQsos']);
  });

  test("the call being typed goes straight past a pass's waiting chunks", () async {
    unawaited(service.scoreQsos(scorerKey: 'core', args: _pass()));
    unawaited(service.scoreQsos(scorerKey: 'core', args: _pass()));
    await pumpEventQueue();

    final live = service.scoreQso(
      operation: _operation,
      qso: const {
        'their': {'call': 'K1ABC'},
        'band': '20m',
        'mode': 'CW',
      },
    );
    final lookup = service.lookupCall('K1ABC', qso: const {'band': '20m'}, operation: _operation, online: false);
    await pumpEventQueue();
    expect(host.started, containsAll(['scoring.scoreQso', 'lookupService.lookupCallInfo']), reason: 'neither waits for the pass');
    expect(host.started.where((call) => call == 'scoring.scoreQsos'), hasLength(1), reason: 'the second chunk still waits');
    host.passes.complete();
    await live;
    await lookup;
  });

  test("the spots board's scoring and lookups wait their turn behind a pass", () async {
    unawaited(service.scoreQsos(scorerKey: 'core', args: _pass()));
    final board = _board(service, background: true);
    final lookups = service.lookupCalls(
      [
        (call: 'DL1XYZ', qso: const <String, dynamic>{'band': '20m'}),
      ],
      operation: _operation,
      online: false,
      streakKey: 'test',
    );
    await pumpEventQueue();
    expect(host.started, ['scoring.scoreQsos']);

    host.passes.complete();
    await board;
    await lookups;
    expect(host.started, containsAll(['scoring.scoreCandidates', 'batch']));
  });

  test("an extension's own candidate scoring goes straight in, as a keystroke's does", () async {
    // ctx.scoreCandidates answers an assistant reacting to what is being
    // typed; behind the board's refresh it would answer seconds late.
    unawaited(service.scoreQsos(scorerKey: 'core', args: _pass()));
    await pumpEventQueue();

    final board = _board(service, background: false);
    await pumpEventQueue();
    expect(host.started, contains('scoring.scoreCandidates'));
    host.passes.complete();
    await board;
  });
}
