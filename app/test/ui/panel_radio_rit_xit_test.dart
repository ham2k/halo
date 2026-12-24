// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// RIT and XIT: what a nudge, a clear and a switch ask of a radio, and the Radio panel's row that
// asks it.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/views/operation/radio/radio_faces.dart';
import 'package:ham2k_logger/views/operation/radio/radio_panel.dart';

void main() {
  group('the model', () {
    // One offset serves both on most radios: moving one side alone would report a state the
    // radio cannot be in, and the next read would snap it back.
    test('a radio with one offset moves both sides together, whichever is asked', () {
      const shared = RitXit(shared: true);
      expect(shared.copyWith(xitHz: 300), const RitXit(ritHz: 300, xitHz: 300, shared: true));
      expect(shared.nudged(-20), const RitXit(ritHz: -20, xitHz: -20, shared: true));
    });

    test('a nudge moves what is on: XIT alone moves XIT, RIT or both or neither move RIT', () {
      expect(const RitXit(xit: true).nudged(10), const RitXit(xit: true, xitHz: 10));
      expect(const RitXit().nudged(10), const RitXit(ritHz: 10));
      expect(const RitXit(rit: true, xit: true).nudged(10), const RitXit(rit: true, xit: true, ritHz: 10, xitHz: 10));
    });

    test('clear zeroes the offsets and leaves the switches', () {
      expect(const RitXit(rit: true, xit: true, ritHz: 40, xitHz: -90).cleared(), const RitXit(rit: true, xit: true));
    });

    // An FT-891 moves its offset over CAT and switches nothing: a press that changed the model
    // would show a lamp the radio never lit, until the next read put it out.
    test('a switch the radio cannot throw does not move', () {
      const fixed = RitXit(shared: true, ritSwitches: false, xitSwitches: false);
      expect(fixed.copyWith(rit: true, xit: true), fixed);
    });

    test('an offset stops at the clarifier\'s range', () {
      expect(const RitXit(ritHz: 9990).nudged(50).ritHz, RitXit.maxHz);
    });

    // Thetis reports offsets to ±99.999 kHz; held to the nudge range on a switch thrown, the
    // offset would differ, and the driver would send it, moving the receiver unasked.
    test('a switch thrown leaves an offset past the range as the radio reported it', () {
      expect(const RitXit(ritHz: 12000, xitHz: -15000).copyWith(xit: true), const RitXit(xit: true, ritHz: 12000, xitHz: -15000));
    });
  });

  group('the Radio panel row', () {
    final p = t.operation.layout.panels;
    const node = EquipmentNode(uuid: 'u1', typeKey: 'fake', name: 'Rig');
    const palette = RadioPalette(face: Colors.black, ink: Colors.amber, label: Colors.amber);
    final asked = <RitXit>[];
    setUp(asked.clear);

    Future<void> pump(WidgetTester tester, RitXit? ritXit, {bool live = true, double width = 360}) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: width,
            height: 160,
            child: RadioReadout(
              node: node,
              state: EquipmentState(
                status: EquipmentStatus.connected,
                vfo: const VfoReading(freqKHz: 7025.0, mode: 'CW'),
                ritXit: ritXit,
              ),
              live: live,
              style: radioStyleModern,
              palette: palette,
              power: null,
              onTune: null,
              powerButton: null,
              onRitXit: (change) => asked.add(change(ritXit!)),
            ),
          ),
        ),
      ),
    );

    // A row of switches for a radio whose clarifiers this app cannot read would offer controls that
    // change nothing.
    testWidgets('shows only for a radio whose clarifiers have been read, and only while it is live', (tester) async {
      await pump(tester, null);
      expect(find.text(p.radioRit), findsNothing);
      await pump(tester, const RitXit(shared: true), live: false);
      expect(find.text(p.radioRit), findsNothing);
      await pump(tester, const RitXit(shared: true));
      expect(find.text(p.radioRit), findsOneWidget);
    });

    testWidgets('a tap switches, the arrows nudge by the mode\'s step, and clear zeroes', (tester) async {
      await pump(tester, const RitXit(rit: true, ritHz: 100, xitHz: 100, shared: true));
      expect(find.text('+0.100'), findsOneWidget);
      await tester.tap(find.text(p.radioXit));
      await tester.tap(find.bySemanticsLabel(p.radioRitXitUp(hz: 10)));
      await tester.tap(find.bySemanticsLabel(p.radioRitXitClear));
      expect(asked, [
        const RitXit(rit: true, xit: true, ritHz: 100, xitHz: 100, shared: true),
        const RitXit(rit: true, ritHz: 110, xitHz: 110, shared: true),
        const RitXit(rit: true, shared: true),
      ]);
    });

    testWidgets('a switch the radio cannot throw is shown and does nothing', (tester) async {
      await pump(tester, const RitXit(rit: true, shared: true, ritSwitches: false, xitSwitches: false));
      await tester.tap(find.text(p.radioRit));
      expect(asked, isEmpty);
    });

    testWidgets('separate offsets are each shown beside their switch', (tester) async {
      await pump(tester, const RitXit(rit: true, ritHz: -120, xitHz: 500));
      expect(find.text('${p.radioRit} −0.120'), findsOneWidget);
      expect(find.text('${p.radioXit} +0.500'), findsOneWidget);
    });

    // With separate offsets the switch's own text is the only place each offset is shown; a label
    // of the name alone leaves a screen reader without it.
    testWidgets('a screen reader hears each offset with its switch', (tester) async {
      await pump(tester, const RitXit(rit: true, ritHz: -300));
      expect(find.bySemanticsLabel('${p.radioRit} −0.300'), findsOneWidget);
    });

    testWidgets('fits a narrow docked pane, the buttons kept whole', (tester) async {
      await pump(tester, const RitXit(rit: true, xit: true, ritHz: -1500, xitHz: 2300), width: 200);
      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel(p.radioRitXitClear), findsOneWidget);
    });
  });
}
