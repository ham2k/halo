// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

part of 'k4_shared_session.dart';

/// A logical receiver has its own VFO/display demand while TX capabilities
/// address the one physical transmitter without changing its split selection.
class _K4ReceiverSession
    implements
        ReadBackSession,
        SplitSession,
        SplitAudioSession,
        SpectrumSession,
        PassbandSession,
        RitXitSession,
        MonitorLevelSession,
        NetworkTransmitAudioSession,
        TalkPttSession,
        CwKeyerSession,
        CwAlphabetSession,
        VoiceKeyerSession,
        RawCommandSession,
        AntennaTunerSession {
  final K4SharedSession owner;
  final EquipmentSink sink;
  final K4Receiver receiver;
  bool _active = false, _disposed = false, _spectrumWanted = false;
  String? _spectrumProblem;
  String? _receiveProblem, _talkProblem;
  _K4ReceiveAudio? _receiveAudio;

  /// Main's split transmit side, VFO B, heard from the sub receiver's channel while split
  /// ([SplitAudioSink]).
  _K4ReceiveAudio? _splitAudio;

  @override
  bool get carriesSplitSide => receiver == K4Receiver.main && _splitAudio != null && owner._subOn == true;

  @override
  String? get splitSideChannel => t.settings.station.k4ReceiverSub;
  K4RemoteTalk? _talk;
  bool _wantsTalk = false;

  /// The output this receiver's keyer last opened.
  K4RemoteAudioOutput? _output;
  late final _presenter = K4SpectrumPresenter(sink: sink is SpectrumSink ? sink as SpectrumSink : null);

  _K4ReceiverSession(this.owner, this.sink, this.receiver);

  bool get _usable => _active && !_disposed && !owner._disposed && !owner._closing;
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void handleData(Uint8List bytes) {}
  @override
  void startUpdates() => owner._start(this);
  @override
  void stopUpdates() => owner._detach(this);
  @override
  void teardown() {
    if (_disposed) return;
    _disposed = true;
    owner._detach(this);
    owner._facades.remove(this);
  }

  K4Receiver? get _target {
    if (!_usable) return null;
    if (receiver == K4Receiver.sub && owner._subOn == false) return null;
    final binding = owner._binding(receiver);
    // An unknown diversity state cannot authorize a write to VFO B: it may
    // be the split TX holding register rather than this receiver's tuning.
    if (binding == null) owner._send('DV;');
    return binding;
  }

  void _refresh(K4Receiver target) {
    // Main band recalls and diversity can change B as a side effect. AI4
    // excludes this client's changes, including those coupled settings.
    if (target == K4Receiver.main) {
      owner._readReceivers();
    } else {
      owner._send('FB;MD\$;DT\$;');
    }
  }

  @override
  void readBack() {
    final target = _target;
    if (target != null) _refresh(target);
  }

  @override
  void setFrequency(double freqKHz) {
    final target = _target;
    if (target == null) return;
    final command = buildK4ReceiverFrequency(target, freqKHz);
    if (command == null) return;
    final state = owner._receivers[target]!;
    final band = k4BandNumber(freqKHz);
    if (band != null && band != state.band) owner._send('BN${target.suffix}${band.toString().padLeft(2, '0')};');
    state.band = band;
    owner._send(command);
    _refresh(target);
  }

  /// Main's split: VFO B to [txFreqKHz] and the transmitter onto it (`FT1`), which tunes Sub
  /// there too — on a K4 the split frequency is VFO B's. Off, `FT0`. Sub has no split of its own.
  @override
  void setSplit(double? txFreqKHz) {
    if (receiver != K4Receiver.main || !_usable) return;
    if (txFreqKHz != null) {
      final command = buildK4ReceiverFrequency(K4Receiver.sub, txFreqKHz);
      if (command == null) return;
      owner._send(command);
    }
    owner._send(txFreqKHz == null ? 'FT0;' : 'FT1;');
    owner._send(r'FB;FT;');
  }

  /// Main's split transmits on VFO B, so its mode is `MD$`/`DT$`, which tunes Sub's too.
  @override
  void setSplitMode(String mode) {
    if (receiver != K4Receiver.main || !_usable) return;
    if (buildK4SetModeCommand(mode) case final command?) owner._send(command.replaceAll('MD', r'MD$').replaceAll('DT', r'DT$'));
  }

  @override
  void setMode(String mode) {
    final target = _target;
    if (target == null) return;
    final command = buildK4ReceiverMode(target, mode);
    if (command == null) return;
    owner._send(command);
    _refresh(target);
  }

  @override
  void setPassband(Passband passband) {
    final target = _target;
    if (target == null || passband.widthHz <= 0) return;
    final state = owner._receivers[target]!;
    if (k4ReceiverPassband(mode: state.mode, widthHz: state.widthHz, centerHz: state.centerHz, cwPitchHz: owner._cwPitchHz) == null) return;
    // K40's center SET format remains ambiguous; preserve the radio's center
    // and read back its actual width.
    final width = (passband.widthHz / 10).round().clamp(0, 9999).toString().padLeft(4, '0');
    owner._send('BW${target.suffix}$width;BW${target.suffix};IS${target.suffix};');
  }

  /// Main's alone: see [K4SharedSession._ritXitOffsetHz].
  @override
  void setRitXit(RitXit ritXit, {void Function()? refused}) {
    if (receiver == K4Receiver.main && _usable) owner._setRitXit(ritXit);
  }

  /// The level for the mode this receiver is in: one transmitter, so the
  /// other receiver's slider follows when its mode is in the same class.
  @override
  void setMonitorLevel(double level) {
    if (!_usable) return;
    if (owner._binding(receiver) case final binding?) owner._setMonitorLevel(binding, level);
  }

  @override
  String? get spectrumUnavailable => null;
  @override
  SpectrumCapabilities get spectrumCapabilities => _presenter.capabilities;
  @override
  void startSpectrum() {
    if (!_usable || _spectrumWanted) return;
    _spectrumWanted = true;
    _presenter.start(readReference: () => owner._send('#REF${receiver.suffix};'), diagnose: owner.reportDiagnostic);
    if (_usable && _spectrumWanted) owner._spectrumDemand();
  }

  @override
  void stopSpectrum() {
    if (!_spectrumWanted) return;
    _spectrumWanted = false;
    _presenter.stop();
    owner._spectrumDemand();
    _reportSpectrumProblem(null);
  }

  @override
  bool setSpectrum(SpectrumRequest request) => _usable && _presenter.set(request, writeHardwareSpan: (spanHz) => owner._send('#SPN${receiver.suffix}$spanHz;'));

  void _reportSpectrumProblem(String? message) {
    if (_spectrumProblem == message) return;
    _spectrumProblem = message;
    if (sink case final SpectrumSink spectrum) spectrum.reportSpectrumProblem(message);
  }

  @override
  void setPower(num watts) {
    if (_usable) owner._radio.setPower(watts);
  }

  @override
  void setPtt(bool on) {
    if (!_usable) return;
    // A release from another receiver must not drop the owner's CAT key.
    if (!on && owner._pttOwner != null && owner._pttOwner != this) return;
    if (on) {
      owner._preemptTalk();
    } else if (owner._talkOwner != null) {
      return;
    }
    owner._pttOwner = on ? this : null;
    owner._radio.setPtt(on);
    if (on) return;
    owner._ownOverEnding = true;
    owner._restoreAudioEncoding();
  }

  @override
  bool get talksThroughHalo => _wantsTalk;

  @override
  bool setPttTalking(bool on) => _usable && owner._setTalkPtt(this, on);

  void _reportAudioProblem() {
    if (sink case final AudioProblemSink problems) problems.reportAudioProblem(_talkProblem ?? _receiveProblem);
  }

  @override
  bool get sendsTransmitAudio => owner._sendsTransmitAudio;

  @override
  AudioOutput? openTransmitAudio(PcmDecoder decode) => _usable ? owner._openTransmitAudio(this, decode) : null;

  /// While the recording goes over the network, and while an EM restore is
  /// owed, so the unkey after an output that died mid-message still puts it
  /// back.
  @override
  bool get switchesToComputerAudio => (_output?.isAlive ?? false) || (owner._pttOwner == this && owner._encoding.owesRestore);

  @override
  void setPttWithComputerAudio(bool on, {void Function()? refused}) {
    // A refused EM loses this receiver's output, which stops the message.
    if (_usable) owner._setPttWithComputerAudio(this, on);
  }

  @override
  Map<String, String> get cwAlphabet => k4CwElements;

  @override
  void sendCw(String text) {
    // The K4's own alphabet, as the queue it reaches sanitizes with: the
    // shared one would turn a lone EOT into nothing and never send it.
    if (!_usable || sanitizeCwText(text, alphabet: cwAlphabet).isEmpty) return;
    owner._preemptTalk();
    owner._cwOwner = this;
    owner._radio.sendCw(text);
  }

  @override
  void stopCw() {
    if (_usable) owner._radio.stopCw();
  }

  @override
  bool get cwSending => owner._radio.cwSending;
  @override
  void dropQueuedCw(int id) {
    if (_usable) owner._radio.dropQueuedCw(id);
  }

  @override
  void setKeyerSpeed(int wpm) {
    if (_usable) owner._radio.setKeyerSpeed(wpm);
  }

  @override
  ({int min, int max}) get keyerSpeedRange => owner._radio.keyerSpeedRange;
  @override
  void refreshKeyerSpeed() {
    if (_usable) owner._radio.refreshKeyerSpeed();
  }

  @override
  int get voiceMemoryCount => owner._radio.voiceMemoryCount;
  @override
  bool get canRecordVoice => owner._radio.canRecordVoice;
  @override
  Duration get voiceMemoryCeiling => owner._radio.voiceMemoryCeiling;
  @override
  void playVoiceMemory(int n) {
    if (!_usable || n < 1 || n > voiceMemoryCount) return;
    owner._preemptTalk();
    owner._voiceOwner = this;
    owner._radio.playVoiceMemory(n);
  }

  @override
  void recordVoiceMemory(int n) {
    if (!_usable || !canRecordVoice || n < 1 || n > voiceMemoryCount) return;
    owner._preemptTalk();
    owner._voiceOwner = this;
    owner._radio.recordVoiceMemory(n);
  }

  @override
  void stopVoice() {
    if (_usable) owner._radio.stopVoice();
  }

  @override
  int? sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer}) => _usable ? owner._radio.sendRaw(bytes, onAnswer: onAnswer) : null;
  @override
  bool get canStartTune => _usable && owner._radio.canStartTune;
  @override
  void setTuner({required bool inline}) {
    if (_usable) owner._radio.setTuner(inline: inline);
  }

  @override
  void startTune() {
    if (!_usable) return;
    owner._preemptTalk();
    owner._radio.startK4Tune(this);
  }

  @override
  void stopTune() {
    if (_usable) owner._radio.stopK4Tune(this);
  }
}
