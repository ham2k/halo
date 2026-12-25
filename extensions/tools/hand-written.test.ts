// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// A folder of two files written by hand, a `manifest.json` and an `index.js`
// with nothing installed beside them (docs/extensions/plain-scripts.md). The
// desktop app runs one from a linked folder; these hold that the tools take
// the very same folder, so an author with Node is not asked to turn it into a
// project first: the SDK comes with the tools, and the bundle that ships
// declares the libraries that SDK takes from the app, which the author never
// chose and cannot be asked to list.

import assert from "node:assert/strict"
import { spawnSync } from "node:child_process"
import { build, context } from "esbuild"
import { mkdir, mkdtemp, readdir, readFile, writeFile } from "node:fs/promises"
import { tmpdir } from "node:os"
import { join } from "node:path"
import { test } from "node:test"

// @ts-ignore — deliberately plain JS, like the tools it sits beside.
import { buildExtension, carriedSdkFor } from "./h2kext-build.mjs"
// @ts-ignore
import { createDevServer } from "./h2kext-dev.mjs"
// @ts-ignore
import { readManifestFromBundle } from "./h2kext-publish.mjs"
// @ts-ignore
import { findSharedModuleReferences, isPlainScript, pack, PackError, readBundleDirectory, SCAFFOLD_SHARED_DEPENDENCIES } from "./h2kext.mjs"

const PAGE = join(import.meta.dirname, "../../docs/extensions/plain-scripts.md")

/// The two files as the page prints them, so the example an author copies is
/// the one these build.
async function pageExample() {
  const page = await readFile(PAGE, "utf8")
  const block = (language: string) => {
    const found = new RegExp("```" + language + "\\n([\\s\\S]*?)\\n```").exec(page)
    assert.ok(found, `plain-scripts.md has no ${language} example`)
    return found[1]
  }
  return { manifest: JSON.parse(block("json")), script: block("js") }
}

async function folder({ manifest, script }: { manifest: Record<string, unknown>; script: string }) {
  const dir = await mkdtemp(join(tmpdir(), "h2kext-by-hand-"))
  await writeFile(join(dir, "manifest.json"), JSON.stringify(manifest, null, 2))
  await writeFile(join(dir, "index.js"), script)
  return dir
}

test("the page's two files build with the SDK the tools bring, into a bundle the packer takes", async () => {
  const example = await pageExample()
  const dir = await folder(example)

  const { outDir, manifest, sdk } = await buildExtension(build, { dir, logLevel: "silent" })

  const built = await readFile(join(outDir, "index.js"), "utf8")
  assert.ok(!isPlainScript(built), "what was built still starts with an import, which the app's engine stops at")
  assert.equal(sdk, carriedSdkFor(dir).version)

  // The trap: the SDK takes libraries from the app, and a bundle that uses
  // one it does not declare is refused by the packer and by the catalog. The
  // author wrote none of those imports, so the build declares them.
  const taken = findSharedModuleReferences(built)
  assert.ok(taken.length > 0, "the SDK was not built in")
  for (const pkg of taken) assert.equal(manifest.sharedDependencies[pkg], SCAFFOLD_SHARED_DEPENDENCIES[pkg], pkg)
  assert.deepEqual((await readBundleDirectory(outDir)).manifest, manifest)

  // The author's file is theirs: what ships is written beside the bundle.
  assert.deepEqual(JSON.parse(await readFile(join(dir, "manifest.json"), "utf8")), example.manifest)
})

test("a range the author declared stands, and a library they import themselves is still theirs to declare", async () => {
  const example = await pageExample()
  const declared = await folder({ ...example, manifest: { ...example.manifest, sharedDependencies: { i18next: "^23.4.0" } } })
  const { manifest } = await buildExtension(build, { dir: declared, logLevel: "silent" })
  assert.equal(manifest.sharedDependencies.i18next, "^23.4.0")

  // The mutation this guards: waiving the declaration by PACKAGE rather than
  // by who imports it. The SDK reaches this library too, and that must not
  // let the author's own use of it through undeclared.
  const own = await folder({ ...example, script: `import { parseCallsign } from "@ham2k/lib-callsigns"\n${example.script}\nparseCallsign("W7ABC")\n` })
  await assert.rejects(
    buildExtension(build, { dir: own, logLevel: "silent" }),
    /'@ham2k\/lib-callsigns' is provided by the Ham2K extension host, but this bundle does not declare it/,
  )
})

test("an SDK that reached node_modules with the tools is not the folder's own, and one its package.json names is", async () => {
  // The trap: the tools depend on the SDK, so `npm install -D
  // @ham2k/extension-tools` beside two hand-written files hoists one into
  // their node_modules. Read as the author's choice, it switches off the
  // declarations the build makes for it, and the same two files stop building.
  const example = await pageExample()
  const dir = await folder(example)
  await mkdir(join(dir, "node_modules/@ham2k/extension-sdk"), { recursive: true })
  await writeFile(
    join(dir, "node_modules/@ham2k/extension-sdk/package.json"),
    JSON.stringify({ name: "@ham2k/extension-sdk", version: "0.0.1", main: "index.js" }),
  )
  await writeFile(join(dir, "node_modules/@ham2k/extension-sdk/index.js"), 'throw new Error("HOISTED")\n')
  await writeFile(join(dir, "package.json"), JSON.stringify({ devDependencies: { "@ham2k/extension-tools": "^1.0.0" } }))

  const { outDir, sdk, manifest } = await buildExtension(build, { dir, logLevel: "silent" })
  assert.equal(sdk, carriedSdkFor(dir).version)
  assert.ok(!(await readFile(join(outDir, "index.js"), "utf8")).includes("HOISTED"))
  assert.ok(Object.keys(manifest.sharedDependencies).length > 0)

  await writeFile(join(dir, "package.json"), JSON.stringify({ dependencies: { "@ham2k/extension-sdk": "^0.0.1" } }))
  assert.equal(carriedSdkFor(dir), null)
})

