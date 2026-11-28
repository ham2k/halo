// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:maplibre_native_ffi/maplibre_native_ffi.dart' show isNativeLibraryAvailable;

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
