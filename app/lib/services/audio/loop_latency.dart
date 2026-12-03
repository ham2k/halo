// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The loop latency measurement (DEVLATENCY, docs/design/audio.md § 8): how
// long from a key, a tune or a word until it comes back over the air,
// heard on whatever receives it — the same radio in full duplex, or another
// radio heard in HaLo — and how that time splits along the way.
//
// Everything is timed on the audio engine's monotonic clock: the radio's
// reports as they are read off the wire, and each endpoint's onset as its
// own audio thread passes it (the engine's onset probe).

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart' show AudioEndpoint, AudioEngine, AudioProbe;

import '../cat/driver.dart' show TransmitReport, TransmitTimingSession;
import 'radio_audio.dart' show LoopRole, RadioAudio;

/// What starts each run.
enum LoopStimulus {
  /// The radio's tune carrier: the network and the radio, with no audio of
  /// HaLo's on the way out.
  tune,

  /// The operator's voice into their microphone, after a prompt: the whole
  /// path a word takes.
  voice,

  /// A tone in place of the microphone: the voice path from the engine on,
  /// the same every run.
  tone,

  /// A dah through the radio's own keyer: the keyer and the radio, with no
  /// audio of HaLo's on the way out.
  cw,
}

/// An endpoint of the operator's audio as a run reads it: what it is, what
/// to call it, what its probe has seen, and — for a radio's receive — how
/// long its audio waits in HaLo on the way to the headphones, in ms.
typedef LoopPoint = ({LoopRole role, String label, AudioProbe? probe, double? toHeadphonesMs});

/// A tone that stands in for the microphone ([LoopStimulus.tone]).
abstract interface class LoopTone {
  /// Put in place of the microphone, before the key opens it.
  void install();

  /// Starts the tone in the over now open.
  void start();

  /// The microphone back.
  void remove();
}

/// How long each wait in a run may take before the run gives up on it.
class LoopTimings {
  const LoopTimings({
    this.learn = const Duration(milliseconds: 300),
    this.settle = const Duration(milliseconds: 400),
    this.onAir = const Duration(seconds: 3),
    this.heard = const Duration(seconds: 3),
    this.spoken = const Duration(seconds: 6),
    this.hold = const Duration(milliseconds: 500),
    this.straggler = const Duration(milliseconds: 500),
    this.quiet = const Duration(milliseconds: 300),
    this.gap = const Duration(milliseconds: 1500),
    this.poll = const Duration(milliseconds: 5),
  });

  /// How long each probe learns its floor, and how long after arming before
  /// the stimulus — which covers that learning.
  final Duration learn;
  final Duration settle;

  /// The most a key may take to go on the air, and a sound to come back.
  final Duration onAir;
  final Duration heard;

  /// The same for a spoken word, which waits on the operator too.
  final Duration spoken;

  /// The least a carrier or tone stays on: what a receiver's AGC needs to
  /// show it.
  final Duration hold;

  /// How long after the first receiver hears it the others have to.
  final Duration straggler;

  /// How long nothing stands out at a probe before the sound counts as
  /// ended there.
  final Duration quiet;

  /// Between runs, after the radio says it is receiving again.
  final Duration gap;

  final Duration poll;
}

/// One run's times, in milliseconds from its start: by leg, null for one
/// that never happened.
typedef LoopRunTimes = Map<String, double?>;

/// What a run times, each in ms from the start of the run, or — the end
/// legs ([ending]) — from where the stimulus ended: the run's own record,
/// which the report turns into steps ([LoopLatencyReport.steps]).
abstract final class LoopLeg {
  static const answered = 'radio answered the tune';
  static const onAir = 'radio on the air';
  static const power = 'power out';
  static const keyedOnAir = 'key → on the air';
  static const sent = 'sent to the radio';
  static const headphones = 'sent to audio output';

  /// The receiver's route to the audio output that [headphones] came by.
  static const inHalo = 'in the App, to audio output';
  static String heard(String label) => 'heard on $label';

  static const ending = 'end → ';
  static const sentEnded = '${ending}stopped sending to the radio';
  static const headphonesQuiet = '${ending}audio output silent';

