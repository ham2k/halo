// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_store_settings.dart' show extensionKeyOfForm;

void main() {
  test('every kind of form names the extension key its secrets go with', () {
    // One that names nobody's keeps its secret through the uninstall, for the
    // next bundle under the key.
    for (final id in ['w7abc-log', 'w7abc-log_upload', 'ext:w7abc-log:clock', 'integration:w7abc-log:upload', 'assistant:w7abc-log_x:upload']) {
      expect(extensionKeyOfForm(id), 'w7abc-log', reason: id);
    }
    // The kernel holds a key a bundle defines to its prefix and nothing more.
    expect(extensionKeyOfForm('w7abc-log-a:b_token'), 'w7abc-log-a:b');
  });
}
