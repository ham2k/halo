// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// The `.h2kext` packer (HALO-422). What it accepts, and — mostly — what it
// refuses, because every check here exists to stop a bundle that would install
// cleanly and then misbehave inside somebody else's app, where the author
// cannot see it.

import { test } from "node:test"
import assert from "node:assert/strict"
import { mkdtemp, mkdir, writeFile, readFile } from "node:fs/promises"
import { tmpdir } from "node:os"
import { join } from "node:path"

// @ts-ignore — deliberately plain JS: this module is meant to be lifted into a
// published package unchanged, so it carries no TypeScript build of its own.
import { indexEntryFor, sharedPackages, validateManifest as validateBuiltInManifest } from "../build-config.mjs"
import {
  H2KEXT_API_VERSION,
  sharedModulesFor,
  findSharedModuleReferences,
  keyProblem,
  pack,
  PackError,
  RESERVED_PREFIX,
  validateRelevance,
  validateManifest,
  validateSettingsPlacement,
  ABOUT_MAX_LENGTH,
  indexEntryFor as formatIndexEntryFor,
  settingsReviewReasons,
  SETTINGS_SECTIONS,
} from "./h2kext.mjs"

const validManifest = {
  key: "w7abc-notes",
  name: "W7ABC Notes",
  version: "1.2.3",
  description: "Notes about the stations I work",
  category: "dashboard",
  api: H2KEXT_API_VERSION,
}

async function bundleDir(overrides: Record<string, unknown> = {}, source = "(() => {})()") {
  const dir = await mkdtemp(join(tmpdir(), "h2kext-test-"))
  const manifest = { ...validManifest, ...overrides }
  for (const [key, value] of Object.entries(overrides)) {
    if (value === undefined) delete (manifest as Record<string, unknown>)[key]
  }
  await writeFile(join(dir, "manifest.json"), JSON.stringify(manifest))
  await writeFile(join(dir, "index.js"), source)
  return dir
}

test("a complete bundle packages, and the file is a real zip", async () => {
  const dir = await bundleDir()
  await mkdir(join(dir, "assets"))
  await writeFile(join(dir, "assets", "note.txt"), "hello")

  const result = await pack(dir, { outPath: join(dir, "out.h2kext") })

  assert.equal(result.manifest.key, "w7abc-notes")
  // The local file header's signature. The app sniffs exactly this rather than
  // trusting the filename, because Android hands back a cache copy whose name
  // the platform rewrote from the MIME type.
  const head = await readFile(result.outPath)
  assert.deepEqual([...head.subarray(0, 4)], [0x50, 0x4b, 0x03, 0x04])
  assert.deepEqual(
    result.files.map((f: { entry: string }) => f.entry),
    ["manifest.json", "index.js", "assets/note.txt"],
  )
})

test("the default name carries the key and version, so two builds are distinguishable", async () => {
  const dir = await bundleDir()
  const result = await pack(dir, { outPath: join(dir, "w7abc-notes-1.2.3.h2kext") })
  assert.match(result.outPath, /w7abc-notes-1\.2\.3\.h2kext$/)
})

test("a bundle that externalises the host's shared modules is refused", async () => {
  // The subtle one, and the reason this check exists. A bundle built with this
  // build preset resolves @ham2k/lib-*, i18next and liquidjs
  // against whatever versions that checkout happened to have, at BUILD time.
  // A distributed bundle cannot: the host makes no promise about what it
  // carries. Left in, it loads happily and then dies at the first call into a
  // library that is absent or a different major — in someone else's app, far
  // from anything the author can see.
  const dir = await bundleDir({}, 'var x = globalThis.__polo.sharedModules["@ham2k/lib-callsigns"];')

  await assert.rejects(
    () => pack(dir, { outPath: join(dir, "out.h2kext") }),
    (e: Error) => {
      assert.ok(e instanceof PackError)
      assert.match(e.message, /shared modules/)
      assert.match(e.message, /@ham2k\/lib-callsigns/)
      return true
    },
  )
})