  /// The route of the receiver [headphonesQuiet] waited on.
  static const endInHalo = '${ending}in the App, to audio output';
  static String quiet(String label) => '${ending}silent on $label';
}

/// What the measurement found: each run's times, and what started them.
class LoopLatencyReport {
  LoopLatencyReport(this.stimulus, this.runs, {this.stopped, this.setup = const []});

  final LoopStimulus stimulus;

  /// Each run as it timed it ([LoopLeg]).
  final List<LoopRunTimes> runs;

  /// Why it ended before every run was made; null when none was cut short.
  final String? stopped;

  /// How the radios were set up for it, a line each, as its caller saw them.
  final List<String> setup;

  /// What a run starts from, and what its end legs start from.
  String get _start => switch (stimulus) {
    LoopStimulus.tune => 'Tune command',
    LoopStimulus.voice => 'Word at microphone',
    LoopStimulus.tone => 'Tone start',
    LoopStimulus.cw => 'CW command',
  };
  String get _end => switch (stimulus) {
    LoopStimulus.tune => 'Tune off command',
    LoopStimulus.voice => 'Word end at microphone',
    LoopStimulus.tone => 'Tone end',
    LoopStimulus.cw => 'CW end',
  };

  /// The two totals: from the start to the audio output, and from the end
  /// to its falling silent.
  String get startTotal => '$_start to sent to audio output';
  String get endTotal => '$_end to audio output silent';
  bool isTotal(String leg) => leg == startTotal || leg == endTotal;

  /// [run] as steps, each from the step before it where the run timed that
  /// one, with a total for the start and for the end. A receiver is timed
  /// from what reaches the radio: the audio sent to it, or — with none —
  /// the radio going on the air; the audio output from the receiver the
  /// total came by.
  LoopRunTimes steps(LoopRunTimes run) {
    double? since(double? to, double? from) => to == null || from == null ? null : to - from;
    final out = <String, double?>{};
    if (run.containsKey(LoopLeg.keyedOnAir)) out['Key to radio on the air'] = run[LoopLeg.keyedOnAir];
    if (run.containsKey(LoopLeg.answered)) out['$_start to radio answer'] = run[LoopLeg.answered];
    if (run.containsKey(LoopLeg.onAir)) out['$_start to radio on the air'] = run[LoopLeg.onAir];
    if (run.containsKey(LoopLeg.power)) out['$_start to power meter response'] = run[LoopLeg.power];
    if (run.containsKey(LoopLeg.sent)) out['$_start to sent to the radio'] = run[LoopLeg.sent];
    final (base, baseAt) = run.containsKey(LoopLeg.sent)
        ? ('Sent to the radio', run[LoopLeg.sent])
        : run.containsKey(LoopLeg.onAir)
        ? ('Radio on the air', run[LoopLeg.onAir])
        : (_start, 0.0);
    for (final MapEntry(:key, :value) in run.entries) {
      if (key.startsWith('heard on ')) out['$base to $key'] = since(value, baseAt);
    }
    if (run.containsKey(LoopLeg.inHalo)) out['Heard to sent to audio output'] = run[LoopLeg.inHalo];
    if (run.containsKey(LoopLeg.headphones)) out[startTotal] = run[LoopLeg.headphones];

    if (run.containsKey(LoopLeg.sentEnded)) out['$_end to stopped sending to the radio'] = run[LoopLeg.sentEnded];
    final (endBase, endBaseAt) = run.containsKey(LoopLeg.sentEnded) ? ('Stopped sending to the radio', run[LoopLeg.sentEnded]) : (_end, 0.0);
    for (final MapEntry(:key, :value) in run.entries) {
      if (key.startsWith('${LoopLeg.ending}silent on ')) out['$endBase to ${key.substring(LoopLeg.ending.length)}'] = since(value, endBaseAt);
    }
    if (run.containsKey(LoopLeg.endInHalo)) out['Silent to audio output silent'] = run[LoopLeg.endInHalo];
    if (run.containsKey(LoopLeg.headphonesQuiet)) out[endTotal] = run[LoopLeg.headphonesQuiet];
    return out;
  }

