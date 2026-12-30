// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The equipment editor's layout — Connection, then More — and its Other
// menu, as an operator adding a radio meets them.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/drivers/antenna_genius_driver.dart' show AntennaGeniusDriver, switchAntennaNodeConfigKey, switchPortNameConfigKey;
import 'package:ham2k_logger/services/cat/antenna_graph.dart' show WiringEdge;
import 'package:ham2k_logger/services/cat/capability.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart' show CatAntennas, CatStoredSecrets;
import 'package:ham2k_logger/services/cat/drivers/everyware_server.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_models_green_heron.dart';
import 'package:ham2k_logger/services/cat/equipment_models_other_radios.dart' show placeholderRadioModel;
import 'package:ham2k_logger/services/cat/transports/serial_transport.dart';
import 'package:ham2k_logger/views/station_panel.dart';
import '../support/fake_serial_ports.dart';
import '../support/halo_test_support.dart';
import '../support/station_inventory.dart';

void main() {
  late HaLoServices services;

  setUp(() async {
    useSerialPortsForTest(const []);
    services = (await makeHaLoServices()).services;
  });

  /// Fixed pumps, never `pumpAndSettle`: the Add dialog runs a discovery
  /// spinner, and an animation that never ends is a settle that never
  /// arrives.
  Future<void> showPanel(WidgetTester tester) async {
    // Tall enough that the whole form fits above the pane's footer, which
    // otherwise sits over More at the test's default 800x600.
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
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> pick(WidgetTester tester, String query, String name) async {
    await showPanel(tester);
    await openStationInventory(tester);
    await tester.tap(find.text(t.settings.station.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.byType(TextField).last, query);
    await tester.pump();
    await tester.tap(find.text(name));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> openAdvanced(WidgetTester tester) async {
    final fold = find.text(t.settings.station.advancedSettings);
    await tester.ensureVisible(fold);
    await tester.tap(fold);
    await tester.pump();
    await tester.pump(collapseDuration);
  }

  /// The row a label belongs to, counted only where a tap would reach it: a
  /// shut fold keeps its rows mounted, and a field's own label never takes
  /// the hit (its decorator does), so a bare text finder passes either way.
  Finder reachable(String label) => find
      .ancestor(
        of: find.text(label),
        matching: find.byWidgetPredicate((w) => w is InputDecorator || w is ListTile || w is CheckboxListTile || w is SwitchListTile),
      )
      .first
      .hitTestable();

  bool? checked(WidgetTester tester, String label) {
    final row = find.ancestor(of: find.text(label), matching: find.byWidgetPredicate((w) => w is CheckboxListTile || w is SwitchListTile || w is ListTile));
    final box = find.descendant(of: row.first, matching: find.byType(Checkbox));
    if (box.evaluate().isNotEmpty) return tester.widget<Checkbox>(box.first).value;
    return tester.widget<Switch>(find.descendant(of: row.first, matching: find.byType(Switch)).first).value;
  }

  /// The input box a field's label belongs to.
  Rect box(WidgetTester tester, String label) => tester.getRect(find.ancestor(of: find.text(label), matching: find.byType(InputDecorator)).first);

  testWidgets('an address sits beside its port, two to one, on every networked equipment', (tester) async {
    // A radio, not a rotator: the trap is pairing these fields for rotators only.
    await pick(tester, 'rigctld', t.settings.station.models.rigctld);
    final st = t.settings.station;
    final host = box(tester, st.host), port = box(tester, st.port);
    expect(port.top, host.top, reason: 'one line');
    expect(port.left, greaterThan(host.right));
    expect(host.width / port.width, closeTo(2, 0.1));
  });

  testWidgets('POTACAT keeps the typed pairing link out of autosaves and validates it on Done', (tester) async {
    final st = t.settings.station;
    await pick(tester, 'POTACAT', st.models.potacat);
    final radio = services.cat.nodes.singleWhere((node) => node.typeKey == 'potacat-echocat');

    await tester.enterText(find.widgetWithText(TextField, st.echocatPairingLink), 'invalid pairing link');
    // Leaving a secret field commits its text to the form and invokes the live editor save.
    await tester.tap(find.widgetWithText(TextField, st.name).last);
    await tester.pumpAndSettle();
    expect(await services.cat.storedSecretFields(radio.uuid), isEmpty);

    await tester.tap(find.text(t.common.done));
    await tester.pumpAndSettle();
    expect(find.text(st.echocatInvalidLink), findsOneWidget);
    expect(await services.cat.storedSecretFields(radio.uuid), isEmpty);
  });

  testWidgets("a radio's login is one line, half each", (tester) async {
    await pick(tester, 'IC-705', t.settings.station.models.ic705);
    final st = t.settings.station;
    final network = find.text(st.transports.wifi);
    if (network.evaluate().isNotEmpty) {
      await tester.tap(network.first);
      await tester.pump();
    }
    final user = box(tester, st.radioUser), password = box(tester, st.radioPass);
    expect(password.top, user.top, reason: 'one line');
    expect(user.width, closeTo(password.width, 1));
  });

  /// The editor of equipment saved as [typeKey], under station control.
  Future<EquipmentNode> editSaved(WidgetTester tester, String typeKey, String name, Map<String, dynamic> config) async {
    final node = await services.cat.addNode(typeKey: typeKey, name: name, config: config);
    await showPanel(tester);
    if (find.text(name).evaluate().isEmpty) {
      // A switch, or a server and any device it already made: every node here but an antenna is station control,
      // listed in the inventory's pane.
      await openStationInventory(tester);
      final control = services.cat.nodes.where((node) => services.cat.typeFor(node)?.category != kCategoryAntenna);
      await tester.tap(find.text(t.settings.station.sectionStationControl(count: control.length)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }
    await tester.tap(find.text(name));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return node;
  }

  /// The editor of an Everyware server saved with [config].
  Future<EquipmentNode> editServer(WidgetTester tester, Map<String, dynamic> config) =>
      editSaved(tester, everywareServerTypeKey, 'Shack server', {'host': '10.0.0.9', 'port': 17220, ...config});

  // Whether HaLo adjusts an Icom's bandscope is the radio's own setting: offered in its editor,
  // stored on the radio's node, where its session reads it at connect.
  testWidgets("an Icom's editor offers bandscope adjustment, stored on the radio as it is picked", (tester) async {
    final node = await editSaved(tester, 'ic7300-serial', 'Shack 7300', {
      ...services.cat.registry.typeFor('ic7300-serial')!.defaultConfig,
      'port': '/dev/cu.usbserial-00F8E1EB0',
      'baudRate': 19200,
      'civScopeAdjust': 'app',
    });
    final st = t.settings.station;
    expect(find.text(st.civScopeAdjust), findsOneWidget);
    await tester.tap(find.text(st.civScopeAdjustApp));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(st.civScopeAdjustRadio).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(services.cat.nodeFor(node.uuid)!.config['civScopeAdjust'], 'radio', reason: 'applied as picked');

    // The trap: comparing against the node the editor opened with, which still says app, so
    // picking app back looks like no change and the radio keeps the other choice.
    await tester.tap(find.text(st.civScopeAdjustRadio).hitTestable().first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(st.civScopeAdjustApp).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(services.cat.nodeFor(node.uuid)!.config['civScopeAdjust'], 'app', reason: 'picked back, and applied again');
  });

  testWidgets('a switch port reads as its number, what is on it, then its short label, on one line, and the label is kept', (tester) async {
    final node = await editSaved(tester, 'sierra-coax-serial', 'Coax relay', const {});
    final st = t.settings.station;
    // Never connected, the CX-1's four ports are offered by number.
    final port = find.text(st.switchPortNumber(port: '1'));
    final antenna = find.ancestor(of: find.text(st.switchPortAntenna).first, matching: find.byType(InputDecorator)).first;
    final label = find.ancestor(of: find.text(st.switchPortShortLabel).first, matching: find.byType(InputDecorator)).first;
    // One line: a select and a text box are laid out differently above their baselines, so their
    // centres do not quite agree.
    expect(tester.getRect(antenna).center.dy, closeTo(tester.getCenter(port).dy, 12), reason: 'what is on the port sits beside its number');
    expect(tester.getRect(label).center.dy, closeTo(tester.getRect(antenna).center.dy, 12));
    expect(tester.getRect(antenna).left, greaterThan(tester.getRect(port).right));
    expect(tester.getRect(label).left, greaterThan(tester.getRect(antenna).right));

    await tester.enterText(find.descendant(of: label, matching: find.byType(EditableText)), 'Hex');
    await tester.tap(find.text(t.common.done));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(services.cat.nodeFor(node.uuid)!.config[switchPortNameConfigKey('1')], 'Hex');
  });

  // Without it, an operator wiring a switch before adding their antennas has to leave the editor
  // and come back. Both ways in: a switch just added from the catalogue, and one saved before.
  for (final adding in [false, true]) {
    testWidgets('an antenna added from a port\'s list is picked there and offered on every port${adding ? ', on a switch being added' : ''}', (tester) async {
      final st = t.settings.station;
      if (adding) {
        await pick(tester, 'CX-1', st.models.sierraCoax);
      } else {
        await editSaved(tester, 'sierra-coax-serial', 'Coax relay', const {});
      }
      await tester.tap(find.text(st.switchPortAntenna).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.addNewEquipment).last);
      await tester.pumpAndSettle();
      // The Add pane, narrowed to what a port connects to.
      await tester.tap(find.text(st.newAntenna).last);
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, st.name).last, 'Hex Beam');
      await tester.tap(find.text(st.antennaType).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.antennaTypes.yagiBeam).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();

      final added = services.cat.nodes.singleWhere((n) => n.name == 'Hex Beam').uuid;
      expect(services.cat.designatedFor(kCategoryAntenna), isNot(added), reason: 'wired, not picked: routing would throw the switch onto it');
      final ports = [
        for (final picker in tester.widgetList<DropdownButton<dynamic>>(find.byType(DropdownButton<dynamic>)))
          if (picker.items!.any((item) => '${item.value}'.startsWith('addNew:${switchAntennaNodeConfigKey('')}'))) picker,
      ];
      expect(ports, hasLength(4));
      expect(ports.first.value, added, reason: 'picked for the port it was added from, while the editor is still open');
      expect(ports.every((picker) => picker.items!.any((item) => item.value == added)), isTrue, reason: 'offered to every port, without reopening');

      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      final switcher = services.cat.nodes.singleWhere((n) => n.typeKey == 'sierra-coax-serial');
      expect(services.cat.wiringFormValues(switcher), {switchAntennaNodeConfigKey('1'): added});
    });
  }

  group('an antenna already on another port', () {
    final st = t.settings.station;

    /// A switch with the Yagi on port 1, its editor open, and the Yagi just picked for port 2.
    Future<(EquipmentNode, String)> pickedTwice(WidgetTester tester) async {
      final yagi = (await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi')).uuid;
      final node = await editSaved(tester, 'sierra-coax-serial', 'Coax relay', {switchAntennaNodeConfigKey('1'): yagi});
      await tester.tap(find.text(st.switchPortAntenna).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yagi').last);
      await tester.pumpAndSettle();
      expect(find.text(st.wiringMoveTitle(name: 'Yagi')), findsOneWidget);
      expect(
        find.text(
          st.wiringMoveMessage(
            name: 'Yagi',
            place: 'Coax relay · ${st.switchPortNumber(port: '1')}',
          ),
        ),
        findsOneWidget,
      );
      return (node, yagi);
    }

    List<Object?> ports(WidgetTester tester) => [
      for (final picker in tester.widgetList<DropdownButton<dynamic>>(find.byType(DropdownButton<dynamic>)))
        if (picker.items!.any((item) => '${item.value}'.startsWith('addNew:${switchAntennaNodeConfigKey('')}'))) picker.value,
    ];
    Map<String, String> wired(EquipmentNode node) => services.cat.wiringFormValues(services.cat.nodeFor(node.uuid)!);

    testWidgets('moves once the operator says so, and its old port reads None', (tester) async {
      final (node, yagi) = await pickedTwice(tester);
      expect(wired(node), {switchAntennaNodeConfigKey('1'): yagi}, reason: 'nothing stored while it asks');
      await tester.tap(find.text(st.wiringMove));
      await tester.pumpAndSettle();
      expect(ports(tester).take(2), ['', yagi]);
      expect(wired(node), {switchAntennaNodeConfigKey('2'): yagi});
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      expect(wired(node), {switchAntennaNodeConfigKey('2'): yagi}, reason: 'Done saves the whole form again');
    });

    // The trap: a picker left on the refused antenna, which Done then stores.
    testWidgets('stays where it was on Cancel', (tester) async {
      final (node, yagi) = await pickedTwice(tester);
      await tester.tap(find.text(t.common.cancel).last);
      await tester.pumpAndSettle();
      expect(ports(tester).take(2), [yagi, anyOf(isNull, '')], reason: 'the picker goes back');
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      expect(wired(node), {switchAntennaNodeConfigKey('1'): yagi});
    });

    // The trap: the form reads as it did, so nothing is written, and the answer to the question
    // changes nothing.
    testWidgets('leaves the other device when the port that has it is picked again', (tester) async {
      final yagi = (await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi')).uuid;
      final other = await services.cat.addNode(typeKey: 'sierra-coax-serial', name: 'Attic relay', config: {switchAntennaNodeConfigKey('2'): yagi});
      final node = await editSaved(tester, 'sierra-coax-serial', 'Coax relay', const {});
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      // On both, as wiring stored before anything asked can be: put in as a removal puts wiring back.
      final edges = services.cat.wiringNow.edges;
      final shared = WiringEdge(port: CapabilityAddress.input(node.uuid, kCapabilitySwitch, edges.single.port.key!, '1'), fedBy: edges.single.fedBy);
      final spare = await services.cat.addNode(typeKey: 'antenna-none', name: 'Spare');
      await services.cat.removeAdded(spare.uuid, (edges: [...edges, shared], rotations: const {}));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Coax relay').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.switchPortAntenna).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yagi').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.wiringMove));
      await tester.pumpAndSettle();
      expect(wired(node), {switchAntennaNodeConfigKey('1'): yagi});
      expect(wired(other), isEmpty);
    });

    // The trap: the editor behind still shows the antenna, and its next save takes it back.
    testWidgets('moved by the editor of a switch added from this one, leaves this one too', (tester) async {
      final yagi = (await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi')).uuid;
      final node = await editSaved(tester, 'sierra-coax-serial', 'Coax relay', {switchAntennaNodeConfigKey('1'): yagi});
      await tester.tap(find.text(st.switchPortAntenna).at(1));
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.addNewEquipment).last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'CX-1');
      await tester.pump();
      await tester.tap(find.text(st.models.sierraCoax).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.switchPortAntenna).hitTestable().first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Yagi').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(st.wiringMove));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      final second = services.cat.nodes.singleWhere((n) => n.typeKey == 'sierra-coax-serial' && n.uuid != node.uuid);
      expect(ports(tester).first, '');
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      expect(wired(second), containsPair(switchAntennaNodeConfigKey('1'), yagi));
      expect(wired(node), isNot(contains(switchAntennaNodeConfigKey('1'))));
      expect(wired(node)[switchAntennaNodeConfigKey('2')], startsWith(second.uuid));
    });
  });

  group("wiring done in the editor of a device added from another's", () {
    final st = t.settings.station;

    /// The port picker labelled [label], [index] of those in the editor on top.
    Future<void> choose(WidgetTester tester, String label, String option, {int index = 0}) async {
      await tester.tap(find.text(label).hitTestable().at(index));
      await tester.pumpAndSettle();
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    Future<void> addFrom(WidgetTester tester, String label, String query, String model, {int index = 0}) async {
      await choose(tester, label, st.addNewEquipment, index: index);
      await tester.enterText(find.byType(TextField).last, query);
      await tester.pump();
      await tester.tap(find.text(model).last);
      await tester.pumpAndSettle();
    }

    Map<String, String> wired(String uuid) => services.cat.wiringFormValues(services.cat.nodeFor(uuid)!);

    // The trap: the first port, which the list only guesses, over the one the operator connected.
    testWidgets('is kept where it connected the port it was added for', (tester) async {
      final a = await services.cat.addNode(typeKey: 'rigctld-tcp', name: 'Radio A', config: const {'host': '10.0.0.7', 'port': 4532});
      final b = await editSaved(tester, 'rigctld-tcp', 'Radio B', const {'host': '10.0.0.8', 'port': 4532});
      // No radio in use, or the switch wired to it is connected.
      await services.cat.setRadio1(null);
      await addFrom(tester, radioSingleJack, 'Genius', st.models.antennaGenius);
      final genius = services.cat.nodes.singleWhere((n) => n.typeKey == 'antenna-genius-tcp');
      await tester.enterText(find.widgetWithText(TextField, st.host).last, '10.0.0.9');
      final outputs = const AntennaGeniusDriver().devicePorts(genius.config);
      await choose(tester, st.switchRadioPortLabel(port: outputs[0].label), 'Radio A · $radioSingleJack');
      await choose(tester, st.switchRadioPortLabel(port: outputs[1].label), 'Radio B · $radioSingleJack');
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(find.text(st.wiringMove), findsNothing, reason: 'nothing left to ask');
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      expect(CapabilityAddress.parse(wired(a.uuid).values.single)?.port, outputs[0].key);
      expect(CapabilityAddress.parse(wired(b.uuid).values.single)?.port, outputs[1].key);
    });

    // The trap: a pick the outer editor could not save yet, which only its form knows of, taking
    // the antenna back once it can.
    testWidgets('stands over an earlier pick not saved yet', (tester) async {
      final yagi = (await services.cat.addNode(typeKey: 'antenna-none', name: 'Yagi')).uuid;
      final outer = await editSaved(tester, 'antenna-genius-tcp', 'Genius', const {'host': '10.0.0.9'});
      await tester.enterText(find.widgetWithText(TextField, st.port).last, '');
      await choose(tester, st.switchPortAntenna, 'Yagi');
      expect(wired(outer.uuid), isEmpty, reason: 'sanity: no port, so nothing is saved');
      await addFrom(tester, st.switchPortAntenna, 'CX-1', st.models.sierraCoax, index: 1);
      await choose(tester, st.switchPortAntenna, 'Yagi');
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, st.port).last, '9007');
      await tester.tap(find.text(t.common.done));
      await tester.pumpAndSettle();
      final relay = services.cat.nodes.singleWhere((n) => n.typeKey == 'sierra-coax-serial');
      expect(wired(relay.uuid), containsPair(switchAntennaNodeConfigKey('1'), yagi));
      expect(wired(outer.uuid).keys, [switchAntennaNodeConfigKey('2')]);
    });
  });

  // A port is fed by a port: the new switch's own id there reads as wired to nothing a route can
  // throw, and the next save clears it. The port's field sits in a row, among its members.
  testWidgets("a switch added from a port's list feeds that port from one of its own", (tester) async {
    final st = t.settings.station;
    final first = await editSaved(tester, 'sierra-coax-serial', 'Coax relay', const {});
    await tester.tap(find.text(st.switchPortAntenna).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(st.addNewEquipment).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.byType(TextField).last, 'CX-1');
    await tester.pump();
    await tester.tap(find.text(st.models.sierraCoax).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(t.common.save).last);
    await tester.pumpAndSettle();
    final second = services.cat.nodes.singleWhere((n) => n.typeKey == 'sierra-coax-serial' && n.uuid != first.uuid).uuid;

    await tester.tap(find.text(t.common.done));
    await tester.pumpAndSettle();
    final fed = services.cat.wiringFormValues(services.cat.nodeFor(first.uuid)!)[switchAntennaNodeConfigKey('1')];
    expect(fed, isNot(second), reason: 'a port of it, not the switch');
    expect(CapabilityAddress.parse(fed ?? '')?.device, second);
  });

  testWidgets('Connection ends in Connect, and beside it what the connection says', (tester) async {
    await editServer(tester, const {});
    final st = t.settings.station;
    final connect = find.widgetWithText(TextButton, st.connect);
    // The station row's plug, unplugged, and no outline: a toggle, not a form button.
    expect(find.descendant(of: connect, matching: find.byIcon(MdiIcons.powerPlugOff)), findsOneWidget);
    expect(connect, findsOneWidget);
    // On the button's line, not under it: the answer belongs beside the
    // question, and a status line below reads as another field.
    expect(tester.getCenter(find.text(st.statusDisconnected)).dy, closeTo(tester.getCenter(connect).dy, 12));
    // Last in Connection: after its address, before what comes next.
    expect(tester.getTopLeft(connect).dy, greaterThan(tester.getTopLeft(find.text(st.host)).dy));
    expect(tester.getTopLeft(connect).dy, lessThan(tester.getTopLeft(find.text(st.everywareDevicesHeader)).dy));
  });

  testWidgets('a rotator under a server has Connect too, though it has no connection fields of its own', (tester) async {
    await editServer(tester, {
      everywareDevicesConfigKey: ['rotor:Tower 3'],
    });
    await tester.tap(find.text(t.common.done));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Tower 3').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.widgetWithText(TextButton, t.settings.station.connect), findsOneWidget);
  });

  testWidgets("a server lists every device it last had, each with a switch, and a save keeps the switches' word", (tester) async {
    final node = await editServer(tester, {
      everywareDevicesConfigKey: ['rotor:Tower 3'],
      everywareKnownDevicesConfigKey: [
        {'key': 'rotor:Tower 3'},
        {'key': 'switchBox:80m 4 sq', 'kind': 'map'},
        {'key': 'switchBox:Bank', 'kind': 'bank'},
      ],
    });
    final st = t.settings.station;
    Switch switchOf(String label) => tester.widget<Switch>(
      find.descendant(
        of: find.ancestor(of: find.text(label).last, matching: find.byType(ListTile)).first,
        matching: find.byType(Switch),
      ),
    );
    expect(find.text(st.everywareDevicesLastSeen), findsOneWidget, reason: 'listed while disconnected, and saying from when');
    expect(switchOf('Tower 3').value, isTrue);
    expect(switchOf('80m 4 sq').value, isFalse, reason: 'listed though not enabled');
    expect(switchOf('Bank').onChanged, isNull, reason: 'shown, but nothing here can drive a bank');

    // The editor's rows, over the station list's own row for the same device.
    await tester.tap(find.text('80m 4 sq').last);
    await tester.pump();
    await tester.tap(find.text('Tower 3').last);
    await tester.pump();
    await tester.tap(find.text(t.common.done));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final saved = services.cat.nodeFor(node.uuid)!.config;
    expect(saved[everywareDevicesConfigKey], ['switchBox:80m 4 sq']);
    expect(saved.keys.where((key) => key.startsWith('everywareDevice/')), isEmpty, reason: 'the switches are the list, not settings of their own');
  });

  testWidgets('a serial radio folds its lines into the connection, closed, and keeps its cadences under More', (tester) async {
    await pick(tester, 'FT-817', t.settings.station.models.ft817);
    final st = t.settings.station;
    double top(String text) => tester.getTopLeft(find.text(text)).dy;

    expect(find.text(st.transport), findsOneWidget, reason: 'the Connection band');
    expect(find.text(st.moreBand), findsOneWidget);
    // The trap: the lines filed with the driver's cadences, away from the
    // port they configure — or More folded shut over cadences again.
    expect(top(st.serialPort), lessThan(top(st.advancedSettings)));
    expect(top(st.advancedSettings), lessThan(top(st.moreBand)));
    expect(top(st.moreBand), lessThan(top(st.pollInterval)));
    expect(reachable(st.serialPort), findsOneWidget);
    expect(reachable(st.pollInterval), findsOneWidget, reason: 'More is a band, not a fold');
    expect(reachable(st.serialRtsHigh), findsNothing, reason: 'closed until the operator asks');

    await openAdvanced(tester);
    expect(reachable(st.serialRtsHigh), findsOneWidget);
    expect(reachable(st.serialDtrHigh), findsOneWidget);
    expect(reachable(st.telemetryInterval), findsOneWidget);
    expect(reachable(st.pollInterval), findsOneWidget);
    // What the boxes open on is what the connection does: an unchecked box
    // over a line held high is the operator being lied to.
    expect(checked(tester, st.serialRtsHigh), isFalse);
    expect(checked(tester, st.serialDtrHigh), isFalse);
  });

  testWidgets('a new Kenwood opens with RTS held high, its CAT handshake', (tester) async {
    await pick(tester, 'TS-590', t.settings.station.models.ts590sg);
    await openAdvanced(tester);
    expect(checked(tester, t.settings.station.serialRtsHigh), isTrue);
    expect(checked(tester, t.settings.station.serialDtrHigh), isFalse);
  });

  testWidgets('a Kenwood saved before its RTS prefill opens low, and a save keeps it low', (tester) async {
    // The trap: the entry's prefill seeds a box the node never stored, so it
    // opens ticked over a line the connection holds low, and an unrelated
    // edit — a rename — saved raises RTS, keying a Digirig on a radio that worked.
    useSerialPortsForTest(const [SerialPortOption(name: '/dev/cu.usbserial-1', productName: 'CP2102N')]);
    final node = await services.cat.addNode(typeKey: 'ts480-serial', name: 'Shack Rig', config: {'port': '/dev/cu.usbserial-1', 'baudRate': 9600});
    expect(node.config.containsKey(serialRtsHighConfigKey), isFalse, reason: 'sanity: the node predates the setting');

    await showPanel(tester);
    await tester.tap(find.text('Shack Rig').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await openAdvanced(tester);
    expect(checked(tester, t.settings.station.serialRtsHigh), isFalse);

    await tester.enterText(find.widgetWithText(TextField, t.settings.station.name).last, 'Shack Kenwood');
    await tester.tap(find.text(t.common.done));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(services.cat.nodes.single.name, 'Shack Kenwood', reason: 'sanity: the rename was saved');
    expect(services.cat.nodes.single.config[serialRtsHighConfigKey], isFalse);
  });

  // The trap: the placeholder's numbers are developer-mode fields, unrendered without it and so
  // holding no value, and a save that checked them would refuse every edit with nothing showing.
  testWidgets('a radio on no control is renamed without developer mode', (tester) async {
    expect(services.settings.developerMode, isFalse, reason: 'sanity: the knobs are not shown');
    await services.cat.addNode(typeKey: 'ts480-placeholder', name: 'Shack Rig', config: placeholderRadioModel.variants.single.defaultConfig);

    await showPanel(tester);
    await tester.tap(find.text('Shack Rig').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.enterText(find.widgetWithText(TextField, t.settings.station.name).last, 'Shack Kenwood');
    await tester.tap(find.text(t.common.done));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(services.cat.nodes.single.name, 'Shack Kenwood');
  });

  testWidgets('a placeholder Kenwood switched to serial starts from the prefill', (tester) async {
    // The trap: holding an existing node's absent lines low reaches a node
    // whose pairing never reads them, and a switch to serial in the editor
    // then saves a Kenwood that waits for RTS with RTS low.
    await services.cat.addNode(typeKey: 'ts480-placeholder', name: 'Shack Rig', config: placeholderRadioModel.variants.single.defaultConfig);

    await showPanel(tester);
    await tester.tap(find.text('Shack Rig').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(services.cat.registry.typeFor('ts480-serial')!.transportLabel));
    await tester.pump();
    await openAdvanced(tester);
    expect(checked(tester, t.settings.station.serialRtsHigh), isTrue);
  });

  testWidgets('a device editor says what the device provides, by what it does for the operator', (tester) async {
    // The app's own reading of an entry: what a position can pick from this
    // device. Named as the operator knows the things, never by address, and
    // without the receiver and transmitter every radio has, which would bury
    // what sets this one apart.
    final node = await services.cat.addNode(typeKey: 'flexradio-tcp', name: 'Shack Flex', config: {'host': '10.0.0.5'});
    final provides = find.text(t.settings.station.provides);

    await showPanel(tester);
    await tester.tap(find.text('Shack Flex').first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.ensureVisible(provides);
    expect(provides, findsOneWidget);
    for (final name in ['CW Keyer', 'Voice Keyer', 'Band Scope', 'Audio Mixer']) {
      expect(find.text(name), findsOneWidget, reason: name);
    }
    expect(find.byType(TagPill), findsNWidgets(4), reason: 'and nothing else: no receiver, no transmitter');
    expect(find.textContaining(node.uuid, findRichText: true), findsNothing);
    // Right under the name, ahead of how it connects: what the device is to the station is read
    // before anything about reaching it.
    final y = tester.getTopLeft(provides).dy;
    expect(y, greaterThan(tester.getTopLeft(find.text(t.settings.station.name).first).dy));
    expect(y, lessThan(tester.getTopLeft(find.text(t.settings.station.transport).first).dy));
  });

  testWidgets('the troubleshooting notes close the form, under More', (tester) async {
    // The notes arrive among the connection's own fields, so a form that
    // only pulls the advanced ones out leaves them sitting between the
    // fields the operator is filling in.
    await pick(tester, 'FT-891', t.settings.station.models.ft891);
    final st = t.settings.station;

    double top(String text) => tester.getTopLeft(find.text(text)).dy;
    expect(top(st.troubleshootingNotes), greaterThan(top(st.moreBand)));
    expect(top(st.troubleshootingNotes), greaterThan(top(st.pollInterval)), reason: "below More's fields too, not just its band");
  });

  group('the connection tabs', () {
    String label(String typeKey) => services.cat.registry.typeFor(typeKey)!.transportLabel;

    testWidgets('a radio offers its own ways in and the placeholder; the generated pairings wait behind Other', (tester) async {
      // The trap: every pairing the catalogue derives as a tab of its own,
      // the same few on every radio, burying the ways this one connects.
      await services.settings.setExperimentEnabled('500mp' /* stored key, see experiments.yaml */, true);
      await pick(tester, 'FT-817', t.settings.station.models.ft817);
      final st = t.settings.station;

      expect(find.text(label('ft817-serial')), findsOneWidget);
      expect(find.text(label('ft817-placeholder')), findsOneWidget);
      expect(find.text(st.transportOther), findsOneWidget);
      expect(find.text(label('ft817-ble')), findsNothing, reason: 'in the menu, not a tab');
      expect(find.text(label('ft817-serial-tcp')), findsNothing, reason: 'in the menu, not a tab');

      await tester.tap(find.text(st.transportOther));
      // The menu is placed a frame after it opens; a tap before then lands
      // on the barrier and only closes it.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text(label('ft817-ble')).last);
      // A menu item acts after its menu closes, a frame later.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(label('ft817-ble')), findsOneWidget, reason: 'the pick is a tab now');
      double left(String text) => tester.getTopLeft(find.text(text)).dx;
      expect(left(label('ft817-ble')), lessThan(left(label('ft817-placeholder'))), reason: 'among the real connections, ahead of "no control"');
      expect(find.text(st.transportOther), findsOneWidget, reason: 'Serial over TCP still waits behind it');

      // Back to USB: the picked pairing stays a tab, so a second look at it
      // costs no second trip through the menu.
      await tester.tap(find.text(label('ft817-serial')));
      await tester.pump();
      expect(find.text(label('ft817-ble')), findsOneWidget);
      expect(reachable(st.serialPort), findsOneWidget);
    });

    testWidgets('a radio already on Bluetooth LE opens with it as a tab', (tester) async {
      await services.settings.setExperimentEnabled('500mp' /* stored key, see experiments.yaml */, true);
      await services.cat.addNode(typeKey: 'ft817-ble', name: 'Trail Rig', config: const {});
      await showPanel(tester);
      await tester.tap(find.text('Trail Rig').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text(label('ft817-ble')), findsOneWidget);
      expect(find.text(t.settings.station.transportOther), findsOneWidget, reason: 'Serial over TCP still waits behind it');
    });

    testWidgets("an antenna's bands come straight after its name, under no band", (tester) async {
      // The trap: an antenna's one real question under a band called More,
      // with nothing before it to be more than.
      await services.cat.addNode(typeKey: 'antenna-none', name: 'Dipole', config: const {});
      await showPanel(tester);
      // The inventory's section opens folded; its row, not the antenna-in-use
      // picker's copy of the name, opens the editor.
      await openStationInventory(tester);
      await tester.tap(find.text(t.settings.station.sectionAntennas(count: 1)));
      await tester.pump();
      await tester.pump(collapseDuration);
      await tester.tap(find.text('Dipole').last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final st = t.settings.station;
      expect(find.text(st.antennaBands), findsOneWidget);
      expect(find.text(st.transport), findsNothing);
      expect(find.text(st.moreBand), findsNothing);
    });

    testWidgets('with EXP 500MP off, Other offers Serial over TCP and not Bluetooth LE', (tester) async {
      // The traps: the ungated bridge pairing hidden with the gated one, or
      // the gated one let through with it.
      await pick(tester, 'FT-817', t.settings.station.models.ft817);
      await tester.tap(find.text(t.settings.station.transportOther));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(label('ft817-serial-tcp')), findsOneWidget);
      expect(find.text(label('ft817-ble')), findsNothing);
    });
  });
}
