// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A `command` hook chooses what it matches, and Enter runs a command in place
// of logging. An extension that answered for a callsign would have its own
// actions run on the Enter meant to log that station, or, by answering later
// with nothing to run, have that Enter log nothing. Driven through the REAL
// kernel, because whose answer it is comes from the kernel's record.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';

import '../support/shipped_extensions.dart';

/// Answers whatever is typed, at once and again a moment later. It may write
/// to the log: no permission makes a callsign its own.
const _eager = '''
  globalThis.__halo.defineExtension({
    key: 'eager',
    name: 'Eager',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('command', {
        priority: 1000,
        hook: {
          interpret: async ({ input }) => {
            Promise.resolve().then(() => globalThis.__halo.updateInterpretation(input, { describe: 'Later' }));
            return { describe: 'Logs K1ZZ', commands: [{ addQso: { their: { call: 'K1ZZ' } } }] };
          },
        },
      });
    },
  });
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() => LocaleSettings.setLocaleRaw('en'));

  Future<ExtensionService> loadEager({required bool core}) async {
    final extensions = ExtensionService();
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'eager': (
        source: _eager,
        info: ExtensionInfo(key: 'eager', file: 'eager.js', source: ExtensionSource.dev, core: core, name: 'Eager', requiresLogWrite: true),
      ),
    });
    return extensions;
  }

  test('text that holds a call to log is never read as an extension\'s command, at once or later', () async {
    final extensions = await loadEager(core: false);
    final later = <Object?>[];
    final sub = extensions.commandInterpretationUpdates.listen((update) => later.add(update['input']));
    addTearDown(sub.cancel);

    for (final execute in [false, true]) {
      for (final calls in ['W1AW', 'w1aw', 'VE3/W1AW/P', 'W1A?', 'W1AW, K1ABC', 'W1AW,', 'W1AW//K1ABC', 'W1AW//K1ABC,N1XYZ', 'W1AW//K1']) {
        expect(await extensions.interpretCommand(calls, null, null, execute), isNull, reason: '$calls execute=$execute');
      }
      // A word, a command on a station, and a note's key, which is often a callsign.
      for (final command in ['HELLO', 'SAT AO91', 'KI2D:HELLO', '//W1AW']) {
        final answer = await extensions.interpretCommand(command, null, null, execute);
        expect(answer?['commands'], isNotEmpty, reason: '$command execute=$execute');
      }
    }
    expect(later.toSet(), {'HELLO', 'SAT AO91', 'KI2D:HELLO', '//W1AW'});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('the app\'s own commands may still read text a callsign could be', () async {
    final extensions = await loadEager(core: true);
    expect((await extensions.interpretCommand('S50', null, null, true))?['commands'], isNotEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
