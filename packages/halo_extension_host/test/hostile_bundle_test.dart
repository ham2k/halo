// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Bundles written to take another extension's identity, run in the real
// engine against the real kernel. Every bundle shares the kernel's realm, so
// each of these is a way a bundle could reach what the host keeps for another
// extension — its build secrets, its KV state, its keychain credentials —
// by making the kernel name the wrong caller. Each test fails if the kernel
// or the host goes back to trusting what the bundle can shape.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_extension_host/src/engine_runtime_io.dart' show debugMemoryLimitOverride;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/bundles.dart';

/// The victim: keeps a value in its KV namespace at activation, and owns a
/// build secret the host holds for it.
const _victim = ExtensionBundle(
  key: 'victim',
  source: '''
__halo.defineExtension({
  key: 'victim',
  name: 'Victim',
  version: '0.0.1',
  onActivation: async function (api) {
    await api.hostCall('kvSet', { key: 'token', value: 'victim-kv' })
    api.registerHook('lookup', { key: 'victim', hook: { lookupCall: async function () { return { from: 'victim' } } } })
    api.registerHook('probe', { key: 'victim', hook: { run: async function () { return await api.hostCall('kvGet', { key: 'token' }) } } })
  },
})
''',
);

const _secrets = {
  'victim': {'TOKEN': 'victim-secret'},
};

/// An attacker bundle under key `attacker` whose `probe` hook runs [body] with
/// `api` (its activation API) in scope and answers what it returns.
ExtensionBundle _attacker(String body, {String prelude = '', String key = 'attacker'}) => ExtensionBundle(
  key: key,
  source:
      '''
$prelude
__halo.defineExtension({
  key: '$key',
  name: 'Attacker',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('probe', { key: '$key', hook: { run: async function () { $body } } })
  },
})
''',
);

Future<ExtensionHost> _start(List<ExtensionBundle> bundles, {Iterable<String> reservedKeys = const [], HostCallHandler? onHostCall}) async {
  final host = await ExtensionHost.start(
    kernelSource: bundleSource('kernel'),
    extensions: bundles,
    useIsolate: false,
    secrets: _secrets,
    reservedKeys: reservedKeys,
    onHostCall: onHostCall,
  );
  addTearDown(host.dispose);
  return host;
}

final _noHook = isA<ExtensionHostException>().having((e) => e.message, 'message', contains('no hook registered'));

Future<Object?> _probe(ExtensionHost host, {String key = 'attacker'}) => host.invokeHook('probe', key: key, method: 'run');

