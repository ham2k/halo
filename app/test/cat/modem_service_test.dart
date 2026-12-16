// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's modems (docs/design/modems.md § The app): a watch on a radio
// reads its receive audio through the engine, follows that audio as it goes
// and comes back, places each stream on the radio's dial, and spots the FT8
// and FT4 stations it hears calling CQ.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart' show AppClock;
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment_brands.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';
import 'package:ham2k_logger/services/spots_service.dart';

import '../support/error_reporting_fakes.dart';
import '../support/ft4_on_air.dart';
import '../support/wait_for.dart';

class _Cat extends Fake with ChangeNotifier implements CatService {
  VfoReading vfo = const VfoReading(freqKHz: 14070, mode: 'USB');

  @override
  EquipmentState stateFor(String uuid) => EquipmentState(status: EquipmentStatus.connected, vfo: vfo);

  @override
  EquipmentNode? nodeFor(String uuid) => null;

  void changed() => notifyListeners();
}

const _morse = {'C': '-.-.', 'Q': '--.-', 'D': '-..', 'E': '.', 'T': '-', 'S': '...', 'N': '-.', 'K': '-.-', '0': '-----', 'V': '...-'};

/// [text] as CW at [hz], 20 WPM, half a second of silence each side.
Float32List _cw(String text, {double hz = 700}) {
  const rate = AudioEngine.rate;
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
      final edge = math.min(1.0, math.min(i, dots * dot - i) / (0.005 * rate));
      out[at + i] = 0.3 * edge * math.sin(2 * math.pi * hz * (at + i) / rate);
    }
    at += dots * dot;
  }
  return out;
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

    // The radio's audio closes with every reconnect: a watch that kept its
    // modem on the old endpoint would read silence from then on.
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
    test('reads FT4 in its slot, on the dial it was heard on, spots a CQ, and takes the spot off when the audio stops', () async {
      final spots = SpotsService(
        fetchSpots: () async => (items: const <Map<String, dynamic>>[], succeeded: const <String>[], unreachable: const <String>[], failed: const <String>[]),
      );
      addTearDown(spots.dispose);
      final ft4 = ModemService(cat: cat, spots: spots, receiveAudio: (radio) => heard);
      cat.vfo = const VfoReading(freqKHz: 14080, mode: 'DATA-USB');
      heard = engine.addPushed();
      final watch = ft4.watch('a', DecoderKind.ft4, spots: true);
      addTearDown(() => watch.release(spots: true));
      expect(watch.modem!.kind, 'ft4');
      // The board ages spots on the app's clock, the slot is the air's.
      AppClock.instance.travel(delta: const Duration(hours: 5));
      addTearDown(AppClock.instance.reset);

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

      final spot = spots.spotsBySource[decoderSpotSource]!.single;
      expect(spot['their'], {'call': 'N0DEV'});
      expect(spot['mode'], 'FT4');
      expect(spot['freq'], 14080);
      expect(spot['band'], '20m');
      expect(spot['icon'], 'ear-hearing');
      expect((spot['spot'] as Map)['label'], matches(RegExp(r'^FN42 · -?\d+ dB · 1200 Hz$')));
      expect((spot['spot'] as Map)['timeInMillis'], closeTo(slot + const Duration(hours: 5).inMilliseconds, 2000));

      heard!.close();
      await waitFor('the audio missed', () => watch.problem == ModemProblem.noAudio);
      expect(spots.spotsBySource[decoderSpotSource] ?? const [], isEmpty, reason: 'nothing hears whether they still call');
    }, timeout: const Timeout(Duration(seconds: 40)));

    // The board shows what the operator's pane reads: an extension reading
    // on after the pane closes must not keep the pane's spots up, or put new
    // ones there.
    test('takes its spots off when the pane stops reading, though another lease reads on', () async {
      final spots = SpotsService(
        fetchSpots: () async => (items: const <Map<String, dynamic>>[], succeeded: const <String>[], unreachable: const <String>[], failed: const <String>[]),
      );
      addTearDown(spots.dispose);
      final ft4 = ModemService(cat: cat, spots: spots, receiveAudio: (radio) => heard);
      cat.vfo = const VfoReading(freqKHz: 14080, mode: 'DATA-USB');
      heard = engine.addPushed();
      final pane = ft4.watch('a', DecoderKind.ft4, spots: true);
      final reader = ft4.watch('a', DecoderKind.ft4);
      addTearDown(reader.release);

      await playFt4Slot(heard!, 'CQ N0DEV FN42');
      await waitFor('the CQ spotted', () => spots.spotsBySource[decoderSpotSource]?.isNotEmpty ?? false);

      pane.release(spots: true);
      expect(reader.modem, isNotNull, reason: 'the other lease still reads');
      expect(spots.spotsBySource[decoderSpotSource] ?? const [], isEmpty);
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
}
