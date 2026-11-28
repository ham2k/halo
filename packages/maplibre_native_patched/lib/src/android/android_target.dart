import 'package:maplibre_native/src/frame_target.dart';
import 'package:maplibre_native_ffi/maplibre_native_ffi.dart';

/// The Android target is not ported to the reshaped C API in this fork,
/// which renders on macOS only.
FrameTarget createAndroidTarget(LogicalExtent extent) =>
    throw UnsupportedError('This maplibre fork renders only on macOS.');
