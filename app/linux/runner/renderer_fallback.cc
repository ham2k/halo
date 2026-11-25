#include "renderer_fallback.h"

// epoxy's EGL header must come before anything else that includes EGL.
#include <epoxy/egl.h>

#include <errno.h>
#include <gtk/gtk.h>
#include <unistd.h>
#ifdef GDK_WINDOWING_WAYLAND
#include <gdk/gdkwayland.h>
#endif
#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

// Set on the process restarted on XWayland, so it knows GDK_BACKEND=x11 was
// this file's choice rather than the user's: it doesn't try XWayland a second
// time, and doesn't pass the variable on to the processes it launches (a
// browser, a file manager), which would otherwise start on XWayland too.
static const char* kReexecMarker = "HALO_RENDERER_FALLBACK_X11";

// What the pinned Flutter asks EGL for. kEngineConfig is fl_opengl_manager.cc's,
// for the contexts every frame renders in; kSubsurfaceConfig is
// fl_subsurface_egl.cc's, for the surface a Wayland view presents on; both
// files ask for kContextAttributes. A probe that asks for less than the engine
// does passes on exactly the machines that then go black, so
// test/guards/linux_renderer_probe_test.dart compares all three with the
// engine's sources.
static const EGLint kEngineConfig[] = {
    EGL_RED_SIZE,   8,
    EGL_GREEN_SIZE, 8,
    EGL_BLUE_SIZE,  8,
    EGL_ALPHA_SIZE, 8,
    EGL_DEPTH_SIZE, 8,
    EGL_STENCIL_SIZE, 8,
    EGL_NONE};
static const EGLint kSubsurfaceConfig[] = {
    EGL_SURFACE_TYPE, EGL_WINDOW_BIT,
    EGL_RENDERABLE_TYPE, EGL_OPENGL_ES2_BIT,
    EGL_RED_SIZE,   8,
    EGL_GREEN_SIZE, 8,
    EGL_BLUE_SIZE,  8,
    EGL_ALPHA_SIZE, 8,
    EGL_NONE};
static const EGLint kContextAttributes[] = {EGL_CONTEXT_CLIENT_VERSION, 2,
                                            EGL_NONE};

// GDK consumes the launcher's startup-notification token when it opens the
// display, and the process restarted on XWayland needs it back: without one,
// focus-stealing prevention can open its window unfocused or behind others.
static const char* kStartupTokens[] = {"DESKTOP_STARTUP_ID",
                                       "XDG_ACTIVATION_TOKEN"};
static gchar* startup_tokens[G_N_ELEMENTS(kStartupTokens)];

// A GLES context made the way the engine makes its own: from a config
// matching `attributes`, sharing `share` (or nothing), and current with no
// surface, as fl_opengl_manager.cc makes it. EGL_NO_CONTEXT when it can't.
static EGLContext egl_context(EGLDisplay display,
                              const EGLint* attributes,
                              EGLContext share,
                              const char* what) {
  EGLConfig config = nullptr;
  EGLint config_count = 0;
  if (!eglChooseConfig(display, attributes, &config, 1, &config_count)) {
    g_warning("No EGL config for the %s (0x%x)", what, eglGetError());
    return EGL_NO_CONTEXT;
  }
  if (config_count == 0) {
    g_warning("No EGL config for the %s", what);
    return EGL_NO_CONTEXT;
  }
  eglBindAPI(EGL_OPENGL_ES_API);
  EGLContext context =
      eglCreateContext(display, config, share, kContextAttributes);
  if (context == EGL_NO_CONTEXT) {
    g_warning("No EGL context for the %s (0x%x)", what, eglGetError());
    return EGL_NO_CONTEXT;
  }
  gboolean current =
      eglMakeCurrent(display, EGL_NO_SURFACE, EGL_NO_SURFACE, context);
  if (!current) {
    g_warning("Cannot make the %s EGL context current (0x%x)", what,
              eglGetError());
  }
  eglMakeCurrent(display, EGL_NO_SURFACE, EGL_NO_SURFACE, EGL_NO_CONTEXT);
  if (!current) {
    eglDestroyContext(display, context);
    return EGL_NO_CONTEXT;
  }
  return context;
}

static gboolean egl_works(EGLDisplay display, gboolean wayland) {
  if (display == EGL_NO_DISPLAY || !eglInitialize(display, nullptr, nullptr)) {
    g_warning("No EGL display (0x%x)", eglGetError());
    return FALSE;
  }
  EGLContext engine =
      egl_context(display, kEngineConfig, EGL_NO_CONTEXT, "engine");
  gboolean works = engine != EGL_NO_CONTEXT;
  if (works && wayland) {
    EGLContext subsurface =
        egl_context(display, kSubsurfaceConfig, engine, "Wayland surface");
    works = subsurface != EGL_NO_CONTEXT;
    if (works) {
      eglDestroyContext(display, subsurface);
    }
  }
  if (engine != EGL_NO_CONTEXT) {
    eglDestroyContext(display, engine);
  }
  // The engine initializes the display again for itself.
  eglTerminate(display);
  return works;
}

