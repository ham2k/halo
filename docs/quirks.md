# Build & Platform Quirks

Workarounds we carry for upstream or platform bugs. Each entry records what
breaks, why, and where the fix lives — so nobody later "cleans up" a
load-bearing workaround without knowing what it protects.

## macOS AOT hoists a nullable peer-radio read out of the station inventory loop

**Breaks:** opening Settings → Station Configuration with a local radio
selected crashes macOS ARM64 release builds with `EXC_BAD_ACCESS`. The settings
widget tests pass because they do not run the AOT-compiled code.

With Flutter 3.44.9 / Dart 3.12.2, the nested inventory loop in
`StationPanel._buildContent` compiles a guarded
`absentSelection.radioName.isEmpty` into an unconditional field read before
the loop. `absentSelection` is null for a local radio. The generated code
dereferences that null value and then treats the result as a String pointer.
The shipped build and an isolated stock-Flutter release reproduction both
fault at `0x000004cf0003f1b9`; this does not require Shorebird or a live radio.

**Carried for it:** construct the optional unavailable-peer row before the
inventory loop, behind its null check, and insert that widget into the loop.
Keep the nullable peer's field reads out of the loop even though Dart's
source-level null promotion makes them look safe there.

**Verification:** the settings tests cover the unavailable peer's saved name,
ID fallback, and replacement by a local radio. Also exercise a **macOS ARM64
release build**: open Station Configuration with no radio and with a local
radio, expand the transceiver inventory, then select an unavailable peer and
switch back to the local radio. Debug/widget tests alone cannot verify this
compiler workaround.

**When to revisit:** after a Dart compiler upgrade, remove the workaround
only if those release-build checks pass with the nullable row back in the loop.

## `flutter_inappwebview_macos` does not compile under Swift Package Manager

**Breaks:** `flutter build macos` fails outright — not a test failure, so the
Dart suite passes clean while the app cannot be built.

> error: protocol 'ASWebAuthenticationPresentationContextProviding' requires
> 'presentationAnchor(for:)' to be available in macOS 10.14 and newer

The plugin's `Package.swift` declares `.macOS("10.14")`, but its own
`presentationAnchor(for:)` — the witness for that protocol — is annotated
`@available(macOS 10.15, *)`, and Swift requires a witness to be available at
the conformance's minimum. Under CocoaPods this never bit, because the pod
inherits the app's `MACOSX_DEPLOYMENT_TARGET` (12.0) — see the Xcode 27 entry
below for which pods Flutter's podhelper does that for, and which our Podfile does;
SPM honours the package's own declaration and an app cannot raise it. 6.2 is
the first version to ship an SPM manifest, so the bug arrives with it. iOS is
unaffected — there the same witness is annotated `@available(iOS 12.0, *)`,
matching its declared `.iOS("12.0")`.

**Carried for it:** `packages/flutter_inappwebview_macos_patched`, a copy of
the published package that is byte-identical apart from that one line, wired
in through `dependency_overrides`. Its `PATCH.md` holds the verification and
re-vendoring commands.

**Rejected alternatives**, both tested rather than assumed:

- Holding `flutter_inappwebview_macos` at 1.1.2 while the rest takes the beta.
  Resolves, and `flutter analyze` passes — then the kernel snapshot fails,
  because the old implementation reads
  `PlatformPrintJobControllerCreationParams.onComplete`, which the beta's
  platform interface no longer has. **Analyze does not validate a dependency
  override; only a build does.**
- `flutter: config: enable-swift-package-manager: false` in `app/pubspec.yaml`
  — a genuine project-scoped switch that beats global config, but it moves
  *every* Apple plugin back to CocoaPods (sentry, sqlite3 included),
  needs a `pod repo update` locally and in CI, and runs against Flutter's own
  push to deintegrate CocoaPods.

**When to revisit:** when an upstream release declares `.macOS("10.15")` or
later. Upstream has not committed since 2026-02-10.

## Xcode 27 rejects deployment targets, and a `lipo` call, that older toolchains accept

**Breaks:** under Xcode 27 every macOS and iOS build fails — not a test
failure, so the Dart suite passes clean while neither app can be built. Two
separate errors, and the second only appears once the first is fixed:

