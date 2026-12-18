// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio's own volume over Yaesu CAT: the main receiver's AF gain (`AG0`), read at every state
// poll — Auto-Information does not announce it, so a knob turned on the radio shows at the next
// poll — and set from the Audio Mixing panel's Radio Volume.

part of 'ft891_driver.dart';

mixin _YaesuVolume implements RadioVolumeSession {
  EquipmentSink get _sink;
  void _send(String command);

  /// The same bookkeeping as the monitor's: a `?;` names no command.
  late final _volumeRead = OptionalRead(_sink, 'radio refuses AG; its volume not asked again', onGiveUp: () => _reportVolume(null));

  /// What was last reported, and whether anything has been.
  double? _volumeShown;
  bool _volumeReported = false;

  void _readVolume() {
    if (!_volumeRead.judge()) return;
    _volumeRead.sent();
    _send(buildReadAfGainCommand());
  }

  void _volumeAnswered(String params) {
    final gain = parseAfGainParams(params);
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
    if (output != RadioVolume.volume) return;
    final value = receiveLevelOn(level, 255);
    _send(buildSetAfGainCommand(value));
    _reportVolume(value / 255);
  }
}
