// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

ThemeOverrides _read(Map<String, Object?> fields) => ThemeOverrides.read({'ham2k-theme-overrides': 1, ...fields});

/// The colors of a scope that [overrides] reach, outermost first.
ThemeResolution _scope(List<Map<String, Object?>> overrides, {String theme = ham2kThemeKey, ColorMode mode = ColorMode.light, ThemeLookup? themeOf}) {
  final read = _read({
    'panels': {for (final (index, override) in overrides.indexed) 'scope$index': override},
  });
  expect(read.problems, isEmpty);
  return resolveThemeScope(theme: theme, mode: mode, chain: read.panels.values.toList(), themeOf: themeOf);
}

ResolvedTheme _colors(List<Map<String, Object?>> overrides, {ColorMode mode = ColorMode.light}) {
  final resolution = _scope(overrides, mode: mode);
  expect(resolution.problems, isEmpty);
  return resolution.theme;
}

String _hex(int argb) => '#${argb.toRadixString(16).padLeft(8, '0')}';

ThemeDocument _theme(String key, Map<String, Object?> fields) => ThemeDocument.read({'ham2k-theme': 1, 'key': key, ...fields});

/// What a theme makes of [operations] on the color [from], and of [then] on
/// that: an override's manipulations are a theme's, on the color the override
/// finds.
int _made(int from, Map<String, Object?> operations, [Map<String, Object?>? then]) {
  final first = {'from': _hex(from), ...operations};
  return resolveThemeDocument(
    _theme('made', {
      'colors': {
        'surface': then == null ? first : {'from': first, ...then},
      },
    }),
    ColorMode.light,
  ).theme['surface'];
}

List<ThemeProblemKind> _kinds(Iterable<ThemeProblem> problems) => [for (final problem in problems) problem.kind];