> error: The macOS deployment target 'MACOSX_DEPLOYMENT_TARGET' is set to
> 10.13, but the range of supported deployment target versions is 12.0 to
> 27.0.x. (in target 'Sparkle' from project 'Pods')

> Target release_unpack_macos failed: Exception: Binary …/FlutterMacOS does
> not contain architectures "arm64 x86_64".

**Deployment targets.** Xcode 27 supports macOS 12.0+ and iOS 15.0+, and a
target below that is an error rather than a warning. The app's own floors
already sit there; the pods' do not. Flutter's podhelper
(`flutter_additional_macos_build_settings` / `…_ios_…`) lets a pod inherit the
app's floor only when the pod's target is below 10.15 (macOS) or 13 (iOS)
**and** the pod depends on Flutter — so `Sparkle` (10.13) and `libserialport`
(10.11), which do not depend on Flutter, and Flutter's own `FlutterMacOS`
(exactly 10.15) and `Flutter` (exactly 13.0), all keep a value Xcode refuses.

**Carried for it:** the `post_install` hook in `app/macos/Podfile` and
`app/ios/Podfile` raises any pod configuration below the Pods project's floor
up to it. CocoaPods derives that floor from the Podfile's `platform` line, so
it is declared once per platform — and the same hook refuses to run while the
Runner project's deployment target says anything else. The hook is raise-only by design: a
pod that needs *more* than the floor keeps its value, so that incompatibility
still fails the build. Forcing every pod to the floor, or deleting the key so
every pod inherits, would hide it.

**`lipo`.** The second error is misleading: `lipo -info` on that binary lists
both architectures. Flutter below 3.44.9 verifies a framework with one call,
`lipo <binary> -verify_arch arm64 x86_64`, and Xcode 27's `lipo` accepts a
single architecture there ("-verify_arch requires exactly one input file"),
so every multi-architecture build fails: macOS release and profile, and the
iOS generic simulator. A single-architecture build — macOS debug — never
reaches it, which is why a debug build passing says nothing about a release.

**Carried for it:** the Flutter pin is at least **3.44.9**, which verifies one
architecture per call ([releases.md §4.5](releases.md) holds the pin and its
other floor). On an older pin, `FLUTTER_XCODE_ARCHS=arm64 flutter build …`
builds a single-architecture binary for local checks only.

**Nothing re-checks this.** The release pipeline pins an older Xcode, so only
a local build under Xcode 27 exercises either half.

**When to revisit:** the `lipo` half has no workaround left to remove — it is
a floor on the pin, and goes away when 3.44.9 is no longer a version anyone
would pin. The Podfile hooks can go when a build with them deleted passes
under the newest Xcode: that needs every pod to ship a supported target and
podhelper to stop gating its own rule on a Flutter dependency.

## Linux has no web view, and the override in `app/pubspec.yaml` keeps it that way

**Breaks:** anything that builds an `InAppWebView` dies on Linux at widget
build time — an assertion in debug, a `TypeError` in release.

`flutter_inappwebview` 6.2 endorses a Linux implementation, so the absence is
now deliberate rather than incidental. That implementation is backed by WPE
WebKit, and `flutter_inappwebview_linux`'s CMake is a `FATAL_ERROR` when WPE
is missing. No Ubuntu after 22.04 ships WPE in any form — Launchpad #1981592
removed it as an "unmaintained web engine" **and** blacklisted Debian syncs —
and that includes the noble image `linux-x64-next-release` and
`linux-arm64-next-release` build on. Taking the real package fails the
AppImage builds at CMake configure time.

So `app/pubspec.yaml` carries a `dependency_overrides` entry pointing
`flutter_inappwebview_linux` at `packages/flutter_inappwebview_linux_stub`,
a package of the same name whose Linux plugin declaration is Dart-only
(`dartPluginClass`, no `pluginClass`) and whose `registerWith` deliberately
registers nothing. Result: `native_build: false`, no CMake on the Linux
builders, and `InAppWebViewPlatform.instance` unset exactly as before.

**Do not "fix" this by deleting the override.** It is what keeps both Linux
release workflows building — and `app_dist/pubspec.yaml` carries the same
block, because `dependency_overrides` apply only in the package being
resolved as root and do not reach a package that path-depends on `app`.
Keep the two lists identical.

