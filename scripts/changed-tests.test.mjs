// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which tests changed-tests.mjs chooses, over a small repository of its own.
//
//   node --test scripts/changed-tests.test.mjs

import assert from "node:assert/strict"
import { execFileSync, spawnSync } from "node:child_process"
import { mkdirSync, mkdtempSync, rmSync, writeFileSync } from "node:fs"
import { tmpdir } from "node:os"
import { dirname, join } from "node:path"
import { after, before, test } from "node:test"
import { fileURLToPath } from "node:url"

const script = join(dirname(fileURLToPath(import.meta.url)), "changed-tests.mjs")
const english = "packages/halo_i18n/lib/i18n/en.i18n.json"
const app = "package:ham2k_logger/services"
let root

const write = (path, text) => {
  mkdirSync(dirname(join(root, path)), { recursive: true })
  writeFileSync(join(root, path), text)
}
const git = (...args) =>
  execFileSync("git", ["-C", root, "-c", "user.name=t", "-c", "user.email=t@example.com", "-c", "commit.gpgsign=false", ...args], { encoding: "utf8" })
const commit = (...paths) => {
  git("add", ...(paths.length ? paths : ["-A"]))
  git("commit", "-qm", "x", "--no-verify")
}

/// What a change to [paths] selects, sorted, with the guards and the notes
/// apart: the guards come with everything.
const select = (...paths) => {
  const run = spawnSync(process.execPath, [script, "HEAD"], { input: paths.join("\n"), encoding: "utf8", env: { ...process.env, CHANGED_TESTS_ROOT: root } })
  const all = run.stdout.split("\n").filter(Boolean).sort()
  const notes = all.filter((line) => line.startsWith("note ")).join("\n")
  return {
    status: run.status,
    stderr: run.stderr,
    notes,
    guards: all.includes("group guards"),
    lines: all.filter((line) => line !== "group guards" && !line.startsWith("note ")),
  }
}

/// Runs [body] with [path] holding [text], uncommitted.
const withEdit = (path, text, body) => {
  write(path, text)
  try {
    body()
  } finally {
    git("checkout", "-q", "--", path)
  }
}

const strings = (words) =>
  JSON.stringify(
    {
      pick: "Choose a callsign",
      save: "Save",
      count: "{n} stations worked",
      speed: "${n} (WPM)",
      ratio: "$a $b",
      off: "This is turned off, see Settings",
      ...words,
    },
    null,
    2,
  )

