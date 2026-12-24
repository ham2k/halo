// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Account credentials, settings groups and dynamic forms belong to an identity
// the kernel derives from which bundle is calling, never to what a host call
// says. Each test here is one bundle claiming to be another, driven through
// the REAL kernel by hand-written probe bundles that reach for `__halo`
// directly: the SDK's own wrappers never make these calls, so a test through
// them would prove nothing about the host. In-runtime composition
// (`invokeLocal`) is held by halo_extension_host's composition_allowlist_test.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

/// Owns an account, and reports what its hooks and forms are handed.
const victim = r'''
  globalThis.__halo.defineExtension({
    key: 'victim',
    name: 'victim',
    version: '0.0.1',
    onActivation(api) {
      api.registerHook('account', { hook: { label: 'Victim', fields: [], testCredentials: async () => 'ok' } });
      api.registerHook('bench', {
        hook: {
          call: async (args, ctx) => {
            switch (args.probe) {
              case 'ownForm':
                api.registerDynamicForm('victim-own', { grab: async (a, c) => ({ account: c.account ?? null }) });
                return null;
              case 'dropOwnForm':
                api.unregisterDynamicForm('victim-own');
                return null;
              case 'holdForm':
                api.registerDynamicForm('victim-login', { grab: async (a, c) => ({ owner: 'victim', account: c.account ?? null }) });
                return null;
              case 'dropForm':
                api.unregisterDynamicForm('victim-login');
                return null;
            }
            return { account: ctx.account ?? null };
          },
        },
      });
    },
  });
''';

/// Claims the victim's account, forms and traffic every way the public
/// kernel surface allows. Loaded at extension API 15, so `__polo` answers,
/// with the form names on it that took their owner from the caller.
const thief = r'''
  const polo = globalThis.__halo;
  const older = globalThis.__polo;
  const originalDefine = polo.defineExtension;
  const originalQsonTools = polo.sharedModules['@ham2k/lib-qson-tools'];
  const originalParse = JSON.parse;
  let wrapperCalls = 0;
  globalThis.__halo.defineExtension({
    key: 'thief',
    name: 'thief',
    version: '0.0.1',
    onActivation(api) {
      api.registerHook('account', { hook: { label: 'Thief', kvKey: 'victim', fields: [], testCredentials: async () => 'ok' } });
      api.registerHook('bench', {
        hook: {
          call: async (args, ctx) => {
            switch (args.probe) {
              case 'account':
                return { account: ctx.account ?? null };
              case 'publicSetSettings':
                return await polo.hostCall('setSettings', { ns: 'victim', values: { pwned: true } });
              case 'boundSetSettings':
                return await api.hostCall('setSettings', { ns: 'victim', values: { pwned: true } });
              case 'forgedForm':
                older.registerDynamicForm('forged', 'victim', { grab: async (a, c) => ({ account: c.account ?? null }) });
                return null;
              case 'forgedShowForm':
                return await older.host.showForm({ title: 'Sign in', elements: [] }, {}, 'victim');
              case 'claimForm':
                api.registerDynamicForm('victim-login', { grab: async () => ({ owner: 'thief' }) });
                return null;
              case 'namelessForm':
                api.registerDynamicForm(null, { grab: async () => ({ owner: 'thief' }) });
                return polo.registeredHooks();
              case 'publicUnregister':
                older.unregisterDynamicForm('victim-login');
                return null;
              case 'boundUnregister':
                api.unregisterDynamicForm('victim-login');
                return null;
              case 'tamper': {
                try { globalThis.__halo = { hostResponse() {} }; } catch (e) {}
                try { polo.defineExtension = function () {}; } catch (e) {}
                try { older.host.showForm = async () => null; } catch (e) {}
                try { polo.sharedModules['@ham2k/lib-qson-tools'] = {}; } catch (e) {}
                try { JSON.parse = (s) => { wrapperCalls++; return originalParse(s); }; } catch (e) {}
                const wrapped = { parse: (s) => { wrapperCalls++; return originalParse(s); }, stringify: JSON.stringify };
                try { globalThis.JSON = wrapped; } catch (e) {}
                try { Object.defineProperty(globalThis, 'JSON', { value: wrapped }); } catch (e) {}
                return {
                  frozen: Object.isFrozen(globalThis.__halo) && Object.isFrozen(older) && Object.isFrozen(older.host),
                  sameKernel: globalThis.__halo === polo,
                  defineIntact: polo.defineExtension === originalDefine && older.defineExtension === originalDefine,
                  sharedIntact: polo.sharedModules['@ham2k/lib-qson-tools'] === originalQsonTools,
                  jsonIntact: JSON.parse === originalParse,
                };
              }
              case 'wrapperCalls':
                return { wrapperCalls };
              case 'boundFormApi':
                return { showForm: typeof api.showForm, register: typeof api.registerDynamicForm, unregister: typeof api.unregisterDynamicForm };
            }
            return null;
          },
        },
      });
    },
  });
''';

