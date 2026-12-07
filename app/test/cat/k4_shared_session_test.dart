// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/k4_remote_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/k4_shared_session.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart';
import 'package:ham2k_logger/services/cat/transports/k4_remote_connection.dart' show K4AudioNotSent;

class _Sink implements EquipmentSink, SpectrumSink, PassbandSink {
  final readings = <VfoReading>[];
  final frames = <SpectrumFrame>[];
  final settings = <SpectrumSettings>[];
  final passbands = <Passband?>[];
  final meters = <RadioMeter, num>{};
  final powers = <num>[];
  final transmitting = <bool>[];
  final channels = <List<EquipmentChannel>>[];
  final problems = <String?>[];
  final spectrumProblems = <String?>[];
  final diagnostics = <String?>[];
  int alive = 0;
  void Function()? onReading;
  @override
  void send(List<int> bytes) => fail('receiver facade must send through its physical owner');
  @override
  void report(VfoReading reading) {
    readings.add(reading);
    onReading?.call();
  }

  @override
  void reportPower(num watts) => powers.add(watts);
  @override
  void reportTransmitting(bool value) => transmitting.add(value);
  @override
  void reportMeter(RadioMeter meter, num value) => meters[meter] = value;
  @override
  void reportPassband(Passband? value) => passbands.add(value);
  @override
  void reportSpectrum(SpectrumFrame frame) => frames.add(frame);
  @override
  void reportSpectrumSettings(SpectrumSettings value) => settings.add(value);
  @override
  void reportSpectrumProblem(String? problem) => spectrumProblems.add(problem);
  @override
  void reportProblem(String? problem) => problems.add(problem);
  @override
  void reportAlive() => alive++;
  @override
  void reportKeyerSpeed(int wpm) {}
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}
  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);
  @override
  void reportChannels(List<EquipmentChannel> value) => channels.add(value);
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
}

class _AudioSink extends _Sink implements ReceiveAudioSink, TalkAudioSink, AudioProblemSink, RadioAudioLink, TalkAudioLink {
  _AudioSink(this.engine, {this.listen = false, this.talk = false});

  @override
  final AudioEngine engine;
  final bool listen, talk;
  late final ears = engine.addPulled();
  late final mic = engine.addPushed();
  final audioProblems = <String?>[];
  int opened = 0, closed = 0, released = 0;

  /// Why [hear] makes no route; null makes one.
  String? unheard;

  @override
  RadioAudioLink? get receiveAudio => listen ? this : null;

  @override
  bool get selectedForListening => listen;

  @override
  TalkAudioLink? get talkAudio => talk ? this : null;

  @override
  AudioRoute? hear(AudioEndpoint source, {required void Function(String reason) why}) {
    if (unheard case final reason?) {
      why(reason);
      return null;
    }
    return engine.connect(source, ears, start: Duration.zero);
  }

  @override
  TalkRoute speak(AudioEndpoint sink, {required void Function(String reason) why}) {
    opened++;
    final route = engine.connect(mic, sink, start: Duration.zero);
    return _TestTalkRoute(() {
      closed++;
      route.disconnect();
    });
  }

  @override
  void reportAudioProblem(String? message) => audioProblems.add(message);

  @override
  void releaseKey() => released++;
}

class _TestTalkRoute implements TalkRoute {
  _TestTalkRoute(this._close);
  final void Function() _close;

  @override
  void close() => _close();
}

class _AudioFixture {
  _AudioFixture({this.config = const {}});
  final Map<String, dynamic> config;
  final engine = AudioEngine();
  final sent = <String>[];
  final packets = <Uint8List>[];
  bool sendFails = false, _closed = false;
  int listens = 0, cancels = 0;

  /// What the connection holds unsent.
  int backlog = 0;
  late final audio = StreamController<K4RemoteAudioPacket>.broadcast(sync: true, onListen: () => listens++, onCancel: () => cancels++);
  late final owner = K4SharedSession(
    send: (bytes) => sent.add(ascii.decode(bytes)),
    pan: const Stream.empty(),
    config: config,
    audio: audio.stream,
    sendAudio: (packet) => sendFails ? throw const K4AudioNotSent('the connection is closed') : packets.add(packet),
    audioBacklog: () => backlog,
  );

  TalkPttSession attach(_Sink sink, String receiver) => (owner.attach(sink, receiver: receiver) as TalkPttSession)..startUpdates();

  void receive(String text) => owner.handleData(Uint8List.fromList(ascii.encode(text)));

  void receiveAudio({required int sequence, int left = 512, int right = -256}) {
    const frames = 720;
    final stereo = Int16List(frames * 2);
    for (var frame = 0; frame < frames; frame++) {
      stereo[frame * 2] = left;
      stereo[frame * 2 + 1] = right;
    }
    final bytes = encodeK4RemoteAudio(sequence: sequence, frames: frames, samples: stereo);
    final decoder = K4RemoteDecoder()..decodeAudio = true;
    audio.add(decoder.add(bytes).single as K4RemoteAudioPacket);
  }

  List<String> get controls => sent.join().split(';').where((command) => command.startsWith('EM') || command == 'TX' || command == 'RX').toList();

  void close() {
    if (_closed) return;
    _closed = true;
    owner.teardown();
    engine.close();
    unawaited(audio.close());
  }
}

