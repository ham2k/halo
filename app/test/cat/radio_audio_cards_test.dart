// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The sound cards the computer offers (docs/design/station-model.md § 3), as
// the audio engine lists them: read with each card's channels, which probes
// every card, so not on every ask.

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/audio/radio_audio.dart';

import '../support/error_reporting_fakes.dart';

void main() {
  setUp(() => AppClock.followZoneClock = true);
  tearDown(() => AppClock.followZoneClock = false);

  const codec = AudioDevice(id: 'aa', name: 'USB Audio CODEC', channels: 2);

  test('a picker asking on every build probes the cards once a while, not each time', () {
    fakeAsync((async) {
      var reads = 0;
      final audio = RadioAudio(
        soundCards: () {
          reads++;
          return (playback: const [codec], capture: const <AudioDevice>[]);
        },
      );
      for (var i = 0; i < 10; i++) {
        expect(audio.soundCards.playback, [codec]);
      }
      expect(reads, 1);
      // A card plugged in is never announced: only a later read finds it.
      async.elapse(RadioAudio.soundCardsFresh);
      audio.soundCards;
      expect(reads, 2);
    });
  });

  test('cards that will not list are none, and an unexpected failure is reported once', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(backend: backend, () async {
      fakeAsync((async) {
        final audio = RadioAudio(soundCards: () => throw StateError('library missing a symbol'));
        expect(audio.soundCards.playback, isEmpty);
        async.elapse(RadioAudio.soundCardsFresh);
        expect(audio.soundCards.capture, isEmpty);
      });
      // Read again every few seconds, the same failure would otherwise be
      // an upload every few seconds.
      expect(backend.exceptions.where((e) => e.context == 'audio:sound-cards'), hasLength(1));
    });
  });

  test('a backend that will not open is no cards and no report', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(backend: backend, () async {
      final audio = RadioAudio(soundCards: () => throw HaloAudioException('no audio backend could be opened'));
      expect(audio.soundCards.playback, isEmpty);
      expect(backend.exceptions, isEmpty);
    });
  });

  test('lists given for routing are the cards too, without reaching the native library', () {
    // A test that keeps the engine's devices fake would otherwise list, and
    // probe, the real machine's.
    final audio = RadioAudio(outputs: () => const [codec], inputs: () => const []);
    expect(audio.soundCards.playback, [codec]);
  });

  // The counted read probes every card, enough to glitch audio already playing: read every few
  // seconds for as long as a radio waits, it would glitch them every few seconds.
  test('a radio waiting on a card reads the list again, never the counted cards', () {
    fakeAsync((async) {
      var counted = 0;
      var listed = <AudioDevice>[];
      final told = <Set<String>>[];
      final audio = RadioAudio(
        soundCards: () {
          counted++;
          return (playback: const <AudioDevice>[], capture: const <AudioDevice>[]);
        },
        inputs: () => listed,
        cardsWatchEvery: const Duration(seconds: 1),
      );
      audio.awaitCard('r', true, changed: told.add);
      // The cards may have changed since the radio last read them: the first read says so,
      // or a card plugged in just before would never be noticed.
      async.elapse(const Duration(seconds: 1));
      expect(told, [
        {'r'},
      ]);
      async.elapse(const Duration(seconds: 5));
      expect(told, hasLength(1), reason: 'the same cards are no news');
      listed = [codec];
      async.elapse(const Duration(seconds: 1));
      expect(told, hasLength(2));
      expect(counted, 0);

      // Another radio judged its card from a list older than the last read: the same cards read
      // again are news to it.
      audio.awaitCard('other', true, changed: told.add);
      async.elapse(const Duration(seconds: 1));
      expect(told.last, {'r', 'other'});
      audio.awaitCard('other', false, changed: told.add);

      audio.awaitCard('r', false, changed: told.add);
      expect(audio.watchesCards, isFalse);
      listed = [];
      async.elapse(const Duration(seconds: 5));
      expect(told, hasLength(3));
    });
  });

  // A card listed that will not be heard (headphones gone, a card another program holds) is not
  // what a card plugged in changes: taken for missing, its radio would wait, and the cards be
  // read again, for nothing.
  test('only a card not listed is missing', () {
    final audio = RadioAudio(outputs: () => const [codec], inputs: () => const [codec], output: () => (id: 'gone', name: 'Headphones'));
    addTearDown(audio.close);
    audio.hearCard('listed', (id: codec.id, name: codec.name), (_) {});
    expect(audio.hearsCard('listed'), isFalse);
    expect(audio.cardMissing('listed'), isFalse);

    audio.hearCard('unlisted', (id: 'bb', name: 'SignaLink'), (_) {});
    expect(audio.cardMissing('unlisted'), isTrue);
  });
}
