#!/usr/bin/env node
// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which tests a set of changed files calls for: the choice behind
// `scripts/test.sh --changed` (DEVELOPMENT.md, "Tests & checks").
//
//   git diff --name-only --no-renames <base> | node scripts/changed-tests.mjs <base>
//
// Prints one selection per line, `group <name>` for a whole test.sh group or
// `file <path>` for one test file, and `note <text>` for what the reader should
// know was left out. Says on stderr what chose the files. Exits 2 on a package
// it has no rule for.
//
// It is a guess, made of three cheap signals, and the full gate is what covers
// the rest. Following imports all the way is no use here: most of app/lib is
// one import cycle, so nearly every change reaches nearly every test.
//
//   imports   tests that import a changed file themselves
//   history   tests that changed in the same commits as a changed file
//   mentions  tests that name a changed asset, or a string whose English changed
//   names     for an app file none of those knows, tests named after it
//
// The app imports a package through its library file, so for a change in one
// only history says which app tests go with it.

import { execFileSync } from "node:child_process"
import { existsSync, readFileSync } from "node:fs"
import { basename, dirname, join, posix } from "node:path"
import { fileURLToPath } from "node:url"

const root = process.env.CHANGED_TESTS_ROOT ?? join(dirname(fileURLToPath(import.meta.url)), "..")
const base = process.argv[2]
if (!base) {
  console.error("usage: git diff --name-only --no-renames <base> | changed-tests.mjs <base>")
  process.exit(2)
}
const changed = readFileSync(0, "utf8").split("\n").filter(Boolean)

const git = (...args) => execFileSync("git", ["-C", root, ...args], { encoding: "utf8", maxBuffer: 1 << 28, stdio: ["ignore", "pipe", "inherit"] })

/// How far back a shared commit still counts, and how many files make a commit
/// a sweep that says nothing about which tests go with which code.
const HISTORY_COMMITS = 500
const SWEEP_FILES = 40

const isTest = (path) => path.endsWith("_test.dart")
const inTests = (path) => /(^|\/)test\//.test(path)
const isCode = (path) => /^(app|app_dist|packages|extensions)\//.test(path) && !path.endsWith(".md")

const groups = new Set()
const files = new Map() // test file -> the signals that chose it
const matched = new Set() // changed paths that chose something

// --- By path -------------------------------------------------------------------

