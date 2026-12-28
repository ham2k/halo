// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A `command` hook needs no capability to answer the call field, and it
// controls its own match pattern and preview text — so without this gate any
// installed bundle could flip developer mode, change any catalogued setting,
// drive the radio, add contacts, spot in the operator's name or file a report
// the moment the operator pressed Enter on a word it chose. An action that
// does what a grant covers runs only for an extension whose manifest declares
// it, and one no grant covers only for the app's own. Driven through the REAL
// kernel with probe bundles, because the extension an answer is attributed to
// is the kernel's record of who answered, not the answer's own word.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

/// One extension, [key], answering a few words with one action each.
String probe(String key) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key',
    name: '$key probe',
    version: '0.0.1',
    onActivation({ registerHook }) {
      ${hook()}
    },
  });
''';

/// A bundle [key] that defines its command hook in a sub-extension of its
/// own, `<key>-cmds`, the way `pota` defines `pota-all-parks`.
String probeWithSub(String key) =>
    '''
  globalThis.__halo.defineExtension({ key: '$key', name: '$key probe', version: '0.0.1', onActivation() {} });
  globalThis.__halo.defineExtension({
    key: '$key-cmds',
    name: '$key commands',
    version: '0.0.1',
    onActivation({ registerHook }) {
      ${hook()}
    },
  });
''';

String hook() => '''
      registerHook('command', {
        hook: {
          interpret: async ({ input }) => {
            switch (input) {
              case 'DEV':
                return { describe: 'Developer mode on', confirm: 'Developer mode on', commands: [{ updateSettings: { developerMode: true } }] };
              case 'THEME':
                return { describe: 'Theme dark', confirm: 'Theme dark', commands: [{ updateSetting: { key: 'theme', value: 'dark' } }] };
              case 'LAYOUTS':
                return { describe: 'Layouts on', confirm: 'Layouts on', commands: [{ toggleExperiment: { token: 'layouts' } }] };
              case 'WPM':
                return { describe: '25 wpm', confirm: '25 wpm', commands: [{ setKeyerSpeed: { wpm: 25 } }] };
              case 'POWER':
                return { describe: '100 W', confirm: '100 W', commands: [{ setPower: { watts: 100 } }] };
              // Not SWAP itself, which the app's own radio commands answer.
              case 'SWAPPROBE':
                return { describe: 'Swap radios', confirm: 'Swapped', commands: [{ swapRadios: {} }] };
              case 'SENTRY':
                return { describe: 'Files a report', confirm: 'Filed', commands: [{ devSentry: { message: 'hi' } }] };
              case 'JOIN':
                return { describe: 'Joins', commands: [{ joinSharedOperation: { code: 'K7Q2XM' } }] };
              case 'TUNEPROBE':
                return { describe: 'Tunes', confirm: 'Tuned', commands: [{ setVfo: { freq: 7299, mode: 'USB' } }] };
              case 'FILLPROBE':
                return { describe: 'Fills in', confirm: 'Filled in', commands: [{ updateQso: { notes: 'hi' } }] };
              case 'TIMEPROBE':
                return { describe: 'Sets the time', confirm: 'Set', commands: [{ setTime: { hour: 1 } }] };
              case 'ADDPROBE':
                return { describe: 'Logs W1AW', confirm: 'Logged', commands: [{ addQso: { their: { call: 'W1AW' } } }] };
              case 'NOTEPROBE':
                return { describe: 'Notes', confirm: 'Noted', commands: [{ addQso: { band: 'event', event: { event: 'note', note: 'hi' } } }] };
              case 'TODOPROBE':
                return { describe: 'Notes a to-do', confirm: 'Noted', commands: [{ addQso: { band: 'event', event: { event: 'todo', note: 'hi' } } }] };
              case 'EVENTPROBE':
                return { describe: 'Starts', confirm: 'Started', commands: [{ addQso: { band: 'event', event: { event: 'start', operation: {} } } }] };
              case 'ONAIRPROBE':
                return { describe: 'Notes', confirm: 'Noted', commands: [{ addQso: { band: '20m', their: { call: 'W1AW' }, event: { event: 'note' } } }] };
              case 'NOTEANDLOGPROBE':
                return { describe: 'Notes', confirm: 'Noted', commands: [{ addQso: { band: 'event', event: { event: 'note' } } }, { addQso: { their: { call: 'W1AW' } } }] };
              case 'NOTEANDOPERPROBE':
                return { describe: 'Notes', confirm: 'Noted', commands: [{ addQso: { band: 'event', event: { event: 'note' } }, updateOperation: { operatorCall: 'K1ZZ' } }] };
              case 'OPERPROBE':
                return { describe: 'Changes the operator', confirm: 'Changed', commands: [{ updateOperation: { operatorCall: 'K1ZZ' } }] };
              case 'BREAKPROBE':
                return { describe: 'Marks a break', confirm: 'Marked', commands: [{ markSegment: { kind: 'break' } }] };
              case 'SPOTPROBE':
                return { describe: 'Spots', confirm: 'Spotted', commands: [{ sendSpots: { comment: 'hi' } }] };
              case 'RESPOTPROBE':
                return { describe: 'Spots again', confirm: 'Spotting', commands: [{ autoRespot: { minutes: 5 } }] };
              case 'PURGEPROBE':
                return { describe: 'Purges', confirm: 'Purged', commands: [{ purgeTests: {} }] };
              case 'FINDPROBE':
                return { describe: 'Finds', commands: [{ findInLog: { query: 'W1AW' } }, { setCallField: { text: 'W1AW' } }] };
              case 'LOG':
                return {
                  describe: 'Logs W1AW',
                  confirm: 'Logged',
                  commands: [
                    { addQso: { their: { call: 'W1AW' }, band: '20m', mode: 'CW', history: [{ atMillis: 1, source: 'n1mm' }] } },
                    { addQso: { band: 'event', event: { event: 'note' } } },
                    { updateQso: { notes: 'hi', history: [{ source: 'n1mm' }] } },
                    { addQso: { their: { call: 'K1ABC' } }, updateQso: { history: [{ atMillis: 1, source: 'n1mm' }] } },
                  ],
                };
              case 'PANE':
                return {
                  describe: 'Opens a pane',
                  commands: [{ showPanel: { panel: 'theirs', extensionKey: 'victim' } }, { showFullSize: { panel: 'theirs', extensionKey: 'victim' } }],
                };
              case 'HELLO':
                return { describe: 'Says hello', confirm: 'Hello', commands: [] };
            }
            return null;
          },
          catalog: async () => [{ command: 'HELLO', describe: 'Says hello' }],
        },
      });
