// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An SDR receiver's spectrum, for whatever protocol delivers it —
// docs/design/cat.md § SDR receivers.
//
// An SDR has no VFO and no scope of its own: it is a tuner and a stream of
// samples, or of sweeps a server computed from them. This file turns those
// into sweeps labelled in the linked radio's frequencies, and decides where
// to tune so the radio's dial stays in view. A protocol session supplies only
// the data and the commands ([SdrTuner]).

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:halo_core/halo_core.dart' show nowMillis, realNowMillis;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_sdr_usb/halo_sdr_usb.dart' show SdrUsbDevice;

import '../../error_reporting_service.dart';
import '../driver.dart';
import '../spectrum.dart';
import '../spectrum_fft.dart';
import 'sdr_sub_scope.dart';

/// Where the SDR's antenna input comes from.
enum SdrTuning {
  /// Its own antenna (or a splitter): the app tunes it to where the linked
  /// radio is, and may place its window anywhere.
  independent,

  /// The linked radio's IF output: tuned once to the IF, and every sweep is
  /// relabelled around the radio's dial.
  ifTap,
}

const sdrTuningConfigKey = 'sdrTuning';
const sdrIfHzConfigKey = 'sdrIfHz';
const sdrIfInvertedConfigKey = 'sdrIfInverted';
const sdrOffsetHzConfigKey = 'sdrOffsetHz';
const sdrPpmConfigKey = 'sdrPpm';
const sdrGainDbConfigKey = 'sdrGainDb';

/// What an SDR node is set up to do, read from its config.
class SdrConfig {
  final SdrTuning tuning;

  /// The IF the radio's dial sits at, for [SdrTuning.ifTap].
  final int ifHz;

  /// Whether the IF is mirrored — a radio mixing with an oscillator above the
  /// signal, so a frequency rising on the dial falls at the IF.
  final bool ifInverted;

  /// Added to every frequency sent to the device and nowhere else: an
  /// upconverter's oscillator (125 MHz on a Ham It Up), so the device is told
  /// 139 MHz for 14 MHz and every sweep still reads 14 MHz.
  final int offsetHz;

  final int ppm;

  /// Null for the device's own automatic gain.
  final double? gainDb;

  const SdrConfig({this.tuning = SdrTuning.independent, this.ifHz = 0, this.ifInverted = false, this.offsetHz = 0, this.ppm = 0, this.gainDb});

  factory SdrConfig.fromConfig(Map<String, dynamic> config) {
    num? number(String key) => sdrConfigNumber(config, key);
    return SdrConfig(
      tuning: config[sdrTuningConfigKey] == SdrTuning.ifTap.name ? SdrTuning.ifTap : SdrTuning.independent,
      ifHz: number(sdrIfHzConfigKey)?.round() ?? 0,
      ifInverted: config[sdrIfInvertedConfigKey] == true || config[sdrIfInvertedConfigKey] == 'true',
      offsetHz: number(sdrOffsetHzConfigKey)?.round() ?? 0,
      ppm: number(sdrPpmConfigKey)?.round() ?? 0,
      gainDb: number(sdrGainDbConfigKey)?.toDouble(),
    );
  }
}

/// A number field as the editor stores it: a number, or the text typed.
num? sdrConfigNumber(Map<String, dynamic> config, String key) => switch (config[key]) {
  final num n => n,
  final String s => num.tryParse(s.trim()),
  _ => null,
};

/// The settings every SDR protocol shares, for its driver's
/// [EquipmentDriver.configElements]. Everything but the tuning is an
/// advanced setting: the defaults are right for a receiver on its own
/// antenna.
List<Map<String, dynamic>> sdrConfigElements() {
  final st = t.settings.station;
  return [
    {
      'type': 'field',
      'fieldType': 'select',
      'key': sdrTuningConfigKey,
      'label': st.sdrTuning,
      'description': st.sdrTuningDescription,
      'options': [
        {'value': SdrTuning.independent.name, 'label': st.sdrTuningIndependent},
        {'value': SdrTuning.ifTap.name, 'label': st.sdrTuningIfTap},
      ],
    },
    {'type': 'field', 'fieldType': 'number', 'key': sdrIfHzConfigKey, 'label': st.sdrIfHz, 'description': st.sdrIfHzDescription},
    {'type': 'field', 'fieldType': 'checkbox', 'key': sdrIfInvertedConfigKey, 'label': st.sdrIfInverted},
    {'type': 'field', 'fieldType': 'number', 'key': sdrGainDbConfigKey, 'label': st.sdrGainDb, 'description': st.sdrGainDbDescription, 'advanced': true},
    {'type': 'field', 'fieldType': 'number', 'key': sdrOffsetHzConfigKey, 'label': st.sdrOffsetHz, 'description': st.sdrOffsetHzDescription, 'advanced': true},
    {'type': 'field', 'fieldType': 'number', 'key': sdrPpmConfigKey, 'label': st.sdrPpm, 'advanced': true},
  ];
}

