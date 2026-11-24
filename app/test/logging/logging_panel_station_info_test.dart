// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Station Configuration's "Track Station Info for each QSO" (HALO-263)
// captures rig/antenna/key at save time through LoggingControls'
// decorateQsoBeforeSave hook — the same seam extensions use to project their
// own data onto a QSO just before it's written.

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/logging_panel.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late Operation operation;

  setUp(() async {
    final harness = await makeHaLoServices();
    services = harness.services;
    operation = await services.operations.create(stationCall: 'N0CALL', userTitle: 'Test Op');
  });

  Widget wrap(Widget child) => TranslationProvider(
    child: MaterialApp(
      home: Scaffold(body: SizedBox(width: 400, height: 800, child: child)),
    ),
  );

  LoggingPanel panel() =>
      LoggingPanel(operation: operation, services: services, qsos: const [], loggingControls: const [], onCommandAction: (action, [params]) async {});

  Future<Map<String, dynamic>> decorate(WidgetTester tester, Map<String, dynamic> qso) {
    final controls = tester.widget<LoggingControls>(find.byType(LoggingControls));
    return controls.log.decorateQsoBeforeSave!(qso, controls.log.operation.data);
  }

  testWidgets('captures only the tracked fields, leaving the rest of the QSO alone', (tester) async {
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Test Radio');
    await services.cat.addNode(typeKey: antennaModel.variants.first.key, name: 'Dipole');
    await services.cat.addNode(typeKey: keyModel.variants.first.key, name: 'Bug');
    services.radio.setVfo('vfoA', power: 100);
    // The VFO's persist debounce, which would otherwise outlive the tree.
    await tester.runAsync(services.radio.flushPendingWrites);
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'rig', 'antenna', 'power'});

    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    final result = await decorate(tester, {
      'our': {'call': 'N0CALL'},
      'their': {'call': 'W1AW'},
    });

    expect(result['our']['rig'], 'Test Radio');
    expect(result['our']['antenna'], 'Dipole');
    expect(result['power'], 100, reason: 'top-level, alongside freq/band/mode — QSON convention, not our.power');
    expect(result['our']['call'], 'N0CALL', reason: 'existing our fields must survive the merge');
    expect(result['our'].containsKey('key'), isFalse, reason: 'key was not in stationInfoTrackedFields');
    expect(result['their']['call'], 'W1AW');
  });

  // The trap: one pick for what keys and what is logged — a radio keying
  // over CAT, the default keyer, left the key field empty.
  testWidgets('a tracked key is the paddle on the desk, while the radio keys the messages', (tester) async {
    final radio = await services.cat.addNode(typeKey: 'placeholder-radio', name: 'Bench Rig', config: placeholderRadioModel.variants.single.defaultConfig);
    await services.cat.addNode(typeKey: keyModel.variants.first.key, name: 'Bencher');
    expect(services.cat.designatedFor(kCategoryKey), radio.uuid, reason: 'sanity: the radio keys');
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'key'});
    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    expect((await decorate(tester, {'our': {}}))['our']['key'], 'Bencher');
  });

  testWidgets('never captures over a power the QSO already states', (tester) async {
    // The entry's own power — typed into the Power control, corrected in the
    // More pane, or carried by the record being edited — is the operator
    // speaking. Ambient capture fills a gap; without this guard, saving a
    // correction to an old QSO would rewrite the power it was worked at with
    // whatever the rig is set to today.
    services.radio.setVfo('vfoA', power: 100);
    // The VFO's persist debounce, which would otherwise outlive the tree.
    await tester.runAsync(services.radio.flushPendingWrites);
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'power'});

    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    final result = await decorate(tester, {'our': {}, 'power': 5});

    expect(result['power'], 5);
  });

  testWidgets('does not capture power when unset, even if tracked', (tester) async {
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'power'});
    // currentPower left at its default (null/unset).

    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    final result = await decorate(tester, {'our': {}});

    expect(result.containsKey('power'), isFalse);
  });

  testWidgets('captures nothing when tracking is off', (tester) async {
    await services.cat.addNode(typeKey: 'kenwood-serial', name: 'Test Radio');
    await services.settings.setStationInfoTrackedFields({'rig'});
    // trackStationInfo left at its default (off).

    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    final result = await decorate(tester, {'our': {}});

    expect(result['our'].containsKey('rig'), isFalse);
  });

  testWidgets('captures nothing for a field whose designation is None', (tester) async {
    await services.settings.setTrackStationInfo(true);
    await services.settings.setStationInfoTrackedFields({'rig', 'antenna'});
    // No radio, no antenna ever added — nothing to designate.

    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    final result = await decorate(tester, {'our': {}});

    expect(result['our'].containsKey('rig'), isFalse);
    expect(result['our'].containsKey('antenna'), isFalse);
  });

  // `opStyle` is how a contact was worked. An edit saved today must not write
  // today's style over it — nor give one to a contact logged before styles
  // existed — and a timeline marker is no contact at all.
  testWidgets("a new contact records its set's style; an edit and an event row do not", (tester) async {
    services.openOperationContext('op');
    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));

    expect((await decorate(tester, {'our': {}}))['opStyle'], 'normal');
    services.cat.setStyle('A', OperatingStyle.run);
    expect((await decorate(tester, {'our': {}}))['opStyle'], 'run');
    expect((await decorate(tester, {'uuid': 'logged-before', 'our': {}})).containsKey('opStyle'), isFalse);
    expect((await decorate(tester, {'uuid': 'logged-sp', 'opStyle': 'normal', 'our': {}}))['opStyle'], 'normal');
    expect((await decorate(tester, {'band': 'event', 'our': {}})).containsKey('opStyle'), isFalse);
  });

  // An untracked style is a guess: a phone CQ called by mouth reads `normal`,
  // a forgotten Run stays `run`. Recorded, it would sit in the log as fact.
  testWidgets('an untracked style is recorded as none: not yet keyed in this operation, or never tracked', (tester) async {
    services.openOperationContext('op');
    await tester.pumpWidget(wrap(panel()));
    await tester.pump(const Duration(milliseconds: 100));
    expect((await decorate(tester, {'our': {}})).containsKey('opStyle'), isFalse, reason: 'the default, before any keying');

    await services.settings.setSettingValue(SettingsService.loggingGroup, 'trackOpStyle', 'never');
    services.cat.pickRunning('A', true);
    expect((await decorate(tester, {'our': {}})).containsKey('opStyle'), isFalse);

    await services.settings.setSettingValue(SettingsService.loggingGroup, 'trackOpStyle', 'always');
    services.cat.setStyle('A', OperatingStyle.run);
    expect((await decorate(tester, {'our': {}}))['opStyle'], 'run');
  });
}
