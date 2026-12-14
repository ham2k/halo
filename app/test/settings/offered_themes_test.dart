// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Themes an extension offers (docs/extensions/themes.md, themes.md §10). The
// traps: two extensions' themes under one key read as one; a theme that
// extends another of its extension's finding the operator's theme of that
// name, or none; a hook that fails for a moment taking the theme in use
// with it; and a document nothing can read taking the extension's others
// along.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/error_reporting_service.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/sets/offered_themes.dart';
import 'package:ham2k_logger/services/sets/set_tree.dart';
import 'package:ham2k_logger/services/sets/theme_set_category.dart';
import 'package:ham2k_logger/services/theme_service.dart';
import 'package:ham2k_logger/settings/core_settings_groups.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';
import '../support/offered_sample_themes.dart';

Map<String, dynamic> _theme(String key, {String? name, String? parent, String surface = '#201400'}) => {
  'ham2k-theme': 1,
  'key': key,
  'name': name ?? key,
  'extends': ?parent,
  'colors': {'surface': surface},
};

OfferedTheme _parse(Map<String, dynamic> item, {String hookKey = 'a'}) => OfferedThemes.parse(item, hookKey: hookKey, owner: hookKey, ownerName: hookKey);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('an answer', () {
    test('is filed under the hook that gave it, so two extensions can each offer an "amber" theme', () {
      final a = _parse(_theme('amber'), hookKey: 'a'), b = _parse(_theme('amber'), hookKey: 'b');
      expect(a.id, 'ext:a:amber');
      expect(b.id, 'ext:b:amber');
      expect(isOfferedSetId(a.id), isTrue, reason: 'and never taken for one of the operator\'s');
      expect(a.document['key'], 'amber', reason: 'the document keeps its own key: it is what an export writes');
    });

    // An extension names its own themes and cannot know what else this
    // device has: a bare key left as written would find the operator's
    // theme of that name, or nothing.
    test('that extends a bare key extends another theme of its hook; the built-in theme and an id are as written', () {
      expect(_parse(_theme('dim', parent: 'amber')).document['extends'], 'ext:a:amber');
      expect(_parse(_theme('dim', parent: ham2kThemeKey)).document['extends'], ham2kThemeKey);
      expect(_parse(_theme('dim', parent: 'ext:b:amber')).document['extends'], 'ext:b:amber');
      expect(_parse(_theme('dim')).document.containsKey('extends'), isFalse);
    });

    test('is kept without the key the kernel tags it with', () {
      expect(_parse({..._theme('amber'), 'hookKey': 'a'}).document.containsKey('hookKey'), isFalse);
    });

    test('that is not a theme document is refused, not offered as an empty theme', () {
      String? refused(Map<String, dynamic> item) {
        try {
          _parse(item);
          return null;
        } on FormatException catch (e) {
          return e.message;
        }
      }

      expect(refused(_theme('amber')), isNull);
      expect(refused({'key': 'amber', 'name': 'Amber'}), contains('ham2k-theme'));
      expect(refused({'ham2k-theme': 1, 'name': 'No key'}), contains('key'));
      expect(refused(_theme('a:b')), contains(':'), reason: "the id's last ':' ends the hook key");
      expect(refused(_theme(ham2kThemeKey)), isNotNull, reason: 'the built-in theme\'s key');
      expect(refused({..._theme('amber'), 'ham2k-theme': 99}), isNotNull, reason: 'a later version of the format');
      // An override names a theme by its id and reads none longer: offered
      // all the same, such a theme could be picked for a pane and never drawn.
      expect(refused(_theme('k' * 64)), isNull);
      expect(_parse(_theme('k' * 64), hookKey: 'h' * 131).id, hasLength(themeIdMaxLength));
      expect(() => _parse(_theme('k' * 64), hookKey: 'h' * 132), throwsFormatException);
    });

    test('is read back from the pref as it was written, and an entry nothing can read is left out', () {
      final offered = OfferedThemes([_parse(_theme('amber')), _parse(_theme('dim', parent: 'amber'))]);
      final json = offered.toJson();
      expect(OfferedThemes.fromJson(json).toJson(), json);
      expect(OfferedThemes.fromJson(json).documents['ext:a:dim']!.parent, 'ext:a:amber');
      final damaged = {
        'themes': [
          ...json['themes'] as List,
          {'id': 'amber', 'owner': 'a', 'ownerName': 'a', 'document': _theme('amber')},
          {'id': 'ext:a:broken', 'owner': 'a', 'ownerName': 'a', 'document': <String, dynamic>{}},
          {'id': 'ext:a:amber', 'owner': 'a', 'ownerName': 'a', 'document': _theme('amber')},
          // No hook key to find: the refresh splits every id it kept at its
          // last ':', and one it cannot split stops every refresh after it.
          {'id': 'ext:amber', 'owner': 'a', 'ownerName': 'a', 'document': _theme('amber')},
          {'id': 'ext::amber', 'owner': 'a', 'ownerName': 'a', 'document': _theme('amber')},
          'nonsense',
        ],
      };
      expect([for (final theme in OfferedThemes.fromJson(damaged).themes) theme.id], ['ext:a:amber', 'ext:a:dim']);
    });
  });

  // The ones that come with the app are what an operator copies to start a
  // theme of their own, so one with something wrong in it teaches the
  // mistake.
  group('the themes that come with the app', () {
    final offered = OfferedThemes([for (final document in sampleThemeDocuments()) _parse(document, hookKey: 'sample-themes')]);
    ThemeDocument? find(String key) => offered.documents[key];

    test('read and resolve with nothing wrong, in the modes they are made for', () {
      expect(offered.documents.keys, [nightOpsId, parkRangerId, beachfrontId, ironOxideId]);
      for (final document in offered.documents.values) {
        expect(document.problems, isEmpty, reason: document.key);
        for (final mode in themeModesOf(document, parentOf: find)) {
          final resolved = resolveThemeDocument(document, mode, parentOf: find);
          expect(resolved.problems, isEmpty, reason: '${document.key} in ${mode.name}');
          expect(resolved.theme.mode, mode);
          expect(resolved.theme.colors, isNot(ham2kTheme(mode).colors), reason: '${document.key} changes nothing in ${mode.name}');
        }
      }
    });

    // The picker fixes Theme Mode for a theme made for one mode, and Night
    // Ops is the only theme that ships showing it.
    test('are one made for a single mode and the rest for both', () {
      expect([for (final document in offered.documents.values) themeModesOf(document, parentOf: find).length], [1, 2, 2, 2]);
    });
  });

  group('offered themes', () {
    late HaLoServices services;
    late ThemeService themes;

    /// What the fake host answers `invokeHookAll` with, as the kernel
    /// hands them over: `{key, ok, value}`.
    late List<Map<String, dynamic>> answer;

    /// Thrown in place of any answer: the fan-out itself failing.
    Object? fanOutFailure;

    Future<void> offer(List<Map<String, dynamic>> entries) async {
      answer = entries;
      await services.extensions.refreshOfferedThemes();
    }

    Map<String, dynamic> from(String hookKey, List<Map<String, dynamic>> documents) => {'key': hookKey, 'ok': true, 'value': documents};

    int surface(Brightness brightness) => themes.themeFor(brightness).colorScheme.surface.toARGB32();

    setUp(() async {
      answer = const [];
      fanOutFailure = null;
      services = (await makeHaLoServices(stubs: {'themes:*:getThemes': (Object? _) => fanOutFailure != null ? throw fanOutFailure! : answer})).services;
      await services.settings.setExperimentEnabled(kThemesExperiment, true);
      themes = services.themes;
    });

    test('are listed after the built-in theme and before the operator\'s, are picked by id, and draw', () async {
      await themes.setStored([_theme('mine', name: 'Mine')]);
      await offer([
        from('amber-themes', [_theme('amber', name: 'Amber')]),
      ]);
      expect([for (final theme in themes.all) (theme.key, theme.name)], [(ham2kThemeKey, 'Ham2K'), ('ext:amber-themes:amber', 'Amber'), ('mine', 'Mine')]);
      expect(themes.all[1].ownerName, 'amber-themes', reason: 'the hook\'s key, for a hook no installed extension owns');

      await themes.select('ext:amber-themes:amber');
      expect(surface(Brightness.light), 0xFF201400);
      expect(themes.selectedIsMissing, isFalse);
    });

    // The app's own extension has no name in the build index, and its key is
    // no name to show: reading one as the other lists Night Ops under
    // "sample-themes". The entry is the one the build wrote, so the test
    // follows what the index really holds for it.
    test('carry their extension\'s name, and none where a core extension offers them', () async {
      final index = jsonDecode(File('assets/extensions/index.json').readAsStringSync()) as Map<String, dynamic>;
      final sampleThemes = (index['extensions'] as List).cast<Map<String, dynamic>>().singleWhere((entry) => entry['key'] == 'sample-themes');
      services.extensions.debugSetAvailableExtensions([
        ExtensionInfo.fromJson(sampleThemes),
        ExtensionInfo(key: 'amber-themes', file: 'amber-themes.js', core: false, name: 'Amber Themes'),
      ]);
      await offer([
        from('sample-themes', sampleThemeDocuments()),
        from('amber-themes', [_theme('amber', name: 'Amber')]),
      ]);
      expect(
        [for (final theme in themes.all.skip(1)) (theme.name, theme.ownerName)],
        [('Night Ops', null), ('Park Ranger', null), ('Beachfront', null), ('Iron Oxide', null), ('Amber', 'Amber Themes')],
      );
      expect(ThemeSetCategory(themes).offered.map((set) => set.ownerName), [null, null, null, null, 'Amber Themes']);
    });

    test('are not the operator\'s to rename or delete', () async {
      await offer([
        from('amber-themes', [_theme('amber', name: 'Amber')]),
      ]);
      final category = ThemeSetCategory(themes);
      const id = 'ext:amber-themes:amber';
      expect(category.canRename(id), isFalse);
      expect(category.canDelete(id), isFalse);
      await category.rename(id, 'Hijacked');
      await category.delete(id);
      expect(category.nameOf(id), 'Amber');
      expect(category.offered, [(id: id, owner: 'amber-themes', ownerName: 'amber-themes')]);
    });

    test('one that extends another of its hook draws over that one, whatever the operator has under the name', () async {
      await themes.setStored([_theme('amber', surface: '#FF0000')]);
      await offer([
        from('amber-themes', [
          _theme('amber', surface: '#201400'),
          {'ham2k-theme': 1, 'key': 'dim', 'name': 'Dim', 'extends': 'amber'},
        ]),
      ]);
      await themes.select('ext:amber-themes:dim');
      expect(themes.problemsOf('ext:amber-themes:dim'), isEmpty);
      expect(surface(Brightness.light), 0xFF201400);
    });

    // A theme in use that fell back to the built-in one for a hook's bad
    // moment would repaint the whole app, and back again at the next start.
    test('a hook that fails keeps what it offered, and the theme in use still has its document', () async {
      await offer([
        from('amber-themes', [_theme('amber')]),
      ]);
      await themes.select('ext:amber-themes:amber');
      await offer([
        {'key': 'amber-themes', 'ok': false, 'error': 'TypeError: boom'},
      ]);
      expect(themes.selectedIsMissing, isFalse);
      expect(surface(Brightness.light), 0xFF201400);
    });

    test('a fan-out that fails outright changes nothing', () async {
      await offer([
        from('amber-themes', [_theme('amber')]),
      ]);
      fanOutFailure = StateError('runtime gone');
      await services.extensions.refreshOfferedThemes();
      expect([for (final theme in themes.offered) theme.id], ['ext:amber-themes:amber']);
    });

    // themes.md §9: the theme in use draws from the colors kept for it while
    // its document is not here, which is what a disabled extension leaves.
    test('an extension gone takes its themes from the list, and the one in use keeps its colors', () async {
      await offer([
        from('amber-themes', [_theme('amber')]),
      ]);
      await themes.select('ext:amber-themes:amber');
      expect(surface(Brightness.light), 0xFF201400);
      await pumpEventQueue();

      await offer(const []);
      expect(themes.offered, isEmpty);
      expect(themes.selected, 'ext:amber-themes:amber');
      expect(themes.selectedIsMissing, isTrue);
      expect(surface(Brightness.light), 0xFF201400);

      await offer([
        from('amber-themes', [_theme('amber', surface: '#302000')]),
      ]);
      expect(themes.selectedIsMissing, isFalse);
      expect(surface(Brightness.light), 0xFF302000, reason: 'back, and as it says now');
    });

    // The trap: a single extension reloaded by the dev server bumps the
    // generation without restarting the runtime, and its edited themes never
    // reach the picker.
    test('are asked again on every runtime generation, a single extension\'s reload included', () async {
      answer = [
        from('amber-themes', [_theme('amber')]),
      ];
      services.extensions.runtimeGeneration.value++;
      await pumpEventQueue();
      expect([for (final theme in themes.offered) theme.id], ['ext:amber-themes:amber']);
    });

    test('a document that cannot be read is left out, and so is a second one under a key, while the others are offered', () async {
      await offer([
        from('amber-themes', [
          _theme('amber', name: 'Amber'),
          {'key': 'no-marker', 'name': 'Not a theme'},
          _theme('amber', name: 'Again'),
          _theme('dim', name: 'Dim'),
        ]),
      ]);
      expect([for (final theme in themes.all) theme.name], ['Ham2K', 'Amber', 'Dim']);
    });

    // Two themes under one key are one theme to a pick stored by it, and
    // the second is dropped. Dropped without a report, its author never
    // learns why one of their themes is not listed.
    test('a second theme under a key is reported against the hook that answered it', () async {
      final backend = FakeErrorReportingBackend();
      ErrorReportingService.resetFailureStreaks();
      await withErrorHooks(backend: backend, () async {
        await offer([
          from('amber-themes', [_theme('amber', name: 'Amber'), _theme('amber', name: 'Again')]),
        ]);
      });
      ErrorReportingService.resetForTesting();
      expect([for (final theme in themes.all) theme.name], ['Ham2K', 'Amber']);
      expect(backend.exceptions.map((e) => '${e.error}'), [contains('hook "amber-themes": two themes with the key "amber"')]);
    });

    // Counted by the hook alone, the first unreadable theme is the only one
    // ever reported: the second is left out with nothing said, and still is
    // once its author has mended the first and reloaded.
    test('each theme nothing can read is reported, once', () async {
      final backend = FakeErrorReportingBackend();
      ErrorReportingService.resetFailureStreaks();
      await withErrorHooks(backend: backend, () async {
        final answer = [
          from('amber-themes', [
            {'key': 'unmarked', 'name': 'Unmarked'},
            _theme('amber', name: 'Amber'),
            _theme('a:b'),
          ]),
        ];
        await offer(answer);
        await offer(answer);
      });
      ErrorReportingService.resetForTesting();
      expect([for (final theme in themes.all) theme.name], ['Ham2K', 'Amber']);
      expect(backend.exceptions.map((e) => '${e.error}'), [contains('ham2k-theme'), contains('":"')]);
    });

    // An id is longer than a key, and an override that read no theme named
    // by more than a key's length would leave the pane in the app's theme
    // with the select showing this one picked.
    test('one with a long id is drawn where a scope is given it', () async {
      const hook = 'kd9xyz-night-vision-themes', key = 'tritanopia-friendly-high-contrast-2';
      const id = 'ext:$hook:$key';
      expect(id.length, greaterThan(themeKeyMaxLength));
      await offer([
        from(hook, [_theme(key)]),
      ]);
      final override = {'theme': id};
      expect(themes.overrideProblems(override), isEmpty);
      expect(themes.themeAt(ThemePlace(pane: override), Brightness.light).colorScheme.surface.toARGB32(), 0xFF201400);
    });

    // A theme is kept under the name its extension gave it, in the language
    // it was asked in: without asking again, Night Ops stays in English
    // after the operator picks Español, until the next launch.
    test('are asked for again when the language changes', () async {
      addTearDown(() => applyLocaleSetting('en'));
      await offer([
        from('amber-themes', [_theme('amber', name: 'Amber')]),
      ]);
      expect(themes.all[1].name, 'Amber');
      answer = [
        from('amber-themes', [_theme('amber', name: 'Ámbar')]),
      ];
      await GeneralSettingsGroup(services.settings, services.extensions, themes: themes).commit('locale', 'es');
      // The switch is queued behind the one the commit started.
      await applyLocaleSetting('es');
      await pumpEventQueue();
      expect(themes.all[1].name, 'Ámbar');
    });

    // What is wrong INSIDE a document the app can read costs the tokens
    // involved and nothing else (themes.md §7), for an extension's theme as
    // for a file's: the manager's row lists it.
    test('a theme with something wrong inside it is offered, and says what', () async {
      await offer([
        from('amber-themes', [
          {
            'ham2k-theme': 1,
            'key': 'amber',
            'name': 'Amber',
            'colors': {'surface': '#201400', 'notAToken': '#000000'},
          },
        ]),
      ]);
      expect(themes.problemsOf('ext:amber-themes:amber'), [contains('notAToken')]);
      await themes.select('ext:amber-themes:amber');
      expect(surface(Brightness.light), 0xFF201400);
    });
  });
}
