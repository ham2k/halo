// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Windows webview gate. Nothing here can run against a real WebView2
// runtime — the suite runs on macOS and Linux — so these tests stand in for
// the one machine we can't reach: a Windows install whose exe sits somewhere
// the process may not write, where the runtime is present and registered but
// the environment still refuses to be created.
//
// That is the case the operator reported and the reason this class exists.
// Everything below is about what must happen when creation fails, because
// what happens when it succeeds is what every developer machine already
// shows us.

import 'dart:async';
import 'dart:io' show Directory;

import 'package:flutter/services.dart' show MethodChannel, PlatformException;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/app_storage.dart' show windowsDataFolderName;
import 'package:ham2k_logger/services/error_policy.dart';
import 'package:ham2k_logger/services/windows_webview.dart';
import 'package:path/path.dart' as p;

import '../support/error_reporting_fakes.dart';
import '../support/fake_clock.dart';
import '../support/fake_web_view.dart';

/// Stands in for a created WebView2 environment. The plugin's real one needs
/// a Windows method channel; nothing here calls into it, so an unimplemented
/// shell is enough to prove the reference is kept and handed out.
class _FakePlatformWebViewEnvironment extends PlatformWebViewEnvironment {
  _FakePlatformWebViewEnvironment() : super.implementation(const PlatformWebViewEnvironmentCreationParams());
}

WebViewEnvironment _fakeEnvironment() => WebViewEnvironment.fromPlatform(platform: _FakePlatformWebViewEnvironment());

