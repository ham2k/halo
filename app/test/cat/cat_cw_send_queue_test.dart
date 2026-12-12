// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';

void main() {
  group('sanitizeCwText', () {
    test('uppercases, and drops what neither keyer has a code for', () {
      // A prosign in angle brackets is the likeliest thing an operator types
      // that the radios' documented character sets do not include.
      expect(sanitizeCwText('cq de n0dev <ar>'), 'CQ DE N0DEV AR');
    });

    test('collapses whitespace and trims, so a gap is never keyed twice', () {
      expect(sanitizeCwText('  cq   cq \n de  '), 'CQ CQ DE');
    });

    test('keeps the punctuation both keyers accept', () {
      expect(sanitizeCwText('5nn? tu = k+'), '5NN? TU = K+');
    });
  });

  group('a driver alphabet', () {
    const extended = {...morseElements, '(': '-.--.', '|': ''};

    test('the shared alphabet still drops KN and EOT', () {
      expect(sanitizeCwText('e(|'), 'E');
      expect(sanitizeCwText('e(|', alphabet: extended), 'E(|');
    });

    test('KN is timed as one prosign, and a control character adds no time or gap', () {
      expect(cwDuration('E(', 20, alphabet: extended), const Duration(milliseconds: 1560));
      expect(cwDuration('E(|', 20, alphabet: extended), const Duration(milliseconds: 1560));
      expect(cwDuration('E|E', 20, alphabet: extended), cwDuration('EE', 20));
      expect(cwCharacterEnds('E(|E', 20, alphabet: extended), const [
        Duration(milliseconds: 60),
        Duration(milliseconds: 1140),
        Duration(milliseconds: 1140),
        Duration(milliseconds: 1380),
      ]);
    });
  });

  // Enter Sends Messages asks this before queueing, with the text it renders.
  // The queue keeps what its keyer adds (an Elecraft's KN) and drops what it
  // leaves out (its `@`), so a comparison of raw strings never matches and
  // the same message is queued twice.
  test('a message is held whatever its keyer kept of it', () {
    const progress = CwSendProgress(id: 1, text: 'CQ N0DEV (', characterEnds: [], pending: ['TU (', 'QSL N0DEVHAM2K.COM']);
    expect(progress.holds('cq  n0dev ('), isTrue);
    expect(progress.holds('tu ('), isTrue);
    expect(progress.holds('qsl n0dev@ham2k.com'), isTrue, reason: 'an Elecraft queue keeps no @');
    expect(progress.holds('CQ K1ABC'), isFalse);
  });

  group('splitCwText', () {
    test('cuts on word boundaries, never mid-word while a word fits', () {
      expect(splitCwText('CQ CQ CQ DE N0DEV N0DEV N0DEV K', 30), ['CQ CQ CQ DE N0DEV N0DEV N0DEV', 'K']);
    });

    test('a word longer than the chunk is cut where it must be', () {
      expect(splitCwText('ABCDEFGHIJ KL', 4), ['ABCD', 'EFGH', 'IJ', 'KL']);
    });

    test('nothing sendable yields no chunks, so an empty message keys nothing', () {
      expect(splitCwText('', 30), isEmpty);
    });
  });

  group('cwDuration', () {
    test('PARIS is the 50-unit word the WPM definition is built on', () {
      // 43 dits of elements and gaps plus the 7-dit word gap this
      // function always appends; at 20 WPM a dit is 60 ms.
      expect(cwDuration('PARIS', 20), const Duration(milliseconds: 3000));
      expect(cwDuration('PARIS', 40), const Duration(milliseconds: 1500));
    });

    test('a space is a seven-dit gap, replacing the three-dit character gap', () {
      // E E: 1 + 3 + 1 = 5 dits, +7 trailing = 12. E<space>E: 1 + 7 + 1 = 9,
      // +7 = 16.
      expect(cwDuration('EE', 20), const Duration(milliseconds: 720));
      expect(cwDuration('E E', 20), const Duration(milliseconds: 960));
    });
  });

  group('cwCharacterEnds', () {
    test('each character ends when its last element does, gaps charged to what follows', () {
      // E (1 dit), then a 3-dit gap, then T (3 dits): E ends at 1, T at 7.
      expect(cwCharacterEnds('ET', 20), [const Duration(milliseconds: 60), const Duration(milliseconds: 420)]);
      // A space is the 7-dit word gap, and the next character pays no
      // character gap on top of it.
      expect(cwCharacterEnds('E E', 20), [const Duration(milliseconds: 60), const Duration(milliseconds: 480), const Duration(milliseconds: 540)]);
    });

    test('the last end is the message\'s length without the trailing word gap', () {
      // PARIS is 43 dits of elements and gaps; cwDuration adds the 7-dit
      // trailing gap the pacing needs, a progress bar should not.
      expect(cwCharacterEnds('PARIS', 20).last, const Duration(milliseconds: 2580));
      expect(cwDuration('PARIS', 20) - cwCharacterEnds('PARIS', 20).last, const Duration(milliseconds: 420));
    });

    test('sentAt counts the characters finished by then', () {
      final progress = CwSendProgress(id: 1, text: 'ET', characterEnds: cwCharacterEnds('ET', 20));
      expect(progress.sentAt(Duration.zero), 0);
      expect(progress.sentAt(const Duration(milliseconds: 60)), 1);
      expect(progress.sentAt(const Duration(milliseconds: 419)), 1);
      expect(progress.sentAt(const Duration(seconds: 1)), 2);
      expect(progress.total, const Duration(milliseconds: 420));
    });
  });

  group('CwSendQueue progress', () {
    test('reports each message as it starts, and null once the queue is silent', () {
      fakeAsync((async) {
        final reports = <CwSendProgress?>[];
        final queue = CwSendQueue(maxChunkLength: 30, send: (_) {}, speedWpm: () => 20, onProgress: reports.add);

        queue.enqueue('cq test');
        queue.enqueue('k');
        // The second is shown behind the first the moment it is pressed —
        // as a re-report of the first (same id, so nothing restarts), not as
        // its own start.
        expect(reports.map((r) => r?.text), ['CQ TEST', 'CQ TEST']);
        expect(reports.map((r) => r?.id), [1, 1]);
        expect(reports.first!.pending, isEmpty);
        expect(reports.last!.pending, ['K']);
        expect(reports.last!.characterEnds, cwCharacterEnds('CQ TEST', 20));

        async.elapse(cwDuration('CQ TEST', 20));
        expect(reports.map((r) => r?.text), ['CQ TEST', 'CQ TEST', 'K'], reason: 'the next replaces, no null between');
        expect(reports.last!.id, 2);
        expect(reports.last!.pending, isEmpty);

        async.flushTimers();
        expect(reports.map((r) => r?.text), ['CQ TEST', 'CQ TEST', 'K', null]);
      });
    });

    // The trap: a message reported before its first chunk's timer runs, so a
    // listener the report wakes reads the queue as idle — a transmit pill
    // that never lights for a message whose start is its only report.
    test('a listener woken by a message starting finds the queue sending', () {
      fakeAsync((async) {
        late final CwSendQueue queue;
        final sendingAtReport = <bool>[];
        queue = CwSendQueue(maxChunkLength: 30, send: (_) {}, speedWpm: () => 20, onProgress: (p) => sendingAtReport.add(p != null && queue.sending));

        queue.enqueue('cq');
        queue.enqueue('k');
        async.elapse(cwDuration('CQ', 20));
        expect(sendingAtReport, [true, true, true], reason: 'the first start, the re-report for K behind it, and K starting');
        async.flushTimers();
      });
    });

    test('a message split into chunks is reported ONCE, as a whole', () {
      fakeAsync((async) {
        final reports = <CwSendProgress?>[];
        final queue = CwSendQueue(maxChunkLength: 5, send: (_) {}, speedWpm: () => 20, onProgress: reports.add);

        queue.enqueue('EEE EEE');
        async.flushTimers();
        expect(reports.map((r) => r?.text), ['EEE EEE', null]);
      });
    });

    test('dropPending removes one waiting message and re-reports the rest', () {
      fakeAsync((async) {
        final reports = <CwSendProgress?>[];
        final queue = CwSendQueue(maxChunkLength: 30, send: (_) {}, speedWpm: () => 20, onProgress: reports.add);
        queue.enqueue('CQ');
        queue.enqueue('5NN');
        queue.enqueue('TU');
        expect(reports.last!.pending, ['5NN', 'TU']);

        expect(reports.last!.pendingIds, [2, 3]);
        queue.dropPending(2);
        expect(reports.last!.pending, ['TU']);
        expect(reports.last!.id, 1, reason: 'the message keying is untouched');
        final count = reports.length;
        queue.dropPending(2);
        expect(reports.length, count, reason: 'an id no longer waiting drops nothing, and says nothing');

        async.flushTimers();
        expect(reports.map((r) => r?.text), ['CQ', 'CQ', 'CQ', 'CQ', 'TU', null], reason: '5NN never went out');
      });
    });

    test('dropAllPending keeps the chunk on the radio in the report — for a keyer nothing can interrupt', () {
      fakeAsync((async) {
        final reports = <CwSendProgress?>[];
        final sent = <String>[];
        final chunked = CwSendQueue(maxChunkLength: 5, send: sent.add, speedWpm: () => 20, onProgress: reports.add);
        chunked.enqueue('EEE EEE EEE');
        chunked.enqueue('TU');
        chunked.dropAllPending();
        expect(reports.last!.text, 'EEE EEE EEE', reason: 'its first chunk is still going out on the radio');
        expect(reports.last!.pending, isEmpty);
        expect(chunked.sending, isTrue);
        async.flushTimers();
        expect(sent, ['EEE'], reason: 'the rest of the message is not written behind the playing chunk');
        expect(reports.last, isNull);
        expect(chunked.sending, isFalse);
      });
    });

    test('clear reports silence, and nothing sendable reports nothing at all', () {
      fakeAsync((async) {
        final reports = <CwSendProgress?>[];
        final queue = CwSendQueue(maxChunkLength: 30, send: (_) {}, speedWpm: () => 20, onProgress: reports.add);

        queue.enqueue('<>');
        expect(reports, isEmpty);
        queue.clear();
        expect(reports, isEmpty, reason: 'nothing was sending, so nothing stopped');

        queue.enqueue('CQ');
        queue.clear();
        expect(reports.map((r) => r?.text), ['CQ', null]);
      });
    });
  });

  group('CwSendQueue', () {
    test('sends what fits now and the rest only once the first chunk has keyed', () {
      fakeAsync((async) {
        final sent = <String>[];
        final queue = CwSendQueue(maxChunkLength: 5, send: sent.add, speedWpm: () => 20);

        queue.enqueue('EEE EEE');

        expect(sent, ['EEE']);
        expect(queue.sending, isTrue);
        // EEE = 1+3+1+3+1 = 9 dits, +7 = 16 dits = 960 ms at 20 WPM. The
        // trap is sending the second chunk early — the radio NAKs it.
        async.elapse(const Duration(milliseconds: 900));
        expect(sent, ['EEE']);
        async.elapse(const Duration(milliseconds: 100));
        expect(sent, ['EEE', 'EEE']);
        expect(queue.sending, isTrue, reason: 'the second chunk is keying now');

        async.elapse(const Duration(seconds: 1));
        expect(queue.sending, isFalse);
      });
    });

    test('a message queued while one is going out waits its turn', () {
      fakeAsync((async) {
        final sent = <String>[];
        final queue = CwSendQueue(maxChunkLength: 10, send: sent.add, speedWpm: () => 20);

        queue.enqueue('E');
        queue.enqueue('T');
        expect(sent, ['E'], reason: 'T is behind E, not on top of it');

        async.elapse(const Duration(seconds: 1));
        expect(sent, ['E', 'T']);
        async.flushTimers();
      });
    });

    test('paces at the default speed until the radio has said otherwise', () {
      fakeAsync((async) {
        final sent = <String>[];
        final queue = CwSendQueue(maxChunkLength: 3, send: sent.add, speedWpm: () => null);

        queue.enqueue('EEE EEE');
        expect(cwDuration('EEE', defaultCwSpeedWpm), const Duration(milliseconds: 960));
        async.elapse(const Duration(milliseconds: 959));
        expect(sent, hasLength(1));
        async.elapse(const Duration(milliseconds: 1));
        expect(sent, hasLength(2));
        async.flushTimers();
      });
    });

    test('clear drops what is still waiting and stops claiming to send', () {
      fakeAsync((async) {
        final sent = <String>[];
        final queue = CwSendQueue(maxChunkLength: 3, send: sent.add, speedWpm: () => 20);

        queue.enqueue('EEE EEE EEE');
        queue.clear();
        expect(queue.sending, isFalse);

        async.elapse(const Duration(seconds: 10));
        expect(sent, ['EEE'], reason: 'the chunks behind the first never go out');
      });
    });
  });

  group('CwSendQueue paddle break-in', () {
    // Two chunks of 24: the first about 12 s at 20 WPM. Without the watch,
    // a paddle cutting the first off leaves the radio silent until the
    // second goes out on the queue's timer — the rest of the CQ, keyed over
    // the operator who took the radio.
    const cq = 'CQ CQ CQ DE N0DEV N0DEV N0DEV N0DEV K';
    // Two word gaps at 20 WPM, on top of the grace.
    final judged = cwBreakInGrace + const Duration(milliseconds: 840);

    ({List<String> sent, CwSendQueue queue, List<int> brokenIn}) harness({int? Function()? speed, bool reportsEveryChange = false, void Function()? onStart}) {
      final sent = <String>[];
      final brokenIn = <int>[];
      late final CwSendQueue queue;
      queue = CwSendQueue(
        maxChunkLength: 24,
        send: sent.add,
        speedWpm: speed ?? () => 20,
        onBrokenIn: () {
          brokenIn.add(1);
          queue.clear();
        },
        reportsEveryChange: reportsEveryChange,
        onStart: onStart,
      );
      return (sent: sent, queue: queue, brokenIn: brokenIn);
    }

    // The radio answering a status poll every [every], unkeyed, for [length].
    void unkeyedFor(FakeAsync async, CwSendQueue queue, Duration length, {Duration every = const Duration(milliseconds: 200)}) {
      for (var at = Duration.zero; at <= length; at += every) {
        queue.radioTransmitting(false);
        async.elapse(every);
      }
    }

    test('a radio that keyed and then fell silent mid-message stops the rest going out', () {
      fakeAsync((async) {
        final h = harness();
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 2));
        unkeyedFor(async, h.queue, judged);

        expect(h.brokenIn, hasLength(1));
        expect(h.queue.sending, isFalse, reason: 'the progress line stops with the radio');
        async.elapse(const Duration(seconds: 30));
        expect(h.sent, hasLength(1));
      });
    });

    test('unkeyed spells shorter than the grace — word gaps, chunk handoffs — are not a break-in', () {
      fakeAsync((async) {
        final h = harness();
        h.queue.enqueue(cq);
        for (var i = 0; i < 20; i++) {
          h.queue.radioTransmitting(true);
          async.elapse(const Duration(milliseconds: 200));
          unkeyedFor(async, h.queue, judged - const Duration(milliseconds: 400));
        }
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
        expect(h.sent, hasLength(2));
      });
    });

    // Full break-in drops some radios' transmit flag between elements, and a
    // slow status poll can land in a few of those gaps running.
    test('a few unkeyed reports, however far apart, are not a break-in', () {
      fakeAsync((async) {
        final h = harness();
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 1));
        unkeyedFor(async, h.queue, const Duration(seconds: 3), every: const Duration(seconds: 1));
        expect(h.brokenIn, isEmpty, reason: 'four reports span the time, but four gaps are a key-down\'s worth');

        unkeyedFor(async, h.queue, const Duration(seconds: 3), every: const Duration(seconds: 1));
        expect(h.brokenIn, hasLength(1), reason: 'eight in a row, still inside the chunk');
      });
    });

    // A remote K4 is told each TX and RX once, as it happens, and polls
    // nothing: held to a count of reports, its paddle would never be seen.
    test('a source that reports every change needs only the one unkeyed report', () {
      fakeAsync((async) {
        final h = harness(reportsEveryChange: true);
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 2));
        h.queue.radioTransmitting(false);
        async.elapse(judged + const Duration(milliseconds: 100));

        expect(h.brokenIn, hasLength(1));
        expect(h.sent, hasLength(1));
      });
    });

    test('a source that reports every change keying again in the grace is no break-in', () {
      fakeAsync((async) {
        final h = harness(reportsEveryChange: true);
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 2));
        h.queue.radioTransmitting(false);
        async.elapse(judged - const Duration(milliseconds: 500));
        h.queue.radioTransmitting(true);
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
        expect(h.sent, hasLength(2));
      });
    });

    // The speed is read at connect, and a knob turned since then is news only
    // when asked for: the session asks as each message starts, and the
    // answer is what keeps the watch off a chunk paced at the old speed.
    test('a message starting on a silent queue asks for the speed, one queued behind it does not', () {
      fakeAsync((async) {
        var asked = 0;
        final h = harness(onStart: () => asked++);
        h.queue.enqueue(cq);
        h.queue.enqueue('TU');
        expect(asked, 1);

        async.flushTimers();
        h.queue.enqueue('CQ');
        expect(asked, 2);
      });
    });

    // Turned up mid-chunk, the radio finishes the chunk seconds before the
    // timer set at the old speed, and stands unkeyed waiting for the next.
    test('a speed changed since the chunk was paced is not judged', () {
      fakeAsync((async) {
        var wpm = 20;
        final h = harness(speed: () => wpm);
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 1));
        wpm = 28;
        async.elapse(const Duration(seconds: 6));
        unkeyedFor(async, h.queue, const Duration(seconds: 4));
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
        expect(h.sent, hasLength(2), reason: 'the rest of the CQ goes out when its timer says');
      });
    });

    // Break-in off keys only the sidetone, and some radios never say: a
    // radio that never reported keying this message proves nothing by
    // standing unkeyed.
    test('a radio never seen keyed is never judged broken in', () {
      fakeAsync((async) {
        final h = harness();
        h.queue.enqueue(cq);
        unkeyedFor(async, h.queue, const Duration(seconds: 5));
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
        expect(h.sent, hasLength(2));
      });
    });

    // With nothing left to write the radio's own stop is the whole story,
    // and a pacing estimate running past the radio's real end must not be
    // taken for a paddle — the listener's stop would also end a repeat.
    test('the last chunk ending early is not a break-in', () {
      fakeAsync((async) {
        final h = harness();
        h.queue.enqueue('CQ DE N0DEV K');
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(milliseconds: 500));
        unkeyedFor(async, h.queue, const Duration(seconds: 5));
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
      });
    });

    // At the default speed, a radio set faster finishes each chunk early
    // and idles until the next — seconds, on a long chunk.
    test('is not judged while the radio has not stated its speed', () {
      fakeAsync((async) {
        final h = harness(speed: () => null);
        h.queue.enqueue(cq);
        h.queue.radioTransmitting(true);
        async.elapse(const Duration(seconds: 2));
        unkeyedFor(async, h.queue, const Duration(seconds: 5));
        async.flushTimers();

        expect(h.brokenIn, isEmpty);
        expect(h.sent, hasLength(2));
      });
    });
  });
}