  late final List<LoopRunTimes> _steps = [for (final run in runs) steps(run)];

  /// Every step any run timed, in the order [steps] gives them.
  List<String> get legs => [
    ...{for (final run in _steps) ...run.keys},
  ];

  static double _median(List<double> sorted) =>
      sorted.length.isOdd ? sorted[sorted.length ~/ 2] : (sorted[sorted.length ~/ 2 - 1] + sorted[sorted.length ~/ 2]) / 2;

  /// [leg]'s times over the runs that had it; null when none did.
  ({double median, double min, double max, int count})? summary(String leg) {
    final times = [for (final run in _steps) ?run[leg]]..sort();
    if (times.isEmpty) return null;
    return (median: _median(times), min: times.first, max: times.last, count: times.length);
  }

  static String _ms(double ms) => ms.toStringAsFixed(1);

  String get plainReport {
    final lines = [
      'DEVLATENCY ${stimulus.name}: ${runs.length} runs, ms',
      ...setup,
      for (final (i, run) in _steps.indexed)
        'run ${i + 1}: ${[for (final MapEntry(:key, :value) in run.entries) '$key ${value == null ? '—' : _ms(value)}'].join(', ')}',
      for (final leg in legs)
        if (summary(leg) case final s?) '$leg: median ${_ms(s.median)}, min ${_ms(s.min)}, max ${_ms(s.max)}, ${s.count}/${runs.length}',
      if (stopped case final why?) 'stopped: $why',
    ];
    return lines.join('\n');
  }
}

/// Measures one radio's loop, keying it [LoopLatency.run]'s count of times.
class LoopLatency {
  LoopLatency({
    required this.now,
    required this.armProbes,
    required this.disarmProbes,
    required this.points,
    required this.transmitter,
    required this.key,
    this.tone,
    this.cw,
    this.prompt,
    this.onRun,
    this.mayKey,
    this.timings = const LoopTimings(),
  });

  /// The engine's clock, in microseconds (`AudioEngine.nowMicros`).
  final double Function() now;

  /// Arms every endpoint's probe to learn for [learnFrames] at 48 kHz.
  final void Function(int learnFrames) armProbes;
  final void Function() disarmProbes;

  /// The endpoints of the operator's audio, as they are now.
  final List<LoopPoint> Function() points;

  /// The radio keyed: its tune, and its reports.
  final TransmitTimingSession transmitter;

  /// The operator's key on that radio, as their own PTT keys it.
  final void Function(bool on) key;

  /// Asked before each run keys anything: why the radio may not transmit
  /// now, or null. A tune or a dah goes straight to the radio, past the
  /// turns the operator's own keying waits for.
  final String? Function()? mayKey;

  /// What stands in for the microphone in a [LoopStimulus.tone] run.
  final LoopTone? tone;

  /// Sends a dah through the radio's keyer, or abandons it, in a
  /// [LoopStimulus.cw] run.
  final void Function(bool on)? cw;

  /// What the operator is told as the measurement goes: run by run, and
  /// when to speak.
  final void Function(String text)? prompt;

  /// Told the runs so far as each one ends.
  final void Function(List<LoopRunTimes> runs)? onRun;

  final LoopTimings timings;

  /// Asked to end ([stop]): every wait ends at once, and the run in hand
  /// lets go of the key and the tune on its way out.
  bool _stopping = false;

  /// Ends the measurement as soon as it can, its key off.
  void stop() => _stopping = true;

  /// What the radio has said this run, at the moment it said each first.
  final _reported = <TransmitReport, double>{};

  /// The least power out that counts as on the air: a meter at rest reads
  /// a little above nothing.
  static const _onAirWatts = 0.5;

