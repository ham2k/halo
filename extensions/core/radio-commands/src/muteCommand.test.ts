// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Run with `node --experimental-strip-types --test` (see package.json).

import { test } from "node:test"
import assert from "node:assert/strict"

import { parseMuteCommand } from "./parseMuteCommand.ts"

// MUTE alone is the Mute key typed: it must leave `muted` out, or the app
// would mute an already muted mix instead of bringing the audio back.
test("parseMuteCommand: MUTE alone turns it the other way", () => {
  assert.deepEqual(parseMuteCommand("MUTE"), {})
  assert.deepEqual(parseMuteCommand(" mute "), {})
})

test("parseMuteCommand: ON and OFF, and UNMUTE, say which", () => {
  assert.deepEqual(parseMuteCommand("MUTE ON"), { muted: true })
  assert.deepEqual(parseMuteCommand("mute off"), { muted: false })
  assert.deepEqual(parseMuteCommand("UNMUTE"), { muted: false })
})

test("parseMuteCommand: anything else is not a mute", () => {
  assert.equal(parseMuteCommand("UNMUTE ON"), null)
  assert.equal(parseMuteCommand("MUTED"), null)
  assert.equal(parseMuteCommand("MUTE 3"), null)
})