/// The groups a changed path always calls for, first match wins. The first
/// group is the path's own tests, the rest are who depends on it.
const byPath = [
  [/^docs\/extensions\//, ["extensions"]],
  [/^docs\/design\//, ["guards"]],
  [/^docs\/|^\.agents\/|^\.claude\/|\.md$/, []],
  // A lockfile bump is what core's generated-table stamp test watches.
  [/^extensions\/package(-lock)?\.json$/, ["extensions", "extension-host", "extension", "core"]],
  [/^extensions\//, ["extensions", "extension-host", "extension"]],
  [/^packages\/halo_core\//, ["core"]],
  [/^packages\/halo_build_tools\//, ["build-tools"]],
  [/^packages\/halo_mcp\//, ["mcp", "extension"]],
  [/^packages\/halo_extension_host\//, ["extension-host"]],
  [/^packages\/halo_quickjs\//, ["quickjs"]],
  [/^packages\/halo_audio\//, ["audio", "cat"]],
  [/^packages\/halo_sdr_usb\//, ["sdr-usb", "cat"]],
  [/^packages\/halo_tls_psk\//, ["tls-psk", "cat"]],
  // Its other consumer is the app's entrypoint, which `errors` boots.
  [/^packages\/halo_windows_tls\//, ["windows-tls", "extension-host", "errors"]],
  [/^packages\/halo_widgets\//, ["widgets"]],
  [/^packages\/halo_i18n\//, ["i18n"]],
  [/^packages\/halo_cli\//, ["cli"]],
  // Vendored copies: what is tested is that the app resolves to them, and that
  // their patches are still in the source. Nothing compiles them.
  [/^packages\/(flutter_inappwebview_\w+|flutter_libserialport_patched)\//, ["platform"]],
  [/^app_dist\//, ["dist"]],
  // `dist` holds the test that app/ and app_dist/ override the same packages.
  [/^app\/pubspec\.(yaml|lock)$/, ["dist", "app"]],
  [/^app\/test\/[^/]+$/, ["app"]],
  [/^app\/assets\/preloaded-extensions\//, ["extension-host", "cli", "extension"]],
]

for (const path of changed) {
  const rule = byPath.find(([pattern]) => pattern.test(path))
  if (rule) {
    // What depends on a package does not depend on its tests.
    const own = /^packages\/\w+\/test\/|\.test\.ts$/.test(path)
    for (const group of own ? rule[1].slice(0, 1) : rule[1]) groups.add(group)
    matched.add(path)
  } else if (path.startsWith("packages/")) {
    // Falling through would read as "nothing to test".
    console.error(`❌ --changed has no mapping for '${path}' — add one to scripts/changed-tests.mjs, or name groups explicitly.`)
    process.exit(2)
  }
}

// --- The first-party Dart files, and who imports whom ----------------------------

const dartFiles = git("ls-files", "--cached", "--others", "--exclude-standard", "--", "app/lib", "app/test", "packages/halo_*", "app_dist")
  .split("\n")
  .filter((path) => path.endsWith(".dart") && existsSync(join(root, path)))
const source = new Map(dartFiles.map((path) => [path, readFileSync(join(root, path), "utf8")]))
const tests = dartFiles.filter((path) => isTest(path) && inTests(path))
const packageDirs = { ham2k_logger: "app" }
for (const path of dartFiles) {
  const match = /^packages\/(halo_\w+)\//.exec(path)
  if (match) packageDirs[match[1]] = `packages/${match[1]}`
}

const importers = new Map() // file -> [{ from, kind }]
for (const [path, text] of source) {
  for (const [, kind, rest] of text.matchAll(/^(import|export|part)\s+(?!of\b)([^;]+);/gm)) {
    for (const [, uri] of rest.matchAll(/['"]([^'"]+\.dart)['"]/g)) {
      const match = /^package:([^/]+)\/(.+)$/.exec(uri)
      const target = match ? packageDirs[match[1]] && `${packageDirs[match[1]]}/lib/${match[2]}` : posix.join(posix.dirname(path), uri)
      if (!target || !source.has(target)) continue
      if (!importers.has(target)) importers.set(target, [])
      importers.get(target).push({ from: path, kind })
    }
  }
}

const choose = (test, signal, ...because) => {
  if (!files.has(test)) files.set(test, new Set())
  files.get(test).add(signal)
  for (const path of because) matched.add(path)
}

/// A package's own library file, which nearly all of the app imports.
const isPackageLibrary = (path) => /^packages\/(\w+)\/lib\/\1\.dart$/.test(path)

/// The tests that import [path] themselves. A file it is a `part` of, or one
/// in the app that re-exports it, stands for it; a package's library does not,
/// since it would stand for the whole package.
function testsImporting(path, { throughSupport = false } = {}) {
  const found = new Set()
  const seen = new Set()
  const queue = [path]
  while (queue.length) {
    const at = queue.pop()
    if (seen.has(at) || isPackageLibrary(at)) continue
    seen.add(at)
    for (const { from, kind } of importers.get(at) ?? []) {
      if (isTest(from) && inTests(from)) found.add(from)
      else if (kind !== "import" || (throughSupport && inTests(from))) queue.push(from)
    }
  }
  return found
}

const changedDart = changed.filter((path) => source.has(path) && !path.endsWith(".g.dart"))
for (const path of changedDart) {
  if (isTest(path) && inTests(path)) choose(path, "changed", path)
  else for (const test of testsImporting(path, { throughSupport: inTests(path) })) choose(test, "imports", path)
}

// --- History ----------------------------------------------------------------------

// Code only: the strings, the docs and the notes change with everything, and
// what scripts/ changes with says nothing about it.
const changedSource = new Set(
  changed.filter(
    (path) => isCode(path) && !isTest(path) && /\.(dart|ts|mjs|js|c|cc|cpp|h|swift|kt|java)$/.test(path) && !path.startsWith("packages/halo_i18n/"),
  ),
)
for (const commit of git("log", `-${HISTORY_COMMITS}`, "--no-renames", "--name-only", "--format=%x00", base).split("\0")) {
  const paths = commit.split("\n").filter(Boolean)
  const code = paths.filter((path) => !isTest(path))
  const shared = code.filter((path) => changedSource.has(path))
  if (code.length > SWEEP_FILES || !shared.length) continue
  for (const path of paths) if (isTest(path) && source.has(path)) choose(path, "history", ...shared)
}

// --- Mentions of what is not Dart ---------------------------------------------------

/// The tests whose text [matches], or whose support files' text does.
function testsWhere(matches) {
  const found = new Set()
  for (const [path, body] of source) {
    if (!inTests(path) || !matches(body, path)) continue
    if (isTest(path)) found.add(path)
    else for (const test of testsImporting(path, { throughSupport: true })) found.add(test)
  }
  return found
}

// Of a package's files, only what its tests read: an app test may read it too.
for (const path of changed) {
  if (!(path.startsWith("app/") || inTests(path)) || path.endsWith(".dart")) continue
  const name = path.startsWith("app/assets/preloaded-extensions/") ? "preloaded-extensions" : basename(path)
  for (const test of testsWhere((body) => body.includes(name))) choose(test, "mentions", path)
}

const english = "packages/halo_i18n/lib/i18n/en.i18n.json"
if (changed.includes(english)) {
  const quoted = new Map() // a string some test or support file quotes -> those files
  for (const [path, body] of source) {
    if (!inTests(path)) continue
    for (const match of body.matchAll(/'((?:[^'\\\n]|\\.)+)'|"((?:[^"\\\n]|\\.)+)"/g)) {
      const text = (match[1] ?? match[2]).replace(/\\(.)/g, "$1")
      if (!quoted.has(text)) quoted.set(text, new Set())
      quoted.get(text).add(path)
    }
  }
  const quoting = new Set()
  for (const [, json] of git("diff", "-U0", base, "--", english).matchAll(/^-\s+"[^"]+":\s+"(.+)",?$/gm)) {
    const old = JSON.parse(`"${json}"`)
    // Around the values, which a test has filled in.
    const parts = old.split(/\$?\{[^}]*\}|\$\w+/)
    const whole = new RegExp(`^${parts.map((part) => part.replace(/[\\^$.*+?()[\]{}|/]/g, "\\$&")).join(".{1,24}")}$`, "s")
    // With no word around them, that would be any string at all.
    const tellsApart = parts.length === 1 || /\p{L}{2}/u.test(old.replace(/\$?\{[^}]*\}|\$\w+/g, " "))
    const long = parts.map((part) => part.trim()).filter((part) => part.length >= 8)
    for (const [text, paths] of quoted) {
      const isWhole = tellsApart && whole.test(text)
      const isPhrase = text.length >= 8 && text.trim().includes(" ") && old.includes(text)
      if (isWhole || isPhrase || long.some((part) => text.includes(part))) for (const path of paths) quoting.add(path)
    }
  }
  for (const test of testsWhere((_, path) => quoting.has(path))) choose(test, "mentions", english)
}

// --- Tests named after a file nothing above knows --------------------------------------

for (const path of changedDart) {
  if (matched.has(path) || !path.startsWith("app/lib/")) continue
  const name = basename(path, ".dart")
  for (const test of tests) if (test.startsWith("app/") && basename(test).startsWith(`${name}_`)) choose(test, "names", path)
}

// --- The verdict ------------------------------------------------------------------

// Changed code always gets the guards, whatever tests it has: a broken
// convention is what a run without them would miss, and they cost seconds.
if (groups.size || files.size || changed.some(isCode)) groups.add("guards")

const wholeApp = groups.has("app")
/// The package groups, which are not part of `app`, and the tests each covers.
const groupDirs = {
  extensions: "extensions/",
  core: "packages/halo_core/",
  "build-tools": "packages/halo_build_tools/",
  mcp: "packages/halo_mcp/",
  "extension-host": "packages/halo_extension_host/",
  quickjs: "packages/halo_quickjs/",
  audio: "packages/halo_audio/",
  "sdr-usb": "packages/halo_sdr_usb/",
  "tls-psk": "packages/halo_tls_psk/",
  "windows-tls": "packages/halo_windows_tls/",
  widgets: "packages/halo_widgets/",
  i18n: "packages/halo_i18n/",
  cli: "packages/halo_cli/",
  dist: "app_dist/",
  app: "app/test/",
}
const covered = (path) => [...groups].some((group) => path.startsWith(groupDirs[group] ?? `app/test/${group}/`))
const signals = {}
const browserOnly = []
for (const [path, why] of [...files].sort()) {
  if (covered(path)) continue
  // On its own, one of these fails the ordinary runner: "No tests ran".
  if (/^@TestOn\('browser'\)/m.test(source.get(path))) {
    browserOnly.push(path)
    continue
  }
  for (const signal of why) signals[signal] = (signals[signal] ?? 0) + 1
  console.log(`file ${path}`)
}
for (const group of [...groups].sort()) if (!wholeApp || groupDirs[group]) console.log(`group ${group}`)

const note = (what, paths) => console.log(`note ${what}: ${paths.slice(0, 5).join(", ")}${paths.length > 5 ? ` and ${paths.length - 5} more` : ""}`)
if (Object.keys(signals).length) {
  const counts = Object.entries(signals).map(([signal, count]) => `${count} by ${signal}`)
  console.error(`Test files chosen (one can count twice): ${counts.join(", ")}`)
}
if (browserOnly.length) note("Not run, being for the browser (scripts/test.sh --browser)", browserOnly)
// A test file still there has chosen itself, so one here is deleted.
const unmatched = changed.filter((path) => isCode(path) && !matched.has(path) && !isTest(path) && !path.endsWith(".g.dart"))
if (unmatched.length && !wholeApp) note("No test found for", unmatched)
