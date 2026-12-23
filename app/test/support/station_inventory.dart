// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Station page's Equipment Inventory: a row under CAT Control Preferences, and behind it the
// pane listing every device, with Add in its header.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the inventory's pane from the Station page, unless it is already open. Fixed pumps:
/// a radio in it may be connecting, and its spinner never settles.
Future<void> openStationInventory(WidgetTester tester) async {
  if (inventoryPaneOpen()) return;
  final row = find.text(t.settings.station.equipmentInventory).last;
  await tester.ensureVisible(row);
  await tester.pump();
  await tester.tap(row);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

/// Whether the inventory's pane is open: its header's Add.
bool inventoryPaneOpen() => find.widgetWithText(FilledButton, t.settings.station.add).evaluate().isNotEmpty;
