// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Drives a radio through a TCI server — Thetis for an Apache Labs ANAN,
// ExpertSDR3 for a SunSDR — over the WebSocket transport. tci_codec.dart
// holds the protocol, tci_spectrum.dart the scope.
//
// NOT VERIFIED AGAINST A RUNNING SERVER. Written from the TCI 2.1 spec; the
// troubleshooting note asks for a report.
//
// Pushed, never polled: the server sends every change to every client, and
// a set from one client to all of them. What this session sends on its own
// is a read of the VFO every [_resyncEvery], so a server with nothing to
// say still answers inside the app's silence window (`catStaleAfter`).

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import '../driver.dart';
import '../equipment.dart';
import '../spectrum.dart';
import 'cw_send_queue.dart';
import 'rated_power_config.dart';
import 'tci_codec.dart';
import 'tci_spectrum.dart';

/// Well inside `catStaleAfter` (30 s), with room for a lost answer.
const _resyncEvery = Duration(seconds: 10);

class TciDriver extends EquipmentDriver with AlwaysOffersScope {
  const TciDriver();

  static const defaultPort = tciDefaultPort;

  @override
  String get key => 'tci';

  @override
  String get name => 'TCI';

  /// The server's IQ stream, whose FFT is the scope (tci_spectrum.dart).
  @override
  bool offersIqWith(Map<String, dynamic> config) => true;

  @override
  List<String> settableModes(Map<String, dynamic> config) => radioModeOrder(tciSettableModes);

  @override
  bool get canKeyCw => true;

  @override
  Set<RadioMeter> get telemetryMeters => const {RadioMeter.signalDbm, RadioMeter.powerOut, RadioMeter.swr};

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => [
    if (!overrides.containsKey(ratedWattsConfigKey)) ratedPowerConfigElement(),
  ];

  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => key == ratedWattsConfigKey ? validateRatedWatts(value) : null;

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => TciSession(sink, config: config);
}

class TciSession implements SplitSession, PttSession, CwKeyerSession, RawCommandSession, MultiScopeSession, IqSession, MonitorLevelSession, RitXitSession {
  final EquipmentSink _sink;

  /// What `DRIVE`'s 0–100 is a share of.
  final num _ratedWatts;

  final _framer = TciFramer();

  late final TciSpectrum _spectrum = TciSpectrum(
    send: _send,
    sink: switch (_sink) {
      final SpectrumSink sink => sink,
      _ => null,
    },
    frames: switch (_sink) {
      final BinaryFramesSink sink => sink.binaryFrames,
      _ => null,
    },
  );

  Timer? _resync;

  /// The server's `MODULATIONS_LIST`, its own spelling of each mode.
  List<String> _modulations = const [];

  String? _program;
  String? _protocolVersion;
  String? _device;

  /// Said once a connection, on `READY`.
  bool _identified = false;

  /// `TRX` and `TUNE` as last pushed: either is RF on the air.
  bool? _trx;
  bool? _tune;
  bool? _reportedOnAir;

  /// Whether the app keyed the radio, so [teardown] can unkey it.
  bool _keyedByUs = false;

  int? _keyerSpeed;

  /// The server queues macros itself, so a message goes whole and the queue
  /// only estimates when it is done, for the progress the status bar shows.
  late final CwSendQueue _cwQueue = CwSendQueue(
    maxChunkLength: tciCwMaxChars,
    send: (chunk) => _send(buildTciSendCwCommand(chunk)),
    speedWpm: () => _keyerSpeed,
    onProgress: _sink.reportCwProgress,
  );

  TciSession(this._sink, {Map<String, dynamic> config = const {}}) : _ratedWatts = ratedWattsFrom(config);

  /// Pushed: a change is reported as it happens.
  @override
  Duration? get expectedUpdateInterval => null;

  void _send(String command) => _sink.send(utf8.encode(command));

