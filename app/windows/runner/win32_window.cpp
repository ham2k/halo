#include "win32_window.h"

#include <commctrl.h>
#include <dwmapi.h>
#include <flutter_windows.h>
#include <shellapi.h>
#include <windowsx.h>

#include <cstdio>

#include "halo_edition.h"
#include "resource.h"

namespace {

/// Window attribute that enables dark mode window decorations.
///
/// Redefined in case the developer's machine has a Windows SDK older than
/// version 10.0.22000.0.
/// See: https://docs.microsoft.com/windows/win32/api/dwmapi/ne-dwmapi-dwmwindowattribute
#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif

constexpr const wchar_t kWindowClassName[] = L"FLUTTER_RUNNER_WIN32_WINDOW";

/// Registry key for app theme preference.
///
/// A value of 0 indicates apps should use dark mode. A non-zero or missing
/// value indicates apps should use light mode.
constexpr const wchar_t kGetPreferredBrightnessRegKey[] =
  L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize";
constexpr const wchar_t kGetPreferredBrightnessRegValue[] = L"AppsUseLightTheme";

/// Registry location where the window's placement (position, size, and
/// maximized state) is remembered between launches, stored as the raw
/// WINDOWPLACEMENT struct. Keyed per edition (HALO_REGISTRY_NAME_W) so separate
/// editions don't share — and clobber — each other's window geometry, matching
/// the per-bundle-id (macOS) and per-APPLICATION_ID (Linux) stores.
constexpr const wchar_t kWindowPlacementRegKey[] =
  L"Software\\Ham2K\\Halo\\" HALO_REGISTRY_NAME_W;
constexpr const wchar_t kWindowPlacementRegValue[] = L"WindowPlacement";

/// The window's actual rect, in screen coordinates, when it was closed neither
/// maximized nor minimized — stored beside the placement because a snapped
/// window's placement reports its pre-snap rect instead. Absent whenever the
/// placement alone is the answer.
constexpr const wchar_t kWindowRectRegValue[] = L"WindowRect";

// The number of Win32Window objects that currently exist.
static int g_active_window_count = 0;

using EnableNonClientDpiScaling = BOOL __stdcall(HWND hwnd);

// Scale helper to convert logical scaler values to physical using passed in
// scale factor
int Scale(int source, double scale_factor) {
  return static_cast<int>(source * scale_factor);
}

// Thickness (physical pixels) of the invisible resize band along the top
// edge of the chromeless window — the same metric the standard frame uses
// for its grips.
int TopResizeBandThickness(HWND hwnd) {
  UINT dpi = GetDpiForWindow(hwnd);
  return GetSystemMetricsForDpi(SM_CYSIZEFRAME, dpi) +
         GetSystemMetricsForDpi(SM_CXPADDEDBORDER, dpi);
}

// Whether a screen point falls in the chromeless window's top resize band.
// The ONE definition both hit-test halves share: the child subclass forwards
// (HTTRANSPARENT) exactly the points the top-level handler classifies as top
// grips — if these tests ever disagreed, top-edge resizing would silently
// break.
bool InTopResizeBand(HWND top_level, POINT screen_point) {
  // Nor on a window kept on screen, which has no frame to resize it by.
  if (IsZoomed(top_level) ||
      (GetWindowLongPtr(top_level, GWL_STYLE) & WS_THICKFRAME) == 0) {
    return false;
  }
  RECT window_rect;
  GetWindowRect(top_level, &window_rect);
  return screen_point.y < window_rect.top + TopResizeBandThickness(top_level);
}

// The extra outer size the window frame adds around the client area, so
// client-size floors can be converted to the outer sizes the tracking
// APIs work in.
SIZE FrameOutsets(HWND hwnd) {
  RECT window_rect;
  RECT client_rect;
  GetWindowRect(hwnd, &window_rect);
  GetClientRect(hwnd, &client_rect);
  return SIZE{
      (window_rect.right - window_rect.left) - client_rect.right,
      (window_rect.bottom - window_rect.top) - client_rect.bottom,
  };
}

// A placement decision the operator cannot see — the Flutter view put back,
// a snapped rect saved — for a console launch (stderr) and for DebugView or a
// debugger (OutputDebugString): a normal launch has neither console nor crash
// report for these.
void LogViewPlacement(const char* message) {
  std::fprintf(stderr, "%s\n", message);
  OutputDebugStringA(message);
  OutputDebugStringA("\n");
}

// Identifier for the subclass installed on the Flutter child view.
constexpr UINT_PTR kChildContentSubclassId = 1;

// Dynamically loads the |EnableNonClientDpiScaling| from the User32 module.
// This API is only needed for PerMonitor V1 awareness mode.
void EnableFullDpiSupportIfAvailable(HWND hwnd) {
  HMODULE user32_module = LoadLibraryA("User32.dll");
  if (!user32_module) {
    return;
  }
  auto enable_non_client_dpi_scaling =
      reinterpret_cast<EnableNonClientDpiScaling*>(
          GetProcAddress(user32_module, "EnableNonClientDpiScaling"));
  if (enable_non_client_dpi_scaling != nullptr) {
    enable_non_client_dpi_scaling(hwnd);
  }
  FreeLibrary(user32_module);
}

}  // namespace

