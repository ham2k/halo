// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `ctx.apiVersion` (docs/extensions/host.md § The hook context): the extension
// API the app speaks, through the REAL kernel. A hook offers a setting only
// where the app honors it, and an older way elsewhere, so a missing or wrong
// number puts the operator's pick somewhere this app no longer reads it.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart' show kExtensionApiVersion;

import '../support/halo_test_support.dart';

const _probe = '''
  globalThis.__halo.defineExtension({
    key: 'probe',
    name: 'probe',
    version: '0.0.1',
    onActivation({ registerHook }) {
      registerHook('bench', { key: 'probe', hook: { call: async (args, ctx) => ctx.apiVersion ?? null } });
    },
  });
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("a hook's context names the extension API the app speaks", () async {
    final extensions = ExtensionService();
    prepareExtensionServiceForTest(extensions);
    await makeHaLoServices(extensions: extensions);
    await extensions.setDevBundles({
      'probe': (source: _probe, info: const ExtensionInfo(key: 'probe', file: 'probe.js', source: ExtensionSource.dev, core: true, name: 'probe')),
    });

    final apiVersion = await extensions.host!.invokeHook('bench', key: 'probe', method: 'call', args: const {}, timeout: const Duration(seconds: 10));
    expect(apiVersion, kExtensionApiVersion);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
