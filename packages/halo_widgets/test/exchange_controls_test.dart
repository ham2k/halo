// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `exchangeControls` decides both what the logging row draws as primary
// fields and what `ctx.getExchangeFields` tells an extension the exchange is.
// The two must agree: a decoder told of a field the row does not draw fills
// in a value the operator cannot see.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/src/logging_controls_metrics.dart';

Map<String, dynamic> control(String key, String kind, String? refType) => {
  'key': key,
  'input': {'kind': kind, 'refType': ?refType},
};

void main() {
  test('keeps the typed fields of the activities the operation runs, in the order given', () {
    final controls = [
      control('9adx/theirCounty', 'options', '9adx'),
      control('pota/hunted', 'refList', 'pota'),
      control('cqww/theirZone', 'text', 'cqww'),
      control('9adx/ourSerial', 'serial', '9adx'),
      control('9adx/theirZone', 'text', '9adx'),
    ];
    expect(exchangeControls(controls, {'9adx', 'pota'}).map((c) => c['key']), ['9adx/theirCounty', '9adx/ourSerial', '9adx/theirZone']);
  });

  // Every installed contest answers `loggingControls`; only running one puts
  // its exchange on the row.
  test('an installed contest the operation does not run has no exchange fields', () {
    expect(exchangeControls([control('cqww/theirZone', 'text', 'cqww')], {'pota'}), isEmpty);
  });

  test('a control naming no ref, or with no input, is no exchange field', () {
    expect(
      exchangeControls(
        [
          control('x/free', 'text', null),
          const {'key': 'x/bare'},
        ],
        {'x'},
      ),
      isEmpty,
    );
  });
}
