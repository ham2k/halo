// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.showPanel` and `host.showFullSize` put a pane in front of the
// operator, so the host takes them only from a panel's `onEvent` answering a
// click: the kernel stamps the call (`duringPanelEvent`) and the host reads
// nothing else. A drag's steps, a zoom or a pointer resting on a map are
// events too, and none of them is the operator asking for a pane; stamped as
// clicks, a slider would open one on every step. Driven through the REAL
// kernel, by a hand-written bundle.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

/// A button and a slider, each asking for its own placement full size from its event.
const asker = r'''
  globalThis.__halo.defineExtension({
    key: 'asker',
    name: 'asker',
    version: '0.0.1',
    onActivation(api) {
      api.registerHook('panel', {
        hook: {
          getPanels: async () => [{ key: 'p', title: 'Asker' }],
          render: async () => ({
            kind: 'scene',
            scene: {
              version: 1, width: 200, height: 40, values: { level: 0 },
              layers: [{ id: 'bg', x: 0, y: 0, width: 200, height: 20, svg: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 20"><rect width="200" height="20" fill="#000"/></svg>' }],
              controls: [
                { id: 'go', kind: 'button', label: 'Go', event: 'go', x: 0, y: 0, width: 200, height: 20 },
                { id: 'level', kind: 'slider', label: 'Level', event: 'level', value: 'level', min: 0, max: 100, continuous: true, x: 0, y: 20, width: 200, height: 20 },
              ],
            },
          }),
          onEvent: async (args) => {
            await api.hostCall('showFullSize', { instanceId: args.instanceId, show: true, tag: args.event.phase });
            return { values: {} };
          },
        },
      });
    },
  });
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a click is stamped as the operator asking; a drag\'s steps are not', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final extensions = (await tester.runAsync(() async {
      final service = ExtensionService()..settings = await SettingsService.load();
      prepareExtensionServiceForTest(service);
      await service.setDevBundles({
        'asker': (source: asker, info: ExtensionInfo(key: 'asker', file: 'asker.js', source: ExtensionSource.dev, core: true, name: 'asker')),
      });
      return service;
    }))!;
    final panels = PanelService(extensions);
    // What the host is told, by phase: the stamp is the kernel's, never the bundle's.
    final stamps = <(Object?, Object?)>[];
    extensions.fullSizeRequests = (_, params) {
      stamps.add((params['tag'], params['duringPanelEvent']));
      return {'accepted': true};
    };
    await tester.runAsync(panels.refreshExtensionPanels);
    final panel = panels.catalog.singleWhere((p) => p.panelKey == 'p');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 200,
              height: 300,
              child: ExtensionPanel(panel: panel, panels: panels, renderContext: const PanelRenderContext()),
            ),
          ),
        ),
      ),
    );
    Future<void> bridgeUntil(bool Function() delivered) async {
      for (var i = 0; i < 500 && !delivered(); i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
        await tester.pump();
      }
    }

    await bridgeUntil(() => find.bySemanticsLabel('Go').evaluate().isNotEmpty);
    await tester.tap(find.bySemanticsLabel('Go'));
    await bridgeUntil(() => stamps.isNotEmpty);
    expect(stamps.single.$2, isTrue, reason: 'answering a click');

    stamps.clear();
    final drag = await tester.startGesture(tester.getCenter(find.bySemanticsLabel('Level')) - const Offset(60, 0));
    await drag.moveBy(const Offset(40, 0));
    await tester.pump();
    await drag.moveBy(const Offset(40, 0));
    await bridgeUntil(() => stamps.any((stamp) => stamp.$1 == 'change'));
    await drag.up();
    await bridgeUntil(() => stamps.any((stamp) => stamp.$1 != 'change'));
    expect(stamps.where((stamp) => stamp.$1 == 'change').map((stamp) => stamp.$2), everyElement(isFalse), reason: 'a drag\'s step is no click');
    expect(stamps.where((stamp) => stamp.$1 != 'change').map((stamp) => stamp.$2), everyElement(isTrue), reason: 'its release is');

    await tester.pumpWidget(const SizedBox());
    panels.dispose();
  });
}
