// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Full-rate IQ brought down to a narrow band of its own: mixed so a chosen
// frequency sits at the middle, then halved by half-band filters until the
// rate is near what the band needs — docs/design/cat.md § Several scopes. For
// an SDR's narrower sweeps, whose IQ arrives at megahertz while a display
// shows kilohertz: transformed at the full rate, a narrow span would have a
// few hundred points of its own at most.

import 'dart:math' as math;
import 'dart:typed_data';

/// The short half-band filter, `[-1, 0, 9, 16, 9, 0, -1] / 32`, for every
/// halving but the last three. Shallow next to a quarter of its rate, but
/// there the band kept is a small share of the rate, and what folds onto it
/// comes from close to half the rate, where this one is 80 dB down or more.
const _short = [-1 / 32, 0.0, 9 / 32, 0.5, 9 / 32, 0.0, -1 / 32];

/// The half-band filter for the third halving from the end,
/// `[3, 0, -25, 0, 150, 256, 150, 0, -25, 0, 3] / 512`: there the band kept
/// is wide enough that the short one would fold a signal onto it only 55 dB
/// down.
const _medium = [3 / 512, 0.0, -25 / 512, 0.0, 150 / 512, 0.5, 150 / 512, 0.0, -25 / 512, 0.0, 3 / 512];

/// The sharp half-band filter for the last two halvings, where the band kept
/// reaches far enough toward a quarter of the rate that a shallow filter would
/// fold a strong signal back onto it.
final _sharp = _halfBand(47);

/// A windowed-sinc half-band filter of [length] taps (`4k + 3`): every other
/// tap but the middle is zero, which is what makes halving with it cheap.
List<double> _halfBand(int length) {
  final mid = (length - 1) ~/ 2;
  final taps = List<double>.generate(length, (n) {
    final k = n - mid;
    // Every other tap is zero, exactly: computed, it comes out a rounding error, and is multiplied for nothing.
    if (k != 0 && k.isEven) return 0.0;
    final sinc = k == 0 ? 0.5 : math.sin(math.pi * k / 2) / (math.pi * k);
    // Blackman: the deepest stopband of the plain windows, its wider transition paid in taps.
    final window = 0.42 - 0.5 * math.cos(2 * math.pi * n / (length - 1)) + 0.08 * math.cos(4 * math.pi * n / (length - 1));
    return sinc * window;
  });
  final sum = taps.fold(0.0, (a, b) => a + b);
  return [for (final tap in taps) tap / sum];
}

/// One halving: filtered by a half-band filter, every other sample kept.
class _Halving {
  /// The taps worth multiplying, by offset into the filter: a half-band
  /// filter's zeros are skipped.
  final Int32List _at;
  final Float64List _taps;
  final int _length;

  /// Samples kept from the last call, interleaved, followed by the new ones.
  Float32List _buffer = Float32List(0);
  int _held = 0;

  /// What [halve] answers in, grown as needed and kept: at megahertz, a list a call is a garbage
  /// collector kept busy.
  Float32List _out = Float32List(0);

  _Halving(List<double> taps)
    : _length = taps.length,
      _at = Int32List.fromList([
        for (var k = 0; k < taps.length; k++)
          if (taps[k] != 0) k,
      ]),
      _taps = Float64List.fromList([
        for (final tap in taps)
          if (tap != 0) tap,
      ]);

  Float32List halve(Float32List input) {
    final total = _held + input.length ~/ 2;
    if (_buffer.length < total * 2) {
      final grown = Float32List(total * 2);
      grown.setRange(0, _held * 2, _buffer);
      _buffer = grown;
    }
    _buffer.setRange(_held * 2, total * 2, input);
    final outputs = total >= _length ? (total - _length) ~/ 2 + 1 : 0;
    if (_out.length < outputs * 2) _out = Float32List(outputs * 2);
    final out = _out;
    for (var o = 0; o < outputs; o++) {
      final start = o * 2;
      var i = 0.0, q = 0.0;
      for (var t = 0; t < _at.length; t++) {
        final at = (start + _at[t]) * 2, tap = _taps[t];
        i += tap * _buffer[at];
        q += tap * _buffer[at + 1];
      }
      out[o * 2] = i;
      out[o * 2 + 1] = q;
    }
    // What the next outputs still need: from the first sample an output not made yet starts at.
    final next = outputs * 2;
    _held = total - next;
    _buffer.setRange(0, _held * 2, _buffer, next * 2);
    return Float32List.sublistView(out, 0, outputs * 2);
  }
}

/// IQ at [rate] mixed down by [shiftHz] and divided in rate by [factor], a
/// power of two: what was at `centre + shiftHz` is at the middle of the
/// output, at `rate / factor`. Its filters pass the middle 3/4 of the output
/// rate; past that, what is shown would mix with what folded back.
class IqDecimator {
  final int rate, factor;
  final double shiftHz;

  final List<_Halving> _halvings;

  /// The mixer's phasor, turned once a sample, and the turn.
  double _re = 1, _im = 0;
  final double _stepRe, _stepIm;
  int _sinceRenormal = 0;

  IqDecimator({required this.rate, required this.factor, required this.shiftHz})
    : assert(factor >= 1 && factor & (factor - 1) == 0, 'a power of two'),
      _halvings = [
        for (var n = factor, k = 0; n > 1; n >>= 1, k++)
          // The last two halvings are the sharp ones, the one before them the medium one.
          _Halving(n > 8 ? _short : (n > 4 ? _medium : _sharp)),
      ],
      _stepRe = math.cos(-2 * math.pi * shiftHz / rate),
      _stepIm = math.sin(-2 * math.pi * shiftHz / rate);

  /// The part of the output rate, either side of its middle, the filters pass clean.
  static const shown = 3 / 8;

  /// The mixer's output, grown as needed and kept.
  Float32List _mixed = Float32List(0);

  /// Interleaved I/Q at [rate] in; at `rate / factor` out, valid until the next call.
  Float32List process(Float32List interleaved) {
    var samples = _mix(interleaved);
    for (final halving in _halvings) {
      samples = halving.halve(samples);
    }
    return samples;
  }

  Float32List _mix(Float32List input) {
    if (shiftHz == 0) return input;
    if (_mixed.length < input.length) _mixed = Float32List(input.length);
    final out = _mixed;
    var re = _re, im = _im;
    for (var n = 0; n < input.length; n += 2) {
      final i = input[n], q = input[n + 1];
      out[n] = i * re - q * im;
      out[n + 1] = i * im + q * re;
      final nextRe = re * _stepRe - im * _stepIm;
      im = re * _stepIm + im * _stepRe;
      re = nextRe;
    }
    // Rounding drifts the phasor's length a little each turn: put back to one now and then.
    _sinceRenormal += input.length ~/ 2;
    if (_sinceRenormal > 4096) {
      final length = math.sqrt(re * re + im * im);
      re /= length;
      im /= length;
      _sinceRenormal = 0;
    }
    _re = re;
    _im = im;
    return Float32List.sublistView(out, 0, input.length);
  }
}
