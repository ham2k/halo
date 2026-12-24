// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart' show AudioEndpoint, AudioEngine, AudioOutput, HaloAudioException;
import 'package:halo_i18n/halo_i18n.dart';

import '../../error_reporting_service.dart';
import '../driver.dart';
import '../equipment.dart';
import '../spectrum.dart';
import '../transports/shared_connection.dart' show SharedConnectionOwner;
import 'cat_ascii_codec.dart';
import 'cw_send_queue.dart';
import 'k4_codec.dart';
import 'k4_receiver_codec.dart';
import 'k4_remote_audio.dart';
import 'k4_remote_codec.dart';
import 'k4_remote_talk.dart';
import 'k4_setting_switch.dart';
import 'k4_shared_session_config.dart';
import 'k4_spectrum_presenter.dart';
import 'kenwood_cat_codec.dart';
import 'kenwood_driver.dart';

part 'k4_shared_session_audio.dart';
part 'k4_shared_session_receiver.dart';

/// One CAT command owner for all logical receivers on a physical K4 link.
/// The connection pool alone owns its lifetime; receiver facades never close
/// the connection or initialize another AI stream, key queue, or TX owner.
class K4SharedSession implements EquipmentSink, SharedConnectionOwner, TunerSink, TuneCarrierSink, CwBreakInSink {
  final void Function(List<int>) _sendBytes;
  final Stream<K4RemotePanPacket> _pan;
  final Map<String, dynamic> _config;
  final Stream<K4RemoteAudioPacket>? _audio;

  /// Writes a transmit audio envelope; null where the connection carries
  /// none.
  final void Function(Uint8List envelope)? _sendAudio;

  /// Bytes the connection holds unsent, which the microphone keeps short.
  final int Function()? _audioBacklog;

  K4SharedSession({
    required void Function(List<int>) send,
    required this._pan,
    required Map<String, dynamic> config,
    this._audio,
    this._sendAudio,
    this._audioBacklog,
  }) : _sendBytes = send,
       _config = Map.of(config);

  late final _radio = KenwoodSession(
    this,
    isK4: true,
    remote: true,
    cwDialect: KenwoodDriver.cwDialectFrom(_config),
    voiceDialect: KenwoodDriver.voiceDialectFrom(_config),
    voiceMemories: KenwoodDriver.voiceMemoriesFrom(_config),
    voiceMemoryCeiling: voiceCeilingFromConfig(_config),
    config: _config,
  );
  final _framer = K4CatFramer();
  final _receivers = {for (final receiver in K4Receiver.values) receiver: _ReceiverState()};
  final _facades = <_K4ReceiverSession>{};
  final _global = <String, void Function(EquipmentSink)>{};
  StreamSubscription<K4RemotePanPacket>? _panSubscription;
  bool _started = false, _disposed = false, _closing = false, _panEnded = false;

  /// Reported once each: the scope keeps its estimated floor without a
  /// reference, and a pane its empty signal meter without a reading.
  bool _referenceRejected = false, _signalRejected = false;
  int _panEpoch = 0;
  bool? _diversity, _subOn;

  /// Whether the transmitter is on VFO B (`FT1`): Main's split, to where Sub is tuned.
  bool? _split;

  /// The sub receiver was turned on for a split ([_splitWantsSub]), and goes off as it ends.
  bool _subOnForSplit = false;
  int? _cwPitchHz;

  /// Main's RIT and XIT switches and the offset they share (`RT`, `XT`, `RO`), as the radio last
  /// said them. Main's alone: XIT moves the one transmitter, which is Main's, and Sub's own
  /// clarifier (`RT$`) is not offered.
  bool? _ritOn, _xitOn;
  int? _ritXitOffsetHz;

  /// `ML`'s level for each monitor class ([k4MonitorClass]), 0…100: one
  /// transmitter, so one of each for both receivers.
  final _monitorLevels = <int, int>{};

  /// The radio echoed an `ML` read back refused (`ML0?;`): not asked again on
  /// this connection.
  bool _monitorRefused = false;
  String? _problem;
  _K4ReceiverSession? _pttOwner;
  _K4ReceiverSession? _cwOwner, _voiceOwner;
  _K4ReceiverSession? _talkOwner;
  bool _talkKeyed = false, _transmitting = false;

