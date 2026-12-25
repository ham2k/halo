// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's modems (docs/design/modems.md § The app): a watch on a radio
// reads its receive audio through the engine, follows that audio as it goes
// and comes back, and places each stream on the radio's dial; a skimmer
// reads a range of its IQ. The Signals pane's spots put the stations a
// watch hears calling CQ on the board; the modems themselves put nothing.

import 'dart:async';
import 'dart:io' show sleep;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment_brands.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/spectrum.dart' show IqListener;
import 'package:ham2k_logger/services/extensions/modem_host_calls.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/error_reporting_fakes.dart';
import '../support/fake_secure_storage.dart';
import '../support/ft4_on_air.dart';
import '../support/wait_for.dart';

class _Cat extends Fake with ChangeNotifier implements CatService {
  /// The radio's Data answer: never answered, as a station that predates the question, until a
  /// test answers it.
  bool? data;

  @override
  bool? dataAnswer(String uuid) => data;

  VfoReading vfo = const VfoReading(freqKHz: 14070, mode: 'USB');

  @override
  EquipmentState stateFor(String uuid) => EquipmentState(status: EquipmentStatus.connected, vfo: vfo);

  @override
  EquipmentNode? nodeFor(String uuid) => null;

  /// Whether the radio, set A's, reports itself on the air.
  bool transmitting = false;

  /// Whether set A's keyer keys, and its last timed flip: which way, and
  /// since when. Setting [keying] alone is a flip nothing timed.
  bool keying = false;
  ({bool on, Stopwatch since})? keyerFlip;

  /// Flips set A's keyer, timed now, telling no listener: what a watch
  /// learns of it is what its own looks find.
  void key(bool on) {
    keying = on;
    keyerFlip = (on: on, since: Stopwatch()..start());
  }

  @override
  bool isRadio1(String uuid) => true;

  @override
  ({bool rig, bool keyer, ({bool on, Duration ago})? keyerChange}) onAirParts(String radio) => (
    rig: transmitting,
    keyer: keying,
    keyerChange: switch (keyerFlip) {
      final flip? => (on: flip.on, ago: flip.since.elapsed),
      null => null,
    },
  );

  void changed() => notifyListeners();
}

const _morse = {
  'A': '.-',
  'B': '-...',
  'C': '-.-.',
  'Q': '--.-',
  'D': '-..',
  'E': '.',
  'T': '-',
  'S': '...',
  'N': '-.',
  'K': '-.-',
  '0': '-----',
  '1': '.----',
  'V': '...-',
};

/// [text] as CW at [hz], 20 WPM, half a second of silence each side.
Float32List _cw(String text, {double hz = 700}) {
  const rate = AudioEngine.rate;
  final keyed = _keyed(text, rate);
  return Float32List.fromList([for (var i = 0; i < keyed.length; i++) 0.3 * keyed[i] * math.sin(2 * math.pi * hz * i / rate)]);
}

/// Each of [stations], [text] as CW at `offsetHz` from the centre of IQ at
/// [rate], 20 WPM, on a little noise, interleaved I and Q: as an SDR gives
/// a band.
Float32List _cwIq(List<({String text, double offsetHz})> stations, {int rate = 48000}) {
  final keyed = [for (final s in stations) _keyed(s.text, rate)];
  final frames = keyed.fold(0, (most, k) => math.max(most, k.length)) + rate;
  final noise = math.Random(7);
  final out = Float32List(2 * frames);
  for (var i = 0; i < frames; i++) {
    var re = 0.01 * (noise.nextDouble() - 0.5), im = 0.01 * (noise.nextDouble() - 0.5);
    for (var n = 0; n < stations.length; n++) {
      if (i >= keyed[n].length) continue;
      final phase = 2 * math.pi * stations[n].offsetHz * i / rate;
      re += 0.3 * keyed[n][i] * math.cos(phase);
      im += 0.3 * keyed[n][i] * math.sin(phase);
    }
    out[2 * i] = re;
    out[2 * i + 1] = im;
  }
  return out;
}

/// [text]'s keying at [rate], 20 WPM: 1 while the key is down, with 5 ms
/// edges, and half a second of silence each side.
Float32List _keyed(String text, int rate) {
  final dot = (1.2 / 20 * rate).round();
  final keying = <(bool, int)>[(false, 8)];
  for (final word in text.split(' ')) {
    for (final char in word.split('')) {
      for (final element in _morse[char]!.split('')) {
        keying
          ..add((true, element == '.' ? 1 : 3))
          ..add((false, 1));
      }
      keying.add((false, 2));
    }
    keying.add((false, 4));
  }
  keying.add((false, 8));
  final out = Float32List(keying.fold(0, (sum, k) => sum + k.$2) * dot);
  var at = 0;
  for (final (on, dots) in keying) {
    for (var i = 0; on && i < dots * dot; i++) {
      // 5 ms edges: a hard-keyed tone splatters across the band.
      out[at + i] = math.min(1.0, math.min(i, dots * dot - i) / (0.005 * rate));
    }
    at += dots * dot;
  }
  return out;
}

