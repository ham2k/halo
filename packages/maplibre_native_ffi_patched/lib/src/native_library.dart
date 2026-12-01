import 'internal/c/maplibre_native_c.dart' show ensureAbiVersion;

/// Whether this build carries the MapLibre Native C library. The build hook
/// bundles none for a target it has no library for (hook/build.dart), and a
/// call into it then finds no asset, which is what answers false here. A
/// library that is present but unusable, at another ABI version or failing to
/// load, throws: that is a broken build, not a missing engine.
bool isNativeLibraryAvailable() {
  try {
    ensureAbiVersion();
    return true;
  } on ArgumentError catch (error) {
    // The VM throws ArgumentError both for an asset the build never declared
    // and for one it bundled but could not load, and only its message tells
    // them apart. Answering false to the second would hide a broken engine
    // behind the fallback.
    if (error.toString().contains('No asset with id')) return false;
    rethrow;
  }
}
