import Flutter
import UIKit
import app_links

class SceneDelegate: FlutterSceneDelegate {
  override func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
    (UIApplication.shared.delegate as? AppDelegate)?.recordLinkSenders(connectionOptions.urlContexts)
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    if let view = window?.rootViewController?.view { DisplayRegions.shared.watch(view) }
    // A link that cold-launches the app arrives only here, and app_links
    // implements no launch hook the engine forwards it to, so it is handed
    // over by hand: it becomes app_links' initial link. With
    // FlutterDeepLinkingEnabled off nothing else delivers it.
    for context in connectionOptions.urlContexts where !context.url.isFileURL {
      AppLinks.shared.handleLink(url: context.url)
    }
    // A document that cold-launches the app arrives here, not through
    // scene(_:openURLContexts:).
    openDocuments(connectionOptions.urlContexts)
  }

  // Documents opened from Files, a share sheet or a browser download go to
  // the scene; FlutterSceneDelegate passes them on to plugins only, so the
  // file ones are handed to AppDelegate here. Links go on to app_links.
  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    (UIApplication.shared.delegate as? AppDelegate)?.recordLinkSenders(URLContexts)
    super.scene(scene, openURLContexts: URLContexts)
    openDocuments(URLContexts)
  }

  private func openDocuments(_ contexts: Set<UIOpenURLContext>) {
    guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
    let files = contexts.map(\.url).filter(\.isFileURL)
    if !files.isEmpty { appDelegate.openDocuments(files) }
  }

  override func sceneWillEnterForeground(_ scene: UIScene) {
    super.sceneWillEnterForeground(scene)
    if let view = window?.rootViewController?.view { DisplayRegions.shared.watch(view) }
  }
}

/// The parts of the display iOS reserves or shapes, for the Dart side's
/// DisplayRegionInsets (packages/halo_widgets/lib/src/display_regions.dart):
/// Flutter's MediaQuery carries one inset per edge and no fold, so a
/// foldable's status-bar band, rounded corners and fold reach Dart only
/// through here.
///
/// Sent whole on `ham2k/display_regions` whenever any of it changes — the
/// view's size or safe area (a rotation, a fold to the other display) or the
/// hinge (half-folded and back, which changes neither). All in the Flutter
/// view's points, which are Flutter's logical pixels.
final class DisplayRegions {
  static let shared = DisplayRegions()

  var channel: FlutterMethodChannel? {
    didSet {
      channel?.setMethodCallHandler { [weak self] call, result in
        guard let self, call.method == "get" else {
          result(FlutterMethodNotImplemented)
          return
        }
        // The header's height is the Dart side's to decide; the bar region
        // it asks iOS about has to be that height to place it.
        if let extent = (call.arguments as? [String: Any])?["headerExtent"] as? Double {
          self.headerExtent = CGFloat(extent)
        }
        self.last = self.snapshot()
        result(self.last)
      }
    }
  }

  // The Dart side's `_headerExtent`, for the pushes sent before its first
  // `get` says so itself.
  private var headerExtent: CGFloat = 58
  private weak var view: UIView?
  private var watcher: Watcher?
  private var last: [String: Any]?

  func watch(_ view: UIView) {
    guard view !== self.view else { return }
    self.view = view
    watcher?.removeFromSuperview()
    let watcher = Watcher(frame: view.bounds)
    watcher.onChange = { [weak self] in self?.update() }
    view.insertSubview(watcher, at: 0)
    self.watcher = watcher
    update()
    #if compiler(>=6.4)
      if #available(iOS 27.1, *) { FoldKeyboardFrames.shared.watch(view) }
    #endif
  }

  private func update() {
    let now = snapshot()
    guard let channel else { return }
    if let last, let now, NSDictionary(dictionary: last).isEqual(to: now) { return }
    last = now
    channel.invokeMethod("changed", arguments: now)
  }

  private func snapshot() -> [String: Any]? {
    guard let view else { return nil }
    var out: [String: Any] = ["width": view.bounds.width, "height": view.bounds.height]
    if #available(iOS 26.0, *) {
      out["cornerSafeArea"] = Self.insets(view.edgeInsets(for: .safeArea(cornerAdaptation: .horizontal)))
    }
    // The bar regions and reserved regions are iOS 27.1 SDK API: an older
    // Xcode builds without them, and the Dart side then corrects nothing.
    #if compiler(>=6.4)
      if #available(iOS 27.1, *) {
        out["headerBar"] = Self.insets(view.edgeInsets(for: .bar(onEdge: UIRectEdge.top, extent: headerExtent)))
        if let fold = view.reservedRegions(kind: .division, options: .includeInactive).first {
          // The frame includes the margins iOS keeps either side of the
          // fold itself.
          out["fold"] = [
            "left": fold.frame.minX, "top": fold.frame.minY,
            "width": fold.frame.width, "height": fold.frame.height,
            "active": fold.isActive,
          ]
        }
      }
    #else
      #warning("Built without the iOS 27.1 SDK: no fold or header bar is reported, and the iPhone Duo runs uncorrected (docs/quirks.md)")
    #endif
    return out
  }

  private static func insets(_ i: UIEdgeInsets) -> [String: Any] {
    ["top": i.top, "left": i.left, "bottom": i.bottom, "right": i.right]
  }

  /// A transparent, untouchable view filling the Flutter view, for the
  /// callbacks UIKit gives a view and not its observers: resized with its
  /// parent, told when the safe area moves, and carrying the hinge
  /// interaction.
  private final class Watcher: UIView {
    var onChange: (() -> Void)?

    override init(frame: CGRect) {
      super.init(frame: frame)
      autoresizingMask = [.flexibleWidth, .flexibleHeight]
      isUserInteractionEnabled = false
      isAccessibilityElement = false
      accessibilityElementsHidden = true
      backgroundColor = .clear
      #if compiler(>=6.4)
        if #available(iOS 27.1, *) {
          addInteraction(UIHingeInteraction { [weak self] _, _ in self?.onChange?() })
        }
      #endif
    }

    required init?(coder: NSCoder) { nil }

    override func layoutSubviews() {
      super.layoutSubviews()
      onChange?()
    }

    override func safeAreaInsetsDidChange() {
      super.safeAreaInsetsDidChange()
      onChange?()
    }
  }
}