/// Where an SDR session asks for the one piece of app state it reads: the
/// linked radio's dial. Pulled on every sweep rather than pushed, since a
/// sweep is when it is needed, and a driver never reaches into app state.
abstract class SdrSink {
  /// In Hz; null while the linked radio is not connected or not reporting.
  double? get linkedVfoHz;

  /// The session cannot go on — a server it cannot use, or a stream it can
  /// no longer read. Closes the connection as though the server had dropped
  /// it, so it is tried again the way a drop is, and [why], in the
  /// operator's words, is what a display shows meanwhile. Left open, the
  /// server would stream on into a session that discards it all, and an
  /// rtl_tcp server stay locked to it.
  void dropConnection(String why);

  /// The receiver itself, for a connection that opened one on this
  /// computer's USB rather than a stream of bytes; null for any other.
  SdrUsbDevice? get usbDevice;
}

/// What the protocol session does when the spectrum decides to move.
abstract class SdrTuner {
  /// The nearest device frequency to [hz] it can be tuned to now, both
  /// offset included. A server that would clamp a frequency silently says so
  /// here, or every sweep after it is labelled where it was not taken.
  int tunable(int hz);

  /// The device's frequency, in Hz, offset included.
  void tuneDevice(int hz);

  void setSampleRate(int rate);
}

/// The outer share of each side of a sweep that is cut: an SDR's
/// anti-alias filter rolls its edges off, and shown they read as a band
/// with no signals in it. Not measured on any device here, and kept apart
/// from the Flex's trim, which was: one is a guess, the other a measurement.
const sdrEdgeTrim = 1 / 16;

/// The half-width actually shown at [rate].
int sdrVisibleHalfWidth(int rate) => (rate * (1 - 2 * sdrEdgeTrim) / 2).round();

/// The most points a sweep carries: enough that a panel's `span` can crop a
/// 2 MHz sweep to a few tens of kHz and still have bins to draw.
const _maxPoints = 2048;

const _sweepsPerSecond = {SpectrumSpeed.slow: 8, SpectrumSpeed.mid: 15, SpectrumSpeed.fast: 25};

/// The most retunes a second. Each one throws away [_settleSeconds] of
/// samples, and a dial spun fast would otherwise leave nothing to draw.
const _minRetuneMillis = 250;

/// How much IQ to discard after a retune or a rate change: samples already
/// in flight from the device belong to the old setting, and drawn at the new
/// one they smear a signal sideways across the waterfall. Not measured on
/// any device here.
const _settleSeconds = 0.1;

class SdrSpectrum {
  final SdrConfig config;
  final SdrTuner tuner;
  final SpectrumSink? sink;
  final SdrSink? vfo;

  /// The sample rates the device runs at, ascending; each is one span. With
  /// [serverSweeps], the full widths of the sweeps the server offers instead.
  final List<int> rates;

  /// The device delivers finished sweeps ([addSweep]) rather than IQ: they
  /// cover exactly the width asked for, so nothing is trimmed, and they come
  /// at the server's pace, so there is no speed to choose.
  final bool serverSweeps;

  SdrSpectrum({
    required this.config,
    required this.tuner,
    required this.sink,
    required this.vfo,
    required this.rates,
    this.serverSweeps = false,
    int? initialRate,
  }) : assert(rates.isNotEmpty),
       _rate = initialRate ?? rates[rates.length ~/ 2];

  bool _wanted = false;
  bool get wanted => _wanted;

  int _rate;
  int get rate => _rate;

  /// The RF frequency at the middle of what the device is sampling — the
  /// device itself is told this plus [SdrConfig.offsetHz]. Null until there
  /// is a frequency to tune to.
  int? _centerHz;
  int? get centerHz => _centerHz;

  int _lastRetuneMillis = 0;

