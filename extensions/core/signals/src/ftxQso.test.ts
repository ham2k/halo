// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import { FTX_TRIES_MAX, FtxQso, ftxReportOf, type FtxHeard } from "./ftxQso.ts"

const said = (messages: string[], snrDb = -12): FtxHeard[] => messages.map((message) => ({ message, snrDb }))

/// Each message `qso` sends, one slot at a time, while the other side says
/// `replies` in turn: what goes on the air from our side.
function run(qso: FtxQso, replies: string[][]): string[] {
  const sent: string[] = []
  for (const reply of replies) {
    const message = qso.message
    if (message == null) break
    sent.push(message)
    qso.wentOut(qso.step!)
    qso.heard(said(reply))
  }
  if (qso.message != null) sent.push(qso.message)
  return sent
}

test("answering a CQ runs to 73 the way WSJT-X does, sending their report as we heard it", () => {
  const qso = FtxQso.answer({ me: "N0DEV", grid: "FN42", their: "K1ABC", theirParity: 0, snrDb: -7.4 })
  assert.equal(qso.parity, 1, "they listen in the slots they do not call in")
  const sent = run(qso, [["N0DEV K1ABC -12"], ["N0DEV K1ABC RR73"]])
  assert.deepEqual(sent, ["K1ABC N0DEV FN42", "K1ABC N0DEV R-07", "K1ABC N0DEV 73"])
  assert.equal(qso.complete, true, "their RR73 acknowledges our report: the QSO is in the log from there")
  assert.deepEqual([qso.ourReport, qso.theirReport, qso.over], ["-07", "-12", false])
  qso.wentOut(qso.step!)
  assert.equal(qso.over, true)
})

test("calling CQ works the first station to answer, and the QSO is done once RR73 goes", () => {
  const qso = FtxQso.cq({ me: "N0DEV", grid: "FN42", parity: 0 })
  const sent = run(qso, [["K1ABC W1AW FN31"], ["N0DEV K1ABC EM12", "N0DEV W9XYZ EN52"], ["N0DEV K1ABC R-03"]])
  assert.deepEqual(sent, ["CQ N0DEV FN42", "CQ N0DEV FN42", "K1ABC N0DEV -12", "K1ABC N0DEV RR73"])
  assert.deepEqual([qso.their, qso.theirGrid, qso.theirReport], ["K1ABC", "EM12", "-03"])
  assert.equal(qso.complete, false, "not until RR73 has gone out")
  qso.wentOut(qso.step!)
  assert.deepEqual([qso.complete, qso.over], [true, true])
})

// A station that answers someone else, or another caller on our frequency,
// must not move or hijack the QSO.
test("only the station being worked moves the QSO, and only with what it is due", () => {
  const qso = FtxQso.answer({ me: "N0DEV", grid: "FN42", their: "K1ABC", theirParity: 0, snrDb: -10 })
  assert.equal(qso.heard(said(["N0DEV W9XYZ -05", "W1AW K1ABC -03", "N0DEV K1ABC RR73"])), false)
  assert.equal(qso.step, "grid")
  assert.equal(qso.heard(said(["<N0DEV> K1ABC -03"])), true, "a hashed call is still ours")
  assert.equal(qso.step, "rogerReport")
})

test("a station that skips straight to R and a report is answered with RR73", () => {
  const qso = FtxQso.answer({ me: "N0DEV", grid: "FN42", their: "K1ABC", theirParity: 1, snrDb: -10 })
  qso.heard(said(["N0DEV K1ABC R-03"]))
  assert.deepEqual([qso.message, qso.theirReport], ["K1ABC N0DEV RR73", "-03"])
})

// An answer read late, while the old message is still on the air, moves the
// QSO on: counting that message as the new step's would end the QSO without
// our RR73 ever going out.
test("a message the QSO moved past while it was on the air counts for nothing", () => {
  const qso = FtxQso.cq({ me: "N0DEV", grid: "FN42", parity: 0 })
  qso.heard(said(["N0DEV K1ABC FN31"]))
  const sending = qso.step!
  qso.heard(said(["N0DEV K1ABC R-03"]))
  qso.wentOut(sending)
  assert.deepEqual([qso.step, qso.complete, qso.message], ["rogers", false, "K1ABC N0DEV RR73"])
})

// RR73 has a grid's shape: taken for one, the station just worked repeating
// it would start a second QSO, logged at a square in the Pacific.
test("RR73 is an acknowledgment, never a grid calling us", () => {
  const qso = FtxQso.cq({ me: "N0DEV", grid: "FN42", parity: 0 })
  assert.equal(qso.heard(said(["N0DEV K1ABC RR73"])), false)
  assert.deepEqual([qso.their, qso.step], [null, "cq"])
})

// Without the limit the QSO keys the radio every other slot for good.
test("a message unanswered five times ends the QSO given up, and an answer starts the count again", () => {
  const qso = FtxQso.answer({ me: "N0DEV", grid: "FN42", their: "K1ABC", theirParity: 0, snrDb: -10 })
  for (let i = 0; i < FTX_TRIES_MAX - 1; i++) qso.wentOut(qso.step!)
  qso.heard(said(["N0DEV K1ABC -03"]))
  assert.deepEqual([qso.tries, qso.over], [0, false])
  for (let i = 0; i < FTX_TRIES_MAX; i++) {
    assert.equal(qso.over, false)
    qso.wentOut(qso.step!)
  }
  assert.deepEqual([qso.over, qso.gaveUp, qso.complete], [true, true, false])
})

test("a report is two digits and a sign, within what a message carries", () => {
  assert.deepEqual([ftxReportOf(-7.4), ftxReportOf(3), ftxReportOf(0), ftxReportOf(-40), ftxReportOf(null)], ["-07", "+03", "+00", "-30", "+00"])
})