// Manages the Win32Window's window class registration.
class WindowClassRegistrar {
 public:
  ~WindowClassRegistrar() = default;

  // Returns the singleton registrar instance.
  static WindowClassRegistrar* GetInstance() {
    if (!instance_) {
      instance_ = new WindowClassRegistrar();
    }
    return instance_;
  }

  // Returns the name of the window class, registering the class if it hasn't
  // previously been registered.
  const wchar_t* GetWindowClass();

  // Unregisters the window class. Should only be called if there are no
  // instances of the window.
  void UnregisterWindowClass();

 private:
  WindowClassRegistrar() = default;

  static WindowClassRegistrar* instance_;

  bool class_registered_ = false;
};

WindowClassRegistrar* WindowClassRegistrar::instance_ = nullptr;

const wchar_t* WindowClassRegistrar::GetWindowClass() {
  if (!class_registered_) {
    WNDCLASS window_class{};
    window_class.hCursor = LoadCursor(nullptr, IDC_ARROW);
    window_class.lpszClassName = kWindowClassName;
    window_class.style = CS_HREDRAW | CS_VREDRAW;
    window_class.cbClsExtra = 0;
    window_class.cbWndExtra = 0;
    window_class.hInstance = GetModuleHandle(nullptr);
    window_class.hIcon =
        LoadIcon(window_class.hInstance, MAKEINTRESOURCE(IDI_APP_ICON));
    window_class.hbrBackground = 0;
    window_class.lpszMenuName = nullptr;
    window_class.lpfnWndProc = Win32Window::WndProc;
    RegisterClass(&window_class);
    class_registered_ = true;
  }
  return kWindowClassName;
}

void WindowClassRegistrar::UnregisterWindowClass() {
  UnregisterClass(kWindowClassName, nullptr);
  class_registered_ = false;
}

Win32Window::Win32Window() {
  ++g_active_window_count;
}

Win32Window::~Win32Window() {
  --g_active_window_count;
  Destroy();
}

