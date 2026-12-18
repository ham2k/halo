// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Kenwood's receive levels, and with them its own volume: the AF gain (`AG0`) of a model whose
// range is pinned ([KenwoodDriver.receiveLevelsKey]), read at every state poll — a knob turned on
// the radio shows at the next one — and set from the Audio Mixing panel's Radio Volume. Elecraft's
// and Lab599's take other ranges, and have neither.

part of 'kenwood_driver.dart';

mixin _KenwoodVolume implements ReceiveLevelSession, RadioVolumeSession {
  EquipmentSink get _sink;
  bool get _transmitting;
  bool get setsReceiveLevels;
  void _send(String command);

  @override
  ReceiveLevels get receiveLevels => (af: setsReceiveLevels, rf: setsReceiveLevels, mute: false);

  /// The same level as Radio Volume, which then shows where a MIDI knob put it.
  @override
  void setAfGain(double level) => setRadioVolume(RadioVolume.volume, level);

  @override
  void setRfGain(double level) {
    if (setsReceiveLevels) _send(buildKenwoodSetRfGainCommand(receiveLevelOn(level, 255)));
  }

  @override
  void setMute(bool muted) {}

  /// The same bookkeeping as the monitor's: a `?;` names no command.
  late final _volumeRead = OptionalRead(_sink, 'radio refuses AG; its volume not asked again', onGiveUp: () => _reportVolume(null), asked: setsReceiveLevels);

  double? _volumeShown;
  bool _volumeReported = false;

  /// Never while transmitting: the line may refuse what it will not handle on the air.
  void _requestVolume() {
    if (_transmitting || !_volumeRead.judge()) return;
    _volumeRead.sent();
    _send(buildKenwoodReadAfGainCommand());
  }

  void _volumeAnswered(String params) {
    final gain = parseKenwoodAfGainParams(params);
    if (gain == null || !_volumeRead.available) return;
    _volumeRead.reset();
    _reportVolume(gain / 255);
  }

  void _reportVolume(double? level) {
    if (_volumeReported && level == _volumeShown) return;
    _volumeReported = true;
    _volumeShown = level;
    if (_sink case final RadioVolumeSink sink) sink.reportRadioVolume(RadioVolume.volume, level);
  }

  /// Reported as set at once: the radio answers a set with nothing, and the next poll reads back
  /// what it took.
  @override
  void setRadioVolume(RadioVolume output, double level) {
    if (output != RadioVolume.volume || !setsReceiveLevels) return;
    final value = receiveLevelOn(level, 255);
    _send(buildKenwoodSetAfGainCommand(value));
    _reportVolume(value / 255);
  }
}
