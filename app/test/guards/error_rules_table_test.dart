// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// docs/design/error-reporting.md's *Current rules* table is where a reader
// learns which errors never reach the screen or Sentry. A rule that lands
// without its row quietens an error nobody knows is quietened, and a row
// left behind by a removed rule promises a silence the app no longer keeps.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/error_policy.dart';

void main() {
  test("the design doc's rule table names exactly ErrorPolicy's rules, with their dispositions", () {
    final doc = File('../docs/design/error-reporting.md');
    if (!doc.existsSync()) fail('expected ${doc.path} — run this suite from the app package (cwd: ${Directory.current.path})');
    final lines = doc.readAsLinesSync();
    final start = lines.indexWhere((line) => line.startsWith('### Current rules'));
    expect(start, isNot(-1), reason: 'the table lives under a "### Current rules" heading');
    final table = <String, String>{};
    for (final line in lines.skip(start + 1).takeWhile((line) => !line.startsWith('#'))) {
      if (RegExp(r'^\| `([a-z0-9-]+)` \| `(\w+)` \|').firstMatch(line) case final match?) {
        expect(table.containsKey(match[1]), isFalse, reason: '`${match[1]}` has two rows, and only one of them can be right');
        table[match[1]!] = match[2]!;
      }
    }

    expect(table, {for (final rule in ErrorPolicy.rules) rule.id: rule.disposition.name});
  });
}
