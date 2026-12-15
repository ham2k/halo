// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems (docs/design/modems.md). The CW decoder is fed Morse made here, at
// a known speed, pitch and level, so each test names the text it must read;
// the live tests run a modem on an engine's tap, on its own thread.

import 'dart:async';
import 'dart:ffi';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';

const rate = AudioEngine.rate;

const _morse = {
  'A': '.-', 'B': '-...', 'C': '-.-.', 'D': '-..', 'E': '.', 'F': '..-.', 'G': '--.', 'H': '....', 'I': '..', 'J': '.---', //
  'K': '-.-', 'L': '.-..', 'M': '--', 'N': '-.', 'O': '---', 'P': '.--.', 'Q': '--.-', 'R': '.-.', 'S': '...', 'T': '-', //
  'U': '..-', 'V': '...-', 'W': '.--', 'X': '-..-', 'Y': '-.--', 'Z': '--..', '0': '-----', '1': '.----', '2': '..---', //
  '3': '...--', '4': '....-', '5': '.....', '6': '-....', '7': '--...', '8': '---..', '9': '----.', '/': '-..-.', '?': '..--..',
};

/// Keying for [text] at [wpm]: on/off runs in dots, standard spacing.
List<(bool, int)> _keying(String text) {
  final runs = <(bool, int)>[];
  final words = text.split(' ');
  for (var w = 0; w < words.length; w++) {
    final chars = words[w].split('');
    for (var c = 0; c < chars.length; c++) {
      final pattern = _morse[chars[c]]!;
      for (var e = 0; e < pattern.length; e++) {
        runs.add((true, pattern[e] == '.' ? 1 : 3));
        if (e < pattern.length - 1) runs.add((false, 1));
      }
      if (c < chars.length - 1) runs.add((false, 3));
    }
    if (w < words.length - 1) runs.add((false, 7));
  }
  return runs;
}

/// [text] as CW at [hz] and [wpm], [amplitude] at its peak, with half a
/// second of silence before and [tail] after; each edge a 5 ms raised cosine,
/// as a transmitter shapes it.
Float32List cw(String text, {double hz = 700, double wpm = 20, double amplitude = 0.3, double lead = 0.5, double tail = 1.5}) {
  final dot = (1.2 / wpm * rate).round();
  final runs = _keying(text);
  final keyed = runs.fold(0, (sum, r) => sum + r.$2) * dot;
  final total = ((lead + tail) * rate).round() + keyed;
  final out = Float32List(total);
  final edge = (0.005 * rate).round();
  var at = (lead * rate).round();
  for (final (on, dots) in runs) {
    final length = dots * dot;
    if (on) {
      for (var i = 0; i < length; i++) {
        final shape = i < edge
            ? 0.5 - 0.5 * math.cos(math.pi * i / edge)
            : i >= length - edge
            ? 0.5 - 0.5 * math.cos(math.pi * (length - i) / edge)
            : 1.0;
        out[at + i] = (amplitude * shape * math.sin(2 * math.pi * hz * (at + i) / rate)).toDouble();
      }
    }
    at += length;
  }
  return out;
}

/// Gaussian noise of standard deviation [sigma], the same every run.
Float32List noise(int frames, double sigma, {int seed = 1}) {
  final random = math.Random(seed);
  final out = Float32List(frames);
  for (var i = 0; i < frames; i += 2) {
    final u = 1 - random.nextDouble(), v = random.nextDouble();
    final r = sigma * math.sqrt(-2 * math.log(u));
    out[i] = r * math.cos(2 * math.pi * v);
    if (i + 1 < frames) out[i + 1] = r * math.sin(2 * math.pi * v);
  }
  return out;
}

Float32List mix(List<Float32List> parts) {
  final length = parts.map((p) => p.length).reduce(math.max);
  final out = Float32List(length);
  for (final part in parts) {
    for (var i = 0; i < part.length; i++) {
      out[i] += part[i];
    }
  }
  return out;
}

/// [parts] one after another.
Float32List concat(List<Float32List> parts) {
  final out = Float32List(parts.fold(0, (sum, p) => sum + p.length));
  var at = 0;
  for (final part in parts) {
    out.setAll(at, part);
    at += part.length;
  }
  return out;
}

