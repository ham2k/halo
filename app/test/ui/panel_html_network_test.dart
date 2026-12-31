// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension's `html` panel reaches no host on Windows. The settings that
// block the network elsewhere have no implementation there, so the block is
// the WebView2 environment the view is built from (docs/quirks.md). The trap
// is that every other environment works too: the shared one, or the one the
// plugin makes when it is handed none, renders the same document, and sends
// the operator's address and whatever the panel put in a URL to any host.
//
// What the environment's argument does to a page is Chromium's to answer and
// is not tested here; windows_webview_test.dart holds the argument itself.

import 'package:flutter/foundation.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/windows_webview.dart';
import 'package:ham2k_logger/views/operation/panel_content_view.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_web_view.dart';

class _FakePlatformWebViewEnvironment extends PlatformWebViewEnvironment {
  _FakePlatformWebViewEnvironment() : super.implementation(const PlatformWebViewEnvironmentCreationParams());
}

void main() {
  late FakeWebViews web;

  setUp(() {
    InAppWebViewPlatform.instance = web = FakeWebViews();
    WindowsWebView.debugCreateEnvironment = () async => WebViewEnvironment.fromPlatform(platform: _FakePlatformWebViewEnvironment());
  });
  tearDown(WindowsWebView.debugReset);

  /// The panel on Windows, past the probe. The override has to be gone before
  /// the test body returns, hence the `finally`.
  Future<void> showOnWindows(WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    try {
      await tester.pumpWidget(
        TranslationProvider(
          child: const MaterialApp(
            home: Scaffold(
              body: PanelContentView(
                content: PanelContent(kind: 'html', content: '<img src="https://192.0.2.1/p?d=FN31pr">'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  }

  testWidgets('is built from the offline environment, even with the shared one at hand', (tester) async {
    await WindowsWebView.isAvailable();
    await showOnWindows(tester);

    expect(web.created.webViewEnvironment, isNotNull);
    expect(web.created.webViewEnvironment, same(WindowsWebView.offlineEnvironment!.platform));
    expect(web.created.webViewEnvironment, isNot(same(WindowsWebView.environment!.platform)));
  });

  testWidgets('is not built at all when only the shared environment came up', (tester) async {
    // Gated on the shared answer, the pane would build its view with no
    // environment, and the plugin then makes one that has the network.
    expect(await WindowsWebView.isAvailable(), isTrue);
    WindowsWebView.debugCreateEnvironment = () async => throw StateError('no offline environment');
    await showOnWindows(tester);

    expect(find.byType(InAppWebView), findsNothing);
    expect(find.text(t.operation.layout.htmlPanelUnsupported), findsOneWidget);
  });

  testWidgets('is not built on a runtime that never asks the app about a link to another program', (tester) async {
    // Both environments come up on this machine, and the panel would look
    // right: only its links would start programs past the app's allowlist.
    web.runtime = '113.0.1774.57';
    await showOnWindows(tester);

    expect(find.byType(InAppWebView), findsNothing);
    expect(find.text(t.operation.layout.htmlPanelUnsupported), findsOneWidget);
  });
}
