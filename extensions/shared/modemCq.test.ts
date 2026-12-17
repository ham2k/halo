// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import { cqCallIn, ftxCqOf } from "./modemCq.ts"

// A spot names the station calling: one answering, or one that already
// signed off, would put a call on the board that is not there to work.
test("a CQ names the station calling, once its call is whole and nothing else followed", () => {
  assert.equal(cqCallIn("CQ CQ DE N0DEV "), "N0DEV")
  assert.equal(cqCallIn("CQ CQ DE N0DEV N0DEV "), "N0DEV")
  assert.equal(cqCallIn("CQ TEST N0DEV N0DEV "), "N0DEV")
  assert.equal(cqCallIn("cq pota de n0dev "), "N0DEV")
  assert.equal(cqCallIn("CQ CQ DE N0DE"), null, "still being read")
  assert.equal(cqCallIn("CQ DE N0DEV N0DEV K "), null, "done calling")
  assert.equal(cqCallIn("CQ DE N0DEV K K1ABC "), null, "a station answering is not calling")
  assert.equal(cqCallIn("TU 5NN N0DEV "), null)
  assert.equal(cqCallIn(""), null)
})

// The spot and the click both go to the call a CQ names: a modifier or a grid
// read as the call would spot, and call, a station that is not there.
test("an FT8 CQ names its caller past a modifier, and its grid when it sends one", () => {
  assert.deepEqual(ftxCqOf("CQ K1ABC FN42"), { call: "K1ABC", grid: "FN42" })
  assert.deepEqual(ftxCqOf("CQ DX K1ABC"), { call: "K1ABC" })
  assert.deepEqual(ftxCqOf("CQ POTA K1ABC FN42"), { call: "K1ABC", grid: "FN42" })
  assert.equal(ftxCqOf("CQ <...> FN42"), null, "a hashed call is no call")
  assert.equal(ftxCqOf("K1ABC N0DEV FN42"), null)
  assert.equal(ftxCqOf("CQ A B K1ABC FN42"), null)
})
