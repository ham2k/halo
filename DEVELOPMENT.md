# Development

Practical guide to setting up, running, building, and testing Ham2K Logger
("HaLo"). For architecture and the extension model, start with
[DESIGN.md](DESIGN.md); the full doc index is [docs/README.md](docs/README.md).

The repo is a Flutter app (`app/`) plus local Dart packages (`packages/`) and a
TypeScript extension bundle (`extensions/`). The extensions are compiled to
single-file JS bundles that ship as app assets and run in an embedded QuickJS
runtime — so **the extensions must be built before the app will run**.

---

## Prerequisites

- **Flutter** — pinned to the version in [`mise.toml`](mise.toml). The
  easiest way to get it is [mise](https://mise.jdx.dev):
  ```sh
  mise install          # installs the pinned Flutter (Dart ships inside it)
  ```
  The first time mise sees this repo it will ask you to trust the config:
  ```sh
  mise trust
  ```
  Dart is not pinned separately — it comes with Flutter.
- **Node.js** — for building the extensions. Not pinned by mise; CI uses
  **Node 22**, so match that locally.
- **OpenSSL 3** — the independent loopback peer for the TLS tests, never a
  production runtime dependency. On macOS, use `brew install openssl@3`;
  `/usr/bin/openssl` is LibreSSL and cannot run these tests. On current
  Debian/Ubuntu, use `sudo apt-get install openssl` and check `openssl version`
  reports `OpenSSL 3.x`. On Windows or with a custom installation, put OpenSSL
  3 on `PATH` or set `HALO_TLS_TEST_OPENSSL` to its executable. The test helper
  also finds the standard Apple Silicon and Intel Homebrew locations.
- **Platform toolchains** for whatever targets you build:
  - macOS/iOS → Xcode, plus `brew install automake libtool` — CocoaPods
    builds libserialport (the serial CAT transport) from source, and
    without autotools `pod install` fails with "Please run `brew install
    automake libtool`" and the app won't build at all
  - Android → Android SDK/NDK (see the Windows/README notes for a full list)
  - Windows → Visual Studio 2026 with "C++ Desktop development" (see
    [README.md](README.md#windows))
  - Linux → the usual Flutter Linux desktop deps (plus a
    [quirks](docs/quirks.md)), and `libusb-1.0-0-dev` for SDR receivers on
    USB — without it the app still builds, and those receivers say this
    build cannot use them

---

## First-time setup

```sh
mise install && mise trust     # the pinned Flutter, and trust this repo's mise config once
mise run setup                 # scripts/setup.sh — everything below, idempotent
cd app && flutter run -d macos
```

`setup` first checks its tools, including OpenSSL 3 (installing `openssl@3`
through Homebrew on macOS if needed and Homebrew is available). Missing tools
on other hosts fail with installation instructions. It then points git at the tracked hooks (`.githooks/`, the
guard on pushes to `main`); copies the blank `secrets.dart` template if none
exists (optional — every consumer degrades without its key, and the Map tab
needs none: MapLibre and OpenFreeMap take no token); runs `npm ci` and
`npm run build` in `extensions/` (the bundles are gitignored, and the app is
nothing without them); builds the host copy of the JS engine that
`flutter test` and `halo-ext` load; and runs `flutter pub get` for the app
and every first-party package. Re-run it after pulling — each step is a
no-op once done.

Notes:
- **Extension bundles are gitignored** (`app/assets/extensions/`) and only
  regenerate on an explicit `npm run build`. Re-run it after changing anything
  under `extensions/`.
- **K4 TLS native builds** use Dart build hooks to fetch pinned, hash-verified
  Mbed TLS source and compile it with the target toolchain. Native runs, tests
  and builds prepare it automatically; web builds skip it. A cold cache needs
  network access, including when starting a native replay tool. For prefetch,
  custom caches and offline builds, see
  [halo_tls_psk](packages/halo_tls_psk/README.md#native-builds-and-source-cache).
- **macOS/iOS local signing:** ad-hoc signing re-prompts for keychain access on
  every rebuild. To sign consistently, copy
  `app/macos/Runner/Configs/Local.xcconfig.sample` → `Local.xcconfig` and set
  `DEVELOPMENT_TEAM` to your Apple team ID (same for
  `app/ios/Flutter/Local.xcconfig.sample`). See
  [README.md](README.md#building-locally-on-macos-or-ios).

---

## Running the app

Run from `app/`, or use the `mise` tasks below. `mac`, `web`, `windows` and
`linux` rebuild the extension bundles first — they are gitignored, so a stale
or missing bundle otherwise loads silently; `android` and `run-ios` do not.

| Target | Command |
|---|---|
| macOS | `mise run mac "<label>"` (sandboxed, see [`halo-dev`](#halo-dev)) — or `cd app && flutter run -d macos` |
| Web | `mise run web "<label>"` (`-d web-server` on a free port from 8767, see [`halo-dev`](#halo-dev)) — or `cd app && flutter run -d chrome` |
| iOS | `mise run run-ios` (opens Simulator, then `flutter run -d iphone`) |
| Android | `mise run android` — or `cd app && flutter run -d android` |
| Windows | `mise run windows` — or `cd app && flutter run -d windows` |
| Linux | `mise run linux` — or `cd app && flutter run -d linux` |

The `mise` task is the one to prefer for each: they pass `HALO_GIT_SHA`, so the
build says which commit it is (below).

Tips:
- Launch **debug** desktop builds through `flutter run` (or your IDE) rather than
  double-clicking the built binary — debug mode needs the Dart VM service that
  the tool attaches.
- **A Dev build identifies itself by its commit SHA, not a build number** — its
  `kBuildNumber` is the last release's (see *Builds & editions*), so the home
  pane and About show `HALO_GIT_SHA` instead — the home pane's second line goes
  away entirely when none was baked in, while About keeps `Version 26.9.0` and
  just drops the parenthetical. Every `mise` run task and the web launch config
  pass
  `--dart-define=HALO_GIT_SHA=$(git rev-parse --short HEAD)`, the way CI does.
  A raw `flutter run` bakes none, so that build cannot say which commit it is
  unless you add the same flag.
- The web dev server also backs the one config in
  [`.claude/launch.json`](.claude/launch.json) (`halo-web`, port 8765).

---

## Builds & editions

Every build has an **edition** — `dev`, `next`, or `prod` — selected by the
`HALO_EDITION` dart-define (see
[`edition.dart`](packages/halo_build_tools/lib/src/edition.dart)). It defaults to
**`dev`**; unrecognized values fall back to `dev`. The edition drives the app
name/badge, the User-Agent channel (`kAppFlavor`), and per-platform bundle IDs so
editions install side-by-side.

```sh
# Web (per-edition identity is stamped by scripts/apply-web-edition.sh)
flutter build web --dart-define=HALO_EDITION=next

# Android — the `--flavor` is REQUIRED (a flavor dimension is declared)
flutter build apk --flavor next --dart-define=HALO_EDITION=next --no-tree-shake-icons

# Windows / Linux read HALO_EDITION from the environment too
export HALO_EDITION=next
flutter build linux --release --dart-define=HALO_EDITION=next --no-tree-shake-icons
```

macOS/iOS official builds set the edition via xcconfig; CI (`codemagic.yaml`)
wires all of this up. The public version number lives in
[`version.dart`](app/lib/config/version.dart), not in native metadata.

---

## Tests & checks

The single source of truth is **`./scripts/test.sh`** (or `mise run test`): it
runs the source-scanning guards first (seconds, so a file past its size
budget fails the run before anything slow starts), typechecks + tests the
extensions, **rebuilds the bundles** (Dart integration tests load them), copies the blank secrets template if missing, then runs
`flutter analyze` and the tests for every package and the app — `dart test`
for a package whose pubspec never names the Flutter SDK (`halo_core`,
`halo_build_tools`, `halo_cli`), `flutter test` for the rest. The pure-Dart
ones run on the plain Dart VM, where `dart:ui` does not exist, and
`flutter test` would supply it and hide a Flutter import that breaks them
(docs/extensions/in-repo.md#halo-ext-the-extensions-on-the-command-line).

Every Dart package is analyzed and format-checked before any Dart test runs
but the guards, which go first.
The app suite and then its browser-platform tests run beside a second lane
holding every other package's suite, one after another, and then their browser
tests. The first lane to fail stops the other and fails the gate; the side
lane's output is printed after the app lane's.

CI runs `./scripts/test.sh --quick` on every push to `main` and nothing else
(`.github/workflows/checks.yml`): the source-scanning guards, the extensions'
typecheck, and `dart analyze` for every package — never the suite. The
guards are the clock-discipline grep plus the convention tests under
`app/test` that read source rather than pump widgets (`--list guards`), and
quick mode runs them so a broken convention on `main` reddens something.
`--guards` runs exactly those on their own (about forty seconds), and
`--browser` the browser-platform tests, which fail rather than skip when
`BROWSER_REQUIRED=1`. A new rule of that shape belongs in one of them, not
in a hand-written workflow step.

Dart code is formatted at **160 columns**. Every first-party package's
`analysis_options.yaml` sets `formatter: page_width: 160`, so a plain
`dart format <file>` and an editor's format-on-save use it — never pass
`--line-length`. The full gate and `--quick` both fail on an unformatted file
(generated `.g.dart` files are exempt). The width is read through the
`include:` chain, so a package without `pub get` formats at the default 80.
The extensions' TypeScript, `.mjs` and JSON are formatted by the Prettier
pinned in `extensions/package.json`, at the same width and without
semicolons (`extensions/.prettierrc.json`): `npm run format` there, or an
editor's Prettier integration, which picks the config up. The gate runs
`npm run format:check`; Markdown is wrapped by hand and exempt.
A commit that only reformats goes in `.git-blame-ignore-revs`; run
`git config blame.ignoreRevsFile .git-blame-ignore-revs` once per clone so
`git blame` looks past it (GitHub's blame view already does). Git refuses to
blame at all in a checkout that lacks the file, so a worktree cut before it
existed needs a rebase first.

For the inner loop, the same script runs **subsets** — it handles the
stale-bundle problem itself (rebuilding only when `extensions/` is newer than
the built bundles) and skips `npm ci` and `pub get`:

```sh
./scripts/test.sh --list            # see the groups (packages + one directory each under app/test/)
./scripts/test.sh spots logging     # named groups; app groups combine into one run
./scripts/test.sh widgets           # a whole package
./scripts/test.sh --changed         # derive the subset from the diff vs origin/main
```

`--changed` runs what `scripts/changed-tests.mjs` picks for the diff: the whole
suite of each changed package, and the single test files that import a changed
file themselves, that changed in the same commits as one before, or that name a
changed asset or an English string that changed. With them go the guards, and
analyze and the format check for the packages the diff touches. A dependency
change widens to the whole app suite, a change to the build or this script gets
a loud "run the full gate", and a changed file it finds no test for is named at
the end.

It is a good guess and no more: over 180 past commits it picked 431 of the 440
tests those commits went on to edit, for about a sixth of the test files at the
median. Subset runs are a convenience, **not** the gate: naming groups skips
analyze and every package not named, and no subset runs the browser-platform
step. The full `./scripts/test.sh` is still what counts before a merge.

The `guards` subset, including guards selected by `--changed`, keeps the
localized-label check's strings fresh without building extension bundles or
the native JS engine. Other selected groups still prepare their dependencies.

Run `./scripts/test.sh --benchmark-scoring` for the real-engine scoring timing
table (full passes and resumed appends at several log sizes). It prepares the
bundles and host library, then runs `scoring_bench.dart` explicitly. Benchmark
files use a `_bench.dart` suffix so normal test discovery excludes them;
scoring correctness and checkpoint behavior remain in the regular suite.

### Writing an app test

An app test lives in the `app/test/<group>/` directory of the feature it
covers — a group is a directory, `--list` reads the tree, and a file left
directly under `app/test/` fails every run. Convention guards that read
source rather than pump widgets go in `guards/`.
`app/test/support/halo_test_support.dart` is the harness: import it and start
at the assertion. `makeHaLoServices({prefs, stubs, extensions})` builds prefs,
settings, an in-memory database and a `HaLoServices` over them (the database
closes at tearDown); `pumpHaLo(tester, (services) => MyPanel(services:
services), size: …)` mounts a widget inside the `TranslationProvider` +
`MaterialApp` pair the app's widgets expect. `stubs` is a
`{'category:key:method': result}` map answered by one `FakeExtensionHost` —
a `Function` value is called with the hook's args, an `Exception` value is
thrown — stub an `ExtensionHostException` to stand in for a failing hook,
since that is what the service catches. A hook called with no key is stubbed as
`'category:null:method'` (`'ref:pota:null:decorateRef'`), and
`extensions.ready` stays false under the fake, so a path that checks it
behaves as if the runtime were down. Prefer `settleFrames` to `pumpAndSettle`
wherever a `WallClock` ticks in the tree: the settle loop never finds a quiet frame and runs into
its ten-minute timeout. The same directory holds the larger fakes (secure
storage, panel extensions, the peer transports, a connected CAT radio) and
`app/test/flutter_test_config.dart` gives every file an empty prefs store —
on purpose without the widget binding, which would replace `HttpClient`
with one answering 400 to the peer transport tests' real sockets.

A full run takes about eleven minutes on an Apple-silicon Mac (measured
2026-12-28: a minute and a half of guards, analysis and extension tests, eight
minutes of app suite beside the other packages', then the app's browser
tests). Each step prints the time it starts at, so `grep '^▶'` on a
saved log says where a run's time went. A subset run of one small app group is
about 20 s.

What the app suite costs is mostly how many test files it has: one compiler
takes them a file at a time, and the runs behind it keep up. A new test in an
existing file is nearly free, where a new file adds its compile. Waiting out a
real deadline in a test holds nothing else up, unless its file is among the
last to finish.

Run pieces directly while iterating:

```sh
cd app && flutter test                       # app widget/unit tests
cd packages/halo_widgets && flutter test     # a Flutter package
cd packages/halo_core && dart test           # a pure-Dart one (also halo_cli, halo_build_tools)
cd extensions && npm run typecheck && npm test
```

If you run Dart tests directly, `npm run build` the extensions first — the
gitignored bundles are loaded by the extension-host tests, so stale bundles give
misleading results. Prefer `scripts/test.sh` (full or subset) when in doubt.

---

## Build-time & runtime flags

Set at compile time with `--dart-define=NAME=value`; the two marked "also env"
can additionally be set as an environment variable at runtime on non-web
platforms (e.g. `NAME=value flutter run …`).

| Flag | Where | Default | Effect |
|---|---|---|---|
| `HALO_EDITION` | dart-define | `dev` | Build edition: `dev` / `next` / `prod`. See above. |
| `ONBOARD_AS` | dart-define **or** env | *(unset)* | **Debug builds only** (inert in release). Skips first-run onboarding and applies it directly: `ONBOARD_AS=CALL,activity,…` — the first token is the operator callsign, the rest are extension keys to enable. e.g. `ONBOARD_AS=KI2D,pota,sota`. |
| `DEV_LABEL` | dart-define **or** env | *(unset)* | **Debug builds only** (inert in release). Shows the given string in the home-screen header, right after the edition badge — to mark which dev build / session is running. e.g. `DEV_LABEL="header work"`. Also suppresses the tester-notes overlay, which otherwise covers the app on every cold start of a working copy; run without the label (or use `DEVTESTER`) to see it. On deployed **web preview** builds (which are release builds, so the compile-time value is stripped) the label is auto-derived from the preview URL instead — previews go to testers, so they keep showing the overlay. |
| `POLO_OPEN_FIRST_OP` | dart-define **or** env (`=1`) | off | On launch, jump straight into the most recent operation. Handy for iterating on the operation view. |
| `HALO_DEV_DATA` | env (dart-define reaches only Dart — see below) | *(unset)* | **Debug builds only** (inert in release). Puts this launch's whole app data — log database, data-file cache and settings — under the given absolute path instead of the one directory every build of this edition shares. Nothing is migrated in or out; an empty directory starts with an empty log. **The keychain is not sandboxed** — it is keyed by bundle id — so the launch still holds your real sync device key; a sandbox therefore starts with sync OFF, and turning it on points an empty log at your actual account. It also lets several instances run at once: the macOS single-instance guard steps aside for a sandboxed launch, which is why this has to be an environment variable — native code cannot read a dart-define, and a dart-defined sandbox would be killed at launch by whichever build started first. |
| `DEV_LOCATION` | dart-define **or** env | *(unset)* | **Debug builds only** (inert in release). Mocks the device GPS with the given Maidenhead grid locator, so `LocationService` never touches OS permissions or a real fix — e.g. `DEV_LOCATION=FN21rq`. An invalid locator is logged and ignored (falls back to the real GPS). |
| `DEV_LOCATION_STATUS` | dart-define **or** env | *(unset)* | **Debug builds only** (inert in release). Pins `LocationService` at one `LocationStatus` — `unknown`, `determining`, `available`, `unavailable` or `permissionDenied` — so the states behind it can be reviewed on demand instead of by revoking an OS permission. Outranks `DEV_LOCATION`, which still supplies the position for a pinned `available`. An unrecognized name is logged and ignored. |
| `HALO_EXT_DEV_SERVER` | dart-define **or** env | *(unset)* | **Debug builds only** (inert in release). Connects this launch to the given extension dev server (`h2kext-dev`, or `extensions/dev-server.mjs`) — e.g. `HALO_EXT_DEV_SERVER=http://localhost:8787` — without touching Developer settings: nothing is saved, and developer mode need not be on. How an agent points a build at the extension it is serving: `mise run web "<label>" -- --dart-define=HALO_EXT_DEV_SERVER=http://localhost:8787`. **A web build reads only the dart-define**: the browser has no environment. On a running web build, `window.__halo.connectDevServer(url)` does the same. |
| `HALO_STUB_LOOKUPS` | dart-define (`=1`) | off | **Debug builds only** (read via `debugEnvFlag`, empty in release). Makes callsign lookups return a deterministic canned result instead of calling the network/credentialed lookup extensions (QRZ/Ham2K Lookup Service/…) — for fast, offline, reproducible verification. See *Driving the app from a browser / agent* below. |
| `FLTEnableImpeller` | macOS user default **or** launch argument | *(unset — Info.plist's Skia)* | **macOS, release builds too.** Picks the renderer for a launch: `YES` for Impeller, `NO` for Skia. The engine reads it once at startup, so a change takes a relaunch. Persistent: `defaults write com.ham2k.logger.next FLTEnableImpeller -bool true` (`defaults delete …` to go back); one launch: `open -b com.ham2k.logger.next --args -FLTEnableImpeller YES`. The engine log's `Using the … rendering backend` line confirms which one a launch got. |
| `HAM2K_LOFI_SECRET` | dart-define | *(empty)* | LoFi sync app-attestation secret injected at build time. Empty on dev builds (the extension uses a `no-secret` default). Identifies the build, not the device. |
| `HALO_SLOW_HOOK_MS` | dart-define | *(unset)* | How long a hook call may wait for the extension engine before the host logs a `SLOW-QUEUE` line naming it and whatever was evaluating ahead of it. Setting it also turns those lines on in a **release** build, which is the only place the numbers mean anything — a debug build's Dart is slow enough to overstate them. Unset, the threshold is 100 ms and the lines are debug-only. The wait itself is measured on every build regardless; this only decides what gets reported. Sweep it down (`=1`) to see every call. Web is structurally exempt: there the engine runs in-process, so nothing ever queues. |

Examples:

```sh
# Debug macOS run, skipping onboarding as KI2D with POTA + SOTA enabled
cd app && flutter run -d macos --dart-define=ONBOARD_AS=KI2D,pota,sota

# Or via the environment (non-web)
ONBOARD_AS=KI2D,pota flutter run -d macos

# Label the running build in the home header (e.g. with your session name)
cd app && flutter run -d macos --dart-define=DEV_LABEL="header work"

# A data sandbox of this worktree's own, and a second instance alongside
# whatever else is already running (HALO-315)
cd app && HALO_DEV_DATA="$PWD/../.halo-dev-data" flutter run -d macos \
  --dart-define=DEV_LABEL="my task"
```

A sandboxed launch is also how to run a branch's build **beside** one that is
already running — another worktree's Dev build, or an installed Next or
Prod. Without `HALO_DEV_DATA` the macOS single-instance guard hands the new
launch to whichever instance of that edition started first, so what comes to
the front is the other checkout's code.

To start a sandbox from an installed build's data instead of an empty log —
its operations, settings and configured equipment — copy them in before the
first launch. On macOS, `mise run dev sandbox --from next` (or `dev`, `prod`)
does all of the below into `.halo-dev-data`; `--to <dir>` names another
sandbox, and `--force` sets an existing one aside (renamed, never deleted).
macOS may first ask to let the terminal read another app's data. By hand:
each edition keeps them in its container,
`~/Library/Containers/<bundle id>/Data` (`com.ham2k.logger.dev`, `.next` or
`.prod`):

```sh
BUNDLE=com.ham2k.logger.next
SRC=~/Library/Containers/$BUNDLE/Data
DEST="$PWD/.halo-dev-data"          # absolute, and gitignored at the repo root
mkdir -p "$DEST"
# .backup, not cp: it reads a database that is open and mid-write consistently
sqlite3 "$SRC/Documents/ham2k_logger.sqlite" ".backup '$DEST/ham2k_logger.sqlite'"
cp -R "$SRC/Documents/extensions" "$SRC/Documents/data_files" "$DEST/"
# The sandbox keeps its settings as JSON, not in the bundle's plist
python3 - "$SRC/Library/Preferences/$BUNDLE.plist" "$DEST/shared_preferences.json" <<'PY'
import datetime, json, plistlib, sys
prefs = plistlib.load(open(sys.argv[1], 'rb'))
out = {k: v for k, v in prefs.items() if k.startswith('flutter.') and not isinstance(v, (bytes, datetime.datetime))}
out['flutter.syncEnabled'] = False
out['flutter.peerSyncEnabled'] = False
out['flutter.listenForOtherAppsEnabled'] = False
json.dump(out, open(sys.argv[2], 'w'))
PY
cd app && HALO_DEV_DATA="$DEST" flutter run -d macos --dart-define=DEV_LABEL="my task"
```

The three switches are forced off because copied settings carry them
**on**: the copy would then sync to your real account under the Dev
keychain's identity and dial your LAN peers, pushing its edits as though they
were the original's, and listen for other apps on the ports the installed
build listens on — where WSJT-X's default unicast datagram reaches only one
of the two, so the sandbox silently takes the installed app's contacts. Secrets stay behind — they live in the keychain, keyed
by bundle id — so equipment that needs a password asks for it again.

Sandbox the data whenever a branch changes `schemaVersion`. Drift migrations
are one-way and every Dev build otherwise shares one database, so the first
build to run with a higher version migrates the log for **every** checkout on
the machine, and the ones on older branches then refuse to open it — with
deleting the database the only way back.

Build-time values (`app/lib/config/secrets.dart` — award API keys,
per-edition OAuth clients) and, for release CI, signing secrets are **not**
dart-defines — they're a gitignored source file and CI shell env vars,
respectively.

---

## Developer commands (typed into the call field)

Most dev affordances are **commands typed into the "their call" field** and
handled by extensions. They're case-insensitive. The `dev-commands` extension
([`extensions/core/dev-commands/src/index.ts`](extensions/core/dev-commands/src/index.ts))
registers:

| Command | Effect |
|---|---|
| `DEVMODE` (or `KONAMI`) | Toggle **developer mode** on/off. |
| `DEVNOTICE` | Post a sample notice to the status bar. |
| `DEVSTATUS` | Post a sample status message (stacks, to demo the "+N" footer). |
| `DEVPROGRESS` | Show a progress bar. `DEVPROGRESS 10` = 10%; bare = indeterminate. |
| `DEVFYIALERT`, `DEVFYIWARN`, `DEVFYIINFO` | Post an alert, a warning or an info message to the FYI area under the call info, with the text given or a sample one. Posts stack; `DEVFYIALERT!` posts at high priority (the pill). |
| `DEVSPLASH` | Re-show the startup release-notes overlay (bypasses the once-per-version gate). |
| `DEVONBOARD` | Re-show the first-run onboarding overlay (bypasses its gate; completing it really writes settings). |
| `DEVTESTER` | Re-show the tester-notes overlay. |
| `DEVHAMMER` | Churn the status bar the way a data-file sync does, to provoke the web engine's focus loss. `DEVHAMMER 20` = 20 seconds. |
| `DEVPOPUP` | Reopen the app in a standalone, phone-sized popup window (web only). |
| `DEVSENTRY` | Push a synthetic error through error reporting; says whether it uploaded. `DEVSENTRY <message>` sets its text. |
| `DEVBENCH` | Log a synthetic contest into a throwaway Test Operation and report what each phase cost. `DEVBENCH 5000` = 5000 QSOs (up to 20000). Developer mode only. |
| `DEVLOGCAT` | Record every byte to and from the equipment, or stop and send the recording. |
| `DEVMAPINFO` | Show or hide the maps' zoom and viewport size. |
| `DEVIDLE` | Show or hide the extension engine's idle metrics in the status bar. |
| `DEVTT` (or `DEVTIMETRAVEL`) | Move the app clock ([time.md](docs/design/time.md)): `DEVTT +3h`, `DEVTT -1d`, `DEVTT 2x`, `DEVTT +1d 10x`; offsets add up; bare `DEVTT` goes back to real time. Developer mode only, and never in the palette: it can only be typed. |
| `EXP <name>` | Toggle an experiment from `app/experiments.yaml`. |
| `LANG <code>` | Switch the language, including the hidden CW, QRP and QRO; `LANG SYSTEM` follows the device again. |
| `RELOAD` | Force data-file re-sync, ignoring the 30-day staleness check. `RELOAD POTA` / `RELOAD SOTA` by category; `RELOAD ALL` / `RELOADALL` / `RELOAD!` for everything. |
| `SEED` | Fill the current operation with generated QSOs. `SEED` = 10, `SEED 20` = 20, `SEED 15 3H` = 15 spread over 3 hours. Needs an open operation. |

Other core extensions add their own call-field commands:

- **Radio** ([`radio-commands`](extensions/core/radio-commands/src/index.ts)):
  a band (`20`, `40M`, …), a mode (`CW`, `SSB`, `FT8`, …), or a bare frequency
  in MHz sets that value on the current QSO.
- **Spotting** ([`spot-commands`](extensions/core/spot-commands/src/index.ts)):
  `SPOT` / `SPOTME` / `SELFSPOT` self-spot (optional comment); `QRV` / `QRT` /
  `QSY` / `QRX` self-spot with that Q-code as the comment; `SPOTLAST` /
  `SPOTTHEM` spot the last logged QSO. A first word stuck to a colon names
  the spot source to use (`QRV pota: hunters first`, `SPOT discord: hey`):
  a word of its hook key, or the whole key.
- **Annotations**
  ([`annotation-commands`](extensions/core/annotation-commands/src/index.ts)):
  `NOTE <text>`, `TODO <text>`, `SOLAR` (current solar conditions), `WEATHER`
  (current weather).
- **Settings**
  ([`settings-commands`](extensions/core/settings-commands/src/index.ts)):
  `SET <setting>` reports a setting and its current value, `SET <setting>
  <value>` changes it (`SET ZEROBEAT N`, `SET THEME DARK`, `SET AVOID ZERO BEAT
  N` — a multi-word name works, since the app splits name from value against
  the catalog); `SHOW <setting>` / `HIDE <setting>` flip a `show…`/`hide…`
  toggle. Settings are matched by SUBSEQUENCE (VS Code
  Ctrl+P style) against key, label and any declared `aliases`, so `SET ZRBT`
  finds Avoid Zero Beat and `SET DFRCW` finds `defaultReportCW`; descriptions
  are matched as plain substrings, since a subsequence of a whole sentence
  matches almost anything. Ranking rewards consecutive characters, word
  boundaries (camelCase humps included) and short names. The All Settings
  search box uses the same matcher, so both answer a given word with the same
  set. A select's value is an option's name or its beginning, and failing
  both, the first option in which every word typed begins a word (`SET LANG
  BRASIL`). A bare name, a value that can't be
  typed on one line (multiselect, account, secret), or a query naming several
  settings opens a dialog listing **every** match, best first, rather than
  guessing at the top one. The searchable set is derived from the
  declarative settings registry and honours `devMode`, `environment` and
  `visibleWhen`, so a command only ever reaches a setting the settings screen
  would currently show.

### Developer mode

Turn it on with the `DEVMODE`/`KONAMI` command, by typing `DEVMODE` (or
`KONAMI`) as your callsign during onboarding, or via the toggle in **Settings →
Developer Settings**. It unlocks:

- the **Developer Settings** panel in Settings,
- `devMode`-flagged form fields (hidden otherwise, shown with the orange dev
  accent),
- dev-only export behavior, and
- `ctx.developerMode` inside the extension runtime (so extensions like
  `dev-commands` can gate on it).

---

## Driving the app from a browser / agent

Every non-release build exposes a small control + inspection surface so agents
and scripts can drive and read the app deterministically instead of
pixel-hunting the Flutter canvas: as `window.__halo` on web, and as
`ext.halo.*` VM-service extensions everywhere else, which
[`halo-dev`](#halo-dev) calls. **None of it ships to production**: the bridge
only installs in non-release builds, the accessibility DOM + structured
logging are gated the same way, and the stub/fixture hooks are read through
`debugEnvFlag` (empty in release).

### `window.__halo`

Installed on `window` at startup (non-release web only). Getters return plain JS
objects/arrays you can read via `javascript_tool`.
Source: [`app/lib/config/dev_bridge.dart`](app/lib/config/dev_bridge.dart).

| Call | Returns / effect |
|---|---|
| `getState()` | Snapshot of the current screen: `{view, operation:{uuid, stationCall, title, qsoCount}, call, editing, guess, vfo}`. `view` is `operation` on the logging screen, else `none`. |
| `getGuess()` | Just the current callsign guess (`{name, grid, state, entityName, …}`), or null. |
| `setField('call', 'W1AW')` | Sets the call field as if typed — fires the debounced lookup/scoring. Answers `{set}`, or `{error}` for any other field or with no logging screen open. |
| `tap('log')` / `tap('wipe')` | Logs the current QSO / wipes the compose fields. With no logging screen open, `{error}`. |
| `tap(target)` | Taps any control on screen through the semantics tree: by its stable identifier (`action.log`, `qso.row.W1AW`), else by its label — exact first, then containing it, case-insensitive. A target matching several controls taps none and answers `{error, matches}`. A Promise. |
| `targets()` | Every control `tap` can reach right now, as `{identifier?, label}` — not a control clipped out of view, built ahead in a scroll cache, or squeezed to no size. A Promise. |
| `runCommand('SEED 20')` | Runs command text as a bound key does, against the operation in front — the one-call alternative to driving the ⌘K dialog. `;` chains commands. Answers `{outcome: ran\|failed\|needsParams, stoppedAt?, message?}`; `message` is the line it left on the status bar. A Promise. |
| `build()` | Which build this is: `{sha, edition, label, worktree, dataDirectory, platform, mode, launchedAt, extensions}`, `extensions` being each loaded bundle's `{origin, file, sha256}`. |
| `ready` | A Promise that resolves once bootstrap **and** the home screen's first data load are done. `await window.__halo.ready` instead of sleeping after a page load. |
| `recentLog()` | The buffered structured events (see below), oldest-first. |
| `settings('sync')` | The stored preferences whose key contains the text (all of them with none), as `{settings}`; a value stored as JSON comes back decoded. A Promise. |
| `sql('SELECT …')` | One statement against the app's database, as `{columns, rows, rowCount, truncated}`, or `{error}`. Read-only: a write fails with SQLite's "readonly database", and a PRAGMA that sets something (`= …` or `(…)`) is refused, since it would stay set on the app's connection — read one as `PRAGMA name`, or `SELECT * FROM pragma_table_info('qsos')`. Two columns sharing a name both come back, the second as `name:1`. At most 1000 rows, `truncated` saying when there were more. A Promise. |
| `connectDevServer(url)` / `disconnectDevServer()` | Connects this session to an extension dev server, or away from it, as the `HALO_EXT_DEV_SERVER` launch flag does; a Promise of `{state, error}`. Nothing is saved. |
| `resetFixture()` | Backs up then clears all operations + QSOs, restores font scale / distance units to defaults, seeds a fresh "HALO Fixture" operation, and navigates into it. Returns `{uuid, stationCall, qsoCount, backupId}`; the pre-reset data is recoverable from the `OperationsBackup`/`QsosBackup` tables under `backupId`. `await ready` first. |

Example — an agent driving the core logging loop from a clean, deterministic state:

```js
// Launch: flutter run -d web-server --dart-define=HALO_STUB_LOOKUPS=1
await window.__halo.ready
await window.__halo.resetFixture()
window.__halo.setField('call', 'W1AW')
while (!window.__halo.getState().guess) await new Promise(r => setTimeout(r, 50))
window.__halo.tap('log')
```

### Accessibility DOM + stable identifiers

On dev web the app forces Flutter's semantics DOM on (normally opt-in behind the
"Enable accessibility" affordance), so the generic browser tools (`read_page` /
`find` / `computer`) see labeled nodes instead of a blank canvas. Key logging
widgets carry stable, translation-independent identifiers, surfaced as
`flt-semantics-identifier="…"`:

| Identifier | Widget |
|---|---|
| `field.call` | The "their call" input |
| `action.log` | The Log button |
| `action.wipe` | The Wipe / secondary-action button |
| `qso.row.<CALL>` | Each logged QSO's row (e.g. `qso.row.W1AW`) |

Convention: `field.<name>` inputs, `action.<name>` buttons, `qso.row.<call>` rows.
Add more with the `semanticId(id, child)` helper in
[`packages/halo_widgets/lib/src/semantic_id.dart`](packages/halo_widgets/lib/src/semantic_id.dart).

### Structured console logging

Dev builds emit stable tagged events to the console (picked up by
`read_console_messages`) and buffer them for `window.__halo.recentLog()`:

- `[qso] {uuid, op, call, band, mode}` — each logged contact.
- `[lookup] {call, phase, name, grid, entity, source}` — each callsign lookup.

Add your own with `DevLog.instance.log('tag', {…})`
([`packages/halo_core/lib/src/dev_log.dart`](packages/halo_core/lib/src/dev_log.dart));
it's a no-op in release.

### `halo-dev`

[`scripts/halo-dev.mjs`](scripts/halo-dev.mjs) runs this checkout's build and
drives it. `mise run web` and `mise run mac` are its launchers, `mise run dev
<command>` the rest (or call the script directly).

```sh
mise run web "header work"                 # web-server on a free port from 8767
mise run mac "header work" --first-op      # macOS, always sandboxed in .halo-dev-data
mise run dev status                        # what this checkout has running
mise run dev reload                        # hot reload; says whether it took
mise run dev stop                          # quits the app as well as flutter run
```

A launch needs a label (it becomes `DEV_LABEL`) and passes `HALO_GIT_SHA` and
`HALO_DEV_WORKTREE`. `--onboard N0DEV,pota` and `--first-op` set `ONBOARD_AS`
and `POLO_OPEN_FIRST_OP`; `--profile`, `--port N`, `--data DIR` (mac),
`--no-bundle`; anything after `--` goes to `flutter run` (through `mise run`,
which takes the first `--` for itself, write `-- --`). From a terminal
it runs in the foreground with flutter's own keys; from a script (or with
`--bg`) it runs in the background, waits until the build is up — or fails
loudly on a bind, compile or launch error instead of leaving an old server
answering — and takes `reload`, `restart` and `stop` through a pipe. A
background run's output is in `.halo-run/<target>/log`; `mise run dev log
--errors` shows only the lines ErrorPolicy keeps away from the operator.
`reload` and `restart` report `Reloaded …` or the rejection, because a
rejected reload keeps the old code running with nothing on screen to say so.
`stop` refuses a run in a terminal of its own, and says "stopped" only once
nothing of the run is left; it also clears what a run that ended on its own
left behind, including a macOS app from this checkout still running.

The bridge calls reach a native build (`--target mac` when several runs are
up); a web build answers them as `window.__halo` in its tab instead:

| Command | Does |
|---|---|
| `state`, `guess`, `events`, `targets` | `getState()`, `getGuess()`, `recentLog()`, `targets()` |
| `run "SEED 20"` | `runCommand()` |
| `tap action.log`, `tap "General Operation"` | `tap()` |
| `field call W1AW` | `setField()` |
| `fixture` | `resetFixture()` |
| `settings`, `settings sync` | `settings()`. Listing every setting shortens a long value to its length; naming its key shows it whole. |
| `sql "SELECT their_call, band FROM qsos LIMIT 5"` | `sql()`, printed as tab-separated rows under a header, a tab or newline in a value escaped as `\t` / `\n`. |
| `ready` | Waits up to a minute for `ready`. |
| `build` | `build()`, checked against the checkout: another worktree's build, a commit behind `HEAD`, and extension bundles rebuilt on disk since they loaded (a restart loads them) are each called out. |

A call that did not do its job exits non-zero — a `tap` with no match, a
`run` that stopped short, a `field` that set nothing, a `sql` SQLite refused, `ready`
timing out — so
a script chaining them stops at the first. A call gets 30 seconds to answer
(`run`, two minutes).

---

## Handy `mise` tasks

Defined in [`mise.toml`](mise.toml):

| Task | What it does |
|---|---|
| `mise run bundle` | Build the extension JS/TS bundles. |
| `mise run mac "<label>"` / `mise run web "<label>"` | Build extensions, then run the macOS app (sandboxed) or the web server ([`halo-dev`](#halo-dev)). |
| `mise run dev <command>` | [`halo-dev`](#halo-dev): `status`, `reload`, `stop`, `build`, `run`, `tap`, `settings`, `sql`, `sandbox --from next`, … |
| `mise run android` / `mise run run-ios` | Run on Android / iOS simulator. |
| `mise run test` | Full verification (extensions + every Dart package + app). |
| `mise run deploy-web` | Build extensions + web app and deploy to Cloudflare Pages. |
| `mise run mac-files` | Open the macOS app's sandboxed Documents folder (sqlite db, exports). |
| `mise run ops -- <cmd>` | `halo-ops` CLI. `status` (released version per edition, from tags); `release [--edition next|prod] [--dry-run] [--yes]` (bump `version.dart`, commit, tag `next-v…` on `main` or `prod-v…` on `prod`, push to trigger CI; a Next cut also renames `tester-notes.yaml`'s `upcoming` key to the new build — refusing while that file has uncommitted changes — and refuses a patch other than `.0`); `promote <next-build> [--dry-run]` (start a new Regular line: keep the current `prod` as `prod-<line>` and point `prod` at that Next build's commit, in one atomic push); `code-push [--edition next|prod] [--force] [--dry-run]` (publish a Shorebird code push of HEAD via a per-commit `code-push-<edition>-<sha>` tag; hard-blocks when native/dependency files changed since the release, or, on prod, when the public version has already been published); `prune-code-pushes [--older-than <days>] [--all] [--dry-run]` (delete old `code-push-<edition>-<sha>` trigger tags, default older than 2 months); `preview <name> [--dry-run]` (deploy a web preview of HEAD via a `web-preview-<name>` tag → `https://<name>-halo-dev.ham2k.net`); `prune-previews [--older-than <days>] [--name <n>] [--all]` (list/delete web previews — Pages + DNS + tag; needs `CLOUDFLARE_API_TOKEN`/`CLOUDFLARE_ACCOUNT_ID`). `--json` for automation. |

---

## Where things live

| Path | What |
|---|---|
| `app/` | The Flutter app. |
| `packages/` | Local Dart packages. First-party: `halo_core` (pure Dart — models, database, sync engine, peer protocol), `halo_widgets` (the widget catalog and the modules built from it), `halo_i18n` (the slang sources and generated strings — every first-party package may depend on it), `halo_extension_host` (the QuickJS bridge and extension manifests), `halo_quickjs` (the QuickJS-NG FFI plugin), `halo_audio` (the miniaudio FFI plugin: sound devices, playback and recording, desktop only), `halo_sdr_usb` (the FFI plugin for SDR receivers on USB: libairspy and libairspyhf compiled in, libusb as a library of its own, SDRplay's installed API loaded at runtime; desktop only), `halo_windows_tls` (on Windows, recovers an HTTPS connection refused for a root certificate the PC has not downloaded yet; each isolate that opens connections installs it), `halo_cli` (`halo-ext`, hooks outside the app), `halo_build_tools` (editions and version stamping). Vendored, each with a `PATCH.md` saying what it changes and why ([quirks](docs/quirks.md)): `flutter_inappwebview_macos_patched`, `flutter_inappwebview_windows_patched`, `flutter_inappwebview_linux_stub`, `universal_ble_patched`, `flutter_libserialport_patched` (no Android platform, for AGP's built-in Kotlin), and flutter-maplibre's `maplibre_patched`, `maplibre_platform_interface_patched`, `maplibre_native_patched` and `maplibre_web_patched` with the C library's binding `maplibre_native_ffi_patched` (the native map backend, EXP nativemap). |
| `app_dist/` | The private distribution layer — the store, update and telemetry services the open-source app stubs out. Absent from the public mirror by design. |
| `workers/` | Cloudflare Workers: the dev-preview proxy. |
| `extensions/` | The SDK, the tools, and the core TypeScript extensions (every other extension is a catalog bundle, some pre-loaded from `app/assets/preloaded-extensions/` — `scripts/preloaded-extensions.mjs` keeps them current). `build.mjs` bundles the core into `app/assets/extensions/`; `dev-server.mjs` (`npm run dev`) rebuilds on save and reloads one in a running app ([the dev server](docs/extensions/in-repo.md#the-dev-server)); both build from `build-config.mjs`. |
| `scripts/` | `test.sh`, `deploy-web.sh`, `apply-web-edition.sh`, `preloaded-extensions.mjs`, and the Linux arm64 cross-build (`build-linux-arm64.sh`, `aarch64-linux-gnu.cmake` — see below). |
| `docs/` | [Index](docs/README.md), [design/](docs/design/), [extensions/](docs/extensions/README.md), [quirks](docs/quirks.md), [releases](docs/releases.md). |
| `.github/workflows/`, `codemagic.yaml` | CI (GitHub Actions) and release builds (Codemagic). |

### Platform splits

A feature that exists on only some platforms is one file that exports the
implementation for the build: `foo.dart` holds
`export 'foo_web.dart' if (dart.library.io) 'foo_io.dart';` (or the
condition the other way round), and the two files are named for the platform
each is compiled into — never for what they do there. The platform a feature
does not exist on still gets its file, and that file's header says what it
does instead — nothing, an empty stream, or a throw — and why that answer is
the honest one for its callers. `serial_transport_unsupported.dart` is the one
third arm, for a platform with neither `dart:io` nor `dart:js_interop`; nothing
ships to one, and the conditional export needs a default all the same.

### Linux arm64

`flutter build linux --target-platform linux-arm64` **refuses to run on an x64
host** (`build_linux.dart:88-94`, unconditional). The refusal is in the command,
not the machinery, so `scripts/build-linux-arm64.sh` drives CMake directly and
lets Flutter's own rules do the Dart half. Run it from the
`🐧 Linux ARM64 — 🔨 full app build (manual)` Codemagic workflow; it is a CI
script and is not expected to work on a developer machine.

Three things it has to supply by hand, because Flutter will not fetch them for a
foreign target: the linux-arm64 engine artifacts (two zips), a `gen_snapshot`
that runs under `qemu-user-static`, and a Debian multiarch arm64 sysroot.

The compiler is **clang**, not `aarch64-linux-gnu-g++`, and that is not a
preference — `flutter assemble`'s `dart_build` step requires a compiler named
literally `clang` next to the `CMAKE_CXX_COMPILER` it reads from
`CMakeCache.txt`. See the header of `scripts/aarch64-linux-gnu.cmake`; it also
explains why the toolchain file uses `find_program` rather than `set`, and why
ASM needs its target spelled out separately.

It stops at a verified bundle. Packaging and publishing are the `app_dist` half
and are not wired up yet.

