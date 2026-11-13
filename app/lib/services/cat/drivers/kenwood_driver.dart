// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Speaks Kenwood CAT (see kenwood_cat_codec.dart) over an already-open
// connection — serial, or TCP for the K4. Like every driver here it deals
// only in already-framed bytes handed to it by a transport.
//
// The protocol comes from published CAT references rather than from a
// capture. It has since been run against real hardware — a QRP Labs QMX and
// QCX-mini, Elecraft's KX2 and KX3, and Kenwood's TS-590SG and TS-480. None
// of those reports recorded the TS-2000-era layout, which is where the
// references still carry the risk, and why the one field no document settles
// is learned from the radio instead of assumed.
//
// That field is the mode's position inside the `IF` status packet. The
// widths ahead of it differ between the TS-2000-era layout and the
// TS-480/590/890 one, and getting it wrong would not fail — it would report
// a plausible wrong mode, forever, silently. So `IF` is read for its
// frequency (whose offset is stable across the line) and for nothing else
// until an explicit `MD;` answer has confirmed where the mode lives.
// The named K4 uses its documented K31 status layout instead, including
// the DATA submode; its power ranges also require a separate codec.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../../error_reporting_service.dart';
import '../adaptive_poller.dart';
import '../telemetry_poller.dart';
import '../transports/config_field_helpers.dart';
import '../driver.dart';
import '../equipment.dart';
import '../spectrum.dart';
import 'cat_ascii_codec.dart';
import 'cw_send_queue.dart';
import 'k3_codec.dart';
import 'kenwood_cat_codec.dart';
import 'k4_codec.dart';
import 'k4_receiver_codec.dart';
import 'k4_setting_switch.dart';
import 'k4_spectrum.dart';
import 'k4_shared_session_config.dart';
import 'keyer_config.dart';
import 'meter_calibration.dart';
import 'optional_read.dart';
import 'poll_config.dart';
import 'rated_power_config.dart';
import 'telemetry_config.dart';
import 'voice_activity_tracker.dart';

part 'k4_metering.dart';
part 'k4_spectrum_session.dart';
part 'k4_tuner.dart';
part 'kenwood_equipment.dart';
part 'kenwood_info_pacing.dart';
part 'kenwood_k3.dart';
part 'kenwood_lab599.dart';
part 'kenwood_meters.dart';

/// `IF;` out, and the ~38-byte status packet back — much the largest TX
/// watch of any driver here, because Kenwood is the only line with no
/// narrow question to ask (its `TX;` keys the radio).
const kenwoodTxWatchBytes = 41;

/// How many state polls go by between reads of the tuner: at the default
/// idle poll, one every fifteen seconds. The tuner moves when someone presses
/// a button, and a read on every poll would spend the link's time on an
/// answer that is almost always the last one again.
const kenwoodTunerReadEvery = 5;

/// How many state polls go by between reads of the receive filter — the
/// tuner's rate, for the tuner's reason. A mode change, the one time the
/// filter moves on its own, reads it at once.
const kenwoodPassbandReadEvery = 5;

/// How many state polls go by between reads of the antenna ports — the
/// tuner's rate, for the tuner's reason.
const kenwoodAntennaReadEvery = 5;

