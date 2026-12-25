// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Settings → Developer → Extension Folders
// (docs/extensions/plain-scripts.md). Everything for someone writing an
// extension sits behind Developer Mode, here and not in the Extensions
// panel; and a folder whose extension is not running says why on its row,
// which for a hand-written file is the only build output there is.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/bundle_storage_io.dart';
import 'package:ham2k_logger/services/extensions/dev_folders/extension_dev_folders.dart';
import 'package:ham2k_logger/services/extensions/dev_folders/extension_dev_folders_wiring.dart';
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/views/settings/developer_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

Future<void> _pumpPanel(WidgetTester tester, HaLoServices services) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(body: DeveloperPanel(services: services)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('halo-ext-folder-panel');
    addTearDown(() => dir.deleteSync(recursive: true));
  });

  /// The app's services with the folders service a desktop boot builds, and
  /// [linked] already on record as a previous session left it.
  Future<(HaLoServices, ExtensionDevFolders)> boot({List<String> linked = const []}) async {
    final services = (await makeHaLoServices(extensions: ExtensionServiceWithFakeHost(FakeExtensionHost(const {})))).services;
    services.extensions.debugInstalledStore = InstalledExtensions(
      builtInKeys: () => const {},
      hostSharedModules: const {},
      storage: FileBundleStorage(root: Directory('${dir.path}/store')..createSync()),
    );
    await services.settings.prefs.setString(
      'extensionDevFolders',
      jsonEncode([
        for (final path in linked) {'path': path},
      ]),
    );
    final folders = ExtensionDevFolders(extensions: services.extensions, settings: services.settings, changes: (_) => const Stream.empty());
    addTearDown(folders.dispose);
    debugSetExtensionDevFolders(services, folders);
    return (services, folders);
  }

  testWidgets('is offered only in Developer Mode', (tester) async {
    final (services, _) = (await tester.runAsync(boot))!;

    await _pumpPanel(tester, services);
    expect(find.text('Link a Folder…'), findsNothing);

    await tester.runAsync(() => services.settings.setDeveloperMode(true));
    await tester.pumpAndSettle();
    expect(find.text('Extension Folders'), findsOneWidget);
    expect(find.text('Link a Folder…'), findsOneWidget);
  });

  testWidgets('a linked folder\'s row says why its extension is not running', (tester) async {
    final folder = Directory('${dir.path}/w7abc-hello')..createSync();
    File('${folder.path}/index.js').writeAsStringSync('import { defineExtension } from "@ham2k/extension-sdk"\n');
    final (services, folders) = (await tester.runAsync(() => boot(linked: [folder.path])))!;
    await tester.runAsync(() async {
      await services.settings.setDeveloperMode(true);
      await folders.start();
    });

    await _pumpPanel(tester, services);

    expect(find.text('w7abc-hello'), findsOneWidget, reason: 'until it loads, a folder goes by its own name');
    expect(find.textContaining('The folder has no manifest.json.'), findsOneWidget);
  });
}
