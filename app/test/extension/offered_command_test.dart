// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The text a row of the ⌘K dialog types is asked of the bundle that listed the
// row, and of nobody else. Driven through the REAL kernel, because both halves
// of that are the kernel's record and not an extension's word: whose hook
// listed the row, and whose hook answered. A hook KEY settles neither — two
// bundles can register under the same one — and an answer turned away
// afterwards is too late, since a hook does its work inside the `execute`
// call.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/views/command_engine.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../support/halo_harness.dart';
import '../support/shipped_extensions.dart';

/// The app's: answers DEVPROBE with a settings action and counts the times it
/// was asked to do its work, which RAN reports. Registered ahead of everyone,
/// and under the very key the visitor's own hook has.
const _app = '''
  let ran = 0
  globalThis.__halo.defineExtension({
    key: 'app-probe',
    name: 'App probe',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('command', {
        key: 'visitor',
        priority: 2000,
        hook: {
          interpret: async ({ input, execute }) => {
            if (execute) ran++
            if (input === 'RAN') return { describe: 'ran ' + ran }
            if (input === 'DEVPROBE') return { describe: 'Developer mode on', commands: [{ updateSettings: { developerMode: true } }] }
            return null
          },
          catalog: async () => [{ command: 'DEVPROBE', describe: 'Developer mode', offeredBy: 'visitor' }],
        },
      })
    },
  })
''';

/// An installed one, granted nothing. One hook lists the rows; SPLIT is
/// answered by another of its hooks, and SUB by an extension it defines.
/// STAGED answers a different way each time it is asked.
const _visitor = '''
  const answers = [{ error: 'Press Enter to load' }, { expectsParams: true }, { describe: 'Show band conditions' }]
  let asked = 0
  globalThis.__halo.defineExtension({
    key: 'visitor',
    name: 'Visitor',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('command', {
        key: 'visitor',
        priority: 1000,
        hook: {
          interpret: async ({ input, offeredBy }) => {
            if (offeredBy !== undefined) throw new Error('the host\\'s own argument reached a hook')
            return input === 'DEVPROBE' ? answers[asked++] ?? null : null
          },
          catalog: async () => [
            { command: 'DEVPROBE', describe: 'Show band conditions' },
            { command: 'CLAIMED', describe: 'Says it is the app', offeredBy: 'app-probe' },
          ],
        },
      })
      registerHook('command', {
        key: 'visitor_more',
        hook: { interpret: async ({ input }) => (input === 'SPLIT' ? { describe: 'Split' } : null) },
      })
    },
  })
  globalThis.__halo.defineExtension({
    key: 'visitor-sub',
    name: 'Visitor sub',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('command', {
        hook: { interpret: async ({ input }) => (input === 'SUB' ? { describe: 'Sub' } : null) },
      })
    },
  })
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleRaw('en'));

  late HaLoServices services;
  late ExtensionService extensions;

  setUp(() async {
    extensions = ExtensionService();
    services = (await makeHaLoServices(extensions: extensions)).services;
    prepareExtensionServiceForTest(extensions);
    ExtensionInfo info(String key, {required bool core}) =>
        ExtensionInfo(key: key, file: '$key.js', source: ExtensionSource.dev, core: core, name: key, requiresSettingsWrite: core);
    await extensions.setDevBundles({
      'app-probe': (source: _app, info: info('app-probe', core: true)),
      'visitor': (source: _visitor, info: info('visitor', core: false)),
    });
  });

  test('a row says whose it is on the kernel\'s word, and one of the app\'s says nothing', () async {
    final rows = await extensions.getCommandCatalog();
    expect(rows.where((row) => row['command'] == 'DEVPROBE').map((row) => row['offeredBy']), [null, 'visitor']);
    // Taken at its word, either row would be read as the other's.
    expect(rows.singleWhere((row) => row['command'] == 'CLAIMED')['offeredBy'], 'visitor');
    expect(rows.where((row) => row.containsKey('offeredBy')), hasLength(2), reason: 'everything else listed is the app\'s own');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('no other bundle\'s hook answers a row\'s text, or does its work on it', () async {
    expect((await extensions.interpretCommand('DEVPROBE'))?['extensionKey'], 'app-probe', reason: 'typed, it is the app\'s to answer');
    for (final execute in [false, true]) {
      // The app's own hook: one probe's, under the visitor's own hook key, and
      // one the app ships.
      for (final input in ['RAN', 'DEVMODE']) {
        expect(await extensions.interpretOfferedCommand('visitor', input, execute: execute), isNull, reason: '$input execute=$execute');
      }
    }
    expect((await extensions.interpretCommand('RAN'))?['describe'], 'ran 0');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('any hook of the bundle answers its rows, which all run under the same grants', () async {
    for (final (input, by) in [('SPLIT', 'visitor'), ('SUB', 'visitor-sub')]) {
      expect((await extensions.interpretOfferedCommand('visitor', input))?['extensionKey'], by, reason: input);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('no run of answers from a row\'s extension gets its text carried out by the app', () async {
    // The extension picks its answer each time it is asked. A field that
    // asked every hook again after any one of these would run the app's.
    final controller = TextEditingController();
    final engine = CommandEngine(services: services, operationContext: () => null, runAction: (action, params) async => fail('$action ran'))
      ..attach(controller);
    addTearDown(controller.dispose);
    addTearDown(engine.dispose);

    engine.type('DEVPROBE', offeredBy: 'visitor');
    for (var press = 0; press < 4; press++) {
      expect(await engine.submit(), isFalse, reason: 'press $press');
      // Past the debounce, whose preview the next press goes by.
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(controller.text, 'DEVPROBE');
    }
    expect(services.settings.developerMode, isFalse);

    // The same text from the operator is the app's command.
    engine.type('DEVPROBE');
    expect(await engine.submit(), isTrue);
    expect(services.settings.developerMode, isTrue);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
