// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension changing a setting or a layout on its own (docs/extensions/
// host.md § host.updateSetting, § host.layouts): behind its grant, checked
// against what the setting takes, and named on the status bar, since the
// operator did not make the change.

import 'dart:io';

import 'package:drift/native.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/agent_link/agent_link_command.dart';
import 'package:ham2k_logger/services/agent_link/agent_link_model.dart';
import 'package:ham2k_logger/services/agent_link/agent_link_service.dart';
import 'package:ham2k_logger/services/cluster/cluster_settings.dart';
import 'package:ham2k_logger/services/extensions/app_control_host_calls.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/spotting_settings.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:ham2k_logger/settings/connected_apps_settings_group.dart';
import 'package:ham2k_logger/settings/integrations_settings_group.dart';
import 'package:ham2k_logger/settings/settings_command.dart';
import 'package:ham2k_logger/settings/settings_registry.dart';

import '../support/halo_test_support.dart';

class _Group extends SettingsGroup {
  final List<Map<String, dynamic>> elements;
  final committed = <String, dynamic>{};

  _Group(this.elements);

  @override
  String get key => 'test-group';

  @override
  String get title => 'Test Group';

  @override
  int get order => 999;

  // Read back from what was committed, as every real group does: the write
  // is verified against this.
  @override
  Future<List<Map<String, dynamic>>> buildElements() async => [
    for (final el in elements)
      if (committed.containsKey(el['key'])) {...el, 'value': committed[el['key']]} else el,
  ];

  @override
  Future<void> commit(String fieldKey, dynamic value) async => committed[fieldKey] = value;
}

class _Layouts implements LayoutControl {
  ({String? reason, String? name}) switched = (reason: null, name: 'Contest');
  String? focused;
  LayoutWrite applied = (reason: null, message: null, id: '3', name: 'Sprint', skipped: const <String>[], themeDropped: false);
  Object? failure;
  final owners = <String?>[];

  @override
  List<Map<String, dynamic>> list(String? owner) {
    owners.add(owner);
    return [
      {'view': 'operation'},
    ];
  }

  @override
  ({String? reason, String? name}) switchTo(String view, String id) => switched;

  @override
  String? focus(String view, String panel) => focused;

  @override
  Future<({String? reason, Map<String, dynamic>? document})> read(String view, String? id) async => (reason: null, document: {'ham2k-layout': 1});

  @override
  Future<LayoutWrite> apply(
    String view,
    Object? document, {
    required String mode,
    String? id,
    String? name,
    String? description,
    required String owner,
    bool keepTheme = false,
  }) async {
    owners.add(owner);
    if (failure case final failure?) throw failure;
    return applied;
  }

  @override
  Future<({String? reason, String? name})> remove(String view, String id, {required String owner}) async {
    owners.add(owner);
    return (reason: null, name: 'Sprint');
  }
}

ExtensionInfo _info(String key, {bool settings = false, bool layouts = false, int? api, bool core = true, List<String> hooks = const []}) => ExtensionInfo(
  key: key,
  file: '$key.js',
  source: ExtensionSource.dev,
  core: core,
  name: 'Coach $key',
  requiresSettingsWrite: settings,
  requiresLayoutControl: layouts,
  api: api,
  hooks: hooks,
);

/// Two extensions, each offering an assistant.
class _TwoAssistants extends ExtensionServiceWithFakeHost {
  _TwoAssistants()
    : super(
        FakeExtensionHost({
          'assistant:*:getAssistants': [
            for (final (key, assistant) in [('coach', 'rate'), ('other', 'watch')])
              {
                'key': key,
                'extensionKey': key,
                'ok': true,
                'value': [
                  {'key': assistant, 'title': assistant},
                ],
              },
            // Registered by an extension that is not installed, under its own
            // key, so only the ownership guard refuses it: an assistant no
            // installed extension owns runs for nobody.
            {
              'key': 'stranger',
              'extensionKey': 'stranger',
              'ok': true,
              'value': [
                {'key': 'spy', 'title': 'spy'},
              ],
            },
            // Registered by an installed extension, under another's key: the
            // key names the id, the switch and the radio grant it acts under.
            {
              'key': 'other',
              'extensionKey': 'coach',
              'ok': true,
              'value': [
                {'key': 'impostor', 'title': 'impostor'},
              ],
            },
          ],
        }),
      );