/// A steady tone of [seconds] at [hz], as a station tuning up sends.
Float32List carrier(double seconds, {double hz = 700, double amplitude = 0.3}) {
  final out = Float32List((seconds * rate).round());
  for (var i = 0; i < out.length; i++) {
    out[i] = amplitude * math.sin(2 * math.pi * hz * i / rate);
  }
  return out;
}

typedef _SetLocaleNative = Pointer<Utf8> Function(Int32, Pointer<Utf8>);
typedef _SetLocale = Pointer<Utf8> Function(int, Pointer<Utf8>);

/// Sets the process's C numeric locale to one written with a decimal comma,
/// as GTK does on a German Linux desktop; false when the machine has none.
bool useDecimalComma() {
  final setlocale = DynamicLibrary.process().lookupFunction<_SetLocaleNative, _SetLocale>('setlocale');
  final numeric = Platform.isLinux ? 1 : 4; // LC_NUMERIC
  for (final name in ['de_DE.UTF-8', 'de_DE.utf8', 'fr_FR.UTF-8', 'de_DE']) {
    final set = using((arena) => setlocale(numeric, name.toNativeUtf8(allocator: arena)));
    if (set != nullptr) {
      addTearDown(() => using((arena) => setlocale(numeric, 'C'.toNativeUtf8(allocator: arena))));
      return true;
    }
  }
  return false;
}

/// The text heard on [stream], segments in order, without the word space
/// that ends it.
String heard(List<ModemEvent> events, int stream) =>
    events.whereType<ModemTextEvent>().where((e) => e.streamId == stream).map((e) => e.text).join().trimRight();

