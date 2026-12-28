// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// SPE Expert amplifiers — the 1.3K-FA, 1.5K-FA and 2K-FA — over their own
// control port (docs/design/cat.md § SPE Expert). The wire format is
// spe_expert_codec.dart's.
//
// The session POLLS: the amplifier says nothing unasked, and a key pressed on
// its own panel shows only in the next status.

import 'dart:async';
import 'dart:typed_data';

import '../amplifier_output.dart';
import '../driver.dart';
import '../equipment.dart' show AmplifierLevel, AmplifierStatus, EquipmentState;
import '../transport.dart' show ControlLinesConnection;
import 'poll_config.dart';
import 'spe_expert_codec.dart';

/// How often to ask for the status while receiving, when the node does not
/// say ([pollIntervalConfigKey]). The poll is the only reading there is, and
/// what proves the amplifier is still there.
const speIdlePollInterval = Duration(seconds: 1);

/// How often while it transmits, for its output and SWR. Faster than this
/// fills the amplifier's input, and a key pressed then is lost: spe-remote,
/// which drives these amplifiers on hardware, measured it.
const speTransmitPollInterval = Duration(milliseconds: 200);

/// How long after a key press to ask again, rather than at the next poll:
/// long enough for the amplifier to have acted on it.
const speAfterKeyPoll = Duration(milliseconds: 150);

/// How long DTR stays low before Power On raises it, so the amplifier sees a
/// rise even when the line was already high.
const spePowerOnEdge = Duration(milliseconds: 500);

class SpeExpertDriver extends EquipmentDriver implements AmplifierOutput {
  const SpeExpertDriver();

  @override
  String get key => 'spe-expert';

  @override
  String get name => 'SPE Expert';

  /// Its antenna ports, wired in the station's antenna graph and read from its status, never
  /// set (docs/design/cat.md § The antenna graph). As many as the largest of the three has until
  /// it says which it is: one entry covers them all.
  @override
  int get antennaPortCount => 6;

  @override
  bool get powerHeldByLine => true;

  /// LOW, MID and MAX are SPE's own figures. Its manuals give no drive for full output. For the
  /// 1.3K-FA, the gain and the 6 m limit are QST's measurements (July 2016: 30 to 35 W for full
  /// output, 1100 W on 6 m); for the others, the "up to 15 dB" SPE states.
  @override
  num outputFor(num drive, AmplifierStatus status) {
    final small = status.model == '13K';
    final rated = switch (status.model) {
      '13K' => status.band == '6m' ? 1100 : 1300,
      '20K' => 2000,
      _ => 1500,
    };
    return amplifiedPower(
      drive,
      gain: small ? 40 : 30,
      limit: switch (status.level) {
        AmplifierLevel.low => 500,
        AmplifierLevel.mid => small ? 900 : 1000,
        AmplifierLevel.high => rated,
      },
    );
  }

  @override
  bool covers(String band, AmplifierStatus status) => speBandsOf(status.model).contains(band);

  /// The ports of the model it reports, where the guide says how many that one has.
  @override
  int antennaPortCountFor(EquipmentState state) => speAntennaPorts[state.amplifier?.model] ?? antennaPortCount;

  /// Its two radio inputs.
  @override
  int get devicePortCount => 2;

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => [
    pollConfigElement(fallback: speIdlePollInterval),
  ];

  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => key == pollIntervalConfigKey ? validatePollInterval(value) : null;

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) =>
      SpeExpertSession(sink, idlePollInterval: idlePollIntervalFor(config, fallback: speIdlePollInterval));
}

class SpeExpertSession implements AmplifierSession {
  final EquipmentSink _sink;
  final Duration idlePollInterval;

  SpeExpertSession(this._sink, {this.idlePollInterval = speIdlePollInterval});

  final _framer = SpeFramer();
  bool _wantUpdates = false;
  Timer? _pollTimer;
  bool _transmitting = false;

