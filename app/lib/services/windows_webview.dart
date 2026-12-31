// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The WebView2 environments every `InAppWebView` on Windows is built from,
// and the answer to "can this machine show a webview at all".
//
// Left to itself, `flutter_inappwebview_windows` creates its environment
// with a null user data folder, which WebView2 resolves to
// `{Executable}.WebView2` NEXT TO THE EXE — and creation fails outright when
// the process cannot create a directory there (an install under Program
// Files, a read-only or network location, a OneDrive-synced folder,
// Controlled Folder Access). The plugin gives Dart no way to recover: it
// calls `initialize()` fire-and-forget from `initState`, so the
// PlatformException escapes to the zone as a fatal report and the view stays
// blank for the rest of the session. So we make the environment ourselves,
// pointed at the app's own writable directory, and hand it to every
// `InAppWebView`.
//
// ONE environment per user data folder, not one per view: WebView2 shares a
// browser process between the webviews of a folder, and creating a second
// environment there whose options don't match the running one fails with
// ERROR_INVALID_STATE. There are two folders, because what a webview may
// reach is an option of its browser process: the one the app's views share, and
// an offline one for documents an extension wrote
// ([WindowsWebView.offlineEnvironment]).
//
// Callers must ask [isAvailable] before building an `InAppWebView`, and have
// something to show when it says no — the Map tab falls back to its OSM
// backend, the account login says it cannot sign in here. Resolving it is
// not free: unlike the runtime-version query it replaces, it spawns the
// browser process, so expect the first answer to take a noticeable moment.

import 'dart:io' show Directory, Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:path/path.dart' as p;

import 'app_storage.dart';
import 'error_reporting_service.dart';

/// Subdirectory of the app's data directory holding WebView2's user data —
/// caches, cookies and the profile the runtime insists on writing somewhere.
const kWebView2DataDirName = 'WebView2';

/// The same for [WindowsWebView.offlineEnvironment], beside the first and
/// never inside it: a folder belongs to one browser process.
const kWebView2OfflineDataDirName = 'WebView2-offline';

/// The oldest WebView2 runtime that asks the app before it opens a link to
/// another program (`ICoreWebView2_18`, docs/quirks.md).
const _oldestAskingRuntime = '114.0.1823.32';

/// Windows cannot give this app a webview. [cause] is the platform's account
/// of why: a PlatformException carrying the HRESULT or naming a runtime that
/// is too old, a FileSystemException from the user data folder, or the TimeoutException standing in for a
/// browser process that never came up.
///
/// The wrapper exists so ErrorPolicy can classify exactly this failure and
/// nothing else — a bare PlatformException reaching the policy from anywhere
/// else in the app has no webview to blame.
@immutable
class WindowsWebViewUnavailable implements Exception {
  final Object cause;

  const WindowsWebViewUnavailable(this.cause);

  @override
  String toString() => 'WindowsWebViewUnavailable: $cause';
}

/// One environment, and how far making it has come.
class _Creation {
  final bool offline;
  WebViewEnvironment? environment;
  bool? resolved;
  Future<bool>? pending;

  _Creation({required this.offline});
}

class WindowsWebView {
  WindowsWebView._();

  static _Creation _shared = _Creation(offline: false);
  static _Creation _offline = _Creation(offline: true);

  /// The environment to pass to every `InAppWebView` that may use the
  /// network. Null off Windows, where the platform's own webview needs none,
  /// and null on a Windows machine where creating it failed. Only meaningful
  /// once [isAvailable] has completed.
  static WebViewEnvironment? get environment => _shared.environment;

  /// The environment for a document that must reach no host: an extension's
  /// `html` panel. Null off Windows and where creating it failed, as
  /// [environment] is, and where the runtime is too old for one
  /// ([_refuseOldRuntime]). On Windows a view built with a null one has the
  /// network, so a caller builds none until [isOfflineAvailable] says yes.
  ///
  /// The plugin implements none of `blockNetworkLoads`, `blockNetworkImage`
  /// and `contentBlockers` on Windows, so the block is below the document
  /// instead: the browser process resolves no host, by name or by address, a
  /// proxy's included. A Content-Security-Policy in the document is no
  /// substitute: its `preconnect`, `dns-prefetch` and `prerender` links go
  /// out past one (docs/quirks.md).
  static WebViewEnvironment? get offlineEnvironment => _offline.environment;