`app/test/platform/webview_plugin_overrides_test.dart` enforces all of this, so the
warning above is not the only thing standing between a tidy-up and a broken
release. It asserts against the generated `.flutter-plugins-dependencies`
that Linux still resolves to the stub with `native_build: false`, that macOS
still resolves to the patched copy, and — by calling it — that the stub's
`registerWith` leaves `InAppWebViewPlatform.instance` untouched. Removing
the override fails all three tests in its `the Linux web view stays absent`
group; the published package's own `registerWith` registers a real instance,
which is what the last of the three catches.

It cannot catch the native half. Nothing in the Dart suite compiles Swift or
configures CMake, so a re-vendored macOS package missing its one patched
line passes everything and breaks `flutter build macos`.

**Carried for it:**

- **OAuth login** (`app/lib/views/oauth_browser_login.dart`). The sign-in page
  opens in the operator's own browser everywhere; what Linux and Web lack is a
  way for the authorization code to come back, so they route through LoFi's
  webhook relay, picked by `oauthUsesWebhookRelay`. On Linux a custom-scheme
  redirect has no way home at all, and for two separate reasons: the
  `.desktop` file registers no scheme handler and has no `%u` (HALO-121), so
  nothing hands the app a URL in the first place; and the runner is
  `G_APPLICATION_NON_UNIQUE`, so even a URL that arrived would start a second
  process rather than reaching the running one (HALO-500).

  Windows has the first half — it registers the schemes and forwards them to
  the running instance (HALO-178) — so its redirect no longer wants for a
  scheme. `oauthUsesWebhookRelay` still routes it through the relay, and
  should keep doing so until someone verifies the native path on a real
  machine.
- **Maps** (`app/lib/views/operation/map_panel.dart`). Linux falls through to the
  OSM backend rather than the MapLibre webview one — see the Linux entry in
  [backlog.md](backlog.md).
- **HTML extension panels** (`app/lib/views/operation/panel_content_view.dart`).
  The pane's own probe returns early for Linux, so it stays on the
  `htmlPanelUnsupported` message and never constructs a web view.
- **The Web Site panel** (`app/lib/views/operation/website/website_panel.dart`).
  Its probe returns early for Linux, so the pane shows `websiteUnsupported`
  and offers the site to the OS browser instead of showing a page. This is the
  only entry here an operator can add deliberately and then find inert, so it
  is the one most likely to be reported as a bug.

**When to revisit:** HALO-220 holds the engine evaluation and the triggers.
"When 6.2 goes stable" is retired as a trigger — we took the beta, and it did
not help.

## On the web a web view is an iframe, and its sandbox grants top-level navigation

**Breaks:** nothing visibly — which is the problem. `flutter_inappwebview_web`
renders an `<iframe>`, and what an extension's `html` panel is actually held to
there is not what the policy in `panel_content_view.dart` says.

Which platform enforces what (checked against the pinned 6.2.0-beta.3 family):

| | JS off | network blocked | navigation cancelled |
| --- | --- | --- | --- |
| iOS / macOS | yes | yes — `contentBlockers` | yes |
| Android | yes | yes — `blockNetworkLoads` | yes |
| Windows | yes | yes — an environment that resolves no host | yes |
| Web | yes | **no** | **no** |

Two things follow, and it is worth keeping them apart.

**The Windows block is below the document, not in the settings.** Windows has
no implementation of `blockNetworkLoads`, `blockNetworkImage` or
`contentBlockers`, so an HTML panel there is built from a WebView2 environment
of its own (`WindowsWebView.offlineEnvironment`), whose browser process runs
with `--host-resolver-rules="MAP * ~NOTFOUND"`. Built from the environment the
map and the Web Site pane share, the same document renders too, and fetches
whatever it names. A policy on the document is no substitute: tried in
Chromium 159 with scripts off, under `Content-Security-Policy: default-src
'none'` a `preconnect` link still connects, a `dns-prefetch` link still
resolves and a `prerender` link still sends its whole request. Under the
resolver rule none of them does, nor any image, stylesheet, font, media or
frame, by name or by IP address, directly or through a proxy, while `data:`
URIs load as before. Not yet seen on a Windows machine.

