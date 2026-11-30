// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The app's own N1MM and WSJT-X listeners, retired: an install that had one
// listening is owed the extension that listens for that program now, and gets
// it with its switch, port and group as the operator left them.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/preloaded_extensions.dart';
import 'package:ham2k_logger/services/extensions/retired_listeners.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SettingsService> _settings(Map<String, Object> prefs) async {
  SharedPreferences.setMockInitialValues(prefs);
  return SettingsService(await SharedPreferences.getInstance());
}

void main() {
  test('an install that listened is owed the extension for each program it listened for', () async {
    // Both protocols defaulted on once listening was: an operator who never
    // touched them heard both.
    final both = await _settings({'listenForOtherAppsEnabled': true});
    expect(twinsStillWanted(both, const []), containsAll(['ham2k-n1mm-integration', 'ham2k-wsjtx-integration']));

    final wsjtxOnly = await _settings({'listenForOtherAppsEnabled': true, 'n1mmProtocolEnabled': false});
    expect(twinsStillWanted(wsjtxOnly, const []), contains('ham2k-wsjtx-integration'));
    expect(twinsStillWanted(wsjtxOnly, const []), isNot(contains('ham2k-n1mm-integration')), reason: 'a program it chose not to hear is not installed');
  });

  test('an install that never listened is owed nothing: the dialog offers the extensions instead', () async {
    final settings = await _settings({'n1mmProtocolEnabled': true});
    expect(twinsStillWanted(settings, const []), isNot(contains('ham2k-n1mm-integration')));
    expect(twinsStillWanted(settings, const []), isNot(contains('ham2k-wsjtx-integration')));
  });

  test('one the operator uninstalled after it arrived is not fetched back', () async {
    final settings = await _settings({'listenForOtherAppsEnabled': true});
    await settings.setExtensionAdopted({'ham2k-n1mm-integration': '0.1.0'});
    expect(twinsStillWanted(settings, const []), isNot(contains('ham2k-n1mm-integration')));
  });

  test("the extension arrives listening, on the operator's port and group, and only those they set", () async {
    final settings = await _settings({'listenForOtherAppsEnabled': true, 'wsjtxListenPort': 2238, 'wsjtxMulticastGroup': '224.0.0.73'});
    final written = <String, Map<String, dynamic>>{};
    Future<void> write({required String panelKey, required List<Map<String, dynamic>> fields, required Map<String, dynamic> values}) async =>
        written[panelKey] = values;

    await carryRetiredListener('ham2k-wsjtx-integration', settings, writePanelConfig: write);
    await carryRetiredListener('ham2k-n1mm-integration', settings, writePanelConfig: write);
    await carryRetiredListener('ham2k-pota', settings, writePanelConfig: write);

    expect(written, {
      'integration:ham2k-wsjtx-integration:wsjtx': {'port': 2238, 'address': '224.0.0.73'},
      // Kept at its default, the port is left to the extension's own.
      'integration:ham2k-n1mm-integration:n1mm': <String, dynamic>{},
    });
    expect(settings.listenerIntegrationsOn, unorderedEquals(['integration:ham2k-wsjtx-integration:wsjtx', 'integration:ham2k-n1mm-integration:n1mm']));
  });
}
