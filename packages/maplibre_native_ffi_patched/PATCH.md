# Vendored `maplibre_native_ffi`

The Dart binding (`bindings/dart`) of
[maplibre-native-ffi](https://github.com/maplibre/maplibre-native-ffi) at
`79dee41` (main, 2026-11-23): its `lib/`, `hook/`, pubspec and license. Its
tests and tooling stay upstream. `maplibre_native_patched` depends on it here,
and `app/pubspec.yaml` does directly, for `isNativeLibraryAvailable`.

## Where the C library comes from (`hook/build.dart`)

In order:

1. The `local_build` user define, as upstream.
2. A `local_build` file beside this pubspec, which git ignores: one path to a
   local build of the C library, absolute or relative to the file. It keeps a
   developer's engine build out of the committed `app/pubspec.yaml`; hooks
   see a stripped environment, so a variable can't carry it. The hook depends
   on the file whether or not it exists, so writing, changing or deleting it
   reruns the hook; a path that names nothing fails the build.
3. The release that `hook/native_release.json` pins, downloaded, as upstream
   does, but from [Ham2K's fork](https://github.com/ham2k/maplibre-native-ffi)
   (below) rather than from upstream's releases.

A local build with no install for the target falls through to the pinned
release. A target with neither gets no library instead of a failed build:
`isNativeLibraryAvailable()` (`lib/src/native_library.dart`) then answers
false, and the app keeps the webview map. A local build that can't serve the
target as named still fails, as upstream's does: an install prefix built for
another platform, or a directory holding several installs for this one.

## The engine

The C library HaLo builds carries two patches to mln-rs:

- A `globe-shading` root property, outside the style spec, for a light fixed
  to the screen over the globe, a highlight, a shadow and a glow, drawn under
  the symbol layers (Metal only). The native map sends it with every style,
  so it needs an engine with the patch: one without it rejects the property.
- Number formatting on Apple platforms with ICU4X rather than the system
  ICU. App Store Connect refuses an iOS app whose binary imports
  `libicucore`'s functions (ITMS-90338), which upstream's `number-format`
  expression calls there.

The fork's `halo` branch is upstream at the commit this binding comes from,
plus the patches as `patches/mln-rs/0002-globe-shading.patch` and
`0003-apple-number-format-icu4x.patch`, which upstream's `mise deps` applies
with its own. Its *Ham2K engine release* workflow, run by hand with a new
`halo-*` tag, builds macos-arm64, macos-x64, ios-arm64, ios-simulator-arm64,
android-arm64, android-x64, linux-gnu-x64 and windows-x64, refuses an Apple
build whose dylibs link `libicucore`, and publishes the builds with their index,
`maplibre-native-c-artifacts.json`. That index is `hook/native_release.json`
here, as downloaded: to move to a new engine, run the workflow, then replace
the file with the new release's index. The app keeps the webview map on a
macOS older than the engine's macOS presets' deployment target, so a new
engine that raises it raises `_engineMinimumMacOS` in
`app/lib/views/map/native_map_available_io.dart` with it.
