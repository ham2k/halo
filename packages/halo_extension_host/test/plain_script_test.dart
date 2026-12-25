// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension whose index.js is written by hand, importing the SDK by name
// (docs/extensions/plain-scripts.md): what the app's loader makes of it, and
// that it runs as a built bundle does.
//
// The property that matters most is the one a build gives for free: each
// bundle has an SDK of its own. Two hand-written bundles answered by ONE copy
// would share its module state, which is who `host` calls as, and whichever
// activated last would be who both called as.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

import 'support/bundles.dart';

const _api = 36;

Map<String, dynamic> _manifest(String key, {Map<String, String> shared = const {}}) => {
  'key': key,
  'name': 'Plain $key',
  'version': '1.0.0',
  'api': _api,
  if (shared.isNotEmpty) 'sharedDependencies': shared,
};

/// A hand-written extension: the same names at its top level as any other
/// one made from this template, which is what two authors starting from one
/// example produce.
String _plain(String key) => '''
// A comment before the imports, as a license header is.
import {
  defineExtension,
  host,
} from "@ham2k/extension-sdk"
import manifest from "./manifest.json"

const answers = []
let timerFired = false

defineExtension({
  key: manifest.key,
  name: manifest.name,
  version: manifest.version,
  onActivation(api) {
    api.registerHook("bench", {
      key: manifest.key,
      hook: {
        async whoAmI() { return manifest.key },
        async remember(args) { answers.push(args.value); return answers },
        async kvSet(args) { await host.kvSet("k", args.value) },
        async kvGet() { return await host.kvGet("k") },
        async later() {
          await new Promise((resolve) => setTimeout(() => { timerFired = true; resolve() }, 1))
          return timerFired
        },
        async line() { return new Error("here").stack },
      },
    })
  },
})
''';

ExtensionBundle _bundle(String key, {String? source, Map<String, String> shared = const {}}) => ExtensionBundle(
  key: key,
  source: assemblePlainScript(
    source ?? _plain(key),
    sdkSource: bundleSource('sdk'),
    manifest: _manifest(key, shared: shared),
  ),
  api: _api,
);