before(() => {
  root = mkdtempSync(join(tmpdir(), "changed-tests-"))
  git("init", "-q")
  write("app/lib/services/radio.dart", "part 'radio_parts.dart';\nclass Radio {}\n")
  write("app/lib/services/radio_parts.dart", "part of 'radio.dart';\n")
  write("app/lib/services/dial.dart", "class Dial {}\n")
  write("app/lib/services/dials.dart", "export 'dial.dart';\n")
  write("app/lib/services/spots.dart", "class Spots {}\n")
  write("app/lib/services/keys.dart", "class Keys {}\n")
  write("app/lib/services/lonely.dart", "class Lonely {}\n")
  write("app/lib/services/named.dart", "class Named {}\n")
  write("app/lib/services/services.dart", `import '${app}/radio.dart';\nimport '${app}/named.dart';\nimport 'package:halo_core/halo_core.dart';\n`)
  // The harness reaches every service, as the real one does.
  write("app/test/support/fake_radio.dart", "class FakeRadio {}\n")
  write(
    "app/test/support/harness.dart",
    `import 'fake_radio.dart';\nimport '${app}/services.dart';\nimport '${app}/radio.dart';\nconst page = 'assets/globe.html';\n`,
  )
  write("app/test/cat/radio_test.dart", `import '${app}/radio.dart';\nvoid main() {}\n`)
  write("app/test/cat/dial_knob_test.dart", `import '${app}/dials.dart';\nvoid main() {}\n`)
  write("app/test/ui/panel_test.dart", "import '../support/harness.dart';\nvoid main() { find.text('Choose a callsign'); }\n")
  write("app/test/ui/buttons_test.dart", "void main() { find.text('Save'); 'Saved for later'; }\n")
  write("app/test/ui/later_test.dart", "void main() { 'Saved for later'; 'Settings'; 'This is'; }\n")
  write("app/test/ui/count_test.dart", "void main() { find.text('12 stations worked today'); }\n")
  write("app/test/ui/grid_test.dart", "import 'package:halo_core/halo_core.dart';\nvoid main() {}\n")
  write("app/test/ui/speed_test.dart", "void main() { find.text('25 (WPM)'); }\n")
  write("app/test/ui/off_test.dart", "void main() { find.textContaining('turned off'); }\n")
  write("app/test/extension/samples_test.dart", "void main() { read('lotw.adi'); }\n")
  write("packages/halo_core/test/samples/lotw.adi", "")
  write("app/test/ui/named_view_test.dart", "import '../support/harness.dart';\nvoid main() {}\n")
  write("app/test/ui/spots_board_test.dart", "void main() {}\n")
  write("app/test/web/keys_web_test.dart", `@TestOn('browser')\nlibrary;\nimport '${app}/keys.dart';\nvoid main() {}\n`)
  write("app/assets/globe.html", "<html>")
  write("packages/halo_core/lib/halo_core.dart", "export 'src/grid.dart';\n")
  write("packages/halo_core/lib/src/grid.dart", "class Grid {}\n")
  write(english, strings())
  // Code and tests in commits of their own: together, their history would
  // tie every file to every test.
  commit("app/lib", "app/test/support", "app/assets", "packages")
  commit()
  write("app/lib/services/spots.dart", "class Spots { int n = 0; }\n")
  write("scripts/tool.mjs", "")
  write("app/test/ui/spots_board_test.dart", "void main() { }\n")
  commit()
  // A sweep: too many files at once to say which go together.
  for (let i = 0; i < 45; i++) write(`app/lib/sweep/file${i}.dart`, "")
  write("app/lib/services/spots.dart", "class Spots { int n = 1; }\n")
  write("app/test/ui/grid_test.dart", "import 'package:halo_core/halo_core.dart';\nvoid main() { }\n")
  commit()
})
after(() => rmSync(root, { recursive: true, force: true }))

test("a changed app file brings the tests that import it, not every test the harness could reach it from", () => {
  assert.deepEqual(select("app/lib/services/radio.dart").lines, ["file app/test/cat/radio_test.dart"])
})

test("a part, or a file another one exports, is known by the file the tests do import", () => {
  assert.deepEqual(select("app/lib/services/radio_parts.dart").lines, ["file app/test/cat/radio_test.dart"])
  assert.deepEqual(select("app/lib/services/dial.dart").lines, ["file app/test/cat/dial_knob_test.dart"])
})

test("a changed test runs, and a changed support file brings every test that uses it, at any distance", () => {
  const harnessed = ["file app/test/ui/named_view_test.dart", "file app/test/ui/panel_test.dart"]
  assert.deepEqual(select("app/test/ui/grid_test.dart").lines, ["file app/test/ui/grid_test.dart"])
  assert.deepEqual(select("app/test/support/harness.dart").lines, harnessed)
  assert.deepEqual(select("app/test/support/fake_radio.dart").lines, harnessed)
})

test("a test that changed with a file before comes with it again, unless everything changed together", () => {
  // Neither names the other, and the sweep changed grid_test with it too.
  assert.deepEqual(select("app/lib/services/spots.dart").lines, ["file app/test/ui/spots_board_test.dart"])
})

test("a build script selects nothing, though tests changed with it: test.sh must be able to say it can't scope one", () => {
  const run = select("scripts/tool.mjs")
  assert.deepEqual([run.lines, run.guards], [[], false])
})

test("a package file brings its package, not every app test that imports the package", () => {
  assert.deepEqual(select("packages/halo_core/lib/src/grid.dart").lines, ["group core"])
})

test("a package's own test, changed, does not bring the packages and app tests that depend on it", () => {
  assert.deepEqual(select("packages/halo_audio/lib/halo_audio.dart").lines, ["group audio", "group cat"])
  assert.deepEqual(select("packages/halo_audio/test/modem_test.dart").lines, ["group audio"])
  assert.deepEqual(select("extensions/tools/h2kext.test.ts").lines, ["group extensions"])
})

