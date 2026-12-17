// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operator's headphones and microphone, picked in Current Configuration's
// Audio, CW and Data from the devices this computer lists, and the row's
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

  // The trap: the answer asked and the device rows left as they were. Under All on the radio a
  // Receive Audio row still naming its card would offer to hear the radio here against the answer
  // just given; the pick itself must survive, for the answer that uses it again.
  testWidgets('answering Audio Routing leaves the devices only the directions it sends through here', (tester) async {
    final harness = await makeHaLoServices();
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    final rig = await services.cat.addNode(typeKey: 'ic7300-serial', name: 'Main Radio');
    final card = HaloAudio.playbackDevices().single;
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
    expect(find.text(card.name, skipOffstage: false), findsOneWidget);
    expect(find.text(st.audioNotUsed, skipOffstage: false), findsNothing);

    Future<void> answer(String label) async {
      await tester.tap(find.byType(DropdownButtonFormField<OperatorAudio>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    await answer(st.audioSetupAnswerRadio);
    expect(services.cat.operatorAudio, OperatorAudio.radio);
    expect(find.text(card.name, skipOffstage: false), findsNothing);
    expect(find.text(st.audioNotUsed, skipOffstage: false), findsOneWidget);

    await answer(st.audioSetupAnswerListen);
    expect(find.text(card.name, skipOffstage: false), findsOneWidget, reason: 'the card picked before is back');
    expect(find.text(st.audioOnTheRadio, skipOffstage: false), findsNothing, reason: 'On the radio is no device under an answer');
    expect(find.text(st.audioSetupListenHere, skipOffstage: false), findsOneWidget, reason: "the row behind says the answer");
  });
}