  /// HaLo has just unkeyed and the radio has not reported since: AI4 leaves
  /// out this client's own unkey, so the transmitting it last reported is
  /// HaLo's over draining, not someone else's key the microphone must not
  /// take over.
  bool _ownOverEnding = false;

  /// The EM check was asked again after one went unanswered.
  bool _encodingRetried = false;

  /// The connection closed: a restore sent now would go nowhere, and stays
  /// owed to the next session instead.
  bool _audioStreamEnded = false;
  StreamSubscription<K4RemoteAudioPacket>? _audioSubscription;
  bool _rawAudioReady = false, _checkingRawAudio = false;

  /// EM kept raw between microphone overs ([_talkEncodingHold]).
  Timer? _encodingHold;

  /// The transmit-state read after a microphone over ([_checkUnkeyed]),
  /// waiting to go out, then waiting on its answer.
  Timer? _unkeyCheck;
  bool _unkeyCheckAsked = false;
  int _audioEncodingEpoch = 0;

  /// The connection's audio encoding: raw 16-bit while HaLo plays a
  /// message, listens, or talks over the connection.
  late final _encoding = K4SettingSwitch(
    command: 'EM',
    value: k4EncodeRaw16,
    send: _send,
    diagnose: reportDiagnostic,
    refused: _encodingRefused,
    radio: switch (_config['host']) {
      final String host when host.isNotEmpty => host,
      _ => null,
    },
  );

  /// The EM set did not take on this connection: no network audio on it
  /// until it reconnects — no voice keyer output, listening, or microphone.
  bool _audioRefused = false;

  @override
  EquipmentSession attach(EquipmentSink sink, {required String receiver}) {
    if (_disposed || _closing) throw StateError('K4 session is closed');
    final selected = parseK4Receiver(receiver);
    if (selected == null) throw ArgumentError.value(receiver, 'receiver');
    final facade = _K4ReceiverSession(this, sink, selected);
    _facades.add(facade);
    return facade;
  }

  void _start(_K4ReceiverSession facade) {
    if (_disposed || _closing || facade._disposed || facade._active) return;
    facade._active = true;
    if (!_started) {
      _started = true;
      _radio.startUpdates();
      if (_disposed) return;
      _send('FA;FB;MD;MD\$;DT;DT\$;DV;SB;FT;BW;BW\$;IS;IS\$;CW;RT;XT;RO;SMH1;');
      _encoding.settle();
    }
    for (final report in _global.values.toList()) {
      if (!facade._active || _disposed) return;
      report(facade.sink);
    }
    _publish(facade);
    _publishChannels();
    if (facade._active && !_disposed && (facade.receiver == K4Receiver.main || _subOn == true)) {
      _send('SMH${facade.receiver.suffix};');
    }
    if (facade._usable) _startLiveAudio(facade);
  }

  void _detach(_K4ReceiverSession facade) {
    facade._active = false;
    _detachLiveAudio(facade);
    if (_cwOwner == facade) {
      _cwOwner = null;
      _radio.stopCw();
    }
    if (_voiceOwner == facade) {
      _voiceOwner = null;
      _radio.stopVoice();
    }
    _radio.stopK4Tune(facade);
    // Ahead of the unkey: a packet after it keys the radio again.
    facade._output?.lost();
    if (_pttOwner == facade) {
      _pttOwner = null;
      _radio.setPtt(false);
      _restoreAudioEncoding();
    }
    facade.stopSpectrum();
  }

  bool get _sendsTransmitAudio => _sendAudio != null && !_audioRefused;

  /// Each receiver's keyer opens and closes its own output: one opening
  /// never cuts the other's message short.
  AudioOutput? _openTransmitAudio(_K4ReceiverSession facade, PcmDecoder decode) {
    final sendAudio = _sendAudio;
    if (sendAudio == null || _audioRefused || _disposed) return null;
    facade._output?.close();
    // Read now, so the key that follows needs no question first.
    _encoding.read();
    return facade._output = K4RemoteAudioOutput(send: sendAudio, decode: decode);
  }

