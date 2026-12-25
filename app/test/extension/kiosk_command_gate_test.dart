// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// In kiosk mode a command runs only when its extension registered the hook
// for it (docs/design/kiosk.md). Driven through the REAL kernel, because the
// flag is the kernel's to keep and the refusal has to come BEFORE the hook
// runs: a hook does its work inside the `execute` call, so an answer turned
// away afterwards has already happened.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../support/halo_harness.dart';
import '../support/shipped_extensions.dart';

/// One hook opted in and one not. Each counts the times it was asked to do
/// its work, and says so in its next preview.
const _probe = '''
  const counting = (word, commands) => {
    let ran = 0
    return {
      interpret: async ({ input, execute, kiosk }) => {
        if (execute) ran++
        if (kiosk !== undefined) throw new Error('the host\\'s own flag reached a hook')
        return input === word ? { describe: word + ' ran ' + ran, confirm: 'done', commands } : null
      },
      catalog: async () => [{ command: word, describe: 'Does ' + word }],
    }
  }
  globalThis.__halo.defineExtension({
    key: 'probe',
    name: 'Probe',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('command', { key: 'probe', priority: 1000, hook: counting('CLOSED', []) })
      registerHook('command', { key: 'probe_open', priority: 1000, kiosk: true, hook: counting('OPEN', []) })
      registerHook('command', { key: 'probe_away', priority: 1000, kiosk: true, hook: counting('AWAY', [{ navigate: { view: 'home' } }]) })
      registerHook('command', { key: 'probe_seat', priority: 1000, kiosk: true, hook: counting('SEAT', [{ updateOperation: { multiIdentifier: '2' } }]) })
    },
  })
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleRaw('en'));

  late HaLoServices services;
  late ExtensionService extensions;
  late Operation operation;

  setUp(() async {
    extensions = ExtensionService();
    final harness = await makeHaLoServices(extensions: extensions);
    services = harness.services;
    prepareExtensionServiceForTest(extensions);
    const info = ExtensionInfo(key: 'probe', file: 'probe.js', source: ExtensionSource.dev, core: true, name: 'Probe', requiresSettingsWrite: true);
    await extensions.setDevBundles({'probe': (source: _probe, info: info)});
    operation = await services.operations.create(stationCall: 'W1AW');
  });

  Future<Map<String, dynamic>?> interpret(String input, {bool execute = false}) => extensions.interpretCommand(input, null, null, execute);

  test('a command that did not opt in is refused, and its hook is never asked to do its work', () async {
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: true);
    for (final execute in [false, true]) {
      final result = await interpret('CLOSED', execute: execute);
      expect(result, {'error': t.kiosk.commandNotAvailable}, reason: 'execute=$execute');
    }
    await services.kiosk.end();
    expect((await interpret('CLOSED'))?['describe'], 'CLOSED ran 0');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a command that opted in runs', () async {
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: true);
    expect((await interpret('OPEN', execute: true))?['describe'], 'OPEN ran 1');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('no command leaves the operation or takes another seat in it, opted in or not', () async {
    expect((await interpret('AWAY'))?['commands'], hasLength(1), reason: 'the probe has to answer it out of kiosk mode');
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: true);
    for (final word in ['AWAY', 'SEAT']) {
      expect((await interpret(word, execute: true))?['error'], t.kiosk.commandNotAvailable, reason: word);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  Future<Set<String>> listed() async => {for (final entry in await extensions.getCommandCatalog()) entry['command'] as String};

  // A viewer looks: opted in for a stranger's hands is not opted in for one
  // who may not log, tune the radio or spot. Turned away after its hook ran,
  // the spot would be out already.
  test('a kiosk to look at runs FIND and THEME alone, and never asks another to do its work', () async {
    await services.settings.setExperimentEnabled('themes', true);
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: false);
    final context = {...operation.data, 'uuid': operation.uuid};
    for (final input in ['OPEN', '20M', '14250', 'SPOT', 'OPER KI2D', 'NOTE hello']) {
      final result = await extensions.interpretCommand(input, context, null, true);
      expect(result, {'error': t.kiosk.commandNotAvailable}, reason: input);
    }
    expect((await extensions.interpretCommand('FIND W1AW', context, null, true))?['commands'], isNotEmpty);
    final theme = await extensions.interpretCommand('THEME HAM2K', context, null, true);
    expect(theme?['describe'], contains('Ham2K'), reason: '$theme');
    expect(await listed(), {'FIND', 'THEME'});

    // The list is kept, and a Logger kiosk's is another.
    await services.kiosk.end();
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: true);
    expect(await listed(), containsAll(['OPEN', '20M', 'FIND']));
    expect((await interpret('OPEN'))?['describe'], 'OPEN ran 0');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('the palette lists only what a kiosk runs, and everything again after it', () async {
    expect(await listed(), containsAll(['CLOSED', 'OPEN', 'SET', 'SOLAR']));
    await services.kiosk.start(pin: '1234', operationUuid: operation.uuid, canLog: true);
    final inKiosk = await listed();
    expect(inKiosk, containsAll(['OPEN', '20M', 'NOTE', 'SPOT']));
    expect(inKiosk.intersection({'CLOSED', 'SET', 'SOLAR', 'WEATHER', 'CLUSTER'}), isEmpty);
    await services.kiosk.end();
    expect(await listed(), contains('CLOSED'));
  }, timeout: const Timeout(Duration(seconds: 60)));
}