  late SpectrumSettings _settings = SpectrumSettings(
    mode: config.tuning == SdrTuning.ifTap ? SpectrumMode.center : SpectrumMode.fixed,
    spanHz: _halfWidthOf(_rate),
    refLevelDb: 0,
    speed: serverSweeps ? null : SpectrumSpeed.mid,
  );

  IqSpectrum? _fft;
  final _noise = NoiseFloor();
  Float32List _window = Float32List(0);
  int _filled = 0;
  int _skip = 0;

  /// Server sweeps still to discard after a retune: sent before it landed.
  int _dropSweeps = 0;

  int _halfWidthOf(int rate) => serverSweeps ? rate ~/ 2 : sdrVisibleHalfWidth(rate);

  SpectrumCapabilities get capabilities => SpectrumCapabilities(
    spansHz: [for (final rate in rates) _halfWidthOf(rate)],
    refMinDb: -30,
    refMaxDb: 30,
    refStepDb: 1,
    modes: config.tuning == SdrTuning.ifTap ? const {SpectrumMode.center} : const {SpectrumMode.center, SpectrumMode.fixed},
    speeds: serverSweeps ? const {} : const {SpectrumSpeed.slow, SpectrumSpeed.mid, SpectrumSpeed.fast},
    // An IF tap shows wherever the radio's own mixer puts it.
    canRecenter: config.tuning == SdrTuning.independent,
  );

  /// The settings and the device's starting point, sent once the protocol
  /// can take commands.
  void start() {
    if (_wanted) return;
    _wanted = true;
    tuner.setSampleRate(_rate);
    if (config.tuning == SdrTuning.ifTap) {
      if (_problem == null) _tune(config.ifHz, force: true);
    } else {
      _centerHz = null;
      _follow();
    }
    sink?.reportSpectrumSettings(_settings);
    _reportWaiting();
  }

  void stop() {
    if (!_wanted) return;
    _wanted = false;
    _restartWindow();
    _noise.reset();
    // Closed by their caller as this scope stops; fed nothing more meanwhile.
    _subs.clear();
    sink?.reportSpectrumProblem(null);
  }

  /// The sweeps beyond this one ([openSub]), each from the same IQ.
  final _subs = <SdrSubScope>{};

  /// IQ still to pass by after a retune or a rate change before the sweeps beyond this one see it:
  /// apart from this sweep's own gaps between windows, which they do not share.
  int _subSettle = 0;

  /// Every sample converted, for the sweeps beyond this one: grown as needed and kept, since at
  /// megahertz a list a chunk is a garbage collector kept busy.
  Float32List _all = Float32List(0);

  /// The DC offset every zero-IF receiver has, followed over the chunks: this sweep draws over the
  /// spike at its middle bin, but a narrower sweep's band sits on the dial, which is where the SDR
  /// tunes its middle, and would draw it there as a carrier on the dial marker.
  double? _dcI, _dcQ;

  /// Who hears every sample of the IQ, its DC taken out, as the sweeps beyond this one do
  /// ([IqSession.listenIq]).
  final _iq = <IqListener>{};

  /// Null where there is no IQ to give: a server that sends finished sweeps, and an IF tap, whose
  /// centre is not where the radio is.
  void Function()? listenIq(IqListener listener) {
    if (serverSweeps || config.tuning == SdrTuning.ifTap) return null;
    _iq.add(listener);
    return () => _iq.remove(listener);
  }

  /// A sweep of its own for a narrower display, from every sample of the IQ, brought down to a band
  /// around the linked radio's dial until a display moves it. Null while this scope is not running,
  /// for a server that sends finished sweeps, which has no IQ to give, and for an IF tap, whose
  /// sweeps are relabelled around the dial and so are its own alone.
  SdrSubScope? openSub(SpectrumSink sink) {
    if (!_wanted || serverSweeps || config.tuning == SdrTuning.ifTap) return null;
    final sub = SdrSubScope(
      sink: sink,
      receiverHz: () => vfo?.linkedVfoHz?.round(),
      moveIq: (hz) => set(SpectrumRequest(centerHz: hz)),
      closed: _subs.remove,
    );
    _subs.add(sub);
    return sub;
  }

