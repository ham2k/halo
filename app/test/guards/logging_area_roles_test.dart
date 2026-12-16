// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The logging area paints from `LoggingColors`, a set that is orange while a
// QSO is composed and blue while one is edited. The `ColorScheme`'s tertiary
// roles are that same orange in the built-in theme and never turn blue. So a
// widget in the area that reads `colorScheme.tertiary` looks right until a
// logged QSO is opened, and then is the one orange thing in a blue panel:
// nothing throws, and a test that does not edit a QSO does not notice.
//
// Outside the area the roles are what stock Material widgets paint with
// (`material.tertiary` and its three siblings, themes.md § Stock widgets),
// and app code reads a token that says what it paints instead.
//
// So this reads the UI source and fails on any read of a tertiary role.
// theme.dart fills the four that have a token and is the one file allowed to
// name them — four times, so that a fifth mention there is a read too.
//
// The same trap has a second door: `tokens['logging.new.accent']` read by
// name is orange in both states exactly as the role was. LoggingColors is
// the one reader of the two state sets.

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

// As a member or a named argument: `scheme.tertiary`, `copyWith(tertiary: …)`.
// The Fixed roles follow the state no better, and no token fills them.
final _role = RegExp(r'\b(?:tertiary|onTertiary)(?:Container|Fixed|FixedDim|FixedVariant)?\b(?!\s*\()');

// Read in the raw source: the name is a string literal, which the role scan
// blanks out.
final _stateToken = RegExp(r'''\[\s*['"]logging\.(?:new|edit)\.\w+['"]\s*\]''');

void main() {
  test('nothing but the theme reads a tertiary ColorScheme role', () {
    final found = <String>[];
    var inTheme = 0;
    for (final file in _uiSources()) {
      final path = file.path.replaceAll(r'\', '/');
      final raw = file.readAsStringSync();
      final code = blankNonCode(raw);
      for (final match in _role.allMatches(code)) {
        if (path.endsWith('halo_widgets/lib/src/theme.dart')) {
          inTheme++;
          continue;
        }
        found.add('$path:${'\n'.allMatches(raw.substring(0, match.start)).length + 1}: ${match[0]}');
      }
    }
    // The theme fills four, once each. Fewer means the pattern no longer
    // matches how a role is written, not that nothing reads one; more is a
    // read the exemption would otherwise hide.
    expect(inTheme, 4, reason: 'theme.dart names a tertiary role exactly four times, filling the ColorScheme from material.* tokens');
    expect(
      found,
      isEmpty,
      reason:
          'Inside the logging area, read LoggingColors.of(context): its accent, text, background and chip follow\n'
          'whether a QSO is being composed or edited, which a ColorScheme role does not.\n'
          'Anywhere else, read the token that says what is painted (docs/design/themes.md).\n'
          'Found:\n${found.join('\n')}',
    );
  });

  test('only LoggingColors reads a logging.new or logging.edit token by name', () {
    final found = <String>[];
    var inLoggingColors = 0;
    for (final file in _uiSources()) {
      final path = file.path.replaceAll(r'\', '/');
      final raw = file.readAsStringSync();
      for (final match in _stateToken.allMatches(raw)) {
        if (path.endsWith('halo_widgets/lib/src/logging_colors.dart')) {
          inLoggingColors++;
          continue;
        }
        found.add('$path:${'\n'.allMatches(raw.substring(0, match.start)).length + 1}: ${match[0]}');
      }
    }
    // Seven members in each of two states.
    expect(inLoggingColors, 14, reason: 'the scan no longer matches how logging_colors.dart reads its tokens');
    expect(
      found,
      isEmpty,
      reason:
          'A logging.new.* or logging.edit.* token read by name is one state\'s color in both states.\n'
          'Read LoggingColors.of(context), or LoggingColors.fromTokens(tokens, editing: …) where the state is known.\n'
          'Found:\n${found.join('\n')}',
    );
  });
}
