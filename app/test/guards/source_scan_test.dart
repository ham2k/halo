// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The guards that read source stand on blankNonCode. Where it takes code for
// string, a guard passes over that code without a word — so each case here is
// a shape of Dart after which code has to still read as code.

import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

const _marker = 'Colors.red';

/// Whether code placed after [before] still reads as code.
bool _seesCodeAfter(String before) => blankNonCode('$before\nfinal c = $_marker;\n').contains(_marker);

void main() {
  test('blanks comments and strings, and keeps every offset', () {
    const source = "final a = 'Colors.red'; // Colors.red\n/* Colors.red\n */ final b = 1;";
    final blanked = blankNonCode(source);
    expect(blanked, isNot(contains(_marker)));
    expect(blanked.length, source.length);
    expect('\n'.allMatches(blanked).length, '\n'.allMatches(source).length);
    expect(blanked, contains('final b = 1;'));
  });

  // A backslash does not escape in a raw string, so the quote after it closes
  // the string. Read as an escape, the string runs on to the next quote in
  // the file and everything between is skipped.
  test(r"code after a raw string that ends in a backslash is still code", () {
    expect(_seesCodeAfter(r"final sep = r'\';"), isTrue);
    expect(_seesCodeAfter(r'final sep = r"\";'), isTrue);
  });

  // Read as an empty string followed by a new one, a triple quote leaves the
  // scanner inside a string or outside one depending on how many quotes the
  // text between happens to hold.
  test('code after a triple-quoted string is still code, whatever quotes it holds', () {
    expect(_seesCodeAfter("final page = '''it's one quote''';"), isTrue);
    expect(_seesCodeAfter('final page = """one " quote""";'), isTrue);
    expect(_seesCodeAfter("final page = r'''C:\\dir\\''';"), isTrue);
  });

  // Read without the escape, `\'` closes the string and the quote that really
  // closes it opens another, which runs to the end of the file.
  test('an escaped quote does not end a string, and an escaped dollar starts no interpolation', () {
    expect(_seesCodeAfter(r"final s = 'it\'s';"), isTrue);
    expect(_seesCodeAfter(r'final s = "say \"hi\"";'), isTrue);
    expect(_seesCodeAfter(r"final s = '\${';"), isTrue);
  });

  // A raw string interpolates nothing: read as one, this `${` waits for a
  // brace that never comes.
  test(r'a raw string holding ${ ends at its quote', () {
    expect(_seesCodeAfter(r"final s = r'${';"), isTrue);
  });

  test('a comment inside an interpolation does not end it', () {
    expect(_seesCodeAfter("final s = '\${a /* } ' */ + b}';"), isTrue);
  });

  test('a quote inside an interpolation does not end the string around it', () {
    expect(_seesCodeAfter(r"final s = 'a ${map['key']} b ${f('}')} c';"), isTrue);
    expect(blankNonCode(r"final s = 'a ${map['Colors.red']} b';"), isNot(contains(_marker)));
  });

  test('block comments nest', () {
    expect(blankNonCode('/* a /* b */ Colors.red */ final c = 1;'), isNot(contains(_marker)));
    expect(_seesCodeAfter('/* a /* b */ c */'), isTrue);
  });
}
