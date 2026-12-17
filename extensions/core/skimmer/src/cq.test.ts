// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import { cqCallIn } from "./cq.ts"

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
