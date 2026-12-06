// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The engine runs one call at a time, in the order calls reach it. Sent as
// they arise, a pass's chunks and the spots board's scoring queue up in it,
// and a keystroke's lookup reaches it behind all of them. The background lane
// lets one such call into the engine at a time. The traps: two in at once,
// which puts the keystroke behind both; a failed call that stops the lane for
// good; a call that never settles holding every later one, or the wait for it
// letting every call queued behind it in at once; and a runtime's stuck call
// holding up the runtime that replaced it.

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

class _StubHost implements ExtensionHost {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('a background call reaches the engine only once the one before it has settled', () async {
    final host = _StubHost();
    final started = <String>[];
    final first = Completer<String>();
    final second = Completer<String>();

    final a = host.inBackground(() {
      started.add('a');
      return first.future;
    });
    final b = host.inBackground(() {
      started.add('b');
      return second.future;
    });
    await pumpEventQueue();
    expect(started, ['a'], reason: 'b would put a keystroke behind both');

    first.complete('A');
    expect(await a, 'A');
    await pumpEventQueue();
    expect(started, ['a', 'b']);
    second.complete('B');
    expect(await b, 'B');
  });

  test('a failed background call lets the next one go, and its caller hears of the failure', () async {
    final host = _StubHost();
    final failing = host.inBackground<void>(() async => throw ExtensionHostException('scorer threw'));
    final next = host.inBackground(() async => 'ran');

    await expectLater(failing, throwsA(isA<ExtensionHostException>()));
    expect(await next, 'ran');
  });

  test('a call that never settles holds the lane only so long', () {
    fakeAsync((async) {
      final host = _StubHost();
      unawaited(host.inBackground(() => Completer<void>().future));
      var ran = false;
      unawaited(host.inBackground(() async => ran = true));

      async.elapse(kBackgroundLaneWait - const Duration(milliseconds: 1));
      expect(ran, isFalse);
      async.elapse(const Duration(milliseconds: 1));
      expect(ran, isTrue, reason: 'held for good, the lane would stop every pass and board refresh after it');
    });
  });

  test('the wait counts from when the call ahead began, not from when the one behind was queued', () {
    // Counted from the queue, every call behind one that runs long would
    // reach the engine together, and a keystroke would wait behind them all.
    fakeAsync((async) {
      final host = _StubHost();
      const first = Duration(seconds: 10);
      unawaited(host.inBackground(() => Future<void>.delayed(first)));
      unawaited(host.inBackground(() => Completer<void>().future));
      var ran = false;
      unawaited(host.inBackground(() async => ran = true));

      async.elapse(first + kBackgroundLaneWait - const Duration(milliseconds: 1));
      expect(ran, isFalse, reason: 'the stuck call began only once the first had run');
      async.elapse(const Duration(milliseconds: 1));
      expect(ran, isTrue);
    });
  });

  test("each runtime has a lane of its own: a replaced one's stuck call holds up none of its successor's", () async {
    final replaced = _StubHost();
    unawaited(replaced.inBackground(() => Completer<void>().future));

    var ran = false;
    unawaited(_StubHost().inBackground(() async => ran = true));
    await pumpEventQueue();
    expect(ran, isTrue, reason: 'not after the wait a stuck lane is given');
  });
}