  void _loseOutputs() {
    for (final facade in _facades) {
      facade._output?.lost();
    }
  }

  /// EM1 ahead of the key, and the connection's own EM back after the
  /// unkey. Audio packets arriving after `RX;` would key the radio again;
  /// the output sends none once its message ends, and the keyer unkeys after
  /// that.
  void _setPttWithComputerAudio(_K4ReceiverSession facade, bool on) {
    if (!on && _pttOwner != null && _pttOwner != facade) return;
    if (on) {
      _preemptTalk();
    } else if (_talkOwner != null) {
      return;
    }
    _pttOwner = on ? facade : null;
    final output = facade._output;
    if (!on) {
      _radio.setPtt(false);
      _ownOverEnding = true;
      return _restoreAudioEncoding();
    }
    // One transmitter: the other receiver's message stops as this one keys,
    // rather than both streams going out on it at once.
    for (final other in _facades) {
      if (other != facade && (other._output?.running ?? false)) other._output!.lost();
    }
    if (output == null || !output.isAlive) return _radio.setPtt(true);
    if (!_rawAudioReady && !_checkingRawAudio) {
      final ahead = _encoding.beforeKey();
      if (ahead.isNotEmpty) _send(ahead);
      output.keyed();
      _radio.setPtt(true);
      final verify = _encoding.verify();
      if (verify.isNotEmpty) _send(verify);
    } else {
      output.keyed();
      _radio.setPtt(true);
    }
  }

  /// The message stops with its output, and the keyer's unkey puts EM back.
  void _encodingRefused(int read) {
    _audioRefused = true;
    reportDiagnostic('the radio read EM$read after EM$k4EncodeRaw16: network audio is not offered again on this connection');
    // The Phone Keyer pane, or the receiver's audio row, says the radio is
    // not taking the audio.
    ErrorReportingService.report(K4SettingRefused('EM', read), StackTrace.current, context: 'k4:encoding-refused', told: true);
    _loseOutputs();
    _liveEncodingFailed();
  }

  K4Receiver? _binding(K4Receiver receiver) => receiver == K4Receiver.main
      ? K4Receiver.main
      : switch (_diversity) {
          true => K4Receiver.main,
          false => K4Receiver.sub,
          null => null,
        };

  void _send(String text) => send(ascii.encode(text));

  @override
  void send(List<int> bytes) {
    if (!_disposed) _sendBytes(bytes);
  }

  /// Called once by the physical connection, regardless of lease count.
  @override
  void handleData(Uint8List bytes) {
    if (_disposed || _closing) return;
    _radio.handleData(bytes);
    if (_disposed) return;
    for (final command in _framer.add(ascii.decode(bytes, allowInvalid: true))) {
      if (_disposed) return;
      _handle(command);
    }
  }

