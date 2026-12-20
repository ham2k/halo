// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radio's own mic input in Device Configuration, where Audio Routing keeps transmit on the
// radio: named as the radio reports it, and picked from the inputs it offers.

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart' show OperatorAudio;
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_cat_radio.dart';
import '../support/halo_test_support.dart';

class _MicRig implements TransceiverSession, RadioMicInputSession {
  final picks = <String>[];
  @override
  void setMicInput(String input) => picks.add(input);

  @override
  void handleData(Uint8List chunk) {}
  @override
  void startUpdates() {}
  @override
  void stopUpdates() {}
  @override
  void setFrequency(double freqKHz) {}
  @override
  void setMode(String mode) {}
  @override
  void setPower(num watts) {}
  @override
  Duration? get expectedUpdateInterval => null;
  @override
  void teardown() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    try {
      HaloAudio.useNullBackend();
    } on StateError {
      // Chosen already by another test in this process.
    }
  });

  // Read as "Microphone on radio" alone, the row says nothing an operator whose radio takes the
  // wrong jack can act on; the inputs are the radio's own names, as its own controls show them.
  testWidgets('kept on the radio, Transmit Audio names the input in use and picks among the others', (tester) async {
    final rig = _MicRig();
    final fake = FakeRadio(session: () => rig);
    final harness = await makeHaLoServices(
      cat: (settings) {
        final radio = RadioService(settings.prefs, writeDelay: Duration.zero);
        addTearDown(radio.dispose);
        return fake.catService(settings, radio);
      },
    );
    final services = harness.services;
    await harness.settings.setExperimentEnabled('audio', true);
    await tester.runAsync(() => connectFakeRadio1(services.cat));
    await services.cat.setOperatorAudio(OperatorAudio.radio);
    (fake.sinks.single as RadioMicInputSink).reportMicInputs((current: 'BAL', offered: ['MIC', 'BAL', 'LINE', 'ACC']));
    tester.view.physicalSize = const Size(1000, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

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

    final inUse = st.audioMicInputOnRadio(input: 'BAL');
    expect(find.text(inUse, skipOffstage: false), findsOneWidget);
    final uuid = services.cat.nodes.single.uuid;
    expect(find.byKey(ValueKey('${st.transmitAudio}:$uuid:onRadio'), skipOffstage: false), findsNothing, reason: 'the picker, not the bare statement');
    await tester.ensureVisible(find.text(inUse));
    await tester.tap(find.text(inUse));
    await tester.pumpAndSettle();
    await tester.tap(find.text('LINE').last);
    await tester.pumpAndSettle();
    expect(rig.picks, ['LINE']);
  });
}
