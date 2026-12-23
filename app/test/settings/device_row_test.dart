// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every device row in Station Configuration reads the same way: how it is
// connected (top right) and where (bottom right) in the link's colour, what
// it is doing or why it is not on the bottom left, a plug only in the
// station, and a grey glyph in the inventory for what the station does not use.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/so2r_audio.dart';
import 'package:ham2k_logger/views/equipment_glyphs.dart';
import 'package:ham2k_logger/views/station_rows.dart';

void main() {
  final registry = EquipmentRegistry();
  late ThemeData theme;

  Widget wrap(Widget child) => TranslationProvider(
    child: MaterialApp(
      home: Builder(
        builder: (context) {
          theme = Theme.of(context);
          return Scaffold(body: SizedBox(width: 700, child: child));
        },
      ),
    ),
  );

  Color? colorOf(WidgetTester tester, Finder text) =>
      tester.widget<Text>(text).style?.color ?? tester.widget<RichText>(find.descendant(of: text, matching: find.byType(RichText))).text.style?.color;
  Color? iconColor(WidgetTester tester, IconData icon) => tester.widget<Icon>(find.byIcon(icon)).color;

  Color? transportColor(WidgetTester tester) => tester.widget<Icon>(find.descendant(of: find.byType(TransportIcons), matching: find.byType(Icon))).color;

  EquipmentTile tile(String typeKey, EquipmentState state, {bool plug = true, bool inStation = true, So2rAudio? so2rAudio, String name = 'Device'}) =>
      EquipmentTile(
        node: EquipmentNode(uuid: 'n', typeKey: typeKey, name: name, config: const {'host': 'shack.local', 'port': 9007}),
        type: registry.typeFor(typeKey),
        state: state,
        displayName: name,
        isMainVfo: false,
        onEdit: () {},
        onRemoveUnknown: () {},
        onConnect: () {},
        onDisconnect: () {},
        plug: plug,
        inStation: inStation,
        so2rAudio: so2rAudio,
      );

  const address = 'flex.local:4992';
  TransceiverRow radio(EquipmentState state) =>
      TransceiverRow(name: 'Flex', connection: address, transportType: registry.typeFor('flexradio-tcp'), selected: true, state: state);

  group('how the link stands is the colour of how and where it is connected', () {
    // One colour for the glyph and the address: a row whose two halves said
    // different things would leave the operator to work out which is right.
    testWidgets('green while connected, with what the radio is doing on the left', (tester) async {
      await tester.pumpWidget(
        wrap(
          radio(
            const EquipmentState(
              status: EquipmentStatus.connected,
              vfo: VfoReading(freqKHz: 14074, mode: 'USB'),
            ),
          ),
        ),
      );
      final green = connectedGreen(theme);
      expect(colorOf(tester, find.text(address)), green);
      expect(transportColor(tester), green);
      expect(find.textContaining('14.074'), findsOneWidget);
      expect(find.text('Connected'), findsNothing, reason: 'green says it, and the word would take the reading\'s room');
    });

    testWidgets('red when it failed, with why on the left', (tester) async {
      await tester.pumpWidget(wrap(radio(const EquipmentState(status: EquipmentStatus.error, error: 'No answer from flex.local'))));
      expect(colorOf(tester, find.text(address)), theme.colorScheme.error);
      expect(transportColor(tester), theme.colorScheme.error);
      expect(colorOf(tester, find.text('No answer from flex.local')), theme.colorScheme.error);
    });

    // Connected but silent: the frequency shown may be minutes old, and a
    // green row would vouch for it.
    testWidgets('red when it stopped answering', (tester) async {
      await tester.pumpWidget(wrap(radio(const EquipmentState(status: EquipmentStatus.connected, stale: true))));
      expect(colorOf(tester, find.text(address)), theme.colorScheme.error);
      expect(find.text('Not responding'), findsOneWidget);
    });

    testWidgets('grey while disconnected, with nothing on the left', (tester) async {
      await tester.pumpWidget(wrap(radio(const EquipmentState())));
      expect(colorOf(tester, find.text(address)), theme.colorScheme.onSurfaceVariant);
      expect(find.text('Not connected'), findsNothing);
    });
  });

  group('the inventory', () {
    // The inventory says how each device stands; connecting is the station's
    // and the editor's, so a plug there would be a second place to do it.
    testWidgets('has no plug, and the station does', (tester) async {
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(), plug: false)));
      expect(find.byIcon(MdiIcons.powerPlugOff), findsNothing);
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState())));
      expect(find.byIcon(MdiIcons.powerPlugOff), findsOneWidget);
    });

    testWidgets('greys the glyph of what the station does not use', (tester) async {
      final icon = iconForCategory(kCategoryRotator);
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(), plug: false, inStation: false)));
      final grey = iconColor(tester, icon);
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(), plug: false)));
      expect(iconColor(tester, icon), theme.colorScheme.primary);
      expect(grey, isNot(theme.colorScheme.primary));
    });
  });

  // Two lines, always: a version or serial a driver noted says nothing about
  // how the device is doing, and a failure is said on the second line.
  testWidgets('has no line under the second for what the driver noted', (tester) async {
    await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(status: EquipmentStatus.connected, diagnostic: 'v4.1.16 · s/n 00-00-00'))));
    expect(find.textContaining('v4.1.16'), findsNothing);
  });

  // The name is what a row is read by, and what it is doing is live: each
  // drawn as the radio's are, whatever the device.
  testWidgets('names the device in bold, and says what it is doing in bold accent', (tester) async {
    await tester.pumpWidget(
      wrap(
        tile(
          'simulated-rotator',
          const EquipmentState(status: EquipmentStatus.connected, rotator: RotatorPosition(azimuth: 90)),
          name: 'Tower',
        ),
      ),
    );
    expect(tester.widget<Text>(find.text('Tower')).style?.fontWeight, FontWeight.bold);
    final reading = tester.widget<Text>(find.text('90° az')).style;
    expect(reading?.fontWeight, FontWeight.w600);
    expect(reading?.color, HaloTokens.of(tester.element(find.text('Tower')))['accent']);
  });

  group('what a connected device is doing, in a few words', () {
    testWidgets('a rotator, where it points', (tester) async {
      await tester.pumpWidget(
        wrap(tile('simulated-rotator', const EquipmentState(status: EquipmentStatus.connected, rotator: RotatorPosition(azimuth: 245, elevation: 30)))),
      );
      expect(find.text('245° az · 30° el'), findsOneWidget);
    });

    testWidgets('a switch, which antenna each radio port is on', (tester) async {
      await tester.pumpWidget(
        wrap(
          tile(
            'antenna-genius-tcp',
            const EquipmentState(
              status: EquipmentStatus.connected,
              switchAntennas: [
                SwitchAntenna(key: '1', name: 'Yagi'),
                SwitchAntenna(key: '2', name: 'Dipole'),
              ],
              switchPorts: [
                SwitchPort(key: '1', label: 'A', selectedAntennaKey: '1'),
                SwitchPort(key: '2', label: 'B'),
              ],
            ),
          ),
        ),
      );
      expect(find.text('A: Yagi · B: None'), findsOneWidget);
    });

    testWidgets('an amplifier, operate or standby and its band', (tester) async {
      await tester.pumpWidget(
        wrap(
          tile(
            'spe-expert-serial',
            const EquipmentState(
              status: EquipmentStatus.connected,
              amplifier: AmplifierStatus(model: '1.5K', operate: true, transmitting: false, input: 1, level: AmplifierLevel.high, band: '20m'),
            ),
          ),
        ),
      );
      expect(find.text('Operate · 20m'), findsOneWidget);
    });

    testWidgets('an SO2R box, what it puts in the operator\'s ears', (tester) async {
      await tester.pumpWidget(wrap(tile('otrsp-serial', const EquipmentState(status: EquipmentStatus.connected), so2rAudio: So2rAudio.stereoB)));
      expect(find.text('Stereo, B in focus'), findsOneWidget);
    });

    // An antenna the switch has not named yet is still an antenna: "None"
    // would say the radio is on nothing.
    testWidgets('a switch port on an antenna it has not named yet, by its key', (tester) async {
      await tester.pumpWidget(
        wrap(
          tile(
            'antenna-genius-tcp',
            const EquipmentState(
              status: EquipmentStatus.connected,
              switchPorts: [SwitchPort(key: '1', label: 'A', selectedAntennaKey: '3')],
            ),
          ),
        ),
      );
      expect(find.text('A: 3'), findsOneWidget);
    });

    // A tripped amplifier is not amplifying: drawn as a reading, it would
    // read as calmly as "Operate · 20m".
    testWidgets('an amplifier alarm, in red on a red link', (tester) async {
      await tester.pumpWidget(
        wrap(
          tile(
            'spe-expert-serial',
            const EquipmentState(
              status: EquipmentStatus.connected,
              amplifier: AmplifierStatus(model: '1.5K', operate: true, transmitting: false, input: 1, level: AmplifierLevel.high, alarm: AmplifierAlarm.swr),
            ),
          ),
        ),
      );
      final alarm = find.textContaining('Alarm');
      expect(alarm, findsOneWidget);
      expect(colorOf(tester, alarm), theme.colorScheme.error);
      expect(transportColor(tester), theme.colorScheme.error);
    });

    // Green against grey is all that would tell a connected keyer from one
    // that is not, and that is nothing to someone who cannot see the colour.
    testWidgets('that it is connected, where it has nothing to say', (tester) async {
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(status: EquipmentStatus.connected))));
      expect(find.text('Connected'), findsOneWidget);
    });

    // The Location From picker draws GPS receivers with the radios' row: a
    // radio's frequency readout there would be an empty space.
    testWidgets('a GPS receiver in a picker, what it has heard', (tester) async {
      await tester.pumpWidget(
        wrap(
          TransceiverRow(
            name: 'Puck',
            connection: '/dev/cu.gps',
            category: kCategoryGps,
            selected: false,
            onSelect: () {},
            state: const EquipmentState(status: EquipmentStatus.connected),
          ),
        ),
      );
      expect(find.text('Waiting for NMEA data'), findsOneWidget);
    });

    // A reading kept from before the link went down is not what it is doing.
    testWidgets('nothing while it is not connected', (tester) async {
      await tester.pumpWidget(wrap(tile('simulated-rotator', const EquipmentState(rotator: RotatorPosition(azimuth: 245)))));
      expect(find.textContaining('245°'), findsNothing);
    });
  });

  // Rows of different kinds stacked on one page: a label even a few pixels off
  // the others' column reads as a row that belongs to something else. ListTile's
  // own leading width and title gap are the trap, so every row overrides both.
  group('every row starts its label in one column', () {
    double labelLeft(WidgetTester tester, String label) => tester.getTopLeft(find.text(label)).dx;

    for (final inset in [16.0, 60.0]) {
      testWidgets('in the station, with a ${inset.toInt()}px row inset', (tester) async {
        await tester.pumpWidget(
          wrap(
            ListTileTheme(
              contentPadding: EdgeInsets.symmetric(horizontal: inset),
              child: Column(
                children: [
                  CurrentTransceiverTile(
                    displayName: 'Radio',
                    connection: address,
                    picker: const SizedBox(width: transceiverPickerWidth),
                    state: const EquipmentState(),
                    unconfigured: false,
                    onEdit: () {},
                    onConnect: () {},
                    onDisconnect: () {},
                  ),
                  // The Audio, Band Scope, Keying & Data row's shape.
                  const CurrentRowFrame(
                    child: ListTile(leading: Icon(MdiIcons.headset, size: 24), title: Text('Audio')),
                  ),
                  tile('antenna-genius-tcp', const EquipmentState(), name: 'Switch'),
                ],
              ),
            ),
          ),
        );
        final column = labelLeft(tester, 'Radio');
        expect(labelLeft(tester, 'Audio'), column);
        expect(labelLeft(tester, 'Switch'), column, reason: 'a switch under the radio is part of the same block');
      });

      testWidgets('in the inventory and the pickers, with a ${inset.toInt()}px row inset', (tester) async {
        await tester.pumpWidget(
          wrap(
            ListTileTheme(
              contentPadding: EdgeInsets.symmetric(horizontal: inset),
              child: Column(
                children: [
                  TransceiverRow(name: 'Pickable', connection: address, selected: false, onSelect: () {}),
                  tile('antenna-genius-tcp', const EquipmentState(), plug: false, name: 'Listed'),
                  AddNewEquipmentRow(onTap: () {}),
                ],
              ),
            ),
          ),
        );
        final column = labelLeft(tester, 'Pickable');
        expect(labelLeft(tester, 'Listed'), column);
        expect(labelLeft(tester, t.settings.station.addNewEquipment), column);
      });
    }
  });
}
