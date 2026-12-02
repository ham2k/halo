# Vendored `maplibre` (flutter-maplibre)

The `maplibre` package of [flutter-maplibre](https://github.com/maplibre/flutter-maplibre)
at `834fc23` (main, 2026-11-19), with its siblings vendored beside it:
`maplibre_platform_interface_patched`, `maplibre_native_patched` and
`maplibre_web_patched`, and the C library's Dart binding in
`maplibre_native_ffi_patched`. `app/pubspec.yaml` points `maplibre` here, and
the packages reach each other by path rather than through upstream's pub
workspace. Their `test/`, `example/` and tooling stay upstream, as do their
dev dependencies; nothing in `./scripts/test.sh` analyzes or tests them.

They back the native map backend (EXP nativemap, `app/lib/views/map/native_map_view.dart`).

## Rendering through the C library built from mln-rs

Upstream renders through MapLibre Native's C++ core. These render through
the C API of [maplibre-native-ffi](https://github.com/maplibre/maplibre-native-ffi),
built from mln-rs, the Rust port, which draws the style spec's globe:

- `maplibre_native` attaches its session to an exported IOSurface ring on
  macOS (`darwin/darwin_target.dart`), resizes the session with the frame
  (`frame_target.dart`), and sends the light and the projection as style root
  properties (`style_controller.dart`). The camera deltas carry no gesture
  phase or momentum, so a release glides on as an animated delta of its own,
  with GL JS's inertia (`map_state.dart`), and the offline manager has no
  tile-limit event. The map lets go of the tiles it keeps for views it left
  once the camera rests for a second (`map_state.dart`), and keeps the images
  the app adds until the app removes them (`extensions.dart`).
- The Android and desktop render targets are stubs that throw
  `UnsupportedError`: the backend runs on macOS only so far. The Android
  plugin's Dart side and `jni` are gone (`jni` 1.x conflicted with
  `sentry_flutter`'s).
- The Swift package declares macOS 12.0, as the host app does.

## Style

- `StyleController.setSky` sends the style spec's `sky`.
- `StyleController.addImageFromPremultipliedRgba` takes premultiplied
  pixels as they are, on native maps.
- `StyleController.setGlobeShading` sends the engine's own `globe-shading`
  root property (see `maplibre_native_ffi_patched/PATCH.md`); the web map
  ignores it.

## Gestures (`maplibre_platform_interface`)

- A two-finger trackpad scroll zooms, around where the pointer is, rather
  than panning: the focal point a trackpad's scale update reports moves with
  the scroll.
- A two-finger trackpad twist turns the map past the pinch's threshold.
- A failed present logs the camera it failed on (`map_renderer.dart`).