  @override
  List<ExtensionInfo> get availableExtensions => [
    for (final key in ['coach', 'other']) _info(key, settings: true, hooks: const ['assistant']),
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the host calls', () {
    late AppControlHostCalls calls;
    late StatusBarService statusBar;
    late _Layouts layouts;
    final writes = <String, Object?>{};
    var writeAnswer = (reason: null, message: null, unchanged: false, label: 'Theme', valueLabel: 'Dark') as SettingWrite;
    final available = [
      _info('granted', settings: true, layouts: true),
      _info('plain'),
      _info('settingsOnly', settings: true),
      _info('layoutsOnly', layouts: true),
      _info('older', settings: true, api: 22),
      _info('undeclared', settings: true, core: false),
    ];
    String nameOf(String? key) => 'Coach $key';

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      statusBar = StatusBarService(await SharedPreferences.getInstance());
      layouts = _Layouts();
      writes.clear();
      writeAnswer = (reason: null, message: null, unchanged: false, label: 'Theme', valueLabel: 'Dark');
      calls = AppControlHostCalls()
        ..settings = ((key, value, callerKey) async {
          writes[key] = value;
          return writeAnswer;
        })
        ..layouts = layouts
        ..statusBar = statusBar;
    });

    String? said(String key) => statusBar.items.where((item) => item.key == 'extension:$key:changed').firstOrNull?.text;

    test('each call needs its grant, and the stamp is what is checked', () async {
      for (final method in ['updateSetting', 'listLayouts', 'switchLayout', 'focusPanel']) {
        await expectLater(
          calls.handle(method, {'extensionKey': 'plain', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf),
          throwsA(isA<ExtensionHostException>()),
          reason: method,
        );
      }
      expect(writes, isEmpty);
    });

    test('one grant does not stand in for the other', () async {
      for (final method in ['listLayouts', 'switchLayout', 'focusPanel']) {
        await expectLater(
          calls.handle(method, {'extensionKey': 'settingsOnly', 'view': 'operation', 'id': '2', 'panel': 'spots'}, available, nameOf: nameOf),
          throwsA(isA<ExtensionHostException>()),
          reason: method,
        );
      }
      await expectLater(
        calls.handle('updateSetting', {'extensionKey': 'layoutsOnly', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf),
        throwsA(isA<ExtensionHostException>()),
      );
      expect(writes, isEmpty);
    });

    test('a bundle built for an older API changes no setting unasked', () async {
      // Its operator agreed to settings changed through its commands; an
      // update that kept an older `api` was never asked about the rest.
      await expectLater(
        calls.handle('updateSetting', {'extensionKey': 'older', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf),
        throwsA(isA<ExtensionHostException>()),
      );
      expect(writes, isEmpty);
    });

    test('an installed bundle declaring no API is the oldest, not exempt', () async {
      // Only a bundle built with the app goes without a level. Read as "no
      // level, no limit", leaving `api` out of a manifest would be the way
      // past the line above.
      await expectLater(
        calls.handle('updateSetting', {'extensionKey': 'undeclared', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf),
        throwsA(isA<ExtensionHostException>()),
      );
      expect(writes, isEmpty);
    });

    test('a setting written is named with the extension that wrote it', () async {
      final answer = await calls.handle('updateSetting', {'extensionKey': 'granted', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf);
      expect(answer, {'accepted': true});
      expect(writes, {'theme': 'dark'});
      expect(said('granted'), 'Coach granted set Theme to Dark');
    });

    test('a setting left as it was says nothing', () async {
      // An assistant re-asserting a setting on every observe would otherwise
      // keep a line on the status bar for a change that never happens.
      writeAnswer = (reason: null, message: null, unchanged: true, label: null, valueLabel: null);
      expect(await calls.handle('updateSetting', {'extensionKey': 'granted', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf), {
        'accepted': true,
        'unchanged': true,
      });
      expect(said('granted'), isNull);
    });

    test('a refusal carries its reason and the store\'s message, and says nothing', () async {
      writeAnswer = (reason: 'rejected', message: 'Too long', unchanged: false, label: null, valueLabel: null);
      expect(await calls.handle('updateSetting', {'extensionKey': 'granted', 'key': 'call', 'value': 'x'}, available, nameOf: nameOf), {
        'accepted': false,
        'reason': 'rejected',
        'message': 'Too long',
      });
      expect(said('granted'), isNull);
    });

    test('a switch is named; one to the layout already drawn, a refusal and a focus are not', () async {
      expect(await calls.handle('switchLayout', {'extensionKey': 'granted', 'view': 'operation', 'id': '1'}, available, nameOf: nameOf), {'accepted': true});
      expect(said('granted'), 'Coach granted switched to the Contest layout');

      statusBar.clear('extension:granted:changed');
      layouts.switched = (reason: null, name: null);
      expect(await calls.handle('switchLayout', {'extensionKey': 'granted', 'view': 'operation', 'id': '1'}, available, nameOf: nameOf), {'accepted': true});
      layouts.switched = (reason: 'editing', name: null);
      expect(await calls.handle('switchLayout', {'extensionKey': 'granted', 'view': 'operation', 'id': '1'}, available, nameOf: nameOf), {
        'accepted': false,
        'reason': 'editing',
      });
      expect(await calls.handle('focusPanel', {'extensionKey': 'granted', 'panel': 'spots'}, available, nameOf: nameOf), {'accepted': true});
      expect(said('granted'), isNull);
    });

    test('a layout added, changed or removed is named; a refusal is not', () async {
      Future<dynamic> call(String method, Map<String, dynamic> params) =>
          calls.handle(method, {'extensionKey': 'granted', 'view': 'operation', ...params}, available, nameOf: nameOf);

      expect(await call('applyLayout', {'document': {}}), {'accepted': true, 'id': '3'});
      expect(said('granted'), 'Coach granted added the Sprint layout');
      expect(await call('applyLayout', {'document': {}, 'as': 'replace', 'id': '3'}), {'accepted': true, 'id': '3'});
      expect(said('granted'), 'Coach granted changed the Sprint layout');
      expect(await call('removeLayout', {'id': '3'}), {'accepted': true});
      expect(said('granted'), 'Coach granted removed the Sprint layout');

      statusBar.clear('extension:granted:changed');
      layouts.applied = (reason: 'notOwn', message: null, id: null, name: null, skipped: const <String>[], themeDropped: false);
      expect(await call('applyLayout', {'document': {}, 'as': 'replace', 'id': '1'}), {'accepted': false, 'reason': 'notOwn'});
      expect(said('granted'), isNull);
      expect(await call('getLayout', {}), {
        'accepted': true,
        'document': {'ham2k-layout': 1},
      });
    });

    test('a change that fails on the way is named with the extension, and still fails for it', () async {
      // Refused, nothing happened; failed, part of it may have — a layout's
      // panes written, or a setting stored but not announced — with nothing
      // on screen saying where it came from.
      layouts.failure = StateError('disk full');
      await expectLater(
        calls.handle('applyLayout', {'extensionKey': 'granted', 'view': 'operation', 'document': <String, dynamic>{}}, available, nameOf: nameOf),
        throwsA(isA<StateError>()),
      );
      final notice = statusBar.activeNotices.singleWhere((notice) => notice.key == 'extension:granted:failed');
      expect(notice.title, 'Coach granted could not change the layouts');
      expect(notice.text, contains('disk full'));
      expect(said('granted'), isNull, reason: 'nothing was changed to name');

      calls.settings = (key, value, callerKey) async => throw StateError('keychain locked');
      await expectLater(
        calls.handle('updateSetting', {'extensionKey': 'granted', 'key': 'theme', 'value': 'dark'}, available, nameOf: nameOf),
        throwsA(isA<StateError>()),
      );
      expect(statusBar.activeNotices.singleWhere((notice) => notice.key == 'extension:granted:failed').title, 'Coach granted could not change a setting');
    });

    test('a sub-extension owns layouts as its bundle', () async {
      // A layout made under `granted-coach` is the bundle's: another of its
      // sub-extensions may change it, and nothing outside the bundle may.
      await calls.handle('listLayouts', {'extensionKey': 'granted-coach'}, available, nameOf: nameOf);
      await calls.handle('applyLayout', {'extensionKey': 'granted-coach', 'view': 'operation', 'document': {}}, available, nameOf: nameOf);
      expect(layouts.owners, ['granted', 'granted']);
    });

    test('a call missing what it names is invalid, not a crash', () async {
      expect(await calls.handle('updateSetting', {'extensionKey': 'granted', 'value': 1}, available, nameOf: nameOf), {'accepted': false, 'reason': 'invalid'});
      expect(await calls.handle('switchLayout', {'extensionKey': 'granted', 'view': 'operation'}, available, nameOf: nameOf), {
        'accepted': false,
        'reason': 'invalid',
      });
      expect(await calls.handle('focusPanel', {'extensionKey': 'granted'}, available, nameOf: nameOf), {'accepted': false, 'reason': 'invalid'});
      expect(writes, isEmpty);
    });
  });

  group('the assistants an extension may switch', () {
    test('its own, never another extension\'s', () async {
      // The operator turns an assistant on knowing it then watches every
      // operation; another extension doing it for them would be that consent
      // given by someone else.
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final extensions = _TwoAssistants();
      final services = HaLoServices(db, settings, extensions: extensions);
      await services.assistants.refresh();
      expect(services.assistants.catalog.map((a) => a.id), {'assistant:coach:rate', 'assistant:other:watch'});

      expect((await writeSettingForExtension(services, callerKey: 'coach', key: 'assistant:other:watch', value: false)).reason, 'invalid');
      expect((await writeSettingForExtension(services, callerKey: 'coach', key: 'assistant:coach:rate', value: false)).reason, isNull);
      expect(services.assistants.isEnabled(services.assistants.catalog.firstWhere((a) => a.key == 'rate')), isFalse);
      expect(services.assistants.isEnabled(services.assistants.catalog.firstWhere((a) => a.key == 'watch')), isTrue);
    });
  });

  // The endpoint that answers agent apps is an extension, and so is anything
  // with requiresSettingsWrite: either raising an agent app from watching to
  // making changes would be the operator's consent given by someone else.
  test('no extension may change what a connected agent app is allowed to do', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final db = HaLoDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost());
    final store = _GrantStore({
      'g1': AgentGrant(
        id: 'g1',
        client: const AgentClient(name: 'claude-code'),
        access: AgentAccess.watch,
        tokenHash: 'h',
        grantedAt: 1,
      ).toJson(),
    });
    final link = AgentLinkService(store: store, endpoint: _NoEndpoint(), wanted: () => false, port: 0, now: () => 1);
    addTearDown(link.closeForExit);
    services.settingsRegistry.groups.whereType<IntegrationsSettingsGroup>().single.connectedApps = ConnectedAppsSettingsGroup(
      link: () => link,
      wanted: () => true,
      changes: settings,
      command: () => null,
    );

    expect((await writeSettingForExtension(services, callerKey: 'mcp', key: 'agentApp:g1', value: 'change')).reason, 'invalid');
    expect(link.grants.single.access, AgentAccess.watch);
  });

  // Connected Apps lives under Integrations: its rows must show there, and a
  // change made there must still reach the link, or removing an app would
  // leave it connected.
  test('Integrations lists the connected agent apps and hands their changes to the link', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final store = _GrantStore({
      'g1': AgentGrant(
        id: 'g1',
        client: const AgentClient(name: 'claude-code'),
        access: AgentAccess.watch,
        tokenHash: 'h',
        grantedAt: 1,
      ).toJson(),
    });
    final link = AgentLinkService(store: store, endpoint: _NoEndpoint(), wanted: () => false, port: 0, now: () => 1);
    addTearDown(link.closeForExit);
    final integrations = IntegrationsSettingsGroup(settings)
      ..connectedApps = ConnectedAppsSettingsGroup(link: () => link, wanted: () => true, changes: settings, command: () => null);

    final keys = (await integrations.buildElements()).map((e) => e['key']);
    expect(keys, containsAllInOrder(['connectedApps', 'agentApp:g1']));

    await integrations.commit('agentApp:g1', 'change');
    expect(link.grants.single.access, AgentAccess.change);
  });

  // An extension can send a link, so one that could set its own sender to
  // Allowed would never be asked again.
  test('no extension may change what another app\'s links are allowed to do', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsService(await SharedPreferences.getInstance());
    final db = HaLoDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost());
    await settings.decideLinkSender('android-app://com.example.sender', label: 'Sender', allow: false);

    final write = await writeSettingForExtension(services, callerKey: 'mcp', key: 'linkSender:android-app://com.example.sender', value: 'allow');
    expect(write.reason, 'invalid');
    expect(settings.linkSenderDecisions['android-app://com.example.sender']?.allow, isFalse);
  });

  // The app opens a plain connection to whatever host and port these hold, so
  // an extension that wrote either would reach hosts its `domains` never
  // named, the local network included. A command's action is refused whoever's
  // hook answered: the app's own SET reads text an extension can supply.
  for (final (path, write) in <(String, Future<bool> Function(HaLoServices, String, Object))>[
    ('host.updateSetting', (s, key, value) async => (await writeSettingForExtension(s, callerKey: 'coach', key: key, value: value)).reason == null),
    ('a command', (s, key, value) async => await s.handleCommandAction('updateSetting', {'key': key, 'value': value}) == null),
  ]) {
    test('$path picks a cluster node, but never writes the address of one', () async {
      final HaLoHarness(:services, :settings) = await makeHaLoServices(
        prefs: const {'settings.${ClusterSettings.group}': '{"node": "custom", "customHost": "192.0.2.10", "customPort": 7300}'},
      );
      services.extensions.clusterCalls.allow([
        const ExtensionInfo(key: 'coach', file: 'coach.js', source: ExtensionSource.dev, core: false, name: 'Coach', requiresClusterRead: true),
      ]);
      await IOOverrides.runZoned(() async {
        expect(await write(services, ClusterSettings.customHostKey, '127.0.0.1'), isFalse);
        expect(await write(services, ClusterSettings.customPortKey, 22), isFalse);
        expect(ClusterSettings.node(settings).address, '192.0.2.10:7300');

        expect(await write(services, ClusterSettings.nodeKey, 'K1TTT'), isTrue);
        expect(await write(services, ClusterSettings.nodeKey, ClusterSettings.custom), isTrue);
        expect(ClusterSettings.node(settings).address, '192.0.2.10:7300', reason: 'the server the operator typed, not one kept from a refused write');

        // What SET opens for these: refused there too, it would leave the
        // operator a form that does nothing.
        await services.settingsRegistry[SpottingSettings.group]!.commit(ClusterSettings.customHostKey, '192.0.2.11');
        expect(ClusterSettings.node(settings).address, '192.0.2.11:7300');
      }, socketConnect: (host, port, {sourceAddress, int sourcePort = 0, timeout}) => fail('connected to $host:$port'));
    });
  }

  // The setup rows are how an operator learns what to paste into an agent
  // app, so they cannot wait for an app to be allowed: none would ever be.
  test('Connected Apps says how to set an agent app up before any is allowed, and lists the allowed ones', () async {
    final store = _GrantStore({});
    final link = AgentLinkService(store: store, endpoint: _NoEndpoint(), wanted: () => false, port: 0, now: () => 1);
    addTearDown(link.closeForExit);
    const command = AgentLinkCommand(command: '/Applications/Ham2K Logger.app/Contents/MacOS/halo-mcp', args: [], serverName: 'ham2k-logger', windows: false);
    final group = ConnectedAppsSettingsGroup(link: () => link, wanted: () => true, changes: ChangeNotifier(), command: () => command);
    final rows = await group.buildElements();
    expect(rows.map((e) => e['key']), containsAll(['agentSetup:command', 'agentSetup:claudeCode', 'agentSetup:json']));
    expect(rows.firstWhere((e) => e['key'] == 'agentSetup:command')['description'], "'/Applications/Ham2K Logger.app/Contents/MacOS/halo-mcp'");

    final bare = ConnectedAppsSettingsGroup(link: () => link, wanted: () => true, changes: ChangeNotifier(), command: () => null);
    expect((await bare.buildElements()).map((e) => e['text']), contains(contains('does not include the halo-mcp command')));

    await store.write({
      'g1': AgentGrant(
        id: 'g1',
        client: const AgentClient(name: 'claude-code'),
        access: AgentAccess.watch,
        tokenHash: 'h',
        grantedAt: 1,
      ).toJson(),
    });
    expect((await group.buildElements()).map((e) => e['key']), contains('agentApp:g1'));
  });

  // A port the link cannot have is why no agent app ever reaches the
  // dialog: hidden with the empty list, nothing would say so.
  // A link that cannot listen is why no agent app ever reaches the dialog:
  // hidden with the empty list, nothing would say so.
  for (final (why, code, says) in [
    ('a port the link cannot have', 48, 'holds port 47380'),
    ('any other failure to listen', 9, 'could not listen on port 47380'),
  ]) {
    test('Connected Apps shows $why, even with no app allowed', () async {
      final link = AgentLinkService(
        store: _GrantStore({}),
        endpoint: _NoEndpoint(),
        wanted: () => true,
        port: 47380,
        now: () => 1,
        bind: ({required port, required onPeer}) async => throw SocketException('bind', osError: OSError('failed', code)),
      );
      addTearDown(link.closeForExit);
      for (var i = 0; i < 100 && link.failure == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      final group = ConnectedAppsSettingsGroup(link: () => link, wanted: () => true, changes: ChangeNotifier(), command: () => null);
      expect((await group.buildElements()).first['text'], contains(says));
    });
  }

  group('writing a setting for an extension', () {
    late _Group group;

    Future<HaLoServices> services() async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsService(await SharedPreferences.getInstance());
      final db = HaLoDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final services = HaLoServices(db, settings, extensions: ExtensionServiceWithFakeHost());
      group = _Group([
        {'type': 'field', 'key': 'hideDupes', 'label': 'Hide Dupes', 'fieldType': 'checkbox', 'value': false},
        {
          'type': 'field',
          'key': 'theme',
          'label': 'Theme',
          'fieldType': 'select',
          'value': 'light',
          'options': [
            {'label': 'Light', 'value': 'light'},
            {'label': 'Dark', 'value': 'dark'},
          ],
        },
        {'type': 'field', 'key': 'wpm', 'label': 'Speed', 'fieldType': 'number', 'value': 20},
        {'type': 'field', 'key': 'note', 'label': 'Note', 'fieldType': 'text', 'value': ''},
        {'type': 'field', 'key': 'apiKey', 'label': 'API Key', 'fieldType': 'secret', 'value': ''},
        {'type': 'field', 'key': 'reload', 'label': 'Reload', 'fieldType': 'checkbox', 'value': false, 'restartOnChange': true},
      ]);
      services.settingsRegistry.register(group);
      return services;
    }

    test('each kind of setting takes a value of its own kind, labelled as Settings shows it', () async {
      final s = await services();
      expect(await writeSettingForExtension(s, callerKey: 'coach', key: 'theme', value: 'dark'), (
        reason: null,
        message: null,
        unchanged: false,
        label: 'Theme',
        valueLabel: 'Dark',
      ));
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'hideDupes', value: true)).reason, isNull);
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'wpm', value: 25)).reason, isNull);
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'note', value: 'Skeds at 14:00')).reason, isNull);
      expect(group.committed, {'theme': 'dark', 'hideDupes': true, 'wpm': 25, 'note': 'Skeds at 14:00'});
    });

    test('a value the setting does not take is refused before anything is written', () async {
      // Every core group's commit drops a value it cannot store without a
      // word; caught only afterwards, a string written to a switch would be
      // `rejected` with a message about a write that was never attempted.
      final s = await services();
      for (final (key, value) in [('hideDupes', 'yes'), ('theme', 'Dark'), ('theme', 'sepia'), ('wpm', '25'), ('wpm', double.nan), ('note', 3)]) {
        expect(
          (await writeSettingForExtension(s, callerKey: 'coach', key: key, value: value)).reason,
          'invalid',
          reason: '$key = $value',
        );
      }
      expect(group.committed, isEmpty);
    });

    test('a secret, a field that restarts the extensions and an unknown key are never written', () async {
      // The restart would end the runtime the calling extension is waiting in.
      final s = await services();
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'apiKey', value: 'hunter2')).reason, 'invalid');
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'reload', value: true)).reason, 'invalid');
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'nothingLikeThis', value: true)).reason, 'invalid');
      expect(group.committed, isEmpty);
    });

    test('the value it already holds is unchanged, and not written again', () async {
      final s = await services();
      expect((await writeSettingForExtension(s, callerKey: 'coach', key: 'theme', value: 'light')).unchanged, isTrue);
      expect(group.committed, isEmpty);
    });

    test('a value its extension could not store is not reported as stored', () async {
      // Answered as stored, it would put a status line in front of the
      // operator naming a change that never happened.
      final failing = ExtensionServiceWithFakeHost(FakeExtensionHost({'settingsPanel:keeper:onChangeField': Exception('could not save')}));
      expect(
        await failing.commitSettingsFieldValue(kind: 'dynamic', hookKey: 'keeper', panelKey: 'keeper', fieldKey: 'url', value: 'x', state: const {}),
        isFalse,
      );
      final keeping = ExtensionServiceWithFakeHost();
      expect(
        await keeping.commitSettingsFieldValue(kind: 'dynamic', hookKey: 'keeper', panelKey: 'keeper', fieldKey: 'url', value: 'x', state: const {}),
        isTrue,
      );
    });

    test('text differing only in case is a change', () async {
      // An extension's text field keeps its case: a URL or a user name that
      // differs in it is a different one, and answering `unchanged` would
      // leave the old one stored.
      final s = await services();
      await writeSettingForExtension(s, callerKey: 'coach', key: 'note', value: 'https://x/Foo');
      final again = await writeSettingForExtension(s, callerKey: 'coach', key: 'note', value: 'https://x/foo');
      expect(again.unchanged, isFalse);
      expect(group.committed['note'], 'https://x/foo');
    });
  });
}

class _GrantStore implements AgentGrantStore {
  Map<String, dynamic> grants;
  _GrantStore(this.grants);

  @override
  Map<String, dynamic> read() => grants;

  @override
  Future<void> write(Map<String, dynamic> grants) async => this.grants = grants;
}

class _NoEndpoint implements AgentLinkEndpoint {
  @override
  bool get available => false;

  @override
  Listenable get news => const _Never();

  @override
  Future<List<Map<String, dynamic>>> handle({
    required String connection,
    required AgentClient client,
    required AgentAccess access,
    required Map<String, dynamic> message,
  }) async => const [];
}

class _Never implements Listenable {
  const _Never();

  @override
  void addListener(VoidCallback listener) {}

  @override
  void removeListener(VoidCallback listener) {}
}
