// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

import '../support/fake_clock.dart';
import '../support/wait_for.dart';

void main() {
  // A test that fails on the fake clock is read by its error. A second,
  // unrelated one from the helper itself ("The error handler of Future.then
  // must return a value…") sits on top of it and sends the reader after the
  // helper instead of the test.
  test('a body that fails on the fake clock is reported by its own error alone', () {
    Object? thrown;
    final stray = <Object>[];
    runZonedGuarded(() {
      try {
        runOnFakeClock((async) async {
          await Future<void>.delayed(const Duration(seconds: 1));
          throw StateError('the body failed');
        });
      } catch (e) {
        thrown = e;
      }
    }, (error, _) => stray.add(error));
    expect(thrown, isA<StateError>().having((e) => e.message, 'message', 'the body failed'));
    expect(stray, isEmpty);
  });
  group('runOnFakeTimers', () {
    test('the app clock moves with the timers', () async {
      late Duration waited;
      await runOnFakeTimers(() async {
        final from = realNowUtc();
        await Future<void>.delayed(const Duration(seconds: 10));
        waited = realNowUtc().difference(from);
      });
      expect(waited, const Duration(seconds: 10));
    });

    // Both hang on `runOnFakeClock`, whose steps never let the real event loop run.
    test('a cancelled subscription and a drift stream both answer', () async {
      await runOnFakeTimers(() async {
        final events = StreamController<int>.broadcast();
        await events.stream.listen((_) {}).cancel();
        final db = HaLoDatabase(NativeDatabase.memory());
        expect(await SharedOperationsRepository(db).watchShared().first, isEmpty);
        await db.close();
      });
    });

    // With a fake microtask queue beside the real one, what continues on the
    // real one runs first, and a test sees an order the app never does.
    test('microtasks run in the order they were scheduled, whichever future they came from', () async {
      final order = <String>[];
      await runOnFakeTimers(() async {
        final events = StreamController<int>.broadcast();
        await events.stream.listen((_) {}).cancel();
        scheduleMicrotask(() => order.add('scheduled first'));
        await events.stream.listen((_) {}).cancel();
        order.add('scheduled second');
      });
      expect(order, ['scheduled first', 'scheduled second']);
    });

    test('a periodic timer the body leaves running fails the test', () async {
      await expectLater(
        runOnFakeTimers(() async => Timer.periodic(const Duration(seconds: 1), (_) {})),
        throwsA(isA<TestFailure>().having((e) => e.message, 'message', contains('still running at the end'))),
      );
    });

    test('a body that fails is reported by its own error, and the app clock goes back', () async {
      await expectLater(
        runOnFakeTimers(() async {
          await Future<void>.delayed(const Duration(seconds: 1));
          throw StateError('the body failed');
        }),
        throwsA(isA<StateError>().having((e) => e.message, 'message', 'the body failed')),
      );
      expect(AppClock.followZoneClock, isFalse);
    });
  });
  // Each on the clock that would hang it: read from the system clock alone, a
  // limit takes real seconds on fake timers; read from package:clock, it never
  // comes inside `runAsync`, where that clock stands still.
  group('waitFor ends at its limit and names what it waited for', () {
    final timesOut = throwsA(isA<TestFailure>().having((e) => e.message, 'message', 'timed out waiting for: a train'));

    test('on fake timers', () async {
      late Duration waited;
      await runOnFakeTimers(() async {
        final from = realNowUtc();
        await expectLater(waitFor('a train', () => false, timeout: const Duration(seconds: 5)), timesOut);
        waited = realNowUtc().difference(from);
      });
      expect(waited.inSeconds, 5);
    });

    testWidgets('inside runAsync', (tester) async {
      await tester.runAsync(() => expectLater(waitFor('a train', () => false, timeout: const Duration(milliseconds: 50)), timesOut));
    });
  });
}
