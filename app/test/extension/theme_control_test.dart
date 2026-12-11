// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension laying colors over the operator's theme (docs/extensions/
// host.md § host.themes): behind its grant, held while its runtime runs, and
// named on the status bar when it changes what the operator sees.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/services/extensions/app_control_host_calls.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/extensions/extension_theme_layers.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

class _Layouts implements LayoutControl {
  final kept = <bool>[];

  @override
  List<Map<String, dynamic>> list(String? owner) => const [
    {
      'view': 'logs',
      'layouts': [
        {'id': '2'},
      ],
    },
  ];

  @override
  ({String? reason, String? name}) switchTo(String view, String id) => (reason: null, name: null);

  @override
  String? focus(String view, String panel) => null;

  @override
  Future<({String? reason, Map<String, dynamic>? document})> read(String view, String? id) async => (reason: null, document: null);

  @override
  Future<LayoutWrite> apply(
    String view,
    Object? document, {
    required String mode,
    String? id,
    String? name,
    String? description,
    required String owner,
    bool keepTheme = false,
  }) async {
    kept.add(keepTheme);
    return (reason: null, message: null, id: '3', name: 'Sprint', skipped: const <String>[], themeDropped: !keepTheme);
  }

  @override
  Future<({String? reason, String? name})> remove(String view, String id, {required String owner}) async => (reason: null, name: null);
}

ExtensionInfo _info(String key, {bool theme = false, bool layouts = false}) => ExtensionInfo(
  key: key,
  file: '$key.js',
  source: ExtensionSource.dev,
  core: true,
  name: 'Coach $key',
  requiresThemeControl: theme,
  requiresLayoutControl: layouts,
);

