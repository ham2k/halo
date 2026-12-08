// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The theme's field border resolves by state, which is how a theme sets an
// unfilled field's resting and disabled line. Material paints such a border as
// it is, ahead of the line it draws for a FILLED field. So a decoration that
// turns `filled` on and inherits the theme's border wears the unfilled line: a
// different color at rest, and 12% where a filled field's is 38% when
// disabled. Nothing throws and no test of the field's behavior notices.
//
// So this reads the UI source for decorations that fill themselves and checks
// each states a `border` of its own. `haloFilledDecoration` is the one-line
// way to, for a decoration with no border yet. A decoration THEME is read too:
// one handed to a `DropdownMenu` is laid over the ambient theme, which fills
// every slot it leaves unset.
//
// Read by shape, so not everything is seen: a `filled` set anywhere but in the
// arguments of one of the calls named below, or a field the theme itself fills
// (which wears the theme's line, by design).

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

List<File> _uiSources() {
  final roots = [Directory('lib'), Directory('../packages/halo_widgets/lib')];
  // Loudly, not vacuously: a suite run from an unexpected cwd would otherwise
  // scan nothing, find nothing, and pass while enforcing nothing at all.
  for (final root in roots) {
    if (!root.existsSync()) {
      fail('expected ${root.path} to exist — run this suite from the app package (cwd: ${Directory.current.path})');
    }
  }
  return [for (final root in roots) ...root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart') && !f.path.endsWith('.g.dart'))];
}

// Any value but a literal `false`: a flag passed straight in fills the field
// on one of its branches.
final _fills = RegExp(r'\bfilled\s*:(?!\s*false\b)');
final _callee = RegExp(r'([A-Za-z_][A-Za-z0-9_]*)\s*$');
// As a named argument: `x ? border : null` has the same three tokens.
final _border = RegExp(r'[(,]\s*border\s*:(?!\s*null\b)');
const _decorations = {'InputDecoration', 'InputDecorationTheme', 'InputDecorationThemeData', 'copyWith'};

/// The call whose argument list holds [at] in [code]: the name it is made on,
/// and the arguments written directly in it, with every nested bracket's
/// contents left out.
({String callee, String ownArguments})? _callAround(String code, int at) {
  var open = at;
  for (var depth = 0; ; open--) {
    if (open < 0) return null;
    final char = code[open];
    if (char == ')' || char == ']' || char == '}') depth++;
    if (char == '(' || char == '[' || char == '{') {
      if (depth == 0) break;
      depth--;
    }
  }
  final own = StringBuffer();
  var depth = 0;
  for (var i = open; i < code.length; i++) {
    final char = code[i];
    if (char == '(' || char == '[' || char == '{') depth++;
    if (depth == 1) own.write(char);
    if (char == ')' || char == ']' || char == '}') depth--;
    if (depth == 0) break;
  }
  return (callee: _callee.firstMatch(code.substring(0, open))?.group(1) ?? '', ownArguments: own.toString());
}

/// Where [code] fills a decoration, and whether that decoration states a
/// border.
List<({int at, bool statesBorder})> _filledDecorations(String code) => [
  for (final match in _fills.allMatches(code))
    // A decoration or a decoration theme, built or copied. Anything else that
    // takes `filled:` is a widget of the app's, passing the word along to one
    // of these.
    if (_callAround(code, match.start) case final call? when _decorations.contains(call.callee))
      (at: match.start, statesBorder: _border.hasMatch(call.ownArguments)),
];

void main() {
  // The shapes that read as a stated border and are not one, and the fills
  // that are not the literal `true`.
  test('the scan tells a stated border from what only looks like one', () {
    List<bool> scan(String source) => [for (final found in _filledDecorations(blankNonCode(source))) found.statesBorder];

    expect(scan('InputDecoration(filled: true, fillColor: c)'), [false]);
    expect(scan('InputDecoration(filled: true, border: const OutlineInputBorder())'), [true]);
    expect(scan('d.copyWith(filled: filled, fillColor: c)'), [false], reason: 'a flag fills it on one branch');
    expect(scan('InputDecorationTheme(filled: true, focusedBorder: f)'), [false], reason: 'a theme, and another border slot');
    expect(scan('InputDecoration(filled: true, enabledBorder: flagged ? border : null)'), [false], reason: 'a ternary, not an argument');
    expect(scan('InputDecoration(filled: true, border: null)'), [false]);
    expect(scan('InputDecoration(filled: true, suffixIcon: Box(border: b))'), [false], reason: "another widget's border");
    expect(scan('InputDecoration(filled: false)'), isEmpty);
    expect(scan('KeyPicker(filled: true)'), isEmpty, reason: 'not a decoration');
  });

  test('a decoration that fills itself states its own border', () {
    final inheriting = <String>[];
    var decorations = 0;
    for (final file in _uiSources()) {
      final raw = file.readAsStringSync();
      for (final found in _filledDecorations(blankNonCode(raw))) {
        decorations++;
        if (!found.statesBorder) inheriting.add('${file.path.replaceAll(r'\', '/')}:${'\n'.allMatches(raw.substring(0, found.at)).length + 1}');
      }
    }
    // The search boxes alone are more than this. Finding none means the
    // patterns above no longer match how a decoration is written.
    expect(decorations, greaterThan(8), reason: 'the scan found almost no filled decorations: the patterns no longer match the source');
    expect(
      inheriting,
      isEmpty,
      reason:
          'A filled field that inherits the theme border wears an unfilled field\'s line.\n'
          'Fill it with haloFilledDecoration(decoration, fillColor), or state its `border:`.\n'
          'Found:\n${inheriting.join('\n')}',
    );
  });
}