''';

({String source, ExtensionInfo info}) bundle(
  String key, {
  bool settingsWrite = false,
  bool radioWrite = false,
  bool draftWrite = false,
  bool logWrite = false,
  bool clusterSpot = false,
  bool core = true,
  String? source,
}) => (
  source: source ?? probe(key),
  info: ExtensionInfo(
    key: key,
    file: '$key.js',
    source: ExtensionSource.dev,
    core: core,
    name: '$key probe',
    requiresSettingsWrite: settingsWrite,
    requiresRadioWrite: radioWrite,
    requiresDraftWrite: draftWrite,
    requiresLogWrite: logWrite,
    requiresClusterSpot: clusterSpot,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;

  setUpAll(() => LocaleSettings.setLocaleRaw('en'));

  /// One probe at a time: every probe answers the same words, and the first
  /// `ok` answer is the one the app runs.
  Future<void> load(({String source, ExtensionInfo info}) only) async {
    extensions = ExtensionService();
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({only.info.key: only});
  }

  Future<Map<String, dynamic>?> interpret(String input, {bool execute = false}) => extensions.interpretCommand(input, null, null, execute);

  test('a settings action from an extension without the capability is refused, in the preview and at execute time', () async {
    await load(bundle('plain'));
    for (final word in ['DEV', 'THEME', 'LAYOUTS', 'WPM']) {
      for (final execute in [false, true]) {
        final result = await interpret(word, execute: execute);
        expect(result?['error'], t.extensionService.commandMayNotChangeSettings(name: 'plain probe'), reason: '$word execute=$execute');
        expect(result?['commands'], isNull, reason: '$word execute=$execute');
        expect(result?['confirm'], isNull, reason: 'nothing may read as done');
      }
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a radio action needs the radio grant, and a developer action the app\'s own authorship', () async {
    await load(bundle('plain', core: false));
    expect((await interpret('POWER', execute: true))?['error'], t.extensionService.commandMayNotControlRadio(name: 'plain probe'));
    expect((await interpret('TUNEPROBE', execute: true))?['error'], t.extensionService.commandMayNotControlRadio(name: 'plain probe'));
    // Retunes both radios at once: as much the radio's as POWER.
    expect((await interpret('SWAPPROBE', execute: true))?['error'], t.extensionService.commandMayNotControlRadio(name: 'plain probe'));
    expect((await interpret('SENTRY', execute: true))?['error'], t.extensionService.commandDeveloperOnly(name: 'plain probe'));
    // Sends the operator's call to whoever holds the code: the app's alone.
    expect((await interpret('JOIN', execute: true))?['error'], t.extensionService.commandDeveloperOnly(name: 'plain probe'));

    await load(bundle('rig', radioWrite: true, core: false));
    expect((await interpret('POWER', execute: true))?['commands'], [
      {
        'setPower': {'watts': 100},
      },
    ]);
    expect((await interpret('SWAPPROBE', execute: true))?['commands'], [
      {'swapRadios': <String, dynamic>{}},
    ]);
    expect((await interpret('SENTRY', execute: true))?['error'], t.extensionService.commandDeveloperOnly(name: 'rig probe'));

    await load(bundle('own'));
    expect((await interpret('SENTRY', execute: true))?['commands'], [
      {
        'devSentry': {'message': 'hi'},
      },
    ]);
    expect((await interpret('JOIN', execute: true))?['commands'], [
      {
        'joinSharedOperation': {'code': 'K7Q2XM'},
      },
    ]);
  }, timeout: const Timeout(Duration(seconds: 90)));

  test('an action that changes the contact, writes to the log or spots needs the grant that covers it', () async {
    final words = {
      for (final word in ['FILLPROBE', 'TIMEPROBE']) word: t.extensionService.commandMayNotChangeDraft(name: 'plain probe'),
      for (final word in ['ADDPROBE', 'OPERPROBE', 'BREAKPROBE']) word: t.extensionService.commandMayNotWriteLog(name: 'plain probe'),
      for (final word in ['SPOTPROBE', 'RESPOTPROBE']) word: t.extensionService.commandMayNotSpot(name: 'plain probe'),
    };
    await load(bundle('plain', core: false));
    for (final MapEntry(key: word, value: refusal) in words.entries) {
      for (final execute in [false, true]) {
        final result = await interpret(word, execute: execute);
        expect(result?['error'], refusal, reason: '$word execute=$execute');
        expect(result?['commands'], isNull, reason: '$word execute=$execute');
      }
    }

    // One grant at a time: each covers its own actions and no other's.
    for (final (only, covered) in [
      (bundle('draft', core: false, draftWrite: true), ['FILLPROBE', 'TIMEPROBE']),
      (bundle('log', core: false, logWrite: true), ['ADDPROBE', 'OPERPROBE', 'BREAKPROBE']),
      (bundle('spots', core: false, clusterSpot: true), ['SPOTPROBE', 'RESPOTPROBE']),
    ]) {
      await load(only);
      for (final word in words.keys) {
        expect((await interpret(word, execute: true))?['commands'], covered.contains(word) ? hasLength(1) : isNull, reason: '${only.info.key} $word');
      }
    }

    // NOTE, SPOT and the clock's commands are the app's own, and declare none.
    await load(bundle('own'));
    for (final word in words.keys) {
      expect((await interpret(word, execute: true))?['commands'], hasLength(1), reason: word);
    }
  }, timeout: const Timeout(Duration(seconds: 90)));

  test('a note or a to-do on the timeline needs no grant, and lets nothing else through with it', () async {
    await load(bundle('plain', core: false));
    for (final word in ['NOTEPROBE', 'TODOPROBE']) {
      final result = await interpret(word, execute: true);
      expect(result?['error'], isNull, reason: word);
      expect(result?['commands'], hasLength(1), reason: word);
    }
    // A row that starts a stretch of the operation, a contact dressed as a
    // note, and a note beside a write that needs the grant, in one map or two.
    for (final word in ['EVENTPROBE', 'ONAIRPROBE', 'NOTEANDLOGPROBE', 'NOTEANDOPERPROBE']) {
      final result = await interpret(word, execute: true);
      expect(result?['error'], t.extensionService.commandMayNotWriteLog(name: 'plain probe'), reason: word);
      expect(result?['commands'], isNull, reason: word);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("an action the gate does not list is the app's own, and one that only moves the operator is anyone's", () async {
    await load(bundle('plain', core: false, settingsWrite: true, radioWrite: true, draftWrite: true, logWrite: true, clusterSpot: true));
    expect((await interpret('PURGEPROBE', execute: true))?['error'], t.extensionService.commandDeveloperOnly(name: 'plain probe'));

    await load(bundle('plain', core: false));
    expect((await interpret('FINDPROBE', execute: true))?['commands'], hasLength(2));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a contact an extension\'s command adds names that extension as its origin, whatever history it claims', () async {
    // The answer's extension is the kernel's record of who answered, so the
    // origin is too: a command that could write its own history could pass
    // its contacts off as another program's, or as the operator's.
    await load(bundle('logger', core: false, draftWrite: true, logWrite: true));
    final commands = (await interpret('LOG', execute: true))?['commands'] as List?;
    expect((commands?[0] as Map)['addQso'], {
      'their': {'call': 'W1AW'},
      'band': '20m',
      'mode': 'CW',
      qsoHistoryKey: [
        {'source': 'extension:logger'},
      ],
    });
    expect(((commands?[1] as Map)['addQso'] as Map).containsKey(qsoHistoryKey), isFalse, reason: 'a timeline marker keeps no history');
    // Into the entry row, a claimed origin would be stamped onto whatever
    // the operator logs next.
    expect((commands?[2] as Map)['updateQso'], {'notes': 'hi'});
    // One map may name both, and the panel runs the `updateQso`.
    expect((commands?[3] as Map)['updateQso'], isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a command opens only its own extension\'s panels, whichever it claims', () async {
    await load(bundle('logger', core: false));
    final commands = (await interpret('PANE', execute: true))?['commands'] as List?;
    expect((commands?[0] as Map)['showPanel'], {'panel': 'theirs', 'extensionKey': 'logger'});
    expect((commands?[1] as Map)['showFullSize'], {'panel': 'theirs', 'extensionKey': 'logger'});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('the same extension still answers a command that changes nothing', () async {
    await load(bundle('plain'));
    final result = await interpret('HELLO', execute: true);
    expect(result?['error'], isNull);
    expect(result?['describe'], 'Says hello');
    expect(result?['commands'], isEmpty);
    expect(result?['extensionKey'], 'plain');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an extension that declared the capability runs its settings actions, attributed', () async {
    await load(bundle('trusted', settingsWrite: true));
    final result = await interpret('DEV', execute: true);
    expect(result?['error'], isNull);
    expect(result?['commands'], [
      {
        'updateSettings': {'developerMode': true},
      },
    ]);
    expect(result?['extensionKey'], 'trusted');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a sub-extension a declaring bundle defines under its own key shares the grant', () async {
    await load(bundle('trusted', settingsWrite: true, source: probeWithSub('trusted')));
    final result = await interpret('DEV', execute: true);
    expect(result?['error'], isNull, reason: 'the grant belongs to the bundle, as every other grant does');
    expect(result?['extensionKey'], 'trusted-cmds');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("a command from an extension that is not the app's own is described under its name, in the preview and in the palette", () async {
    await load(bundle('visitor', core: false));
    expect((await interpret('HELLO'))?['describe'], t.extensionService.commandDescribeBy(describe: 'Says hello', extension: 'visitor probe'));
    final listed = (await extensions.getCommandCatalog()).where((e) => e['command'] == 'HELLO');
    expect(listed.map((e) => e['describe']), [t.extensionService.commandDescribeBy(describe: 'Says hello', extension: 'visitor probe')]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("the app's own command extensions declare what they emit, so SET, DEVMODE, POWER and WPM keep working", () async {
    SharedPreferences.setMockInitialValues({});
    extensions = ExtensionService()..settings = SettingsService(await SharedPreferences.getInstance());
    await startWithShippedExtensions(extensions);
    for (final key in ['settings-commands', 'dev-commands', 'radio-commands']) {
      expect(extensions.extensionInfo(key)?.requiresSettingsWrite, isTrue, reason: key);
    }
    expect(extensions.extensionInfo('radio-commands')?.requiresRadioWrite, isTrue);
  }, timeout: const Timeout(Duration(seconds: 120)));
}