  /// Resolved availability, once [isAvailable] has completed — lets a widget
  /// answer synchronously on later builds instead of flashing its fallback
  /// every time it mounts.
  static bool? get resolved => _shared.resolved;

  /// [resolved], for [isOfflineAvailable].
  static bool? get offlineResolved => _offline.resolved;

  /// Whether an `InAppWebView` can be created here, resolved once and
  /// remembered. Always true off Windows.
  static Future<bool> isAvailable() => _shared.pending ??= _resolve(_shared);

  /// [isAvailable], for a view built from [offlineEnvironment]. An answer of
  /// its own: the two are separate browser processes, and one can fail to
  /// start where the other runs.
  static Future<bool> isOfflineAvailable() => _offline.pending ??= _resolve(_offline);

  /// How long the browser process gets to come up before we give up on it.
  /// Without a deadline a WebView2 stuck mid-repair, or a Controlled Folder
  /// Access prompt sitting behind the app window, leaves `pending` holding a
  /// future that never settles — and every later caller awaiting the same
  /// dead future, with nothing logged and nothing shown. Generous, because a
  /// cold spawn on a slow disk is genuinely slow and a false negative here
  /// costs the operator their map.
  static const _deadline = Duration(seconds: 30);

  static Future<bool> _resolve(_Creation creation) async {
    final create = debugCreateEnvironment;
    if (create == null && (kIsWeb || !Platform.isWindows)) return creation.resolved = true;
    try {
      if (creation.offline) await _refuseOldRuntime().timeout(_deadline);
      creation.environment = await (create ?? () => _createEnvironment(offline: creation.offline))().timeout(_deadline);
      return creation.resolved = true;
    } catch (e, st) {
      // Wrapped, because the wrapper is what ErrorPolicy's rule matches on:
      // the disposition for this failure is decided there, once, not asserted
      // here (see docs/design/error-reporting.md). The cause travels with it,
      // carrying the HRESULT that is the only thing saying WHY a given
      // machine cannot run a webview.
      ErrorReportingService.report(WindowsWebViewUnavailable(e), st, context: 'windows-webview:create');
      return creation.resolved = false;
    }
  }

  /// Throws where the runtime is older than [_oldestAskingRuntime], or has no
  /// version to read. Such a runtime offers a document's link to another
  /// program to the operating system and never asks the app, so an
  /// extension's document gets no view there. The map and the Web Site pane
  /// show the app's own page and one the operator chose, and keep theirs.
  ///
  /// Asked before the environment is made: a runtime updated in between is
  /// then newer than the one checked, never older.
  static Future<void> _refuseOldRuntime() async {
    final version = await WebViewEnvironment.getAvailableVersion();
    final age = version == null ? null : await WebViewEnvironment.compareBrowserVersions(version1: version, version2: _oldestAskingRuntime);
    if (age != null && age >= 0) return;
    throw PlatformException(
      code: 'old-runtime',
      message: 'HTML panels need WebView2 $_oldestAskingRuntime or later, and this machine has ${version ?? 'none'}',
    );
  }

  /// `additionalBrowserArguments` disables WebView2's Chromium compositor:
  /// several Windows-only native crashes bottom out in DirectManipulation and
  /// D3D compositor frames (`mtx_do_lock`, `CContext::EmptyOutAllDDIBindPoints`),
  /// which is that layer. Rasterization and video decode stay on the GPU —
  /// this is milder than `--disable-gpu`'s full software-rendering fallback.
  ///
  /// [offline]'s `--host-resolver-rules` is the whole network block of
  /// [offlineEnvironment]: every host maps to one that is never found. The
  /// quotes are part of it, since Chromium takes an argument split at its
  /// spaces for no rule at all.
  ///
  /// Extracted so a test can assert the arguments are actually there — this
  /// path IS the mitigation, so a silent regression (a mistyped or dropped
  /// flag) brings the crash, or a panel's network, straight back with the
  /// suite still green.
  @visibleForTesting
  static WebViewEnvironmentSettings debugEnvironmentSettings(String userDataFolder, {bool offline = false}) => WebViewEnvironmentSettings(
    userDataFolder: userDataFolder,
    additionalBrowserArguments: offline ? '--disable-gpu-compositing --host-resolver-rules="MAP * ~NOTFOUND"' : '--disable-gpu-compositing',
  );

