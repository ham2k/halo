// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The macOS traffic-light buttons float over the app's own AppBar (see
// platform_chrome.dart and macos/Runner/MainFlutterWindow.swift). To center
// them vertically, the native side needs the AppBar's height — but Flutter is
// the only side that actually knows it (it scales with the font-scale setting
// and could change with any header redesign). Rather than have the native
// code re-derive that height by mirroring Flutter's font-scale math — which
// drifts out of sync the moment the header changes — Flutter is the single
// source of truth and pushes the real height across this channel whenever it
// changes.
//
// The same channel also carries header gesture reports (double-click,
// Windows/Linux drag) and window-control actions, sent from halo_widgets'
// platform_chrome.dart (windowHeaderGestureArea, WindowsCaptionButtons)
// since that's where the AppBar helpers live, plus window-state pushes from
// the native side (received in [WindowChromeService.init]). The Windows
// (windows/runner/flutter_window.cpp) and Linux (linux/runner/
// my_application.cc) runners serve the same channel for their chromeless
// windows. Android's answers `keepOnScreen` alone (KeepOnScreenChannel.kt).

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:halo_widgets/halo_widgets.dart' show macOSWindowIsFullScreen, windowsWindowIsMaximized;

import 'error_reporting_service.dart';

class WindowChromeService {
  static const _channel = MethodChannel('ham2k/window_chrome');

  /// Chosen from the macOS app menu: "About" shows the release overlay,
  /// "Preferences…" (⌘,) opens the Settings view. The app wires these once its
  /// services and navigator are ready (see main.dart); the native side invokes
  /// them through this channel (macos/Runner MainMenu.xib + AppDelegate).
  static void Function()? onShowReleaseOverlay;
  static void Function()? onOpenSettings;

  /// Chosen from the macOS app menu's "Check for Updates…" item (below About) —
  /// a user-initiated, full-UI update check (see AutoUpdateService).
  static void Function()? onCheckForUpdates;

  /// The Windows runner is closing the window without the engine having asked
  /// the app whether it may exit (services/app_exit.dart says when). Answered
  /// once the app has said its goodbyes; the runner closes the window then.
  static Future<void> Function()? onWindowClosing;

  static bool get _supported => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

  /// Platforms where the runner strips the native window chrome and this
  /// channel stands in for it (macOS traffic lights over the header; Windows
  /// and Linux custom frame with Flutter-drawn caption buttons).
  static bool get _chromeless =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux);

  static double? _lastReported;
  static Size? _lastMinimumSize;

  /// Whether this platform can hold the app on screen at all. iOS leaves that
  /// to Guided Access, which only a person can start, and a browser to
  /// nobody.
  static bool get canKeepOnScreen => !kIsWeb && defaultTargetPlatform != TargetPlatform.iOS;

  /// Holds the app on this device's screen, or lets it go: for kiosk mode
  /// (docs/design/kiosk.md § Keeping the app on screen, which says how far
  /// each platform goes).
  ///
  /// Refusing to quit is the app's own part of it (services/app_exit.dart);
  /// this is the window's. Throws where the platform would not, for
  /// [KioskMode] to tell the owner.
  static Future<void> keepOnScreen(bool keep) async {
    if (!canKeepOnScreen) return;
    try {
      await _channel.invokeMethod<void>('keepOnScreen', keep);
      // macOS pushes this itself, since a window in full screen has to leave
      // it first.
      if (defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux) macOSWindowIsFullScreen.value = keep;
    } on MissingPluginException {
      // Tests/embeddings without the native handler.
    }
  }

  /// Registers the receiving end of the channel. Call once at startup.
  /// Native pushes: macOS full-screen transitions, a kiosk's hold on the
  /// screen among them (feed halo_widgets' [macOSWindowIsFullScreen] so the
  /// header drops the traffic-light clearance while the buttons live in the
  /// system's auto-hiding titlebar overlay, or nowhere) and Windows/Linux maximize state (feeds
  /// [windowsWindowIsMaximized] for the caption buttons' maximize/restore
  /// glyph).
  static void init() {
    if (!_chromeless) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'fullScreenChanged') {
        macOSWindowIsFullScreen.value = call.arguments as bool? ?? false;
      } else if (call.method == 'maximizedChanged') {
        windowsWindowIsMaximized.value = call.arguments as bool? ?? false;
      } else if (call.method == 'menuAbout') {
        onShowReleaseOverlay?.call();
      } else if (call.method == 'menuPreferences') {
        onOpenSettings?.call();
      } else if (call.method == 'menuCheckForUpdates') {
        onCheckForUpdates?.call();
      } else if (call.method == 'windowClosing') {
        // Answered whatever happens — the runner closes the window on any
        // answer — so a teardown that throws is reported here, or the channel
        // turns it into an error reply nobody reads.
        try {
          await onWindowClosing?.call();
        } catch (e, st) {
          ErrorReportingService.report(e, st, context: 'exit:window-closing');
        }
      }
      return null;
    });
    if (defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux) {
      _syncMaximizedState();
    }
  }

  /// The native side only pushes maximize TRANSITIONS, so a fresh Dart side
  /// (launch, hot restart) must pull the current state or a maximized
  /// window would show the wrong caption glyph until the next transition.
  static Future<void> _syncMaximizedState() async {
    try {
      final maximized = await _channel.invokeMethod<bool>('getIsMaximized');
      if (maximized != null) windowsWindowIsMaximized.value = maximized;
    } on PlatformException {
      // Window gone or channel not ready; the next transition push corrects.
    } on MissingPluginException {
      // Tests/embeddings without the native handler.
    }
  }

  /// Tells the native window the current AppBar height so it can center the
  /// traffic-light buttons in it. Deduped: a no-op unless the height actually
  /// changed, so it's safe to call from a build method on every rebuild.
  static void reportTitleBarHeight(double height) {
    if (!_supported) return;
    if (_lastReported != null && (_lastReported! - height).abs() < 0.5) return;
    _lastReported = height;
    _channel.invokeMethod('setTitleBarHeight', {'height': height});
  }

  /// Tells the native window the smallest size the user may resize it to —
  /// `minWindowSize` (docs/design/layouts.md) times the current UI scale, so
  /// the floor holds in the UiScale-divided space the layouts measure in.
  /// Deduped like [reportTitleBarHeight]; called from the same builder so it
  /// re-reports when the font scale changes. Both chromeless platforms
  /// enforce it (macOS contentMinSize; Windows WM_GETMINMAXINFO).
  static void reportMinimumSize(Size size) {
    if (!_chromeless) return;
    if (_lastMinimumSize == size) return;
    _lastMinimumSize = size;
    _channel.invokeMethod('setMinimumSize', {'width': size.width, 'height': size.height});
  }
}
