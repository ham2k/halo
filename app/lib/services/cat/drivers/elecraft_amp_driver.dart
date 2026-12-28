// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Elecraft's KPA500 and KPA1500 amplifiers over their own control port
// (docs/design/cat.md § Elecraft KPA500 and KPA1500). The wire format is
// elecraft_amp_codec.dart's.
//
// The session POLLS, one GET at a time: the amplifier says nothing unasked,
// and has no flow control, so a GET sent before the last is answered can be
// lost in its small input buffer.

import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import '../amplifier_output.dart';
import '../driver.dart';
import '../equipment.dart' show AmplifierLevel, AmplifierStatus, AmplifierTuner, AmplifierAlarm;
import 'elecraft_amp_codec.dart';
import 'poll_config.dart';

/// The two amplifiers: what tells their sessions apart.
enum ElecraftAmp {
  kpa500('KPA500'),
  kpa1500('KPA1500');

  const ElecraftAmp(this.model);

  /// Its name, as `AmplifierStatus.model` and `modelName` carry it.
  final String model;
}

/// How often to read it while receiving, when the node does not say ([pollIntervalConfigKey]).
const elecraftAmpIdlePollInterval = Duration(seconds: 1);

/// How often while it transmits, for its output and SWR.
const elecraftAmpTransmitPollInterval = Duration(milliseconds: 250);

/// How long to wait for a GET's answer before going on to the next.
const elecraftAmpAnswerTimeout = Duration(seconds: 1);

/// How long a sleeping KPA1500 is given to wake on the semicolons sent ahead of `^ON1;`: its
/// reference says it may miss the first few characters while waking.
const elecraftAmpWakeTime = Duration(milliseconds: 300);

class ElecraftAmpDriver extends EquipmentDriver implements AmplifierOutput {
  final ElecraftAmp amp;

  /// Reached over its TCP server rather than a serial port: a sleeping amplifier answers
  /// nothing there, so Power On has no way in.
  final bool overNetwork;

  const ElecraftAmpDriver(this.amp, {this.overNetwork = false});

  @override
  String get key => 'elecraft-${amp.name}';

  @override
  String get name => 'Elecraft ${amp.model}';

  /// ANT 1 and ANT 2 on a KPA1500; a KPA500's one output, so a wiring can still say which
  /// antenna it feeds.
  @override
  int get antennaPortCount => amp == ElecraftAmp.kpa1500 ? 2 : 1;

  /// One radio input on either.
  @override
  int get devicePortCount => 1;

  @override
  Set<AmplifierKey> get amplifierKeys => amp == ElecraftAmp.kpa1500 ? _kpa1500Keys : _kpa500Keys;

  /// Elecraft's figures: 30 to 40 W in for 500 W out of a KPA500, and typically 50 W for 1500 W
  /// out of a KPA1500, each rated the same from 160 m to 6 m.
  @override
  num outputFor(num drive, AmplifierStatus status) =>
      amp == ElecraftAmp.kpa1500 ? amplifiedPower(drive, gain: 30, limit: 1500) : amplifiedPower(drive, gain: 15, limit: 500);

  @override
  bool covers(String band, AmplifierStatus status) => elecraftAmpBands.contains(band);

  static const _kpa500Keys = {AmplifierKey.operate, AmplifierKey.bandDown, AmplifierKey.bandUp};
  static const _kpa1500Keys = {AmplifierKey.operate, AmplifierKey.tune, AmplifierKey.antenna, AmplifierKey.bandDown, AmplifierKey.bandUp};

  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => [
    pollConfigElement(fallback: elecraftAmpIdlePollInterval),
  ];

  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => key == pollIntervalConfigKey ? validatePollInterval(value) : null;

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => ElecraftAmpSession(
    sink,
    amp: amp,
    overNetwork: overNetwork,
    idlePollInterval: idlePollIntervalFor(config, fallback: elecraftAmpIdlePollInterval),
  );
}

class ElecraftAmpSession implements AmplifierSession {
  final EquipmentSink _sink;
  final ElecraftAmp amp;
  final bool overNetwork;
  final Duration idlePollInterval;

  ElecraftAmpSession(this._sink, {required this.amp, this.overNetwork = false, this.idlePollInterval = elecraftAmpIdlePollInterval});

  bool get _kpa1500 => amp == ElecraftAmp.kpa1500;

  final _framer = ElecraftAmpFramer();

  /// What waits for the wire, each with the GET it asks when it is one (its letters alone).
  final _outbox = Queue<_Out>();

  /// Who waits on a GET's answer, by command: null when it goes unanswered.
  final _waiters = <String, List<Completer<String?>>>{};

  /// The GET on the wire, until it is answered or [elecraftAmpAnswerTimeout] passes.
  String? _awaiting;
  Timer? _answerTimer;
  Timer? _pollTimer;
  bool _wantUpdates = false;
  bool _closed = false;

  /// An asked GET's answer is in and its asker has yet to act on it: nothing more goes until it
  /// has, or what it sends next waits behind another GET.
  bool _paused = false;

