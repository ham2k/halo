// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operator's headphones and microphone, picked in Current Configuration
// under Audio Mixing, from the devices this computer lists.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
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
    expect(find.byType(StationAudioDevicePicker, skipOffstage: false), findsNWidgets(2));

    await services.cat.setOperatorHeadphones(device);
    expect(services.cat.operatorHeadphones?.id, isNotEmpty, reason: 'an empty id is the system default');
  });
}
