// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// A theme whose logging tokens are colors nothing else in it has, so a set
/// read from the wrong state, or from a role instead of a token, shows.
ThemeData _named() => buildHaLoThemeFrom(
  HaloTokens(
    resolveTheme(
      key: 'test',
      mode: ColorMode.light,
      tokens: {
        ...ham2kThemeTokens,
        'logging.new.background': const ThemeLiteral(0xFF010101),
        'logging.new.text': const ThemeLiteral(0xFF010102),
        'logging.new.accent': const ThemeLiteral(0xFF010103),
        'logging.new.onAccent': const ThemeLiteral(0xFF010104),
        'logging.new.chip': const ThemeLiteral(0xFF010105),
        'logging.new.disabledChip': const ThemeLiteral(0xFF010106),
        'logging.new.onDisabledChip': const ThemeLiteral(0xFF010107),
        'logging.edit.background': const ThemeLiteral(0xFF020201),
        'logging.edit.text': const ThemeLiteral(0xFF020202),
        'logging.edit.accent': const ThemeLiteral(0xFF020203),
        'logging.edit.onAccent': const ThemeLiteral(0xFF020204),
        'logging.edit.chip': const ThemeLiteral(0xFF020205),
        'logging.edit.disabledChip': const ThemeLiteral(0xFF020206),
        'logging.edit.onDisabledChip': const ThemeLiteral(0xFF020207),
        'logging.field.background': const ThemeLiteral(0xFF030303),
      },
    ),
  ),
);

void main() {
  group('LoggingColors', () {
    // Each member from its own token, in its own state: a member wired to
    // its neighbour's token paints the built-in theme correctly, where the
    // two sets differ only in hue, and any other theme wrongly.
    test('each state reads its own tokens, part by part', () {
      final tokens = HaloTokens.fromTheme(_named());
      expect(
        LoggingColors.fromTokens(tokens, editing: false),
        const LoggingColors(
          background: Color(0xFF010101),
          text: Color(0xFF010102),
          accent: Color(0xFF010103),
          onAccent: Color(0xFF010104),
          chip: Color(0xFF010105),
          disabledChip: Color(0xFF010106),
          onDisabledChip: Color(0xFF010107),
          fieldBackground: Color(0xFF030303),
        ),
      );
      expect(
        LoggingColors.fromTokens(tokens, editing: true),
        const LoggingColors(
          background: Color(0xFF020201),
          text: Color(0xFF020202),
          accent: Color(0xFF020203),
          onAccent: Color(0xFF020204),
          chip: Color(0xFF020205),
          disabledChip: Color(0xFF020206),
          onDisabledChip: Color(0xFF020207),
          fieldBackground: Color(0xFF030303),
        ),
      );
    });

    // A control that borrows the area's look outside it (the keyer strip in a
    // pane of its own, the FYI line in a test) has no area above it to ask.
    test('outside a logging area the new-QSO set answers', () {
      final theme = _named();
      expect(theme.extension<LoggingColors>(), isNull);
      expect(LoggingColors.fromTheme(theme).background, const Color(0xFF010101));
    });

    test('the area\'s theme carries the set for its state and keeps every other extension', () {
      final theme = _named();
      final editing = LoggingColors.themed(theme, editing: true);
      expect(LoggingColors.fromTheme(editing).background, const Color(0xFF020201));
      expect(editing.extension<HaloTokens>(), same(theme.extension<HaloTokens>()));
      expect(editing.extension<HaLoColors>(), same(theme.extension<HaLoColors>()));
      // The roles stock widgets paint with stay the theme's: the area's state
      // is in the set, not in a ColorScheme that says tertiary and means blue.
      expect(editing.colorScheme, theme.colorScheme);
    });

    // ThemeData compares its extensions with ==. The area builds its theme on
    // every build, which is every keystroke: by identity each one reads as a
    // new theme, and `Theme` rebuilds every dependent under it.
    test('two builds of the same state are one theme', () {
      final theme = _named();
      expect(LoggingColors.themed(theme, editing: true), LoggingColors.themed(theme, editing: true));
      expect(LoggingColors.themed(theme, editing: true), isNot(LoggingColors.themed(theme, editing: false)));
      final set = LoggingColors.fromTheme(theme);
      expect(set.copyWith(chip: const Color(0xFF123456)), isNot(set), reason: 'every part is part of the value');
    });
  });
}
