// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter/widgets.dart' show Color;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  group('resolveIconName', () {
    test('resolves a bare name against Material Design Icons', () {
      expect(resolveIconName('pine-tree'), MdiIcons.pineTree);
    });

    test('resolves an fa- prefixed name against FontAwesome6 solid', () {
      final icon = resolveIconName('fa-tree');
      expect(icon.fontFamily, 'FontAwesome6Solid');
      expect(icon.codePoint, 61883);
    });

    test('falls back to a placeholder for an unknown MDI name', () {
      expect(resolveIconName('not-a-real-icon'), MdiIcons.puzzle);
    });

    test('falls back to a placeholder for an unknown FontAwesome name', () {
      expect(resolveIconName('fa-not-a-real-icon'), MdiIcons.puzzle);
    });

    test('falls back to a placeholder for null or empty input', () {
      expect(resolveIconName(null), MdiIcons.puzzle);
      expect(resolveIconName(''), MdiIcons.puzzle);
    });
  });

  // A name an extension is told is a name it may write back, and the color it
  // gets is the theme's: the two tables apart, a panel is told `band.20m` and
  // refused when it uses it, or told `error` in one red and drawn in another.
  group('parseExtensionColor', () {
    final theme = HaloTokens(
      resolveTheme(
        key: 'test',
        mode: ColorMode.dark,
        tokens: {
          ...ham2kThemeTokens,
          'band.20m': const ThemeLiteral(0xFF123456),
          'scrim': const ThemeLiteral(0x80112233),
          'material.error': const ThemeLiteral(0xFFAA0011),
          'danger': const ThemeLiteral(0xFF00AA11),
        },
      ),
    );

    test('reads both hex notations, with or without a theme', () {
      expect(parseExtensionColor('#068541'), const Color(0xFF068541));
      expect(parseExtensionColor('#80068541', tokens: theme), const Color(0x80068541));
    });

    test("reads a token's name as the theme's color for it, its transparency kept", () {
      expect(parseExtensionColor('band.20m', tokens: theme), const Color(0xFF123456));
      expect(parseExtensionColor('scrim', tokens: theme), const Color(0x80112233));
    });

    // `error` is not a token, and `danger` is the app's other red: a panel
    // told the Material error color under `error` is drawn in that one.
    test('reads error and onError as the Material error pair', () {
      expect(parseExtensionColor('error', tokens: theme), const Color(0xFFAA0011));
      expect(parseExtensionColor('onError', tokens: theme), Color(theme.resolved['material.onError']));
    });

    // Told `#RRGGBB`, drawn by name in another color: the two tables apart.
    test('reads one of the twelve names every level tells as the opaque color it is told as', () {
      final translucent = HaloTokens(
        resolveTheme(
          key: 'test',
          mode: ColorMode.dark,
          tokens: {...ham2kThemeTokens, 'surface': const ThemeLiteral(0xFF000000), 'outline': const ThemeLiteral(0x80FFFFFF)},
        ),
      );
      expect(parseExtensionColor('outline', tokens: translucent), const Color(0xFF808080));
    });

    test('has no color for a name without a theme, or for one that is not a token', () {
      expect(parseExtensionColor('band.20m'), isNull);
      expect(parseExtensionColor('band.21m', tokens: theme), isNull);
      expect(parseExtensionColor('', tokens: theme), isNull);
    });

    test('tells every color it reads by name, in the notation it reads', () {
      final told = extensionColors(theme.resolved);
      expect(told.keys.toSet(), {...theme.resolved.colors.keys, 'error', 'onError'});
      expect(told['band.20m'], '#123456');
      expect(told['scrim'], '#80112233');
      for (final MapEntry(key: name, value: hex) in told.entries) {
        expect(parseHexColor(hex), parseExtensionColor(name, tokens: theme)!.toARGB32(), reason: name);
      }
    });
  });

  group('resolveExtensionColor', () {
    test('parses a #RRGGBB hex string, opaque', () {
      expect(resolveExtensionColor('#068541'), const Color(0xFF068541));
    });

    test('is case-insensitive', () {
      expect(resolveExtensionColor('#B0C4DE'), resolveExtensionColor('#b0c4de'));
    });

    test('returns null for a malformed value (wrong length, missing #, non-hex)', () {
      expect(resolveExtensionColor('068541'), isNull);
      expect(resolveExtensionColor('#06854'), isNull);
      expect(resolveExtensionColor('#GGGGGG'), isNull);
    });

    test('returns null for null input', () {
      expect(resolveExtensionColor(null), isNull);
    });
  });
}