  /// A KPA1500 that answers `^ON0;`: its processor wakes for the polls while its power supplies
  /// stay off, so it reads as not answering rather than as standby.
  bool _asleep = false;

  /// A round of reads is out, and ends in a report once the outbox empties.
  bool _round = false;

  bool? _operate;
  int? _band;
  int? _antenna;
  bool? _tunerInline;
  int _watts = 0;
  double _swr = 0;
  double _volts = 0;
  double _amps = 0;
  int _temperature = 0;
  AmplifierAlarm? _alarm;

  bool get _transmitting => _watts > 0;

  static _Out _command(String body) => (wire: '^$body;', get: RegExp(r'^[A-Z]+$').hasMatch(body) ? body : null);

  /// One round of reads: everything while receiving; on the air, only what moves there. Supply
  /// volts and amps only there: they are zero while receiving ([AmplifierStatus.volts]).
  void _readRound() {
    _round = true;
    _outbox.addAll(
      (_transmitting
              ? const ['WS', 'OS', 'VI', 'TM', 'FL']
              : [
                  if (_kpa1500) 'ON',
                  'OS',
                  'BN',
                  if (_kpa1500) ...['AN', 'AI'],
                  'WS',
                  'TM',
                  'FL',
                ])
          .map(_command),
    );
    _pump();
  }

  /// Puts [items] ahead of anything waiting, as an operator's command goes, and reports once
  /// they are read back, as a round does.
  void _sendFirst(List<_Out> items) {
    for (final item in items.reversed) {
      _outbox.addFirst(item);
    }
    _round = true;
    _pump();
  }

  /// Asks [get] ahead of anything waiting; null when it goes unanswered.
  Future<String?> _ask(String get) {
    final waiter = Completer<String?>();
    (_waiters[get] ??= []).add(waiter);
    _sendFirst([_command(get)]);
    return waiter.future;
  }

  void _answer(String get, String? data) {
    for (final waiter in _waiters.remove(get) ?? const <Completer<String?>>[]) {
      _paused = true;
      waiter.complete(data);
    }
  }

  /// Sends what is waiting, up to and including the next GET, and stops there until it is
  /// answered. A round whose last answer is in reports, and the next is scheduled.
  void _pump() {
    if (_paused) return;
    while (_awaiting == null && _outbox.isNotEmpty) {
      final (:wire, :get) = _outbox.removeFirst();
      _sink.send(Uint8List.fromList(ascii.encode(wire)));
      if (get != null) {
        _awaiting = get;
        _answerTimer = Timer(elecraftAmpAnswerTimeout, _unanswered);
      }
    }
    if (_awaiting == null && _outbox.isEmpty && _round) {
      _round = false;
      _report();
      _schedule(_transmitting ? elecraftAmpTransmitPollInterval : idlePollInterval);
    }
  }

  void _unanswered() {
    if (_awaiting case final get?) _answer(get, null);
    _awaiting = null;
    _pump();
  }

  void _schedule(Duration after) {
    _pollTimer?.cancel();
    _pollTimer = Timer(after, () {
      if (_wantUpdates && !_round) _readRound();
    });
  }

  void _report() {
    final operate = _operate;
    if (operate == null) return;
    final status = AmplifierStatus(
      model: amp.model,
      modelName: amp.model,
      operate: operate,
      transmitting: _transmitting,
      input: 1,
      // Neither has an output level of its own; it reads as the SPE's highest (SD's call: the
      // status keeps the shape extensions already read).
      level: AmplifierLevel.high,
      band: _band != null && _band! >= 0 && _band! < elecraftAmpBands.length ? elecraftAmpBands[_band!] : null,
      // Antenna numbers past 2 are a KPA1500's for an external switch, routed through either
      // connector by band; which one is not read here, so they name no port.
      antenna: _kpa1500 ? (_antenna == 1 || _antenna == 2 ? _antenna : null) : 1,
      tuner: _kpa1500 && _tunerInline != null ? (_tunerInline! ? AmplifierTuner.inline : AmplifierTuner.bypassed) : null,
      outputWatts: _watts,
      swr: _swr,
      antennaSwr: _swr,
      volts: _transmitting ? _volts : 0,
      amps: _transmitting ? _amps : 0,
      temperature: _temperature,
      alarm: _alarm,
    );
    if (_sink case final AmplifierSink amplifier) amplifier.reportAmplifier(status);
  }

  @override
  void startUpdates() {
    _wantUpdates = true;
    if (!_round) _readRound();
  }