  bool set(SpectrumRequest request) {
    if (!_wanted) return false;
    final caps = capabilities;
    if (request.refLevelDb case final ref?) _report(_settings.copyWith(refLevelDb: caps.snapRef(ref)));
    if (request.speed case final speed? when caps.speeds.contains(speed)) {
      _report(_settings.copyWith(speed: speed));
      _restartWindow();
    }
    if (request.mode case final mode? when caps.modes.contains(mode)) {
      _report(_withWindow(_settings.copyWith(mode: mode)));
      _follow();
    }
    if (request.spanHz case final span?) {
      final rate = rates[caps.spansHz.indexOf(caps.snapSpan(span))];
      if (rate != _rate) {
        _rate = rate;
        tuner.setSampleRate(rate);
        _restartWindow(settle: true);
        _report(_withWindow(_settings.copyWith(spanHz: _halfWidthOf(rate))));
        recheck();
      }
    }
    // Only a window the app places, and only when it is not pinned to the
    // dial: in center mode the next sweep would put it straight back.
    if (request.centerHz case final hz? when caps.canRecenter && _settings.mode == SpectrumMode.fixed) _tune(hz, force: true);
    return true;
  }

  /// [count] complex samples, of which [convert] writes the ones asked for —
  /// samples `from` to `from + n` as interleaved I/Q floats into `into` at
  /// `at`. Most of a fast stream is never converted: a display shows a few
  /// thousand samples per sweep out of millions a second.
  ///
  /// With a sweep beyond this one open, every sample is converted: each brings the whole stream down
  /// to its own band.
  void feed(int count, void Function(int from, int n, Float32List into, int at) convert) {
    if (!_wanted) return;
    Float32List? forSubs;
    final centerBefore = _centerHz;
    if ((_subs.isNotEmpty || _iq.isNotEmpty) && count > 0) {
      if (_all.length < count * 2) _all = Float32List(count * 2);
      final all = _all;
      convert(0, count, all, 0);
      convert = (from, n, into, at) => into.setRange(at, at + n * 2, all, from * 2);
      forSubs = Float32List.sublistView(all, 0, count * 2);
    }
    final size = _fftSize;
    if (_window.length != size * 2) {
      _window = Float32List(size * 2);
      _filled = 0;
    }
    var i = 0;
    while (i < count) {
      if (_skip > 0) {
        final n = math.min(_skip, count - i);
        _skip -= n;
        i += n;
        continue;
      }
      final n = math.min(size - _filled, count - i);
      convert(i, n, _window, _filled * 2);
      _filled += n;
      i += n;
      if (_filled == size) {
        _filled = 0;
        _skip = math.max(0, _hop - size);
        // Only ever whole windows, so the transform has nothing of the last
        // one left in it to keep or clear.
        final fft = _fft?.size == size ? _fft! : (_fft = IqSpectrum(size: size, hop: size));
        fft.add(_window, _emit);
      }
    }
    // After this sweep's windows took their samples, since the sweeps beyond it take the DC out in
    // place; and only while the device is where it was: a sweep drawn just now can have moved it,
    // and these samples, taken before, would be labelled where it went.
    if (forSubs != null && centerBefore != null && _centerHz == centerBefore) _feedSubs(forSubs, centerBefore);
  }

  /// [all] taken with the device's middle at [center]; the DC is taken out in place.
  void _feedSubs(Float32List all, int center) {
    var from = 0;
    if (_subSettle > 0) {
      from = _subSettle.clamp(0, all.length ~/ 2);
      _subSettle -= from;
    }
    if (from * 2 >= all.length) return;
    final samples = from == 0 ? all : Float32List.sublistView(all, from * 2);
    var sumI = 0.0, sumQ = 0.0;
    for (var n = 0; n < samples.length; n += 2) {
      sumI += samples[n];
      sumQ += samples[n + 1];
    }
    final count = samples.length ~/ 2;
    // Followed over about 50 ms of samples, so a chunk of one sample, as an I/Q pair split between two
    // reads leaves, moves it as little as one sample should: a carrier off the middle averages out over
    // that, the offset does not.
    final weight = 1 - math.exp(-count / (_rate * 0.05));
    final dcI = _dcI = (_dcI ?? sumI / count) + (sumI / count - (_dcI ?? sumI / count)) * weight;
    final dcQ = _dcQ = (_dcQ ?? sumQ / count) + (sumQ / count - (_dcQ ?? sumQ / count)) * weight;
    for (var n = 0; n < samples.length; n += 2) {
      samples[n] -= dcI;
      samples[n + 1] -= dcQ;
    }
    for (final listener in _iq.toList()) {
      listener(samples, _rate, center);
    }
    for (final sub in _subs.toList()) {
      try {
        sub.feed(samples, rate: _rate, iqCenterHz: center, visibleHalfWidth: _halfWidthOf(_rate));
      } catch (e, st) {
        // Its own failure: this sweep, and the others, go on. Dropped by the station, so not fed again.
        ErrorReportingService.report(e, st, context: 'sdr:narrower-sweep');
        _subs.remove(sub);
        sub.fail(t.settings.station.spectrumSweepFailed);
      }
    }
  }

