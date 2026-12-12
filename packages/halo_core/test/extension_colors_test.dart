// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a theme tells extensions. A panel built before themes reads the twelve
// names every level tells as `#RRGGBB` and puts them where only that is read
// (an SVG fill, a scene text's color): an eight-digit value there is refused,
// or read with its digits in the wrong order. A theme whose `onSurfaceVariant`
// is `onSurface` at 70% is how such a panel would meet one.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

ResolvedTheme _theme(Map<String, ThemeValue> colors) => resolveTheme(key: 'test', mode: ColorMode.dark, tokens: {...ham2kThemeTokens, ...colors});

void main() {
  test('tells the twelve names every level tells as opaque colors, a translucent one as it looks over surface', () {
    final theme = _theme({
      'surface': const ThemeLiteral(0xFF000000),
      'onSurface': const ThemeLiteral(0xFFFFFFFF),
      'onSurfaceVariant': const ThemeAlpha(ThemeRef('onSurface'), 0.6),
      'material.error': const ThemeLiteral(0x80FF0000),
    });
    final told = extensionColors(theme);
    expect(theme['onSurfaceVariant'] >>> 24, lessThan(0xff), reason: 'the theme itself keeps it translucent');
    expect(told['onSurfaceVariant'], '#999999');
    expect(told['error'], '#800000');
    for (final role in extensionColorRoles) {
      expect(told[role], matches(RegExp(r'^#[0-9a-f]{6}$')), reason: role);
    }
  });

  test('tells every other token as it is, a translucent one with its transparency first', () {
    final theme = _theme({'scrim': const ThemeLiteral(0x80112233), 'band.20m': const ThemeLiteral(0xFF123456)});
    final told = extensionColors(theme);
    expect(told['scrim'], '#80112233');
    expect(told['band.20m'], '#123456');
    expect(told.keys.toSet(), {...theme.colors.keys, 'error', 'onError'});
  });

  // Over a translucent surface the twelve would still come out translucent.
  test('reads surface as opaque for what it is under', () {
    final theme = _theme({'surface': const ThemeLiteral(0x80204060)});
    expect(extensionColors(theme)['surface'], '#204060');
  });

  // A band-map panel colors its spots by these names; one the theme lacked
  // would come to it as nothing, and its render would fail on the first
  // worked spot.
  test('tells the attention tokens a panel colors its spots with, worked as the ink faded as a worked row is', () {
    for (final mode in [ColorMode.light, ColorMode.dark]) {
      final told = extensionColors(ham2kTheme(mode));
      for (final token in ['important', 'lessImportant', 'self', 'worked']) {
        expect(told[token], matches(RegExp(r'^#[0-9a-f]{6}([0-9a-f]{2})?$')), reason: '$token, $mode');
      }
      expect(told['worked'], '#99${told['onSurface']!.substring(1)}', reason: '$mode');
    }
  });

  test("answers host.theme.get with the theme's key, its mode and those colors", () {
    final theme = ham2kTheme(ColorMode.dark);
    expect(extensionTheme(theme), {'key': ham2kThemeKey, 'brightness': 'dark', 'colors': extensionColors(theme)});
  });
}