  void _handle(AsciiCatCommand command) {
    final sub = command.params.startsWith(r'$');
    final receiver = sub ? K4Receiver.sub : K4Receiver.main;
    final params = sub ? command.params.substring(1) : command.params;
    final state = _receivers[receiver]!;
    switch (command.command) {
      case 'FA' || 'FB':
        final frequency = parseKenwoodFrequencyParams(command.params);
        if (frequency == null) return;
        final target = _receivers[command.command == 'FA' ? K4Receiver.main : K4Receiver.sub]!;
        target.freqKHz = frequency / 1000;
        target.band = k4BandNumber(target.freqKHz!);
      case 'MD':
        if (!RegExp(r'^[1-79]$').hasMatch(params)) return;
        if (state.modeCode != params) {
          state.widthHz = state.centerHz = null;
          _send('BW${receiver.suffix};IS${receiver.suffix};');
        }
        state.modeCode = params;
        if (params == '6' || params == '9') {
          state.dataCode = null;
          _send('DT${receiver.suffix};');
        }
        _readMonitor(state);
      case 'DT':
        if (!RegExp(r'^[0-3]$').hasMatch(params)) return;
        state.dataCode = params;
        _readMonitor(state);
      case 'ML':
        if (params.endsWith('?')) {
          if (!_monitorRefused) reportDiagnostic('K4 refuses ML$params; no monitor level, not asked again');
          _monitorRefused = true;
        } else if (parseK4MonitorLevel(params) case final reading?) {
          _monitorLevels[reading.monitorClass] = reading.level;
        } else {
          return;
        }
      case 'DV':
        if (sub || (params != '0' && params != '1')) return;
        final changed = _diversity != null && _diversity != (params == '1');
        _diversity = params == '1';
        if (changed) {
          // Diversity copies mode/filter settings into B. AI4 omits our own
          // coupled changes, so cached B settings cannot describe the result.
          final secondary = _receivers[K4Receiver.sub]!;
          secondary.modeCode = secondary.dataCode = null;
          secondary.widthHz = secondary.centerHz = null;
          _readReceivers();
        }
      case 'SB':
        if (sub || (params != '0' && params != '1' && params != '3')) return;
        // The radio reports SB3 while the enabled Sub's mini-pan runs.
        // Diversity remains the independent DV setting.
        final wasOn = _subOn == true;
        _subOn = params != '0';
        // Turned off by someone else, it is theirs to turn on again.
        if (_subOn == false) _subOnForSplit = false;
        if (!wasOn && _subOn == true && _facades.any((facade) => facade._active && facade.receiver == K4Receiver.sub)) _send(r'SMH$;');
        _hearSplitSides();
      case 'FT':
        if (params != '0' && params != '1') return;
        final began = _split != true && params == '1';
        _split = params == '1';
        _splitWantsSub(began: began);
      case 'BW':
        final width = parseElecraftBandwidthParams(params);
        if (width == null) return;
        state.widthHz = width;
      case 'IS':
        final center = parseKenwoodShiftParams(params, k4: true);
        if (center == null) return;
        state.centerHz = center;
      case 'RT' || 'XT' || 'RO' when !sub && _staleRitXitAnswer(command.command, params):
        return;
      case 'RT' || 'XT':
        if (sub || (params != '0' && params != '1')) return;
        if (command.command == 'RT') {
          _ritOn = params == '1';
        } else {
          _xitOn = params == '1';
        }
      case 'RO':
        final match = RegExp(r'^([+-])(\d{4})$').firstMatch(params);
        if (sub || match == null) return;
        _ritXitOffsetHz = int.parse(match[2]!) * (match[1] == '-' ? -1 : 1);
      case 'CW':
        final pitch = parseElecraftPitchParams(params);
        if (pitch == null) return;
        _cwPitchHz = pitch;
      case 'TQ':
        _heardUnkeyCheck(params);
        return;
      case 'EM':
        _encoding.heard(params);
        // EM belongs to this client, so only something outside HaLo moves it
        // once set: what arrives after is no longer what HaLo decodes or
        // sends.
        if (_rawAudioReady && params != '$k4EncodeRaw16') {
          reportDiagnostic('the radio moved this connection to EM$params: live audio stops');
          _liveEncodingFailed();
        }
        return;
      case '#REF':
        final reference = parseK4SpectrumReference(params);
        if (reference == null) {
          if (!_referenceRejected) reportDiagnostic('K4 #REF reply not understood: "${command.params}"');
          _referenceRejected = true;
          return;
        }
        for (final facade in _facades.toList()) {
          if (facade.receiver == receiver) facade._presenter.heardReference(reference);
        }
        return;
      case 'SM':
        final signal = parseK4Signal(command.params);
        if (signal == null) {
          if (!_signalRejected) reportDiagnostic('K4 SM reply not read as dBm: "${command.params}"');
          _signalRejected = true;
          return;
        }
        for (final facade in _facades.toList()) {
          if (facade._active && facade.receiver == signal.receiver) facade.sink.reportMeter(RadioMeter.signalDbm, signal.dbm);
        }
        return;
      default:
        return;
    }
    for (final facade in _facades.toList()) {
      _publish(facade);
    }
    _publishChannels();
  }

