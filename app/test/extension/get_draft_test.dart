// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.getDraft`: what an extension reads of the contact a logging set is
// composing. Which set it reads, and what the fields hold, are the panel's
// (logging/logging_panel_draft_sets_test.dart); these cover the bridge.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('answers the set read and its contact, for the set and operation named', () async {
    (String?, String?)? asked;
    final extensions = ExtensionService()
      ..onReadDraft = (operationUuid, set) {
        asked = (operationUuid, set);
        return (
          set: 'B',
          qso: {
            'their': {'call': '9A1A'},
          },
        );
      };
    expect(await extensions.debugHandleHostCall('getDraft', {'set': 'B', 'operationUuid': 'op-1'}), {
      'set': 'B',
      'qso': {
        'their': {'call': '9A1A'},
      },
    });
    expect(asked, ('op-1', 'B'));
  });

  // `qso: null` is an empty entry in a set that is there; a whole null is no
  // set to read. A decoder treats the first as "nothing typed yet".
  test('keeps an empty entry apart from no set to read', () async {
    final extensions = ExtensionService()..onReadDraft = (operationUuid, set) => set == 'B' ? null : (set: 'A', qso: null);
    expect(await extensions.debugHandleHostCall('getDraft', const <String, dynamic>{}), {'set': 'A', 'qso': null});
    expect(await extensions.debugHandleHostCall('getDraft', {'set': 'B'}), isNull);
    expect(await ExtensionService().debugHandleHostCall('getDraft', const <String, dynamic>{}), isNull);
  });

  test('a set that is neither A nor B is refused', () async {
    final extensions = ExtensionService()..onReadDraft = (operationUuid, set) => (set: 'A', qso: null);
    await expectLater(extensions.debugHandleHostCall('getDraft', {'set': 'a'}), throwsFormatException);
  });
}