bool Win32Window::Create(const std::wstring& title,
                         const Point& origin,
                         const Size& size) {
  Destroy();

  const wchar_t* window_class =
      WindowClassRegistrar::GetInstance()->GetWindowClass();

  const POINT target_point = {static_cast<LONG>(origin.x),
                              static_cast<LONG>(origin.y)};
  HMONITOR monitor = MonitorFromPoint(target_point, MONITOR_DEFAULTTONEAREST);
  UINT dpi = FlutterDesktopGetDpiForMonitor(monitor);
  double scale_factor = dpi / 96.0;

  HWND window = CreateWindow(
      window_class, title.c_str(), WS_OVERLAPPEDWINDOW,
      Scale(origin.x, scale_factor), Scale(origin.y, scale_factor),
      Scale(size.width, scale_factor), Scale(size.height, scale_factor),
      nullptr, nullptr, GetModuleHandle(nullptr), this);

  if (!window) {
    return false;
  }

  UpdateTheme(window);

  // The chromeless frame (WM_NCCALCSIZE above) only applies when Windows
  // recalculates the frame; the initial frame from CreateWindow used the
  // default calculation, so without this kick the standard title bar and
  // borders stay until the first user resize. Done before OnCreate so the
  // Flutter view is created at the enlarged (caption-free) client size.
  SetWindowPos(window, nullptr, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE |
                   SWP_FRAMECHANGED);

  // Restore the remembered position/size/maximized state over the default
  // origin/size, while the window is still hidden (it isn't shown until the
  // first Flutter frame calls Show()) — so there's no launch flash.
  RestoreWindowPlacement();

  return OnCreate();
}

bool Win32Window::Show() {
  // A hide sent to the view while this window is still hidden can clear its
  // WS_VISIBLE without a WM_WINDOWPOSCHANGING for ChildContentProc to
  // refuse. Once this window is visible, every hide goes through that
  // message.
  PutChildContentBack("before showing the window");
  return ShowWindow(window_handle_,
                    restore_maximized_ ? SW_SHOWMAXIMIZED : SW_SHOWNORMAL);
}

// static
LRESULT CALLBACK Win32Window::WndProc(HWND const window,
                                      UINT const message,
                                      WPARAM const wparam,
                                      LPARAM const lparam) noexcept {
  if (message == WM_NCCREATE) {
    auto window_struct = reinterpret_cast<CREATESTRUCT*>(lparam);
    SetWindowLongPtr(window, GWLP_USERDATA,
                     reinterpret_cast<LONG_PTR>(window_struct->lpCreateParams));

    auto that = static_cast<Win32Window*>(window_struct->lpCreateParams);
    EnableFullDpiSupportIfAvailable(window);
    that->window_handle_ = window;
  } else if (Win32Window* that = GetThisFromHandle(window)) {
    return that->MessageHandler(window, message, wparam, lparam);
  }

  return DefWindowProc(window, message, wparam, lparam);
}

