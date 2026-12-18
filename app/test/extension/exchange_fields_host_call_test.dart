// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `getExchangeFields` hands an extension the exchange the logging row draws
// for a contact: what a decoder matches copied text against. Which controls
// count is `exchangeControls`' rule (halo_widgets); these cover the app's
// side of the bridge.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/views/operation_view.dart' show exchangeFieldsOf;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('asks about the contact and operation the caller named', () async {
    Map<String, dynamic>? asked;
    String? askedFor;
    final extensions = ExtensionService()
      ..onExchangeFields = (qso, operationUuid) async {
        asked = qso;
        askedFor = operationUuid;
        return [
          {
            'key': '9adx/theirCounty',
            'extensionKey': 'ham2k-9a-dx',
            'input': {'kind': 'options', 'refType': '9adx', 'field': 'theirCounty'},
          },
        ];
      };
    final result = await extensions.debugHandleHostCall('getExchangeFields', {
      'operationUuid': 'op-1',
      'qso': {
        'their': {'call': '9A1A'},
      },
    });
    expect(askedFor, 'op-1');
    expect(asked, {
      'their': {'call': '9A1A'},
    });
    expect((result as List).single['extensionKey'], 'ham2k-9a-dx');
  });

  // Null, not []: an empty list says the operation runs no contest, which a
  // decoder takes as "match no exchange" rather than "ask again later".
  test('answers null while no operation is open to ask', () async {
    expect(
      await ExtensionService().debugHandleHostCall('getExchangeFields', {
        'qso': {
          'their': {'call': '9A1A'},
        },
      }),
      isNull,
    );
  });

  test('rejects a qso that is not an object, and an operationUuid that is not a string', () async {
    final extensions = ExtensionService()..onExchangeFields = (qso, operationUuid) async => const [];
    await expectLater(extensions.debugHandleHostCall('getExchangeFields', {'qso': '9A1A'}), throwsA(isA<ExtensionHostException>()));
    await expectLater(
      extensions.debugHandleHostCall('getExchangeFields', {'qso': const <String, dynamic>{}, 'operationUuid': 42}),
      throwsA(isA<ExtensionHostException>()),
    );
  });

  // An activity that could not answer, as while extensions restart, leaves
  // an empty or partial list that reads as "this operation runs no contest".
  test('answers null when an activity could not be asked, the controls it did get notwithstanding', () {
    const county = {
      'key': '9adx/theirCounty',
      'input': {'kind': 'options', 'refType': '9adx', 'field': 'theirCounty'},
    };
    expect(exchangeFieldsOf((controls: const [county], loadFailed: false), {'9adx'}), [county]);
    expect(exchangeFieldsOf((controls: const [county], loadFailed: true), {'9adx'}), isNull);
    expect(exchangeFieldsOf((controls: const [], loadFailed: true), {'9adx'}), isNull);
  });
}
