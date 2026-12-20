// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where on the radio its own audio goes, named beside "Over network" in Device Configuration as
// the radio's session reports it.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart' show OperatorAudio;
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_cat_radio.dart';
import '../support/halo_test_support.dart';

/// The Audio dialog open on a connected radio that carries its own audio, heard here: what each
/// test speaks as the radio through [FakeRadio.sinks]' last.
Future<({FakeRadio fake, String uuid})> _openAudioDialog(WidgetTester tester) async {
  final fake = FakeRadio(carriesAudio: true);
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
  final uuid = services.cat.nodes.single.uuid;
  // Heard here, the radio reconnects to carry its audio: the session to speak as is the new one.
  await tester.runAsync(() async {
    await services.cat.setOperatorAudio(OperatorAudio.listen);
    while (fake.sinks.length < 2 || services.cat.stateFor(uuid).status != EquipmentStatus.connected) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
  });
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
  await tester.pump();
  final st = t.settings.station;
  await tester.ensureVisible(find.text(st.audioSetup));
  await tester.tap(find.text(st.audioSetup));
  await _settle(tester);
  return (fake: fake, uuid: uuid);
}

/// Heard here, the radio's row keeps a level meter moving, so nothing ever settles.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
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

  // A FlexRadio's DAX channel is given once the GUI client binds and the slice says its DAX, which
  // can be after the dialog is open: read only as the dialog drew, the row would keep saying
  // "Over network" with no channel until something else redrew it.
  testWidgets('a channel the radio gives after the dialog is open is named in it, and unnamed once let go', (tester) async {
    final (:fake, uuid: _) = await _openAudioDialog(tester);
    final st = t.settings.station;
    expect(find.text(st.audioOverNetwork, skipOffstage: false), findsOneWidget);
    final sink = fake.sinks.last as RadioAudioChannelSink;
    sink.reportAudioChannels((receive: st.flexDaxChannel(channel: '1'), talk: null));
    await _settle(tester);
    expect(find.text(st.audioOverNetworkOn(channel: st.flexDaxChannel(channel: '1')), skipOffstage: false), findsOneWidget);
    sink.reportAudioChannels(null);
    await _settle(tester);
    expect(find.text(st.audioOverNetwork, skipOffstage: false), findsOneWidget);
  });

  // A refused stream leaves its channel named, as the slice is still on it: without the problem
  // said beside it, the row reads as working.
  testWidgets("a problem with the radio's audio is said under its fields, and gone once it clears", (tester) async {
    final (:fake, :uuid) = await _openAudioDialog(tester);
    final st = t.settings.station;
    final said = find.byKey(ValueKey('audioProblem:$uuid'), skipOffstage: false);
    expect(said, findsNothing);
    (fake.sinks.last as RadioAudioChannelSink).reportAudioChannels((receive: st.flexDaxChannel(channel: '2'), talk: null));
    final problems = fake.sinks.last as AudioProblemSink;
    problems.reportAudioProblem(st.audioProblemStream);
    await _settle(tester);
    expect(tester.widget<Text>(said).data, st.audioProblemStream);
    problems.reportAudioProblem(null);
    await _settle(tester);
    expect(said, findsNothing);
  });
}