  @override
  void stopUpdates() {
    _wantUpdates = false;
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  @override
  void teardown() {
    _closed = true;
    stopUpdates();
    _answerTimer?.cancel();
    _answerTimer = null;
    _awaiting = null;
    _outbox.clear();
    _round = false;
    _framer.reset();
    _operate = null;
    _watts = 0;
    for (final get in [..._waiters.keys]) {
      _answer(get, null);
    }
    _paused = false;
  }

  @override
  Duration? get expectedUpdateInterval => idlePollInterval;

  @override
  void handleData(Uint8List chunk) {
    for (final (:command, :data) in _framer.add(chunk)) {
      _read(command, data);
      if (!_asleep) _sink.reportAlive();
      _answer(command, data);
      if (command == _awaiting) {
        _answerTimer?.cancel();
        _answerTimer = null;
        _awaiting = null;
      }
      // A tune answers `^FT;` once it ends, unasked: read what it left.
      if (command == 'FT' && _wantUpdates && !_round) _readRound();
    }
    _pump();
  }

  void _read(String command, String data) {
    switch (command) {
      case 'ON' when _kpa1500 && (data == '0' || data == '1'):
        _asleep = data == '0';
        // The rest of the round would read a sleeping amplifier's leftovers; a SET queued
        // behind it (Power On's `^ON1;`) still goes.
        if (_asleep) {
          if (_sink case final AmplifierSink amplifier) amplifier.reportAmplifier(null);
          _operate = null;
          _watts = 0;
          final dropped = [for (final item in _outbox) ?item.get];
          _outbox.removeWhere((item) => item.get != null);
          for (final get in dropped) {
            _answer(get, null);
          }
        }
      case 'OS' when data == '0' || data == '1':
        _operate = data == '1';
      case 'BN':
        _band = int.tryParse(data);
      case 'AN':
        _antenna = int.tryParse(data);
      case 'AI' when data == '0' || data == '1':
        _tunerInline = data == '1';
      case 'WS':
        if (parseElecraftAmpPowerSwr(data) case final reading?) {
          _watts = reading.watts;
          _swr = reading.swr;
        }
      case 'TM':
        _temperature = int.tryParse(data.trim()) ?? _temperature;
      case 'VI':
        if (parseElecraftAmpVoltsAmps(data, ampsInTenths: !_kpa1500) case final reading?) {
          _volts = reading.volts;
          _amps = reading.amps;
        }
      case 'FL':
        _alarm = elecraftAmpAlarm(data, kpa1500: _kpa1500);
    }
  }

  /// Each key as the command that does what the panel's key does, ahead of anything else
  /// waiting, and the GET that reads where it landed after it. A key it does not have does
  /// nothing.
  ///
  /// Operate and band step from where the last press SENT them, not from the last read: a
  /// second press before the first is read back otherwise repeats the first's SET, and two
  /// Band Ups land one band up, two Operates where neither was pressed.
  @override
  void pressKey(AmplifierKey key) {
    final commands = switch (key) {
      AmplifierKey.operate when _operate != null => _operateToggle(),
      AmplifierKey.bandDown || AmplifierKey.bandUp when _band != null => _bandStep(key == AmplifierKey.bandUp ? 1 : -1),
      // `^AN0;` is the panel's ANTENNA key: the next antenna enabled on this band.
      AmplifierKey.antenna when _kpa1500 => ['AN0', 'AN'],
      // A full-search tune, as the panel's ATU TUNE: the radio has to send the carrier.
      AmplifierKey.tune when _kpa1500 => ['FT'],
      _ => const <String>[],
    };
    if (commands.isNotEmpty) _sendFirst([for (final body in commands) _command(body)]);
  }

  List<String> _operateToggle() {
    final operate = _operate = !_operate!;
    return ['OS${operate ? 1 : 0}', 'OS'];
  }

  List<String> _bandStep(int by) {
    final next = _band! + by;
    if (next < 0 || next >= elecraftAmpBands.length) return const [];
    _band = next;
    return ['BN${next.toString().padLeft(2, '0')}', 'BN'];
  }

  /// Over a serial port only: a sleeping KPA1500 wakes on characters arriving at its USB port,
  /// and a KPA500 waits in its boot block for `P`. Neither answers anything over the network
  /// while off.
  @override
  bool get canPowerOn => !overNetwork;

  /// Decided here, from what the amplifier says, not from [answering]: the service's stale mark
  /// says a just-switched-off amplifier is still answering for half a minute, and says nothing
  /// before the first read.
  ///
  /// A KPA1500 is always woken and sent `^ON1;`, which one already on ignores. A KPA500 is asked
  /// `^ON;` first, and sent `P` only when it does not answer: a `P` reaching the running
  /// firmware is the start of a garbled command.
  @override
  Future<bool> powerOn({bool answering = false}) async {
    if (overNetwork || _closed) return false;
    if (_kpa1500) {
      _sendFirst([(wire: ';;;;', get: null)]);
      await Future<void>.delayed(elecraftAmpWakeTime);
      if (_closed) return false;
      _sendFirst([_command('ON1'), _command('ON')]);
    } else {
      final on = await _ask('ON');
      if (_closed) return false;
      _paused = false;
      if (on == '1') {
        _pump();
        return true;
      }
      _sendFirst([(wire: 'P', get: null)]);
    }
    _sink.reportDiagnostic('Power On sent');
    return true;
  }

  @override
  Future<bool> powerOff() async {
    if (_closed) return false;
    _sendFirst([_command('ON0')]);
    _sink.reportDiagnostic('Power Off sent');
    return true;
  }

  @override
  String toString() => 'ElecraftAmpSession(${amp.model} ${_transmitting ? 'TX' : 'RX'})';
}

/// One thing for the wire, and the GET it asks when it is one.
typedef _Out = ({String wire, String? get});