  /// Samples the device skipped: the sweeps beyond this one start their filters over rather than
  /// join the two sides of the gap.
  void skipped() {
    for (final sub in _subs) {
      sub.reset();
    }
  }

  /// The range the device can be tuned to changed — a wider span, or a
  /// server whose receiver another client moved — so the window is moved
  /// back inside it, rather than drawn where the device was not allowed to go.
  ///
  /// An IF tap is never moved: a sweep anywhere but the IF is not the dial's
  /// neighbourhood. It says so instead, and tunes back once it can — sending
  /// the IF again, since the server put the window elsewhere meanwhile.
  void recheck() {
    if (!_wanted) return;
    if (config.tuning == SdrTuning.ifTap) {
      _reportWaiting();
      if (_problem != null) {
        _centerHz = null;
      } else if (_centerHz != config.ifHz) {
        _tune(config.ifHz, force: true);
      }
      return;
    }
    if (_centerHz case final center?) _tune(center, force: true);
  }

  /// One sweep in dB, lowest frequency first, centred where the device is
  /// tuned, as wide as the current rate says.
  void addSweep(Float32List levels) {
    if (!_wanted) return;
    if (_dropSweeps > 0) {
      _dropSweeps--;
      return;
    }
    _emit(levels);
  }

  int get _hop => _rate ~/ _sweepsPerSecond[_settings.speed ?? SpectrumSpeed.mid]!;

  /// About 300 Hz a bin at 2.4 MHz: fine enough for a narrow `span`, and
  /// still a millisecond or two of work per sweep.
  int get _fftSize {
    var size = 1024;
    while (size < _rate ~/ 300 && size < 16384) {
      size <<= 1;
    }
    return size;
  }

  void _restartWindow({bool settle = false}) {
    _filled = 0;
    _skip = settle ? (_rate * _settleSeconds).round() : 0;
    if (settle) {
      _subSettle = _skip;
      for (final sub in _subs) {
        sub.reset();
      }
    }
    // Two sweeps at a server's usual 15 a second, about as long as the IQ
    // settle. Not measured on any server here.
    _dropSweeps = settle && serverSweeps ? 2 : 0;
  }

  void _emit(Float32List levels) {
    // Sweeps keep coming while the dial moves, so this is where the window
    // catches up with it.
    // Labelled where the samples were taken: a sweep that moves the window
    // was tuned to the old one, and drawn at the new it would put every
    // signal on it off by the move.
    final center = _centerHz;
    _follow();
    if (center == null || center != _centerHz) return;
    _reportWaiting();
    if (_problem != null || levels.length < 3) return;
    // The DC offset every zero-IF receiver has, as a spike at the middle bin
    // — exactly where the dial marker is drawn in center mode. Not in a
    // server's sweep, whose middle is wherever its window is: on a receiver
    // tuned elsewhere it is a signal, and at the dial in center mode.
    if (!serverSweeps) {
      final mid = levels.length ~/ 2;
      levels[mid] = (levels[mid - 1] + levels[mid + 1]) / 2;
    }
    final trim = serverSweeps ? 0 : (levels.length * sdrEdgeTrim).round();
    final shown = Float32List.sublistView(levels, trim, levels.length - trim);
    final half = _halfWidthOf(_rate);
    var labelCenter = center;
    if (config.tuning == SdrTuning.ifTap) {
      // The IF is where the dial is: the sweep is the dial's neighbourhood,
      // mirrored where the radio's mixer mirrors it.
      final dial = vfo?.linkedVfoHz;
      if (dial == null) return;
      labelCenter = dial.round();
    }
    final pooled = poolPeaks(shown, _maxPoints);
    if (config.tuning == SdrTuning.ifTap && config.ifInverted) _reverse(pooled);
    final range = _noise.update(pooled, refLevelDb: _settings.refLevelDb ?? 0, centerHz: labelCenter);
    if (range == null) return;
    sink?.reportSpectrum(
      SpectrumFrame(
        lowHz: labelCenter - half,
        highHz: labelCenter + half,
        levels: pooled,
        floorDb: range.floor,
        ceilingDb: range.ceiling,
        noiseDb: range.noise,
        atMillis: nowMillis(),
      ),
    );
  }

