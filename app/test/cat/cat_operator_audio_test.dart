// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Audio Routing (docs/design/audio.md § 11.4): the arrangement's answer to whether each direction
// goes through this computer, over each radio's own picks of which device.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    try {
      HaloAudio.useNullBackend();
    } on StateError {
      // Chosen already by another test in this process.
    }
  });

  // The trap: an answer that writes the picks. All on the radio would wipe the sound card a
  // radio is heard from, and Listen here would come back to nothing picked.
  test("an answer decides each direction, and the radio's picks come back with it", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    await cat.setRadio1(LocalRadio(rig.uuid));
    await cat.setHeardCard(rig.uuid, HaloAudio.playbackDevices().single);
    await cat.setTalkCard(rig.uuid, HaloAudio.captureDevices().single);
    expect(cat.operatorAudio, OperatorAudio.custom, reason: 'never answered: the picks as they are');
    expect(cat.heardCard(rig.uuid), isNotNull);

    await cat.setOperatorAudio(OperatorAudio.radio);
    expect(cat.heardCard(rig.uuid), isNull);
    expect(cat.talkCard(rig.uuid), isNull);

    await cat.setOperatorAudio(OperatorAudio.listen);
    expect(cat.heardCard(rig.uuid), isNotNull, reason: 'the card picked before is the one heard');
    expect(cat.talkCard(rig.uuid), isNull, reason: "the radio's own microphone");

    await cat.setOperatorAudio(OperatorAudio.here);
    expect(cat.talkCard(rig.uuid), isNotNull);
  });

  // The trap: never answered read as Custom alone. A radio with nothing picked routes as All on the
  // radio, which the row says, so a dialog answering Custom contradicts its own row and offers the
  // Custom device pickers for a setup nobody customised.
  test("never answered, a radio with nothing picked reads All on the radio, and one with a pick Custom", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    await cat.setRadio1(LocalRadio(rig.uuid));
    expect(cat.operatorAudio, OperatorAudio.radio);

    await cat.setHeardCard(rig.uuid, HaloAudio.playbackDevices().single);
    expect(cat.operatorAudio, OperatorAudio.custom, reason: 'the pick as it is');
    expect(cat.heardCard(rig.uuid), isNotNull, reason: 'Custom keeps it, where All on the radio would drop it');
  });

  // The trap: the answer kept per radio. Under SO2R one radio heard here and the other on its
  // speaker is no arrangement anyone works; Radio B answers nothing of its own.
  test("the answer is the arrangement's: radio1's, which SO2R's Radio B shares, and another radio has its own", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    await harness.settings.setExperimentEnabled('so2r', true);
    final left = await cat.addNode(typeKey: 'kenwood-serial', name: 'Left');
    final right = await cat.addNode(typeKey: 'kenwood-serial', name: 'Right');
    await cat.setRadio1(LocalRadio(left.uuid));
    await cat.setRadio2(right.uuid);
    await cat.setHeardCard(right.uuid, HaloAudio.playbackDevices().single);

    await cat.setOperatorAudio(OperatorAudio.radio);
    expect(cat.heardCard(right.uuid), isNull, reason: "Radio B follows radio1's answer");

    await cat.setRadio2(null);
    await cat.setRadio1(LocalRadio(right.uuid));
    expect(cat.operatorAudio, OperatorAudio.custom, reason: 'a radio picked alone has its own arrangement');
    expect(cat.heardCard(right.uuid), isNotNull);
  });

  // The trap: Listen here over a radio that never had its audio picked, heard nowhere. A
  // network radio's own audio is what listening here means for it.
  test("listening here hears a radio that streams its audio through that audio, with nothing picked", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    final flex = await cat.addNode(typeKey: 'flexradio-tcp', name: 'Flex', config: const {'host': 'flex.local', 'port': 4992, 'slice': '0'});
    await cat.setRadio1(LocalRadio(flex.uuid));
    expect(cat.offersReceiveAudio(flex.uuid), isTrue, reason: 'the case needs a radio that streams its audio');
    expect(cat.hearsInHalo(flex.uuid), isFalse);

    await cat.setOperatorAudio(OperatorAudio.listen);
    expect(cat.hearsInHalo(flex.uuid), isTrue);
    expect(cat.talksThroughHalo(flex.uuid), isFalse);
  });

  // The trap: the modems' audio sent to the headphones. An operator listening on the radio's
  // speaker would hear it twice, the computer's late, the moment Data went on.
  test("Data on opens a radio heard on its speaker for the modems alone, silent in the mix", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    await harness.settings.setExperimentEnabled('modem', true);
    final flex = await cat.addNode(typeKey: 'flexradio-tcp', name: 'Flex', config: const {'host': 'flex.local', 'port': 4992, 'slice': '0'});
    await cat.setRadio1(LocalRadio(flex.uuid));
    await cat.setOperatorAudio(OperatorAudio.radio);
    expect(cat.dataAnswer(flex.uuid), isNull);
    expect(cat.hearsInHalo(flex.uuid), isTrue, reason: 'Data is on until the operator answers None');

    await cat.setDataAnswer(flex.uuid, false);
    expect(cat.hearsInHalo(flex.uuid), isFalse);

    await cat.setDataAnswer(flex.uuid, true);
    expect(cat.hearsInHalo(flex.uuid), isTrue, reason: 'its audio reaches the engine, for the modems');
    expect(cat.operatorHears(flex.uuid), isFalse);
    expect(cat.heardThroughComputer(flex.uuid), isFalse, reason: 'no level of its own in the mix');
  });

  // The trap: two answers for one audio. Under All on this computer the operator already said
  // where the radio's transmit goes; a keyer playing into its own older pick would send the
  // messages somewhere else than their microphone, and asking again would let the two disagree.
  test("the computer's voice messages follow Transmit Audio under All on this computer, and ask otherwise", () async {
    final harness = await makeHaLoServices();
    final cat = harness.services.cat;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await cat.addNode(
      typeKey: 'kenwood-serial',
      name: 'Main Radio',
      config: {voiceOutputConfigKey: voiceDeviceToConfig(const AudioDevice(id: 'speakers', name: 'Speakers'))},
    );
    await cat.setRadio1(LocalRadio(rig.uuid));
    final codec = HaloAudio.captureDevices().single;
    await cat.setTalkCard(rig.uuid, codec);

    await cat.setOperatorAudio(OperatorAudio.here);
    expect(voiceDeviceFromConfig(cat.computerVoiceConfigFor(rig.uuid)[voiceOutputConfigKey])?.id, codec.id);
    expect(cat.keyer('A').voiceOutputFollowsTransmit, isNotNull);
    // What tells the radio's own codec from an interface on its jacks of the same name.
    expect(cat.computerVoiceConfigFor(rig.uuid)[radioAudioDevicesConfigKey], [codec.id]);

    await cat.setOperatorAudio(OperatorAudio.listen);
    expect(voiceDeviceFromConfig(cat.computerVoiceConfigFor(rig.uuid)[voiceOutputConfigKey])?.id, 'speakers', reason: "the keyer's own pick");
    expect(cat.keyer('A').voiceOutputFollowsTransmit, isNull);
  });
}