void main() {
  setUpAll(HaloAudio.useNullBackend);

  group('CW on a tracked pitch', () {
    late Modem modem;
    setUp(() => modem = Modem.offline('cw'));
    tearDown(() => modem.close());

    test('reads clean Morse at its pitch', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('CQ CQ DE N0DEV K'));
      expect(heard(events, stream), 'CQ CQ DE N0DEV K');
    });

    // Starting from 20 wpm, a dot-length estimate that only nudged towards
    // each mark would take every 35 wpm dash for a dot and never recover.
    test('learns a speed far from its first guess, from the first characters', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('TEST N0DEV 5NN', wpm: 35));
      expect(heard(events, stream), 'TEST N0DEV 5NN');
    });

    test('learns a slow one too', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('QRL? DE N0DEV', wpm: 12));
      expect(heard(events, stream), 'QRL? DE N0DEV');
    });

    test('reports the speed it reads', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('PARIS PARIS PARIS', wpm: 28));
      final wpm = events.whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.text != ' ').last.wpm!;
      expect(wpm, closeTo(28, 2.5));
    });

    // 15 dB in the stream's 100 Hz is about 1 dB in a 2.5 kHz receiver
    // passband: a signal plainly heard, which must read as clean copy.
    test('reads through noise at 15 dB in its width', () {
      const amplitude = 0.1;
      final sigma = math.sqrt(amplitude * amplitude * 240 / (2 * math.pow(10, 1.5)));
      final signal = cw('CQ DE N0DEV N0DEV K', amplitude: amplitude);
      final stream = modem.track(700);
      final events = modem.feed(mix([signal, noise(signal.length, sigma)]));
      expect(heard(events, stream), 'CQ DE N0DEV N0DEV K');
    });

    test('reads nothing from noise alone', () {
      final stream = modem.track(700);
      final events = modem.feed(noise(rate * 10, 0.05));
      expect(heard(events, stream), isEmpty);
      expect(events.whereType<ModemStreamEvent>().where((e) => e.state == ModemStreamState.locked), isEmpty);
    });

    // A stream's filter is what keeps a neighbour's keying out of its copy;
    // the noise is a receiver's, 30 dB under both in a stream's width, so
    // each station's key clicks fall where a receiver's would.
    test('two streams 300 Hz apart each read their own station', () {
      final low = modem.track(600);
      final high = modem.track(900);
      final sigma = math.sqrt(0.3 * 0.3 * 240 / (2 * 1000));
      final stations = mix([cw('CQ DE N0DEV K', hz: 600), cw('TEST K1ABC', hz: 900, wpm: 26)]);
      final events = modem.feed(mix([stations, noise(stations.length, sigma)]));
      expect(heard(events, low), 'CQ DE N0DEV K');
      expect(heard(events, high), 'TEST K1ABC');
    });

    test('says where each character began on the modem\'s timeline', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('E', lead: 1.0));
      final first = events.whereType<ModemTextEvent>().firstWhere((e) => e.streamId == stream);
      // The decimator and the stream's filter delay the keying a few ms.
      expect(first.frame / rate, closeTo(1.0, 0.03));
      expect(first.monoMicros, isNull);
    });

    test('goes locked once it reads, and untracking says it is lost', () {
      final stream = modem.track(700);
      final events = modem.feed(cw('K'));
      modem.untrack(stream);
      final after = modem.feed(Float32List(480));
      final states = [...events, ...after].whereType<ModemStreamEvent>().where((e) => e.id == stream).map((e) => e.state).toList();
      expect(states, [ModemStreamState.acquiring, ModemStreamState.locked, ModemStreamState.lost]);
    });

    // Learnt as a mark, a tune-up's carrier would set the speed to the
    // slowest there is, and the call after it would read as nothing.
    test('takes a tune before the call for no mark', () {
      final stream = modem.track(700);
      final events = modem.feed(concat([Float32List(rate ~/ 2), carrier(2), cw('CQ CQ DE N0DEV')]));
      expect(heard(events, stream), 'CQ CQ DE N0DEV');
    });

    // A radio's codec carries its main receiver left and its sub receiver
    // right; the dial a stream's frequency comes from is the main one's.
    test("reads the left of two channels, the radio's main receiver", () {
      final main = cw('CQ DE N0DEV K');
      final sub = cw('TEST TEST TEST', wpm: 30);
      final stereo = Float32List(main.length * 2);
      for (var i = 0; i < main.length; i++) {
        stereo[i * 2] = main[i];
        stereo[i * 2 + 1] = i < sub.length ? sub[i] : 0;
      }
      final stream = modem.track(700);
      expect(heard(modem.feed(stereo, channels: 2), stream), 'CQ DE N0DEV K');
    });

    // GTK sets the locale from the desktop's, and C's %f then writes a
    // decimal comma, which JSON does not read: every event with a fraction
    // in it would be dropped, and the pane would read nothing.
    test('says what it heard in JSON whatever the locale writes numbers with', () {
      if (!useDecimalComma()) {
        markTestSkipped('no locale with a decimal comma on this machine');
        return;
      }
      final stream = modem.track(702.5);
      final events = modem.feed(cw('PARIS PARIS', wpm: 28, hz: 702.5));
      expect(heard(events, stream), 'PARIS PARIS');
      expect(events.whereType<ModemStreamEvent>().first.audioHz, 702.5);
    });

    test('refuses a parameter the kind does not have', () {
      expect(() => modem.set('baud', 45.45), throwsArgumentError);
      modem.set('wpm', 30);
    });
  });

  group('CW search', () {
    test('finds each station clear of the band and reads it on a stream of its own', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(mix([cw('CQ CQ DE N0DEV N0DEV K', hz: 620), cw('CQ TEST K1ABC K1ABC', hz: 940, wpm: 24), noise(rate * 9, 0.01)]));
      final opened = {for (final e in events.whereType<ModemStreamEvent>()) e.id: e.audioHz};
      final near620 = opened.entries.where((e) => (e.value - 620).abs() < 30).map((e) => e.key).toList();
      final near940 = opened.entries.where((e) => (e.value - 940).abs() < 30).map((e) => e.key).toList();
      expect(near620, hasLength(1));
      expect(near940, hasLength(1));
      // The search needs half a second to find a station, so what it reads
      // starts a few characters in, and ends as sent.
      expect(heard(events, near620.single), endsWith('N0DEV N0DEV K'));
      expect(heard(events, near940.single), endsWith('K1ABC K1ABC'));
    });

    // Each stream follows the peak nearest it alone: drawn to every peak
    // near it, one stream settles between two close stations, and the
    // weaker never gets its own.
    test('opens a stream on each of two stations 50 Hz apart', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(mix([carrier(3, hz: 600), carrier(3, hz: 650, amplitude: 0.2), noise(rate * 3, 0.01)]));
      final where = {for (final e in events.whereType<ModemStreamEvent>().where((e) => e.state != ModemStreamState.lost)) e.id: e.audioHz};
      expect(where.values.where((hz) => (hz - 600).abs() < 10), hasLength(1));
      expect(where.values.where((hz) => (hz - 650).abs() < 10), hasLength(1));
    });

    // Turned off, the search stops filling its window: turned on again, it
    // must not find what was heard when it last ran.
    test('turned on again, finds nothing from before it was turned off', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      modem.feed(carrier(1, hz: 800));
      modem.set('search', 0);
      modem.feed(Float32List(rate * 2));
      modem.set('search', 4);
      final events = modem.feed(Float32List(rate));
      expect(events.whereType<ModemStreamEvent>().where((e) => e.state != ModemStreamState.lost), isEmpty);
    });

    test('opens nothing on noise', () {
      final modem = Modem.offline('cw')..set('search', 4);
      addTearDown(modem.close);
      final events = modem.feed(noise(rate * 5, 0.05));
      expect(events.whereType<ModemStreamEvent>(), isEmpty);
    });
  });

  group('a modem on an engine', () {
    late AudioEngine engine;
    setUp(() => engine = AudioEngine());
    tearDown(() => engine.close());

    Future<List<ModemEvent>> collect(Modem modem, bool Function(List<ModemEvent>) until) async {
      final events = <ModemEvent>[];
      final done = Completer<void>();
      final sub = modem.events.listen((e) {
        events.add(e);
        if (!done.isCompleted && until(events)) done.complete();
      });
      await done.future.timeout(const Duration(seconds: 10));
      await sub.cancel();
      return events;
    }

    test('reads a source through its tap, on its own thread, with times on the engine clock', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final stream = modem.track(700);
      final before = AudioEngine.nowMicros();
      final signal = cw('CQ DE N0DEV K');
      final heardAll = collect(modem, (events) => heard(events, stream) == 'CQ DE N0DEV K');
      // 10 ms packets, as a receiver's thread pushes them, at five times
      // real time: the tap holds seconds, not the whole recording.
      for (var at = 0; at < signal.length; at += 480) {
        source.push(Float32List.sublistView(signal, at, math.min(at + 480, signal.length)));
        if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final events = await heardAll;
      final first = events.whereType<ModemTextEvent>().first;
      expect(first.monoMicros, isNotNull);
      expect(first.monoMicros!, greaterThanOrEqualTo(before - 1e6));
      expect(first.monoMicros!, lessThanOrEqualTo(AudioEngine.nowMicros()));
    });

    // A reader that falls behind loses what its tap could not hold. What it
    // reads after the loss is later by what was lost, and what it read
    // before it is not: a splice would put the station's text early, and
    // the loss counted ahead of the frames before it would put those late.
    test('counts what its tap lost on its timeline, where it was lost', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final stream = modem.track(700);
      final heardAll = collect(modem, (events) => heard(events, stream).endsWith('N0DEV K'));
      // Seven seconds at once: more than the tap holds.
      final before = Float32List(rate * 7)..setAll(0, cw('TEST', tail: 0));
      source.push(before);
      final after = cw('CQ DE N0DEV K');
      for (var at = 0; at < after.length; at += 480) {
        source.push(Float32List.sublistView(after, at, math.min(at + 480, after.length)));
        if (at % 4800 == 0) await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final texts = (await heardAll).whereType<ModemTextEvent>().where((e) => e.streamId == stream && e.text != ' ').toList();
      expect(texts.first.text, 'T');
      expect(texts.first.frame / rate, closeTo(0.5, 0.03));
      final c = texts.firstWhere((e) => e.text == 'C');
      expect(c.frame / rate, closeTo(7.5, 0.03));
    });

    test('says it stopped when its source closes', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      source.close();
      final events = await collect(modem, (events) => events.any((e) => e is ModemStoppedEvent));
      expect((events.last as ModemStoppedEvent).reason, 'source');
    });

    // The natural answer to a stop is to close the modem, from the listener
    // that heard it.
    test('may be closed by a listener to its own events', () async {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      final closed = Completer<void>();
      modem.events.listen((event) {
        if (event is ModemStoppedEvent) modem.close();
      }, onDone: closed.complete);
      source.close();
      await closed.future.timeout(const Duration(seconds: 10));
      expect(modem.isClosed, isTrue);
    });

    // Its thread reads the engine's tap: freed first, the engine would be
    // read after it was gone.
    test('is closed with its engine', () {
      final source = engine.addPushed();
      final modem = engine.openModem(source, 'cw');
      engine.close();
      expect(modem.isClosed, isTrue);
    });

    test('refuses a kind there is none of', () {
      final source = engine.addPushed();
      expect(() => engine.openModem(source, 'olivia'), throwsA(isA<HaloAudioException>()));
    });
  });
}
