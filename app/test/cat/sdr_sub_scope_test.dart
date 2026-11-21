// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A narrower display's own sweep from an SDR's IQ (SdrSubScope): the band it
// is cut from has to stay where the operator looks — on the dial, or where
// they put it — and stay put while the dial moves a little, since each move
// leaves it a tenth of a second or more with nothing to draw.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/drivers/sdr_sub_scope.dart';
import 'package:ham2k_logger/services/cat/iq_decimator.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';

class _Sink implements SpectrumSink {
  final frames = <SpectrumFrame>[];
  final problems = <String?>[];
  @override
  void reportSpectrum(SpectrumFrame frame) => frames.add(frame);
  @override
  void reportSpectrumSettings(SpectrumSettings settings) {}
  @override
  void reportSpectrumProblem(String? message) => problems.add(message);
}

const _rate = 2048000, _visible = 896000;

/// [count] samples of noise, the same at every run.
Float32List _noise(int count, math.Random random) {
  final out = Float32List(count * 2);
  for (var i = 0; i < out.length; i++) {
    out[i] = random.nextDouble() - 0.5;
  }
  return out;
}

void main() {
  test('the band is half again as wide as the span, at least, so the dial can move inside it', () {
    for (final half in [1500, 3000, 7000, 12000, 48000]) {
      final factor = SdrSubScope.factorFor(_rate, half);
      expect(_rate / factor * IqDecimator.shown, greaterThanOrEqualTo(half * 1.5), reason: '±$half Hz');
      expect(_rate / (factor * 2) * IqDecimator.shown, lessThan(half * 1.5), reason: '±$half Hz: no wider than it needs');
    }
  });

  // Held after the SDR's IQ moved past it, the band would sit at the IQ's edge nearest the old middle:
  // noise, far from the dial, with nothing to say why.
  test("a middle a display put is let go for the dial once the SDR's IQ moves past it", () {
    var dial = 14100000;
    final sink = _Sink();
    final scope = SdrSubScope(sink: sink, receiverHz: () => dial, moveIq: (_) => true, closed: (_) {})..setSpectrum(const SpectrumRequest(spanHz: 6000));
    final random = math.Random(1);
    for (var i = 0; i < 12; i++) {
      scope.feed(_noise(65536, random), rate: _rate, iqCenterHz: 14100000, visibleHalfWidth: _visible);
    }
    scope.setSpectrum(const SpectrumRequest(centerHz: 14300000));
    for (var i = 0; i < 12; i++) {
      scope.feed(_noise(65536, random), rate: _rate, iqCenterHz: 14100000, visibleHalfWidth: _visible);
    }
    expect((sink.frames.last.lowHz + sink.frames.last.highHz) / 2, closeTo(14300000, 500), reason: 'where the display put it');
    // The radio moves to 7 MHz, and the SDR with it.
    dial = 7030000;
    for (var i = 0; i < 12; i++) {
      scope.feed(_noise(65536, random), rate: _rate, iqCenterHz: 7030000, visibleHalfWidth: _visible);
    }
    expect((sink.frames.last.lowHz + sink.frames.last.highHz) / 2, closeTo(7030000, 500), reason: 'back on the dial');
  });

  // Before any IQ there is no range to put a middle in: a recentre then must not throw into the gesture.
  test('a recentre before any IQ is taken rather than thrown', () {
    final sink = _Sink();
    final scope = SdrSubScope(sink: sink, receiverHz: () => 14100000, moveIq: (_) => true, closed: (_) {})..setSpectrum(const SpectrumRequest(spanHz: 6000));
    expect(scope.setSpectrum(const SpectrumRequest(centerHz: 14150000)), isTrue);
  });
}
