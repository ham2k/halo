// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HALO-151: SET/SHOW/HIDE end to end — the real settings-commands extension,
// running in the real JS runtime, against the real settings catalog.
//
// The point of running it whole rather than stubbing the host call is the
// re-entrancy: `interpret` is a hook call that AWAITS `host.searchSettings`,
// and answering that call re-enters the same runtime to read every extension
// settingsPanel. Nothing else in the app does that, and a stubbed
// `onSearchSettings` would pass happily while the real one deadlocked.
//
// The rest is the behaviour a stub could never check either: that a command
// resolves against the settings actually declared by this app, so a renamed
// or retired setting shows up here as a failure rather than as a command that
// silently stops working.

import 'package:flutter_test/flutter_test.dart';

import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cluster/cluster_settings.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';

import '../support/halo_test_support.dart';
import '../support/offered_sample_themes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late SettingsService settings;

  setUp(() async {
    final extensions = ExtensionService();
    final harness = await makeHaLoServices(extensions: extensions);
    services = harness.services;
    settings = harness.settings;
    await startWithShippedExtensions(extensions);
  });

  Future<Map<String, dynamic>?> interpret(String input) async {
    final entries = await services.extensions.host!.invokeHookAll('command', method: 'interpret', args: {'input': input});
    for (final entry in entries) {
      if (entry['ok'] == true && entry['value'] is Map) {
        return (entry['value'] as Map).cast<String, dynamic>();
      }
    }
    return null;
  }

  Map<String, dynamic>? actionOf(Map<String, dynamic>? result, String name) {
    final commands = result?['commands'];
    if (commands is! List) return null;
    for (final command in commands) {
      if (command is Map && command[name] is Map) return (command[name] as Map).cast<String, dynamic>();
    }
    return null;
  }

  group('SET', () {
    test('names a real setting and reports its current value', () async {
      // avoidZeroBeat defaults on, and carries the alias `zeroBeat` precisely
      // so this query doesn't land on the longer `zeroBeatRangeHz`.
      final result = await interpret('SET ZEROBEAT');
      expect(result, isNotNull);
      expect(result!['describe'], isA<String>());
      expect(actionOf(result, 'openSettings')?['keys'], [
        'avoidZeroBeat',
      ], reason: 'no value was given, so Enter should open the setting rather than change anything');
    });

    test('a value that parses becomes an updateSetting carrying the coerced value', () async {
      // Starting state stated, never assumed: this setting's default has
      // already flipped once on main, and a test that silently rode the
      // default failed for a reason that had nothing to do with what it tests.
      await settings.setAvoidZeroBeat(true);
      final result = await interpret('SET ZEROBEAT N');
      expect(actionOf(result, 'updateSetting'), {'key': 'avoidZeroBeat', 'value': false});
      expect(result!['confirm'], isA<String>());
    });

    test('a select takes an option by name', () async {
      final result = await interpret('SET THEME DARK');
      expect(actionOf(result, 'updateSetting'), {'key': 'themeMode', 'value': 'dark'});
    });

    test('a value the setting cannot take errors instead of opening a form', () async {
      final result = await interpret('SET ZEROBEAT MAYBE');
      expect(result, isNotNull);
      expect(result!['error'], isA<String>());
      expect(result['commands'], isNull);
    });

    test('an already-set value says so AFTER Enter, not just before it', () async {
      // A result with no `confirm` still counts as a completed command: the
      // field clears and the ⌘K palette closes, taking the "already On" line
      // the operator was reading with it — so Enter reads as having done
      // nothing at all. `confirm` is what survives execution to explain.
      await settings.setAvoidZeroBeat(true);
      final result = await interpret('SET ZEROBEAT Y');
      expect(result?['confirm'], isA<String>());
      expect(result!['confirm'], result['describe'], reason: 'the same words before and after Enter — nothing happened in between');
    });

    test('a value already in place is reported, not re-written', () async {
      await settings.setAvoidZeroBeat(true);
      final result = await interpret('SET ZEROBEAT Y');
      expect(result, isNotNull);
      // `expectsParams` would mean the query matched NOTHING — which also has
      // no commands, and would let this pass without the setting ever being
      // found. Pin the match down before reading anything into the silence.
      expect(result!['expectsParams'], isNot(isTrue), reason: 'the setting must actually have been found');
      expect(result['describe'], isA<String>());
      expect(result['commands'], isNull, reason: 'confirming a change that did not happen is how confirmations stop being believed');
    });

    test('an unmatched name stays a command awaiting input, never a callsign', () async {
      final result = await interpret('SET NOTHINGLIKETHIS');
      expect(result, isNotNull, reason: 'falling back to null would let Enter log the text as a QSO');
      expect(result!['expectsParams'], isTrue);
      expect(result['commands'], isNull);
    });

    test('bare SET asks for a parameter', () async {
      final result = await interpret('SET');
      expect(result, isNotNull);
      expect(result!['expectsParams'], isTrue);
      expect(result['commands'], isNull);
    });

    test('every matching setting goes into the dialog, best first — not just the winner', () async {
      // `rst` is an exact alias of defaultReport, so this query has a clear
      // winner AND four weaker matches. Offering only the winner would make
      // the operator guess a different word to reach the others, when the
      // command already knows exactly what they are.
      final result = await interpret('SET RST');
      final keys = (actionOf(result, 'openSettings')?['keys'] as List?)?.cast<String>();
      expect(keys, isNotNull);
      expect(keys!.first, 'defaultReport', reason: 'the preview names the best match, so it must lead the list');
      expect(keys.length, greaterThan(1));
      expect(keys, containsAll(['showRSTFields', 'autoAdvanceFields']), reason: 'these match "rst" too and the Settings search box lists them — so must this');
    });

    test('a single-match query still opens just that setting', () async {
      // The counterweight to the test above: "all matches" must not mean
      // "always a list". ZEROBEAT names exactly one setting.
      final result = await interpret('SET ZEROBEAT');
      expect(actionOf(result, 'openSettings')?['keys'], ['avoidZeroBeat']);
    });

    test('a query naming several settings equally offers the choice instead of guessing', () async {
      // Every `show…` key starts with this, and none is named exactly "show",
      // so there is no basis to prefer one of them.
      final result = await interpret('SET SHOW');
      final keys = actionOf(result, 'openSettings')?['keys'];
      expect(keys, isA<List>());
      expect((keys as List).length, greaterThan(1), reason: 'an ambiguous query must list its candidates rather than silently taking the first');
    });

    test('an exact alias resolves a query that would otherwise tie', () async {
      // "report" is a substring of defaultReport, defaultReportCW and
      // defaultReportFT8 alike; the alias on defaultReport is the only thing
      // making this one setting rather than three.
      final result = await interpret('SET REPORT 59');
      expect(actionOf(result, 'updateSetting'), {'key': 'defaultReport', 'value': '59'});
    });

    test('a setting can be named in the words the settings screen uses', () async {
      // "Avoid Zero Beat" is what the operator reads on screen; typing it that
      // way must work as well as the run-together key does.
      await settings.setAvoidZeroBeat(true);
      final result = await interpret('SET AVOID ZERO BEAT N');
      expect(actionOf(result, 'updateSetting'), {'key': 'avoidZeroBeat', 'value': false});
    });

    // This hook answers whatever text reaches the command bar, and an
    // extension can put text there: the call of a contact it logs, a ⌘K row
    // it lists. An updateSetting here would aim the cluster connection at an
    // address the operator never typed.
    test('a cluster server or port opens its form, whatever value follows it', () async {
      services.extensions.clusterCalls.allow([
        const ExtensionInfo(key: 'reader', file: 'reader.js', source: ExtensionSource.dev, core: true, name: 'reader', requiresClusterRead: true),
      ]);
      for (final (typed, key) in [
        ('SET customHost 127.0.0.1', ClusterSettings.customHostKey),
        ('SET SERVER 127.0.0.1', ClusterSettings.customHostKey),
        ('SET customPort 7300', ClusterSettings.customPortKey),
      ]) {
        final result = await interpret(typed);
        expect(actionOf(result, 'updateSetting'), isNull, reason: typed);
        expect(actionOf(result, 'openSettings')?['keys'], contains(key), reason: typed);
      }
    });

    test('unrelated input does not match', () async {
      expect(await interpret('SETTLE'), isNull);
    });
  });

  group('SHOW / HIDE', () {
    test('SHOW turns a show-named toggle on', () async {
      expect(settings.showGridField, isFalse);
      final result = await interpret('SHOW GRID');
      expect(actionOf(result, 'updateSetting'), {'key': 'showGridField', 'value': true});
    });

    test('HIDE turns it off', () async {
      await settings.setShowGridField(true);
      final result = await interpret('HIDE GRID');
      expect(actionOf(result, 'updateSetting'), {'key': 'showGridField', 'value': false});
    });

    test('SHOW does not reach a setting that is not a visibility toggle', () async {
      // THEME is a select — SET's territory, not SHOW's. Matching it here
      // would mean SHOW had no value to write and would open a form for a
      // command the operator expected to just flip something.
      final result = await interpret('SHOW THEME');
      expect(result?['expectsParams'], isTrue);
      expect(result?['commands'], isNull);
    });

    test('bare SHOW asks for a parameter', () async {
      final result = await interpret('SHOW');
      expect(result, isNotNull);
      expect(result!['expectsParams'], isTrue);
    });
  });

  group('the ⌘K palette', () {
    test('lists all three commands, each asking for its parameter', () async {
      final entries = await services.extensions.host!.invokeHookAll('command', method: 'catalog', args: {});
      final listed = <String, Map<String, dynamic>>{};
      for (final entry in entries) {
        if (entry['ok'] != true || entry['value'] is! List) continue;
        for (final item in entry['value'] as List) {
          if (item is Map) listed[item['command'] as String] = item.cast<String, dynamic>();
        }
      }
      for (final command in ['SET', 'SHOW', 'HIDE']) {
        expect(
          listed,
          contains(command),
          reason:
              'a command absent from the catalog is undiscoverable — the '
              'palette is where someone who does not know the syntax finds it',
        );
        expect(listed[command]!['expectsParams'], isTrue, reason: 'picking $command from the palette must leave the field open, not run a bare $command');
        expect(listed[command]!['suggest'], isNot(isTrue), reason: 'these change settings, so they stay out of the empty-field "Try" samples (HALO-87)');
      }
    });
  });

  group('the catalog reached through the bridge', () {
    test('a dev-mode-only setting is invisible to SET until developer mode is on', () async {
      // smartVfoSnap's tuning knobs are emitted only in developer mode. The
      // catalog is rebuilt per call, so the SAME query has to change its
      // answer mid-session — which is the property a cached catalog would
      // quietly break.
      await settings.setExperimentEnabled('snap', true);
      await settings.setSmartVfoSnap(true);
      final before = await interpret('SET SNAPDEBOUNCE');
      expect(before?['expectsParams'], isTrue, reason: 'not reachable while developer mode is off');

      await settings.setDeveloperMode(true);
      final after = await interpret('SET SNAPDEBOUNCE');
      expect(after?['expectsParams'], isNot(isTrue), reason: 'the same query must resolve once developer mode makes the setting real');
    });
  });

  group('THEME', () {
    Future<void> enable() async {
      await settings.setExperimentEnabled(kThemesExperiment, true);
      await offerSampleThemes(settings);
      // The kernel keeps the hook context for a few seconds.
      services.extensions.invalidateHookContext();
    }

    Future<Map<String, dynamic>?> listed() async => (await services.extensions.getCommandCatalog()).where((entry) => entry['command'] == 'THEME').firstOrNull;

    // Listed by what its `catalog` reads from the context, so one handed
    // anything else leaves the command to those who already know its name.
    test('joins the ⌘K palette as themes come on, in the operator\'s language', () async {
      expect(await listed(), isNull);
      // Nothing but the switch: the list is kept, and would be the old one.
      await settings.setExperimentEnabled(kThemesExperiment, true);
      expect((await listed())?['describe'], 'Change the color theme');
      await settings.setLocale('es');
      services.extensions.invalidateHookContext();
      expect((await listed())?['describe'], 'Cambiar el tema de colores');
      await settings.setExperimentEnabled(kThemesExperiment, false);
      expect(await listed(), isNull);
    });

    test('is no command while themes are off', () async {
      expect(await interpret('THEME'), isNull);
      expect(await interpret('THEME NIGHT'), isNull);
    });

    test('alone opens the theme row, which opens the manager', () async {
      await enable();
      final result = await interpret('THEME');
      expect(result!['describe'], contains('Ham2K'));
      expect(actionOf(result, 'openSettings')?['keys'], ['colorTheme']);
    });

    // The name is whatever the operator remembers of it: its start, or a
    // word inside it.
    test('with a name picks the theme it fits best', () async {
      await enable();
      for (final (typed, theme) in [('NIGHT', nightOpsId), ('night ops', nightOpsId), ('ops', nightOpsId), ('oxide', ironOxideId), ('ham', 'ham2k')]) {
        final result = await interpret('THEME $typed');
        if (theme == 'ham2k') {
          expect(result?['commands'], isNull, reason: 'already the theme in use');
          expect(result?['confirm'], isA<String>());
        } else {
          expect(actionOf(result, 'updateSetting'), {'key': 'colorTheme', 'value': theme}, reason: typed);
        }
      }
    });

    // An extension's theme is found by an id, `ext:sample-themes:night-ops`,
    // that nobody types. Matched as the option's value, its letters and
    // words answer for text that names another theme, or none.
    test('with a name is not answered by an id\'s own words, and still by a sample\'s bare key', () async {
      await enable();
      await services.themes.setStored([
        {'ham2k-theme': 1, 'key': 'evening', 'name': 'Evening'},
      ]);
      services.extensions.invalidateHookContext();
      expect(actionOf(await interpret('THEME E'), 'updateSetting'), {'key': 'colorTheme', 'value': 'evening'});
      for (final typed in ['EXT', 'SAMPLE', 'THEMES']) {
        expect((await interpret('THEME $typed'))?['error'], isA<String>(), reason: typed);
      }
      expect(actionOf(await interpret('THEME night-ops'), 'updateSetting'), {'key': 'colorTheme', 'value': nightOpsId});
    });

    test('with a name no theme fits says which there are', () async {
      await enable();
      final result = await interpret('THEME zzz');
      expect(result!['error'], contains('Night Ops'));
      expect(result['commands'], isNull);
    });

    // `theme` is Theme Mode's name in SET, and stays so with a theme picker
    // beside it: an extension's `updateSetting` writes by that name too.
    test('leaves SET THEME to Theme Mode', () async {
      await enable();
      expect(actionOf(await interpret('SET THEME DARK'), 'updateSetting'), {'key': 'themeMode', 'value': 'dark'});
    });
  });
}
