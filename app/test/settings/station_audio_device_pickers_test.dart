// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operator's headphones and microphone, picked in Current Configuration's
// Audio, Band Scope, Keying & Data from the devices this computer lists, and the row's
// account of where the station is heard, talked through and keyed.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart' show OperatorAudio;
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:ham2k_logger/views/station_panel_audio.dart';
import 'package:material_ui/material_ui.dart';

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

  // The null backend's one device has an id of all zero bytes, as the first
  // device of a backend that numbers them has. A select needs each row's
  // value to be its own: that device's must not be the system default's.
  testWidgets('a device whose id is all zeros is listed beside the system default, and picked as itself', (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    final device = HaloAudio.playbackDevices().single;
    await services.cat.setHeardCard(rig.uuid, device);
    expect(services.cat.radiosThroughComputer, isNotEmpty);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text(t.settings.station.audioSetup));
    await tester.tap(find.text(t.settings.station.audioSetup));
    await tester.pumpAndSettle();
    expect(find.byType(StationAudioDevicePicker, skipOffstage: false), findsNWidgets(2));

    await services.cat.setOperatorHeadphones(device);
    expect(services.cat.operatorHeadphones?.id, isNotEmpty, reason: 'an empty id is the system default');
  });

  // The row's second line is all an operator sees of the setup until they open it: a pick it
  // misreads (heard taken for talked, or the radio's own key for one on this computer) tells
  // them the station works in a way it does not.
  testWidgets('the row says where the radio is heard and talked through, and what this computer keys', (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await services.cat.addNode(typeKey: 'ic7300-serial', name: 'Main Radio');
    expect(services.cat.localRadio1, rig.uuid);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    final st = t.settings.station;
    Future<void> says(String line) async {
      await tester.pumpAndSettle();
      expect(find.text(line, skipOffstage: false), findsOneWidget);
    }

    await says(st.audioSetupAllOnRadio);
    await services.cat.setHeardCard(rig.uuid, HaloAudio.playbackDevices().single);
    await says(st.audioSetupListenHere);
    await services.cat.setTalkCard(rig.uuid, HaloAudio.captureDevices().single);
    await says(st.audioSetupAllHere);
    final keyer = await services.cat.addNode(typeKey: 'winkeyer-serial', name: 'WK');
    await services.cat.setDesignated(kCategoryKey, keyer.uuid);
    await says(st.audioSetupPlusCw(audio: st.audioSetupAllHere));
    expect(services.cat.isKeyerNode(rig), isTrue, reason: 'the radio must be a key the row can be asked about');
    await services.cat.setDesignated(kCategoryKey, rig.uuid);
    await says(st.audioSetupAllHere);
  });

  // The trap: modems running on the radio with the row silent about them. Data is on until
  // answered, so a station with the modems' experiment sends data from here before anyone
  // opens the dialog, and the row must say so.
  testWidgets("the row says data goes through here while a radio's Data is on, and not once it is None", (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('modem', true);
    final rig = await services.cat.addNode(typeKey: 'ic7300-serial', name: 'Main Radio');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final st = t.settings.station;
    expect(find.text(st.audioSetupPlusData(audio: st.audioSetupAllOnRadio), skipOffstage: false), findsOneWidget);
    await services.cat.setDataAnswer(rig.uuid, false);
    await tester.pumpAndSettle();
    expect(find.text(st.audioSetupAllOnRadio, skipOffstage: false), findsOneWidget);
  });

  // The trap: the answer asked and the device rows left as they were. Under All on the radio a
  // Receive Audio row still naming its card would offer to hear the radio here against the answer
  // just given; the pick itself must survive, for the answer that uses it again.
  testWidgets('answering Audio Routing leaves the devices only the directions it sends through here', (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await services.cat.addNode(typeKey: 'ic7300-serial', name: 'Main Radio');
    final card = HaloAudio.captureDevices().single;
    await services.cat.setHeardCard(rig.uuid, card);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final st = t.settings.station;
    await tester.ensureVisible(find.text(st.audioSetup));
    await tester.tap(find.text(st.audioSetup));
    await tester.pumpAndSettle();
    final over = st.audioOverDevice(device: card.name);
    expect(find.text(over, skipOffstage: false), findsOneWidget);
    expect(find.text(st.audioSpeakerOnRadio, skipOffstage: false), findsNothing);

    Future<void> answer(String label) async {
      await tester.tap(find.byType(DropdownButtonFormField<OperatorAudio>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    await answer(st.audioSetupAnswerRadio);
    expect(services.cat.operatorAudio, OperatorAudio.radio);
    expect(find.text(over, skipOffstage: false), findsNothing);
    // Kept on the radio, each direction says where it is, even one with no device to pick.
    expect(find.text(st.audioSpeakerOnRadio, skipOffstage: false), findsOneWidget);
    expect(find.text(st.audioMicrophoneOnRadio, skipOffstage: false), findsOneWidget);

    await answer(st.audioSetupAnswerListen);
    // Settled by the pick, the device is said as where the audio goes, and still opens to the
    // cards: a pairing made on its own can be the wrong one.
    final stated = find.byKey(ValueKey('${st.receiveAudio}:${rig.uuid}:card:${card.id}:stated'), skipOffstage: false);
    expect(
      find.descendant(of: stated, matching: find.text(over)),
      findsOneWidget,
      reason: 'the card picked before is back',
    );
    await tester.ensureVisible(stated);
    await tester.tap(stated);
    await tester.pumpAndSettle();
    expect(find.text(card.name), findsWidgets, reason: 'the cards to change it to');
    await tester.tap(find.text(card.name).last);
    await tester.pumpAndSettle();
    expect(find.text(st.audioOnTheRadio, skipOffstage: false), findsNothing, reason: 'On the radio is no device under an answer');
    expect(find.text(st.audioSetupListenHere, skipOffstage: false), findsOneWidget, reason: "the row behind says the answer");
    // There is no other way to key it to offer: said, not asked.
    expect(find.text(st.audioPttOverCat(transport: st.transports.usbSerial), skipOffstage: false), findsOneWidget);
  });

  // Audio Mixing is a button at the end of the Audio row, not a row of its own: it must open the
  // mix, and say on its face that the mix is muted, since a mute outlives the launch.
  testWidgets("the Audio row's mixer button opens the mix, and reads as muted while it is", (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await services.cat.addNode(typeKey: 'ic7300-serial', name: 'Main Radio');
    await services.cat.setRadio1(LocalRadio(rig.uuid));
    await services.cat.setHeardCard(rig.uuid, HaloAudio.captureDevices().single);
    await services.cat.setOperatorAudio(OperatorAudio.listen);
    await services.cat.setMixVolumeMuted(true);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: StationPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final st = t.settings.station;
    expect(find.text(st.audioMixing), findsNothing, reason: 'no Audio Mixing row');
    final button = find.bySemanticsLabel(st.audioMixingMuted(muted: st.audioMixAllMuted));
    expect(button, findsOneWidget);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text(st.audioMixing), findsOneWidget, reason: "the dialog's title");
    expect(find.text(st.audioVolume), findsOneWidget);
  });
}
