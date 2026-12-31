// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The install-consent dialog (HALO-422).
//
// This screen is the whole of what stands between a file from anyone and code
// the app will run, so what it SAYS is the feature. A dialog that renders but
// omits a capability is worse than no dialog: it is a dialog people learned to
// trust.

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/bundle_storage_io.dart';
import 'package:ham2k_logger/services/extensions/catalog_service.dart' show CatalogScreenshot;
import 'package:ham2k_logger/services/extensions/extension_info.dart' show ExtensionInfo;
import 'package:ham2k_logger/services/extensions/installed_extensions.dart';
import 'package:ham2k_logger/services/extensions/manifest_levels.dart' show kLocalDomainsApiLevel;
import 'package:ham2k_logger/views/extension_install_flow.dart';

import '../support/memory_bundle_storage.dart';

void main() {
  late List<int> fixture;

  setUpAll(() => LocaleSettings.setLocaleRaw('en'));
  setUp(() => fixture = File('test/fixtures/ki2d-my-clock.h2kext').readAsBytesSync());

  /// The fixture's manifest, rewritten — the capability combinations a single
  /// packaged file cannot cover.
  List<int> withManifest(Map<String, dynamic> Function(Map<String, dynamic>) edit) {
    final archive = ZipDecoder().decodeBytes(fixture);
    final out = Archive();
    for (final file in archive.files) {
      if (file.name == 'manifest.json') {
        final manifest = edit(jsonDecode(utf8.decode(file.content as List<int>)) as Map<String, dynamic>);
        final bytes = utf8.encode(jsonEncode(manifest));
        out.addFile(ArchiveFile('manifest.json', bytes.length, bytes));
      } else {
        out.addFile(file);
      }
    }
    return ZipEncoder().encode(out);
  }

  Future<InspectedBundle> inspect(List<int> bytes) => InstalledExtensions(
    builtInKeys: () => const {},
    hostSharedModules: const {'i18next': '23.11.5'},
    storage: FileBundleStorage(root: Directory.systemTemp),
  ).inspect(bytes);

  /// Pumps the dialog alone. The picker and the install are not under test
  /// here; what the operator is shown is.
  Future<void> show(WidgetTester tester, InspectedBundle bundle, {bool replacing = false}) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => showConsentDialog(context, bundle: bundle, replacing: replacing),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('every domain the manifest asks for is named', (tester) async {
    final bundle = await inspect(
      withManifest(
        (m) => {
          ...m,
          'domains': ['time.example.org', 'backup.example.org'],
        },
      ),
    );

    await show(tester, bundle);

    // Not a summary of its network access — this IS its network access, since
    // host.fetch permits nothing else. A domain missing from this list is a
    // domain the operator never agreed to and cannot discover.
    expect(find.text('time.example.org'), findsOneWidget);
    expect(find.text('backup.example.org'), findsOneWidget);
  });

  testWidgets('every host it may hold a connection to is named, on its own', (tester) async {
    // A socket grant with no fetch grant beside it: an extension claiming only
    // this must not be presented as asking for nothing.
    final bundle = await inspect(
      withManifest(
        (m) => {
          ...m,
          'domains': <String>[],
          'api': 2,
          'webSockets': ['stream.example.org'],
        },
      ),
    );

    await show(tester, bundle);

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canHoldConnection(host: 'stream.example.org')), findsOneWidget);
  });

  testWidgets('the local entry reads as the local network, not as a host called "local"', (tester) async {
    // It admits every private address there is, which a line reading "local"
    // would hide from the operator agreeing to it.
    await show(
      tester,
      await inspect(
        withManifest(
          (m) => {
            ...m,
            'domains': <String>[],
            'api': 2,
            'webSockets': <String>['local'],
          },
        ),
      ),
    );

    expect(find.text(t.extensionsPanel.canHoldLocalConnection), findsOneWidget);
    expect(find.text(t.extensionsPanel.canHoldConnection(host: 'local')), findsNothing);
  });

  testWidgets('the local entry under domains reads as the local network too', (tester) async {
    // Shown as a host, the operator would agree to "local" beside
    // "api.example.org" with nothing to say it is every device on their LAN.
    await show(
      tester,
      await inspect(
        withManifest(
          (m) => {
            ...m,
            'api': kLocalDomainsApiLevel,
            'domains': <String>['api.example.org', 'local'],
          },
        ),
      ),
    );

    expect(find.text(t.extensionsPanel.canReachLocalNetwork), findsOneWidget);
    expect(find.text('api.example.org'), findsOneWidget);
    expect(find.text('local'), findsNothing);
  });

  testWidgets('location and user-agent claims are named too', (tester) async {
    final bundle = await inspect(withManifest((m) => {...m, 'requiresLocation': true, 'allowUserAgentOverride': true}));

    await show(tester, bundle);

    expect(find.text(t.extensionsPanel.canUseLocation), findsOneWidget);
    expect(find.text(t.extensionsPanel.canSetUserAgent), findsOneWidget);
  });

  // Commanding the radio is the claim an operator most needs to see before
  // agreeing: it retunes the rig and can drop the CAT link mid-QSO.
  testWidgets('a claim to command the radio is named, in place of the read it implies', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'requiresRadioWrite': true})));

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canControlRadio), findsOneWidget);
    expect(find.text(t.extensionsPanel.canReadRadio), findsNothing);
  });

  // A command hook is consented to nowhere else: this line is the whole of
  // what lets its words change a setting, developer mode or an experiment.
  testWidgets('a claim to change settings through commands is named', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'requiresSettingsWrite': true})));

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canChangeSettings), findsOneWidget);
  });

  // A raw command is not checked at all, so the line the operator agrees to
  // must not be the one naming the commands the app does check.
  testWidgets('a claim to send the radio any command is named, in place of the control it implies', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'api': 11, 'requiresRadioRaw': true})));

    expect(find.text(t.extensionsPanel.canCommandRadioRaw), findsOneWidget);
    expect(find.text(t.extensionsPanel.canControlRadio), findsNothing);
    expect(find.text(t.extensionsPanel.canReadRadio), findsNothing);
  });

  // An assistant claims no grant to act unasked on every operation: without
  // the warning, one asking for nothing else reads as harmless as a clock.
  testWidgets('an assistant is warned about, even claiming nothing else; anything else is not', (tester) async {
    await show(
      tester,
      await inspect(
        withManifest(
          (m) => {
            ...m,
            'domains': <String>[],
            'api': 21,
            'hooks': ['assistant'],
          },
        ),
      ),
    );
    expect(find.text(t.extensionsPanel.assistantWarning), findsOneWidget);
    expect(find.text(t.extensionsPanel.noCapabilities), findsOneWidget);

    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[]})));
    expect(find.text(t.extensionsPanel.assistantWarning), findsNothing);
  });

  // Nothing else on the screen says an extension may rewrite the call the
  // operator is typing; the grant line is the whole of the consent to it.
  testWidgets('a claim to change the draft is named', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'api': 22, 'requiresDraftWrite': true})));

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canChangeDraft), findsOneWidget);
  });

  // An activity's hook writes its programs' contacts as they are saved, with
  // no grant: without this line the screen says such an extension only reads
  // the log.
  testWidgets('the programs whose contacts it may write are named, each once', (tester) async {
    await show(
      tester,
      await inspect(
        withManifest(
          (m) => {
            ...m,
            'domains': <String>[],
            'hooks': ['activity', 'ref:pota', 'ref:potaActivation', 'ref:qp/ny'],
          },
        ),
      ),
    );

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canFillContacts(programs: 'POTA, QP NY')), findsOneWidget);
  });

  // "What did I let this write" has to be answerable after the install too.
  testWidgets('the details of an installed one name them as well', (tester) async {
    const info = ExtensionInfo(key: 'w7abc-parks', file: 'w7abc-parks.js', core: false, name: 'Parks', hooks: ['activity', 'ref:pota']);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => showExtensionDetails(context, info: info, locale: 'en'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canFillContacts(programs: 'POTA')), findsOneWidget);
  });

  // A `ref:` claim without an `activity` hook writes nothing, and neither does
  // an `activity` hook that claims no reference: the line over either would
  // teach the operator to read past it.
  testWidgets('one that can write no contact is not said to', (tester) async {
    for (final hooks in [
      ['ref:pota'],
      ['activity'],
    ]) {
      await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'hooks': hooks})));
      expect(find.text(t.extensionsPanel.noCapabilities), findsOneWidget, reason: '$hooks');
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();
    }
  });

  // A layout switched under the operator is named on the status bar as it
  // happens; this line is where they agreed to it.
  testWidgets('a claim to control layouts is named', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'api': 23, 'requiresLayoutControl': true})));

    expect(find.text(t.extensionsPanel.noCapabilities), findsNothing);
    expect(find.text(t.extensionsPanel.canControlLayouts), findsOneWidget);
  });

  testWidgets('a claim to read the radio is named, and does not read as control', (tester) async {
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[], 'requiresRadioRead': true})));

    expect(find.text(t.extensionsPanel.canReadRadio), findsOneWidget);
    expect(find.text(t.extensionsPanel.canControlRadio), findsNothing);
  });

  testWidgets('an extension asking for nothing says so, rather than showing an empty list', (tester) async {
    final bundle = await inspect(withManifest((m) => {...m, 'domains': <String>[]}));

    await show(tester, bundle);

    // A bundle claiming nothing must not be dressed up as though it did — an
    // empty "can reach" heading reads as though something were hidden.
    expect(find.text(t.extensionsPanel.noCapabilities), findsOneWidget);
    expect(find.text(t.extensionsPanel.canReach), findsNothing);
  });

  testWidgets('the identity is shown, so the name in the title is checkable', (tester) async {
    await show(tester, await inspect(fixture));

    expect(find.textContaining('KI2D My Clock'), findsWidgets);
    expect(find.text(t.extensionsPanel.installVersion(version: '1.2.3')), findsOneWidget);
    expect(find.text('A clock'), findsOneWidget);
  });

  testWidgets('installing answers true; cancelling answers false', (tester) async {
    final bundle = await inspect(fixture);
    bool? answer;

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () async => answer = await showConsentDialog(context, bundle: bundle, replacing: false),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.extensionsPanel.installAction));
    await tester.pumpAndSettle();
    expect(answer, isTrue);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.cancel));
    await tester.pumpAndSettle();
    // Dismissing must never read as agreement — the whole point of asking.
    expect(answer, isFalse);
  });

  testWidgets('a bundle from a link names where it came from', (tester) async {
    final bundle = await inspect(fixture);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => showConsentDialog(context, bundle: bundle, replacing: false, from: 'example.org'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // A bundle that arrived from a link is one the operator did not choose off
    // their own disk. Where it came from is most of what tells them whether to
    // trust it, so it is named on the screen rather than left implicit.
    expect(find.text(t.extensionsPanel.installedFrom(source: 'example.org')), findsOneWidget);
  });

  testWidgets('a file or a link is said to be unchecked; a catalog release is not', (tester) async {
    // The catalog holds a release to its rules and can pull one. A file, or
    // a link to anywhere else, reaches this screen past both, and nothing
    // else on it says so: a file has no "Downloaded from" line at all.
    // Said over a catalog release too, it would teach the operator to read
    // past it.
    final bundle = await inspect(fixture);
    String? from;
    CatalogChannel? channel;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => showConsentDialog(context, bundle: bundle, replacing: false, from: from, channel: channel),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    Future<void> open({String? source, CatalogChannel? release}) async {
      from = source;
      channel = release;
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    Future<void> close() async {
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();
    }

    await open();
    expect(find.text(t.extensionsPanel.notFromCatalog), findsOneWidget, reason: 'a file');
    await close();
    await open(source: 'example.org');
    expect(find.text(t.extensionsPanel.notFromCatalog), findsOneWidget, reason: 'a link');
    await close();
    for (final release in CatalogChannel.values) {
      await open(source: kCatalogHost, release: release);
      expect(find.text(t.extensionsPanel.notFromCatalog), findsNothing, reason: release.name);
      await close();
    }
  });

  testWidgets('what every extension can use is listed, for one that asks for nothing too', (tester) async {
    // "It asks for nothing outside the app" is true and reads as "it can do
    // nothing": the whole log, the operator's name and email and every
    // setting are inside the app, and no manifest asks for them.
    await show(tester, await inspect(withManifest((m) => {...m, 'domains': <String>[]})));

    expect(find.text(t.extensionsPanel.noCapabilities), findsOneWidget);
    for (final line in [t.extensionsPanel.alwaysLogs, t.extensionsPanel.alwaysProfile, t.extensionsPanel.alwaysDialogs]) {
      expect(find.text(line), findsOneWidget, reason: line);
    }
  });

  testWidgets('a release that is not stable is warned about, by how rough it is; a stable one is not', (tester) async {
    // Every other line on this screen reads the same for a finished release
    // and an unfinished one, so the warning is the only thing telling the
    // operator what they are agreeing to run. Warning over stable too would
    // teach them to read past it.
    final bundle = await inspect(fixture);
    CatalogChannel? channel;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => showConsentDialog(context, bundle: bundle, replacing: false, from: kCatalogHost, channel: channel),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    Future<void> open(CatalogChannel? asked) async {
      channel = asked;
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    Future<void> close() async {
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();
    }

    await open(CatalogChannel.unstable);
    expect(find.text(t.extensionsPanel.unstableReleaseWarning), findsOneWidget);
    await close();
    await open(CatalogChannel.bleeding);
    expect(find.text(t.extensionsPanel.bleedingReleaseWarning), findsOneWidget);
    await close();
    await open(CatalogChannel.stable);
    expect(find.byType(PreReleaseWarning), findsNothing);
    await close();
    await open(null);
    expect(find.byType(PreReleaseWarning), findsNothing);
  });

  testWidgets("a catalog install shows the extension's screenshots; a file shows none", (tester) async {
    // What it looks like is part of what the operator is agreeing to install.
    final bundle = await inspect(fixture);
    final shots = [
      for (final n in [1, 2])
        CatalogScreenshot(
          url: Uri.parse('https://catalog.ham2k.net/api/v1/extensions/ki2d-my-clock/media/$n'),
          thumbUrl: Uri.parse('https://catalog.ham2k.net/api/v1/extensions/ki2d-my-clock/media/t$n'),
          width: 160,
          height: 90,
        ),
    ];
    for (final (screenshots, expected) in [(shots, findsOneWidget), (const <CatalogScreenshot>[], findsNothing)]) {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            locale: const Locale('en'),
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () => showConsentDialog(context, bundle: bundle, replacing: false, from: 'catalog.ham2k.net', screenshots: screenshots),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel(t.extensionsPanel.screenshotLabel(n: 2, count: 2)), expected);
      await tester.tap(find.text(t.common.cancel));
      await tester.pumpAndSettle();
    }
  });

  testWidgets("the bundle's about is there to open, folded and after what it may reach", (tester) async {
    // The question this screen asks is whether to grant what it lists; the
    // author's own story is there to read, never in the way of that.
    await show(tester, await inspect(withManifest((m) => {...m, 'about': 'Shows **the time** in UTC.'})));
    final header = find.text(t.extensionsPanel.aboutSection);
    final story = find.textContaining('in UTC', findRichText: true).hitTestable();
    expect(header, findsOneWidget);
    expect(story, findsNothing);
    final capabilities = find.text(t.extensionsPanel.noCapabilities).evaluate().isNotEmpty ? t.extensionsPanel.noCapabilities : t.extensionsPanel.canReach;
    expect(tester.getTopLeft(header).dy, greaterThan(tester.getTopLeft(find.text(capabilities)).dy));

    // Below the fold on a short window: the screen scrolls to it.
    await tester.ensureVisible(header);
    await tester.pumpAndSettle();
    await tester.tap(header);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('in UTC', findRichText: true));
    await tester.pumpAndSettle();
    expect(story, findsOneWidget);
  });

  testWidgets('a bundle with no about has no section for one', (tester) async {
    await show(tester, await inspect(fixture));

    expect(find.text(t.extensionsPanel.aboutSection), findsNothing);
  });

  testWidgets('a bundle picked off disk names no source', (tester) async {
    await show(tester, await inspect(fixture));

    expect(find.textContaining('Downloaded from'), findsNothing);
  });

  testWidgets('an update says update, not install', (tester) async {
    final bundle = await inspect(fixture);

    await show(tester, bundle, replacing: true);

    expect(find.text(t.extensionsPanel.updateAction), findsOneWidget);
    expect(find.text(t.extensionsPanel.installAction), findsNothing);
  });

  group('Update all, which shows no consent screen', () {
    // An update asking for more than the version it replaces was granted is
    // the one Update all must not take silently: nothing on its list says so,
    // and `requiresRadioRaw` keys the transmitter.
    late InstalledExtensions store;
    late int commits;
    late List<InspectedBundle> committed;

    Future<void> update(WidgetTester tester, List<int> bytes, {String? installedSource, Uri? link}) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            locale: const Locale('en'),
            home: Builder(
              builder: (context) => Scaffold(
                body: ElevatedButton(
                  onPressed: () => installExtensionFromBytes(
                    context,
                    store: store,
                    replacedSource: (_) async => installedSource,
                    read: () async => bytes,
                    from: link?.host,
                    link: link,
                    commit: (bundle) async {
                      commits++;
                      committed.add(bundle);
                    },
                    askConsent: false,
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    setUp(() {
      store = InstalledExtensions(builtInKeys: () => const {}, hostSharedModules: const {'i18next': '23.11.5'}, storage: MemoryBundleStorage());
      commits = 0;
      committed = [];
    });

    testWidgets('takes an update asking for nothing new without asking', (tester) async {
      await store.install(await store.inspect(fixture));
      await update(tester, fixture);
      expect(find.widgetWithText(FilledButton, t.extensionsPanel.updateAction), findsNothing);
      expect(commits, 1);
    });

    testWidgets("records who a link's bundle was published by", (tester) async {
      // Dropped on the way, every link would read as a file, and a link from
      // one publisher over a link from another would update in place, saved
      // logins and all.
      await update(tester, fixture, link: Uri.parse('https://k2abc.example/extensions/clock.h2kext'));
      await tester.tap(find.widgetWithText(FilledButton, t.extensionsPanel.installAction));
      await tester.pumpAndSettle();
      expect(committed.single.source, 'link:k2abc.example/extensions');
    });

    group('from somewhere other than the installed copy', () {
      // Nothing ties two bundles claiming one key to one publisher but where
      // each came from. Taken silently, the new copy runs with the login the
      // operator gave the copy they installed; dropped silently, they are
      // logged out with nothing to say why. So the operator is asked, after
      // the consent screen, Update all included.
      Future<void> agree(WidgetTester tester) async {
        await store.install(await store.inspect(fixture));
        await update(tester, fixture, installedSource: 'ham2k');
        expect(commits, 0, reason: 'nothing installed before the operator agrees');
        await tester.tap(find.widgetWithText(FilledButton, t.extensionsPanel.updateAction));
        await tester.pumpAndSettle();
        expect(
          find.text(
            t.extensionsPanel.secretsQuestion(name: 'KI2D My Clock', source: t.extensionsPanel.sourceFile, installedSource: t.extensionsPanel.sourceHam2k),
          ),
          findsOneWidget,
        );
        expect(commits, 0, reason: 'nor before it answers');
      }

      testWidgets('allowed, keeps the saved logins', (tester) async {
        await agree(tester);
        await tester.tap(find.widgetWithText(FilledButton, t.extensionsPanel.secretsAllow));
        await tester.pumpAndSettle();
        expect(committed.single.keepsSecrets, isTrue);
      });

      testWidgets('refused, installs without them', (tester) async {
        await agree(tester);
        await tester.tap(find.text(t.extensionsPanel.secretsRemove));
        await tester.pumpAndSettle();
        expect(committed.single.keepsSecrets, isFalse);
      });

      testWidgets('cancelled, installs nothing', (tester) async {
        // A dismissal is neither answer: read as either, it decides for the
        // operator what they declined to decide.
        await agree(tester);
        await tester.tap(find.text(t.common.cancel));
        await tester.pumpAndSettle();
        expect(commits, 0);
      });
    });

    testWidgets('asks before an update that adds a grant, naming it', (tester) async {
      await store.install(await store.inspect(fixture));
      await update(tester, withManifest((m) => {...m, 'api': 11, 'requiresRadioRaw': true}));
      expect(find.text(t.extensionsPanel.canCommandRadioRaw), findsOneWidget);
      expect(commits, 0, reason: 'nothing installed before the operator agrees');
      await tester.tap(find.widgetWithText(FilledButton, t.extensionsPanel.updateAction));
      await tester.pumpAndSettle();
      expect(commits, 1);
    });
  });

  testWidgets('an install of a key already under way is refused before anything is written', (tester) async {
    // Two installs of one key overlapping land whichever finishes last: a
    // file dropped over a catalog update still downloading is overwritten by
    // the older catalog bytes, with no consent screen under Update all.
    final store = InstalledExtensions(
      builtInKeys: () => const {},
      hostSharedModules: const {'i18next': '23.11.5'},
      storage: FileBundleStorage(root: Directory.systemTemp),
    );
    var commits = 0;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => installExtensionFromBytes(
                  context,
                  store: store,
                  replacedSource: (_) async => null,
                  read: () async => fixture,
                  commit: (_) async => commits++,
                  isBusy: (_) => true,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.textContaining('is already being installed'), findsOneWidget);
    // Refused ahead of the consent screen: agreeing to something that cannot
    // then happen is a question the operator should never be asked.
    expect(find.widgetWithText(FilledButton, t.extensionsPanel.installAction), findsNothing);
    expect(commits, 0);
  });

  testWidgets("a pick that failed is refused in the install flow's own dialog, saying why", (tester) async {
    // On Android a failed pick THROWS rather than reading as a cancel.
    // Uncaught here it would surface as the app's generic error notice,
    // naming nothing about the file.
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    const channel = MethodChannel('ham2k/file_pick');
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => throw PlatformException(code: 'pick_failed', message: 'provider went away'));
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final store = InstalledExtensions(
      builtInKeys: () => const {},
      hostSharedModules: const {'i18next': '23.11.5'},
      storage: FileBundleStorage(root: Directory.systemTemp),
    );
    var commits = 0;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          locale: const Locale('en'),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => installExtensionFromFile(context, store: store, replacedSource: (_) async => null, commit: (_) async => commits++),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text(t.extensionsPanel.installFailed), findsOneWidget);
    expect(find.text('provider went away'), findsOneWidget);
    expect(commits, 0);
    // Inside the body: the binding checks for a leftover override before any
    // tearDown runs.
    debugDefaultTargetPlatformOverride = null;
  });
}
