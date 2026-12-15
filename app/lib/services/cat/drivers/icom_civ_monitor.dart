// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The transmit monitor over CI-V, as one level whose meaning follows the
// mode: in phone and data the voice monitor — its level (0x14 0x15) and its
// switch (0x16 0x45) — and in CW the sidetone, which the monitor does not
// carry and which only a menu item sets, numbered per model. A model whose
// item is not known has no level in CW: a slider there would move nothing
// the operator hears.

part of 'icom_civ_driver.dart';

/// Pinned `true` by an entry whose radio has the voice monitor's level and
/// switch on CI-V ([civLevelMonitor], [civFunctionMonitor]). Unpinned, the
/// session never asks. Never a field: it is a fact about the model.
const civMonitorConfigKey = 'civMonitor';

/// Pinned by an entry whose radio sets its CW sidetone level in a menu item,
/// as the item's two BCD bytes after `0x1A 0x05` — `[0x01, 0x58]` for the
/// IC-7300's 0158. Unpinned, the monitor has no level in CW. Never a field:
/// the numbering is each model's own, and the same item on another model is
/// another setting.
///
/// A third byte names the CI-V address the item is for, where a sibling
/// numbers the item differently and could be connected through this entry:
/// `[0x01, 0x58, 0x94]` on the IC-7300's, whose MK2 keeps its sidetone at
/// 0218 and answers at B6. At any other address the session has no sidetone.
const civSidetoneConfigKey = 'civSidetone';

mixin _CivMonitorOffer on EquipmentDriver {
  @override
  Set<String> get recognizedConfigKeys => {...super.recognizedConfigKeys, civMonitorConfigKey, civSidetoneConfigKey};
}

