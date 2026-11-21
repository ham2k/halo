// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An SDR behind rtl_tcp: what it is told, and where a signal lands. The
// sweeps are labelled in the LINKED RADIO's frequencies — a carrier drawn a
// few kHz from where it is would send a click-to-tune to the wrong place.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/rtl_tcp_driver.dart';
import 'package:ham2k_logger/services/cat/drivers/sdr_spectrum.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';

class _Sink implements EquipmentSink, SpectrumSink, SdrSink {
  final sent = <Uint8List>[];
  final frames = <SpectrumFrame>[];
  final problems = <String?>[];
  final spectrumProblems = <String?>[];
  final settings = <SpectrumSettings>[];
  @override
  double? linkedVfoHz;

  @override
  void send(List<int> bytes) => sent.add(Uint8List.fromList(bytes));
  @override
  void reportSpectrum(SpectrumFrame frame) => frames.add(frame);
  @override
  void reportSpectrumSettings(SpectrumSettings settings) => this.settings.add(settings);
  @override
  void reportSpectrumProblem(String? message) => spectrumProblems.add(message);
  @override
  void reportProblem(String? message) => problems.add(message);
  @override
  void reportDiagnostic(String? note) {}
  @override
  void reportAlive() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;

  /// The frequencies the device was told, in order.
  List<int> get tuned => [
    for (final command in sent)
      if (command[0] == RtlTcpCommand.frequency) ByteData.sublistView(command).getUint32(1),
  ];
}

const _rate = 2048000;

/// The server's opening: `RTL0`, an R820T, 29 gains.
final _header = Uint8List.fromList([...'RTL0'.codeUnits, 0, 0, 0, 5, 0, 0, 0, 29]);

/// [count] unsigned 8-bit I/Q pairs of a carrier [offsetHz] from the
/// device's centre.
Uint8List _tone(int count, double offsetHz) {
  final out = Uint8List(count * 2);
  for (var n = 0; n < count; n++) {
    final phase = 2 * math.pi * offsetHz * n / _rate;
    out[n * 2] = (127.5 + 100 * math.cos(phase)).round();
    out[n * 2 + 1] = (127.5 + 100 * math.sin(phase)).round();
  }
  return out;
}

/// Where the loudest point of [frame] is, in Hz.
double _peakHz(SpectrumFrame frame) {
  var best = 0;
  for (var i = 1; i < frame.levels.length; i++) {
    if (frame.levels[i] > frame.levels[best]) best = i;
  }
  final step = (frame.highHz - frame.lowHz) / frame.levels.length;
  return frame.lowHz + (best + 0.5) * step;
}

double _stepHz(SpectrumFrame frame) => (frame.highHz - frame.lowHz) / frame.levels.length;

RtlTcpSession _session(_Sink sink, Map<String, dynamic> config) {
  final session = const RtlTcpDriver().createSession(sink, config) as RtlTcpSession;
  session.handleData(_header);
  session.startUpdates();
  return session;
}

void _send(RtlTcpSession session, Uint8List bytes) {
  for (var i = 0; i < bytes.length; i += 65537) {
    session.handleData(Uint8List.sublistView(bytes, i, math.min(i + 65537, bytes.length)));
  }
}

/// Enough IQ for the settle after a retune and one whole sweep, sent in
/// chunks of an odd length so I/Q pairs are split across them.
void _stream(RtlTcpSession session, double offsetHz) {
  final bytes = _tone(_rate ~/ 5, offsetHz);
  for (var i = 0; i < bytes.length; i += 65537) {
    session.handleData(Uint8List.sublistView(bytes, i, math.min(i + 65537, bytes.length)));
  }
}

