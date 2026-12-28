// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An amplifier that is only ever as far away as this object: every key taken
// at once, a kilowatt's worth of estimate, and no RF. Paired with
// placeholder_transport.dart, for placeholder_radio_driver.dart's reason: it
// exercises everything above an amplifier driver — its ports in the station's
// wiring, the Power control's estimate and Operate key, what a contact logs —
// on a build with no amplifier, the web included. It proves nothing about any
// real one.

import 'dart:async';
import 'dart:typed_data';

import '../amplifier_output.dart';
import '../driver.dart';
import '../equipment.dart' show AmplifierLevel, AmplifierStatus;

const simulatedAmplifierAntennas = 2, simulatedAmplifierInputs = 2;

/// How often it restates its state: well inside `catStaleAfter`, which would
/// otherwise call an amplifier nobody is touching one that is off.
const _restateEvery = Duration(seconds: 10);

class SimulatedAmplifierDriver extends EquipmentDriver implements AmplifierOutput {
  const SimulatedAmplifierDriver();

  @override
  String get key => 'simulated-amplifier';

  @override
  String get name => 'Simulated Amplifier';

  @override
  int get antennaPortCount => simulatedAmplifierAntennas;

  @override
  int get devicePortCount => simulatedAmplifierInputs;

  /// No band keys: it hears no radio, so it has no band to step from.
  @override
  Set<AmplifierKey> get amplifierKeys => const {AmplifierKey.operate, AmplifierKey.antenna, AmplifierKey.input, AmplifierKey.level};

  @override
  num outputFor(num drive, AmplifierStatus status) => amplifiedPower(
    drive,
    gain: 20,
    limit: switch (status.level) {
      AmplifierLevel.low => 250,
      AmplifierLevel.mid => 500,
      AmplifierLevel.high => 1000,
    },
  );

  @override
  bool covers(String band, AmplifierStatus status) => amplifierHfAnd6m.contains(band);

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [];

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => SimulatedAmplifierSession(sink);
}

/// Comes up on and in standby, as an amplifier does. Switched off it says nothing more, which is
/// all a real one does.
class SimulatedAmplifierSession implements AmplifierSession {
  SimulatedAmplifierSession(this._sink);

  final EquipmentSink _sink;
  Timer? _restate;

  bool _on = true;
  bool _operate = false;
  int _antenna = 1;
  int _input = 1;
  AmplifierLevel _level = AmplifierLevel.high;

  void _publish() {
    if (!_on) return;
    _sink.reportAlive();
    if (_sink case final AmplifierSink sink) {
      sink.reportAmplifier(
        AmplifierStatus(model: 'Simulated', operate: _operate, transmitting: false, input: _input, antenna: _antenna, level: _level, temperature: 25),
      );
    }
  }

  @override
  void pressKey(AmplifierKey key) {
    if (!_on) return;
    switch (key) {
      case AmplifierKey.operate:
        _operate = !_operate;
      case AmplifierKey.antenna:
        _antenna = _antenna % simulatedAmplifierAntennas + 1;
      case AmplifierKey.input:
        _input = _input % simulatedAmplifierInputs + 1;
      case AmplifierKey.level:
        _level = AmplifierLevel.values[(_level.index + 1) % AmplifierLevel.values.length];
      case AmplifierKey.tune || AmplifierKey.bandDown || AmplifierKey.bandUp:
        return;
    }
    _publish();
  }

  @override
  bool get canPowerOn => true;

  @override
  Future<bool> powerOn({bool answering = false}) async {
    if (!_on) {
      _on = true;
      _operate = false;
    }
    _publish();
    return true;
  }

  @override
  Future<bool> powerOff() async {
    _on = false;
    return true;
  }

  @override
  void handleData(Uint8List chunk) {}

  @override
  void startUpdates() {
    _publish();
    _restate?.cancel();
    _restate = Timer.periodic(_restateEvery, (_) => _publish());
  }

  @override
  void stopUpdates() {
    _restate?.cancel();
    _restate = null;
  }

  @override
  void teardown() => stopUpdates();

  @override
  Duration? get expectedUpdateInterval => null;
}