  static Future<WebViewEnvironment> _createEnvironment({required bool offline}) async {
    final folder = await Directory(await userDataFolderPath(offline: offline)).create(recursive: true);
    return WebViewEnvironment.create(settings: debugEnvironmentSettings(folder.path, offline: offline));
  }

  /// `%LOCALAPPDATA%\<edition>\WebView2` ([offline]'s folder is beside it),
  /// read from [environment] (the real process environment by default) rather
  /// than taken from [appDataDirectory]: that one falls back to the
  /// operator's Documents folder when its migration fails, and on Windows
  /// Documents is the OneDrive-synced location this class exists to stay out
  /// of. Only an unset %LOCALAPPDATA% — never the case for an interactive
  /// session — settles for wherever the app's other files ended up.
  ///
  /// [environment] is a parameter only because tests cannot mutate the real
  /// one in-process, and this path IS the fix: a silent regression to the
  /// default folder brings the whole bug back.
  @visibleForTesting
  static Future<String> userDataFolderPath({Map<String, String>? environment, bool offline = false}) async {
    final localAppData = (environment ?? Platform.environment)['LOCALAPPDATA'];
    final base = (localAppData == null || localAppData.isEmpty) ? (await appDataDirectory()).path : p.join(localAppData, windowsDataFolderName);
    return p.join(base, offline ? kWebView2OfflineDataDirName : kWebView2DataDirName);
  }

  /// Stands in for the platform call this class exists to survive. Tests need
  /// it because `Platform.isWindows` cannot be faked and the plugin's method
  /// channel isn't there to fail the way the affected machines do.
  @visibleForTesting
  static Future<WebViewEnvironment> Function()? debugCreateEnvironment;

  @visibleForTesting
  static void debugReset() {
    _shared = _Creation(offline: false);
    _offline = _Creation(offline: true);
    debugCreateEnvironment = null;
  }
}

/// Whether a pane may build an `InAppWebView` yet.
///
/// Three states rather than two, because "nobody has asked yet" is visibly
/// different from "no". The first Windows probe of a session spawns a browser
/// process and is allowed up to [WindowsWebView._deadline]; a pane that
/// renders a definite "not supported here" for that long is read as a verdict,
/// and the operator closes it rather than waiting out an answer that was going
/// to be yes.
enum WebviewSupport { pending, yes, no }

/// The platform rule every pane with no fallback of its own follows: the web
/// has an iframe, Linux has nothing, everything else but Windows is fine, and
/// Windows has to be asked.
///
/// Returns the answer available synchronously. [onResolved] fires later ONLY
/// when that answer is [WebviewSupport.pending] — a caller must still check
/// `mounted`, since a pane can be disposed while the browser process comes up.
///
/// [offline] asks for a view built from [WindowsWebView.offlineEnvironment].
///
/// Deliberately not used by the Map tab, which has a real fallback map and so
/// answers a different question: OSM is a worse map, not an absent one, and
/// showing it while the probe runs beats showing a spinner over a map the
/// operator could already be reading.
WebviewSupport probeWebviewSupport(void Function(bool) onResolved, {bool offline = false}) {
  if (kIsWeb) return WebviewSupport.yes;
  if (defaultTargetPlatform == TargetPlatform.linux) return WebviewSupport.no;
  if (defaultTargetPlatform != TargetPlatform.windows) return WebviewSupport.yes;
  final resolved = offline ? WindowsWebView.offlineResolved : WindowsWebView.resolved;
  if (resolved != null) return resolved ? WebviewSupport.yes : WebviewSupport.no;
  (offline ? WindowsWebView.isOfflineAvailable() : WindowsWebView.isAvailable()).then(onResolved);
  return WebviewSupport.pending;
}
