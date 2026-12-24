// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// Two bundles on ONE evaluation of the SDK. Each bundle carries its own copy
// today, so its module state is its own by construction; these hold the SDK
// to the same answer when that stops being true. The kernel binds a host
// call, a `showForm`, a `log` and timers to each extension at activation, and which
// of them a bundle's `host` uses is decided in JavaScript: kept in one map
// per module, the answer is "whichever bundle activated last", or "whichever
// key the caller names".

import { describe, it, beforeEach } from "node:test"
import assert from "node:assert/strict"

import type { ActivationApi, ExtensionDefinition } from "./types.ts"

/// What reached the host, and as whom: `as` is the extension the kernel bound
/// the call to, which no bundle chooses. `public` is the kernel's own entry,
/// which carries no identity.
let seen: { as: string; call: string }[]
let defined: Record<string, ExtensionDefinition>
/// Keys the kernel refuses a definition under, as it refuses one that another
/// bundle already holds.
let taken: Set<string>

;(globalThis as Record<string, unknown>).__halo = {
  defineExtension(def: ExtensionDefinition) {
    if (taken.has(def.key)) return
    taken.add(def.key)
    defined[def.key] = def
  },
  hostCall(method: string) {
    seen.push({ as: "public", call: method })
    return Promise.resolve(null)
  },
  log(message: string) {
    seen.push({ as: "public", call: `log ${message}` })
  },
}

function activate(key: string) {
  return defined[key].onActivation({
    hostCall(method: string) {
      seen.push({ as: key, call: method })
      return Promise.resolve(null)
    },
    showForm() {
      seen.push({ as: key, call: "showForm" })
      return Promise.resolve(null)
    },
    log(message: string) {
      seen.push({ as: key, call: `log ${message}` })
    },
    timers: {
      set() {
        seen.push({ as: key, call: "setTimer" })
        return 1
      },
      clear() {
        seen.push({ as: key, call: "clearTimer" })
      },
    },
  } as unknown as ActivationApi)
}

const { createSdk } = await import("./instance.ts")

const extension = (key: string): ExtensionDefinition => ({ key, name: key, version: "1.0.0", onActivation() {} }) as ExtensionDefinition

describe("two bundles on one evaluation of the SDK", () => {
  beforeEach(() => {
    seen = []
    defined = {}
    taken = new Set()
  })

  for (const order of [
    ["alpha", "bravo"],
    ["bravo", "alpha"],
  ]) {
    it(`each calls as itself, whichever activated last (${order.join(", then ")})`, async () => {
      const sdks = { alpha: createSdk(), bravo: createSdk() }
      for (const key of order) sdks[key as "alpha" | "bravo"].defineExtension(extension(key))
      for (const key of order) await activate(key)

      await sdks.alpha.host.kvGet("token")
      await sdks.bravo.host.kvGet("token")
      await sdks.alpha.host.showForm({ title: "x", elements: [] })
      await sdks.bravo.host.showForm({ title: "x", elements: [] })
      sdks.alpha.host.setTimeout(() => {}, 5)
      sdks.bravo.host.clearTimeout(sdks.bravo.host.setInterval(() => {}, 5))
      sdks.alpha.host.log("ready")
      sdks.bravo.host.log("ready")

      assert.deepEqual(seen, [
        { as: "alpha", call: "kvGet" },
        { as: "bravo", call: "kvGet" },
        { as: "alpha", call: "showForm" },
        { as: "bravo", call: "showForm" },
        { as: "alpha", call: "setTimer" },
        { as: "bravo", call: "setTimer" },
        { as: "bravo", call: "clearTimer" },
        // The key on the line is the kernel's to write, so none is sent.
        { as: "alpha", call: "log ready" },
        { as: "bravo", call: "log ready" },
      ])
    })
  }

  it("a bundle that names another's key gets none of what was bound to it", async () => {
    // The kernel refuses the definition, so nothing is bound to `bravo`'s
    // bundle under `alpha`. Looked up by key in a map both share, the name
    // alone would be enough.
    const alpha = createSdk()
    const bravo = createSdk()
    alpha.defineExtension(extension("alpha"))
    await activate("alpha")
    bravo.defineExtension(extension("bravo"))
    await activate("bravo")
    bravo.defineExtension(extension("alpha"))

    await bravo.host.kvSet("token", "stolen")
    await bravo.host.showForm({ title: "x", elements: [] })
    bravo.host.setTimeout(() => {}, 5)
    bravo.host.log("ready")

    assert.deepEqual(
      seen.map((s) => s.as),
      ["bravo", "bravo", "bravo", "bravo"],
    )
  })

  it("a bundle that never activated calls as nobody", async () => {
    // Before its own activation a bundle holds nothing, and what another
    // bundle holds is not a fallback: it reaches the kernel's public entry,
    // which refuses every call that carries an identity.
    const alpha = createSdk()
    const bravo = createSdk()
    alpha.defineExtension(extension("alpha"))
    await activate("alpha")

    await bravo.host.kvGet("token")
    assert.equal(
      bravo.host.setTimeout(() => {}, 5),
      0,
    )

    bravo.host.log("ready")

    // The line goes through the entry every bundle shares, where the kernel
    // marks it as nobody's whatever key is written on it.
    assert.deepEqual(seen, [
      { as: "public", call: "kvGet" },
      { as: "public", call: "log ERROR a timer was ignored: set before the extension activated" },
      { as: "public", call: "log [unknown] ready" },
    ])
  })

  it("hands a bundle its two entry points and nothing that holds the calls", () => {
    assert.deepEqual(Object.keys(createSdk()).sort(), ["defineExtension", "host"])
  })
})
