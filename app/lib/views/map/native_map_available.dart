// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Whether this build carries MapLibre's engine for the native map backend:
// the FFI binding has no web build, so web answers no without importing it.
// And whether a map draws with it, asked the same way by every pane that
// draws one, so the panes can't disagree about it.

import 'package:flutter/foundation.dart';

import 'native_map_available_stub.dart' if (dart.library.ffi) 'native_map_available_io.dart';

export 'native_map_available_stub.dart' if (dart.library.ffi) 'native_map_available_io.dart';

bool? _engine;

/// Whether a map draws with MapLibre's own engine in a Flutter texture: on
/// macOS only while it is an experiment ([experimentOn], EXP nativemap), and
/// only in a build that carries the engine (see
/// packages/maplibre_native_ffi_patched/PATCH.md), which otherwise keeps the
/// webview. The engine is asked about once the experiment is on, so a build
/// with it off never loads it.
bool nativeMapChosen({required bool experimentOn}) =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS && experimentOn && (_engine ??= nativeMapAvailable());
