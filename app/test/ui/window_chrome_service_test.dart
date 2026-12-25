// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The macOS app menu (macos/Runner MainMenu.xib + AppDelegate) forwards its
// About / Check for Updates / Preferences items over the `ham2k/window_chrome`
// channel; this verifies they reach the app-supplied callbacks (release overlay
// / interactive update check / Settings).
//
// And kiosk mode's hold on the screen goes the other way on it. The traps: a
// platform that has none asked for it, and a Windows or Linux header that
// keeps its caption buttons, close among them, over a kiosk.

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart' show macOSWindowIsFullScreen;
import 'package:ham2k_logger/services/window_chrome_service.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const codec = StandardMethodCodec();

  Future<void> sendNativeCall(String method) async {
    final data = codec.encodeMethodCall(MethodCall(method));
    await binding.defaultBinaryMessenger.handlePlatformMessage('ham2k/window_chrome', data, (_) {});
  }

  testWidgets('macOS app-menu items route to the app callbacks', (tester) async {
    // debugDefaultTargetPlatformOverride must be back to null before the test
    // body returns — the framework's invariant check runs ahead of any
    // tearDown — hence try/finally rather than addTearDown.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      var aboutCount = 0;
      var prefsCount = 0;
      var updatesCount = 0;
      WindowChromeService.onShowReleaseOverlay = () => aboutCount++;
      WindowChromeService.onOpenSettings = () => prefsCount++;
      WindowChromeService.onCheckForUpdates = () => updatesCount++;

      WindowChromeService.init();

      await sendNativeCall('menuAbout');
      expect((aboutCount, prefsCount, updatesCount), (1, 0, 0));

      await sendNativeCall('menuCheckForUpdates');
      expect((aboutCount, prefsCount, updatesCount), (1, 0, 1));

      await sendNativeCall('menuPreferences');
      expect((aboutCount, prefsCount, updatesCount), (1, 1, 1));
    } finally {
      debugDefaultTargetPlatformOverride = null;
      WindowChromeService.onShowReleaseOverlay = null;
      WindowChromeService.onOpenSettings = null;
      WindowChromeService.onCheckForUpdates = null;
    }
  });

  for (final (platform, asked, headerCleared) in [
    (TargetPlatform.windows, true, true),
    (TargetPlatform.linux, true, true),
    // The runner says so itself, once the window has left full screen.
    (TargetPlatform.macOS, true, false),
    (TargetPlatform.android, true, false),
    (TargetPlatform.iOS, false, false),
  ]) {
    testWidgets('a kiosk\'s hold on the screen, on ${platform.name}', (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      const channel = MethodChannel('ham2k/window_chrome');
      final calls = <(String, Object?)>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
        calls.add((call.method, call.arguments));
        return null;
      });
      try {
        await WindowChromeService.keepOnScreen(true);
        expect(calls, [if (asked) ('keepOnScreen', true)]);
        expect(macOSWindowIsFullScreen.value, headerCleared);
        await WindowChromeService.keepOnScreen(false);
        expect(calls.length, asked ? 2 : 0);
        expect(macOSWindowIsFullScreen.value, isFalse);
      } finally {
        debugDefaultTargetPlatformOverride = null;
        macOSWindowIsFullScreen.value = false;
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
      }
    });
  }

  // Kept to itself, the refusal leaves a kiosk that looks held and is not.
  testWidgets('a hold the platform refuses is not taken for one it gave', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    const channel = MethodChannel('ham2k/window_chrome');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async => throw PlatformException(code: 'refused'));
    try {
      await expectLater(WindowChromeService.keepOnScreen(true), throwsA(isA<PlatformException>()));
      expect(macOSWindowIsFullScreen.value, isFalse);
    } finally {
      debugDefaultTargetPlatformOverride = null;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
    }
  });
}
