// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The FlexRadio SmartSDR protocol, exercised against lines captured from a
// live FLEX-6600 (SmartSDR v4.2.20.41343) over TCP port 4992 — carried over
// from app-polo's spec, which is the only place this protocol has ever been
// verified against real hardware.
//
// A session is pure given a fake sink, so all of this runs with no socket
// and no radio. `fakeAsync` for the session timers: a test that starts
// updates without stopping them would otherwise leak a live ping timer.

import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart' show AudioSocket;
import 'package:ham2k_logger/services/cat/cat_service.dart' show catStaleAfter;
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/flex_dax_switch.dart';
import 'package:ham2k_logger/services/cat/drivers/flexradio_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';
import 'package:ham2k_logger/services/cat/transports/flex_meter_socket.dart';

const _handshakeLines = ['V1.4.0.0', 'H5AC2F980'];

/// The radio's answer to `sub pan all`, which it sends once it has described
/// every pan.
void answerPans(FlexRadio radio, List<String> sent) {
  final line = sent.lastWhere((line) => line.contains('|sub pan all'));
  radio.handleData(Uint8List.fromList(utf8.encode('R${line.substring(1, line.indexOf('|'))}|0|\n')));
}

const _radioStatusLine = 'S5AC2F980|radio slices=3 panadapters=3 lineout_gain=60 nickname=RadioRoom callsign=N0CALL';
const _sliceStatusLine = 'S5AC2F980|slice 0 in_use=1 sample_rate=24000 RF_frequency=14.074000 client_handle=0x1C61D553 index_letter=A mode=DIGU wide=0';
const _sliceStatusLineWithDecimals =
    'S5AC2F980|slice 0 in_use=1 sample_rate=24000 RF_frequency=14.071820 client_handle=0x1C61D553 index_letter=A mode=CW wide=0';
const _otherSliceStatusLine = 'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 mode=USB';
const _transmitStatusLine = 'S5AC2F980|transmit tune=0 show_tx_in_waterfall=0 rfpower=75 tunepower=10';
const _sliceBStatusLine = 'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 client_handle=0x9F0012AB index_letter=B mode=LSB wide=0';
const _clientConnectedLine = 'S5AC2F980|client 0x9F0012AB connected client_id=42 local_ptt=0 program=SmartSDR-Win station=SHACK-PC';
const _clientDisconnectedLine = 'S5AC2F980|client 0x9F0012AB disconnected forced=0';

/// What `sub dvk all` answered on the FLEX-6600 (4.2.20), verbatim but for
/// the slots past 8 — the app offers one memory per function key.
const _dvkStatusLines = [
  'S7C1A8533|dvk status=idle enabled=1',
  'S7C1A8533|dvk added id=1 name="Recording 1" duration=2165',
  'S7C1A8533|dvk added id=2 name="Recording 2" duration=0',
  'S7C1A8533|dvk added id=3 name="59-NY-TU" duration=2165',
  'S7C1A8533|dvk added id=4 name="KI2D" duration=1925',
  'S7C1A8533|dvk added id=12 name="Recording 12" duration=1952',
];

class _FakeSink
    implements
        EquipmentSink,
        TunerSink,
        TuneCarrierSink,
        PassbandSink,
        RitXitSink,
        RadioAntennaSink,
        MonitorLevelSink,
        RadioVolumeSink,
        RadioVolumeMuteSink,
        RadioMicInputSink,
        ReceiverAudioSink {
  final micInputs = <RadioMicInputs?>[];
  @override
  void reportMicInputs(RadioMicInputs? inputs) => micInputs.add(inputs);

  final mutes = <RadioVolume, bool?>{};
  @override
  void reportRadioVolumeMuted(RadioVolume output, bool? muted) => mutes[output] = muted;

  final receiverAudio = <ReceiverAudio?>[];
  @override
  void reportReceiverAudio(ReceiverAudio? audio) => receiverAudio.add(audio);

  final volumes = <RadioVolume, double?>{};
  @override
  void reportRadioVolume(RadioVolume output, double? level) => volumes[output] = level;

  final monitorLevels = <double?>[];
  @override
  void reportMonitorLevel(double? level) => monitorLevels.add(level);

  final antennas = <RadioAntennas?>[];
  @override
  void reportAntennas(RadioAntennas? report) => antennas.add(report);

  final tuners = <TunerStatus?>[];
  @override
  void reportTuner(TunerStatus? status) => tuners.add(status);

  final tuneCarriers = <bool>[];
  @override
  void reportTuneCarrier(bool on) => tuneCarriers.add(on);

  final passbands = <Passband?>[];
  @override
  void reportPassband(Passband? passband) => passbands.add(passband);

  final ritXits = <RitXit?>[];
  @override
  void reportRitXit(RitXit? ritXit) => ritXits.add(ritXit);

  final sent = <String>[];
  final readings = <VfoReading>[];
  final powers = <num>[];
  final diagnostics = <String?>[];
  final problems = <String?>[];
  List<EquipmentChannel> channels = const [];

  @override
  void send(List<int> bytes) => sent.add(utf8.decode(bytes));

  @override
  void report(VfoReading reading) => readings.add(reading);

  @override
  void reportPower(num watts) => powers.add(watts);

  final keyerSpeeds = <int>[];
  final txReports = <bool>[];
  final meterReports = <(RadioMeter, num)>[];
  @override
  void reportTransmitting(bool transmitting) => txReports.add(transmitting);
  @override
  void reportMeter(RadioMeter meter, num value) => meterReports.add((meter, value));

  @override
  void reportKeyerSpeed(int wpm) => keyerSpeeds.add(wpm);
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  final voices = <VoiceActivity?>[];
  @override
  void reportVoiceActivity(VoiceActivity? activity) => voices.add(activity);

  final memoryLists = <List<VoiceMemory>>[];
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) => memoryLists.add(memories);

  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);

  @override
  void reportProblem(String? message) => problems.add(message);

  @override
  void reportChannels(List<EquipmentChannel> list) => channels = list;

  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}

  var alive = 0;
  @override
  void reportAlive() => alive++;

  EquipmentChannel channel(String key) => channels.firstWhere((c) => c.key == key);
}

class _ScopeSink extends _FakeSink implements SpectrumSink {
  final frames = <SpectrumFrame>[];
  @override
  void reportSpectrum(SpectrumFrame frame) => frames.add(frame);
  final spectrumSettings = <SpectrumSettings>[];
  @override
  void reportSpectrumSettings(SpectrumSettings settings) => spectrumSettings.add(settings);
  final spectrumProblems = <String?>[];
  @override
  void reportSpectrumProblem(String? message) => spectrumProblems.add(message);
}

/// A DAX IQ datagram shaped like the FLEX-6600's (cat_flex_spectrum_test.dart),
/// carrying [pairs] I/Q pairs of a steady carrier.
Uint8List _daxPacket(int stream, int pairs) {
  final words = 7 + pairs * 2 + 1;
  final bytes = ByteData(words * 4);
  bytes.setUint32(0, 0x1c510000 | words);
  bytes.setUint32(4, stream);
  bytes.setUint32(8, 0x00001c2d);
  bytes.setUint16(12, 0x534c);
  bytes.setUint16(14, 0x02e4);
  for (var i = 0; i < pairs; i++) {
    bytes.setFloat32(28 + i * 8, 1000, Endian.little);
  }
  return bytes.buffer.asUint8List();
}

/// One whole sweep of [rows] for [pan], shaped like RadioRoom's FFT
/// datagrams (class 0x8003, the pan's id as the stream id).
Uint8List _fftPacket(int pan, List<int> rows) {
  final bytes = ByteData((10 + (rows.length * 2 + 3) ~/ 4) * 4);
  bytes.setUint32(0, 0x38500000 | bytes.lengthInBytes ~/ 4);
  bytes.setUint32(4, pan);
  bytes.setUint32(8, 0x00001c2d);
  bytes.setUint32(12, 0x534c8003);
  bytes.setUint16(30, rows.length);
  bytes.setUint16(32, 2);
  bytes.setUint16(34, rows.length);
  for (var i = 0; i < rows.length; i++) {
    bytes.setUint16(40 + i * 2, rows[i]);
  }
  return bytes.buffer.asUint8List();
}

class _FakeMeterSocket implements FlexMeterSocket {
  @override
  int get port => 50123;

  @override
  AudioSocket? get audioSocket => null;
  @override
  String get radioAddress => '127.0.0.1';

  /// What was sent to the radio, as (port, bytes).
  final sent = <(int, List<int>)>[];
  void Function()? onSend;

  @override
  void send(List<int> data, int toPort) {
    onSend?.call();
    sent.add((toPort, data));
  }

  @override
  void close() {}
}

/// One VITA-49 meter packet carrying a single reading (SmartSDR metering
/// protocol: extension data, Flex OUI, meter class, then id/value pairs).
Uint8List _levelPacket({required int id, required double dbm}) {
  final data = ByteData(20);
  data.setUint32(0, 0x38000000 | (20 ~/ 4));
  data.setUint32(4, 0x80000000);
  data.setUint32(8, 0x001c2d);
  data.setUint32(12, 0x534c8002);
  data.setUint16(16, id);
  data.setInt16(18, (dbm * 128).round());
  return data.buffer.asUint8List();
}

extension on FlexRadioSession {
  /// The radio's wire, which every slice on it hears.
  void feed(String text) => radio.handleData(Uint8List.fromList(utf8.encode(text)));
}

