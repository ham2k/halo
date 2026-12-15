// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A FlexRadio's transmit monitor: SmartSDR's MON slider, read from the
// transmit object and set for the mode each slice is in.

part of 'flexradio_driver.dart';

mixin _FlexRadioMonitor {
  List<FlexRadioSession> get _sessions;
  int _sendCommand(String command);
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