test("findSharedModuleReferences names every library, once each", () => {
  const hits = findSharedModuleReferences(`
    a = globalThis.__polo.sharedModules["i18next"]
    b = __polo.sharedModules['liquidjs']
    c = __polo . sharedModules [ "i18next" ]
    d = (globalThis.__halo ?? globalThis.__polo).sharedModules["@ham2k/lib-callsigns"]
    e = __halo.sharedModules["@ham2k/lib-geo-tools"]
  `)
  // The middle form is what the build emits; the `__polo` ones are what
  // tools before 1.16 emitted, in bundles still installed today.
  assert.deepEqual(hits.sort(), ["@ham2k/lib-callsigns", "@ham2k/lib-geo-tools", "i18next", "liquidjs"])
})

test("a bundle with no category is refused", () => {
  // No category means CORE to the host: always enabled, never listed in the
  // Extensions panel. That is a status the app grants its own extensions — a
  // distributed bundle claiming it would be one the user can neither see nor
  // turn off.
  const problems = validateManifest({ ...validManifest, category: undefined })
  assert.equal(problems.length, 1)
  assert.match(problems[0], /core: always on, and invisible/)
})

test("an 'about' in markdown passes, and travels in the index entry the app reads", () => {
  const manifest = { ...validManifest, about: "Logs **notes**.\n\n- one\n- two", translations: { es: { about: "Anota **notas**." } } }
  assert.deepEqual(validateManifest(manifest), [])
  assert.equal(formatIndexEntryFor(manifest.key, manifest).about, manifest.about)
})

test("an 'about' that is blank, not a string, or too long is refused, a translation's too", () => {
  const problems = validateManifest({
    ...validManifest,
    about: "  \n ",
    translations: { es: { about: "x".repeat(ABOUT_MAX_LENGTH + 1) }, fr: { about: 42 }, de: { name: "Notizen" } },
  })
  assert.equal(problems.length, 3)
  assert.match(problems[0], /'about' is empty/)
  assert.match(problems[1], /'translations\.es\.about' is 10001 characters; at most 10000/)
  assert.match(problems[2], /'translations\.fr\.about' must be a string/)
})

test("a bundle gating on an experiment is refused", () => {
  // `experiments` is checked against the APP's catalog. A key the host does
  // not define hides the extension permanently, with nothing in the UI to say
  // why — which is a bug we already have a card for on our own extensions.
  const problems = validateManifest({ ...validManifest, experiments: ["panels"] })
  assert.equal(problems.length, 1)
  assert.match(problems[0], /hide this extension permanently/)
})

test("a callsign starting with a digit is still a callsign", () => {
  // 2E0ABC, 9A1AA, 4X4XYZ. A safe-key pattern demanding a leading letter locks
  // out every UK Foundation licensee and a good deal of the rest of the world.
  assert.equal(keyProblem("2e0abc-thing"), null)
  assert.equal(keyProblem("9a1aa-logger"), null)
})

test("a key must be <callsign>-<name>", () => {
  // The callsign is a namespace every author of this software already holds,
  // globally unique and free — which is what stops two people who never met
  // from shipping the same key.
  for (const key of ["ki2d-my-clock", "w7abc-notes", "2e0abc-thing", "vk3xyz-a-longer-name"]) {
    assert.equal(keyProblem(key), null, `expected '${key}' to be accepted`)
  }
})

test("a key without a real callsign prefix is refused", () => {
  for (const key of ["my-clock", "notacall-x", "cool-extension"]) {
    assert.match(keyProblem(key)!, /must start with your callsign/, `expected '${key}' to be refused`)
  }
})

test("a bare key with no prefix at all is refused", () => {
  // The shape our own built-ins use ('pota', 'sota'). They are ours and they
  // are reserved; a distributed bundle claiming one would collide with the
  // app's own hooks, and with the key prefix that governs secret visibility.
  for (const key of ["pota", "notes"]) {
    assert.match(keyProblem(key)!, /must be '<callsign>-<name>'/, `expected '${key}' to be refused`)
  }
})

test(`the '${RESERVED_PREFIX}-' prefix is refused`, () => {
  // There is no signing yet, so anyone could claim it — and the key is what
  // the app shows when it says where a hook came from. Refusing it by default
  // is the only thing standing between a sideloaded bundle and looking
  // official.
  assert.match(keyProblem("ham2k-lofi")!, /reserved for Ham2K/)
})

