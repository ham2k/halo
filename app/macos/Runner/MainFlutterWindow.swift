import Cocoa
import FlutterMacOS
import Security

class MainFlutterWindow: NSWindow {
  // The AppBar height Flutter is actually rendering, pushed across the
  // `ham2k/window_chrome` channel (see WindowChromeService). The traffic
  // lights center vertically in THIS, so they track font-scale changes and
  // any future header redesign without the native side re-deriving the
  // height from settings. The initial value only matters for the brief
  // moment before Flutter's first report lands; it's Flutter's default
  // AppBar height.
  private var titleBarHeight: CGFloat = 48.0

  // The close button's left edge sits this far from the window's left edge —
  // a fixed margin, so the buttons never drift (the old code nudged X by a
  // relative offset on every re-center, which accumulated).
  private let trafficLightLeftMargin: CGFloat = 20.0

  private var windowChromeChannel: FlutterMethodChannel?

  // Screen sharing for the `remote` experiment. Held for the window's life
  // because it owns running SCStreams; letting it go would stop every capture
  // the moment ARC noticed. It must live in the app process and not a helper:
  // macOS attributes a Screen Recording grant to the RESPONSIBLE process, and
  // capture from one of Sparkle's XPC services would ask the operator for a
  // permission that lands on the wrong app.
  private var screenCaptureChannel: ScreenCaptureChannel?
  private var bonjourChannel: FlutterMethodChannel?
  private let bonjourPublisher = BonjourPublisher()

  private var imageClipboardChannel: FlutterMethodChannel?

  private var keychainChannel: FlutterMethodChannel?
  private var folderAccessChannel: FlutterMethodChannel?
  /// The folders a security-scoped bookmark reopened, by path, each held
  /// until Flutter lets go of it.
  private var openFolders: [String: URL] = [:]

  // The frame restored from the saved geometry, held only through the initial
  // layout. Flutter resizes the window once shortly after its first frame
  // (~1s), which would clobber the restore; while this is set, that resize is
  // snapped back to the restored frame. Cleared after a short delay so the
  // user's own resizes are then respected (and autosaved).
  private var restoredFrame: NSRect?

  // Kiosk mode's hold on the screen (`keepOnScreen`). The header drops the
  // clearance it keeps for the traffic lights, as in full screen.
  private lazy var kioskScreen = KioskScreen(window: self) { [weak self] covering in
    self?.windowChromeChannel?.invokeMethod("fullScreenChanged", arguments: covering)
  }

  // AppKit keeps a titled window's top below the menu bar's strip, also while
  // that is hidden.
  override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect {
    kioskScreen.frame != nil ? frameRect : super.constrainFrameRect(frameRect, to: screen)
  }

  override func awakeFromNib() {
    // Before the view controller: creating it starts the engine, which reads
    // the renderer choice exactly once.
    Bundle.installRendererOverride()
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    // Remember the window's position and size across launches. AppKit saves
    // the frame to UserDefaults under this name on every move/resize, and
    // setFrameUsingName restores it here over the default nib frame set just
    // above (first launch, with nothing saved, keeps that default). A zoomed
    // ("maximized") window's frame is saved as-is, so its size and position
    // come back too. Restored AFTER installing the Flutter content view, whose
    // own sizing would otherwise clobber the saved frame. (A saved frame below
    // the current resize floor — only reachable if the font scale was raised
    // since last run, given the floor is small — is left as-is on restore; the
    // user's next resize is still floored by contentMinSize.)
    if self.setFrameUsingName("Ham2KMainWindow") {
      restoredFrame = self.frame
      DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
        self?.restoredFrame = nil
      }
    }
    self.setFrameAutosaveName("Ham2KMainWindow")

    // No separate gray title bar: the traffic lights float over Flutter's
    // own content instead, so the app's AppBar color reaches the very top
    // of the window. Flutter reserves left clearance for the buttons (see
    // platform_chrome.dart in halo_widgets) rather than us trying to draw
    // around them here.
    self.titlebarAppearsTransparent = true
    self.titleVisibility = .hidden
    self.styleMask.insert(.fullSizeContentView)

    RegisterGeneratedPlugins(registry: flutterViewController)

    screenCaptureChannel = ScreenCaptureChannel(
      messenger: flutterViewController.engine.binaryMessenger)

