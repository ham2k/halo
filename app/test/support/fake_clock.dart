// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A test on one fake clock (docs/design/time.md §7): a driver for an async
// body, and the follow for a test that pumps or elapses its own.

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

/// Puts the current test on the fake clock: every app-clock read, real or
/// travelled, follows the one `elapse` and `pump(duration)` advance, until
/// the test ends.
///
/// The way back is registered as teardowns of the test this is called from —
/// its body or its `setUp` — so no site restores the follow by hand or
/// forgets the clock: the follow goes back to what it was, and the app clock
/// is `reset`. `reset`, never a cancelling delta: deltas are cumulative, so a
/// zero one is a no-op that reads like a reset and leaves this process-wide
/// singleton three days out for every test after it. Never alongside
/// `tester.runAsync`, whose body reads the wall clock.
void followFakeClock() {
  final followed = AppClock.followZoneClock;
  AppClock.followZoneClock = true;
  addTearDown(() => AppClock.followZoneClock = followed);
  addTearDown(AppClock.instance.reset);
}

/// Runs [body] inside `fakeAsync` with the app clock following the fake one,
/// stepping that clock a millisecond at a time until [body] finishes. The
/// body awaits timers, in-memory database work and its own `Future.delayed`
/// waits as it would on the real clock, and each lands exactly.
///
/// Only for a body whose async work all happens in this isolate: real I/O
/// cannot progress while the steps run, so a body waiting on a socket or a
/// background isolate runs into [limit] instead.
void runOnFakeClock(Future<void> Function(FakeAsync async) body, {Duration limit = const Duration(minutes: 10)}) {
  final followed = AppClock.followZoneClock;
  AppClock.followZoneClock = true;
  try {
    fakeAsync((async) {
      var done = false;
      Object? error;
      StackTrace? stack;
      // Both handlers return nothing: `(_) => done = true` would make this a
      // Future<bool>, and the error handler's null is then an error of its
      // own, reported on top of the body's.
      body(async).then<void>(
        (_) {
          done = true;
        },
        onError: (Object e, StackTrace s) {
          error = e;
          stack = s;
          done = true;
        },
      );
      while (!done) {
        if (async.elapsed > limit) throw StateError('still running after $limit of fake time');
        async.elapse(const Duration(milliseconds: 1));
      }
      if (error != null) Error.throwWithStackTrace(error!, stack!);
    });
  } finally {
    AppClock.followZoneClock = followed;
  }
}

/// Runs [body] with its timers and the app clock on fake time, and everything
/// else on the real event loop, which gets a turn after every millisecond
/// stepped. For a body [runOnFakeClock] hangs on: one that awaits
/// `subscription.cancel()`, whose shared done future completes only on the
/// real microtask queue, or a drift stream. The test returns this future.
///
/// Microtasks stay on that one real queue, in the order they were scheduled.
/// With a fake queue beside it, what waits on the real one overtakes what was
/// scheduled first: a link reports itself closed before the last message sent
/// down it arrives.
///
/// What the body uses is made inside it: a timer started in a `setUp` is a
/// real one. It is disposed of inside it too, and a periodic timer still
/// running at the end fails the test: nothing steps it from there on, so what
/// was not stopped would go unseen. Real I/O has no place here, as no fake
/// time waits for it.
Future<void> runOnFakeTimers(Future<void> Function() body, {Duration limit = const Duration(minutes: 2)}) async {
  final followed = AppClock.followZoneClock;
  AppClock.followZoneClock = true;
  try {
    final real = Zone.current;
    final async = FakeAsync();
    var done = false;
    Object? error;
    StackTrace? stack;
    // Not awaited: it completes only as the loop below steps the clock.
    unawaited(
      async.run(
        (_) => runZoned(
          () => body().then<void>(
            (_) {
              done = true;
            },
            onError: (Object e, StackTrace s) {
              error = e;
              stack = s;
              done = true;
            },
          ),
          zoneSpecification: ZoneSpecification(scheduleMicrotask: (_, _, zone, task) => real.scheduleMicrotask(zone.bindCallbackGuarded(task))),
        ),
      ),
    );
    while (!done) {
      if (async.elapsed > limit) throw StateError('still running after $limit of fake time');
      async.elapse(const Duration(milliseconds: 1));
      await Future<void>.delayed(Duration.zero);
    }
    if (error != null) Error.throwWithStackTrace(error!, stack!);
    if (async.periodicTimerCount > 0) {
      fail('still running at the end:\n${async.pendingTimers.where((timer) => timer.isPeriodic).map((timer) => timer.debugString).join('\n')}');
    }
  } finally {
    AppClock.followZoneClock = followed;
  }
}