mixin _CivMonitor implements MonitorLevelSession {
  EquipmentSink get _sink;
  int get radioAddress;
  int get controllerAddress;
  Map<String, dynamic> get _config;
  void _send(List<int> frame);
  void _poll(List<int> frame);

  late final bool _monitorPinned = _config[civMonitorConfigKey] == true;

  late final List<int>? _sidetoneItem = switch (_config[civSidetoneConfigKey]) {
    [final int high, final int low] => [high, low],
    [final int high, final int low, final int address] when address == radioAddress => [high, low],
    _ => null,
  };

  /// Given up for the rest of the session by a radio that refuses or ignores
  /// the read; never asked where the entry pins nothing. Either of the voice
  /// monitor's reads given up hides its level: without the switch, a level
  /// may be one the operator cannot hear.
  late final _monitorLevelSupport = OptionalRead(
    _sink,
    'radio does not read its monitor level (0x14 0x15 refused or unanswered); not asked again',
    onGiveUp: _reportMonitor,
    asked: _monitorPinned,
  );
  late final _monitorSwitchSupport = OptionalRead(
    _sink,
    'radio does not read its monitor switch (0x16 0x45 refused or unanswered); not asked again',
    onGiveUp: _reportMonitor,
    asked: _monitorPinned,
  );
  late final _sidetoneSupport = OptionalRead(
    _sink,
    'radio does not read its CW sidetone level (0x1A 0x05 refused or unanswered); not asked again',
    onGiveUp: _reportMonitor,
    asked: _sidetoneItem != null,
  );

  late final List<OptionalRead> _monitorReads = [_monitorLevelSupport, _monitorSwitchSupport, _sidetoneSupport];

  late final List<int> _monitorLevelRead = buildReadMonitorLevelFrame(to: radioAddress, from: controllerAddress);
  late final List<int> _monitorSwitchRead = buildReadMonitorSwitchFrame(to: radioAddress, from: controllerAddress);
  late final List<int>? _sidetoneRead = switch (_sidetoneItem) {
    final item? => buildReadMenuFrame(to: radioAddress, from: controllerAddress, item: item),
    null => null,
  };

  OptionalRead? _monitorReadFor(List<int> frame) => listEquals(frame, _monitorLevelRead)
      ? _monitorLevelSupport
      : listEquals(frame, _monitorSwitchRead)
      ? _monitorSwitchSupport
      : listEquals(frame, _sidetoneRead)
      ? _sidetoneSupport
      : null;

  /// The base mode the radio last reported, and what it last said of each
  /// level, 0-255; null until it says.
  String? _monitorMode;
  int? _monitorLevelValue;
  bool? _monitorOn;
  int? _sidetoneLevel;

  bool get _monitorInCw => _monitorMode?.startsWith('CW') ?? false;

  bool get _voiceMonitorAvailable => _monitorLevelSupport.available && _monitorSwitchSupport.available;

  /// Every mode report — each state poll's mode answer, and a mode the radio
  /// announces — reads the monitor for that mode: CI-V announces no level
  /// change, and a move into or out of CW changes which level is the
  /// operator's.
  void _followMonitor(String? mode) {
    if (mode == null) return;
    _monitorMode = mode;
    _reportMonitor();
    if (_monitorInCw) {
      if (_sidetoneRead case final read? when _sidetoneSupport.available) _poll(read);
    } else if (_voiceMonitorAvailable) {
      _poll(_monitorLevelRead);
      _poll(_monitorSwitchRead);
    }
  }

  /// Takes [frame] when it is a monitor answer — every frame from the radio
  /// past the ACK and NAK is offered here first. False for anything else.
  bool _monitorHeard(CivFrame frame) {
    final data = frame.data;
    switch (frame.command) {
      case CivCommand.readSetLevel when data.isNotEmpty && data[0] == civLevelMonitor:
        final level = parsePowerLevelData(data);
        if (level == null) return true;
        _monitorLevelSupport.reset();
        _monitorLevelValue = level;
      case CivCommand.functionSwitch when data.isNotEmpty && data[0] == civFunctionMonitor:
        final on = parseMonitorSwitchData(data);
        if (on == null) return true;
        _monitorSwitchSupport.reset();
        _monitorOn = on;
      case CivCommand.settings:
        // Another 0x1A answer — the width, DATA, the LAN source's menu item —
        // goes on to the session.
        final item = _sidetoneItem;
        final level = item == null ? null : parseMenuLevelData(data, item);
        if (level == null) return false;
        _sidetoneSupport.reset();
        _sidetoneLevel = level;
      default:
        return false;
    }
    _reportMonitor();
    return true;
  }

  double? get _monitorLevelForMode {
    if (_monitorInCw) {
      final level = _sidetoneLevel;
      return level == null || !_sidetoneSupport.available ? null : level.clamp(0, 255) / 255;
    }
    final level = _monitorLevelValue;
    if (level == null || !_voiceMonitorAvailable) return null;
    return switch (_monitorOn) {
      // Two BCD bytes run to 9999; the slider's track ends at 255.
      true => level.clamp(0, 255) / 255,
      false => 0,
      null => null,
    };
  }

  /// What [_reportMonitor] last said, and whether it has said anything — as
  /// for the passband, null is itself an answer.
  double? _monitorReport;
  bool _monitorReported = false;

  /// Only on a change, like the passband: the state poll restates the level
  /// every few seconds. Nothing at all on an entry that pins neither monitor,
  /// nor before the radio has said its mode.
  void _reportMonitor() {
    if ((!_monitorPinned && _sidetoneItem == null) || _monitorMode == null) return;
    final level = _monitorLevelForMode;
    if (_monitorReported && level == _monitorReport) return;
    _monitorReported = true;
    _monitorReport = level;
    if (_sink case final MonitorLevelSink sink) sink.reportMonitorLevel(level);
  }

  /// The level for the mode the radio is in, switching on a voice monitor
  /// that is not known to be on when there is something to hear. Reported
  /// as set at once: a set is answered with a bare ACK, and the next state
  /// poll reads back what the radio took.
  @override
  void setMonitorLevel(double level) {
    final value = receiveLevelOn(level, 255);
    if (_monitorMode == null) return;
    if (_monitorInCw) {
      final item = _sidetoneItem;
      if (item == null || !_sidetoneSupport.available) return;
      _send(buildSetMenuLevelFrame(to: radioAddress, from: controllerAddress, item: item, value: value));
      _sidetoneLevel = value;
    } else {
      if (!_voiceMonitorAvailable) return;
      _send(buildSetLevelFrame(to: radioAddress, from: controllerAddress, level: civLevelMonitor, value: value));
      if (value > 0 && _monitorOn != true) {
        _send(buildSetMonitorSwitchFrame(to: radioAddress, from: controllerAddress, on: true));
        _monitorOn = true;
      }
      _monitorLevelValue = value;
    }
    _reportMonitor();
  }
}
