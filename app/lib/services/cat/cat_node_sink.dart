// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a session reports through: one callback per [EquipmentSink] report,
// each wired by `CatService` to the node the session belongs to.

part of 'cat_service.dart';

class _NodeSink
    implements
        EquipmentSink,
        SpectrumSink,
        SdrSink,
        TunerSink,
        TuneCarrierSink,
        PassbandSink,
        RitXitSink,
        MonitorLevelSink,
        RadioVolumeSink,
        RadioVolumeMuteSink,
        ReceiverAudioSink,
        RadioMicInputSink,
        RadioAudioChannelSink,
        CwBreakInSink,
        RadioAntennaSink,
        RotatorSink,
        GpsSink,
        AmplifierSink,
        ControlLinesSink,
        TransmitAudioSink,
        BinaryFramesSink,
        So2rSwitchSink,
        ReceiveAudioSink,
        SplitAudioSink,
        TalkAudioSink,
        AudioProblemSink {
  final EquipmentConnection connection;
  final RadioAudioLink? Function()? receiveAudioLink;
  final RadioAudioLink? Function()? splitAudioLink;
  final TalkAudioLink? Function()? talkAudioLink;
  final double? Function() linkedVfo;
  final void Function(String why) onDropConnection;
  final void Function(VfoReading) onReading;
  final void Function(num) onPower;
  final void Function(bool) onTransmitting;
  final void Function(RadioMeter, num) onMeter;
  final void Function(int) onKeyerSpeed;
  final void Function(CwSendProgress?) onCwProgress;
  final void Function() onCwBreakIn;
  final void Function(VoiceActivity?) onVoiceActivity;
  final void Function(List<VoiceMemory>) onVoiceMemories;
  final void Function(String?) onDiagnostic;
  final void Function(String?) onProblem;
  final void Function(String?)? onAudioProblem;
  final void Function()? onReleaseKey;
  final void Function(List<EquipmentChannel>) onChannels;
  final void Function(List<SwitchAntenna>, List<SwitchPort>) onSwitchState;
  final void Function() onAlive;
  final void Function(SpectrumFrame) onSpectrum;
  final void Function(SpectrumSettings) onSpectrumSettings;
  final void Function(String?) onSpectrumProblem;
  final void Function(TunerStatus?) onTuner;
  final void Function(bool) onTuneCarrier;
  final void Function(Passband?) onPassband;
  final void Function(RitXit?) onRitXit;
  final void Function(double?) onMonitorLevel;
  final void Function(RadioVolume, double?) onRadioVolume;
  final void Function(RadioVolume, bool?) onRadioVolumeMuted;
  final void Function(ReceiverAudio?) onReceiverAudio;
  final void Function(RadioMicInputs?) onMicInputs;
  final void Function(RadioAudioChannels?) onAudioChannels;
  final void Function(RadioAntennas?) onAntennas;
  final void Function(RotatorPosition) onRotator;
  final void Function(GpsReading) onGps;
  final void Function(AmplifierStatus?) onAmplifier;
  final void Function(So2rAudio) onSo2rAudio;
  final void Function(List<int> bytes) onSend;

  _NodeSink({
    required this.connection,
    this.receiveAudioLink,
    this.splitAudioLink,
    this.talkAudioLink,
    required this.linkedVfo,
    this.onReleaseKey,
    this.onAudioProblem,
    required this.onDropConnection,
    required this.onSend,
    required this.onReading,
    required this.onPower,
    required this.onTransmitting,
    required this.onMeter,
    required this.onKeyerSpeed,
    required this.onCwProgress,
    required this.onCwBreakIn,
    required this.onVoiceActivity,
    required this.onVoiceMemories,
    required this.onDiagnostic,
    required this.onProblem,
    required this.onChannels,
    required this.onSwitchState,
    required this.onAlive,
    required this.onSpectrum,
    required this.onSpectrumSettings,
    required this.onSpectrumProblem,
    required this.onTuner,
    required this.onTuneCarrier,
    required this.onPassband,
    required this.onRitXit,
    required this.onMonitorLevel,
    required this.onRadioVolume,
    required this.onRadioVolumeMuted,
    required this.onReceiverAudio,
    required this.onMicInputs,
    required this.onAudioChannels,
    required this.onAntennas,
    required this.onRotator,
    required this.onGps,
    required this.onAmplifier,
    required this.onSo2rAudio,
  });

  @override
  void send(List<int> bytes) {
    onSend(bytes);
    connection.send(bytes);
  }

  @override
  RadioAudioLink? get receiveAudio => receiveAudioLink?.call();

  @override
  RadioAudioLink? get splitAudio => splitAudioLink?.call();

  @override
  TalkAudioLink? get talkAudio => talkAudioLink?.call();

  @override
  TransmitAudioConnection? get transmitAudio => switch (connection) {
    final TransmitAudioConnection audio when audio.carriesTransmitAudio => audio,
    _ => null,
  };

  @override
  Stream<Uint8List>? get binaryFrames => switch (connection) {
    final BinaryFramesConnection frames => frames.binaryFrames,
    _ => null,
  };

  @override
  void report(VfoReading reading) => onReading(reading);

  @override
  void reportPower(num watts) => onPower(watts);

  @override
  void reportTransmitting(bool transmitting) => onTransmitting(transmitting);

  @override
  void reportMeter(RadioMeter meter, num value) => onMeter(meter, value);

  @override
  void reportKeyerSpeed(int wpm) => onKeyerSpeed(wpm);

  @override
  void reportCwProgress(CwSendProgress? progress) => onCwProgress(progress);

  @override
  void reportCwBreakIn() => onCwBreakIn();

  @override
  void reportVoiceActivity(VoiceActivity? activity) => onVoiceActivity(activity);

  @override
  void reportVoiceMemories(List<VoiceMemory> memories) => onVoiceMemories(memories);

  @override
  void reportDiagnostic(String? note) => onDiagnostic(note);

  @override
  void reportProblem(String? message) => onProblem(message);

  @override
  void reportAudioProblem(String? message) => onAudioProblem?.call(message);

  @override
  void releaseKey() => onReleaseKey?.call();

  @override
  void reportChannels(List<EquipmentChannel> channels) => onChannels(channels);

  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) => onSwitchState(antennas, ports);

  @override
  void reportAlive() => onAlive();

  @override
  void reportSpectrum(SpectrumFrame frame) => onSpectrum(frame);

  @override
  void reportSpectrumSettings(SpectrumSettings settings) => onSpectrumSettings(settings);

  @override
  void reportSpectrumProblem(String? message) => onSpectrumProblem(message);

  @override
  double? get linkedVfoHz => linkedVfo();

  @override
  void dropConnection(String why) => onDropConnection(why);

  @override
  SdrUsbDevice? get usbDevice => switch (connection) {
    final SdrUsbConnection usb => usb.device,
    _ => null,
  };

  @override
  void reportTuner(TunerStatus? status) => onTuner(status);

  @override
  void reportTuneCarrier(bool on) => onTuneCarrier(on);

  @override
  void reportPassband(Passband? passband) => onPassband(passband);

  @override
  void reportRitXit(RitXit? ritXit) => onRitXit(ritXit);

  @override
  void reportMonitorLevel(double? level) => onMonitorLevel(level);

  @override
  void reportRadioVolume(RadioVolume output, double? level) => onRadioVolume(output, level);

  @override
  void reportRadioVolumeMuted(RadioVolume output, bool? muted) => onRadioVolumeMuted(output, muted);

  @override
  void reportReceiverAudio(ReceiverAudio? audio) => onReceiverAudio(audio);

  @override
  void reportMicInputs(RadioMicInputs? inputs) => onMicInputs(inputs);

  @override
  void reportAudioChannels(RadioAudioChannels? channels) => onAudioChannels(channels);

  @override
  void reportAntennas(RadioAntennas? antennas) => onAntennas(antennas);

  @override
  void reportRotator(RotatorPosition position) => onRotator(position);

  @override
  void reportGps(GpsReading reading) => onGps(reading);

  @override
  void reportAmplifier(AmplifierStatus? status) => onAmplifier(status);

  @override
  ControlLinesConnection? get controlLines => switch (connection) {
    final ControlLinesConnection lines => lines,
    _ => null,
  };

  @override
  void reportSo2rAudio(So2rAudio audio) => onSo2rAudio(audio);
}