class _Fixture {
  final Map<String, dynamic> config;
  _Fixture({this.config = const {}});
  final sent = <String>[];
  final mainSink = _Sink(), subSink = _Sink();
  int panListens = 0, panCancels = 0;
  late final pan = StreamController<K4RemotePanPacket>.broadcast(sync: true, onListen: () => panListens++, onCancel: () => panCancels++);
  late final owner = K4SharedSession(send: (bytes) => sent.add(ascii.decode(bytes)), pan: pan.stream, config: config);
  late final main = owner.attach(mainSink, receiver: 'main');
  late final sub = owner.attach(subSink, receiver: 'sub');
  void start() {
    main.startUpdates();
    sub.startUpdates();
  }

  void receive(String text) => owner.handleData(Uint8List.fromList(ascii.encode(text)));
  void ready() => receive(r'FA00014074000;FB00007045000;MD2;MD$3;DV0;SB1;BW0270;IS 1500;BW$0050;IS$ 0600;CW60;');
  void close() {
    owner.teardown();
    main.teardown();
    sub.teardown();
    unawaited(pan.close());
  }
}

// A synthetic remote PAN envelope exercises dispatch, not wire compatibility.
K4RemotePanPacket _packet(int receiver, int centerHz) {
  final payload = Uint8List(27 + 1024);
  payload.setRange(0, 5, [2, 1, 0, 0, receiver]);
  final metadata = ByteData.sublistView(payload);
  metadata.setUint16(5, 1024, Endian.little);
  metadata.setInt64(11, centerHz, Endian.little);
  metadata.setInt32(19, 48, Endian.little);
  metadata.setInt32(23, -1300, Endian.little);
  payload.fillRange(27, payload.length, 45);
  final wire = Uint8List(payload.length + 12);
  wire.setRange(0, 4, [0xfe, 0xfd, 0xfc, 0xfb]);
  ByteData.sublistView(wire).setUint32(4, payload.length, Endian.big);
  wire.setRange(8, 8 + payload.length, payload);
  wire.setRange(wire.length - 4, wire.length, [0xfb, 0xfc, 0xfd, 0xfe]);
  return K4RemoteDecoder().add(wire).single as K4RemotePanPacket;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => AppClock.followZoneClock = true);
  tearDown(() => AppClock.followZoneClock = false);

  test('receiver config uses existing channel identity only for secure K4', () {
    const remote = KenwoodDriver.k4(remote: true);
    expect(remote.channelKey, 'receiver');
    expect(remote.channelValues, ['main', 'sub']);
    expect((remote.receiveAudioChannels, remote.talkAudioChannels), (2, 1));
    for (final wired in [const KenwoodDriver.k4(), const KenwoodDriver.k4(lanSpectrum: true)]) {
      expect((wired.receiveAudioChannels, wired.talkAudioChannels), (0, 0));
    }
    expect(remote.describeChannel({}), remote.describeChannel({'receiver': 'main'}));
    // Which receiver an entry tracks is part of its id: never a field to edit.
    expect(remote.configElements().map((element) => element['key']), isNot(contains('receiver')));
    expect(const KenwoodDriver.k4(lanSpectrum: true).channelKey, isNull);
    expect(const KenwoodDriver.k4().channelValues, isEmpty);
  });

  group('live audio over the secure connection', () {
    test('without an audio pick CAT starts without touching audio', () {
      final f = _AudioFixture();
      addTearDown(f.close);
      final session = f.attach(_Sink(), 'main');
      expect(session.talksThroughHalo, isFalse);
      expect(f.listens, 0);
      expect(f.controls, isEmpty);
    });

    test('Main and Sub take their own mono channels from one stream and share EM until the last listener leaves', () {
      final f = _AudioFixture();
      addTearDown(f.close);
      final main = _AudioSink(f.engine, listen: true), sub = _AudioSink(f.engine, listen: true);
      final first = f.attach(main, 'main'), second = f.attach(sub, 'sub');
      expect(f.listens, 1);
      expect(f.controls, ['EM', 'EM1', 'EM']);
      f.receive(r'SB1;DV0;EM3;EM1;');
      f.receiveAudio(sequence: 0);
      expect(main.ears.pull(2400)[1200], closeTo(.5, .01));
      expect(sub.ears.pull(2400)[1200], closeTo(-.25, .01));
      first.stopUpdates();
      expect(f.cancels, 0);
      expect(f.controls, ['EM', 'EM1', 'EM']);
      f.receiveAudio(sequence: 1);
      expect(sub.ears.pull(2400)[1200], closeTo(-.25, .01));
      second.stopUpdates();
      expect(f.cancels, 1);
      expect(f.controls, ['EM', 'EM1', 'EM', 'EM3', 'EM']);
      f.receive('EM3;');
    });

    test("operator PTT shares the listeners' EM setting and a sibling cannot unkey it", () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final mic = _AudioSink(f.engine, talk: true);
        final main = f.attach(mic, 'main'), sub = f.attach(_AudioSink(f.engine, listen: true), 'sub');
        expect(main.setPttTalking(true), isTrue);
        expect(main.talksThroughHalo, isTrue);
        expect(f.controls, ['EM', 'EM1', 'EM']);
        async.elapse(const Duration(milliseconds: 180));
        expect(f.packets, isEmpty);
        f.receive('EM3;EM1;');
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(1));
        sub.setPttTalking(false);
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(2));
        main.setPttTalking(false);
        expect((mic.opened, mic.closed), (1, 1));
        expect(f.controls, ['EM', 'EM1', 'EM'], reason: 'tunnel audio, not a CAT TX, keys the microphone');
        async.elapse(const Duration(milliseconds: 180));
        expect(f.packets, hasLength(2));
        sub.stopUpdates();
        expect(f.controls, ['EM', 'EM1', 'EM'], reason: 'EM stays raw for the next over');
        async.elapse(const Duration(seconds: 10));
        expect(f.controls, ['EM', 'EM1', 'EM', 'EM3', 'EM']);
        f.close();
      });
    });

    test('release before EM replies cannot key later and still restores the original mode', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        session.setPttTalking(false);
        f.receive('EM3;EM1;');
        async.elapse(const Duration(seconds: 10));
        expect(f.controls, ['EM', 'EM1', 'EM', 'EM3', 'EM']);
        expect(f.packets, isEmpty);
        expect((sink.opened, sink.closed, sink.released), (1, 1, 0));
        f.close();
      });
    });

    test('a microphone waiting for EM owns the transmitter before its first packet', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final mic = f.attach(_AudioSink(f.engine, talk: true), 'main');
        final live = f.attach(_Sink(), 'sub') as LiveCwSession;
        f.receive(r'SB1;DV0;MD$3;');
        expect(mic.setPttTalking(true), isTrue);
        expect(f.packets, isEmpty);
        expect(live.sendLiveCwEdge(down: true, atMicros: 0), isFalse);
        expect(f.sent.join(), isNot(contains('KZ')));
        f.receive('EM3;EM1;');
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(1), reason: 'the paddle press did not take over the pending over');
      });
    });

    test('a live CW mark keeps the microphone from opening a route', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final micSink = _AudioSink(f.engine, talk: true);
        final mic = f.attach(micSink, 'main');
        final live = f.attach(_Sink(), 'sub') as LiveCwSession;
        f.receive(r'SB1;DV0;MD$3;');
        expect(live.sendLiveCwEdge(down: true, atMicros: 0), isTrue);
        expect(mic.setPttTalking(true), isFalse);
        expect(micSink.opened, 0);
        expect(live.sendLiveCwEdge(down: false, atMicros: 60000), isTrue);
        expect(f.sent.join(), contains('KZD0000;KZU0060;'));
      });
    });

    test('an EM check answered at the second asking keys the microphone', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        f.receive('EM3;');
        async.elapse(const Duration(seconds: 2));
        expect(f.controls, ['EM', 'EM1', 'EM', 'EM1', 'EM'], reason: 'one answer lost on a slow link is not the radio refusing');
        expect(sink.released, 0);
        f.receive('EM1;');
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(1));
        session.setPttTalking(false);
        f.close();
      });
    });

    test('late answers to an unanswered EM check are not taken as the radio refusing', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        async.elapse(const Duration(seconds: 2));
        // Asked again whole: a set and check alone would take the first
        // read's late EM3 as the check's answer, and the radio as refusing.
        expect(f.controls, ['EM', 'EM1', 'EM', 'EM', 'EM1', 'EM']);
        f.receive('EM3;EM1;');
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(1));
        f.receive('EM1;EM1;');
        session.setPttTalking(false);
        async.elapse(const Duration(seconds: 10));
        expect(f.controls.sublist(6), ['EM3', 'EM'], reason: 'the encoding before the switch, learned from the late answer');
        expect(sink.audioProblems, isNot(contains(t.settings.station.audioProblemTalkStream)));
      });
    });

    test('EM stays raw between overs, so the next one keys without a check holding its start back', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        f.receive('EM3;EM1;');
        async.elapse(const Duration(milliseconds: 60));
        session.setPttTalking(false);
        async.elapse(const Duration(seconds: 9));
        final sent = f.packets.length;
        expect(session.setPttTalking(true), isTrue);
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(sent + 1));
        session.setPttTalking(false);
        expect(f.controls, ['EM', 'EM1', 'EM']);
        async.elapse(const Duration(seconds: 10));
        expect(f.controls, ['EM', 'EM1', 'EM', 'EM3', 'EM'], reason: 'put back once the exchange is over');
      });
    });

    test('the microphone does not key over a tune HaLo has just started', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final mic = _AudioSink(f.engine, talk: true);
        final main = f.attach(mic, 'main'), sub = f.attach(_Sink(), 'sub');
        f.receive('SB1;AT1;TU0;TQ0;');
        (sub as AntennaTunerSession).startTune();
        expect(f.sent.join(), contains('TU3;'));
        // The secure link has yet to say the transmitter is taken.
        expect(main.setPttTalking(true), isFalse);
        async.elapse(const Duration(milliseconds: 300));
        expect(f.packets, isEmpty);
        expect(mic.diagnostics, contains('K4 microphone key refused: a tune is running'));
      });
    });

    test('a receiver whose route will not open says why', () {
      final f = _AudioFixture();
      addTearDown(f.close);
      final sink = _AudioSink(f.engine, listen: true)..unheard = "Can't listen here: the output Phones is not connected";
      f.attach(sink, 'main');
      expect(sink.audioProblems.last, "Can't listen here: the output Phones is not connected");
    });

    test('an EM check unanswered twice cancels live PTT without keying the radio, and says it went unanswered', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        f.receive('EM3;');
        async.elapse(const Duration(seconds: 4));
        expect(f.packets, isEmpty);
        expect((sink.closed, sink.released), (1, 1));
        expect(sink.audioProblems.last, t.settings.station.audioProblemTalkNotReady, reason: 'the radio refused nothing');
        f.close();
      });
    });

    test('listening whose EM check goes unanswered twice says so, not that the radio refused', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, listen: true);
        f.attach(sink, 'main');
        f.receive('SB1;EM3;');
        async.elapse(const Duration(seconds: 4));
        expect(sink.audioProblems.last, t.settings.station.audioProblemStreamUnanswered);
        f.close();
      });
    });

    test('EM moved off raw 16 after setup stops listening and says why', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, listen: true);
        f.attach(sink, 'main');
        f.receive('SB1;EM3;EM1;');
        f.receiveAudio(sequence: 0);
        expect(sink.ears.pull(2400)[1200], closeTo(.5, .01));
        f.receive('EM3;');
        expect(sink.audioProblems.last, t.settings.station.audioProblemStream, reason: 'what arrives now is no longer what HaLo decodes');
        expect(sink.diagnostics.whereType<String>(), contains(contains('EM3')));
        f.close();
      });
    });

    test('a closed connection stops listening without blaming the radio or sending EM into it', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, listen: true);
        f.attach(sink, 'main');
        f.receive('SB1;EM3;EM1;');
        final sent = f.controls.length;
        unawaited(f.audio.close());
        expect(sink.audioProblems.last, isNull, reason: 'the connection’s own state tells the operator');
        expect(f.controls, hasLength(sent), reason: 'the restore stays owed to the next session');
        f.close();
      });
    });

    test('a microphone packet the connection cannot send releases the key without blaming the audio engine', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final sink = _AudioSink(f.engine, talk: true);
        final session = f.attach(sink, 'main');
        expect(session.setPttTalking(true), isTrue);
        f.receive('EM3;EM1;');
        f.sendFails = true;
        async.elapse(const Duration(milliseconds: 60));
        expect(sink.released, 1);
        expect(sink.audioProblems, isNot(contains(t.settings.station.audioProblemEngine)));
        f.close();
      });
    });

    group('a keyed microphone', () {
      /// The microphone keyed on Main, its packets flowing.
      (_AudioFixture, _AudioSink, TalkPttSession, EquipmentSession) keyed(FakeAsync async) {
        final f = _AudioFixture(config: const {'voiceDialect': 'k4', 'voiceMemories': 8});
        addTearDown(f.close);
        final mic = _AudioSink(f.engine, talk: true);
        final main = f.attach(mic, 'main'), sub = f.attach(_Sink(), 'sub');
        expect(main.setPttTalking(true), isTrue);
        f.receive('SB1;EM3;EM1;');
        async.elapse(const Duration(milliseconds: 60));
        expect(f.packets, hasLength(1));
        return (f, mic, main, sub);
      }

      // Packets themselves key the K4: one more after any of these keeps
      // the radio on the air under another key.
      final preemptors = <String, void Function(EquipmentSession sub)>{
        'CW': (sub) => (sub as CwKeyerSession).sendCw('TEST'),
        'a voice memory played': (sub) => (sub as VoiceKeyerSession).playVoiceMemory(1),
        'a voice memory recorded': (sub) => (sub as VoiceKeyerSession).recordVoiceMemory(1),
        'a tune': (sub) => (sub as AntennaTunerSession).startTune(),
        'the other receiver’s key': (sub) => (sub as PttSession).setPtt(true),
        'the computer’s voice keyer': (sub) => (sub as NetworkTransmitAudioSession).setPttWithComputerAudio(true),
      };
      for (final MapEntry(key: what, value: preempt) in preemptors.entries) {
        test('stops at once for $what, and lets go of the operator’s key', () {
          fakeAsync((async) {
            final (f, mic, _, sub) = keyed(async);
            preempt(sub);
            async.elapse(const Duration(milliseconds: 300));
            expect(f.packets, hasLength(1));
            expect(mic.released, 1);
            f.close();
          });
        });
      }

      test('is read back once its packets have played, and unkeyed when the K4 held the key', () {
        fakeAsync((async) {
          final (f, mic, main, _) = keyed(async);
          main.setPttTalking(false);
          async.elapse(const Duration(milliseconds: 400));
          expect(f.sent.join(), isNot(contains('TQ;')), reason: 'read before the last packet has played, it still reads TQ1');
          async.elapse(const Duration(milliseconds: 100));
          expect(f.sent.last, 'TQ;');
          f.receive('TQ1;');
          expect(f.controls.last, 'RX');
          expect(mic.diagnostics, contains('the K4 stayed on the air after the microphone stopped: sending RX'));
        });
      });

      test('leaves a K4 that came off the air alone, and a key someone in HaLo took since', () {
        fakeAsync((async) {
          var (f, _, main, sub) = keyed(async);
          main.setPttTalking(false);
          async.elapse(const Duration(milliseconds: 500));
          f.receive('TQ0;');
          expect(f.controls, isNot(contains('RX')));

          (f, _, main, sub) = keyed(async);
          main.setPttTalking(false);
          async.elapse(const Duration(milliseconds: 500));
          (sub as PttSession).setPtt(true);
          f.receive('TQ1;');
          expect(f.controls.where((command) => command == 'RX'), isEmpty, reason: 'the transmitter is HaLo PTT\'s now');
        });
      });

      test('the delayed microphone unkey check leaves a live CW mark on the air', () {
        fakeAsync((async) {
          final (f, _, main, sub) = keyed(async);
          final live = sub as LiveCwSession;
          f.receive(r'DV0;MD$3;');
          main.setPttTalking(false);
          async.elapse(const Duration(milliseconds: 500));
          expect(f.sent.last, 'TQ;');
          expect(live.sendLiveCwEdge(down: true, atMicros: 560000), isTrue);
          f.receive('TQ1;');
          expect(f.controls, isNot(contains('RX')), reason: 'the delayed TX report may now describe live CW');
          expect(live.sendLiveCwEdge(down: false, atMicros: 620000), isTrue);
        });
      });

      test('unkeys the K4 when the connection tears down mid-over, as nothing reads it back after', () {
        fakeAsync((async) {
          final (f, _, _, _) = keyed(async);
          f.owner.teardown();
          expect(f.controls, contains('RX'));
        });
      });

      test('stops at once when its receiver stops updates or the connection tears down', () {
        fakeAsync((async) {
          var (f, _, main, _) = keyed(async);
          main.stopUpdates();
          async.elapse(const Duration(milliseconds: 300));
          expect(f.packets, hasLength(1));
          f.close();
          (f, _, _, _) = keyed(async);
          f.owner.teardown();
          async.elapse(const Duration(milliseconds: 300));
          expect(f.packets, hasLength(1));
          f.close();
        });
      });
    });

    test('a key from outside HaLo while the EM check is out cancels the microphone before it keys', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final mic = _AudioSink(f.engine, talk: true);
        final main = f.attach(mic, 'main');
        expect(main.setPttTalking(true), isTrue);
        f.receive('TX;');
        f.receive('EM3;EM1;');
        async.elapse(const Duration(milliseconds: 300));
        expect(f.packets, isEmpty);
        expect(mic.released, 1);
        f.close();
      });
    });

    test('the microphone takes over as soon as HaLo lets go of a key, but not from the radio’s own', () {
      fakeAsync((async) {
        final f = _AudioFixture();
        addTearDown(f.close);
        final mic = _AudioSink(f.engine, talk: true);
        final main = f.attach(mic, 'main'), sub = f.attach(_Sink(), 'sub') as PttSession;
        sub.setPtt(true);
        f.receive('TQ1;');
        sub.setPtt(false);
        expect(main.setPttTalking(true), isTrue, reason: 'AI4 never reports HaLo’s own unkey; the TQ answer is a round trip away');
        main.setPttTalking(false);
        f.receive('TQ0;TX;');
        expect(main.setPttTalking(true), isFalse, reason: 'a foot switch or another client holds the transmitter');
        expect(mic.diagnostics, contains('K4 microphone key refused: the radio is already transmitting'));
        f.close();
      });
    });
  });

  test('one startup and physical parser serve both receivers without idle polling', () {
    fakeAsync((async) {
      final f = _Fixture()..start();
      expect(f.sent.where((text) => text == 'RDY;'), hasLength(1));
      expect(f.sent.where((text) => text == 'K40;K31;'), hasLength(1));
      f.receive('FA00014');
      f.receive(r'074000;FB00007045000;MD2;MD$3;DV0;SB1;PONG;');
      expect(f.mainSink.readings.last, const VfoReading(freqKHz: 14074, mode: 'USB'));
      expect(f.subSink.readings.last, const VfoReading(freqKHz: 7045, mode: 'CW'));
      expect((f.mainSink.alive, f.subSink.alive), (1, 1));
      f.main.handleData(Uint8List.fromList(ascii.encode('FA00099999999;')));
      expect(f.mainSink.readings.last.freqKHz, 14074, reason: 'lease proof bytes must not parse CAT a second time');
      final before = f.sent.length;
      async.elapse(const Duration(minutes: 1));
      expect(f.sent, hasLength(before));
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('band-pick readback reads the logical receiver without changing its settings', () {
    final f = _Fixture()..start();
    addTearDown(f.close);
    f.ready();
    f.sent.clear();
    (f.sub as ReadBackSession).readBack();
    expect(f.sent, [r'FB;MD$;DT$;']);
    f.sent.clear();
    (f.main as ReadBackSession).readBack();
    expect(f.sent, [r'FA;FB;MD;MD$;DT;DT$;BW;BW$;IS;IS$;']);
    f.receive('DV1;');
    f.sent.clear();
    (f.sub as ReadBackSession).readBack();
    expect(f.sent, [r'FA;FB;MD;MD$;DT;DT$;BW;BW$;IS;IS$;'], reason: 'diversity binds Sub to the Main tuning state');
    f.receive('SB0;');
    f.sent.clear();
    (f.sub as ReadBackSession).readBack();
    expect(f.sent, isEmpty, reason: 'readback never enables a disabled Sub');
  });

  test('Sub uses its own DATA mode, filter, meter and CAT targets', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    expect(f.mainSink.passbands.last, const Passband(150, 2850));
    expect(f.subSink.passbands.last, const Passband(-250, 250));
    f.receive(r'SMH-073;SMH$-085;');
    expect(f.mainSink.meters[RadioMeter.signalDbm], -73);
    expect(f.subSink.meters[RadioMeter.signalDbm], -85);
    f.sent.clear();
    (f.sub as TransceiverSession).setFrequency(10136);
    expect(f.sent.join(), contains(r'BN$04;FB00010136000;'));
    expect(f.sent.join(), isNot(contains('FA')));
    f.sent.clear();
    (f.sub as TransceiverSession).setMode('FT8');
    expect(f.sent.first, r'MD$6;DT$0;');
    expect(f.sent.join(), isNot(contains('MD6;')));
    f.receive(r'MD$6;');
    expect(f.subSink.readings.last.mode, isNull, reason: 'a previous DT must not name a newly selected DATA mode');
    f.receive(r'DT$0;');
    expect(f.subSink.readings.last.mode, 'DATA-USB');
    f.receive(r'MD$9;DT$2;');
    expect(f.subSink.readings.last.mode, 'RTTY-R');
    expect(f.mainSink.readings.last.mode, 'USB');
    f.receive(r'MD$1;BW$0270;IS$ 1500;');
    expect(f.subSink.passbands.last, const Passband(-2850, -150));
    f.sent.clear();
    (f.sub as PassbandSession).setPassband(const Passband(-2400, -100));
    expect(f.sent.single, r'BW$0230;BW$;IS$;');
  });

  test('SB3 enables Sub independently of diversity and invalid replies preserve it', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    f.receive('SB0;');
    expect(f.subSink.channels.last.last.inUse, isFalse);
    f.receive('SB3;');
    expect(f.subSink.channels.last.last.inUse, isTrue);
    expect(f.subSink.problems.last, isNull);
    expect(f.subSink.readings.last, const VfoReading(freqKHz: 7045, mode: 'CW'));
    f.sent.clear();
    (f.sub as ReadBackSession).readBack();
    expect(f.sent, [r'FB;MD$;DT$;']);
    f.receive(r'SB2;SB4;SB30;SB$0;');
    expect(f.subSink.channels.last.last.inUse, isTrue);
    f.receive('SB1;SB0;');
    expect(f.subSink.channels.last.last.inUse, isFalse);
  });

  test('diversity binds Sub RX to A without touching B split register', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    f.receive('DV1;');
    expect(f.subSink.readings.last, const VfoReading(freqKHz: 14074, mode: 'USB'));
    // Legacy IF is an operating/TX snapshot: it cannot replace either RX.
    f.receive('IF00007045000     +000000 0011001001 ;');
    expect(f.mainSink.readings.last.freqKHz, 14074);
    expect(f.subSink.readings.last.freqKHz, 14074);
    f.sent.clear();
    (f.sub as TransceiverSession).setFrequency(14250);
    (f.sub as TransceiverSession).setMode('CW');
    expect(f.sent.join(), contains('FA00014250000;'));
    expect(f.sent.join(), contains('MD3;'));
    expect(f.sent.join(), isNot(matches(r'FB\d')));
    expect(f.sent.join(), isNot(matches(r'MD\$\d')));
    expect(f.sent.join(), contains(r'MD$;'), reason: 'coupled B settings still need readback under AI4');
    expect(f.sent.join(), isNot(contains('FT')));
    f.receive('DV0;');
    expect(f.subSink.readings.last.freqKHz, 7045, reason: 'B remains the independent VFO when diversity ends');
    expect(f.subSink.readings.last.mode, isNull, reason: 'the pre-diversity B mode is no longer evidence');
    f.receive(r'MD$2;');
    expect(f.subSink.readings.last.mode, 'USB');
    f.receive('SB0;');
    expect(f.subSink.problems.last, isNotNull);
    expect(f.mainSink.problems.last, isNull);
    expect(f.sent.join(), isNot(contains('SB1;')), reason: 'adding Sub never turns it on behind the operator');
    f.sent.clear();
    (f.sub as TransceiverSession).setFrequency(7100);
    (f.sub as TransceiverSession).setMode('LSB');
    expect(f.sent, isEmpty, reason: 'a direct caller cannot tune an inactive receiver behind the disabled panel');
  });

  test('unknown diversity cannot authorize a write to the split holding register', () {
    final f = _Fixture()..start();
    addTearDown(f.close);
    f.sent.clear();
    (f.sub as TransceiverSession).setFrequency(7100);
    expect(f.sent, ['DV;']);
  });

  test('one PAN subscription retains independent displays and survives sibling teardown', () {
    fakeAsync((async) {
      final f = _Fixture()
        ..start()
        ..ready();
      final main = f.main as SpectrumSession, sub = f.sub as SpectrumSession;
      main.startSpectrum();
      sub.startSpectrum();
      expect(f.sent, containsAllInOrder(['#REF;', r'#REF$;']));
      expect(f.panListens, 1);
      main.setSpectrum(const SpectrumRequest(spanHz: 2500, refLevelDb: 5));
      sub.setSpectrum(const SpectrumRequest(spanHz: 10000, refLevelDb: -4));
      f.receive(r'#REF-115;#REF$-104;');
      f.pan.add(_packet(0, 14045000));
      f.pan.add(_packet(1, 7045000));
      expect(f.mainSink.frames, hasLength(1));
      expect(f.subSink.frames, hasLength(1));
      expect(f.mainSink.frames.single.highHz, lessThan(14074000), reason: 'PAN center is independent of the RX dial');
      expect(f.subSink.settings.last.refLevelDb, -4);
      expect(f.mainSink.frames.single.floorDb, -120);
      expect(f.subSink.frames.single.floorDb, -100);
      f.main.teardown();
      expect(f.panCancels, 0);
      f.receive(r'#REF$-110;');
      f.pan.add(_packet(1, 7046000));
      expect(f.subSink.frames, hasLength(2));
      expect(f.subSink.frames.last.floorDb, -106);
      sub.stopSpectrum();
      async.flushMicrotasks();
      expect(f.panCancels, 1);
      sub.startSpectrum();
      expect(f.subSink.settings.last.refLevelDb, -4, reason: 'display settings belong to the logical receiver');
      expect(f.panListens, 2);
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('an unreadable reference from either receiver is reported once to both panes', () {
    fakeAsync((async) {
      final f = _Fixture()
        ..start()
        ..ready();
      Iterable<String?> notes(_Sink sink) => sink.diagnostics.where((note) => note?.contains('#REF') ?? false);
      f.receive(r'#REF-115;#REF$-104;');
      expect(notes(f.mainSink), isEmpty);
      f.receive(r'#REF$-0104;#REF-0115;');
      expect(notes(f.mainSink), [r'K4 #REF reply not understood: "$-0104"'], reason: 'every 3 s read would repeat the note');
      expect(notes(f.subSink), notes(f.mainSink));
      f.close();
      async.flushMicrotasks();
    });
  });

  test('a terminated PAN source stays unavailable without retrying or stopping CAT', () {
    fakeAsync((async) {
      final f = _Fixture()
        ..start()
        ..ready();
      final main = f.main as SpectrumSession, sub = f.sub as SpectrumSession;
      main.startSpectrum();
      sub.startSpectrum();
      unawaited(f.pan.close());
      async.flushMicrotasks();
      expect(f.mainSink.spectrumProblems.last, t.settings.station.spectrumK4RemoteUnavailable);
      expect(f.subSink.spectrumProblems.last, t.settings.station.spectrumK4RemoteUnavailable);
      main.stopSpectrum();
      main.startSpectrum();
      expect(f.mainSink.spectrumProblems.last, t.settings.station.spectrumK4RemoteUnavailable);
      expect(f.panListens, 1, reason: 'a terminal source requires a replacement connection, not another subscription');
      f.sent.clear();
      async.elapse(const Duration(seconds: 20));
      expect(f.sent, isEmpty, reason: 'spectrum does not create a CAT or reconnection loop');
      f.receive('FA00014075000;');
      expect(f.mainSink.readings.last.freqKHz, 14075);
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('secure hardware span fitting uses the CAT command for each receiver', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    final main = f.main as SpectrumSession, sub = f.sub as SpectrumSession;
    main.startSpectrum();
    sub.startSpectrum();
    f.pan.add(_packet(0, 14045000));
    f.pan.add(_packet(1, 7045000));
    f.sent.clear();

    expect(main.setSpectrum(const SpectrumRequest(hardwareWidthHz: 50000)), isTrue);
    expect(sub.setSpectrum(const SpectrumRequest(hardwareWidthHz: 100000)), isTrue);
    expect(f.sent, ['#SPN40000;', r'#SPN$100000;']);
    expect(f.mainSink.settings.last.spanHz, 24000);
    expect(f.subSink.settings.last.spanHz, 24000);
    sub.stopSpectrum();
    expect(sub.setSpectrum(const SpectrumRequest(hardwareWidthHz: 200000)), isFalse);
    expect(f.sent, hasLength(2));
  });

  test('global TX state is shared but a sibling cannot release another facade PTT', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    f.receive('PC050H;TQ1;');
    expect(f.mainSink.powers.last, 50);
    expect(f.subSink.powers.last, 50);
    expect(f.subSink.transmitting.last, isTrue);
    (f.sub as PttSession).setPtt(true);
    f.sent.clear();
    (f.main as PttSession).setPtt(false);
    expect(f.sent, isEmpty, reason: 'only the facade that asserted PTT may release it');
    f.main.teardown();
    expect(f.sent, isEmpty);
    f.sub.teardown();
    expect(f.sent, ['RX;', 'TQ;'], reason: 'disconnecting the PTT owner still unkeys before its lease closes');
    f.owner.teardown();
    expect(f.sent.where((command) => command == 'RX;'), hasLength(1));
  });

  test('late receiver attaches replay physical state and reentrant detach stops callbacks', () {
    final f = _Fixture()
      ..start()
      ..ready();
    addTearDown(f.close);
    f.receive('PC050H;');
    final lateSink = _Sink();
    final lateSession = f.owner.attach(lateSink, receiver: 'sub');
    lateSession.startUpdates();
    expect(lateSink.powers, [50]);
    expect(lateSink.readings.last.freqKHz, 7045);
    lateSink.onReading = lateSession.teardown;
    final filters = lateSink.passbands.length;
    f.receive('FB00007046000;');
    expect(lateSink.passbands, hasLength(filters));
    f.receive('FB00007047000;');
    expect(lateSink.readings.last.freqKHz, 7046);
    expect(f.subSink.readings.last.freqKHz, 7047);
  });

  test('CW and voice stop with their initiating receiver, not an unrelated sibling', () {
    fakeAsync((async) {
      final cw = _Fixture(config: const {'cwDialect': 'elecraft'})
        ..start()
        ..ready();
      (cw.sub as CwKeyerSession).sendCw('CQ CQ CQ DE N0DEV N0DEV K');
      cw.sent.clear();
      cw.main.teardown();
      expect(cw.sent, isEmpty);
      expect((cw.sub as CwKeyerSession).cwSending, isTrue);
      cw.sub.teardown();
      expect(cw.sent, ['KY @;']);
      expect((cw.sub as CwKeyerSession).cwSending, isFalse);
      async.elapse(const Duration(minutes: 1));
      expect(cw.sent, ['KY @;'], reason: 'no later chunk may outlive the node that supplied the message');
      cw.close();

      final voice = _Fixture(config: const {'voiceDialect': 'k4', 'voiceMemories': 8})
        ..start()
        ..ready();
      (voice.sub as VoiceKeyerSession).playVoiceMemory(1);
      voice.sent.clear();
      voice.main.teardown();
      expect(voice.sent, isEmpty);
      voice.sub.teardown();
      expect(voice.sent, ['DA0;']);
      voice.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('live CW sends captured gaps and marks through one physical owner', () {
    fakeAsync((async) {
      final f = _Fixture()
        ..start()
        ..ready();
      final main = f.main as LiveCwSession;
      final sub = f.sub as LiveCwSession;
      f.sent.clear();
      expect(sub.sendLiveCwEdge(down: true, atMicros: 1000000), isTrue);
      expect(sub.sendLiveCwEdge(down: true, atMicros: 1000100), isFalse);
      expect(main.sendLiveCwEdge(down: false, atMicros: 1060000), isFalse);
      expect(sub.sendLiveCwEdge(down: false, atMicros: 999000), isFalse);
      main.stopLiveCw();
      expect(sub.sendLiveCwEdge(down: false, atMicros: 1060000), isTrue);
      expect(sub.sendLiveCwEdge(down: true, atMicros: 1120000), isTrue);
      expect(sub.sendLiveCwEdge(down: false, atMicros: 1300000), isTrue);
      expect(f.sent, ['KZD0000;', 'KZU0060;', 'KZD0060;', 'KZU0180;'], reason: 'radio playout follows the captured dit and dah, even when delivered together');
      sub.stopLiveCw();
      expect(f.sent.last, 'RX;', reason: 'the completed dah may still be buffered on the radio');
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('live CW releases a missing key-up and stays released through detach', () {
    fakeAsync((async) {
      final f = _Fixture()..start();
      final live = f.sub as LiveCwSession;
      f.sent.clear();
      expect(live.sendLiveCwEdge(down: true, atMicros: 0), isTrue);
      async.elapse(const Duration(milliseconds: 2399));
      expect(f.sent, ['KZD0000;']);
      async.elapse(const Duration(milliseconds: 1));
      expect(f.sent, ['KZD0000;', 'KZU0000;RX;']);
      expect(live.sendLiveCwEdge(down: false, atMicros: 2400000), isFalse, reason: 'a release after abort cannot go back into the radio buffer');
      expect(live.sendLiveCwEdge(down: true, atMicros: 2500000), isTrue);
      f.main.teardown();
      expect(f.sent.last, 'KZD0000;', reason: 'the other receiver does not release a live mark');
      f.sub.teardown();
      expect(f.sent.last, 'KZU0000;RX;', reason: 'the paddle owner releases before its lease closes');
      expect(live.sendLiveCwEdge(down: true, atMicros: 3000000), isFalse);
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('keying a competing PTT ends live CW before starting transmit', () {
    fakeAsync((async) {
      final f = _Fixture()..start();
      final live = f.sub as LiveCwSession;
      f.sent.clear();
      expect(live.sendLiveCwEdge(down: true, atMicros: 0), isTrue);
      (f.main as PttSession).setPtt(true);
      expect(f.sent.take(3), ['KZD0000;', 'KZU0000;RX;', 'TX;']);
      expect(live.sendLiveCwEdge(down: false, atMicros: 60000), isFalse);
      expect(live.sendLiveCwEdge(down: true, atMicros: 120000), isFalse, reason: 'live CW cannot key over HaLo’s active CAT PTT');
      f.close();
      async.flushMicrotasks();
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('a tune awaiting radio confirmation already holds the transmitter against live CW', () {
    fakeAsync((async) {
      final f = _Fixture()..start();
      addTearDown(f.close);
      f.receive('MD3;SB1;AT1;TU0;TQ0;');
      (f.sub as AntennaTunerSession).startTune();
      expect(f.sent.join(), contains('TU3;'));
      expect((f.main as LiveCwSession).sendLiveCwEdge(down: true, atMicros: 0), isFalse);
      expect(f.sent.join(), isNot(contains('KZ')));
    });
  });
}
