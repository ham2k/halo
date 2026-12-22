// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operator's microphone held open between overs on a radio in a phone
// mode (docs/design/audio.md § 5): opening it at every key clips the first
// syllable and flips a Bluetooth headset between profiles, and leaving it
// open anywhere else shows the system listening for nothing.

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/audio/radio_audio.dart';
import 'package:ham2k_logger/services/cat/driver.dart' show TalkRoute;

void main() {
  setUpAll(() {
    try {
      HaloAudio.useNullBackend();
    } on StateError {
      // Chosen already by another test in this process.
    }
  });

  // Hex, as the engine writes a device's id: the null backend opens it as
  // the one device it has.
  const deskMic = AudioDevice(id: 'de5c00', name: 'Desk Mic', channels: 1);
  late RadioAudio audio;
  late Set<String> holding;

  /// How often the picked microphone was looked for: once per open.
  late int opens;

  /// Whether the device stops delivering, as one the system left started
  /// after a sleep does: its count frozen.
  late bool stalled;
  ({String? id, String? name})? picked;

  setUp(() {
    holding = {'phone-rig'};
    picked = null;
    opens = 0;
    stalled = false;
    audio = RadioAudio(
      outputs: () => const [],
      inputs: () {
        opens++;
        return const [deskMic];
      },
      microphone: () => picked,
      holdsMicrophone: holding.contains,
      microphoneFrames: (microphone) => stalled ? 7 : microphone.framesIn,
    );
    addTearDown(audio.close);
  });

  /// The microphone endpoint an over is routed from now, as the loop
  /// measurement lists it.
  AudioEndpoint? microphone() => audio.loopEndpoints.where((e) => e.role == LoopRole.microphone).map((e) => e.endpoint).firstOrNull;

  TalkRoute over(String radio) {
    final link = audio.talkLink(radio: radio);
    return link.speak(link.engine.addPulled(gated: true), why: (reason) => fail(reason))!;
  }

  /// [microphone] for an over on [radio], ended again at once.
  AudioEndpoint? microphoneOf(String radio) {
    final live = over(radio);
    final endpoint = microphone();
    live.close();
    return endpoint;
  }

  test('an over on a radio that holds it leaves the microphone open for the next, which reuses it', () {
    fakeAsync((async) {
      final first = microphoneOf('phone-rig');
      expect(audio.microphoneOpen, isTrue);
      async.elapse(const Duration(minutes: 4));
      // Opened again, a Bluetooth headset would switch profiles under the
      // operator's voice at every key.
      expect(identical(microphoneOf('phone-rig'), first), isTrue);
      // Each over starts the hold again.
      async.elapse(const Duration(minutes: 4));
      expect(audio.microphoneOpen, isTrue);
      async.elapse(const Duration(minutes: 1));
      expect(audio.microphoneOpen, isFalse);
      expect(first!.isClosed, isTrue);
    });
  });

  test('an over on a radio that does not hold it closes the microphone with it', () {
    over('cw-rig').close();
    expect(audio.microphoneOpen, isFalse);
  });

  test('the microphone stays open through an over, whatever the radio', () {
    final live = over('cw-rig');
    expect(audio.microphoneOpen, isTrue);
    // A review mid-over that closed it would cut the operator off the air.
    audio.reviewMicrophoneHold();
    expect(audio.microphoneOpen, isTrue);
    live.close();
    expect(audio.microphoneOpen, isFalse);
  });

  test('a held microphone closes once its radio no longer holds it', () {
    over('phone-rig').close();
    holding.clear();
    audio.reviewMicrophoneHold();
    expect(audio.microphoneOpen, isFalse);
  });

  test('a held microphone closes once another is picked', () {
    final first = microphoneOf('phone-rig');
    picked = (id: deskMic.id, name: deskMic.name);
    audio.reviewMicrophoneHold();
    expect(audio.microphoneOpen, isFalse);
    expect(first!.isClosed, isTrue);
  });

  test('the next over opens the microphone picked since, though nothing reviewed the hold', () {
    final first = microphoneOf('phone-rig');
    picked = (id: deskMic.id, name: deskMic.name);
    final next = microphoneOf('phone-rig');
    // Reused, the over would go out from the microphone the operator just
    // turned away from.
    expect(identical(next, first), isFalse);
    expect(first!.isClosed, isTrue);
    expect(next!.isClosed, isFalse);
  });

  test('a live over keeps its microphone when another is picked, and so does an over beside it', () {
    final live = over('phone-rig');
    final first = microphone();
    picked = (id: deskMic.id, name: deskMic.name);
    // SO2R's second radio keyed alongside: reopening here would close the
    // first over's microphone under it.
    final beside = over('phone-rig');
    expect(identical(microphone(), first), isTrue);
    expect(first!.isClosed, isFalse);
    beside.close();
    live.close();
    // Its pick no longer what is held, it is not kept for the next over.
    expect(audio.microphoneOpen, isFalse);
  });

  test('a microphone held between overs is no part of the loop latency measurement', () {
    // Listed, its probe would hear the room while the measurement waits for
    // quiet, and the run would read no end legs.
    final live = over('phone-rig');
    expect(microphone(), isNotNull);
    live.close();
    expect(audio.microphoneOpen, isTrue);
    expect(microphone(), isNull);
  });

  test('a voice message opens it ahead of the over, only on a radio that holds it', () {
    fakeAsync((async) {
      picked = (id: deskMic.id, name: deskMic.name);
      audio.warmMicrophone('cw-rig', why: (reason) => fail(reason));
      expect(audio.microphoneOpen, isFalse);
      audio.warmMicrophone('phone-rig', why: (reason) => fail(reason));
      expect(audio.microphoneOpen, isTrue);
      expect(opens, 1);
      over('phone-rig').close();
      // The break-in is what it was opened for: opened again, the device
      // would switch profiles under it.
      expect(opens, 1);
      async.elapse(RadioAudio.microphoneHold);
      expect(audio.microphoneOpen, isFalse);
    });
  });

  test('a held microphone that stopped delivering is opened again for the next over', () async {
    stalled = true;
    final first = microphoneOf('phone-rig');
    await Future<void>.delayed(RadioAudio.microphoneSilentFor * 1.2);
    final next = microphoneOf('phone-rig');
    // Reused, every over would go out as silence, with nothing to say so.
    expect(identical(next, first), isFalse);
    expect(first!.isClosed, isTrue);
  });

  test('a held microphone still delivering is reused, though nothing routes it between overs', () async {
    final first = microphoneOf('phone-rig');
    await Future<void>.delayed(RadioAudio.microphoneSilentFor * 1.2);
    expect(identical(microphoneOf('phone-rig'), first), isTrue);
  });

  test('an over closed twice ends once', () {
    // K4 and Flex each close their route on more than one path: a second
    // close counted as another over's end would close the microphone under
    // a live one.
    final first = over('cw-rig');
    final second = over('cw-rig');
    first.close();
    first.close();
    expect(audio.microphoneOpen, isTrue);
    second.close();
    expect(audio.microphoneOpen, isFalse);
  });
}
