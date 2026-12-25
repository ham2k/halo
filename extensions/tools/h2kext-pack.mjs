#!/usr/bin/env node
// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// Packages an extension into a `.h2kext` a user can install
// (HALO-422, docs/extensions/packaging.md).
//
//   node tools/h2kext-pack.mjs <directory> [-o out.h2kext]
//
// The directory holds a built `index.js`, a `manifest.json`, and optionally an
// `assets/` folder. The packer itself compiles nothing — see h2kext.mjs. The
// one build this command runs is of an `index.js` written by hand, which has
// no build of its own to run first (docs/extensions/plain-scripts.md).

import { cp, mkdtemp, readFile, rm } from "node:fs/promises"
import { tmpdir } from "node:os"
import { join, resolve } from "node:path"

import { BuildError, buildExtension } from "./h2kext-build.mjs"
import { loadEsbuild } from "./h2kext-dev.mjs"
import { ASSETS_PREFIX, BUNDLE_ENTRY, pack, PackError, H2KEXT_API_VERSION, RESERVED_PREFIX, isPlainScript, settingsReviewReasons } from "./h2kext.mjs"

const args = process.argv.slice(2)

if (args.length === 0 || args.includes("--help") || args.includes("-h")) {
  console.log(`Package an extension directory into a .h2kext bundle.

  h2kext-pack <directory> [-o <out.h2kext>] [--force-name]

The directory must contain:
  manifest.json   key, name, version, description, category, api (${H2KEXT_API_VERSION})
  index.js        your extension, built
  assets/         optional

An index.js written by hand, which still has its import lines, is built first:
the bundle carries it with the SDK inside.

The key is '<yourcallsign>-<name>' — e.g. ki2d-my-clock. The callsign is a
namespace you already have, globally unique, so two authors who never met
cannot collide.

  --force-name    waive the naming convention (Ham2K's own builds, which
                  ship bare keys and the reserved '${RESERVED_PREFIX}-' prefix)

Defaults to <key>-<version>.h2kext in the working directory.`)
  process.exit(args.length === 0 ? 1 : 0)
}

// Walked by index rather than matched by value: `args.indexOf(a)` finds the
// FIRST occurrence, so `-o foo foo` mistook the output path for the directory.
const forceName = args.includes("--force-name")
let dir
let outPath
for (let i = 0; i < args.length; i++) {
  if (args[i] === "-o") {
    outPath = args[++i]
  } else if (!args[i].startsWith("-") && dir === undefined) {
    dir = args[i]
  }
}

if (!dir) {
  console.error("h2kext-pack: name the directory to package")
  process.exit(1)
}

/// Where the bundle is packaged from: [dir], or a scratch directory holding
/// its build when its `index.js` is the author's own file.
async function builtFrom(dir) {
  const source = await readFile(join(dir, BUNDLE_ENTRY), "utf8").catch(() => null)
  if (source === null || !isPlainScript(source)) return { from: dir, scratch: null, sdk: null }
  const scratch = await mkdtemp(join(tmpdir(), "h2kext-pack-"))
  try {
    const esbuild = await loadEsbuild(dir)
    // Silent, because the failure is printed below, once.
    const { sdk } = await buildExtension(esbuild.build, { dir: resolve(dir), entry: BUNDLE_ENTRY, outDir: scratch, logLevel: "silent" })
    await cp(join(dir, ASSETS_PREFIX), join(scratch, ASSETS_PREFIX), { recursive: true }).catch((e) => {
      if (e.code !== "ENOENT") throw e
    })
    return { from: scratch, scratch, sdk }
  } catch (e) {
    await rm(scratch, { recursive: true, force: true })
    throw e
  }
}

let code = 0
let scratch = null
try {
  const built = await builtFrom(dir)
  scratch = built.scratch
  const result = await pack(built.from, { outPath, forceName })
  const assets = result.files.length - 2
  console.log(`${result.outPath}`)
  console.log(`  ${result.manifest.key} ${result.manifest.version} — ${result.manifest.name}`)
  if (scratch) console.log(`  built from ${BUNDLE_ENTRY} as written${built.sdk ? `, with @ham2k/extension-sdk ${built.sdk}` : ""}`)
  console.log(`  ${assets} asset${assets === 1 ? "" : "s"}`)
  if (result.manifest.domains?.length) {
    // Named on the way out, because this is the one part of the manifest the
    // person installing it will be asked to approve.
    console.log(`  may reach: ${result.manifest.domains.join(", ")}`)
  }
  if (result.manifest.webSockets?.length) {
    console.log(`  may hold connections to: ${result.manifest.webSockets.join(", ")}`)
  }
  if (result.manifest.protocols && Object.keys(result.manifest.protocols).length) {
    console.log(
      `  may use protocols: ${Object.entries(result.manifest.protocols)
        .map(([name, directions]) => `${name} (${directions.join(", ")})`)
        .join(", ")}`,
    )
  }
  // Not a refusal: placements beyond the usual are allowed, once an admin has
  // looked. Said now so a publish that waits in the queue is no surprise.
  for (const reason of settingsReviewReasons(result.manifest)) {
    console.log(`  held for review on the catalog: ${reason}`)
  }
} catch (e) {
  // esbuild's own failure carries `errors`, and its message lists them.
  if (e instanceof PackError) console.error(`h2kext-pack: ${dir} is not ready to package:\n${e.message}`)
  else if (e instanceof BuildError || Array.isArray(e?.errors)) console.error(`h2kext-pack: ${dir} does not build:\n${e.message}`)
  else throw e
  code = 1
} finally {
  if (scratch) await rm(scratch, { recursive: true, force: true })
}
process.exit(code)