test("packaged as it was written, a hand-written index.js is refused, since the app would refuse it", async () => {
  const dir = await folder(await pageExample())
  await assert.rejects(pack(dir, { outPath: join(dir, "out.h2kext") }), (e: Error) => e instanceof PackError && /still has its import lines/.test(e.message))
})

test("isPlainScript tells an import declaration from everything a built bundle starts with", () => {
  for (const source of [
    'import { a } from "x"',
    '// a comment\n/* and another */\nimport manifest from "./manifest.json"',
    'import"x"',
    'import * as sdk from "x"',
  ]) {
    assert.equal(isPlainScript(source), true, source)
  }
  // The expressions that start with the same word run in a script as they are.
  for (const source of ['"use strict";\n(() => {})()', 'import("x").then(() => {})', "import.meta.url", "importScripts()", 'const a = 1\nimport b from "x"']) {
    assert.equal(isPlainScript(source), false, source)
  }

  // A built bundle: a banner, code, and the row of license comments a build
  // leaves at its end. Read by one pattern that may split the row many ways,
  // each comment doubles the time to find that none fits, and the packer,
  // which asks this of every bundle, stops answering.
  const built = `/* banner */\n"use strict";(() => {})();\n${"/*! license */\n".repeat(5000)}`
  const started = performance.now()
  assert.equal(isPlainScript(built), false)
  assert.equal(isPlainScript(`${"/* header */\n".repeat(5000)}import { a } from "x"`), true)
  assert.ok(performance.now() - started < 1000, "reading a bundle's comments took time that grows with how many it has")
})

test("h2kext-pack builds a hand-written folder before packaging it, with its assets, and leaves the folder alone", async () => {
  const dir = await folder(await pageExample())
  await mkdir(join(dir, "assets"))
  await writeFile(join(dir, "assets/note.txt"), "73")
  const out = join(await mkdtemp(join(tmpdir(), "h2kext-by-hand-out-")), "hello.h2kext")

  // The condition is this repository's: its SDK is a checkout, whose build
  // may not be there, where an install of the tools has the published one.
  const run = spawnSync(process.execPath, ["--conditions=ham2k-source", join(import.meta.dirname, "h2kext-pack.mjs"), dir, "-o", out], { encoding: "utf8" })
  assert.equal(run.status, 0, run.stderr)
  assert.match(run.stdout, /built from index\.js as written, with @ham2k\/extension-sdk \d/)

  const bundle = await readFile(out)
  assert.deepEqual(Object.keys(readManifestFromBundle(bundle).sharedDependencies).sort(), Object.keys(SCAFFOLD_SHARED_DEPENDENCIES).sort())
  assert.ok(bundle.includes("assets/note.txt"), "the folder's assets did not reach the bundle")
  assert.deepEqual((await readdir(dir)).sort(), ["assets", "index.js", "manifest.json"])
})

test("h2kext-pack says what does not build, and packages nothing", async () => {
  const example = await pageExample()
  const dir = await folder({ ...example, script: `import { nothing } from "./helper.js"\n${example.script}` })
  const out = join(dir, "never.h2kext")

  const run = spawnSync(process.execPath, ["--conditions=ham2k-source", join(import.meta.dirname, "h2kext-pack.mjs"), dir, "-o", out], { encoding: "utf8" })
  assert.equal(run.status, 1)
  assert.match(run.stderr, /does not build:[\s\S]*Could not resolve "\.\/helper\.js"/)
  assert.ok(!(await readdir(dir)).includes("never.h2kext"))
})

test("h2kext-dev serves a hand-written folder from its index.js, with nothing installed", async () => {
  const dir = await folder(await pageExample())
  const lines: string[] = []
  const dev = await createDevServer({
    dir,
    esbuild: { context },
    host: "127.0.0.1",
    port: 0,
    log: (line: string) => lines.push(line),
    warn: (line: string) => lines.push(line),
  })
  try {
    assert.equal(dev.buildError, null, lines.join("\n"))
    const served = await (await fetch(`${dev.url}/${dev.key}.js`)).text()
    assert.ok(!isPlainScript(served))
    assert.ok(served.includes("# Hello"), "the page's panel is not in what was served")
    assert.ok(findSharedModuleReferences(served).length > 0, "the SDK was not built in")
    assert.ok(
      lines.some((line) => /no @ham2k\/extension-sdk installed/.test(line)),
      "the author is not told which SDK they are building with",
    )
  } finally {
    await dev.close()
  }
})