  /// Runs [count] measurements of [stimulus], one after another. The key
  /// and the tune come off after each, whatever happens in it.
  Future<LoopLatencyReport> run(LoopStimulus stimulus, {int count = 5}) async {
    final runs = <LoopRunTimes>[];
    String? stopped;
    transmitter.transmitReports = _report;
    if (stimulus == LoopStimulus.tone) tone?.install();
    try {
      for (var i = 0; i < count && !_stopping; i++) {
        if (mayKey?.call() case final why?) {
          stopped = why;
          break;
        }
        prompt?.call('Run ${i + 1} of $count');
        final (times, problem) = switch (stimulus) {
          LoopStimulus.tune || LoopStimulus.cw => await _carrierRun(stimulus),
          LoopStimulus.voice || LoopStimulus.tone => await _voiceRun(stimulus, i + 1, count),
        };
        // A run with a problem is said, not counted: what its probes heard
        // was not the radio's signal coming back.
        if (problem == null) runs.add(times);
        onRun?.call(List.unmodifiable(runs));
        if (problem != null || _stopping) {
          stopped = _stopping ? 'stopped' : problem;
          break;
        }
        if (i < count - 1) await _pause(timings.gap);
      }
      // Stopped between runs.
      if (_stopping) stopped ??= 'stopped';
    } finally {
      if (stimulus == LoopStimulus.tone) tone?.remove();
      transmitter.transmitReports = null;
      disarmProbes();
    }
    return LoopLatencyReport(stimulus, runs, stopped: stopped);
  }

  void _report(TransmitReport report, double? watts) {
    if (report == TransmitReport.power && (watts ?? 0) < _onAirWatts) return;
    _reported.putIfAbsent(report, now);
  }

  int get _learnFrames => timings.learn.inMicroseconds * 48000 ~/ Duration.microsecondsPerSecond;

  /// Waits until [done], or [timeout]; whether it was done.
  Future<bool> _until(bool Function() done, Duration timeout) async {
    final end = now() + timeout.inMicroseconds;
    while (!done()) {
      if (_stopping || now() >= end) return false;
      await Future<void>.delayed(timings.poll);
    }
    return true;
  }

  /// Waits [duration], or until [stop].
  Future<void> _pause(Duration duration) => _until(() => false, duration);

  List<LoopPoint> _receivers() => points().where((p) => p.role == LoopRole.receive).toList();

  /// Whether every receiver has heard it — or one has, long enough ago
  /// that another still deaf will not: the transmitting slice's own, which
  /// a radio not in full duplex mutes, would otherwise hold the key for the
  /// whole wait.
  bool _heard() {
    final onsets = [for (final p in _receivers()) p.probe?.onsetMicros];
    if (onsets.isEmpty) return false;
    if (onsets.every((onset) => onset != null)) return true;
    final first = onsets.nonNulls.fold<double?>(null, (a, b) => a == null ? b : math.min(a, b));
    return first != null && now() - first >= timings.straggler.inMicroseconds;
  }

  /// Each probe's onset, in ms from [start], under the leg it times; what
  /// goes to the radio only when the run [sends] audio to it.
  ///
  /// The headphones are the first receiver to hear it, and its route on
  /// to them: measured at the headphones, every other radio heard in the mix
  /// hides what one of them brings.
  void _readProbes(LoopRunTimes times, double? start, {required bool sends}) {
    double? headphones, inHalo;
    for (final point in points()) {
      final leg = switch (point.role) {
        LoopRole.receive => LoopLeg.heard(point.label),
        LoopRole.transmit when sends => LoopLeg.sent,
        LoopRole.transmit || LoopRole.microphone || LoopRole.stimulus => null,
      };
      if (leg == null) continue;
      final onset = point.probe?.onsetMicros;
      final at = times[leg] = onset == null || start == null ? null : (onset - start) / 1000;
      if ((at, point.toHeadphonesMs) case (final at?, final through?)) {
        if (headphones == null || at + through < headphones) (headphones, inHalo) = (at + through, through);
      }
    }
    if (points().any((p) => p.role == LoopRole.receive)) {
      times[LoopLeg.inHalo] = inHalo;
      times[LoopLeg.headphones] = headphones;
    }
  }

  /// Whether every probe that heard it — the receivers', and [all] the
  /// others' too — has heard nothing stand out for [LoopTimings.quiet].
  bool _quiet({required bool all}) {
    final since = now() - timings.quiet.inMicroseconds;
    return points().every(
      (p) =>
          (!all && p.role != LoopRole.receive) ||
          switch (p.probe) {
            AudioProbe(fired: true, :final lastMicros?) => lastMicros <= since,
            _ => true,
          },
    );
  }