void main() {
  test('a receiver on its own antenna tunes to the dial and draws a carrier where it is', () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, {sdrTuningConfigKey: 'independent'});
    session.startSpectrum();
    expect(sink.tuned, [14100000]);

    _stream(session, 100000);
    final frame = sink.frames.last;
    expect(frame.lowHz, lessThan(14100000));
    expect(frame.highHz, greaterThan(14200000));
    // Within a point: the waterfall's carrier and the click that tunes to it
    // must agree with the radio's dial.
    expect(_peakHz(frame), closeTo(14200000, _stepHz(frame)));
  });

  test("an upconverter's offset reaches the device and never the labels", () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, {sdrOffsetHzConfigKey: 125000000});
    session.startSpectrum();
    expect(sink.tuned, [139100000], reason: 'the device hears 125 MHz above the band');

    _stream(session, -50000);
    expect(_peakHz(sink.frames.last), closeTo(14050000, _stepHz(sink.frames.last)), reason: 'drawn on the band, not at 139 MHz');
  });

  test("an IF tap stays on the IF and draws the dial's neighbourhood, mirrored when inverted", () {
    final sink = _Sink()..linkedVfoHz = 7074000;
    final session = _session(sink, {sdrTuningConfigKey: 'ifTap', sdrIfHzConfigKey: 10700000, sdrIfInvertedConfigKey: true});
    session.startSpectrum();
    expect(sink.tuned, [10700000]);

    // 5 kHz above the IF is 5 kHz BELOW the dial on a mirrored IF.
    _stream(session, 5000);
    final frame = sink.frames.last;
    expect((frame.lowHz + frame.highHz) / 2, closeTo(7074000, 1));
    expect(_peakHz(frame), closeTo(7069000, _stepHz(frame)));

    // The dial moving moves the labels, not the device.
    sink.linkedVfoHz = 7080000;
    _stream(session, 5000);
    expect(_peakHz(sink.frames.last), closeTo(7075000, _stepHz(sink.frames.last)));
    expect(sink.tuned, [10700000]);
  });

  test('in fixed mode the window stays while the dial moves inside it, and follows it out', () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, const {});
    session.startSpectrum();
    _stream(session, 0);

    sink.linkedVfoHz = 14150000;
    _stream(session, 0);
    expect(sink.tuned, [14100000], reason: "a panel's follow places this window; moving it here would fight it");

    sink.linkedVfoHz = 21074000;
    _stream(session, 0);
    expect(sink.tuned, [14100000, 21074000], reason: 'a dial off the window is never left unseen');
  });

  test('the sweep that moves the window is not drawn at the new one', () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, const {});
    session.startSpectrum();
    _stream(session, 0);

    sink.linkedVfoHz = 21074000;
    final before = sink.frames.length;
    // What the device sends until the retune lands — still the old band, a
    // carrier at +100 kHz — then the new band's, a carrier at -200 kHz.
    _send(session, _tone(150000, 100000));
    _send(session, _tone(400000, -200000));
    final moved = sink.frames.skip(before).where((f) => f.lowHz > 20000000).toList();
    expect(moved, isNotEmpty);
    for (final frame in moved) {
      expect(_peakHz(frame), closeTo(20874000, _stepHz(frame)), reason: 'a sweep of the old band drawn on the new one puts its carrier at 21.174 MHz');
    }
  });

  test('only a window the app holds still reports its edges', () {
    final fixed = _Sink()..linkedVfoHz = 14100000;
    final session = _session(fixed, const {});
    session.startSpectrum();
    expect(fixed.settings.last.lowHz, 14100000 - sdrVisibleHalfWidth(2048000));
    session.setSpectrum(SpectrumRequest(spanHz: sdrVisibleHalfWidth(250000)));
    expect(fixed.settings.last.lowHz, 14100000 - sdrVisibleHalfWidth(250000), reason: 'a narrower span narrows the window it reports');

    final tap = _Sink()..linkedVfoHz = 14074000;
    _session(tap, {sdrTuningConfigKey: 'ifTap', sdrIfHzConfigKey: 68330000}).startSpectrum();
    expect(tap.settings.last.lowHz, isNull, reason: 'edges around the IF would be 54 MHz from every sweep drawn');
  });

  test('a recenter moves a fixed window, and a span change sets the sample rate', () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, const {});
    session.startSpectrum();
    expect(session.spectrumCapabilities.canRecenter, isTrue);

    expect(session.setSpectrum(const SpectrumRequest(centerHz: 14300000)), isTrue);
    expect(sink.tuned.last, 14300000);

    sink.sent.clear();
    session.setSpectrum(SpectrumRequest(spanHz: sdrVisibleHalfWidth(250000)));
    expect(
      [
        for (final c in sink.sent)
          if (c[0] == RtlTcpCommand.sampleRate) ByteData.sublistView(c).getUint32(1),
      ],
      [250000],
    );
  });

  test('an IF tap cannot be recentered: its window is the radio mixer\'s', () {
    final sink = _Sink()..linkedVfoHz = 7074000;
    final session = _session(sink, {sdrTuningConfigKey: 'ifTap', sdrIfHzConfigKey: 10700000});
    session.startSpectrum();
    expect(session.spectrumCapabilities.canRecenter, isFalse);
    session.setSpectrum(const SpectrumRequest(centerHz: 7100000));
    expect(sink.tuned, [10700000]);
  });

  test('an IF tap with no IF set says so, rather than drawing what 0 Hz hears', () {
    final sink = _Sink()..linkedVfoHz = 7074000;
    final session = _session(sink, {sdrTuningConfigKey: 'ifTap'});
    session.startSpectrum();
    expect(sink.tuned, isEmpty);
    _stream(session, 5000);
    expect(sink.frames, isEmpty);
    expect(sink.spectrumProblems.last, t.settings.station.spectrumSdrNoIf);
  });

  test('with no dial to follow it waits and says so, rather than guessing a band', () {
    final sink = _Sink();
    final session = _session(sink, const {});
    session.startSpectrum();
    expect(sink.tuned, isEmpty);
    expect(sink.spectrumProblems.last, t.settings.station.spectrumSdrNoRadio);

    _stream(session, 0);
    expect(sink.frames, isEmpty);

    sink.linkedVfoHz = 3573000;
    _stream(session, 0);
    expect(sink.tuned, [3573000]);
    expect(sink.spectrumProblems.last, isNull);
  });

  test('the setup goes out on connect: automatic gain unless a gain is set, in tenths of a dB', () {
    final auto = _Sink();
    _session(auto, const {});
    expect(auto.sent.map((c) => c[0]), containsAllInOrder([RtlTcpCommand.ppm, RtlTcpCommand.directSampling, RtlTcpCommand.gainMode, RtlTcpCommand.sampleRate]));
    expect(auto.sent.firstWhere((c) => c[0] == RtlTcpCommand.gainMode)[4], 0);

    final manual = _Sink();
    _session(manual, {sdrGainDbConfigKey: 28.0, sdrPpmConfigKey: -2});
    expect(ByteData.sublistView(manual.sent.firstWhere((c) => c[0] == RtlTcpCommand.gain)).getUint32(1), 280);
    // Negative as rtl_tcp reads it back: a 32-bit two's complement.
    expect(ByteData.sublistView(manual.sent.firstWhere((c) => c[0] == RtlTcpCommand.ppm)).getInt32(1), -2);
  });

  test('something that is not an rtl_tcp server is said not to be one, not drawn as noise', () {
    final sink = _Sink();
    final session = const RtlTcpDriver().createSession(sink, const {}) as RtlTcpSession;
    session.handleData(Uint8List.fromList('HTTP/1.1 200 OK\r\n'.codeUnits));
    expect(sink.problems.single, t.settings.station.rtlTcpNotAServer);
  });

  // Cropped from the widest sweep, a narrow display spreads few points: two signals 150 Hz apart
  // are one bump at the 1 kHz a point of a 2 MHz sweep.
  test('a narrower display gets a sweep of its own, fine enough to draw two carriers 150 Hz apart', () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, {sdrTuningConfigKey: 'independent'}) as MultiScopeSession;
    session.startSpectrum();
    final center = sink.tuned.last;
    // The dial well off the IQ's middle, inside what it shows: the band goes to the dial, not the middle.
    final dialHz = center + 300000;
    sink.linkedVfoHz = dialHz.toDouble();
    final narrow = _Sink();
    final sub = session.openScope(narrow)!..setSpectrum(const SpectrumRequest(spanHz: 6000));
    final dial = dialHz - center;
    final bytes = Uint8List(_rate * 2);
    for (var n = 0; n < _rate; n++) {
      final (a, b) = (2 * math.pi * (dial + 1000) * n / _rate, 2 * math.pi * (dial + 1150) * n / _rate);
      bytes[n * 2] = (127.5 + 50 * math.cos(a) + 50 * math.cos(b)).round();
      bytes[n * 2 + 1] = (127.5 + 50 * math.sin(a) + 50 * math.sin(b)).round();
    }
    _send(session as RtlTcpSession, bytes);
    expect(sink.tuned.last, center, reason: 'the window kept where it was: the dial is inside it');
    expect(_stepHz(sink.frames.last), greaterThan(150), reason: 'the widest sweep cannot tell them apart');
    final frame = narrow.frames.last;
    expect(frame.highHz - frame.lowHz, closeTo(12000, 200), reason: "the display's own span");
    expect((frame.lowHz + frame.highHz) / 2, closeTo(dialHz, 500), reason: "on the radio's dial");
    int at(double hz) => ((hz - frame.lowHz) / (frame.highHz - frame.lowHz) * (frame.levels.length - 1)).round();
    final (a, b) = (at(dialHz + 1000.0), at(dialHz + 1150.0));
    final between = [for (var i = a + 1; i < b; i++) frame.levels[i]].reduce(math.min);
    expect(between, lessThan(math.min(frame.levels[a], frame.levels[b]) - 6), reason: 'two carriers, not one');
    sub.close();
  });

  // An IF tap's sweeps are relabelled around the dial, and mirrored where the IF is: a sweep of its own
  // from the same IQ would be drawn unrelabelled, at the IF.
  test('an IF tap keeps its narrower displays cropping', () {
    final sink = _Sink()..linkedVfoHz = 14074000;
    final session = const RtlTcpDriver().createSession(sink, {sdrTuningConfigKey: 'ifTap', sdrIfHzConfigKey: 9000000});
    expect(session, isNot(isA<MultiScopeSession>()));
  });

  // Every zero-IF receiver has a DC offset, a spike at the middle of its IQ, which the SDR tunes onto
  // the dial: drawn by a narrower sweep, a false carrier on the dial marker.
  test("a narrower display draws no spike from the receiver's DC offset on the dial", () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, {sdrTuningConfigKey: 'independent'}) as MultiScopeSession;
    session.startSpectrum();
    final narrow = _Sink();
    session.openScope(narrow)!.setSpectrum(const SpectrumRequest(spanHz: 6000));
    final random = math.Random(3);
    final bytes = Uint8List(_rate * 2);
    for (var n = 0; n < _rate * 2; n++) {
      // Noise, and an offset of 12 counts on I and 8 on Q.
      bytes[n] = (127.5 + (n.isEven ? 12 : 8) + 20 * (random.nextDouble() - 0.5)).round();
    }
    _send(session as RtlTcpSession, bytes);
    final frame = narrow.frames.last;
    final levels = [...frame.levels]..sort();
    final median = levels[levels.length ~/ 2];
    int at(double hz) => ((hz - frame.lowHz) / (frame.highHz - frame.lowHz) * (frame.levels.length - 1)).round();
    expect(sink.tuned.last, 14100000, reason: "the device's middle, and its DC, on the dial");
    final atDial = at(14100000.0);
    final peak = [for (var i = atDial - 2; i <= atDial + 2; i++) frame.levels[i]].reduce(math.max);
    expect(peak, lessThan(median + 10), reason: 'noise on the dial, not a carrier');
  });

  // One sweep failing must not take the others with it, nor be fed again and fail at every chunk.
  test("a narrower sweep that fails is dropped, and the SDR's own sweep goes on", () {
    final sink = _Sink()..linkedVfoHz = 14100000;
    final session = _session(sink, {sdrTuningConfigKey: 'independent'}) as MultiScopeSession;
    session.startSpectrum();
    final failing = _FailingSink();
    session.openScope(failing)!.setSpectrum(const SpectrumRequest(spanHz: 6000));
    for (var i = 0; i < 5; i++) {
      _stream(session as RtlTcpSession, 100000);
    }
    expect(failing.spectrumProblems, [t.settings.station.spectrumSweepFailed]);
    expect(failing.tries, 1, reason: 'not fed again');
    expect(sink.frames, isNotEmpty);
  });
}

/// A narrower sweep's sink that fails on its first sweep.
class _FailingSink extends _Sink {
  int tries = 0;
  @override
  void reportSpectrum(SpectrumFrame frame) {
    tries++;
    throw StateError('drawn nowhere');
  }
}
