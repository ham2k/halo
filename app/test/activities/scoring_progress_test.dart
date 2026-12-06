// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A full rescore of a long log keeps the dupe and score marks behind for as
// long as it runs, and the status bar says so while it does. The traps run
// both ways: a pass that is over in a moment must not flash a bar at every
// edit, and one that runs for a minute must not leave the operator
// wondering why the marks are missing.

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_scoring.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/scoring_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_clock.dart';
import '../support/fake_extension_host.dart' show scoredUuids;

class _StubHost implements ExtensionHost {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// A runtime whose every scoring call takes [callTakes], and that notes what
/// [seen] reads as each call ends.
class _SlowExtensions extends ExtensionService {
  Duration callTakes = Duration.zero;
  Object? Function()? seen;
  final List<Object?> seenAtCallEnds = [];

  final ExtensionHost _host = _StubHost();

  @override
  ExtensionHost? get host => _host;

  @override
  Future<Map<String, dynamic>> getScoringScopes() async => const {'core': 'always'};

  @override
  Future<Map<String, dynamic>?> scoreQsos({required String scorerKey, required Map<String, dynamic> args, Duration timeout = kScoreQsosTimeout}) async {
    await Future<void>.delayed(callTakes);
    seenAtCallEnds.add(seen?.call());
    final sent = scoredUuids(args);
    return {
      'qsoScores': {
        for (final uuid in sent) uuid: {'value': 1},
      },
      'daySections': const <Map<String, dynamic>>[],
      'operationSummary': const <String, dynamic>{},
      'scoresheet': const <String, dynamic>{},
      'scoresheetDay': 100,
    };
  }

  @override
  Future<void> start() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late OperationsRepository operations;
  late QsosRepository qsos;
  late StatusBarService bar;
  late _SlowExtensions extensions;
  late ScoringService scoring;

  /// Built inside the fake clock's zone, so the progress timer runs on it.
  Future<Operation> setUpWith(int count) async {
    final db = HaLoDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    SharedPreferences.setMockInitialValues({});
    bar = StatusBarService(await SharedPreferences.getInstance());
    extensions = _SlowExtensions();
    scoring = ScoringService(extensions: extensions, qsos: qsos, operations: operations, statusBar: bar, rescoreChunkSize: 2);
    final created = await operations.create(stationCall: 'N0DEV');
    for (var i = 0; i < count; i++) {
      await qsos.add(created.uuid, {
        'their': {'call': 'W1AW/$i'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': DateTime.utc(2026, 7, 15, 12, i).millisecondsSinceEpoch,
      });
    }
    extensions.seen = () => bar.itemForKey('operation:scoring:${created.uuid}')?.progressValue ?? bar.itemForKey('operation:scoring:${created.uuid}');
    return (await operations.get(created.uuid))!;
  }

  test(
    'a pass that runs past three seconds shows "Scoring QSOs", filling as its chunks land, until it ends',
    () => runOnFakeClock((_) async {
      final operation = await setUpWith(5);
      extensions.callTakes = const Duration(seconds: 2);

      await scoring.rescoreOperation(operation);

      // Calls end at 2 s, 4 s and 6 s, each before its own chunk counts:
      // nothing before the third second, then two of five contacts folded,
      // then four.
      expect(extensions.seenAtCallEnds, [null, 0.4, 0.8]);
      expect(bar.itemForKey('operation:scoring:${operation.uuid}'), isNull, reason: 'the pass has ended');
    }),
  );

  // A device that has timed one long pass knows the next will be long too,
  // and says so when it starts rather than three seconds in.
  test(
    'a pass the last one predicts will run long shows from its start',
    () => runOnFakeClock((_) async {
      final operation = await setUpWith(5);
      extensions.callTakes = const Duration(seconds: 2);
      await scoring.rescoreOperation(operation);
      extensions.seenAtCallEnds.clear();

      await scoring.rescoreOperation(operation, full: true);
      expect(extensions.seenAtCallEnds.first, isNotNull, reason: 'shown before the first call ended, two seconds in');
    }),
  );

  test(
    'a pass over in a moment never shows',
    () => runOnFakeClock((_) async {
      final operation = await setUpWith(5);
      var posts = 0;
      bar.addListener(() => posts++);

      await scoring.rescoreOperation(operation);
      await Future<void>.delayed(kScoringProgressAfter * 2);

      expect(extensions.seenAtCallEnds, [null, null, null]);
      expect(posts, 0);
    }),
  );
}
