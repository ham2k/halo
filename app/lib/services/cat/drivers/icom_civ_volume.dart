// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio's own volume over CI-V: its AF gain (0x14 0x01), read as the session starts and at each
// state poll — CI-V announces no level change, so a knob turned on the radio shows at the next
// poll — and set from the Audio Mixing panel's Radio Volume.

part of 'icom_civ_driver.dart';

mixin _CivVolume implements RadioVolumeSession {
  EquipmentSink get _sink;
  int get radioAddress;
  int get controllerAddress;
  void _send(List<int> frame);
  void _poll(List<int> frame);

  /// Given up for the rest of the session by a radio that refuses or ignores the read: every
  /// current Icom answers it, so one that does not is reached through something that drops it.
  late final _volumeSupport = OptionalRead(
    _sink,
    'radio does not read its AF gain (0x14 0x01 refused or unanswered); not asked again',
    onGiveUp: () => _reportVolume(null),
  );

  late final List<int> _volumeRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: CivCommand.readSetLevel, data: const [civLevelAfGain]);

  OptionalRead? _volumeReadFor(List<int> frame) => listEquals(frame, _volumeRead) ? _volumeSupport : null;

  /// What [_reportVolume] last said; reported only on a change, as the monitor is.
  double? _volumeReport;
  bool _volumeReported = false;

  void _followVolume() {
    if (_volumeSupport.available) _poll(_volumeRead);
  }

  /// Takes [frame] when it is the AF gain's answer. False for anything else.
  bool _volumeHeard(CivFrame frame) {
    final data = frame.data;
    if (frame.command != CivCommand.readSetLevel || data.isEmpty || data[0] != civLevelAfGain) return false;
    final level = parsePowerLevelData(data);
    if (level == null) return true;
    _volumeSupport.reset();
    _reportVolume(level.clamp(0, 255) / 255);
    return true;
  }

  void _reportVolume(double? level) {
    if (_volumeReported && level == _volumeReport) return;
    _volumeReported = true;
    _volumeReport = level;
    if (_sink case final RadioVolumeSink sink) sink.reportRadioVolume(RadioVolume.volume, level);
  }

  /// Reported as set at once: a set is answered with a bare ACK, and the next poll reads back what
  /// the radio took.
  @override
  void setRadioVolume(RadioVolume output, double level) {
    if (output != RadioVolume.volume) return;
    final value = receiveLevelOn(level, 255);
    _send(buildSetLevelFrame(to: radioAddress, from: controllerAddress, level: civLevelAfGain, value: value));
    _reportVolume(value / 255);
  }
}
