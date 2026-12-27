// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Sockets the APP holds for an extension (`host.protocols`' listeners): the
// kernel reserves the id, the app delivers each event under it
// (`ExtensionHost.deliverSocketEvent`), and an unloaded extension's ids come
// back to the app (`onSocketsDropped`) so it closes what nobody can hear.
// Without the second, every dev reload of a listening extension would leave
// a bound socket behind, still decoding datagrams for no one. While an event
// is being handled, a contact's edit says whose message asked for it.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

import 'support/bundles.dart';

String _listening(String answer) =>
    '''
__halo.defineExtension({
  key: 'listening',
  name: 'Listening',
  version: '0.0.1',
  onActivation: function (api) {
    var heard = []
    api.registerHook('bench', { key: 'listening', hook: {
      answer: async function () { return '$answer' },
      listen: async function () {
        var socketId = __halo.registerSocket(function (event) { heard.push(event) })
        await api.hostCall('protocolListen', { socketId: socketId, protocol: 'n1mm', port: 12060 })
        return socketId
      },
      heard: async function () { return heard },
      follow: async function () {
        var claimed = { integrationKey: 'n1mm', dedupeKey: 'n1mm:a1', heardFrom: '10.6.6.6' }
        var socketId = __halo.registerSocket(async function (event) {
          api.hostCall('captureReplace', claimed)
          await api.hostCall('captureDelete', claimed)
          await api.hostCall('captureDelete', claimed)
        })
        await api.hostCall('protocolListen', { socketId: socketId, protocol: 'n1mm', port: 12060 })
        return socketId
      },
      outside: async function () {
        await api.hostCall('captureDelete', { integrationKey: 'n1mm', dedupeKey: 'n1mm:a1', heardFrom: '10.6.6.6' })
      },
    }})
  },
})
''';

void main() {
  requireBundles();

  test('an event the app delivers reaches the listener, and a reload hands its id back to the app', () async {
    final listens = <Map<String, dynamic>>[];
    final host = await ExtensionHost.start(
      kernelSource: bundleSource('kernel'),
      extensions: [ExtensionBundle(key: 'listening', source: _listening('first'))],
      onHostCall: (method, params) async {
        if (method == 'protocolListen') listens.add(params);
        return null;
      },
      userAgent: 'Ham2K-Test/1.0',
      useIsolate: false,
    );
    addTearDown(host.dispose);
    await host.activated;
    final dropped = <int>[];
    host.onSocketsDropped = dropped.addAll;

    final socketId = await host.invokeHook('bench', key: 'listening', method: 'listen', args: const {}) as int;
    expect(listens.single['extensionKey'], 'listening', reason: 'the kernel stamps who is listening');

    host.deliverSocketEvent(socketId, {
      'type': 'message',
      'message': {'type': 'contactinfo'},
      'sender': '192.168.1.20',
    });
    final heard = await host.invokeHook('bench', key: 'listening', method: 'heard', args: const {}) as List;
    expect(heard, [
      {
        'type': 'message',
        'message': {'type': 'contactinfo'},
        'sender': '192.168.1.20',
      },
    ]);

    await host.reloadBundle(ExtensionBundle(key: 'listening', source: _listening('second')));
    expect(await host.invokeHook('bench', key: 'listening', method: 'answer', args: const {}), 'second');
    expect(dropped, [socketId]);
  });

  // The address is what the app holds an edit to: taken from the extension's
  // own params, or left standing after the message, it would say whatever a
  // stranger's message had an extension say.
  test('an edit made while a message is handled carries the address it came from, and any other none', () async {
    final edits = <(String, Object?)>[];
    final host = await ExtensionHost.start(
      kernelSource: bundleSource('kernel'),
      extensions: [ExtensionBundle(key: 'listening', source: _listening('first'))],
      onHostCall: (method, params) async {
        if (method.startsWith('capture')) edits.add((method, params['heardFrom']));
        return null;
      },
      userAgent: 'Ham2K-Test/1.0',
      useIsolate: false,
    );
    addTearDown(host.dispose);
    await host.activated;

    final socketId = await host.invokeHook('bench', key: 'listening', method: 'follow', args: const {}) as int;
    host.deliverSocketEvent(socketId, {
      'type': 'message',
      'message': {'type': 'contactreplace'},
      'sender': '192.168.1.20',
    });
    await host.invokeHook('bench', key: 'listening', method: 'outside', args: const {});
    expect(edits.where((edit) => edit.$2 != null), [('captureReplace', '192.168.1.20'), ('captureDelete', '192.168.1.20')]);
    expect(edits, hasLength(4), reason: 'the edit after an await and the one from a hook are made, and name nobody');
  });
}
