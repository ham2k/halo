// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DEVLATENCY's runs (loop_latency.dart), on a fake radio and fake probes
// under a fake clock: what each leg is measured from, and that the
// transmitter comes off whatever a run meets.

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/audio/loop_latency.dart';
import 'package:ham2k_logger/services/audio/radio_audio.dart' show LoopRole;
import 'package:ham2k_logger/services/cat/driver.dart' show TransmitReport, TransmitTimingSession;
import 'package:halo_audio/halo_audio.dart';

/// A radio that goes on the air [onAirMs] after a key or tune, reads power
/// [powerMs] after, and is heard back on [heard] [heardMs] after it is on the
/// air — or never, without one.
class FakeRadio implements TransmitTimingSession {
  FakeRadio(this.async, {this.onAirMs = 30, this.powerMs = 60, this.answerMs = 12, this.goesOnAir = true, this.staysOnAir = false});

  final FakeAsync async;
  final int onAirMs, powerMs, answerMs;
  final bool goesOnAir;

  /// A radio that takes the unkey and never goes back to receive.
  final bool staysOnAir;
  void Function(TransmitReport report, double? watts)? listener;

  /// Whether the carrier or the key is on, and how often each went on.
  bool tuning = false, keyed = false;
  int tunes = 0, keys = 0;

  /// Called as the radio goes on the air.
  void Function()? onAir;

  @override
  set transmitReports(void Function(TransmitReport report, double? watts)? l) => listener = l;

  void _transmit(bool on) {
    if (!on) {
      if (staysOnAir) return;
      Future<void>.delayed(const Duration(milliseconds: 20), () => listener?.call(TransmitReport.receiving, null));
      return;
    }
    if (!goesOnAir) return;
    Future<void>.delayed(Duration(milliseconds: onAirMs), () {
      listener?.call(TransmitReport.onAir, null);
      onAir?.call();
    });
    Future<void>.delayed(Duration(milliseconds: powerMs), () => listener?.call(TransmitReport.power, 0.1)); // a meter at rest
    Future<void>.delayed(Duration(milliseconds: powerMs + 10), () => listener?.call(TransmitReport.power, 10));
  }

  @override
  void setTuneCarrier(bool on, {void Function(bool accepted)? answered}) {
    tuning = on;
    if (on) tunes++;
    if (answered != null) Future<void>.delayed(Duration(milliseconds: answerMs), () => answered(true));
    _transmit(on);
  }

  void key(bool on) {
    keyed = on;
    if (on) keys++;
    _transmit(on);
  }

  /// The keyer's dah: on the air as a key is, or — with break-in off — only
  /// in its sidetone.
  bool breakIn = true;
  int dahs = 0;
  bool dahStopped = false;
  void cw(bool on) {
    if (on) {
      dahs++;
      if (breakIn) _transmit(true);
    } else {
      dahStopped = true;
      _transmit(false);
    }
  }
}

/// A probe that fires when told, at the fake clock's time.
class FakePoint {
  FakePoint(this.role, this.label, this.now, {this.toHeadphonesMs});

  final LoopRole role;
  final String label;
  final double Function() now;
  final double? toHeadphonesMs;
  double? _onset, _last;
  bool _sounding = false;

  void fire({int afterMs = 0}) => Future<void>.delayed(Duration(milliseconds: afterMs), () => _onset = now());

  /// Keeps it sounding from its onset until [end]; otherwise it ends where
  /// it begins, a click.
  void sustain() => _sounding = true;
  void end({int afterMs = 0}) => Future<void>.delayed(Duration(milliseconds: afterMs), () {
    _last = now();
    _sounding = false;
  });
  void arm() {
    _onset = _last = null;
    _sounding = false;
  }

  LoopPoint get point => (
    role: role,
    label: label,
    probe: AudioProbe(
      phase: _onset == null ? AudioProbePhase.watching : AudioProbePhase.fired,
      kind: AudioEndpointKind.received,
      onsetMicros: _onset,
      lastMicros: _onset == null ? null : (_sounding ? now() : _last ?? _onset),
    ),
    toHeadphonesMs: toHeadphonesMs,
  );
}

/// [radio], noting when its carrier comes off.
class FakeRadioWatch implements TransmitTimingSession {
  FakeRadioWatch(this.radio, {required this.onOff});

  final FakeRadio radio;
  final void Function() onOff;

  @override
  void setTuneCarrier(bool on, {void Function(bool accepted)? answered}) {
    if (!on) onOff();
    radio.setTuneCarrier(on, answered: answered);
  }

  @override
  set transmitReports(void Function(TransmitReport report, double? watts)? listener) => radio.transmitReports = listener;
}

const fast = LoopTimings(gap: Duration(milliseconds: 100));

