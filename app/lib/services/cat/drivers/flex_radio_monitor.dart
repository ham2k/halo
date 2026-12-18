// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A FlexRadio's transmit monitor: SmartSDR's MON slider, read from the
// transmit object and set for the mode each slice is in.

part of 'flexradio_driver.dart';

mixin _FlexRadioMonitor {
  List<FlexRadioSession> get _sessions;
  int _sendCommand(String command, {void Function(int code, String body)? onReply});
  void _broadcast(void Function(EquipmentSink sink) report);
  void _refreshTransmitSoon();

  /// The transmit object's monitor fields, as RadioRoom (FLEX-6600, 4.2.20)
  /// states them: `sb_monitor=1 mon_gain_sb=4` for phone and data,
  /// `sidetone=1 mon_gain_cw=80` for CW, each gain 0…100. One transmitter,
  /// so one of each for every slice of the radio.
  static const _monitorKeys = ['sb_monitor', 'mon_gain_sb', 'sidetone', 'mon_gain_cw'];
  final _monitor = <String, String>{};

  /// The monitor level a slice in CW ([cw]) or not hears: its gain, or 0
  /// while that monitor is off. Null until the radio has said both.
  double? _monitorLevel({required bool cw}) {
    final on = _monitor[cw ? 'sidetone' : 'sb_monitor'];
    final gain = int.tryParse(_monitor[cw ? 'mon_gain_cw' : 'mon_gain_sb'] ?? '');
    if (on == null || gain == null) return null;
    return on == '1' ? gain.clamp(0, 100) / 100 : 0;
  }

  void _reportMonitorEverywhere() {
    for (final session in _sessions.toList()) {
      session._reportMonitor();
    }
  }

  /// SmartSDR's MON slider: the gain for the mode, switching on a monitor
  /// that is off when there is something to hear.
  void _setMonitorLevel(double level, {required bool cw}) {
    final gain = receiveLevelOn(level, 100);
    final gainKey = cw ? 'mon_gain_cw' : 'mon_gain_sb';
    final onKey = cw ? 'sidetone' : 'sb_monitor';
    _sendCommand('transmit set $gainKey=$gain');
    if (gain > 0 && _monitor[onKey] != '1') _sendCommand(cw ? 'cw sidetone 1' : 'transmit set mon=1');
    _monitor[gainKey] = '$gain';
    if (gain > 0) _monitor[onKey] = '1';
    _reportMonitorEverywhere();
    _refreshTransmitSoon();
  }

  /// The radio status's gains for its speaker and headphone outputs, 0…100, and their mutes
  /// (`radio lineout_gain=52 lineout_mute=1`, as RadioRoom states them), and the mixer command that
  /// sets each.
  static const _volumeKeys = {RadioVolume.speaker: 'lineout', RadioVolume.headphones: 'headphone'};

  void _remember(String key, void Function(EquipmentSink sink) report);

  /// Takes the output gains from a radio status, which carries only what changed.
  void _radioVolumeStatus(Map<String, String> fields) {
    for (final MapEntry(key: output, value: name) in _volumeKeys.entries) {
      if (int.tryParse(fields['${name}_gain'] ?? '') case final gain?) _reportRadioVolume(output, _volumeStated[output] = gain);
      if (fields['${name}_mute'] case final mute?) _reportRadioVolumeMuted(output, _muteStated[output] = mute == '1');
    }
  }

  /// What the radio last stated or took for each output: what a refused set goes back to, since
  /// the radio pushes nothing to the client whose set it took or refused.
  final _volumeStated = <RadioVolume, int>{};
  final _muteStated = <RadioVolume, bool>{};

  /// Each output's sets sent, counted, so a refusal goes back only for the latest: one refused
  /// while a later set is in flight would snap the slider back under the operator's drag.
  final _mixerSent = <String, int>{};

  void _sendMixer(String command, String key, {required void Function() accepted, required void Function() refused}) {
    final sent = _mixerSent[key] = (_mixerSent[key] ?? 0) + 1;
    _sendCommand(
      command,
      onReply: (code, _) {
        if (code == 0) return accepted();
        _broadcast((sink) => sink.reportDiagnostic('Flex refused "$command": 0x${code.toRadixString(16).toUpperCase()}'));
        if (_mixerSent[key] == sent) refused();
      },
    );
  }

  void _reportRadioVolumeMuted(RadioVolume output, bool muted) => _remember('volumeMute:${output.name}', (sink) {
    if (sink case final RadioVolumeMuteSink sink) sink.reportRadioVolumeMuted(output, muted);
  });

  void _reportRadioVolume(RadioVolume output, int gain) => _remember('volume:${output.name}', (sink) {
    if (sink case final RadioVolumeSink sink) sink.reportRadioVolume(output, gain.clamp(0, 100) / 100);
  });

  /// SmartSDR's speaker or headphone slider. Reported at once: the radio tells its other clients,
  /// never the one that set it.
  void _setRadioVolume(RadioVolume output, double level) {
    final name = _volumeKeys[output];
    if (name == null) return;
    final gain = receiveLevelOn(level, 100);
    _sendMixer(
      'mixer $name gain $gain',
      'gain:$name',
      accepted: () => _volumeStated[output] = gain,
      refused: () {
        if (_volumeStated[output] case final stated?) _reportRadioVolume(output, stated);
      },
    );
    _reportRadioVolume(output, gain);
  }

  /// SmartSDR's speaker or headphone mute, reported at once as [_setRadioVolume] is.
  void _setRadioVolumeMuted(RadioVolume output, bool muted) {
    final name = _volumeKeys[output];
    if (name == null) return;
    _sendMixer(
      'mixer $name mute ${muted ? 1 : 0}',
      'mute:$name',
      accepted: () => _muteStated[output] = muted,
      refused: () {
        if (_muteStated[output] case final stated?) _reportRadioVolumeMuted(output, stated);
      },
    );
    _reportRadioVolumeMuted(output, muted);
  }

  /// Takes the monitor fields from a transmit status, which carries only
  /// what changed.
  void _monitorStatus(Map<String, String> fields) {
    if (!_monitorKeys.any(fields.containsKey)) return;
    for (final key in _monitorKeys) {
      if (fields[key] case final value?) _monitor[key] = value;
    }
    _reportMonitorEverywhere();
  }
}
