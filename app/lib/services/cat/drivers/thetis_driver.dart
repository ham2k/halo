// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Drives an Apache Labs ANAN through Thetis, the SDR program that runs it,
// over Thetis's TCP/IP CAT server and its `ZZ` command set — see
// thetis_codec.dart, which holds the protocol.
//
// NOT VERIFIED AGAINST A RUNNING THETIS. Written from the CAT reference
// that ships with it; the troubleshooting note asks for a report.
//
// Polled, never pushed. `ZZAI1` would have Thetis announce a dial turn, but
// only behind a checkbox in its Setup, and it would change a setting the
// operator's other CAT clients share — the same server answers N1MM or
// WSJT-X on the same machine. Over TCP a poll costs nothing worth saving.

import 'dart:convert';
import 'dart:typed_data';

import '../adaptive_poller.dart';
import '../driver.dart';
import '../equipment.dart';
import '../telemetry_poller.dart';
import 'cat_ascii_codec.dart';
import 'cw_send_queue.dart';
import 'optional_read.dart';
import 'poll_config.dart';
import 'rated_power_config.dart';
import 'telemetry_config.dart';
import 'thetis_codec.dart';

class ThetisDriver extends EquipmentDriver {
  const ThetisDriver();

  static const defaultPort = thetisDefaultPort;

  @override
  String get key => 'thetis';

  @override
  String get name => 'Thetis (ANAN)';

  @override
  List<String> settableModes(Map<String, dynamic> config) => radioModeOrder(thetisModeCodes.keys);

  /// Thetis's CWX keyer takes text over `ZZKY` on every ANAN.
  @override
  bool get canKeyCw => true;

  // No meters: `ZZRM` reads them, but the reference gives no unit for its
  // answer and says its SWR works only while tuning. The telemetry is the
  // TX watch alone.
  @override
  int get telemetryWatchBytes => thetisTxWatchBytes;

  @override
  int get telemetryCycleBytes => thetisTxWatchBytes;

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => [
    ratedPowerConfigElement(),
    telemetryConfigElement(),
    pollConfigElement(),
  ];

  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => switch (key) {
    ratedWattsConfigKey => validateRatedWatts(value),
    telemetryIntervalConfigKey => validateTelemetryInterval(value),
    pollIntervalConfigKey => validatePollInterval(value),
    _ => null,
  };

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => ThetisSession(sink, config: config);
}

class ThetisSession implements ReadBackSession, SplitSession, PttSession, CwKeyerSession, RawCommandSession, MonitorLevelSession, RitXitSession {
  final EquipmentSink _sink;
  final Map<String, dynamic> _config;

  /// What Thetis's drive percentage is a share of.
  final num _ratedWatts;

  final _framer = AsciiCatFramer();

  late final AdaptivePoller _poller = AdaptivePoller(onPoll: _requestState, slow: idlePollIntervalFor(_config));

  late final TelemetryPoller _telemetry = TelemetryPoller(
    onPoll: (_) => _send(buildThetisReadVfoStatusCommand()),
    idleInterval: telemetryIntervalFor(_config, cycleBytes: thetisTxWatchBytes),
    txInterval: telemetryIntervalFor(_config, cycleBytes: thetisTxWatchBytes),
  );

  /// What was last reported upward, so a repeat can be told from a move.
  VfoReading? _lastReported;

  /// Whether the app keyed the radio, so [teardown] can unkey it.
  bool _keyedByUs = false;

  /// Whether Thetis has said its version on this connection — said once.
  bool _versionSaid = false;

  /// What CWX last said its speed is — the pace [_cwQueue] spaces chunks by.
  int? _keyerSpeed;

  /// `ZZKY` says only whether CWX's buffer is full, so the queue paces by
  /// arithmetic, as the Kenwood session does with `KY`.
  late final CwSendQueue _cwQueue = CwSendQueue(
    maxChunkLength: thetisKeyerMaxChars,
    send: (chunk) => _send(buildThetisSendCwCommand(chunk)),
    speedWpm: () => _keyerSpeed,
    onProgress: _sink.reportCwProgress,
  );

