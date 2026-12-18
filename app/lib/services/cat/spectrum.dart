// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio's panadapter, as the app sees it — docs/design/cat.md § Spectrum.
// Pure data and one session interface: no I/O, no Flutter widgets.
//
// Frames never cross the extension bridge. A sweep arrives up to thirty times
// a second with hundreds of points; the host paints it, and an extension only
// places the control and reads or sets the radio's scope settings.

import 'package:flutter/foundation.dart';

import 'driver.dart';

/// One sweep across [lowHz]..[highHz], left to right.
///
/// [levels] are dB on the radio's own scale, which is not dBm on any radio
/// here: an Icom reports half-dB steps of its screen, and a Flex mirrored
/// through DAX IQ is dB below full scale. [floorDb]..[ceilingDb] is the
/// range for drawing them, reported by the radio or estimated locally when
/// its display scale is unavailable. An operator's contrast setting moves
/// from there; it does not turn that scale into calibrated dBm.
@immutable
class SpectrumFrame {
  final int lowHz;
  final int highHz;
  final Float32List levels;
  final double floorDb;
  final double ceilingDb;

  /// The noise, on the levels' scale, settled as [NoiseFloor] settles it so
  /// what is placed by it holds still. Null where the source does not say.
  final double? noiseDb;

  /// App-clock millis ([nowMillis], never `DateTime.now()` — docs/design/time.md).
  final int atMillis;

  const SpectrumFrame({
    required this.lowHz,
    required this.highHz,
    required this.levels,
    required this.floorDb,
    required this.ceilingDb,
    this.noiseDb,
    required this.atMillis,
  });
}

/// Where the sweep sits: following the VFO, or between fixed edges.
enum SpectrumMode { center, fixed }

/// How fast the radio sweeps — the three settings every scope here offers.
enum SpectrumSpeed { slow, mid, fast }

/// The scope's window and display settings, as the driver last reported.
/// A driver may own local zoom and reference settings for a passive stream.
@immutable
class SpectrumSettings {
  final SpectrumMode mode;

  /// Half the width shown in [SpectrumMode.center] — what Icom calls the
  /// span, and what the radio's own menu shows as ±.
  final int? spanHz;

  /// The edges in [SpectrumMode.fixed]; null while centered.
  final int? lowHz;
  final int? highHz;

  final double? refLevelDb;
  final SpectrumSpeed? speed;

  const SpectrumSettings({this.mode = SpectrumMode.center, this.spanHz, this.lowHz, this.highHz, this.refLevelDb, this.speed});

  SpectrumSettings copyWith({SpectrumMode? mode, int? spanHz, int? lowHz, int? highHz, double? refLevelDb, SpectrumSpeed? speed}) => SpectrumSettings(
    mode: mode ?? this.mode,
    spanHz: spanHz ?? this.spanHz,
    lowHz: lowHz ?? this.lowHz,
    highHz: highHz ?? this.highHz,
    refLevelDb: refLevelDb ?? this.refLevelDb,
    speed: speed ?? this.speed,
  );

  @override
  bool operator ==(Object other) =>
      other is SpectrumSettings &&
      other.mode == mode &&
      other.spanHz == spanHz &&
      other.lowHz == lowHz &&
      other.highHz == highHz &&
      other.refLevelDb == refLevelDb &&
      other.speed == speed;

  @override
  int get hashCode => Object.hash(mode, spanHz, lowHz, highHz, refLevelDb, speed);

  @override
  String toString() => 'SpectrumSettings(${mode.name}, ±$spanHz, $lowHz..$highHz, ref $refLevelDb, ${speed?.name})';
}

/// What a request may ask for, per radio. A request outside it is clamped or
/// snapped by the session, never sent as-is: a radio answers an unknown span
/// with a NAK the session cannot tie back to the command that caused it.
@immutable
class SpectrumCapabilities {
  /// The half-widths the radio accepts, ascending.
  final List<int> spansHz;
  final double refMinDb;
  final double refMaxDb;
  final double refStepDb;
  final Set<SpectrumMode> modes;
  final Set<SpectrumSpeed> speeds;