test("an asset brings the tests that name it, through a support file too", () => {
  assert.deepEqual(select("app/assets/globe.html").lines, ["file app/test/ui/named_view_test.dart", "file app/test/ui/panel_test.dart"])
})

test("a reworded English string brings the tests that look for the old words, not the whole app", () => {
  withEdit(english, strings({ pick: "Pick a callsign" }), () => assert.deepEqual(select(english).lines, ["file app/test/ui/panel_test.dart", "group i18n"]))
  // The values are filled in by the time a test sees it.
  withEdit(english, strings({ count: "{n} stations logged" }), () =>
    assert.deepEqual(select(english).lines, ["file app/test/ui/count_test.dart", "group i18n"]),
  )
})

test("a reworded English string is known by the values a test filled in, or by a phrase out of it", () => {
  withEdit(english, strings({ speed: "${n} words a minute" }), () =>
    assert.deepEqual(select(english).lines, ["file app/test/ui/speed_test.dart", "group i18n"]),
  )
  // One word of it, or a few letters, is no phrase: later_test has both.
  withEdit(english, strings({ off: "Off" }), () => assert.deepEqual(select(english).lines, ["file app/test/ui/off_test.dart", "group i18n"]))
  // Nothing but values and a sign: as a pattern it is any string at all.
  withEdit(english, strings({ ratio: "$a$b" }), () => assert.deepEqual(select(english).lines, ["group i18n"]))
})

test("a short English string is looked for whole, since inside other words it would be everywhere", () => {
  withEdit(english, strings({ save: "Store" }), () => assert.deepEqual(select(english).lines, ["file app/test/ui/buttons_test.dart", "group i18n"]))
})

test("a sample a package's tests read brings the app tests that read it too", () => {
  assert.deepEqual(select("packages/halo_core/test/samples/lotw.adi").lines, ["file app/test/extension/samples_test.dart", "group core"])
})

test("a file no test imports brings the test named after it, but only then", () => {
  assert.deepEqual(select("app/lib/services/named.dart").lines, ["file app/test/ui/named_view_test.dart"])
  assert.deepEqual(select("app/lib/services/spots.dart", "app/lib/services/radio.dart").stderr.match(/by names/), null)
})

test("changed code gets the guards even when no test is found for it, and is named", () => {
  // An empty selection reads as "docs only", which passes without running anything.
  const run = select("app/lib/services/lonely.dart", "app/lib/services/radio.dart")
  assert.equal(run.guards, true)
  assert.equal(run.notes, "note No test found for: app/lib/services/lonely.dart")
  assert.equal(select("app/lib/services/lonely.dart").guards, true)
  assert.equal(select("app/lib/services/radio.dart").notes, "")
})

test("a browser-only test is named rather than chosen, since alone it fails the ordinary runner", () => {
  const run = select("app/lib/services/keys.dart")
  assert.deepEqual(run.lines, [])
  assert.match(run.notes, /Not run, being for the browser .*keys_web_test/)
})

test("the pre-loaded extensions bring the packages that load them, and the docs the tests that read them", () => {
  assert.deepEqual(select("app/assets/preloaded-extensions/pota.h2kext").lines, ["group cli", "group extension", "group extension-host"])
  assert.deepEqual(select("docs/extensions/manifest.md").lines, ["group extensions"])
  assert.equal(select("docs/design/time.md").guards, true)
  const readme = select("README.md")
  assert.deepEqual([readme.lines, readme.guards], [[], false])
})

test("a dependency change runs the whole app: no group or file of it beside, but the packages still", () => {
  const run = select("app/pubspec.lock", "app/lib/services/radio.dart", "extensions/core/pota/src/index.ts")
  assert.deepEqual([run.lines, run.guards], [["group app", "group dist", "group extension-host", "group extensions"], false])
  assert.deepEqual(select("app/test/flutter_test_config.dart").lines, ["group app"])
  // core holds the test that watches the extensions' lockfile.
  assert.ok(select("extensions/package-lock.json").lines.includes("group core"))
})

test("a package with no rule is refused, never read as nothing to test", () => {
  const run = select("packages/halo_new/lib/halo_new.dart")
  assert.equal(run.status, 2)
  assert.match(run.stderr, /no mapping for 'packages\/halo_new/)
})