void main() {
  // The %LOCALAPPDATA%-less fallback asks path_provider where the app's own
  // files are, and there is no plugin behind that channel in a test.
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => Directory.systemTemp.path,
    );
  });

  tearDown(WindowsWebView.debugReset);

  test('a failure to create the environment resolves to unavailable, not an escaping exception', () async {
    // The plugin calls initialize() fire-and-forget from initState, so an
    // exception that gets this far reaches PlatformDispatcher.onError as a
    // fatal report and the view stays blank. Rethrowing here, or letting the
    // future complete with an error, puts that bug straight back.
    WindowsWebView.debugCreateEnvironment = () async => throw PlatformException(code: '0', message: 'Cannot create WebViewEnvironment: Access is denied.');

    expect(await WindowsWebView.isAvailable(), isFalse);
    expect(WindowsWebView.resolved, isFalse);
    // Null, so a caller that builds an InAppWebView anyway doesn't hand the
    // plugin a half-made environment.
    expect(WindowsWebView.environment, isNull);
  });

  test('a created environment is the one callers are given', () async {
    final created = _fakeEnvironment();
    WindowsWebView.debugCreateEnvironment = () async => created;

    expect(await WindowsWebView.isAvailable(), isTrue);
    // Identity, not just non-null: an InAppWebView built from a *different*
    // environment than the one that was created is the null-user-data-folder
    // bug again, wearing a passing test.
    expect(WindowsWebView.environment, same(created));
  });

  test('the environment is created once, however many views ask for it', () async {
    // WebView2 shares one browser process between webviews and fails a second
    // environment whose options don't match the running one
    // (ERROR_INVALID_STATE) — so the map panel and the account login asking
    // independently must not each make one.
    var creations = 0;
    WindowsWebView.debugCreateEnvironment = () async {
      creations++;
      return _fakeEnvironment();
    };

    await Future.wait([WindowsWebView.isAvailable(), WindowsWebView.isAvailable()]);
    await WindowsWebView.isAvailable();

    expect(creations, 1);
  });

  test('a browser process that never comes up is a failure, not a hang', () {
    // Without a deadline the memoized future never settles: every later
    // caller awaits the same dead one, the Connect button does nothing for
    // the rest of the session, and nothing is logged, reported or shown —
    // strictly worse than the blank pane this class replaced.
    WindowsWebView.debugCreateEnvironment = () => Completer<WebViewEnvironment>().future;

    // The deadline is half a minute, too long to sit out on the real clock.
    runOnFakeClock((_) async => expect(await WindowsWebView.isAvailable(), isFalse));
  });

  group('the user data folder', () {
    // This path IS the fix. WebView2's own default lands next to the exe and
    // fails where that isn't writable, so a silent regression here — to the
    // default, or to the Documents folder OneDrive syncs — brings the whole
    // bug back with every test above still green.
    test('sits under %LOCALAPPDATA%, per edition', () async {
      final path = await WindowsWebView.userDataFolderPath(environment: {'LOCALAPPDATA': r'C:\Users\n0dev\AppData\Local'});

      expect(path, p.join(r'C:\Users\n0dev\AppData\Local', windowsDataFolderName, kWebView2DataDirName));
    });

    test("an unset %LOCALAPPDATA% falls back to the app's own directory, never to the plugin's default", () async {
      // Absent and empty both mean "not set" — an empty value would otherwise
      // build a relative path, which WebView2 resolves against the exe: the
      // very folder this exists to avoid.
      for (final environment in [
        <String, String>{},
        {'LOCALAPPDATA': ''},
      ]) {
        final path = await WindowsWebView.userDataFolderPath(environment: environment);

        expect(p.basename(path), kWebView2DataDirName);
        expect(p.isAbsolute(path), isTrue, reason: 'a relative folder resolves against the exe');
      }
    });
  });

  test('the environment disables the compositor, not GPU rendering outright', () {
    final settings = WindowsWebView.debugEnvironmentSettings(r'C:\Users\n0dev\AppData\Local\Ham2K\WebView2');

    expect(settings.additionalBrowserArguments, '--disable-gpu-compositing');
  });

  group('the offline environment', () {
    late FakeWebViews web;
    setUp(() => InAppWebViewPlatform.instance = web = FakeWebViews());

    // On Windows this argument is all that keeps an extension's HTML panel
    // off the network, and nothing on screen changes when it stops working.
    // Unquoted, it splits at its spaces and Chromium drops the rule.
    test('resolves no host', () {
      final settings = WindowsWebView.debugEnvironmentSettings(r'C:\Users\n0dev\AppData\Local\Ham2K\WebView2-offline', offline: true);

      expect(settings.additionalBrowserArguments, '--disable-gpu-compositing --host-resolver-rules="MAP * ~NOTFOUND"');
    });

    test('has a folder of its own, beside the shared one', () async {
      // WebView2 refuses a second set of options on one folder: sharing it,
      // whichever of the two comes up second fails, and the operator loses
      // the map to a panel or every HTML panel to the map.
      const environment = {'LOCALAPPDATA': r'C:\Users\n0dev\AppData\Local'};
      final shared = await WindowsWebView.userDataFolderPath(environment: environment);
      final offline = await WindowsWebView.userDataFolderPath(environment: environment, offline: true);

      expect(offline, isNot(shared));
      expect(p.dirname(offline), p.dirname(shared));
    });

    test('is made apart from the shared one, and answers apart from it', () async {
      WindowsWebView.debugCreateEnvironment = () async => _fakeEnvironment();
      expect(await WindowsWebView.isOfflineAvailable(), isTrue);
      expect(WindowsWebView.offlineEnvironment, isNotNull);
      // A panel that settled the question for the map would hand the map its
      // own environment, with no network, or none at all.
      expect(WindowsWebView.resolved, isNull);
      expect(WindowsWebView.environment, isNull);

      expect(await WindowsWebView.isAvailable(), isTrue);
      expect(WindowsWebView.environment, isNot(same(WindowsWebView.offlineEnvironment)));
    });

    // Before 114, WebView2 offers a document's link to another program to the
    // operating system without asking the app. Everything the app says about
    // such a link is then never heard, and nothing else here fails.
    for (final runtime in ['113.0.1774.57', '99.0.1150.55', '114.0.1788.0 dev', 'unreadable', null]) {
      test('is refused on runtime $runtime, and the shared one is not', () async {
        web.runtime = runtime;
        var creations = 0;
        WindowsWebView.debugCreateEnvironment = () async {
          creations++;
          return _fakeEnvironment();
        };
        final backend = FakeErrorReportingBackend(feedsNotice: true);
        await withErrorHooks(backend: backend, () async => expect(await WindowsWebView.isOfflineAvailable(), isFalse));

        expect(WindowsWebView.offlineResolved, isFalse);
        expect(WindowsWebView.offlineEnvironment, isNull);
        expect(creations, 0);
        // The machine's shortfall and not a fault of the app's: the pane has
        // said so, and a notice would call it something that went wrong.
        expect(backend.exceptions.map((e) => ErrorPolicy.decide(e.error).disposition), [ErrorDisposition.report]);

        // The operator keeps the map and the Web Site pane, neither of which
        // shows an extension's document.
        expect(await WindowsWebView.isAvailable(), isTrue);
        expect(WindowsWebView.environment, isNotNull);
      });
    }

    test('is made on the oldest runtime that asks the app, and on any later one', () async {
      for (final runtime in ['114.0.1823.32', '114.0.1823.82', '115.0.1901.0 beta', '143.0.3650.58']) {
        WindowsWebView.debugReset();
        web.runtime = runtime;
        WindowsWebView.debugCreateEnvironment = () async => _fakeEnvironment();
        expect(await WindowsWebView.isOfflineAvailable(), isTrue, reason: runtime);
      }
    });
  });

  test('a failure is remembered, so a blank map never becomes a retry loop', () async {
    var creations = 0;
    WindowsWebView.debugCreateEnvironment = () async {
      creations++;
      throw PlatformException(code: '0', message: 'Cannot create WebViewEnvironment: Access is denied.');
    };

    expect(await WindowsWebView.isAvailable(), isFalse);
    expect(await WindowsWebView.isAvailable(), isFalse);

    expect(creations, 1);
  });
}