LRESULT
Win32Window::MessageHandler(HWND hwnd,
                            UINT const message,
                            WPARAM const wparam,
                            LPARAM const lparam) noexcept {
  switch (message) {
    // Chromeless window: no title bar, no visible border — the app's own
    // header reaches the very top, mirroring the macOS runner's transparent
    // titlebar (MainFlutterWindow.swift). Keeping WS_OVERLAPPEDWINDOW and
    // reshaping the frame here (instead of WS_POPUP) preserves the native
    // resize grips, minimize/maximize animations, Aero Snap, and the DWM
    // shadow.
    case WM_NCCALCSIZE: {
      if (!wparam) {
        break;
      }
      auto* params = reinterpret_cast<NCCALCSIZE_PARAMS*>(lparam);
      const LONG original_top = params->rgrc[0].top;
      // Let the default frame compute its insets, then restore the top so
      // the caption disappears while the side/bottom resize borders (which
      // live in the invisible band OUTSIDE the visible edge) stay intact.
      const LRESULT def_result =
          DefWindowProc(hwnd, WM_NCCALCSIZE, wparam, lparam);
      if (def_result != 0) {
        return def_result;
      }
      params->rgrc[0].top = original_top;
      // A maximized window hangs past the monitor edge by the frame width;
      // without re-adding that inset at the top, the header's top band would
      // sit offscreen.
      if (IsZoomed(hwnd)) {
        params->rgrc[0].top += TopResizeBandThickness(hwnd);
        // Leave one pixel for a top-docked auto-hide taskbar, or hovering
        // the top edge could never summon it while we're maximized (the
        // same shave Windows Terminal and Chromium apply).
        MONITORINFO monitor_info = {sizeof(MONITORINFO)};
        if (GetMonitorInfo(MonitorFromWindow(hwnd, MONITOR_DEFAULTTONEAREST),
                           &monitor_info)) {
          APPBARDATA autohide = {sizeof(APPBARDATA)};
          autohide.uEdge = ABE_TOP;
          autohide.rc = monitor_info.rcMonitor;
          if (SHAppBarMessage(ABM_GETAUTOHIDEBAREX, &autohide)) {
            params->rgrc[0].top += 1;
          }
        }
      }
      return 0;
    }

    case WM_NCHITTEST: {
      // With the caption removed, the client area reaches the window top,
      // so the default proc reports HTCLIENT there. Points in the top band
      // only arrive here after the Flutter child returns HTTRANSPARENT for
      // them (ChildContentProc) — translate them to the resize grips the
      // standard frame would have offered.
      const LRESULT hit = DefWindowProc(hwnd, WM_NCHITTEST, wparam, lparam);
      if (hit == HTCLIENT) {
        const POINT point = {GET_X_LPARAM(lparam), GET_Y_LPARAM(lparam)};
        if (InTopResizeBand(hwnd, point)) {
          RECT window_rect;
          GetWindowRect(hwnd, &window_rect);
          const int band = TopResizeBandThickness(hwnd);
          if (point.x < window_rect.left + 2 * band) {
            return HTTOPLEFT;
          }
          if (point.x >= window_rect.right - 2 * band) {
            return HTTOPRIGHT;
          }
          return HTTOP;
        }
      }
      return hit;
    }

    case WM_GETMINMAXINFO: {
      if (min_content_width_ > 0 && min_content_height_ > 0) {
        UINT dpi = GetDpiForWindow(hwnd);
        double scale_factor = dpi / 96.0;
        // ptMinTrackSize constrains the OUTER rect; the floor is a CLIENT
        // size, so add the frame's outsets (the invisible side/bottom
        // resize borders the custom WM_NCCALCSIZE keeps) or the client
        // could be dragged below the layouts.md minimum.
        const SIZE frame = FrameOutsets(hwnd);
        auto* info = reinterpret_cast<MINMAXINFO*>(lparam);
        info->ptMinTrackSize.x =
            Scale(static_cast<int>(min_content_width_), scale_factor) + frame.cx;
        info->ptMinTrackSize.y =
            Scale(static_cast<int>(min_content_height_), scale_factor) + frame.cy;
        return 0;
      }
      break;
    }

    case WM_DESTROY:
      // Remember where the window was before it goes away (the handle is still
      // valid here). Covers the normal close path.
      SaveWindowPlacement();
      window_handle_ = nullptr;
      Destroy();
      if (quit_on_close_) {
        PostQuitMessage(0);
      }
      return 0;

    case WM_DISPLAYCHANGE:
      if (kept_on_screen_) {
        FillMonitor();
      }
      break;

    case WM_SYSCOMMAND: {
      // A kept window has none of these on a menu or a frame, but another
      // program, or a shortcut of the system's, can still send them.
      const WPARAM command = wparam & 0xFFF0;
      if (kept_on_screen_ && (command == SC_MINIMIZE || command == SC_MAXIMIZE ||
                              command == SC_MOVE || command == SC_SIZE)) {
        return 0;
      }
      break;
    }

    case WM_DPICHANGED: {
      if (kept_on_screen_) {
        FillMonitor();
        return 0;
      }
      auto newRectSize = reinterpret_cast<RECT*>(lparam);
      LONG newWidth = newRectSize->right - newRectSize->left;
      LONG newHeight = newRectSize->bottom - newRectSize->top;

      SetWindowPos(hwnd, nullptr, newRectSize->left, newRectSize->top, newWidth,
                   newHeight, SWP_NOZORDER | SWP_NOACTIVATE);

      return 0;
    }
    case WM_SIZE: {
      RECT rect = GetClientArea();
      if (child_content_ != nullptr) {
        // Size and position the child window.
        MoveWindow(child_content_, rect.left, rect.top, rect.right - rect.left,
                   rect.bottom - rect.top, TRUE);
      }
      return 0;
    }

    case WM_ACTIVATE:
      if (child_content_ != nullptr) {
        SetFocus(child_content_);
      }
      return 0;

    case WM_DWMCOLORIZATIONCOLORCHANGED:
      UpdateTheme(hwnd);
      return 0;
  }

  return DefWindowProc(window_handle_, message, wparam, lparam);
}

