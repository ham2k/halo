// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Linux runner checks that OpenGL works before the engine starts, and
// falls back (XWayland, then the software renderer) when it doesn't
// (linux/runner/renderer_fallback.cc). It can only tell by asking EGL for
// what the engine will ask for. When a Flutter upgrade changes the engine's
// EGL configs, the probe keeps passing on machines where the engine now
// fails, and those machines get the black window the probe exists to
// prevent — with nothing in any build or test saying so.
//
// So the probe's configs are compared here with the pinned engine's own
// sources, which ship inside the Flutter SDK.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The initializer of the array called [name] in [source] (from [file]),
/// whitespace removed.
String _initializer(String source, String name, String file) {
  final match = RegExp('\\b$name\\[\\]\\s*=\\s*\\{([^}]*)\\}').firstMatch(source);
  if (match == null) fail('$file has no $name[] initializer; revisit linux/runner/renderer_fallback.cc against it');
  return match.group(1)!.replaceAll(RegExp(r'\s'), '');
}

void main() {
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];

  String engineSource(String file) {
    if (flutterRoot == null) fail('FLUTTER_ROOT is unset; the probe cannot be checked against the engine');
    final f = File('$flutterRoot/engine/src/flutter/shell/platform/linux/$file');
    if (!f.existsSync()) fail('$file is not in the Flutter SDK at $flutterRoot; the probe cannot be checked against the engine');
    return f.readAsStringSync();
  }

  String probe(String name) => _initializer(File('linux/runner/renderer_fallback.cc').readAsStringSync(), name, 'renderer_fallback.cc');

  for (final (name, file) in [('kEngineConfig', 'fl_opengl_manager.cc'), ('kSubsurfaceConfig', 'fl_subsurface_egl.cc')]) {
    test('$name asks EGL for the config $file asks for', () {
      expect(
        probe(name),
        _initializer(engineSource(file), 'config_attributes', file),
        reason: 'The engine\'s $file changed its EGL config. Copy it into $name in linux/runner/renderer_fallback.cc.',
      );
    });
    test('kContextAttributes asks EGL for the context $file asks for', () {
      expect(
        probe('kContextAttributes'),
        _initializer(engineSource(file), 'context_attributes', file),
        reason: 'The engine\'s $file changed the context it creates. Copy it into kContextAttributes in linux/runner/renderer_fallback.cc.',
      );
    });
  }

  test('the software fallback turns Impeller off before the engine starts', () {
    // The engine reads the project's Impeller setting when the view is made.
    // Turned off later, or not at all, the last fallback aborts at the first
    // text instead of drawing.
    final runner = File('linux/runner/my_application.cc').readAsStringSync();
    final off = RegExp(
      r'g_getenv\("FLUTTER_LINUX_RENDERER"\), "software"\) == 0\) \{\s*fl_dart_project_set_enable_impeller\(project, FALSE\);',
    ).firstMatch(runner);
    expect(off, isNotNull, reason: 'my_application.cc leaves Impeller on with the software renderer; see docs/quirks.md');
    expect(off!.start, lessThan(runner.indexOf('fl_view_new(project)')));
    expect(
      engineSource('fl_engine.cc'),
      allOf(contains('g_getenv("FLUTTER_LINUX_RENDERER")'), contains('"software"')),
      reason: 'The engine no longer picks its software renderer by this variable; revisit renderer_fallback.cc and my_application.cc',
    );
  });

  test('the engine still renders Wayland through EGL subsurfaces and X11 through GDK', () {
    // The probe tests EGL alone on Wayland and adds a GdkGLContext on X11
    // because that is how fl_view.cc splits the two. A change there leaves
    // the probe testing a path the engine no longer takes.
    final view = engineSource('fl_view.cc');
    expect(view, contains('GDK_IS_WAYLAND_DISPLAY'), reason: 'fl_view.cc no longer picks its renderer by display; revisit renderer_fallback.cc');
    expect(view, contains('fl_view_renderer_subsurface_new'), reason: 'fl_view.cc no longer uses the subsurface renderer; revisit renderer_fallback.cc');
    expect(
      engineSource('fl_view_renderer_opengl.cc'),
      contains('gdk_window_create_gl_context'),
      reason: 'The X11 renderer no longer presents through a GdkGLContext; revisit renderer_fallback.cc',
    );
  });
}
