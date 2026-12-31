// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The panes that hold a web page, in kiosk mode (docs/design/kiosk.md §
// Panes). The trap is one link: off the owner's site in a Website pane, or in
// a map's credits, there is a page with a search box a few presses away, and
// the kiosk is a browser signed in to the owner's accounts.

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/views/map/map_gl_script.dart' show mapDefaultStyleUrl, mapDefaultStyleUrlDark;
import 'package:ham2k_logger/views/map/map_marker_data.dart' show MapProjection;
import 'package:ham2k_logger/views/map/mapbox_webview_map_view.dart';
import 'package:ham2k_logger/views/operation/panel_content_view.dart';
import 'package:ham2k_logger/views/operation/website/website_panel.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../support/fake_web_view.dart';
import '../support/halo_test_support.dart';

class _Browser extends UrlLauncherPlatform with MockPlatformInterfaceMixin {
  final opened = <String>[];

  @override
  final LinkDelegate? linkDelegate = null;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    opened.add(url);
    return true;
  }
}

void main() {
  late HaLoServices services;
  late FakeWebViews web;
  late _Browser browser;

  setUp(() async {
    services = (await makeHaLoServices()).services;
    InAppWebViewPlatform.instance = web = FakeWebViews();
    UrlLauncherPlatform.instance = browser = _Browser();
  });

  Future<void> lock() async {
    final operation = await services.operations.create(stationCall: 'N0DEV');
    await services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
  }

  bool refused() {
    final said = services.statusBar.items.any((item) => item.text == t.kiosk.notAvailable);
    services.statusBar.clear('kiosk:refused');
    return said;
  }

  Future<void> show(WidgetTester tester, Widget pane) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(home: Scaffold(body: pane)),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  /// Down with the pane, and past what the status bar still had to say.
  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  // On Windows WebView2 offers a link to another program to the operating
  // system itself, asking none of the app's rules about links. Any answer but
  // a cancel launches it past the scheme allowlist, and out of the kiosk.
  const mail = 'mailto:n0dev@192.0.2.1';

  /// The rule every pane shares, with one showing. Leaves the kiosk on.
  Future<void> expectOnlyMailOpens(WidgetTester tester) async {
    for (final link in ['ms-settings:display', 'search-ms:query=log', 'microsoft-edge:https://192.0.2.1/', 'zoommtg://192.0.2.1/join']) {
      for (final byHand in [true, false]) {
        expect((await web.launch(link, byHand: byHand))!.cancel, isTrue, reason: '$link, by hand: $byHand');
      }
    }
    await tester.pump();
    expect(browser.opened, isEmpty);

    expect((await web.launch(mail, byHand: true))!.cancel, isTrue, reason: 'the app opens it, not WebView2 as well');
    await tester.pump();
    expect(browser.opened, [mail]);

    await lock();
    for (final byHand in [true, false]) {
      browser.opened.clear();
      expect((await web.launch(mail, byHand: byHand))!.cancel, isTrue, reason: 'in a kiosk, by hand: $byHand');
      await tester.pump();
      expect(browser.opened, isEmpty);
    }
  }

  group('a Website pane', () {
    const allow = NavigationActionPolicy.ALLOW;
    const cancel = NavigationActionPolicy.CANCEL;

    Future<void> open(WidgetTester tester) async {
      final panels = PanelService(
        FakePanelExtensions(
          configs: {
            'website#1': {websiteUrlKey: 'https://scores.example/live'},
          },
        ),
      );
      addTearDown(panels.dispose);
      panels.registerNative(
        const PanelDefinition(
          id: websitePanelId,
          title: 'Website',
          source: PanelSource.native,
          multiple: true,
          formFields: [
            {'type': 'field', 'key': websiteUrlKey, 'fieldType': 'text'},
          ],
        ),
      );
      await show(tester, WebsitePanel(panelId: 'website#1', panels: panels, webviewSupported: true));
    }

    /// The page is up, though still loading, as each platform says so.
    void up(String url, {bool windows = false}) => (windows ? web.created.onContentLoading! : web.created.onPageCommitVisible!)(web.controller, WebUri(url));

    testWidgets('goes where its links lead, out of a kiosk', (tester) async {
      await open(tester);
      up('https://scores.example/live');
      expect(await web.navigate('https://elsewhere.example/'), allow);
      expect(refused(), isFalse);
      await leave(tester);
    });

    for (final windows in [false, true]) {
      testWidgets('in one, stays on the site the owner chose${windows ? ', on Windows' : ''}', (tester) async {
        await lock();
        await open(tester);
        // An address that leads to another site is still the owner's choice.
        expect(await web.navigate('https://results.example/live'), allow);
        up('https://results.example/live', windows: windows);
        // Before the load stops: a slow page can be pressed long before, and
        // Windows does not say that a press is one.
        expect(await web.navigate('https://elsewhere.example/'), cancel);
        expect(refused(), isTrue);

        web.created.onLoadStop!(web.controller, WebUri('https://results.example/live'));
        for (final link in ['https://results.example/20m', 'https://www.results.example/', 'https://scores.example/live']) {
          expect(await web.navigate(link), allow, reason: link);
        }
        for (final link in ['https://elsewhere.example/', 'https://results.example.elsewhere.example/', 'https://notresults.example/']) {
          expect(await web.navigate(link, navigationType: NavigationType.LINK_ACTIVATED), cancel, reason: link);
          expect(refused(), isTrue, reason: link);
        }
        // The next page is not a new place to start from.
        up('https://scores.example/live', windows: windows);
        expect(await web.navigate('https://results.example/live'), allow);
        expect(await web.navigate('https://elsewhere.example/'), cancel);
        // What the page itself frames, an advertisement among them.
        expect(await web.navigate('https://elsewhere.example/', isForMainFrame: false), allow);
        await leave(tester);
      });
    }

    // Opened with no network, the pane has yet to learn where its address leads.
    testWidgets('in one, follows its address to another site once the network is back', (tester) async {
      await lock();
      await open(tester);
      up('https://scores.example/live', windows: true);
      web.created.onReceivedError!(
        web.controller,
        WebResourceRequest(url: WebUri('https://scores.example/live'), isForMainFrame: true),
        WebResourceError(type: WebResourceErrorType.NOT_CONNECTED_TO_INTERNET, description: 'offline'),
      );
      expect(await web.navigate('https://results.example/live'), allow);
      await leave(tester);
    });

    testWidgets('opens a mail link on Windows, and no other program', (tester) async {
      await open(tester);
      // Not reported as a press, it may still be one, on a link to a new
      // window. Cancelled, that link does nothing; opened by the app, a page
      // starts the mail program unasked. WebView2 asks the operator.
      expect((await web.launch(mail, byHand: false))!.cancel, isFalse);
      await tester.pump();
      expect(browser.opened, isEmpty);

      await expectOnlyMailOpens(tester);
      expect(refused(), isTrue);
      await leave(tester);
    });
  });

  // The document is an extension's: what it asks for by itself, as a refresh
  // does with no script, is cancelled and not left for WebView2 to ask about.
  testWidgets('an HTML panel opens a pressed mail link on Windows, and no other program', (tester) async {
    await show(
      tester,
      const PanelContentView(
        content: PanelContent(kind: 'html', content: '<a href="$mail">Mail</a>'),
      ),
    );
    expect((await web.launch(mail, byHand: false))!.cancel, isTrue);
    await tester.pump();
    expect(browser.opened, isEmpty);

    await expectOnlyMailOpens(tester);
    expect(refused(), isTrue);
    await leave(tester);
  });

  group("a link in a map's credits", () {
    Future<void> open(WidgetTester tester) async {
      await show(
        tester,
        const MapboxWebviewMapView(
          markers: [],
          projection: MapProjection.mercator,
          isDark: false,
          styleUrl: mapDefaultStyleUrl,
          styleUrlDark: mapDefaultStyleUrlDark,
        ),
      );
    }

    // On macOS a link to a new window says it is for no frame of this page.
    for (final isForMainFrame in [true, false]) {
      testWidgets('opens in the browser, and in a kiosk nowhere (main frame: $isForMainFrame)', (tester) async {
        await open(tester);
        const credits = 'https://www.openstreetmap.org/copyright';
        expect(await web.navigate(credits, isForMainFrame: isForMainFrame), NavigationActionPolicy.CANCEL);
        await tester.pump();
        expect(browser.opened, [credits]);
        await lock();
        expect(await web.navigate(credits, isForMainFrame: isForMainFrame), NavigationActionPolicy.CANCEL);
        await tester.pump();
        expect(browser.opened, [credits]);
        expect(refused(), isTrue);
        await leave(tester);
      });
    }

    testWidgets('opens in the mail program on Windows, and no other program does', (tester) async {
      await open(tester);
      await expectOnlyMailOpens(tester);
      expect(refused(), isTrue);
      await leave(tester);
    });

    // Refused its own page, the pane is blank.
    testWidgets('is told from the map itself', (tester) async {
      await open(tester);
      final own = web.created.initialData!.baseUrl.toString();
      for (final page in [own, 'about:blank', 'data:text/html;base64,PGh0bWw+']) {
        expect(await web.navigate(page), NavigationActionPolicy.ALLOW, reason: page);
      }
      await tester.pump();
      expect(browser.opened, isEmpty);
      expect(web.created.initialSettings!.useShouldOverrideUrlLoading, isTrue, reason: 'never asked, it answers nothing');
      await tester.pumpWidget(const SizedBox());
    });
  });
}