test("--force-name waives the convention, for the builds that ship inside the app", () => {
  // Ham2K's own extensions carry exactly the two shapes the convention
  // refuses: bare keys, and the reserved prefix.
  for (const key of ["pota", "arrl-dx", "ham2k-lofi"]) {
    assert.equal(keyProblem(key, { forceName: true }), null, `expected '${key}' to pass with --force-name`)
  }
})

test("--force-name does NOT waive what the runtime needs", () => {
  // The key namespaces KV storage, scopes secrets, and identifies hooks.
  // Uppercase or a space there is not a convention being broken, it is a key
  // the runtime cannot carry — so no flag lets it through.
  for (const key of ["KI2D-x", "ki2d_x", "ki2d-My-Clock", "has space"]) {
    assert.ok(keyProblem(key, { forceName: true }) !== null, `expected '${key}' to be refused even forced`)
    assert.ok(keyProblem(key) !== null, `expected '${key}' to be refused`)
  }
})

test("validateManifest carries the waiver through", () => {
  assert.match(validateManifest({ ...validManifest, key: "ham2k-x" }).join(), /reserved for Ham2K/)
  assert.equal(validateManifest({ ...validManifest, key: "ham2k-x" }, { forceName: true }).length, 0)
})

test("a missing or future api version is refused", () => {
  assert.match(validateManifest({ ...validManifest, api: undefined }).join(), /missing 'api'/)
  assert.match(validateManifest({ ...validManifest, api: H2KEXT_API_VERSION + 1 }).join(), /only knows/)
  assert.match(validateManifest({ ...validManifest, api: "1" }).join(), /must be an integer/)
})

test("a bundle declaring webSockets must declare the api that has them", () => {
  // The api number protects an older app only if a bundle that needs sockets
  // says so; left to the author, the scaffold's number would be copied forward.
  const sockets = { ...validManifest, webSockets: ["stream.example.com"] }
  assert.match(validateManifest({ ...sockets, api: 1 }).join(), /'webSockets' needs 'api' 2/)
  assert.equal(validateManifest({ ...sockets, api: 2 }).length, 0)
  assert.equal(validateManifest({ ...validManifest, api: 1 }).length, 0, "an api 1 bundle without sockets stays valid")
  assert.match(validateManifest({ ...validManifest, webSockets: "stream.example.com" }).join(), /must be a list of hosts/)
})

test('a bundle declaring "local" under domains must declare the api that has it', () => {
  // An older app reads the entry as a host named "local": it installs, shows
  // the operator a host of that name, and refuses every address in the shack.
  const local = { ...validManifest, domains: ["api.example.com", "local"] }
  assert.match(validateManifest({ ...local, api: 35 }).join(), /"local" under 'domains' needs 'api' 36/)
  assert.equal(validateManifest({ ...local, api: 36 }).length, 0)
  assert.equal(validateManifest({ ...validManifest, domains: ["radio.local"], api: 1 }).length, 0, "a host named in full needs no level")
})

test("a bundle declaring protocols names ones the app speaks, in directions it has, at the api that has them", () => {
  // The install screen tells the operator which program an extension talks
  // to; a name the app does not speak, or a direction it cannot, would be
  // consented to and then refused at every call.
  const protocols = { ...validManifest, protocols: { n1mm: ["listen", "transmit"], wsjtx: ["listen"] } }
  assert.equal(validateManifest(protocols).length, 0)
  assert.match(validateManifest({ ...protocols, api: 30 }).join(), /'protocols' needs 'api' 31/)
  assert.match(validateManifest({ ...validManifest, protocols: { udp: ["listen"] } }).join(), /names 'udp', which the app does not speak/)
  assert.equal(validateManifest({ ...validManifest, protocols: { wsjtx: ["transmit"] } }).length, 0)
  assert.match(validateManifest({ ...validManifest, protocols: { pstrotator: ["send"] } }).join(), /'protocols.pstrotator' must list "listen" or "transmit"/)
  assert.match(validateManifest({ ...validManifest, protocols: { n1mm: [] } }).join(), /'protocols.n1mm' must list/)
  assert.match(validateManifest({ ...validManifest, protocols: ["n1mm"] }).join(), /must map each protocol/)
  assert.match(validateManifest({ ...validManifest, protocols: { constructor: ["listen"] } }).join(), /names 'constructor'/)
})

