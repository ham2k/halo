// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the English must be for i18n.ham2k.net to take it. The push runs only
// after a merge (.github/workflows/i18n-push.yml), so a refusal there is a red
// run on `main` and translators left on the old English; this catches it
// before the merge instead.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('no English group has a child named like a plural form', () {
    // slang reads an object whose keys are all plural forms as a plural, in
    // each language's file on its own. A pull writes only the translated
    // children, so `antennaTypes` with just `other` translated would be read
    // there as a plural. The server refuses such a group at push; rename the
    // child (`otherType`, `generic`).
    final cli = File('h2k-i18n.mjs').readAsStringSync();
    final declared = RegExp(r"PLURAL_FORMS = new Set\(\[([^\]]*)\]\)").firstMatch(cli);
    expect(declared, isNotNull, reason: "h2k-i18n.mjs no longer declares PLURAL_FORMS; read the forms from wherever it does");
    final forms = RegExp(r"'(\w+)'").allMatches(declared!.group(1)!).map((m) => m.group(1)!).toSet();
    expect(forms, contains('other'));

    // The server reads a key without its slang modifiers (`other(name)` is
    // `other`), and only strings make a plural: a group whose one child is a
    // group named `other` is refused like any other.
    final offenders = <String>[];
    void check(String path, Object? node) {
      if (node is! Map<String, dynamic>) return;
      if (node.isNotEmpty && node.entries.every((e) => forms.contains(e.key) && e.value is String)) return;
      for (final MapEntry(:key, :value) in node.entries) {
        final child = path.isEmpty ? key : '$path.$key';
        if (forms.contains(key.split('(').first)) offenders.add(child);
        check(child, value);
      }
    }

    check('', jsonDecode(File('lib/i18n/en.i18n.json').readAsStringSync()));
    expect(offenders, isEmpty);
  });

  test("every note sits beside the string it describes, named as the string is without its parameters", () {
    // The server matches a note to its string by the string's bare name: `@audioOverDevice` for
    // `audioOverDevice(device)`. A note named with the parameters, or one whose string was renamed
    // away, refuses the whole English push, and slang drops it from the doc comments too.
    final offenders = <String>[];
    void check(String path, Object? node) {
      if (node is! Map<String, dynamic>) return;
      final names = {
        for (final key in node.keys)
          if (!key.startsWith('@')) key.split('(').first,
      };
      for (final MapEntry(:key, :value) in node.entries) {
        final child = path.isEmpty ? key : '$path.$key';
        if (key.startsWith('@') && !names.contains(key.substring(1))) offenders.add(child);
        check(child, value);
      }
    }

    check('', jsonDecode(File('lib/i18n/en.i18n.json').readAsStringSync()));
    expect(offenders, isEmpty);
  });
}
