// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Radio control's quick-access dialog (StationPanel's `compact` mode):
// current configuration and the current rig only, a Power field, no Add
// Equipment/Other Options, and a More Settings/Done footer.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/peer/peer_station_radios.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:ham2k_logger/views/station_rows.dart';

import '../support/fake_voice_audio.dart';
import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;

  setUp(() async {
    final harness = await makeHaLoServices();
    services = harness.services;
  });

  // The VFO's persist debounce, which a Power commit arms and which would
  // otherwise outlive the widget tree and fail the test on a pending timer.
  Future<void> settleVfoWrite(WidgetTester tester) => tester.runAsync(services.radio.flushPendingWrites);

  Widget wrap(Widget child) => TranslationProvider(
    child: MaterialApp(home: Scaffold(body: child)),
  );

  // The keying lines sit in the Audio, Band Scope, Keying & Data dialog, behind its row in Current
  // Configuration: a finder sees none of them before it opens.
  Future<void> openAudioSetup(WidgetTester tester) async {
    await tester.ensureVisible(find.text(t.settings.station.audioSetup));
    await tester.tap(find.text(t.settings.station.audioSetup));
    await tester.pumpAndSettle();
  }

  testWidgets('shows only the current rig, not other radios, and no Add Equipment', (tester) async {
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Second Radio');
    expect(services.cat.radio1, isNotNull, reason: 'newest addNode designates radio1');

    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    expect(find.text('Main Radio'), findsNothing, reason: 'radio1 is Second Radio, the newest added');
    // Once, in the Current Configuration band: the compact dialog lists no
    // inventory, and the band is where the rig in use is named.
    expect(find.text('Second Radio'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Add'), findsNothing);
  });

  // Changed while logging, the antenna belongs with the rig's other controls; above them, under
  // the rig, it is one more thing to scroll past to reach Power.
  testWidgets('lists the antenna under Radio Controls', (tester) async {
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    final antenna = find.widgetWithText(DropdownButtonFormField<String?>, 'Antenna');
    expect(antenna, findsOneWidget);
    expect(tester.getTopLeft(antenna).dy, greaterThan(tester.getTopLeft(find.text('Radio Controls')).dy));
  });

  // The route is how the operator checks a pick before making it, and the gear is often not
  // connected yet: a route shown only for a switch the app can set now would show for none.
  testWidgets("each antenna in the list shows its route, the switch unconnected", (tester) async {
    final radio = await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    final dipole = await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
    final yagi = await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi');
    final relay = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Coax relay');
    await services.cat.updateNode(
      relay.copyWith(
        config: {
          ...relay.config,
          'antennaNode_1': dipole.uuid,
          'antennaNode_2': yagi.uuid,
          'portName_2': 'Hex',
          'portFeeds_C': '${radio.uuid}/switch:ant/in:ANT',
        },
      ),
    );
    await services.cat.setDesignated(kCategoryAntenna, dipole.uuid);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(DropdownButtonFormField<String?>, 'Antenna'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(StationPill, 'ANT → Port 1'), findsWidgets);
    expect(find.widgetWithText(StationPill, 'ANT → Hex'), findsWidgets, reason: "the port by the operator's label");
    expect(find.text('None'), findsNothing, reason: 'a switch always has its radio port on some antenna');
  });

  // A radio wired through a switch is on what the switch reaches, and an antenna just added is on
  // no port yet: picked, the set would name an antenna no route puts it on. An unwired radio's
  // pick is just the pick, so it keeps Add New.
  for (final wired in [false, true]) {
    testWidgets("the antenna picker's Add New is there ${wired ? 'not ' : ''}on a radio ${wired ? '' : 'un'}wired through a switch", (tester) async {
      final radio = await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
      final dipole = await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
      if (wired) {
        final relay = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Coax relay');
        await services.cat.updateNode(
          relay.copyWith(config: {...relay.config, 'antennaNode_1': dipole.uuid, 'portFeeds_C': '${radio.uuid}/switch:ant/in:ANT'}),
        );
        expect(services.cat.antennasReachable(), isNotNull);
      }
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(DropdownButtonFormField<String?>, 'Antenna'));
      await tester.pumpAndSettle();
      expect(find.text(t.settings.station.addNewEquipment), wired ? findsNothing : findsWidgets);
    });
  }

  // Under SO2R both sets' antennas change while logging, so both sit with the rig's controls, Radio
  // B's named for it: two fields reading "Antenna" would leave the operator guessing which is which.
  testWidgets("Radio B's antenna sits under Radio Controls too, named for it", (tester) async {
    await services.settings.setExperimentEnabled('so2r', true);
    final cat = services.cat;
    final left = await cat.addNode(typeKey: 'placeholder-radio', name: 'Left Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final right = await cat.addNode(typeKey: 'placeholder-radio', name: 'Right Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    await cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
    // Held disconnected: picking a radio connects it, and a placeholder left connected keeps timers going past the test.
    await tester.runAsync(() async {
      await cat.setRadio1(LocalRadio(left.uuid));
      await cat.setRadio2(right.uuid);
      await pumpEventQueue();
      await cat.disconnect(left.uuid);
      await cat.disconnect(right.uuid);
    });
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    final controls = tester.getTopLeft(find.text('Radio Controls')).dy;
    for (final label in ['Antenna', 'Radio B Antenna']) {
      final field = find.widgetWithText(DropdownButtonFormField<String?>, label);
      expect(field, findsOneWidget, reason: label);
      expect(tester.getTopLeft(field).dy, greaterThan(controls), reason: label);
    }
  });

  // A switch whose radio port is linked to nothing is the shack half wired: each antenna still
  // says which port it is on, and the missing jack in front shows the operator what is unlinked.
  testWidgets('with the switch linked to no radio, each antenna still shows its port', (tester) async {
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    final dipole = await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
    final yagi = await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi');
    final relay = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Coax relay');
    await services.cat.updateNode(relay.copyWith(config: {...relay.config, 'antennaNode_1': dipole.uuid, 'antennaNode_2': yagi.uuid, 'portName_2': 'Hex'}));
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(DropdownButtonFormField<String?>, 'Antenna'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(StationPill, 'Port 1'), findsWidgets);
    expect(find.widgetWithText(StationPill, 'Hex'), findsWidgets);
    expect(find.text('None'), findsWidgets, reason: 'nothing says which antenna the radio is on, so None is an answer');
  });

  // The switch is part of the radio in use: a pick that goes nowhere because it is unconnected
  // has to be visible where the radio is, not only deep in the inventory.
  testWidgets('the switch the radio is wired through is listed under Current Configuration', (tester) async {
    final radio = await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    final dipole = await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole');
    final relay = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Coax relay');
    final spare = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Spare relay');
    await services.cat.updateNode(relay.copyWith(config: {...relay.config, 'antennaNode_1': dipole.uuid, 'portFeeds_C': '${radio.uuid}/switch:ant/in:ANT'}));
    expect(spare, isNotNull);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    final row = find.text('Coax relay');
    expect(row, findsOneWidget);
    expect(tester.getTopLeft(row).dy, lessThan(tester.getTopLeft(find.text('Radio Controls')).dy));
    expect(find.text('Spare relay'), findsNothing, reason: 'wired to nothing the radio uses');
  });

  testWidgets('hides Other Options entirely', (tester) async {
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    expect(find.text('Other Options'), findsNothing);
    expect(find.text('Track Station Info for each QSO'), findsNothing);
  });

  testWidgets('has no equipment row when no rig is designated', (tester) async {
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    expect(find.text('No equipment configured'), findsNothing, reason: 'compact mode never shows this message');
  });

  testWidgets('with no radio picked, tapping anywhere on the row opens the picker', (tester) async {
    // A row reading "No transceiver selected" has nothing to edit, so a tap
    // on it that only the small arrow answered would read as a dead row.
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
    await services.cat.setRadio1(null);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    await tester.tap(find.text('No transceiver selected'));
    await tester.pumpAndSettle();
    expect(find.text('Main Radio'), findsOneWidget, reason: 'the picker lists the station\'s radios');
  });

  group("a peer's radio driving the main VFO", () {
    const pick = PeerRadioSelection(deviceId: 'device-a', radioId: 'rig-1', deviceName: "VE1SK's iPad", radioName: 'FTDX10');

    testWidgets('heads the dialog as the Current Configuration', (tester) async {
      await services.cat.setRadio1(const PeerRadio(pick));

      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      // The trap: a peer's rig listed nowhere, while the logging panel
      // follows it, reads as no rig at all.
      expect(find.text('Current Configuration'), findsOneWidget);
      expect(find.text('FTDX10'), findsOneWidget);
      expect(find.text("On VE1SK's iPad"), findsOneWidget);
      // It drives vfoA, so it wears the pill a local rig in that role wears.
      expect(find.text('Main VFO'), findsOneWidget);
      // No peer is offering it in this test, and the row says so rather than
      // disappearing — the pick survives the peer walking away.
      expect(find.text('Not available'), findsOneWidget);
    });

    testWidgets('a tap on its row says where it is configured', (tester) async {
      await services.cat.setRadio1(const PeerRadio(pick));
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      await tester.tap(find.text('FTDX10'));
      await tester.pumpAndSettle();
      expect(find.text('FTDX10 is on another device'), findsOneWidget);
    });

    testWidgets('has nothing to connect, edit or unplug', (tester) async {
      await services.cat.setRadio1(const PeerRadio(pick));

      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      // Anchored on the peer's own row — its frame, which holds the buttons
      // in the margins beside the tile, not the tile itself: with no local
      // radio, a bare findsNothing for the plug passes just as well when the
      // row is not built at all.
      final row = find.ancestor(of: find.text('FTDX10'), matching: find.byType(CurrentRowFrame));
      expect(row, findsOneWidget);

      // The rig is plugged into the other device. A plug icon here would
      // offer a session this app cannot open, and the row is not a local
      // equipment record to edit or remove either.
      expect(find.descendant(of: row, matching: find.byIcon(MdiIcons.powerPlugOff)), findsNothing);
      expect(find.descendant(of: row, matching: find.byIcon(MdiIcons.powerPlug)), findsNothing);
      expect(find.descendant(of: row, matching: find.byIcon(MdiIcons.trashCanOutline)), findsNothing);
    });

    testWidgets('the CW Keying row names the peer that keys, and the dialog builds', (tester) async {
      // The row exists for a peer's key even on a device with no key
      // inventory of its own — the phone this feature is for — or its
      // operator can neither set the speed nor step off the peer's key. And
      // the pick shows the PEER: nothing is stored for a default, so a picker
      // reading the stored value alone says None while F1 keys over the link.
      await services.cat.setRadio1(const PeerRadio(pick));
      services.cat.noteOffer(pick.deviceId, pick.deviceName, const [PeerRadioOffer(id: 'rig-1', name: 'FTDX10', keysCw: true)]);

      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      await openAudioSetup(tester);

      expect(find.text('Keyer'), findsOneWidget);
      expect(find.text("Key on VE1SK's iPad"), findsOneWidget);
      expect(find.text('None selected'), findsNothing);
    });
  });

  // Recordings on this computer are recorded before the rig is on the desk:
  // a Phone Keying line that waits for a radio leaves nowhere to record them.
  testWidgets('with no radio, Phone Keying offers the computer', (tester) async {
    final audio = FakeVoiceAudio();
    services = (await makeHaLoServices(
      cat: (settings) => CatService(settings, voiceAudio: audio, voiceMessagesDirectory: () async => '/v'),
    )).services;
    await services.cat.selectVoiceKeyingSource(VoiceKeyingSource.computer);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    await openAudioSetup(tester);
    expect(find.text('Audio from this computer'), findsOneWidget);
  });

  // Words picked without their experiment are the audio they come with:
  // read as None, the operator's recordings stop playing the moment the
  // experiment goes off.
  testWidgets('Phone Keying offers audio and words only with its experiment', (tester) async {
    final audio = FakeVoiceAudio();
    services = (await makeHaLoServices(
      cat: (settings) => CatService(settings, voiceAudio: audio, voiceMessagesDirectory: () async => '/v'),
    )).services;
    await services.cat.selectVoiceKeyingSource(VoiceKeyingSource.words);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    await openAudioSetup(tester);
    expect(find.text('Audio from this computer'), findsOneWidget);
    await tester.tap(find.text('Audio from this computer'));
    await tester.pumpAndSettle();
    expect(find.text('Audio and words from this computer'), findsNothing);
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.done).last);
    await tester.pumpAndSettle();

    await services.settings.setExperimentEnabled('words', true);
    await tester.pumpWidget(wrap(StationPanel(key: UniqueKey(), services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    await openAudioSetup(tester);
    expect(find.text('Audio and words from this computer'), findsOneWidget);
  });

  // The trap: one Phone Keying line for two radios — Radio B left on its own
  // memories with no way to pick otherwise, or a pick made for it moving
  // radio1's.
  testWidgets('under SO2R, Radio B has a Phone Keying line of its own, named for its set', (tester) async {
    final audio = FakeVoiceAudio();
    services = (await makeHaLoServices(
      cat: (settings) => CatService(settings, voiceAudio: audio, voiceMessagesDirectory: () async => '/v'),
    )).services;
    await services.settings.setExperimentEnabled('so2r', true);
    final cat = services.cat;
    final left = await cat.addNode(typeKey: 'placeholder-radio', name: 'Left Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final right = await cat.addNode(typeKey: 'placeholder-radio', name: 'Right Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    // Held disconnected: picking a radio connects it, and a placeholder left connected keeps timers going past the test.
    await tester.runAsync(() async {
      await cat.setRadio1(LocalRadio(left.uuid));
      await cat.setRadio2(right.uuid);
      await pumpEventQueue();
      await cat.disconnect(left.uuid);
      await cat.disconnect(right.uuid);
    });
    await cat.keyer('B').selectVoiceKeyingSource(VoiceKeyingSource.computer);
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    await openAudioSetup(tester);

    // One per set, side by side in Voice Messages: unnamed, the two lines read as one choice twice.
    final st = t.settings.station;
    expect(find.text(st.so2rRadioName(radio: 'A', name: st.phoneKeying)), findsOneWidget);
    expect(find.text(st.so2rRadioName(radio: 'B', name: st.phoneKeying)), findsOneWidget);
    expect(find.text('Memories in Left Rig'), findsOneWidget, reason: "radio1's pick: its own memories");
    expect(find.text('Audio from this computer'), findsOneWidget, reason: "Radio B's pick: the computer");
    expect(find.bySemanticsLabel('Computer Audio'), findsOneWidget, reason: "the way to Radio B's sound devices, and only Radio B's");
  });

  testWidgets("under SO2R, each set's picker offers the other's radio, and picking it takes it", (tester) async {
    // The operator moves a rig between sets in one pick, rather than first
    // clearing it from the set that has it.
    await services.settings.setExperimentEnabled('so2r', true);
    final cat = services.cat;
    final left = await cat.addNode(typeKey: 'placeholder-radio', name: 'Left Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final right = await cat.addNode(typeKey: 'placeholder-radio', name: 'Right Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    // Held disconnected: picking a radio connects it, and a placeholder left connected keeps timers going past the test.
    await tester.runAsync(() async {
      await cat.setRadio1(LocalRadio(left.uuid));
      await cat.setRadio2(right.uuid);
      await pumpEventQueue();
      await cat.disconnect(left.uuid);
      await cat.disconnect(right.uuid);
    });
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    // Set B's picker: set A's always listed every rig.
    await tester.tap(find.bySemanticsLabel('Choose transceiver').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Left Rig').last);
    await tester.pumpAndSettle();
    expect(cat.radio2, left.uuid);
    expect(cat.radio1, isNull, reason: 'one rig never fills both roles');
    // The pick connected it: disconnected, its timers end with the test.
    await tester.runAsync(() => cat.disconnect(left.uuid));
    await tester.pumpAndSettle();
  });

  testWidgets("a radio picker marks each set's radio with the set's letter in place of the radio glyph", (tester) async {
    // What a pick will take from the other set has to be visible before it
    // is made.
    await services.settings.setExperimentEnabled('so2r', true);
    final cat = services.cat;
    final left = await cat.addNode(typeKey: 'placeholder-radio', name: 'Left Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final right = await cat.addNode(typeKey: 'placeholder-radio', name: 'Right Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    await cat.addNode(typeKey: 'placeholder-radio', name: 'Spare Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    // Held disconnected: picking a radio connects it, and a placeholder left connected keeps timers going past the test.
    await tester.runAsync(() async {
      await cat.setRadio1(LocalRadio(left.uuid));
      await cat.setRadio2(right.uuid);
      await pumpEventQueue();
      await cat.disconnect(left.uuid);
      await cat.disconnect(right.uuid);
    });
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Choose transceiver').first);
    await tester.pumpAndSettle();
    Finder glyphOf(String name) => find.descendant(
      of: find.ancestor(of: find.text(name).last, matching: find.byType(TransceiverRow)),
      matching: find.byType(TransceiverGlyph),
    );
    expect(tester.widget<TransceiverGlyph>(glyphOf('Left Rig')).set, 'A');
    expect(tester.widget<TransceiverGlyph>(glyphOf('Right Rig')).set, 'B');
    expect(tester.widget<TransceiverGlyph>(glyphOf('Spare Rig')).set, isNull, reason: 'on no set: the radio glyph');
  });

  testWidgets('under SO2R, the switcher is picked beside the button to its settings, which hold stereo and listening', (tester) async {
    await services.settings.setExperimentEnabled('so2r', true);
    final cat = services.cat;
    final left = await cat.addNode(typeKey: 'placeholder-radio', name: 'Left Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final right = await cat.addNode(typeKey: 'placeholder-radio', name: 'Right Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    final box = await cat.addNode(typeKey: 'otrsp-serial', name: 'SO2R Box');
    await cat.setRadio1(LocalRadio(left.uuid));
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();
    // Offstage too: More details holds the radio's key, and a folded
    // section stays mounted, so the switcher must be absent, not folded.
    expect(find.text('SO2R Switcher', skipOffstage: false), findsNothing, reason: 'two radios to switch between, or none');

    // Held disconnected: picking a radio connects it, and a placeholder left connected keeps timers going past the test.
    await tester.runAsync(() async {
      await cat.setRadio2(right.uuid);
      await pumpEventQueue();
      await cat.disconnect(left.uuid);
      await cat.disconnect(right.uuid);
    });
    await tester.pumpAndSettle();
    await openAudioSetup(tester);
    expect(find.text('SO2R Switcher'), findsOneWidget);
    final settingsButton = find.widgetWithIcon(IconButton, MdiIcons.tune).last;
    expect(tester.widget<IconButton>(settingsButton).onPressed, isNull, reason: 'with None picked there is nothing to set');

    // Held disconnected: a picked switcher is kept connected, and a serial
    // port this test has none of would leave its retries pending.
    await tester.runAsync(() => cat.disconnect(box.uuid));
    await cat.setSo2rSwitch(box.uuid);
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('SO2R Switcher settings'));
    await tester.pumpAndSettle();
    expect(find.text('Listen to the other radio while transmitting'), findsOneWidget);
    await tester.tap(find.text('Stereo: Radio A left, Radio B right'));
    await tester.pumpAndSettle();
    expect(services.settings.so2rStereo, isTrue);
    expect(find.widgetWithText(SwitchListTile, 'Stereo: Radio A left, Radio B right'), findsOneWidget);
    // Not on the page itself any more: the settings are the dialog's.
    await tester.tap(find.widgetWithText(TextButton, 'Done').last);
    await tester.pumpAndSettle();
    expect(find.text('Listen to the other radio while transmitting'), findsNothing);
  });

  group('CW keyer row', () {
    testWidgets('a capable radio, never connected, drives the whole row from what it CAN do', (tester) async {
      // Added, never connected — auto-designated as the key in use because
      // it can key and nothing else was. The trap this catches is laying the
      // row out from the LINK: everything below is a fact about the rig, and
      // an unplugged cable changes none of it.
      await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      await openAudioSetup(tester);

      expect(find.text('Memories in Bench Rig'), findsOneWidget, reason: "Phone Keying offers the rig's own memories");
      expect(find.text('CAT Keyer in Bench Rig'), findsOneWidget, reason: 'a radio in the key pick is its keyer');
    });

    testWidgets('a radio keying through its own CAT session draws ONE equipment row', (tester) async {
      // One rig, auto-designated both as radio1 and as the key in use — the
      // trap is drawing it a second time as "the keyer in use", which reads
      // as a shack with two identical radios on one address.
      await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
      expect(services.cat.isRadio1(services.cat.designatedKeyerNode!.uuid), isTrue, reason: 'sanity: one node fills both roles');

      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      // Once, in the Current Configuration band — the key pick names it as
      // 'CAT Keyer in Bench Rig', not a bare match.
      expect(find.text('Bench Rig'), findsOneWidget);
    });

    testWidgets('a keyer that is NOT the current rig keeps its own row', (tester) async {
      // The keyer added first, the rig second so the rig is radio1. The row
      // is this keyer's only reachable connect button in compact, so the
      // one-row rule above must narrow to the shared node and no further.
      final keyer = await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Keyer', config: placeholderRadioModel.variants.single.defaultConfig);
      await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Main Radio');
      await services.cat.setDesignated(kCategoryKey, keyer.uuid);
      expect(services.cat.isRadio1(keyer.uuid), isFalse, reason: 'sanity: the rig, not the keyer, drives the main VFO');

      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      expect(find.text('Bench Keyer'), findsOneWidget, reason: 'its equipment row; the key pick names it as CAT Keyer in ...');
      expect(find.byIcon(MdiIcons.powerPlugOff), findsNWidgets(2), reason: 'rig and keyer each connect from their own row');
    });
  });

  group('the current transceiver', () {
    // An IC-7300 on a USB serial adapter: its scope is the radio's own screen,
    // and its port is a long device path. Held disconnected: there is no such
    // port here, and its retries would outlive the test.
    Future<EquipmentNode> addIc7300(WidgetTester tester) async {
      final cat = services.cat;
      final node = await cat.addNode(
        typeKey: 'ic7300-serial',
        name: 'Shack 7300',
        config: {...cat.registry.typeFor('ic7300-serial')!.defaultConfig, 'port': '/dev/cu.usbserial-00F8E1EB0', 'baudRate': 19200},
      );
      await tester.runAsync(() => cat.disconnect(node.uuid));
      return node;
    }

    testWidgets('a serial port is clipped from the front, keeping the end that tells adapters apart', (tester) async {
      await addIc7300(tester);
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      // Clipped from the end, two adapters on one machine read alike as
      // "/dev/cu.usbse…"; the end of the path is what differs between them.
      // And only the port is clipped: clipping the whole line would spend
      // the cap on the driver's CI-V address and show no port at all.
      expect(find.text('…E1EB0 @ 19200 · CI-V 94'), findsOneWidget);
    });

    testWidgets('a radio with a scope of its own has no bandscope adjustment', (tester) async {
      // A Flex streams a panadapter apart from its front panel: nothing HaLo
      // does to it shows on the radio, so there is no choice to offer. More
      // details holds only its key, the radio's own keyer.
      final node = await services.cat.addNode(typeKey: 'flexradio-tcp', name: 'Shack Flex', config: {'host': 'flex.invalid', 'port': 4992});
      await tester.runAsync(() => services.cat.disconnect(node.uuid));
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();

      await openAudioSetup(tester);
      expect(find.text('Keyer'), findsOneWidget);
      expect(find.text('Automatically adjust bandscope', skipOffstage: false), findsNothing, reason: "the radio's editor holds it, never this dialog");
    });

    // The trap: Radio Volume only where the mix already is. An operator hearing the radio on its own
    // speaker has no mix, and so no volume, in the app.
    testWidgets("a radio heard on its own speaker shows its Radio Volume, with nothing through this computer, and it sets the radio's", (tester) async {
      final rig = await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
      await tester.runAsync(() => services.cat.connect(rig.uuid));
      addTearDown(() => services.cat.disconnect(rig.uuid));
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      expect(services.cat.stateFor(rig.uuid).radioVolumes, {RadioVolume.volume: 0.5});
      expect(find.text('Radio Volume'), findsNothing, reason: 'under the audio experiment, with the rest of Audio Mixing');

      await services.settings.setExperimentEnabled('audio', true);
      await tester.pumpAndSettle();
      expect(services.cat.radiosThroughComputer, isEmpty);
      expect(find.text('Radio Volume'), findsOneWidget);
      expect(find.text('Volume'), findsNothing, reason: "the mix's own volume waits for a radio heard through it");

      final row = find.ancestor(of: find.text('Radio Volume'), matching: find.byType(Row)).first;
      final track = tester.getRect(find.descendant(of: row, matching: find.byType(Slider)));
      await tester.tapAt(Offset(track.left + track.width * 0.9, track.center.dy));
      await tester.pumpAndSettle();
      expect(services.cat.stateFor(rig.uuid).radioVolumes[RadioVolume.volume], greaterThan(0.7), reason: 'the tap set the radio, and it read back');
    });

    testWidgets('the logged key sits beside the antenna while it is tracked; CW Keying stays in Audio, Band Scope, Keying & Data', (tester) async {
      // The trap: one pick for both, where recording the Bencher stops the
      // radio keying, or keying through the radio logs no key. A paddle keys
      // nothing: it is the key a contact logs, and shows only while logged.
      await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
      await services.cat.addNode(typeKey: 'key-none', name: 'Bencher');
      await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      expect(find.text('Key in Use'), findsNothing, reason: 'not logged, so not asked');
      await openAudioSetup(tester);
      expect(find.text('Keyer'), findsOneWidget);
      expect(find.text('Bencher'), findsNothing, reason: 'a paddle is no keyer');
      await tester.tap(find.text(t.common.done).last);
      await tester.pumpAndSettle();

      await services.settings.setTrackStationInfo(true);
      await services.settings.setStationInfoTrackedFields({'rig', 'key'});
      await tester.pumpWidget(wrap(StationPanel(key: UniqueKey(), services: services, compact: true, onMoreSettings: () {})));
      await tester.pumpAndSettle();
      expect(find.text('Key in Use'), findsOneWidget, reason: 'out of the fold, with nothing opened');
      expect(find.text('Bencher'), findsOneWidget, reason: 'the newest paddle is the one logged');
      expect(find.text('Keyer'), findsNothing, reason: 'what keys is no station info, so it stays in the dialog');
    });
  });

  testWidgets('an inventory radio says why its plug cannot connect, and is silent when there is nothing to say', (tester) async {
    // The inventory's plug connects radios that are not the current one,
    // whose failures show nowhere else: ErrorPolicy keeps an unreachable
    // radio off the screen because its row says so.
    final cat = services.cat;
    await cat.addNode(typeKey: 'kenwood-serial', name: 'Spare Rig');
    final failing = await cat.addNode(
      typeKey: 'placeholder-radio',
      name: 'Dead Rig',
      config: {...placeholderRadioModel.variants.single.defaultConfig, 'placeholderFailConnect': true},
    );
    final main = await cat.addNode(typeKey: 'placeholder-radio', name: 'Main Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    await tester.runAsync(() => cat.disconnect(main.uuid));
    await tester.runAsync(() => cat.connect(failing.uuid));
    expect(cat.stateFor(failing.uuid).status, EquipmentStatus.error, reason: 'sanity: the connect failed');

    await tester.pumpWidget(wrap(StationPanel(services: services)));
    await tester.pumpAndSettle();
    await openStationInventory(tester);
    await tester.tap(find.text('3 transceivers'));
    await tester.pumpAndSettle();

    expect(find.text('Not configured'), findsOneWidget, reason: "Spare Rig's row: why its plug is disabled");
    expect(find.text(cat.stateFor(failing.uuid).error!), findsOneWidget, reason: "Dead Rig's row: why its connect failed");
    final mainRow = find.ancestor(of: find.text('Main Rig').last, matching: find.byType(ListTile));
    expect(tester.widget<ListTile>(mainRow).subtitle, isNull, reason: 'nothing to say, so the name centres');
  });

  testWidgets('the station\'s rows carry a plug, and the inventory\'s do not', (tester) async {
    // The inventory shows how each device stands; connecting is the
    // station's, and a plug on both rows for one radio would put the control
    // in two places.
    final cat = services.cat;
    for (final name in ['Rig A', 'Rig B']) {
      final node = await cat.addNode(typeKey: 'placeholder-radio', name: name, config: placeholderRadioModel.variants.single.defaultConfig);
      await tester.runAsync(() => cat.disconnect(node.uuid));
    }
    await tester.pumpWidget(wrap(StationPanel(services: services)));
    await tester.pumpAndSettle();
    await openStationInventory(tester);
    await tester.tap(find.text('2 transceivers'));
    await tester.pumpAndSettle();

    // Wherever the page is scrolled to: opening the inventory can take the current row off screen.
    expect(find.byIcon(MdiIcons.powerPlugOff, skipOffstage: false), findsOneWidget, reason: 'the current row only');
  });

  testWidgets('Power field persists to the VFO on submit', (tester) async {
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    expect(services.radio.vfoA.power, isNull);
    expect(find.text('Watts'), findsOneWidget, reason: 'unit label after the field');
    await tester.enterText(find.widgetWithText(TextFormField, 'Power'), '100');
    expect(services.radio.vfoA.power, isNull, reason: 'not committed until submit');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await settleVfoWrite(tester);

    expect(services.radio.vfoA.power, 100);
  });

  testWidgets('Power field commits on losing focus, not just on submit', (tester) async {
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Power'), '50');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    await settleVfoWrite(tester);

    expect(services.radio.vfoA.power, 50);
  });

  testWidgets('typing does not rebuild the field mid-entry (no per-keystroke remount)', (tester) async {
    await tester.pumpWidget(wrap(StationPanel(services: services, compact: true, onMoreSettings: () {})));
    await tester.pumpAndSettle();

    final field = find.widgetWithText(TextFormField, 'Power');
    await tester.enterText(field, '1');
    await tester.pump();
    // A per-keystroke commit-and-remount (the ValueKey bug) would have
    // pushed '1' to settings already and swapped in a fresh Element/
    // FocusNode — losing focus after the first digit. Still focused here
    // means the rest of a multi-digit value can land in the same field.
    expect(services.radio.vfoA.power, isNull);
    await tester.enterText(field, '15');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await settleVfoWrite(tester);

    expect(services.radio.vfoA.power, 15);
  });

  testWidgets('footer: More Settings fires the callback, Done pops the pane', (tester) async {
    var moreSettingsTapped = false;
    await tester.pumpWidget(
      wrap(
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => Dialog(
                child: StationPanel(services: services, compact: true, onMoreSettings: () => moreSettingsTapped = true),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('More Settings'));
    await tester.pumpAndSettle();
    expect(moreSettingsTapped, isTrue);

    // Still open — this test's onMoreSettings doesn't pop, unlike the real
    // logging_panel.dart wiring, so Done is exercised as a separate action.
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(StationPanel), findsNothing);
  });
}
