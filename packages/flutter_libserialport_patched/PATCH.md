# Vendored `flutter_libserialport` 0.6.0

A copy of `flutter_libserialport` 0.6.0 from pub.dev, minus `android/`,
`example/` and `doc/`, with the Android platform removed from its
`pubspec.yaml`. `app/pubspec.yaml` and `app_dist/pubspec.yaml` both point
`flutter_libserialport` at this directory.

## No Android platform

Upstream's `android/build.gradle` applies the Kotlin Gradle Plugin
unconditionally. Under AGP 9's built-in Kotlin, which the app builds with, a
module that applies it fails the build. The module itself carries nothing the
app uses: its plugin class answers one `getPlatformVersion` call, and the
libserialport it builds cannot enumerate ports in a sandboxed Android app. On
Android, `serial_transport_io.dart` drives USB serial through
usb-serial-for-android (`UsbSerialChannel.kt`) and never touches
libserialport. Upstream's Android module also calls `jcenter()`, which Gradle
9 removed.

The README's platform list says the same.

Linux, macOS and Windows are upstream's, unchanged.
