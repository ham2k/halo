// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:halo_core/src/theme/oklch.dart';
import 'package:test/test.dart';

ThemeDocument _read(Map<String, Object?> fields) => ThemeDocument.read({'ham2k-theme': 1, 'key': 'test', ...fields});

ResolvedTheme _colors(Map<String, Object?> fields, [ColorMode mode = ColorMode.light]) => resolveThemeDocument(_read(fields), mode).theme;

List<ThemeProblemKind> _kinds(Iterable<ThemeProblem> problems) => [for (final problem in problems) problem.kind];

void main() {
  final builtIn = ham2kTheme(ColorMode.light), builtInDark = ham2kTheme(ColorMode.dark);

  group('a theme document', () {
    // themes.md §8: the built-in theme defines every token, so a theme that
    // sets one is complete. A reader that returned only what the file sets
    // would throw at the first token a widget reads.
    test('has every token, its own where it sets one and the built-in theme\'s elsewhere', () {
      final theme = _colors({
        'colors': {'surface': '#0A0000'},
      });
      expect(theme.colors.keys, unorderedEquals(ham2kThemeTokens.keys));
      expect(theme['surface'], 0xFF0A0000);
      expect(theme['onSurface'], builtIn['onSurface']);
      expect(theme.key, 'test');
    });

    // The example in themes.md §8, as its YAML decodes.
    test('the theme the design page shows reads with nothing wrong', () {
      final document = ThemeDocument.read({
        'ham2k-theme': 1,
        'key': 'night-ops',
        'name': 'Night Ops',
        'extends': 'ham2k',
        'modes': ['dark'],
        'dark': {
          'surface': '#0A0000',
          'onSurface': '#FF6B5E',
          'primary': {'from': 'surface', 'lighten': 0.08},
          'band.20m': '#7BE04A',
        },
      });
      final resolution = resolveThemeDocument(document, ColorMode.light);
      expect(resolution.problems, isEmpty);
      expect(resolution.theme.mode, ColorMode.dark);
      expect(resolution.theme['surface'], 0xFF0A0000);
      expect(resolution.theme['band.20m'], 0xFF7BE04A);
      expect(resolution.theme['header.background'], resolution.theme['primary']);
      expect(resolution.theme['primary'], isNot(0xFF0A0000));
    });

    test('a token that refers to one the theme sets follows it', () {
      // In the built-in theme the status bar is the header's color, which is
      // `primary`.
      final theme = _colors({
        'colors': {'primary': '#112233'},
      });
      expect(theme['header.background'], 0xFF112233);
      expect(theme['statusBar.background'], 0xFF112233);
    });

    test('colors sets both modes, and light and dark set one each', () {
      final document = {
        'colors': {'surface': '#111111'},
        'light': {'onSurface': '#222222'},
        'dark': {'onSurface': '#333333', 'surface': '#444444'},
      };
      expect(_colors(document)['surface'], 0xFF111111);
      expect(_colors(document)['onSurface'], 0xFF222222);
      expect(_colors(document, ColorMode.dark)['surface'], 0xFF444444, reason: 'the mode\'s own block is the narrower one');
      expect(_colors(document, ColorMode.dark)['onSurface'], 0xFF333333);
    });

    // The trap is a one-sided value read as both: `{dark: …}` would paint the
    // light mode too, or wipe the light value the parent has.
    test('a value in colors that names one mode sets only that mode', () {
      final document = {
        'colors': {
          'surface': {'dark': '#010203'},
          'onSurface': {'light': '#040506', 'dark': '#070809'},
        },
      };
      expect(_colors(document)['surface'], builtIn['surface']);
      expect(_colors(document, ColorMode.dark)['surface'], 0xFF010203);
      expect(_colors(document)['onSurface'], 0xFF040506);
      expect(_colors(document, ColorMode.dark)['onSurface'], 0xFF070809);
    });

    test('a color with eight digits carries its opacity', () {
      final theme = _colors({
        'colors': {'scrim': '#80112233'},
      });
      expect(theme['scrim'], 0x80112233);
    });

    test('is named by its key until it has a name, and extends the built-in theme until it says otherwise', () {
      expect(_read({}).name, 'test');
      expect(_read({}).parent, ham2kThemeKey);
      expect(_read({'name': 'Night Ops', 'extends': 'other'}).name, 'Night Ops');
      expect(_read({'name': 'Night Ops', 'extends': 'other'}).parent, 'other');
    });

    // An extension's theme is found by `ext:<hook>:<key>`. A ':' in a key is
    // refused where a theme comes in (a file, an extension's answer), not
    // here: a theme already stored under one must still read, or it is in
    // no list and its operator can neither pick nor delete it.
    test('a theme read under an id is held by it, and a key with a ":" in it still reads', () {
      expect(_read({'key': 'club:night'}).key, 'club:night');
      final offered = ThemeDocument.read({'ham2k-theme': 1, 'key': 'amber'}, id: 'ext:themes:amber');
      expect(offered.key, 'ext:themes:amber');
      expect(offered.name, 'amber', reason: 'named by its own key, not by the id');
      expect(resolveThemeDocument(offered, ColorMode.light).theme.key, 'ext:themes:amber');
      // The id is not the document's to choose: its own key is still checked.
      expect(() => ThemeDocument.read({'ham2k-theme': 1, 'key': 'ham2k'}, id: 'ext:themes:ham2k'), throwsA(isA<ThemeDocumentException>()));
    });

    // Dropped without a word, the theme draws on the built-in one and its
    // author never learns the parent they named was not read.
    test('an extends that is not a key is a problem', () {
      for (final parent in [
        ['night-ops'],
        42,
        '',
      ]) {
        final document = _read({'extends': parent});
        expect(document.parent, ham2kThemeKey, reason: '$parent');
        expect(_kinds(document.problems), [ThemeProblemKind.badValue], reason: '$parent');
      }
    });

    test('what is not a theme document of this version is refused', () {
      ThemeDocumentProblem? refusal(Object? document) {
        try {
          ThemeDocument.read(document);
          return null;
        } on ThemeDocumentException catch (e) {
          return e.problem;
        }
      }

      expect(refusal('surface'), ThemeDocumentProblem.notATheme);
      expect(refusal({'key': 'x'}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme': 2, 'key': 'x'}), ThemeDocumentProblem.newerVersion);
      expect(refusal({'ham2k-theme': 0, 'key': 'x'}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme': -3, 'key': 'x'}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme': 1}), ThemeDocumentProblem.malformed);
      // A second theme under the built-in one's key: nothing could extend it,
      // and whatever keys a cache by theme would hold two under one.
      expect(refusal({'ham2k-theme': 1, 'key': ham2kThemeKey}), ThemeDocumentProblem.malformed);
      // A key is in every problem's text, which is kept short.
      expect(refusal({'ham2k-theme': 1, 'key': 'k' * 65}), ThemeDocumentProblem.malformed);
      expect(refusal({'ham2k-theme': 1, 'key': 'k' * 64}), isNull);
      expect(
        refusal({'ham2k-theme': 1, 'key': 'x', 'from-a-later-version': true}),
        isNull,
        reason: 'a key this version does not know is a problem, not a refusal',
      );
    });

    // A theme is written by hand. Read past in silence, `colour:` is a theme
    // that changes nothing and says nothing about why.
    test('a key that is not part of a theme is a problem, and the rest of the theme draws', () {
      final document = _read({
        'colour': {'surface': '#111111'},
        'Dark': {'surface': '#222222'},
        'colors': {'onSurface': '#333333'},
      });
      expect(_kinds(document.problems), [ThemeProblemKind.badValue, ThemeProblemKind.badValue]);
      expect(document.problems.first.detail, contains('"colour"'));
      final theme = resolveThemeDocument(document, ColorMode.light).theme;
      expect(theme['surface'], builtIn['surface']);
      expect(theme['onSurface'], 0xFF333333);
    });

    test('a name that is not one is a problem, and the theme goes by its key', () {
      for (final name in [2200, true, '']) {
        final document = _read({'name': name});
        expect(document.name, 'test', reason: '$name');
        expect(_kinds(document.problems), [ThemeProblemKind.badValue], reason: '$name');
      }
    });
  });

  group('modes', () {
    final night = _read({
      'key': 'night',
      'modes': ['dark'],
      'dark': {'surface': '#0A0000'},
    });
    ThemeDocument? find(String key) => key == 'night' ? night : null;

    test('a theme made for one mode draws in it whatever is asked for', () {
      expect(themeModesOf(night), {ColorMode.dark});
      for (final asked in ColorMode.values) {
        final theme = resolveThemeDocument(night, asked).theme;
        expect(theme.mode, ColorMode.dark, reason: '$asked');
        expect(theme['surface'], 0xFF0A0000, reason: '$asked');
      }
    });

    test('a theme that names none is made for both, and draws in the one asked for', () {
      expect(themeModesOf(_read({})), ColorMode.values.toSet());
      expect(resolveThemeDocument(_read({}), ColorMode.light).theme.mode, ColorMode.light);
      expect(resolveThemeDocument(_read({}), ColorMode.dark).theme.mode, ColorMode.dark);
    });

    // A theme that extends a dark-only one and adds a color has nothing for a
    // light mode either: counted as made for both, it would draw the built-in
    // light theme with almost nothing of its parent.
    test('a theme that names none takes the modes of the theme it extends', () {
      final kid = _read({
        'extends': 'night',
        'dark': {'accent': '#FF6B5E'},
      });
      expect(themeModesOf(kid, parentOf: find), {ColorMode.dark});
      final theme = resolveThemeDocument(kid, ColorMode.light, parentOf: find).theme;
      expect(theme.mode, ColorMode.dark);
      expect(theme['surface'], 0xFF0A0000);
      expect(theme['accent'], 0xFFFF6B5E);
    });

    test('a theme that names its own keeps them over its parent\'s', () {
      final both = _read({
        'extends': 'night',
        'modes': ['light', 'dark'],
      });
      expect(themeModesOf(both, parentOf: find), ColorMode.values.toSet());
      expect(resolveThemeDocument(both, ColorMode.light, parentOf: find).theme.mode, ColorMode.light);
    });

    test('a list that is not of modes is a problem, and the theme keeps the modes it could read', () {
      Set<ColorMode>? modesOf(Object? modes) {
        final document = _read({'modes': modes});
        expect(_kinds(document.problems), [ThemeProblemKind.badValue], reason: '$modes');
        return document.modes;
      }

      expect(modesOf(<String>[]), isNull);
      expect(modesOf(['night']), isNull);
      expect(modesOf('dark'), isNull);
      expect(modesOf(['dark', 'night']), {ColorMode.dark});
    });

    // `resolveThemeDocument` takes the first of them as the mode to draw in.
    test('the modes a theme is made for cannot be emptied from outside', () {
      expect(() => night.modes!.clear(), throwsUnsupportedError);
    });
  });

  group('manipulations', () {
    // Values from an independent implementation of OKLCH with the same gamut
    // fit: a second validator has to land on these to the digit.
    test('lighten and darken move the lightness and hold the hue', () {
      final theme = _colors({
        'colors': {
          'surface': {'from': '#006783', 'lighten': 0.1},
          'surfaceDim': {'from': '#006783', 'darken': 0.1},
          'surfaceBright': {'from': '#964900', 'lighten': 0.2},
          'outline': {'from': '#964900', 'darken': 0.2},
        },
      });
      expect(theme['surface'], 0xFF3185A2);
      expect(theme['surfaceDim'], 0xFF00495E);
      expect(theme['surfaceBright'], 0xFFD8854D);
      expect(theme['outline'], 0xFF481F00);
    });

    test('the whole way is white or black, with no trace of the hue', () {
      final theme = _colors({
        'colors': {
          'surface': {'from': '#006783', 'lighten': 1},
          'onSurface': {'from': '#006783', 'darken': 1},
        },
      });
      expect(theme['surface'], 0xFFFFFFFF);
      expect(theme['onSurface'], 0xFF000000);
    });

    // Clipping each channel instead turns a lightened red toward orange.
    test('a color too vivid for its new lightness gives up chroma, not hue', () {
      final theme = _colors({
        'colors': {
          'surface': {'from': '#FF1A1A', 'lighten': 0.3},
        },
      });
      expect(theme['surface'], 0xFFFFE2DD);
    });

    test('saturate and desaturate scale the chroma; all of desaturate is the grey of that lightness', () {
      final theme = _colors({
        'colors': {
          'surface': {'from': '#5B9EDE', 'saturate': 0.5},
          'surfaceDim': {'from': '#5B9EDE', 'desaturate': 0.5},
          'surfaceBright': {'from': '#5B9EDE', 'desaturate': 1},
        },
      });
      expect(theme['surface'], 0xFF239DFF);
      expect(theme['surfaceDim'], 0xFF7D9CBC);
      expect(theme['surfaceBright'], 0xFF999999);
    });

    // sRGB's blue edge: a chroma that fits can have one below it that does
    // not. A fit searched upward from grey settles under the color it was
    // given, and saturating a blue makes it greyer.
    test('a pure blue keeps its chroma', () {
      final theme = _colors({
        'colors': {
          'surface': {'from': '#00006E', 'saturate': 0.05},
          'surfaceDim': {'from': '#0000AA', 'darken': 0.01},
        },
      });
      expect(theme['surface'], 0xFF00006E);
      expect(theme['surfaceDim'], 0xFF0000A3);
    });

    // Along that edge the stretch of chroma that fits can be narrower than
    // any fixed step of a search, and a search that steps over it comes back
    // with less chroma than the color went in with. Every blue, because which
    // ones a given step happens to land on is an accident.
    test('saturating never takes chroma away', () {
      for (var blue = 0x14; blue <= 0xFF; blue++) {
        for (final amount in [0.01, 0.05, 0.2, 0.5, 1.0]) {
          final from = 0xFF000000 | blue;
          final theme = _colors({
            'colors': {
              'surface': {'from': '#${from.toRadixString(16).substring(2)}', 'saturate': amount},
            },
          });
          expect(oklchOf(theme['surface']).c, greaterThanOrEqualTo(oklchOf(from).c - 0.002), reason: '${from.toRadixString(16)} by $amount');
        }
      }
    });

    test('a color nothing is done to comes back as it went in', () {
      for (final color in ['#006783', '#964900', '#FFFFFF', '#000000', '#808080', '#FF1A1A', '#B402CC']) {
        final theme = _colors({
          'colors': {
            'surface': {'from': color, 'lighten': 0, 'saturate': 0},
          },
        });
        expect(theme['surface'], 0xFF000000 | int.parse(color.substring(1), radix: 16), reason: color);
      }
    });

    test('the opacity of what is manipulated is kept', () {
      final theme = _colors({
        'colors': {
          'scrim': {'from': '#80006783', 'lighten': 0.1},
        },
      });
      expect(theme['scrim'], 0x803185A2);
    });

    // themes.md §7: "Operations apply in the order listed, so key order in a
    // file never matters." Applied in file order, the second map would darken
    // a color that was already made half transparent, and a mix after an alpha
    // would bring the opacity back.
    test('operations apply in one order, whatever order the file has them in', () {
      final theme = _colors({
        'colors': {
          'surface': {
            'from': '#006783',
            'mix': ['#FFFFFF', 0.5],
            'darken': 0.1,
            'alpha': 0.5,
          },
          'surfaceDim': {
            'alpha': 0.5,
            'darken': 0.1,
            'mix': ['#FFFFFF', 0.5],
            'from': '#006783',
          },
        },
      });
      expect(theme['surface'], theme['surfaceDim']);
      expect(theme['surface'] >> 24, 0x80);
    });

    test('from is a token as readily as a color, and follows the mode', () {
      final document = {
        'colors': {
          'sheet.background': {'from': 'surface', 'darken': 0.1},
        },
      };
      final light = _colors(document)['sheet.background'], dark = _colors(document, ColorMode.dark)['sheet.background'];
      expect(light, isNot(builtIn['surface']));
      expect(dark, isNot(builtInDark['surface']));
      expect(light, isNot(dark));
    });
  });

  group('derived steps', () {
    // Without this a theme that sets `tertiary` to a red keeps the built-in
    // orange's lighter and darker steps under every token that points at one.
    test('a hue given only its base gets its steps from that base', () {
      final theme = _colors({
        'colors': {'tertiary': '#C2185B'},
      });
      expect(theme['tertiaryPale'], 0xFFFFD7DE);
      expect(theme['tertiaryLighter'], 0xFFFFA3B7);
      expect(theme['tertiaryLight'], 0xFFFF7A9C);
      expect(theme['tertiaryBright'], 0xFFFF1978);
      expect(theme['tertiaryDark'], 0xFFA51E4F);
      expect(theme['tertiaryDarker'], 0xFF720231);
      expect(theme['onTertiary'], builtIn['onTertiary'], reason: 'an ink is not a step');
    });

    // `Pale` is a ground for text at a fixed lightness. Under a base already
    // lighter than that, a fixed lightness is darker than the base.
    test('pale is the lightest step, of a light base too', () {
      final theme = _colors({
        'colors': {'tertiary': '#FFE082', 'neutral': '#F0F0F0'},
      });
      expect(theme['tertiaryPale'], 0xFFFFF8E2);
      expect(theme['tertiaryLighter'], 0xFFFFF3D0);
      expect(theme['tertiaryLight'], 0xFFFFEFBE);
      expect(theme['tertiaryBright'], 0xFFFFE8A5);
      expect(theme['neutralPale'], 0xFFFBFBFB);
      expect(theme['neutralLighter'], 0xFFF9F9F9);
    });

    // A step that is derived under the theme points at its base already, so
    // leaving it as it is defined there is the same cycle: it has to keep its
    // color. `primaryLighter` and every step of `neutral` are derived in the
    // built-in theme, and `tertiaryLight` is once a parent sets `tertiary`.
    test('a base made from a step that is itself derived takes the color the step had', () {
      final parent = _read({
        'key': 'base',
        'colors': {'tertiary': '#C2185B'},
      });
      final resolution = resolveThemeDocument(
        _read({
          'extends': 'base',
          'colors': {
            'primary': 'primaryLighter',
            'neutral': {'from': 'neutralDark', 'saturate': 0.2},
            'tertiary': 'tertiaryLight',
          },
        }),
        ColorMode.light,
        parentOf: (key) => key == 'base' ? parent : null,
      );
      expect(resolution.problems, isEmpty);
      expect(resolution.theme['primary'], builtIn['primaryLighter']);
      expect(resolution.theme['primaryLighter'], builtIn['primaryLighter']);
      expect(resolution.theme['primaryLight'], isNot(builtIn['primaryLight']), reason: 'the other steps follow the new base');
      expect(resolution.theme['neutral'], builtIn['neutralDark']);
      expect(resolution.theme['tertiary'], 0xFFFF7A9C);
      expect(resolution.theme['tertiaryLight'], 0xFFFF7A9C);
    });

    // Each base is made from a step the other one would derive.
    test('two bases made from each other\'s steps each take the color the step had', () {
      final resolution = resolveThemeDocument(
        _read({
          'colors': {'primary': 'secondaryLight', 'secondary': 'primaryLight'},
        }),
        ColorMode.light,
      );
      expect(resolution.problems, isEmpty);
      expect(resolution.theme['primary'], builtIn['secondaryLight']);
      expect(resolution.theme['secondary'], builtIn['primaryLight']);
      expect(resolution.theme['primaryDarker'], isNot(builtIn['primaryDarker']), reason: 'a step neither base is made from follows its new base');
    });

    // Deriving every step from the new base turns this into a cycle nobody
    // wrote: the base from its bright, the bright from the base.
    test('a base made from one of its own steps takes the step there was', () {
      final resolution = resolveThemeDocument(
        _read({
          'colors': {
            'primary': 'primaryBright',
            'tertiary': {'from': 'tertiaryLight', 'darken': 0.05},
          },
        }),
        ColorMode.light,
      );
      expect(resolution.problems, isEmpty);
      expect(resolution.theme['primary'], builtIn['primaryBright']);
      expect(resolution.theme['primaryBright'], builtIn['primaryBright']);
      expect(resolution.theme['primaryPale'], isNot(builtIn['primaryPale']), reason: 'the other steps follow the new base');
      expect(resolution.theme['tertiaryLight'], builtIn['tertiaryLight']);
      expect(resolution.theme['tertiary'], isNot(builtIn['tertiary']));
    });

    // themes.md §7: what is wrong costs the tokens involved and nothing else.
    // Steps derived from a base that then fell back would be new colors under
    // every token pointing at one, for a theme that changed nothing.
    test('a base that cannot be resolved leaves its steps as they were', () {
      final resolution = resolveThemeDocument(
        _read({
          'colors': {'primary': 'surface', 'surface': 'primary'},
        }),
        ColorMode.light,
      );
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle]);
      for (final token in ['primary', 'primaryPale', 'primaryLight', 'primaryBright', 'primaryDarker', 'surface']) {
        expect(resolution.theme[token], builtIn[token], reason: token);
      }
    });

    test('a step the theme sets is the theme\'s, beside the derived ones', () {
      final theme = _colors({
        'colors': {'tertiary': '#C2185B', 'tertiaryLight': '#123456'},
      });
      expect(theme['tertiaryLight'], 0xFF123456);
      expect(theme['tertiaryDark'], 0xFFA51E4F);
    });

    test('a hue the theme leaves alone keeps the steps it had', () {
      final theme = _colors({
        'colors': {'tertiary': '#C2185B'},
      });
      expect(theme['primaryLight'], builtIn['primaryLight']);
      expect(theme['dangerDarker'], builtIn['dangerDarker']);
    });

    test('a base set for one mode derives the steps of that mode only', () {
      final document = {
        'dark': {'tertiary': '#C2185B'},
      };
      expect(_colors(document)['tertiaryLight'], builtIn['tertiaryLight']);
      expect(_colors(document, ColorMode.dark)['tertiaryLight'], 0xFFFF7A9C);
    });

    test('a grey base has grey steps, and each step is on its own side of the base', () {
      final theme = _colors({
        'colors': {'neutral': '#707070'},
      });
      int lightness(String token) => theme[token] & 0xFF;
      for (final token in ['neutralPale', 'neutralLighter', 'neutralLight', 'neutralBright', 'neutralDark', 'neutralDarker']) {
        final color = theme[token];
        expect((color >> 16) & 0xFF, color & 0xFF, reason: token);
        expect((color >> 8) & 0xFF, color & 0xFF, reason: token);
      }
      expect(lightness('neutralPale'), greaterThan(lightness('neutralLighter')));
      expect(lightness('neutralLighter'), greaterThan(lightness('neutralLight')));
      expect(lightness('neutralLight'), greaterThan(lightness('neutralBright')));
      expect(lightness('neutralBright'), greaterThan(0x70));
      expect(lightness('neutralDark'), lessThan(0x70));
      expect(lightness('neutralDarker'), lessThan(lightness('neutralDark')));
    });

    // themes.md §2 and §3: every hue has all six steps, the ones nobody set by
    // hand derived. A theme may point a token at any of them.
    test('the built-in theme has every step of every hue', () {
      for (final hue in themeHues) {
        for (final step in HueStep.values) {
          expect(ham2kThemeTokens, contains('$hue${step.suffix}'));
        }
      }
    });
  });

  group('extends', () {
    final base = _read({
      'key': 'base',
      'colors': {'surface': '#111111', 'onSurface': '#222222', 'tertiary': '#C2185B'},
    });
    ThemeDocument? find(String key) => key == 'base' ? base : null;

    test('a theme starts from the one it extends', () {
      final child = _read({
        'extends': 'base',
        'colors': {'onSurface': '#333333'},
      });
      final resolution = resolveThemeDocument(child, ColorMode.light, parentOf: find);
      expect(resolution.problems, isEmpty);
      expect(resolution.theme['surface'], 0xFF111111);
      expect(resolution.theme['onSurface'], 0xFF333333);
      expect(resolution.theme['tertiaryLight'], 0xFFFF7A9C, reason: 'the parent\'s derived steps come with it');
      expect(resolution.theme.key, 'test');
    });

    // The parent's hand-set step belongs to the parent's base.
    test('a child that sets a base the parent gave steps to derives its own', () {
      final parent = _read({
        'key': 'base',
        'colors': {'tertiary': '#C2185B', 'tertiaryLight': '#123456'},
      });
      final child = _read({
        'extends': 'base',
        'colors': {'tertiary': '#964900'},
      });
      final theme = resolveThemeDocument(child, ColorMode.light, parentOf: (key) => key == 'base' ? parent : null).theme;
      expect(theme['tertiaryLight'], 0xFFDC915F);
    });

    test('a parent that is not there is a problem, and the theme draws on the built-in one', () {
      final child = _read({
        'extends': 'gone',
        'colors': {'onSurface': '#333333'},
      });
      final resolution = resolveThemeDocument(child, ColorMode.light, parentOf: find);
      expect(_kinds(resolution.problems), [ThemeProblemKind.unknownParent]);
      expect(resolution.theme['onSurface'], 0xFF333333);
      expect(resolution.theme['surface'], builtIn['surface']);
    });

    // The trap is the built-in theme as the fallback for every theme: a child
    // of a black theme would take near-black text for a token it got wrong.
    test('a token a child cannot resolve stays as its parent has it', () {
      final parent = _read({
        'key': 'base',
        'colors': {'surface': '#0A0000', 'onSurface': '#FF6B5E', 'sheet.background': 'surface'},
      });
      final child = _read({
        'extends': 'base',
        'colors': {
          'onSurface': 'outline',
          'outline': 'onSurface',
          'surface': '#111111',
          'sheet.background': {'from': 'sheet.background', 'darken': 0.1},
        },
      });
      final resolution = resolveThemeDocument(child, ColorMode.light, parentOf: (key) => key == 'base' ? parent : null);
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle, ThemeProblemKind.referenceCycle]);
      expect(resolution.theme['onSurface'], 0xFFFF6B5E);
      expect(resolution.theme['outline'], builtIn['outline']);
      // As the parent DEFINES it, not the color the parent drew: the parent's
      // sheet is its surface, so here it is the child's.
      expect(resolution.theme['sheet.background'], 0xFF111111);
    });

    // Somebody picking the child has to hear that its parent is broken, and
    // under the parent's name: the child never set that token.
    test('what is wrong in a parent is reported after the theme\'s own, under the parent\'s name', () {
      final parent = _read({
        'key': 'base',
        'colors': {'surface': '#12345', 'onSurface': 'outline', 'outline': 'onSurface'},
      });
      final child = _read({
        'extends': 'base',
        'colors': {'accent': '#1234'},
      });
      final problems = resolveThemeDocument(child, ColorMode.light, parentOf: (key) => key == 'base' ? parent : null).problems;
      expect(problems.map((problem) => problem.token), ['accent', 'surface', 'onSurface']);
      expect(problems[0].detail, contains('theme "test"'));
      expect(problems[1].detail, contains('theme "base"'));
      expect(problems[2].detail, contains('theme "base"'));
    });

    // Without the check this never returns.
    test('themes that extend each other in a circle are a problem, not a hang', () {
      final a = _read({
        'key': 'a',
        'extends': 'b',
        'colors': {'surface': '#111111'},
      });
      final b = _read({
        'key': 'b',
        'extends': 'a',
        'colors': {'onSurface': '#222222'},
      });
      final resolution = resolveThemeDocument(a, ColorMode.light, parentOf: (key) => {'a': a, 'b': b}[key]);
      expect(_kinds(resolution.problems), [ThemeProblemKind.unknownParent]);
      expect(resolution.theme['surface'], 0xFF111111);
      expect(resolution.theme['onSurface'], 0xFF222222);
    });
  });

  group('what is wrong in a theme', () {
    // themes.md §7: nothing in a theme stops it from drawing. Were any of
    // these to refuse the whole theme, the operator would pick it and get the
    // built-in one with no word on why, or nothing at all.
    test('costs the token it is in, and the rest of the theme draws', () {
      final document = _read({
        'colors': {
          'surface': '#111111',
          'onSurface': 'FF0000',
          'outline': '#12345',
          'scrim': null,
          'sheet.background': 42,
          'divider': {'from': 'surface', 'lightn': 0.1},
          'accent': {'from': 'surface', 'lighten': 1.5},
          'link': {'lighten': 0.1},
          'pending': {'from': 'surface', 'mix': '#FFFFFF'},
          'notATokenAtAll': '#222222',
        },
      });
      expect(document.problems.map((problem) => problem.token), [
        'onSurface',
        'outline',
        'scrim',
        'sheet.background',
        'divider',
        'accent',
        'link',
        'pending',
        'notATokenAtAll',
      ]);
      // `FF0000` without its # reads as a token name, and no token has it.
      expect(_kinds(document.problems), [ThemeProblemKind.undefinedReference, ...List.filled(7, ThemeProblemKind.badValue), ThemeProblemKind.unknownToken]);

      final resolution = resolveThemeDocument(document, ColorMode.light);
      expect(resolution.theme['surface'], 0xFF111111);
      for (final token in ['outline', 'scrim', 'sheet.background', 'divider', 'accent', 'link', 'pending', 'onSurface']) {
        expect(resolution.theme[token], builtIn[token], reason: token);
      }
      expect(resolution.problems, hasLength(document.problems.length));
    });

    // Found when the theme is read, and not when it is resolved, which is one
    // mode at a time: a theme checked by day would say nothing of its night.
    test('a misspelled reference is a problem in whichever mode it is written for', () {
      final document = _read({
        'dark': {'surface': 'surfce'},
        'colors': {
          'onSurface': {'from': 'surfce', 'darken': 0.1},
        },
      });
      expect(_kinds(document.problems), [ThemeProblemKind.undefinedReference, ThemeProblemKind.undefinedReference]);
      expect(document.dark, isEmpty);
    });

    // A file can hold a value nested without end, or megabytes of one. Put
    // whole into the problem's text, the first overflows the stack and the
    // second takes seconds and hundreds of megabytes.
    test('a problem never holds the whole of the value it is about', () {
      Object? deep = 'x';
      for (var depth = 0; depth < 200000; depth++) {
        deep = [deep];
      }
      Object wide = ['x'];
      for (var level = 0; level < 25; level++) {
        wide = [wide, wide];
      }
      final document = _read({
        'modes': wide,
        'extends': wide,
        'colors': {
          'surface': deep,
          'onSurface': wide,
          'outline': '#${'F' * 100000}',
          'accent': {'from': 'surface', 'lighten': wide},
          'link': {wide: 1},
          'N' * 100000: '#111111',
        },
      });
      expect(document.problems, hasLength(8));
      for (final problem in document.problems) {
        expect(problem.detail.length, lessThan(200), reason: '${problem.kind.name} about ${problem.token?.length} characters of token');
      }
    });

    test('a reference cycle costs the tokens in it, and what points at them takes what they fell back to', () {
      final resolution = resolveThemeDocument(
        _read({
          'colors': {'surface': 'surfaceDim', 'surfaceDim': 'surfaceBright', 'surfaceBright': 'surface', 'sheet.background': 'surface', 'onSurface': '#111111'},
        }),
        ColorMode.light,
      );
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle]);
      for (final token in ['surface', 'surfaceDim', 'surfaceBright']) {
        expect(resolution.theme[token], builtIn[token], reason: token);
      }
      expect(resolution.theme['sheet.background'], builtIn['surface']);
      expect(resolution.theme['onSurface'], 0xFF111111);
    });

    // A theme is resolved one mode at a time, and its author looks at one.
    // Reported only in the mode it is drawn in, a cycle in the dark half says
    // nothing until the app goes dark.
    test('what is wrong in one mode is reported in the other, once', () {
      final document = _read({
        'colors': {'surface': 'surfaceDim', 'surfaceDim': 'surface'},
        'dark': {'onSurface': 'outline', 'outline': 'onSurface'},
      });
      for (final mode in ColorMode.values) {
        final resolution = resolveThemeDocument(document, mode);
        expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle, ThemeProblemKind.referenceCycle], reason: mode.name);
      }
      expect(resolveThemeDocument(document, ColorMode.light).theme['onSurface'], builtIn['onSurface']);
    });

    // `onPrimary` is resolved before `surface`, so in dark the cycle is walked
    // into at `surfaceDim` and in light at `surface`. Told from where it was
    // entered, it is two problems to anything that compares their text.
    test('a cycle is one problem wherever it is entered, and the problems read the same in either mode', () {
      final document = _read({
        'colors': {'surface': 'surfaceDim', 'surfaceDim': 'surface'},
        'light': {'outline': 'outlineVariant', 'outlineVariant': 'outline'},
        'dark': {'onPrimary': 'surfaceDim', 'onSurface': 'onSurfaceVariant', 'onSurfaceVariant': 'onSurface'},
      });
      final inLight = [for (final problem in resolveThemeDocument(document, ColorMode.light).problems) problem.detail];
      final inDark = [for (final problem in resolveThemeDocument(document, ColorMode.dark).problems) problem.detail];
      expect(inLight, hasLength(3));
      expect(inDark, inLight);
    });

    test('a value for each mode inside one mode\'s block is a problem', () {
      final document = _read({
        'light': {
          'surface': {'light': '#111111', 'dark': '#222222'},
        },
      });
      expect(_kinds(document.problems), [ThemeProblemKind.badValue]);
      expect(document.light, isEmpty);
    });

    test('a token set to itself is a cycle of one', () {
      final resolution = resolveThemeDocument(
        _read({
          'colors': {
            'surface': {'from': 'surface', 'darken': 0.1},
          },
        }),
        ColorMode.light,
      );
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle]);
      expect(resolution.theme['surface'], builtIn['surface']);
    });

    test('a bad half of a per-mode value leaves the other half unset too', () {
      final document = _read({
        'colors': {
          'surface': {'light': '#111111', 'dark': '#12'},
          'onSurface': {'light': '#111111', 'night': '#222222'},
          'outline': {
            'from': {'light': '#111111'},
            'darken': 0.1,
          },
        },
      });
      expect(document.light, isEmpty);
      expect(document.dark, isEmpty);
      expect(_kinds(document.problems), List.filled(3, ThemeProblemKind.badValue));
    });

    test('a value nested without end is refused, not followed', () {
      Object? nested = '#111111';
      for (var depth = 0; depth < 50; depth++) {
        nested = {'from': nested, 'darken': 0.01};
      }
      final document = _read({
        'colors': {'surface': nested},
      });
      expect(_kinds(document.problems), [ThemeProblemKind.badValue]);
      expect(document.light, isEmpty);
    });

    test('a block that is not a map of tokens is a problem', () {
      final document = _read({'colors': '#111111', 'dark': <String>[]});
      expect(_kinds(document.problems), [ThemeProblemKind.badValue, ThemeProblemKind.badValue]);
    });
  });

  test('a color is read as #RRGGBB or #AARRGGBB, and as nothing else', () {
    expect(parseHexColor('#0A0b0C'), 0xFF0A0B0C);
    expect(parseHexColor('#800A0B0C'), 0x800A0B0C);
    for (final text in ['0A0B0C', '#0A0B0', '#0A0B0C0', '#GGGGGG', ' #0A0B0C', '#0A0B0C\n', '']) {
      expect(parseHexColor(text), isNull, reason: '"$text"');
    }
  });

  // The built-in table is written in code, where a bad value is a mistake to
  // fix: it still throws.
  test('resolveTheme refuses an amount out of range for the new manipulations', () {
    for (final value in const [
      ThemeLightness(ThemeLiteral(0xFF000000), 1.5),
      ThemeChroma(ThemeLiteral(0xFF000000), -0.1),
      ThemeChroma(ThemeLiteral(0xFF000000), double.nan),
    ]) {
      expect(
        () => resolveTheme(key: 'test', mode: ColorMode.light, tokens: {'a': value}),
        throwsA(isA<StateError>().having((e) => e.message, 'message', contains('"a"'))),
      );
    }
  });
}