void Win32Window::Destroy() {
  // Tearing the child down hides it; ChildContentProc must not refuse that.
  child_content_ = nullptr;
  OnDestroy();

  if (window_handle_) {
    DestroyWindow(window_handle_);
    window_handle_ = nullptr;
  }
  if (g_active_window_count == 0) {
    WindowClassRegistrar::GetInstance()->UnregisterWindowClass();
  }
}

Win32Window* Win32Window::GetThisFromHandle(HWND const window) noexcept {
  return reinterpret_cast<Win32Window*>(
      GetWindowLongPtr(window, GWLP_USERDATA));
}

void Win32Window::SetChildContent(HWND content) {
  child_content_ = content;
  SetParent(content, window_handle_);
  // The child covers the entire client area, which in the chromeless window
  // includes the top resize band; without this subclass every hit-test up
  // there would stop at the child and the top edge couldn't be resized.
  //
  // The same subclass keeps the child visible and filling the client area
  // (ChildContentProc).
  SetWindowSubclass(content, ChildContentProc, kChildContentSubclassId,
                    reinterpret_cast<DWORD_PTR>(this));
  RECT frame = GetClientArea();

  MoveWindow(content, frame.left, frame.top, frame.right - frame.left,
             frame.bottom - frame.top, true);
  // A hide that reached the view before the subclass did.
  PutChildContentBack("while hosting the view");

  SetFocus(child_content_);
}

// static
LRESULT CALLBACK Win32Window::ChildContentProc(HWND hwnd,
                                               UINT message,
                                               WPARAM wparam,
                                               LPARAM lparam,
                                               UINT_PTR /* subclass_id */,
                                               DWORD_PTR ref_data) {
  auto* that = reinterpret_cast<Win32Window*>(ref_data);
  if (message == WM_WINDOWPOSCHANGING && that->child_content_ == hwnd) {
    // The child is always visible and always exactly the client area; this
    // window never asks for anything else. Another process can: PowerToys
    // FancyZones' "move newly created windows to their last known zone"
    // places the Flutter view as if it were an app window, and its queued
    // placement hides it or moves it inside the frame. With no background
    // brush on this window, what shows then is a blank window, or a white
    // box on black, on every launch until the saved placement is cleared.
    // Refused here rather than repaired after the fact, because that
    // placement can land at any point after Show(); a hide that lands before
    // it may skip this message, and Show() puts that one back.
    auto* pos = reinterpret_cast<WINDOWPOS*>(lparam);
    RECT client;
    if (!GetClientRect(that->window_handle_, &client)) {
      return DefSubclassProc(hwnd, message, wparam, lparam);
    }
    const bool hides = (pos->flags & SWP_HIDEWINDOW) != 0;
    const bool moves = (pos->flags & SWP_NOMOVE) == 0 &&
                       (pos->x != client.left || pos->y != client.top);
    const bool sizes = (pos->flags & SWP_NOSIZE) == 0 &&
                       (pos->cx != client.right - client.left ||
                        pos->cy != client.bottom - client.top);
    if (hides || moves || sizes) {
      char line[200];
      std::snprintf(line, sizeof(line),
                    "[window] refused a placement of the Flutter view:%s%s%s "
                    "(asked %d,%d %dx%d flags 0x%x; client %ldx%ld)",
                    hides ? " hide" : "", moves ? " move" : "",
                    sizes ? " resize" : "", pos->x, pos->y, pos->cx, pos->cy,
                    pos->flags, client.right - client.left,
                    client.bottom - client.top);
      LogViewPlacement(line);
      pos->flags &= ~SWP_HIDEWINDOW;
      pos->x = client.left;
      pos->y = client.top;
      pos->cx = client.right - client.left;
      pos->cy = client.bottom - client.top;
    }
  } else if (message == WM_NCHITTEST) {
    HWND top_level = that->window_handle_;
    const POINT point = {GET_X_LPARAM(lparam), GET_Y_LPARAM(lparam)};
    if (top_level && InTopResizeBand(top_level, point)) {
      // Fall through to the top-level window, whose WM_NCHITTEST turns
      // this band into the top resize grips.
      return HTTRANSPARENT;
    }
  }
  return DefSubclassProc(hwnd, message, wparam, lparam);
}