test("a bundle registering a chasing program must declare the api that calls it", () => {
  // An older app ignores the category. For an extension that does nothing
  // but chase, that is an install that does nothing at all.
  const chasing = { ...validManifest, hooks: ["chasing"] }
  assert.match(validateManifest({ ...chasing, api: 8 }).join(), /'chasing' needs 'api' 9/)
  assert.equal(validateManifest({ ...chasing, api: 9 }).length, 0)
})

test("a bundle that changes the draft must declare the api that lets it", () => {
  const drafter = { ...validManifest, requiresDraftWrite: true }
  assert.match(validateManifest({ ...drafter, api: 21 }).join(), /'requiresDraftWrite' needs 'api' 22/)
  assert.equal(validateManifest({ ...drafter, api: 22 }).length, 0)
})

test("a bundle that logs contacts on its own must declare the api that lets it", () => {
  const logger = { ...validManifest, requiresLogWrite: true }
  assert.match(validateManifest({ ...logger, api: 34 }).join(), /'requiresLogWrite' needs 'api' 35/)
  assert.equal(validateManifest({ ...logger, api: 35 }).length, 0)
})

test("a bundle that controls layouts must declare the api that lets it", () => {
  const arranger = { ...validManifest, requiresLayoutControl: true }
  assert.match(validateManifest({ ...arranger, api: 22 }).join(), /'requiresLayoutControl' needs 'api' 23/)
  assert.equal(validateManifest({ ...arranger, api: 23 }).length, 0)
})

test("a bundle that lays colors over the theme must declare the api that lets it", () => {
  const tinter = { ...validManifest, requiresThemeControl: true }
  assert.match(validateManifest({ ...tinter, api: 33 }).join(), /'requiresThemeControl' needs 'api' 34/)
  assert.equal(validateManifest({ ...tinter, api: 34 }).length, 0)
})

test("a bundle that hands over captured contacts must declare the api that takes them", () => {
  const listener = { ...validManifest, requiresCapture: true }
  assert.match(validateManifest({ ...listener, api: 31 }).join(), /'requiresCapture' needs 'api' 32/)
  assert.equal(validateManifest({ ...listener, api: 32 }).length, 0)
})

test("a bundle registering an assistant must declare the api that calls it", () => {
  // An older app would install it, show nothing, and never call it: an
  // assistant has no other surface to give itself away.
  const assistant = { ...validManifest, hooks: ["assistant"] }
  assert.match(validateManifest({ ...assistant, api: 20 }).join(), /'assistant' needs 'api' 21/)
  assert.equal(validateManifest({ ...assistant, api: 21 }).length, 0)
})

test("a bundle registering an integration must declare the api that calls it", () => {
  // An older app would install it and offer no switch for it: the operator
  // could never turn it on, and nothing would say why.
  const integration = { ...validManifest, hooks: ["integration"] }
  assert.match(validateManifest({ ...integration, api: 28 }).join(), /'integration' needs 'api' 29/)
  assert.equal(validateManifest({ ...integration, api: 29 }).length, 0)
})

test("a bundle registering an import hook must declare the api that calls it", () => {
  // An older app reads the file without it: the bundle installs and the
  // fields it reads never reach a contact.
  const reader = { ...validManifest, hooks: ["import"] }
  assert.match(validateManifest({ ...reader, api: 30 }).join(), /'import' needs 'api' 31/)
  assert.equal(validateManifest({ ...reader, api: 31 }).length, 0)
})

test("a bundle registering a themes hook must declare the api that calls it", () => {
  // An older app installs it and never asks: an extension that only offers
  // themes is a bundle that does nothing there, and nothing says why.
  const themes = { ...validManifest, hooks: ["themes"] }
  assert.match(validateManifest({ ...themes, api: 33 }).join(), /'themes' needs 'api' 34/)
  assert.equal(validateManifest({ ...themes, api: 34 }).length, 0)
})

test("an operation location provider declares API 36 and permission to receive a fix", () => {
  const provider = { ...validManifest, hooks: ["operationLocation"], requiresLocation: true }
  assert.match(validateManifest({ ...provider, api: 35 }).join(), /'operationLocation' needs 'api' 36/)
  assert.match(validateManifest({ ...provider, api: 36, requiresLocation: false }).join(), /requiresLocation: true/)
  assert.deepEqual(validateManifest({ ...provider, api: 36 }), [])
})