class KenwoodSession
    with _Lab599, _KenwoodMeters, _ElecraftK3, _KenwoodInfoPacing, _K4Metering
    implements
        ReadBackSession,
        CwKeyerSession,
        CwSidetoneSession,
        VoiceKeyerSession,
        ComputerAudioPttSession,
        AntennaTunerSession,
        PassbandSession,
        RadioAntennaSession,
        RawCommandSession,
        ReceiveLevelSession {
  @override
  final EquipmentSink _sink;
  final bool isK4;
  @override
  final bool remote;
  bool? _remoteTransmitting;

  @override
  bool get _transmitting => remote ? _remoteTransmitting == true : _telemetry.transmitting;

  bool _noteTransmitting(bool value) {
    if (isK4 && !value) _endK4Transmission();
    if (!remote) return _telemetry.noteTransmitting(value);
    final changed = _remoteTransmitting != value;
    _remoteTransmitting = value;
    return changed;
  }

  num? _pendingK4Power;
  Timer? _k4PowerTimeout;

  /// Set while the `PCX;` that follows a refused or expired power write is
  /// outstanding: that reply restores the app's value but must not also clear
  /// the refusal it was sent with — the next one does.
  bool _k4PowerResync = false;
  int? _k4Band;

  /// One diagnostic per connection: a status reply outside the K31 layout
  /// leaves mode and transmit state unreported, and nothing else says so.
  bool _k4InfoRejected = false;

  /// GPS sentences dropped for the TX-500 line: the LiNK500MP made for it
  /// can interleave its receiver's NMEA with the radio's CAT on one channel.
  late final SemicolonCatFramer _framer = isK4
      ? K4CatFramer()
      : KenwoodFramer(dropsNmea: modeDialect == KenwoodModeDialect.lab599, digitCommands: {if (k3) 'K3'});

  /// Auto-Information is the primary path; this covers what it can't — the
  /// radio's AI menu switched off, or a frame lost to line noise.
  late final AdaptivePoller _poller = AdaptivePoller(onPoll: _requestState, slow: idlePollIntervalFor(_config));

  /// Watches for the operator to key the rig, by asking for the `IF` packet
  /// that carries the flag — see [_handleInfo] — and on a TX-500 for `PT`
  /// besides, see [_watchLab599Ptt]. The meters an entry's calibration file
  /// gives a scale to are asked ahead of them, see [_readMeters]. The K4
  /// pushes transmit meters and reads its signal meter while receiving.
  @override
  late final TelemetryPoller _telemetry = TelemetryPoller(
    onPoll: (transmitting) {
      if (k3 && !_mayPoll()) return;
      if (!isK4) _readMeters(transmitting);
      _readK3Meters(transmitting);
      if (transmitting && _lab599) _readLab599Volts();
      if (_lab599) _watchLab599Ptt();
      _send(_info.request());
      if (isK4 && !transmitting) _readK4Signal();
    },
    idleInterval: _telemetryInterval(transmitting: false),
    txInterval: _telemetryInterval(transmitting: true),
  );

  Duration _telemetryInterval({required bool transmitting}) => telemetryIntervalFor(
    _config,
    cycleBytes:
        kenwoodTxWatchBytes +
        (isK4
            ? (transmitting ? 0 : _k4SignalExchangeBytes)
            : kenwoodMeterCycleBytes(_meterCalibration, transmitting: transmitting, capturing: _capturingMeters, lab599: _lab599, k3: k3)),
    baudRate: serialBaudRateOrNull(_config),
  );

  @override
  num? get _meterRatedWatts => _lab599 ? _lab599RatedWatts : null;

  /// What was last reported upward, so a repeat can be told from a move.
  @override
  VfoReading? _lastReported;

  /// What a specific radio's definition says its `IF` layout is, if anything.
  /// Used from the first packet — but still checked, see [_learnModeOffset].
  final int? declaredModeOffset;

  /// Where the mode sits inside an `IF` packet: declared, or confirmed by
  /// watching. Null means neither, and the session keeps reading mode from
  /// `MD;` — correct, just slower.
  int? _modeOffset;

  /// The mode code from the most recent `MD;` answer, held only until the
  /// next `IF` arrives to be measured against it. Cleared once used, so a
  /// stale reading can never confirm an offset for a mode the radio has
  /// since left.
  String? _pendingModeCode;

  /// How many separate `IF` packets have agreed on [_modeOffset]-to-be.
  /// One agreement is not enough: a mode code is a single character, and on
  /// any given packet several fields can happen to hold it. Requiring two
  /// sightings of the SAME position, each against a fresh `MD;`, is what
  /// makes a coincidence unlikely rather than merely improbable.
  int _offsetAgreements = 0;
  int? _candidateOffset;

  /// Nothing left to decide — learned and confirmed, declared and confirmed,
  /// or declared and contradicted. Stops the per-packet scan for the rest of
  /// the connection; a radio does not change its own `IF` layout mid-session.
  bool _settled = false;

  /// Where the last `IF` packet said the radio is operating, which decides
  /// whose frequency an `FA` or `FB` answer is. The poll asks `FA;` on every
  /// radio, and on one operating on VFO B (a QMX switched to it, say) that
  /// answer is the VFO the operator is not on: reported, the frequency
  /// alternates between the two on every poll, and each alternation is a QSY
  /// that wipes the entry being typed. Null until an `IF` has said, or on a
  /// layout not known well enough to read it — `FA` is believed then, as it
  /// always was.
  KenwoodVfo? _vfo;

  /// Whether [startUpdates] has run. [teardown] goes through [stopUpdates],
  /// which would otherwise write to a connection this session never
  /// configured — a superseded handshake, or an immediate disconnect.
  bool _started = false;

  static const _agreementsNeeded = 2;

  /// See [KenwoodDriver.cwDialectKey]. Null keys nothing: the session still
  /// implements [CwKeyerSession] — one class serves the line — and the
  /// service reads [EquipmentDriver.canKeyCwWith] before offering it.
  final KenwoodCwDialect? cwDialect;

  /// What the radio last said its keyer runs at — the pace [_cwQueue]
  /// spaces chunks by.
  int? _keyerSpeed;

  /// `KY` takes 24 characters and `KY;` only says whether the buffer is
  /// full, never when it empties — so the queue paces by arithmetic like
  /// the Icom and Yaesu sessions do (cw_send_queue.dart).
  late final CwSendQueue _cwQueue = CwSendQueue(
    maxChunkLength: kenwoodKeyerMaxChars,
    send: (chunk) {
      final dialect = cwDialect;
      if (dialect != null) _send(buildKenwoodSendCwCommand(dialect, chunk));
    },
    speedWpm: () => _keyerSpeed,
    onProgress: _sink.reportCwProgress,
  );

  /// See [KenwoodDriver.voiceDialectKey]. Null with no voice keyer, in which
  /// case [voiceMemoryCount] is zero whatever was declared.
  final KenwoodVoiceDialect? voiceDialect;
  final int _voiceMemories;

  @override
  final Duration voiceMemoryCeiling;

  /// Each dialect has its own "still going?": `PB;` on a Kenwood, `DA;` on
  /// the K4, `TQ;` (transmitting?) on a KX — see voice_activity_tracker.dart.
  late final VoiceActivityTracker _voice = VoiceActivityTracker(
    report: _sink.reportVoiceActivity,
    stop: stopVoice,
    ceiling: () => voiceMemoryCeiling,
    onCeiling: (limit) => _sink.reportDiagnostic('voice memory stopped at the ${limit.inSeconds} s ceiling'),
    poll: () {
      final command = switch (voiceDialect) {
        KenwoodVoiceDialect.pb => buildKenwoodReadVoicePlaybackCommand(),
        KenwoodVoiceDialect.k4 => buildK4ReadDigitalAudioCommand(),
        KenwoodVoiceDialect.kx || KenwoodVoiceDialect.k3 => buildElecraftReadTransmitQueryCommand(),
        null => null,
      };
      if (command != null) _send(command);
    },
  );

  KenwoodSession(
    this._sink, {
    this.isK4 = false,
    this.remote = false,
    this.declaredModeOffset,
    this.cwDialect,
    this.voiceDialect,
    this._voiceMemories = 0,
    this.voiceMemoryCeiling = voiceActivityCeiling,
    this.dataMode = false,
    this.dataSend = false,
    this.passbandDialect,
    this.antennaDialect,
    this.modeDialect,
    this.setsReceiveLevels = false,
    this.k3 = false,
    Map<String, dynamic> config = const {},
  }) : _modeOffset = declaredModeOffset,
       // ignore: prefer_initializing_formals
       _config = config;

  /// The node's merged config, kept for [_telemetry]'s cadence.
  @override
  final Map<String, dynamic> _config;

  /// See [KenwoodDriver.k3Key].
  final bool k3;

  @override
  bool get _k3 => k3;

  /// See [KenwoodDriver.dataModeKey].
  final bool dataMode;

  /// See [KenwoodDriver.dataSendKey].
  final bool dataSend;

  /// See [KenwoodDriver.modeDialectKey].
  @override
  final KenwoodModeDialect? modeDialect;

  /// Whether the DATA submode was last reported on, and the base mode it was
  /// last reported against — `MD` and `IF` never say DATA, so [_withData]
  /// combines them.
  bool _dataOn = false;
  String? _baseMode;

  String? _withData(String? mode) {
    if (mode == null || !dataMode) return mode;
    _baseMode = mode;
    return modeNameWithData(mode, data: _dataOn);
  }

  /// Where the mode is being read from, whether that was declared by the
  /// radio's own definition or worked out here — [declaredModeOffset] is what
  /// tells the two apart. Null means neither, and mode comes from `MD;`.
  ///
  /// Exposed for the developer-mode readout: a rig that defeats detection can
  /// then be diagnosed from a screenshot rather than a bench session.
  int? get modeOffset => _modeOffset;

  /// The cadence the poller has settled on — for tests, which otherwise
  /// could only infer it from timing.
  Duration get pollInterval => _poller.interval;

  /// Remote AI4 pushes changes; other links settle after the next poll.
  @override
  Duration? get expectedUpdateInterval => remote ? null : _poller.interval;

  @override
  void _send(String command) => _sink.send(ascii.encode(command));

  /// An extension's raw commands, written as given: every answer names the
  /// command it answers, so none is taken for another's.
  @override
  int? sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer}) {
    _rawGrace.sent();
    _sink.send(bytes);
    return null;
  }

  final _rawGrace = RawRefusalGrace();

  /// `IF` is in here, not only in [startUpdates], and that is what makes the
  /// offset learnable at all. It needs an `IF` paired with a FRESH `MD`
  /// answer, and the two ways those arrive are mutually exclusive: while
  /// Auto-Information is pushing, [AdaptivePoller] sees data and defers, so
  /// no `MD` is asked for; when the radio is quiet enough to poll, it is by
  /// definition not pushing. Asking for all three together is the only way
  /// the pair reliably occurs — otherwise the single `IF` from startUpdates
  /// is the only one that ever arrives on a radio with AI switched off.
  void _requestState() {
    if (isK4) {
      _send('IF;PCX;');
      _requestPassband();
      if (!remote) _k4Tuner?.poll();
      return;
    }
    // Until it answers. The protocol is a menu setting and does not change
    // while connected, but an `ID;` sent before the operator hands CAT to a
    // LiNK500MP goes unanswered — and without it `PT`, `VL` and DIG stay off.
    if (_lab599 && _lab599Protocol == null) _send(buildKenwoodReadIdCommand());
    _requestK3State();
    // DATA first: `MD` and `IF` are reported against the flag as it stands,
    // and a flag read after them would report the base mode alone in between.
    if (dataMode) _send(buildKenwoodReadDataModeCommand());
    _send(buildKenwoodReadFrequencyCommand());
    _send(buildKenwoodReadModeCommand());
    _send(buildKenwoodReadInfoCommand());
    _requestK3Vox();
    _send(buildKenwoodReadPowerCommand());
    _requestTuner();
    _requestPassband();
    _requestAntennas();
  }

  /// The last `AC` answer, and with it the receive-side AT [setTuner] hands
  /// back unchanged. Null until the radio has answered in Kenwood's shape —
  /// which is also what lets [setTuner] write on a radio whose `AC` means
  /// something else, or nothing: it never does.
  ({bool rxInline, bool txInline, bool tuning})? _tunerFlags;

  int _tunerPollsToSkip = 0;

  /// `AC;`, judged by the `?;`s heard while it is out with no `AC` answer
  /// back. Only the pair says "refused": a `?;` alone may answer any other
  /// question in the same poll, and an `AC` answer arriving after it proves
  /// it did.
  late final _tunerRead = OptionalRead(
    _sink,
    'radio refuses AC; no antenna tuner, not asked again',
    onGiveUp: () {
      _tunerFlags = null;
      _reportTuner(null);
    },
  );

  late final _K4Tuner? _k4Tuner = isK4 ? _K4Tuner(_sink, _send) : null;

  /// Every [kenwoodTunerReadEvery]th poll, first thing on a connection. The
  /// previous read is judged when the next falls due — by then its answer
  /// has long arrived if it was ever coming.
  ///
  /// The K3 has no `AC`; it reads its ATU from `DS` instead.
  void _requestTuner() {
    if (k3 ? !_k3CanReadTuner : !_tunerRead.available) return;
    if (_tunerPollsToSkip > 0) {
      _tunerPollsToSkip--;
      return;
    }
    _tunerPollsToSkip = kenwoodTunerReadEvery - 1;
    if (k3) {
      _readK3Tuner();
    } else if (_tunerRead.judge()) {
      _readTuner();
    }
  }

  void _readTuner() {
    _tunerRead.sent();
    _send(buildKenwoodReadTunerCommand());
  }

  @override
  void _reportTuner(TunerStatus? status) {
    if (_sink case final TunerSink sink) sink.reportTuner(status);
  }

  /// See [KenwoodDriver.passbandDialectKey]. Null reads and sets nothing.
  final KenwoodPassbandDialect? passbandDialect;

  /// See [KenwoodDriver.receiveLevelsKey].
  final bool setsReceiveLevels;

  @override
  ReceiveLevels get receiveLevels => (af: setsReceiveLevels, rf: setsReceiveLevels, mute: false);

  @override
  void setAfGain(double level) {
    if (setsReceiveLevels) _send(buildKenwoodSetAfGainCommand(receiveLevelOn(level, 255)));
  }

  @override
  void setRfGain(double level) {
    if (setsReceiveLevels) _send(buildKenwoodSetRfGainCommand(receiveLevelOn(level, 255)));
  }

  @override
  void setMute(bool muted) {}

  /// The filter as the radio last answered, in the mode now in use: width
  /// (`BW`, or `FW` in CW on the TS-590SG), AF centre (`IS`) and the TS-590SG's
  /// `SL`/`SH` indexes. Cleared on a mode change — the same number means
  /// another thing in another mode.
  int? _filterWidthHz;
  int? _filterCentreHz;
  int? _lowCutIndex;
  int? _highCutIndex;

  /// Settings that hold across modes: the CW pitch, and the TS-590SG's
  /// choice of what `SL`/`SH` mean in SSB and in SSB-DATA (true: width/shift).
  int? _cwPitchHz;
  bool? _ssbWidthShift;
  bool? _ssbDataWidthShift;

  /// What [_reportPassband] last said, and whether it has said anything.
  Passband? _passband;
  bool _passbandReported = false;

  int _passbandPollsToSkip = 0;

  /// The same refusal bookkeeping as the tuner's — see [_tunerRead].
  late final _passbandRead = OptionalRead(_sink, 'radio refuses its filter reads; passband not asked again', onGiveUp: _reportPassband);

  /// Every [kenwoodPassbandReadEvery]th poll, never while transmitting: the
  /// K3 line answers `?;` to commands it will not handle on the air, and two
  /// of those would stop the reads for the connection.
  void _requestPassband() {
    if (passbandDialect == null || !_passbandRead.available || _transmitting) return;
    if (_passbandPollsToSkip > 0) {
      _passbandPollsToSkip--;
      return;
    }
    _passbandPollsToSkip = kenwoodPassbandReadEvery - 1;
    if (_passbandRead.judge()) _readPassband();
  }

  /// Only the questions the current mode answers — the TS-590SG refuses `IS`
  /// and `FW` in SSB, an Elecraft `IS` in FM — so a refusal is never just a
  /// mode without a passband.
  void _readPassband() {
    final reads = _passbandReads(_lastReported?.mode);
    if (reads.isEmpty) {
      _passbandRead.cancel();
    } else {
      _passbandRead.sent();
    }
    reads.forEach(_send);
  }

  List<String> _passbandReads(String? mode) => switch ((passbandDialect, mode)) {
    (KenwoodPassbandDialect.elecraft, 'USB' || 'LSB') => [buildElecraftReadBandwidthCommand(), buildKenwoodReadShiftCommand()],
    (KenwoodPassbandDialect.elecraft, 'CW' || 'CW-R') => [buildElecraftReadBandwidthCommand(), buildKenwoodReadShiftCommand(), buildElecraftReadPitchCommand()],
    (KenwoodPassbandDialect.ts590sg, 'USB' || 'LSB' || 'DATA-USB' || 'DATA-LSB') => [
      buildKenwoodReadMenuCommand(mode!.startsWith('DATA') ? ts590sgSsbDataFilterMenu : ts590sgSsbFilterMenu),
      buildKenwoodReadLowCutCommand(),
      buildKenwoodReadHighCutCommand(),
    ],
    (KenwoodPassbandDialect.ts590sg, 'CW' || 'CW-R') => [
      buildKenwoodReadFilterWidthCommand(),
      buildKenwoodReadShiftCommand(),
      buildKenwoodReadMenuCommand(ts590sgCwPitchMenu),
    ],
    _ => const [],
  };

  /// Any answer proves the radio takes the filter reads, whatever refusals
  /// were taken for a lack of them before.
  void _passbandAnswered() {
    _passbandRead.reset();
    _reportPassband();
  }

  void _passbandModeChanged() {
    if (passbandDialect == null) return;
    _filterWidthHz = null;
    _filterCentreHz = null;
    _lowCutIndex = null;
    _highCutIndex = null;
    _reportPassband();
    if (_passbandRead.available) _readPassband();
  }

  /// The passband in the current mode, where the readings place it:
  ///
  /// - SSB: the AF passband IS the offset from the carrier — above it in USB,
  ///   mirrored below in LSB. The TS-590SG's SSB-DATA too; the Elecraft DATA
  ///   modes are not, their centre moving with a pitch and the displayed
  ///   frequency's meaning moving with the submode.
  /// - CW: only while the filter's AF centre sits on the pitch, which puts it
  ///   centred on the tuned frequency whichever side the radio receives on.
  ///   Shifted, the side decides where it lies, and neither reference says
  ///   which side `CW` and `CW-R` are.
  /// - Anything else: null, no reference placing it.
  Passband? _passbandNow() {
    final mode = _lastReported?.mode;
    if (!_passbandRead.available || mode == null) return null;
    if (mode == 'CW' || mode == 'CW-R') {
      final width = _filterWidthHz;
      if (width == null || _filterCentreHz == null || _filterCentreHz != _cwPitchHz) return null;
      return _around(0, width);
    }
    final base = dataModeBases[mode] ?? mode;
    if (base != 'USB' && base != 'LSB') return null;
    final audio = switch (passbandDialect) {
      KenwoodPassbandDialect.elecraft when base == mode => _around(_filterCentreHz, _filterWidthHz),
      KenwoodPassbandDialect.ts590sg => _ts590sgSsbAudio(data: base != mode),
      _ => null,
    };
    if (audio == null) return null;
    return base == 'LSB' ? Passband(-audio.highHz, -audio.lowHz) : audio;
  }

  static Passband? _around(int? centre, int? width) {
    if (centre == null || width == null) return null;
    final low = centre - width ~/ 2;
    return Passband(low, low + width);
  }

  Passband? _ts590sgSsbAudio({required bool data}) {
    final widthShift = data ? _ssbDataWidthShift : _ssbWidthShift;
    final low = _lowCutIndex, high = _highCutIndex;
    if (widthShift == null || low == null || high == null) return null;
    if (widthShift) return _around(ts590sgShiftsHz.elementAtOrNull(high), ts590sgWidthsHz.elementAtOrNull(low));
    final lowHz = ts590sgLowCutsHz.elementAtOrNull(low), highHz = ts590sgHighCutsHz.elementAtOrNull(high);
    return lowHz == null || highHz == null ? null : Passband(lowHz, highHz);
  }

  /// Only on a change, like the tuner: the poll restates the filter every
  /// few seconds.
  void _reportPassband() {
    final passband = _passbandNow();
    if (_passbandReported && passband == _passband) return;
    _passbandReported = true;
    _passband = passband;
    if (_sink case final PassbandSink sink) sink.reportPassband(passband);
  }

  /// See [KenwoodDriver.antennaDialectKey]. Null reads and sets nothing.
  final KenwoodAntennaDialect? antennaDialect;

  /// The ports as the radio last answered `AN` in [antennaDialect]'s shape.
  /// Null until it has — which is what keeps [setAntenna] from writing to a
  /// radio whose `AN` is not known to be this one.
  RadioAntennas? _antennas;

  int _antennaPollsToSkip = 0;

  /// The same refusal bookkeeping as the tuner's — see [_tunerRead].
  late final _antennaRead = OptionalRead(
    _sink,
    'radio refuses AN; antenna ports not asked again',
    onGiveUp: () {
      _antennas = null;
      _reportAntennas(null);
    },
  );

  /// Every [kenwoodAntennaReadEvery]th poll, never while transmitting — the
  /// passband's reason: a K3-line `?;` on the air would count as a refusal.
  void _requestAntennas() {
    if (antennaDialect == null || !_antennaRead.available || _transmitting) return;
    if (antennaDialect == KenwoodAntennaDialect.k3 && !_k3HasAntennaChoice) return;
    if (_antennaPollsToSkip > 0) {
      _antennaPollsToSkip--;
      return;
    }
    _antennaPollsToSkip = kenwoodAntennaReadEvery - 1;
    if (_antennaRead.judge()) _readAntennas();
  }

  void _readAntennas() {
    _antennaRead.sent();
    if (antennaDialect == KenwoodAntennaDialect.k3 && _k3Modules?.rxAntenna == true) _send(buildK3ReadRxAntennaCommand());
    _send(buildKenwoodReadAntennaCommand());
  }

  void _reportAntennas(RadioAntennas? antennas) {
    if (_sink case final RadioAntennaSink sink) sink.reportAntennas(antennas);
  }

  /// Reports upward, and tells the poller whether the radio is moving.
  void _report(VfoReading reading) {
    if (isK4 && reading.freqKHz != null) _k4Band = k4BandNumber(reading.freqKHz!);
    final merged = VfoReading(freqKHz: reading.freqKHz ?? _lastReported?.freqKHz, mode: reading.mode ?? _lastReported?.mode);
    // The FIRST reading is the answer to the question startUpdates just
    // asked, not the radio moving — counting it as movement would drop every
    // connection into fast polling for a radio nobody is touching.
    final first = _lastReported == null;
    final modeChanged = merged.mode != _lastReported?.mode;
    if (merged != _lastReported) {
      _lastReported = merged;
      if (!first) _poller.noteChange();
    }
    _sink.report(reading);
    if (modeChanged) _passbandModeChanged();
  }

  @override
  void handleData(Uint8List chunk) {
    // ASCII, and `allowInvalid` because a line-noise byte on a serial link
    // must not throw out of a stream callback; the framer simply will not
    // match it as a command.
    // Latin-1 for the K3, whose `DS` answer carries its icons as bytes with
    // the top bit set.
    final text = k3 ? latin1.decode(chunk) : ascii.decode(chunk, allowInvalid: true);
    // Before the framer, which drops `?;` — it has no letters to frame.
    // Not on the air: the K3 line answers `?;` to commands it will not handle
    // while transmitting, which says nothing about whether it has them.
    if (!_transmitting && !_rawGrace.active && text.contains(kenwoodRefusal)) {
      _tunerRead.heardRefusal();
      _passbandRead.heardRefusal();
      _antennaRead.heardRefusal();
    }
    final commands = _framer.add(text);
    if (_defersStatePoll(commands)) _poller.noteData();
    for (final command in commands) {
      _handle(command);
    }
  }

  /// Incoming data normally defers the next state poll.
  bool _defersStatePoll(List<AsciiCatCommand> commands) => true;

  void _handle(AsciiCatCommand command) {
    switch (command.command) {
      case 'FA' || 'FB':
        final vfo = command.command == 'FA' ? KenwoodVfo.a : KenwoodVfo.b;
        // `FB` only once an `IF` has said B is the one in use; `FA` unless one
        // has said it is not. See [_vfo].
        if ((_vfo ?? KenwoodVfo.a) != vfo) return;
        final freqHz = parseKenwoodFrequencyParams(command.params);
        // The radio reports exact Hz; everything above here speaks kHz.
        if (freqHz != null) _report(VfoReading(freqKHz: freqHz / 1000));

      case 'MD':
        if (isK4) {
          // MD has no DATA submode. Ask for the complete snapshot instead
          // of publishing a mode guessed from an old DT answer.
          if (RegExp(r'^[1-79]$').hasMatch(command.params)) _send('IF;');
          return;
        }
        if (_k3DataModeCode(command.params)) {
          _pendingModeCode = command.params;
          if (_k3Extended) _send(buildKenwoodReadInfoCommand());
          return;
        }
        final mode = parseKenwoodModeParams(command.params, dialect: modeDialect);
        if (mode == null) return;
        // The raw code, not one rebuilt from the name: `params` IS what the
        // radio sent, and round-tripping it through the name map would go
        // wrong the day two names share a code.
        _pendingModeCode = command.params;
        _report(VfoReading(mode: _withData(mode)));

      case 'IF':
        _handleInfo(command.params);

      case 'DT':
        if (isK4 && RegExp(r'^[0-3]$').hasMatch(command.params)) _send('IF;');

      case 'MI':
        _lineIn?.heard(command.params);

      case 'PC':
        if (isK4) {
          if (RegExp(r'^\d{3}$').hasMatch(command.params)) _readK4PowerRange();
          final power = parseK4Power(command.params);
          if (power == null) return;
          if (_transmitting) _noteK4PowerRange(command.params[3]);
          _sink.reportPower(power.watts);
          final pending = _pendingK4Power;
          _pendingK4Power = null;
          _k4PowerTimeout?.cancel();
          if (pending == null) {
            // Any later answer proves the radio is taking power commands, so a
            // refusal or timeout does not outlive it.
            if (_k4PowerResync) {
              _k4PowerResync = false;
            } else {
              _sink.reportProblem(null);
            }
          } else {
            final write = buildK4SetPowerCommand(pending, transverter: power.transverter);
            if (write == null) {
              _sink.reportProblem(t.settings.station.k4PowerRange);
            } else {
              _sink.reportProblem(null);
              _noteK4PowerWrite();
              _send(write);
              _send('PCX;');
            }
          }
          return;
        }
        final level = parseKenwoodPowerParams(command.params);
        if (level != null && k3) _k3SetWatts = level;
        if (level != null) _sink.reportPower(_lab599 ? lab599WattsForLevel(level, ratedWatts: _lab599RatedWatts) : level);

      case 'SM' when isK4 && !remote && _started && !_transmitting:
        _handleK4Signal(command.params);
      case 'TM' when isK4 && _started && _transmitting:
        _handleK4TxMeter(command.params);
      case 'SM' when !isK4:
        _handleSMeter(command.params);
      case 'RM' when !isK4:
        _handleMeterRead(command.params);
      case 'VL' when _lab599:
        _handleLab599Volts(command.params);

      case 'PT' when _lab599:
        _handleLab599Ptt(command.params);

      case 'OM' when k3:
        _handleK3Modules(command.params);
      case 'K3' when k3:
        _handleK3CommandMode(command.params);
      case 'DS' when k3:
        _handleK3Display(command.params);
      case 'TM' when k3:
        _handleK3MeterMode(command.params);
      case 'BG' when k3:
        _handleK3Bargraph(command.params);
      case 'SW' when k3:
        _handleK3Swr(command.params);
      case 'VX' when k3:
        _handleK3Vox(command.params);
      case 'AR' when antennaDialect == KenwoodAntennaDialect.k3:
        _handleK3RxAntenna(command.params);

      case 'KS':
        if (cwDialect == null) return;
        final wpm = parseKenwoodKeyerSpeedParams(command.params);
        if (isK4 && wpm != null && (wpm < 8 || wpm > 100)) return;
        if (wpm != null) {
          _keyerSpeed = wpm;
          _sink.reportKeyerSpeed(wpm);
        }

      // Answers to [_voice]'s polls, each dialect its own: "going" confirms,
      // "not going" ends — a refusal when nothing confirmed first.
      case 'PB':
        if (voiceDialect != KenwoodVoiceDialect.pb) return;
        final channel = parseKenwoodVoicePlaybackParams(command.params);
        if (channel == null) return;
        _voicePollSays(going: channel != 0);
      case 'DA':
        if (dataMode) {
          final on = parseKenwoodDataModeParams(command.params);
          if (on == null || on == _dataOn) return;
          _dataOn = on;
          final base = _baseMode;
          if (base != null) _report(VfoReading(mode: modeNameWithData(base, data: on)));
          return;
        }
        // Only the K4's: on a Kenwood `DA` is the DATA-mode command, whose
        // `DA0;` would otherwise read as "idle" and end a memory on the air.
        if (voiceDialect != KenwoodVoiceDialect.k4) return;
        final state = parseK4DigitalAudioParams(command.params);
        final activity = _voice.activity;
        if (state == null || activity == null) return;
        _voicePollSays(going: activity.recording ? state.recording : state.playing);
      case 'AT' when isK4:
        _k4Tuner!.heardMode(command.params);
      case 'TU' when isK4:
        _k4Tuner!.heardTune(command.params);
      case 'AC':
        // Never asked of the K4, whose command set is its own.
        if (isK4) return;
        final flags = parseKenwoodTunerParams(command.params);
        if (flags == null) return;
        _tunerFlags = flags;
        // A radio that answers has a tuner, whatever refusals were taken for
        // one before.
        _tunerRead.reset();
        // Only the transmit side counts as in line: the receive-side AT alone
        // matches nothing the transmitter sees.
        _reportTuner(
          flags.tuning
              ? TunerStatus.tuning
              : flags.txInline
              ? TunerStatus.inline
              : TunerStatus.bypassed,
        );

      case 'AN':
        final antennas = _parseAntennas(command.params);
        if (antennas == null) return;
        _antennas = antennas;
        _antennaRead.reset();
        _reportAntennas(antennas);

      // The receive filter, each answer only in the dialect that asks for it:
      // the same letters elsewhere carry other units, or other meanings.
      case 'BW' when passbandDialect == KenwoodPassbandDialect.elecraft:
        final hz = parseElecraftBandwidthParams(command.params);
        if (hz == null) return;
        _filterWidthHz = hz;
        _passbandAnswered();
      case 'CW' when passbandDialect == KenwoodPassbandDialect.elecraft:
        final hz = parseElecraftPitchParams(command.params);
        if (hz == null) return;
        _cwPitchHz = hz;
        _passbandAnswered();
      case 'IS' when passbandDialect != null:
        final hz = parseKenwoodShiftParams(command.params, k4: isK4);
        if (hz == null) return;
        _filterCentreHz = hz;
        _passbandAnswered();
      case 'FW' when passbandDialect == KenwoodPassbandDialect.ts590sg:
        final hz = parseKenwoodFilterWidthParams(command.params);
        if (hz == null) return;
        _filterWidthHz = hz;
        _passbandAnswered();
      case 'SL' || 'SH' when passbandDialect == KenwoodPassbandDialect.ts590sg:
        final index = parseKenwoodCutIndexParams(command.params);
        if (index == null) return;
        if (command.command == 'SL') {
          _lowCutIndex = index;
        } else {
          _highCutIndex = index;
        }
        _passbandAnswered();
      case 'EX' when passbandDialect == KenwoodPassbandDialect.ts590sg:
        final menu = parseKenwoodMenuParams(command.params);
        if (menu == null) return;
        // Settings outside the guide's lists are not guessed at.
        switch (menu.menu) {
          case ts590sgSsbFilterMenu when menu.value <= 1:
            _ssbWidthShift = menu.value == 1;
          case ts590sgSsbDataFilterMenu when menu.value <= 1:
            _ssbDataWidthShift = menu.value == 1;
          case ts590sgCwPitchMenu when menu.value <= 14:
            _cwPitchHz = 300 + 50 * menu.value;
          default:
            return;
        }
        _passbandAnswered();
      case 'ID' when _lab599:
        _lab599Identified(command.params);
      case 'ER':
        if (isK4) _sink.reportDiagnostic('K4 refused a command: ER${command.params}');
      case 'TX' || 'RX' when remote && command.params.isEmpty:
        // AI4 pushes these transitions for paddle and external PTT activity;
        // no IF snapshot or TQ reply is required to announce the change.
        final transmitting = command.command == 'TX';
        if (_noteTransmitting(transmitting)) _sink.reportTransmitting(transmitting);
      case 'TQ':
        if (voiceDialect != KenwoodVoiceDialect.kx && voiceDialect != KenwoodVoiceDialect.k3 && !remote) return;
        final transmitting = parseElecraftTransmitQueryParams(command.params);
        if (transmitting == null) return;
        if (remote) {
          if (_noteTransmitting(transmitting)) _sink.reportTransmitting(transmitting);
        } else {
          _voicePollSays(going: transmitting);
        }
      case 'PO' when remote:
        // The shared CAT framer splits the command after two characters.
        if (RegExp(r'^NG[0-9]*$').hasMatch(command.params)) _sink.reportAlive();
    }
    // Everything else is an acknowledgement or something we don't track;
    // ignoring them is what lets AI mode be noisy without harm.
  }

  void _handleInfo(String params) {
    _info.answered();
    if (isK4) {
      final info = parseK4Info(params);
      if (info == null) {
        if (!_k4InfoRejected) _sink.reportDiagnostic('K4 IF reply not in the K31 layout: "$params"');
        _k4InfoRejected = true;
        return;
      }
      _report(VfoReading(freqKHz: info.freqHz / 1000, mode: info.mode));
      if (_noteTransmitting(info.transmitting)) _sink.reportTransmitting(info.transmitting);
      return;
    }
    // Always safe: the eleven-digit frequency opens the packet on every
    // generation of the line.
    final freqHz = parseKenwoodInfoFrequency(params);
    final learned = _modeOffset;
    final mode = learned == null
        ? null
        : _k3InfoIsData(params, learned)
        ? _k3InfoDataMode(params, learned)
        : _withData(parseKenwoodInfoModeAt(params, learned, dialect: modeDialect));

    if (freqHz != null || mode != null) {
      _report(VfoReading(freqKHz: freqHz == null ? null : freqHz / 1000, mode: mode));
    }

    // The transmit flag rides in the same packet, one character ahead of the
    // mode — the only way to ask a Kenwood, whose `TX;` is the command that
    // keys the radio rather than a question about it. Only once the mode
    // offset is known, because that is what locates it: an unlearned layout
    // reports nothing rather than a character read from the wrong place.
    if (learned != null) {
      _vfo = parseKenwoodInfoVfoAfterMode(params, learned);
      final transmitting = parseKenwoodInfoTransmittingBeforeMode(params, learned);
      _meterTransmitSays(transmitting: transmitting);
      if (transmitting != null && _noteTransmitting(transmitting)) {
        _sink.reportTransmitting(transmitting);
      }
    }

    // Not `if (learned == null)`: a DECLARED offset arrives already set, and
    // gating on that would skip the very check that makes declaring one safe.
    _checkModeOffset(params);
  }

  /// Uses the radio as its own oracle: a `MD;` answer says what the mode IS,
  /// so the position holding that code in a packet from the same moment is
  /// where the mode lives.
  ///
  /// Learns when nothing was declared, polices when something was, and does
  /// nothing once a learned offset has settled.
  void _checkModeOffset(String params) {
    if (_settled) return;
    final code = _pendingModeCode;
    if (code == null) return;
    // Spent either way — a second IF must be matched against a fresh MD, or
    // two packets from one reading would "agree" without proving anything.
    _pendingModeCode = null;

    final offset = kenwoodModeOffsetIn(params, code);
    // Ambiguous (several fields hold that character) or absent: learn
    // nothing. Mode keeps coming from MD, which is correct, just slower.
    if (offset == null) return;

    final declared = declaredModeOffset;
    if (declared != null) {
      // Not learning any more — policing. A radio that contradicts what its
      // own definition claims is reporting the wrong mode right now, and this
      // is the only place that could ever notice.
      if (offset != declared) {
        _sink.reportDiagnostic('IF mode offset $declared declared, radio says $offset');
        // The declared index must not be read again. Noticing a wrong
        // declaration and going on parsing at it is the failure policing
        // exists to prevent: an index that happens to hold a valid mode code
        // reports a plausible wrong mode for the rest of the connection, with
        // one developer-only line as the only trace. Mode falls back to `MD;`
        // — correct, just slower — and this packet's own reading is corrected
        // from where the radio says the mode actually is, so the wrong one
        // just reported upward does not stand until the next poll.
        _modeOffset = null;
        // Read beside the contradicted index, so no more to be trusted than
        // the mode was.
        _vfo = null;
        _report(VfoReading(mode: _withData(parseKenwoodInfoModeAt(params, offset, dialect: modeDialect))));
        // Said once and done: the layout does not change mid-session, so
        // re-deciding it on every packet forever would add nothing.
        _settled = true;
        return;
      }
      // Enough agreements and the declaration is confirmed; stop scanning
      // every packet for the rest of the connection.
      if (++_offsetAgreements >= _agreementsNeeded) _settled = true;
      return;
    }

    if (offset != _candidateOffset) {
      _candidateOffset = offset;
      _offsetAgreements = 1;
      return;
    }
    if (++_offsetAgreements >= _agreementsNeeded) {
      _modeOffset = offset;
      _settled = true;
      _sink.reportDiagnostic('IF mode offset $offset (learned)');
    }
  }

  @override
  void readBack() => _poller.pollNow();

  @override
  void setFrequency(double freqKHz) {
    if (isK4) {
      final band = k4BandNumber(freqKHz);
      // FA alone can strand VFO B above the TX low-pass filter (ER04).
      // Select the band as the front-panel BAND control does before tuning.
      if (band != null && band != _k4Band) _send('BN${band.toString().padLeft(2, '0')};');
      // CatService sends frequency, mode, frequency on a band change. Do
      // not recall the band again between the mode and that final frequency.
      _k4Band = band;
    }
    // The VFO the operator is on: tuning the other one moves nothing they hear.
    _send(buildKenwoodSetFrequencyCommand((freqKHz * 1000).round(), vfoB: _vfo == KenwoodVfo.b));
    if (remote) _send('IF;'); // AI4 omits changes made by this client.
  }

  @override
  void setMode(String mode) {
    // The K3 takes the K4's `MD`+`DT` pairs: the same documented codes.
    if (isK4 || k3) {
      final command = buildK4SetModeCommand(mode);
      if (command != null) {
        _send(command);
        _send('IF;');
      }
      return;
    }
    // A data mode is its base mode with the DATA submode on; a radio without
    // one is at least put in the base mode, rather than left in whatever a
    // band recall brought back.
    // DIG is a mode of its own in the LAB599 protocol, not a base plus a
    // submode.
    final ownCode = _digSettable && kenwoodCodeForMode(mode, dialect: modeDialect) != null;
    final dataBase = ownCode ? null : dataModeBases[mode.toUpperCase()];
    final base = dataBase ?? mode;
    // A mode the radio has no code for sends nothing, rather than a
    // malformed command it would silently reject.
    final command = buildKenwoodSetModeCommand(base, dialect: modeDialect);
    if (command == null) return;
    _send(command);
    // Stated either way wherever the base mode has a submode, so plain USB
    // after FT8 does not stay in USB-DATA.
    if (dataMode && dataModeBases.containsValue(base.toUpperCase())) {
      _send(buildKenwoodSetDataModeCommand(on: dataBase != null));
      // Taken as set: the next `MD`/`IF` would otherwise be reported against
      // the flag from before. A refused set is corrected by the next `DA;`.
      _dataOn = dataBase != null;
    }
  }

  @override
  void setPower(num watts) {
    if (_lab599) {
      // Read back: the level is clamped to 10–100%, and what is shown must be
      // what the radio took.
      _send(buildLab599SetPowerCommand(watts, ratedWatts: _lab599RatedWatts));
      _send(buildKenwoodReadPowerCommand());
      return;
    }
    if (!isK4) {
      _send(buildKenwoodSetPowerCommand(watts, maxWatts: ratedWattsFrom(_config)));
      return;
    }
    // Read the range each time: the operator can change to a transverter
    // band without a power response arriving before this request.
    _pendingK4Power = null;
    _k4PowerTimeout?.cancel();
    if (!watts.isFinite || watts < 0.0001 || watts > 110) {
      _sink.reportProblem(t.settings.station.k4PowerRange);
      _resyncK4Power();
      return;
    }
    _pendingK4Power = watts;
    _k4PowerTimeout = Timer(const Duration(seconds: 2), () {
      _pendingK4Power = null;
      _sink.reportProblem(t.settings.station.k4PowerTimeout);
      _resyncK4Power();
    });
    _send('PCX;');
  }

  /// Writes nothing until the radio has answered `AC` in Kenwood's shape: the
  /// write must carry the receive-side AT as the radio has it, and on a
  /// radio that never answered, `AC` is not known to be a tuner at all.
  /// Then reads back, so what is shown is what the radio took. A K3 holds
  /// its ATU key instead.
  @override
  void setTuner({required bool inline}) {
    if (k3) return _setK3Tuner(inline);
    if (_k4Tuner case final tuner?) {
      if (_started && !_transmitting && !_keyedByUs) tuner.setInline(inline);
      return;
    }
    final flags = _tunerFlags;
    if (flags == null) return;
    _send(buildKenwoodSetTunerCommand(rxInline: flags.rxInline, inline: inline));
    _readTuner();
  }

  @override
  bool get canStartTune => _k4Tuner?.canStart ?? (_tunerFlags != null);

  @override
  void startTune() {
    if (isK4) return startK4Tune(this);
    final flags = _tunerFlags;
    if (flags == null || _transmitting || flags.tuning) return;
    _send(buildKenwoodStartTuneCommand(rxInline: flags.rxInline));
    _readTuner();
  }

  /// P3 `0` with the transmit-side AT in line ends a tune. From the CAT
  /// manuals, not a capture.
  ///
  /// A K3 starts no tune, and its in line is a toggle of the ATU key: there
  /// it does nothing.
  @override
  void stopTune() {
    if (isK4) {
      stopK4Tune(this);
    } else if (!k3) {
      setTuner(inline: true);
    }
  }

  /// [owner] distinguishes the two secure receiver facades on a shared CAT link.
  void startK4Tune(Object owner) {
    final transmitting = remote ? _remoteTransmitting : _telemetry.known;
    if (!_started || transmitting != false || _keyedByUs) return;
    _k4Tuner?.start(owner);
  }

  void stopK4Tune(Object owner) => _k4Tuner?.stop(owner);

  /// Writes nothing until the radio has answered `AN` in [antennaDialect]'s
  /// shape, nothing while it is transmitting — no antenna relay moves under
  /// RF, and a refused switch is not queued for after the over — and nothing
  /// for a name the radio did not offer. Then reads back, so what is shown
  /// is what the radio took.
  ///
  /// The TS-590 receives on RX ANT or on the transmit port: [rx] naming the
  /// transmit port it is left on switches RX ANT out, and naming the other
  /// transmit port asks for a pairing the radio cannot make, so sets nothing.
  @override
  void setAntenna({String? rx, String? tx}) {
    final antennas = _antennas;
    if (antennas == null || _transmitting) return;
    final txIndex = tx == null ? -1 : kenwoodAntennaPorts.indexOf(tx);
    switch (antennaDialect) {
      case KenwoodAntennaDialect.twoPort:
        // One port for both: either names it.
        final port = txIndex >= 0 ? txIndex : (rx == null ? -1 : kenwoodAntennaPorts.indexOf(rx));
        if (port < 0) return;
        _send(buildKenwoodSetAntennaCommand(port + 1));
      case KenwoodAntennaDialect.ts590:
        final txAfter = txIndex >= 0 ? kenwoodAntennaPorts[txIndex] : antennas.tx;
        final rxAntenna = switch (rx) {
          ts590RxAntennaPort => true,
          final String name when name == txAfter => false,
          _ => null,
        };
        if (txIndex < 0 && rxAntenna == null) return;
        _send(buildTs590SetAntennaCommand(port: txIndex < 0 ? null : txIndex + 1, rxAntenna: rxAntenna));
      case KenwoodAntennaDialect.k3:
        if (!_setK3Antenna(antennas, rx: rx, tx: tx)) return;
      case null:
        return;
    }
    _readAntennas();
  }

  /// Writes nothing until the passband has been read in the current mode:
  /// that read is what says the dialect holds on this radio and, on the
  /// TS-590SG, whether `SL`/`SH` are cuts or width/shift right now. Then
  /// reads back, so what is shown is where the radio landed.
  ///
  /// SSB sets both edges — the TS-590SG to its nearest table entries, an
  /// Elecraft to width and centre — except on the K4, whose `IS` set format
  /// under the `K40` this driver selects is not settled, so it takes the
  /// width and keeps its centre. CW sets the width and keeps the shift: the
  /// centre is the pitch, an operator setting.
  @override
  void setPassband(Passband passband) {
    final mode = _lastReported?.mode;
    if (_passband == null || mode == null) return;
    final cw = mode == 'CW' || mode == 'CW-R';
    // The radio's AF edges: LSB mirrors them below the carrier.
    final lsb = mode == 'LSB' || mode == 'DATA-LSB';
    final low = lsb ? -passband.highHz : passband.lowHz;
    final high = lsb ? -passband.lowHz : passband.highHz;
    final centre = ((low + high) / 2).round();
    switch (passbandDialect) {
      case KenwoodPassbandDialect.elecraft:
        _send(buildElecraftSetBandwidthCommand(passband.widthHz));
        final setCentre = cw || isK4 ? null : buildElecraftSetCentreCommand(centre);
        if (setCentre != null) _send(setCentre);
      case KenwoodPassbandDialect.ts590sg when cw:
        _send(buildKenwoodSetFilterWidthCommand(ts590sgWidthsHz[nearestIndex(ts590sgWidthsHz, passband.widthHz)]));
      case KenwoodPassbandDialect.ts590sg:
        final widthShift = mode.startsWith('DATA') ? _ssbDataWidthShift : _ssbWidthShift;
        if (widthShift == true) {
          _send(buildKenwoodSetLowCutCommand(nearestIndex(ts590sgWidthsHz, passband.widthHz)));
          _send(buildKenwoodSetHighCutCommand(nearestIndex(ts590sgShiftsHz, centre)));
        } else {
          _send(buildKenwoodSetLowCutCommand(nearestIndex(ts590sgLowCutsHz, low)));
          _send(buildKenwoodSetHighCutCommand(nearestIndex(ts590sgHighCutsHz, high)));
        }
      case null:
        return;
    }
    _readPassband();
  }

  /// Without this read the app keeps showing, and logging, the power it asked
  /// for until the next poll — which AI traffic can defer indefinitely.
  void _resyncK4Power() {
    _k4PowerResync = true;
    _send('PCX;');
  }

  @override
  void sendCw(String text) {
    if (cwDialect != null) _cwQueue.enqueue(text);
  }

  /// Empties the queue and the radio's buffer both — each dialect has a
  /// terminator, unlike Yaesu's memory playback.
  @override
  void stopCw() {
    _cwQueue.clear();
    final dialect = cwDialect;
    if (dialect != null) _send(buildKenwoodStopCwCommand(dialect));
  }

  @override
  bool get cwSending => _cwQueue.sending;

  @override
  void dropQueuedCw(int id) => _cwQueue.dropPending(id);

  @override
  ({int min, int max}) get keyerSpeedRange => isK4 ? (min: 8, max: 100) : kenwoodKeyerSpeedRange(cwDialect ?? KenwoodCwDialect.elecraft);

  /// Sets, then reads back, so the value shown is what the radio took.
  @override
  void setKeyerSpeed(int wpm) {
    final dialect = cwDialect;
    if (dialect == null) return;
    _send(isK4 ? buildK4SetKeyerSpeedCommand(wpm) : buildKenwoodSetKeyerSpeedCommand(dialect, wpm));
    _send(buildKenwoodReadKeyerSpeedCommand());
  }

  /// Asks the radio for its keyer speed again — see [startUpdates].
  @override
  void refreshKeyerSpeed() {
    if (cwDialect != null) _send(buildKenwoodReadKeyerSpeedCommand());
  }

  @override
  int get voiceMemoryCount => switch (voiceDialect) {
    null => 0,
    // Until `OM` answers, the entry's count: a K3 with no KDVR3 then plays
    // nothing, which the `TQ` watch reads as a memory that did not go out.
    KenwoodVoiceDialect.k3 when _k3Modules?.voiceRecorder == false => 0,
    _ => _voiceMemories,
  };

  /// Only the K4 documents recording over CAT.
  @override
  bool get canRecordVoice => voiceDialect == KenwoodVoiceDialect.k4;

  void _voicePollSays({required bool going}) {
    if (going) {
      _voice.confirm();
    } else {
      _voice.endFromPoll();
    }
  }

  @override
  void playVoiceMemory(int n) {
    switch (voiceDialect) {
      case KenwoodVoiceDialect.pb:
      case KenwoodVoiceDialect.k4:
        _send(buildKenwoodPlayVoiceCommand(n));
      case KenwoodVoiceDialect.kx:
        buildKxPlayVoiceCommands(n).forEach(_send);
      case KenwoodVoiceDialect.k3:
        _send(buildK3PlayVoiceCommand(n));
      case null:
        return;
    }
    _voice.start(VoiceActivity(memory: n));
  }

  @override
  void recordVoiceMemory(int n) {
    if (!canRecordVoice) return;
    _send(buildK4RecordVoiceCommand());
    _voice.start(VoiceActivity(memory: n, recording: true));
  }

  /// On the K4 a recording is not a memory until saved: the stop is
  /// `DA0;` — the verb its reference gives for ending ANY digital-audio
  /// action, playback included, where `PB0;` is documented only as
  /// playback's — and then `DAMSn;` for the memory the recording was for.
  @override
  void stopVoice() {
    final activity = _voice.activity;
    if (activity == null) return;
    switch (voiceDialect) {
      case KenwoodVoiceDialect.pb:
        _send(buildKenwoodStopVoiceCommand());
      case KenwoodVoiceDialect.k4:
        _send(buildK4StopDigitalAudioCommand());
        if (activity.recording) _send(buildK4SaveVoiceCommand(activity.memory));
      case KenwoodVoiceDialect.kx || KenwoodVoiceDialect.k3:
        _send(buildKxStopVoiceCommand());
      case null:
        break;
    }
    _voice.end();
  }

  /// Whether the app keyed the radio, so [teardown] can unkey it.
  bool _keyedByUs = false;

  @override
  void setPtt(bool on) {
    // Set before a key and cleared only after an unkey: either one that
    // throws leaves [teardown] an unkey to send.
    _keyedByUs |= on;
    _send(buildKenwoodSetTxCommand(on));
    _send(_confirmKeying(remote));
    _keyedByUs = on;
  }

  /// A K4 over USB or its LAN CAT port takes the recording from its sound
  /// card only with MI on LINE IN (docs/design/cat.md § The computer's voice
  /// keyer). Not over the secure remote connection, whose audio is its own
  /// stream (K4SharedSession).
  late final K4SettingSwitch? _lineIn = isK4 && !remote
      ? K4SettingSwitch(command: 'MI', value: k4MicInputLineIn, send: _send, diagnose: _sink.reportDiagnostic, refused: _lineInRefused, radio: _radioIdentity)
      : null;

  /// The LINE IN set did not take on this connection: keyed plainly from
  /// now on, with the pane asking the operator to set the source.
  bool _lineInUnavailable = false;

  /// What the keyed message asked to be told if LINE IN does not take.
  void Function()? _onLineInRefused;

  String? get _radioIdentity => switch ((_config['host'], _config['port'])) {
    (final String host, _) when host.isNotEmpty => host,
    (_, final String port) when port.isNotEmpty => port,
    _ => null,
  };

  /// The radio is transmitting its mic, not the recording: unkeyed here at
  /// once, the message stopped, and the keyer's unkey puts MI back.
  void _lineInRefused(int read) {
    _lineInUnavailable = true;
    _sink.reportDiagnostic('the radio read MI$read after MI$k4MicInputLineIn: keyed plainly from now on, on this connection');
    // The Phone Keyer pane says the radio would not switch its audio.
    ErrorReportingService.report(K4SettingRefused('MI', read), StackTrace.current, context: 'k4:line-in-refused', told: true);
    setPtt(false);
    final refused = _onLineInRefused;
    _onLineInRefused = null;
    refused?.call();
  }

  /// While a restore is owed too, so the unkey after a refusal still puts
  /// MI back.
  @override
  bool get switchesToComputerAudio => dataSend || (_lineIn != null && (!_lineInUnavailable || _lineIn.owesRestore));

  /// DATA SEND for the message; `RX;` ends either kind of transmit, so the
  /// radio's source needs no putting back. A K4's MI does, after the unkey.
  @override
  void setPttWithComputerAudio(bool on, {void Function()? refused}) {
    final lineIn = _lineIn;
    if (lineIn != null) {
      _onLineInRefused = on ? refused : null;
      if (!on) {
        setPtt(false);
        return lineIn.afterUnkey();
      }
      if (_lineInUnavailable) return setPtt(true);
      final ahead = lineIn.beforeKey();
      if (ahead.isNotEmpty) _send(ahead);
      setPtt(true);
      final verify = lineIn.verify();
      if (verify.isNotEmpty) _send(verify);
      return;
    }
    if (!on || !dataSend) return setPtt(on);
    _keyedByUs = true;
    _send(kenwoodDataSendCommand);
  }

  @override
  void startUpdates() {
    _framer.reset();
    _k4Band = null;
    _pendingK4Power = null;
    _k4PowerResync = false;
    _k4InfoRejected = false;
    _remoteTransmitting = null;
    _resetK4Metering();
    _k4PowerTimeout?.cancel();
    _tunerFlags = null;
    _tunerPollsToSkip = 0;
    _tunerRead.reset();
    _filterWidthHz = _filterCentreHz = _lowCutIndex = _highCutIndex = _cwPitchHz = null;
    _ssbWidthShift = _ssbDataWidthShift = null;
    _passband = null;
    _passbandReported = false;
    _passbandPollsToSkip = 0;
    _passbandRead.reset();
    _antennas = null;
    _antennaPollsToSkip = 0;
    _antennaRead.reset();
    _lab599Protocol = null;
    _resetK3();
    _heldMeters.clear();
    _rawMeters.clear();
    _started = true;
    // K4n clears K2 meta mode; K31 explicitly includes the DATA submode in
    // IF. Do this before AI or any reads, on each USB or TCP connection.
    if (isK4) _send('K40;K31;');
    if (declaredModeOffset != null) {
      _sink.reportDiagnostic('IF mode offset $declaredModeOffset (declared)');
    }
    // RDY enables AI4; the meta-mode above selects this client's K31 layout.
    _send(remote ? 'RDY;' : buildKenwoodAutoInformationCommand(true));
    _requestState();
    if (remote) _k4Tuner?.poll();
    if (!remote) _telemetry.start();
    // Once, not per poll — the same reasoning as the Icom driver's: the
    // speed changes only when someone turns the knob, and the dialog that
    // shows it re-reads it when it opens.
    if (cwDialect != null) _send(buildKenwoodReadKeyerSpeedCommand());
    _lineIn?.settle();
    if (isK4) _startK4Metering();
    if (!remote) _poller.start();
  }

  @override
  void stopUpdates() {
    _k4Band = null;
    _pendingK4Power = null;
    _k4PowerResync = false;
    _clearK4TxMeter();
    _k4PowerTimeout?.cancel();
    _poller.stop();
    _telemetry.stop();
    // Leave the radio as we found it: AI persists across a disconnect, so a
    // logger that never turns it off leaves the rig chattering at whatever
    // connects next. Only if we turned it on — teardown reaches here for a
    // session that was superseded before it ever spoke.
    if (!_started) return;
    _started = false;
    _restoreK3CommandMode();
    _k4Tuner?.close();
    if (!remote) _send(buildKenwoodAutoInformationCommand(false));
    if (isK4) _send('TM0;');
  }

  @override
  void teardown() {
    if (_keyedByUs) {
      // First, and sent even though the connection is closing: nothing else
      // will unkey this radio.
      _keyedByUs = false;
      _send(buildKenwoodSetTxCommand(false));
    }
    _lineIn?.teardown(_send);
    _lineIn?.dispose();
    _cwQueue.clear();
    _voice.dispose();
    // Via stopUpdates, so "stop talking to the radio" is written once.
    stopUpdates();
    _telemetry.dispose();
  }
}
