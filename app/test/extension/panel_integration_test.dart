// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A panel that names an integration of its own extension
// (`PanelDescriptor.integration`): the pane's settings carry the
// integration's switch for the operation and its settings, and each render
// says whether it is on.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/integration_service.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/watcher_service.dart';
import 'package:ham2k_logger/settings/watcher_settings_rows.dart';
import 'package:ham2k_logger/views/dock_host.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:ham2k_logger/views/operation/panel_settings.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

const _poster = WatcherDefinition(
  kind: 'integration',
  hookKey: 'board',
  key: 'poster',
  title: 'Score Poster',
  formFields: [
    {'type': 'field', 'fieldType': 'number', 'key': 'interval', 'label': 'Interval', 'value': 10},
  ],
);

class _Board extends ExtensionServiceWithFakeHost {
  _Board()
    : super(
        FakeExtensionHost({
          'integration:*:getIntegrations': [
            {
              'key': 'board',
              'extensionKey': 'board',
              'ok': true,
              'value': [
                {
                  'key': 'poster',
                  'title': 'Score Poster',
                  'form': [
                    {'type': 'field', 'fieldType': 'number', 'key': 'interval', 'label': 'Interval', 'value': 10},
                  ],
                },
              ],
            },
          ],
        }),
      );

  @override
  List<ExtensionInfo> get availableExtensions => [
    ExtensionInfo(key: 'board', file: 'board.js', source: ExtensionSource.dev, core: false, name: 'Board', hooks: const ['integration', 'panel']),
  ];
}

