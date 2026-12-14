// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes an operator picks from, the app's theme built from the one
// selected, and a theme written to a file and read back (themes.md §8, §9).

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/sets/offered_themes.dart';
import 'package:ham2k_logger/services/sets/set_category.dart';
import 'package:ham2k_logger/services/sets/set_tree.dart';
import 'package:ham2k_logger/services/sets/theme_set_category.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/theme_service.dart';
import 'package:ham2k_logger/settings/core_settings_groups.dart';
import 'package:ham2k_logger/views/sets/set_manager_pane.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/halo_test_support.dart';
import '../support/offered_sample_themes.dart';

class _NoExtensions extends ExtensionService {
  @override
  Future<void> start() async {}
}

Uint8List _file(String text) => Uint8List.fromList(utf8.encode(text));

const _amber = '''
ham2k-theme: 1
key: amber
name: Amber
colors:
  surface: "#201400"
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SharedPreferences prefs;
  late SettingsService settings;
  late ThemeService themes;

  Future<void> start({bool enabled = true}) async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    settings = SettingsService(prefs);
    if (enabled) await settings.setExperimentEnabled(kThemesExperiment, true);
    await offerSampleThemes(settings);
    themes = ThemeService(settings);
  }

  int surfaceOf(ThemeData theme) => theme.colorScheme.surface.toARGB32();

  group('the theme in use', () {
    // The whole of this stage is behind the experiment: with it off, a theme
    // selected while it was on must not paint the app.
    test('is the built-in one while themes are off, whatever is stored', () async {
      await start(enabled: false);
      await themes.select(nightOpsId);
      expect(themes.selected, ThemeService.builtInKey);
      expect(themes.themeFor(Brightness.dark), same(buildHaLoTheme(Brightness.dark)));
      expect(themes.themeMode, settings.themeMode);
    });

    test('paints the app with its colors', () async {
      await start();
      expect(themes.themeFor(Brightness.dark), same(buildHaLoTheme(Brightness.dark)), reason: 'nothing selected is the built-in theme');
      await themes.select(ironOxideId);
      expect(surfaceOf(themes.themeFor(Brightness.dark)), 0xFF141618);
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFFEFEDEA);
    });

    // MaterialApp animates from one ThemeData to another that is not the
    // same instance, and the root rebuilds on every settings write: a theme
    // built per call would cross-fade the whole app each time.
    test('is the same instance on every read until its colors change', () async {
      await start();
      await themes.select(ironOxideId);
      final first = themes.themeFor(Brightness.dark);
      await settings.setKeepDeviceAwake(!settings.keepDeviceAwake);
      expect(themes.themeFor(Brightness.dark), same(first));
      await themes.select(nightOpsId);
      expect(themes.themeFor(Brightness.dark), isNot(same(first)));
    });

    test('made for one mode draws in it, whatever Theme Mode says', () async {
      await start();
      await settings.setThemeMode(ThemeMode.light);
      await themes.select(nightOpsId);
      expect(themes.themeMode, ThemeMode.dark);
      expect(themes.themeFor(Brightness.light).brightness, Brightness.dark, reason: 'a pane set to Light under a dark theme');
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF0A0000);
      await themes.select(ironOxideId);
      expect(themes.themeMode, ThemeMode.light, reason: 'the setting is kept, and back in force under a theme with both modes');
    });

    // The selected key is each device's while the documents follow the
    // account: a device can hold a key whose document has not arrived, or
    // was deleted elsewhere (themes.md §9).
    test('whose document is gone still draws, from the colors kept the last time it was resolved', () async {
      await start();
      final category = ThemeSetCategory(themes);
      await themes.select((await category.import(_file(_amber), 'amber.h2kthm'))!);
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF201400);
      await pumpEventQueue();

      await themes.setStored(const []);
      expect(themes.selectedIsMissing, isTrue);
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF201400);
      expect(themes.modes, ColorMode.values.toSet());

      // And on the next launch, with nothing in memory.
      final relaunched = ThemeService(SettingsService(prefs));
      expect(surfaceOf(relaunched.themeFor(Brightness.light)), 0xFF201400);
    });

    // The first launch with Night Ops an extension's: the selection and the
    // colors kept for it are under `night-ops`, and the extensions have not
    // activated to offer it. Read as another theme's, the kept colors go
    // unused and the app opens in the built-in theme until they have.
    test('picked under a sample\'s bare key draws from the colors kept under that key until its extension offers it', () async {
      await start();
      await settings.setOfferedThemes(OfferedThemes());
      await settings.setJsonMapPref(ThemeService.cachePrefsKey, {
        'key': 'night-ops',
        'colors': {
          'dark': {'surface': 0xFF0A0000},
        },
      });
      await themes.select('night-ops');
      expect(themes.selectedIsMissing, isTrue);
      expect(themes.modes, {ColorMode.dark});
      expect(surfaceOf(themes.themeFor(Brightness.dark)), 0xFF0A0000);
    });

    test('that this device never had a document for draws as the built-in theme', () async {
      await start();
      await themes.select('from-another-device');
      expect(themes.selectedIsMissing, isTrue);
      expect(themes.themeFor(Brightness.light), same(buildHaLoTheme(Brightness.light)));
    });

    // What a newer version of the app stored and synced here must not take
    // the operator's other themes down with it.
    test('list skips a stored theme this version cannot read, and keeps the rest', () async {
      await start();
      await themes.setStored([
        {'ham2k-theme': 99, 'key': 'future', 'name': 'Future'},
        {'ham2k-theme': 1, 'key': 'amber', 'name': 'Amber'},
        {'ham2k-theme': 1, 'key': 'amber', 'name': 'Amber again'},
      ]);
      expect([for (final theme in themes.all) theme.name], ['Ham2K', 'Night Ops', 'Park Ranger', 'Beachfront', 'Iron Oxide', 'Amber']);
    });

    // themes.md §10: an extension's theme is told from the operator's own by
    // the extension's name — and the ones that come with the app by none, as
    // the built-in one: their extension is the app's own, and has no name an
    // operator would find anywhere.
    test('lists the built-in theme, then each extension\'s with its extension\'s name, then the operator\'s', () async {
      await start();
      await offerSampleThemes(settings, also: [clubTheme()]);
      await themes.setStored([
        {'ham2k-theme': 1, 'key': 'amber', 'name': 'Amber'},
      ]);
      expect(themes.all, [
        (key: 'ham2k', name: 'Ham2K', ownerName: null),
        (key: nightOpsId, name: 'Night Ops', ownerName: null),
        (key: parkRangerId, name: 'Park Ranger', ownerName: null),
        (key: beachfrontId, name: 'Beachfront', ownerName: null),
        (key: ironOxideId, name: 'Iron Oxide', ownerName: null),
        (key: clubThemeId, name: 'Club Colors', ownerName: 'Club Themes'),
        (key: 'amber', name: 'Amber', ownerName: null),
      ]);
    });

    // A stored selection, a layout's override and a theme's `extends` may
    // name Night Ops by the bare key `night-ops`. Each must find it, or it
    // draws the theme around it instead.
    test('finds Night Ops by its bare key', () async {
      await start();
      await themes.setStored([
        {'ham2k-theme': 1, 'key': 'mine', 'name': 'Mine', 'extends': 'night-ops'},
      ]);
      // Before Night Ops is selected: a pane that did not find it would draw
      // the theme in use, which must not be Night Ops for this to tell.
      expect(surfaceOf(themes.themeAt(ThemePlace(pane: {'theme': 'night-ops'}), Brightness.dark)), 0xFF0A0000);
      expect(themes.overrideProblems({'theme': 'night-ops'}), isEmpty);

      await themes.select('night-ops');
      expect(themes.selected, nightOpsId, reason: 'as the lists have it, so the picker shows it picked');
      expect(themes.selectedIsMissing, isFalse);
      final sample = themes.themeFor(Brightness.dark);
      expect(surfaceOf(sample), 0xFF0A0000);

      await themes.select('mine');
      expect(themes.problemsOf('mine'), isEmpty);
      expect(surfaceOf(themes.themeFor(Brightness.dark)), 0xFF0A0000, reason: 'what it extends');
    });

    // The themes follow the account, so one can arrive under such a key from
    // a device that keys its own that way: a key the operator's theme has is
    // that theme's before it is a sample's.
    test('a theme of the operator\'s under a sample\'s bare key is found before the sample', () async {
      await start();
      await themes.setStored([
        {
          'ham2k-theme': 1,
          'key': 'night-ops',
          'name': 'My Night',
          'colors': {'surface': '#000044'},
        },
      ]);
      await themes.select('night-ops');
      expect(themes.selected, 'night-ops');
      expect(surfaceOf(themes.themeFor(Brightness.dark)), 0xFF000044);
      expect(themes.keyOf('night-ops'), 'night-ops');
      // High Contrast is offered no longer: a pick of it stored under the
      // bare key must still find the colors kept under its id.
      expect(themes.keyOf('high-contrast'), 'ext:sample-themes:high-contrast');
    });

    // A key with a ':' in it is refused in a file and in an extension's
    // answer, where an id could be mistaken for it. One the operator already
    // has stays theirs: read as unreadable, it is in no list and cannot be
    // picked, exported or deleted.
    test('a theme already stored under a key with a ":" in it is still the operator\'s', () async {
      await start();
      await themes.setStored([
        {
          'ham2k-theme': 1,
          'key': 'club:night',
          'name': 'Club Night',
          'colors': {'surface': '#000044'},
        },
      ]);
      expect(themes.all.last, (key: 'club:night', name: 'Club Night', ownerName: null));
      await themes.select('club:night');
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF000044);
      final category = ThemeSetCategory(themes);
      expect(category.canDelete('club:night'), isTrue);
      await category.delete('club:night');
      expect(themes.storedDocuments, isEmpty);
    });

    // The list follows the account: a write from this device that left out
    // what it cannot read deletes it on the device that can.
    test('a change to the themes keeps a stored one this version cannot read', () async {
      await start();
      const future = {'ham2k-theme': 99, 'key': 'future', 'name': 'Future'};
      await themes.setStored([
        future,
        {'ham2k-theme': 1, 'key': 'amber', 'name': 'Amber'},
      ]);
      final category = ThemeSetCategory(themes);
      await category.rename('amber', 'Ochre');
      await category.import(_file(_amber.replaceAll('key: amber', 'key: jade')), 'jade.h2kthm');
      final stored = settings.settingValue(SettingsService.generalGroup, ThemeService.storedField) as List;
      expect(stored.where((entry) => (entry as Map)['key'] == 'future'), [future], reason: 'kept, and once');
      expect(stored, hasLength(3));
    });
  });

  group('themes as a set', () {
    late ThemeSetCategory category;
    var answer = ThemeImportChoice.replace as ThemeImportChoice?;
    final asked = <String>[];

    setUp(() async {
      await start();
      asked.clear();
      answer = ThemeImportChoice.replace;
      category = ThemeSetCategory(
        themes,
        askReplace: (name) async {
          asked.add(name);
          return answer;
        },
      );
    });

    test('the built-in theme and the samples are not the operator\'s to change', () {
      for (final id in [ThemeService.builtInKey, nightOpsId, ironOxideId]) {
        expect(category.canRename(id), isFalse, reason: id);
        expect(category.canDelete(id), isFalse, reason: id);
      }
    });

    // A theme is started from a file, so the list has no copies to make and
    // no folders to file them in: a tree left stored would indent the picker
    // under folders the manager does not show.
    test('are one list, with no folders and no copies', () async {
      await settings.updateSettingsGroup(SettingsService.generalGroup, {
        category.treeKey: {
          'folders': [
            {'id': 'f1', 'name': 'Mine'},
          ],
          'placement': {nightOpsId: 'f1'},
        },
      });
      expect(category.flat, isTrue);
      expect(category.rows, [
        for (final theme in themes.all) isA<SetTreeSetRow>().having((row) => row.id, 'id', theme.key).having((row) => row.depth, 'depth', 0),
      ]);
      expect(await category.duplicate(nightOpsId, 'Night Ops Copy'), isNull);
      expect(themes.storedDocuments, isEmpty);
    });

    // A theme is changed by exporting it, editing the file and importing it
    // again: the file must read back as the theme it was written from.
    test('a theme written to a file reads back as the same theme', () async {
      final id = (await category.import(_file(_amber), 'amber.h2kthm'))!;
      expect(asked, isEmpty, reason: 'nothing to replace yet');
      expect(themes.selected, ThemeService.builtInKey, reason: 'an import is not put in use');
      final file = await category.export(id);
      expect(file.filename, endsWith('.h2kthm'));
      final read = ThemeSetCategory.parse(file.content as String);
      expect(read.document.key, 'amber');
      expect(read.document.name, 'Amber');
      expect(read.raw['colors'], {'surface': '#201400'});
    });

    test('a file whose theme the operator has replaces it when they say so', () async {
      await category.import(_file(_amber), 'amber.h2kthm');
      await themes.select('amber');
      final id = await category.import(_file(_amber.replaceAll('#201400', '#002014')), 'amber.h2kthm');
      expect(asked, ['Amber']);
      expect(id, 'amber');
      expect([for (final set in category.sets) set.id].where((id) => id.startsWith('amber')), ['amber']);
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF002014, reason: 'the theme in use is redrawn from the file');
    });

    test('or lands beside it under a key and a name of its own', () async {
      await category.import(_file(_amber), 'amber.h2kthm');
      answer = ThemeImportChoice.keepBoth;
      final id = await category.import(_file(_amber), 'amber.h2kthm');
      expect(id, 'amber-2');
      expect(category.nameOf(id!), 'Amber 2');
      expect(themes.isOwn('amber'), isTrue);
    });

    test('or is not imported at all', () async {
      await category.import(_file(_amber), 'amber.h2kthm');
      final before = jsonEncode(themes.storedDocuments);
      answer = null;
      expect(await category.import(_file(_amber.replaceAll('#201400', '#002014')), 'amber.h2kthm'), isNull);
      expect(jsonEncode(themes.storedDocuments), before);
    });

    // A key with a number after it must still be one a theme may have: a
    // longer one is stored, refused on the next read, and the import that
    // said it worked has no theme to show.
    test('a copy kept beside a theme whose key is as long as one may be is still a theme', () async {
      final long = 'k' * themeKeyMaxLength;
      await category.import(_file(_amber.replaceAll('key: amber', 'key: $long')), 'x.h2kthm');
      answer = ThemeImportChoice.keepBoth;
      final id = (await category.import(_file(_amber.replaceAll('key: amber', 'key: $long')), 'x.h2kthm'))!;
      expect(id, isNot(long));
      expect(themes.isOwn(id), isTrue);
    });

    // The question waits on the operator, and the themes follow the account:
    // one that arrives meanwhile is in the list by the time of the write.
    test('a theme that arrives while the question is open is not written over', () async {
      await category.import(_file(_amber), 'amber.h2kthm');
      category = ThemeSetCategory(
        themes,
        askReplace: (name) async {
          await themes.setStored([
            ...themes.storedDocuments,
            {'ham2k-theme': 1, 'key': 'arrived', 'name': 'Arrived'},
          ]);
          return ThemeImportChoice.replace;
        },
      );
      await category.import(_file(_amber.replaceAll('#201400', '#002014')), 'amber.h2kthm');
      expect(themes.isOwn('arrived'), isTrue);
      expect(themes.isOwn('amber'), isTrue);
    });

    // themes.md §10: an extension's theme is read-only, and the operator
    // makes one of their own from its file. An export under the id would be
    // a file no import takes, since a key holds no ':'.
    test('an extension\'s theme is exported under its own key, and imported is the operator\'s', () async {
      final file = await category.export(nightOpsId);
      expect(file.filename, 'Theme Night Ops.h2kthm');
      final content = file.content as String;
      final (:raw, :document) = ThemeSetCategory.parse(content);
      expect(document.key, 'night-ops');
      expect(raw['dark'], isA<Map<dynamic, dynamic>>().having((colors) => colors['surface'], 'surface', '#0A0000'));

      // A selection stored under the bare key names the sample. An import
      // that took that key would be put in use by being imported, and every
      // later edit of the copy would repaint the app.
      await themes.select('night-ops');
      final id = (await category.import(_file(content), file.filename))!;
      expect(id, 'night-ops-2');
      expect(themes.isOwn(id), isTrue);
      expect(category.canRename(id), isTrue);
      expect([for (final theme in themes.all) theme.key], ['ham2k', nightOpsId, parkRangerId, beachfrontId, ironOxideId, 'night-ops-2']);
      expect(themes.selected, nightOpsId, reason: 'an import is not put in use');
    });

    // An extension's themes are the extension's to name: a file that takes
    // an id as its key would be a theme the lists cannot tell from one.
    test('a file whose key is an extension theme\'s id is refused', () async {
      await expectLater(
        category.import(_file(_amber.replaceAll('key: amber', 'key: "$nightOpsId"')), 'x.h2kthm'),
        throwsA(isA<SetFileException>().having((e) => e.problem, 'problem', SetFileProblem.malformed)),
      );
      expect(themes.storedDocuments, isEmpty);
    });

    // The built-in theme has no document, and an operator starting a theme
    // exports it to have a file to edit.
    test('the built-in theme exports as a theme that extends it, changes nothing and imports clean', () async {
      final file = await category.export(ThemeService.builtInKey);
      final id = (await category.import(_file(file.content as String), file.filename))!;
      expect(category.problemsOf(id), isEmpty);
      await themes.select(id);
      for (final brightness in Brightness.values) {
        expect(surfaceOf(themes.themeFor(brightness)), surfaceOf(buildHaLoTheme(brightness)));
      }
    });

    test('deleting the theme in use hands over to the one beside it', () async {
      final id = (await category.import(_file(_amber), 'amber.h2kthm'))!;
      await themes.select(id);
      await category.delete(id);
      expect(themes.isOwn(id), isFalse);
      expect([for (final set in category.sets) set.id], contains(themes.selected));
      expect(themes.selectedIsMissing, isFalse);
    });

    // themes.md §8: what is wrong inside a theme is reported, and the rest
    // of it draws. Only what is not a theme at all is refused.
    test('a theme with something wrong inside is imported, and says what', () async {
      final id = (await category.import(_file('$_amber  notAToken: "#FFFFFF"\n'), 'amber.h2kthm'))!;
      expect(category.problemsOf(id), hasLength(1));
      expect(category.problemsOf(id).single, contains('notAToken'));
      await themes.select(id);
      expect(surfaceOf(themes.themeFor(Brightness.light)), 0xFF201400);
    });

    test('what is not a theme this version reads is refused, by what it is', () async {
      Future<SetFileProblem?> problemOf(String text) async {
        try {
          await category.import(_file(text), 'x.h2kthm');
          return null;
        } on SetFileException catch (e) {
          return e.problem;
        }
      }

      expect(await problemOf('ham2k-set: 1\nkind: cw\n'), SetFileProblem.wrongKind);
      expect(await problemOf('ham2k-theme: 99\nkey: x\n'), SetFileProblem.newerVersion);
      expect(await problemOf('just some words'), SetFileProblem.unreadable);
      expect(await problemOf('key: [unclosed'), SetFileProblem.unreadable);
      expect(themes.storedDocuments, isEmpty);
    });
  });

  group('the theme of a place', () {
    Map<String, dynamic> colors(Map<String, dynamic> colors) => {'colors': colors};

    // Every docked view and every pane is wrapped in a scope: one that built
    // a theme of its own would hand each a different instance of the same
    // colors, and everything under them a rebuild on each settings write.
    test('is the app\'s own instance where no override reaches it', () async {
      await start();
      await themes.select(ironOxideId);
      final app = themes.themeFor(Brightness.dark);
      expect(themes.themeAt(ThemePlace.app, Brightness.dark), same(app));
      expect(themes.themeAt(ThemePlace(), Brightness.dark), same(app));
      expect(surfaceOf(themes.themeAt(ThemePlace(view: colors({'surface': '#102030'})), Brightness.dark)), 0xFF102030);
      expect(surfaceOf(app), 0xFF141618, reason: 'a view\'s override stays in the view');
    });

    test('is one instance for every place the same colors reach, and across a settings write', () async {
      await start();
      final spots = themes.themeAt(ThemePlace(pane: colors({'surface': '#102030'})), Brightness.light);
      expect(themes.themeAt(ThemePlace(pane: colors({'surface': '#102030'})), Brightness.light), same(spots));
      expect(themes.themeAt(ThemePlace(layout: colors({'surface': '#102030'})), Brightness.light), same(spots), reason: 'the colors, wherever they were set');
      await settings.setKeepDeviceAwake(!settings.keepDeviceAwake);
      expect(themes.themeAt(ThemePlace(pane: colors({'surface': '#102030'})), Brightness.light), same(spots));
    });

    test('takes the view\'s override, then the layout\'s, then the pane\'s', () async {
      await start();
      final view = colors({'surface': '#111111', 'primary': '#AA0000'});
      final layout = colors({'surface': '#222222'});
      final pane = colors({'surface': '#333333'});
      expect(surfaceOf(themes.themeAt(ThemePlace(view: view), Brightness.light)), 0xFF111111);
      expect(surfaceOf(themes.themeAt(ThemePlace(view: view, layout: layout), Brightness.light)), 0xFF222222);
      final inner = themes.themeAt(ThemePlace(view: view, layout: layout, pane: pane), Brightness.light);
      expect(surfaceOf(inner), 0xFF333333);
      expect(inner.colorScheme.primary.toARGB32(), 0xFFAA0000, reason: 'what an inner override leaves alone is the outer one\'s');
    });

    // An extension's layer is over the operator's at its own scope and under
    // the next scope in: a view dimmed by an assistant still shows the pane
    // the operator colored, and the operator's view override does not hide
    // the assistant's.
    test('lays an extension\'s layers over the operator\'s at their scope, under the next scope in', () async {
      await start();
      final operatorView = colors({'surface': '#111111', 'primary': '#AA0000'});
      final extensionView = colors({'surface': '#444444'});
      expect(surfaceOf(themes.themeAt(ThemePlace(view: operatorView, overView: [extensionView]), Brightness.light)), 0xFF444444);
      final paned = themes.themeAt(ThemePlace(view: operatorView, overView: [extensionView], pane: colors({'surface': '#333333'})), Brightness.light);
      expect(surfaceOf(paned), 0xFF333333, reason: 'the pane is a scope further in');
      expect(paned.colorScheme.primary.toARGB32(), 0xFFAA0000);
      expect(
        surfaceOf(
          themes.themeAt(
            ThemePlace(
              overView: [
                extensionView,
                colors({'surface': '#555555'}),
              ],
            ),
            Brightness.light,
          ),
        ),
        0xFF555555,
        reason: 'two layers at one scope, in the order stated',
      );
      expect(
        surfaceOf(themes.themeAt(ThemePlace(pane: colors({'surface': '#333333'}), overPane: [extensionView]), Brightness.light)),
        0xFF444444,
        reason: 'a pane\'s layer is over the pane\'s own override',
      );
    });

    // "Light" and "Dark" in a layout's options are a mode with no theme, and a
    // theme picked there has no mode: each must leave the other as the scope
    // outside it has it.
    test('takes a mode and a theme apart, the innermost of each', () async {
      await start();
      final view = {'mode': 'light'};
      expect(themes.themeAt(ThemePlace(view: view), Brightness.dark), same(buildHaLoTheme(Brightness.light)));
      expect(themes.themeAt(ThemePlace(view: view, pane: {'mode': 'dark'}), Brightness.light), same(buildHaLoTheme(Brightness.dark)));
      final oxide = themes.themeAt(ThemePlace(view: view, pane: {'theme': ironOxideId}), Brightness.dark);
      expect(oxide.brightness, Brightness.light, reason: 'the view\'s mode, under the pane\'s theme');
      await themes.select(ironOxideId);
      expect(oxide, same(themes.themeFor(Brightness.light)));
      expect(themes.themeAt(ThemePlace(layout: {'theme': ThemeService.builtInKey}), Brightness.light), same(buildHaLoTheme(Brightness.light)));
    });

    // The options are kept with the layout whatever the experiment says, so
    // that a layout made with themes on is still that layout with them off.
    test('is the built-in theme while themes are off, whatever the layout keeps', () async {
      await start(enabled: false);
      final place = ThemePlace(view: colors({'surface': '#111111'}), pane: {'theme': nightOpsId});
      expect(themes.themeAt(place, Brightness.light), same(buildHaLoTheme(Brightness.light)));
    });

    // themes.md §9: a theme in use whose document is not here draws from the
    // colors kept. An override over it must start from those too, or the one
    // view it reaches falls back to the built-in theme while the rest of the
    // app is still the operator's.
    test('starts from the colors kept where the theme in use has no document here', () async {
      await start();
      final category = ThemeSetCategory(themes);
      await themes.select((await category.import(_file('$_amber  primary: "#B36B00"\n'), 'amber.h2kthm'))!);
      themes.themeFor(Brightness.light);
      await pumpEventQueue();
      await themes.setStored(const []);
      final override = colors({'surface': '#010203'});
      final view = themes.themeAt(ThemePlace(view: override), Brightness.light);
      expect(surfaceOf(view), 0xFF010203);
      expect(view.colorScheme.primary.toARGB32(), 0xFFB36B00, reason: 'the kept theme\'s, which the override leaves alone');
      expect(themes.overrideProblems(override), isEmpty, reason: 'the theme not being here is the picker\'s to say');
    });

    // The Override dialog lists these under the text as it is typed: named by
    // what is wrong and not by a scope the operator never wrote.
    test('says what is wrong in an override, each thing once, and draws the rest', () async {
      await start();
      final override = {
        'theme': 'nowhere',
        'colors': {'surface': '#111111', 'notAToken': '#000000'},
        'elsewhere': 1,
      };
      final problems = themes.overrideProblems(override);
      expect(problems, hasLength(3));
      expect(problems.join('\n'), allOf(contains('notAToken'), contains('nowhere'), contains('elsewhere')));
      expect(problems.join('\n'), isNot(contains('override "')));
      expect(surfaceOf(themes.themeAt(ThemePlace(pane: override), Brightness.light)), 0xFF111111);
      expect(themes.overrideProblems(colors({'surface': '#111111'})), isEmpty);
    });
  });

  group('in Settings', () {
    GeneralSettingsGroup group() => GeneralSettingsGroup(settings, _NoExtensions()..settings = settings, themes: themes);

    Future<Map<String, dynamic>?> row(String key) async => (await group().buildElements()).where((el) => el['key'] == key).firstOrNull;

    test('there is no theme to pick while themes are off', () async {
      await start(enabled: false);
      expect(await row(ThemeService.selectedField), isNull);
      expect((await group().buildElements()).where((el) => el['type'] == 'action'), isEmpty);
      await group().commit(ThemeService.selectedField, nightOpsId);
      expect(settings.settingValue(SettingsService.generalGroup, ThemeService.selectedField), isNull);
    });

    // `theme` is the name Theme Mode answers to in a typed command and in an
    // extension's updateSetting: the theme picker taking it would turn
    // "theme dark" into a theme called dark.
    test('the theme picker lists every theme, under a key Theme Mode does not answer to', () async {
      await start();
      await offerSampleThemes(settings, also: [clubTheme()]);
      await ThemeSetCategory(themes).import(_file(_amber), 'amber.h2kthm');
      final picker = (await row(ThemeService.selectedField))!;
      expect(
        [for (final option in picker['options'] as List) (option as Map)['value']],
        ['ham2k', nightOpsId, parkRangerId, beachfrontId, ironOxideId, clubThemeId, 'amber'],
      );
      // themes.md §10: the extension's name under each of its themes, which
      // is what tells one from a theme the operator may change.
      expect([for (final option in picker['options'] as List) (option as Map)['subtitle']], [null, null, null, null, null, 'Club Themes', null]);
      // What a typed THEME matches beside the name: an id's own letters and
      // words (`ext`, `sample`, `themes`) would answer for other themes.
      expect(
        [for (final option in picker['options'] as List) (option as Map)['term']],
        [null, 'night-ops', 'park-ranger', 'beachfront', 'iron-oxide', 'club', null],
      );
      expect(picker['value'], 'ham2k');
      expect((await row('themeMode'))!['aliases'], contains('theme'));
      expect([picker['key'], ...picker['aliases'] as List], isNot(contains('theme')));
    });

    test('picking one puts it in use, and a key no theme has is not stored', () async {
      await start();
      await group().commit(ThemeService.selectedField, ironOxideId);
      expect(themes.selected, ironOxideId);
      await group().commit(ThemeService.selectedField, 'dark');
      expect(themes.selected, ironOxideId);
      // An extension's `updateSetting` may name a sample by its bare key,
      // as a stored selection does.
      await group().commit(ThemeService.selectedField, 'night-ops');
      expect(themes.selected, nightOpsId);
    });

    // While its extension is off, a theme in use has no document here, and
    // the id it is found by is all that is left to call it: the picker
    // would list `ext:club-themes:club` as the theme picked.
    test('a theme in use whose extension is off is listed by the name it had', () async {
      await start();
      await offerSampleThemes(settings, also: [clubTheme()]);
      await themes.select(clubThemeId);
      themes.themeFor(Brightness.light);
      await pumpEventQueue();
      await offerSampleThemes(settings);
      expect(themes.selectedIsMissing, isTrue);
      final options = (await row(ThemeService.selectedField))!['options'] as List;
      expect(options.last, {'label': 'Club Colors', 'value': clubThemeId, 'term': 'club'});
      expect(themes.missingName('ext:other-themes:dusk'), 'dusk', reason: 'no name was kept for a theme that is not the one in use');
      expect(themes.missingName('gone'), 'gone');
    });

    test('Theme Mode is not a choice under a theme made for one mode, and says why', () async {
      await start();
      expect((await row('themeMode'))!['disabled'], isNull);
      await themes.select(nightOpsId);
      final mode = (await row('themeMode'))!;
      expect(mode['disabled'], isTrue);
      expect(mode['value'], 'dark');
      expect(mode['description'], t.themes.modeFixed.dark);
    });

    // The row shows the theme's mode, so a typed `SET THEME LIGHT` that
    // stored one would be told it did not take, having changed what the next
    // two-mode theme draws in.
    test('Theme Mode is not written while the theme decides it', () async {
      await start();
      await group().commit('themeMode', 'light');
      expect(settings.themeMode, ThemeMode.light);
      await themes.select(nightOpsId);
      await group().commit('themeMode', 'system');
      expect(settings.themeMode, ThemeMode.light);
    });

    test('a theme in use that is not on this device is still the one shown, and says so', () async {
      await start();
      await themes.select('from-another-device');
      final picker = (await row(ThemeService.selectedField))!;
      expect(picker['value'], 'from-another-device');
      expect([for (final option in picker['options'] as List) (option as Map)['value']], contains('from-another-device'));
      expect(picker['description'], t.themes.missing);
    });
  });

  group('the manager', () {
    testWidgets('says how many problems a theme has, and lists them as written', (tester) async {
      final services = (await makeHaLoServices()).services;
      await services.settings.setExperimentEnabled(kThemesExperiment, true);
      await offerSampleThemes(services.settings, also: [clubTheme()]);
      final category = ThemeSetCategory(services.themes);
      await category.import(_file('$_amber  notAToken: "#FFFFFF"\n'), 'amber.h2kthm');

      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(onPressed: () => showSetManagerPane(context, services, category), child: const Text('open')),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('1 problem'), findsOneWidget);
      expect(find.text('In use'), findsOneWidget, reason: 'the built-in theme, and only it');
      // One list has no Extensions folder to say whose a theme is.
      expect(find.text('Club Themes'), findsOneWidget, reason: 'under the extension\'s theme, and under no other');

      await tester.tap(find.bySemanticsLabel('Actions for Amber'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Problems…'));
      await tester.pumpAndSettle();
      expect(find.text('Problems in Amber'), findsOneWidget);
      expect(find.textContaining('notAToken'), findsOneWidget);

      await tester.tap(find.text('Done').last);
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Actions for Night Ops'));
      await tester.pumpAndSettle();
      expect(find.text('Problems…'), findsNothing, reason: 'nothing to list for a theme with nothing wrong');
      // One list: a theme is started from a file, and filed nowhere.
      expect(find.text('Export…'), findsOneWidget);
      expect(find.text('Duplicate'), findsNothing);
      expect(find.text('Move to…'), findsNothing);
      expect(find.text('New Folder'), findsNothing);
    });

    // The manager is the Color Theme row's only dialog. A tap that opened
    // the ⋮ menu, as it does for a CW set, would leave no way to pick one.
    testWidgets('a tap on a theme puts it in use, and the manager stays open to try another', (tester) async {
      final services = (await makeHaLoServices()).services;
      await services.settings.setExperimentEnabled(kThemesExperiment, true);
      await offerSampleThemes(services.settings);
      final category = ThemeSetCategory(services.themes);

      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(onPressed: () => showSetManagerPane(context, services, category), child: const Text('open')),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Iron Oxide'));
      await tester.pumpAndSettle();
      expect(services.themes.selected, ironOxideId);
      expect(find.text('Export…'), findsNothing, reason: 'no actions menu opened');
      expect(find.descendant(of: find.widgetWithText(ListTile, 'Iron Oxide'), matching: find.text('In use')), findsOneWidget);
      await tester.tap(find.text('Night Ops'));
      await tester.pumpAndSettle();
      expect(services.themes.selected, nightOpsId);
    });
  });
}