void main() {
  final builtIn = ham2kTheme(ColorMode.light), builtInDark = ham2kTheme(ColorMode.dark);

  final amber = _theme('amber', {
    'colors': {'surface': '#AAAAAA', 'primary': '#B36B00'},
  });
  final night = _theme('night', {
    'modes': ['dark'],
    'dark': {'surface': '#0A0000'},
  });
  ThemeDocument? find(String key) => {'amber': amber, 'night': night}[key];

  group('an overrides document', () {
    // The example in themes.md §8, as its JSON decodes.
    test('the document the design page shows reads with nothing wrong', () {
      final overrides = _read({
        'app': {
          'colors': {'band.20m': '#00C853'},
        },
        'views': {
          'logs': {'theme': 'ham2k', 'mode': 'light'},
        },
        'layouts': {
          'operation/Contest': {
            'adjust': {
              '*': {'darken': 0.1},
            },
          },
        },
        'panels': {
          'spots': {
            'mode': 'dark',
            'colors': {
              'background': {'darken': 0.3},
            },
          },
          'clock#2': {
            'colors': {'accent': '#FF3B30'},
          },
        },
      });
      expect(overrides.problems, isEmpty);
      expect(overrides.app, isNotNull);
      expect(overrides.views['logs']!.theme, ham2kThemeKey);
      expect(overrides.views['logs']!.mode, ColorMode.light);
      expect(overrides.layouts.keys, ['operation/Contest']);
      expect(overrides.panels['spots']!.mode, ColorMode.dark);
      expect(overrides.panels['spots']!.theme, isNull);
      expect(overrides.panels.keys, ['spots', 'clock#2']);
    });

    test('what is not an overrides document of this version is refused', () {
      ThemeDocumentProblem? refusal(Object? document) {
        try {
          ThemeOverrides.read(document);
          return null;
        } on ThemeDocumentException catch (e) {
          return e.problem;
        }
      }

      expect(refusal('app'), ThemeDocumentProblem.notATheme);
      expect(refusal({'app': <String, Object?>{}}), ThemeDocumentProblem.notATheme);
      // A theme dropped where the overrides go would otherwise read as
      // overrides that set nothing, and say nothing.
      expect(refusal({'ham2k-theme': 1, 'key': 'x'}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme-overrides': 0}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme-overrides': '1'}), ThemeDocumentProblem.notATheme);
      expect(refusal({'ham2k-theme-overrides': 2}), ThemeDocumentProblem.newerVersion);
      expect(refusal({'ham2k-theme-overrides': 1}), isNull, reason: 'overrides that override nothing');
      expect(refusal({'ham2k-theme-overrides': 1, 'from-a-later-version': true}), isNull, reason: 'a problem, not a refusal');
    });

    // Written by hand, as a theme is: read past in silence, `colour:` is an
    // override that changes nothing and says nothing about why.
    test('what is wrong in it is a problem that names where, and the rest of it applies', () {
      final overrides = _read({
        'window': <String, Object?>{},
        'views': 'logs',
        'layouts': {'operation/Contest': 'dark', '': <String, Object?>{}},
        'panels': {
          'spots': {
            'colour': {'surface': '#111111'},
            'mode': 'night',
            'theme': 7,
            'colors': {
              'surface': '#111111',
              'surfase': '#222222',
              'onSurface': '111111',
              'outline': {'from': 'surfase', 'darken': 0.1},
              'border': {'darken': 2},
            },
            'adjust': {
              'band.*': {'darken': 0.1},
              'bands.*': {'darken': 0.1},
              'band.20m': {'from': 'surface', 'darken': 0.1},
              'band.40m': {'darken': 2},
              'band.80m': 0.1,
              'band.160m': <String, Object?>{},
            },
          },
        },
      });
      final details = [for (final problem in overrides.problems) problem.detail];
      expect(details, hasLength(16));
      expect(details.where((detail) => detail.startsWith('overrides: ')), hasLength(3), reason: '"window", "views" and the layout with no name');
      expect(details, contains(startsWith('override "layouts.operation/Contest": ')));
      expect(details.where((detail) => detail.startsWith('override "panels.spots": ')), hasLength(12));
      expect(_kinds(overrides.problems.where((problem) => problem.token == 'surfase')), [ThemeProblemKind.unknownToken]);
      expect(_kinds(overrides.problems.where((problem) => problem.token == 'outline')), [ThemeProblemKind.undefinedReference]);
      expect(_kinds(overrides.problems.where((problem) => problem.token == 'bands.*')), [ThemeProblemKind.unknownToken]);

      expect(overrides.views, isEmpty);
      expect(overrides.layouts, isEmpty);
      final spots = overrides.panels['spots']!;
      expect(spots.mode, isNull);
      expect(spots.theme, isNull);
      final resolution = resolveThemeScope(theme: ham2kThemeKey, mode: ColorMode.light, chain: [spots]);
      expect(resolution.problems, isEmpty, reason: 'each was told when the document was read');
      expect(resolution.theme['surface'], 0xFF111111);
      expect(resolution.theme['onSurface'], builtIn['onSurface']);
      expect(resolution.theme['outline'], builtIn['outline']);
      expect(resolution.theme['border'], builtIn['border']);
      expect(resolution.theme['band.20m'], _made(builtIn['band.20m'], {'darken': 0.1}), reason: 'the pattern that reads still reaches it');
      expect(resolution.theme['band.40m'], _made(builtIn['band.40m'], {'darken': 0.1}));
    });
  });

  group('what an overrides document is read into', () {
    // In YAML, a block with everything under it commented out is a null.
    test('has no override for a block with nothing under it, the app\'s as any other', () {
      final overrides = _read({'app': null, 'views': null, 'layouts': null, 'panels': null});
      expect(overrides.problems, isEmpty);
      expect(overrides.app, isNull);
      expect(overrides.chainFor(view: 'operation'), isEmpty);
    });

    // Read as "the color that was there, with nothing done to it", `{}` would
    // hold the token at that color: the header would stop following
    // `primary`, and the document would say nothing of why.
    test('refuses a value that names no "from" and no operation', () {
      final overrides = _read({
        'app': {
          'colors': {
            'header.background': <String, Object?>{},
            'surface': {
              'mix': [<String, Object?>{}, 0.5],
            },
          },
          'adjust': {
            'band.*': {
              'mix': [<String, Object?>{}, 0.5],
            },
          },
        },
        'panels': {
          'spots': {
            'colors': {'primary': '#112233'},
          },
        },
      });
      expect(_kinds(overrides.problems), [ThemeProblemKind.badValue, ThemeProblemKind.badValue, ThemeProblemKind.badValue]);
      final theme = resolveThemeScope(
        theme: ham2kThemeKey,
        mode: ColorMode.light,
        chain: overrides.chainFor(panel: 'spots'),
      ).theme;
      expect(theme['header.background'], 0xFF112233);
      expect(theme['surface'], builtIn['surface']);
      expect(theme['band.20m'], builtIn['band.20m']);
    });

    // The map is the caller's, decoded from a file or a setting. Read again
    // when a scope resolves, a value changed since would be one nothing
    // checked.
    test('keeps nothing of the document, whatever becomes of it', () {
      final darker = <String, Object?>{'darken': 0.1};
      final colors = <String, Object?>{
        'surface': {'darken': 0.1},
      };
      final document = {
        'ham2k-theme-overrides': 1,
        'app': {
          'colors': colors,
          'adjust': {'band.*': darker},
        },
      };
      final overrides = ThemeOverrides.read(document);
      ResolvedTheme resolved() => resolveThemeScope(theme: ham2kThemeKey, mode: ColorMode.light, chain: overrides.chainFor()).theme;
      final before = resolved();
      darker['darken'] = 7;
      colors['surface'] = 'nothing';
      colors['onSurface'] = '#FF0000';
      expect(resolved(), before);
      expect(before['band.20m'], _made(builtIn['band.20m'], {'darken': 0.1}));
    });

    // A key in a file can be megabytes, and a problem's text is listed on
    // screen and kept with the theme.
    test('never puts the whole of a key in a problem\'s text', () {
      final overrides = _read({
        'panels': {
          'p' * 5000: {
            'theme': 't' * 5000,
            'colors': {'surfase': '#111111'},
          },
          'q' * 5000: {'theme': 't' * 64},
        },
      });
      expect(overrides.problems, hasLength(2));
      final resolution = resolveThemeScope(theme: 'a' * 5000, mode: ColorMode.light, chain: overrides.panels.values.toList());
      expect(_kinds(resolution.problems), [ThemeProblemKind.unknownTheme, ThemeProblemKind.unknownTheme]);
      for (final problem in [...overrides.problems, ...resolution.problems]) {
        expect(problem.detail.length, lessThan(200));
      }
    });
  });

  group('the overrides that reach a scope', () {
    final overrides = _read({
      'app': <String, Object?>{},
      'views': {'operation': <String, Object?>{}, 'logs': <String, Object?>{}},
      'layouts': {'operation/Contest': <String, Object?>{}, 'logs/Contest': <String, Object?>{}, 'operation/default': <String, Object?>{}},
      'panels': {'spots': <String, Object?>{}, 'spots#2': <String, Object?>{}, 'clock#2': <String, Object?>{}},
    });
    List<String> scopes({String? view, String? layout, String? panel, String? placement}) => [
      for (final override in overrides.chainFor(view: view, layout: layout, panel: panel, placement: placement)) override.scope,
    ];

    // The order is the result: each override is laid over the ones before it.
    test('come outermost first: the app, the view, the layout, the kind of panel, the placement', () {
      expect(scopes(view: 'operation', layout: 'Contest', panel: 'spots', placement: '2'), [
        'app',
        'views.operation',
        'layouts.operation/Contest',
        'panels.spots',
        'panels.spots#2',
      ]);
    });

    test('a layout is its view\'s, and a placement is its panel\'s', () {
      expect(scopes(view: 'logs', layout: 'Contest'), ['app', 'views.logs', 'layouts.logs/Contest']);
      expect(scopes(view: 'chase', layout: 'Contest'), ['app']);
      expect(scopes(view: 'operation', layout: 'default'), ['app', 'views.operation', 'layouts.operation/default']);
      expect(scopes(view: 'operation', panel: 'spots', placement: '1'), ['app', 'views.operation', 'panels.spots']);
      expect(scopes(view: 'operation', panel: 'clock', placement: '2'), ['app', 'views.operation', 'panels.clock#2']);
      // A kind with a `#` in it would be read as a placement of another kind.
      expect(scopes(panel: 'clock#2'), ['app']);
      expect(scopes(panel: 'spots#2', placement: '1'), ['app']);
      expect(scopes(), ['app']);
      expect(_read({}).chainFor(view: 'operation', layout: 'Contest', panel: 'spots', placement: '2'), isEmpty);
    });
  });

  group('a scope', () {
    test('that no override reaches has the theme\'s colors', () {
      expect(resolveThemeScope(theme: ham2kThemeKey, mode: ColorMode.light).theme, builtIn);
      expect(resolveThemeScope(theme: ham2kThemeKey, mode: ColorMode.dark).theme, builtInDark);
      expect(resolveThemeScope(theme: 'amber', mode: ColorMode.dark, themeOf: find).theme, resolveThemeDocument(amber, ColorMode.dark).theme);
      expect(_colors([{}]), builtIn);
    });

    test('has the color an override sets, and what is defined from it follows', () {
      final theme = _colors([
        {
          'colors': {'primary': '#112233'},
        },
      ]);
      expect(theme['primary'], 0xFF112233);
      expect(theme['header.background'], 0xFF112233);
      expect(theme['statusBar.background'], 0xFF112233);
      expect(theme['onSurface'], builtIn['onSurface']);
      expect(theme.key, ham2kThemeKey);
    });

    // As in a theme: the steps under it belong to the base under it.
    test('gets a hue\'s steps from the base an override sets', () {
      final theme = _colors([
        {
          'colors': {'tertiary': '#C2185B'},
        },
      ]);
      expect(theme['tertiaryLight'], 0xFFFF7A9C);
    });

    // themes.md §7. The trap is a `from` that is the built-in theme's color,
    // or the theme's: under an outer override it is neither.
    test('makes a value with no "from" out of the color the token has there', () {
      expect(
        _colors([
          {
            'colors': {
              'surface': {'darken': 0.1},
            },
          },
        ])['surface'],
        _made(builtIn['surface'], {'darken': 0.1}),
      );
      expect(
        _colors([
          {
            'colors': {'surface': '#808080'},
          },
          {
            'colors': {
              'surface': {'darken': 0.1},
            },
          },
        ])['surface'],
        _made(0xFF808080, {'darken': 0.1}),
      );
      expect(
        resolveThemeScope(
          theme: 'amber',
          mode: ColorMode.light,
          themeOf: find,
          chain: [
            _read({
              'app': {
                'colors': {
                  'surface': {'darken': 0.1},
                },
              },
            }).app!,
          ],
        ).theme['surface'],
        _made(0xFFAAAAAA, {'darken': 0.1}),
      );
    });

    // The header is defined as `primary`. Made from the definition and not
    // the color, "the header, darker" would be a cycle, or darken `primary`.
    test('a token made darker leaves the token it was defined as where it was', () {
      final theme = _colors([
        {
          'colors': {
            'header.background': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['primary'], builtIn['primary']);
      expect(theme['header.background'], _made(builtIn['primary'], {'darken': 0.1}));
      expect(theme['statusBar.background'], theme['header.background']);
    });

    // "Inherited" is what was under the override, not what the override is
    // about to make of it: as the definition, the header would be made from
    // the `primary` set beside it.
    test('makes it out of the color that was there, whatever else the override sets', () {
      final theme = _colors([
        {
          'colors': {
            'primary': '#112233',
            'header.background': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['header.background'], _made(builtIn['primary'], {'darken': 0.1}));
      expect(theme['splitter.background'], theme['header.background']);
    });

    test('takes a value for each mode in the mode it draws in', () {
      final overrides = [
        {
          'colors': {
            'surface': {'dark': '#000000'},
            'onSurface': {
              'light': {'darken': 0.1},
              'dark': '#EEEEEE',
            },
          },
        },
      ];
      final light = _colors(overrides), dark = _colors(overrides, mode: ColorMode.dark);
      expect(light['surface'], builtIn['surface'], reason: 'a value for the other mode leaves this one as it was');
      expect(light['onSurface'], _made(builtIn['onSurface'], {'darken': 0.1}));
      expect(dark['surface'], 0xFF000000);
      expect(dark['onSurface'], 0xFFEEEEEE);
    });

    test('resolves the same from the same theme, mode and overrides', () {
      final overrides = [
        {
          'adjust': {
            '*': {'darken': 0.1},
          },
        },
      ];
      expect(_colors(overrides), _colors(overrides));
      expect(_colors(overrides).hashCode, _colors(overrides).hashCode);
      expect(_colors(overrides), isNot(builtIn));
    });
  });

  group('a theme named by an override', () {
    // themes.md §8, step 2: a whole new theme replaces what was above it.
    test('is the scope\'s theme, without what the overrides above it set', () {
      final resolution = _scope([
        {
          'colors': {'surface': '#111111', 'onSurface': '#222222', 'divider': '#555555'},
        },
        {
          'theme': 'amber',
          'colors': {'onSurface': '#333333'},
        },
        {
          'colors': {'outline': '#444444'},
        },
      ], themeOf: find);
      expect(resolution.problems, isEmpty);
      expect(resolution.theme.key, 'amber');
      expect(resolution.theme['surface'], 0xFFAAAAAA);
      expect(resolution.theme['divider'], builtIn['divider']);
      expect(resolution.theme['onSurface'], 0xFF333333, reason: 'what the override that names it sets is set on it');
      expect(resolution.theme['outline'], 0xFF444444);
    });

    test('is the innermost one named, and the built-in theme is one of them', () {
      final resolution = _scope(
        [
          {'theme': 'night'},
          {'theme': 'amber'},
          {'theme': ham2kThemeKey},
        ],
        theme: 'amber',
        themeOf: find,
      );
      expect(resolution.theme, builtIn);
      expect(
        _scope([
          {'theme': ham2kThemeKey},
          {'theme': 'amber'},
        ], themeOf: find).theme['surface'],
        0xFFAAAAAA,
      );
    });

    // The key is in a file, and the theme may be on another device. Drawn as
    // the built-in theme, a pane would flash white in a dark app.
    test('that nobody has is a problem, and the scope keeps the theme it had', () {
      final resolution = _scope(
        [
          {
            'colors': {'onSurface': '#222222'},
          },
          {
            'theme': 'gone',
            'colors': {'outline': '#444444'},
          },
        ],
        theme: 'amber',
        themeOf: find,
      );
      expect(_kinds(resolution.problems), [ThemeProblemKind.unknownTheme]);
      expect(resolution.problems.single.detail, 'override "panels.scope1": the theme "gone" is not here');
      expect(resolution.theme.key, 'amber');
      expect(resolution.theme['surface'], 0xFFAAAAAA);
      expect(resolution.theme['onSurface'], 0xFF222222, reason: 'no theme replaced what was above it');
      expect(resolution.theme['outline'], 0xFF444444, reason: 'the rest of the override applies');
      expect(
        _kinds(
          _scope([
            {'theme': 'amber'},
          ]).problems,
        ),
        [ThemeProblemKind.unknownTheme],
        reason: 'with nowhere to look for it',
      );
    });

    // The app's own theme, not on this device: built-in colors and nothing
    // said would be a pane that changed color for no reason anyone was told.
    test('is told too when it is the app\'s own that nobody has', () {
      final resolution = resolveThemeScope(theme: 'gone', mode: ColorMode.dark, themeOf: find);
      expect(_kinds(resolution.problems), [ThemeProblemKind.unknownTheme]);
      expect(resolution.problems.single.detail, 'the theme "gone" is not here');
      expect(resolution.theme, builtInDark);
    });

    test('brings its own problems to its own page, not to the scope\'s', () {
      final broken = _theme('broken', {
        'colors': {'surface': 'nothing', 'onSurface': '#222222'},
      });
      final resolution = _scope([
        {'theme': 'broken'},
      ], themeOf: (key) => key == 'broken' ? broken : null);
      expect(resolution.problems, isEmpty);
      expect(resolution.theme['onSurface'], 0xFF222222);
      expect(resolution.theme['surface'], builtIn['surface']);
    });
  });

  group('a mode named by an override', () {
    // themes.md §8, step 3.
    test('is the scope\'s mode: the innermost one named, or the app\'s', () {
      expect(
        _colors([
          {'mode': 'dark'},
        ]),
        builtInDark,
      );
      expect(
        _colors([
          {'mode': 'dark'},
          {},
        ]),
        builtInDark,
      );
      expect(
        _colors([
          {'mode': 'dark'},
          {'mode': 'light'},
        ]),
        builtIn,
      );
      expect(_colors([{}], mode: ColorMode.dark), builtInDark);
    });

    // Steps 2 and 3 are separate: a theme named further in does not bring
    // the app's mode back with it.
    test('holds under a theme named further in', () {
      final resolution = _scope([
        {'mode': 'dark'},
        {'theme': 'amber'},
      ], themeOf: find);
      expect(resolution.theme, resolveThemeDocument(amber, ColorMode.dark).theme);
    });

    // A theme made for the dark has no light half to draw.
    test('gives way to a theme made for one mode, and the overrides are laid over that mode', () {
      final resolution = _scope([
        {
          'theme': 'night',
          'mode': 'light',
          'colors': {
            'onSurface': {'light': '#111111', 'dark': '#EEEEEE'},
          },
        },
      ], themeOf: find);
      expect(resolution.problems, isEmpty);
      expect(resolution.theme.mode, ColorMode.dark);
      expect(resolution.theme['surface'], 0xFF0A0000);
      expect(resolution.theme['onSurface'], 0xFFEEEEEE);
    });
  });

  group('adjust', () {
    // The trap is each token adjusted as a color: the header is defined as
    // `primary`, so it would be darkened once as `primary` and once more as
    // itself, and every token defined as another would end up darker than
    // the one it follows.
    test('moves every color it names once, however the tokens are defined from each other', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.1},
          },
        },
      ]);
      final primary = _made(builtIn['primary'], {'darken': 0.1});
      expect(theme['primary'], primary);
      expect(theme['header.background'], primary);
      expect(theme['statusBar.background'], primary);
      expect(theme['surface'], _made(builtIn['surface'], {'darken': 0.1}));
      expect(theme['background'], theme['surface']);
      expect(theme['band.70cm'], theme['band.20m']);
      // Mixed from the header and white: each end darkened, then mixed.
      expect(
        theme['statusBar.menu.background'],
        _made(primary, {
          'mix': [
            _hex(_made(0xFFFFFFFF, {'darken': 0.1})),
            0.1,
          ],
        }),
      );
    });

    test('reaches the tokens a prefix names, and no others', () {
      final theme = _colors([
        {
          'adjust': {
            'band.*': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['band.20m'], _made(builtIn['band.20m'], {'darken': 0.1}));
      expect(theme['band.70cm'], theme['band.20m'], reason: 'defined as the 20m band, and darkened with it');
      expect(theme['primary'], builtIn['primary']);
      expect(theme['surface'], builtIn['surface']);
    });

    // A token named alone, defined as one the pattern does not reach: its
    // own color moves and the other stays.
    test('reaches one token by its name', () {
      final theme = _colors([
        {
          'adjust': {
            'band.70cm': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['band.70cm'], _made(builtIn['band.20m'], {'darken': 0.1}));
      expect(theme['band.20m'], builtIn['band.20m']);
      expect(theme['band.4mm'], builtIn['band.20m']);
    });

    // A step set by hand is a color of its own: a base moved by a hundredth
    // must not repaint it with a derived one. A step the theme left to be
    // derived is defined from the base, and follows it.
    test('a hue\'s base named alone leaves the steps set by hand, and takes the derived ones', () {
      final ramp = _theme('ramp', {
        'colors': {'tertiary': '#C2185B', 'tertiaryPale': '#00FF00'},
      });
      final resolution = _scope(
        [
          {
            'adjust': {
              'tertiary': {'darken': 0.01},
            },
          },
        ],
        theme: 'ramp',
        themeOf: (key) => key == 'ramp' ? ramp : null,
      );
      final base = _made(0xFFC2185B, {'darken': 0.01});
      expect(resolution.theme['tertiary'], base);
      expect(resolution.theme['tertiaryPale'], 0xFF00FF00);
      expect(
        resolution.theme['tertiaryLight'],
        resolveThemeDocument(
          _theme('made', {
            'colors': {'tertiary': _hex(base)},
          }),
          ColorMode.light,
        ).theme['tertiaryLight'],
      );
    });

    // A step's lightness is mostly its own (themes.md §2): left to follow a
    // darkened base, the pale steps would hardly move, and a ramp with some
    // steps set by hand would darken unevenly.
    test('adjusts every step of a hue as the color it was, derived or set by hand', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.2},
          },
        },
      ]);
      for (final step in ['warningPale', 'positivePale', 'neutralPale', 'dangerPale', 'tertiaryPale', 'primaryLighter', 'primaryDark', 'secondaryBright']) {
        expect(theme[step], _made(builtIn[step], {'darken': 0.2}), reason: step);
      }
    });

    // The trap is the adjustment put under what makes the token: an opacity
    // set on the tab's text would be set again by the tab's own, and change
    // nothing, with nothing said.
    test('adjusts a token whole where nothing it is made from is adjusted with it', () {
      final theme = _colors([
        {
          'adjust': {
            'tab.text': {'alpha': 1},
            'selection': {'alpha': 0.5},
            'chrome.shadow': {'alpha': 0.9},
            'neutralPale': {'darken': 0.3},
          },
        },
      ]);
      expect(theme['tab.text'], builtIn['header.text'] | 0xFF000000);
      expect(theme['selection'], (builtIn['accent'] & 0xFFFFFF) | 0x80000000);
      expect(theme['chrome.shadow'], 0xE6000000);
      expect(theme['neutralPale'], _made(builtIn['neutralPale'], {'darken': 0.3}));
    });

    // The selection is the accent at its own opacity: under "everything
    // darker" it is that still, of the darker accent.
    test('leaves a token made from an adjusted one made as it was', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['accent'], _made(builtIn['accent'], {'darken': 0.1}));
      expect(theme['selection'], (theme['accent'] & 0xFFFFFF) | (builtIn['selection'] & 0xFF000000));
    });

    // Whether a token follows an adjusted one is asked all the way down. The
    // pane's ground follows the sheet's, which is no `p…` but follows
    // `primary`: asked one step down only, it would be darkened as `primary`
    // and once more as itself.
    test('adjusts once a token that follows an adjusted one through others', () {
      final chained = _theme('chained', {
        'colors': {'sheet.background': 'primary', 'pane.fullSize.background': 'sheet.background'},
      });
      final resolution = _scope(
        [
          {
            'adjust': {
              'p*': {'darken': 0.1},
            },
          },
        ],
        theme: 'chained',
        themeOf: (key) => key == 'chained' ? chained : null,
      );
      expect(resolution.theme['primary'], _made(builtIn['primary'], {'darken': 0.1}));
      expect(resolution.theme['pane.fullSize.background'], resolution.theme['primary']);
      expect(resolution.theme['sheet.background'], resolution.theme['primary']);
    });

    // themes.md §8, step 4. Darkening then lightening is not lightening then
    // darkening once either end is reached, and an opacity is set, not
    // scaled: put under what the override above did, the inner one would
    // clip a near-white ground to white before the darkening, and the outer
    // opacity would be the one kept.
    test('is laid over what the overrides above it did, in their order', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.1},
            'band.*': {'alpha': 0.5},
          },
        },
        {
          'adjust': {
            '*': {'lighten': 0.1},
            'band.*': {'alpha': 1},
          },
        },
      ]);
      expect(theme['surface'], _made(builtIn['surface'], {'darken': 0.1}, {'lighten': 0.1}));
      expect(theme['surface'], isNot(_made(builtIn['surface'], {'lighten': 0.1}, {'darken': 0.1})));
      expect(theme['band.15m'], _made(builtIn['band.15m'], {'darken': 0.1}, {'lighten': 0.1, 'alpha': 1}));
      expect(theme['band.20m'] >> 24, 0xFF);
    });

    // The old hue's steps, adjusted, are not steps this override set: kept
    // as if it had, the tab strip would stay blue on a pink header.
    test('a hue\'s base set beside an adjustment gets its steps from the color set', () {
      final alone = _colors([
        {
          'colors': {'primary': '#C2185B'},
        },
      ]);
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.02},
          },
          'colors': {'primary': '#C2185B'},
        },
      ]);
      expect(alone['primaryPale'], 0xFFFFD7DE);
      for (final step in HueStep.values) {
        expect(theme['primary${step.suffix}'], alone['primary${step.suffix}'], reason: step.name);
      }
      expect(theme['tab.indicator'], 0xFFFFD7DE);
      expect(theme['secondary'], _made(builtIn['secondary'], {'darken': 0.02}));
    });

    // "Everything darker, and the bands more vivid" is both for a band. An
    // opacity shows the order, since the last one set is the one kept: the
    // narrowest pattern has the last word, whichever the document has first.
    test('applies its patterns broadest first, each over the last', () {
      const all = {'darken': 0.1, 'alpha': 0.5}, bands = {'saturate': 0.5, 'alpha': 0.8}, twenty = {'alpha': 0.2};
      for (final adjust in [
        {'*': all, 'band.*': bands, 'band.20m': twenty},
        {'band.20m': twenty, 'band.*': bands, '*': all},
      ]) {
        final theme = _colors([
          {'adjust': adjust},
        ]);
        expect(theme['primary'], _made(builtIn['primary'], all));
        expect(theme['band.40m'], _made(builtIn['band.40m'], all, bands));
        expect(theme['band.40m'] >> 24, 0xCC);
        expect(theme['band.20m'] >> 24, 0x33);
        expect(theme['band.20m'], _made(builtIn['band.20m'], all, {...bands, ...twenty}), reason: 'darker and more vivid, as every band');
      }
    });

    // One override says both: the color it sets is the one it means, not
    // that color adjusted, and "a little darker" is of the color it found.
    test('gives way to a color the same override sets', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.2},
          },
          'colors': {
            'surface': '#123456',
            'onSurface': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['surface'], 0xFF123456);
      expect(theme['background'], 0xFF123456);
      expect(theme['onSurface'], _made(builtIn['onSurface'], {'darken': 0.1}));
      expect(theme['outline'], _made(builtIn['outline'], {'darken': 0.2}));
    });

    // The trap is a table of adjusted colors: the header would be the old
    // `primary`, darkened, whatever a pane sets `primary` to.
    test('leaves the tokens defined from each other, for the overrides further in', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {'darken': 0.1},
          },
        },
        {
          'colors': {'primary': '#112233'},
        },
      ]);
      expect(theme['header.background'], 0xFF112233);
      expect(theme['statusBar.background'], 0xFF112233);
    });

    test('adjusts what the overrides above it set', () {
      final theme = _colors([
        {
          'colors': {'surface': '#808080'},
        },
        {
          'adjust': {
            'surface*': {'darken': 0.1},
          },
        },
      ]);
      expect(theme['surface'], _made(0xFF808080, {'darken': 0.1}));
    });

    // As the token, `"*": {mix: [surface, …]}` is the surface made out of
    // itself: a cycle, and a problem for a document with nothing wrong.
    test('mixes toward the color a token had, the token\'s own included', () {
      final theme = _colors([
        {
          'adjust': {
            '*': {
              'mix': ['surface', 0.5],
            },
          },
        },
      ]);
      expect(theme['surface'], builtIn['surface']);
      expect(
        theme['onSurface'],
        _made(builtIn['onSurface'], {
          'mix': [_hex(builtIn['surface']), 0.5],
        }),
      );
    });

    test('is of the mode the scope draws in', () {
      final theme = _colors([
        {
          'mode': 'dark',
          'adjust': {
            'surface': {'lighten': 0.1},
          },
        },
      ]);
      expect(theme['surface'], _made(builtInDark['surface'], {'lighten': 0.1}));
    });
  });

  group('what is wrong once an override is laid over a theme', () {
    // The trap is the built-in theme as the fallback: over an outer override
    // that made the text red, a cycle would turn it back to near-black.
    test('costs the tokens involved, which stay as they were under it', () {
      final resolution = _scope([
        {
          'colors': {'onSurface': '#222222'},
        },
        {
          'colors': {'onSurface': 'outline', 'outline': 'onSurface', 'surface': '#111111'},
        },
      ]);
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle]);
      expect(resolution.problems.single.detail, startsWith('override "panels.scope1": '));
      expect(resolution.theme['onSurface'], 0xFF222222);
      expect(resolution.theme['outline'], builtIn['outline']);
      expect(resolution.theme['surface'], 0xFF111111);
    });

    // As with a theme. A list of what is wrong that changed with Theme Mode
    // would show a cycle in the dark half only to whoever looks in the dark.
    test('is told the same in either mode, once', () {
      final overrides = [
        {
          'colors': {
            'onSurface': {'dark': 'outline'},
            'outline': {'dark': 'onSurface'},
          },
        },
      ];
      final light = _scope(overrides), dark = _scope(overrides, mode: ColorMode.dark);
      expect(_kinds(light.problems), [ThemeProblemKind.referenceCycle]);
      expect([for (final problem in dark.problems) problem.detail], [for (final problem in light.problems) problem.detail]);
      expect(light.theme, builtIn);
      expect(dark.theme, builtInDark);
    });

    // As in a theme: `primary: primary` is not "the primary there was".
    test('a token set to itself is a cycle, where one with no "from" is not', () {
      final resolution = _scope([
        {
          'colors': {
            'primary': {'from': 'primary', 'darken': 0.1},
          },
        },
      ]);
      expect(_kinds(resolution.problems), [ThemeProblemKind.referenceCycle]);
      expect(resolution.theme['primary'], builtIn['primary']);
    });
  });
}
