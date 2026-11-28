import 'internal/c/maplibre_native_c.dart' show ensureAbiVersion;

/// Whether this build carries the MapLibre Native C library. The build hook
/// bundles none for a target it has no library for (hook/build.dart), and a
/// call into it then fails to resolve its symbol, which is what answers
/// false here. A library that is present but unusable, at another ABI
/// version or failing to load, throws: that is a broken build, not a missing
/// engine.
bool isNativeLibraryAvailable() {
  try {
    ensureAbiVersion();
    return true;
  } on ArgumentError {
    return false;
  }
}
