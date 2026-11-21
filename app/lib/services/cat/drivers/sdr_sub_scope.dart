// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A narrower display's own sweep from an SDR's IQ — docs/design/cat.md
// § Several scopes. The IQ arrives at up to a few megahertz, so it is first
// brought down to a band around the display ([IqDecimator]), then transformed
// as a DAX or TCI sweep of its own is ([IqSubScope]).

import 'dart:typed_data';

import '../iq_decimator.dart';
import '../iq_sub_scope.dart';
import '../spectrum.dart';

/// The most the rate is divided by: past it the band left is narrower than
/// any display's span.
const _maxFactor = 1024;

/// How much wider than the display's span the band is, at least: room for the
/// dial to move before the band does. Each move restarts the filters and the
/// transform, a tenth of a second or more of nothing to draw, so a band only
/// as wide as the span would go blank at every step of the dial.
const _room = 1.5;

class SdrSubScope implements SpectrumScope {
  final SpectrumSink sink;

  /// The band's own sweep, which a display moving it past the band asks to move ([_moveTo]).
  late final _sweep = IqSubScope(sink: sink, receiverHz: receiverHz, closed: (_) {}, moveIq: _moveTo);

  /// The linked radio's dial in Hz, where the band sits until a display moves
  /// it; null while there is none to read.
  final int? Function() receiverHz;

  /// Asks the SDR to move its own window to centre on a frequency in Hz, for a
  /// display moved past what the SDR's IQ holds. Whether it took it.
  final bool Function(int hz) moveIq;

  /// Called once, as the scope is closed: the SDR stops feeding it.
  final void Function(SdrSubScope scope) closed;

  SdrSubScope({required this.sink, required this.receiverHz, required this.moveIq, required this.closed});

  /// The half-width a display asked for, the middle it put, and the SDR's IQ centre when it did.
  int? _half, _asked, _askedAtIq;

  IqDecimator? _decimator;

  /// The SDR's IQ as last fed: its centre, and how far either side of it is clear.
  int _iqCenter = 0, _iqVisible = 0;

  /// What the band being transformed was cut from, and where its middle is.
  int _rate = 0, _bandIq = 0, _bandCenter = 0;

  @override
  bool setSpectrum(SpectrumRequest request) {
    if (request.spanHz case final span?) _half = span;
    if (request.centerHz case final hz?) _ask(hz);
    return _sweep.setSpectrum(request);
  }

  void _ask(int hz) {
    _asked = hz;
    _askedAtIq = _iqCenter;
  }

  /// A middle past what the band holds: the band moves to it, and the SDR's window too where it is
  /// past what that holds, by the same rule as the band's own sweep ([IqSubScope.setSpectrum]).
  bool _moveTo(int hz) {
    _ask(hz);
    final half = _half ?? 0;
    if (_iqVisible > 0 && (hz - _iqCenter).abs() > _iqVisible - half) return moveIq(hz);
    return true;
  }

  /// Fails, so the station drops it and its displays crop a wider sweep, saying [why].
  void fail(String why) => sink.reportSpectrumProblem(why);

  @override
  bool get turnedDown => false;

  @override
  void close() {
    _sweep.close();
    closed(this);
  }

  /// Samples from before the SDR's IQ stopped, retuned or changed rate.
  void reset() {
    _decimator = null;
    _sweep.reset();
  }

  /// The power of two the rate is divided by for a band [half] either side,
  /// out of IQ at [rate]: the largest that still shows it.
  static int factorFor(int rate, int half) {
    var factor = 1;
    while (factor < _maxFactor && rate / (factor * 2) * IqDecimator.shown >= half * _room) {
      factor <<= 1;
    }
    return factor;
  }

  /// The SDR's interleaved IQ at [rate], every sample of it, centred at
  /// [iqCenterHz] with [visibleHalfWidth] either side clear of its own filters.
  void feed(Float32List interleaved, {required int rate, required int iqCenterHz, required int visibleHalfWidth}) {
    final half = (_half ?? visibleHalfWidth).clamp(1, visibleHalfWidth);
    // A middle a display put before the SDR's IQ moved past it goes back to the dial, as the band's own
    // sweep lets go of one: held, the band would sit at the IQ's edge nearest it, off the dial for good.
    if ((_asked, _askedAtIq) case (final asked?, final at?) when at != iqCenterHz && (asked - iqCenterHz).abs() > visibleHalfWidth - half) {
      _asked = null;
    }
    _iqCenter = iqCenterHz;
    _iqVisible = visibleHalfWidth;
    final factor = factorFor(rate, half);
    if (factor == 1) {
      _decimator = null;
      return _sweep.feed(interleaved, rate: rate, iqCenterHz: iqCenterHz, visibleHalfWidth: visibleHalfWidth);
    }
    final bandRate = (rate / factor).round(), bandHalf = (bandRate * IqDecimator.shown).floor();
    final target = _asked ?? receiverHz() ?? iqCenterHz;
    // Kept inside what the SDR's IQ shows: past it, the band would be cut from its filtered edges.
    final lowest = iqCenterHz - visibleHalfWidth + bandHalf, highest = iqCenterHz + visibleHalfWidth - bandHalf;
    final center = lowest > highest ? iqCenterHz : target.clamp(lowest, highest);
    // Moved only once the display's span nears the band's edge: each move restarts the filters and the
    // transform, and a dial turning would otherwise restart them at every report.
    final moved = (target - _bandCenter).abs() > bandHalf - half;
    if (_decimator?.factor != factor || rate != _rate || iqCenterHz != _bandIq || (moved && center != _bandCenter)) {
      _rate = rate;
      _bandIq = iqCenterHz;
      _bandCenter = center;
      _decimator = IqDecimator(rate: rate, factor: factor, shiftHz: (center - iqCenterHz).toDouble());
    }
    _sweep.feed(_decimator!.process(interleaved), rate: bandRate, iqCenterHz: _bandCenter, visibleHalfWidth: bandHalf);
  }
}
