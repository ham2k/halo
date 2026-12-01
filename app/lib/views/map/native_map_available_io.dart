// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:maplibre_native_ffi/maplibre_native_ffi.dart' show NetworkStatus, isNativeLibraryAvailable, setNetworkStatus;

import '../../services/connectivity_service.dart';
import '../../services/error_reporting_service.dart';

/// See native_map_available.dart. An engine that is bundled but unusable is
/// reported and treated as missing, so the map still shows, on the webview.
/// Only ever asked on macOS.
bool nativeMapAvailable() {
  final runs = macOSRunsEngine(Platform.operatingSystemVersion);
  if (runs == null) {
    ErrorReportingService.report(StateError('unreadable macOS version: ${Platform.operatingSystemVersion}'), StackTrace.current, context: 'nativemap');
  }
  if (runs != true) return false;
  try {
    return isNativeLibraryAvailable();
  } catch (error, stack) {
    ErrorReportingService.report(error, stack, context: 'nativemap');
    return false;
  }
}

/// The oldest macOS the bundled engine runs on: the deployment target of the
/// fork's macOS presets (`CMakePresets.json` in ham2k/maplibre-native-ffi),
/// which the library carries as its Mach-O minimum
/// (`otool -l lib/libmaplibre-native-c.dylib | grep minos`). It moves with the
/// engine (packages/maplibre_native_ffi_patched/PATCH.md).
const _engineMinimumMacOS = (major: 14, minor: 3);

/// Whether the macOS that [version] names, as `Platform.operatingSystemVersion`
/// words it ("Version 14.5 (Build 23F79)"), runs the engine; null when it names
/// none. On an older macOS the engine is never loaded: a library built for a
/// newer system can load and then crash at its first missing call, which no
/// catch survives, so the map stays on the webview there.
@visibleForTesting
bool? macOSRunsEngine(String version) {
  final match = RegExp(r'(\d+)(?:\.(\d+))?').firstMatch(version);
  if (match == null) return null;
  final major = int.parse(match[1]!);
  final minor = int.parse(match[2] ?? '0');
  return major > _engineMinimumMacOS.major || (major == _engineMinimumMacOS.major && minor >= _engineMinimumMacOS.minor);
}

StreamSubscription<bool>? _connectivity;

/// Whether a failure to set the status has been reported: it would fail the
/// same on every edge.
bool _statusFailureReported = false;

/// From the first native map on, has the engine try the network again as
/// soon as the device is back online, rather than when its backoff next
/// comes round: what failed or waits goes out at once. The engine is never
/// held offline. The device's offline verdict can be wrong (a sync service
/// that is down, an interface the OS misreports), and a map held offline on
/// it would fetch nothing while every host it needs answers. The status is
/// the whole process's, as the connectivity is, so this follows it for as
/// long as the app runs.
void nativeMapRetryOnReconnect() {
  _connectivity ??= ConnectivityService.offlineChanges.listen((offline) {
    if (offline) return;
    try {
      // Only a change of status reaches the requests waiting on one.
      try {
        setNetworkStatus(NetworkStatus.offline);
      } finally {
        setNetworkStatus(NetworkStatus.online);
      }
    } catch (error, stack) {
      if (_statusFailureReported) return;
      _statusFailureReported = true;
      ErrorReportingService.report(error, stack, context: 'nativemap');
    }
  });
}
