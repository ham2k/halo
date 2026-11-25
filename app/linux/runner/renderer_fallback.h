#ifndef RUNNER_RENDERER_FALLBACK_H_
#define RUNNER_RENDERER_FALLBACK_H_

// Checks, before the Flutter engine starts, that it will be able to draw, and
// moves it somewhere it can when it won't. Flutter's Linux embedder has no
// fallback of its own: when its OpenGL setup fails it logs a warning and
// leaves the window black for good.
//
// Wayland without a usable EGL context re-executes the app on XWayland
// (GDK_BACKEND=x11), which still renders on the GPU. When XWayland can't
// render either, or can't be reached, the app restarts once more on Wayland
// with Flutter's software renderer (FLUTTER_LINUX_RENDERER=software), which is
// also what any other backend without OpenGL gets. Either variable set by the
// user is left alone.
//
// Must run before g_application_run: it may replace the process.
void renderer_fallback_apply(char** argv);

#endif  // RUNNER_RENDERER_FALLBACK_H_
