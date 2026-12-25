import Cocoa

/// Holds the window over everything on this Mac's screens until kiosk mode
/// lets it go (docs/design/kiosk.md § Keeping the app on screen).
///
/// Three things together. The presentation options take away the Dock, the
/// menu bar, ⌘-Tab, Force Quit and logging out, but only while this app is the
/// active one; so it takes the front, and the keyboard, back from whatever got
/// them; and the window sits above what another program can still open. A
/// launcher's panel is the case for the last two: a shortcut of its own opens
/// it over ordinary windows, and it takes the keyboard without its app ever
/// becoming the active one.
///
/// The window covers the screen itself rather than going into the system's
/// full screen, which is a Space of its own that a swipe leaves.
///
/// Refusing to quit is Dart's part of it (services/app_exit.dart).
final class KioskScreen {
  /// AppKit raises on a set it finds inconsistent: all that disables needs
  /// the Dock hidden, and a hidden menu bar needs the Dock hidden too.
  private static let options: NSApplication.PresentationOptions = [
    .hideDock, .hideMenuBar, .disableAppleMenu, .disableProcessSwitching,
    .disableForceQuit, .disableSessionTermination, .disableHideApplication,
  ]

  /// Every Space, and another app's full screen: a swipe finds the window
  /// there too.
  private static let everywhere: NSWindow.CollectionBehavior = [
    .canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle,
  ]

  /// Over launchers, notifications and the menu bar; under the system's own
  /// password windows and its on-screen keyboard.
  private static let level = NSWindow.Level.screenSaver

  /// The system's own windows that ask for a password, a fingerprint or a
  /// permission. They keep the keyboard while they are up: taken back every
  /// half second, no password could be typed into one, and with Force Quit off
  /// there would be no way out of that.
  private static let systemPrompts: Set<String> = [
    "com.apple.SecurityAgent", "com.apple.LocalAuthentication.UIAgent", "com.apple.UserNotificationCenter",
    "com.apple.loginwindow",
  ]

  /// What a visitor could close, minimize or resize the window by, from the
  /// menu's shortcuts as much as from the buttons.
  private static let controls: NSWindow.StyleMask = [.closable, .miniaturizable, .resizable]

  private struct Before {
    let frame: NSRect
    let level: NSWindow.Level
    let collectionBehavior: NSWindow.CollectionBehavior
    let isMovable: Bool
    let autosaveName: NSWindow.FrameAutosaveName
  }

  private unowned let window: NSWindow

  /// Told as the window's own controls go and come back.
  private let onCover: (Bool) -> Void

  private var wanted = false
  private var before: Before?
  private var covers: [NSWindow] = []
  private var observers: [NSObjectProtocol] = []
  private var returning: Timer?

  /// Where the window has to be; nil while it is the operator's to place.
  private(set) var frame: NSRect?

  init(window: NSWindow, onCover: @escaping (Bool) -> Void) {
    self.window = window
    self.onCover = onCover
  }

  func hold() {
    guard !wanted else { return }
    wanted = true
    guard window.styleMask.contains(.fullScreen) else { return cover() }
    observe(NSWindow.didExitFullScreenNotification, of: window) { [weak self] in self?.cover() }
    window.toggleFullScreen(nil)
  }

  func release() {
    guard wanted else { return }
    wanted = false
    observers.forEach(NotificationCenter.default.removeObserver)
    observers = []
    returning?.invalidate()
    returning = nil
    guard let before else { return }
    self.before = nil
    frame = nil
    NSApp.presentationOptions = []
    window.styleMask.insert(Self.controls)
    showControls(true)
    window.collectionBehavior = before.collectionBehavior
    window.level = before.level
    window.isMovable = before.isMovable
    // Before the frame, so the frame it goes back to is the one remembered.
    window.setFrameAutosaveName(before.autosaveName)
    window.setFrame(before.frame, display: true)
    // The screen it was on may be gone.
    if !NSScreen.screens.contains(where: { $0.visibleFrame.intersects(before.frame) }) { window.center() }
    covers.forEach { $0.close() }
    covers = []
    onCover(false)
  }

  private func cover() {
    guard wanted, before == nil else { return }
    before = Before(
      frame: window.frame, level: window.level, collectionBehavior: window.collectionBehavior,
      isMovable: window.isMovable, autosaveName: window.frameAutosaveName)
    // The kiosk's frame is not one to come back to at the next launch.
    window.setFrameAutosaveName("")
    showControls(false)
    window.styleMask.subtract(Self.controls)
    window.collectionBehavior = Self.everywhere
    window.level = Self.level
    window.isMovable = false
    NSApp.presentationOptions = Self.options
    fitScreens()

    observe(NSApplication.didChangeScreenParametersNotification, of: NSApp) { [weak self] in self?.fitScreens() }
    observe(NSApplication.didResignActiveNotification, of: NSApp) { [weak self] in self?.comeBack() }
    // To a launcher, or to another window of this app's own under this one: an
    // update's question, say.
    observe(NSWindow.didResignKeyNotification, of: window) { [weak self] in self?.comeBack() }
    onCover(true)
    comeBack()
  }

  /// The window over its whole screen, below a notch where there is one, and
  /// black over everything else.
  private func fitScreens() {
    guard let screen = window.screen ?? NSScreen.main ?? NSScreen.screens.first else { return }
    covers.forEach { $0.close() }
    covers = NSScreen.screens.map { screen in
      let cover = NSWindow(contentRect: screen.frame, styleMask: .borderless, backing: .buffered, defer: false)
      cover.isReleasedWhenClosed = false
      cover.backgroundColor = .black
      cover.animationBehavior = .none
      cover.collectionBehavior = Self.everywhere
      // Below the window: a click brings a window to the front of its level.
      cover.level = NSWindow.Level(rawValue: Self.level.rawValue - 1)
      cover.setFrame(screen.frame, display: true)
      cover.orderFrontRegardless()
      return cover
    }
    var target = screen.frame
    target.size.height -= screen.safeAreaInsets.top
    frame = target
    window.setFrame(target, display: true)
    window.makeKeyAndOrderFront(nil)
  }

  /// Until it is so: macOS may refuse to let an app put itself in front. First
  /// on the next pass, not at once: this answers a window losing the keyboard,
  /// and the one getting it does not have it yet. It waits for one of the
  /// [systemPrompts] to be done.
  private func comeBack() {
    returning?.invalidate()
    let timer = Timer(fire: Date(), interval: 0.5, repeats: true) { [weak self] timer in
      guard let self, !(NSApp.isActive && self.window.isKeyWindow) else { return timer.invalidate() }
      if let front = NSWorkspace.shared.frontmostApplication?.bundleIdentifier, Self.systemPrompts.contains(front) { return }
      NSApp.activate(ignoringOtherApps: true)
      self.window.makeKeyAndOrderFront(nil)
    }
    returning = timer
    // Common modes: the default one stops while a menu is open.
    RunLoop.main.add(timer, forMode: .common)
  }

  private func showControls(_ show: Bool) {
    for button in [NSWindow.ButtonType.closeButton, .miniaturizeButton, .zoomButton] {
      window.standardWindowButton(button)?.isHidden = !show
    }
  }

  private func observe(_ name: Notification.Name, of object: Any?, _ body: @escaping () -> Void) {
    observers.append(NotificationCenter.default.addObserver(forName: name, object: object, queue: .main) { _ in body() })
  }
}
