// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A theme token is read by name, and the name is a string: `tokens['sheet.row']`.
// A misspelled one compiles, and throws only when its widget first builds —
// for a sheet or a dialog, the first time somebody opens it. So this reads the
// UI SOURCE for the names written at a read and checks each against the token
// table, which turns the typo into a failed build.
//
// A read is recognised by what it is made on: a `HaloTokens` expression
// (`HaloTokens.of(context)[…]`, `.fromTheme(theme)[…]`, `.light[…]`) or a
// local called `tokens` in a file that names `HaloTokens` (other files have
// `tokens` of their own: an account's). A read on anything else, or with a
// name that is not a string literal at the read, is not checked — which is
// why HaloTokens' own doc asks for that shape.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

import 'source_scan.dart';

/// Every non-generated `.dart` file under the app's and the widget package's
/// `lib/`.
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

// Matched against blanked source, where a string literal is spaces between
// the brackets: the name itself is read back from the real source.
const _receiver = r'(?:(?<![A-Za-z0-9_.])tokens|HaloTokens\s*\.\s*(?:of|fromTheme)\s*\([^()]*\)|HaloTokens\s*\.\s*(?:light|dark))';
final _read = RegExp('$_receiver\\s*\\[(\\s+)\\]');
final _prefix = RegExp('$_receiver\\s*\\.\\s*under\\s*\\((\\s+)\\)');

/// The string literal that fills [match]'s first group in [raw], unquoted.
String _literal(String raw, RegExpMatch match) {
  final text = raw.substring(match.end - 1 - match.group(1)!.length, match.end - 1).trim();
  return text.substring(1, text.length - 1);
}

/// The names pinned in the widget package's `theme_tokens_test.dart`: the keys
/// of its `_pinnedTokens` map, read from its source.
Set<String> _pinnedNames() {
  final file = File('../packages/halo_widgets/test/theme_tokens_test.dart');
  if (!file.existsSync()) fail('expected ${file.path} to exist (cwd: ${Directory.current.path})');
  final source = file.readAsStringSync();
  final start = source.indexOf('const _pinnedTokens');
  final end = source.indexOf('\n};', start);
  if (start < 0 || end < 0) fail('${file.path} no longer declares `const _pinnedTokens = {…};`, which this reads the pins from');
  return {for (final match in RegExp(r"^\s*'([^']+)'\s*:", multiLine: true).allMatches(source.substring(start, end))) match.group(1)!};
}

void main() {
  test('every token name written at a read is a token, and one a widget reads has its color pinned', () {
    final unknown = <String>[];
    final unpinned = <String>[];
    final pinned = _pinnedNames();
    var reads = 0;
    for (final file in _uiSources()) {
      final raw = file.readAsStringSync();
      final code = blankNonCode(raw);
      if (!code.contains('HaloTokens')) continue;
      String at(RegExpMatch match) => '${file.path.replaceAll(r'\', '/')}:${'\n'.allMatches(raw.substring(0, match.start)).length + 1}';
      for (final match in _read.allMatches(code)) {
        reads++;
        final name = _literal(raw, match);
        if (!ham2kThemeTokens.containsKey(name)) unknown.add("${at(match)}: '$name' is not a token");
        // theme.dart's reads fill roles and fields, which that test pins
        // where they come out.
        if (!file.path.replaceAll(r'\', '/').endsWith('halo_widgets/lib/src/theme.dart') && !pinned.contains(name)) unpinned.add("${at(match)}: '$name'");
      }
      for (final match in _prefix.allMatches(code)) {
        reads++;
        final prefix = _literal(raw, match);
        if (!ham2kThemeTokens.keys.any((name) => name.startsWith(prefix))) unknown.add("${at(match)}: no token starts with '$prefix'");
      }
    }
    // The theme itself reads dozens. Finding none means the patterns above no
    // longer match how a token is read, not that nothing reads one.
    expect(reads, greaterThan(30), reason: 'the scan found almost no token reads: the patterns no longer match the source');
    expect(
      unknown,
      isEmpty,
      reason:
          'A token is read by a name in packages/halo_core/lib/src/theme/ham2k_theme.dart.\n'
          'Fix the name, or add the token there and to docs/design/themes.md.\n'
          'Found:\n${unknown.join('\n')}',
    );
    // The pin test builds its list of tokens read by name from its own pins,
    // so a token missing from them is missing from both sides and it passes.
    // This is the side that knows what is read.
    expect(pinned, isNotEmpty);
    expect(
      unpinned,
      isEmpty,
      reason:
          'A token a widget reads by name has its built-in color pinned, light and dark,\n'
          'in _pinnedTokens (packages/halo_widgets/test/theme_tokens_test.dart).\n'
          'Found:\n${unpinned.join('\n')}',
    );
  });
}
