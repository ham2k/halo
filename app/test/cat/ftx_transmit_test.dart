import 'dart:async';
import 'dart:io' show FileSystemException;
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show realNowMillis;
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart';
import 'package:ham2k_logger/services/modem/ftx_qso.dart';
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
  late StreamController<ModemHeard> heard;
  late _Player player;
  late List<String> made;
  late FtxTransmitter tx;
  MadeMessagePlayer? keyer;
  var writeFails = false;
  var siblings = <FtxTransmitter>[];
  var dataOff = false;

  void build() {
    heard = StreamController<ModemHeard>.broadcast(sync: true);
    player = _Player();
    keyer = player;
    made = [];
    writeFails = false;
    siblings = [];
    dataOff = false;
    tx = FtxTransmitter(
      DecoderKind.ft8,
      heard.stream,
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

  void decoded(int slot, String message, {double snr = -9}) => heard.add(
    HeardDecode(ModemDecodeView(ModemDecodeEvent(mode: 'FT8', slotMillis: slot * _slotMs, deltaTime: 0.1, audioHz: 1200, message: message, snrDb: snr))),
  );

  void read(int slot) => heard.add(HeardSlot(slot * _slotMs, 0));

  /// A slot index well clear of the epoch, and even, so parity is plain.
  int firstSlot() => realNowMillis() ~/ _slotMs + 4 & ~1;

  test('a QSO answers each slot it hears, keyed so its audio starts half a second into its own', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: -7);
      tx.start(qso);
      expect(tx.dueSlot, s + 1, reason: 'their CQ was in an even slot: we answer in the odd one');
      at(async, s + 1, 100);
      read(s);
      at(async, s + 1, 1000);
      expect(player.keyed, [(s + 1) * _slotMs + 250], reason: 'keyed its lead ahead of half a second in');
      expect(made, ['K1ABC N0DEV FN42']);
      at(async, s + 1, 13500);
      player.finish();
      decoded(s + 2, 'N0DEV K1ABC -12');
      at(async, s + 3, 50);
      read(s + 2);
      at(async, s + 3, 1000);
      expect(made.last, 'K1ABC N0DEV R-07');
      expect(player.keyed.last, (s + 3) * _slotMs + 250);
      player.finish();
      decoded(s + 4, 'N0DEV K1ABC RR73');
      at(async, s + 5, 50);
      read(s + 4);
      at(async, s + 5, 1000);
      expect(made.last, 'K1ABC N0DEV 73');
      expect(qso.complete, isTrue);
      player.finish();
      expect((qso.over, tx.busy, tx.dueSlot), (true, false, null), reason: 'nothing keys after the 73');
      tx.dispose();
    });
  });

  // Keyed on time with the slot not yet read, it would answer what the slot
  // before said, not what this one did; never keyed, a slow decode would
  // stall the QSO.
  test('a reply waits for the slot it answers, and goes a second late at most', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      tx.start(FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: -7));
      at(async, s + 1, 600);
      expect(player.keyed, isEmpty, reason: 'its time came before the slot was read');
      read(s);
      expect(player.keyed, [(s + 1) * _slotMs + 600], reason: 'read: it goes at once');
      player.finish();
      at(async, s + 3, 0);
      expect(made.length, 1);
      at(async, s + 3, 1300);
      expect(player.keyed.last, (s + 3) * _slotMs + 1250, reason: 'never read: it goes at the late limit');
      tx.dispose();
    });
  });

  test('stopping between slots ends the QSO: nothing keys at its next', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
      tx.start(qso);
      at(async, s + 1, 1300);
      player.finish();
      expect(tx.stop(), isTrue, reason: 'Escape hears it had something to stop');
      at(async, s + 4, 0);
      expect((made.length, qso.over, tx.problem), (1, true, FtxTransmitProblem.stopped));
      expect(tx.stop(), isFalse);
      tx.dispose();
    });
  });

  test('stopping one on the air stops the keyer, and the QSO with it', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
      tx.start(qso);
      at(async, s + 1, 1300);
      expect(tx.sending, isTrue);
      tx.stop();
      expect((player.stopped, qso.over, tx.sending), (true, true, false));
      tx.dispose();
    });
  });

  test('a single message goes in the slot asked for, and refuses while a QSO holds the radio', () {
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
      expect(player.keyed, [(s + 2) * _slotMs + 250], reason: 'a single message answers nothing, so waits on no slot');
      player.finish();
      async.flushMicrotasks();
      expect((sent, problem), (true, null), reason: 'it went out');
      tx.start(FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1));
      FtxTransmitProblem? busy;
      unawaited(tx.sendOnce('CQ N0DEV FN42').then((value) => busy = value));
      async.flushMicrotasks();
      expect(busy, FtxTransmitProblem.busy);
      expect(tx.problem, isNull, reason: "a refused message says nothing about the QSO's own transmissions");
      tx.dispose();
    });
  });

  test('a radio with no computer audio, a refusing keyer, or a message FT8 cannot send each end the QSO and say why', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      keyer = null;
      final first = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
      tx.start(first);
      expect((first.over, tx.problem), (true, FtxTransmitProblem.noComputerAudio), reason: 'said at once, not at its first slot');
      // Data answered None finds no player either, and says the operator's None rather than
      // sending them to connect audio that is there.
      dataOff = true;
      final none = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
      tx.start(none);
      expect((none.over, tx.problem), (true, FtxTransmitProblem.dataOff));
      dataOff = false;

      keyer = player;
      final second = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
      tx.start(second);
      at(async, s + 3, 1300);
      player.problem = ComputerVoiceProblem.noOutput;
      player.finish(false);
      expect((second.over, tx.problem, tx.keyerProblem), (true, FtxTransmitProblem.refused, ComputerVoiceProblem.noOutput));

      player.problem = null;
      FtxTransmitProblem? sent;
      unawaited(tx.sendOnce('BAD MESSAGE').then((value) => sent = value));
      at(async, s + 5, 1300);
      async.flushMicrotasks();
      expect((sent, player.keyed.length), (FtxTransmitProblem.unsendable, 1));
      expect(tx.problem, FtxTransmitProblem.refused, reason: "a single message answers for itself, and leaves the QSO's reason standing");
      tx.dispose();
    });
  });

  // Counted from when the timer fired, the second runs past the slot's
  // deadline: a CQ asked for 1.2 s in would start near 2.5 s, and an FT4
  // message would run into the next slot.
  test('a message joined late in its slot still keys by the slot\'s own late limit', () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s + 1, 1200);
      tx.start(FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1));
      expect(tx.dueSlot, s + 1, reason: 'still time in this slot');
      at(async, s + 1, 2500);
      expect(player.keyed, [(s + 1) * _slotMs + 1250]);
      tx.dispose();
    });
  });

  // Owned by the QSO, an extension's message ending would move a QSO long
  // over: refill the logging fields with it, or log it again.
  test("a single message ending leaves the pane's finished QSO alone", () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0);
      final progress = <FtxQso>[];
      tx
        ..onProgress = progress.add
        ..start(qso);
      tx.stop();
      progress.clear();
      unawaited(tx.sendOnce('CQ N0DEV FN42'));
      at(async, s + 2, 1300);
      player.finish();
      async.flushMicrotasks();
      expect(progress, isEmpty);
      expect((qso.over, qso.complete, tx.problem), (true, false, FtxTransmitProblem.stopped));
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
  // the QSO stalls on "Next", and an extension's transmit() never answers.
  test('a message that cannot be written ends its QSO as failed, freeing the radio', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(
      backend: backend,
      () async => fakeAsync((async) {
        followFakeClock();
        build();
        final s = firstSlot();
        at(async, s, 5000);
        writeFails = true;
        final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1);
        tx.start(qso);
        at(async, s + 1, 1300);
        expect((qso.over, tx.busy, tx.problem), (true, false, FtxTransmitProblem.failed));
        tx.dispose();
      }),
    );
    expect(backend.exceptions.map((e) => e.context), ['ftx:send'], reason: 'reported, as the pane only says it failed');
  });

  // FT8 and FT4 on one radio share its one keyer: a second transmission
  // started on it would cut the first off the air.
  test("the radio's other kinds hold it too: a message is refused while one sends, and the operator's QSO takes it", () {
    fakeAsync((async) {
      followFakeClock();
      build();
      final s = firstSlot();
      at(async, s, 5000);
      final ft4 = FtxTransmitter(DecoderKind.ft4, const Stream.empty(), player: () => keyer, siblings: () => [tx], writeAudio: (_) => 'm.wav');
      siblings = [ft4];
      FtxTransmitProblem? first;
      unawaited(ft4.sendOnce('CQ N0DEV FN42').then((value) => first = value));
      FtxTransmitProblem? second;
      unawaited(tx.sendOnce('CQ N0DEV FN42').then((value) => second = value));
      async.flushMicrotasks();
      expect(second, FtxTransmitProblem.busy);
      tx.start(FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 1));
      async.flushMicrotasks();
      expect((first, ft4.busy, tx.busy), (FtxTransmitProblem.stopped, false, true));
      ft4.dispose();
      tx.dispose();
    });
  });
}