  /// Whether the diagnostic showing now is this session's complaint about
  /// the reports, which the next good one clears.
  bool _complaining = false;

  void _send(int code) => _sink.send(speCommand(code));

  /// Asks now, and again in [after] — or in the interval the amplifier's
  /// last report calls for.
  void _poll() {
    _send(speStatusRequestCode);
    _schedule(_transmitting ? speTransmitPollInterval : idlePollInterval);
  }

  void _schedule(Duration after) {
    _pollTimer?.cancel();
    _pollTimer = Timer(after, () {
      if (_wantUpdates) _poll();
    });
  }

  @override
  void startUpdates() {
    _wantUpdates = true;
    _poll();
  }

  @override
  void stopUpdates() {
    _wantUpdates = false;
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  @override
  void teardown() {
    stopUpdates();
    _framer.reset();
    _transmitting = false;
  }

  @override
  Duration? get expectedUpdateInterval => idlePollInterval;

  @override
  void handleData(Uint8List chunk) {
    final frames = _framer.add(chunk);
    if (_framer.rejected > 0) {
      _sink.reportDiagnostic('${_framer.rejected} frame(s) failed their checksum');
      _framer.rejected = 0;
      _complaining = true;
    }
    for (final frame in frames) {
      switch (frame) {
        case SpeAckFrame():
          _sink.reportAlive();
        case SpeStatusFrame(:final text):
          final status = parseSpeStatus(text);
          if (status == null) {
            // It answered, with a report the guide does not describe: the
            // amplifier is there, so this is not silence.
            _sink.reportAlive();
            _sink.reportDiagnostic('status not understood: $text');
            _complaining = true;
            continue;
          }
          if (_complaining) {
            _sink.reportDiagnostic(null);
            _complaining = false;
          }
          final speedUp = status.transmitting && !_transmitting;
          _transmitting = status.transmitting;
          _sink.reportAlive();
          if (_sink case final AmplifierSink amplifier) amplifier.reportAmplifier(status);
          // Keyed since the last report: its first readings on the air are
          // the ones the operator is waiting for.
          if (speedUp && _wantUpdates) _schedule(speTransmitPollInterval);
      }
    }
  }

  @override
  void pressKey(AmplifierKey key) {
    _send(speKeyCodes[key]!);
    if (_wantUpdates) _schedule(speAfterKeyPoll);
  }

  ControlLinesConnection? get _lines => switch (_sink) {
    final ControlLinesSink sink => sink.controlLines,
    _ => null,
  };

  /// The port's DTR line, which SPE's manuals say keeps the amplifier on
  /// while it is held: "kept ON by a remote device (transceiver or USB
  /// port)". Low first, so it sees a rise — but not when it is answering:
  /// held by the line already, half a second low would switch it off, on
  /// the air or not.
  @override
  bool get canPowerOn => _lines != null;

  @override
  Future<bool> powerOn({bool answering = false}) async {
    final lines = _lines;
    if (lines == null) return false;
    if (!answering) {
      if (!await lines.setDtr(false)) return false;
      await Future<void>.delayed(spePowerOnEdge);
    }
    if (!await lines.setDtr(true)) return false;
    _sink.reportDiagnostic('Power On: DTR held high');
    return true;
  }

  /// The line goes low, and OFF is pressed whatever the line did: an
  /// amplifier held only by the line goes off with it, and one switched on
  /// at its panel only at the key. Over a connection with no live lines, the
  /// key alone.
  @override
  Future<bool> powerOff() async {
    final lines = _lines;
    try {
      if (lines != null && !await lines.setDtr(false)) return false;
    } finally {
      _send(speSwitchOffCode);
    }
    if (lines != null) _sink.reportDiagnostic('Power Off: DTR low, OFF pressed');
    return true;
  }

  @override
  String toString() => 'SpeExpertSession(${_transmitting ? 'TX' : 'RX'})';
}
