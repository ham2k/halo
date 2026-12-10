// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The row keeps each side's fields together — ours, Sent and our serial;
// theirs, Rcvd, State, Grid and their exchange — and Swap Logging Fields puts
// theirs first, in the row and in the keyboard's walk through it — always, or only
// while a set searches and pounces, when the operator copies what they hear
// before sending their own. The activity names no order for it: our serial is
// recognised as the one `serial` field, so every contest that numbers its
// contacts gets the swap without a release of its own.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

/// Our serial, then theirs and a section, whatever the style asked in.
class _Numbered extends ExtensionServiceWithFakeHost {
  _Numbered() : super(FakeExtensionHost({}));

  @override
  Future<ControlsResult> loggingControls(Map<String, dynamic> operationData, {Map<String, dynamic>? qso}) async {
    final refs = operationData['refs'];
    if (refs is! List || refs.isEmpty) return (controls: const <Map<String, dynamic>>[], loadFailed: false);
    return (
      controls: [
        {
          'key': 'c/ourSerial',
          'label': 'Our Nr',
          'order': 10,
          'input': {
            'kind': 'serial',
            'refType': 'c',
            'field': 'ourSerial',
            'sequence': {'key': 'serial'},
          },
        },
        {
          'key': 'c/theirSerial',
          'label': 'Their Nr',
          'order': 20,
          'input': {'kind': 'text', 'refType': 'c', 'field': 'theirSerial'},
        },
        {
          'key': 'c/section',
          'label': 'Sect',
          'order': 30,
          'input': {'kind': 'text', 'refType': 'c', 'field': 'section'},
        },
      ],
      loadFailed: false,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The row's labelled fields, left to right.
  List<String> rowOrder(WidgetTester tester, {bool contest = true}) {
    final labels = [
      'Sent',
      'Rcvd',
      if (contest) ...['Our Nr', 'Their Nr', 'Sect'],
      'State',
      'Grid',
    ];
    final at = {for (final label in labels) label: tester.getTopLeft(find.widgetWithText(TextField, label)).dx};
    return labels..sort((a, b) => at[a]!.compareTo(at[b]!));
  }

  Future<HaLoServices> open(WidgetTester tester, String fieldOrder, {bool contest = true}) async {
    tester.view.physicalSize = const Size(1400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final HaLoHarness(:services) = await makeHaLoServices(extensions: _Numbered());
    await services.settings.setSettingValue(SettingsService.loggingGroup, 'swapLoggingFields', fieldOrder);
    await services.settings.setShowStateField(true);
    await services.settings.setShowGridField(true);
    final operation = await services.operations.create(stationCall: 'N0CALL', userTitle: 'Test Op');
    await services.operations.saveData(
      Operation(
        uuid: operation.uuid,
        data: {
          ...operation.data,
          'refs': [
            if (contest) {'type': 'c', 'ref': 'C-1'},
          ],
        },
      ),
    );
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return services;
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  const ours = ['Sent', 'Our Nr', 'Rcvd', 'State', 'Grid', 'Their Nr', 'Sect'];
  const theirs = ['Rcvd', 'State', 'Grid', 'Their Nr', 'Sect', 'Sent', 'Our Nr'];

  testWidgets('by style, a set swaps to theirs first when it pounces, and back when it runs', (tester) async {
    final services = await open(tester, 'byStyle');
    expect(rowOrder(tester), ours, reason: 'styles untracked: a run\'s layout');

    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpAndSettle();
    expect(rowOrder(tester), theirs);

    services.cat.setStyle('A', OperatingStyle.run);
    await tester.pumpAndSettle();
    expect(rowOrder(tester), ours);
    await close(tester);
  });

  // Split is the pouncing side of a pileup: read as anything but S&P, going split mid-contact
  // would turn the fields around under the operator.
  testWidgets('by style, going split keeps theirs first', (tester) async {
    final services = await open(tester, 'byStyle');
    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpAndSettle();
    services.radio.setVfo('vfoA', freq: 14195.0, mode: 'USB', txFreq: 14200.0);
    await tester.pumpAndSettle();
    expect(services.cat.trackedStyleOf('A'), OperatingStyle.split);
    expect(rowOrder(tester), theirs);
    await close(tester);
  });

  testWidgets('always ours first, pouncing changes nothing', (tester) async {
    final services = await open(tester, 'oursFirst');
    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpAndSettle();
    expect(rowOrder(tester), ours);
    await close(tester);
  });

  testWidgets('always theirs first, running too', (tester) async {
    final services = await open(tester, 'theirsFirst');
    services.cat.setStyle('A', OperatingStyle.run);
    await tester.pumpAndSettle();
    expect(rowOrder(tester), theirs);
    await close(tester);
  });

  // The keyboard walks its own list of the row's fields: a list left in the
  // row's old order sends Tab from their last field somewhere other than the
  // next field the operator sees.
  testWidgets('theirs first, Tab walks from their last field on to ours', (tester) async {
    await open(tester, 'theirsFirst');
    FocusNode focusOf(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label)).focusNode!;
    focusOf('Sect').requestFocus();
    await tester.pumpAndSettle();
    expect(focusOf('Sect').hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    expect(focusOf('Sent').hasFocus, isTrue);
    await close(tester);
  });

  // Nothing an activity answers moves the row here, so the swap has to come
  // from the style change itself.
  testWidgets('by style, the reports alone swap with no activity in the operation', (tester) async {
    final services = await open(tester, 'byStyle', contest: false);
    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpAndSettle();
    expect(rowOrder(tester, contest: false), ['Rcvd', 'State', 'Grid', 'Sent']);

    services.cat.setStyle('A', OperatingStyle.run);
    await tester.pumpAndSettle();
    expect(rowOrder(tester, contest: false), ['Sent', 'Rcvd', 'State', 'Grid']);
    await close(tester);
  });
}
