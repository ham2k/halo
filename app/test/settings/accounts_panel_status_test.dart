// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Accounts & Services is where a new operator finds out whether a service is
// connected. An account that explains itself with a description must still
// say when it is not configured: with the description in that line's place,
// a connected QRZ.com and one never set up look the same but for the
// callsign beside the name, which an operator new to the app has no reason
// to expect.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/views/settings/accounts_panel.dart';

import '../support/halo_test_support.dart';

Map<String, dynamic> _account(String key, String label, String? description) => {
  'key': key,
  'ok': true,
  'value': {'key': key, 'extensionKey': key, 'kvKey': key, 'label': label, 'description': ?description, 'fields': const []},
};

class _Extensions extends ExtensionService {
  _Extensions(this.credentials);

  /// Each account's stored credentials. A null map stands for secure
  /// storage that cannot be reached at all; a null entry, for storage that
  /// fails at that account's read.
  final Map<String, Map<String, String>?>? credentials;

  // One instance: a host that changes between reads looks like a runtime
  // replaced mid-query, which the service answers by asking again, forever.
  final _host = FakeExtensionHost({
    'account:*:getDefinition': [
      _account('qrz', 'QRZ.com', 'Callsign lookups'),
      _account('sota', 'SOTAwatch', 'Spots and alerts'),
      _account('bare', 'Bare', null),
    ],
  });

  @override
  ExtensionHost? get host => _host;

  @override
  Future<void> start() async {}

  @override
  Future<Map<String, String>?> getAccountCredentials(String kvKey) async {
    if (credentials == null) return null;
    return credentials!.containsKey(kvKey) ? credentials![kvKey] : const {};
  }
}

/// Each row's subtitle, by label; a row with none is left out.
Future<Map<String, String>> _subtitles(WidgetTester tester, Map<String, Map<String, String>?>? credentials) async {
  await pumpHaLo(
    tester,
    (services) => Scaffold(
      body: CustomScrollView(slivers: [AccountsPanel(services: services)]),
    ),
    extensions: _Extensions(credentials),
  );
  await tester.pumpAndSettle();
  return {
    for (final tile in tester.widgetList<ListTile>(find.byType(ListTile)))
      if (tile.subtitle case final Text subtitle) (tile.title! as Text).textSpan!.toPlainText().split('  ').first: subtitle.textSpan!.toPlainText(),
  };
}

void main() {
  testWidgets('an account with no credentials says so above its description', (tester) async {
    final subtitles = await _subtitles(tester, {
      'qrz': {'username': 'KI2D'},
    });
    expect(subtitles, {'QRZ.com': 'Callsign lookups', 'SOTAwatch': 'Not configured\nSpots and alerts', 'Bare': 'Not configured'});
    // A status, as Station Configuration shows one: in the description's
    // plain style it reads as the first line of the extension's own text.
    final status = find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().startsWith('Not configured'));
    TextSpan? span;
    tester.widget<RichText>(status.first).text.visitChildren((child) {
      if (child is TextSpan && child.text == 'Not configured') span = child;
      return span == null;
    });
    expect(span?.style?.fontStyle, FontStyle.italic);
  });

  // Save with every field left blank stores each as an empty string; read
  // as credentials, that row would show as set up.
  testWidgets('credentials saved blank are not configured', (tester) async {
    final subtitles = await _subtitles(tester, {
      'qrz': {'username': '', 'password': ''},
    });
    expect(subtitles['QRZ.com'], 'Not configured\nCallsign lookups');
  });

  testWidgets('storage it cannot reach calls no account unconfigured', (tester) async {
    // Every account would read as never set up, the operator's saved
    // credentials included; the panel says once, above, what is wrong.
    final subtitles = await _subtitles(tester, null);
    expect(subtitles, {'QRZ.com': 'Callsign lookups', 'SOTAwatch': 'Spots and alerts'}, reason: 'and a row with nothing to say has no blank line');
    expect(find.byIcon(MdiIcons.keyRemove), findsOneWidget, reason: 'without the notice, the operator is told nothing');
  });

  testWidgets('storage that fails partway still names the accounts it read', (tester) async {
    final subtitles = await _subtitles(tester, {'qrz': const {}, 'sota': null});
    expect(subtitles, {'QRZ.com': 'Not configured\nCallsign lookups', 'SOTAwatch': 'Spots and alerts'});
  });
}