    // Advertising what the app publishes over mDNS (hdxip_mdns_io.dart).
    // Browsing is the app's own here: macOS lets an app send the one-shot
    // queries, which iOS does not.
    bonjourChannel = FlutterMethodChannel(
      name: "ham2k/bonjour",
      binaryMessenger: flutterViewController.engine.binaryMessenger)
    bonjourChannel?.setMethodCallHandler { [weak self] call, result in
      guard let self else { return result(nil) }
      switch call.method {
      case "publish":
        guard let args = call.arguments as? [String: Any],
          let type = args["type"] as? String,
          let name = args["name"] as? String,
          let port = args["port"] as? Int
        else {
          result(FlutterError(code: "bad-args", message: "publish needs a type, a name and a port", details: nil))
          return
        }
        result(self.bonjourPublisher.publish(type: type, name: name, port: port, txt: args["txt"] as? [String: String] ?? [:]))
      case "unpublish":
        if let id = (call.arguments as? [String: Any])?["id"] as? Int { self.bonjourPublisher.unpublish(id: id) }
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }

    // An image on the clipboard (image_clipboard_io.dart), which Flutter's
    // own Clipboard cannot do. TIFF beside the PNG: it is NSImage's own
    // pasteboard type, and some apps read nothing else.
    let imageClipboard = FlutterMethodChannel(
      name: "ham2k/image_clipboard",
      binaryMessenger: flutterViewController.engine.binaryMessenger)
    imageClipboard.setMethodCallHandler { call, result in
      guard call.method == "copyImage",
        let args = call.arguments as? [String: Any],
        let png = args["png"] as? FlutterStandardTypedData
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      let item = NSPasteboardItem()
      item.setData(png.data, forType: .png)
      if let tiff = NSImage(data: png.data)?.tiffRepresentation {
        item.setData(tiff, forType: .tiff)
      }
      let board = NSPasteboard.general
      board.clearContents()
      if board.writeObjects([item]) {
        result(nil)
      } else {
        result(FlutterError(code: "copy_failed", message: "The pasteboard refused the image", details: nil))
      }
    }
    imageClipboardChannel = imageClipboard

    // The names of the secrets stored under a keychain service
    // (edition_keychain.dart), which flutter_secure_storage cannot list on the
    // file keychain: its readAll asks for the values too, and macOS refuses
    // that for more than one item. Attributes only — never a value — so it
    // needs no access to any item, and cannot ask for the keychain password.
    let keychain = FlutterMethodChannel(
      name: "ham2k/keychain",
      binaryMessenger: flutterViewController.engine.binaryMessenger)
    keychain.setMethodCallHandler { call, result in
      guard call.method == "listKeys",
        let args = call.arguments as? [String: Any],
        let service = args["service"] as? String
      else {
        result(FlutterMethodNotImplemented)
        return
      }
      let query: [CFString: Any] = [
        kSecClass: kSecClassGenericPassword,
        kSecAttrService: service,
        kSecMatchLimit: kSecMatchLimitAll,
        kSecReturnAttributes: true,
      ]
      var found: AnyObject?
      let status = SecItemCopyMatching(query as CFDictionary, &found)
      if status == errSecItemNotFound {
        result([String]())
      } else if status != errSecSuccess {
        result(FlutterError(code: "keychain_list_failed", message: "SecItemCopyMatching failed", details: Int(status)))
      } else {
        // `fss.wrapped.` items are flutter_secure_storage's own companions to
        // a Secure Enclave secret, not secrets of their own.
        let keys = (found as? [[CFString: Any]] ?? [])
          .compactMap { $0[kSecAttrAccount] as? String }
          .filter { !$0.hasPrefix("fss.wrapped.") }
        result(keys)
      }
    }
    keychainChannel = keychain

    // A folder the operator picked, kept across launches
    // (folder_access.dart). The sandbox forgets a pick when the app quits;
    // a security-scoped bookmark made while the pick is good brings the
    // folder back, and holds it only from `open` to `close`.
    let folderAccess = FlutterMethodChannel(
      name: "ham2k/folder_access",
      binaryMessenger: flutterViewController.engine.binaryMessenger)
    folderAccess.setMethodCallHandler { [weak self] call, result in
      let args = call.arguments as? [String: Any]
      switch call.method {
      case "bookmark":
        guard let path = args?["path"] as? String else {
          result(FlutterMethodNotImplemented)
          return
        }
        do {
          let data = try URL(fileURLWithPath: path, isDirectory: true)
            .bookmarkData(options: .withSecurityScope, includingResourceValuesForKeys: nil, relativeTo: nil)
          result(data.base64EncodedString())
        } catch {
          result(FlutterError(code: "bookmark_failed", message: error.localizedDescription, details: nil))
        }
      case "open":
        guard let encoded = args?["bookmark"] as? String, let data = Data(base64Encoded: encoded) else {
          result(FlutterMethodNotImplemented)
          return
        }
        do {
          var stale = false
          let url = try URL(
            resolvingBookmarkData: data, options: .withSecurityScope, relativeTo: nil, bookmarkDataIsStale: &stale)
          guard url.startAccessingSecurityScopedResource() else {
            result(FlutterError(code: "open_failed", message: "macOS no longer lets this app into that folder", details: nil))
            return
          }
          self?.openFolders.removeValue(forKey: url.path)?.stopAccessingSecurityScopedResource()
          self?.openFolders[url.path] = url
          result(url.path)
        } catch {
          result(FlutterError(code: "open_failed", message: error.localizedDescription, details: nil))
        }
      case "close":
        if let path = args?["path"] as? String {
          self?.openFolders.removeValue(forKey: path)?.stopAccessingSecurityScopedResource()
        }
        result(nil)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    folderAccessChannel = folderAccess

    // Documents opened through Finder reach the app delegate; this is how they
    // reach Flutter. Assigning the channel also flushes anything the OS handed
    // us before the engine existed, which is every cold launch by double-click.
    if let appDelegate = NSApp.delegate as? AppDelegate {
      appDelegate.openFileChannel = FlutterMethodChannel(
        name: "ham2k/open_file",
        binaryMessenger: flutterViewController.engine.binaryMessenger)
    }

    // Flutter tells us the real AppBar height; we recenter whenever it does.
    let channel = FlutterMethodChannel(
      name: "ham2k/window_chrome",
      binaryMessenger: flutterViewController.engine.binaryMessenger)
    channel.setMethodCallHandler { [weak self] call, result in
      guard let self = self else { result(nil); return }
      if call.method == "setTitleBarHeight",
        let args = call.arguments as? [String: Any],
        let height = args["height"] as? Double
      {
        self.titleBarHeight = CGFloat(height)
        self.positionTrafficLights()
        result(nil)
      } else if call.method == "setMinimumSize",
        let args = call.arguments as? [String: Any],
        let width = args["width"] as? Double,
        let height = args["height"] as? Double
      {
        // The resize floor (layouts.md's minWindowSize), already multiplied
        // by the UI scale on the Flutter side — don't re-derive it here.
        self.contentMinSize = NSSize(width: width, height: height)
        // contentMinSize only constrains FUTURE user resizes; a floor that
        // grew (font-scale increase) must also lift the current window, or
        // it stays below minimum until the user happens to drag an edge.
        let current = self.contentRect(forFrameRect: self.frame).size
        if current.width < width || current.height < height {
          self.setContentSize(
            NSSize(width: max(current.width, width), height: max(current.height, height)))
        }
        result(nil)
      } else if call.method == "keepOnScreen" {
        if call.arguments as? Bool == true {
          // The frame to come back to is the restored one, whatever Flutter
          // made of it meanwhile.
          if let target = self.restoredFrame { self.setFrame(target, display: true) }
          self.restoredFrame = nil
          self.kioskScreen.hold()
        } else {
          self.kioskScreen.release()
        }
        result(nil)
      } else if call.method == "performHeaderDoubleClickAction" {
        // Flutter reports double-clicks on the header's empty background
        // (platform_chrome.dart's windowHeaderGestureArea) — the
        // chromeless window has no real title bar, so we apply the same
        // System Settings choice ("Double-click a window's title bar to…")
        // a native title bar would honor. Default when unset is zoom.
        //
        // Not in native full screen, though: the header stays visible there
        // (fullSizeContentView), but a real title bar's double-click surface
        // doesn't exist in full screen — miniaturize would just beep and
        // zoom can disturb the frame restored on exit.
        if self.styleMask.contains(.fullScreen) {
          result(nil)
          return
        }
        let action = UserDefaults.standard.string(forKey: "AppleActionOnDoubleClick") ?? "Maximize"
        switch action {
        case "Minimize":
          self.performMiniaturize(nil)
        case "None":
          break
        default:
          self.zoom(nil)
        }
        result(nil)
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    self.windowChromeChannel = channel
    // The app-menu actions (About, Preferences…) are handled by the app
    // delegate; hand it the channel so it can forward them to Flutter.
    (NSApp.delegate as? AppDelegate)?.windowChromeChannel = channel

    super.awakeFromNib()

    positionTrafficLights()
    DispatchQueue.main.async { [weak self] in self?.positionTrafficLights() }

    NotificationCenter.default.addObserver(
      forName: NSWindow.didResizeNotification, object: self, queue: nil
    ) { [weak self] _ in
      guard let self = self, let target = self.kioskScreen.frame ?? self.restoredFrame else { return }
      if !NSEqualRects(self.frame, target) {
        self.setFrame(target, display: true)
      }
    }

    for name: Notification.Name in [
      NSWindow.didUpdateNotification,
      NSWindow.didResizeNotification,
    ] {
      NotificationCenter.default.addObserver(
        self, selector: #selector(positionTrafficLights), name: name, object: self)
    }

    // Header layout depends on full-screen state on both sides: Flutter
    // drops the traffic-light clearance (the buttons leave the header for
    // the system's auto-hiding titlebar overlay), and positionTrafficLights
    // must stand down (see its guard). The will- notifications fire as the
    // transition animation starts, so the header realigns while the buttons
    // are already gone (entering) or not yet back (exiting).
    for name: Notification.Name in [
      NSWindow.willEnterFullScreenNotification,
      NSWindow.willExitFullScreenNotification,
    ] {
      NotificationCenter.default.addObserver(
        self, selector: #selector(fullScreenChanged(_:)), name: name, object: self)
    }
  }

  @objc private func fullScreenChanged(_ notification: Notification) {
    let entering = notification.name == NSWindow.willEnterFullScreenNotification
    windowChromeChannel?.invokeMethod("fullScreenChanged", arguments: entering)
  }

  // AppKit keeps re-laying the traffic-light buttons out to their own default
  // position (near the top of the standard, much shorter title bar) on every
  // resize/fullscreen transition, so this re-applies on each one rather than
  // running once.
  //
  // Both axes are set to ABSOLUTE targets, which makes this idempotent — the
  // old code added a fixed offset to whatever X the buttons currently had, so
  // every re-center (e.g. after a font-scale change) pushed them further
  // right. Here the close button's left edge is pinned to a fixed margin and
  // the group is shifted by the resulting delta, preserving AppKit's own
  // inter-button spacing; running it twice changes nothing the second time.
  @objc private func positionTrafficLights() {
    // In native full screen the buttons live in the system's auto-hiding
    // titlebar overlay, not our header. Placing them with main-window
    // coordinates (frame.height is the whole screen there) throws them far
    // outside the ~28pt overlay — they'd flash into view and vanish on the
    // next didUpdate. AppKit owns their layout until full screen exits.
    // A kiosk hides them.
    if styleMask.contains(.fullScreen) || kioskScreen.frame != nil { return }

    guard let close = standardWindowButton(.closeButton),
      let miniaturize = standardWindowButton(.miniaturizeButton),
      let zoom = standardWindowButton(.zoomButton),
      let superview = close.superview
    else { return }

    let windowHeight = self.frame.height
    let centerYFromTop = titleBarHeight / 2

    // Target origin for the close button, in its superview's coordinates.
    // Y is derived in window space (top-down, independent of whichever native
    // container the buttons live in) then converted into the superview.
    let closeOriginYInWindow = windowHeight - centerYFromTop - close.frame.height / 2
    let targetCloseY = superview.convert(NSPoint(x: 0, y: closeOriginYInWindow), from: nil).y
    let targetCloseX = trafficLightLeftMargin

    // Already placed: skip, so the didUpdate stream doesn't churn layout.
    if abs(close.frame.origin.x - targetCloseX) < 0.5,
      abs(close.frame.origin.y - targetCloseY) < 0.5
    {
      return
    }

    // One horizontal delta for the whole group preserves their spacing.
    let dx = targetCloseX - close.frame.origin.x

    for button in [close, miniaturize, zoom] {
      guard let buttonSuperview = button.superview else { continue }
      let buttonOriginYInWindow = windowHeight - centerYFromTop - button.frame.height / 2
      let buttonY = buttonSuperview.convert(NSPoint(x: 0, y: buttonOriginYInWindow), from: nil).y
      var frame = button.frame
      frame.origin.x += dx
      frame.origin.y = buttonY
      button.frame = frame
    }
  }
}

// The renderer a launch draws with, chosen per launch rather than per build.
//
// Every macOS build carries both Skia and Impeller; in a release build the
// engine picks one from a single source, the `FLTEnableImpeller` Info.plist
// key, read once as it starts. Info.plist sets the default (Skia — see the
// comment there). A `FLTEnableImpeller` user default outranks it, so a tester
// can run the same build both ways without a rebuild:
//
//   defaults write <bundle-id> FLTEnableImpeller -bool true   # until deleted
//   open -b <bundle-id> --args -FLTEnableImpeller YES         # one launch
//
// The engine only ever sees the answer through
// `-[NSBundle objectForInfoDictionaryKey:]`, so that is what this answers for
// the one key; everything else passes through untouched. If a Flutter upgrade
// stops reading the key that way, the override goes quiet rather than wrong:
// the engine log's "Using the … rendering backend" line names the renderer a
// launch actually got, whatever was asked for.
extension Bundle {
  private static let rendererKey = "FLTEnableImpeller"

  private static let swizzleRendererLookup: Void = {
    guard
      let original = class_getInstanceMethod(
        Bundle.self, #selector(Bundle.object(forInfoDictionaryKey:))),
      let replacement = class_getInstanceMethod(
        Bundle.self, #selector(Bundle.halo_object(forInfoDictionaryKey:)))
    else { return }
    method_exchangeImplementations(original, replacement)
  }()

  /// Idempotent: exchanging twice would restore the original lookup.
  static func installRendererOverride() {
    _ = swizzleRendererLookup
  }

  // After the exchange, `halo_object` names the ORIGINAL implementation, so
  // the call at the end is the plain Info.plist lookup, not recursion.
  @objc private func halo_object(forInfoDictionaryKey key: String) -> Any? {
    if key == Bundle.rendererKey, self == Bundle.main,
      UserDefaults.standard.object(forKey: key) != nil
    {
      // bool(forKey:) rather than a cast: a launch argument arrives as the
      // string "YES" or "NO", a `defaults write -bool` as a number.
      return NSNumber(value: UserDefaults.standard.bool(forKey: key))
    }
    return halo_object(forInfoDictionaryKey: key)
  }
}

/// Advertises the service instances the app publishes (`publish` and
/// `unpublish` on `ham2k/bonjour`; hdxip_mdns_io.dart), each held by its id
/// until withdrawn: a NetService nothing retains stops advertising. The
/// same class is in the other Apple runner, which has no file of its own to
/// share it from.
final class BonjourPublisher: NSObject, NetServiceDelegate {
  private var services: [Int: NetService] = [:]
  private var nextId = 1

  /// [type] is `_hdxip._tcp.`; NetService renames [name] itself when
  /// another instance on the network already holds it.
  func publish(type: String, name: String, port: Int, txt: [String: String]) -> Int {
    let service = NetService(domain: "local.", type: type, name: name, port: Int32(port))
    service.delegate = self
    service.setTXTRecord(NetService.data(fromTXTRecord: txt.mapValues { Data($0.utf8) }))
    service.publish()
    let id = nextId
    nextId += 1
    services[id] = service
    return id
  }

  func unpublish(id: Int) {
    guard let service = services.removeValue(forKey: id) else { return }
    service.delegate = nil
    service.stop()
  }

  // Refused — Local Network access declined, or the type missing from
  // NSBonjourServices. Peers then find nothing, as on a network without
  // mDNS; they can still be pointed at this device's address.
  func netService(_ sender: NetService, didNotPublish errorDict: [String: NSNumber]) {
    NSLog("[bonjour] publish of %@ refused: %@", sender.name, String(describing: errorDict))
  }
}
