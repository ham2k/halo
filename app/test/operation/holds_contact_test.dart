// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/operation/logging_panel.dart' show holdsContact;

void main() {
  // `host.logQso` logs through the fields only while they still show the
  // contact it names: logging them once the operator typed another would
  // log the wrong station and throw their work away.
  test('the fields hold a contact only while its station and the reports it names are unchanged', () {
    final logged = {
      'their': {'call': 'K1ABC', 'grid': 'FN42', 'sent': '-07'},
      'our': {'sent': '-12'},
    };
    Map<String, dynamic> entry({String call = 'k1abc', String? grid, String rcvd = '-07', String? sent = '-12'}) => {
      'their': {'call': call, 'grid': ?grid, 'sent': rcvd},
      'our': {'sent': ?sent},
    };
    expect(holdsContact(entry(), logged), isTrue, reason: 'a grid the fields never wrote is no change');
    expect(holdsContact(entry(grid: 'FN42hn'), logged), isTrue, reason: "a lookup's finer grid is the same place");
    expect(holdsContact(entry(grid: 'EM10'), logged), isFalse);
    expect(holdsContact(entry(call: 'K1ABD'), logged), isFalse);
    expect(holdsContact(entry(rcvd: '-08'), logged), isFalse);
    expect(holdsContact(entry(sent: '+01'), logged), isFalse);
    expect(
      holdsContact(entry(sent: '+01', rcvd: '599'), {
        'their': {'call': 'K1ABC'},
      }),
      isTrue,
      reason: 'a contact that names no reports leaves the ones typed to the operator',
    );
  });

  // The same station on another band or mode is another contact: logging the
  // fields for it would put the operator's 20m CW contact in the log in place
  // of the extension's 40m FT8 one, and tell the extension it was logged.
  test('the fields on another band or mode hold another contact', () {
    final ft8 = {
      'their': {'call': 'K1ABC'},
      'band': '40m',
      'mode': 'FT8',
    };
    Map<String, dynamic> entry({String band = '40m', String mode = 'FT8'}) => {
      'their': {'call': 'K1ABC'},
      'band': band,
      'mode': mode,
    };
    expect(holdsContact(entry(), ft8), isTrue);
    expect(holdsContact(entry(band: '20m'), ft8), isFalse);
    expect(holdsContact(entry(mode: 'CW'), ft8), isFalse);
  });
}