void main() {
  test('a tune run is timed from the command, each leg on the clock the radio is read on', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now, toHeadphonesMs: 20);
      final late = FakePoint(LoopRole.receive, 'FLEX C', now, toHeadphonesMs: 5);
      radio.onAir = () {
        heard.fire(afterMs: 50);
        late.fire(afterMs: 70);
      };
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) {
          for (final p in [heard, late]) {
            p.arm();
          }
        },
        disarmProbes: () {},
        points: () => [heard.point, late.point],
        transmitter: radio,
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.tune, count: 3).then((r) => report = r);
      async.elapse(const Duration(seconds: 10));

      expect(report!.runs, hasLength(3));
      for (final run in report!.runs) {
        expect(run[LoopLeg.answered], closeTo(12, 1));
        expect(run[LoopLeg.onAir], closeTo(30, 1));
        expect(run[LoopLeg.power], closeTo(70, 1), reason: 'a meter at rest is not the transmitter on');
        expect(run[LoopLeg.heard('FLEX B')], closeTo(80, 1));
        expect(run[LoopLeg.headphones], closeTo(100, 1), reason: 'the first radio to hear it, and its way on to the headphones');
        expect(run[LoopLeg.inHalo], 20, reason: 'HaLo\'s own share is the route of the radio the headphones time comes from');
        expect(run.containsKey(LoopLeg.sent), isFalse, reason: 'a tune carrier sends the radio no audio to time');
      }
      expect(radio.tunes, 3);
      expect(radio.tuning, isFalse, reason: 'the carrier comes off after the last run');
      // As steps, each from the one before it, adding up to the total.
      final steps = report!.steps(report!.runs.first);
      expect(steps['Tune command to radio answer'], closeTo(12, 1));
      expect(steps['Tune command to radio on the air'], closeTo(30, 1));
      expect(steps['Radio on the air to heard on FLEX B'], closeTo(50, 1), reason: 'from the radio going on the air, not from the command');
      expect(steps['Heard to sent to audio output'], 20);
      expect(steps['Tune command to sent to audio output'], closeTo(100, 1));
      expect(
        steps['Tune command to radio on the air']! + steps['Radio on the air to heard on FLEX B']! + steps['Heard to sent to audio output']!,
        closeTo(steps['Tune command to sent to audio output']!, 1),
        reason: 'the steps of the receiver the total came by add up to it',
      );
      expect(report!.summary('Radio on the air to heard on FLEX B')?.median, closeTo(50, 1));
      final starts = report!.legs.where((leg) => !leg.startsWith('Tune off') && !leg.startsWith('Silent')).toList();
      expect(starts.last, report!.startTotal, reason: 'the total last, whatever the runs timed last');
      expect(report!.isTotal(report!.startTotal), isTrue);
    });
  });

  test('a receiver that never hears it is missing from the run, never a zero', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final deaf = FakePoint(LoopRole.receive, 'FLEX B', now);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) => deaf.arm(),
        disarmProbes: () {},
        points: () => [deaf.point],
        transmitter: radio,
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.tune, count: 2).then((r) => report = r);
      async.elapse(const Duration(seconds: 20));

      expect(report!.runs.map((run) => run[LoopLeg.heard('FLEX B')]), [null, null]);
      expect(report!.summary('Radio on the air to heard on FLEX B'), isNull, reason: 'no time at all, rather than a time of nothing');
      expect(report!.legs, contains('Radio on the air to heard on FLEX B'), reason: 'still listed, so the table shows it was never heard');
      expect(radio.tuning, isFalse, reason: 'held only as long as the wait for it, then off');
    });
  });

  test('a receiver that does not hear it holds the carrier only briefly past one that does', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      final muted = FakePoint(LoopRole.receive, 'FLEX A', now);
      radio.onAir = () => heard.fire(afterMs: 50);
      double? off;
      final keyed = FakeRadioWatch(radio, onOff: () => off ??= now());
      LoopLatency(
        now: now,
        armProbes: (_) {
          heard.arm();
          muted.arm();
        },
        disarmProbes: () {},
        points: () => [heard.point, muted.point],
        transmitter: keyed,
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.tune, count: 1);
      async.elapse(const Duration(seconds: 10));

      // On at 400 ms (after the probes' settle), heard 80 ms later.
      expect(off! / 1000, closeTo(400 + 80 + 500, 10), reason: 'not the whole three-second wait for FLEX A');
    });
  });

  test('stopped mid-carrier, the carrier comes off at once and no run follows', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final deaf = FakePoint(LoopRole.receive, 'FLEX B', now);
      double? off;
      final watched = FakeRadioWatch(radio, onOff: () => off ??= now());
      final measurement = LoopLatency(
        now: now,
        armProbes: (_) => deaf.arm(),
        disarmProbes: () {},
        points: () => [deaf.point],
        transmitter: watched,
        key: radio.key,
        timings: fast,
      );
      LoopLatencyReport? report;
      measurement.run(LoopStimulus.tune, count: 5).then((r) => report = r);
      async.elapse(const Duration(milliseconds: 1000)); // on since 400 ms, nothing heard
      measurement.stop();
      async.elapse(const Duration(milliseconds: 10));
      expect(off! / 1000, closeTo(1000, 10), reason: 'not held to the end of the three-second wait');
      async.elapse(const Duration(seconds: 10));
      expect(report!.runs, hasLength(1));
      expect(report!.stopped, 'stopped');
      expect(radio.tunes, 1);
    });
  });

  test('a tune run times the end too: from the tune-off command to each receiver and the headphones falling silent', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final b = FakePoint(LoopRole.receive, 'FLEX B', now, toHeadphonesMs: 20)..sustain();
      final c = FakePoint(LoopRole.receive, 'FLEX C', now, toHeadphonesMs: 5)..sustain();
      radio.onAir = () {
        b.fire(afterMs: 50);
        c.fire(afterMs: 70);
      };
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) {
          b
            ..arm()
            ..sustain();
          c
            ..arm()
            ..sustain();
        },
        disarmProbes: () {},
        points: () => [b.point, c.point],
        transmitter: FakeRadioWatch(
          radio,
          onOff: () {
            b.end(afterMs: 90);
            c.end(afterMs: 100);
          },
        ),
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.tune, count: 2).then((r) => report = r);
      async.elapse(const Duration(seconds: 20));

      expect(report!.runs, hasLength(2));
      for (final run in report!.runs) {
        expect(run[LoopLeg.quiet('FLEX B')], closeTo(90, 1));
        expect(run[LoopLeg.quiet('FLEX C')], closeTo(100, 1));
        expect(
          run[LoopLeg.headphonesQuiet],
          closeTo(110, 1),
          reason: 'silent only once the LAST receiver is, its route played out — B\'s 90 + 20, not C\'s 100 + 5 alone',
        );
        expect(run.containsKey(LoopLeg.sentEnded), isFalse);
      }
      final steps = report!.steps(report!.runs.first);
      expect(steps['Tune off command to silent on FLEX B'], closeTo(90, 1));
      expect(steps['Silent to audio output silent'], 20, reason: 'the route of the receiver the end waited on, B\'s');
      expect(steps['Tune off command to audio output silent'], closeTo(110, 1));
      expect(report!.legs.last, report!.endTotal);
      expect(
        report!.legs.indexOf(report!.startTotal),
        lessThan(report!.legs.indexOf('Tune off command to silent on FLEX B')),
        reason: 'the start\'s steps, then the end\'s',
      );
    });
  });

  test('a CW run is timed from the keyer, with no tune to answer and no audio sent', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      final sent = FakePoint(LoopRole.transmit, '', now);
      radio.onAir = () => heard.fire(afterMs: 50);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) {
          heard.arm();
          sent.arm();
        },
        disarmProbes: () {},
        points: () => [heard.point, sent.point],
        transmitter: radio,
        key: radio.key,
        cw: radio.cw,
        timings: fast,
      ).run(LoopStimulus.cw, count: 2).then((r) => report = r);
      async.elapse(const Duration(seconds: 10));

      expect(radio.dahs, 2);
      expect(radio.tunes, 0, reason: 'the keyer, not the tune carrier');
      expect(radio.dahStopped, isTrue, reason: 'what the keyer still had to send is abandoned with the run');
      for (final run in report!.runs) {
        expect(run[LoopLeg.onAir], closeTo(30, 1));
        expect(run[LoopLeg.heard('FLEX B')], closeTo(80, 1));
        expect(run.containsKey(LoopLeg.answered), isFalse);
        expect(run.containsKey(LoopLeg.sent), isFalse);
      }
    });
  });

  test('a CW run whose keyer keys only its sidetone ends the measurement saying so', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async)..breakIn = false;
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) => heard.arm(),
        disarmProbes: () {},
        points: () => [heard.point],
        transmitter: radio,
        key: radio.key,
        cw: radio.cw,
        timings: fast,
      ).run(LoopStimulus.cw, count: 5).then((r) => report = r);
      async.elapse(const Duration(seconds: 30));

      expect(radio.dahs, 1, reason: 'no more dahs into a radio that sent none');
      expect(report!.runs, isEmpty, reason: 'what the probes heard was not the radio coming back');
      expect(report!.stopped, contains('break-in'));
    });
  });

  test('a voice run is timed from the word, and the key from the key', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final microphone = FakePoint(LoopRole.microphone, '', now);
      final sent = FakePoint(LoopRole.transmit, '', now);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      final prompts = <String>[];
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) {
          for (final p in [microphone, sent, heard]) {
            p.arm();
          }
        },
        disarmProbes: () {},
        points: () => [microphone.point, sent.point, heard.point],
        transmitter: radio,
        key: radio.key,
        prompt: (text) {
          prompts.add(text);
          // The operator answers the prompt a second later, wherever the
          // run is by then.
          if (!text.contains('say')) return;
          microphone.fire(afterMs: 1000);
          sent.fire(afterMs: 1015);
          heard.fire(afterMs: 1120);
        },
        timings: fast,
      ).run(LoopStimulus.voice, count: 1).then((r) => report = r);
      async.elapse(const Duration(seconds: 10));

      final run = report!.runs.single;
      expect(run[LoopLeg.keyedOnAir], closeTo(30, 1));
      expect(run[LoopLeg.sent], closeTo(15, 1));
      expect(run[LoopLeg.heard('FLEX B')], closeTo(120, 1), reason: 'from the word, not from the prompt or the key');
      final steps = report!.steps(run);
      expect(steps['Word at microphone to sent to the radio'], closeTo(15, 1));
      expect(steps['Sent to the radio to heard on FLEX B'], closeTo(105, 1), reason: 'from what reached the radio, when audio did');
      expect(steps['Key to radio on the air'], closeTo(30, 1));
      expect(prompts.last, contains('say “ta” now'));
      expect(radio.keyed, isFalse);
    });
  });

  test('a radio that never goes on the air ends the measurement with its key off', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async, goesOnAir: false);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) => heard.arm(),
        disarmProbes: () {},
        points: () => [heard.point],
        transmitter: radio,
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.voice, count: 5).then((r) => report = r);
      async.elapse(const Duration(seconds: 30));

      expect(report!.stopped, 'the radio did not go on the air');
      expect(radio.keys, 1, reason: 'no second key into a radio that ignored the first');
      expect(radio.keyed, isFalse);
      expect(radio.listener, isNull, reason: 'the reports let go with the measurement');
    });
  });

  test('a radio that never comes back to receive ends the measurement, rather than timing a carrier already on', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async, staysOnAir: true);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      radio.onAir = () => heard.fire(afterMs: 40);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) => heard.arm(),
        disarmProbes: () {},
        points: () => [heard.point],
        transmitter: radio,
        key: radio.key,
        timings: fast,
      ).run(LoopStimulus.tune, count: 5).then((r) => report = r);
      async.elapse(const Duration(seconds: 30));

      expect(report!.stopped, 'the radio did not return to receive');
      expect(radio.tunes, 1, reason: 'a second run would start with the radio still on the air');
    });
  });

  test('Stop pressed between runs ends the measurement there, keying nothing more', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final microphone = FakePoint(LoopRole.microphone, '', now);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      late final LoopLatency measurement;
      LoopLatencyReport? report;
      measurement = LoopLatency(
        now: now,
        armProbes: (_) {
          microphone.arm();
          heard.arm();
        },
        disarmProbes: () {},
        points: () => [microphone.point, heard.point],
        transmitter: radio,
        key: radio.key,
        prompt: (text) {
          if (!text.contains('say')) return;
          microphone.fire(afterMs: 100);
          heard.fire(afterMs: 200);
        },
        // Stopped half a second into the gap the first run leaves.
        onRun: (_) => Future<void>.delayed(const Duration(milliseconds: 500), measurement.stop),
      );
      measurement.run(LoopStimulus.voice, count: 3).then((r) => report = r);
      async.elapse(const Duration(seconds: 30));

      expect(radio.keys, 1, reason: 'a second run would key the radio after Stop');
      expect(report!.runs, hasLength(1));
      expect(report!.stopped, 'stopped');
    });
  });

  test('a radio that may not transmit now is not keyed, and the measurement says why', () {
    fakeAsync((async) {
      double now() => async.elapsed.inMicroseconds.toDouble();
      final radio = FakeRadio(async);
      final heard = FakePoint(LoopRole.receive, 'FLEX B', now);
      LoopLatencyReport? report;
      LoopLatency(
        now: now,
        armProbes: (_) => heard.arm(),
        disarmProbes: () {},
        points: () => [heard.point],
        transmitter: radio,
        key: radio.key,
        // The other radio of the pair sending a CQ: a tune goes straight to
        // the radio, past the turn the operator's own key would wait for.
        mayKey: () => 'Radio 2 is on the air',
        timings: fast,
      ).run(LoopStimulus.tune, count: 5).then((r) => report = r);
      async.elapse(const Duration(seconds: 30));

      expect(radio.tunes, 0);
      expect(report!.runs, isEmpty);
      expect(report!.stopped, 'Radio 2 is on the air');
    });
  });
}
