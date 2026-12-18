// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import { cwCqIn, ftxCqOf } from "./modemCq.ts"

// A spot names the station calling: one answering, or one that already
// signed off, would put a call on the board that is not there to work. A
// call heard once is as likely a misread as a station, so it takes two.
test("a CQ names the station calling once it has sent its call twice, and nothing else since", () => {
  assert.deepEqual(cwCqIn("CQ CQ DE N0DEV N0DEV "), { call: "N0DEV", cq: "CQ" })
  assert.deepEqual(cwCqIn("CQ TEST N0DEV N0DEV "), { call: "N0DEV", cq: "CQ TEST" })
  assert.deepEqual(cwCqIn("cq pota de n0dev n0dev "), { call: "N0DEV", cq: "CQ POTA" })
  assert.deepEqual(cwCqIn("CQ POTA CQ POTA DE N0DEV N0DEV N0DEV "), { call: "N0DEV", cq: "CQ POTA" })
  assert.deepEqual(cwCqIn("CQ DE KI2D/P KI2D/P "), { call: "KI2D/P", cq: "CQ" })
  assert.deepEqual(cwCqIn("CQ K1ABC DE K1ABC K1ABC "), { call: "K1ABC", cq: "CQ" }, "the call sent before DE too")
  assert.deepEqual(cwCqIn("CQ CQ E DE N0DEV N0DEV "), { call: "N0DEV", cq: "CQ" }, "a stray letter is a misread, not who the CQ is for")
  assert.deepEqual(cwCqIn("CQ A B C D E F N0DEV N0DEV "), { call: "N0DEV", cq: "CQ" }, "six words between")
  assert.equal(cwCqIn("CQ CQ DE N0DEV "), null, "sent once")
  assert.equal(cwCqIn("CQ CQ DE N0DEV N0DE"), null, "still being read")
  assert.equal(cwCqIn("CQ DE N0DEV N0DFV "), null, "two calls that disagree")
  assert.equal(cwCqIn("CQ DE N0DEV N0DEV K "), null, "done calling")
  assert.equal(cwCqIn("CQ N0DEV K1ABC K1ABC "), null, "a station answering is not calling")
  assert.equal(cwCqIn("CQ A B C D E F G N0DEV N0DEV "), null, "too far from its CQ")
  assert.equal(cwCqIn("TU 5NN N0DEV N0DEV "), null)
  assert.equal(cwCqIn(""), null)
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
