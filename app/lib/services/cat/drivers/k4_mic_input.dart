// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A K4's mic input, `MI`: the front or rear mic, LINE IN, or a mic with LINE IN (MI0…MI4, K4
// Programmer's Reference), named in the Audio dialog and picked there. Over USB or the LAN CAT
// port MI is also what a phone message from the computer moves to LINE IN and puts back
// (k4_setting_switch.dart), so there every read goes through that switch, which matches the K4's
// replies to its reads in order; while a message has MI at LINE IN, the input shown, and the one
// a pick changes, is the one put back after. Read as a session starts and after each pick: a
// change made on the radio's own menu shows at the next connection. Not yet met on hardware.

part of 'kenwood_driver.dart';

/// MI0…MI4, as the K4's MIC INP button names the first three.
const _k4MicInputs = ['FRONT', 'REAR', 'LINE IN', 'FRONT + LINE IN', 'REAR + LINE IN'];

mixin _K4MicInput implements RadioMicInputSession {
  bool get isK4;
  EquipmentSink get _sink;
  K4SettingSwitch? get _lineIn;
  void _send(String command);

  /// MI as last read, where no switch keeps it: over the secure remote connection. Only a reply
  /// moves it, so a pick the radio never answers is not shown as taken.
  int? _micRead;

  /// A pick sent there and not yet read back, to say so when the radio reads something else.
  int? _micAsked;

  void _readMicInput() {
    if (!isK4) return;
    final lineIn = _lineIn;
    lineIn == null ? _send('MI;') : lineIn.read();
  }

  void _heardMicInput(String params) {
    final lineIn = _lineIn;
    if (lineIn != null) {
      lineIn.heard(params);
    } else if (params.length == 1) {
      _micRead = int.tryParse(params);
      if (_micAsked case final asked? when asked != _micRead) _sink.reportDiagnostic('the radio read MI$params after MI$asked was picked');
      _micAsked = null;
    }
    _reportMicInput();
  }

  void _reportMicInput() {
    final lineIn = _lineIn;
    final value = lineIn == null ? _micRead : lineIn.operatorValue;
    if (_sink case final RadioMicInputSink sink) {
      sink.reportMicInputs((current: value == null ? null : _k4MicInputs.elementAtOrNull(value), offered: _k4MicInputs));
    }
  }

  @override
  void setMicInput(String input) {
    final value = _k4MicInputs.indexOf(input);
    if (!isK4 || value < 0) return;
    final lineIn = _lineIn;
    if (lineIn != null) {
      lineIn.setByOperator(value);
    } else {
      _micAsked = value;
      _send('MI$value;MI;');
    }
    _reportMicInput();
  }
}