/// The station's IQ, as a test gives it: from [node], heard or not.
class _Iq extends RadioIq {
  _Iq(super.cat);

  String node = 'a';
  bool hearing = false;
  final listeners = <String, IqListener>{};

  @override
  String nodeFor(String radio) => node;

  @override
  void Function() listen(String node, IqListener listener) {
    listeners[node] = listener;
    return () => listeners.remove(node);
  }

  @override
  bool hears(String node) => hearing;

  /// [iq] to whoever listens, in 10 ms blocks, about five times real time.
  Future<void> play(Float32List iq, {int rate = 48000, int centerHz = 7030000}) async {
    for (var at = 0; at < iq.length; at += 960) {
      for (final listener in listeners.values.toList()) {
        listener(Float32List.sublistView(iq, at, math.min(at + 960, iq.length)), rate, centerHz);
      }
      if (at % 9600 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }
}

/// An engine whose IQ modem refuses every block, as one whose ring could not
/// grow does.
class _RefusingEngine implements AudioEngine {
  final modem = _RefusingModem();

  @override
  Modem openIqModem(String kind) => modem;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RefusingModem implements Modem {
  var writes = 0;
  final _events = StreamController<ModemEvent>.broadcast();

  @override
  bool isClosed = false;

  @override
  Stream<ModemEvent> get events => _events.stream;

  @override
  void set(String key, double value) {}

  @override
  bool hint(Iterable<String> words) => true;

  @override
  void writeIq(Float32List samples, {required int rate, required double centerHz}) {
    writes++;
    throw StateError('halo_audio: no memory to hold IQ at $rate a second');
  }

  @override
  void close() {
    isClosed = true;
    unawaited(_events.close());
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// [text], letters and spaces alone, as RTTY at 45.45 baud with its mark at [mark]
/// and its space 170 Hz below it, as an upper sideband hears it, or above it
/// as a lower one and a radio in RTTY do: a quarter second of mark first,
/// half a second of silence each side.
Float32List _rtty(String text, {double mark = 2125, bool upper = true}) {
  const rate = AudioEngine.rate, bit = rate / 45.45;
  const letters = ' E A SIU DRJNFCKTZLWHYPQOBG MXV';
  final keying = <(bool, double)>[(true, 0.25 * rate)];
  for (final code in [31, for (final c in text.split('')) c == ' ' ? 4 : letters.indexOf(c)]) {
    keying.add((false, bit));
    for (var b = 0; b < 5; b++) {
      keying.add(((code >> b) & 1 == 1, bit));
    }
    keying.add((true, 1.5 * bit));
  }
  final silence = rate ~/ 2;
  final out = Float32List(2 * silence + keying.fold(0.0, (sum, k) => sum + k.$2).round());
  var phase = 0.0, at = 0.0;
  for (final (isMark, length) in keying) {
    final step = 2 * math.pi * (isMark ? mark : (upper ? mark - 170 : mark + 170)) / rate;
    for (var i = at.round(); i < (at + length).round(); i++) {
      out[silence + i] = 0.3 * math.sin(phase);
      phase += step;
    }
    at += length;
  }
  return out;
}

/// Pushes [signal] in 10 ms packets at about five times real time: the tap
/// holds seconds, not a whole recording.
Future<void> _play(AudioEndpoint source, Float32List signal) async {
  for (var at = 0; at < signal.length && !source.isClosed; at += 480) {
    source.push(Float32List.sublistView(signal, at, math.min(at + 480, signal.length)));
    if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

/// [signal] pushed no faster than it would arrive from a radio: the time
/// the modem stamps on a word is when its frames reached the engine.
Future<void> _playLive(AudioEndpoint source, Float32List signal) async {
  final clock = Stopwatch()..start();
  var at = 0;
  while (at < signal.length && !source.isClosed) {
    final due = math.min(signal.length, clock.elapsedMicroseconds * AudioEngine.rate ~/ 1000000);
    if (due > at) source.push(Float32List.sublistView(signal, at, due));
    at = math.max(at, due);
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  // The stream's frequency is what a log or a spot takes from it: a sideband
  // read the wrong way round puts the station 2 × its pitch off.
  test('a stream sits above the dial on an upper sideband and below it on a lower one', () {
    expect(rfHzFor(14070, 'USB', 700), 14070700);
    expect(rfHzFor(14070, 'DATA-USB', 700), 14070700);
    expect(rfHzFor(7030, 'LSB', 700), 7029300);
    expect(rfHzFor(7030, 'DATA-LSB', 700), 7029300);
    // In CW the dial is where the radio hears its own pitch, which the app
    // does not know: a guess would be wrong by the pitch.
    expect(rfHzFor(14030, 'CW', 700), isNull);
    expect(rfHzFor(null, 'USB', 700), isNull);
  });

  // In RTTY the dial shows the mark's frequency, heard at 2125 Hz; a tone
  // higher is lower on the air in RTTY, as on a lower sideband, and higher
  // in RTTY-R. Yaesu, Hamlib, flrig and HRD name the two RTTY-LSB and
  // RTTY-USB: a mode read by one spelling alone reads every other radio as
  // CW, its tones the wrong way round.
  test('an RTTY stream sits on the dial at its mark, and off it as far as its tone is from 2125 Hz', () {
    for (final (lower, upper) in [('RTTY', 'RTTY-R'), ('RTTY-LSB', 'RTTY-USB')]) {
      expect(rfHzFor(14080, lower, 2125), 14080000, reason: lower);
      expect(rfHzFor(14080, lower, 2225), 14079900, reason: lower);
      expect(rfHzFor(14080, upper, 2225), 14080100, reason: upper);
      expect(rttyReversedIn(lower), isFalse, reason: lower);
      expect(rttyReversedIn(upper), isTrue, reason: upper);
    }
    expect(rttyReversedIn('USB'), isTrue);
    expect(rttyReversedIn('LSB'), isFalse);
  });

  // An Elecraft hears the mark at its PITCH, 915 Hz from the factory: read
  // at 2125 Hz it hears no station in its passband, and places one 1210 Hz
  // off its dial.
  test('an Elecraft\'s RTTY sits at its 915 Hz mark, every other make\'s at 2125 Hz', () {
    expect(rttyMarkHzOf(elecraftBrand), 915);
    expect(rttyMarkHzOf('Icom'), kRttyMarkHz);
    expect(rttyMarkHzOf(null), kRttyMarkHz);
    expect(rfHzFor(14080, 'RTTY', 915, markHz: 915), 14080000);
    expect(rfHzFor(14080, 'RTTY', 1015, markHz: 915), 14079900);
  });

  test('a radio in RTTY or a data mode is read as RTTY, and in any other as CW', () {
    for (final mode in ['RTTY', 'RTTY-R', 'RTTY-LSB', 'RTTY-USB', 'DATA-USB', 'DATA-LSB']) {
      expect(decoderKindFor(mode), DecoderKind.rtty, reason: mode);
    }
    for (final mode in ['CW', 'CW-R', 'USB', 'LSB', 'FM', null]) {
      expect(decoderKindFor(mode), DecoderKind.cw, reason: mode);
    }
  });

  // Radios put FT8, FT4 and RTTY all in DATA-USB, or in USB: read by the
  // mode alone, an FT8 calling frequency reads as RTTY and decodes nothing.
  test('a radio on an FT8 or FT4 frequency in a data mode or USB is read as FT8 or FT4, and anywhere else as before', () {
    for (final mode in ['USB', 'DATA-USB', 'DATA-LSB']) {
      expect(decoderKindFor(mode, dialKHz: 14074), DecoderKind.ft8, reason: mode);
      expect(decoderKindFor(mode, dialKHz: 7074), DecoderKind.ft8, reason: mode);
      expect(decoderKindFor(mode, dialKHz: 14080), DecoderKind.ft4, reason: mode);
    }
    expect(decoderKindFor('DATA-USB', dialKHz: 14090), DecoderKind.rtty);
    expect(decoderKindFor('USB', dialKHz: 14250), DecoderKind.cw);
    // In CW or RTTY the operator is reading CW or RTTY, wherever the dial is.
    expect(decoderKindFor('CW', dialKHz: 14074), DecoderKind.cw);
    expect(decoderKindFor('RTTY', dialKHz: 14080), DecoderKind.rtty);
  });

  // Only a station's own CQ is a spot: one answering a CQ names the caller
  // first, and spotting that would put the wrong station on the board.
  test('a CQ names the station calling, and its grid when it gives one', () {
    expect(cqOf('CQ K1ABC FN42'), (call: 'K1ABC', grid: 'FN42'));
    expect(cqOf('CQ K1ABC'), (call: 'K1ABC', grid: null));
    expect(cqOf('CQ DX K1ABC FN42'), (call: 'K1ABC', grid: 'FN42'));
    expect(cqOf('CQ POTA PJ4/K1ABC'), (call: 'PJ4/K1ABC', grid: null));
    expect(cqOf('W9XYZ K1ABC FN42'), isNull);
    expect(cqOf('K1ABC W9XYZ -10'), isNull);
    expect(cqOf('CQ <...> FN42'), isNull);
    expect(cqOf('CQ <PJ4/K1ABC>'), isNull);
    expect(cqOf('CQ'), isNull);
  });

  // The operator sets the sensitivity once for a kind and it outlives the
  // app: a service that only held it would lose it at every launch, and one
  // keyed on the decoder alone would set the skimmers' with it.
  test("a kind's least SNR is kept in the settings, read at once, and apart from the skimmer's", () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance(), secureStorage: FakeSecureStorage());
    final modems = ModemService(cat: _Cat(), receiveAudio: (_) => null, settings: settings);
    final watch = modems.watch('a', DecoderKind.cw);
    addTearDown(watch.release);

    modems.setMinSnr('cw', 99);
    expect(watch.minSnr, kModemMinSnrRange.high, reason: 'clamped');
    modems.setMinSnr('cwSkimmer', 20);
    await settings.setSettingValue(SettingsService.radioGroup, 'unrelated', true);

    final relaunched = ModemService(cat: _Cat(), settings: settings);
    expect(relaunched.minSnr('cw'), kModemMinSnrRange.high);
    expect(relaunched.minSnr('cwSkimmer'), 20);
    expect(relaunched.minSnr('rtty'), isNull);

    relaunched.setMinSnr('cw', null);
    await settings.setSettingValue(SettingsService.radioGroup, 'unrelated', false);
    expect(
      ModemService(cat: _Cat(), settings: settings).minSnr('cw'),
      isNull,
      reason: "null is the decoder's own",
    );
  });

  // Kept in memory once read, a level that went back in the settings alone
  // would go on deafening the owner's decoders until the next launch.
  test('a least SNR put back in the settings reaches the decoders already open', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance(), secureStorage: FakeSecureStorage());
    final modems = ModemService(cat: _Cat(), receiveAudio: (_) => null, settings: settings);
    final watch = modems.watch('a', DecoderKind.cw);
    addTearDown(watch.release);
    modems.setMinSnr('cw', 12);
    await pumpEventQueue();
    final before = settings.prefs.getString('settings.radio')!;
    modems.setMinSnr('cw', 40);
    await pumpEventQueue();

    var told = 0;
    watch.addListener(() => told++);
    await settings.prefs.setString('settings.radio', before);
    await settings.reload();
    modems.reloadMinSnrs();
    expect(watch.minSnr, 12);
    expect(told, 1, reason: 'the pane goes on showing the old one');
  });

  group('a watch on a radio', () {
    late AudioEngine engine;
    late _Cat cat;
    late ModemService modems;
    AudioEndpoint? heard;

    setUp(() {
      engine = AudioEngine();
      cat = _Cat();
      heard = null;
      modems = ModemService(cat: cat, receiveAudio: (radio) => radio == 'a' && !(heard?.isClosed ?? true) ? heard : null);
    });
    tearDown(() => engine.close());

    test('says the audio is missing until the radio is heard, then reads it', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      expect(watch.problem, ModemProblem.noAudio);

      heard = engine.addPushed();
      cat.changed();
      expect(watch.problem, isNull);

      await _play(heard!, _cw('CQ DE N0DEV K'));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('N0DEV')));
      final stream = watch.streams.singleWhere((s) => s.text.contains('N0DEV'));
      expect(stream.audioHz, closeTo(700, 15));
      expect(stream.rfHz, closeTo(14070700, 15));

      // A retune moves the station with the dial, without a new event.
      cat
        ..vfo = const VfoReading(freqKHz: 14071, mode: 'USB')
        ..changed();
      expect(stream.rfHz, closeTo(14071700, 15));
    });

    // Left at its pitch when the dial moves, a stream hears nothing, and the
    // search opens another on its station: the operator's lane for it
    // starts over, its copy split between the two.
    test('moves a CW station it found with the dial, the way the sideband runs, and loses it past its range', () async {
      cat.vfo = const VfoReading(freqKHz: 14030, mode: 'CW');
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.changed();
      await _play(heard!, _cw('CQ DE N0DEV K', hz: 747));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('N0DEV')));
      final stream = watch.streams.singleWhere((s) => s.text.contains('N0DEV'));
      expect(stream.audioHz, closeTo(747, 15));

      // CW's sideband is the upper: the dial 100 Hz down puts the station
      // 100 Hz higher in the audio.
      cat
        ..vfo = const VfoReading(freqKHz: 14029.9, mode: 'CW')
        ..changed();
      await _play(heard!, Float32List(AudioEngine.rate ~/ 5));
      await waitFor('the station moved', () => (stream.audioHz - 847).abs() < 15);
      expect(watch.streams.map((s) => s.id), [stream.id]);

      cat
        ..vfo = const VfoReading(freqKHz: 14029.5, mode: 'CW')
        ..changed();
      await _play(heard!, Float32List(AudioEngine.rate ~/ 5));
      await waitFor('the station lost', () => watch.streams.isEmpty);
    });

    test('a station moves against the dial on an upper sideband and with it on a lower one', () {
      expect(toneShiftHz('CW', -100), 100);
      expect(toneShiftHz('USB', 200), -200);
      expect(toneShiftHz('CW-R', -100), -100);
      expect(toneShiftHz('LSB', 200), 200);
      expect(toneShiftHz('AM', 200), isNull);
    });

    // The radio's audio closes with every reconnect: a watch that kept its
    // modem on the old endpoint would read silence from then on.
    // The trap: Data answered None and the modems reading on anyway, as long as the operator
    // listens here. None is the operator saying no modem works this radio.
    test('reads nothing of a radio whose Data is None, and reads it again once answered', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.data = false;
      cat.changed();
      expect(watch.problem, ModemProblem.dataOff, reason: "the operator's None, not missing audio to go and fix");

      cat.data = true;
      cat.changed();
      expect(watch.problem, isNull);
    });

