// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An activity can lay its fields out by the operating style a logging set
// works in — a contest's own exchange first while running, the other
// station's first while pouncing — so each set asks for its fields with its
// style, and asks again when the style changes, before any call is typed.
// Asked once for the whole operation, with no style, the row would keep the
// run layout while the operator pounces, until the next contact.

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

/// Answers with one field labelled by the style it was asked in, and keeps every `qso` asked with.
class _ByStyle extends ExtensionServiceWithFakeHost {
  _ByStyle() : super(FakeExtensionHost({}));

  final asked = <Map<String, dynamic>?>[];

  @override
  Future<ControlsResult> loggingControls(Map<String, dynamic> operationData, {Map<String, dynamic>? qso}) async {
    asked.add(qso);
    final refs = operationData['refs'];
    if (refs is! List || refs.isEmpty) return (controls: const <Map<String, dynamic>>[], loadFailed: false);
    final label = switch (qso?['opStyle']) {
      'normal' => 'Exch S&P',
      'run' => 'Exch Run',
      _ => 'Exch',
    };
    return (
      controls: [
        {
          'key': 'c/exchange',
          'label': label,
          'icon': 'flag-checkered',
          'input': {'kind': 'text', 'refType': 'c', 'field': 'exchange'},
        },
      ],
      loadFailed: false,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets("each set's fields are asked for in the style it works, and again as it changes", (tester) async {
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final extensions = _ByStyle();
    final HaLoHarness(:services) = await makeHaLoServices(extensions: extensions);
    final operation = await services.operations.create(stationCall: 'N0CALL', userTitle: 'Test Op');
    await services.operations.saveData(
      Operation(
        uuid: operation.uuid,
        data: {
          ...operation.data,
          'refs': [
            {'type': 'c', 'ref': 'C-1'},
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
    expect(find.widgetWithText(TextField, 'Exch'), findsOneWidget, reason: 'styles untracked: the operation\'s own fields, asked with no style');

    // Picked by hand, the style is tracked from then on.
    services.cat.setStyle('A', OperatingStyle.normal);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Exch S&P'), findsOneWidget, reason: 'pouncing, before any call is typed');
    expect(extensions.asked.whereType<Map<String, dynamic>>().map((qso) => qso['opStyle']), contains('normal'));

    services.cat.setStyle('A', OperatingStyle.run);
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Exch Run'), findsOneWidget, reason: 'asked again the moment the style changes');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