void main() {
  late _FakeSink sink;
  late FlexRadioSession session;
  FlexRadio? shared;

  setUp(() {
    FlexDaxSwitch.forgetOwed();
    sink = _FakeSink();
    session = FlexRadioSession(sink);
    shared = null;
  });

  bool sentAny(String fragment) => sink.sent.any((line) => line.contains(fragment));

  /// The sequence number the last command containing [fragment] went out
  /// under, for the acknowledgement a test answers it with.
  int seqOf(String fragment) => int.parse(RegExp(r'^C(\d+)\|').firstMatch(sink.sent.lastWhere((line) => line.contains(fragment)))![1]!);

  /// A slice of the radio at `flex.test`, past its handshake: two of them
  /// are SO2R's two radios on one Flex, sharing its one connection, whose
  /// commands [sink] hears whichever slice sent them.
  FlexRadioSession onRadio(_FakeSink by, int slice) {
    final radio = shared ??= (FlexRadio(send: sink.send, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null)
      ..handleData(Uint8List.fromList(utf8.encode('${_handshakeLines.join('\n')}\n'))));
    return radio.attach(by, receiver: '$slice') as FlexRadioSession;
  }

  // A slice starting on a connection whose refresh is still arriving: the
  // radio has described other slices, not yet this one, which is no
  // verdict — and a slice nothing uses is removed on that verdict.
  test('a slice the radio has not described yet is not called missing until its refresh has settled', () {
    fakeAsync((async) {
      final sliceA = onRadio(_FakeSink(), 0)..startUpdates();
      sliceA.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000\n');
      final sinkB = _FakeSink();
      final sliceB = onRadio(sinkB, 1)..startUpdates();
      expect(sinkB.problems.whereType<String>(), isEmpty);
      async.elapse(const Duration(seconds: 4));
      expect(sinkB.problems.last, contains('Slice B'));
      sliceA.teardown();
      sliceB.teardown();
      async.flushTimers();
    });
  });

  // HaLo's own station on the radio: captured on RadioRoom (4.3.16), where
  // `client gui` answers the id the radio keeps the station's slices by,
  // and each station letters its own slices from A.
  group("HaLo's own station", () {
    List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];

    FlexRadio station({String? clientId, void Function(String id)? onClientId}) =>
        FlexRadio(send: sink.send, gui: true, clientId: clientId, onClientId: onClientId, station: 'Chirimena');

    void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));

    test('registers as a station under the id it keeps, binding to nobody, and keeps a new id', () {
      fakeAsync((async) {
        final kept = <String>[];
        final radio = station(onClientId: kept.add);
        final slice = radio.attach(_FakeSink(), receiver: 'own-A')..startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        expect(commands().take(3), ['client gui', 'client program Ham2K', 'client station Chirimena']);
        say(radio, 'R1|0|1DF30D74-47DB-40D5-AF88-CE793CCC1ABE\n');
        expect(kept, ['1DF30D74-47DB-40D5-AF88-CE793CCC1ABE'], reason: 'without it the radio cannot bring the slices back');
        say(radio, 'S5AC2F980|client 0x1C61D553 connected client_id=E3B15246-859B-4A25-AE02-A6F11F7ED30C program=SmartSDR-Win station=CUBAGUA\n');
        say(radio, 'S5AC2F980|slice 0 in_use=1 client_handle=0x1C61D553 index_letter=A RF_frequency=14.074000\n');
        expect(commands().where((c) => c.startsWith('client bind')), isEmpty, reason: "its slices are its own, not SmartSDR's");
        sink.sent.clear();
        (slice as FlexRadioSession).renameStation('Shack-Mac');
        expect(commands(), ['client station Shack-Mac'], reason: 'renamed in every client at once, without a reconnect');
        slice.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('a slice of its own is found by its letter among its own slices, whatever number the radio gives it', () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final sinkA = _FakeSink();
        final own = radio.attach(sinkA, receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        expect(commands().first, 'client gui 1DF30D74');
        // SmartSDR's slice A is slice 0; HaLo's own A is slice 2.
        say(radio, 'S5AC2F980|slice 0 in_use=1 client_handle=0x1C61D553 index_letter=A RF_frequency=14.074000\n');
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A RF_frequency=14.100000\n');
        expect(own.slice, 2);
        expect(sinkA.readings.map((r) => r.freqKHz), [14100], reason: "SmartSDR's slice A is not HaLo's");
        sink.sent.clear();
        own.setFrequency(14105);
        expect(commands(), ['slice tune 2 14.105000']);
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Mirrored through DAX IQ, HaLo's own slice would spend a DAX IQ
    // channel and the radio's IQ budget on a picture the radio already sends.
    // And with one slice's scope claiming every pan's FFT, the second slice
    // on HaLo's station never draws.
    test("HaLo's own slices each draw their own pan from the radio's FFT, with no DAX IQ", () {
      fakeAsync((async) {
        void Function(Uint8List)? deliver;
        final radio = FlexRadio(
          send: sink.send,
          gui: true,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        final sinkA = _ScopeSink(), sinkB = _ScopeSink();
        final ownA = radio.attach(sinkA, receiver: 'own-A') as FlexRadioSession;
        final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
        for (final own in [ownA, ownB]) {
          own
            ..startUpdates()
            ..startSpectrum();
        }
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000003 RF_frequency=7.074000\n');
        for (final (pan, center) in [('0x40000002', '14.074000'), ('0x40000003', '7.074000')]) {
          say(radio, 'S5AC2F980|display pan $pan client_handle=0x5AC2F980 center=$center bandwidth=0.200000 min_dbm=-150.00 max_dbm=-10.00 y_pixels=400\n');
        }
        expect(commands(), contains('display pan set 0x40000002 xpixels=2048'));
        expect(commands(), contains('display pan set 0x40000003 xpixels=2048'));
        expect(commands().where((c) => c.contains('dax_iq') || c.contains('daxiq')), isEmpty);
        deliver!(_fftPacket(0x40000003, [for (var i = 0; i < 2048; i++) i == 1 ? 0 : 399]));
        deliver!(_fftPacket(0x40000002, [for (var i = 0; i < 2048; i++) i == 2 ? 0 : 399]));
        expect(sinkA.frames.map((f) => f.lowHz), [13974000]);
        expect(sinkB.frames.map((f) => f.lowHz), [6974000]);
        for (final own in [ownA, ownB]) {
          own.teardown();
        }
        radio.teardown();
        async.flushTimers();
      });
    });

    // Unslowed, the waterfalls of HaLo's own pans send tiles nobody reads,
    // a few hundred KiB/s that a VPN tunnel cannot spare. Slowing another
    // station's would slow the waterfall its operator is watching.
    test("the waterfalls of the station's own pans are slowed to a crawl, once a pan, and another station's are left alone", () {
      fakeAsync((async) {
        final radio = FlexRadio(
          send: sink.send,
          gui: true,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async => _FakeMeterSocket(),
        );
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 waterfall=0x42000002 center=14.074000\n');
        say(radio, 'S5AC2F980|display pan 0x40000002 center=14.075000\n');
        say(radio, 'S5AC2F980|display pan 0x40000000 client_handle=0x1C61D553 waterfall=0x42000000 center=7.074000\n');
        // The radio hands its ids out again: a pan made anew under them
        // comes at full speed, whatever the one before was asked.
        say(radio, 'S5AC2F980|display pan 0x40000002 removed\n');
        say(radio, 'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 waterfall=0x42000002 center=7.074000\n');
        expect(sink.sent.where((line) => line.contains('line_duration')).map((line) => line.substring(line.indexOf('|') + 1).trim()), [
          'display panafall set 0x42000002 line_duration=1',
          'display panafall set 0x42000002 line_duration=1',
        ]);
        radio.teardown();
        async.flushTimers();
      });
    });

    // The radio sends no status to the client that made a change, and HaLo's
    // slices share one client: another of HaLo's slices on the pan would go
    // on showing the width and speed it had.
    test("a pan one of HaLo's slices widens shows its new width and speed on another slice on it", () {
      fakeAsync((async) {
        final radio = FlexRadio(
          send: sink.send,
          gui: true,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async => _FakeMeterSocket(),
        );
        final sinkB = _ScopeSink();
        final ownA = radio.attach(_ScopeSink(), receiver: 'own-A') as FlexRadioSession;
        final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
        for (final own in [ownA, ownB]) {
          own
            ..startUpdates()
            ..startSpectrum();
        }
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000002 RF_frequency=14.080000\n');
        say(
          radio,
          'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 center=14.074000 bandwidth=0.200000 fps=15 min_dbm=-150.00 max_dbm=-10.00 y_pixels=400\n',
        );
        ownA.setSpectrum(const SpectrumRequest(spanHz: 48000, speed: SpectrumSpeed.fast));
        for (final line in sink.sent.where((line) => line.contains('display pan set 0x40000002')).toList()) {
          say(radio, 'R${line.substring(1, line.indexOf('|'))}|0|\n');
        }
        expect(sinkB.spectrumSettings.last.spanHz, 48000);
        expect(sinkB.spectrumSettings.last.speed, SpectrumSpeed.fast);
        // The radio resolves a 1024th of the pan: a 2.6 kHz band scope cropping a 24 kHz pan
        // draws a hundred points, where the radio would give it a thousand of a pan its own width.
        ownA.setSpectrum(const SpectrumRequest(spanHz: 1300));
        expect(sink.sent.last.trim(), endsWith('display pan set 0x40000002 bandwidth=0.003000'));
        // A radio stating a higher floor would refuse that pan, and the display would crop a wider one saying nothing.
        say(radio, 'S5AC2F980|display pan 0x40000002 min_bw=0.005000\n');
        expect(ownA.spectrumCapabilities.spansHz.first, 3000);
        ownA.setSpectrum(const SpectrumRequest(spanHz: 1300));
        expect(sink.sent.last.trim(), endsWith('display pan set 0x40000002 bandwidth=0.006000'));
        for (final own in [ownA, ownB]) {
          own.teardown();
        }
        radio.teardown();
        async.flushTimers();
      });
    });

    // The radio sends no status to the client that moved a pan, and HaLo's
    // slices share one client: a second scope on the same pan, kept to what
    // the radio said, labels every sweep where the pan was.
    test("a pan one of HaLo's slices moved is drawn where it is by another slice on it", () {
      fakeAsync((async) {
        void Function(Uint8List)? deliver;
        final radio = FlexRadio(
          send: sink.send,
          gui: true,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        final ownA = radio.attach(_ScopeSink(), receiver: 'own-A') as FlexRadioSession;
        final sinkB = _ScopeSink();
        final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
        for (final own in [ownA, ownB]) {
          own.startUpdates();
        }
        ownA.startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000002 RF_frequency=14.080000\n');
        say(
          radio,
          'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 center=14.074000 bandwidth=0.200000 min_dbm=-150.00 max_dbm=-10.00 y_pixels=400\n',
        );
        ownA.setSpectrum(const SpectrumRequest(centerHz: 14100000));
        final moved = sink.sent.lastWhere((line) => line.contains('display pan set 0x40000002 center=14.100000'));
        say(radio, 'R${moved.substring(1, moved.indexOf('|'))}|0|\n');
        ownB.startSpectrum();
        deliver!(_fftPacket(0x40000002, [for (var i = 0; i < 2048; i++) i == 1 ? 0 : 399]));
        expect(sinkB.frames.map((f) => f.lowHz), [14000000]);
        for (final own in [ownA, ownB]) {
          own.teardown();
        }
        radio.teardown();
        async.flushTimers();
      });
    });

    group('a sweep beyond the slice\'s own', () {
      late FlexRadio radio;
      late FlexRadioSession ownA;
      late _ScopeSink sinkA;
      void Function(Uint8List)? deliver;

      /// What the connection last said its sweeps' pans are.
      List<String>? kept;

      /// [registered]: the radio has answered `client gui`.
      void startOn(FakeAsync async, {bool gui = true, List<String> sweepPans = const [], bool registered = true}) {
        kept = null;
        radio = FlexRadio(
          send: sink.send,
          gui: gui,
          sweepPans: sweepPans,
          onSweepPans: (pans) => kept = pans,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        sinkA = _ScopeSink();
        ownA = radio.attach(sinkA, receiver: gui ? 'own-A' : '2') as FlexRadioSession;
        ownA
          ..startUpdates()
          ..startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000\n');
        say(
          radio,
          'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 center=14.074000 bandwidth=0.400000 min_dbm=-150.00 max_dbm=-10.00 y_pixels=400\n',
        );
        if (registered && gui) {
          final register = sink.sent.lastWhere((line) => line.contains('client gui'));
          say(radio, 'R${register.substring(1, register.indexOf('|'))}|0|1DF30D74\n');
        }
      }

      /// The radio's answer to every command sent so far that names [fragment].
      void accept(String fragment, {int code = 0, String body = ''}) {
        for (final line in sink.sent.where((line) => line.contains(fragment)).toList()) {
          say(radio, 'R${line.substring(1, line.indexOf('|'))}|${code.toRadixString(16)}|$body\n');
        }
      }

      void finish(FakeAsync async) {
        ownA.teardown();
        radio.teardown();
        async.flushTimers();
      }

      // Cropped from the slice's 400 kHz pan, a 24 kHz panel would draw a sixteenth of its points.
      test('is a pan of its own, made at the slice, at the span asked, drawn only where it is asked for', () {
        fakeAsync((async) {
          startOn(async);
          final sweeps = _ScopeSink();
          final extra = ownA.openScope(sweeps)!..setSpectrum(const SpectrumRequest(spanHz: 12000));
          expect(commands(), contains('display pan create x=2048 y=400'));
          accept('display pan create', body: '0x40000005');
          expect(
            commands(),
            containsAll([
              'display pan set 0x40000005 xpixels=2048',
              'display pan set 0x40000005 center=14.074000',
              'display pan set 0x40000005 bandwidth=0.024000',
            ]),
          );
          accept('display pan set 0x40000005');
          deliver!(_fftPacket(0x40000005, [for (var i = 0; i < 2048; i++) i == 1 ? 0 : 399]));
          expect(sweeps.frames.map((f) => (f.lowHz, f.highHz)), [(14062000, 14086000)]);
          expect(sinkA.frames, isEmpty, reason: "the slice's own displays draw the slice's own pan");
          extra.close();
          expect(commands().last, 'display pan remove 0x40000005', reason: "the radio keeps a GUI client's pans for its next connection");
          finish(async);
        });
      });

      // On HaLo's own station `display pan create` is how a new slice opens:
      // kept, every sweep of its own would take one of the radio's few
      // receivers, and offer it to the operator as one they opened.
      group('drops the slice the radio opens with its pan', () {
        String sliceOn(int index, String pan, {String handle = '0x5AC2F980'}) =>
            'S5AC2F980|slice $index in_use=1 client_handle=$handle index_letter=B pan=$pan RF_frequency=14.074000\n';

        test('described before the pan is answered, as RadioRoom does', () {
          fakeAsync((async) {
            startOn(async);
            ownA.openScope(_ScopeSink());
            say(radio, sliceOn(4, '0x40000005'));
            accept('display pan create', body: '0x40000005,0x42000005');
            expect(commands().where((c) => c.startsWith('slice remove')), ['slice remove 4']);
            say(radio, sliceOn(4, '0x40000005'));
            expect(commands().where((c) => c.startsWith('slice remove')), ['slice remove 4'], reason: 'once, however often the slice is described');
            finish(async);
          });
        });

        // A receiver of another station's is the one slice HaLo must never remove.
        test("or after it, and only that slice, never another station's", () {
          fakeAsync((async) {
            startOn(async);
            ownA.openScope(_ScopeSink());
            accept('display pan create', body: '0x40000005,0x42000005');
            say(radio, sliceOn(3, '0x40000005', handle: '0x41F1FBAB'));
            say(radio, sliceOn(4, '0x40000006'));
            say(radio, sliceOn(5, '0x40000005'));
            expect(commands().where((c) => c.startsWith('slice remove')), ['slice remove 5']);
            finish(async);
          });
        });

        // The radio gives a removed pan's id to the next one, which may be a slice the operator opens.
        test('and none on a later pan given its id', () {
          fakeAsync((async) {
            startOn(async);
            final extra = ownA.openScope(_ScopeSink())!;
            accept('display pan create', body: '0x40000005,0x42000005');
            extra.close();
            say(radio, 'S5AC2F980|display pan 0x40000005 removed\n');
            say(radio, sliceOn(4, '0x40000005'));
            expect(commands().where((c) => c.startsWith('slice remove')), isEmpty);
            finish(async);
          });
        });
      });

      // The radio letters the slice it opens with a sweep's pan like any of
      // the station's: B, while HaLo's slice B is closed. Taken for HaLo's
      // own, the node waiting for B would tune the logging fields to it.
      test("is never a node's missing slice, nor offered in the picker, while it lasts", () {
        fakeAsync((async) {
          startOn(async);
          final sinkB = _ScopeSink();
          final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
          ownB.startUpdates();
          ownA.openScope(_ScopeSink());
          say(radio, 'S5AC2F980|display pan 0x40000005 client_handle=0x5AC2F980 center=14.100000 bandwidth=0.200000\n');
          say(radio, 'S5AC2F980|slice 4 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000005 RF_frequency=14.100000 mode=USB\n');
          expect(sinkB.readings, isEmpty);
          expect(sinkB.channel('4').inUse, isFalse);
          accept('display pan create', body: '0x40000005,0x42000005');
          say(radio, 'S5AC2F980|slice 4 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000005 RF_frequency=14.100000 mode=USB\n');
          expect(sinkB.readings, isEmpty);
          expect(sinkB.channel('4').inUse, isFalse);
          expect(commands(), contains('slice remove 4'));
          ownB.teardown();
          finish(async);
        });
      });

      // A display already open when the radio connects asks for its sweep
      // as the station registers. Asked for then, its pan would be made while
      // the radio brings back the station's slices, and hold them all back.
      test("is asked for once the station is registered, after the station's slices are back", () {
        fakeAsync((async) {
          radio = FlexRadio(
            send: sink.send,
            gui: true,
            clientId: '1DF30D74',
            station: 'Chirimena',
            meterHost: '10.0.0.5',
            openMeterSocket: (host, onData, onError) async => _FakeMeterSocket(),
          );
          sinkA = _ScopeSink();
          ownA = radio.attach(sinkA, receiver: 'own-A') as FlexRadioSession;
          ownA
            ..startUpdates()
            ..startSpectrum();
          ownA.openScope(_ScopeSink());
          say(radio, '${_handshakeLines.join('\n')}\n');
          async.flushMicrotasks();
          say(radio, 'S5AC2F980|display pan 0x40000002 client_handle=0x5AC2F980 center=14.074000 bandwidth=0.400000\n');
          say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000 mode=USB\n');
          expect(commands(), isNot(contains('display pan create x=2048 y=400')));
          accept('client gui', body: '1DF30D74');
          expect(commands(), contains('display pan create x=2048 y=400'));
          expect(sinkA.readings.map((r) => r.freqKHz), contains(14074.0));
          accept('display pan create', body: '0x40000005,0x42000005');
          finish(async);
        });
      });

      // Held back while the radio had not said which pan was the sweep's,
      // the slice's node heard nothing of it: the radio says nothing again
      // of a slice that does not change.
      test("a slice of HaLo's held back while a sweep's pan is made is its node's once the radio says which pan that is", () {
        fakeAsync((async) {
          startOn(async);
          final sinkB = _ScopeSink();
          final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
          ownB.startUpdates();
          ownA.openScope(_ScopeSink());
          say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000009 RF_frequency=7.100000 mode=LSB\n');
          expect(sinkB.readings, isEmpty);
          accept('display pan create', body: '0x40000005,0x42000005');
          expect(sinkB.readings.map((r) => r.freqKHz), [7100.0]);
          expect(sinkB.channel('3').inUse, isTrue);
          ownB.teardown();
          finish(async);
        });
      });

      // Waiting on a station the radio refused, the display would never draw
      // nor crop the widest sweep.
      test('on a station the radio refused, is said as a problem, which ends the sweep', () {
        fakeAsync((async) {
          startOn(async, registered: false);
          final sweeps = _ScopeSink();
          ownA.openScope(sweeps);
          accept('client gui', code: 0x50000063);
          expect(sweeps.spectrumProblems.whereType<String>(), isNotEmpty);
          final later = _ScopeSink();
          ownA.openScope(later);
          expect(later.spectrumProblems.whereType<String>(), isNotEmpty, reason: 'nor one asked for after it');
          expect(commands(), isNot(contains('display pan create x=2048 y=400')));
          finish(async);
        });
      });

      // The radio keeps a GUI client's pans for its next connection: one a
      // dropped connection made would otherwise come back at every connect.
      test("is kept with the radio's settings until the radio says it is removed", () {
        fakeAsync((async) {
          startOn(async);
          final extra = ownA.openScope(_ScopeSink())!;
          accept('display pan create', body: '0x40000005,0x42000005');
          expect(kept, ['0x40000005']);
          extra.close();
          expect(kept, ['0x40000005'], reason: 'asked removed is not yet removed');
          say(radio, 'S5AC2F980|display pan 0x40000005 removed\n');
          expect(kept, isEmpty);
          finish(async);
        });
      });

      // A pan id the radio gives again may be another station's pan, or the
      // pan of a slice HaLo's station got back: removed, either would take
      // a receiver with it.
      test('left by an earlier connection, is removed once the station is registered, if it is still a pan of its own', () {
        fakeAsync((async) {
          startOn(async, sweepPans: ['0x40000005', '0x40000006', '0x40000007', '0x40000008'], registered: false);
          say(radio, 'S5AC2F980|display pan 0x40000005 client_handle=0x5AC2F980 center=14.100000\n');
          say(radio, 'S5AC2F980|display pan 0x40000006 client_handle=0x5AC2F980 center=7.100000\n');
          say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000006 RF_frequency=7.100000\n');
          say(radio, 'S5AC2F980|display pan 0x40000007 client_handle=0x41F1FBAB center=18.100000\n');
          say(radio, 'S5AC2F980|display pan 0x40000008 client_handle=0x5AC2F980 center=21.100000\n');
          say(radio, 'S5AC2F980|slice 1 in_use=0 client_handle=0x5AC2F980 index_letter=C pan=0x40000008\n');
          expect(commands().where((c) => c.startsWith('display pan remove')), isEmpty, reason: 'not before the radio has brought back what the station had');
          accept('client gui', body: '1DF30D74');
          expect(commands().where((c) => c.startsWith('display pan remove')), [
            'display pan remove 0x40000005',
            'display pan remove 0x40000008',
          ], reason: 'a slice not in use holds no pan');
          expect(kept, isEmpty);
          finish(async);
        });
      });

      test('a pan closed before the radio made it is removed once it is', () {
        fakeAsync((async) {
          startOn(async);
          ownA.openScope(_ScopeSink())!.close();
          accept('display pan create', body: '0x40000005');
          expect(commands().last, 'display pan remove 0x40000005');
          finish(async);
        });
      });

      test('a pan the radio will not make is said as a problem, which ends the sweep', () {
        fakeAsync((async) {
          startOn(async);
          final sweeps = _ScopeSink();
          ownA.openScope(sweeps);
          accept('display pan create', code: 0x50000015);
          expect(sweeps.spectrumProblems.whereType<String>(), isNotEmpty);
          finish(async);
        });
      });

      // Bound to another station, the radio sends its pans' FFT to that station alone, and a pan
      // made there would land in that station's window: the slice's own DAX IQ is what there is.
      test("on a slice followed on another station, is transformed from the pan's DAX IQ, with no pan made", () {
        fakeAsync((async) {
          startOn(async, gui: false);
          answerPans(radio, sink.sent);
          final create = sink.sent.lastWhere((line) => line.contains('stream create'));
          say(radio, 'R${create.substring(1, create.indexOf('|'))}|0|20000000\n');
          // The slice off the pan's middle: where the sweep sits says whose frequency it follows.
          say(radio, 'S5AC2F980|slice 2 RF_frequency=14.080000\n');
          final sweeps = _ScopeSink();
          ownA.openScope(sweeps)!.setSpectrum(const SpectrumRequest(spanHz: 12000));
          for (var p = 0; p < 20; p++) {
            deliver!(_daxPacket(0x20000000, 512));
          }
          expect(commands(), isNot(contains('display pan create x=2048 y=400')));
          expect(sweeps.frames, isNotEmpty);
          final frame = sweeps.frames.last;
          expect(frame.highHz - frame.lowHz, closeTo(24000, 100));
          expect((frame.lowHz + frame.highHz) / 2, closeTo(14080000, 100), reason: "on the slice's frequency, not the pan's middle");
          finish(async);
        });
      });
    });

    // A slice opened while another's scope runs joins a connection whose
    // pans the radio has already described: kept to what it heard itself,
    // its scope never shapes its pan and never draws.
    test("a slice of its own opened while another's scope runs draws its pan from what the radio said before it was there", () {
      fakeAsync((async) {
        void Function(Uint8List)? deliver;
        final radio = FlexRadio(
          send: sink.send,
          gui: true,
          clientId: '1DF30D74',
          station: 'Chirimena',
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        final ownA = radio.attach(_ScopeSink(), receiver: 'own-A') as FlexRadioSession;
        ownA
          ..startUpdates()
          ..startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002 RF_frequency=14.074000\n');
        for (final (pan, center) in [('0x40000002', '14.074000'), ('0x40000003', '7.074000')]) {
          say(radio, 'S5AC2F980|display pan $pan client_handle=0x5AC2F980 center=$center bandwidth=0.200000 min_dbm=-150.00 max_dbm=-10.00 y_pixels=400\n');
        }
        final sinkB = _ScopeSink();
        final ownB = radio.attach(sinkB, receiver: 'own-B') as FlexRadioSession;
        ownB
          ..startUpdates()
          ..startSpectrum();
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000003 RF_frequency=7.074000\n');
        expect(commands(), contains('display pan set 0x40000003 xpixels=2048'));
        deliver!(_fftPacket(0x40000003, [for (var i = 0; i < 2048; i++) i == 1 ? 0 : 399]));
        expect(sinkB.frames.map((f) => f.lowHz), [6974000]);
        for (final own in [ownA, ownB]) {
          own.teardown();
        }
        radio.teardown();
        async.flushTimers();
      });
    });

    // Refused, the station holds no slice of HaLo's: said as a slice the
    // radio is not running, it sends the operator to the wrong remedy.
    // Kept, the number would tune the other station's slice that took it.
    test("HaLo's own slice, once the radio closes it, does not follow the slice that takes its number", () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A\n');
        expect(own.slice, 2);
        say(radio, 'S5AC2F980|slice 2 in_use=0\n');
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x1C61D553 index_letter=A\n');
        expect(own.slice, -1);
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('a station the radio refuses says so on its slices, and keys nothing', () {
      fakeAsync((async) {
        final sinkA = _FakeSink();
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(sinkA, receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        say(radio, 'R1|50000016|\n');
        expect(sinkA.problems.last, 'The radio refused this app as a station');
        expect(own.cannotTransmit, isNotNull);
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Asked for as the station's connection comes up, before the radio's
    // handshake: sent then, the radio refuses it, and nothing opens.
    test('a slice asked for before the handshake is opened once the radio has said hello', () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        String? letter;
        own.openSlice().then((value) => letter = value);
        async.flushMicrotasks();
        expect(commands().where((c) => c.startsWith('display pan create')), isEmpty);
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        final create = sink.sent.lastWhere((line) => line.contains('display pan create'));
        say(radio, 'R${create.substring(1, create.indexOf('|'))}|0|0x40000003,0x42000003\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000003\n');
        async.flushMicrotasks();
        expect(letter, 'B');
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('a close the radio refuses answers false, and one of a slice it has not described sends nothing', () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        bool? closed;
        own.closeSlice().then((value) => closed = value);
        async.flushMicrotasks();
        expect(closed, isFalse, reason: 'not described yet: nothing to close');
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x5AC2F980 index_letter=A pan=0x40000002\n');
        closed = null;
        own.closeSlice().then((value) => closed = value);
        final remove = sink.sent.lastWhere((line) => line.contains('display pan remove'));
        say(radio, 'R${remove.substring(1, remove.indexOf('|'))}|50000016|\n');
        async.flushMicrotasks();
        expect(closed, isFalse);
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('full duplex reads as the radio states it, and as set only once the radio takes it', () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        expect(own.fullDuplex.value, isNull, reason: 'unknown until the radio says, not off');
        say(radio, '${_handshakeLines.join('\n')}\nS5AC2F980|radio slices=2 full_duplex_enabled=0\n');
        expect(own.fullDuplex.value, isFalse);
        // A push that leaves it out says nothing about it.
        say(radio, 'S5AC2F980|radio slices=1\n');
        expect(own.fullDuplex.value, isFalse);

        own.setFullDuplex(true);
        final set = sink.sent.lastWhere((line) => line.contains('radio set full_duplex_enabled='));
        expect(set.trim(), endsWith('radio set full_duplex_enabled=1'));
        expect(own.fullDuplex.value, isFalse, reason: 'a radio that refuses leaves it off');
        say(radio, 'R${set.substring(1, set.indexOf('|'))}|0|\n');
        expect(own.fullDuplex.value, isTrue, reason: 'the radio does not always echo its status to the client that set it');

        // A refusal is said, as the switch staying put would not say it.
        var told = 0;
        own.setFullDuplex(false, refused: () => told++);
        final refused = sink.sent.lastWhere((line) => line.contains('radio set full_duplex_enabled='));
        say(radio, 'R${refused.substring(1, refused.indexOf('|'))}|50000016|\n');
        expect(own.fullDuplex.value, isTrue);
        expect(told, 1);
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('opens a slice with the panadapter it comes with, and answers its letter; closes it with its panadapter', () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-A') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\nS5AC2F980|radio slices=2 panadapters=2\n');
        expect(own.freeSlices, 2);
        String? letter;
        own.openSlice().then((value) => letter = value);
        final create = sink.sent.lastWhere((line) => line.contains('display pan create'));
        say(radio, 'R${create.substring(1, create.indexOf('|'))}|0|0x40000003,0x42000003\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000003 RF_frequency=14.100000\n');
        async.flushMicrotasks();
        expect(letter, 'B');
        final b = radio.attach(_FakeSink(), receiver: 'own-B') as FlexRadioSession;
        sink.sent.clear();
        b.closeSlice();
        expect(commands(), ['display pan remove 0x40000003']);
        b.teardown();
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // A split slice opens on its set's panadapter, so the pan reads as shared: closed with `slice
    // remove` alone, the slice goes and its split slice stays open, holding the transmit flag.
    test("a slice working split closes with its split slice, on a panadapter shared or not", () {
      fakeAsync((async) {
        final radio = station(clientId: '1DF30D74');
        final own = radio.attach(_FakeSink(), receiver: 'own-B') as FlexRadioSession;
        own.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        say(radio, 'S5AC2F980|slice 3 in_use=1 client_handle=0x5AC2F980 index_letter=B pan=0x40000003 RF_frequency=14.100000 mode=USB tx=1\n');
        own.setSplit(14105);
        final create = sink.sent.lastWhere((line) => line.contains('slice create'));
        say(radio, 'R${create.substring(1, create.indexOf('|'))}|0|4\n');
        say(radio, 'S5AC2F980|slice 4 in_use=1 client_handle=0x5AC2F980 index_letter=C pan=0x40000003 RF_frequency=14.105000 mode=USB tx=1\n');
        sink.sent.clear();
        own.closeSlice();
        expect(commands(), ['display pan remove 0x40000003']);

        say(radio, 'S5AC2F980|slice 5 in_use=1 client_handle=0x5AC2F980 index_letter=D pan=0x40000003 RF_frequency=14.200000\n');
        sink.sent.clear();
        own.closeSlice();
        expect(commands(), ['slice remove 4', 'slice remove 3'], reason: 'slice D stays, on the panadapter it shares');
        expect(own.closeStationSlice(7), completion(isFalse));
        async.flushMicrotasks();
        expect(commands(), ['slice remove 4', 'slice remove 3'], reason: 'a number this connection never heard of may be another slice now');
        own.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });
  });

  group('handshake', () {
    test('defers the slice subscription until the handle (H) line, not the version (V) line', () {
      fakeAsync((async) {
        session.startUpdates();
        expect(sink.sent, isEmpty);

        session.feed('${_handshakeLines[0]}\n');
        expect(sink.sent, isEmpty, reason: 'the version banner is not the handshake');

        session.feed('${_handshakeLines[1]}\n');
        expect(sentAny('sub slice all'), isTrue);

        session.teardown();
        async.flushTimers();
      });
    });

    test('subscribes immediately when updates are requested after the handshake', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        expect(sink.sent, isEmpty);

        session.startUpdates();
        expect(sentAny('sub slice all'), isTrue);

        session.teardown();
        async.flushTimers();
      });
    });

    test('unsubscribes when updates are stopped', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.stopUpdates();
        expect(sentAny('unsub slice all'), isTrue);
        async.flushTimers();
      });
    });

    test('also subscribes to (and unsubscribes from) transmit status, for power', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        expect(sentAny('sub tx all'), isTrue);
        session.stopUpdates();
        expect(sentAny('unsub tx all'), isTrue);
        async.flushTimers();
      });
    });
  });

  group('status parsing', () {
    test('reports slice 0 frequency and mode from a real status line, in kHz', () {
      session.feed('$_radioStatusLine\n$_sliceStatusLine\n');
      expect(sink.readings, [const VfoReading(freqKHz: 14074, mode: 'DATA-USB', split: false)]);
    });

    test('keeps decimals rather than rounding to whole kHz', () {
      session.feed('$_sliceStatusLineWithDecimals\n');
      expect(sink.readings, [const VfoReading(freqKHz: 14071.82, mode: 'CW', split: false)]);
    });

    test('ignores status for slices other than the tracked one', () {
      session.feed('$_otherSliceStatusLine\n');
      expect(sink.readings, isEmpty);
    });

    test('ignores a status line with neither frequency nor mode', () {
      session.feed('S5AC2F980|slice 0 in_use=1 wide=0\n');
      expect(sink.readings.where((r) => r.freqKHz != null || r.mode != null), isEmpty, reason: 'nothing to report is not a reading');
    });

    // This is the bug in the app-polo original: it split each chunk on '\n'
    // with no residual buffer, so a status line straddling two TCP reads was
    // silently mangled. TCP gives no frame boundaries at all, so this is not
    // a rare case — it is whatever the network happens to do.
    test('reassembles a status line split across chunks', () {
      final wholeLine = '$_sliceStatusLine\n';
      final splitAt = wholeLine.length ~/ 2;
      session.feed(wholeLine.substring(0, splitAt));
      expect(sink.readings, isEmpty, reason: 'a half-received line is not yet a line');

      session.feed(wholeLine.substring(splitAt));
      expect(sink.readings, [const VfoReading(freqKHz: 14074, mode: 'DATA-USB', split: false)]);
    });

    test('reassembles a handshake split across chunks', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2');
        expect(sentAny('sub slice all'), isFalse);

        session.feed('F980\n');
        expect(sentAny('sub slice all'), isTrue);

        session.teardown();
        async.flushTimers();
      });
    });

    test('handles CRLF line endings and several frames in one chunk', () {
      session.feed('$_otherSliceStatusLine\r\n$_sliceStatusLine\r\n');
      expect(sink.readings, [const VfoReading(freqKHz: 14074, mode: 'DATA-USB', split: false)]);
    });

    test('reports rfpower from a transmit status line', () {
      session.feed('$_transmitStatusLine\n');
      expect(sink.powers, [75]);
    });

    test('a slice status line with rfpower-shaped text does not report power', () {
      // rfpower belongs to `transmit`, not `slice` — a coincidental field
      // name on the wrong status object must not be read as one.
      session.feed('S5AC2F980|slice 0 in_use=1 mode=USB\n');
      expect(sink.powers, isEmpty);
    });
  });

  group('CW keying', () {
    test('subscribes to cwx with the rest, and lets go of it with the rest', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        expect(sentAny('sub cwx all'), isTrue);
        session.teardown();
        expect(sentAny('unsub cwx all'), isTrue);
        async.flushTimers();
      });
    });

    test('a cwx status reports the keyer speed; so does speed= on the transmit object', () {
      session.feed('S5AC2F980|cwx wpm=25 break_in_delay=100 qsk_enabled=1\n');
      expect(sink.keyerSpeeds, [25]);
      session.feed('S5AC2F980|transmit speed=22 pitch=600\n');
      expect(sink.keyerSpeeds, [25, 22]);
      expect(sink.powers, isEmpty, reason: 'a transmit line without rfpower reports no power');
      expect(session.keyerSpeedRange, (min: 5, max: 100));
    });

    test('a cwx line whose fields carry no wpm reports nothing', () {
      // `sent=` progress and erase notices come on the same subscription.
      session.feed('S5AC2F980|cwx sent=12\n');
      expect(sink.keyerSpeeds, isEmpty);
    });

    test('sets the speed with cw wpm, clamped to 5-100', () {
      session.setKeyerSpeed(25);
      expect(sentAny('cw wpm 25'), isTrue);
      session.setKeyerSpeed(200);
      expect(sentAny('cw wpm 100'), isTrue);
    });

    test('keys a message through cwx send, spaces as 0x7F, and stops with cwx clear', () {
      fakeAsync((async) {
        session.sendCw('cq test');
        // The API's own rule: a space ends the argument, 0x7F is keyed as one.
        expect(sentAny('cwx send "CQ\x7FTEST"'), isTrue);
        expect(session.cwSending, isTrue);
        session.stopCw();
        expect(sentAny('cwx clear'), isTrue);
        expect(session.cwSending, isFalse);
        async.flushTimers();
      });
    });

    test('a whole message goes in one cwx send; the radio buffers it', () {
      fakeAsync((async) {
        session.sendCw('CQ CQ CQ DE N0DEV N0DEV N0DEV K CQ CQ CQ DE N0DEV N0DEV N0DEV K');
        expect(sink.sent.where((l) => l.contains('cwx send')), hasLength(1));
        async.flushTimers();
      });
    });
  });

  // Captured on RadioRoom (4.3.16) under multiFLEX: each station has its own
  // transmit slice, its own power, its own DAX channels, and `xmit 1` keys
  // the bound station's transmit slice, whichever slice HaLo meant.
  group('multiFLEX', () {
    const cubagua = 'S5AC2F980|client 0x3DFA9A2A connected client_id=CUBA-ID program=SmartSDR-Win station=CUBAGUA\n';
    const chirimena = 'S5AC2F980|client 0x13A3B2B3 connected client_id=CHIRI-ID program=AetherSDR station=chirimena\n';
    void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));

    test("a connection for a station binds to it, not to the owner of the first slice it follows", () {
      fakeAsync((async) {
        final radio = FlexRadio(send: sink.send, bindTo: 'CHIRI-ID');
        final slice = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        slice.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n$cubagua');
        say(radio, 'S5AC2F980|slice 1 in_use=1 client_handle=0x3DFA9A2A index_letter=A tx=1\n');
        expect(sink.sent.where((line) => line.contains('client bind')), isEmpty, reason: 'its station not listed yet');
        expect(slice.cannotTransmit, contains('CUBAGUA'), reason: 'unbound, a key would be nobody\'s');
        say(radio, chirimena);
        expect(sink.sent.where((line) => line.contains('client bind')).single, contains('client_id=CHIRI-ID'));
        slice.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Keyed through this binding, it would transmit on the bound station's
    // slice: another frequency, another operator's.
    test("a slice another station holds is not keyed through this one's binding, and says whose it is", () {
      fakeAsync((async) {
        final radio = FlexRadio(send: sink.send);
        final mine = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        final theirs = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        mine.startUpdates();
        theirs.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n$cubagua$chirimena');
        say(radio, 'S5AC2F980|slice 1 in_use=1 client_handle=0x3DFA9A2A index_letter=A tx=1\n');
        say(radio, 'S5AC2F980|slice 0 in_use=1 client_handle=0x13A3B2B3 index_letter=A tx=1\n');
        expect(sink.sent.where((line) => line.contains('client bind')).single, contains('client_id=CUBA-ID'));
        expect(mine.cannotTransmit, isNull);
        expect(theirs.cannotTransmit, contains('chirimena'));
        mine.teardown();
        theirs.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Moved, the flag takes the other station's transmitter off its own slice.
    test("another station's transmit slice is its own, not a flag to move", () {
      fakeAsync((async) {
        final radio = FlexRadio(send: sink.send);
        final a = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        final b = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        a.startUpdates();
        b.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n$cubagua$chirimena');
        say(radio, 'S5AC2F980|slice 1 in_use=1 client_handle=0x3DFA9A2A index_letter=A tx=0\n');
        say(radio, 'S5AC2F980|slice 2 in_use=1 client_handle=0x3DFA9A2A index_letter=B tx=1\n');
        say(radio, 'S5AC2F980|slice 0 in_use=1 client_handle=0x13A3B2B3 index_letter=A tx=1\n');
        a.setPtt(true);
        expect(sink.sent.where((line) => line.contains('tx=1')), isEmpty, reason: "CUBAGUA's flag is on slice 2, no set's: the operator's split");
        a.setPtt(false);
        a.teardown();
        b.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });
  });

  group('GUI client power', () {
    test('binds to the tracked slice owner regardless of discovery order', () {
      for (final clientFirst in [false, true]) {
        fakeAsync((async) {
          final localSink = _FakeSink();
          final rig = FlexRadioSession(localSink);
          rig.startUpdates();
          rig.feed('H5AC2F980\n');
          final owner = 'S5AC2F980|client 0x1C61D553 connected client_id=owner-id program=SmartSDR\n';
          final other = 'S5AC2F980|client 0x12345678 connected client_id=other-id program=SmartSDR\n';
          rig.feed(other);
          rig.feed(clientFirst ? owner : '$_sliceStatusLine\n');
          rig.feed(clientFirst ? '$_sliceStatusLine\n' : owner);
          expect(localSink.sent.where((s) => s.contains('client bind')), hasLength(1));
          expect(localSink.sent.any((s) => s.contains('client bind client_id=owner-id')), true);
          expect(localSink.sent.last, contains('sub tx all'));
          rig.feed(owner);
          expect(localSink.sent.where((s) => s.contains('client bind')), hasLength(1));
          rig.feed('S5AC2F980|slice 0 client_handle=0x12345678\n');
          expect(localSink.sent.any((s) => s.contains('client bind client_id=other-id')), true);
          rig.teardown();
        });
      }
    });
    test('saved band powers do not overwrite the current transmit power', () {
      session.feed('S5AC2F980|transmit freq=14.074000 rfpower=60\n');
      session.feed('S5AC2F980|transmit band 0 band_name=160 rfpower=100\n');
      session.feed('S5AC2F980|transmit band 13 band_name=15 rfpower=0\n');
      expect(sink.powers, [60]);
      session.feed('S5AC2F980|transmit rfpower=45\n');
      expect(sink.powers, [60, 45]);
    });
  });

  // SmartSDR's MON slider is one control whose meaning follows the mode: the
  // voice monitor in phone and data, the sidetone in CW. Reading the wrong
  // pair moves a slider the operator hears nothing change on.
  group('the transmit monitor', () {
    const monitors = 'S5AC2F980|transmit sb_monitor=1 mon_gain_sb=4 mon_pan_sb=50 sidetone=1 mon_gain_cw=80 mon_pan_cw=50';

    test('reads the voice monitor in phone and the sidetone in CW, following the slice', () {
      session.feed('S5AC2F980|slice 0 in_use=1 mode=USB\n$monitors\n');
      expect(sink.monitorLevels.last, 0.04);
      session.feed('S5AC2F980|slice 0 mode=CW\n');
      expect(sink.monitorLevels.last, 0.8);
    });

    test('a monitor switched off reads 0, whatever its gain', () {
      session.feed('S5AC2F980|slice 0 in_use=1 mode=USB\n$monitors\n');
      session.feed('S5AC2F980|transmit sb_monitor=0\n');
      expect(sink.monitorLevels.last, 0);
    });

    test('says nothing, and sets nothing, until the slice has a mode', () {
      session.feed('$monitors\n');
      session.setMonitorLevel(0.5);
      expect(sink.monitorLevels, isEmpty);
      expect(sentAny('mon_gain'), isFalse);
    });

    test('sets the gain for the mode, and switches on a monitor that is off', () {
      session.feed('S5AC2F980|slice 0 in_use=1 mode=USB\n${monitors.replaceFirst('sb_monitor=1', 'sb_monitor=0')}\n');
      session.setMonitorLevel(0.5);
      expect(sentAny('transmit set mon_gain_sb=50'), isTrue);
      expect(sentAny('transmit set mon=1'), isTrue);
      expect(sink.monitorLevels.last, 0.5, reason: 'the radio tells the client that set it nothing');

      session.feed('S5AC2F980|slice 0 mode=CW\n');
      session.setMonitorLevel(0.3);
      expect(sentAny('transmit set mon_gain_cw=30'), isTrue);
      expect(sentAny('cw sidetone'), isFalse, reason: 'the sidetone is already on');
    });

    test('0 turns the monitor down without switching it off', () {
      session.feed('S5AC2F980|slice 0 in_use=1 mode=USB\n$monitors\n');
      session.setMonitorLevel(0);
      expect(sentAny('transmit set mon_gain_sb=0'), isTrue);
      expect(sentAny('mon=0'), isFalse);
      expect(sink.monitorLevels.last, 0);
    });
  });

  // SmartSDR's speaker and headphone sliders are the radio's two outputs, apart from any slice's
  // own level: one read as the other, the operator turns down the speaker they are not hearing.
  group('the radio volume', () {
    test("reads the speaker and the headphones from the radio's status, each as it changes", () {
      session.feed('S5AC2F980|radio slices=3 lineout_gain=60 headphone_gain=35 nickname=RadioRoom\n');
      expect(sink.volumes, {RadioVolume.speaker: 0.6, RadioVolume.headphones: 0.35});
      session.feed('S5AC2F980|radio headphone_gain=20\n');
      expect(sink.volumes, {RadioVolume.speaker: 0.6, RadioVolume.headphones: 0.2});
    });

    test('sets each with its own mixer command, and has no single volume', () {
      session.setRadioVolume(RadioVolume.speaker, 0.5);
      session.setRadioVolume(RadioVolume.headphones, 0.25);
      expect(sentAny('mixer lineout gain 50'), isTrue);
      expect(sentAny('mixer headphone gain 25'), isTrue);
      expect(sink.volumes[RadioVolume.headphones], 0.25, reason: 'reported at once, or a drag snaps back to the last status');
      session.setRadioVolume(RadioVolume.volume, 0.5);
      expect(sentAny('slice set 0 audio_level'), isFalse);
      expect(sink.volumes.containsKey(RadioVolume.volume), isFalse);
    });

    // A muted output still states its gain: read without its mute, the slider shows a level the
    // operator cannot hear.
    test('reads and sets each output\'s mute apart from its gain', () {
      // As RadioRoom (FLEX-6600, 4.3.16) states them.
      session.feed('S5AC2F980|radio lineout_gain=52 lineout_mute=1 headphone_gain=81 headphone_mute=0\n');
      expect(sink.mutes, {RadioVolume.speaker: true, RadioVolume.headphones: false});
      expect(sink.volumes[RadioVolume.speaker], 0.52, reason: 'the gain is kept while muted');
      session.setRadioVolumeMuted(RadioVolume.headphones, true);
      expect(sentAny('mixer headphone mute 1'), isTrue);
      expect(sink.mutes[RadioVolume.headphones], isTrue, reason: 'the radio tells the client that set it nothing');
      session.setRadioVolumeMuted(RadioVolume.volume, true);
      expect(sink.mutes.containsKey(RadioVolume.volume), isFalse);
    });

    // The radio pushes nothing to the client whose set it refused: without going back, the slider
    // keeps a level the radio never took.
    test('a set the radio refuses goes back to what it last stated, and says why', () {
      session.feed('S5AC2F980|radio lineout_gain=52 lineout_mute=1\n');
      session.setRadioVolume(RadioVolume.speaker, 0.9);
      session.setRadioVolumeMuted(RadioVolume.speaker, false);
      expect((sink.volumes[RadioVolume.speaker], sink.mutes[RadioVolume.speaker]), (0.9, false));
      session.feed('R${seqOf('mixer lineout gain 90')}|50000016|\nR${seqOf('mixer lineout mute 0')}|50000016|\n');
      expect((sink.volumes[RadioVolume.speaker], sink.mutes[RadioVolume.speaker]), (0.52, true));
      expect(sink.diagnostics.whereType<String>().where((d) => d.contains('mixer lineout')), hasLength(2));
    });

    // The radio tells the client that set a level nothing, taken or refused: a refusal after one it
    // took must go back to that one, not to what it stated before the operator moved it.
    test('a refused set goes back to the last one the radio took', () {
      session.feed('S5AC2F980|radio lineout_gain=52 lineout_mute=1\n');
      session.setRadioVolume(RadioVolume.speaker, 0.3);
      session.feed('R${seqOf('mixer lineout gain 30')}|0|\n');
      session.setRadioVolume(RadioVolume.speaker, 0.4);
      session.feed('R${seqOf('mixer lineout gain 40')}|50000016|\n');
      expect(sink.volumes[RadioVolume.speaker], 0.3);
    });
  });

  // SmartSDR's mic selector, named and picked in the Audio dialog by the radio's own names: which
  // jack is where differs between models, so a name of our own (\"front mic\") misleads. PC is
  // SmartSDR's own microphone, offered only while in use: picked by mistake, the operator talks
  // into nothing.
  group('the mic input', () {
    test('lists the inputs by the radio\'s names, PC only while in use, as RadioRoom states them', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('R${seqOf('mic list')}|0|MIC,BAL,LINE,ACC,PC\n');
        session.feed('S5AC2F980|transmit freq=7.026000 dax=0 mic_selection=BAL mic_level=56\n');
        expect(sink.micInputs.last?.current, 'BAL');
        expect(sink.micInputs.last?.offered, ['MIC', 'BAL', 'LINE', 'ACC']);
        session.feed('S5AC2F980|transmit mic_selection=PC\n');
        expect(sink.micInputs.last?.offered, ['MIC', 'BAL', 'LINE', 'ACC', 'PC'], reason: 'the input in use is never left out');
        session.stopUpdates();
        async.flushTimers();
      });
    });

    test('a pick is sent and shown at once; one the radio refuses goes back to what it stated', () {
      session.feed('S5AC2F980|transmit mic_selection=MIC\n');
      session.setMicInput('LINE');
      expect(sentAny('mic input LINE'), isTrue);
      expect(sink.micInputs.last?.current, 'LINE');
      session.feed('R${seqOf('mic input LINE')}|50000016|\n');
      expect(sink.micInputs.last?.current, 'MIC');
    });

    // The radio tells the client whose pick it refused nothing: gone back to a pick still in
    // flight, the field names an input the radio never took, and nothing corrects it.
    test('a refusal goes back to what the radio stated, never to an earlier pick still in flight', () {
      session.feed('S5AC2F980|transmit mic_selection=MIC\n');
      session.setMicInput('BAL');
      session.setMicInput('LINE');
      session.feed('R${seqOf('mic input BAL')}|50000016|\nR${seqOf('mic input LINE')}|50000016|\n');
      expect(sink.micInputs.last?.current, 'MIC');
    });

    test('a radio that refuses mic list says so, and offers nothing to pick', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('R${seqOf('mic list')}|50000016|\n');
        expect(sink.diagnostics.whereType<String>().where((d) => d.contains('mic list')), hasLength(1));
        session.stopUpdates();
        async.flushTimers();
      });
    });
  });

  group("the slice's own audio", () {
    test('is its level, pan and mute, each moved once the radio takes it', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        // As RadioRoom (FLEX-6600, 4.3.16) states slice A.
        session.feed('S0|slice 0 in_use=1 audio_level=50 audio_pan=45 audio_mute=0\n');
        expect(sink.receiverAudio.last, (level: 0.5, balance: -0.1, muted: false));
        final reports = sink.receiverAudio.length;
        session.feed('S0|slice 0 RF_frequency=14.075000\n');
        expect(sink.receiverAudio.length, reports, reason: 'reported only when it changes');

        session.setReceiverBalance(1);
        expect(sentAny('slice set 0 audio_pan=100'), isTrue);
        session.feed('R${seqOf('audio_pan=100')}|0|\n');
        expect(sink.receiverAudio.last?.balance, 1);
        session.setReceiverLevel(0.3);
        session.feed('R${seqOf('audio_level=30')}|0|\n');
        expect(sink.receiverAudio.last?.level, 0.3);
        session.setReceiverMuted(true);
        session.feed('R${seqOf('audio_mute=1')}|0|\n');
        expect(sink.receiverAudio.last?.muted, isTrue);
        // A refused one brings no push either, and stays where it was read.
        session.setReceiverLevel(0.9);
        session.feed('R${seqOf('audio_level=90')}|50000004|\n');
        expect(sink.receiverAudio.last?.level, 0.3);
        // The panel shows a set before the radio answers, so a refusal is said again even unchanged.
        final before = sink.receiverAudio.length;
        session.setReceiverBalance(-1);
        session.feed('R${seqOf('audio_pan=0')}|50000016|\n');
        expect(sink.receiverAudio.length, before + 1);
        expect(sink.receiverAudio.last?.balance, 1);
        session.teardown();
        async.flushTimers();
      });
    });

    // A quiet radio states no slice again until something changes: a slice whose node connects to
    // a radio already running would show no level, pan or mute row until somebody tuned.
    test('is said as the slice starts on a radio that described it before', () {
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        sliceA.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 1 in_use=1 audio_level=50 audio_pan=45 audio_mute=0\n');
        final sinkB = _FakeSink();
        final sliceB = radio.attach(sinkB, receiver: '1') as FlexRadioSession;
        sliceB.startUpdates();
        async.flushMicrotasks();
        expect(sinkB.receiverAudio.lastOrNull, (level: 0.5, balance: -0.1, muted: false));
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Paced while dragged, two levels can be in flight: the earlier one refused must not snap the
    // slider back to the old level under the operator's finger.
    test('a refused set goes back only when no later one is on its way', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S0|slice 0 in_use=1 audio_level=50 audio_pan=45 audio_mute=0\n');
        session.setReceiverLevel(0.6);
        final first = seqOf('audio_level=60');
        session.setReceiverLevel(0.7);
        final reports = sink.receiverAudio.length;
        session.feed('R$first|50000004|\n');
        expect(sink.receiverAudio.length, reports, reason: 'a later level is on its way: nothing said back');
        session.feed('R${seqOf('audio_level=70')}|0|\n');
        expect(sink.receiverAudio.last?.level, 0.7);
        session.teardown();
        async.flushTimers();
      });
    });

    test("is the AF gain a controller's knob moves, and its mute", () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S0|slice 0 in_use=1 audio_level=50 audio_pan=50 audio_mute=0\n');
        session.setAfGain(0.7);
        session.feed('R${seqOf('audio_level=70')}|0|\n');
        session.setMute(true);
        session.feed('R${seqOf('audio_mute=1')}|0|\n');
        expect(sink.receiverAudio.last, (level: 0.7, balance: 0.0, muted: true), reason: 'the panel follows a knob turned on a controller');
        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('commands', () {
    // The radio recentres a pan whose slice a tune takes out of it, and tells
    // the client that tuned nothing of it: every sweep after would be drawn
    // where the pan was, kilohertz from where its signals are.
    test('a tune the radio takes has the pans described again, once the tuning settles', () {
      fakeAsync((async) {
        session
          ..startUpdates()
          ..startSpectrum();
        session.feed('${_handshakeLines.join('\n')}\n$_sliceStatusLine\n');
        async.flushMicrotasks();
        int described() => sink.sent.where((line) => line.trim().endsWith('|sub pan all')).length;
        expect(described(), 1);
        session.setFrequency(14141.4);
        session.feed('R${seqOf('slice tune')}|0|\n');
        session.setFrequency(14141.5);
        session.feed('R${seqOf('slice tune')}|0|\n');
        async.elapse(const Duration(milliseconds: 100));
        expect(described(), 1, reason: 'a knob sends a run of tunes: one description after it, not one each');
        async.elapse(const Duration(milliseconds: 300));
        expect(described(), 2);
        session.setFrequency(14141.6);
        session.feed('R${seqOf('slice tune')}|50001000|\n');
        async.elapse(const Duration(seconds: 1));
        expect(described(), 2, reason: 'a refused tune moved nothing');
        session.teardown();
        async.flushTimers();
      });
    });

    // Re-subscribing to a slice breaks its receive audio on a real Flex, so a
    // tune confirmed by `sub slice all` is a break in the headphones on every
    // QSY. The acknowledgement is the confirmation; nothing re-subscribes.
    test('confirms a tune by its acknowledgement, without re-subscribing to the slice', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n$_sliceStatusLine\n');
        sink.sent.clear();
        sink.readings.clear();
        session.setFrequency(14141.4);
        session.setMode('USB');
        // Nothing reads as tuned before the radio has taken it.
        expect(sink.readings, isEmpty);
        session.feed('R${seqOf('slice tune')}|0|\n');
        expect(sink.readings, const [VfoReading(freqKHz: 14141.4)]);
        // A mode is the radio's echo, ahead of its acknowledgement — and what
        // it took. Read off the acknowledgement instead, a mode the radio
        // turned into DIGU would read as the one asked for.
        session.feed('S5AC2F980|slice 0 mode=DIGU filter_lo=0 filter_hi=3000\nR${seqOf('mode=USB')}|0|\n');
        expect(sink.readings.last, const VfoReading(mode: 'DATA-USB'));
        async.elapse(const Duration(seconds: 1));
        expect(sentAny('sub slice'), isFalse);
        // The channel inventory follows too: the slice is where it was sent.
        expect(sink.channels.firstWhere((c) => c.key == '0').freqKHz, 14141.4);
        session.teardown();
      });
    });

    test('an earlier tune\'s acknowledgement does not pull the slice back', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n$_sliceStatusLine\n');
        sink.sent.clear();
        sink.readings.clear();
        session.setFrequency(14100);
        final first = seqOf('slice tune');
        session.setFrequency(14101);
        final second = seqOf('slice tune');
        session.feed('R$first|0|\n');
        // A dial turned faster than the radio answers would otherwise read
        // as stepping backwards, and a knob building on it would lose a step.
        expect(sink.readings, isEmpty);
        session.feed('R$second|0|\n');
        expect(sink.readings.single.freqKHz, 14101);
        session.teardown();
      });
    });

    test('a refused tune re-reads nothing, and reads where the slice stayed', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n$_sliceStatusLine\n');
        sink.sent.clear();
        sink.readings.clear();
        session.setFrequency(99999);
        // The radio's order: the slice where it stayed, then the refusal.
        session.feed('S5AC2F980|slice 0 RF_frequency=14.074000\nR${seqOf('slice tune')}|50001000|\n');
        expect(sink.readings.map((r) => r.freqKHz), everyElement(14074), reason: 'a refusal is not where the slice went');
        async.elapse(const Duration(seconds: 1));
        // A re-read would re-subscribe, and that breaks the slice's audio.
        expect(sentAny('sub slice'), isFalse);
        expect(sink.diagnostics.last, contains('slice tune'));
        session.teardown();
      });
    });

    test('a refused mode reads the mode the slice was in, with a diagnostic', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n$_sliceStatusLine\n');
        sink.readings.clear();
        session.setMode('CW');
        // The app shows the mode as set before the radio answers, and a
        // refusal brings no echo to correct it.
        session.feed('R${seqOf('mode=CW')}|50000016|\n');
        expect(sink.readings.single, const VfoReading(mode: 'DATA-USB'));
        expect(sink.diagnostics.last, contains('mode=CW'));
        session.teardown();
      });
    });

    test('a refused tune with no push still reads where the slice was', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n$_sliceStatusLine\n');
        sink.readings.clear();
        session.setFrequency(14100);
        // The app shows a tune as made before the radio answers; a refusal
        // that reported nothing would leave it showing the frequency asked for.
        session.feed('R${seqOf('slice tune')}|50001000|\n');
        expect(sink.readings.single, const VfoReading(freqKHz: 14074));
        session.teardown();
      });
    });

    test('a reply reports nothing once updates stop or the session closes', () {
      for (final teardown in [false, true]) {
        for (final code in ['0', '50001000']) {
          fakeAsync((async) {
            final rig = FlexRadioSession(sink);
            rig.startUpdates();
            rig.feed('H5AC2F980\n$_sliceStatusLine\n');
            rig.setFrequency(14100);
            final reply = 'R${seqOf('slice tune')}|$code|\n';
            if (teardown) {
              rig.teardown();
            } else {
              rig.stopUpdates();
            }
            sink.sent.clear();
            sink.readings.clear();
            // Arriving after the stop: a reading then would land on a
            // connection the app has stopped listening to.
            rig.feed(reply);
            async.elapse(const Duration(seconds: 1));
            expect(sink.sent, isEmpty);
            expect(sink.readings, isEmpty);
          });
        }
      }
    });

    test('reads back power bursts and reports only the radio-confirmed value', () {
      fakeAsync((async) {
        session.startUpdates();
        session.feed('H5AC2F980\n');
        sink.sent.clear();
        session.setPower(50);
        session.setPower(75);
        session.feed('R6|0|\n');
        expect(sink.powers, isEmpty);
        async.elapse(const Duration(milliseconds: 100));
        expect(sink.sent.where((line) => line.contains('sub tx all')), hasLength(1));
        expect(sink.powers, isEmpty);
        session.feed('S5AC2F980|transmit rfpower=70\n');
        expect(sink.powers, [70]);
        session.setPower(80);
        async.elapse(const Duration(milliseconds: 100));
        expect(sink.sent.where((line) => line.contains('sub tx all')), hasLength(2));
        session.teardown();
      });
    });

    test('cancels power read-back when updates stop or the session closes', () {
      for (final teardown in [false, true]) {
        fakeAsync((async) {
          final rig = FlexRadioSession(sink);
          rig.startUpdates();
          rig.feed('H5AC2F980\n');
          rig.setPower(50);
          if (teardown) {
            rig.teardown();
          } else {
            rig.stopUpdates();
          }
          sink.sent.clear();
          async.elapse(const Duration(seconds: 1));
          expect(sink.sent, isEmpty);
        });
      }
    });

    test('builds a tune command in MHz from a frequency in kHz', () {
      session.setFrequency(14074);
      expect(sentAny('slice tune 0 14.074000'), isTrue);
    });

    test('sets the mode on the tracked slice', () {
      session.setMode('usb');
      expect(sentAny('slice set 0 mode=USB'), isTrue);
    });

    // SmartSDR has no DATA-USB: a raw pass-through is refused, and the slice
    // stays in whatever mode a band change left it in.
    test('a mode that is not a name is never sent', () {
      // Each command is one line of the radio's TCP API: a newline in the mode
      // is a command of the sender's choosing.
      session.setMode('USB\nC99|transmit set rfpower=100');
      expect(sentAny('mode=USB'), isFalse);
      expect(sentAny('rfpower=100'), isFalse);
    });

    test("puts a data mode on SmartSDR's own name for it", () {
      session.setMode('DATA-USB');
      expect(sentAny('slice set 0 mode=DIGU'), isTrue);
    });

    test('sets power on the transmit object, in watts', () {
      session.setPower(75);
      expect(sentAny('transmit set rfpower=75'), isTrue);
    });

    test('numbers each command with an increasing sequence', () {
      session.setFrequency(14074);
      session.setMode('USB');
      expect(sink.sent[0], startsWith('C1|'));
      expect(sink.sent[1], startsWith('C2|'));
    });
  });

  group('over time', () {
    // Re-subscribing to a slice breaks its audio on a real Flex, so a
    // periodic resync is a break in the headphones on a timer. An idle
    // session says nothing but its ping.
    test('an idle session sends only pings, and nothing once updates stop', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$_sliceStatusLine\n');
        sink.sent.clear();

        async.elapse(const Duration(minutes: 5));
        expect(sink.sent, isNotEmpty);
        expect(sink.sent.where((line) => !line.endsWith('|ping\n')), isEmpty);

        session.stopUpdates();
        sink.sent.clear();
        async.elapse(const Duration(minutes: 2));
        expect(sink.sent, isEmpty, reason: 'the ping timer must stop with updates');
      });
    });

    test('teardown says goodbye and cancels the timers', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        sink.sent.clear();

        session.teardown();
        expect(sentAny('unsub slice all'), isTrue);

        sink.sent.clear();
        async.elapse(const Duration(minutes: 5));
        expect(sink.sent, isEmpty);
      });
    });

    test('teardown before any subscription sends nothing', () {
      fakeAsync((async) {
        session.teardown();
        expect(sink.sent, isEmpty);
        async.flushTimers();
      });
    });
  });

  group('the receive meter socket', () {
    // A host that cannot be resolved costs a 5 s lookup and a diagnostic per
    // try; a retry loop would spend them for as long as the radio is connected.
    test('an open that fails is not retried, except by a new subscription', () {
      fakeAsync((async) {
        var opens = 0;
        session = FlexRadioSession(
          sink,
          meterHost: 'flex.invalid',
          openMeterSocket: (host, onData, onError) async {
            opens++;
            throw StateError('no such host');
          },
        );
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        async.elapse(const Duration(minutes: 3));
        expect(opens, 1);
        expect(sink.diagnostics.where((note) => note?.contains('receive meter') ?? false), hasLength(1));

        session.stopUpdates();
        session.startUpdates();
        async.flushMicrotasks();
        expect(opens, 2);

        session.teardown();
        async.flushTimers();
      });
    });

    // Behind a VPN subnet router doing SNAT, the radio's streams reach the
    // app only through a mapping this socket opened toward the port they
    // leave from: to 4991 (the DAX transmit port) or to the socket's own port
    // the mapping never matches, sent after `client udpport` the radio's first
    // packets can take the router's port ahead of it, sent once it expires in
    // about 30 s, and sent after the socket closes it goes on from a port
    // nothing listens on.
    test('the stream socket keeps a NAT mapping open toward the port the streams come from, from before client udpport until it closes', () {
      fakeAsync((async) {
        final socket = _FakeMeterSocket();
        bool? registeredBeforeFirst;
        socket.onSend = () => registeredBeforeFirst ??= sentAny('client udpport');
        session = FlexRadioSession(sink, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => socket);
        List<List<int>> keepalives() => [
          for (final (port, data) in socket.sent)
            if (port == 4993) data,
        ];
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        expect(keepalives(), [
          [0],
        ]);
        expect(registeredBeforeFirst, isFalse);

        session.feed('R${seqOf('client udpport')}|0|\n');
        async.elapse(const Duration(seconds: 61));
        expect(keepalives(), hasLength(13));

        session.stopUpdates();
        async.elapse(const Duration(seconds: 30));
        expect(keepalives(), hasLength(13));

        session.teardown();
        async.flushTimers();
      });
    });

    // Over a VPN tunnel (Tailscale's carries 1280 bytes) the radio's default
    // panadapter and audio packets are too large and are lost, while the
    // meters' small ones arrive: the scope stays empty with nothing saying
    // why. Asked after `client udpport`, the first packets could still go out
    // at the default size.
    test('the radio is asked for stream packets a VPN tunnel carries, before it is told where to send them', () {
      fakeAsync((async) {
        final socket = _FakeMeterSocket();
        session = FlexRadioSession(sink, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => socket);
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        final mtu = sink.sent.indexWhere((line) => line.contains('client set enforce_network_mtu=1 network_mtu='));
        expect(mtu, isNot(-1));
        expect(int.parse(RegExp(r'network_mtu=(\d+)').firstMatch(sink.sent[mtu])!.group(1)!), lessThanOrEqualTo(1280 - 28));
        expect(mtu, lessThan(sink.sent.indexWhere((line) => line.contains('client udpport'))));

        session.teardown();
        async.flushTimers();
      });
    });

    // A refused port gets no stream at all: without the diagnostic the meters
    // and the scope are simply missing, with nothing saying why.
    test('a refused client udpport is said on the row, and stops the keepalive', () {
      fakeAsync((async) {
        final socket = _FakeMeterSocket();
        session = FlexRadioSession(sink, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => socket);
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        session.feed('R${seqOf('client udpport')}|50000016|\n');
        async.elapse(const Duration(seconds: 30));
        expect(socket.sent, hasLength(1));
        expect(sink.diagnostics, contains('Flex refused the stream port 50123: 0x50000016'));

        session.teardown();
        async.flushTimers();
      });
    });

    // Both lines are as a FLEX-6600 on 4.2.20 sent them, shortened to the two
    // meters that matter. Nothing else feeds a meter line through the session,
    // and a pattern that misses either form learns no LEVEL meter: the signal
    // then reads as absent for good, with no error anywhere.
    const levelStatusLine =
        'S3555AEC|meter 13.src=SLC#13.num=0#13.nam=LEVEL#13.low=-150.0#13.hi=20.0'
        '#13.desc=Signal strength of signals in the filter passband#13.unit=dBm#13.fps=10#';
    const meterListReply =
        'R2|0|meter 1.src=COD-#1.num=1#1.nam=MICPEAK#1.low=-150.0#1.hi=20.0#1.unit=dBFS#1.fps=40'
        '#13.src=SLC#13.num=0#13.nam=LEVEL#13.low=-150.0#13.hi=20.0#13.unit=dBm#13.fps=10#';

    for (final (form, line) in [('pushed as status', levelStatusLine), ('the meter list reply', meterListReply)]) {
      test('the slice LEVEL meter is learned from $form', () {
        fakeAsync((async) {
          void Function(Uint8List)? deliver;
          session = FlexRadioSession(
            sink,
            meterHost: '10.0.0.5',
            openMeterSocket: (host, onData, onError) async {
              deliver = onData;
              return _FakeMeterSocket();
            },
          );
          session.feed('${_handshakeLines.join('\n')}\n');
          session.startUpdates();
          async.flushMicrotasks();
          expect(sentAny('client udpport 50123'), isTrue);
          expect(sentAny('meter list'), isTrue);

          deliver!(_levelPacket(id: 13, dbm: -93.5));
          expect(sink.meterReports, isEmpty, reason: 'meter 13 means nothing until the radio has described it');

          session.feed('$line\n');
          async.elapse(const Duration(seconds: 1));
          deliver!(_levelPacket(id: 13, dbm: -93.5));
          expect(sink.meterReports, [(RadioMeter.signalDbm, -94)]);

          session.teardown();
          async.flushTimers();
        });
      });
    }

    // The radio describes each meter once per connection: a slice attaching
    // after that, kept to what it heard itself, never reads its LEVEL.
    test("a slice attaching to a connection already running reads its LEVEL from what the radio said before it was there", () {
      fakeAsync((async) {
        void Function(Uint8List)? deliver;
        final radio = FlexRadio(
          send: sink.send,
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        final sliceA = radio.attach(_FakeSink(), receiver: '0')..startUpdates();
        radio.handleData(Uint8List.fromList(utf8.encode('${_handshakeLines.join('\n')}\n')));
        async.flushMicrotasks();
        radio.handleData(Uint8List.fromList(utf8.encode('S3555AEC|meter 14.src=SLC#14.num=1#14.nam=LEVEL#14.unit=dBm#14.fps=10#\n')));
        final sinkB = _FakeSink();
        final sliceB = radio.attach(sinkB, receiver: '1')..startUpdates();
        deliver!(_levelPacket(id: 14, dbm: -80));
        expect(sinkB.meterReports, [(RadioMeter.signalDbm, -80)]);
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Both slices wanting a display before the handshake: each holding back
    // for the other subscribes neither, and both displays wait for good.
    // Withdrawn when the last closes, the radio says nothing of a pan's
    // changes until it describes the pan again, and a display opened as the
    // two cross acts on what the record last said.
    test('two slices with a display open subscribe to the pans once between them, and keep it once both close', () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        final sliceB = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        for (final slice in [sliceA, sliceB]) {
          slice
            ..startUpdates()
            ..startSpectrum();
        }
        radio.handleData(Uint8List.fromList(utf8.encode('${_handshakeLines.join('\n')}\n')));
        async.flushMicrotasks();
        expect(commands().where((c) => c == 'sub pan all'), hasLength(1));
        sliceA.stopSpectrum();
        sliceB.stopSpectrum();
        expect(commands(), isNot(contains('unsub pan all')));
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // The radio describes a pan in full once per subscription: a slice
    // attaching after that, kept to what it heard itself, never knows its
    // pan and its display waits for good.
    test("a slice attaching to a connection already subscribed to the pans mirrors its pan from what the radio said before it was there", () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        sliceA
          ..startUpdates()
          ..startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|display pan 0x40000000 center=14.074000 bandwidth=0.200000 daxiq_channel=1\n');
        say(radio, 'S5AC2F980|display pan 0x40000001 center=7.123000 bandwidth=0.200000 daxiq_channel=2\n');
        final sliceB = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        sliceB
          ..startUpdates()
          ..startSpectrum();
        say(radio, 'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001\n');
        expect(commands(), contains('stream create type=dax_iq daxiq_channel=2'));
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Every display closing ends nothing: the radio goes on telling the
    // connection of each pan's changes, so a display opened later mirrors
    // the channel the pan is on now, not the one it had when the last closed.
    test("a slice's display opened after every display closed mirrors its pan as it is now", () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        final sliceB = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        sliceA
          ..startUpdates()
          ..startSpectrum();
        sliceB.startUpdates();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|display pan 0x40000001 center=7.123000 bandwidth=0.200000 daxiq_channel=2\n');
        sliceA.stopSpectrum();
        expect(commands(), isNot(contains('unsub pan all')));
        say(radio, 'S5AC2F980|display pan 0x40000001 daxiq_channel=3\n');
        sliceB.startSpectrum();
        say(radio, 'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001\n');
        expect(commands().where((c) => c.startsWith('stream create')), ['stream create type=dax_iq daxiq_channel=3']);
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // The radio tells no client of a channel another client assigned, and
    // HaLo's slices share one client: counted free, the channel slice A took
    // goes to slice B's pan too, and B's stream carries A's IQ. In the
    // radio's own order, slices before pans, A takes it while the pan's
    // description is still being handed round.
    test("a DAX channel one slice's display takes is taken for the next", () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        final sliceB = radio.attach(_FakeSink(), receiver: '1') as FlexRadioSession;
        for (final slice in [sliceA, sliceB]) {
          slice.startUpdates();
        }
        sliceA.startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000\n');
        say(radio, 'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001\n');
        say(radio, 'S5AC2F980|display pan 0x40000000 center=14.074000 bandwidth=0.200000 daxiq_channel=0\n');
        say(radio, 'S5AC2F980|display pan 0x40000001 center=7.123000 bandwidth=0.200000 daxiq_channel=0\n');
        answerPans(radio, sink.sent);
        expect(commands(), contains('display pan set 0x40000000 daxiq_channel=1'));
        sliceB.startSpectrum();
        expect(commands(), contains('display pan set 0x40000001 daxiq_channel=2'));
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // The radio describes every pan before it answers `sub pan all`, in no
    // order: a channel chosen as the slice's own pan is described may be one
    // a pan described after it already has, and the two pans' IQ then mix.
    test('a free DAX channel is chosen only once the radio has described every pan', () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        final radio = FlexRadio(send: sink.send, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => _FakeMeterSocket());
        final sliceA = radio.attach(_FakeSink(), receiver: '0') as FlexRadioSession;
        sliceA
          ..startUpdates()
          ..startSpectrum();
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000\n');
        say(radio, 'S5AC2F980|display pan 0x40000000 center=14.074000 bandwidth=0.200000 daxiq_channel=0\n');
        say(radio, 'S5AC2F980|display pan 0x40000002 client_handle=0x41F1FBAB center=18.100000 daxiq_channel=1\n');
        expect(commands().where((c) => c.startsWith('display pan set')), isEmpty);
        answerPans(radio, sink.sent);
        expect(commands(), contains('display pan set 0x40000000 daxiq_channel=2'));
        sliceA.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    // Two of HaLo's slices on one pan. Each stream draws on the radio's DAX
    // budget, and the channel one slice gave the pan, handed back as that
    // slice's display closes, would leave the other's display with no IQ.
    test("two slices on one pan share its DAX stream, and the channel is the pan's until both displays close", () {
      List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];
      fakeAsync((async) {
        void say(FlexRadio radio, String lines) => radio.handleData(Uint8List.fromList(utf8.encode(lines)));
        void Function(Uint8List)? deliver;
        final radio = FlexRadio(
          send: sink.send,
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            deliver = onData;
            return _FakeMeterSocket();
          },
        );
        final sinkA = _ScopeSink(), sinkB = _ScopeSink();
        final sliceA = radio.attach(sinkA, receiver: '0') as FlexRadioSession;
        final sliceB = radio.attach(sinkB, receiver: '1') as FlexRadioSession;
        for (final slice in [sliceA, sliceB]) {
          slice
            ..startUpdates()
            ..startSpectrum();
        }
        say(radio, '${_handshakeLines.join('\n')}\n');
        async.flushMicrotasks();
        say(radio, 'S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000\n');
        say(radio, 'S5AC2F980|slice 1 in_use=1 RF_frequency=14.080000 pan=0x40000000\n');
        say(radio, 'S5AC2F980|display pan 0x40000000 center=14.074000 bandwidth=0.200000 daxiq_channel=0\n');
        answerPans(radio, sink.sent);
        expect(commands().where((c) => c.startsWith('display pan set')), ['display pan set 0x40000000 daxiq_channel=1']);
        expect(commands().where((c) => c.startsWith('stream create')), hasLength(1));
        final create = sink.sent.lastWhere((line) => line.contains('stream create'));
        say(radio, 'R${create.substring(1, create.indexOf('|'))}|0|20000000\n');
        for (var p = 0; p < 10; p++) {
          deliver!(_daxPacket(0x20000000, 512));
        }
        expect(sinkA.frames, isNotEmpty);
        expect(sinkB.frames, isNotEmpty, reason: 'both draw the one stream');
        sink.sent.clear();
        sliceA.stopSpectrum();
        expect(commands(), isEmpty, reason: "slice B's display still draws the pan");
        sliceB.stopSpectrum();
        expect(commands(), ['stream remove 0x20000000', 'display pan set 0x40000000 daxiq_channel=0']);
        sliceA.teardown();
        sliceB.teardown();
        radio.teardown();
        async.flushTimers();
      });
    });

    test('a platform with no socket to give is asked once', () {
      fakeAsync((async) {
        var opens = 0;
        session = FlexRadioSession(
          sink,
          meterHost: '10.0.0.5',
          openMeterSocket: (host, onData, onError) async {
            opens++;
            return null;
          },
        );
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        async.elapse(const Duration(minutes: 3));
        expect(opens, 1);
        expect(sentAny('sub meter all'), isFalse);

        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('a radio nobody is touching', () {
    // A slice status is pushed only when something changes, so a still dial
    // is total silence — and the manager marks 30 s of it "Not responding".
    // Without a ping an idle radio reads as dead.
    test('pings inside the silence window, and the acknowledgement counts as life', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        sink.sent.clear();

        expect(flexRadioPingInterval, lessThan(catStaleAfter));
        async.elapse(flexRadioPingInterval);
        final pings = sink.sent.where((line) => line.endsWith('|ping\n')).toList();
        expect(pings, hasLength(1));

        expect(sink.alive, 0, reason: 'sending the ping proves nothing; the answer does');
        final seq = RegExp(r'^C(\d+)\|').firstMatch(pings.single)!.group(1);
        session.feed('R$seq|0|\n');
        expect(sink.alive, 1);

        session.teardown();
        async.flushTimers();
      });
    });

    test('a status push is reported as a reading, not as bare life', () {
      // Two reports for one line would be harmless today, but the sink's
      // contract is that a reading already counts — a driver that also
      // reports life for it has misread which of the two it is holding.
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$_sliceStatusLine\n');
        expect(sink.readings, hasLength(1));
        expect(sink.alive, 0);

        session.teardown();
        async.flushTimers();
      });
    });

    test('stops pinging with updates', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.stopUpdates();
        sink.sent.clear();

        // The callback also checks _wantUpdates, so silence alone would pass
        // over a leaked timer; the timer itself has to be gone.
        expect(async.periodicTimerCount, 0, reason: 'a leaked ping timer retains the session for the process lifetime');
        async.elapse(const Duration(minutes: 2));
        expect(sentAny('ping'), isFalse);
      });
    });
  });

  group('choosing a slice', () {
    // A Flex runs several slices at once. Tracking whichever one is index 0
    // is only right for an operator who happens to be working slice A —
    // everyone else was reading a frequency they were not transmitting on.
    late FlexRadioSession sliceB;

    setUp(() => sliceB = FlexRadioSession(sink, slice: 1));

    test('reads the configured slice, and ignores the others', () {
      sliceB.feed('$_sliceStatusLine\n$_sliceBStatusLine\n');
      expect(sink.readings, [const VfoReading(freqKHz: 7123, mode: 'LSB', split: false)], reason: 'slice 0 is another slice now, not the tracked one');
    });

    // Read and write must name the SAME slice: a node watching B while
    // tuning A logs a frequency the radio never transmitted on, and nothing
    // about the row would say so.
    test('tunes and sets the mode on the configured slice', () {
      sliceB.setFrequency(7123);
      sliceB.setMode('lsb');
      expect(sink.sent.any((line) => line.contains('slice tune 1 7.123000')), isTrue);
      expect(sink.sent.any((line) => line.contains('slice set 1 mode=LSB')), isTrue);
    });

    test('power stays radio-wide, not per slice', () {
      sliceB.setPower(50);
      expect(sink.sent.any((line) => line.contains('transmit set rfpower=50')), isTrue);
    });

    test('a node stored before this setting existed still tracks slice A', () {
      expect(FlexRadioDriver.sliceFromConfig(const {}), 0);
      expect(FlexRadioDriver.sliceFromConfig(const {'slice': '3'}), 3);
      // A value round-tripped through JSON arrives as a num on some paths.
      expect(FlexRadioDriver.sliceFromConfig(const {'slice': 3}), 3);
      // Out of range falls back to slice A here, and the reason that is not
      // a silent wrong answer is the validator below: a value this rejects
      // cannot be saved, so the fallback only ever covers a config no form
      // produced.
      expect(FlexRadioDriver.sliceFromConfig(const {'slice': '99'}), 0);
    });

    // The trap: a node stored before this setting existed carries no `slice`
    // key, and the service validates every recognized key on the way to
    // connect. Rejecting the absent one stops a radio that had been working
    // for months from connecting at all, with a form error as the only clue.
    test('an unset slice validates, so an existing node still connects', () {
      const driver = FlexRadioDriver();
      expect(driver.validateField('slice', null, const {}), isNull);
      expect(driver.validateField('slice', '', const {}), isNull);
      expect(driver.validateField('slice', '2', const {}), isNull);
      expect(driver.validateField('slice', '9', const {}), isNotNull);
    });

    test('the equipment row always says which slice, like the CI-V row says its address', () {
      const driver = FlexRadioDriver();
      expect(driver.describeSuffix(const {}), contains('A'));
      expect(driver.describeSuffix(const {'slice': '1'}), contains('B'));
      // A pairing that fixes the slice shows no field, so it shows no
      // suffix either — the value is not something the operator picked.
      expect(driver.describeSuffix(const {'slice': '1'}, overrides: const {'slice': '1'}), isNull);
    });
  });

  group('slice inventory', () {
    test('reports every slice the radio has, with what it is doing', () {
      session.feed('$_sliceStatusLine\n$_sliceBStatusLine\n');
      expect(sink.channel('0').label, 'A');
      expect(sink.channel('0').inUse, isTrue);
      expect(sink.channel('0').freqKHz, 14074);
      expect(sink.channel('0').mode, 'DATA-USB');
      expect(sink.channel('1').label, 'B');
      expect(sink.channel('1').freqKHz, 7123);
      // A slice the radio has never mentioned is offered, and empty.
      expect(sink.channel('7').inUse, isFalse);
      expect(sink.channel('7').freqKHz, isNull);
    });

    // A status push carries only what CHANGED. Replacing rather than merging
    // would blank the mode out of the inventory on every retune, which reads
    // as a slice that lost its mode rather than one that moved.
    test('merges a partial status push into what the slice already said', () {
      session.feed('$_sliceBStatusLine\n');
      session.feed('S5AC2F980|slice 1 RF_frequency=7.150000\n');
      expect(sink.channel('1').freqKHz, 7150);
      expect(sink.channel('1').mode, 'LSB');
      expect(sink.channel('1').inUse, isTrue);
    });

    test('names the client holding a slice, not its handle', () {
      session.feed('$_clientConnectedLine\n$_sliceBStatusLine\n');
      expect(sink.channel('1').usedBy, 'SmartSDR-Win (SHACK-PC)');
    });

    // The platform SmartSDR names itself with is the computer's, which the station already says:
    // kept, the picker would read "SmartSDR-Win at SHACK-PC".
    test("names the holder's program without SmartSDR's platform, and forgets it as the client goes", () {
      session.feed('$_clientConnectedLine\n$_sliceBStatusLine\n');
      expect((sink.channel('1').holderApp, sink.channel('1').holder), ('SmartSDR', 'SHACK-PC'));
      session.feed('$_clientDisconnectedLine\n');
      expect(sink.channel('1').holderApp, isNull);
    });

    // Losing the name must not turn into "nobody has it": the slice still
    // carries a client handle, and the operator's answer to a slice held by
    // something unnamed is the same as to one held by SmartSDR — leave it.
    test('a client that goes away leaves the slice held, not free', () {
      session.feed('$_clientConnectedLine\n$_sliceBStatusLine\n');
      session.feed('$_clientDisconnectedLine\n');
      expect(sink.channel('1').usedBy, isNull);
      expect(sink.channel('1').heldByUnknown, isTrue);
    });

    // The trap: `sub client all` refused, or a handle the radio formats
    // differently in the two places it appears, leaves every held slice
    // looking free — worse than showing no inventory at all, because by then
    // the operator believes they checked.
    test('a slice whose owner we never learn still reads as held', () {
      session.feed('$_sliceBStatusLine\n');
      expect(sink.channel('1').usedBy, isNull);
      expect(sink.channel('1').heldByUnknown, isTrue);
      // A slice with no client handle at all is genuinely unheld.
      session.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=21.030000 mode=USB index_letter=C\n');
      expect(sink.channel('2').heldByUnknown, isFalse);
    });

    test('a removed slice drops out of the inventory', () {
      session.feed('$_sliceBStatusLine\n');
      expect(sink.channel('1').inUse, isTrue);
      session.feed('S5AC2F980|slice 1 in_use=0 removed=1\n');
      expect(sink.channel('1').inUse, isFalse);
      expect(sink.channel('1').freqKHz, isNull, reason: 'a removed slice keeps nothing');
    });

    test('subscribes to client status, so a slice can name who holds it', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        expect(sentAny('sub client all'), isTrue);
        session.stopUpdates();
        expect(sentAny('unsub client all'), isTrue);
        async.flushTimers();
      });
    });
  });

  group('a slice that is not there', () {
    // Connected, link healthy, and nothing ever arrives: identical to a dead
    // radio from the row, which is the failure error-reporting.md exists to
    // prevent. Reconnecting cannot fix it, so it is a problem and not an
    // error — see EquipmentState.problem.
    test('a slice the radio never mentions is reported once the refresh has settled', () {
      fakeAsync((async) {
        final sliceD = FlexRadioSession(sink, slice: 3);
        sliceD.feed('${_handshakeLines.join('\n')}\n');
        sliceD.startUpdates();
        sliceD.feed('$_sliceStatusLine\n$_sliceBStatusLine\n');
        expect(sink.problems, isEmpty, reason: 'the refresh is still arriving');

        async.elapse(const Duration(seconds: 4));
        expect(sink.problems.last, contains('D'));

        sliceD.teardown();
        async.flushTimers();
      });
    });

    test('a slice that is present raises nothing', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$_sliceStatusLine\n');

        async.elapse(const Duration(seconds: 4));
        expect(sink.problems.where((p) => p != null), isEmpty);

        session.teardown();
        async.flushTimers();
      });
    });

    test('a slice torn down while connected is reported, and cleared when it returns', () {
      fakeAsync((async) {
        final sliceB = FlexRadioSession(sink, slice: 1);
        sliceB.feed('${_handshakeLines.join('\n')}\n');
        sliceB.startUpdates();
        sliceB.feed('$_sliceBStatusLine\n');
        async.elapse(const Duration(seconds: 4));
        // Nulls are the driver saying "nothing wrong" — CatService holds the
        // value and dedupes them, so what matters here is that no MESSAGE
        // was raised.
        expect(sink.problems.where((p) => p != null), isEmpty);

        sliceB.feed('S5AC2F980|slice 1 in_use=0\n');
        expect(sink.problems.last, contains('B'));

        sliceB.feed('$_sliceBStatusLine\n');
        expect(sink.problems.last, isNull, reason: 'null is how a problem is withdrawn');

        sliceB.teardown();
        async.flushTimers();
      });
    });

    // A slice the radio has not described is a DIFFERENT fault from one it
    // has described as idle, and they take different remedies: the first is
    // a subscription or handshake that failed, and telling that operator to
    // pick another slice sends them to change a setting that was right.
    test('no slices at all is reported as no slices, not as the wrong slice', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();

        async.elapse(const Duration(seconds: 4));
        expect(sink.problems.last, isNotNull);
        expect(sink.problems.last, isNot(contains('Slice A')));

        session.teardown();
        async.flushTimers();
      });
    });

    test('a radio that describes no slice is asked once more, and only once', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        int subscribes() => sink.sent.where((line) => line.contains('sub slice all')).length;
        expect(subscribes(), 1);
        // A subscription refused at connect would otherwise read as "no
        // slices" for the whole session; asked forever, each ask would break
        // the audio of any slice the radio does have.
        async.elapse(const Duration(seconds: 4));
        expect(subscribes(), 2);
        async.elapse(const Duration(seconds: 30));
        expect(subscribes(), 2);
        session.feed('$_sliceStatusLine\n');
        expect(sink.problems.last, isNull, reason: 'the slice it then describes clears the verdict');
        session.teardown();
        async.flushTimers();
      });
    });

    test('a radio that describes its slices is not asked again', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$_sliceStatusLine\n');
        async.elapse(const Duration(seconds: 30));
        expect(sink.sent.where((line) => line.contains('sub slice all')), hasLength(1));
        session.teardown();
        async.flushTimers();
      });
    });

    // The trap: every path that would say a slice is missing hangs off the
    // subscription, and the subscription hangs off a handshake that may
    // never land. The staleness watchdog would eventually flag the row, but
    // with the same word it uses for a radio that was unplugged.
    test('a handshake that never lands is still reported', () {
      fakeAsync((async) {
        session.startUpdates();
        expect(sink.sent, isEmpty, reason: 'nothing is subscribed without the handshake');

        async.elapse(const Duration(seconds: 4));
        expect(sink.problems.last, isNotNull);

        session.teardown();
        async.flushTimers();
      });
    });

    // The trap: a slice the radio has mentioned WITHOUT ever saying whether
    // it runs is not evidence of anything, and guessing goes wrong in both
    // directions — guess "running" and a real missing-slice warning is
    // withdrawn with no transition left to raise it again, guess "not
    // running" and the operator is sent to change a setting that was right.
    // So it changes no verdict at all.
    test('a slice mentioned without saying whether it runs accuses nobody', () {
      fakeAsync((async) {
        final sliceD = FlexRadioSession(sink, slice: 3);
        sliceD.feed('${_handshakeLines.join('\n')}\n');
        sliceD.startUpdates();
        // Slice 3 named, with no in_use= anywhere in the line.
        sliceD.feed('$_sliceStatusLine\nS5AC2F980|slice 3 RF_frequency=21.030000\n');

        async.elapse(const Duration(seconds: 4));
        expect(sink.problems.where((p) => p != null), isEmpty);
        // And the picker shows it as running: it has an entry, which no idle
        // slice gets.
        expect(sink.channel('3').inUse, isTrue);
        expect(sink.channel('3').freqKHz, 21030);

        sliceD.teardown();
        async.flushTimers();
      });
    });
  });

  group('the antennas', () {
    test('are the tracked slice\'s, receive and transmit each its own, from the lists the radio offers', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        // As RadioRoom (FLEX-6600, 4.2.20) states slice A.
        session.feed('S0|slice 0 in_use=1 rxant=ANT1 txant=ANT1 ant_list=ANT1,ANT2,RX_A,RX_B,XVTA,XVTB tx_ant_list=ANT1,ANT2,XVTA,XVTB\n');
        session.feed('S0|slice 0 rxant=RX_A\n');
        expect(
          sink.antennas.last,
          const RadioAntennas(
            rxPorts: ['ANT1', 'ANT2', 'RX_A', 'RX_B', 'XVTA', 'XVTB'],
            txPorts: ['ANT1', 'ANT2', 'XVTA', 'XVTB'],
            rx: 'RX_A',
            tx: 'ANT1',
            separate: true,
          ),
        );
        sink.sent.clear();
        session.setAntenna(tx: 'ANT2');
        expect(sink.sent.single.split('|').last.trim(), 'slice set 0 txant=ANT2');
        // The radio pushes the client that changed an antenna nothing, so the
        // acknowledgement is the only word that it moved.
        expect(sink.antennas.last?.tx, 'ANT1', reason: 'not moved before the radio takes it');
        session.feed('R${seqOf('txant=ANT2')}|0|\n');
        expect(sink.antennas.last?.tx, 'ANT2');
        // A refused one brings no push either, and stays where it was read.
        session.setAntenna(rx: 'BOGUS');
        session.feed('R${seqOf('rxant=BOGUS')}|50000004|\n');
        expect(sink.antennas.last?.rx, 'RX_A');
        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('the passband', () {
    test('is the tracked slice\'s filter, in Hz from its frequency as the radio states it', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        // As RadioRoom (FLEX-6600, 4.2.20) states slice A in USB.
        session.feed('S0|slice 0 in_use=1 RF_frequency=14.243000 mode=USB filter_lo=100 filter_hi=2800\n');
        // Another slice's filter is not this one's.
        session.feed('S0|slice 1 in_use=1 RF_frequency=7.200000 mode=LSB filter_lo=-2400 filter_hi=-300\n');
        // A push carries only what changed: the other edge stands.
        session.feed('S0|slice 0 filter_hi=2400\n');
        expect(sink.passbands, [const Passband(100, 2800), const Passband(100, 2400)]);
        session.teardown();
        async.flushTimers();
      });
    });

    test('is set with `filt`, and reads as set once the radio takes it', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S0|slice 0 in_use=1 RF_frequency=14.243000 mode=USB filter_lo=100 filter_hi=2800\n');
        sink.sent.clear();
        sink.passbands.clear();
        session.setPassband(const Passband(200, 2900));
        expect(sink.sent.single.split('|').last.trim(), 'filt 0 200 2900');
        expect(sink.passbands, isEmpty);
        session.feed('R${seqOf('filt 0')}|0|\n');
        expect(sink.passbands, [const Passband(200, 2900)]);
        // A passband knob re-subscribing on every step would break the audio
        // on every step.
        async.elapse(const Duration(seconds: 1));
        expect(sentAny('sub slice'), isFalse);
        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('RIT and XIT', () {
    // Field names as FlexLib's Slice names them; RadioRoom had no slice open to capture.
    const slice0 = 'S0|slice 0 in_use=1 RF_frequency=14.025000 mode=CW rit_on=0 rit_freq=0 xit_on=0 xit_freq=0';

    test('are the tracked slice\'s, each with an offset of its own', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$slice0\n');
        // Another slice's clarifiers are not this one's.
        session.feed('S0|slice 1 in_use=1 RF_frequency=7.030000 mode=CW rit_on=1 rit_freq=300 xit_on=0 xit_freq=0\n');
        // A push carries only what changed: the rest stands.
        session.feed('S0|slice 0 rit_on=1 rit_freq=-120\n');
        session.feed('S0|slice 0 xit_freq=500\n');
        expect(sink.ritXits, [const RitXit(), const RitXit(rit: true, ritHz: -120), const RitXit(rit: true, ritHz: -120, xitHz: 500)]);
        session.teardown();
        async.flushTimers();
      });
    });

    test('are set with one `slice set` of what differs, and read as set once the radio takes it', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$slice0\n');
        sink.sent.clear();
        sink.ritXits.clear();
        session.setRitXit(const RitXit(xit: true, xitHz: 250));
        expect(sink.sent.single.split('|').last.trim(), 'slice set 0 xit_on=1 xit_freq=250');
        expect(sink.ritXits, isEmpty);
        session.feed('R${seqOf('xit_on=1')}|0|\n');
        expect(sink.ritXits, [const RitXit(xit: true, xitHz: 250)]);
        // Nothing differs, nothing sent.
        sink.sent.clear();
        session.setRitXit(const RitXit(xit: true, xitHz: 250));
        expect(sink.sent, isEmpty);
        session.teardown();
        async.flushTimers();
      });
    });

    // A multiFLEX client without the right to change the slice is refused: without a word, the
    // key or knob seems to do nothing.
    test('a set the radio refuses is said, and the slice stays as it read', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$slice0\n');
        sink.ritXits.clear();
        var refusals = 0;
        session.setRitXit(const RitXit(rit: true), refused: () => refusals++);
        session.feed('R${seqOf('rit_on=1')}|50000016|\n');
        expect(refusals, 1);
        expect(sink.ritXits, isEmpty);
        session.setRitXit(const RitXit(rit: true), refused: () => refusals++);
        session.feed('R${seqOf('rit_on=1')}|0|\n');
        expect(refusals, 1, reason: 'a set the radio takes is not refused');
        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('the tuner', () {
    test('reads the radio\'s ATU status, which arrives on its own subscription', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        expect(sink.sent.any((c) => c.endsWith('|sub atu all\n')), isTrue);
        // As RadioRoom (FLEX-6600, 4.2.20) answers the subscription.
        session.feed('S0|atu status=TUNE_SUCCESSFUL atu_enabled=1 memories_enabled=1 using_mem=1\n');
        // A push carries only what changed: the status alone still means a tuner that is fitted.
        session.feed('S0|atu status=TUNE_MANUAL_BYPASS\n');
        session.feed('S0|atu status=TUNE_FAIL\n');
        session.feed('S0|atu status=TUNE_IN_PROGRESS\n');
        expect(sink.tuners, [TunerStatus.inline, TunerStatus.bypassed, TunerStatus.failed, TunerStatus.tuning]);
        // A radio without the tuner fitted, or with it off in its setup, has nothing to put in line.
        session.feed('S0|atu atu_enabled=0\n');
        expect(sink.tuners.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('reads TUNE off the transmit object, from whichever client or the radio keyed it', () {
      session.feed('$_transmitStatusLine\n');
      session.feed('S5AC2F980|transmit tune=1\n');
      // A push carries only what changed: a line with no `tune=` says nothing
      // about it, rather than saying the tune is over.
      session.feed('S5AC2F980|transmit rfpower=50\n');
      session.feed('S5AC2F980|transmit tune=0\n');
      expect(sink.tuneCarriers, [false, true, false]);
    });

    test('bypass transmits nothing; in line is a tune, the only way a Flex tuner engages', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        sink.sent.clear();
        session.setTuner(inline: false);
        session.setTuner(inline: true);
        expect(sink.sent.map((c) => c.split('|').last.trim()), ['atu bypass', 'atu start']);
        // In line already is the tune: a separate Tune beside it would be the same carrier twice over.
        expect(session.canStartTune, isFalse);
        // The radio may not echo a status to the client that asked, so the
        // outcome is read back rather than waited for.
        async.elapse(const Duration(seconds: 1));
        expect(sink.sent.last, endsWith('|sub atu all\n'));
        session.teardown();
        async.flushTimers();
      });
    });
  });

  group('the interlock', () {
    test('says when the radio is on the air, without being asked', () {
      // A Flex is the one radio here that costs nothing to watch: the
      // interlock object arrives on the `tx` subscription this driver
      // already takes, so there is no TX poll at all.
      session.feed('S40000001|interlock state=RECEIVE\n');
      expect(sink.txReports, [false]);
      session.feed('S40000001|interlock state=TRANSMITTING\n');
      expect(sink.txReports, [false, true]);
      // Every subscribe refreshes the whole object; a restatement is not
      // news, and reporting one would wake every listener on each refresh.
      session.feed('S40000001|interlock state=TRANSMITTING reason=\n');
      expect(sink.txReports, [false, true]);
    });

    test('counts the two states either side of TRANSMITTING as keyed', () {
      // What reads this is the rule that no relay moves under RF. RF is
      // imminent on PTT_REQUESTED and still present on UNKEY_REQUESTED, so
      // reading only TRANSMITTING would open the gate exactly at the two
      // edges of a transmission.
      session.feed('S40000001|interlock state=PTT_REQUESTED\n');
      expect(sink.txReports, [true]);
      session.feed('S40000001|interlock state=UNKEY_REQUESTED\n');
      expect(sink.txReports, [true], reason: 'still keyed, so still not news');
      session.feed('S40000001|interlock state=READY\n');
      expect(sink.txReports, [true, false]);
    });

    test('a push with no state says nothing about transmitting', () {
      // Status pushes carry only what CHANGED, so a line about some other
      // interlock field must not be read as "receiving".
      session.feed('S40000001|interlock timeout=180\n');
      expect(sink.txReports, isEmpty);
    });

    // The interlock speaks for the whole radio. Under SO2R on two slices of
    // one Flex, reading it as each slice's own lights both radios TX when
    // one transmits.
    test("a slice is off the air while the other radio's slice holds the transmit flag", () {
      fakeAsync((async) {
        final sinkB = _FakeSink();
        final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
        for (final rig in [a, b]) {
          rig.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
          rig.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 tx=1\n');
          rig.feed('S40000001|interlock state=TRANSMITTING\n');
        }
        expect(sink.txReports, [false], reason: 'the radio is on the air for Radio B');
        expect(sinkB.txReports, [true]);
        a.feed('S5AC2F980|slice 0 tx=1\n');
        expect(sink.txReports, [false, true], reason: 'the flag moving here under RF puts this slice on the air');
        a.feed('S40000001|interlock state=READY\n');
        expect(sink.txReports, [false, true, false]);
        a.teardown();
        b.teardown();
        async.flushTimers();
      });
    });

    // Still counted once closed, Radio B's slice reads as another radio's
    // for good: a split onto it later shows this radio receiving under RF.
    test("a closed session's slice is no longer another radio's", () {
      fakeAsync((async) {
        final a = onRadio(sink, 0);
        onRadio(_FakeSink(), 1).teardown();
        a.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
        a.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=14.079000 tx=1\n');
        a.feed('S40000001|interlock state=TRANSMITTING\n');
        expect(sink.txReports, [true]);
        a.teardown();
        async.flushTimers();
      });
    });

    group('split', () {
      // Captured from AetherSDR's SPLIT on RadioRoom: a slice opened on the same panadapter, in the
      // same mode, 5 kHz up, and given the flag. Nothing on the wire links the two, so it reads the
      // same as a second slice the operator opened to transmit on — and read as a split, every
      // station with two slices would log one side's contacts where the other transmits.
      test("a split the radio was given elsewhere is no split here: the radio marks none", () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=3.769906 pan=0x40000001 mode=LSB tx=1\n');
        session.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=3.774906 pan=0x40000001 mode=LSB tx=0\n');
        session.feed('S5AC2F980|slice 0 tx=0\n');
        session.feed('S5AC2F980|slice 1 tx=1\n');
        expect(sink.readings.where((r) => r.split == true), isEmpty);
        expect(sink.readings.where((r) => r.freqKHz != null).map((r) => r.freqKHz).toSet(), {3769.906}, reason: 'the other slice is never the dial');
      });

      test("the flag on another set's slice is SO2R, never a split", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          for (final rig in [a, b]) {
            rig.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
            rig.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 tx=1\n');
          }
          expect(sink.readings.where((r) => r.split == true), isEmpty);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The trap: Radio B attaching before Radio A finds A's transmitting slice read by nobody yet.
      test("the other set's transmitting slice is never this set's split, whichever attaches first", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final b = onRadio(sinkB, 3);
          b.feed('S5AC2F980|slice 1 in_use=1 client_handle=0x573789F8 pan=0x40000001 RF_frequency=3.769906 tx=1\n');
          b.feed('S5AC2F980|slice 3 in_use=1 client_handle=0x573789F8 pan=0x40000002 RF_frequency=10.125900 tx=0\n');
          final a = onRadio(sink, 1);
          a.teardown();
          expect(sinkB.readings.where((r) => r.split == true), isEmpty);
          b.teardown();
          async.flushTimers();
        });
      });

      // Both sets' slices are the one GUI client's, so a split slice opened for Radio A has Radio B's
      // station too: read as B's split, B would log where A transmits.
      test("a split slice opened for one set is never the other set's split", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          for (final rig in [a, b]) {
            rig.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
            rig.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001 mode=CW tx=0\n');
          }
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          for (final rig in [a, b]) {
            rig.feed('S5AC2F980|slice 0 tx=0\n');
            rig.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1\n');
          }
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          expect(sinkB.readings.where((r) => r.split == true), isEmpty);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The radio transmits on whichever slice holds the flag: read as split to its own slice while
      // SmartSDR gave the flag to a third, the set would log a transmit frequency nobody used.
      test("the flag on a slice no set has ends the split's reading, the slice opened or not", () {
        fakeAsync((async) {
          final a = onRadio(sink, 0);
          a.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          a.feed('S5AC2F980|slice 0 tx=0\nS5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1\n');
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          a.feed('S5AC2F980|slice 2 tx=0\nS5AC2F980|slice 3 in_use=1 RF_frequency=14.200000 tx=1\n');
          expect(sink.readings.last.split, isFalse);
          a.teardown();
          async.flushTimers();
        });
      });

      // The trap: until the radio says the flag moved onto the slice just opened, the set reads as
      // simplex, and a retune then would open a second split slice and leave the first open for good.
      test('a retune before the flag has moved tunes the slice opened, and opens no second', () {
        fakeAsync((async) {
          final a = onRadio(sink, 0);
          a.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          a.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=0\n');
          sink.sent.clear();
          a.setSplit(14090);
          expect([for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()], ['slice tune 2 14.090000']);
          a.teardown();
          async.flushTimers();
        });
      });

      // A slice picked as another set's radio is that set's: tuned or closed as this set's split, it
      // would move or close the other set's radio under it.
      test("a split slice another set was given is no longer this set's split, nor closed with it", () {
        fakeAsync((async) {
          final a = onRadio(sink, 0);
          a.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          a.feed('S5AC2F980|slice 0 tx=0\nS5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1\n');
          final b = onRadio(_FakeSink(), 2)..startUpdates();
          a.feed('S5AC2F980|slice 2 RF_frequency=14.082000\n');
          expect(sink.readings.last.split, isFalse);
          sink.sent.clear();
          a.setSplit(null);
          expect(sink.sent.where((line) => line.contains('slice remove')), isEmpty);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // Read only as a slice's line comes in, A would stay simplex until the radio next said
      // something, its contacts logged where it no longer transmits.
      test("a set reading the split slice, or no longer, moves the split's reading at once", () {
        fakeAsync((async) {
          final a = onRadio(sink, 0);
          a.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          a.feed('S5AC2F980|slice 0 tx=0\nS5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1\n');
          final b = onRadio(_FakeSink(), 2)..startUpdates();
          expect(sink.readings.last.split, isFalse);
          b.teardown();
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          a.teardown();
          async.flushTimers();
        });
      });

      // Each station has a transmit slice of its own: SmartSDR's, read by another of the app's
      // sets, is no sign of where this set's station transmits.
      test("another station's flag keeps no split once this station's flag has left it", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          void say(String line) {
            for (final rig in [a, b]) {
              rig.feed('S5AC2F980|$line\n');
            }
          }

          say('slice 0 in_use=1 client_handle=0x0000000A RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1');
          say('slice 1 in_use=1 client_handle=0x0000000B RF_frequency=7.123000 pan=0x40000001 mode=CW tx=1');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          say('slice 0 tx=0');
          say('slice 2 in_use=1 client_handle=0x0000000A RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1');
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          say('slice 2 tx=0');
          say('slice 3 in_use=1 client_handle=0x0000000A RF_frequency=14.200000 tx=1');
          expect(sink.readings.last.split, isFalse);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // `xmit`, `cwx send` and a DVK playback go out on whichever slice holds the flag: left on the
      // slice Radio A is split to, Radio B's message goes out on A's transmit frequency. Taken back
      // to A's own slice, A's next one goes out where A listens, simplex in the middle of the pileup.
      test("under SO2R, each set's transmission takes the flag: Radio B to its slice, split Radio A back to its split slice", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          void say(String line) {
            for (final rig in [a, b]) {
              rig.feed('S5AC2F980|$line\n');
            }
          }

          say('slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1');
          say('slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001 mode=CW tx=0');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          say('slice 0 tx=0');
          say('slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1');

          sink.sent.clear();
          b.setPtt(true);
          expect(sink.sent.where((line) => line.contains('tx=1')).single, endsWith('slice set 1 tx=1\n'));
          b.setPtt(false);
          final before = sink.readings.length;
          say('slice 2 tx=0');
          say('slice 1 tx=1');
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081), reason: "Radio B's transmission ends no split of A's");
          // The radio clears the old slice's flag before it sets the new one's: read as simplex
          // between the two lines, A's transmit frequency and split audio would drop at every handoff.
          expect(sink.readings.skip(before).where((r) => r.split == false), isEmpty);
          expect(sinkB.readings.where((r) => r.split == true), isEmpty);

          sink.sent.clear();
          a.setPtt(true);
          expect(sink.sent.where((line) => line.contains('tx=1')).single, endsWith('slice set 2 tx=1\n'));
          a.setPtt(false);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The flag on Radio B's slice is B's transmission, maybe one under way: Radio A ending its
      // split must not take it, only close the slice it opened.
      test("a split ended while the other set holds the flag leaves the flag there", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          void say(String line) {
            for (final rig in [a, b]) {
              rig.feed('S5AC2F980|$line\n');
            }
          }

          say('slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1');
          say('slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001 mode=CW tx=0');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          say('slice 0 tx=0');
          say('slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1');
          say('slice 2 tx=0');
          say('slice 1 tx=1');

          sink.sent.clear();
          a.setSplit(null);
          expect(sink.sent.map((line) => line.split('|').last.trim()), ['slice remove 2']);
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      test("a split opened while the other set holds the flag leaves the flag there, and is split all the same", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          void say(String line) {
            for (final rig in [a, b]) {
              rig.feed('S5AC2F980|$line\n');
            }
          }

          say('slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=0');
          say('slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001 mode=CW tx=1');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          sink.sent.clear();
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          say('slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=0');
          expect(sink.sent.where((line) => line.contains('tx=1')), isEmpty);
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The radio may describe a slice before it answers the `slice create` that made it: told
      // after, Radio A would hear nothing more of the slice, with the flag on Radio B's, and show
      // simplex while split.
      test("a split slice described before its create is answered, with the other set holding the flag, is split all the same", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = onRadio(sink, 0), b = onRadio(sinkB, 1);
          void say(String line) {
            for (final rig in [a, b]) {
              rig.feed('S5AC2F980|$line\n');
            }
          }

          say('slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=0');
          say('slice 1 in_use=1 RF_frequency=7.123000 pan=0x40000001 mode=CW tx=1');
          a.setSplit(14081);
          final create = sink.sent.lastWhere((line) => line.contains('slice create'));
          say('slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=0');
          a.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
          expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081));
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // As SmartSDR's SPLIT: a slice on the same panadapter, in the same mode, given the transmit
      // flag — and closed again when the split ends, being HaLo's to close.
      test('split with no slice to go to opens one, gives it the flag, and closes it when split ends', () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
        sink.sent.clear();
        session.setSplit(14081);
        session.setSplit(14082);
        final create = sink.sent.single;
        expect(create, endsWith('slice create pan=0x40000000 freq=14.081000 mode=USB\n'), reason: 'opened once, however often it is asked meanwhile');
        session.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
        expect(sink.sent.last, endsWith('slice set 2 tx=1\n'));
        session.feed('S5AC2F980|slice 0 tx=0\n');
        session.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1 client_handle=0x7777\n');
        expect(sink.readings.last, const VfoReading(split: true, txFreqKHz: 14081), reason: 'its own, whatever station the radio gave it to');
        sink.sent.clear();
        session.setSplit(14085);
        expect(sink.sent.single, endsWith('slice tune 2 14.085000\n'), reason: 'a split already open is tuned, never opened again');
        sink.sent.clear();
        session.setSplit(null);
        expect(sink.sent.map((line) => line.substring(line.indexOf('|') + 1).trim()), ['slice set 0 tx=1', 'slice remove 2']);
      });

      // The operator's last word wins over a create still in flight: an UP spot and then a plain
      // one, or Split on and straight off, must not leave the radio split.
      test('split ended while its slice opens closes the slice instead of giving it the flag', () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
        sink.sent.clear();
        session.setSplit(14081);
        final create = sink.sent.single;
        session.setSplit(null);
        session.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
        final commands = [for (final line in sink.sent.skip(1)) line.substring(line.indexOf('|') + 1).trim()];
        expect(commands, ['slice remove 2']);
      });

      test('a split moved while its slice opens is tuned there once open', () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
        sink.sent.clear();
        session.setSplit(14081);
        final create = sink.sent.single;
        session.setSplit(14085);
        session.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
        final commands = [for (final line in sink.sent.skip(1)) line.substring(line.indexOf('|') + 1).trim()];
        expect(commands, ['slice tune 2 14.085000', 'slice set 2 tx=1']);
      });

      // Kept by index past its closing, the slice HaLo opened would be whatever slice another
      // station opens there next: taken for this split, and removed when it ends.
      test('a split slice closed from SmartSDR is forgotten', () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 pan=0x40000000 mode=USB tx=1\n');
        session.setSplit(14081);
        final create = sink.sent.last;
        session.feed('R${create.substring(1, create.indexOf('|'))}|0|2\n');
        session.feed('S5AC2F980|slice 0 tx=0\n');
        session.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=14.081000 pan=0x40000000 mode=USB tx=1 client_handle=0x7777\n');
        session.feed('S5AC2F980|slice 2 in_use=0 tx=0\n');
        session.feed('S5AC2F980|slice 0 tx=1\n');
        sink.readings.clear();
        session.feed('S5AC2F980|slice 0 tx=0\n');
        session.feed('S5AC2F980|slice 2 in_use=1 RF_frequency=7.150000 pan=0x40000001 mode=LSB tx=1 client_handle=0x7777\n');
        expect(sink.readings.where((r) => r.split == true), isEmpty, reason: "another station's slice D");
        sink.sent.clear();
        session.setSplit(null);
        expect(sink.sent.where((line) => line.contains('slice remove')), isEmpty);
      });

      test('a split slice the radio refuses to open says simplex', () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 mode=USB tx=1\n');
        sink.sent.clear();
        sink.readings.clear();
        session.setSplit(14081);
        final create = sink.sent.single;
        session.feed('R${create.substring(1, create.indexOf('|'))}|50000003|\n');
        expect(sink.readings, [const VfoReading(split: false)]);
      });

      // Split set up outside the app is the operator's to end: the radio marks none, so the app
      // cannot tell it from a second slice they transmit on.
      test("simplex asked of a set the app never split touches the radio's slices not at all", () {
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
        session.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=14.079000 tx=1\n');
        sink.sent.clear();
        session.setSplit(null);
        expect(sink.sent, isEmpty, reason: "the flag on slice 1 is the operator's, set up outside the app");
      });
    });

    // Split on the radio puts the flag on a slice no session reads. The
    // transmitter is still this radio's: read as off the air, an antenna
    // switch moves under RF.
    test('with the transmit flag on a slice no session reads, the slice is on the air', () {
      session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
      session.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=14.079000 tx=1\n');
      session.feed('S40000001|interlock state=TRANSMITTING\n');
      expect(sink.txReports, [true]);
    });
  });

  group('PTT', () {
    // The SmartSDR command is `xmit`, bare: the radio keys its transmit
    // slice. Commands carry a sequence number, so only what follows the
    // `|` is compared.
    List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];

    test('keys with xmit 1 and unkeys with xmit 0', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        sink.sent.clear();
        session.setPtt(true);
        session.setPtt(false);
        expect(commands(), ['xmit 1', 'xmit 0']);
        expect(sink.txReports, isEmpty, reason: 'keyed is what the interlock says, never what was asked');
        session.teardown();
        async.flushTimers();
      });
    });

    // A tune carrier stays up with no client to end it, as a key does: the
    // tune-off a measurement sends after a reconnect goes to a closed wire.
    test('a tune carrier of ours comes off as the connection closes', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.setTuneCarrier(true);
        sink.sent.clear();
        session.teardown();
        expect(commands(), contains('transmit tune 0'));
        async.flushTimers();
      });
    });

    // `xmit` keys whichever slice holds the transmit flag: keyed from a
    // slice without it, Radio B's message goes out on Radio A's frequency.
    // On one connection, the stopped slice's unkey can arrive after the
    // other slice keyed; sent, it would unkey the other slice's message. A
    // CW or DVK stop is the operator's Escape, which every slice shows as
    // sending, and stops whatever is going.
    test("an unkey from the slice that no longer holds the key lifts nothing; a CW stop from either stops the one buffer", () {
      fakeAsync((async) {
        final sliceA = onRadio(_FakeSink(), 0);
        final sliceB = onRadio(_FakeSink(), 1);
        sliceA.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=1\nS5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 tx=0\n');
        sliceA.setPtt(true);
        sliceB.setPtt(true);
        sink.sent.clear();
        sliceA.setPtt(false);
        expect(commands(), isNot(contains('xmit 0')));
        sliceB.setPtt(false);
        expect(commands(), contains('xmit 0'), reason: 'the slice that holds the key lifts it');
        sliceB.sendCw('TEST');
        sink.sent.clear();
        sliceA.stopCw();
        expect(commands(), contains('cwx clear'));
        sliceA.teardown();
        sliceB.teardown();
        async.flushTimers();
      });
    });

    // One CWX buffer: a message goes out on the slice that queued it, not
    // on whichever slice queued last.
    test('CW queued from two slices goes out each on its own slice', () {
      fakeAsync((async) {
        final sliceA = onRadio(_FakeSink(), 0);
        final sliceB = onRadio(_FakeSink(), 1);
        sliceA.feed('S5AC2F980|slice 0 in_use=1 tx=1\nS5AC2F980|slice 1 in_use=1 tx=0\n');
        sink.sent.clear();
        sliceA.sendCw('ONE');
        sliceA.sendCw('TWO');
        sliceB.sendCw('THREE');
        async.elapse(const Duration(seconds: 30));
        final cw = commands().where((c) => c.startsWith('cwx send') || c.startsWith('slice set')).toList();
        expect(cw, ['cwx send "ONE"', 'cwx send "TWO"', 'slice set 1 tx=1', 'cwx send "THREE"']);
        sliceA.teardown();
        sliceB.teardown();
        async.flushTimers();
      });
    });

    test("keying a slice while the other radio's slice holds the transmit flag takes it first", () {
      fakeAsync((async) {
        final sliceA = onRadio(_FakeSink(), 0);
        final sliceB = onRadio(sink, 1);
        sliceB.startUpdates();
        sliceB.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=1\n');
        sliceB.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 tx=0\n');
        sink.sent.clear();
        sliceB.setPtt(true);
        sliceB.setPtt(false);
        expect(commands(), ['slice set 1 tx=1', 'xmit 1', 'xmit 0']);
        sliceB.feed('S5AC2F980|slice 1 tx=1\n');
        sink.sent.clear();
        sliceB.setPtt(true);
        sliceB.setPtt(false);
        expect(commands(), ['xmit 1', 'xmit 0'], reason: 'a slice that holds the flag keys as it is');
        sliceA.teardown();
        sliceB.teardown();
        async.flushTimers();
      });
    });

    // The trap: one station's slice picked by number rides a connection apart from the station's
    // own slice. Read from its own connection alone, each set finds no other set on the radio,
    // keeps the flag where it is, and both report on the air.
    test("two sets of one station on two connections to the radio hand the flag between them", () {
      fakeAsync((async) {
        final sameRadio = <FlexRadio>{};
        final wireA = _FakeSink();
        final wireB = _FakeSink();
        FlexRadio connection(_FakeSink wire) =>
            FlexRadio(send: wire.send, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null, sameRadio: sameRadio)
              ..handleData(Uint8List.fromList(utf8.encode('${_handshakeLines.join('\n')}\n')));
        final radioA = connection(wireA);
        final radioB = connection(wireB);
        final setA = _FakeSink();
        final setB = _FakeSink();
        final sliceA = radioA.attach(setA, receiver: '0') as FlexRadioSession..startUpdates();
        final sliceB = radioB.attach(setB, receiver: '1') as FlexRadioSession..startUpdates();
        const lines =
            'S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 client_handle=0x1 tx=1\n'
            'S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 client_handle=0x1 tx=0\n'
            'S40000001|interlock state=TRANSMITTING\n';
        sliceA.feed(lines);
        sliceB.feed(lines);
        expect(setA.txReports.last, isTrue);
        expect(setB.txReports.last, isFalse, reason: "the flag is on the other set's slice, on the other connection");
        wireB.sent.clear();
        sliceB.setPtt(true);
        expect([for (final line in wireB.sent) line.substring(line.indexOf('|') + 1).trim()].first, 'slice set 1 tx=1');
        sliceB.setPtt(false);
        sliceA.teardown();
        expect(setB.txReports.last, isTrue, reason: 'with set A gone, the flag is on a slice no set reads');
        sliceB.teardown();
        radioA.teardown();
        radioB.teardown();
        async.flushTimers();
      });
    });

    // The trap: Radio B's slice not open on the radio. Nothing holds a flag
    // to take, so `xmit` keys the slice that does — Radio A's, on Radio A's
    // frequency — and that slice's session rightly reads on the air, lighting
    // both sets TX.
    test("a slice the radio does not have keys nothing, says why, and is off the air under the other radio's key", () {
      fakeAsync((async) {
        final sliceA = onRadio(_FakeSink(), 0);
        final sliceB = onRadio(sink, 1);
        sliceB.startUpdates();
        sliceB.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.336000 tx=1\n');
        expect(sliceB.cannotTransmit, isNull, reason: 'no verdict while the refresh is still arriving');

        async.elapse(const Duration(seconds: 4));
        expect(sliceB.cannotTransmit, contains('B'));
        expect(sink.problems.last, sliceB.cannotTransmit, reason: 'the same words in the radio row');
        sink.sent.clear();
        var refused = 0;
        sliceB.setPtt(true);
        sliceB.setPttWithComputerAudio(true, refused: () => refused++);
        sliceB.sendCw('cq');
        sliceB.playVoiceMemory(1);
        async.elapse(const Duration(seconds: 1));
        expect(commands(), ['dvk playback_stop'], reason: "nothing keyed: a refused memory's stop alone");
        expect(refused, 1, reason: 'a computer message stops rather than playing to a radio that is not keyed');
        expect(sink.voices.last, isNull, reason: 'a memory refused is no memory playing');

        sliceB.feed('S40000001|interlock state=TRANSMITTING\n');
        expect(sink.txReports, [false], reason: "the radio is on the air for Radio A's slice");

        sliceB.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.175000 tx=0\n');
        expect(sliceB.cannotTransmit, isNull, reason: 'the slice opened is keyable again');
        sliceA.teardown();
        sliceB.teardown();
        async.flushTimers();
      });
    });

    // Split on the radio: the flag on the TX slice is the operator's, and
    // moved, the call goes out on the DX's own frequency.
    test('keying with the transmit flag on a slice no session reads leaves it there', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=0\n');
        session.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=14.079000 tx=1\n');
        sink.sent.clear();
        session.setPtt(true);
        session.setPtt(false);
        session.sendCw('cq');
        expect(commands().take(3), ['xmit 1', 'xmit 0', 'cwx send "CQ"']);
        session.teardown();
        async.flushTimers();
      });
    });

    test("a CW message while the other radio's slice holds the transmit flag takes it first", () {
      fakeAsync((async) {
        final sliceA = onRadio(_FakeSink(), 0);
        final sliceB = onRadio(sink, 1);
        sliceB.startUpdates();
        sliceB.feed('S5AC2F980|slice 0 in_use=1 RF_frequency=14.074000 tx=1\n');
        sliceB.feed('S5AC2F980|slice 1 in_use=1 RF_frequency=7.123000 tx=0\n');
        sink.sent.clear();
        sliceB.sendCw('cq');
        expect(commands().take(2), ['slice set 1 tx=1', 'cwx send "CQ"']);
        sliceA.teardown();
        sliceB.teardown();
        async.flushTimers();
      });
    });

    test('teardown unkeys a radio the app keyed, before unsubscribing', () {
      // Closing the API connection does not unkey a Flex: a teardown that
      // forgets the unkey leaves the transmitter on the air with nothing
      // left to turn it off.
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.setPtt(true);
        sink.sent.clear();
        session.teardown();
        expect(commands().first, 'xmit 0');
        async.flushTimers();
      });
    });

    // With dax=0 a Flex transmits its mic input and drops the DAX audio: a
    // recording played into DAX goes out as the speech processor's hiss.
    test("with the computer's audio, DAX goes on for the message and back off after", () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit freq=14.175000 dax=0 mic_selection=MIC\n');
        sink.sent.clear();
        expect(session.switchesToComputerAudio, isTrue);
        session.setPttWithComputerAudio(true);
        session.setPttWithComputerAudio(false);
        expect(commands(), ['transmit set dax=1', 'xmit 1', 'xmit 0', 'transmit set dax=0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // Sent while the radio is still unkeying, `transmit set dax=0` is
    // answered with success and not applied: a FLEX-6600 left DAX on after
    // every message that way, and the operator's mic dead after it.
    test('DAX goes back off only once the radio reports it is back to receive', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        sink.sent.clear();
        session.setPttWithComputerAudio(false);
        expect(commands(), ['xmit 0'], reason: 'not while the radio is unkeying');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=UNKEY_REQUESTED\n');
        expect(commands(), ['xmit 0']);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), ['xmit 0', 'transmit set dax=0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // A sequence or the next F-key keys again before the radio has reported
    // the last message's unkey: the restore waiting on that READY must not
    // fire under the new message, which would then go out as mic hiss.
    test('keyed again before the radio is back to receive, DAX stays on until the last message ends', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S40000001|transmit dax=1\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        session.setPttWithComputerAudio(true);
        sink.sent.clear();
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), isNot(contains('transmit set dax=0')), reason: 'the second message is keyed');

        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), contains('transmit set dax=0'), reason: 'and back off after it');
        session.teardown();
        async.flushTimers();
      });
    });

    // The next message keyed in the moment between a restore going out and
    // the radio's `dax=0` coming back — M1 straight after a manual over. On
    // the stale `dax=1` it sends none of its own, the restore lands, and the
    // message goes out on the mic.
    test('a message keyed while a restore is on its way turns DAX on again', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S40000001|transmit dax=1\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands().last, 'transmit set dax=0', reason: 'sanity: the restore is on its way');
        sink.sent.clear();
        session.setPttWithComputerAudio(true);
        expect(commands(), ['transmit set dax=1', 'xmit 1'], reason: 'sent after the restore, so it is what the radio ends on');
        session.teardown();
        async.flushTimers();
      });
    });

    // ['] straight after a message, or over a repeating one: the message's
    // restore waits for the radio to be receiving, the key keeps it from
    // being, and the operator's over goes out on DAX with the mic dead.
    test('a plain key straight after a message turns DAX off first', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S40000001|transmit dax=1\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        sink.sent.clear();
        session.setPtt(true);
        expect(commands(), ['transmit set dax=0', 'xmit 1']);
        // Sent while the radio was still unkeying the message, the restore
        // did not take: no `dax=0` comes back. Sent again while it unkeys or
        // keys, it would not take either.
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=UNKEY_REQUESTED\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=PTT_REQUESTED source=SW\n');
        expect(commands(), ['transmit set dax=0', 'xmit 1'], reason: 'not until the radio is on the air');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        expect(commands(), ['transmit set dax=0', 'xmit 1', 'transmit set dax=0'], reason: 'on the air, it takes');
        session.feed('S40000001|transmit dax=0\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPtt(false);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands().where((c) => c.startsWith('transmit set')), hasLength(2), reason: 'settled once the radio says so');
        session.teardown();
        async.flushTimers();
      });
    });

    // A key asserted again while held — an extension, a CAT client — would
    // send the restore each time and reset its tries, so a DAX that never
    // goes off would never be reported.
    test('a plain key asserted again while held sends the restore once', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S40000001|transmit dax=1\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        sink.sent.clear();
        session.setPtt(true);
        session.setPtt(true);
        expect(commands().where((c) => c == 'transmit set dax=0'), hasLength(1));
        session.teardown();
        async.flushTimers();
      });
    });

    // A digital-mode program keying through the CAT server runs on the DAX
    // the operator turned on: a plain key owes nothing back, and turns
    // nothing off.
    test('a plain key with no message behind it leaves DAX as it is', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=1\n');
        sink.sent.clear();
        session.setPtt(true);
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPtt(false);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), ['xmit 1', 'xmit 0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // Escape during the lead: the radio has not yet said it keyed, and the
    // last thing it said was "receiving". Sent then, the restore lands while
    // the radio is keying and is not applied — DAX on, the mic dead after.
    test('an unkey before the radio says it keyed still waits for it to come back to receive', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        session.setPttWithComputerAudio(true);
        sink.sent.clear();
        session.setPttWithComputerAudio(false);
        expect(commands(), ['xmit 0'], reason: 'the radio is about to key, whatever it last said');
        // A restatement of the old state (a subscription refresh) is not the
        // radio coming back from this key.
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), ['xmit 0']);
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=PTT_REQUESTED source=SW\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=UNKEY_REQUESTED\n');
        expect(commands(), ['xmit 0']);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), ['xmit 0', 'transmit set dax=0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // A key the radio never took is never followed by a receive report: the
    // restore must not wait for one forever.
    test('with no word from the radio after the unkey, DAX goes back off a moment later', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('$_sliceStatusLine\n');
        session.feed('S40000001|transmit dax=0\n');
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        session.setPttWithComputerAudio(true);
        sink.sent.clear();
        session.setPttWithComputerAudio(false);
        async.elapse(const Duration(seconds: 3));
        expect(commands(), ['xmit 0', 'transmit set dax=0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // The radio answers a restore with success and may still not apply it:
    // its own report is what says it took.
    test('a restore the radio reports did not take is sent again, a few times, then reported', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        session.feed('S40000001|transmit dax=1\n');
        session.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        session.setPttWithComputerAudio(false);
        session.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        sink.sent.clear();
        for (var i = 0; i < 5; i++) {
          session.feed('S40000001|transmit dax=1\n');
        }
        expect(commands().where((c) => c == 'transmit set dax=0'), hasLength(2), reason: 'three in all, the first before');
        expect(sink.diagnostics.last, contains('DAX left on'));

        sink.sent.clear();
        session.feed('S40000001|transmit dax=1\n');
        expect(commands(), isEmpty, reason: 'given up on, once reported');
        session.teardown();
        async.flushTimers();
      });
    });

    // The link dropping mid-message takes the session that owed the restore
    // with it: the next session to the same radio settles it, or DAX stays on
    // and the operator's mic dead for good.
    test('a DAX owed when the link dropped is put back by the next session, once the radio is receiving', () {
      fakeAsync((async) {
        final first = FlexRadioSession(sink, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null);
        first.feed('${_handshakeLines.join('\n')}\n');
        first.feed('S40000001|transmit dax=0\n');
        first.setPttWithComputerAudio(true);
        first.feed('S40000001|transmit dax=1\n');
        first.feed('S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW\n');
        first.teardown();

        sink.sent.clear();
        final next = FlexRadioSession(sink, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null);
        next.feed('${_handshakeLines.join('\n')}\n');
        next.feed('S40000001|transmit dax=1\n');
        expect(commands(), isNot(contains('transmit set dax=0')), reason: 'not before the radio is known to be receiving');
        next.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), contains('transmit set dax=0'));
        next.feed('S40000001|transmit dax=0\n');

        sink.sent.clear();
        final after = FlexRadioSession(sink, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null);
        after.feed('${_handshakeLines.join('\n')}\n');
        after.feed('S40000001|transmit dax=1\n');
        after.feed('S0|interlock tx_client_handle=0x00000000 state=READY\n');
        expect(commands(), isNot(contains('transmit set dax=0')), reason: "settled: DAX on now is the operator's");
        next.teardown();
        after.teardown();
        async.flushTimers();
      });
    });

    // Two connections to one radio, each with a slice of its own (two
    // stations' slices), are two switches on one transmitter. The connection
    // that never keyed reading the other's DAX as one left by a closed
    // session turns it off before the radio has keyed, and the message goes
    // out as mic hiss.
    group('two connections to one radio', () {
      List<String> sentBy(_FakeSink by) => [for (final line in by.sent) line.substring(line.indexOf('|') + 1).trim()];
      FlexRadioSession open(_FakeSink by, int slice) {
        final rig = FlexRadioSession(by, slice: slice, meterHost: 'flex.test', openMeterSocket: (host, onData, onError) async => null);
        rig.feed('${_handshakeLines.join('\n')}\n');
        rig.feed('S40000001|transmit dax=0\n');
        return rig;
      }

      void feedBoth(List<FlexRadioSession> rigs, String line) {
        for (final rig in rigs) {
          rig.feed('$line\n');
        }
      }

      test("the slice that did not key leaves the other's DAX alone", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = open(sink, 0), b = open(sinkB, 1);
          sink.sent.clear();
          sinkB.sent.clear();
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=READY');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          expect(sentBy(sinkB), isEmpty);
          a.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          expect(sentBy(sinkB), isEmpty);
          expect(sentBy(sink).where((c) => c.startsWith('transmit set')), [
            'transmit set dax=1',
            'transmit set dax=0',
          ], reason: 'the slice that turned it on puts it back');
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      test("the other slice keying before the restore takes it over, so DAX stays on for its message", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = open(sink, 0), b = open(sinkB, 1);
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          a.setPttWithComputerAudio(false);
          sink.sent.clear();
          sinkB.sent.clear();
          b.setPttWithComputerAudio(true);
          expect(sentBy(sinkB), contains('transmit set dax=1'), reason: "A's restore may already be on its way");
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          async.elapse(const Duration(seconds: 3));
          expect(sentBy(sink), isNot(contains('transmit set dax=0')), reason: "B's message holds the key; A's restore is no longer A's");
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          b.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          expect(sentBy(sinkB), contains('transmit set dax=0'));
          expect(sentBy(sink), isNot(contains('transmit set dax=0')));
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The restore that the other slice took over is never seen to take by
      // the slice that sent it. Its tries kept, an SO2R run trading messages
      // between the slices runs out of them on its fourth message, and DAX
      // is left on, the operator's mic dead.
      test('restores taken over between the slices never run out of tries', () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final rigs = [open(sink, 0), open(sinkB, 1)], sinks = [sink, sinkB];
          for (var i = 0; i < 7; i++) {
            final rig = rigs[i % 2], by = sinks[i % 2];
            rig.setPttWithComputerAudio(true);
            feedBoth(rigs, 'S40000001|transmit dax=0');
            feedBoth(rigs, 'S40000001|transmit dax=1');
            feedBoth(rigs, 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
            rig.setPttWithComputerAudio(false);
            by.sent.clear();
            feedBoth(rigs, 'S0|interlock tx_client_handle=0x00000000 state=READY');
            expect(sentBy(by), contains('transmit set dax=0'), reason: 'message ${i + 1}');
          }
          for (final rig in rigs) {
            rig.teardown();
          }
          async.flushTimers();
        });
      });

      // SO2R's ['] on the other radio straight after a message: one
      // transmitter, so the message's DAX is this key's to turn off.
      test("a plain key on the other slice turns off the DAX this slice's message left on", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = open(sink, 0), b = open(sinkB, 1);
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          a.setPttWithComputerAudio(false);
          sink.sent.clear();
          sinkB.sent.clear();
          b.setPtt(true);
          expect(sentBy(sinkB).take(2), ['transmit set dax=0', 'xmit 1']);
          feedBoth([a, b], 'S40000001|transmit dax=0');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          b.setPtt(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          async.elapse(const Duration(seconds: 3));
          expect(sentBy(sink), isEmpty, reason: "A's restore went with the debt");
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // A restore taken over by the other slice is never seen to settle by
      // the slice that sent it. Trusted as still on its way, it has that
      // slice's next message claim the DAX the operator turned on since —
      // and turn it off after, under their digital-mode program.
      test("a restore the other slice took over does not make the operator's DAX this slice's", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = open(sink, 0), b = open(sinkB, 1);
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          a.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          expect(sentBy(sink).last, 'transmit set dax=0', reason: "sanity: A's restore is on its way");
          b.setPtt(true);
          feedBoth([a, b], 'S40000001|transmit dax=0');
          b.setPtt(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          // The operator turns DAX on for a digital mode.
          feedBoth([a, b], 'S40000001|transmit dax=1');
          sink.sent.clear();
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          a.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          async.elapse(const Duration(seconds: 3));
          expect(sentBy(sink).where((c) => c.startsWith('transmit set')), isEmpty, reason: "DAX on is the operator's");
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });

      // The two slices' commands go out on two connections, in no order
      // between them: A's restore can land after B's `dax=1`.
      test("the other slice's restore landing under this slice's message is undone", () {
        fakeAsync((async) {
          final sinkB = _FakeSink();
          final a = open(sink, 0), b = open(sinkB, 1);
          a.setPttWithComputerAudio(true);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          a.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          expect(sentBy(sink), contains('transmit set dax=0'));
          b.setPttWithComputerAudio(true);
          sinkB.sent.clear();
          feedBoth([a, b], 'S40000001|transmit dax=0');
          expect(sentBy(sinkB), ['transmit set dax=1']);
          feedBoth([a, b], 'S40000001|transmit dax=1');
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x05FAA816 state=TRANSMITTING source=SW');
          b.setPttWithComputerAudio(false);
          feedBoth([a, b], 'S0|interlock tx_client_handle=0x00000000 state=READY');
          expect(sentBy(sinkB), contains('transmit set dax=0'), reason: 'still owed back off after the message');
          a.teardown();
          b.teardown();
          async.flushTimers();
        });
      });
    });

    // The operator who runs DAX for digital modes and voice alike would have
    // it turned off under them by every message.
    test('DAX already on is left on', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=1\n');
        sink.sent.clear();
        session.setPttWithComputerAudio(true);
        session.setPttWithComputerAudio(false);
        expect(commands(), ['xmit 1', 'xmit 0']);
        session.teardown();
        async.flushTimers();
      });
    });

    // DAX put back before the unkey would put the idle mic on the air for
    // the moment between them.
    test('teardown mid-message unkeys first, then puts DAX back', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S40000001|transmit dax=0\n');
        session.setPttWithComputerAudio(true);
        sink.sent.clear();
        session.teardown();
        expect(commands().take(2), ['xmit 0', 'transmit set dax=0']);
        async.flushTimers();
      });
    });

    // The recording goes to the radio on the socket its meters arrive on —
    // the one `client udpport` registered, which a dax_tx stream needs.
    test('a recording played to the radio goes out as DAX packets on the meter socket, and goes with it', () {
      fakeAsync((async) {
        final socket = _FakeMeterSocket();
        session = FlexRadioSession(sink, meterHost: '10.0.0.5', openMeterSocket: (host, onData, onError) async => socket);
        expect(session.openTransmitAudio((path, {required rate, required channels}) => Float32List(0)), isNull, reason: 'no socket yet');
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        async.flushMicrotasks();
        final output = session.openTransmitAudio((path, {required rate, required channels}) => Float32List(rate * channels))!;
        final create = sink.sent.lastWhere((line) => line.trim().endsWith('stream create type=dax_tx'));
        session.feed('R${create.substring(1, create.indexOf('|'))}|0|84000002\n');
        output.play('/v/1.wav');
        expect(commands().last, 'stream set 0x84000002 tx=1');
        async.elapse(const Duration(milliseconds: 50));
        // The one-byte datagrams are the stream keepalive's (FlexStreamKeepalive).
        final dax = [
          for (final (port, data) in socket.sent)
            if (data.length > 1) port,
        ];
        expect(dax, isNotEmpty);
        expect(dax.every((port) => port == 4991), isTrue);
        var gone = false;
        output.gone.then((_) => gone = true);
        session.stopUpdates();
        async.flushMicrotasks();
        expect(gone, isTrue, reason: 'its socket is closed');
        session.teardown();
        async.flushTimers();
      });
    });

    test('teardown sends no xmit on a radio the app never keyed', () {
      // An unkey from a session that never keyed would cut off the operator
      // transmitting from SmartSDR or a footswitch.
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.teardown();
        expect(commands().where((c) => c.startsWith('xmit')), isEmpty);
        async.flushTimers();
      });
    });
  });

  group('the voice keyer (DVK)', () {
    List<String> commands() => [for (final line in sink.sent) line.substring(line.indexOf('|') + 1).trim()];

    void connect() {
      session.feed('${_handshakeLines.join('\n')}\n');
      session.startUpdates();
      session.feed('${_dvkStatusLines.join('\n')}\n');
      sink.sent.clear();
    }

    test('subscribes to the keyer and the licence with the rest, and lets go of both', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        expect(commands(), containsAll(['sub dvk all', 'sub license all']));
        session.stopUpdates();
        expect(commands(), containsAll(['unsub dvk all', 'unsub license all']));
        async.flushTimers();
      });
    });

    test("reports the radio's names and lengths, the first eight, with its default names as none", () {
      session.feed('${_dvkStatusLines.join('\n')}\n');
      final slots = sink.memoryLists.last;
      expect(slots, hasLength(maxVoiceMemories), reason: 'one per function key; slot 12 has no key to play it');
      // "Recording 1" is only what SmartSDR calls a slot nobody named: shown,
      // it would push the key ("M1") out of the strip with a word that says
      // nothing about the audio.
      expect(slots[0], const VoiceMemory(memory: 1, durationMs: 2165));
      expect(slots[2], const VoiceMemory(memory: 3, name: '59-NY-TU', durationMs: 2165));
      expect(slots[3], const VoiceMemory(memory: 4, name: 'KI2D', durationMs: 1925));
      expect(slots[4], const VoiceMemory(memory: 5), reason: 'a slot the radio has not described is empty, not missing');
    });

    test('a name with spaces in it is read whole', () {
      session.feed('S7C1A8533|dvk added id=2 name="CQ POTA K-1234" duration=3100\n');
      expect(sink.memoryLists.last[1], const VoiceMemory(memory: 2, name: 'CQ POTA K-1234', durationMs: 3100));
    });

    test('a refresh that changes nothing reports nothing', () {
      // The keyer is re-asked every second while a memory plays; reporting
      // each answer would rebuild every keying surface once a second.
      session.feed('${_dvkStatusLines.join('\n')}\n');
      final before = sink.memoryLists.length;
      session.feed('${_dvkStatusLines.join('\n')}\n');
      expect(sink.memoryLists, hasLength(before));
    });

    test('a deleted slot is reported empty', () {
      session.feed('${_dvkStatusLines.join('\n')}\n');
      session.feed('S7C1A8533|dvk deleted id=3\n');
      expect(sink.memoryLists.last[2], const VoiceMemory(memory: 3));
    });

    test('plays with playback_start, and the radio saying idle is the end', () {
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        expect(commands(), ['dvk playback_start id=3']);
        expect(sink.voices, [const VoiceActivity(memory: 3)]);
        session.feed('S7C1A8533|dvk status=playback id=3\n');
        async.elapse(const Duration(seconds: 2));
        session.feed('S7C1A8533|dvk status=idle\n');
        expect(sink.voices.last, isNull);
        expect(sink.voices.whereType<VoiceActivity>().where((a) => a.doubtful), isEmpty, reason: 'a play the radio confirmed is not doubted at its end');
        session.teardown();
        async.flushTimers();
      });
    });

    test('asks the radio nothing while it plays: the status is pushed', () {
      // The API reference publishes every DVK state change to every
      // subscribed client, the radio's own end of a play included; a poll
      // would cost thirteen lines a second for nothing.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        sink.sent.clear();
        async.elapse(const Duration(seconds: 2));
        expect(commands(), isEmpty);
        session.teardown();
        async.flushTimers();
      });
    });

    test('another slot, or another client previewing, is not this play going on', () {
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        session.feed('S7C1A8533|dvk status=playback id=3\n');
        async.elapse(const Duration(seconds: 1));
        session.feed('S7C1A8533|dvk status=preview id=4\n');
        expect(sink.voices.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('a refused start is doubted at once, then stopped and cleared', () {
      // An error answer arrives in milliseconds — before the tracker would
      // believe a poll's "not going" — and is the only word a radio without
      // the licence, or with an empty slot, ever gives.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(5);
        session.feed('R${seqOf('dvk playback_start id=5')}|50000016|\n');
        expect(sink.voices.last, const VoiceActivity(memory: 5, doubtful: true));
        expect(sink.diagnostics.last, contains('0x50000016'));
        async.elapse(voiceDoubtLinger);
        expect(commands(), contains('dvk playback_stop'));
        expect(sink.voices.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('an accepted start is not doubted by its reply', () {
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        session.feed('R${seqOf('dvk playback_start id=3')}|0|\n');
        expect(sink.voices, [const VoiceActivity(memory: 3)]);
        session.teardown();
        async.flushTimers();
      });
    });

    test("a play the radio never ends is stopped just past the slot's own length", () {
      // The radio said how long slot 3 runs, so fifteen seconds of
      // "playing" for a two-second memory would be a guess beaten by a fact.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        // Kept "going" by every poll, so only the ceiling can end it.
        void playing() => session.feed('S7C1A8533|dvk status=playback id=3\n');
        playing();
        async.elapse(const Duration(milliseconds: 2165 + 2900));
        playing();
        expect(sink.voices.last, isNotNull);
        async.elapse(const Duration(milliseconds: 200));
        expect(commands(), contains('dvk playback_stop'));
        expect(sink.voices.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('records with rec_start and stops with a bare rec_stop', () {
      fakeAsync((async) {
        connect();
        expect(session.canRecordVoice, isTrue);
        session.recordVoiceMemory(2);
        expect(commands(), ['dvk rec_start id=2']);
        expect(sink.voices.last, const VoiceActivity(memory: 2, recording: true));
        sink.sent.clear();
        session.stopVoice();
        expect(commands(), ['dvk rec_stop'], reason: 'the radio pushes the new length itself');
        expect(sink.voices.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('a memory pressed while another plays stops the one on the air first', () {
      // Once the tracker follows M4, nothing would stop M1 — it would
      // transmit to its end behind a strip showing M4 — and the API
      // reference warns that an operation started over another can leave
      // the keyer inconsistent.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(1);
        sink.sent.clear();
        session.playVoiceMemory(4);
        expect(commands(), ['dvk playback_stop', 'dvk playback_start id=4']);
        session.teardown();
        async.flushTimers();
      });
    });

    test('a refusal of an earlier start does not doubt a later play of the same memory', () {
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(1);
        final first = seqOf('dvk playback_start id=1');
        session.playVoiceMemory(1);
        session.feed('R${seqOf('dvk playback_start id=1')}|0|\n');
        session.feed('R$first|50000016|\n');
        expect(sink.voices.last, const VoiceActivity(memory: 1), reason: 'the play the radio accepted is the one on the air');
        session.teardown();
        async.flushTimers();
      });
    });

    test('a refused rename asks the radio again, so the slot does not keep a name it never took', () {
      fakeAsync((async) {
        connect();
        session.renameVoiceMemory(3, 'CQ contest');
        final rename = seqOf('dvk set_name');
        sink.sent.clear();
        session.feed('R$rename|50000016|\n');
        expect(commands(), ['sub dvk all']);
        expect(sink.diagnostics.last, contains('rename memory 3'));
        session.teardown();
        async.flushTimers();
      });
    });

    test('a stop names no slot: there is one keyer, doing one thing', () {
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(4);
        sink.sent.clear();
        session.stopVoice();
        expect(commands(), ['dvk playback_stop']);
        session.teardown();
        async.flushTimers();
      });
    });

    test('renames on the radio, as the radio will hold the name, an empty one back to its default', () {
      fakeAsync((async) {
        connect();
        session.renameVoiceMemory(3, 'Say "hi"  |  there');
        // No `"` or `|`, which the API forbids; runs of spaces collapse as
        // the radio collapses them, so what shows is what it will hold.
        expect(commands(), ['dvk set_name id=3 name="Say hi there"']);
        expect(
          sink.memoryLists.last[2],
          const VoiceMemory(memory: 3, name: 'Say hi there', durationMs: 2165),
          reason: 'shown at once, not after the round trip',
        );
        sink.sent.clear();
        session.renameVoiceMemory(3, 'x' * 70);
        expect(commands().single, 'dvk set_name id=3 name="${'x' * 61}"', reason: 'the radio takes 61 characters inside the quotes');
        sink.sent.clear();
        session.renameVoiceMemory(3, '  ');
        expect(commands().single, 'dvk set_name id=3 name="Recording 3"');
        expect(sink.memoryLists.last[2].name, '');
        session.teardown();
        async.flushTimers();
      });
    });

    test('the radio pushing a slot back renamed updates it', () {
      // The bare `id=` form, pushed after a rename, a recording or a clear.
      session.feed('${_dvkStatusLines.join('\n')}\n');
      session.feed('S5A3C2B1F|dvk id=3 name="CQ Contest" duration=4210\n');
      expect(sink.memoryLists.last[2], const VoiceMemory(memory: 3, name: 'CQ Contest', durationMs: 4210));
    });

    test('an empty slot is refused here, never sent', () {
      // Per the API reference a play of an empty slot answers 0 and can
      // leave the radio keyed.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(2);
        expect(commands().where((c) => c.startsWith('dvk playback_start')), isEmpty);
        expect(sink.voices.last, const VoiceActivity(memory: 2, doubtful: true));
        async.elapse(voiceDoubtLinger);
        expect(sink.voices.last, isNull);
        session.teardown();
        async.flushTimers();
      });
    });

    test('an unlicensed answer to any dvk command turns the keyer off', () {
      // The API reference's own word for an unlicensed radio — the status
      // line's enabled= says nothing about the licence.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        session.feed('R${seqOf('dvk playback_start id=3')}|50004001|\n');
        expect(session.voiceMemoryCount, 0);
        expect(sink.memoryLists.last, isEmpty);
        expect(sink.voices.last, const VoiceActivity(memory: 3, doubtful: true));
        session.teardown();
        async.flushTimers();
      });
    });

    test('a status saying disabled, or enabled=0, holds no memories until it says otherwise', () {
      session.feed('${_dvkStatusLines.join('\n')}\n');
      session.feed('S7C1A8533|dvk status=disabled enabled=1\n');
      expect(session.voiceMemoryCount, 0);
      session.feed('S7C1A8533|dvk status=idle enabled=0\n');
      expect(session.voiceMemoryCount, 0);
      session.feed('S7C1A8533|dvk status=idle enabled=1\n');
      expect(session.voiceMemoryCount, maxVoiceMemories);
      expect(sink.memoryLists.last, hasLength(maxVoiceMemories));
    });

    test('a licence value that is neither 0 nor 1 says nothing', () {
      session.feed('S53C4018F|license feature name=DIGITAL_VOICE_KEYER enabled=maybe reason=PLUS\n');
      expect(session.voiceMemoryCount, maxVoiceMemories);
    });

    test('a keyer the licence turns off holds no memories, and says so the moment it is told', () {
      // A FLEX without SmartSDR+ is a radio with no voice keyer: its keys
      // disabled and F1-F8 free, like any other radio without one — not
      // eight live keys whose every press the radio refuses.
      fakeAsync((async) {
        connect();
        expect(session.voiceMemoryCount, maxVoiceMemories, reason: 'nothing said about the licence yet: offered');
        // As captured, but for the flag.
        session.feed('S53C4018F|license feature name=DIGITAL_VOICE_KEYER enabled=0 reason=PLUS\n');
        expect(session.voiceMemoryCount, 0);
        expect(sink.memoryLists.last, isEmpty, reason: 'the report is what makes the surfaces read the new count');
        expect(sink.problems.whereType<String>(), isEmpty, reason: 'a radio without the licence is not a radio with a problem');
        session.feed('S53C4018F|license feature name=DIGITAL_VOICE_KEYER enabled=1 reason=PLUS\n');
        expect(session.voiceMemoryCount, maxVoiceMemories);
        expect(sink.memoryLists.last[2].name, '59-NY-TU', reason: 'the slots come back with the licence');
        session.teardown();
        async.flushTimers();
      });
    });

    test('an unlicensed answer before the slots still holds none', () {
      fakeAsync((async) {
        session.feed('${_handshakeLines.join('\n')}\n');
        session.startUpdates();
        session.feed('S53C4018F|license feature name=DIGITAL_VOICE_KEYER enabled=0 reason=PLUS\n');
        session.feed('${_dvkStatusLines.join('\n')}\n');
        expect(sink.memoryLists.last, isEmpty);
        session.teardown();
        async.flushTimers();
      });
    });

    test('other licence features say nothing about the keyer', () {
      session.feed('S53C4018F|license feature name=ALPHA enabled=0 reason=LICENSE_FILE\n');
      expect(session.voiceMemoryCount, maxVoiceMemories);
    });

    test('teardown stops a memory on the air', () {
      // A memory transmits, and nothing else will stop it once this client
      // has gone.
      fakeAsync((async) {
        connect();
        session.playVoiceMemory(3);
        sink.sent.clear();
        session.teardown();
        expect(commands().first, 'dvk playback_stop');
        expect(sink.voices.last, isNull);
        async.flushTimers();
      });
    });

    test('the driver offers a memory per function key, before any connection', () {
      expect(const FlexRadioDriver().voiceMemoryCountWith(const {}), maxVoiceMemories);
    });
  });

  group('a raw command', () {
    test('takes the next sequence number, so the driver\'s next command does not reuse it', () {
      // Sent to the socket as given, `C1|…` would collide with whatever the
      // driver numbers next, and the driver would take the extension's answer
      // for its own.
      fakeAsync((async) {
        final answers = <String>[];
        expect(session.sendRaw(utf8.encode('slice set 0 nr=1\n'), onAnswer: (r) => answers.add(utf8.decode(r))), 1);
        session.setFrequency(14200);
        expect(sink.sent.first, 'C1|slice set 0 nr=1\n');
        expect(sink.sent[1], startsWith('C2|slice tune 0 '));

        session.feed('S0|slice 0 nr=1\n');
        session.feed('R2|0|\n');
        expect(answers, isEmpty, reason: 'neither a status push nor another command\'s answer is its answer');
        session.feed('R1|50000015|Invalid slice\n');
        expect(answers, ['R1|50000015|Invalid slice\n']);

        session.teardown();
        async.flushTimers();
      });
    });

    test('of several lines numbers each one, and each is answered by its own R line', () {
      // Numbered as one, the second line would reach the radio with no
      // `C<seq>|` at all — not a command it takes.
      final answers = <String>[];
      expect(session.sendRaw(utf8.encode('slice set 0 nr=1\r\n\nslice set 0 nb=1\n'), onAnswer: (r) => answers.add(utf8.decode(r))), 2);
      expect(sink.sent, ['C1|slice set 0 nr=1\n', 'C2|slice set 0 nb=1\n'], reason: 'blank lines are no command');
      session.feed('R1|0|\n');
      session.feed('R2|0|\n');
      expect(answers, ['R1|0|\n', 'R2|0|\n']);
    });

    test('with no command in it is not sent', () {
      expect(() => session.sendRaw(utf8.encode(' \n ')), throwsFormatException);
      expect(sink.sent, isEmpty);
    });
  });
}