#ifdef GDK_WINDOWING_X11
// On X11 the engine presents each frame through a GdkGLContext
// (fl_view_renderer_opengl.cc), created on a window with the visual the app's
// own client-side-decorated window gets: GTK gives it the RGBA visual only when
// the screen is composited and the window manager supports _GTK_FRAME_EXTENTS.
static gboolean gdk_gl_works(GdkDisplay* display) {
  GdkScreen* screen = gdk_display_get_default_screen(display);
  GdkWindowAttr attributes = {};
  attributes.window_type = GDK_WINDOW_TOPLEVEL;
  attributes.wclass = GDK_INPUT_OUTPUT;
  attributes.width = 1;
  attributes.height = 1;
  gint mask = 0;
  GdkVisual* rgba = gdk_screen_get_rgba_visual(screen);
  if (rgba != nullptr && gdk_screen_is_composited(screen) &&
      gdk_x11_screen_supports_net_wm_hint(
          screen, gdk_atom_intern_static_string("_GTK_FRAME_EXTENTS"))) {
    attributes.visual = rgba;
    mask |= GDK_WA_VISUAL;
  }
  GdkWindow* window = gdk_window_new(nullptr, &attributes, mask);

  GError* error = nullptr;
  GdkGLContext* context = gdk_window_create_gl_context(window, &error);
  gboolean works =
      context != nullptr && gdk_gl_context_realize(context, &error);
  if (!works) {
    g_warning("No GDK OpenGL context: %s",
              error != nullptr ? error->message : "unknown error");
  }
  g_clear_error(&error);
  g_clear_object(&context);
  gdk_window_destroy(window);
  return works;
}
#endif

static gboolean display_can_render(GdkDisplay* display) {
#ifdef GDK_WINDOWING_WAYLAND
  if (GDK_IS_WAYLAND_DISPLAY(display)) {
    return egl_works(eglGetPlatformDisplayEXT(
                         EGL_PLATFORM_WAYLAND_EXT,
                         gdk_wayland_display_get_wl_display(display), nullptr),
                     TRUE);
  }
#endif
#ifdef GDK_WINDOWING_X11
  if (GDK_IS_X11_DISPLAY(display)) {
    return egl_works(eglGetPlatformDisplayEXT(
                         EGL_PLATFORM_X11_EXT,
                         gdk_x11_display_get_xdisplay(display), nullptr),
                     FALSE) &&
           gdk_gl_works(display);
  }
#endif
  // A backend the engine has no OpenGL path for; nothing here is known to do
  // better than leaving it alone.
  return TRUE;
}

// Replaces this process with a fresh start of the app, on XWayland when
// `xwayland`, otherwise on the session's own backend with the software
// renderer. Returns only when the restart failed.
static void restart(char** argv, gboolean xwayland) {
  for (gsize i = 0; i < G_N_ELEMENTS(kStartupTokens); i++) {
    if (startup_tokens[i] != nullptr) {
      g_setenv(kStartupTokens[i], startup_tokens[i], TRUE);
    }
  }
  if (xwayland) {
    g_setenv("GDK_BACKEND", "x11", TRUE);
    g_setenv(kReexecMarker, "1", TRUE);
  } else {
    g_unsetenv("GDK_BACKEND");
    g_unsetenv(kReexecMarker);
    g_setenv("FLUTTER_LINUX_RENDERER", "software", TRUE);
  }
  execv("/proc/self/exe", argv);
  g_warning("Could not restart the app: %s", g_strerror(errno));
  g_unsetenv("GDK_BACKEND");
  g_unsetenv(kReexecMarker);
}

void renderer_fallback_apply(char** argv) {
  if (g_getenv("FLUTTER_LINUX_RENDERER") != nullptr) {
    return;
  }
  const gboolean reexeced = g_getenv(kReexecMarker) != nullptr;
  for (gsize i = 0; i < G_N_ELEMENTS(kStartupTokens); i++) {
    startup_tokens[i] = g_strdup(g_getenv(kStartupTokens[i]));
  }

  // GtkApplication's startup initializes GTK again; that second call is a
  // no-op.
  if (!gtk_init_check(nullptr, nullptr)) {
    // XWayland was this file's choice and can't be reached (a stale DISPLAY,
    // XWayland turned off): going on would exit with "cannot open display",
    // where the software renderer on Wayland still draws.
    if (reexeced) {
      g_warning("XWayland is unreachable; restarting with Flutter's software "
                "renderer");
      restart(argv, FALSE);
    }
    // Otherwise the app's own startup reports the missing display.
    return;
  }
  if (reexeced) {
    g_unsetenv("GDK_BACKEND");
    g_unsetenv(kReexecMarker);
  }

  GdkDisplay* display = gdk_display_get_default();
  if (display_can_render(display)) {
    return;
  }

  if (reexeced) {
    // OpenGL fails on XWayland too, so the driver is the problem, not the
    // backend: software rendering is better on Wayland, which scales and
    // takes input methods natively.
    g_warning("OpenGL is unavailable on XWayland too; restarting with "
              "Flutter's software renderer");
    restart(argv, FALSE);
  }
#ifdef GDK_WINDOWING_WAYLAND
  else if (GDK_IS_WAYLAND_DISPLAY(display) &&
           g_getenv("GDK_BACKEND") == nullptr &&
           g_getenv("DISPLAY") != nullptr) {
    g_warning("OpenGL is unavailable on Wayland; restarting on XWayland");
    restart(argv, TRUE);
  }
#endif

  g_warning("OpenGL is unavailable; using Flutter's software renderer");
  g_setenv("FLUTTER_LINUX_RENDERER", "software", TRUE);
}