#if compiler(>=6.4)
  /// The keyboard frame change iOS leaves out when it redraws the keyboard
  /// across a fold. Half-folded and back, iOS draws the keyboard for the new
  /// state but at times posts no frame change for it, and Flutter, which
  /// learns the keyboard's height only from those notifications, keeps the
  /// old inset until the next one: the content stays sized for the taller
  /// half-folded keyboard, or sinks under the keys of the taller one.
  ///
  /// The keyboard layout guide follows the redraw either way. A docked
  /// keyboard that settles somewhere the last notification did not put it is
  /// announced here, as iOS would have announced it. On a display without a
  /// fold, the notifications are taken as complete.
  @available(iOS 27.1, *)
  final class FoldKeyboardFrames {
    static let shared = FoldKeyboardFrames()

    /// Long enough for iOS's own notification, which reaches the guide and
    /// observers within a few milliseconds of each other, to land first.
    private static let settle: TimeInterval = 0.25

    private weak var view: UIView?
    private var probe: Probe?
    private var announced: CGRect?
    private var pending: DispatchWorkItem?

    private init() {
      for name in [UIResponder.keyboardWillChangeFrameNotification, UIResponder.keyboardWillHideNotification] {
        NotificationCenter.default.addObserver(forName: name, object: nil, queue: .main) { [weak self] note in
          if let end = note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect { self?.announced = end }
        }
      }
    }

    func watch(_ view: UIView) {
      self.view = view
      probe?.removeFromSuperview()
      // A hidden keyboard then leaves the guide empty, rather than the
      // height of the bottom safe area.
      view.keyboardLayoutGuide.usesBottomSafeArea = false
      let probe = Probe()
      probe.onResize = { [weak self] in self?.schedule() }
      view.insertSubview(probe, at: 0)
      NSLayoutConstraint.activate([
        probe.topAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),
        probe.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        probe.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        probe.trailingAnchor.constraint(equalTo: view.trailingAnchor),
      ])
      self.probe = probe
    }

    private func schedule() {
      pending?.cancel()
      let check = DispatchWorkItem { [weak self] in self?.check() }
      pending = check
      DispatchQueue.main.asyncAfter(deadline: .now() + Self.settle, execute: check)
    }

    private func check() {
      guard let view, let screen = view.window?.windowScene?.screen, let announced,
        !view.reservedRegions(kind: .division, options: .includeInactive).isEmpty
      else { return }
      let bottom = screen.bounds.maxY
      let drawn = view.convert(view.keyboardLayoutGuide.layoutFrame, to: screen.coordinateSpace)
      // Docked, both as announced and as drawn: a keyboard hidden, or
      // floating clear of the bottom edge, is never re-announced.
      guard announced.height > 0, announced.minY < bottom, abs(announced.maxY - bottom) < 1,
        drawn.height > 0, abs(drawn.maxY - bottom) < 1, abs(drawn.minY - announced.minY) >= 1
      else { return }
      NSLog("[fold-keyboard] iOS posted no frame change for the keyboard drawn at %@; announcing it over %@", NSCoder.string(for: drawn), NSCoder.string(for: announced))
      NotificationCenter.default.post(
        name: UIResponder.keyboardWillChangeFrameNotification, object: nil,
        userInfo: [
          UIResponder.keyboardFrameBeginUserInfoKey: NSValue(cgRect: announced),
          UIResponder.keyboardFrameEndUserInfoKey: NSValue(cgRect: drawn),
          UIResponder.keyboardAnimationDurationUserInfoKey: 0.0,
          UIResponder.keyboardAnimationCurveUserInfoKey: UIView.AnimationCurve.easeInOut.rawValue,
          UIResponder.keyboardIsLocalUserInfoKey: true,
        ])
    }

    /// A transparent, untouchable view spanning the keyboard layout guide,
    /// for the layout pass UIKit gives a view whose size changes.
    private final class Probe: UIView {
      var onResize: (() -> Void)?

      init() {
        super.init(frame: .zero)
        translatesAutoresizingMaskIntoConstraints = false
        isUserInteractionEnabled = false
        isAccessibilityElement = false
        accessibilityElementsHidden = true
        backgroundColor = .clear
      }

      required init?(coder: NSCoder) { nil }

      override func layoutSubviews() {
        super.layoutSubviews()
        onResize?()
      }
    }
  }
#endif