  /// Keeps the linked radio's dial in view. In center mode the window sits
  /// on the dial; in fixed mode it moves only when the dial leaves it, so a
  /// panel's `follow` can place it with margins and is not fought over.
  void _follow() {
    if (!_wanted || config.tuning == SdrTuning.ifTap) return;
    final dial = vfo?.linkedVfoHz?.round();
    final center = _centerHz;
    if (dial == null) {
      _reportWaiting();
      return;
    }
    if (center == null) {
      _tune(dial, force: true);
      return;
    }
    final half = _halfWidthOf(_rate);
    final outside = dial < center - half || dial > center + half;
    // A dial that left the window is followed at once; the pacing is for a
    // knob turning inside it.
    if (outside) {
      _tune(dial, force: true);
    } else if (_settings.mode == SpectrumMode.center && dial != center) {
      _tune(dial);
    }
  }

  void _tune(int wanted, {bool force = false}) {
    final hz = _tunable(wanted);
    if (hz == _centerHz) return;
    // Real time: this paces commands to a real device.
    final now = realNowMillis();
    if (!force && now - _lastRetuneMillis < _minRetuneMillis) return;
    _lastRetuneMillis = now;
    final first = _centerHz == null;
    _centerHz = hz;
    tuner.tuneDevice(hz + config.offsetHz);
    _restartWindow(settle: true);
    if (first) _reportWaiting();
    _report(_withWindow(_settings));
  }

  /// The nearest RF frequency to [hz] the device can be centred on now.
  int _tunable(int hz) => tuner.tunable(hz + config.offsetHz) - config.offsetHz;

  /// Why the sweeps cannot be drawn as the dial's neighbourhood. An IF tap
  /// without an IF would send the device to 0 Hz. A frequency the device
  /// cannot reach — below its range, or outside what a server's receiver is
  /// tuned to — puts an IF tap's sweep somewhere else, and an independent
  /// window where the dial is not. Drawn anyway, the noise reads as a quiet
  /// band.
  String? get _problem {
    switch (config.tuning) {
      case SdrTuning.ifTap:
        if (config.ifHz <= 0) return t.settings.station.spectrumSdrNoIf;
        if (_tunable(config.ifHz) != config.ifHz) return t.settings.station.spectrumSdrUnreachable;
      case SdrTuning.independent:
        if (vfo?.linkedVfoHz?.round() case final dial? when (_tunable(dial) - dial).abs() > _halfWidthOf(_rate)) {
          return t.settings.station.spectrumSdrUnreachable;
        }
    }
    return null;
  }

  /// A receiver tuned against a radio has nothing to show until the radio
  /// says where it is.
  void _reportWaiting() {
    if (!_wanted) return;
    if (_problem case final problem?) {
      sink?.reportSpectrumProblem(problem);
      return;
    }
    final waiting = switch (config.tuning) {
      SdrTuning.independent => _centerHz == null,
      SdrTuning.ifTap => vfo?.linkedVfoHz == null,
    };
    sink?.reportSpectrumProblem(waiting ? t.settings.station.spectrumSdrNoRadio : null);
  }

  /// [settings] with the window's edges, which are reported only for a window
  /// the app holds still — in center mode, and on an IF tap, the window is
  /// wherever the dial is.
  SpectrumSettings _withWindow(SpectrumSettings settings) {
    final center = _centerHz;
    final fixed = config.tuning == SdrTuning.independent && settings.mode == SpectrumMode.fixed && center != null;
    final half = _halfWidthOf(_rate);
    return SpectrumSettings(
      mode: settings.mode,
      spanHz: settings.spanHz,
      lowHz: fixed ? center - half : null,
      highHz: fixed ? center + half : null,
      refLevelDb: settings.refLevelDb,
      speed: settings.speed,
    );
  }

  /// In place: each sweep's levels are a list of its own.
  static void _reverse(Float32List levels) {
    for (var i = 0, j = levels.length - 1; i < j; i++, j--) {
      final swap = levels[i];
      levels[i] = levels[j];
      levels[j] = swap;
    }
  }

  void _report(SpectrumSettings settings) {
    if (settings == _settings) return;
    _settings = settings;
    sink?.reportSpectrumSettings(settings);
  }
}
