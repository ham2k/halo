// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Skimmer panel through the real runtime: its skimmer opens when a
// layout places the pane, never rendered, and closes when it is removed.
// The app learns that the hook hears placements from the kernel's own list
// of its methods; a list read wrong tells the pane nothing, and it never
// skims.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/panel_service.dart';

class _Service extends ExtensionService {
  _Service(this.runtime);
  final ExtensionHost runtime;

  @override
  ExtensionHost get host => runtime;

  @override
  Future<Map<String, dynamic>> readPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async => {
    'radio': 'B',
    'mode': 'rtty',
    'fromKHz': '14080',
    'toKHz': '14100',
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a placed pane opens its skimmer without a render, and a removed one closes it', () async {
    final calls = <(String, Map<dynamic, dynamic>)>[];
    final host = await ExtensionHost.start(
      kernelSource: File('assets/extensions/kernel.js').readAsStringSync(),
      extensions: [ExtensionBundle(key: 'skimmer', source: File('assets/extensions/skimmer.js').readAsStringSync())],
      onHostCall: (method, args) async {
        calls.add((method, args));
        return null;
      },
    );
    addTearDown(host.dispose);
    final service = _Service(host);
    final panels = PanelService(service);
    addTearDown(panels.dispose);
    await panels.refreshExtensionPanels();
    final skimmer = panels['ext:skimmer:skimmer#1']!;
    expect(skimmer.hearsPlacement, isTrue);

    await service.panelPlacement(
      hookKey: skimmer.hookKey!,
      panelKey: skimmer.panelKey!,
      args: {'instanceId': skimmer.id, 'placed': true, 'visible': false, 'fullSize': false, 'config': await panels.configFor(skimmer)},
    );
    final open = calls.where((c) => c.$1 == 'modemOpen').single.$2;
    expect(open, containsPair('kind', 'rttySkimmer'));
    expect(open, containsPair('radio', 'B'));
    expect(open, containsPair('fromKHz', 14080));
    expect(open, containsPair('toKHz', 14100));

    await service.panelPlacement(
      hookKey: skimmer.hookKey!,
      panelKey: skimmer.panelKey!,
      args: {'instanceId': skimmer.id, 'placed': false, 'visible': false, 'fullSize': false, 'config': const <String, dynamic>{}},
    );
    expect(calls.where((c) => c.$1 == 'modemClose').single.$2['socketId'], open['socketId']);
  });
}
