// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// "Add New…" at the end of the lists that pick a station's equipment: the Add pane narrowed to
// what the list holds, the new device's editor with Cancel and Save, and the list's own pick.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart' show CatAntennas, rotatorAntennasConfigKey;
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/views/keying_pickers.dart' show cwKeyPicker;
import 'package:ham2k_logger/views/operation/pane_layout_options.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import 'package:ham2k_logger/views/station_rows.dart';
import '../support/fake_serial_ports.dart';
import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

void main() {
  late HaLoServices services;

  setUp(() async {
    useSerialPortsForTest(const []);
    services = (await makeHaLoServices()).services;
  });

  /// Fixed pumps, never `pumpAndSettle`: the Add pane runs a discovery spinner.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> showPanel(WidgetTester tester) async {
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
    await settle(tester);
  }

  /// Set A's radio menu, then its "Add New…", then [model] from the pane, searched by [query].
  Future<void> addRadioFromMenu(WidgetTester tester, String query, String model) async {
    final st = t.settings.station;
    await showPanel(tester);
    await tester.tap(find.bySemanticsLabel(st.chooseTransceiver).first);
    await settle(tester);
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, query);
    await settle(tester);
    await tester.tap(find.text(model).last);
    await settle(tester);
  }

  testWidgets('a radio added from the radio menu offers Cancel and Save, and is set A\'s once saved', (tester) async {
    final st = t.settings.station;
    await addRadioFromMenu(tester, 'rigctld', st.models.rigctld);
    // A device the operator has only just asked for: nothing to remove, and backing out is Cancel.
    expect(find.text(st.remove), findsNothing);
    expect(find.text(t.common.done), findsNothing);
    final added = services.cat.nodes.single;

    await tester.tap(find.text(t.common.save).last);
    await settle(tester);
    expect(services.cat.nodeFor(added.uuid), isNotNull);
    expect(services.cat.isRadio1(added.uuid), isTrue, reason: 'the list it was added from picks it');
    // Picked, it connects: its socket's timeout is a timer the test must not leave running.
    await services.cat.disconnect(added.uuid);
    await tester.pump(const Duration(seconds: 6));
  });

  // Each way out but Save takes the device back out, unasked: a Remove confirmation for something
  // the operator never meant to keep would be a question about a mistake they did not make.
  for (final (way, leave) in <(String, Future<void> Function(WidgetTester))>[
    ('Cancel', (tester) => tester.tap(find.text(t.common.cancel).last)),
    ('Escape', (tester) => tester.sendKeyEvent(LogicalKeyboardKey.escape)),
  ]) {
    testWidgets('$way in a radio added from the radio menu removes it, and picks nothing', (tester) async {
      final st = t.settings.station;
      await addRadioFromMenu(tester, 'rigctld', st.models.rigctld);
      expect(services.cat.nodes, hasLength(1));
      await leave(tester);
      await settle(tester);
      await settle(tester);
      expect(find.text(st.removeMessage), findsNothing, reason: 'no confirmation');
      expect(services.cat.nodes, isEmpty);
      expect(services.cat.radio1, isNull);
    });
  }

  // Set A was on a radio before the operator reached for Add New…: the radio added is the menu's
  // to pick on Save, and backing out must leave set A where it was, not on nothing.
  testWidgets("Cancel in a radio added from the radio menu leaves set A on the radio it was on", (tester) async {
    final rig = await services.cat.addNode(typeKey: 'rigctld-tcp', name: 'Shack rig', config: const {'host': '10.0.0.7', 'port': 4532});
    await services.cat.disconnect(rig.uuid);
    expect(services.cat.isRadio1(rig.uuid), isTrue);
    await addRadioFromMenu(tester, 'rigctld', t.settings.station.models.rigctld);
    expect(services.cat.isRadio1(rig.uuid), isTrue, reason: 'not taken over by the radio being added');
    await tester.tap(find.text(t.common.cancel).last);
    await settle(tester);
    await settle(tester);
    expect(services.cat.isRadio1(rig.uuid), isTrue);
    await services.cat.disconnect(rig.uuid);
    await tester.pump(const Duration(seconds: 6));
  });

  // The other lists that add a radio pick it for what they are, never as set A's.
  test('a radio, an SDR or a GPS added without designating takes nothing over', () async {
    final cat = services.cat;
    final rig = await cat.addNode(typeKey: 'rigctld-tcp', name: 'Shack rig', config: const {'host': '10.0.0.7', 'port': 4532});
    await cat.disconnect(rig.uuid);
    final added = await cat.addNode(typeKey: 'rigctld-tcp', name: 'Second rig', config: const {'host': '10.0.0.8', 'port': 4532}, designate: false);
    expect(cat.isRadio1(rig.uuid), isTrue);
    expect(cat.isRadio1(added.uuid), isFalse);
  });

  // A device backed out of leaves the station's wiring as it found it: its editor saved as it was
  // edited, and what a save moved onto the device (an antenna onto a new rotator) goes back.
  test('removing a device just added puts back the rotations it took', () async {
    final cat = services.cat;
    final beam = await cat.addNode(typeKey: 'antenna-none', name: 'Beam', config: const {'antennaType': 'yagiBeam'});
    final first = await cat.addNode(typeKey: 'rotctld-tcp', name: 'Tower', config: const {'host': '10.0.0.4', 'port': 4533});
    await cat.updateNode(
      first.copyWith(
        config: {
          ...first.config,
          rotatorAntennasConfigKey: [beam.uuid],
        },
      ),
    );
    expect(cat.rotatorTurning(beam.uuid), first.uuid);

    final before = cat.wiringNow;
    final second = await cat.addNode(typeKey: 'rotctld-tcp', name: 'Mast', config: const {'host': '10.0.0.5', 'port': 4533}, designate: false);
    await cat.updateNode(
      second.copyWith(
        config: {
          ...second.config,
          rotatorAntennasConfigKey: [beam.uuid],
        },
      ),
    );
    expect(cat.rotatorTurning(beam.uuid), second.uuid);

    await cat.removeAdded(second.uuid, before);
    expect(cat.nodeFor(second.uuid), isNull);
    expect(cat.rotatorTurning(beam.uuid), first.uuid, reason: 'back on the rotator that turned it, not on none');
    await cat.disconnect(first.uuid);
  });

  testWidgets("the radio menu's pane lists radios only", (tester) async {
    final st = t.settings.station;
    await showPanel(tester);
    await tester.tap(find.bySemanticsLabel(st.chooseTransceiver).first);
    await settle(tester);
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, 'rot');
    await settle(tester);
    expect(find.text(st.models.rotctld), findsNothing, reason: 'a rotator is not something set A can be put on');
    await tester.enterText(find.byType(TextField).first, 'rig');
    await settle(tester);
    expect(find.text(st.models.rigctld), findsOneWidget);
  });

  /// A rotator's editor, saved under station control.
  Future<EquipmentNode> editRotator(WidgetTester tester) async {
    final node = await services.cat.addNode(typeKey: 'rotctld-tcp', name: 'Az rotor', config: const {'host': '10.0.0.4', 'port': 4533});
    await showPanel(tester);
    if (find.text(node.name).evaluate().isEmpty) {
      await openStationInventory(tester);
      final rotators = services.cat.nodes.where((n) => services.cat.typeFor(n)?.category == kCategoryRotator);
      await tester.tap(find.text(t.settings.station.sectionStationControl(count: rotators.length)));
      await settle(tester);
    }
    await tester.tap(find.text(node.name));
    await settle(tester);
    return node;
  }

  testWidgets("a rotator's Add New goes straight to an antenna's editor, and the antenna it saves is one it turns", (tester) async {
    final st = t.settings.station;
    final rotator = await editRotator(tester);
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    // One kind of thing fits, and only one model of it: the pane would be a list of one row.
    expect(find.text(st.addTitle), findsNothing);
    await tester.enterText(find.widgetWithText(TextField, st.name).last, 'Hex Beam');
    // Save checks every field, as Done does: an antenna says what type it is.
    await tester.tap(find.text(st.antennaType).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(st.antennaTypes.yagiBeam).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.save).last);
    await settle(tester);

    final antenna = services.cat.nodes.singleWhere((n) => n.name == 'Hex Beam');
    // Saved with the rotator's editor still open: the field holds it, and Done writes it.
    await tester.tap(find.text(t.common.done).last);
    await settle(tester);
    expect(services.cat.antennasTurnedBy(rotator.uuid), [antenna.uuid]);
  });

  // The trap: a list left on the antenna refused, which the next one switched on stores with it.
  testWidgets("an antenna another rotator turns, refused, is switched off again in the open list", (tester) async {
    final st = t.settings.station;
    final beam = await services.cat.addNode(typeKey: 'antenna-none', name: 'Beam');
    final mast = await services.cat.addNode(typeKey: 'rotctld-tcp', name: 'Mast', config: const {'host': '10.0.0.5', 'port': 4533});
    await services.cat.updateNode(
      mast.copyWith(
        config: {
          ...mast.config,
          rotatorAntennasConfigKey: [beam.uuid],
        },
      ),
    );
    final rotator = await editRotator(tester);
    await tester.tap(find.text(st.rotatorAntennas).last);
    await settle(tester);
    Finder row() => find.ancestor(of: find.text('Beam').last, matching: find.byType(SwitchListTile));
    await tester.tap(row());
    await settle(tester);
    expect(find.text(st.rotatorMoveMessage(name: 'Beam', rotator: 'Mast')), findsOneWidget);
    await tester.tap(find.text(t.common.cancel).last);
    await settle(tester);
    expect(tester.widget<SwitchListTile>(row()).value, isFalse);
    expect(services.cat.antennasTurnedBy(rotator.uuid), isEmpty);
    expect(services.cat.antennasTurnedBy(mast.uuid), [beam.uuid]);
  });

  testWidgets("dismissing the antenna's editor from a rotator's Add New removes the antenna and leaves the rotator's antennas alone", (tester) async {
    final st = t.settings.station;
    final rotator = await editRotator(tester);
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    expect(services.cat.nodes.where((n) => services.cat.typeFor(n)?.category == kCategoryAntenna), hasLength(1));
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(tester);
    await settle(tester);
    expect(services.cat.nodes.where((n) => services.cat.typeFor(n)?.category == kCategoryAntenna), isEmpty);
    expect(find.text(st.rotatorAntennasNone), findsOneWidget, reason: "the rotator's editor is still open, on no antennas");
    expect(services.cat.antennasTurnedBy(rotator.uuid), isEmpty);
  });

  /// An antenna's editor, of [type], opened from the inventory.
  Future<EquipmentNode> editAntenna(WidgetTester tester, String type) async {
    final node = await services.cat.addNode(typeKey: 'antenna-none', name: 'Tribander', config: {'antennaType': type});
    await showPanel(tester);
    await openStationInventory(tester);
    await tester.tap(find.text(node.name).last);
    await settle(tester);
    return node;
  }

  // The other end of a rotator's Antennas It Turns: an operator setting up the antenna is where
  // they think of the mast it is on, and having to find the rotator's editor for it is a detour.
  testWidgets("a beam's editor picks the rotator it is on, which then turns it", (tester) async {
    final st = t.settings.station;
    final rotator = await services.cat.addNode(typeKey: 'rotctld-tcp', name: 'Az rotor', config: const {'host': '10.0.0.4', 'port': 4533});
    final antenna = await editAntenna(tester, 'yagiBeam');
    await tester.tap(find.text(st.antennaRotator).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Az rotor').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.done).last);
    await settle(tester);
    expect(services.cat.rotatorTurning(antenna.uuid), rotator.uuid);
    expect(services.cat.antennasTurnedBy(rotator.uuid), [antenna.uuid], reason: "and the rotator's editor says so");
  });

  testWidgets("a beam's rotator Add New adds a rotator, which turns the beam once saved", (tester) async {
    final st = t.settings.station;
    final antenna = await editAntenna(tester, 'dipole');
    await tester.tap(find.text(st.antennaRotator).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, 'rotctld');
    await settle(tester);
    await tester.tap(find.text(st.models.rotctld).last);
    await settle(tester);
    await tester.tap(find.text(t.common.save).last);
    await settle(tester);
    final rotator = services.cat.nodes.singleWhere((n) => services.cat.typeFor(n)?.category == kCategoryRotator);
    await tester.tap(find.text(t.common.done).last);
    await settle(tester);
    expect(services.cat.rotatorTurning(antenna.uuid), rotator.uuid);
    await services.cat.disconnect(rotator.uuid);
    await tester.pump(const Duration(seconds: 6));
  });

  // A vertical points nowhere: a rotator under it would aim a set that cannot be aimed.
  testWidgets("a vertical's editor offers no rotator", (tester) async {
    await services.cat.addNode(typeKey: 'rotctld-tcp', name: 'Az rotor', config: const {'host': '10.0.0.4', 'port': 4533});
    await editAntenna(tester, 'vertical');
    expect(find.text(t.settings.station.antennaType), findsWidgets, reason: "the antenna's editor is open");
    expect(find.text(t.settings.station.antennaRotator), findsNothing);
  });

  // The key picker lists what can key: a radio that keys nothing as it comes (a generic rigctld)
  // would be stored as the key, keying nothing, and the picker would show no pick.
  testWidgets("the key picker's Add New offers keyers and the radios that key, and not a radio that cannot", (tester) async {
    final st = t.settings.station;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => cwKeyPicker(context, services, keys: const [], label: 'Key'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text(st.noneSelected).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(st.addNewEquipment).last);
    await settle(tester);
    for (final (query, model, offered) in [('winkey', st.models.winkeyer, true), ('7300', st.models.ic7300, true), ('rigctld', st.models.rigctld, false)]) {
      await tester.enterText(find.byType(TextField).last, query);
      await settle(tester);
      expect(find.textContaining(model), offered ? findsWidgets : findsNothing, reason: model);
    }
  });

  group('DesignationDropdown', () {
    Future<List<String?>> pumpDropdown(WidgetTester tester, Future<String?> Function() onAdd) async {
      final picks = <String?>[];
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: DesignationDropdown(
                label: 'Antenna',
                nodes: const [EquipmentNode(uuid: 'dipole', typeKey: 'antenna', name: 'Dipole')],
                selected: 'dipole',
                displayName: (node) => node.name,
                noneLabel: 'None',
                onChanged: picks.add,
                onAdd: onAdd,
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Dipole'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.settings.station.addNewEquipment).last);
      await tester.pumpAndSettle();
      return picks;
    }

    // Callers key the dropdown on what is picked, and the add itself can change that: the state
    // that asked is gone by the time the answer comes, and the pick must still be made.
    testWidgets('Add New picks what it added though the dropdown was rebuilt anew meanwhile', (tester) async {
      final picks = <String?>[];
      final answer = Completer<String?>();
      Widget dropdown(String key) => TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: DesignationDropdown(
              key: ValueKey(key),
              label: 'Antenna',
              nodes: const [EquipmentNode(uuid: 'dipole', typeKey: 'antenna', name: 'Dipole')],
              selected: 'dipole',
              displayName: (node) => node.name,
              noneLabel: 'None',
              onChanged: picks.add,
              onAdd: () => answer.future,
            ),
          ),
        ),
      );
      await tester.pumpWidget(dropdown('before'));
      await tester.tap(find.text('Dipole'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.settings.station.addNewEquipment).last);
      await tester.pumpAndSettle();
      await tester.pumpWidget(dropdown('after'));
      answer.complete('yagi');
      await tester.pumpAndSettle();
      expect(picks, ['yagi']);
    });

    testWidgets('Add New picks what it added', (tester) async {
      final picks = await pumpDropdown(tester, () async => 'yagi');
      expect(picks, ['yagi']);
    });

    // The trap: a dropdown keeps showing the row last tapped, so a backed-out add would leave the
    // field reading "Add New…" as if that were the antenna in use.
    testWidgets('backing out of Add New picks nothing, and the field goes back to what is picked', (tester) async {
      final picks = await pumpDropdown(tester, () async => null);
      expect(picks, isEmpty);
      expect(find.text('Dipole'), findsOneWidget);
      expect(find.text(t.settings.station.addNewEquipment), findsNothing);
    });
  });

  // The Radio pane's settings, embedded in its pane options: an option's action fills the field in,
  // and nothing but a commit makes that stick, since the embed saves field by field.
  testWidgets("an embedded panel form commits what an option's action fills in, offering it", (tester) async {
    final commits = <(String, dynamic)>[];
    Map<String, dynamic> field(List<Map<String, dynamic>> options) => {
      'type': 'field',
      'fieldType': 'select',
      'key': 'radio',
      'label': 'Radio',
      'options': options,
    };
    const add = {'value': 'radio:transceiver', 'label': 'Add New…', 'isAction': true, 'method': 'addEquipment'};
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: EmbeddedPanelSettingsForm(
              fields: [
                field([
                  {'value': 'auto', 'label': 'Automatic'},
                  add,
                ]),
              ],
              initial: const {'radio': 'auto'},
              developerMode: false,
              onFieldChange: (key, value, state) async => commits.add((key, value)),
              onAction: (actionKey, method, state) async => FormActionResult(
                fieldUpdates: const {'radio': 'new-rig'},
                elements: [
                  field([
                    {'value': 'auto', 'label': 'Automatic'},
                    {'value': 'new-rig', 'label': 'New Rig'},
                    add,
                  ]),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Automatic'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add New…').last);
    await tester.pumpAndSettle();
    expect(commits, [('radio', 'new-rig')]);
    expect(find.text('New Rig'), findsOneWidget, reason: 'the field shows the device added, among its options');
  });

  // On iOS the SO2R list is down to one switch, OTRSP over the network. Straight into its editor,
  // the operator with a serial switch on the desk would never learn why theirs is not offered.
  testWidgets('on iOS a list down to one model still opens the pane, to say what was left out', (tester) async {
    final st = t.settings.station;
    await services.settings.setExperimentEnabled('so2r', true);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) =>
                  TextButton(onPressed: () => unawaited(addEquipmentFromPicker(context, services, const {kCategorySo2rSwitch})), child: const Text('Add')),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Add'));
    await settle(tester);
    expect(find.text(st.addTitle), findsOneWidget, reason: 'the pane, not the one switch\'s editor');
    expect(find.text(st.iosUnlisted), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await settle(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
