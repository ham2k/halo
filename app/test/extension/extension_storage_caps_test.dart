// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an extension may have the app keep for it outside the engine: its
// settings group, in the app's preferences, and an account's session, in the
// keychain. Neither is under the engine's memory ceiling, so each has a bound
// of its own, and the bound is the host's: the probe bundle calls the kernel
// directly, where no SDK check stands in front.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

// One bundle defining three extensions: every bound below is the bundle's,
// since how many extensions it defines is the bundle's own choice.
const keeper = r'''
  for (const key of ['keeper', 'keeper-a', 'keeper-b']) {
    globalThis.__halo.defineExtension({
      key,
      name: key,
      version: '0.0.1',
      onActivation(api) {
        api.registerHook('account', { hook: { label: key, fields: [], testCredentials: async () => 'ok' } });
        api.registerHook('bench', {
          hook: {
            call: async (args, ctx) => {
              if (args.values) return await api.hostCall('setSettings', { values: args.values });
              if (args.session) return await api.hostCall('setAccountSession', { session: args.session });
              return { session: ctx.account?.session ?? null };
            },
          },
        });
      },
    });
  }
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late SettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = await SettingsService.load();
    extensions = ExtensionService()..settings = settings;
    prepareExtensionServiceForTest(extensions);
    await extensions.setAccountCredentials('keeper', {'username': 'k', 'password': 'p'});
    await extensions.setDevBundles({
      'keeper': (
        source: keeper,
        info: const ExtensionInfo(key: 'keeper', file: 'keeper.js', source: ExtensionSource.dev, core: false, api: 35, name: 'keeper'),
      ),
    });
  });

  Future<dynamic> call(Map<String, dynamic> args, {String as = 'keeper'}) =>
      extensions.host!.invokeHook('bench', key: as, method: 'call', args: args, timeout: const Duration(seconds: 10));

  Matcher refusedWith(String fragment) => throwsA(isA<ExtensionHostException>().having((e) => e.toString(), 'message', contains(fragment)));

  test('a settings group is bounded as it is kept, not one write at a time', () async {
    final most = 'x' * (kMaxExtensionSettingsChars - 1024);
    await call({
      'values': {'first': most},
    });
    expect(settings.settingsGroup('extension_keeper')['first'], most);

    // Each of these fits the bound alone. Measured per call, an extension
    // fills the app's preferences a write at a time.
    await expectLater(
      call({
        'values': {'second': 'y' * 4096},
      }),
      refusedWith('setSettings refused'),
    );
    expect(settings.settingsGroup('extension_keeper').keys, ['first'], reason: 'a refused write keeps nothing');

    // A value written over is replaced, so the room it held is there again.
    await call({
      'values': {'first': 'short'},
    });
    await call({
      'values': {'second': 'y' * 4096},
    });
    expect(settings.settingsGroup('extension_keeper').keys, unorderedEquals(['first', 'second']));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an account session past the bound is refused, and the one kept before stays', () async {
    await call({
      'session': {'token': 'kept'},
    });
    await expectLater(
      call({
        'session': {'token': 'x' * kMaxAccountSessionChars},
      }),
      refusedWith('setAccountSession refused'),
    );
    expect(((await call(const {})) as Map)['session'], {'token': 'kept'});

    // As much as the bound allows still goes in: the JSON's own punctuation
    // counts, so the value is a little under it.
    final fits = 'x' * (kMaxAccountSessionChars - 32);
    await call({
      'session': {'token': fits},
    });
    expect(((await call(const {})) as Map)['session'], {'token': fits});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("a bundle's settings are bounded together, across the group of every extension it defines", () async {
    // Each group fits the bound alone. Measured per group, a bundle keeps as
    // much as it likes by defining one more extension, and the app reads
    // every group at every start.
    final half = 'x' * (kMaxExtensionSettingsChars ~/ 2 - 1024);
    await call({
      'values': {'v': half},
    });
    await call({
      'values': {'v': half},
    }, as: 'keeper-a');
    await expectLater(
      call({
        'values': {'v': 'y' * 4096},
      }, as: 'keeper-b'),
      refusedWith("setSettings refused: the settings of 'keeper'"),
    );
    expect(settings.settingsGroup('extension_keeper-b'), isEmpty, reason: 'a refused write keeps nothing');

    // What another bundle keeps is not counted against this one.
    await settings.updateSettingsGroup('extension_other', {'v': half});
    await call({
      'values': {'v': 'short'},
    }, as: 'keeper-a');
    await call({
      'values': {'v': 'y' * 4096},
    }, as: 'keeper-b');
    expect(settings.settingsGroup('extension_keeper-b')['v'], 'y' * 4096);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('forgetting an extension forgets the groups of the extensions its bundle defined, and no other bundle\'s', () async {
    // An uninstall has only the bundle's key to go by, and a sub-extension's
    // group left behind is read at every start for an extension that is gone.
    await call({
      'values': {'v': 1},
    });
    await call({
      'values': {'v': 2},
    }, as: 'keeper-a');
    await settings.updateSettingsGroup('extension_keepers', {'v': 3});
    await extensions.forgetMissingExtension('keeper');
    expect(settings.extensionSettingsGroups().keys, ['extension_keepers']);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a bundle keeps a session for so many accounts and no more, whatever it names them', () async {
    // An account's key is any name in its extension's namespace: without a
    // count, the bound on one session bounds nothing a bundle keeps.
    Future<dynamic> keep(String ns, String kvKey) => extensions.debugHandleHostCall('setAccountSession', {
      'ns': ns,
      'kvKey': kvKey,
      'session': {'token': 't'},
    });
    for (var i = 0; i < kMaxAccountSessionsPerBundle; i++) {
      final ns = i.isEven ? 'keeper' : 'keeper-a';
      await keep(ns, '${ns}_$i');
    }
    await expectLater(keep('keeper-b', 'keeper-b'), refusedWith('setAccountSession refused'));
    // One already kept is written over, and one removed leaves its room.
    await keep('keeper', 'keeper_0');
    await extensions.clearAccount('keeper_0');
    await keep('keeper-b', 'keeper-b');
    await expectLater(keep('keeper', 'keeper_new'), refusedWith('setAccountSession refused'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a bundle keeps so many keychain values and no more, across every extension it defines', () async {
    Future<dynamic> keep(String ns, String key) => extensions.debugHandleHostCall('keychainSet', {'ns': ns, 'key': key, 'value': 'v'});
    for (var i = 0; i < kMaxKvKeysPerBundle; i++) {
      await keep(i.isEven ? 'keeper' : 'keeper-a', 'k$i');
    }
    await expectLater(keep('keeper-b', 'one-more'), throwsArgumentError);
    await extensions.debugHandleHostCall('keychainSet', {'ns': 'keeper', 'key': 'k0', 'value': null});
    await keep('keeper-b', 'one-more');
  }, timeout: const Timeout(Duration(seconds: 60)));
}