void Win32Window::PutChildContentBack(const char* moment) {
  if (child_content_ == nullptr) {
    return;
  }
  RECT client;
  RECT child;
  if (!GetClientRect(window_handle_, &client) ||
      !GetWindowRect(child_content_, &child)) {
    return;
  }
  MapWindowPoints(nullptr, window_handle_, reinterpret_cast<POINT*>(&child), 2);
  const bool hidden =
      (GetWindowLongPtr(child_content_, GWL_STYLE) & WS_VISIBLE) == 0;
  const bool misplaced = EqualRect(&child, &client) == FALSE;
  if (!hidden && !misplaced) {
    return;
  }
  char line[200];
  std::snprintf(line, sizeof(line),
                "[window] put the Flutter view back %s:%s%s (was %ld,%ld "
                "%ldx%ld; client %ldx%ld)",
                moment, hidden ? " hidden" : "", misplaced ? " misplaced" : "",
                child.left, child.top, child.right - child.left,
                child.bottom - child.top, client.right - client.left,
                client.bottom - client.top);
  LogViewPlacement(line);
  if (hidden) {
    ShowWindow(child_content_, SW_SHOWNA);
  }
  if (misplaced) {
    MoveWindow(child_content_, client.left, client.top,
               client.right - client.left, client.bottom - client.top, TRUE);
  }
}

void Win32Window::SetMinimumContentSize(double width, double height) {
  min_content_width_ = width;
  min_content_height_ = height;
  // Never resize a maximized window in place — that leaves WS_MAXIMIZE set
  // on bounds that no longer match (stale restore rect, wrong caption
  // glyph). The floor re-applies through WM_GETMINMAXINFO on the next
  // user-driven track anyway.
  if (IsZoomed(window_handle_) || kept_on_screen_) {
    return;
  }
  // WM_GETMINMAXINFO only constrains FUTURE resizes; a floor that grew must
  // also lift the current window (same reasoning as the macOS runner's
  // setMinimumSize handler).
  RECT client = GetClientArea();
  UINT dpi = GetDpiForWindow(window_handle_);
  double scale_factor = dpi / 96.0;
  LONG min_w = Scale(static_cast<int>(width), scale_factor);
  LONG min_h = Scale(static_cast<int>(height), scale_factor);
  LONG current_w = client.right - client.left;
  LONG current_h = client.bottom - client.top;
  if (current_w < min_w || current_h < min_h) {
    RECT window_rect;
    GetWindowRect(window_handle_, &window_rect);
    LONG frame_w = (window_rect.right - window_rect.left) - current_w;
    LONG frame_h = (window_rect.bottom - window_rect.top) - current_h;
    SetWindowPos(window_handle_, nullptr, 0, 0,
                 (current_w < min_w ? min_w : current_w) + frame_w,
                 (current_h < min_h ? min_h : current_h) + frame_h,
                 SWP_NOMOVE | SWP_NOZORDER | SWP_NOACTIVATE);
  }
}

