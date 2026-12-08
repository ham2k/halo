// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

ResolvedTheme _resolve(Map<String, ThemeValue> tokens, [ColorMode mode = ColorMode.light]) => resolveTheme(key: 'test', mode: mode, tokens: tokens);

void main() {
  group('resolveTheme', () {
    test('a reference takes the other token\'s color, through any number of them', () {
      final theme = _resolve(const {
        'header.background': ThemeRef('primary'),
        'tab.background': ThemeRef('header.background'),
        'primary': ThemeLiteral(0xFF006783),
      });
      expect(theme['tab.background'], 0xFF006783);
    });

    // The whole point of an absolute step: `accent` picks a different step per
    // mode, and a reference to it follows the mode being resolved rather than
    // freezing whichever was read first.
    test('a reference to a per-mode token resolves in the mode asked for', () {
      const tokens = {
        'primary': ThemeLiteral(0xFF006783),
        'primaryBright': ThemeLiteral(0xFF00B4E6),
        'accent': ThemeByMode(light: ThemeRef('primary'), dark: ThemeRef('primaryBright')),
        'field.focused': ThemeRef('accent'),
      };
      expect(_resolve(tokens)['field.focused'], 0xFF006783);
      expect(_resolve(tokens, ColorMode.dark)['field.focused'], 0xFF00B4E6);
    });

    test('a fully transparent color is a color, not a missing one', () {
      expect(_resolve(const {'clear': ThemeLiteral(0x00000000), 'veil': ThemeRef('clear')})['veil'], 0);
    });

    // `tab.text` is `header.text` at 70%: the opacity is the token's, and the
    // color under it still follows the mode and whatever it refers to.
    test('an alpha sets the opacity of what it is taken from, in the mode asked for', () {
      const tokens = {
        'ink': ThemeByMode(light: ThemeLiteral(0xFF102030), dark: ThemeLiteral(0xFFE0D0C0)),
        'quiet': ThemeAlpha(ThemeRef('ink'), 0.7),
        'veil': ThemeLiteral(0x4DFFFFFF),
        'wash': ThemeAlpha(ThemeRef('veil'), 0.14),
      };
      expect(_resolve(tokens)['quiet'], 0xB3102030);
      expect(_resolve(tokens, ColorMode.dark)['quiet'], 0xB3E0D0C0);
      expect(_resolve(tokens)['wash'], 0x24FFFFFF, reason: 'in place of the opacity it had, not multiplied into it');
    });

    // An opacity above 1 does not clamp: it carries into bits that are not the
    // alpha's and paints a color nobody wrote, in a release build too, where an
    // assert on the value is compiled out. NaN is the case a `< 0 || > 1` check
    // lets through.
    test('an opacity outside 0 to 1 is refused, and the error names the token', () {
      for (final alpha in [1.5, -0.1, double.nan]) {
        expect(
          () => _resolve({'ink': const ThemeLiteral(0xFF102030), 'quiet': ThemeAlpha(const ThemeRef('ink'), alpha)}),
          throwsA(isA<StateError>().having((e) => e.message, 'message', allOf(contains('"quiet"'), contains('$alpha')))),
          reason: '$alpha',
        );
      }
      final ends = _resolve(const {'ink': ThemeLiteral(0x80102030), 'clear': ThemeAlpha(ThemeRef('ink'), 0), 'solid': ThemeAlpha(ThemeRef('ink'), 1)});
      expect([ends['clear'], ends['solid']], [0x00102030, 0xFF102030], reason: 'both ends of the range are opacities');
    });

    // `list.eventRow` is `primary` at 14% on `surface`: an opaque color, not a
    // wash, so a row painted with it hides what is under it. Both ends follow
    // the mode and whatever they refer to.
    test('a mix moves each channel from one color toward the other, in the mode asked for', () {
      const tokens = {
        'ground': ThemeByMode(light: ThemeLiteral(0xFFFBFCFE), dark: ThemeLiteral(0xFF191C1E)),
        'ink': ThemeLiteral(0xFF006783),
        'wash': ThemeMix(ThemeRef('ground'), ThemeRef('ink'), 0.14),
        'veil': ThemeMix(ThemeLiteral(0x00FFFFFF), ThemeLiteral(0xFF000000), 0.5),
      };
      expect(_resolve(tokens)['wash'], 0xFFD8E7ED);
      expect(_resolve(tokens, ColorMode.dark)['wash'], 0xFF16272C);
      expect(_resolve(tokens)['veil'], 0x80808080, reason: 'the opacity is a channel like the others');
      final ends = _resolve(const {
        'a': ThemeLiteral(0xFF102030),
        'b': ThemeLiteral(0x80E0D0C0),
        'none': ThemeMix(ThemeRef('a'), ThemeRef('b'), 0),
        'all': ThemeMix(ThemeRef('a'), ThemeRef('b'), 1),
      });
      expect([ends['none'], ends['all']], [0xFF102030, 0x80E0D0C0]);
    });

    // Above 1 a channel passes 255 and carries into the next one's byte.
    test('a mix outside 0 to 1 is refused, and the error names the token', () {
      for (final amount in [1.5, -0.1, double.nan]) {
        expect(
          () => _resolve({
            'a': const ThemeLiteral(0xFF102030),
            'b': const ThemeLiteral(0xFFE0D0C0),
            'between': ThemeMix(const ThemeRef('a'), const ThemeRef('b'), amount),
          }),
          throwsA(isA<StateError>().having((e) => e.message, 'message', allOf(contains('"between"'), contains('$amount')))),
          reason: '$amount',
        );
      }
    });

    // The cycle check has to follow both ends: a mix that reaches itself
    // through `toward` recurses without it.
    test('a cycle that runs through either end of a mix is still a cycle', () {
      expect(
        () => _resolve(const {'a': ThemeMix(ThemeLiteral(0xFF000000), ThemeRef('b'), 0.5), 'b': ThemeRef('a')}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('a → b → a'))),
      );
      expect(
        () => _resolve(const {'a': ThemeMix(ThemeRef('b'), ThemeLiteral(0xFF000000), 0.5), 'b': ThemeRef('a')}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('a → b → a'))),
      );
    });

    // Without the cycle check this recurses until the stack overflows, which
    // names no token at all.
    test('a cycle that runs through an alpha is still a cycle', () {
      expect(
        () => _resolve(const {'a': ThemeAlpha(ThemeRef('b'), 0.5), 'b': ThemeRef('a')}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('a → b → a'))),
      );
    });

    test('a reference cycle is refused, and the error names the tokens in it', () {
      expect(
        () => _resolve(const {'a': ThemeRef('b'), 'b': ThemeRef('c'), 'c': ThemeRef('b'), 'unrelated': ThemeLiteral(0xFF000000)}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', allOf(contains('b → c → b'), isNot(contains('unrelated'))))),
      );
    });

    test('a reference to a token nobody defines is refused, naming both ends', () {
      expect(
        () => _resolve(const {'accent': ThemeRef('primaryBrite')}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', allOf(contains('"accent"'), contains('"primaryBrite"')))),
      );
    });

    // A fallback color here would paint a typo in a token name over silently,
    // in a color nobody chose.
    test('reading a name that is not a token throws', () {
      expect(() => _resolve(const {'primary': ThemeLiteral(0xFF006783)})['primery'], throwsArgumentError);
    });

    // ThemeData compares its extensions with ==. Two resolutions of the same
    // tokens reading as different would restart the theme animation on every
    // rebuild that resolves again.
    test('two resolutions of the same tokens are equal; a different color, mode or theme is not', () {
      const tokens = {'primary': ThemeLiteral(0xFF006783)};
      expect(_resolve(tokens), _resolve(tokens));
      expect(_resolve(tokens).hashCode, _resolve(tokens).hashCode);
      expect(_resolve(tokens), isNot(_resolve(const {'primary': ThemeLiteral(0xFF006784)})));
      expect(_resolve(tokens), isNot(_resolve(tokens, ColorMode.dark)));
      expect(_resolve(tokens), isNot(resolveTheme(key: 'other', mode: ColorMode.light, tokens: tokens)));
    });
  });

  group('the built-in theme', () {
    // resolveTheme throws on a misspelled reference, so resolving is the check
    // that every definition in the table points at something.
    test('resolves every token in both modes', () {
      for (final mode in ColorMode.values) {
        expect(ham2kTheme(mode).colors.keys, unorderedEquals(ham2kThemeTokens.keys), reason: '$mode');
      }
    });

    test('hands out one instance per mode', () {
      expect(identical(ham2kTheme(ColorMode.dark), ham2kTheme(ColorMode.dark)), isTrue);
      expect(ham2kTheme(ColorMode.dark), isNot(ham2kTheme(ColorMode.light)));
    });

    // themes.md §2: a step means the same in both modes, and a place that
    // wants a lighter fill by day and a darker one by night is a functional
    // token choosing between two steps. A hue step given per mode here would
    // flip its meaning under every token that points at it.
    test('no step of a theme hue differs by mode', () {
      final step = RegExp(r'^(on)?(primary|secondary|tertiary)(Pale|Lighter|Light|Bright|Dark|Darker)?$', caseSensitive: false);
      final light = ham2kTheme(ColorMode.light), dark = ham2kTheme(ColorMode.dark);
      // By the color it resolves to: a step that points at a per-mode token
      // flips just as one given per mode does.
      final perMode = [
        for (final name in ham2kThemeTokens.keys)
          if (step.hasMatch(name) && light[name] != dark[name]) name,
      ];
      expect(perMode, isEmpty);
    });
  });
}
