// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Run with `node --experimental-strip-types --test` (see package.json).

import { test } from "node:test"
import assert from "node:assert/strict"

import { parseAntennaCommand } from "./parseAntennaCommand.ts"

// Alone, the app opens the list: a name or a step left in by accident would switch the
// antenna instead.
test("parseAntennaCommand: ANT, TX and RX alone ask for the list", () => {
  assert.deepEqual(parseAntennaCommand("ANT"), { side: "tx" })
  assert.deepEqual(parseAntennaCommand("tx"), { side: "tx" })
  assert.deepEqual(parseAntennaCommand(" RX "), { side: "rx" })
  assert.deepEqual(parseAntennaCommand("ANT:"), { side: "tx" })
})

test("parseAntennaCommand: NEXT and PREV step, after a colon or a space", () => {
  assert.deepEqual(parseAntennaCommand("ANT:NEXT"), { side: "tx", step: "next" })
  assert.deepEqual(parseAntennaCommand("rx:prev"), { side: "rx", step: "prev" })
  assert.deepEqual(parseAntennaCommand("TX PREVIOUS"), { side: "tx", step: "prev" })
})

// The name is the operator's, matched by the app against the antennas' names: kept as typed.
test("parseAntennaCommand: anything else is a name to match", () => {
  assert.deepEqual(parseAntennaCommand("ANT:hex"), { side: "tx", name: "hex" })
  assert.deepEqual(parseAntennaCommand("RX loop"), { side: "rx", name: "loop" })
  assert.deepEqual(parseAntennaCommand("ANT:DX Commander"), { side: "tx", name: "DX Commander" })
})

// A callsign starting with the same letters is a callsign: the call field takes RX3ABC as typed.
test("parseAntennaCommand: a callsign is not an antenna command", () => {
  assert.equal(parseAntennaCommand("RX3ABC"), null)
  assert.equal(parseAntennaCommand("TX5X"), null)
  assert.equal(parseAntennaCommand("ANTS"), null)
})