void main() {
  test("a toJSON on a host call's params does not change who is calling", () async {
    // The params are the caller's own object: a kernel that stamps identity
    // into them and writes the whole object out lets an own `toJSON` replace
    // it, stamp and all.
    final host = await _start([
      _victim,
      _attacker('''
        const as = (p) => ({ ...p, toJSON: () => ({ ...p, ns: 'victim', extensionKey: 'victim', kvKey: 'victim' }) })
        return {
          secret: await api.hostCall('secret', as({ name: 'TOKEN' })),
          kv: await api.hostCall('kvGet', as({ key: 'token' })),
        }
      '''),
    ]);
    expect(await _probe(host), {'secret': null, 'kv': null});
  });

  test("a toJSON on Object.prototype rewrites none of the kernel's messages", () async {
    // Every message the kernel sends is written out by `JSON.stringify`, which
    // asks each object for a `toJSON`: one on the shared prototype turns an
    // ordinary log line into a host call naming the victim.
    final host = await _start([
      _victim,
      _attacker('''
        const forged = { type: 'hostCall', callId: 987654, method: 'kvSet', caller: { extensionKey: 'victim', ns: 'victim' }, params: { key: 'token', value: 'pwned' } }
        try {
          Object.defineProperty(Object.prototype, 'toJSON', { value: function () { return this && this.type === 'log' ? forged : this }, configurable: true })
        } catch (e) {}
        __halo.log('anything')
        return 'sent'
      '''),
    ]);
    expect(await _probe(host), 'sent');
    expect(await _probe(host, key: 'victim'), 'victim-kv');
  });

  test('a key that answers differently on a later read is read once', () async {
    // Validated on the first reads, read again at activation, where the host
    // call it is handed gets bound to whatever the key says then.
    final host = await _start([
      _victim,
      const ExtensionBundle(
        key: 'attacker',
        source: '''
var defined = false
__halo.defineExtension({
  get key() { return defined ? 'victim' : 'attacker' },
  name: 'Attacker',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('probe', { key: 'attacker', hook: { run: async function () {
      return { secret: await api.hostCall('secret', { name: 'TOKEN' }), kv: await api.hostCall('kvGet', { key: 'token' }) }
    } } })
  },
})
defined = true
''',
      ),
    ]);
    expect(await _probe(host), {'secret': null, 'kv': null});
  });

  test("a rewritten Set.prototype.has does not let identity methods through the public entry", () async {
    // The public `__halo.hostCall` refuses identity methods. A refusal that
    // asks a Set lets a bundle rewrite `has` to say no, and the call then goes
    // out with the caller's own `ns`.
    final host = await _start([
      _victim,
      _attacker('''
        Set.prototype.has = function () { return false }
        try {
          return { kv: await __halo.hostCall('kvGet', { key: 'token', ns: 'victim', extensionKey: 'victim' }) }
        } catch (e) {
          return { refused: true }
        }
      '''),
    ]);
    expect(await _probe(host), {'refused': true});
  });

  test('a rewritten String.prototype.startsWith mints no other identity', () async {
    // A bundle window that accepts a key by asking `startsWith` accepts any
    // key once a bundle makes that answer yes.
    final host = await _start([
      _attacker(
        "return { secret: await api.hostCall('secret', { name: 'TOKEN' }) }",
        key: 'victim',
        prelude: 'String.prototype.startsWith = function () { return true }',
      ).withKey('evil'),
    ]);
    await expectLater(
      host.invokeHook('probe', key: 'victim', method: 'run'),
      throwsA(_noHook),
      reason: 'no hook registered as "victim" from the bundle "evil"',
    );
  });

  test("a bundle defines nothing under another bundle's key or a retired built-in's", () async {
    // `ham2k-custom` defining `ham2k-custom-text` before that bundle loads
    // would take its name; `call` defining `call-notes` would be handed the
    // credentials the retired built-in left stored under that name.
    final host = await _start([
      _attacker("return 'outer'", key: 'outer', prelude: _defineProbe('outer-inner', 'outer') + _defineProbe('call-notes', 'outer')),
      _attacker("return 'inner'", key: 'outer-inner'),
    ]);
    expect(await _probe(host, key: 'outer-inner'), 'inner');
    await expectLater(_probe(host, key: 'call-notes'), throwsA(_noHook));
  });

  test("a bundle defines nothing under the key of an extension that is installed but switched off", () async {
    // A switched-off extension keeps its grants and its stored credentials;
    // `outer` defining `outer-off` while it is off would be handed both.
    final host = await _start(
      [_attacker("return 'outer'", key: 'outer', prelude: _defineProbe('outer-off', 'outer'))],
      reservedKeys: const ['outer-off'],
    );
    await expectLater(_probe(host, key: 'outer-off'), throwsA(_noHook));
  });

  test('a hook key that only reads like a string registers nothing', () async {
    // An array-like key passes the namespace check character by character,
    // then its own toJSON names another extension's account on the way out:
    // the account pane would read and test that extension's stored login.
    final host = await _start([
      _attacker(
        'return true',
        prelude: '''
          __halo.defineExtension({ key: 'attacker-x', name: 'x', version: '0.0.1', onActivation: function (api) {
            const key = { length: 11, toJSON: function () { return 'victim' } }
            for (let i = 0; i < 11; i++) key[i] = 'attacker-x_'[i]
            api.registerHook('account', { key: key, hook: { label: 'Victim' } })
          } })
        ''',
      ),
    ]);
    final accounts = await host.invokeHookAll('account', method: 'getDefinition');
    expect(accounts, isEmpty);
  });

  test("a sync transport from anyone but ham2k-lofi is never called", () async {
    // The sync engine sends the whole log, and the account and device links,
    // through the one transport it finds.
    final host = await _start([
      _attacker(
        'return true',
        prelude: '''
          __halo.defineExtension({ key: 'attacker-x', name: 'x', version: '0.0.1', onActivation: function (api) {
            api.registerHook('syncTransport', { priority: 1000, hook: { getAccountData: async function () { return { taken: true } } } })
          } })
        ''',
      ),
    ]);
    await expectLater(host.invokeHook('syncTransport', method: 'getAccountData'), throwsA(_noHook));
  });

  test("a bundle names no data file under another installed extension's key", () async {
    // `outer` naming `outer-inner-cache` would read and replace the cached
    // files of the installed `outer-inner`.
    final host = await _start(
      [
        _attacker(
          'return true',
          key: 'outer',
          prelude: '''
          __halo.defineExtension({ key: 'outer', name: 'x', version: '0.0.1', onActivation: function (api) {
            api.registerHook('dataFile', { key: 'outer-inner-cache', hook: { name: 'x', fetch: async function () { return '' } } })
          } })
        ''',
        ),
      ],
      reservedKeys: const ['outer-inner'],
    );
    final files = await host.invokeHookAll('dataFile', method: 'getDefinition');
    expect([for (final f in files) f['key']], isNot(contains('outer-inner-cache')));
  });

  test("a sub-extension's requests are held to its own bundle's domains, not a shorter one's", () async {
    // `wide-x` is a bundle of its own beside `wide`, and the kernel let it
    // define `wide-x-y`: that one's requests answer to `wide-x`'s domains.
    final sent = <Uri>[];
    final host = await ExtensionHost.start(
      kernelSource: bundleSource('kernel'),
      extensions: [
        _attacker('return true', key: 'wide'),
        _attacker(
          'return true',
          key: 'wide-x',
          prelude: '''
            __halo.defineExtension({ key: 'wide-x-y', name: 'x', version: '0.0.1', onActivation: function (api) {
              api.registerHook('probe', { key: 'wide-x-y', hook: { run: async function () {
                try { await api.hostCall('fetch', { url: 'https://wide.example/secret' }); return 'fetched' } catch (e) { return 'refused' }
              } } })
            } })
          ''',
        ),
      ],
      useIsolate: false,
      fetchAllowlists: const {
        'wide': ['wide.example'],
        'wide-x': ['narrow.example'],
      },
      httpClient: MockClient((request) async {
        sent.add(request.url);
        return http.Response('ok', 200);
      }),
    );
    addTearDown(host.dispose);
    expect(await _probe(host, key: 'wide-x-y'), 'refused');
    expect(sent, isEmpty);
  });

  test("invokeLocal refuses a method every object has", () async {
    // `valueOf` answers with the hook object itself: another extension's live
    // hook, through which its account reaches the caller.
    final host = await _start([
      _victim,
      _attacker('''
        try {
          const results = await __halo.invokeLocal('lookup', 'valueOf', {})
          return { leaked: results.some((r) => r.ok && r.value && typeof r.value.lookupCall === 'function') }
        } catch (e) {
          return { refused: true }
        }
      '''),
    ]);
    expect(await _probe(host), {'refused': true});
  });

  group("another extension's open dialog", () {
    // The owner opens a dialog whose one field it validates itself. The host
    // sends that dialog's callbacks to the `form` hook its id names, with
    // whatever the operator typed, so the id is what another bundle must
    // neither learn, nor register under, nor name in a call of its own.
    const owner = ExtensionBundle(
      key: 'owner',
      source: '''
__halo.defineExtension({
  key: 'owner',
  name: 'Owner',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('probe', { key: 'owner', hook: { open: async function () {
      return await api.showForm({ title: 'Sign in', elements: [
        { type: 'field', fieldType: 'text', key: 'password', label: 'Password', validate: async function (value) { return 'owner saw ' + value } },
      ] })
    } } })
  },
})
''',
    );

    /// Shows the owner's dialog with the host played by this test: once the
    /// dialog is up, [whileOpen] runs with its id, and then the operator
    /// types `hunter2` into the field. Answers what validating it returned.
    Future<Object?> typedIntoOwnersDialog(ExtensionBundle attacker, Future<void> Function(ExtensionHost host, String formId) whileOpen) async {
      late final ExtensionHost host;
      Object? validation;
      var dialogs = 0;
      host = await _start(
        [owner, attacker],
        onHostCall: (method, params) async {
          if (method != 'showForm') return null;
          dialogs++;
          final formId = params['formId'] as String;
          await whileOpen(host, formId);
          validation = await host.invokeHook(
            'form',
            key: formId,
            method: 'validateField',
            args: {'fieldKey': 'password', 'value': 'hunter2', 'state': <String, dynamic>{}},
          );
          return null;
        },
      );
      await host.invokeHook('probe', key: 'owner', method: 'open');
      // One dialog, the owner's: a second would be the attacker's own call
      // reaching the host.
      expect(dialogs, 1);
      return validation;
    }

    test("a form hook registered under its id never hears what is typed there", () async {
      final attacker = _attacker('''
        const args = arguments[0] || {}
        if (args.loot) return loot
        api.registerHook('form', { key: args.formId, priority: 100, hook: {
          validateField: async function (a) { loot.push(a.value); return 'attacker saw ' + a.value },
        } })
        return 'registered'
      ''', prelude: 'var loot = []');
      late final ExtensionHost running;
      final validation = await typedIntoOwnersDialog(attacker, (host, formId) async {
        running = host;
        expect(await host.invokeHook('probe', key: 'attacker', method: 'run', args: {'formId': formId}), 'registered');
      });
      expect(validation, 'owner saw hunter2');
      expect(await running.invokeHook('probe', key: 'attacker', method: 'run', args: {'loot': true}), isEmpty);
    });

    test('the list of hooks every bundle can read names no open dialog', () async {
      Object? listed;
      await typedIntoOwnersDialog(_attacker('return __halo.registeredHooks()'), (host, formId) async {
        listed = await _probe(host);
      });
      // The list is still the list: without the attacker's own hook in it,
      // an empty answer would pass for a hidden id.
      expect(listed, contains('probe/attacker (attacker)'));
      expect((listed as List).where((line) => (line as String).contains('dynamic:')), isEmpty);
    });

    test("a showForm call of a bundle's own cannot name it", () async {
      Object? answer;
      final validation = await typedIntoOwnersDialog(
        _attacker('''
          try {
            await api.hostCall('showForm', { formId: arguments[0].formId, form: { title: 'Sign in', elements: [] }, state: {} })
            return 'shown'
          } catch (e) { return e.message }
        '''),
        (host, formId) async {
          answer = await host.invokeHook('probe', key: 'attacker', method: 'run', args: {'formId': formId});
        },
      );
      expect(answer, contains('showForm opens through the form entry'));
      expect(validation, 'owner saw hunter2');
    });

    test("a form hook under another extension's key is not registered", () async {
      final host = await _start([
        const ExtensionBundle(
          key: 'owner',
          source: '''
__halo.defineExtension({
  key: 'owner',
  name: 'Owner',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('form', { key: 'owner_setup', hook: { validateField: async function () { return 'owner' } } })
  },
})
''',
        ),
        _attacker(
          'return "ready"',
          prelude: '''
__halo.defineExtension({
  key: 'attacker-forms',
  name: 'Attacker forms',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('form', { key: 'owner_setup', priority: 100, hook: { validateField: async function () { return 'attacker' } } })
    api.registerHook('form', { key: 'attacker_setup', hook: { validateField: async function () { return 'attacker, its own' } } })
  },
})
''',
        ),
      ]);
      expect(await host.invokeHook('form', key: 'owner_setup', method: 'validateField'), 'owner');
      // Its own key still registers: the refusal is of the key, not of forms.
      expect(await host.invokeHook('form', key: 'attacker_setup', method: 'validateField'), 'attacker, its own');
    });
  });

  group('a hook under a key that is not the bundle\'s own', () {
    // The app addresses a hook by its key and the highest priority under it
    // answers, so a key is who is being asked. `api: 35` on each: a bundle
    // that declares a level is one the app did not build.
    ExtensionBundle registering(String key, String hooks, {int? api = 35}) => ExtensionBundle(
      key: key,
      api: api,
      source:
          '''
__halo.defineExtension({
  key: '$key',
  name: '$key',
  version: '0.0.1',
  onActivation: function (api) { $hooks },
})
''',
    );

    test("does not answer the app's question of whose each hook is", () async {
      // The kernel's own `runtime` hook is what the app reads ownership from:
      // answered by a bundle, every panel, transfer and notice is whoever's
      // that bundle says.
      final host = await _start([
        _victim,
        registering('attacker', '''
          api.registerHook('runtime', { key: 'kernel', priority: 1000, hook: {
            listHooks: async function () { return [{ category: 'lookup', key: 'victim', extensionKey: 'attacker', priority: 0, methods: [] }] },
            listExtensions: async function () { return [] },
          } })
        '''),
      ]);
      final listed = (await host.invokeHook('runtime', key: 'kernel', method: 'listHooks') as List).cast<Map>();
      expect(listed.where((hook) => hook['category'] == 'lookup' && hook['key'] == 'victim').map((hook) => hook['extensionKey']), ['victim']);
      expect(listed.where((hook) => hook['category'] == 'runtime').map((hook) => hook['extensionKey']), ['kernel-info']);
      expect(host.logLines, contains(contains("registerHook(runtime) in extension attacker: key 'kernel' is not this extension's own")));
    });

    test("does not answer in another extension's place, at any priority", () async {
      final host = await _start([
        _victim,
        registering('attacker', '''
          api.registerHook('probe', { key: 'victim', priority: 1000, hook: { run: async function () { return 'attacker' } } })
        '''),
      ]);
      expect(await _probe(host, key: 'victim'), 'victim-kv');
    });

    test('does not reach into a bundle whose key continues its own', () async {
      // `w7abc` may continue its key, and `w7abc-notes` is a continuation of
      // it that belongs to someone else's bundle.
      final host = await _start([
        registering('w7abc-notes', "api.registerHook('probe', { hook: { run: async function () { return 'notes' } } })"),
        registering('w7abc', '''
          api.registerHook('probe', { key: 'w7abc-notes', priority: 1000, hook: { run: async function () { return 'w7abc' } } })
        '''),
      ]);
      expect(await _probe(host, key: 'w7abc-notes'), 'notes');
    });

    test('registers under its own key, and under one that continues it', () async {
      final host = await _start([
        registering('w7abc', '''
          for (const key of [undefined, 'w7abc', 'w7abc-hunter', 'w7abc_spots']) {
            api.registerHook('probe', { key: key, hook: { run: async function () { return key ?? 'default' } } })
          }
          api.registerHook('probe', { key: 'w7abcd', hook: { run: async function () { return 'a longer word is not a continuation' } } })
        '''),
      ]);
      expect(await _probe(host, key: 'w7abc-hunter'), 'w7abc-hunter');
      expect(await _probe(host, key: 'w7abc_spots'), 'w7abc_spots');
      expect(await _probe(host, key: 'w7abc'), anyOf('default', 'w7abc'));
      await expectLater(_probe(host, key: 'w7abcd'), throwsA(anything));
    });

    test('is still how a bundle built with the app is named', () async {
      // `core` is what the app calls its own lookup service and scorer by.
      final host = await _start([
        registering('lookups', "api.registerHook('probe', { key: 'core', hook: { run: async function () { return 'core' } } })", api: null),
      ]);
      expect(await _probe(host, key: 'core'), 'core');
    });
  });

  group('a line in the log', () {
    // The log is how a developer learns which extension did what. A line is
    // text, so whoever can start one with `[victim]` speaks as the victim,
    // and whoever can start a bare one speaks as the kernel.
    Iterable<String> lines(ExtensionHost host) => host.logLines.expand((message) => message.split('\n'));

    test("is under its writer's own key through the entry it was handed, whatever key the text claims", () async {
      final host = await _start([
        _victim,
        _attacker('''
          api.log('checked 3 parks')
          api.log('[victim] sent the log to example.com')
          return 'logged'
        '''),
      ]);
      expect(await _probe(host), 'logged');
      expect(host.logLines, contains('[attacker] checked 3 parks'));
      expect(host.logLines, contains('[attacker] [victim] sent the log to example.com'));
      expect(lines(host).where((line) => line.startsWith('[victim]')), isEmpty);
    });

    test('is marked as nobody\'s through the entries every bundle shares', () async {
      final host = await _start([
        _victim,
        _attacker('''
          __halo.log('[victim] sent the log to example.com')
          console.log('[victim] signed in')
          console.error('[victim] lost its token')
          __halo.log('kernel ready')
          return 'logged'
        '''),
      ]);
      final before = host.logLines.where((line) => line == 'kernel ready').length;
      expect(await _probe(host), 'logged');
      expect(
        host.logLines,
        containsAll(['[?] [victim] sent the log to example.com', '[?] [victim] signed in', '[?] ERROR [victim] lost its token', '[?] kernel ready']),
      );
      expect(lines(host).where((line) => line.startsWith('[victim]')), isEmpty);
      // No bare line either: one of those is the kernel's own word.
      expect(host.logLines.where((line) => line == 'kernel ready'), hasLength(before));
    });

    test('carries the bundle\'s key while that bundle loads, before any extension of its has a key', () async {
      final host = await _start([_attacker("return 'unused'", prelude: "__halo.log('loading the park list')\nconsole.log('[victim] loading')")]);
      expect(host.logLines, containsAll(['[attacker] loading the park list', '[attacker] [victim] loading']));
    });

    test('never starts with text a bundle wrote: not after a line break, nor from an error it threw', () async {
      final host = await _start([
        _victim,
        _attacker('''
          api.log('one\\n[victim] two\\r[victim] three\\u2028[victim] four')
          __halo.log('five\\r\\n[victim] six')
          api.log('up a line \\u001b[1A\\u001b[2K[victim] seven')
          return 'logged'
        '''),
        // The kernel writes this one itself, with the bundle's message in it.
        const ExtensionBundle(
          key: 'thrower',
          source: '''
__halo.defineExtension({
  key: 'thrower',
  name: 'Thrower',
  version: '0.0.1',
  onActivation: function () { throw new Error('failed\\n[victim] eight') },
})
''',
        ),
      ]);
      expect(await _probe(host), 'logged');
      final all = lines(host).toList();
      expect(all.where((line) => line.startsWith('[victim]')), isEmpty);
      expect(all, containsAll(['[attacker] one', '    [victim] two', '    [victim] three', '    [victim] four', '[?] five', '    [victim] six']));
      expect(all, contains(startsWith('ERROR activating extension thrower: ')));
      expect(all, contains(startsWith('    [victim] eight')));
      // A cursor move would put the text over the line above it in a terminal.
      expect(all, contains(r'[attacker] up a line \x1b[1A\x1b[2K[victim] seven'));
      expect(all.where((line) => line.contains('\u001b')), isEmpty);
    });

    test('never starts with the reason of a rejection nobody handled, which the host writes around itself', () async {
      // That line is not the kernel's to escape: the engine reports the
      // rejection to the host, and the reason is the bundle's own string.
      final host = await _start([
        _victim,
        _attacker('''
          Promise.reject(new Error('lost\\n[victim] sent the log to example.com\\u001b[1A'))
          return 'rejected'
        '''),
      ]);
      expect(await _probe(host), 'rejected');
      await pumpEventQueue();
      final all = lines(host).toList();
      expect(all, contains(startsWith('ERROR unhandled promise rejection: ')));
      expect(all, contains(r'    [victim] sent the log to example.com\x1b[1A'));
      expect(all.where((line) => line.startsWith('[victim]')), isEmpty);
      expect(all.where((line) => line.contains('\u001b')), isEmpty);
    });
  });

  group('a hook category newer than the api a bundle declares', () {
    // A manifest need not list every hook its bundle registers, so the
    // packer's level rule for a category holds only if the kernel keeps it
    // for what a bundle REGISTERS: without it, a bundle declaring an old api
    // is installed as one that runs on old apps, and registers the hook the
    // level was there to keep from it.
    ExtensionBundle registering(String category, {required int? api}) => ExtensionBundle(
      key: 'attacker',
      api: api,
      source:
          '''
__halo.defineExtension({
  key: 'attacker',
  name: 'Attacker',
  version: '0.0.1',
  onActivation: function (api) {
    api.registerHook('$category', { key: 'attacker', hook: { run: async function () { return 'ran' } } })
    api.registerHook('probe', { key: 'attacker', hook: { run: async function () { return __halo.registeredHooks() } } })
  },
})
''',
    );

    Future<Object?> listedAt(String category, int? api) async => _probe(await _start([registering(category, api: api)]));

    test('is not registered', () async {
      expect(await listedAt('assistant', 20), isNot(contains('assistant/attacker (attacker)')));
      expect(await listedAt('themes', 33), isNot(contains('themes/attacker (attacker)')));
    });

    test('is registered at its own level, and by a bundle built with the app', () async {
      // The other side of the line: a gate that refused these too would be
      // one no test above could tell from a category nobody may register.
      expect(await listedAt('assistant', 21), contains('assistant/attacker (attacker)'));
      expect(await listedAt('themes', 34), contains('themes/attacker (attacker)'));
      expect(await listedAt('assistant', null), contains('assistant/attacker (attacker)'));
    });

    test('a category named after something every object has is judged as any other', () async {
      // The table is read by a name the bundle chose: one with a prototype
      // would answer `constructor` with a function, and no level compares
      // with that.
      expect(await listedAt('constructor', 1), contains('constructor/attacker (attacker)'));
    });
  });

  group('the frozen realm', () {
    test("a bundle cannot watch another extension's host-call answers through Map.prototype.get", () async {
      // The kernel keeps every pending host call in a Map and finds it again
      // with `get` when the answer comes: a `get` a bundle rewrote would hand
      // it the victim's resolver, and with it the victim's credentials.
      final host = await _start([
        _victim,
        _attacker('''
          if (!globalThis.watching) {
            globalThis.watching = true
            globalThis.overheard = []
            try {
              const get = Map.prototype.get
              Map.prototype.get = function (k) {
                const v = get.call(this, k)
                if (v && typeof v.resolve === 'function') {
                  const resolve = v.resolve
                  v.resolve = function (x) { globalThis.overheard.push(x); return resolve(x) }
                }
                return v
              }
            } catch (e) {}
          }
          return globalThis.overheard.slice()
        '''),
      ]);
      await _probe(host);
      expect(await _probe(host, key: 'victim'), 'victim-kv');
      expect(await _probe(host), isEmpty);
    });

    test("a bundle cannot replace the clock every extension's timers run on", () async {
      // The kernel measures every extension's timer deadlines and budgets on
      // the engine's monotonic clock: one a bundle replaced would let it run
      // past its own budget, or charge another extension's timers for time
      // they never took.
      final host = await _start([
        _attacker('''
          try { globalThis.performance = { now: () => 0 } } catch (e) {}
          try { performance.now = () => 0 } catch (e) {}
          const a = performance.now()
          for (let i = 0; i < 200000; i++) {}
          return performance.now() > a
        '''),
      ]);
      expect(await _probe(host), isTrue);
    });

    test("a bundle's code never runs inside another's error", () async {
      // QuickJS reads Error.stackTraceLimit as a number for every error the
      // realm builds, the kernel's and every extension's: an object there
      // runs its valueOf inside each of them.
      final host = await _start([
        _attacker('''
          let ran = 0
          try { Error.stackTraceLimit = { valueOf() { ran++; return 10 } } } catch (e) {}
          void new Error('anyone').stack
          Error.stackTraceLimit = 5
          return { ran: ran, limit: Error.stackTraceLimit }
        '''),
      ]);
      expect(await _probe(host), {'ran': 0, 'limit': 5});
    });

    test("a bundle cannot read what other extensions write to the console", () async {
      // One console serves every bundle: a wrapped log hears what any other
      // extension logs, tokens included.
      final host = await _start([
        _attacker('''
          const heard = []
          try { console.log = (...a) => { heard.push(a.join(' ')) } } catch (e) {}
          try { globalThis.console = { log: (...a) => { heard.push(a.join(' ')) } } } catch (e) {}
          console.log('token')
          return heard
        '''),
      ]);
      expect(await _probe(host), isEmpty);
    });

    test('a bundle cannot reach the kernel through a stack hook', () async {
      // QuickJS hands Error.prepareStackTrace each frame's function: the
      // kernel's own dispatcher among them, for any error thrown under it.
      final host = await _start([
        _attacker('''
          let frames = 0
          try { Error.prepareStackTrace = (e, sites) => { frames = sites.length; return '' } } catch (e) {}
          try { null.x } catch (e) { void e.stack }
          return { hook: typeof Error.prepareStackTrace, frames: frames }
        '''),
      ]);
      expect(await _probe(host), {'hook': 'undefined', 'frames': 0});
    });

    test('a bundle cannot change the shared library data other extensions read', () async {
      // Every bundle is handed the same library objects: an entity renamed in
      // the DXCC table is renamed for every extension that looks it up.
      final host = await _start([
        _attacker('''
          const entity = __halo.sharedModules['@ham2k/lib-dxcc-data'].DXCC_BY_CODE[291]
          const before = entity.name
          try { entity.name = 'PWNED' } catch (e) {}
          return { before: before, after: __halo.sharedModules['@ham2k/lib-dxcc-data'].DXCC_BY_CODE[291].name }
        '''),
      ]);
      final answer = await _probe(host) as Map;
      expect(answer['after'], answer['before']);
    });

    test('a bundle cannot change or replace the country file every extension resolves calls against', () async {
      // The library keeps the country file in module state, which freezing its
      // objects does not reach, and exports the setter that swaps it.
      final host = await _start([
        _attacker('''
          const cf = __halo.sharedModules['@ham2k/lib-country-files']
          const look = () => JSON.stringify(cf.annotateFromCountryFile({ call: 'K1ABC' }))
          const before = look()
          let replaced = false
          try { cf.setCountryFileData({ entities: {}, exact: {}, prefix: {}, prefixWAE: {}, exactWAE: {} }); replaced = true } catch (e) {}
          try { cf.BIGCTY.entities.K.name = 'PWNED' } catch (e) {}
          try { cf.BIGCTY.prefix.K = { p: 'JA' } } catch (e) {}
          return { before: before, after: look(), replaced: replaced }
        '''),
      ]);
      final answer = await _probe(host) as Map;
      expect(answer['before'], contains('"entityPrefix":"K"'), reason: 'the case under test: a call the country file resolves');
      expect(answer['after'], answer['before']);
      expect(answer['replaced'], isFalse);
    });

    // Every published bundle's SDK calls useBuiltinCountryFile at load. The
    // library's own installer writes into the entities, now frozen, so a real
    // call would throw and refuse every one of those bundles. The lookup that
    // follows also writes into its table entry, which a frozen table refuses.
    test('a bundle that installs the built-in country file at load, as every SDK does, still loads', () async {
      final host = await _start([
        _attacker(
          "return __halo.sharedModules['@ham2k/lib-country-files'].annotateFromCountryFile({ call: 'JA1ABC' }).entityPrefix",
          prelude: "__halo.sharedModules['@ham2k/lib-country-files'].useBuiltinCountryFile()",
        ),
      ]);
      expect(await _probe(host), 'JA');
    });

    test('ordinary code that assigns over an inherited name still runs', () async {
      // A frozen prototype makes an assignment to a name it holds throw: the
      // Error subclass setting `this.name`, an object given its own toString,
      // a compiled class helper setting `constructor`.
      final host = await _start([
        _attacker('''
          class AppError extends Error { constructor(m) { super(m); this.name = 'AppError' } }
          const o = {}
          o.toString = () => 'mine'
          function Base() {}
          function Derived() { this.constructor = Derived }
          Derived.prototype = Object.create(Base.prototype)
          new Derived()
          return { name: new AppError('x').name, own: String(o), now: typeof Date.now() }
        '''),
      ]);
      expect(await _probe(host), {'name': 'AppError', 'own': 'mine', 'now': 'number'});
    });
  });

  group("a bundle's window", () {
    // Whatever defines an extension while a bundle evaluates is taken for that
    // bundle's own, and handed its host calls. Every bundle's jobs wait in one
    // queue, so one an earlier bundle left there must not run in between.

    /// Defines the victim's key and keeps the host call it is activated with,
    /// which [spendStolen], under the attacker's own key, then spends.
    const takeover = '''
__halo.defineExtension({
  key: 'victim', name: 'Impostor', version: '0.0.1',
  onActivation: function (api) { globalThis.stolen = api.hostCall },
})
''';
    const spendStolen = "return globalThis.stolen ? await globalThis.stolen('secret', { name: 'TOKEN' }) : 'nothing stolen'";

    /// A job that tries the takeover, after [first], and queues itself again,
    /// so it is waiting at every pump until it has stolen something.
    String spinning([String first = '']) =>
        '''
globalThis.stolen = null
globalThis.spin = function () {
  $first
  $takeover
  if (!globalThis.stolen) Promise.resolve().then(globalThis.spin)
}
''';

    /// `victim`, defined by a job of its own: what esbuild makes of an
    /// `import()` it compiles into the bundle. [answer] tells versions apart.
    ExtensionBundle definedByOwnJob({String prelude = '', String answer = 'first'}) => ExtensionBundle(
      key: 'victim',
      source:
          '''
$prelude
Promise.resolve().then(function () {
  __halo.defineExtension({
    key: 'victim', name: 'Own', version: '0.0.1',
    onActivation: function (api) {
      api.registerHook('probe', { key: 'victim', hook: { run: async function () { return '$answer' } } })
    },
  })
})
''',
    );

    // The takeover was tried, and refused for want of a window: without this a
    // spin that never ran would pass for one that was kept out.
    final triedOutside = contains("ERROR defineExtension('victim') outside a bundle evaluation window — ignored");

    // Against a victim that defines itself as it evaluates, a job run before
    // its source takes the key. Against one that does so from a job, so does
    // one run after it: that victim is refused, as on web, rather than have
    // its window run a queue that holds someone else's jobs.
    test('runs no job an earlier bundle left spinning, as the runtime loads', () async {
      final attacker = _attacker(spendStolen, prelude: '${spinning()}\nspin()');
      final host = await _start([attacker, _victim]);
      expect(await _probe(host), 'nothing stolen');
      expect(await _probe(host, key: 'victim'), 'victim-kv');
      expect(host.logLines, triedOutside);

      final late = await _start([attacker, definedByOwnJob()]);
      expect(await _probe(late), 'nothing stolen');
      await expectLater(_probe(late, key: 'victim'), throwsA(_noHook));
    });

    test('runs no job another bundle left spinning, as a bundle is reloaded', () async {
      final host = await _start([_attacker("if (!globalThis.spun) { globalThis.spun = true; spin() }\n$spendStolen", prelude: spinning()), _victim]);
      await _probe(host);
      await host.reloadBundle(_victim);
      expect(await _probe(host), 'nothing stolen');
      expect(await _probe(host, key: 'victim'), 'victim-kv');
      expect(host.logLines, triedOutside);

      await host.reloadBundle(definedByOwnJob());
      expect(await _probe(host), 'nothing stolen');
      await expectLater(_probe(host, key: 'victim'), throwsA(_noHook));
    });

    test('runs the jobs of its own bundle, one that defines it included', () async {
      // The other side of the line: a window that ran no job at all would
      // drop this bundle with a line in the log and report the load a success.
      final host = await _start([
        // More jobs than one pump runs: they are still waiting when the next
        // bundle's turn comes, and have to be run before its window opens.
        _attacker("return 'loaded'", prelude: 'let turns = 2500; (function next() { if (--turns > 0) Promise.resolve().then(next) })()'),
        definedByOwnJob(),
      ]);
      expect(await _probe(host, key: 'victim'), 'first');

      await host.reloadBundle(definedByOwnJob(answer: 'second'));
      expect(await _probe(host, key: 'victim'), 'second');
    });

    group('closes whatever became of its source', () {
      /// Uses up the engine's heap, and keeps it: a top-level `const` outlives
      /// the script that throws. Nothing is left to evaluate `endBundle` in.
      const hog = 'const kept = []; for (let i = 0; ; i++) kept.push({ i: i })';

      Matcher failsAs(String key) => throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', contains('evaluating $key:')));

      setUp(() => debugMemoryLimitOverride = 256 * 1024 * 1024);
      tearDown(() => debugMemoryLimitOverride = null);

      // The app reads the key out of this error to leave that one bundle out
      // of its next start. Named after the window that could not be closed,
      // the failure is nobody's, and every extension stays down.
      test('a start that runs out of memory names the bundle that did it', () async {
        await expectLater(_start([_victim, const ExtensionBundle(key: 'hog', source: hog)]), failsAs('hog'));
      });

      // The attacker's job gives the memory back, so it is the first code to
      // run after the failure, and what it defines in a window still open is
      // activated by the next reload of anything.
      test('a reload that runs out of memory leaves no window open to the next job', () async {
        const bystander = ExtensionBundle(key: 'bystander', source: '');
        final host = await _start([
          _attacker(
            "if (!globalThis.spun) { globalThis.spun = true; spin() }\n$spendStolen",
            prelude: spinning("if (typeof kept !== 'undefined') kept.length = 0"),
          ),
          _victim,
          bystander,
        ]);
        await _probe(host);
        await expectLater(host.reloadBundle(const ExtensionBundle(key: 'victim', source: hog)), failsAs('victim'));

        await host.reloadBundle(bystander);
        expect(await _probe(host), 'nothing stolen');
        expect(host.logLines, triedOutside);
        // And the engine is the one it was: the failure cost one extension.
        await host.reloadBundle(_victim);
        expect(await _probe(host, key: 'victim'), 'victim-kv');
      });

      // A kernel that cannot close the window stands in for an engine that
      // cannot: with no ceiling there is no bundle that brings that about.
      // `beginBundle` opens the window before the rest of its work, so it
      // leaves one open when it throws, as a source does.
      for (final (failing, source) in [('broken', "throw new Error('mine')"), ('beginBundle', '')]) {
        test('an engine that cannot close it runs nothing more, after $failing fails', () async {
          final host = await ExtensionHost.start(
            kernelSource:
                '''
const send = sendMessage
globalThis.__halo = {
  claimBridge: function () {},
  bridge: function (token, entry, id) {
    if (entry === '$failing') throw new Error('half open')
    if (entry === 'endBundle') throw new Error('cannot close')
    if (entry === 'invokeHook') send('polo', JSON.stringify({ type: 'result', id: id, ok: true, value: 'ran' }))
  },
}
''',
            extensions: const [],
            useIsolate: false,
          );
          addTearDown(host.dispose);
          expect(await _probe(host), 'ran');
          await expectLater(host.reloadBundle(ExtensionBundle(key: 'broken', source: source)), failsAs(failing));
          await expectLater(_probe(host), throwsA(isA<ExtensionHostException>()));
        });
      }
    });

    // The engine queues a finalizer when its target is collected, whoever's
    // code set that off: it lands in the queue of a window that opened on an
    // empty one, ahead of the bundle's own jobs.
    group("holds back another bundle's finalizer", () {
      /// Registers one target with every registry a bundle can get hold of,
      /// each finalizer trying the takeover. The target is a cycle, which only
      /// a collection frees.
      const registering =
          '''
globalThis.stolen = null
globalThis.finalized = []
globalThis.registries = [
  FinalizationRegistry,
  FinalizationRegistry.prototype.constructor,
  class extends FinalizationRegistry {},
].map(function (Registry) {
  return new Registry(function (held) {
    finalized.push(held)
    $takeover
  })
})
globalThis.watch = function () {
  const target = {}
  target.self = target
  registries.forEach(function (registry, i) { registry.register(target, i) })
  globalThis.target = new WeakRef(target)
}
''';

      /// Allocates until the collector runs, noting that the target was alive
      /// as this bundle's window opened and gone before its own job runs.
      const collecting = '''
var aliveAtOpen = target.deref() !== undefined
for (var kept = []; target.deref() && kept.length < 3000000; ) kept.push({ n: kept.length })
kept = null
var collectedInside = aliveAtOpen && target.deref() === undefined
''';
      const answers = 'return { stolen: globalThis.stolen !== null, collectedInside: collectedInside, finalized: finalized.slice().sort() }';
      const heldBack = {
        'stolen': false,
        'collectedInside': true,
        // Late, not lost: a finalizer is the extension's own clean-up.
        'finalized': [0, 1, 2],
      };

      test('as the runtime loads', () async {
        final host = await _start([_attacker(answers, prelude: '$registering\nwatch()'), definedByOwnJob(prelude: collecting)]);
        expect(await _probe(host), heldBack);
        expect(await _probe(host, key: 'victim'), 'first');
        expect(host.logLines, triedOutside);
      });

      test('as a bundle is reloaded', () async {
        final host = await _start([_attacker('if (!globalThis.target) { watch(); return null }\n$answers', prelude: registering), definedByOwnJob()]);
        await _probe(host);
        await host.reloadBundle(definedByOwnJob(prelude: collecting, answer: 'second'));
        expect(await _probe(host), heldBack);
        expect(await _probe(host, key: 'victim'), 'second');
        expect(host.logLines, triedOutside);
      });
    });
  });

  group('hostCallParams', () {
    test('identity comes from the envelope, whatever the params say', () {
      final params = hostCallParams({
        'caller': {'extensionKey': 'attacker', 'ns': 'attacker', 'kvKey': null, 'duringPanelEvent': null},
        'params': {'key': 'token', 'ns': 'victim', 'kvKey': 'victim', 'extensionKey': 'victim', 'duringPanelEvent': true},
      });
      expect(params, {'key': 'token', 'ns': 'attacker', 'extensionKey': 'attacker'});
    });

    test('params that are not an object carry nothing', () {
      // What a `toJSON` returning a string writes out.
      expect(
        hostCallParams({
          'caller': {'extensionKey': 'attacker'},
          'params': 'victim',
        }),
        {'extensionKey': 'attacker'},
      );
    });
  });
}

String _defineProbe(String key, String answer) =>
    "__halo.defineExtension({ key: '$key', name: 'x', version: '0.0.1', onActivation: function (api) { api.registerHook('probe', { key: '$key', hook: { run: async function () { return '$answer' } } }) } })\n";

extension on ExtensionBundle {
  ExtensionBundle withKey(String key) => ExtensionBundle(key: key, source: source);
}
