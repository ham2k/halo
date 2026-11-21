// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An SDR's IQ brought down to a narrow band around a frequency (IqDecimator).
// What a display then draws must be what is on the air there: a signal in the
// band where it is, and one outside it nowhere, though halving the rate folds
// it onto the band.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/iq_decimator.dart';

const _rate = 2400000;

/// [count] samples of carriers at [offsetsHz] from the IQ's centre, from sample [start].
Float32List _carriers(int start, int count, List<double> offsetsHz) {
  final out = Float32List(count * 2);
  for (var n = 0; n < count; n++) {
    for (final hz in offsetsHz) {
      final phase = 2 * math.pi * hz * (start + n) / _rate;
      out[2 * n] += math.cos(phase);
      out[2 * n + 1] += math.sin(phase);
    }
  }
  return out;
}

/// The strength, in dB, of a carrier at [hz] in [iq] at [rate], measured over all of it.
double _level(Float32List iq, int rate, double hz) {
  var re = 0.0, im = 0.0;
  final n = iq.length ~/ 2;
  for (var k = 0; k < n; k++) {
    final phase = -2 * math.pi * hz * k / rate;
    final (c, s) = (math.cos(phase), math.sin(phase));
    re += iq[2 * k] * c - iq[2 * k + 1] * s;
    im += iq[2 * k] * s + iq[2 * k + 1] * c;
  }
  return 20 * math.log(math.sqrt(re * re + im * im) / n) / math.ln10;
}

void main() {
  test('a carrier in the band comes out where it is, at its strength', () {
    final decimator = IqDecimator(rate: _rate, factor: 32, shiftHz: 100000);
    final out = decimator.process(_carriers(0, 32 * 4096, [105000]));
    final rate = _rate ~/ 32;
    // Past the filters' start, where they have the samples they need.
    final settled = Float32List.sublistView(out, 2 * 256);
    expect(_level(settled, rate, 5000), closeTo(0, 0.5), reason: '5 kHz above the band centre, as on the air');
    expect(_level(settled, rate, -5000), lessThan(-60), reason: 'and not mirrored');
  });

  // Halving 2.4 MHz down to 75 kHz folds whatever sits a multiple of 75 kHz away onto the band: an
  // unfiltered carrier 75 kHz above the band would be drawn 10 kHz below its centre, as strong.
  test('a carrier that halving would fold onto the band is filtered out first', () {
    final decimator = IqDecimator(rate: _rate, factor: 32, shiftHz: 100000);
    final rate = _rate ~/ 32;
    for (final away in [50000.0, 65000.0, 140000.0, 290000.0, 590000.0]) {
      final out = decimator.process(_carriers(0, 32 * 4096, [100000 + away]));
      final settled = Float32List.sublistView(out, 2 * 256);
      final folded = ((away + rate / 2) % rate) - rate / 2;
      expect(_level(settled, rate, folded), lessThan(-55), reason: '${away / 1000} kHz above the band');
    }
  });

  // Fed as a stream arrives, in pieces of any size: a filter that lost its place between them would
  // put a click in every sweep.
  test('the stream fed in pieces comes out as fed whole', () {
    final iq = _carriers(0, 20000, [104321, -7777]);
    final whole = IqDecimator(rate: _rate, factor: 16, shiftHz: 100000).process(iq);
    final pieces = IqDecimator(rate: _rate, factor: 16, shiftHz: 100000);
    final out = <double>[];
    for (var from = 0, step = 37; from < 20000; from += step, step = step * 7 % 1013 + 1) {
      final to = math.min(from + step, 20000);
      out.addAll(pieces.process(Float32List.sublistView(iq, from * 2, to * 2)));
    }
    expect(out.length, whole.length);
    for (var i = 0; i < out.length; i++) {
      expect(out[i], closeTo(whole[i], 1e-4), reason: 'sample ${i ~/ 2}');
    }
  });

  // Each halving folds what sits near half its rate onto the band: a stage whose filter is shallow
  // there lets a strong signal through as a false one. Swept across everything that can fold onto the
  // band shown, through every stage of an eight-fold and a 32-fold decimation.
  test('nothing off the band folds onto what is shown less than 70 dB down', () {
    for (final factor in [8, 32]) {
      final rate = _rate ~/ factor, shown = rate * IqDecimator.shown;
      var worst = -999.0, worstAt = 0.0;
      // What folds onto the edges of the band shown, where each filter is shallowest, from every
      // multiple of the band's rate that the full rate holds.
      for (final away in [
        for (var m = 1; m * rate < _rate / 2; m++)
          for (final edge in [-0.98 * shown, 0.98 * shown]) m * rate + edge,
      ]) {
        final folded = ((away + rate / 2) % rate) - rate / 2;
        final out = IqDecimator(rate: _rate, factor: factor, shiftHz: 0).process(_carriers(0, factor * 2048, [away]));
        final level = _level(Float32List.sublistView(out, 2 * 128), rate, folded);
        if (level > worst) (worst, worstAt) = (level, away);
      }
      expect(worst, lessThan(-70), reason: 'factor $factor: a carrier ${worstAt / 1000} kHz off');
    }
  });
}