void Win32Window::KeepOnScreen(bool keep) {
  if (!window_handle_ || keep == kept_on_screen_) {
    return;
  }
  if (keep) {
    placement_before_.length = sizeof(placement_before_);
    GetWindowPlacement(window_handle_, &placement_before_);
    if (!IsWindowVisible(window_handle_)) {
      // Not shown yet, at launch: Show() is to reveal it as it is kept, and
      // the state it would have opened in is the one to go back to.
      placement_before_.showCmd =
          restore_maximized_ ? SW_SHOWMAXIMIZED : SW_SHOWNORMAL;
      restore_maximized_ = false;
    } else if (IsZoomed(window_handle_) || IsIconic(window_handle_)) {
      // A maximized window keeps its state under a new size, and is laid out
      // for that (WM_NCCALCSIZE).
      ShowWindow(window_handle_, SW_SHOWNORMAL);
    }
    kept_on_screen_ = true;
    // Read after the show above, which changes it.
    SetWindowLongPtr(window_handle_, GWL_STYLE,
                     GetWindowLongPtr(window_handle_, GWL_STYLE) &
                         ~static_cast<LONG_PTR>(WS_OVERLAPPEDWINDOW));
    FillMonitor();
  } else {
    kept_on_screen_ = false;
    SetWindowLongPtr(
        window_handle_, GWL_STYLE,
        GetWindowLongPtr(window_handle_, GWL_STYLE) | WS_OVERLAPPEDWINDOW);
    SetWindowPlacement(window_handle_, &placement_before_);
    SetWindowPos(window_handle_, HWND_NOTOPMOST, 0, 0, 0, 0,
                 SWP_NOMOVE | SWP_NOSIZE | SWP_FRAMECHANGED);
  }
}

void Win32Window::FillMonitor() {
  MONITORINFO monitor = {sizeof(MONITORINFO)};
  if (!GetMonitorInfo(MonitorFromWindow(window_handle_, MONITOR_DEFAULTTONEAREST),
                      &monitor)) {
    return;
  }
  const RECT& area = monitor.rcMonitor;
  SetWindowPos(window_handle_, HWND_TOPMOST, area.left, area.top,
               area.right - area.left, area.bottom - area.top,
               SWP_FRAMECHANGED);
}

RECT Win32Window::GetClientArea() {
  RECT frame;
  GetClientRect(window_handle_, &frame);
  return frame;
}

HWND Win32Window::GetHandle() {
  return window_handle_;
}

void Win32Window::SetQuitOnClose(bool quit_on_close) {
  quit_on_close_ = quit_on_close;
}

bool Win32Window::OnCreate() {
  // No-op; provided for subclasses.
  return true;
}

void Win32Window::OnDestroy() {
  // No-op; provided for subclasses.
}

void Win32Window::UpdateTheme(HWND const window) {
  DWORD light_mode;
  DWORD light_mode_size = sizeof(light_mode);
  LSTATUS result = RegGetValue(HKEY_CURRENT_USER, kGetPreferredBrightnessRegKey,
                               kGetPreferredBrightnessRegValue,
                               RRF_RT_REG_DWORD, nullptr, &light_mode,
                               &light_mode_size);

  if (result == ERROR_SUCCESS) {
    BOOL enable_dark_mode = light_mode == 0;
    DwmSetWindowAttribute(window, DWMWA_USE_IMMERSIVE_DARK_MODE,
                          &enable_dark_mode, sizeof(enable_dark_mode));
  }
}