  /// Where each probe heard it end, in ms from [end], under the end legs.
  ///
  /// The headphones fall silent once the last receiver heard in them has,
  /// and its route has played out.
  void _readEnds(LoopRunTimes times, double? end, {required bool sends}) {
    if (end == null) return;
    double? headphones, inHalo;
    for (final point in points()) {
      final leg = switch (point.role) {
        LoopRole.receive => LoopLeg.quiet(point.label),
        LoopRole.transmit when sends => LoopLeg.sentEnded,
        _ => null,
      };
      final last = point.probe?.lastMicros;
      if (leg == null || last == null) continue;
      final at = times[leg] = (last - end) / 1000;
      if (point.role == LoopRole.receive && point.toHeadphonesMs != null) {
        if (headphones == null || at + point.toHeadphonesMs! > headphones) (headphones, inHalo) = (at + point.toHeadphonesMs!, point.toHeadphonesMs);
      }
    }
    if (headphones != null) {
      times[LoopLeg.endInHalo] = inHalo;
      times[LoopLeg.headphonesQuiet] = headphones;
    }
  }

  double? _since(TransmitReport report, double start) => switch (_reported[report]) {
    final at? => (at - start) / 1000,
    null => null,
  };

  /// A run timed from the radio's own carrier: its tune, or a dah of its
  /// keyer. The probes learn before it goes on, as it is what they hear.
  Future<(LoopRunTimes, String?)> _carrierRun(LoopStimulus stimulus) async {
    final tune = stimulus == LoopStimulus.tune;
    final times = <String, double?>{};
    _reported.clear();
    armProbes(_learnFrames);
    await _pause(timings.settle);
    if (_receivers().isEmpty) return (times, 'no radio is heard in the App');
    if (_stopping) return (times, null);
    double? answered, ended;
    var refused = false;
    _reported.remove(TransmitReport.receiving);
    final start = now();
    try {
      if (tune) {
        transmitter.setTuneCarrier(
          true,
          answered: (accepted) {
            answered = now();
            refused = !accepted;
          },
        );
      } else {
        cw!(true);
      }
      await _until(_heard, timings.heard);
      final held = (now() - start) / 1000;
      if (held < timings.hold.inMilliseconds) await _pause(Duration(milliseconds: timings.hold.inMilliseconds - held.ceil()));
    } finally {
      ended = now();
      tune ? transmitter.setTuneCarrier(false) : cw!(false);
    }
    // An end that never went quiet in time has no end to time.
    if (tune && !_stopping && _heard() && await _until(() => _quiet(all: false), timings.heard)) {
      _readEnds(times, ended, sends: false);
    }
    if (tune) times[LoopLeg.answered] = answered == null ? null : (answered! - start) / 1000;
    times[LoopLeg.onAir] = _since(TransmitReport.onAir, start);
    times[LoopLeg.power] = _since(TransmitReport.power, start);
    _readProbes(times, start, sends: false);
    if (refused) return (times, 'the radio refused the tune');
    if (_stopping) return (times, null);
    // A keyer with break-in off keys only its sidetone.
    if (!_reported.containsKey(TransmitReport.onAir)) {
      return (times, tune ? 'the radio did not go on the air' : 'the radio did not go on the air: is break-in on?');
    }
    return (times, await _backToReceive());
  }