void main() {
  group('the descriptor', () {
    Map<String, dynamic> entry(Object? integration) => {'hookKey': 'board', 'key': 'scoreboard', 'title': 'Scoreboard', 'integration': ?integration};

    // The id is what the integration's switch and settings are kept under:
    // one built from anything but the panel's own hook key would reach
    // another extension's integration.
    test("names the integration registered under the panel's own hook key", () {
      expect(PanelDefinition.fromExtensionEntry(entry('poster'))!.integrationId, 'integration:board:poster');
      expect(PanelDefinition.fromExtensionEntry(entry(null))!.integrationId, isNull);
    });

    test('an integration that is not a key costs the link, not the panel', () {
      final panel = PanelDefinition.fromExtensionEntry(entry(7));
      expect(panel, isNotNull);
      expect(panel!.integrationId, isNull);
      expect(PanelDefinition.fromExtensionEntry(entry(''))!.integrationId, isNull);
    });
  });

  group("the pane's settings", () {
    // The switch is the operation's own, as its Integrations dialog has it;
    // the settings are the integration's everywhere, as Settings ›
    // Integrations has them. A section that wrote the switch app-wide, or a
    // setting per operation, would make the pane disagree with both.
    test("switch the integration in this operation alone, and keep its settings for every one", () async {
      final h = await makeHaLoServices(extensions: _Board());
      final services = h.services;
      final here = await services.operations.create(stationCall: 'KI2D');
      final there = await services.operations.create(stationCall: 'KI2D');

      final section = PanelIntegrationSettings(_poster, here);
      final (elements, initial) = await section.load(services);
      expect(elements.first, {'type': 'header', 'title': 'Score Poster'});
      expect(initial[section.switchKey], isFalse);
      expect(initial[watcherFieldRowKey(_poster, 'interval')], 10);

      await section.commitChanges(services, initial, {...initial, section.switchKey: true, watcherFieldRowKey(_poster, 'interval'): 5});

      expect(IntegrationService.isOnIn(_poster, await services.operations.get(here.uuid)), isTrue);
      expect(IntegrationService.isOnIn(_poster, await services.operations.get(there.uuid)), isFalse);
      final (_, elsewhere) = await PanelIntegrationSettings(_poster, (await services.operations.get(there.uuid))!).load(services);
      expect(elsewhere[watcherFieldRowKey(_poster, 'interval')], 5);
      expect(elsewhere[PanelIntegrationSettings(_poster, there).switchKey], isFalse);
    });

    // Closing the dialog with the switch where it was must not touch it: the
    // operator may have moved it in the Integrations dialog meanwhile.
    test('a switch left where it was is not written back', () async {
      final h = await makeHaLoServices(extensions: _Board());
      final services = h.services;
      final here = await services.operations.create(stationCall: 'KI2D');
      final section = PanelIntegrationSettings(_poster, here);
      final (_, initial) = await section.load(services);

      await services.integrations.setOn(_poster, here.uuid, true);
      await section.commitChanges(services, initial, {...initial});
      expect(IntegrationService.isOnIn(_poster, await services.operations.get(here.uuid)), isTrue);
    });

    // Pane options keep each edit as it is made. An edit that went the
    // panel's way would land in the panel's own config, where the
    // integration never reads it.
    test("Pane options' edits switch the integration and keep its settings, and an untouched one writes nothing", () async {
      final h = await makeHaLoServices(extensions: _Board());
      final services = h.services;
      final here = await services.operations.create(stationCall: 'KI2D');
      final section = PanelIntegrationSettings(_poster, here);
      final interval = watcherFieldRowKey(_poster, 'interval');

      expect(await section.commitEdit(services, section.switchKey, true, previous: false), isTrue);
      expect(IntegrationService.isOnIn(_poster, await services.operations.get(here.uuid)), isTrue);
      expect(await section.commitEdit(services, interval, 10, previous: 10), isFalse);
      expect(await section.commitEdit(services, interval, 5, previous: 10), isTrue);
      final (_, values) = await section.load(services);
      expect(values[interval], 5);
    });
  });

  // A visitor arranges panes and changes their settings; which integrations are on, and how they
  // are set, is the owner's (docs/design/kiosk.md § Integrations).
  testWidgets("in kiosk mode, the pane's settings leave the integration out", (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final h = await makeHaLoServices(extensions: _Board());
    final services = h.services;
    await h.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await h.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await services.integrations.refresh();
    final here = await services.operations.create(stationCall: 'KI2D');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: here.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final panel = PanelDefinition.fromExtensionEntry(const {'hookKey': 'board', 'key': 'scoreboard', 'title': 'Scoreboard', 'integration': 'poster'})!;
    final view = tester.state<State<OperationView>>(find.byType(OperationView)) as DockHost;
    expect(view.paneIntegrationOf(panel), isNotNull);
    await services.kiosk.start(pin: '2468', operationUuid: here.uuid, canLog: true);
    expect(view.paneIntegrationOf(panel), isNull);
    expect(view.panelIntegrationOf(panel), isNotNull, reason: 'the pane still shows whether it is on');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  group('each render', () {
    Operation operation({required bool on}) => Operation(
      uuid: 'op-1',
      data: const {'stationCall': 'N0DEV'},
      localData: {
        IntegrationService.localDataKey: [if (on) _poster.id],
      },
    );

    Future<void> pump(WidgetTester tester, _Panels panels, {Operation? operation, WatcherDefinition? integration = _poster}) => tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: DockPaneVisibility(
              visible: true,
              child: ExtensionPanel(
                panel: const PanelDefinition(
                  id: 'ext:board:scoreboard',
                  title: 'Scoreboard',
                  source: PanelSource.extension,
                  hookKey: 'board',
                  panelKey: 'scoreboard',
                  integration: 'poster',
                ),
                panels: panels,
                integration: integration,
                renderContext: PanelRenderContext(operation: operation, qsoCount: 0),
              ),
            ),
          ),
        ),
      ),
    );

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
    }

    // The panel is the integration's face: a render that did not hear the
    // switch move would go on showing "posting" after it stopped.
    testWidgets('says whether the integration is on, and renders again when it is switched', (tester) async {
      final panels = _Panels();
      await pump(tester, panels, operation: operation(on: false));
      await settle(tester);
      expect(panels.renders, [('initial', false)]);

      await pump(tester, panels, operation: operation(on: true));
      await settle(tester);
      expect(panels.renders.last, ('integration', true));
    });

    testWidgets('outside an operation, says nothing of it', (tester) async {
      final panels = _Panels();
      await pump(tester, panels, operation: null);
      await settle(tester);
      expect(panels.renders, [('initial', null)]);
      expect(panels.argsSeen.single.containsKey('integrationOn'), isFalse);
    });

    // Chasing hands its panes a stand-in operation with an empty uuid,
    // holding Chasing's own switches. Its panes' settings offer no switch,
    // so a render there that said the integration was on would describe a
    // state the operator cannot change from the pane.
    testWidgets("in Chasing, says nothing of it, though Chasing's own switch has it on", (tester) async {
      final panels = _Panels();
      final standIn = Operation(
        uuid: '',
        data: const {'stationCall': 'N0DEV'},
        localData: {
          IntegrationService.localDataKey: [_poster.id],
        },
      );
      await pump(tester, panels, operation: standIn);
      await settle(tester);
      expect(panels.renders, [('initial', null)]);
    });
  });
}

class _Panels extends PanelService {
  _Panels() : super(_Src());
  final renders = <(String, bool?)>[];
  final argsSeen = <Map<String, dynamic>>[];
  @override
  Future<Map<String, dynamic>?> render(PanelDefinition panel, Map<String, dynamic> args) async {
    argsSeen.add(args);
    renders.add((args['reason'] as String, args['integrationOn'] as bool?));
    return {'kind': 'markdown', 'content': 'ok'};
  }
}

class _Src implements PanelExtensionSource {
  @override
  final ValueNotifier<int> runtimeGeneration = ValueNotifier(0);
  @override
  Future<List<Map<String, dynamic>>?> getExtensionPanels() async => const [];
  @override
  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args}) async => null;
  @override
  Future<Map<String, dynamic>> readPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async => const {};
  @override
  Future<void> forgetPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async {}
}