  void _publish(_K4ReceiverSession facade) {
    if (_disposed || !facade._active) return;
    final binding = _binding(facade.receiver);
    if (binding != null) {
      final state = _receivers[binding]!;
      // Split is Main's: it transmits on VFO B, where Sub listens.
      final split = facade.receiver == K4Receiver.main ? _split : null;
      final reading = VfoReading(freqKHz: state.freqKHz, mode: state.mode, split: split, txFreqKHz: split == true ? _receivers[K4Receiver.sub]!.freqKHz : null);
      if (reading.freqKHz != null || reading.mode != null || reading.split != null) facade.sink.report(reading);
      if (_disposed || !facade._active) return;
      if (facade.sink case final PassbandSink sink) {
        sink.reportPassband(k4ReceiverPassband(mode: state.mode, widthHz: state.widthHz, centerHz: state.centerHz, cwPitchHz: _cwPitchHz));
      }
      if (_disposed || !facade._active) return;
      if (facade.receiver == K4Receiver.main && _ritXit != null) {
        if (facade.sink case final RitXitSink sink) sink.reportRitXit(_ritXit);
      }
      if (_disposed || !facade._active) return;
      // Nothing until the class's level is read: the slider keeps what it showed.
      if (facade.sink case final MonitorLevelSink sink) {
        if (_monitorRefused) {
          sink.reportMonitorLevel(null);
        } else if (_monitorLevels[state.monitorClass] case final level?) {
          sink.reportMonitorLevel(level / 100);
        }
      }
    }
    if (!_disposed && facade._active) {
      facade.sink.reportProblem(facade.receiver == K4Receiver.sub && _subOn == false ? t.settings.station.k4SubReceiverOff : _problem);
    }
  }

  /// Reads the level for the class a receiver's mode is now in, once each
  /// time it moves to another class: the operator may have moved it on the
  /// radio while another class was in use.
  void _readMonitor(_ReceiverState state) {
    final monitorClass = state.monitorClass;
    if (_monitorRefused || monitorClass == null || monitorClass == state.monitorAsked) return;
    state.monitorAsked = monitorClass;
    _send('ML$monitorClass;');
  }

  /// The level for the class of [receiver]'s mode, reported at once to every
  /// receiver in that class: AI4 leaves out this client's own changes.
  void _setMonitorLevel(K4Receiver receiver, double level) {
    final monitorClass = _receivers[receiver]!.monitorClass;
    if (_monitorRefused || monitorClass == null) return;
    final value = receiveLevelOn(level, 100);
    _send(buildK4SetMonitorLevelCommand(monitorClass, value));
    _monitorLevels[monitorClass] = value;
    for (final facade in _facades.toList()) {
      _publish(facade);
    }
  }

  void _readReceivers() => _send(r'FA;FB;MD;MD$;DT;DT$;BW;BW$;IS;IS$;');

  RitXit? get _ritXit => switch ((_ritOn, _xitOn, _ritXitOffsetHz)) {
    (final rit?, final xit?, final hz?) => RitXit(rit: rit, xit: xit, ritHz: hz, xitHz: hz, shared: true),
    _ => null,
  };

  /// Read-backs of each of `RT`, `XT` and `RO` sent and not yet answered, and what the latest set
  /// asked of each. The K4 answers in turn, so a read-back of one set heard after the next carries
  /// a value already left — taken, it would pull the offset back, and a held key's next step would
  /// start there. Passed over unless it is the last read-back, which always stands: a set the radio
  /// refused shows what it has, and an answer lost on the way wedges nothing past the next set.
  final _ritXitReadsOut = <String, int>{};
  final _ritXitWanted = <String, String>{};

  bool _staleRitXitAnswer(String command, String params) {
    final out = _ritXitReadsOut[command] ?? 0;
    if (out == 0) return false;
    _ritXitReadsOut[command] = out - 1;
    return out > 1 && params != _ritXitWanted[command];
  }