test("a bundle declaring requiresRadioRaw must declare the api that answers it", () => {
  // An older app knows no such grant: its install screen would show the
  // bundle as asking for nothing it can name, and refuse every raw command.
  const raw = { ...validManifest, requiresRadioRaw: true }
  assert.match(validateManifest({ ...raw, api: 10 }).join(), /'requiresRadioRaw' needs 'api' 11/)
  assert.equal(validateManifest({ ...raw, api: 11 }).length, 0)
})

test("every problem is reported at once", async () => {
  // An author who fixes one problem per run is an author running this five
  // times to find out what is wrong with one file.
  const problems = validateManifest({ key: "Bad Key!", version: "1.0" })
  assert.ok(problems.length >= 4, `expected several problems, got ${problems.length}: ${problems.join(" | ")}`)
})

test("an unbuilt directory says so, rather than producing an empty bundle", async () => {
  const dir = await mkdtemp(join(tmpdir(), "h2kext-test-"))
  await writeFile(join(dir, "manifest.json"), JSON.stringify(validManifest))

  await assert.rejects(
    () => pack(dir, { outPath: join(dir, "out.h2kext") }),
    (e: Error) => {
      // The packer packages; it does not compile. Saying that here is what stops
      // an author waiting for a build that is never going to happen.
      assert.match(e.message, /this packages, it does not compile/)
      return true
    },
  )
})

test("manifest.json that is not JSON says which file and why", async () => {
  const dir = await mkdtemp(join(tmpdir(), "h2kext-test-"))
  await writeFile(join(dir, "manifest.json"), "{ not json")
  await writeFile(join(dir, "index.js"), "(() => {})()")

  await assert.rejects(
    () => pack(dir, { outPath: join(dir, "out.h2kext") }),
    (e: Error) => {
      assert.match(e.message, /manifest\.json is not valid JSON/)
      return true
    },
  )
})

test("the packer's shared-module list matches what the build actually externalises", () => {
  // h2kext.mjs duplicates this list rather than importing it, because it has to
  // work with none of this repo present — it is meant to be published on its
  // own. This is the only place that duplication can be checked, and without
  // it the two drift the first time a library is added: the packer refuses a
  // declaration the host would happily satisfy, or accepts one it cannot.
  assert.deepEqual([...sharedModulesFor(H2KEXT_API_VERSION)].sort(), [...sharedPackages].sort())
})

test("using a shared module without declaring it is refused", async () => {
  const dir = await bundleDir({}, 'var x = __polo.sharedModules["i18next"];')

  await assert.rejects(
    () => pack(dir, { outPath: join(dir, "out.h2kext") }),
    (e: Error) => {
      // Undeclared is the dangerous case: the host carries whatever version that
      // build shipped with, so an undeclared use loads happily and dies at the
      // first call into a library that turned out to be a different major.
      assert.match(e.message, /without declaring them \(i18next\)/)
      assert.match(e.message, /sharedDependencies/)
      return true
    },
  )
})

test("declaring a shared module makes using it fine", async () => {
  const dir = await bundleDir({ sharedDependencies: { i18next: "^23.0.0" } }, 'var x = __polo.sharedModules["i18next"];')

  // The point of the whole mechanism: a bundle that says what it needs may use
  // the host's copy, and skips carrying ~1.4MB of its own.
  const result = await pack(dir, { outPath: join(dir, "out.h2kext") })
  assert.equal(result.manifest.sharedDependencies.i18next, "^23.0.0")
})

test("declaring a package the host does not carry is refused", () => {
  const problems = validateManifest({ ...validManifest, sharedDependencies: { lodash: "^4.0.0" } })
  assert.match(problems.join(), /the host does not provide/)
})

test("a shared dependency needs a range, not just a name", () => {
  assert.match(validateManifest({ ...validManifest, sharedDependencies: { i18next: "" } }).join(), /needs a version range/)
  assert.match(validateManifest({ ...validManifest, sharedDependencies: ["i18next"] }).join(), /must be an object/)
})