    test('reads the radio again when its audio comes back', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.changed();

      heard!.close();
      await waitFor('the audio missed', () => watch.problem == ModemProblem.noAudio);

      heard = engine.addPushed();
      cat.changed();
      expect(watch.problem, isNull);
      await _play(heard!, _cw('CQ DE N0DEV K'));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('N0DEV')));
    });

    // Each modem numbers its streams from 1: a line kept from the old one
    // would take the new one's text into the old station's copy.
    test('drops the old audio\'s stations when the radio comes in on new audio', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      final old = heard = engine.addPushed();
      cat.changed();
      await _play(old, _cw('CQ DE N0DEV K'));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('N0DEV')));

      heard = engine.addPushed();
      cat.changed();
      expect(watch.streams, isEmpty);
      expect(watch.problem, isNull);
    });

    // Picking another sound card to hear the radio on closes the old input
    // and opens the new one with nothing the station reports: the modem's
    // stop is all the watch hears of it.
    test('finds the radio\'s new audio when its old audio stops', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      final old = heard = engine.addPushed();
      cat.changed();

      final before = watch.modem;
      heard = engine.addPushed();
      old.close();
      await waitFor('a modem on the new audio', () => watch.modem != null && !identical(watch.modem, before));
      await _play(heard!, _cw('CQ DE N0DEV K'));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('N0DEV')));
    });

    test('at a pitch, reads that pitch and not a louder station beside it', () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.changed();
      watch.listenAt(900);

      final here = _cw('TEST', hz: 900);
      final beside = _cw('EEEEEEE', hz: 600);
      final both = Float32List(math.max(here.length, beside.length));
      for (var i = 0; i < both.length; i++) {
        both[i] = (i < here.length ? here[i] * 0.5 : 0) + (i < beside.length ? beside[i] : 0);
      }
      await _play(heard!, both);
      await waitFor('the word read', () => watch.streams.any((s) => s.text.contains('TEST')));
      expect(watch.streams, hasLength(1));
      expect(watch.streams.single.audioHz, 900);
    });

    // The radio's sidetone, or its monitor, puts the operator's own sending
    // in the receive audio, at the operator's pitch: unmarked, it joins the
    // copy of the station being worked there, as if that station sent it.
    test("marks what it reads while the radio is on the air as the operator's, and a station answering after as not", () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      final texts = <HeardText>[];
      final listening = watch.heard.listen((heard) => heard is HeardText ? texts.add(heard) : null);
      addTearDown(listening.cancel);
      heard = engine.addPushed();
      cat.changed();

      // Told the moment the radio's state changes, as the CAT layer tells
      // its listeners, so the transmission is stamped when it is learned,
      // whatever the watch's next look. A late timer below only widens the
      // gap before the answer, so the answer can only read as the station's
      // more surely.
      cat
        ..transmitting = true
        ..changed();
      await _playLive(heard!, _cw('CQ TEST'));
      cat
        ..transmitting = false
        ..changed();
      await Future<void>.delayed(Duration(microseconds: kOnAirTailMicros.round()) + kOnAirPoll);
      await _playLive(heard!, _cw('N0DEV'));
      // In real time too: the modem stamps a word by when its frames reached
      // the engine, and silence pushed faster than real time would date the
      // answer back into the operator's tail.
      await _playLive(heard!, Float32List(AudioEngine.rate * 2));
      await waitFor('both read', () => texts.any((t) => t.text.isFinal && t.text.text.contains('N0DEV')));

      final words = [
        for (final t in texts)
          if (t.text.isFinal && t.text.text.trim().isNotEmpty) (t.text.text.trim(), t.own),
      ];
      expect(words.last, ('N0DEV', false));
      expect(words.take(words.length - 1), everyElement(isA<(String, bool)>().having((w) => w.$2, 'own', isTrue)));
      expect(words.map((w) => w.$1).join(' '), contains('TEST'));
    });

    // The app's own keyer is timed where it flips. Dated from the watch's
    // look instead, a stall at key-down longer than the lead reads the
    // operator's first words as a station's, and a stall at key-up dates the
    // unkey past a station answering at once, reading the answer as the
    // operator's.
    test("dates the keyer's own transmission from its flips, whenever the watch looks", () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      final texts = <HeardText>[];
      final listening = watch.heard.listen((heard) => heard is HeardText ? texts.add(heard) : null);
      addTearDown(listening.cancel);
      heard = engine.addPushed();
      cat.changed();
      await Future<void>.delayed(kOnAirPoll * 2);

      // Each stall blocks the isolate for as long as the audio that arrives
      // in it, so no look runs until it is over; pushed at its end, that
      // audio is stamped as having arrived through it.
      void arriveInStall(Float32List audio) {
        sleep(Duration(microseconds: audio.length * 1000000 ~/ AudioEngine.rate));
        heard!.push(audio);
      }

      cat.key(true);
      arriveInStall(_cw('CQ TEST'));
      // A look that sees the keyer on, whenever the poll's next one runs.
      cat.changed();
      cat.key(false);
      arriveInStall(_cw('N0DEV'));
      await _playLive(heard!, Float32List(AudioEngine.rate * 2));
      await waitFor('both read', () => texts.any((t) => t.text.isFinal && t.text.text.contains('N0DEV')));

      final words = [
        for (final t in texts)
          if (t.text.isFinal && t.text.text.trim().isNotEmpty) (t.text.text.trim(), t.own),
      ];
      expect(words.last, ('N0DEV', false));
      expect(words.take(words.length - 1), everyElement(isA<(String, bool)>().having((w) => w.$2, 'own', isTrue)));
      expect(words.map((w) => w.$1).join(' '), contains('TEST'));
    });

    // A keyer change nothing timed leaves the keyer's last stamp standing.
    // Taken for the new change's, and moved up to the edge before it, it
    // opens the operator's transmission back over a station heard in
    // between.
    test("dates a keyer change it was never told the time of by the look that sees it", () async {
      final watch = modems.watch('a', DecoderKind.cw);
      addTearDown(watch.release);
      final texts = <HeardText>[];
      final listening = watch.heard.listen((heard) => heard is HeardText ? texts.add(heard) : null);
      addTearDown(listening.cancel);
      heard = engine.addPushed();
      cat.changed();
      await Future<void>.delayed(kOnAirPoll * 2);

      cat.key(true);
      await _playLive(heard!, _cw('CQ TEST'));
      // Off and on again, neither timed: the stamp still says "on since".
      // The off is seen at once, whenever the poll's next look runs.
      cat
        ..keying = false
        ..changed()
        ..keying = true;
      // A station heard in a stall that hides the key-down from every look.
      final answer = _cw('N0DEV');
      sleep(Duration(microseconds: answer.length * 1000000 ~/ AudioEngine.rate));
      heard!.push(answer);
      await _playLive(heard!, Float32List(AudioEngine.rate * 2));
      await waitFor('the answer read', () => texts.any((t) => t.text.isFinal && t.text.text.contains('N0DEV')));

      final words = [
        for (final t in texts)
          if (t.text.isFinal && t.text.text.trim().isNotEmpty) (t.text.text.trim(), t.own),
      ];
      expect(words.last, ('N0DEV', false));
    });

    // The station reports changes many times a second: a watch that tried
    // the same audio again on each would open and fail a modem every time,
    // and report each failure.
    test('reports a modem that will not open once, and tries again only on new audio', () async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        AudioEndpoint? audio = engine.addPushed()..close();
        final modems = ModemService(cat: cat, receiveAudio: (radio) => audio);
        final watch = modems.watch('a', DecoderKind.cw);
        expect(watch.problem, ModemProblem.failed);
        cat
          ..changed()
          ..changed();
        expect(backend.exceptions.where((e) => e.context == 'modem:open'), hasLength(1));

        audio = engine.addPushed();
        cat.changed();
        expect(watch.problem, isNull);
        watch.release();
      });
    });

    // On an upper sideband RTTY's mark is the higher tone; read the lower
    // way round, every bit inverts and nothing frames.
    test('reads RTTY the way round the radio\'s mode hears it, and turns as the mode does', () async {
      final watch = modems.watch('a', DecoderKind.rtty);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.changed();
      expect(watch.modem!.kind, 'rtty');
      expect(watch.pitchHz, kRttyMarkHz);

      await _play(heard!, _rtty('CQ TEST DE NODEV NODEV'));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('NODEV NODEV')));
      final stream = watch.streams.singleWhere((s) => s.text.contains('NODEV'));
      expect(stream.audioHz, closeTo(2125, 15));
      expect(stream.rfHz, closeTo(14072125, 15));

      // A watch that kept the upper sideband's way round would read this
      // one's bits inverted, and nothing would frame.
      cat
        ..vfo = const VfoReading(freqKHz: 14080, mode: 'RTTY')
        ..changed();
      await _play(heard!, _rtty('CQ TEST DE KILO KILO', upper: false));
      await waitFor('the second call read', () => watch.streams.any((s) => s.text.contains('KILO KILO')));
      expect(watch.streams.singleWhere((s) => s.text.contains('KILO')).rfHz, closeTo(14080000, 15));
    });

    test('reads RTTY on an Elecraft at its mark, and places its stations from there', () async {
      final elecraft = ModemService(cat: cat, receiveAudio: (radio) => heard, manufacturer: (radio) => elecraftBrand);
      final watch = elecraft.watch('a', DecoderKind.rtty);
      addTearDown(watch.release);
      expect(watch.pitchHz, 915);
      heard = engine.addPushed();
      cat
        ..vfo = const VfoReading(freqKHz: 14080, mode: 'RTTY')
        ..changed();
      await _play(heard!, _rtty('CQ TEST DE NODEV NODEV', mark: 915, upper: false));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('NODEV NODEV')));
      expect(watch.streams.singleWhere((s) => s.text.contains('NODEV')).rfHz, closeTo(14080000, 15));
    });

    // FT8's tones pair as RTTY's do, and a search opens a stream on them;
    // shown before it reads, every FT8 signal in a data passband would sit
    // in the pane as an empty station.
    test('shows a station the search found only once it reads', () async {
      final watch = modems.watch('a', DecoderKind.rtty);
      addTearDown(watch.release);
      heard = engine.addPushed();
      cat.changed();
      const rate = AudioEngine.rate;
      final pair = Float32List(rate * 4);
      for (var i = 0; i < pair.length; i++) {
        pair[i] = 0.2 * (math.sin(2 * math.pi * 1500 * i / rate) + math.sin(2 * math.pi * 1330 * i / rate));
      }
      var found = false;
      watch.modem!.events.listen((e) => found |= e is ModemStreamEvent && (e.audioHz - 2125).abs() > 100);
      await _play(heard!, pair);
      await waitFor('the pair found', () => found);
      expect(watch.streams.where((s) => (s.audioHz - 2125).abs() > 100), isEmpty);

      await _play(heard!, _rtty('CQ TEST DE NODEV NODEV', mark: 1500));
      await waitFor('the call read', () => watch.streams.any((s) => s.text.contains('NODEV NODEV')));
    });

    // The modem reads FT4's slots off the system clock: a decode placed in
    // the wrong slot, or a DT off by the push's lag, is a station the
    // operator answers out of turn. Its decodes arrive after the slot ends,
    // and an operator hopping bands at the boundary has moved the dial by
    // then: placed on the new dial, every station heard is spotted on a band
    // it is not on.
    test('reads FT4 in its slot, on the dial it was heard on', () async {
      final ft4 = ModemService(cat: cat, receiveAudio: (radio) => heard);
      cat.vfo = const VfoReading(freqKHz: 14080, mode: 'DATA-USB');
      heard = engine.addPushed();
      final watch = ft4.watch('a', DecoderKind.ft4);
      addTearDown(watch.release);
      expect(watch.modem!.kind, 'ft4');

      final slot = await playFt4Slot(
        heard!,
        'CQ N0DEV FN42',
        nearSlotEnd: () => cat
          ..vfo = const VfoReading(freqKHz: 7047.5, mode: 'DATA-USB')
          ..changed(),
      );
      await waitFor('the CQ decoded', () => watch.decodes.isNotEmpty);
      final decode = watch.decodes.single;
      expect(decode.decode.message, 'CQ N0DEV FN42');
      expect(decode.decode.slotMillis, slot);
      expect(decode.decode.deltaTime, closeTo(0, 0.1));
      expect(decode.dialKHz, 14080);
      expect(decode.rfHz, closeTo(14081200, 5));
    }, timeout: const Timeout(Duration(seconds: 40)));

    test('keeps one watch for each kind on a radio', () {
      heard = engine.addPushed();
      final cw = modems.watch('a', DecoderKind.cw);
      final rtty = modems.watch('a', DecoderKind.rtty);
      addTearDown(cw.release);
      addTearDown(rtty.release);
      expect(rtty, isNot(same(cw)));
      expect(cw.modem!.kind, 'cw');
      expect(rtty.modem!.kind, 'rtty');
      expect(modems.watch('a', DecoderKind.rtty), same(rtty));
      rtty.release();
    });

    // Two panes on one radio share its modem; closing one must not stop the
    // other's copy, and the last one closing must not leave a thread reading.
    test('is shared by every lease on the radio and closes with the last', () {
      heard = engine.addPushed();
      final first = modems.watch('a', DecoderKind.cw);
      final second = modems.watch('a', DecoderKind.cw);
      expect(second, same(first));
      final modem = first.modem!;
      first.release();
      expect(modem.isClosed, isFalse);
      expect(modems.watch('a', DecoderKind.cw), same(first));
      first
        ..release()
        ..release();
      expect(modem.isClosed, isTrue);
      final third = modems.watch('a', DecoderKind.cw);
      addTearDown(third.release);
      expect(third, isNot(same(first)));
    });
  });

  group('a skimmer on a radio', () {
    late AudioEngine engine;
    late _Cat cat;
    late _Iq iq;
    late ModemService modems;

    setUp(() {
      engine = AudioEngine();
      cat = _Cat();
      iq = _Iq(cat);
      modems = ModemService(cat: cat, engine: () => engine, iq: iq);
    });
    tearDown(() => engine.close());

    // A skimmer reads the band, not the dial: a station placed by the radio's
    // dial and a tone would be off by wherever the operator is tuned.
    test('says the IQ is missing until the radio gives it, then reads each station in its range on the air', () async {
      final skim = modems.skim('a', fromHz: 7025000, toHz: 7040000);
      addTearDown(skim.release);
      expect(skim.problem, ModemProblem.noIq);
      expect(iq.listeners.keys, ['a'], reason: 'listening is what keeps the radio\'s scope running');

      iq.hearing = true;
      cat.changed();
      expect(skim.problem, isNull);

      await iq.play(
        _cwIq([(text: 'CQ DE N0DEV N0DEV K', offsetHz: 3000), (text: 'CQ DE K1ABC K1ABC K', offsetHz: -2000), (text: 'CQ DE N0DEV N0DEV K', offsetHz: -8000)]),
      );
      await waitFor('both calls read', () => skim.streams.where((s) => s.text.contains('N0DEV') || s.text.contains('K1ABC')).length >= 2);
      final n0dev = skim.streams.singleWhere((s) => s.text.contains('N0DEV'), orElse: () => fail('N0DEV read twice: the one outside the range too'));
      final k1abc = skim.streams.singleWhere((s) => s.text.contains('K1ABC'));
      expect(n0dev.rfHz, closeTo(7033000, 30));
      expect(k1abc.rfHz, closeTo(7028000, 30));
    }, timeout: const Timeout(Duration(seconds: 40)));

    // The radio's scope can be an SDR picked for it, and the pick can change
    // while the skimmer reads: a skimmer left on the old node reads silence.
    test('follows the radio\'s scope to the node it comes from, and lets go of it when released', () {
      final skim = modems.skim('a');
      expect(iq.listeners.keys, ['a']);
      iq.node = 'sdr';
      cat.changed();
      expect(iq.listeners.keys, ['sdr']);
      skim.release();
      expect(iq.listeners, isEmpty, reason: 'a released skimmer keeps no scope running');
    });

    // An extension asks for a band the radio's scope is not on: a skimmer
    // that read nothing and said nothing would pass for a dead band.
    test('says its range lies outside the IQ, until a new range meets it', () async {
      final skim = modems.skim('a', fromHz: 14000000, toHz: 14070000);
      addTearDown(skim.release);
      iq.hearing = true;
      cat.changed();
      await iq.play(Float32List(960 * 20));
      await waitFor('the range read', () => skim.problem == ModemProblem.outOfRange);

      skim.setRange(fromHz: 7025000, toHz: 7040000);
      await iq.play(Float32List(960 * 20));
      await waitFor('the new range read', () => skim.problem == null);

      iq.hearing = false;
      cat.changed();
      expect(skim.problem, ModemProblem.noIq);
    });

    // Read through impulse noise, a skimmer misses stations: the extension
    // must hear that while it lasts, or its panel says all is well.
    test('says impulse noise fills its search while it comes, to the extension too, and that it passed', () async {
      final skim = modems.skim('a', fromHz: 7025000, toHz: 7040000);
      addTearDown(skim.release);
      iq.hearing = true;
      cat.changed();
      final told = <Object?>[];
      final heard = skim.heard.listen((h) {
        if (h is HeardState) told.add(ModemHostCalls.skimmerEventOf(skim, h)['impulses']);
      });
      addTearDown(heard.cancel);
      const rate = 48000;
      final noisy = _cwIq([(text: 'CQ DE N0DEV K', offsetHz: 3000)]);
      final band = Float32List(math.max(noisy.length, 2 * 7 * rate))..setRange(0, noisy.length, noisy);
      final random = math.Random(5);
      for (var at = 0.1 * rate; at < 3 * rate; at += rate / 120) {
        for (var i = at.round(); i < at.round() + 5; i++) {
          band[2 * i] += random.nextDouble() * 2 - 1;
          band[2 * i + 1] += random.nextDouble() * 2 - 1;
        }
      }
      await iq.play(band);
      await waitFor('the impulses passed', () => told.length >= 2 && !skim.impulses);
      expect(told, [true, null]);
    }, timeout: const Timeout(Duration(seconds: 40)));

    // A skimmer whose modem is gone reads nothing from then on: left saying
    // nothing, an extension would wait on a band that never fills.
    test('says it failed when its modem closes under it, and lets go of the IQ', () async {
      final skim = modems.skim('a');
      addTearDown(skim.release);
      engine.close();
      await waitFor('the modem\'s end heard', () => skim.problem == ModemProblem.failed);
      expect(iq.listeners, isEmpty, reason: 'a failed skimmer keeps no scope running');
      cat.changed();
      expect(skim.problem, ModemProblem.failed, reason: 'the radio changing does not bring a closed modem back');
    });

    // IQ comes many times a second: a skimmer that kept listening after its
    // modem refused a block would fail, and report, on every one.
    test('says it failed when its modem refuses the IQ, reporting it once', () async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        final refusing = _RefusingEngine();
        final skim = ModemService(cat: cat, engine: () => refusing, iq: iq).skim('a');
        addTearDown(skim.release);
        iq.hearing = true;
        cat.changed();
        await iq.play(Float32List(960 * 4));
        expect(skim.problem, ModemProblem.failed);
        expect(refusing.modem.writes, 1);
        expect(iq.listeners, isEmpty);
        expect(backend.exceptions.where((e) => e.context == 'modem:iq'), hasLength(1));
      });
    });

    // The user asked for a narrowband decoder and two wideband skimmers on
    // one radio at once: a skimmer shared by radio would read one range.
    test('is its own, beside other skimmers and the radio\'s modems', () {
      final forty = modems.skim('a', fromHz: 7000000, toHz: 7040000);
      final twenty = modems.skim('a', fromHz: 14000000, toHz: 14070000);
      addTearDown(forty.release);
      addTearDown(twenty.release);
      expect(twenty, isNot(same(forty)));
      expect(twenty.modem, isNot(same(forty.modem)));
      expect(forty.modem!.kind, 'cwskim');
      final rtty = modems.skim('a', kind: DecoderKind.rtty, fromHz: 14080000, toHz: 14100000);
      addTearDown(rtty.release);
      expect(rtty.modem!.kind, 'rttyskim');
      expect(() => modems.skim('a', kind: DecoderKind.ft8), throwsArgumentError, reason: 'FT8 reads its slots, not a band of streams');
    });
  });
}