  /// Whether [SpectrumRequest.centerHz] moves what the scope shows — a scope
  /// whose window the radio places independently of the VFO.
  final bool canRecenter;

  /// Whether the span is the app's to choose for its displays: the sweep is
  /// computed here, and a wider one changes nothing the operator sees on the
  /// radio itself. The app then runs it as wide as the widest display shown
  /// asks for, and each display crops it to its own width.
  final bool autoSpan;

  /// Whether, in fixed mode, a span sets the edges' width about the window
  /// the app places them on — an Icom whose Scroll-F edges the app writes.
  /// Elsewhere a fixed scope's width is its own, and a zoom leaves it be.
  final bool spanSetsEdges;

  /// The maximum full sweep width in Hz when the radio can resize its shared
  /// panadapter to cover a display window.
  final int? hardwareMaxWidthHz;

  const SpectrumCapabilities({
    required this.spansHz,
    required this.refMinDb,
    required this.refMaxDb,
    required this.refStepDb,
    this.modes = const {SpectrumMode.center},
    this.speeds = const {},
    this.canRecenter = false,
    this.autoSpan = false,
    this.spanSetsEdges = false,
    this.hardwareMaxWidthHz,
  });

  int snapSpan(int hz) => spansHz.reduce((a, b) => (a - hz).abs() <= (b - hz).abs() ? a : b);

  double snapRef(double db) => ((db.clamp(refMinDb, refMaxDb) - refMinDb) / refStepDb).round() * refStepDb + refMinDb;

  @override
  bool operator ==(Object other) =>
      other is SpectrumCapabilities &&
      listEquals(other.spansHz, spansHz) &&
      other.refMinDb == refMinDb &&
      other.refMaxDb == refMaxDb &&
      other.refStepDb == refStepDb &&
      setEquals(other.modes, modes) &&
      setEquals(other.speeds, speeds) &&
      other.canRecenter == canRecenter &&
      other.autoSpan == autoSpan &&
      other.spanSetsEdges == spanSetsEdges &&
      other.hardwareMaxWidthHz == hardwareMaxWidthHz;

  @override
  int get hashCode => Object.hash(
    Object.hashAll(spansHz),
    refMinDb,
    refMaxDb,
    refStepDb,
    Object.hashAllUnordered(modes),
    Object.hashAllUnordered(speeds),
    canRecenter,
    autoSpan,
    spanSetsEdges,
    hardwareMaxWidthHz,
  );
}

/// A change to the scope. Null fields are left as they are.
@immutable
class SpectrumRequest {
  final SpectrumMode? mode;
  final int? spanHz;
  final double? refLevelDb;
  final SpectrumSpeed? speed;

  /// Where to centre the window, for a scope that [SpectrumCapabilities.canRecenter].
  final int? centerHz;

  /// The minimum full width in Hz to cover about the radio's sweep centre.
  final int? hardwareWidthHz;

  /// Allow a narrower hardware sweep when it covers [hardwareWidthHz].
  final bool allowHardwareNarrowing;

  /// The widest bin in Hz the displays drawing a sweep can show without
  /// stretching it, for a sweep that sizes its own transform: it makes its
  /// bins no wider, as far as its speed lets it reach back in time. Asked
  /// with [spanHz], whose request it belongs to: null there is no display
  /// saying, and the sweep's own default.
  final double? binHz;

  const SpectrumRequest({
    this.mode,
    this.spanHz,
    this.refLevelDb,
    this.speed,
    this.centerHz,
    this.hardwareWidthHz,
    this.allowHardwareNarrowing = false,
    this.binHz,
  });
}

/// A session whose radio can stream its panadapter.
///
/// The scope runs only between [startSpectrum] and [stopSpectrum], which the
/// manager calls as the first display appears and the last one goes. A radio
/// streaming a sweep nobody draws is not free: on a serial line it is most of
/// the bandwidth the VFO and the keyer share.
abstract class SpectrumSession implements EquipmentSession {
  /// Why this connection cannot show a spectrum, in words for the operator,
  /// or null when it can.
  String? get spectrumUnavailable;

