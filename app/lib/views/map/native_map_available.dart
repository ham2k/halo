// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Whether this build carries MapLibre's engine for the native map backend:
// the FFI binding has no web build, so web answers no without importing it.

export 'native_map_available_stub.dart' if (dart.library.ffi) 'native_map_available_io.dart';