**The navigation gap is why the web is refused.** The web package honours
`javaScriptEnabled: false` by removing `allow-scripts`, but the sandbox
attribute it then writes is every OTHER token — `allow-top-navigation`,
`allow-popups`, `allow-same-origin` included. An extension's document can therefore navigate the whole app away or
open windows, and `shouldOverrideUrlLoading` is not a reliable veto over an
iframe's own top-level navigation the way it is over a native web view's. That
is a hijack rather than a leak, it is strictly worse than any platform we do
render on, and `_SandboxedHtmlView`'s comments lean on the navigation block
harder than on anything else.

**What we do:** `panel_content_view.dart` refuses `kIsWeb` at the `case 'html'`
branch, before `_HtmlPanelView`, with its own message
(`htmlPanelUnsupportedOnWeb`) — the platform HAS a web view, so the
`htmlPanelUnsupported` wording would be untrue.

Deliberately NOT folded into `probeWebviewSupport`: the Web Site pane shares
that probe and legitimately runs on the web, because it loads the operator's
own URL under no sandbox at all. The trust source is what differs, not the
platform.

**Testing it.** `kIsWeb` is a compile-time constant, so the branch is compiled
away on the host VM: no override reaches it, and a case added to
`panel_html_platform_gate_test.dart` would assert the native branch while
reading as coverage of both. A browser is the only place the condition is true
at RUNTIME — but the risk here is a future edit silently dropping the guard,
and that is caught by reading the source instead.
`panel_html_web_gate_test.dart` scans `panel_content_view.dart` for the check,
the way `no_hover_tooltips_test` and `links_leave_the_app_test` enforce their
own invisible conventions. It runs on the host VM like any other test.

A true runtime test in a browser is still not possible:

But a `--platform chrome` test that imports `panel_content_view.dart` HANGS —
reproducibly, at `loading`, at 0% CPU, indefinitely. Bisected:

- `settings_fuzzy_test.dart` (the existing browser test) passes in seconds
- `flutter_inappwebview` alone in a browser test passes
- each of `panel_content_view.dart`'s other imports passes alone
  (flutter_markdown, flutter_svg, halo_widgets, strings.g, error_reporting_service,
  link_opener, windows_webview)
- **all eight of those imports together pass**
- importing `panel_content_view.dart` itself hangs

So it is that library's own DDC module, not its dependency closure, and the
cause is not yet known. Do not wire such a test into `scripts/test.sh
--browser` before this is understood: the step is part of the full gate, and a
hanging test there blocks every merge rather than failing one.

The gate itself is one `kIsWeb` check and is verified by reading; the risk it
carries is that a future edit removes it silently. That is what this entry is
for.

## Windows: WebView2 hands a link to another program to the system

**Breaks:** nothing visibly. A link to a scheme another program registered
(`mailto:`, `ms-settings:`) never reaches a web view's
`shouldOverrideUrlLoading` on Windows, the veto that holds it everywhere else.
WebView2 raises `LaunchingExternalUriScheme`, and unless that is cancelled asks
the operator whether to open the program: past the scheme allowlist in
`link_opener.dart`, out of a kiosk, and for an extension's HTML panel also for
a `<meta http-equiv="refresh">` nobody pressed.

**What we do:** every web view has an `onLaunchingExternalUriScheme`, and a
press goes through `openExternalUrl`. Of these schemes only `mailto:` opens, and
in a kiosk nothing does.

| | a press on `mailto:` | `mailto:` with no press reported |
| --- | --- | --- |
| HTML extension panel | opens | cancelled |
| Web Site pane | opens | WebView2 asks the operator; cancelled in a kiosk |
| Map (its credits) | opens | opens, as on every platform |

A link to a new window (`target="_blank"`) is one the plugin follows itself, by
`NewWindowRequested`, so WebView2 may report no press for it. That is why the
Web Site pane leaves the second column to WebView2. In an HTML panel such a
`mailto:` link may do nothing: there it cannot be told from a refresh.