void main() {
  requireBundles();

  Future<ExtensionHost> hostWith(List<ExtensionBundle> extensions) async {
    final host = await ExtensionHost.start(kernelSource: bundleSource('kernel'), extensions: extensions, userAgent: 'Ham2K-Test/1.0', useIsolate: false);
    addTearDown(host.dispose);
    await host.activated;
    return host;
  }

  Future<Object?> call(ExtensionHost host, String key, String method, [Map<String, dynamic> args = const {}]) =>
      host.invokeHook('bench', key: key, method: method, args: args);

  group('a hand-written index.js', () {
    test('runs with the names it imported, its manifest and its timers', () async {
      final host = await hostWith([_bundle('ki2d-one')]);

      expect(await call(host, 'ki2d-one', 'whoAmI'), 'ki2d-one');
      expect(await call(host, 'ki2d-one', 'later'), true, reason: 'setTimeout is the SDK\'s, handed in: the sandbox has none of its own');
    });

    test('two from the same template both load, each with its own top-level names', () async {
      // Bundles share one realm. Evaluated as they are written, the second
      // one's `const answers` redeclares the first's and it never loads.
      final host = await hostWith([_bundle('ki2d-one'), _bundle('ki2d-two')]);

      await call(host, 'ki2d-one', 'remember', {'value': 'a'});
      expect(await call(host, 'ki2d-two', 'remember', {'value': 'b'}), ['b'], reason: 'each script keeps its own state');
      expect(await call(host, 'ki2d-one', 'remember', {'value': 'c'}), ['a', 'c']);
    });

    test('each calls the host as itself, whichever activated last', () async {
      // The mutation this catches: one copy of the SDK answering both
      // bundles' imports. Its module state names one extension, so the first
      // bundle's `host.kv` would read and write the second's values.
      final host = await hostWith([_bundle('ki2d-one'), _bundle('ki2d-two')]);

      await call(host, 'ki2d-one', 'kvSet', {'value': 'one\'s'});
      await call(host, 'ki2d-two', 'kvSet', {'value': 'two\'s'});

      expect(await call(host, 'ki2d-one', 'kvGet'), 'one\'s');
      expect(await call(host, 'ki2d-two', 'kvGet'), 'two\'s');
    });

    test('is reloaded like any other bundle', () async {
      final host = await hostWith([_bundle('ki2d-one')]);
      await call(host, 'ki2d-one', 'remember', {'value': 'before'});

      await host.reloadBundle(_bundle('ki2d-one'));

      expect(await call(host, 'ki2d-one', 'remember', {'value': 'after'}), ['after'], reason: 'the reload evaluates the script afresh');
    });

    test('an error names the line the author wrote it on', () async {
      final host = await hostWith([_bundle('ki2d-one')]);

      final line = _plain('ki2d-one').split('\n').indexWhere((l) => l.contains('new Error("here")')) + 1;
      expect(await call(host, 'ki2d-one', 'line'), contains('ki2d-one:$line'));
    });

    test('reaches a shared library its manifest lists, and no other', () async {
      const source = '''
import { defineExtension } from "@ham2k/extension-sdk"
import { parseCallsign } from "@ham2k/lib-callsigns"

defineExtension({
  key: "ki2d-calls",
  onActivation(api) {
    api.registerHook("bench", { key: "ki2d-calls", hook: { async base(args) { return parseCallsign(args.call).baseCall } } })
  },
})
''';
      final host = await hostWith([
        _bundle('ki2d-calls', source: source, shared: {'@ham2k/lib-callsigns': '^1.0.0'}),
      ]);
      expect(await call(host, 'ki2d-calls', 'base', {'call': 'KI2D/P'}), 'KI2D');

      expect(
        () => assemblePlainScript(source, sdkSource: '', manifest: _manifest('ki2d-calls')),
        throwsA(isA<PlainScriptException>().having((e) => e.message, 'message', contains('@ham2k/lib-callsigns'))),
        reason: 'undeclared, the app could not hold the bundle back when it stops carrying a version that satisfies it',
      );
    });

    test('a name the SDK does not export stops the script, naming it', () async {
      // As a module loader would: without the check the name is `undefined`,
      // and the script fails later, somewhere that says nothing of the typo.
      const source = '''
import { defineExtension, hots } from "@ham2k/extension-sdk"
defineExtension({ key: "ki2d-typo", onActivation() {} })
''';
      await expectLater(
        ExtensionHost.start(
          kernelSource: bundleSource('kernel'),
          extensions: [_bundle('ki2d-typo', source: source)],
          userAgent: 'Ham2K-Test/1.0',
          useIsolate: false,
        ),
        throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', allOf(contains('ki2d-typo'), contains('no export named "hots"')))),
      );
    });
  });

  group('what the loader reads', () {
    test('a built bundle is not a plain script', () {
      expect(isPlainScript('"use strict";(() => { var x = 1 })()'), isFalse);
      expect(isPlainScript('// import nothing\nvar x = import("y")'), isFalse);
      expect(isPlainScript('/* header */\n\nimport { host } from "@ham2k/extension-sdk"'), isTrue);
    });

    test('only what the app offers can be imported', () {
      String? refusal(String source) {
        try {
          assemblePlainScript(source, sdkSource: '', manifest: _manifest('ki2d-one'));
          return null;
        } on PlainScriptException catch (e) {
          return e.message;
        }
      }

      expect(refusal('import { host } from "@ham2k/extension-sdk"'), isNull);
      expect(refusal('import * as sdk from "@ham2k/extension-sdk";\nimport m from "../manifest.json" with { type: "json" }'), isNull);
      expect(refusal('import { helper } from "./helper.js"'), contains('one file'));
      expect(refusal('import lodash from "lodash"'), contains('does not offer'));
      expect(refusal('import sdk from "@ham2k/extension-sdk"'), contains('no default export'));
      expect(refusal('import "./side-effect.js"'), contains('names nothing'));
    });

    test('a statement after the imports that starts with assert is the author\'s code, not an import attribute', () {
      // The trap: an import written without a semicolon, as the docs page
      // writes them, followed by a line that calls something named `assert`.
      // Read as the old `assert { type: "json" }` clause, the file is
      // refused for an attribute it never had.
      String assembled(String source) => assemblePlainScript(source, sdkSource: 'var __h2kSdk = {}', manifest: _manifest('ki2d-one'));

      for (final next in ['assert(typeof host === "object")', 'assert.ok(host)', 'with_helper()']) {
        final script = assembled('import { host } from "@ham2k/extension-sdk"\n$next\n');
        expect(script, contains('\n$next\n'), reason: next);
      }
      // The clause itself, in both spellings, is still read and dropped.
      for (final clause in ['with { type: "json" }', 'assert { type: "json" }', 'with\n{ type: "json" }']) {
        final script = assembled('import manifest from "./manifest.json" $clause\nhost()\n');
        expect(script, isNot(contains('type')), reason: clause);
        expect(script, contains('const manifest=__h2k.manifest;'), reason: clause);
      }
    });

    test('the manifest that ships declares what the SDK takes from the app, at the major the app holds', () {
      // The packer and the catalog refuse a bundle that uses a library its
      // manifest does not declare. The author of a plain script wrote none of
      // the SDK's imports, so a manifest shipped as written is one neither
      // takes.
      const sdk = 'var a = (globalThis.__halo ?? globalThis.__polo).sharedModules["i18next"]; var b = __halo.sharedModules["@ham2k/lib-callsigns"];';
      const held = {'i18next': '23.16.8', '@ham2k/lib-callsigns': '1.0.2', 'liquidjs': '10.28.0'};

      final shipped = plainScriptManifest(_manifest('ki2d-one'), sdkSource: sdk, hostSharedModules: held);
      expect(shipped['sharedDependencies'], {
        '@ham2k/lib-callsigns': '^1.0.0',
        'i18next': '^23.0.0',
      }, reason: 'what the SDK takes, and nothing the app merely carries');

      final ranged = plainScriptManifest(
        _manifest('ki2d-one', shared: {'i18next': '^23.4.0'}),
        sdkSource: sdk,
        hostSharedModules: held,
      );
      expect(ranged['sharedDependencies'], {'i18next': '^23.4.0', '@ham2k/lib-callsigns': '^1.0.0'}, reason: 'a range the author wrote is theirs');

      final complete = _manifest('ki2d-one', shared: {'i18next': '^23.0.0', '@ham2k/lib-callsigns': '^1.0.0'});
      expect(plainScriptManifest(complete, sdkSource: sdk, hostSharedModules: held), same(complete));

      expect(
        () => plainScriptManifest(_manifest('ki2d-one'), sdkSource: sdk, hostSharedModules: const {}),
        throwsA(isA<PlainScriptException>()),
        reason: 'an SDK reaching a library the app does not carry is a broken build, not a manifest to ship',
      );
    });

    test('the app\'s own SDK takes only libraries the app lists', () {
      final index = jsonDecode(File('../../app/assets/extensions/index.json').readAsStringSync()) as Map<String, dynamic>;
      final held = (index['sharedModules'] as Map).cast<String, String>();
      final shipped = plainScriptManifest(_manifest('ki2d-one'), sdkSource: bundleSource('sdk'), hostSharedModules: held);
      expect((shipped['sharedDependencies'] as Map).keys, isNotEmpty, reason: 'the lookups the SDK build writes are not being read');
    });

    test('the manifest a script imports is the one the app holds', () {
      final manifest = {..._manifest('ki2d-one'), 'description': 'quotes " and \\ and \u2028 survive'};
      final script = assemblePlainScript('import manifest from "./manifest.json"\n', sdkSource: 'var __h2kSdk = {}', manifest: manifest);
      expect(script, contains(jsonEncode(jsonEncode(manifest))));
    });
  });
}