  /// Only what differs, taken as set at once and then read back: AI4 does not report the changes
  /// this connection makes, so without the read-back the control would show what was asked for
  /// whether the radio took it or not, and without taking it at once a held key's repeats would
  /// each step from the offset before the round trip.
  void _setRitXit(RitXit ritXit) {
    final now = _ritXit;
    if (now == null) return;
    final offset = ritXit.rit == now.rit && ritXit.ritHz == now.ritHz ? ritXit.xitHz : ritXit.ritHz;
    final commands = [
      if (offset != now.ritHz) buildElecraftSetRitXitOffsetCommand(offset),
      if (ritXit.rit != now.rit) buildKenwoodSetRitCommand(ritXit.rit),
      if (ritXit.xit != now.xit) buildKenwoodSetXitCommand(ritXit.xit),
    ];
    if (commands.isEmpty) return;
    _send('${commands.join()}RT;XT;RO;');
    _ritOn = ritXit.rit;
    _xitOn = ritXit.xit;
    _ritXitOffsetHz = offset.clamp(-RitXit.maxHz, RitXit.maxHz);
    final wanted = {
      'RT': _ritOn! ? '1' : '0',
      'XT': _xitOn! ? '1' : '0',
      'RO': buildElecraftSetRitXitOffsetCommand(_ritXitOffsetHz!).substring(2).replaceAll(';', ''),
    };
    for (final MapEntry(key: command, value: params) in wanted.entries) {
      _ritXitReadsOut.update(command, (n) => n + 1, ifAbsent: () => 1);
      _ritXitWanted[command] = params;
    }
    for (final facade in _facades.toList()) {
      _publish(facade);
    }
  }

  void _publishChannels() {
    final channels = [
      for (final receiver in K4Receiver.values)
        EquipmentChannel(
          key: receiver.name,
          label: k4ReceiverLabel(receiver.name),
          inUse: receiver == K4Receiver.main || _subOn == true,
          freqKHz: _receivers[_binding(receiver)]?.freqKHz,
          mode: _receivers[_binding(receiver)]?.mode,
        ),
    ];
    _broadcast((sink) => sink.reportChannels(channels));
  }

  void _broadcast(void Function(EquipmentSink) report) {
    for (final facade in _facades.toList()) {
      if (!_disposed && facade._active) report(facade.sink);
    }
  }

  void _remember(String key, void Function(EquipmentSink) report, {_K4ReceiverSession? last}) {
    _global[key] = report;
    final facades = _facades.toList();
    if (last != null && facades.remove(last)) facades.add(last);
    for (final facade in facades) {
      // A report can synchronously start the next message. Its new state
      // must not be overwritten on another receiver by this older report.
      if (_disposed || !identical(_global[key], report)) return;
      if (facade._active) report(facade.sink);
    }
  }

  void _spectrumDemand() {
    if (_disposed) return;
    final wanted = _facades.any((facade) => facade._spectrumWanted);
    if (!wanted) {
      _panEpoch++;
      final subscription = _panSubscription;
      _panSubscription = null;
      if (subscription != null) unawaited(subscription.cancel());
      return;
    }
    if (_panEnded) {
      _spectrumProblem(t.settings.station.spectrumK4RemoteUnavailable);
      return;
    }
    if (_panSubscription != null) return;
    final epoch = ++_panEpoch;
    bool current() => !_disposed && epoch == _panEpoch && _facades.any((facade) => facade._spectrumWanted);
    final subscription = _pan.listen(
      (packet) {
        if (!current()) return;
        for (final facade in _facades.toList()) {
          if (facade._spectrumWanted && facade.receiver.panId == packet.receiver) {
            facade._reportSpectrumProblem(null);
            if (!current() || !facade._spectrumWanted) continue;
            facade._presenter.add(centerHz: packet.centerHz, sampleRateHz: packet.sampleRateHz, levels: packet.levels);
          }
        }
      },
      onDone: () {
        if (!current()) return;
        _panEnded = true;
        _panSubscription = null;
        _spectrumProblem(t.settings.station.spectrumK4RemoteUnavailable);
      },
      onError: (Object error, StackTrace stack) {
        if (!current()) return;
        ErrorReportingService.report(error, stack, context: 'cat:k4-shared-spectrum');
        _spectrumProblem(t.settings.station.spectrumK4RemoteUnavailable);
      },
    );
    if (current() && !_panEnded) {
      _panSubscription = subscription;
    } else {
      unawaited(subscription.cancel());
    }
  }