**A runtime older than 114 never asks.** The event is `ICoreWebView2_18`'s,
which Microsoft lists as [stable from Runtime
114](https://learn.microsoft.com/microsoft-edge/webview2/release-notes/sdk/1-0-1823-32)
(June 2023). On an older one no handler or plugin default is reached: WebView2
asks the operator, and Open starts the program. So
`WindowsWebView.isOfflineAvailable` says no on such a runtime, or on one whose
version it cannot read, and an HTML panel shows its `htmlPanelUnsupported`
message. The map and the Web Site pane show no extension's document and still
come up there. The table above does not hold for them: every link to another
program is WebView2's to ask about, in a kiosk too.

No answer has to be a cancel too, which is the vendored plugin's part
(`packages/flutter_inappwebview_windows_patched/PATCH.md`, "External launches
nobody answers"). `app/test/guards/webview_external_launch_test.dart` fails
for a web view with no handler. Read from the plugin's source and not yet seen
on a Windows machine.

## Windows: a map click blurs the page mid-press, and MapLibre drops the drag

**Breaks:** dragging the map on Windows — on and off, sometimes every other
drag, sometimes never — while marker clicks and wheel zoom keep working.

`flutter_inappwebview_windows` hosts WebView2 in composition mode and forwards
Flutter's pointer events with `SendMouseInput`. Chromium takes keyboard focus
on every mousedown it receives; its window sits under a hidden *owned*
top-level the plugin creates, so that focus change deactivates the main
window, and the runner's `WM_ACTIVATE` handler (`win32_window.cpp`) refocuses
the Flutter view at once — unconditionally, on `WA_INACTIVE` too. The page
therefore sees a window `blur` in the middle of every press. MapLibre's
handler manager treats a blur as "stop every gesture", which disarms the drag
the mousedown just started; whether the blur or the mousedown reaches the
page first is a race, hence the erratic pattern.

**Where the fix lives:** `mapbox_webview_map_view.dart` builds the map page
with `suppressWindowBlur` on Windows, a capture-phase `blur` listener in the
page's head that stops the event before MapLibre's own listener (registered
later) runs. Keyboard focus stays in Flutter, which is what a logger wants.
Nothing is changed on other platforms: the blur-cancels-drag behaviour is what
ends a drag cleanly when the window really does lose focus mid-gesture.

The focus round-trip itself (main window deactivated and reactivated within
one press) still happens on every map click. Nothing visible depends on it
today; if it ever does, the runner's unconditional `SetFocus` on
`WA_INACTIVE` is where to look.

## Windows: FancyZones places the Flutter view as if it were an app window

**Breaks:** with PowerToys FancyZones' "Move newly created windows to their
last known zone" on, a window that was quit while zoned launches as a pure
white window, or a small white box on black, every time until its saved
placement (`HKCU\Software\Ham2K\Halo\<product name>\WindowPlacement`) is
cleared.

Flutter creates its view as a separate window and the runner reparents it
into the app window (`SetChildContent`). FancyZones treats it as one of the
app's windows, and its queued placement lands after the reparent: the view
loses `WS_VISIBLE` or is moved inside the frame. The app window has no
background brush, so nothing paints it. RustDesk hit the same thing
([rustdesk#6756](https://github.com/rustdesk/rustdesk/issues/6756),
[rustdesk_desktop_multi_window#40](https://github.com/rustdesk-org/rustdesk_desktop_multi_window/pull/40)).
Why the saved rect matters is not understood; the likely reading is that
FancyZones only acts on a window whose rect matches one of its zones.

**Where the fix lives:** `win32_window.cpp`. `ChildContentProc`, the subclass
already on the Flutter view for the top resize band, refuses any
`WM_WINDOWPOSCHANGING` that would hide the view or put it anywhere but the
client rect. That covers everything once the window is visible. Before then, a
hide sent to a child of a hidden window can clear `WS_VISIBLE` without that
message at all, so `Show()` checks the view and puts it back first
(`PutChildContentBack`). Both log a `[window] …` line with what they found, to
a console launch and to `OutputDebugString` (DebugView). RustDesk only
re-shows the view after the fact, which misses a placement that lands after
the window is shown.

A window closed while snapped reopens at its snapped rect, which is exactly
the kind of zone-shaped rect FancyZones acts on. For a FancyZones user that
makes this path an ordinary launch rather than a rare one, so a
`[window] put the Flutter view back` line on launch is expected there.

## `flutter_secure_storage` on Linux needs libsecret AND a Secret Service

**Breaks:** two different ways, and they are worth keeping apart.

- **The libsecret SHARED LIBRARY is absent.** `flutter_secure_storage_linux`
  links it with `pkg_check_modules(... REQUIRED ...)` and bundles nothing, and
  our AppImage/tarball take every library from the host — so `ld.so` fails before
  `main()`. No window, no dialog, no Sentry event, nothing for the operator to
  search for. **Nothing in the app can report this**; it is why the requirement
  is documented rather than detected.
- **libsecret is present but no Secret Service is running** (no gnome-keyring,
  KWallet or KeePassXC), or the keyring will not unlock. Reads and writes throw.
  The plugin says `Libsecret error` for a missing service and `KeyringLocked`
  for a collection it found locked, but a password prompt that is dismissed can
  end in either, so no message may claim which.

**Carried for it (#438):** `SettingsService.ensureSyncDeviceKey` returns null
rather than throwing, so boot completes and sync stays off;
`ExtensionService.getAccountCredentials` answers **null** — distinct from `{}`,
which means "not connected" — and the Accounts panel and account dialog say so
instead of spinning; one notice, once, on Linux, names what to install.

**Decided, deliberately NOT done:** bundling libsecret into the artifacts, and
any file-backed credential store. Bundling fixes only the first failure, leaves
most of that population in the second, and addresses one of at least two
identically-shaped host dependencies (`libsentry.so` needs the host's libcurl the
same way) — with no Linux machine in the loop to verify it. A local file store
would put the key beside the data, which is the downgrade
`settings_service.dart` already refuses for the device key.

**When to revisit:** if a user reports the launch failure — which they now can,
because the requirement is written down where they can find it.

Add the next one here rather than leaving it to be rediscovered.

## Linux: a font without a family name hangs the engine before the first frame

**Breaks:** the app never shows a window, on X11 and Wayland alike, with one
core at 100%. Skia's fontconfig font manager loops forever on a font that
fontconfig lists without a family
([flutter#198497](https://github.com/flutter/flutter/issues/198497)). It runs
before Dart starts, so nothing in the app can report it.

The font files are fine; their cache entries are not. Some Chromium-based apps
bundle a fontconfig that records a WOFF font as its file name and nothing else,
in the `~/.cache/fontconfig` every app shares. This lists the affected fonts,
and prints nothing on a healthy machine:

```
fc-list --format '%{?family{}{%{file}\n}}'
```

**Carried for it:** `app/linux/runner/font_family_guard.cc` defines
`FcInitLoadConfigAndFonts`, which the engine then calls instead of fontconfig's,
and drops those fonts from the answer. `linux_font_family_guard_test.dart` fails
if the engine stops loading its fonts that way, and the official build checks
that the executable exports the symbol.

**When to remove:** when the pinned Flutter carries Skia's fix, commit
`7888148c779c`. No 3.50 release does.

## Linux: Flutter's software renderer aborts while Impeller is on

**Breaks:** with `FLUTTER_LINUX_RENDERER=software` the app aborts at the first
text it draws: "Impeller DlText cannot be drawn to a Skia canvas"
([flutter#196905](https://github.com/flutter/flutter/issues/196905)). The engine
picks the software renderer and still turns Impeller on.
`renderer_fallback.cc` ends there on a machine whose OpenGL does not work.

**Carried for it:** `my_application.cc` turns Impeller off when that variable
selects the software renderer. A release build ignores the engine's own
switches, so this cannot be done from outside the app.

**When to remove:** when `fl_engine.cc` in the pinned Flutter stops passing
`--enable-impeller` to the software renderer.

## Linux: an exception a plugin catches still aborts the app

**Breaks:** the app dies with "terminate called after throwing an instance of …"
on a C++ exception that a native library throws and catches itself. The one an
operator meets is `LibsecretError`, at launch, on a machine with no keyring
service or when its password prompt is dismissed. Since 3.50.0
`libflutter_linux_gtk.so` exports ten `_Unwind_` functions of the C++ unwinder it
was linked with. They are found before the system's, and the C++ runtime then
unwinds with half of each
([flutter#196402](https://github.com/flutter/flutter/issues/196402)).

**Carried for it:** `app/linux/runner/CMakeLists.txt` links `libgcc_s` ahead of
the engine, so every library takes the whole unwinder from there. The official
build checks the order.

**When to remove:** when `nm -D --defined-only` on the pinned engine's
`libflutter_linux_gtk.so` lists no `_Unwind_` symbol. The fix, flutter commit
`203c0c42cf8f`, is in 3.52 and in no 3.50 release.

## Web: a list rebuilt in place keeps its old accessibility geometry, and clicks land on the wrong row

**Breaks:** a click acts on a row the operator did not click. On the web, with
the accessibility DOM active, the row under the pointer does nothing and a row
near it acts instead — a toggle flips the wrong item, a picker chooses the
wrong entry. Not a logic bug in the list, and it reads exactly like one.

On the web a click never reaches the canvas. Flutter mirrors the widget tree
into `<flt-semantics>` elements layered over it, and for a scrolling list it
places every row inside a real scrollable element. Those elements are what the
browser hit-tests and what dispatches the tap. When a list's contents change
while the same scrollable stays mounted — a search filter narrowing it, a row
removed, a re-sort — those elements can keep the previous list's geometry:
they end up roughly a row's height from what is painted, and the click goes to
whichever node sits at that pixel.

Measured on Flutter 3.44.6, Manage Extensions filtered to "qso" (3 results):

| clicked (painted) | DOM node actually hit | result |
| --- | --- | --- |
| North American QSO Party | "Contests" section header | nothing |
| Spot History | "Callsign Lookups" header | nothing |
| Call History | **Spot History** | the wrong extension toggled |

**It is not a rare configuration.** Orca's embedded browser has the
accessibility DOM on, so it is the standing condition for our own web testing,
and it is always on for anyone using a screen reader. If `HALO-122` ever
forces semantics on, it reaches every web user.

**What we do:** give such a list a `key` derived from WHICH rows it holds —
`listContentsKey` in `halo_widgets` — so a changed row set builds a fresh
scrollable whose nodes are positioned from scratch. Keyed by the row set
rather than by the query behind it: a filter is not the only thing that
changes the rows, and a change that leaves the set alone (toggling a row's
own switch) must NOT remount, or every list churns its elements on every
interaction.

**What does not need it:** a list whose rebuild leaves every existing row where
it was — an append at the END moves nothing below it, so nothing goes stale.
The trigger is rows MOVING, which is what a filter, a removal, a re-sort and a
PREPEND all do, and an append does not. A newest-first log prepends on every
entry, so "it only gains rows" is not the exemption it sounds like.

Identity is a proxy for movement and not a complete one: anything that changes
a row's HEIGHT moves every row below it while the set is untouched — a locale
change rewriting every label, a subtitle that wraps at one font scale and not
another. A list whose rows change height under it needs its own thinking.

**A row set the list cannot see** still has to reach the key. Where the rows
come from children that decide their own contents — the Settings panel's
categories each load and filter their own — the child reports a changed set
upwards and the list keys on that; a group growing sub-options when a toggle
goes on moves every row below it with the query and everything else
untouched.

**A list that cannot afford to be remounted** takes the key anyway and keeps
its children through it: give each child a `GlobalKey` and the framework MOVES
it into the fresh scrollable rather than disposing it with the old one. The
Settings panel does this — its forms own the focus nodes the operator is
typing against, and disposing them empties the search field (the live-filter
rule in user-interface.md) — so "the rows hold state" is not on its own a
reason to leave a searched list unkeyed.

**Not testable here.** The Flutter test harness has no web semantics DOM, so a
widget test cannot fail when this breaks; one would read as coverage and
assert nothing. Verification is by measurement against a running web build:
read each row's painted position, ask `document.elementFromPoint` what the DOM
has at that pixel, and compare. The method and the before/after numbers are on
`HALO-530`.

**Revisit** on a Flutter upgrade — this is an upstream defect in the engine's
semantics geometry, not a design decision. When it is fixed, these keys become
churn on every filter keystroke and should come out together.

## iPhone Duo: Flutter sees one inset per edge, and no fold

**Breaks:** four ways on the inner display, none of them Flutter's
arithmetic.

- **The top band.** Held portrait, iOS reports an 82pt top safe area across
  the whole width, while the status bar it protects fills only the top-right
  corner. Laid out against it, every screen loses 56pt to an empty band above
  its header.
- **The corners.** Held landscape, iOS reports no left inset at all, and the
  display's rounded corner cuts into the header's leading edge and the app's
  mark.
- **The keyboard, half-folded.** iOS reports the keyboard as reaching the
  fold's upper margin (455.5pt down the 951pt display held portrait) whatever
  keyboard it draws, and draws it 50–100pt lower, depending on whether the
  suggestion bar is up. UIKit's own `keyboardLayoutGuide` reports the same
  frame. Laid out against it, the app leaves an empty strip between the fold
  and the keyboard.
- **The keyboard, across the hinge.** Half-folding or unfolding with the
  keyboard up, iOS redraws it for the new state but at times posts no
  keyboard frame change for it — seen on the first unfold after the keyboard
  came up half-folded, though not every time. Flutter learns the keyboard's
  height only from those notifications, so it keeps the old inset until the
  next one, and the content stays sized for the other keyboard.

**Carried for it:** iOS 27.1 reports the display's shape to native code, and
`DisplayRegions` in `app/ios/Runner/SceneDelegate.swift` sends it over
`ham2k/display_regions`: the insets of a 58pt header bar at the top edge, the
safe area adapted to the corners, and the fold (`reservedRegions(kind:
.division)`) with whether it is active, which it is exactly while
half-folded. `DisplayRegionInsets` (`display_regions.dart`), at the app root,
outside `UiScale`, corrects the MediaQuery from it once, for every reader
below:

- Where the header bar starts above the safe area, the top inset drops to it
  (24pt), the left inset takes its leading clearance (16pt) so the rail and
  the app's mark stay in one column, and `statusBandHeaderOf` gives the
  header's height and what it holds clear beside the status bar. `windowsCaptionClearance` reserves the status
  bar's side the way it reserves the Windows caption buttons — every
  window-top header already ends its actions with it.
- Elsewhere the leading and trailing insets take the corner-adapted ones.
- Half-folded, the keyboard inset drops to the keyboard actually drawn, and
  `stripBelowFoldOf` gives the strip up to the fold, which the numbers row
  stretches over so the fields above it end at the fold.
- The status footer (`BottomBarSafeArea`, `bottomBarPaddingOf`) sits 12pt
  off the bottom edge instead of the 34pt safe area, and off its sides by
  the corners' clearance alone (`lowerCornerClearanceOf`, 16pt): the larger
  side inset held landscape (84pt) is for the status bar, in the top corner.
- The maps' buttons (the Maps view's column, the Map pane's) stand in the
  lower right by the same clearance, with the Maps view's panels opening
  beside them. The credits and the info box move to the lower left to make
  room, and the outlines notice rises above the credits.

The missing keyboard notification is repaired natively, by
`FoldKeyboardFrames` beside the reporter: the `keyboardLayoutGuide` does
follow the redraw, and when it settles on a docked keyboard the last
notification did not announce, a quarter-second later, the change is posted
as iOS would have posted it, and Flutter takes it like any other. Each
repair logs a `[fold-keyboard]` line to the device console.

All of it only on a display that reports a fold; what the same calls answer
on other phones and tablets is unverified. A report measured at another size
is ignored until the reporter catches up with a rotation.

**Still hardcoded:** the raised header's height, 46pt from iOS's 24pt start,
which sets its text on the status bar clock's baseline; iOS's own 58pt bar
centres it 4pt lower. The footer's 12pt: iOS centres every bottom bar 48pt
up and no lower than 24pt, so a bar the footer's height lands exactly on the
safe area. And iOS reports no drawn keyboard height half-folded, so the
two heights (445pt with the suggestion bar, 396pt without) were measured on
the iOS 27.1 simulator. Which applies is told by the focused field, the
taller one wherever iOS might show its suggestion or Passwords bar. Reports
between the tallest unfolded keyboard (350pt) and the half-folded one are
taken for the keyboard animating, and the correction scales with them so
nothing jumps. A keyboard of any other height (a number pad, a third-party
keyboard) gets the wrong figure.

**When to revisit:** on real hardware, and with each iOS release — re-measure
the two keyboard heights, and check what the bar and corner regions answer on
devices without a fold before letting them apply there. Anything drawn in a
window's top-right corner that is not an AppBar ending in
`windowsCaptionSpacer` sits under the status bar. Built with an Xcode older
than 27.1, the reporter sends no fold, and nothing is corrected.