  SpectrumCapabilities get spectrumCapabilities;

  void startSpectrum();

  void stopSpectrum();

  /// False when the scope is not running, so nothing was sent: a change
  /// asked of a stopped scope is refused, not queued for whenever it runs.
  bool setSpectrum(SpectrumRequest request);
}

/// A session whose sweeps stop while its radio transmits for another of the
/// app's radios too: one FlexRadio's IQ, dropped for whichever slice keys it.
/// The quiet sweeps of a transmission ([CatService.spectrumFrames]) fill its
/// gap as they fill a transmitting radio's.
abstract class SpectrumSilencedSession implements SpectrumSession {
  /// Whether the radio is holding this session's sweeps back right now.
  bool get spectrumSilenced;
}

/// A session whose radio runs more than one sweep of the receiver at once,
/// each at its own span: a display at another span then draws a sweep of its
/// own rather than a crop of the widest (docs/design/cat.md § Several
/// scopes). Asked only where the span is the app's
/// ([SpectrumCapabilities.autoSpan]); the session's own scope is the widest.
abstract class MultiScopeSession implements SpectrumSession {
  /// Another sweep, reporting to [sink], running until [SpectrumScope.close];
  /// null where none can be opened now. One the radio turns down later says
  /// so through [SpectrumSink.reportSpectrumProblem], and is then closed by
  /// the caller.
  SpectrumScope? openScope(SpectrumSink sink);

  /// Whether a sweep beyond the session's own takes any span, as one
  /// transformed here from IQ does: each display narrower than the widest is
  /// then given its own width, where otherwise it is rounded up to the
  /// session's [SpectrumCapabilities.spansHz], as the session's own sweep is.
  bool get scopesTakeAnySpan;
}

/// IQ as a session receives it: [iq] interleaved I and Q, at [rate] complex
/// samples a second, centred on [centerHz]. Read at once: the list is reused.
typedef IqListener = void Function(Float32List iq, int rate, int centerHz);

/// A session whose scope is transformed here from IQ it receives, which it
/// hands on as it arrives: to a modem reading a band
/// (docs/design/modems.md § 10).
abstract class IqSession implements SpectrumSession {
  /// [listener] hears each block of IQ while the scope runs, until the
  /// returned function is called. Null where this connection's scope has no
  /// IQ to give: a server's own sweeps, an IF tap, a radio's own pan.
  void Function()? listenIq(IqListener listener);
}

/// A sweep beyond a [MultiScopeSession]'s own, with that session's
/// capabilities. It runs from its opening until [close], never restarted:
/// the session's scope stopping closes it.
abstract class SpectrumScope {
  /// Taken whenever the scope is open, and carried out once the radio has
  /// the sweep to change: its caller asks a span once per change.
  bool setSpectrum(SpectrumRequest request);
  void close();

  /// Whether the problem it said was the radio turning it down for want of
  /// one free, every panadapter in use, which another program closing one
  /// may clear: unlike a sweep that failed, it is asked for again after a
  /// wait.
  bool get turnedDown;
}

/// For a driver whose every session is a [SpectrumSession], whatever the
/// node's configuration.
mixin AlwaysOffersScope on EquipmentDriver {
  @override
  bool offersScopeWith(Map<String, dynamic> config) => true;
}

/// The sink calls a spectrum session reports through. Separate from
/// [EquipmentSink] so the drivers without a scope implement nothing new.
abstract class SpectrumSink {
  /// One sweep. Never stored in [EquipmentState]: it would notify every
  /// listener of the station thirty times a second.
  void reportSpectrum(SpectrumFrame frame);

  void reportSpectrumSettings(SpectrumSettings settings);

  /// Why a scope that should run cannot right now, in words for the
  /// operator — null once it can. For what changes with the radio's state
  /// (every DAX IQ channel taken); what is fixed for the connection is
  /// [SpectrumSession.spectrumUnavailable].
  void reportSpectrumProblem(String? message);
}