void Win32Window::SaveWindowPlacement() {
  // The size a kiosk gave the window is not one to come back to.
  if (!window_handle_ || kept_on_screen_) {
    return;
  }
  WINDOWPLACEMENT placement{};
  placement.length = sizeof(placement);
  if (!GetWindowPlacement(window_handle_, &placement)) {
    return;
  }
  // A snapped window comes back at its snapped size and position, as an
  // ordinary window; Windows has no way to restore the snap itself. Its
  // placement reports the pre-snap rect, so the actual rect of any window
  // closed neither maximized nor minimized is kept as well, in screen
  // coordinates. Kept for every such window rather than only a detected
  // snap: the rect is right either way, and no detection means none to miss.
  RECT window_rect{};
  const bool keep_rect = placement.showCmd == SW_SHOWNORMAL &&
                         GetWindowRect(window_handle_, &window_rect);
  HKEY key = nullptr;
  if (RegCreateKeyEx(HKEY_CURRENT_USER, kWindowPlacementRegKey, 0, nullptr,
                     REG_OPTION_NON_VOLATILE, KEY_SET_VALUE, nullptr, &key,
                     nullptr) == ERROR_SUCCESS) {
    RegSetValueEx(key, kWindowPlacementRegValue, 0, REG_BINARY,
                  reinterpret_cast<const BYTE*>(&placement),
                  sizeof(placement));
    if (keep_rect) {
      RegSetValueEx(key, kWindowRectRegValue, 0, REG_BINARY,
                    reinterpret_cast<const BYTE*>(&window_rect),
                    sizeof(window_rect));
      char line[200];
      std::snprintf(line, sizeof(line),
                    "[window] saved the window rect %ld,%ld %ldx%ld",
                    window_rect.left, window_rect.top,
                    window_rect.right - window_rect.left,
                    window_rect.bottom - window_rect.top);
      LogViewPlacement(line);
    } else {
      // A rect left over from an earlier close would override this
      // placement's maximized or restore state.
      RegDeleteValue(key, kWindowRectRegValue);
    }
    RegCloseKey(key);
  }
}

void Win32Window::RestoreWindowPlacement() {
  WINDOWPLACEMENT placement{};
  DWORD size = sizeof(placement);
  if (RegGetValue(HKEY_CURRENT_USER, kWindowPlacementRegKey,
                  kWindowPlacementRegValue, RRF_RT_REG_BINARY, nullptr,
                  &placement, &size) != ERROR_SUCCESS ||
      size != sizeof(placement) || placement.length != sizeof(placement)) {
    return;
  }
  // Drop a saved rect that no longer intersects any connected monitor (e.g. an
  // external display that's been unplugged) rather than stranding the window
  // offscreen — fall back to the default origin/size Create() started with.
  if (MonitorFromRect(&placement.rcNormalPosition, MONITOR_DEFAULTTONULL) ==
      nullptr) {
    return;
  }
  restore_maximized_ =
      placement.showCmd == SW_SHOWMAXIMIZED ||
      (placement.showCmd == SW_SHOWMINIMIZED &&
       (placement.flags & WPF_RESTORETOMAXIMIZED) != 0);
  // Apply the restore rect while still hidden; Show() reveals it (maximized or
  // normal) once the first Flutter frame has rendered. Never launch minimized.
  placement.showCmd = SW_HIDE;
  SetWindowPlacement(window_handle_, &placement);

  // The actual rect a normal window was closed at, which differs from the
  // placement's when it was snapped. Applied after the placement: a snap
  // usually stays on the monitor of the rect it came from, so this move
  // rarely crosses into another DPI.
  if (restore_maximized_) {
    return;
  }
  RECT window_rect{};
  DWORD rect_size = sizeof(window_rect);
  if (RegGetValue(HKEY_CURRENT_USER, kWindowPlacementRegKey,
                  kWindowRectRegValue, RRF_RT_REG_BINARY, nullptr,
                  &window_rect, &rect_size) != ERROR_SUCCESS ||
      rect_size != sizeof(window_rect) ||
      MonitorFromRect(&window_rect, MONITOR_DEFAULTTONULL) == nullptr) {
    return;
  }
  SetWindowPos(window_handle_, nullptr, window_rect.left, window_rect.top,
               window_rect.right - window_rect.left,
               window_rect.bottom - window_rect.top,
               SWP_NOZORDER | SWP_NOACTIVATE);
}
