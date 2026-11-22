// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An auto-respot goes out on the public clusters on its own: the FYI area
// says so 15 s ahead and counts the last 5, in time for the operator to stop
// it. On the fake clock, since the count is all timing.

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/fyi_service.dart';
import 'package:ham2k_logger/views/operation/respot_countdown.dart';

import '../support/fake_clock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('15 s ahead, then 5, 4, 3, 2, 1, and gone as the respot goes out', () {
    followFakeClock();
    fakeAsync((async) {
      final fyi = FyiService();
      final countdown = RespotCountdown(fyi);
      String? said() => fyi.messages.where((m) => m.key == RespotCountdown.keyFor('A')).firstOrNull?.text;

      countdown.due('A', realNowMillis() + const Duration(minutes: 10).inMilliseconds);
      async.elapse(const Duration(minutes: 9, seconds: 44));
      expect(said(), isNull, reason: 'nothing to say a minute out, or 16 s out');
      async.elapse(const Duration(seconds: 1));
      expect(said(), 'Respotting in 15 s');
      async.elapse(const Duration(seconds: 9));
      expect(said(), 'Respotting in 15 s', reason: 'one line until the count begins, not one a second');
      final counted = <String?>[];
      for (var i = 0; i < 5; i++) {
        async.elapse(const Duration(seconds: 1));
        counted.add(said());
      }
      expect(counted, ['Respotting in 5 s', 'Respotting in 4 s', 'Respotting in 3 s', 'Respotting in 2 s', 'Respotting in 1 s']);
      async.elapse(const Duration(seconds: 1));
      expect(said(), isNull);
    });
  });

  test('a respot stopped or re-timed takes its count down at once', () {
    followFakeClock();
    fakeAsync((async) {
      final fyi = FyiService();
      final countdown = RespotCountdown(fyi);
      countdown.due('B', realNowMillis() + 10000);
      async.elapse(Duration.zero);
      expect(fyi.messages.single.radio, 'B', reason: "the set's own area");
      countdown.due('B', null);
      expect(fyi.messages, isEmpty);
      async.elapse(const Duration(seconds: 20));
      expect(fyi.messages, isEmpty, reason: 'no timer left behind to post again');
    });
  });
}