  /// An extension's raw commands, written as given: every TCI answer names
  /// its command, so none is taken for another's.
  @override
  int? sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer}) {
    _sink.send(bytes);
    return null;
  }

  // ------------------------------------------------------------- reading

  @override
  void handleData(Uint8List chunk) {
    for (final command in _framer.add(utf8.decode(chunk, allowMalformed: true))) {
      _handle(command);
      _sink.reportAlive();
    }
  }

  void _handle(TciCommand command) {
    final args = command.args;
    // Every state command names the receiver first; another receiver's is
    // another node's business.
    bool ours(int index) => args.length > index && int.tryParse(args[0]) == tciReceiver;
    switch (command.name) {
      case 'vfo' when ours(2) && int.tryParse(args[1]) == tciChannel:
        if (int.tryParse(args[2]) case final hz? when hz > 0) {
          _vfoHz = hz;
          _sink.report(VfoReading(freqKHz: hz / 1000));
        }
      // Split, and VFO B where it transmits (docs/design/station-model.md § 5.2): pushed with the
      // rest of the state on connect, and as either changes.
      case 'split_enable' when ours(1):
        final split = _split = tciBool(args[1]);
        _sink.report(VfoReading(split: split, txFreqKHz: split ? _splitVfoKHz : null));
      case 'vfo' when ours(2) && int.tryParse(args[1]) == tciSplitChannel:
        if (int.tryParse(args[2]) case final hz? when hz > 0) {
          _splitVfoKHz = hz / 1000;
          if (_split == true) _sink.report(VfoReading(split: true, txFreqKHz: _splitVfoKHz));
        }
      case 'modulation' when ours(1):
        // A mode with no app name (DSB, DRM) is reported as nothing, so the
        // mode last shown is not overwritten with a wrong one.
        final mode = tciModeFor(args[1]);
        if (mode != null) _sink.report(VfoReading(mode: mode));
        _inCw = mode == 'CW' || mode == 'CW-R';
        _reportMonitor();
      case 'mon_volume' when args.isNotEmpty:
        if (parseTciMonitorVolume(args[0]) case final level?) {
          _monitorVolume = level;
          _reportMonitor();
        }
      case 'mon_enable' when args.isNotEmpty:
        _monitorOn = tciBool(args[0]);
        _reportMonitor();
      case 'rit_enable' || 'xit_enable' || 'rit_offset' || 'xit_offset' when ours(1) && _staleClarifier(command.name, args[1]):
        return;
      case 'rit_enable' when ours(1):
        _ritOn = tciBool(args[1]);
        _reportRitXit();
      case 'xit_enable' when ours(1):
        _xitOn = tciBool(args[1]);
        _reportRitXit();
      case 'rit_offset' when ours(1):
        if (int.tryParse(args[1]) case final hz?) _ritHz = hz;
        _reportRitXit();
      case 'xit_offset' when ours(1):
        if (int.tryParse(args[1]) case final hz?) _xitHz = hz;
        _reportRitXit();
      case 'trx' when ours(1):
        _trx = tciBool(args[1]);
        _reportOnAir();
      case 'tune' when ours(1):
        _tune = tciBool(args[1]);
        if (_sink case final TuneCarrierSink sink) sink.reportTuneCarrier(_tune!);
        _reportOnAir();
      case 'drive' when ours(1):
        if (int.tryParse(args[1]) case final share? when share >= 0 && share <= 100) {
          _sink.reportPower(wattsForDriveShare(share, ratedWatts: _ratedWatts));
        }
      case 'cw_macros_speed' when args.isNotEmpty:
        if (int.tryParse(args[0]) case final wpm? when wpm >= tciKeyerSpeedRange.min && wpm <= tciKeyerSpeedRange.max) {
          _keyerSpeed = wpm;
          _sink.reportKeyerSpeed(wpm);
        }
      case 'rx_sensors' when ours(1):
        if (double.tryParse(args[1]) case final dbm? when dbm.isFinite) _sink.reportMeter(RadioMeter.signalDbm, dbm);
      case 'tx_sensors' when ours(4):
        // Read only on the air: what a transmitter "puts out" while
        // receiving is noise, and an SWR from it could raise the alarm.
        if (_reportedOnAir != true) break;
        if (double.tryParse(args[2]) case final watts? when watts.isFinite && watts >= 0) _sink.reportMeter(RadioMeter.powerOut, watts);
        if (double.tryParse(args[4]) case final swr? when swr.isFinite && swr >= 1) _sink.reportMeter(RadioMeter.swr, swr);
      case 'dds' when ours(1):
        if (int.tryParse(args[1]) case final hz?) _spectrum.dds(hz);
      case 'modulations_list':
        _modulations = [
          for (final name in args)
            if (name.isNotEmpty) name,
        ];
      case 'protocol' when args.length >= 2:
        _program = args[0];
        _protocolVersion = args[1];
      case 'device' when args.isNotEmpty:
        _device = args[0];
      case 'ready' when !_identified:
        _identified = true;
        _sink.reportDiagnostic(['TCI', ?_program, ?_protocolVersion, if (_device case final device?) '· $device'].join(' '));
    }
  }

  void _reportOnAir() {
    final onAir = (_trx ?? false) || (_tune ?? false);
    if (onAir == _reportedOnAir) return;
    _reportedOnAir = onAir;
    _sink.reportTransmitting(onAir);
  }

  // ------------------------------------------------------------- monitor

  /// Whether the receiver is in CW; null until the server has said its mode.
  bool? _inCw;

  /// `MON_VOLUME` as 0…1, and `MON_ENABLE`, as the server last said.
  double? _monitorVolume;
  bool? _monitorOn;

  /// The voice monitor, or 0 while it is off. Null in CW: TCI has no
  /// sidetone level, and a slider there would change nothing heard.
  double? get _monitorLevel {
    final volume = _monitorVolume;
    final on = _monitorOn;
    if (_inCw != false || volume == null || on == null) return null;
    return on ? volume : 0;
  }

  void _reportMonitor() {
    if (_sink case final MonitorLevelSink sink) sink.reportMonitorLevel(_monitorLevel);
  }

  /// Sets the volume and reads it back, as [setPower] does the drive: a set
  /// inside another client's hold on the parameter is dropped.
  @override
  void setMonitorLevel(double level) {
    if (_inCw != false) return;
    final volume = level.clamp(0.0, 1.0);
    _send(buildTciSetMonitorVolumeCommand(volume));
    if (volume > 0 && _monitorOn != true) {
      _send(buildTciSetMonitorEnableCommand(true));
      _monitorOn = true;
    }
    _send(buildTciReadMonitorVolumeCommand());
    _monitorVolume = volume;
    _reportMonitor();
  }

  // ------------------------------------------------------------ RIT and XIT

  /// Each switch and offset as the server last said; each clarifier keeps its own offset.
  bool? _ritOn, _xitOn;
  int? _ritHz, _xitHz;

  /// What [_reportRitXit] last said.
  RitXit? _ritXitReported;

  /// By lower-case name: read-backs sent and not yet answered, and the value last set. The server
  /// answers in turn, so while a held key's sets are in flight, an answer to an earlier one carries
  /// a value already left — taken, it would pull the clarifier back, and the next step would start
  /// there. Passed over unless it is the last read-back, which always stands: a set inside another
  /// client's hold shows what held.
  final _clarifierReadsOut = <String, int>{};
  final _clarifierWanted = <String, String>{};

  /// A switch as `true`/`false` whichever way the server spells it, an offset as its digits.
  static String _clarifierValue(String name, String value) => name.endsWith('_enable') ? '${tciBool(value)}' : value.trim();

  bool _staleClarifier(String name, String value) {
    final out = _clarifierReadsOut[name] ?? 0;
    if (out == 0) return false;
    _clarifierReadsOut[name] = out - 1;
    return out > 1 && _clarifierValue(name, value) != _clarifierWanted[name];
  }

  RitXit? get _ritXit => switch ((_ritOn, _xitOn, _ritHz, _xitHz)) {
    (final rit?, final xit?, final ritHz?, final xitHz?) => RitXit(rit: rit, xit: xit, ritHz: ritHz, xitHz: xitHz),
    _ => null,
  };

  void _reportRitXit() {
    final ritXit = _ritXit;
    if (ritXit == null || ritXit == _ritXitReported) return;
    _ritXitReported = ritXit;
    if (_sink case final RitXitSink sink) sink.reportRitXit(ritXit);
  }

  /// Sets what differs and reads each back, as [setMonitorLevel] does: a set inside another
  /// client's hold on the parameter is dropped, and the read shows what held.
  @override
  void setRitXit(RitXit ritXit, {void Function()? refused}) {
    final now = _ritXit;
    if (now == null) return;
    for (final (name, value, differs) in [
      (tciRitEnable, ritXit.rit, ritXit.rit != now.rit),
      (tciRitOffset, ritXit.ritHz, ritXit.ritHz != now.ritHz),
      (tciXitEnable, ritXit.xit, ritXit.xit != now.xit),
      (tciXitOffset, ritXit.xitHz, ritXit.xitHz != now.xitHz),
    ]) {
      if (!differs) continue;
      _send(buildTciSetReceiverCommand(name, value));
      _send(buildTciReadReceiverCommand(name));
      final key = name.toLowerCase();
      _clarifierReadsOut.update(key, (n) => n + 1, ifAbsent: () => 1);
      _clarifierWanted[key] = _clarifierValue(key, '$value');
    }
    _ritOn = ritXit.rit;
    _ritHz = ritXit.ritHz;
    _xitOn = ritXit.xit;
    _xitHz = ritXit.xitHz;
    _reportRitXit();
  }

  // ------------------------------------------------------------ commands

  @override
  void setFrequency(double freqKHz) => _send(buildTciSetVfoCommand((freqKHz * 1000).round()));

  bool? _split;
  double? _splitVfoKHz;

  @override
  void setSplit(double? txFreqKHz) {
    if (txFreqKHz != null) _send(buildTciSetSplitVfoCommand((txFreqKHz * 1000).round()));
    _send(buildTciSetSplitCommand(txFreqKHz != null));
  }

  /// A TCI receiver has one modulation for both its channels.
  @override
  void setSplitMode(String mode) {}

  @override
  void setMode(String mode) {
    final command = buildTciSetModulationCommand(mode, offered: _modulations);
    if (command != null) _send(command);
  }

  /// Sets the drive, then reads it back: a set inside another client's
  /// 200 ms hold on the parameter is dropped, and the read shows what held.
  @override
  void setPower(num watts) {
    _send(buildTciSetDriveCommand(driveShareFor(watts, ratedWatts: _ratedWatts)));
    _send(buildTciReadDriveCommand());
  }

  @override
  void setPtt(bool on) {
    // Set before a key and cleared only after an unkey: either one that
    // throws leaves [teardown] an unkey to send.
    _keyedByUs |= on;
    _send(buildTciSetTrxCommand(on));
    _keyedByUs = on;
  }

  @override
  void sendCw(String text) => _cwQueue.enqueue(text);

  @override
  void stopCw() {
    _cwQueue.clear();
    _send(buildTciStopCwCommand());
  }

  @override
  bool get cwSending => _cwQueue.sending;

  @override
  void dropQueuedCw(int id) => _cwQueue.dropPending(id);

  @override
  ({int min, int max}) get keyerSpeedRange => tciKeyerSpeedRange;

  @override
  void setKeyerSpeed(int wpm) {
    _send(buildTciSetKeyerSpeedCommand(wpm));
    _send(buildTciReadKeyerSpeedCommand());
  }

  @override
  void refreshKeyerSpeed() => _send(buildTciReadKeyerSpeedCommand());

  // ------------------------------------------------------------ spectrum

  @override
  String? get spectrumUnavailable => null;

  @override
  SpectrumCapabilities get spectrumCapabilities => _spectrum.capabilities;

  @override
  void startSpectrum() => _spectrum.start();

  @override
  void stopSpectrum() => _spectrum.stop();

  @override
  bool setSpectrum(SpectrumRequest request) => _spectrum.set(request);

  /// The receiver's VFO in Hz, as the server last said: where a sweep beyond
  /// the scope's own sits until a display moves it.
  int? _vfoHz;

  /// From the same IQ the scope receives already ([TciSpectrum.openSub]).
  @override
  SpectrumScope? openScope(SpectrumSink sink) => _spectrum.openSub(sink, receiverHz: () => _vfoHz);

  @override
  void Function()? listenIq(IqListener listener) => _spectrum.listenIq(listener);

  @override
  bool get scopesTakeAnySpan => true;

  // ------------------------------------------------------------ lifetime

  @override
  void startUpdates() {
    _framer.reset();
    _identified = false;
    _clarifierReadsOut.clear();
    _clarifierWanted.clear();
    // The server sends its state on connect unasked; these reads cover a
    // server that sends less, and are answered like any change.
    for (final read in [
      buildTciReadVfoCommand(),
      buildTciReadModulationCommand(),
      buildTciReadDriveCommand(),
      buildTciReadTrxCommand(),
      buildTciReadTuneCommand(),
      buildTciReadKeyerSpeedCommand(),
      buildTciReadDdsCommand(),
      buildTciReadMonitorVolumeCommand(),
      buildTciReadMonitorEnableCommand(),
      for (final name in [tciRitEnable, tciRitOffset, tciXitEnable, tciXitOffset]) buildTciReadReceiverCommand(name),
    ]) {
      _send(read);
    }
    _send(buildTciRxSensorsCommand(true));
    _send(buildTciTxSensorsCommand(true));
    _resync?.cancel();
    _resync = Timer.periodic(_resyncEvery, (_) => _send(buildTciReadVfoCommand()));
  }

  @override
  void stopUpdates() {
    _resync?.cancel();
    _resync = null;
  }

  @override
  void teardown() {
    if (_keyedByUs) {
      // First, and sent even though the connection is closing: nothing else
      // will unkey this radio.
      _keyedByUs = false;
      _send(buildTciSetTrxCommand(false));
    }
    _cwQueue.clear();
    _spectrum.teardown();
    // The meters are per client, but a server that outlives this socket
    // need not keep timing them for nobody.
    _send(buildTciRxSensorsCommand(false));
    _send(buildTciTxSensorsCommand(false));
    stopUpdates();
    _framer.reset();
  }
}
