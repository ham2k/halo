# Backlog

Known gaps and planned work not yet turned into CaBo cards. Architectural
*risks* (things that could invalidate the design) stay in
[DESIGN.md](../DESIGN.md) §11; this file tracks incomplete features and
unverified platforms.

Most of the original feature backlog (secondary controls, QSO row layout,
radio/VFO service, exports panel, activities view, status bar, call stacking)
has shipped and was removed from this file on 2026-07-15.

## Windows map backend unverified; Linux has no webview path

The Map tab routes Windows to the `flutter_inappwebview` MapLibre backend
(`app/lib/views/map/mapbox_webview_map_view.dart`) — code-audited against
`flutter_inappwebview_windows` 0.6.0 (the bridge, `evaluateJavascript`,
`onConsoleMessage`, `transparentBackground` and `initialData` all have
Windows implementations, and the routing falls back to OSM when no WebView2
environment can be created) but still never run on a Windows machine.
Windows now runs `flutter_inappwebview_windows` 0.7.0-beta.3, on WebView2 SDK
1.0.3650.58, and the webview map backend **has** been run there since: a
Codemagic Windows build renders the MapLibre pane, which exercises the
app's own WebView2 environment, `initialData` and `evaluateJavascript` on the
new SDK. What remains unexercised is the rest of the bridge — `onConsoleMessage`,
`transparentBackground`, and the fallback path when no WebView2 environment
can be created (which by definition does not arise on a machine where one
can).
Two Windows-only caveats, also noted in the backend's header: every
`InAppWebView` must be given the app's own WebView2 environment
(`app/lib/services/windows_webview.dart`), because the plugin's own is
rooted next to the exe and fails outright where that directory is not
writable; and `NavigateToString` caps the document at 2MB (the page is ~10KB,
nowhere close).

Linux is routed to the OSM/`flutter_map` backend (markers/lines/callouts,
no globe) because it has no web view at all.

We are on `flutter_inappwebview` 6.2.0-beta.3, which *does* endorse a Linux
implementation — and `app/pubspec.yaml` overrides it away, because that
implementation needs WPE WebKit and its CMake is a `FATAL_ERROR` without it.
No Ubuntu after 22.04 ships WPE in any form (Launchpad #1981592 removed it
and blacklisted Debian syncs), including the noble image both AppImage
workflows build on, so taking the real package breaks the Linux release.
**Letting Linux into `map_panel.dart`'s webview branch would therefore not
give Linux a map — it would give it a blank pane**, since no implementation is
registered there. Two guards hold it out and both would have to go: the branch
names macOS and Windows, and `_webviewSupported` is only ever set for those
two, so widening the branch alone changes nothing.
`panel_html_platform_gate_test.dart` asserts the outcome rather than either
guard, and stays green until both move.

The engine evaluation, the routes that could actually work, and the revisit
triggers live on HALO-220 — the short version is that Ubuntu's only
security-supported engine is WebKitGTK, which exports the same DMA-BUF
buffers WPE does but publishes no API to reach them, so any Linux web view
is a build rather than a dependency.

## Web map backend needs a real-deployment shakeout

The web Map backend (`app/lib/views/map/mapbox_web_map_view.dart`) mounts
MapLibre GL JS on an `HtmlElementView` div via `<script>`-tag loading and
`js_interop`, sharing the marker/line/popup JS (`map_gl_script.dart`) with
the desktop webview backend. Verified against a dev
`flutter run -d web-server` build; still to check on a real deployment: CSP
headers allowing MapLibre's CDN (`unpkg.com`) and its tile providers
(`tiles.openfreemap.org`, `basemaps.cartocdn.com`).

## Sync onboarding UX is a bare-minimum banner, not a guided flow

