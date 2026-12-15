// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's modems (docs/design/modems.md § The app): a watch on a radio
// reads its receive audio through the engine, follows that audio as it goes
// and comes back, and places each stream on the radio's dial.

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/modem/modem_service.dart';

import '../support/error_reporting_fakes.dart';
import '../support/wait_for.dart';

class _Cat extends Fake with ChangeNotifier implements CatService {
  VfoReading vfo = const VfoReading(freqKHz: 14070, mode: 'USB');

  @override
  EquipmentState stateFor(String uuid) => EquipmentState(status: EquipmentStatus.connected, vfo: vfo);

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
      final watch = modems.watchCw('a');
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
      final watch = modems.watchCw('a');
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
      final watch = modems.watchCw('a');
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
      final watch = modems.watchCw('a');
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
      final watch = modems.watchCw('a');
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
        final watch = modems.watchCw('a');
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

    // Two panes on one radio share its modem; closing one must not stop the
    // other's copy, and the last one closing must not leave a thread reading.
    test('is shared by every lease on the radio and closes with the last', () {
      heard = engine.addPushed();
      final first = modems.watchCw('a');
      final second = modems.watchCw('a');
      expect(second, same(first));
      final modem = first.modem!;
      first.release();
      expect(modem.isClosed, isFalse);
      expect(modems.watchCw('a'), same(first));
      first
        ..release()
        ..release();
      expect(modem.isClosed, isTrue);
      final third = modems.watchCw('a');
      addTearDown(third.release);
      expect(third, isNot(same(first)));
    });
  });
}
