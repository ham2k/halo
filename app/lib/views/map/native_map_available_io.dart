// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';

import 'package:maplibre_native_ffi/maplibre_native_ffi.dart' show NetworkStatus, isNativeLibraryAvailable, setNetworkStatus;

import '../../services/connectivity_service.dart';
import '../../services/error_reporting_service.dart';

/// See native_map_available.dart. An engine that is bundled but unusable is
/// reported and treated as missing, so the map still shows, on the webview.
bool nativeMapAvailable() {
  try {
    return isNativeLibraryAvailable();
  } catch (error, stack) {
    ErrorReportingService.report(error, stack, context: 'nativemap');
    return false;
  }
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
