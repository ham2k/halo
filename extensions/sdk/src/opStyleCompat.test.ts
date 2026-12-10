// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// `split` is API 34's operating style. An extension declaring an older level
// switches over `run` and `normal` alone: handed `split` — in ctx, a keyer
// payload or a contact — it matches neither and lays out, keys or scores
// nothing. It reads split as `normal`, the pouncing side it is.

import { test } from "node:test"
import assert from "node:assert/strict"

import { defineExtension } from "./index.ts"
import { fixtureQso, loadExtension } from "./testing.ts"
import type { HookContext, JSONValue } from "./types.ts"

const reading = async () => {
  defineExtension({
    key: "op-style-test",
    name: "Reads styles",
    version: "0.0.1",
    onActivation({ registerHook }) {
      registerHook("bench", {
        hook: {
          async styles(args: { keyer?: { opStyle?: string }; qso?: { opStyle?: string } }, ctx: HookContext) {
            const log = (await ctx.getQsos!("op"))!
            const history = await ctx.getHistoryForCall!("K1ABC")
            return { ctx: ctx.opStyle?.A, keyer: args.keyer?.opStyle, qso: args.qso?.opStyle, logged: log[0].opStyle, history: history[0].opStyle }
          },
        },
      })
    },
  })
  return {}
}

const split = { ...fixtureQso(), opStyle: "split" } as Record<string, JSONValue>
const ctx = { opStyle: { A: "split" as const }, getQsos: async () => [split], getHistoryForCall: async () => [split] }
const args = { keyer: { opStyle: "split" }, qso: split }

test("an extension below API 34 reads split as normal, wherever it is handed", async () => {
  const extension = await loadExtension(reading, { api: 33, ctx })
  assert.deepEqual(await extension.runHook("bench", "styles", args), { ctx: "normal", keyer: "normal", qso: "normal", logged: "normal", history: "normal" })
  assert.equal(split.opStyle, "split", "the contact itself is never rewritten")
})

test("an extension at API 34 reads split", async () => {
  const extension = await loadExtension(reading, { api: 34, ctx })
  assert.deepEqual(await extension.runHook("bench", "styles", args), { ctx: "split", keyer: "split", qso: "split", logged: "split", history: "split" })
})