`SyncEngine` (`packages/halo_core/lib/src/sync/sync_engine.dart`) does
pause-and-ask account reconciliation (combine/replace, backed by a full
backfill — `syncedUntilMillis`/`anyClient: true`, paging backward until
caught up, mirroring app-polo's `sync.js`) and a `SYNCALL` debug command
reusing the same backup-and-clear mechanism.

What's missing is app-polo's four onboarding *scenarios* as a guided UX
(`app-polo/src/store/sync/README.md`): new-install-vs-existing-account
framing, waiting-for-email-confirmation states, etc. Settings just shows a
plain Combine/Replace banner with no narrative around it.

## Scoring handlers ported from web-lofi are incomplete

The `scoring` hook ([extensions/hooks.md](extensions/hooks.md)) is
implemented as a single coarse-batched extension (`extensions/core/scoring`)
rather than web-lofi's per-ref-type bridge hooks. It covers duplicate-contact
detection, DXCC entities worked (resolved locally against
`@ham2k/lib-country-files`' built-in country file), bands and modes worked,
and US states / Canadian provinces — the last carrying web-lofi's
`USStatesScoringHandler` / `CanadianProvincesScoringHandler` lists inline,
since no state/province reference data lib is wired in. What remains from
web-lofi is its per-handler summary presentation (the struck-through
worked/unworked grid), not the rules.

## Contest support: exchange controls and an archetype extension

DESIGN.md §10's step 3 called for a contest archetype extension (NAQP or a
QSO party) alongside POTA and QRZ; it was never built. The UI catalog also
still only ships `refList` — a contest exchange needs a `textField` control
kind (deferred in work phases 4 and 5), and scoring needs contest rules
beyond the three core ones above.

## One logging-field focus rule still needs a decision

[design/logging-fields.md](design/logging-fields.md) specifies the focus and
keyboard-navigation contract for the main logging fields. All of it is
implemented except this, which is blocked on a decision rather than on the
work:

- **"Nothing focused → focus the callsign field" is not a standing rule.** It
  is enforced at first build and after specific actions (log, wipe, collapsing
  a secondary control, Space in the frequency field) rather than as an
  invariant. Making it standing means deciding what should happen when focus
  is dropped deliberately — including by the empty callsign field's
  tap-to-blur (`TapToDismissEmptyField`), which would otherwise fight it on
  mobile.

## Command keywords are English only

The ⌘K palette finds a command by its name and its catalog `keywords`, never
by its `describe` (hooks.md, catalog). The keywords are English literals in
each extension's code, so an operator running the app in Spanish finds
nothing for "banda" or "potencia" — where searching the translated
descriptions used to find 20M and 5W. Decided to ship English-only and add
translated keywords later: each extension with an i18n catalog would list
them beside the English ones, and the palette match both. Revisit when a
non-English tester reports the palette can't find a command, or when the
next locale ships.

## POTA's file keeps a park removed after the panel listed it

POTA writes one file for every park of an n-fer, named for them all. The
Exports panel lists that name when it builds the option, and
`ExportService.generateExports` gives the file the name the option carried,
while the records come from the operation as it is when the file is written.
Remove a park between the two and the file is named for both parks while its
records claim one. Decided to leave it: the panel rebuilds its list each time
it opens, so this takes a park removed while the panel stays open. Revisit if
an operator reports a file whose name lists a park its records lack.

## Callsign lookup results are not cached

app-polo caches lookup results in the `lookups` table; HaLo re-queries QRZ/
Ham2K Lookup Service on every enrichment pass (deferred in phase 3, still
true — no lookup cache exists in `extensions/core/lookups` or
`ExtensionService`). Offline *datasets* are covered by the `dataFile` hook;
this is about per-callsign lookup results.

## Peer devices authenticate nothing and talk in the clear

A paired device is known only by the device id it claims, which its own
beacons broadcast, and the link runs over plain `ws://` and unencrypted BLE
(`peer_protocol.dart`'s header states the model). Anything on the segment can
replay a paired id to read the open operation's log, write to it, or tune
and key a radio a peer offers. Anything that can watch the traffic sees the
log, GPS fixes, screen frames and the media ticket. That is accepted while
peer sync sits behind the `p2p` experiment, on a LAN of the operator's own
devices.

**Trigger:** before `p2p` ships without its experiment gate, or before peer
traffic runs over the server relay or any network the operator does not
control. The fix is a key pair per install, held in the platform keychain:
pairing records the peer's public key, and every session proves it with a
fresh challenge over a channel that also encrypts. That is Noise inside the
existing framing, so BLE gets the same protection, or `wss://` with pinned
certificates. The media ticket then moves into that channel rather than the
URL, and `peerProtocolVersion` is bumped.

## Under peer sharing, two SO2R sets share one serial claim

With peer draft sharing on (`EXP P2P`), both SO2R sets on one device take
the same `SerialClaims` source, whose claims are keyed by sequence label
alone: the two sets show the same number again, and one set's wipe
releases the other's hold. Without it each set claims through
`LocalSetSerialNumbers`, which keeps them apart. When the experiment
graduates, its claims want a set key beside the device's.

## On web, every install and uninstall waits on the account-key database

The web key store keeps certificate keys in their own IndexedDB database
(`halo-account-keys`), and an extension's install, rename or uninstall copies
or forgets its keys there whether or not it has any. A browser that will not
open that database fails each of them, for extensions with no certificate
too. Decided to leave it: no browser that runs the app is known to refuse it.
Revisit on a web report of `extension-uninstall:keys`, or of a replacement
refused because its keys did not copy.

## Deferred from the 2026-07-14 architecture review

All P0/P1 findings from the 2026-07-14 architecture review were fixed in its
same-day remediation (Milestones A–D, annotated inline in the review — in
git history at `docs/reviews/2026-07-14-architecture-review.md`, removed
from the tree 2026-07-15). Three items were deferred by design and are
tracked only here:

- **Hard extension isolation.** Bundles share one realm, whose built-ins and
  shared libraries are frozen before any bundle loads
  ([js-engine.md](design/js-engine.md), "Frozen realm"); a context per bundle
  is decided against, for its memory and per-call cost. What stays open: the
  bundles share `globalThis`; `i18next` is frozen one level deep, since it
  changes its own state as it runs; and
  nothing interrupts a hook mid-run (a `while(true)` hook is caught by the
  Dart-side timeout and a host restart), which is accepted. Revisit if a
  shared library starts handling another extension's credentials, or if one
  extension's busy hook starts costing others enough to matter.
- **SDK contract versioning and a discriminated `Hook` union.** No
  `minCatalog`-style negotiation exists for the OTA channel, and the `Hook`
  type's `| Record<string, unknown>` arm erases misspelled-method errors.
  Also a third-party-channel prerequisite.
- **`LoggingControls` decomposition.** The ~9,800-line widget (as of 2026-09; its State class alone is ~8,600
  lines, behind 129 constructor fields) mixes keyboard
  shortcuts, command dispatch, VFO mirroring, undo, and form building; a
  structural refactor with no behavior change, deserving its own pass.
