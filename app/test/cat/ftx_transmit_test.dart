import 'dart:async';
import 'dart:io' show FileSystemException;
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart';
import 'package:ham2k_logger/services/modem/ftx_transmit.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';

import '../support/error_reporting_fakes.dart';
import '../support/fake_clock.dart';

/// A keyer that plays nothing: it notes when each message would key, and
/// the test says how it ends.
class _Player implements MadeMessagePlayer {
  final keyed = <int>[];
  void Function(bool sent)? done;
  bool stopped = false;

  @override
  Duration get lead => const Duration(milliseconds: 250);

  @override
  ComputerVoiceProblem? problem;

  @override
  void playMade(String path, {required void Function(bool sent) done}) {
    keyed.add(realNowMillis());
    this.done = done;
  }

  @override
  void stopVoice() {
    stopped = true;
    final done = this.done;
    this.done = null;
    done?.call(false);
  }

  void finish([bool sent = true]) {
    final done = this.done;
    this.done = null;
    done?.call(sent);
  }
}

const _slotMs = 15000;

void main() {
  late _Player player;
  late List<String> made;
  late FtxTransmitter tx;
  MadeMessagePlayer? keyer;
  var writeFails = false;
  var siblings = <FtxTransmitter>[];
  var dataOff = false;

  void build() {
    player = _Player();
    keyer = player;
    made = [];
    writeFails = false;
    siblings = [];
    dataOff = false;
    tx = FtxTransmitter(
      DecoderKind.ft8,
      player: () => keyer,
      dataOff: () => dataOff,
      siblings: () => siblings,
      writeAudio: (_) => writeFails ? throw const FileSystemException('disk full') : 'message.wav',
      synthesize: (kind, message, audioHz) {
        if (message.contains('BAD')) throw HaloAudioException('not a message');
        made.add(message);
        return Float32List(4);
      },
    );
  }

  /// Steps to [ms] into slot [slot].
  void at(FakeAsync async, int slot, int ms) => async.elapse(Duration(milliseconds: slot * _slotMs + ms - realNowMillis()));

  /// A slot index well clear of the epoch, and even, so parity is plain.
  int firstSlot() => realNowMillis() ~/ _slotMs + 4 & ~1;

  test('a message goes in the slot asked for, keyed so its audio starts half a second in', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      var sent = false;
      FtxTransmitProblem? problem = FtxTransmitProblem.stopped;
      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 0).then((value) => (sent, problem) = (true, value)));
      expect(tx.dueSlot, s + 2, reason: 'the next first slot, not the second one coming');
      at(async, s + 2, 300);
      expect(player.keyed, [(s + 2) * _slotMs + 250], reason: 'keyed its lead ahead of half a second in');
      expect(made, ['CQ N0DEV FN42']);
      player.finish();
      async.flushMicrotasks();
      expect((sent, problem, tx.busy), (true, null, false), reason: 'it went out, and the radio is free');
      tx.dispose();
    });
  });

  // A reply is asked for once the slot it answers is read, a moment into
  // its own: sent in the next of its slots instead, it would answer two
  // slots late and the other station would have moved on.
  test('a message asked for late in its slot still goes in it, up to a second late', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s + 1, 1200);
      unawaited(tx.sendOnce('K1ABC N0DEV R-07', parity: 1));
      expect(tx.dueSlot, s + 1, reason: 'still time in this slot');
      async.elapse(Duration.zero);
      expect(player.keyed, [(s + 1) * _slotMs + 1200], reason: 'keyed at once');
      player.finish();
      at(async, s + 3, 1400);
      unawaited(tx.sendOnce('K1ABC N0DEV RR73', parity: 1));
      expect(tx.dueSlot, s + 5, reason: 'past the late limit: the next slot of its parity');
      tx.dispose();
    });
  });

  test('stopping one on the air stops the keyer, and one waiting never keys', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      FtxTransmitProblem? waiting;
      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 1).then((value) => waiting = value));
      expect(tx.stop(), isTrue, reason: 'Escape hears it had something to stop');
      async.flushMicrotasks();
      at(async, s + 2, 0);
      expect(waiting, FtxTransmitProblem.stopped);
      expect(player.keyed, isEmpty);
      expect(tx.stop(), isFalse);
      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 1));
      at(async, s + 3, 1300);
      expect(tx.sending, isTrue);
      tx.stop();
      expect((player.stopped, tx.sending, tx.busy), (true, false, false));
      tx.dispose();
    });
  });

  // A QSO spends most of its time between our messages. Escape then has
  // a QSO to stop all the same, and answering false would let the same
  // press also back out of the logging fields, or pop the operation on a
  // tablet's Back.
  test('Escape between the messages of an exchange has it to stop, once, and not long after it ended', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 0));
      at(async, s + 2, 600);
      player.finish();
      async.flushMicrotasks();
      at(async, s + 3, 14000);
      expect(tx.stop(), isTrue, reason: 'their reply is still being read: the QSO runs');
      expect(tx.stop(), isFalse, reason: 'the next Escape is the fields\' own');

      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 0));
      at(async, s + 4, 600);
      player.finish();
      async.flushMicrotasks();
      at(async, s + 7, 1000);
      expect(tx.stop(), isFalse, reason: 'three slots unsent: the exchange is over');
      tx.dispose();
    });
  });

  test('a radio with no computer audio, a refusing keyer, or a message FT8 cannot send each say why', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      keyer = null;
      FtxTransmitProblem? first;
      unawaited(tx.sendOnce('CQ N0DEV FN42').then((value) => first = value));
      async.flushMicrotasks();
      expect(first, FtxTransmitProblem.noComputerAudio, reason: 'said at once, not at its slot');
      // Data answered None finds no player either, and says the operator's None rather than
      // sending them to connect audio that is there.
      dataOff = true;
      FtxTransmitProblem? none;
      unawaited(tx.sendOnce('CQ N0DEV FN42').then((value) => none = value));
      async.flushMicrotasks();
      expect(none, FtxTransmitProblem.dataOff);
      dataOff = false;

      keyer = player;
      FtxTransmitProblem? second = FtxTransmitProblem.busy;
      unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 1).then((value) => second = value));
      at(async, s + 1, 1300);
      player.problem = ComputerVoiceProblem.noOutput;
      player.finish(false);
      async.flushMicrotasks();
      expect(second, FtxTransmitProblem.refused);

      player.problem = null;
      FtxTransmitProblem? third;
      unawaited(tx.sendOnce('BAD MESSAGE').then((value) => third = value));
      at(async, s + 3, 1300);
      async.flushMicrotasks();
      expect((third, player.keyed.length), (FtxTransmitProblem.unsendable, 1));
      tx.dispose();
    });
  });

  // A handle's message left queued would key the radio after the
  // extension that asked for it closed it, or was turned off.
  test("stopping a message for its owner ends that message alone", () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final handle = Object();
      FtxTransmitProblem? outcome;
      unawaited(tx.sendOnce('CQ N0DEV FN42', owner: handle).then((value) => outcome = value));
      expect(tx.stopFor(Object()), isFalse, reason: "another handle's close");
      expect(tx.stopFor(handle), isTrue);
      async.flushMicrotasks();
      at(async, s + 3, 0);
      expect((outcome, player.keyed.length, tx.busy), (FtxTransmitProblem.stopped, 0, false));
      tx.dispose();
    });
  });

  // Left set, a write or key that threw would hold the radio busy for good:
  // an extension's transmit() would never answer, nor any after it go.
  test('a message that cannot be written fails, freeing the radio', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(
      backend: backend,
      () async => fakeAsync((async) {
        followFakeClock();
        build();
        final s = firstSlot();
        at(async, s, 5000);
        writeFails = true;
        FtxTransmitProblem? outcome;
        unawaited(tx.sendOnce('CQ N0DEV FN42', parity: 1).then((value) => outcome = value));
        at(async, s + 1, 1300);
        async.flushMicrotasks();
        expect((outcome, tx.busy), (FtxTransmitProblem.failed, false));
        tx.dispose();
      }),
    );
    expect(backend.exceptions.map((e) => e.context), ['ftx:send'], reason: "reported, as the extension's answer only says it failed");
  });

  // FT8 and FT4 on one radio share its one keyer: a second transmission
  // started on it would cut the first off the air.
  test("the radio's other kinds hold it too: a message is refused while one waits or sends", () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final ft4 = FtxTransmitter(DecoderKind.ft4, player: () => keyer, siblings: () => [tx], writeAudio: (_) => 'm.wav');
      siblings = [ft4];
      unawaited(ft4.sendOnce('CQ N0DEV FN42'));
      FtxTransmitProblem? second;
      unawaited(tx.sendOnce('CQ N0DEV FN42').then((value) => second = value));
      async.flushMicrotasks();
      expect((second, ft4.busy), (FtxTransmitProblem.busy, true));
      ft4.dispose();
      tx.dispose();
    });
  });

  // The Signals extension sequences QSOs with these shapes
  // (extensions/core/signals/src/ftxQso.ts): a report or a shape the encoder
  // refuses would key the radio for nothing, every slot of the QSO.
  test('every message the Signals pane sends is one FT8 and FT4 can send', () {
    const messages = [
      'CQ N0DEV FN42',
      'CQ N0DEV',
      'K1ABC N0DEV FN42',
      'K1ABC N0DEV',
      'K1ABC N0DEV -30',
      'K1ABC N0DEV +49',
      'K1ABC N0DEV R-07',
      'K1ABC N0DEV R+49',
      'K1ABC N0DEV RR73',
      'K1ABC N0DEV 73',
    ];
    for (final kind in ['ft8', 'ft4']) {
      for (final message in messages) {
        expect(Modem.synthesize(kind, message, audioHz: 1500), isNotEmpty, reason: '$kind: $message');
      }
    }
  });
}
