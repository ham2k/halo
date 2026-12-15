// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Kenwood-protocol radio's transmit monitor, read at the passband's pace
// and set from the Audio Mixing panel's Monitor slider: the `ML` level of a
// pinned [KenwoodDriver.monitorDialectKey], with the TS-890S and TS-990S's
// `MO0` switch, and a directly connected K4's `MLm` per monitor class
// (k4_codec.dart). In CW the slider is the sidetone only where `ML` is
// documented to set it — the Elecraft line's — and absent elsewhere, rather
// than a slider that changes nothing the operator hears.

part of 'kenwood_driver.dart';

mixin _KenwoodMonitor {
  EquipmentSink get _sink;
  Map<String, dynamic> get _config;
  VfoReading? get _lastReported;
  bool get _transmitting;
  bool get isK4;
  bool get remote;
  void _send(String command);

  /// Never a K4's, whose `ML` is its own — and whose remote session's inner
  /// [KenwoodSession] shares its bytes with K4SharedSession, which reads it.
  late final KenwoodMonitorDialect? _monitorDialect = isK4 ? null : KenwoodDriver.monitorDialectFrom(_config);

  /// A K4 on its own CAT link, over USB or its LAN port.
  bool get _k4Monitor => isK4 && !remote;

  bool get _monitored => _monitorDialect != null || _k4Monitor;

  /// `ML` as the radio last answered, on its own range. Null until it has.
  int? _monitorValue;

  /// `MO0` as the radio last answered, on a dialect with the switch. Null
  /// until it has.
  bool? _monitorOn;

  /// The K4's monitor class for the mode now in use, from its `IF`, and the
  /// level 0…100 last read or set for each class: one transmitter, one level
  /// per class whichever mode put it there.
  int? _k4MonitorClass;
  final _k4MonitorLevels = <int, int>{};

  /// The K4 echoed an `ML` read back refused (`ML0?;`).
  bool _k4MonitorRefused = false;

  int _monitorPollsToSkip = 0;

  /// What [_reportMonitor] last said, and whether it has said anything.
  double? _monitorLevel;
  bool _monitorReported = false;

  /// The same refusal bookkeeping as the tuner's — see `_tunerRead`. Not the
  /// K4's, which names the command it refuses.
  late final _monitorRead = OptionalRead(_sink, 'radio refuses ML; transmit monitor not asked again', onGiveUp: _reportMonitor);

  bool get _monitorInCw => switch (_lastReported?.mode) {
    'CW' || 'CW-R' => true,
    _ => false,
  };

  /// Whether the mode now in use has a level to ask for.
  bool get _monitorAsks => _k4Monitor
      ? !_k4MonitorRefused && _k4MonitorClass != null
      : _monitorDialect != null && _monitorRead.available && _lastReported?.mode != null && (_monitorDialect.sidetone || !_monitorInCw);

  void _resetMonitor() {
    _monitorValue = null;
    _monitorOn = null;
    _k4MonitorClass = null;
    _k4MonitorLevels.clear();
    _k4MonitorRefused = false;
    _monitorPollsToSkip = 0;
    _monitorAnswersOwed = 0;
    _monitorLevel = null;
    _monitorReported = false;
    _monitorRead.reset();
  }

  /// Every [kenwoodPassbandReadEvery]th poll, never while transmitting — the
  /// passband's reasons — and never in a mode it has no level for.
  void _requestMonitor() {
    if (!_monitorAsks || _transmitting) return;
    if (_monitorPollsToSkip > 0) {
      _monitorPollsToSkip--;
      return;
    }
    _monitorPollsToSkip = kenwoodPassbandReadEvery - 1;
    if (_k4Monitor || _monitorRead.judge()) _readMonitor();
  }

  void _readMonitor() {
    if (_k4Monitor) return _send('ML$_k4MonitorClass;');
    _monitorRead.sent();
    _monitorAnswersOwed = _monitorDialect!.switched ? 2 : 1;
    _send(buildKenwoodReadMonitorLevelCommand());
    if (_monitorDialect.switched) _send(buildKenwoodReadMonitorCommand());
  }

  /// The answers the last read is still owed. A `?;` names no command, so a
  /// radio that answers `ML` and refuses `MO0` is only seen to refuse while
  /// the `ML` answer does not count as the whole read answered: it would
  /// leave the slider waiting on the switch, unseen, all session.
  int _monitorAnswersOwed = 0;

  /// Read again at once: an Elecraft's `ML` is the new mode's own, and a
  /// Kenwood's comes back from CW, where it was not read.
  void _monitorModeChanged() {
    if (_monitorDialect == null) return;
    _reportMonitor();
    if (_monitorAsks && !_transmitting) _readMonitor();
  }

  /// A K4 status's monitor class: read at once when it moves, since the
  /// operator may have set the new class's level on the radio meanwhile.
  void _k4MonitorClassIs(int? monitorClass) {
    if (!_k4Monitor || monitorClass == _k4MonitorClass) return;
    _k4MonitorClass = monitorClass;
    _reportMonitor();
    if (_monitorAsks && !_transmitting) _readMonitor();
  }

  void _handleMonitor(String command, String params) {
    if (_k4Monitor) return _handleK4Monitor(command, params);
    if (command == 'ML') {
      final value = parseKenwoodMonitorLevelParams(params);
      if (value == null) return;
      _monitorValue = value;
    } else {
      final on = parseKenwoodMonitorParams(params);
      if (on == null || !_monitorDialect!.switched) return;
      _monitorOn = on;
    }
    // A radio that answers both has the monitor, whatever refusals were
    // taken for a lack of one before.
    if (_monitorAnswersOwed > 0) _monitorAnswersOwed--;
    if (_monitorAnswersOwed == 0) _monitorRead.reset();
    _reportMonitor();
  }

  void _handleK4Monitor(String command, String params) {
    if (command != 'ML') return;
    if (params.endsWith('?')) {
      if (!_k4MonitorRefused) _sink.reportDiagnostic('K4 refuses ML$params; transmit monitor not asked again');
      _k4MonitorRefused = true;
    } else if (parseK4MonitorLevel(params) case final reading?) {
      _k4MonitorLevels[reading.monitorClass] = reading.level;
    } else {
      return;
    }
    _reportMonitor();
  }

  /// The level in the mode now in use: 0 while switched off, and null until
  /// the radio has answered every read the dialect makes.
  double? _monitorNow() {
    if (_k4Monitor) {
      final level = _k4MonitorLevels[_k4MonitorClass];
      return _k4MonitorRefused || level == null ? null : level / 100;
    }
    final dialect = _monitorDialect, value = _monitorValue;
    if (dialect == null || value == null || !_monitorAsks) return null;
    if (dialect.switched && _monitorOn != true) return _monitorOn == null ? null : 0;
    return value.clamp(0, dialect.top) / dialect.top;
  }

  /// Only on a change: the poll restates the level every few seconds. A K4
  /// whose new class is not read yet keeps what it showed, rather than hide
  /// the slider for the moment the read takes.
  void _reportMonitor() {
    final level = _monitorNow();
    if (_monitorReported && level == _monitorLevel) return;
    if (_k4Monitor && level == null && !_k4MonitorRefused) return;
    _monitorReported = true;
    _monitorLevel = level;
    if (_sink case final MonitorLevelSink sink) sink.reportMonitorLevel(level);
  }

  /// Writes nothing until there is a level to set: in a mode this dialect
  /// reads, once the radio has answered — the slider is not shown before
  /// then — or, on a K4, once its status has said the class. Taken as set
  /// rather than read back, which a drag would turn into a read per step;
  /// the poll corrects a value the radio did not take.
  void setMonitorLevel(double level) {
    if (_k4Monitor) {
      final monitorClass = _k4MonitorClass;
      if (_k4MonitorRefused || monitorClass == null) return;
      final value = receiveLevelOn(level, 100);
      _send(buildK4SetMonitorLevelCommand(monitorClass, value));
      _k4MonitorLevels[monitorClass] = value;
      return _reportMonitor();
    }
    final dialect = _monitorDialect;
    if (dialect == null || _monitorNow() == null) return;
    final value = receiveLevelOn(level, dialect.top);
    _send(buildKenwoodSetMonitorLevelCommand(value));
    _monitorValue = value;
    if (dialect.switched && value > 0 && _monitorOn != true) {
      _send(buildKenwoodSetMonitorCommand(on: true));
      _monitorOn = true;
    }
    _reportMonitor();
  }
}