  ThetisSession(this._sink, {Map<String, dynamic> config = const {}}) : _config = config, _ratedWatts = ratedWattsFrom(config);

  /// The poller's current cadence — for tests.
  Duration get pollInterval => _poller.interval;

  @override
  Duration? get expectedUpdateInterval => _poller.interval;

  void _send(String command) => _sink.send(ascii.encode(command));

  /// An extension's raw commands, written as given: every `ZZ` answer names
  /// its command, so none is taken for another's.
  @override
  int? sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer}) {
    _rawGrace.sent();
    _sink.send(bytes);
    return null;
  }

  /// A raw command's `?;` names no command, and counted, would strike the
  /// monitor read.
  final _rawGrace = RawRefusalGrace();

  // ------------------------------------------------------------- reading

  @override
  void handleData(Uint8List chunk) {
    _poller.noteData();
    final text = ascii.decode(chunk, allowInvalid: true);
    // Not on the air: a refusal there may be of something Thetis will not
    // do while transmitting, and would cost the read for the connection.
    if (!_telemetry.transmitting && !_rawGrace.active && text.contains(thetisRefusal)) {
      _monitorRead.heardRefusal();
      _ritRead.heardRefusal();
      _xitRead.heardRefusal();
    }
    for (final frame in _framer.add(text)) {
      final command = thetisCommandOf(frame);
      if (command != null) _handle(command.command, command.params);
    }
  }

  void _handle(String command, String params) {
    switch (command) {
      case 'ZZFA':
        final freqHz = parseThetisFrequencyParams(params);
        if (freqHz != null) _report(VfoReading(freqKHz: freqHz / 1000));
      case 'ZZMD':
        final mode = parseThetisModeParams(params);
        // A code with no app mode (DSB, SPEC, DRM) is reported as nothing,
        // so the mode last shown is not overwritten with a wrong one.
        if (mode != null) _report(VfoReading(mode: mode));
        _inCw = mode == 'CW' || mode == 'CW-R';
        _reportMonitor();
      case 'ZZTM':
        if (parseThetisMonitorGainParams(params) case final gain?) {
          _monitorRead.reset();
          _monitorGain = gain;
          _reportMonitor();
        }
      case 'ZZMO' when params == '0' || params == '1':
        _monitorOn = params == '1';
        _reportMonitor();
      case thetisRitOn || thetisXitOn || thetisRitOffset || thetisXitOffset when _staleClarifierAnswer(command):
        return;
      case thetisRitOn || thetisXitOn when params == '0' || params == '1':
        _clarifierAnswered(command);
        _clarifiers[command] = params == '1';
        _reportRitXit();
      case thetisRitOffset || thetisXitOffset:
        if (parseThetisClarifierOffsetParams(params) case final hz?) {
          _clarifierAnswered(command);
          _clarifiers[command] = hz;
          _reportRitXit();
        }
      // Split, and VFO B, where Thetis transmits while it is (docs/design/station-model.md § 5.2).
      case 'ZZSP':
        final split = switch (params) {
          '0' => false,
          '1' => true,
          _ => null,
        };
        if (split == null) return;
        final went = split && _split != true;
        _split = split;
        if (went) _send('ZZFB;');
        _report(VfoReading(split: split, txFreqKHz: split ? _vfoBKHz : null));
      case 'ZZFB':
        final freqHz = parseThetisFrequencyParams(params);
        if (freqHz == null) return;
        _vfoBKHz = freqHz / 1000;
        if (_split == true) _report(VfoReading(split: true, txFreqKHz: _vfoBKHz));
      case 'ZZPC':
        final level = parseThetisDriveParams(params);
        if (level != null) _sink.reportPower(wattsForDriveShare(level, ratedWatts: _ratedWatts));
      case 'ZZXV':
        final transmitting = parseThetisTransmittingParams(params);
        if (transmitting != null && _telemetry.noteTransmitting(transmitting)) _sink.reportTransmitting(transmitting);
      case 'ZZKS':
        final wpm = parseThetisKeyerSpeedParams(params);
        if (wpm != null) {
          _keyerSpeed = wpm;
          _sink.reportKeyerSpeed(wpm);
        }
      case 'ZZVN' when !_versionSaid:
        _versionSaid = true;
        _sink.reportDiagnostic('Thetis ${params.trim()}');
    }
    _sink.reportAlive();
  }

  /// Reports upward, and tells the poller whether the radio is moving.
  void _report(VfoReading reading) {
    final merged = VfoReading(freqKHz: reading.freqKHz ?? _lastReported?.freqKHz, mode: reading.mode ?? _lastReported?.mode);
    // The first reading answers the question startUpdates asked; counting it
    // as movement would poll fast for a radio nobody is touching.
    final first = _lastReported == null;
    if (merged != _lastReported) {
      _lastReported = merged;
      if (!first) _poller.noteChange();
    }
    _sink.report(reading);
  }

  void _requestState() {
    _send(buildThetisReadFrequencyCommand());
    _send(buildThetisReadModeCommand());
    _send(buildThetisReadDriveCommand());
    _send('ZZSP;');
    if (_split == true) _send('ZZFB;');
    _readMonitor();
    _readRitXit();
  }

  // ------------------------------------------------------------- monitor

  /// Whether the radio is in CW; null until Thetis has said its mode.
  bool? _inCw;

  /// `ZZTM`'s 0–100 and `ZZMO`, as Thetis last said.
  int? _monitorGain;
  bool? _monitorOn;

  /// A Thetis older than `ZZTM` answers `?;`, and is not asked again.
  late final _monitorRead = OptionalRead(_sink, 'Thetis refuses ZZTM; transmit monitor not asked again', onGiveUp: _reportMonitor);

  /// With the drive, on every state poll. `ZZMO` first, so on connecting the
  /// gain is reported with its switch already known.
  void _readMonitor() {
    if (!_monitorRead.judge()) return;
    _monitorRead.sent();
    _send(buildThetisReadMonitorCommand());
    _send(buildThetisReadMonitorGainCommand());
  }

  /// The gain, or 0 while MON is off — the gain alone until `ZZMO` is
  /// answered. Null in CW: `ZZTM` is the voice monitor, and Thetis's
  /// sidetone a setting of its own.
  double? get _monitorLevel {
    final gain = _monitorGain;
    if (_inCw != false || gain == null || !_monitorRead.available) return null;
    return _monitorOn == false ? 0 : gain / 100;
  }

  void _reportMonitor() {
    if (_sink case final MonitorLevelSink sink) sink.reportMonitorLevel(_monitorLevel);
  }

  /// Sets the gain, then reads it back, as [setPower] does the drive.
  @override
  void setMonitorLevel(double level) {
    if (_inCw != false || !_monitorRead.available) return;
    final gain = receiveLevelOn(level, 100);
    _send(buildThetisSetMonitorGainCommand(gain));
    if (gain > 0 && _monitorOn != true) {
      _send(buildThetisSetMonitorCommand(true));
      _monitorOn = true;
    }
    _send(buildThetisReadMonitorGainCommand());
    _monitorGain = gain;
    _reportMonitor();
  }

  // ------------------------------------------------------------ RIT and XIT

  /// What Thetis last said of each of [thetisRitOn], [thetisXitOn], [thetisRitOffset] and
  /// [thetisXitOffset]: each clarifier keeps its own offset.
  final _clarifiers = <String, Object>{};

  /// RIT and XIT each, so a Thetis that refuses one keeps the other: a refusal names no command,
  /// and each is judged by whether its own answers came, as [OptionalRead.judge] does. One given
  /// up reads off and does not switch.
  late final _ritRead = OptionalRead(_sink, 'Thetis refuses ZZRT or ZZRF; RIT not asked again', onGiveUp: _reportRitXit);
  late final _xitRead = OptionalRead(_sink, 'Thetis refuses ZZXS or ZZXF; XIT not asked again', onGiveUp: _reportRitXit);

  OptionalRead _clarifierReadOf(String command) => command == thetisRitOn || command == thetisRitOffset ? _ritRead : _xitRead;

  static List<String> _clarifierPairOf(String command) =>
      command == thetisRitOn || command == thetisRitOffset ? const [thetisRitOn, thetisRitOffset] : const [thetisXitOn, thetisXitOffset];

  /// Which of each pair has answered since the pair was last asked. A pair's read is reset only
  /// once both have: one half answering beside a `?;` for the other would otherwise clear the
  /// refusal each poll, so the pair is asked forever and, with half its values missing, hides
  /// the other clarifier too.
  final _clarifiersHeard = <String>{};

  void _clarifierAnswered(String command) {
    _clarifiersHeard.add(command);
    if (_clarifierPairOf(command).every(_clarifiersHeard.contains)) _clarifierReadOf(command).reset();
  }

  RitXit? _ritXitReported;

  RitXit? get _ritXit {
    final rit = _ritRead.available, xit = _xitRead.available;
    if (!rit && !xit) return null;
    return switch ((
      rit ? _clarifiers[thetisRitOn] : false,
      xit ? _clarifiers[thetisXitOn] : false,
      rit ? _clarifiers[thetisRitOffset] : 0,
      xit ? _clarifiers[thetisXitOffset] : 0,
    )) {
      (final bool ritOn, final bool xitOn, final int ritHz, final int xitHz) => RitXit(
        rit: ritOn,
        xit: xitOn,
        ritHz: ritHz,
        xitHz: xitHz,
        ritSwitches: rit,
        xitSwitches: xit,
      ),
      _ => null,
    };
  }

  void _reportRitXit() {
    final ritXit = _ritXit;
    if (ritXit == _ritXitReported) return;
    _ritXitReported = ritXit;
    if (_sink case final RitXitSink sink) sink.reportRitXit(ritXit);
  }

  /// Reads of each clarifier command sent and not yet answered, and how many of those answers came
  /// from before a set: Thetis answers in turn, so a read asked before a set answers after it with
  /// what it had. Taken, that answer would pull the offset back, and a held key's next step would
  /// start there. Counted from each poll: a read Thetis never answers is not carried past it.
  final _clarifierReadsOut = <String, int>{};
  final _clarifierAnswersToSkip = <String, int>{};

  void _readClarifier(String command) {
    _clarifierReadsOut.update(command, (n) => n + 1, ifAbsent: () => 1);
    _send('$command;');
  }

  bool _staleClarifierAnswer(String command) {
    _clarifierReadsOut.update(command, (n) => n > 0 ? n - 1 : 0, ifAbsent: () => 0);
    final skip = _clarifierAnswersToSkip[command] ?? 0;
    if (skip == 0) return false;
    _clarifierAnswersToSkip[command] = skip - 1;
    return true;
  }

  /// With the monitor, on every state poll.
  void _readRitXit() {
    _clarifierReadsOut.clear();
    _clarifierAnswersToSkip.clear();
    for (final (read, commands) in [
      (_ritRead, [thetisRitOn, thetisRitOffset]),
      (_xitRead, [thetisXitOn, thetisXitOffset]),
    ]) {
      if (!read.judge()) continue;
      read.sent();
      _clarifiersHeard.removeAll(commands);
      commands.forEach(_readClarifier);
    }
  }

  /// Sets what differs, then reads each back, as [setMonitorLevel] reads its gain.
  @override
  void setRitXit(RitXit ritXit, {void Function()? refused}) {
    final now = _ritXit;
    if (now == null) return;
    for (final (command, set, differs) in [
      (thetisRitOn, buildThetisSetClarifierCommand(thetisRitOn, ritXit.rit), ritXit.rit != now.rit),
      (thetisRitOffset, buildThetisSetClarifierOffsetCommand(thetisRitOffset, ritXit.ritHz), ritXit.ritHz != now.ritHz),
      (thetisXitOn, buildThetisSetClarifierCommand(thetisXitOn, ritXit.xit), ritXit.xit != now.xit),
      (thetisXitOffset, buildThetisSetClarifierOffsetCommand(thetisXitOffset, ritXit.xitHz), ritXit.xitHz != now.xitHz),
    ]) {
      if (!differs || !_clarifierReadOf(command).available) continue;
      _clarifierAnswersToSkip[command] = _clarifierReadsOut[command] ?? 0;
      _send(set);
      _readClarifier(command);
    }
    _clarifiers.addAll({thetisRitOn: ritXit.rit, thetisXitOn: ritXit.xit, thetisRitOffset: ritXit.ritHz, thetisXitOffset: ritXit.xitHz});
    _reportRitXit();
  }

  bool? _split;
  double? _vfoBKHz;

  /// VFO B to [txFreqKHz], then split on; off, split alone. Read back behind.
  @override
  void setSplit(double? txFreqKHz) {
    if (txFreqKHz != null) {
      // Taken as where the other VFO is: the split flag's read-back, answered before the other VFO
      // is read again, would report the old one and move the app's transmit side back.
      _vfoBKHz = txFreqKHz;
      final digits = (txFreqKHz * 1000).round().toString().padLeft(thetisFrequencyDigits, '0');
      _send('ZZFB${digits.substring(digits.length - thetisFrequencyDigits)};');
    }
    _send('ZZSP${txFreqKHz == null ? 0 : 1};');
    _send('ZZSP;');
  }

  // ------------------------------------------------------------ commands

  @override
  void readBack() => _poller.pollNow();

  @override
  void setFrequency(double freqKHz) => _send(buildThetisSetFrequencyCommand((freqKHz * 1000).round()));

  /// Not over CAT: Thetis's VFO B takes the mode of the receiver it is on.
  @override
  void setSplitMode(String mode) {}

  @override
  void setMode(String mode) {
    final command = buildThetisSetModeCommand(mode);
    if (command != null) _send(command);
  }

  /// Sets the drive, then reads it back, so the value shown is Thetis's.
  @override
  void setPower(num watts) {
    _send(buildThetisSetDriveCommand(watts, ratedWatts: _ratedWatts));
    _send(buildThetisReadDriveCommand());
  }

  @override
  void setPtt(bool on) {
    // Set before a key and cleared only after an unkey: either one that
    // throws leaves [teardown] an unkey to send.
    _keyedByUs |= on;
    _send(buildThetisSetMoxCommand(on));
    _keyedByUs = on;
  }

  @override
  void sendCw(String text) => _cwQueue.enqueue(text);

  /// Empties the queue, and stops CWX mid-character with `ZZSS`.
  @override
  void stopCw() {
    _cwQueue.clear();
    _send(buildThetisStopCwCommand());
  }

  @override
  bool get cwSending => _cwQueue.sending;

  @override
  void dropQueuedCw(int id) => _cwQueue.dropPending(id);

  @override
  ({int min, int max}) get keyerSpeedRange => thetisKeyerSpeedRange;

  /// Sets, then reads back, so the value shown is what CWX took.
  @override
  void setKeyerSpeed(int wpm) {
    _send(buildThetisSetKeyerSpeedCommand(wpm));
    _send(buildThetisReadKeyerSpeedCommand());
  }

  @override
  void refreshKeyerSpeed() => _send(buildThetisReadKeyerSpeedCommand());

  // ------------------------------------------------------------ lifetime

  @override
  void startUpdates() {
    _framer.reset();
    _versionSaid = false;
    _monitorRead.reset();
    _ritRead.reset();
    _xitRead.reset();
    _clarifiers.clear();
    _clarifiersHeard.clear();
    _ritXitReported = null;
    _clarifierReadsOut.clear();
    _clarifierAnswersToSkip.clear();
    _send(buildThetisReadVersionCommand());
    _requestState();
    // Once, not per poll: CWX's speed moves only when someone sets it, and
    // a surface that shows it asks again first.
    _send(buildThetisReadKeyerSpeedCommand());
    _poller.start();
    _telemetry.start();
  }

  @override
  void stopUpdates() {
    _poller.stop();
    _telemetry.stop();
  }

  @override
  void teardown() {
    if (_keyedByUs) {
      // First, and sent even though the connection is closing: nothing else
      // will unkey this radio.
      _keyedByUs = false;
      _send(buildThetisSetMoxCommand(false));
    }
    _cwQueue.clear();
    stopUpdates();
    _framer.reset();
    _telemetry.dispose();
  }
}
