// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station half of `KI2D:SPOT`. The colon is shared with the time
// commands (`12:34`, `:30`) and with a spot comment's source (`SPOT pota:
// hi`); a split that took either would run a command on a station nobody
// typed.

import assert from "node:assert/strict"
import { describe, it } from "node:test"

import { splitCallCommand } from "./callCommand.ts"

describe("splitCallCommand", () => {
  it("splits the station from the command after it", () => {
    assert.deepEqual(splitCallCommand("KI2D:SPOT"), { call: "KI2D", command: "SPOT" })
    assert.deepEqual(splitCallCommand("ki2d:spot pota: QRP"), { call: "KI2D", command: "spot pota: QRP" })
    assert.deepEqual(splitCallCommand("VE3/KI2D/P:?"), { call: "VE3/KI2D/P", command: "?" })
  })

  it("leaves the time commands alone: no letter, no station", () => {
    assert.equal(splitCallCommand("12:34"), null)
    assert.equal(splitCallCommand("12:34:56"), null)
    assert.equal(splitCallCommand(":30"), null)
    assert.equal(splitCallCommand("::15"), null)
  })

  it("leaves a word that is no callsign alone", () => {
    assert.equal(splitCallCommand("SPOT pota: hunters first"), null)
    assert.equal(splitCallCommand("NOTE:lunch"), null)
  })

  it("needs a colon right after the call", () => {
    assert.equal(splitCallCommand("KI2D"), null)
    assert.equal(splitCallCommand("KI2D SPOT"), null)
    assert.equal(splitCallCommand("KI2D!SPOT"), null)
  })
})