  Future<(LoopRunTimes, String?)> _voiceRun(LoopStimulus stimulus, int run, int count) async {
    final times = <String, double?>{};
    _reported.clear();
    final keyedAt = now();
    try {
      key(true);
      if (!await _until(() => _reported.containsKey(TransmitReport.onAir), timings.onAir)) {
        return (times, 'the radio did not go on the air');
      }
      times[LoopLeg.keyedOnAir] = _since(TransmitReport.onAir, keyedAt);
      // One said before the radio went on the air is not its unkey.
      _reported.remove(TransmitReport.receiving);
      armProbes(_learnFrames);
      await _pause(timings.settle);
      if (_receivers().isEmpty) return (times, 'no radio is heard in the App');
      if (_stopping) return (times, null);
      final LoopRole source;
      if (stimulus == LoopStimulus.tone) {
        source = LoopRole.stimulus;
        tone?.start();
      } else {
        source = LoopRole.microphone;
        prompt?.call('Run $run of $count: say “ta” now');
      }
      final began = now();
      await _until(_heard, stimulus == LoopStimulus.voice ? timings.spoken : timings.heard);
      final held = (now() - began) / 1000;
      if (held < timings.hold.inMilliseconds) await _pause(Duration(milliseconds: timings.hold.inMilliseconds - held.ceil()));
      // The key stays on until the sound has ended everywhere, so the end
      // timed is the sound's, not the key's.
      final quiet = await _until(() => _quiet(all: true), timings.heard);
      final sources = points().where((p) => p.role == source).map((p) => p.probe);
      final spoken = sources.map((p) => p?.onsetMicros).nonNulls.fold<double?>(null, (a, b) => a == null ? b : math.min(a, b));
      final ended = sources.map((p) => p?.lastMicros).nonNulls.fold<double?>(null, (a, b) => a == null ? b : math.max(a, b));
      _readProbes(times, spoken, sends: true);
      if (quiet) _readEnds(times, ended, sends: true);
      if (spoken == null) return (times, stimulus == LoopStimulus.voice ? 'nothing was heard at the microphone' : 'the tone never started');
    } finally {
      key(false);
    }
    return (times, _stopping ? null : await _backToReceive());
  }

  /// Whether the radio came off the air once unkeyed: one that did not
  /// stays keyed, and every run after it would time a carrier already on.
  Future<String?> _backToReceive() async =>
      await _until(() => _reported.containsKey(TransmitReport.receiving), timings.onAir) ? null : 'the radio did not return to receive';
}

/// A 1 kHz tone pushed into the engine in place of the operator's
/// microphone ([RadioAudio.talkStimulus]), silence until [start]: what the
/// radio sends as a carrier 1 kHz from its dial, heard as the same tone.
class EngineTone implements LoopTone {
  EngineTone(this.audio);

  final RadioAudio audio;
  _ToneSource? _current;

  @override
  void install() => audio.talkStimulus = (engine) => (_current = _ToneSource(engine)).endpoint;

  @override
  void start() => _current?.start();

  @override
  void remove() {
    audio.talkStimulus = null;
    _current?.endpoint.close();
    _current = null;
  }
}

class _ToneSource {
  _ToneSource(AudioEngine engine) : endpoint = engine.addPushed(), _began = AudioEngine.nowMicros() {
    _timer = Timer.periodic(const Duration(milliseconds: 5), (_) => _feed());
    _feed();
  }

  final AudioEndpoint endpoint;
  final double _began;
  late final Timer _timer;
  int _pushed = 0;
  int? _toneFrom;

  static const _rate = AudioEngine.rate;

  /// How far ahead of the clock it keeps the route fed: a Dart timer wakes
  /// a few milliseconds late, and a route that runs dry fades.
  static const _ahead = _rate * 10 ~/ 1000;
  static const _toneFrames = _rate * 300 ~/ 1000;

  void start() => _toneFrom = _pushed;

  void _feed() {
    if (endpoint.isClosed) {
      _timer.cancel();
      return;
    }
    final owed = ((AudioEngine.nowMicros() - _began) * _rate / Duration.microsecondsPerSecond).floor() + _ahead - _pushed;
    if (owed <= 0) return;
    final samples = Float32List(owed);
    final from = _toneFrom;
    if (from != null) {
      for (var i = 0; i < owed; i++) {
        final frame = _pushed + i - from;
        if (frame >= 0 && frame < _toneFrames) samples[i] = 0.5 * math.sin(2 * math.pi * 1000 * frame / _rate);
      }
    }
    try {
      endpoint.push(samples);
    } on StateError {
      _timer.cancel();
      return;
    }
    _pushed += owed;
  }
}