  void _spectrumProblem(String message) {
    for (final facade in _facades.toList()) {
      if (!_disposed && facade._spectrumWanted) facade._reportSpectrumProblem(message);
    }
  }

  /// Only the physical owner's final release may tear down shared keying.
  @override
  void teardown() {
    if (_disposed || _closing) return;
    _closing = true;
    _closeLiveAudio();
    _loseOutputs();
    _radio.teardown();
    _encoding.teardown(_send);
    _encoding.dispose();
    _disposed = true;
    _panEpoch++;
    for (final facade in _facades.toList()) {
      facade._active = false;
      facade._spectrumWanted = false;
      facade._presenter.stop();
      facade._disposed = true;
    }
    _facades.clear();
    final subscription = _panSubscription;
    _panSubscription = null;
    if (subscription != null) unawaited(subscription.cancel());
    _framer.reset();
    _global.clear();
  }

  // IF is the legacy operating/TX snapshot, not two independent RX readings.
  // Receiver state comes from FA/FB and MD/DT, including diversity binding.
  @override
  void report(VfoReading reading) {}
  @override
  void reportPower(num watts) => _remember('power', (sink) => sink.reportPower(watts));
  @override
  void reportTransmitting(bool transmitting) {
    _transmitting = transmitting;
    _ownOverEnding = false;
    if (transmitting && !_talkKeyed && _talkOwner != null) _preemptTalk();
    _remember('tx', (sink) => sink.reportTransmitting(transmitting));
  }

  @override
  void reportMeter(RadioMeter meter, num value) => _broadcast((sink) => sink.reportMeter(meter, value));
  @override
  void reportKeyerSpeed(int wpm) => _remember('speed', (sink) => sink.reportKeyerSpeed(wpm));
  @override
  void reportCwProgress(CwSendProgress? progress) {
    if (progress == null) _cwOwner = null;
    _remember('cw', (sink) => sink.reportCwProgress(progress));
  }

  /// An event, not a state: a receiver joining later has no break-in to hear.
  @override
  void reportCwBreakIn() => _broadcast((sink) {
    if (sink case final CwBreakInSink breakIn) breakIn.reportCwBreakIn();
  });

  @override
  void reportVoiceActivity(VoiceActivity? activity) {
    final owner = activity == null ? _voiceOwner : null;
    if (activity == null) _voiceOwner = null;
    // Clear mirrors before notifying the owner: its sequence may immediately
    // play another memory, whose turn must not wait on the ending mirror.
    _remember('voice', (sink) => sink.reportVoiceActivity(activity), last: owner);
  }

  @override
  void reportVoiceMemories(List<VoiceMemory> memories) => _remember('memories', (sink) => sink.reportVoiceMemories(memories));
  @override
  void reportDiagnostic(String? note) => _remember('diagnostic', (sink) => sink.reportDiagnostic(note));

  @override
  void reportTuner(TunerStatus? status) => _remember('tuner', (sink) {
    if (sink case final TunerSink reporter) reporter.reportTuner(status);
  });

  @override
  void reportTuneCarrier(bool on) => _remember('tuneCarrier', (sink) {
    if (sink case final TuneCarrierSink reporter) reporter.reportTuneCarrier(on);
  });

  @override
  void reportProblem(String? message) {
    _problem = message;
    for (final facade in _facades.toList()) {
      _publish(facade);
    }
  }

  @override
  void reportChannels(List<EquipmentChannel> channels) {}
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportAlive() => _broadcast((sink) => sink.reportAlive());
}

class _ReceiverState {
  double? freqKHz;
  String? modeCode, dataCode;
  int? band, widthHz, centerHz;

  /// The monitor class last read for this receiver's mode ([K4SharedSession._readMonitor]).
  int? monitorAsked;
  String? get mode => modeCode == null ? null : k4ModeForCodes(modeCode!, dataCode ?? '');
  int? get monitorClass => modeCode == null ? null : k4MonitorClass(modeCode!, dataCode);
}