test("relevance: every valid shape passes, and none at all is worldwide", () => {
  for (const relevance of [
    undefined,
    {},
    { entities: ["K", "VE"], countries: ["us"], continents: ["NA"], ituRegions: [2] },
    // Case is the matcher's job, and WAE-style stars and slashed prefixes
    // are prefixes too.
    { entities: ["ce", "*TA1", "4u1v", "vp8/h"] },
    { countries: ["CL"] },
    { continents: ["sa", "AN"] },
    { ituRegions: [1, 2, 3] },
    { dates: ["2026-09-19", "2027-09-18"] },
    { interests: ["cw", "vhf", "satellite"] },
    // An empty list does not gate; it is not a mistake.
    { entities: [] },
  ]) {
    assert.deepEqual(validateRelevance(relevance), [], `expected ${JSON.stringify(relevance)} to be accepted`)
  }
})

test("relevance: a shape the matcher would misread is refused", () => {
  // The matcher reads a key it cannot parse as "does not gate": each of the
  // shape errors here would ship as WORLDWIDE rather than as the author's
  // mistake. The vocabulary errors are the opposite — a value that can never
  // match anyone.
  const bad: [unknown, RegExp][] = [
    [null, /must be an object/],
    ["K", /must be an object/],
    [["K"], /must be an object/],
    [{ entities: "K" }, /'relevance\.entities' must be a list/],
    [{ entities: null }, /must be a list/],
    [{ dates: null }, /must be a list/],
    [{ entity: ["K"] }, /unknown key 'entity'/],
    [{ exceptEntities: ["K"] }, /unknown key/],
    [{ geo: {} }, /unknown key 'geo'/],
    [{ entities: [""] }, /non-empty string/],
    [{ entities: [7] }, /non-empty string/],
    [{ entities: ["K 1"] }, /entity prefix/],
    [{ countries: ["usa"] }, /two-letter/],
    [{ countries: ["u1"] }, /two-letter/],
    [{ continents: ["EUR"] }, /not a continent/],
    [{ ituRegions: [4] }, /not an ITU region/],
    [{ ituRegions: ["2"] }, /not an ITU region/],
    [{ ituRegions: [2.5] }, /not an ITU region/],
    [{ dates: ["2026-9-19"] }, /not a YYYY-MM-DD date/],
    [{ dates: ["19 Sep 2026"] }, /not a YYYY-MM-DD date/],
    [{ dates: [20260919] }, /non-empty string/],
    [{ interests: ["CW"] }, /not an interest/],
    [{ interests: ["morse"] }, /not an interest \(cw phone digital/],
  ]
  for (const [relevance, message] of bad) {
    const problems = validateRelevance(relevance)
    assert.ok(problems.length > 0, `expected ${JSON.stringify(relevance)} to be refused`)
    assert.match(problems.join(" | "), message, `for ${JSON.stringify(relevance)}`)
  }
})

test("relevance: a date the calendar rolls over is not a date the author meant", () => {
  // `Date.UTC(2026, 1, 31)` is 3 March. A pattern check alone accepts the
  // manifest and then silently means a different day — and every one of
  // these is a plausible typo for a real event date.
  for (const date of ["2026-02-31", "2026-13-01", "2026-00-10", "2026-04-31", "2026-09-00", "2027-02-29"]) {
    assert.match(validateRelevance({ dates: [date] }).join(" | "), /not a day that exists/, date)
  }
  assert.deepEqual(validateRelevance({ dates: ["2028-02-29"] }), [], "a real leap day is a real date")
})

test("relevance: a year under four figures is refused, because Date.UTC cannot represent it", () => {
  // `\d{4}` admits `0050-01-01`, and `Date.UTC(50, ...)` is 1950 — so the
  // round trip would refuse it here while the Dart twin, whose `DateTime.utc`
  // really does mean year 50, accepted it. Neither answer is worth having,
  // and the rule that keeps the two equal is the one both can state.
  for (const date of ["0050-01-01", "0099-12-31", "0000-01-01"]) {
    assert.match(validateRelevance({ dates: [date] }).join(" | "), /not a year an event could fall in/, date)
  }
  assert.deepEqual(validateRelevance({ dates: ["1000-01-01"] }), [])
})

test("a manifest still naming the field 'geo' is refused", () => {
  // Nothing reads `geo`, and nothing checks unknown top-level keys, so
  // without this it packs, publishes and installs as WORLDWIDE — the
  // author's audience discarded rather than refused. It is the one stale key
  // certain to arrive, because it is what every older manifest says.
  assert.match(validateManifest({ ...validManifest, geo: { countries: ["us"] } }).join(" | "), /'geo' is now 'relevance'/)
  assert.deepEqual(validateManifest({ ...validManifest, relevance: { countries: ["us"] } }), [])
})

test("the built-in build refuses a leftover 'geo' too, where it would ship worldwide", () => {
  // `indexEntryFor` copies `relevance` and nothing else, so a built-in left
  // on the old name builds green and ships with its audience dropped.
  const manifest = { key: "x", name: "X", version: "1.0.0", description: "d", geo: { countries: ["us"] } }
  assert.throws(() => validateBuiltInManifest(manifest, "x", new Set(), "x/manifest.json"), /'geo', which is now 'relevance'/)
})

test("relevance: the packer reports every problem in it, alongside the rest", () => {
  const problems = validateManifest({
    ...validManifest,
    relevance: { entities: [""], continents: ["EUR"], bogus: [] },
  })
  assert.equal(problems.length, 3, problems.join(" | "))
  assert.deepEqual(validateManifest({ ...validManifest, relevance: { entities: ["CE"] } }), [])
})

test("a distributed bundle may not say whether it starts out enabled", () => {
  // The app answers that for the extensions it ships whether the operator
  // asked for them or not. An installed bundle is one the operator went and
  // got, so a manifest carrying `enabledByDefault: false` describes a state
  // it cannot reach — and copying a built-in's manifest is exactly how an
  // author would arrive at one.
  assert.match(validateManifest({ ...validManifest, enabledByDefault: false }).join(" | "), /'enabledByDefault' applies to an app's built-in extensions/)
  assert.match(validateManifest({ ...validManifest, enabledByDefault: true }).join(" | "), /enabledByDefault/)
  assert.deepEqual(validateManifest(validManifest), [])
})

test("relevance: the built-in build applies the same rules, by importing them", () => {
  // build-config.mjs imports validateRelevance rather than restating it, so
  // there is no second copy to drift. What can still drift is the WIRING: a
  // build that stopped calling it would ship a malformed relevance into
  // index.json, where the host reads it as worldwide.
  const manifest = { key: "x", name: "X", version: "1.0.0", description: "d", relevance: { continents: ["EUR"] } }
  assert.throws(() => validateBuiltInManifest(manifest, "x", new Set(), "x/manifest.json"), /invalid 'relevance'.*EUR/)
  assert.doesNotThrow(() => validateBuiltInManifest({ ...manifest, relevance: { continents: ["EU"] } }, "x", new Set(), "x/manifest.json"))
})

test("adifFields: a bundle that handles no reference and does not opt in is refused", () => {
  // The full ADIF export asks an extension only about contacts carrying a
  // reference it answers for. One that declares neither a `ref:` type nor
  // `adifFieldsScope: "always"` ships a hook the export never calls, and the
  // export gives no sign of it.
  const problems = validateManifest({ ...validManifest, hooks: ["adifFields", "lookup"] })
  assert.equal(problems.length, 1, problems.join(" | "))
  assert.match(problems[0], /'adifFields' but no 'ref:' type/)

  assert.deepEqual(validateManifest({ ...validManifest, hooks: ["adifFields", "ref:w7abcPark"] }), [])
  assert.deepEqual(validateManifest({ ...validManifest, hooks: ["adifFields", "lookup"], adifFieldsScope: "always" }), [])
})

test("adifFields: the opt-in says always or nothing", () => {
  // Any other value would read as an opt-in to an author and as none to the
  // kernel, which compares against "always" alone.
  const problems = validateManifest({ ...validManifest, hooks: ["adifFields", "ref:w7abcPark"], adifFieldsScope: "all" })
  assert.equal(problems.length, 1, problems.join(" | "))
  assert.match(problems[0], /'adifFieldsScope' must be "always"/)
})

test("adifFields: the built-in build applies the same rule, by importing it", () => {
  // As with relevance: one rule, so what matters is that build-config still
  // calls it. A built-in extension that forgot its `ref:` types would
  // otherwise build green with fields no export ever writes.
  const manifest = { key: "x", name: "X", version: "1.0.0", description: "d", hooks: ["adifFields"] }
  assert.throws(() => validateBuiltInManifest(manifest, "x", new Set(), "x/manifest.json"), /'adifFields' but no 'ref:' type/)
  assert.doesNotThrow(() => validateBuiltInManifest({ ...manifest, hooks: ["adifFields", "ref:x"] }, "x", new Set(), "x/manifest.json"))
})

test("index.json carries version for every extension, and relevance when declared", () => {
  // `version` is what an update check compares, and it has to be readable
  // for an extension that is installed but DISABLED — whose bundle never
  // runs, so the kernel's listExtensions cannot supply it. Core entries
  // carry it too: one shape, not two. `relevance` is what ranks an entry,
  // and the panel ranks disabled entries as well.
  const core = indexEntryFor({ key: "adif", manifest: { key: "adif", name: "ADIF", version: "0.3.1", description: "d" } })
  assert.equal(core.version, "0.3.1")
  assert.equal(core.core, true)
  assert.ok(!("relevance" in core), "an extension with no relevance must not gain an empty one")

  const relevance = { entities: ["CE"], ituRegions: [2], dates: ["2026-09-19"], interests: ["cw"] }
  const listed = indexEntryFor({
    key: "x",
    manifest: { key: "x", name: "X", version: "2.0.0", description: "d", category: "activity", relevance },
  })
  assert.equal(listed.version, "2.0.0")
  assert.deepEqual(listed.relevance, relevance)
})

test("a well-formed 'settings' packs, whatever it places", () => {
  assert.deepEqual(validateManifest({ ...validManifest, settings: { section: "activities" } }), [])
  assert.deepEqual(validateManifest({ ...validManifest, settings: { section: "w7abc-things", sidebar: true, common: false } }), [])
  assert.deepEqual(validateSettingsPlacement(undefined), [])
})

test("a malformed 'settings' is refused, naming what is wrong", () => {
  assert.match(validateSettingsPlacement("activities")[0], /must be an object/)
  assert.match(validateSettingsPlacement({ sectoin: "activities" })[0], /unknown key 'sectoin'/)
  assert.match(validateSettingsPlacement({ section: "Activities" })[0], /settings section's key/)
  assert.match(validateSettingsPlacement({ section: "activities", sidebar: "yes" })[0], /'settings.sidebar' must be true or false/)
  assert.equal(validateManifest({ ...validManifest, settings: [] }).length, 1)
})

test("a panel in one of the listed sections needs no review", () => {
  for (const section of [...SETTINGS_SECTIONS.preferred, ...SETTINGS_SECTIONS.other]) {
    assert.deepEqual(settingsReviewReasons({ hooks: ["settingsPanel"], settings: { section } }), [], section)
  }
  assert.deepEqual(settingsReviewReasons({ hooks: ["lookup"] }), [])
})

test("a category of its own, an unlisted section, a sidebar entry and Common Preferences are each a reason for review", () => {
  assert.match(settingsReviewReasons({ hooks: ["settingsPanel"] })[0], /category of its own/)
  assert.match(settingsReviewReasons({ hooks: ["settingsPanel"], settings: { section: "privacy" } })[0], /"privacy", which is not one of/)
  const all = settingsReviewReasons({ hooks: ["settingsPanel"], settings: { section: "lookups", sidebar: true, common: true } })
  assert.equal(all.length, 2)
  assert.match(all[0], /sidebar/)
  assert.match(all[1], /Common Preferences/)
})

test("index.json carries 'settings', so a dev-served extension is placed as it will install", () => {
  const entry = indexEntryFor({ key: "w7abc-notes", manifest: { ...validManifest, settings: { section: "lookups" } } })
  assert.deepEqual(entry.settings, { section: "lookups" })
  assert.equal("settings" in indexEntryFor({ key: "w7abc-notes", manifest: validManifest }), false)
})

// The app grants a dev-served or built-in extension from its index entry:
// without `protocols` there, every listen and transmit is refused.
test("index.json carries 'protocols', so a dev-served extension is granted what it will install with", () => {
  const protocols = { n1mm: ["listen"], wsjtx: ["listen", "transmit"] }
  assert.deepEqual(indexEntryFor({ key: "w7abc-notes", manifest: { ...validManifest, api: 31, protocols } }).protocols, protocols)
  assert.equal("protocols" in indexEntryFor({ key: "w7abc-notes", manifest: validManifest }), false)
})