const _dim = {
  'adjust': {
    '*': {'darken': 0.1},
  },
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late AppControlHostCalls calls;
  late StatusBarService statusBar;
  late ExtensionThemeLayers layers;
  late _Layouts layouts;
  final available = [_info('tinter', theme: true, layouts: true), _info('painter', theme: true), _info('arranger', layouts: true), _info('plain')];
  String nameOf(String? key) => 'Coach $key';
  String? said(String key) => statusBar.items.where((item) => item.key == 'extension:$key:changed').firstOrNull?.text;

  Future<dynamic> call(String method, Map<String, dynamic> params, {String extension = 'tinter'}) =>
      calls.handle(method, {'extensionKey': extension, ...params}, available, nameOf: nameOf);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    statusBar = StatusBarService(await SharedPreferences.getInstance());
    layers = ExtensionThemeLayers();
    layouts = _Layouts();
    calls = AppControlHostCalls()
      ..themeLayers = layers
      ..layouts = layouts
      ..statusBar = statusBar;
  });

  group('host.themes', () {
    test('needs its own grant: the layout grant does not stand in for it', () async {
      for (final extension in ['plain', 'arranger']) {
        for (final method in ['overrideTheme', 'clearTheme']) {
          await expectLater(
            call(method, {
              'key': 'night',
              'scope': {'view': 'operation'},
              'patch': _dim,
            }, extension: extension),
            throwsA(isA<ExtensionHostException>()),
            reason: '$method from $extension',
          );
        }
      }
      expect(layers.at('operation'), isEmpty);
    });

    test('lays a layer at its scope, and the operator hears of it once', () async {
      final override = {
        'key': 'night',
        'scope': {'view': 'operation'},
        'patch': _dim,
      };
      expect(await call('overrideTheme', override), {'accepted': true});
      expect(layers.at('operation'), [_dim]);
      expect(layers.at('operation', panel: 'spots'), isEmpty, reason: 'a view\'s layer is not a pane\'s');
      expect(said('tinter'), 'Coach tinter changed the colors');

      statusBar.clear('extension:tinter:changed');
      expect(await call('overrideTheme', override), {'accepted': true});
      expect(said('tinter'), isNull, reason: 'stated again as it was, nothing changed');

      expect(await call('clearTheme', {'key': 'night'}), {'accepted': true});
      expect(layers.at('operation'), isEmpty);
      expect(said('tinter'), 'Coach tinter put your colors back');

      statusBar.clear('extension:tinter:changed');
      expect(await call('clearTheme', {'key': 'night'}), {'accepted': true});
      expect(said('tinter'), isNull, reason: 'nothing was there to take away');
    });

    // An assistant states its layers again after every runtime restart: a
    // notice each time would say the colors changed when they did not, and
    // dropping them until it does would blink the operator's colors.
    test('a layer stated again after a restart, as it was, stays drawn and is not announced again', () async {
      final override = {
        'key': 'night',
        'scope': {'view': 'logs', 'layout': '2'},
        'patch': _dim,
      };
      await call('overrideTheme', override);
      await call('overrideTheme', {...override, 'key': 'gone'});
      var redraws = 0;
      layers.addListener(() => redraws++);
      layers.markStale();
      expect(layers.at('logs', layout: '2'), [_dim, _dim], reason: 'drawn while the next runtime activates');
      statusBar.clear('extension:tinter:changed');
      await call('overrideTheme', override);
      expect(said('tinter'), isNull);
      expect(redraws, 0, reason: 'nothing the operator sees changed');

      layers.dropStale();
      expect(layers.at('logs', layout: '2'), [_dim], reason: 'a layer not stated again went with its runtime');
      expect(redraws, 1);

      // What was dropped is no longer remembered: stated again, it changes
      // the colors back, and the operator hears it.
      await call('overrideTheme', {...override, 'key': 'gone'});
      expect(said('tinter'), 'Coach tinter changed the colors');
      statusBar.clear('extension:tinter:changed');
      await call('overrideTheme', {
        ...override,
        'patch': {'mode': 'dark'},
      });
      expect(said('tinter'), 'Coach tinter changed the colors', reason: 'a different layer is news');
    });

    test('holds a bounded number of layers, each of a bounded size', () async {
      for (var i = 0; i < ExtensionThemeLayers.maxLayersPerExtension; i++) {
        expect(
          await call('overrideTheme', {
            'key': 'layer$i',
            'scope': {'view': 'operation'},
            'patch': _dim,
          }),
          {'accepted': true},
        );
      }
      final more = await call('overrideTheme', {
        'key': 'one-more',
        'scope': {'view': 'operation'},
        'patch': _dim,
      });
      expect(more['reason'], 'tooMany');
      expect(
        await call('overrideTheme', {
          'key': 'layer0',
          'scope': {'view': 'operation'},
          'patch': {'mode': 'dark'},
        }),
        {'accepted': true},
        reason: 'a layer it holds may still be changed',
      );
      expect(
        await call('overrideTheme', {
          'key': 'night',
          'scope': {'view': 'operation'},
          'patch': _dim,
        }, extension: 'painter'),
        {'accepted': true},
        reason: 'the limit is each extension\'s own',
      );

      await call('clearTheme', {'key': 'layer1'});
      final huge = await call('overrideTheme', {
        'key': 'huge',
        'scope': {'view': 'operation'},
        'patch': {
          'adjust': {
            for (var i = 0; i < 1000; i++) 'token$i*': {'darken': 0.1},
          },
        },
      });
      expect(huge['reason'], 'invalid');
      expect(huge['message'], contains('${ExtensionThemeLayers.maxPatchLength}'));
    });

    test('refuses what is not a layer, with what is wrong in a patch', () async {
      for (final params in <Map<String, dynamic>>[
        {
          'scope': {'view': 'operation'},
          'patch': _dim,
        },
        {
          'key': '',
          'scope': {'view': 'operation'},
          'patch': _dim,
        },
        {
          'key': 'x' * 65,
          'scope': {'view': 'operation'},
          'patch': _dim,
        },
        {
          'key': 'night',
          'scope': {'view': 'settings'},
          'patch': _dim,
        },
        {
          'key': 'night',
          'scope': {'view': 'operation', 'layout': '2', 'panel': 'spots'},
          'patch': _dim,
        },
        {
          'key': 'night',
          'scope': {'view': 'operation'},
          'patch': 'dark',
        },
      ]) {
        expect(await call('overrideTheme', params), {'accepted': false, 'reason': 'invalid'}, reason: '$params');
      }
      // Laid, each would be announced as a change nobody sees.
      for (final (params, message) in [
        (
          {
            'key': 'night',
            'scope': {'view': 'operation'},
            'patch': <String, dynamic>{'colors': <String, dynamic>{}},
          },
          'sets nothing',
        ),
        (
          {
            'key': 'night',
            'scope': {'view': 'logs', 'layout': '7'},
            'patch': _dim,
          },
          'no layout "7"',
        ),
      ]) {
        final refused = await call('overrideTheme', params);
        expect(refused['reason'], 'invalid', reason: '$params');
        expect(refused['message'], contains(message));
      }
      final misspelled = await call('overrideTheme', {
        'key': 'night',
        'scope': {'view': 'operation'},
        'patch': {
          'colors': {'surfce': '#000000'},
        },
      });
      expect(misspelled['reason'], 'invalid');
      expect(misspelled['message'], contains('surfce'), reason: 'the author hears which token');
      expect(layers.at('operation'), isEmpty);
      expect(said('tinter'), isNull);
    });

    test('is refused, not announced, where the app draws no themes', () async {
      calls.themesDrawn = () => false;
      expect(
        await call('overrideTheme', {
          'key': 'night',
          'scope': {'view': 'operation'},
          'patch': _dim,
        }),
        {'accepted': false, 'reason': 'unavailable'},
      );
      expect(said('tinter'), isNull);
      expect(layers.at('operation'), isEmpty);

      // Turned off with a layer laid: taking it away brings back nothing
      // the operator was seeing.
      calls.themesDrawn = () => true;
      await call('overrideTheme', {
        'key': 'night',
        'scope': {'view': 'operation'},
        'patch': _dim,
      });
      statusBar.clear('extension:tinter:changed');
      calls.themesDrawn = () => false;
      expect(await call('clearTheme', {'key': 'night'}), {'accepted': true});
      expect(said('tinter'), isNull);
    });

    // What a layer did before it failed is as unexplained as what it would
    // have done.
    test('a change that fails on the way is named as a notice', () async {
      calls.themesDrawn = () => throw StateError('theme service gone');
      await expectLater(
        call('overrideTheme', {
          'key': 'night',
          'scope': {'view': 'operation'},
          'patch': _dim,
        }),
        throwsA(isA<StateError>()),
      );
      expect(statusBar.activeNotices.singleWhere((notice) => notice.key == 'extension:tinter:failed').title, 'Coach tinter could not change the colors');
    });

    test('an extension\'s layers go with its bundle, and nobody else\'s', () async {
      await call('overrideTheme', {
        'key': 'night',
        'scope': {'view': 'operation'},
        'patch': _dim,
      }, extension: 'tinter-coach');
      layers.put('night', ExtensionThemeLayer('other', (view: 'operation', layout: null, panel: null), {'mode': 'dark'}));
      layers.clearExtension('tinter', owns: (key) => key == 'tinter' || key.startsWith('tinter-'));
      expect(layers.at('operation'), [
        {'mode': 'dark'},
      ]);
    });
  });

  group('a layout an extension applies', () {
    // A theme override kept with a layout outlives the runtime, which the
    // layers of host.themes never do: storing one is the same grant.
    test('keeps its theme overrides only under requiresThemeControl, and says when it left them out', () async {
      final document = {'ham2k-layout': 1};
      final arranged = await call('applyLayout', {'view': 'operation', 'document': document}, extension: 'arranger');
      expect(arranged['themeDropped'], isTrue);
      final tinted = await call('applyLayout', {'view': 'operation', 'document': document});
      expect(tinted.containsKey('themeDropped'), isFalse);
      expect(layouts.kept, [false, true]);
    });
  });
}