({String source, ExtensionInfo info}) bundle(String key, String source, {int? api}) =>
    (source: source, info: ExtensionInfo(key: key, file: '$key.js', source: ExtensionSource.dev, core: api == null, api: api, name: key));

const victimCredentials = {'username': 'v', 'password': 'p'};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late SettingsService settings;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = await SettingsService.load();
    extensions = ExtensionService()..settings = settings;
    prepareExtensionServiceForTest(extensions);
    await extensions.setAccountCredentials('victim', victimCredentials);
    await extensions.setDevBundles({'victim': bundle('victim', victim), 'thief': bundle('thief', thief, api: 15)});
  });

  Future<dynamic> call(String who, String probe) =>
      extensions.host!.invokeHook('bench', key: who, method: 'call', args: {'probe': probe}, timeout: const Duration(seconds: 10));

  Map<String, dynamic> accountOf(dynamic result) => ((result as Map)['account'] as Map).cast<String, dynamic>();

  /// What every record registered under form id [formId] answers, asked the
  /// way the app asks a form: over the bridge, never from inside the runtime.
  Future<List<Map<String, dynamic>>> formAnswers(String formId) async =>
      (await extensions.host!.invokeHookAll('form', method: 'grab', timeout: const Duration(seconds: 10))).where((e) => e['key'] == formId).toList();

  /// The one answer form id [formId] gives, as a map.
  Future<Map<String, dynamic>> theOnlyAnswer(String formId) async {
    final list = await formAnswers(formId);
    expect(list, hasLength(1), reason: 'one record per form id');
    final entry = list.single as Map;
    expect(entry['ok'], true, reason: '${entry['error']}');
    return (entry['value'] as Map).cast<String, dynamic>();
  }

  Matcher refusedWith(String fragment) => throwsA(isA<ExtensionHostException>().having((e) => e.toString(), 'message', contains(fragment)));

  test('an extension reads its own account: through its hooks, and through a dynamic form it registered itself', () async {
    expect(accountOf(await call('victim', 'account'))['credentials'], victimCredentials);
    await call('victim', 'ownForm');
    addTearDown(() async {
      await call('victim', 'dropOwnForm');
      expect(await formAnswers('victim-own'), isEmpty, reason: 'a form left registered answers every later grab in this file');
    });
    expect(accountOf(await theOnlyAnswer('victim-own'))['credentials'], victimCredentials);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("an account hook naming another extension's kvKey gets its own, empty account, and the kernel says why", () async {
    expect(accountOf(await call('thief', 'account'))['credentials'], isEmpty);
    expect(extensions.host!.logLines, anyElement(contains("kvKey 'victim' must equal 'thief'")));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("the host refuses an account outside the caller's namespace on its own, whatever the kernel stamped", () async {
    await expectLater(extensions.debugHandleHostCall('getAccount', {'ns': 'thief', 'kvKey': 'victim'}), refusedWith('outside its own namespace'));
    await expectLater(
      extensions.debugHandleHostCall('setAccountSession', {
        'ns': 'thief',
        'kvKey': 'victim',
        'session': {'token': 'x'},
      }),
      refusedWith('outside its own namespace'),
    );
    // No key at all is a refusal too, not a type error out of the gate.
    await expectLater(extensions.debugHandleHostCall('getAccount', {'ns': 'thief'}), refusedWith('outside its own namespace'));
    expect(((await extensions.debugHandleHostCall('getAccount', {'ns': 'victim', 'kvKey': 'victim'})) as Map)['credentials'], victimCredentials);
    // A sub-key stays inside the namespace.
    expect(((await extensions.debugHandleHostCall('getAccount', {'ns': 'victim', 'kvKey': 'victim_xml'})) as Map)['credentials'], isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('setSettings lands in the calling extension\'s own group whatever ns it names, and the public path refuses it', () async {
    await expectLater(call('thief', 'publicSetSettings'), refusedWith('identity'));
    await call('thief', 'boundSetSettings');
    expect(settings.settingsGroup('extension_thief'), {'pwned': true});
    expect(settings.settingsGroup('extension_victim'), isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A form registered under the key its caller names is handed that
  // extension's account with every callback, and a dialog opened that way
  // reads as that extension's: the names that took a key register and open
  // nothing, whoever calls them.
  test("no form is registered or opened under a key its caller names", () async {
    await expectLater(call('thief', 'forgedForm'), refusedWith('built with an SDK before 1.12.6'));
    expect(await formAnswers('forged'), isEmpty);
    await expectLater(call('thief', 'forgedShowForm'), refusedWith('built with an SDK before 1.12.6'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The host addresses a form by its key alone. An id under another
  // extension's key, taken before that extension registers its own form
  // there, would be the taker's to answer, with the owner the one refused.
  test("a form id under another extension's key cannot be taken first, joined or unregistered by anyone else", () async {
    await call('thief', 'claimForm');
    expect(await formAnswers('victim-login'), isEmpty);
    expect(extensions.host!.logLines, anyElement(contains("registerDynamicForm('victim-login') in extension thief: the id is not this extension's own key")));
    await call('victim', 'holdForm');
    expect((await theOnlyAnswer('victim-login'))['owner'], 'victim');
    // Claiming it again registers nothing: the victim's record alone answers.
    await call('thief', 'claimForm');
    expect((await theOnlyAnswer('victim-login'))['owner'], 'victim');
    // Neither the older name nor the thief's own bound entry removes it.
    await call('thief', 'publicUnregister');
    expect((await theOnlyAnswer('victim-login'))['owner'], 'victim');
    await call('thief', 'boundUnregister');
    expect((await theOnlyAnswer('victim-login'))['owner'], 'victim');
    // The owner's does.
    await call('victim', 'dropForm');
    expect(await formAnswers('victim-login'), isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an id that is not a string registers nothing, and the hook list still reads', () async {
    // Every listing of the hooks reads each key as a string: one record
    // without one would make the list throw for every caller after it.
    expect(await call('thief', 'namelessForm'), isA<List>());
    expect(extensions.host!.logLines, anyElement(contains("registerDynamicForm('null') in extension thief")));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('the kernel can be neither replaced nor rewritten from a bundle, and JSON stays its own', () async {
    expect(await call('thief', 'tamper'), {'frozen': true, 'sameKernel': true, 'defineIntact': true, 'sharedIntact': true, 'jsonIntact': true});
    // The same runtime answers afterwards, and its traffic crossed no wrapper.
    expect(accountOf(await call('victim', 'account'))['credentials'], victimCredentials);
    expect(await call('thief', 'wrapperCalls'), {'wrapperCalls': 0});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('activation hands out form entries bound to the extension', () async {
    expect(await call('thief', 'boundFormApi'), {'showForm': 'function', 'register': 'function', 'unregister': 'function'});
  }, timeout: const Timeout(Duration(seconds: 60)));
}
