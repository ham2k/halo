// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Three WinSparkle settings the `auto_updater` plugin declares no method
// channel for, bound straight to the DLL it already bundles beside the exe
// (its CMakeLists links WinSparkle.lib and copies WinSparkle.dll into the
// build), so this needs no fork of the plugin and no second copy of the
// library.
//
// WHY EACH ONE IS HERE — none is optional:
//
//   win_sparkle_set_app_build_version
//     Without it WinSparkle compares the exe's whole FileVersion STRING
//     against the appcast's version. Its comparator classifies '-' and '+' as
//     string parts and compares them with a plain lexicographic compare, so
//     "26.8.1-alpha1+125" sorts ABOVE "26.8.1+130" ('-' is 0x2D, '+' is 0x2B)
//     and the older install judges itself newer, permanently. Handing it the
//     bare build number moves the comparison onto integers, exactly as macOS
//     compares CFBundleVersion, and no cosmetic change to a version NAME can
//     strand a fleet again. The appcast must then carry the build number in
//     `sparkle:version` and the display string in `sparkle:shortVersionString`
//     — app_dist/ci/build-windows.ps1 emits both.
//
//   win_sparkle_set_automatic_check_for_updates
//     Defaults to 0 "when not yet configured (as happens on first start)",
//     per winsparkle.h. Nothing else in the app or the installer ever sets it,
//     so scheduled checks never ran on Windows at all and an install only
//     learned about a release if the operator opened the About panel.
//
//     This writes a PERSISTED setting, so it carries the operator's own choice
//     (SettingsService.automaticUpdateChecks) rather than a hardcoded 1.
//     WinSparkle asks about this once, at first run, and offers no way back
//     afterwards — so a build that forced it on every launch would override a
//     "no" the operator could then never restate.
//
//   win_sparkle_set_update_check_interval
//     The plugin DOES expose this one, but calls it after its setFeedURL —
//     which is where it runs win_sparkle_init(), and every function here is
//     documented "can only be called BEFORE the first call to
//     win_sparkle_init()". Setting it here puts it in the supported order.
//
// ORDERING IS A CONTRACT, NOT A PREFERENCE. All of these belong to
// winsparkle.h's Configuration group, which is before-init only, and the
// plugin calls win_sparkle_init() inside its setFeedURL handler. So this must
// run before the FIRST setFeedURL of the process — see
// AutoUpdateService._ensureConfigured, which is the one place that happens.
//
// And the other end, which the plugin leaves undone. WinSparkle delivers its
// callbacks from its own threads — "found", "not found" and "error" from
// whichever thread ran the check — and the plugin turns each into a channel
// send from there. One that fires while the window's close is tearing the
// engine down sends into an engine that is already gone, and the process
// dies on its way out. win_sparkle_cleanup does not prevent that: in 0.8.1 it
// stops only the UI thread, and a check in flight carries on. Clearing the
// callbacks does: WinSparkle runs each one under the same lock its setters
// take, so once the last setter returns, none is running and none can start.
// winsparkle.h files the setters among the before-init functions, but the
// plugin itself registers them after init, and in the 0.8.1 it bundles each
// is a bare assignment under that lock with no init check.

import 'dart:ffi';
import 'dart:io' show Platform;

import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

import 'error_reporting_service.dart';

typedef _SetAppBuildVersionNative = Void Function(Pointer<Utf16>);
typedef _SetAppBuildVersion = void Function(Pointer<Utf16>);
typedef _SetIntNative = Void Function(Int32);
typedef _SetInt = void Function(int);
typedef _SetCallbackNative = Void Function(Pointer<NativeFunction<Void Function()>>);
typedef _SetCallback = void Function(Pointer<NativeFunction<Void Function()>>);

/// Every callback the plugin registers in its setFeedURL handler.
const _pluginCallbackSetters = [
  'win_sparkle_set_error_callback',
  'win_sparkle_set_shutdown_request_callback',
  'win_sparkle_set_did_find_update_callback',
  'win_sparkle_set_did_not_find_update_callback',
  'win_sparkle_set_update_cancelled_callback',
];

/// Applies the WinSparkle settings above. Returns whether they were actually
/// applied — false off Windows (where there is no WinSparkle at all) and false
/// if the DLL or a symbol can't be resolved.
///
/// Never throws. A missing symbol leaves the updater on its previous
/// behaviour, which is degraded but working; it must not take down the boot
/// path that calls this.
bool configureWinSparkleBeforeInit({required String buildVersion, required int checkIntervalSeconds, required bool automaticChecks}) {
  if (!Platform.isWindows) return false;

  try {
    // Already loaded — the plugin links the import library, so the DLL comes
    // in with the exe. This resolves that same module rather than mapping a
    // second copy, which is what keeps this shim and the plugin talking to one
    // WinSparkle instance.
    final lib = DynamicLibrary.open('WinSparkle.dll');

    final setAppBuildVersion = lib.lookupFunction<_SetAppBuildVersionNative, _SetAppBuildVersion>('win_sparkle_set_app_build_version');
    final setAutomaticChecks = lib.lookupFunction<_SetIntNative, _SetInt>('win_sparkle_set_automatic_check_for_updates');
    final setCheckInterval = lib.lookupFunction<_SetIntNative, _SetInt>('win_sparkle_set_update_check_interval');

    final build = buildVersion.toNativeUtf16();
    try {
      setAppBuildVersion(build);
    } finally {
      // `malloc`, matching `toNativeUtf16`'s own allocator — `Allocator.free`
      // is only defined against pointers that allocator produced. The two
      // happen to share an implementation on Windows today, which is exactly
      // what would make a divergence show up as heap corruption rather than a
      // failure. The callee copies the string, so freeing here is safe.
      malloc.free(build);
    }

    setAutomaticChecks(automaticChecks ? 1 : 0);
    setCheckInterval(checkIntervalSeconds);
    return true;
  } catch (e, st) {
    // Reached when the DLL is absent or a symbol name is wrong. Neither is
    // recoverable here, and the caller carries on — but this must NOT pass
    // quietly. The fallback state is the stranded one this whole shim exists
    // to escape: version comparison drops back to the FileVersion string, and
    // an affected install then never takes an update again. A release Windows
    // build is a GUI app with no console, so a debugPrint alone would leave
    // that with no signal anywhere at all.
    debugPrint('[auto-update] WinSparkle configuration unavailable: $e');
    ErrorReportingService.report(e, st, context: 'auto-update:winsparkle-config');
    return false;
  }
}

/// Clears every callback the plugin gave WinSparkle, waiting out one already
/// running, so no update event can reach the engine after the exit hook
/// returns. A no-op off Windows. Never throws: a quit carries on whatever
/// this says.
void detachWinSparkleCallbacks() {
  if (!Platform.isWindows) return;
  try {
    final lib = DynamicLibrary.open('WinSparkle.dll');
    for (final setter in _pluginCallbackSetters) {
      lib.lookupFunction<_SetCallbackNative, _SetCallback>(setter)(nullptr);
    }
  } catch (e, st) {
    ErrorReportingService.report(e, st, context: 'auto-update:winsparkle-detach');
  }
}
