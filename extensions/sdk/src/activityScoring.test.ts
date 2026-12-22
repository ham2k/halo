// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// What these tests are pinning down is the *award rules*, not the mechanics —
// how many contacts a reference needs, which repeat contacts count again, and
// which side of a park-to-park contact earns what. Get any of them wrong and
// the operator is told they have activated a park they haven't, which is the
// failure mode worth a test suite.

import { test } from "node:test"
import assert from "node:assert/strict"

import { activityScorer } from "./activityScoring.ts"
import { contestScorer } from "./scoring.ts"
import type { HookContext, JSONValue, OperationSegmentPayload, ScoreTally } from "./types.ts"

const ctx: HookContext = { online: false }

const DAY = 1000 * 60 * 60 * 24
/// 2026-07-01T00:00:00Z, a UTC midnight, so `+ DAY` is unambiguously tomorrow.
const DAY_1 = Date.UTC(2026, 6, 1)

const POTA = {
  label: "POTA",
  activationType: "potaActivation",
  huntingType: "pota",
  qsosToActivate: 10,
  allowsMultipleReferences: true,
  uniquePer: ["band", "mode", "day", "ref"] as const,
  activates: "daily" as const,
}

const SOTA = {
  label: "SOTA",
  activationType: "sotaActivation",
  huntingType: "sota",
  qsosToActivate: 4,
  allowsMultipleReferences: false,
  uniquePer: ["day", "ref"] as const,
  activates: "daily" as const,
}

const WWFF = {
  label: "WWFF",
  activationType: "wwffActivation",
  huntingType: "wwff",
  qsosToActivate: 44,
  allowsMultipleReferences: false,
  uniquePer: ["band", "mode", "day"] as const,
  activates: "once" as const,
}

function operationActivating(type: string, ...refs: string[]): Record<string, JSONValue> {
  return { uuid: "op-1", refs: refs.map((ref) => ({ type, ref })) }
}

function qso(
  call: string,
  {
    at = DAY_1,
    band = "20m",
    mode = "SSB",
    hunting = [],
    huntingType = "pota",
    uuid,
    operator,
  }: { at?: number; band?: string; mode?: string; hunting?: string[]; huntingType?: string; uuid?: string; operator?: string } = {},
): Record<string, JSONValue> {
  return {
    uuid: uuid ?? `${call}-${at}-${band}-${mode}`,
    their: { call },
    ...(operator === undefined ? {} : { our: { operatorCall: operator } }),
    band,
    mode,
    startAtMillis: at,
    refs: hunting.map((ref) => ({ type: huntingType, ref })),
  }
}

/// Runs a whole log through the harness the way the host does.
async function score(
  rules: Parameters<typeof activityScorer>[0],
  operation: Record<string, JSONValue>,
  qsos: Record<string, JSONValue>[],
  segments?: OperationSegmentPayload[],
) {
  const refTypes = [rules.activationType, rules.huntingType].filter((t): t is string => Boolean(t))
  const hook = contestScorer(activityScorer(rules), { scope: { refTypes } })
  return await hook.scoreQsos({ operation, qsos, ref: (operation.refs as Record<string, JSONValue>[])?.[0], segments }, ctx)
}

function tally(scores: Record<string, ScoreTally> | undefined, key: string): ScoreTally | undefined {
  return scores?.[key]
}

/// Distinct callsigns, so nothing in a bulk log trips duplicate detection.
function manyCalls(n: number, opts: Parameters<typeof qso>[1] = {}) {
  return Array.from({ length: n }, (_, i) => qso(`W${i}AAA`, opts))
}

// --- Activation progress ---------------------------------------------------

test("a park short of the threshold reports the gap, not a tick", async () => {
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), manyCalls(7))
  const activation = tally(result.operationSummary, "activation")!
  assert.equal(activation.summary, "7/10")
  assert.equal(activation.activated, false)
})

test("a park at the threshold is activated and shows a tick", async () => {
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), manyCalls(10))
  const activation = tally(result.operationSummary, "activation")!
  assert.equal(activation.summary, "10 ✓")
  assert.equal(activation.activated, true)
})

test("an n-fer is only activated once its WEAKEST park clears the threshold", async () => {
  // Both parks are on the operation, so every contact credits both — but one
  // park was added late, and the pair is not activated until the later one
  // catches up. Modelled here by scoring 10 contacts against a two-park
  // operation and then checking the summary reports the lower of the two.
  const operation = operationActivating("potaActivation", "US-0001", "US-0002")
  const result = await score(POTA, operation, manyCalls(10))
  const activation = tally(result.operationSummary, "activation")!
  assert.deepEqual(activation.activatedRefs, { "US-0001": 10, "US-0002": 10 })
  assert.equal(activation.summary, "10 ✓✓")
  assert.equal(activation.activated, true)
})

test("past five references the ticks become a count", async () => {
  const operation = operationActivating("potaActivation", ...Array.from({ length: 8 }, (_, i) => `US-000${i}`))
  const result = await score(POTA, operation, manyCalls(12))
  assert.equal(tally(result.operationSummary, "activation")!.summary, "12 ✓ x 8")
})

// --- Park-to-park counts per reference ---------------------------------------

test("a contact with a two-park station advances MY park by two", async () => {
  // One on-air contact, but the programs credit it per reference — as two
  // records, or one record naming both parks — so it is two contacts toward
  // the activation. Only reachable where `allowsMultipleReferences` is set.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { hunting: ["US-9001", "US-9002"] })])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 2 })
})

test("a station at ONE park advances it by one", async () => {
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { hunting: ["US-9001"] })])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1 })
})

test("a station at NO park still advances it by one", async () => {
  // The `|| 1` case: an ordinary hunter is a contact like any other, and this
  // is the overwhelmingly common one.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW")])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1 })
})

test("a program without n-fers never counts a contact twice", async () => {
  // SOTA slices to the first ref, so `refCount || 1` can only ever be 1 — the
  // per-reference rule is scoped to programs that declare n-fers.
  const operation = operationActivating("sotaActivation", "W1/AM-001")
  const result = await score(SOTA, operation, [qso("W1AW", { hunting: ["W1/AM-002", "W1/AM-003"], huntingType: "sota" })])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "W1/AM-001": 1 })
})

test("the two-park contact also earns two hunted references", async () => {
  // An activating operation folds its P2P credit into the activation tally's
  // own label instead of a separate `hunting` tally — the mechanics still
  // land in the scoresheet, which is what this checks.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { hunting: ["US-9001", "US-9002"] })])
  const sheet = result.scoresheet as { huntedRefs: Record<string, number> }
  assert.deepEqual(sheet.huntedRefs, { "US-9001": 1, "US-9002": 1 })
  assert.equal(tally(result.operationSummary, "hunting"), undefined)
})

test("an activating operation's P2P credit folds into the activation label, not a separate tally", async () => {
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { hunting: ["US-9001", "US-9002"] })])
  const activation = tally(result.operationSummary, "activation")!
  assert.equal(activation.label, "POTA: 2 activation QSOs, 2 ref2ref QSOs")
})

test("without allowsMultipleReferences only the first hunted ref counts", async () => {
  // SOTA has no n-fers: a QSO carrying two summit refs still credits one.
  const operation = operationActivating("sotaActivation", "W1/AM-001")
  const result = await score(SOTA, operation, [qso("W1AW", { hunting: ["W1/AM-002", "W1/AM-003"], huntingType: "sota" })])
  const sheet = result.scoresheet as { huntedRefs: Record<string, number> }
  assert.deepEqual(sheet.huntedRefs, { "W1/AM-002": 1 })
})

// --- Duplicates and the uniquePer axes --------------------------------------

test("the same station on the same band, mode, day and ref is a duplicate", async () => {
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "q1" }), qso("W1AW", { uuid: "q2" })])
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
  assert.equal(result.qsoScores.q2.value, 0)
  // A duplicate must not advance the activation, which is the whole point of
  // detecting it.
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1 })
})

test("a repeat contact spotted at a coarser mode is still a duplicate", async () => {
  // The mode axis is what the spots board leans on hardest: a park spotted as
  // `SSB` after the activator was worked on `USB` would otherwise read as a
  // fresh mode — unstruck on the board, and credited again in the log.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "q1", mode: "USB" }), qso("W1AW", { uuid: "q2", mode: "SSB" })])
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
})

test("a repeat contact on a genuinely different mode still counts again", async () => {
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "q1", mode: "FT8" }), qso("W1AW", { uuid: "q2", mode: "RTTY" })])
  assert.deepEqual(result.qsoScores.q2.notices, ["newMode"])
})

test("a duplicate on a fresh band counts again and says so", async () => {
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "q1", band: "20m" }), qso("W1AW", { uuid: "q2", band: "40m" })])
  assert.deepEqual(result.qsoScores.q2.notices, ["newBand"])
  assert.equal(result.qsoScores.q2.dupe, undefined)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 2 })
})

test("a new day outranks a new band when both changed", async () => {
  // The axes are tested day → band → mode → ref and the FIRST to clear names
  // the notice, so an operator returning the next day on another band is told
  // the useful thing (it is a new day) rather than an incidental one.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "q1", band: "20m", at: DAY_1 }), qso("W1AW", { uuid: "q2", band: "40m", at: DAY_1 + DAY })])
  assert.deepEqual(result.qsoScores.q2.notices, ["newDay"])
})

test("a repeat contact that hunts a different park is a new reference", async () => {
  const result = await score(POTA, { uuid: "op-1", refs: [] }, [
    qso("W1AW", { uuid: "q1", hunting: ["US-9001"] }),
    qso("W1AW", { uuid: "q2", hunting: ["US-9002"] }),
  ])
  assert.deepEqual(result.qsoScores.q2.notices, ["newRef"])
  assert.deepEqual(tally(result.operationSummary, "hunting")!.huntedRefs, { "US-9001": 1, "US-9002": 1 })
})

test("a repeat contact with no reference yet is not called a new reference", async () => {
  // Dropping every candidate because this contact carries no ref is not news —
  // it is a duplicate the operator has not finished typing. An activation, so
  // the contact is one POTA has a stake in and rules on at all.
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), [qso("W1AW", { uuid: "q1" }), qso("W1AW", { uuid: "q2" })])
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
  assert.equal(result.qsoScores.q2.notices, undefined)
})

test("with no uniquePer axes at all, ANY repeat contact is a duplicate", async () => {
  // BLHA's rule: app-polo declares no scoring block for it, so nothing relaxes
  // a repeat — not a new band, not a new mode, not a new day.
  const BLHA = {
    label: "BLHA",
    activationType: "blhaActivation",
    qsosToActivate: 10,
    uniquePer: [] as const,
    activates: "once" as const,
  }
  const operation = operationActivating("blhaActivation", "BEL 001")
  const result = await score(BLHA, operation, [
    qso("W1AW", { uuid: "q1", band: "20m", mode: "SSB", at: DAY_1 }),
    qso("W1AW", { uuid: "q2", band: "40m", mode: "CW", at: DAY_1 + DAY }),
  ])
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "BEL 001": 1 })
})

test("a program with no hunting side reports no hunting tally", async () => {
  // Several castle and lighthouse awards only recognise activations, which
  // app-polo says by leaving `huntingType` off its Info.
  const BLHA = {
    label: "BLHA",
    activationType: "blhaActivation",
    qsosToActivate: 10,
    activates: "once" as const,
  }
  const result = await score(BLHA, operationActivating("blhaActivation", "BEL 001"), manyCalls(3))
  assert.equal(tally(result.operationSummary, "hunting"), undefined)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "BEL 001": 3 })
})

test("WWFF has no per-ref axis, so a second contact on the same band is a dupe", async () => {
  // WWFF's uniquePer is band/mode/day only: working the same station again on
  // the same band the same day does not count even from a different park.
  const operation = operationActivating("wwffActivation", "KFF-0001")
  const result = await score(WWFF, operation, [
    qso("W1AW", { uuid: "q1", huntingType: "wwff", hunting: ["KFF-9001"] }),
    qso("W1AW", { uuid: "q2", huntingType: "wwff", hunting: ["KFF-9002"] }),
  ])
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
})

// --- 'daily' versus 'once' --------------------------------------------------

test("a 'daily' program's day row reports that day alone", async () => {
  // POTA activates per UTC day: yesterday's ten contacts do not carry into
  // today's progress, so the day row must restart.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, [...manyCalls(6, { at: DAY_1 }), ...manyCalls(3, { at: DAY_1 + DAY })])
  assert.equal(result.daySections.length, 2)
  assert.equal(tally(result.daySections[0].scores, "activation")!.summary, "6/10")
  assert.equal(tally(result.daySections[1].scores, "activation")!.summary, "3/10")
  // The operation row still sees the whole thing.
  assert.equal(tally(result.operationSummary, "activation")!.summary, "9/10")
})

test("a 'once' program's day row reports the running total", async () => {
  // WWFF's 44 contacts accrue across days, so a per-day count would be shown
  // against a threshold it could never reach.
  const operation = operationActivating("wwffActivation", "KFF-0001")
  const result = await score(WWFF, operation, [...manyCalls(6, { at: DAY_1 }), ...manyCalls(3, { at: DAY_1 + DAY })])
  assert.equal(tally(result.daySections[0].scores, "activation")!.summary, "6/44")
  assert.equal(tally(result.daySections[1].scores, "activation")!.summary, "9/44")
})

// --- Rules the hunt-and-activate awards need (A2) ----------------------------

/// WWBOTA: 10 contacts in Slovenia and North Macedonia, 25 everywhere else.
const WWBOTA = {
  label: "WWBOTA",
  activationType: "wwbotaActivation",
  huntingType: "wwbota",
  qsosToActivate: (refs: string[]) => Math.max(...refs.map((r) => (["S5", "Z3"].includes(r.split(/[/-]/)[1]) ? 10 : 25))),
  uniquePer: ["band", "day", "ref"] as const,
  activates: "once" as const,
}

test("the threshold can depend on which reference is being activated", async () => {
  const slovenian = await score(WWBOTA, operationActivating("wwbotaActivation", "B/S5-0001"), manyCalls(3))
  assert.equal(tally(slovenian.operationSummary, "activation")!.summary, "3/10")

  const british = await score(WWBOTA, operationActivating("wwbotaActivation", "B/G-0001"), manyCalls(3))
  assert.equal(tally(british.operationSummary, "activation")!.summary, "3/25")
})

test("activating two bunkers at once takes the HARDER threshold", async () => {
  // Clearing the easy one must not declare the hard one done.
  const operation = operationActivating("wwbotaActivation", "B/S5-0001", "B/G-0001")
  const result = await score(WWBOTA, operation, manyCalls(12))
  const activation = tally(result.operationSummary, "activation")!
  assert.equal(activation.summary, "12/25")
  assert.equal(activation.activated, false)
})

test("a fresh reference on a repeat contact earns ref-to-ref but not the activation", async () => {
  // MOTA and SiOTA: "Doesn't count towards activation, but towards Silo 2 Silo
  // award." The operator already worked this station on this band today.
  const MOTA = {
    label: "MOTA",
    activationType: "motaActivation",
    huntingType: "mota",
    qsosToActivate: 10,
    uniquePer: ["band", "day", "ref"] as const,
    activates: "once" as const,
    freshRefRescuesActivation: false,
  }
  const operation = operationActivating("motaActivation", "X00001")
  const result = await score(MOTA, operation, [
    qso("W1AW", { uuid: "q1", huntingType: "mota", hunting: ["X09001"] }),
    qso("W1AW", { uuid: "q2", huntingType: "mota", hunting: ["X09002"] }),
  ])

  assert.deepEqual(result.qsoScores.q2.notices, ["newRef"])
  assert.equal(result.qsoScores.q2.dupe, undefined)
  // One contact toward the mill, not two...
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { X00001: 1 })
  // ...but both mills hunted (folded into the activation tally's label, not
  // a separate one).
  const sheet = result.scoresheet as { huntedRefs: Record<string, number> }
  assert.deepEqual(sheet.huntedRefs, { X09001: 1, X09002: 1 })
})

test("WWBOTA is the exception: a fresh bunker does advance the activation", async () => {
  const operation = operationActivating("wwbotaActivation", "B/G-0001")
  const result = await score(WWBOTA, operation, [
    qso("W1AW", { uuid: "q1", huntingType: "wwbota", hunting: ["B/G-9001"] }),
    qso("W1AW", { uuid: "q2", huntingType: "wwbota", hunting: ["B/G-9002"] }),
  ])
  assert.deepEqual(result.qsoScores.q2.notices, ["newRef"])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "B/G-0001": 2 })
})

// --- Different callsigns, not contacts -------------------------------------
// HOTA and PPOTA: five contacts with five DIFFERENT callsigns in a UTC day.

const PPOTA = {
  label: "PPOTA",
  activationType: "ppotaActivation",
  huntingType: "ppota",
  qsosToActivate: 5,
  allowsMultipleReferences: true,
  uniquePer: ["day", "ref"] as const,
  activates: "daily" as const,
  distinctCallsPerDay: true,
}

test("a station at two references is one callsign toward the activation", async () => {
  const operation = operationActivating("ppotaActivation", "PPAR-0004")
  const result = await score(PPOTA, operation, [qso("LU2AAA", { uuid: "q1", huntingType: "ppota", hunting: ["PPAR-0100", "PPAR-0101"] })])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "PPAR-0004": 1 })
  // Both references are still hunted.
  assert.deepEqual((result.scoresheet as { huntedRefs: Record<string, number> }).huntedRefs, { "PPAR-0100": 1, "PPAR-0101": 1 })
})

test("a station worked at a reference and again with none is a duplicate", async () => {
  const operation = operationActivating("ppotaActivation", "PPAR-0004")
  const result = await score(PPOTA, operation, [
    qso("LU2AAA", { uuid: "q1", huntingType: "ppota", hunting: ["PPAR-0100"] }),
    qso("LU2AAA", { uuid: "q2", at: DAY_1 + 60_000 }),
  ])
  assert.equal(result.qsoScores.q2.dupe, true)
  assert.deepEqual(result.qsoScores.q2.alerts, ["duplicate"])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "PPAR-0004": 1 })
  assert.equal(tally(result.operationSummary, "activation")!.duplicates, 1)
})

test("a station worked again on a band or mode the program makes fresh is a good contact, but no new callsign", async () => {
  // HOTA: contacts are unique per band, mode, day and site, as in POTA, and
  // the activation still needs five different stations.
  const HOTA = { ...PPOTA, activationType: "hotaActivation", huntingType: "hota", uniquePer: ["band", "mode", "day", "ref"] as const }
  const operation = operationActivating("hotaActivation", "G-0001")
  const result = await score(HOTA, operation, [
    qso("W1AW", { uuid: "q1" }),
    qso("W1AW", { uuid: "q2", band: "40m" }),
    qso("W1AW", { uuid: "q3", mode: "CW" }),
    qso("W1AW", { uuid: "q4" }),
  ])
  assert.notEqual(result.qsoScores.q2.dupe, true)
  assert.deepEqual(result.qsoScores.q2.notices, ["newBand"])
  assert.deepEqual(result.qsoScores.q3.notices, ["newMode"])
  assert.equal(result.qsoScores.q2.value, 0)
  assert.equal(result.qsoScores.q4.dupe, true)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "G-0001": 1 })
})

test("the same station at a new reference keeps its hunting credit, and adds no callsign", async () => {
  const operation = operationActivating("ppotaActivation", "PPAR-0004")
  const result = await score(PPOTA, operation, [
    qso("LU2AAA", { uuid: "q1", huntingType: "ppota", hunting: ["PPAR-0100"] }),
    qso("LU2AAA", { uuid: "q2", at: DAY_1 + 60_000, huntingType: "ppota", hunting: ["PPAR-0101"] }),
  ])
  assert.notEqual(result.qsoScores.q2.dupe, true)
  assert.deepEqual(result.qsoScores.q2.notices, ["newRef"])
  assert.equal(result.qsoScores.q2.value, 1)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "PPAR-0004": 1 })
})

test("five different callsigns activate; the same callsign counts again on a new UTC day", async () => {
  const operation = operationActivating("ppotaActivation", "PPAR-0004")
  const calls = ["LU2AAA", "LU3BBB", "CX1CCC", "EA4DDD", "LW5ECI"]
  const result = await score(PPOTA, operation, [
    ...calls.map((call, i) => qso(call, { at: DAY_1 + i * 60_000 })),
    ...calls.map((call, i) => qso(call, { at: DAY_1 + DAY + i * 60_000 })),
  ])
  assert.deepEqual(
    result.daySections.map((d) => tally(d.scores, "activation")!.activated),
    [true, true],
  )
})

test("each operator's share counts callsigns too", async () => {
  const operation = { ...operationActivating("ppotaActivation", "PPAR-0004"), stationCall: "LU1ABC" }
  const result = await score(PPOTA, operation, [qso("LU2AAA", { uuid: "q1", operator: "LU9XYZ", huntingType: "ppota", hunting: ["PPAR-0100", "PPAR-0101"] })])
  assert.deepEqual((result.scoresheet as { operatorRefs: Record<string, Record<string, number>> }).operatorRefs, {
    "PPAR-0004": { LU9XYZ: 1 },
  })
})

test("without the rule, the two-park station still counts twice", async () => {
  const operation = operationActivating("ppotaActivation", "PPAR-0004")
  const result = await score({ ...PPOTA, distinctCallsPerDay: false }, operation, [
    qso("LU2AAA", { uuid: "q1", huntingType: "ppota", hunting: ["PPAR-0100", "PPAR-0101"] }),
  ])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "PPAR-0004": 2 })
})

// --- Moving between references ---------------------------------------------
// A `break` can put the operation at another reference, and an activation
// counts the contacts made FROM its reference. Judged against the whole log,
// every station worked at the last stop reads as a duplicate at this one and
// earns it nothing — an operator working the same ten regulars at each park
// of a rove is told none of the later parks is activated.

const HOUR = 3600_000

/// A log that moves: each stop is the hour it starts at and what it activates.
function stops(type: string, ...refsByHour: string[][]) {
  const operations = refsByHour.map((refs) => operationActivating(type, ...refs))
  const segments = operations.map((operation, i) => ({ fromMillis: i === 0 ? -1 : DAY_1 + i * HOUR, operation }))
  return { operation: operations[operations.length - 1], segments }
}

test("a station worked at the last park is a fresh contact at this one", async () => {
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "first" }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second" })], segments)
  const verdict = result.qsoScores["second"]
  assert.equal(verdict.value, 1)
  assert.equal(verdict.alerts, undefined)
  // Same call, band and mode, so core calls it a duplicate unless told not to.
  assert.equal(verdict.dupe, false)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1, "US-0002": 1 })
})

test("the same ten stations activate each park of a rove", async () => {
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const result = await score(POTA, operation, [...manyCalls(10), ...manyCalls(10, { at: DAY_1 + HOUR })], segments)
  const activation = tally(result.operationSummary, "activation")!
  assert.deepEqual(activation.activatedRefs, { "US-0001": 10, "US-0002": 10 })
  assert.equal(activation.activated, true)
  assert.equal(activation.duplicates, 0)
})

test("back at the first park, a station already worked there is a duplicate again", async () => {
  // The history is the reference's, not the stretch's: leaving and coming
  // back must not let a station count twice for one park in a day.
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"], ["US-0001"])
  const result = await score(
    POTA,
    operation,
    [qso("W1AW", { uuid: "first" }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second" }), qso("W1AW", { at: DAY_1 + 2 * HOUR, uuid: "third" })],
    segments,
  )
  assert.deepEqual(result.qsoScores["third"].alerts, ["duplicate"])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1, "US-0002": 1 })
})

test("a reference carried across the break is not credited twice, and the new park still counts", async () => {
  // A trail runs through both parks. To the trail this station is a repeat;
  // to the second park it is a first contact, and the row says so.
  const { operation, segments } = stops("potaActivation", ["US-TRAIL", "US-0001"], ["US-TRAIL", "US-0002"])
  const result = await score(POTA, operation, [qso("W1AW", { uuid: "first" }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second" })], segments)
  const verdict = result.qsoScores["second"]
  assert.equal(verdict.dupe, false)
  assert.equal(verdict.alerts, undefined)
  assert.equal(verdict.value, 1)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-TRAIL": 1, "US-0001": 1, "US-0002": 1 })
})

test("a first contact from a new reference is cleared even where a fresh ref rescues nothing", async () => {
  // MOTA holds that a station already worked from this mill today is a
  // repeat whatever it hands over. That says nothing about the next mill.
  const MOTA = { ...POTA, activationType: "motaActivation", huntingType: "mota", freshRefRescuesActivation: false }
  const { operation, segments } = stops("motaActivation", ["X00001"], ["X00002"])
  const result = await score(MOTA, operation, [qso("W1AW", { uuid: "first" }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second" })], segments)
  assert.equal(result.qsoScores["second"].dupe, false)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { X00001: 1, X00002: 1 })
})

test("a callsign counted at the last reference counts again at this one", async () => {
  // PPOTA asks five different callsigns per reference, not per operation.
  const { operation, segments } = stops("ppotaActivation", ["PPAR-0004"], ["PPAR-0005"])
  const result = await score(PPOTA, operation, [qso("LU2AAA", { uuid: "first" }), qso("LU2AAA", { at: DAY_1 + HOUR, uuid: "second" })], segments)
  // `false`, not merely "not true": silent, core's duplicate stands on the row.
  assert.equal(result.qsoScores["second"].dupe, false)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "PPAR-0004": 1, "PPAR-0005": 1 })
})

test("a first contact from the next reference is cleared whichever reference is listed first", async () => {
  // The trail has worked this station, at a mill it hunted then; under MOTA's
  // rule that repeat is one it says nothing about. Read off the trail alone,
  // the row stays silent and core strikes a contact the second mill counted.
  const MOTA = { ...POTA, activationType: "motaActivation", huntingType: "mota", freshRefRescuesActivation: false }
  for (const order of [(trail: string, mill: string) => [trail, mill], (trail: string, mill: string) => [mill, trail]]) {
    const { operation, segments } = stops("motaActivation", order("X-TRAIL", "X00001"), order("X-TRAIL", "X00002"))
    const result = await score(
      MOTA,
      operation,
      [qso("W1AW", { uuid: "first", huntingType: "mota", hunting: ["X09001"] }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second" })],
      segments,
    )
    assert.equal(result.qsoScores["second"].dupe, false, `listed as ${order("trail", "mill").join(", ")}`)
  }
})

test("one reference's news reaches the row whichever reference is listed first", async () => {
  // The trail worked this station an hour ago, at a mill it hunted then, and
  // under MOTA's rule has nothing to say about the repeat. The mill worked it
  // yesterday and counts today's as a new day. Read off the first reference
  // that counts the contact, the row is silent with the trail listed first,
  // and core strikes a contact the mill credited.
  const MOTA = { ...POTA, activationType: "motaActivation", huntingType: "mota", freshRefRescuesActivation: false }
  for (const order of [(trail: string, mill: string) => [trail, mill], (trail: string, mill: string) => [mill, trail]]) {
    const { operation, segments } = stops("motaActivation", ["X00002"], ["X-TRAIL", "X00001"], order("X-TRAIL", "X00002"))
    const result = await score(
      MOTA,
      operation,
      [
        qso("W1AW", { at: DAY_1 - HOUR, uuid: "yesterday" }),
        qso("W1AW", { at: DAY_1 + HOUR, uuid: "hunted", huntingType: "mota", hunting: ["X09001"] }),
        qso("W1AW", { at: DAY_1 + 2 * HOUR, uuid: "back" }),
      ],
      segments,
    )
    assert.deepEqual(result.qsoScores["back"].notices, ["newDay"], `listed as ${order("trail", "mill").join(", ")}`)
  }
})

test("a park-to-park contact repeated from the next park is a park-to-park contact again", async () => {
  // Each park's log stands on its own, so the same station at the same park
  // is a P2P contact for both of ours.
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const result = await score(
    POTA,
    operation,
    [qso("W1AW", { uuid: "first", hunting: ["US-9001"] }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "second", hunting: ["US-9001"] })],
    segments,
  )
  assert.equal(result.qsoScores["second"].value, 2)
  assert.equal(result.qsoScores["second"].alerts, undefined)
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001": 1, "US-0002": 1 })
})

test("a reference spelled with the record's own separators still finds its history", async () => {
  // An imported reference is kept as written. Packed raw, `US-0001,X` unpacks
  // as two references and `US|9001` shifts every field after it: the park
  // never sees its own contacts again, and every repeat counts.
  const result = await score(POTA, operationActivating("potaActivation", "US-0001,X"), [
    qso("W1AW", { uuid: "first", hunting: ["US|9001"] }),
    qso("W1AW", { at: DAY_1 + HOUR, uuid: "second", hunting: ["US|9001"] }),
  ])
  assert.deepEqual(result.qsoScores["second"].alerts, ["duplicate"])
  assert.deepEqual(tally(result.operationSummary, "activation")!.activatedRefs, { "US-0001,X": 1 })
})

test("the call being typed at a new park is not warned about as a duplicate", async () => {
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const hook = contestScorer(activityScorer(POTA), { scope: { refTypes: ["potaActivation", "pota"] } })
  const log = [qso("W1AW", { uuid: "first" })]
  const live = await hook.scoreQso!(
    { operation, ref: (operation.refs as Record<string, JSONValue>[])[0], segments, qso: qso("W1AW", { at: DAY_1 + HOUR }) },
    { ...ctx, getQsos: async () => log },
  )
  assert.deepEqual(live.alerts, [])
  assert.equal(live.dupe, false)
})

// The entry row sends the CURRENT stretch with every candidate. One that
// states its time is a contact filed at that time, and saving it scores it in
// the stretch the time falls in: judged from the current park, the warning
// while editing disagrees with the row the save produces.
function liveAt(operation: Record<string, JSONValue>, segments: OperationSegmentPayload[], log: Record<string, JSONValue>[]) {
  const hook = contestScorer(activityScorer(POTA), { scope: { refTypes: ["potaActivation", "pota"] } })
  return (candidate: Record<string, JSONValue>, excludeUuid?: string) =>
    hook.scoreQso!(
      { operation, ref: (operation.refs as Record<string, JSONValue>[])[0], segments, qso: candidate, excludeUuid },
      { ...ctx, getQsos: async () => log },
    )
}

test("a contact edited from the last park is judged at that park, not the current one", async () => {
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const live = liveAt(operation, segments, [qso("W1AW", { uuid: "first" }), qso("K1ABC", { at: DAY_1 + 60_000, uuid: "edited" })])
  // The second contact at the first park, its call corrected to W1AW.
  const verdict = await live(qso("W1AW", { at: DAY_1 + 60_000, uuid: "edited" }), "edited")
  assert.deepEqual(verdict.alerts, ["duplicate"])
})

test("a late contact timed at the last park is no duplicate of one made at this park", async () => {
  const { operation, segments } = stops("potaActivation", ["US-0001"], ["US-0002"])
  const live = liveAt(operation, segments, [qso("W1AW", { at: DAY_1 + HOUR, uuid: "here" })])
  const verdict = await live(qso("W1AW", { at: DAY_1 + 60_000 }))
  assert.deepEqual(verdict.alerts, [])
  assert.equal(verdict.dupe, false)
})

test("a contact timed in a stretch the activity was not running for gets no verdict", async () => {
  // The batch pass skips it, so a live `dupe: false` here would clear core's
  // warning on a contact this scorer will never score. Asked of a scorer that
  // rules on whatever it is handed: the harness is what keeps the contact from
  // it, and an activity scorer's own silence about a contact with no
  // reference would hide a harness that handed it over.
  const park = operationActivating("potaActivation", "US-0001")
  const segments = [
    { fromMillis: -1, operation: { uuid: "op-1", refs: [] } },
    { fromMillis: DAY_1 + HOUR, operation: park },
  ]
  const opinionated = contestScorer(
    {
      startScoresheet: () => ({}),
      scoreQso: ({ scoresheet }) => ({ scoresheet, score: { value: 1, dupe: false } }),
      summarizeScore: () => ({}),
    },
    { scope: { refTypes: ["potaActivation"] } },
  )
  const live = (at: number) =>
    opinionated.scoreQso!(
      { operation: park, ref: (park.refs as Record<string, JSONValue>[])[0], segments, qso: qso("W1AW", { at }) },
      { ...ctx, getQsos: async () => [] },
    )
  assert.deepEqual(await live(DAY_1 + 60_000), { notices: [], alerts: [] })
  assert.equal((await live(DAY_1 + HOUR)).dupe, false)
})

// --- What the operator reads ------------------------------------------------

test("the label is singular for one contact", async () => {
  // Explicit ternaries, because i18next's `count` pluralization needs
  // Intl.PluralRules and QuickJS has none — so this is the only thing keeping
  // the panel from reading "1 QSOs".
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), manyCalls(1))
  assert.equal(tally(result.operationSummary, "activation")!.label, "POTA: 1 activation QSO")
})

test("the label is plural for more than one", async () => {
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), manyCalls(2))
  assert.equal(tally(result.operationSummary, "activation")!.label, "POTA: 2 activation QSOs")
})

test("a hunting-only operation reads as references hunted, by default wording", async () => {
  // No activation ref at all — nothing to fold the P2P line into, so this is
  // its own tally with the generic default noun (a program can override it,
  // see the next test).
  const result = await score(POTA, { uuid: "op-1", refs: [] }, [qso("W1AW", { hunting: ["US-9001"] }), qso("K1ABC", { hunting: ["US-9002"] })])
  assert.equal(tally(result.operationSummary, "hunting")!.label, "POTA: 2 references hunted")
})

test("refNoun/refNounPlural/p2pLabel customize the wording", async () => {
  const POTA_WITH_NOUNS = { ...POTA, refNoun: "park", refNounPlural: "parks", p2pLabel: "P2P" }

  const huntingOnly = await score(POTA_WITH_NOUNS, { uuid: "op-1", refs: [] }, [qso("W1AW", { hunting: ["US-9001"] })])
  assert.equal(tally(huntingOnly.operationSummary, "hunting")!.label, "POTA: 1 park hunted")

  const operation = operationActivating("potaActivation", "US-0001")
  const activating = await score(POTA_WITH_NOUNS, operation, [qso("W1AW", { hunting: ["US-9001", "US-9002"] })])
  assert.equal(tally(activating.operationSummary, "activation")!.label, "POTA: 2 activation QSOs, 2 P2P QSOs")
})

test("a function-valued refNoun/p2pLabel resolves through the activity's OWN ctx, not a fixed string", async () => {
  // This is how a real activity supplies its noun (the catalog's `ham2k-pota`
  // resolves 'park'/'P2P' through its own translator) — a raw string would be
  // untranslatable, so the resolver must actually call the function with the
  // ctx it was handed, not just accept the plain-string branch tested above.
  const seenCtx: HookContext[] = []
  const POTA_WITH_FN_NOUNS = {
    ...POTA,
    refNoun: (c: HookContext) => {
      seenCtx.push(c)
      return c.locale === "es" ? "parque" : "park"
    },
    refNounPlural: (c: HookContext) => (c.locale === "es" ? "parques" : "parks"),
    p2pLabel: () => "P2P",
  }

  const esCtx: HookContext = { online: false, locale: "es" }
  const refTypes = [POTA_WITH_FN_NOUNS.activationType, POTA_WITH_FN_NOUNS.huntingType]
  const hook = contestScorer(activityScorer(POTA_WITH_FN_NOUNS), { scope: { refTypes } })
  const result = await hook.scoreQsos({ operation: { uuid: "op-1", refs: [] }, qsos: [qso("W1AW", { hunting: ["US-9001"] })] }, esCtx)

  assert.equal(tally(result.operationSummary, "hunting")!.label, "POTA: 1 parque cazado")
  assert.equal(seenCtx[0]?.locale, "es")
})

test("a single park still gets its own progress line", async () => {
  // The operation-info panel's per-day rows show this line instead of a
  // `summary` badge beside the label, so a single-park operation needs one
  // too — not just the n-fer case.
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), manyCalls(3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 3/10")
})

test("an n-fer does get one, marking which parks are short", async () => {
  const operation = operationActivating("potaActivation", "US-0001", "US-0002")
  const result = await score(POTA, operation, manyCalls(3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 3/10\n❌ US-0002: 3/10")
})

// --- Operators --------------------------------------------------------------
// A multi-op activation owes each operator their own ten contacts; a park at
// 12 can still leave one operator short, and that is what the operator row
// exists to say.

const NBSP4 = "\u00A0".repeat(4)

/// Distinct callsigns logged by one operator, offset so two operators' batches
/// never collide on a hunter call.
function callsBy(operator: string | undefined, n: number, from = 0, opts: Parameters<typeof qso>[1] = {}) {
  return Array.from({ length: n }, (_, i) => qso(`W${from + i}AAA`, { ...opts, operator }))
}

function clubActivating(...refs: string[]): Record<string, JSONValue> {
  return { ...operationActivating("potaActivation", ...refs), stationCall: "K4X" }
}

test("guest operators each get their own progress under the park", async () => {
  const result = await score(POTA, clubActivating("US-0001"), [...callsBy("N0B", 5), ...callsBy("N0A", 2, 100)])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 7/10\n${NBSP4}N0A 2/10 · N0B 5/10`)
})

test("an operator can be done while the park's other operator is still short", async () => {
  const result = await score(POTA, clubActivating("US-0001"), [...callsBy("N0A", 10), ...callsBy("N0B", 3, 100)])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `✅ **US-0001: 13**\n${NBSP4}N0A ✓ · N0B 3/10`)
})

test("every park of an n-fer gets its own operator row", async () => {
  const result = await score(POTA, clubActivating("US-0001", "US-0002"), callsBy("N0A", 4))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 4/10\n${NBSP4}N0A 4/10\n❌ US-0002: 4/10\n${NBSP4}N0A 4/10`)
})

test("an operator running their own call gets no operator row", async () => {
  // The ordinary single-op activation — the park's line already says it all.
  // Case and whitespace don't make a second operator: a WSJT-X capture keeps
  // whatever the datagram spelled.
  const operation = { ...operationActivating("potaActivation", "US-0001"), stationCall: "N0A" }
  const result = await score(POTA, operation, [...callsBy("N0A", 3), ...callsBy(" n0a ", 2, 100)])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 5/10")
})

test("the station call is listed beside a guest once there is one", async () => {
  const result = await score(POTA, clubActivating("US-0001"), [...callsBy("K4X", 3), ...callsBy("N0A", 1, 100)])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 4/10\n${NBSP4}K4X 3/10 · N0A 1/10`)
})

test("a contact with no operator counts for the park and for no operator", async () => {
  // Attributing it to the station call would credit a person who may never
  // have been at the key.
  const result = await score(POTA, clubActivating("US-0001"), [...callsBy(undefined, 4), ...callsBy("N0A", 2, 100)])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 6/10\n${NBSP4}N0A 2/10`)
})

test("a hunter repeated by a second operator is the station's duplicate, not that operator's credit", async () => {
  const result = await score(POTA, clubActivating("US-0001"), [qso("W1AW", { operator: "N0A" }), qso("W1AW", { operator: "N0B", at: DAY_1 + 60_000 })])
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 1/10\n${NBSP4}N0A 1/10`)
})

test("an operator's day row counts that day alone, like the park's", async () => {
  const result = await score(POTA, clubActivating("US-0001"), [...callsBy("N0A", 6, 0, { at: DAY_1 }), ...callsBy("N0A", 3, 0, { at: DAY_1 + DAY })])
  assert.equal(tally(result.daySections[1].scores, "activation")!.longSummary, `❌ US-0001: 3/10\n${NBSP4}N0A 3/10`)
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 9/10\n${NBSP4}N0A 9/10`)
})

test("a program can opt out of the operator breakdown", async () => {
  const result = await score({ ...POTA, tracksOperators: false }, clubActivating("US-0001"), callsBy("N0A", 3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 3/10")
})

test("an operator running their own call portable is not a guest", async () => {
  // Operation Details fills the operator with the profile's own call when the
  // station call carries a suffix, so this is every solo /P activation.
  const operation = { ...operationActivating("potaActivation", "DL-0001"), stationCall: "DL1ABC/P" }
  const result = await score(POTA, operation, callsBy("DL1ABC", 3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ DL-0001: 3/10")
})

test("an operator named among several station calls is not a guest", async () => {
  const operation = { ...operationActivating("potaActivation", "US-0001"), stationCall: "K4X, N0A" }
  const result = await score(POTA, operation, callsBy("N0A", 3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 3/10")
})

test("an operator with no station call to compare against is not a guest", async () => {
  // Stamping needs a named operator, and nothing else names the station, so
  // this is a solo operator; calling them a guest gives them a row of their own.
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), callsBy("N0A", 3))
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, "❌ US-0001: 3/10")
})

test("a guest is judged against the station call in effect for the contact, not the current one", async () => {
  // Day 1 runs club call K4X with N0A at the key; day 2 N0A signs their own
  // call. Judged against today's call, day 1's guest would vanish.
  const day1 = clubActivating("US-0001")
  const day2 = { ...day1, stationCall: "N0A" }
  const segments = [
    { fromMillis: -1, operation: day1 },
    { fromMillis: DAY_1 + DAY, operation: day2 },
  ]
  const qsos = [...callsBy("N0A", 4, 0, { at: DAY_1 }), ...callsBy("N0A", 3, 0, { at: DAY_1 + DAY })]
  const result = await score(POTA, day2, qsos, segments)
  assert.equal(tally(result.daySections[0].scores, "activation")!.longSummary, `❌ US-0001: 4/10\n${NBSP4}N0A 4/10`)
  assert.equal(tally(result.daySections[1].scores, "activation")!.longSummary, "❌ US-0001: 3/10")
  assert.equal(tally(result.operationSummary, "activation")!.longSummary, `❌ US-0001: 7/10\n${NBSP4}N0A 7/10`)
})

// --- Shape ------------------------------------------------------------------

test("an operation that activates nothing reports only the hunting tally", async () => {
  const result = await score(POTA, { uuid: "op-1", refs: [] }, [qso("W1AW", { hunting: ["US-9001"] })])
  assert.equal(tally(result.operationSummary, "activation"), undefined)
  assert.equal(tally(result.operationSummary, "hunting")!.total, 1)
})

test("an operation with no activity references at all reports nothing", async () => {
  const result = await score(POTA, { uuid: "op-1", refs: [] }, [qso("W1AW")])
  assert.deepEqual(result.operationSummary, {})
})

test("the running scoresheet is a valid checkpoint", async () => {
  // The core snapshots it as JSON between passes; a Set or a Map here would
  // survive the fold and then vanish on resume.
  const operation = operationActivating("potaActivation", "US-0001")
  const result = await score(POTA, operation, manyCalls(3))
  assert.deepEqual(JSON.parse(JSON.stringify(result.scoresheet)), result.scoresheet)
})

// --- Saying so, rather than staying silent ---------------------------------
//
// The host runs core scoring (call+band+mode dupes, DXCC, bands) under every
// operation, and lets its worked-before verdict stand for any QSO no other
// scorer has RULED on (docs/design/contests.md §5.1). Silence therefore has to
// mean "no opinion" and nothing else: where this scorer has decided a contact
// counts, it has to say so, or core calls that contact a duplicate over the top
// of the credit just awarded.

test("a contact worked before that this scorer CREDITS says so with dupe: false", async () => {
  // Worked at a park this morning; he has packed up, and this contact carries
  // no reference. The ref axis keeps no candidate, and there is no `newRef` to
  // report either — the one path where this scorer credits a QSO while having
  // no notice to describe it with. Silent, the host reads that as no opinion
  // and lets core call the contact a duplicate.
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), [
    qso("W1AW", { hunting: ["US-1234"] }),
    qso("W1AW", { at: DAY_1 + 3600_000, uuid: "bare" }),
  ])
  const verdict = result.qsoScores["bare"]
  assert.equal(verdict.dupe, false)
  assert.equal(verdict.notices, undefined)
  assert.ok(verdict.value > 0, "the contact is credited, which is why core must not strike it")
})

test("a duplicate says so too", async () => {
  const result = await score(POTA, operationActivating("potaActivation", "US-0001"), [qso("W1AW"), qso("W1AW", { at: DAY_1 + 3600_000, uuid: "again" })])
  assert.equal(result.qsoScores["again"].dupe, true)
  assert.deepEqual(result.qsoScores["again"].alerts, ["duplicate"])
})

// A station this scorer has never seen is NOT a station it can clear: it folds
// only the segments it was running for, so an unknown call may well have been
// worked in a stretch it skipped. Core holds the whole log, so silence here
// hands the question to the scorer that can answer it.
// The ordinary chaser: the operation activates nothing, so a bare repeat
// contact earns this scorer zero. A ruling there would strip core's duplicate
// — the only warning that operator gets — off a contact nobody credited.
test("a contact this scorer credits nothing for makes no claim about it", async () => {
  const result = await score(POTA, { refs: [] }, [qso("W1AW", { hunting: ["US-1234"] }), qso("W1AW", { at: DAY_1 + 3600_000, uuid: "bare" })])
  const verdict = result.qsoScores["bare"]
  assert.equal(verdict.value, 0)
  assert.equal(verdict.dupe, undefined, "silence hands the question to the scorer holding the whole log")
})

// The same chaser in a QSO Party: a station worked yesterday with no park
// reference is spotted again today. POTA reached the spots board only because
// some OTHER spot carried a park, and a `newDay` from it un-strikes a spot the
// party scorer calls a duplicate, coloured as if it were worth working.
test("a contact this scorer credits nothing for gets no notice, and no duplicate either", async () => {
  const result = await score(POTA, { refs: [] }, [
    qso("W1AW"),
    qso("W1AW", { at: DAY_1 + 3600_000, uuid: "sameDay" }),
    qso("W1AW", { at: DAY_1 + DAY, uuid: "nextDay" }),
    qso("W1AW", { at: DAY_1 + DAY, band: "40m", uuid: "newBand" }),
  ])
  for (const uuid of ["sameDay", "nextDay", "newBand"]) {
    const verdict = result.qsoScores[uuid]
    assert.equal(verdict.notices, undefined, `${uuid}: no worked-before news from a scorer with no stake`)
    assert.equal(verdict.alerts, undefined, `${uuid}: nor a duplicate, which is core's call to make`)
    assert.equal(verdict.dupe, undefined, uuid)
  }
})

// The guard is the stake, not the operation: a chaser who HUNTS a park still
// hears that the station is new today.
test("a chaser hunting a reference still hears newDay", async () => {
  const result = await score(POTA, { refs: [] }, [
    qso("W1AW", { hunting: ["US-1234"] }),
    qso("W1AW", { at: DAY_1 + DAY, hunting: ["US-1234"], uuid: "nextDay" }),
  ])
  assert.deepEqual(result.qsoScores["nextDay"].notices, ["newDay"])
})

// SiOTA and MOTA hold that a repeat contact does not advance an activation
// even when it hands over a silo the station had not given before. A contact
// bringing no reference at all is worth less than that, so this scorer has
// nothing to say about it and core's duplicate rule is left standing.
test("a program where a fresh ref does not rescue activation rules on nothing", async () => {
  const SIOTA = { ...POTA, freshRefRescuesActivation: false }
  const result = await score(SIOTA, operationActivating("potaActivation", "US-0001"), [
    qso("W1AW", { hunting: ["US-1234"] }),
    qso("W1AW", { at: DAY_1 + 3600_000, uuid: "bare" }),
  ])
  assert.equal(result.qsoScores["bare"].dupe, undefined)
})

// The one ruling made with no prior contact in hand. A station this scorer has
// never seen may still be in the log: the harness skips the stretches an
// activity was not running for, and core, which holds them, calls the contact
// a duplicate of one made on the drive in. Nothing made in such a stretch was
// made from this park, so the first contact from it counts and has to say so.
test("a first contact from a reference is cleared, even of a station worked in a stretch this scorer skipped", async () => {
  const park = operationActivating("potaActivation", "US-0001")
  const segments = [
    { fromMillis: -1, operation: { uuid: "op-1", refs: [] } },
    { fromMillis: DAY_1 + HOUR, operation: park },
  ]
  const result = await score(POTA, park, [qso("W1AW", { uuid: "driving" }), qso("W1AW", { at: DAY_1 + HOUR, uuid: "parked" })], segments)
  assert.equal(result.qsoScores["driving"], undefined, "not this scorer's contact at all")
  assert.equal(result.qsoScores["parked"].dupe, false)
  assert.equal(result.qsoScores["parked"].value, 1)
})

// A chaser has no reference to be making a first contact from, and its unseen
// stations may have been worked in a stretch it skipped: core's call to make.
test("a chaser's first contact with a station stays silent", async () => {
  const result = await score(POTA, { uuid: "op-1", refs: [] }, [qso("W1AW", { uuid: "first", hunting: ["US-9001"] })])
  assert.equal(result.qsoScores["first"].value, 1)
  assert.equal(result.qsoScores["first"].dupe, undefined)
})

test("the live paths carry the ruling, not just the batch", async () => {
  const hook = contestScorer(activityScorer(POTA), { scope: { refTypes: ["potaActivation", "pota"] } })
  const operation = operationActivating("potaActivation", "US-0001")
  const args = {
    operation,
    ref: (operation.refs as Record<string, JSONValue>[])[0],
    resumeFrom: undefined as unknown as JSONValue,
  }
  // Cold cache with no log reachable: a first contact from the park.
  const fresh = await hook.scoreQso!({ ...args, qso: qso("W1AW") }, ctx)
  assert.equal(fresh.dupe, false)

  // Resuming from a sheet that already holds the station, contacted at a park.
  const priorSheet = (await score(POTA, operation, [qso("W1AW", { hunting: ["US-1234"] })])).scoresheet
  const known = await hook.scoreQso!({ ...args, resumeFrom: priorSheet, qso: qso("W1AW", { uuid: "bare" }) }, ctx)
  assert.equal(known.dupe, false, "a live verdict says the dupe test ran, as the batch one does")
})

// --- Keys are whatever was logged --------------------------------------------
// Calls and references key plain objects, and an imported log can hold any
// spelling. Read as a plain property, `constructor` is the Object function and
// `__proto__` the prototype: the pass throws, or a write lands on the
// prototype every extension shares.

const inheritedNames = ["__proto__", "constructor", "toString", "hasOwnProperty", "valueOf"]

test("a call or reference spelled like an inherited name is scored like any other", async () => {
  const before = Object.getOwnPropertyNames(Object.prototype).sort()
  for (const rules of [POTA, PPOTA]) {
    const activation = rules.activationType
    const hunting = rules.huntingType
    const qsos = inheritedNames.flatMap((name, i) => [
      qso(name, { uuid: `${name}-1`, at: DAY_1 + i * 60_000, huntingType: hunting, hunting: [name] }),
      qso(name, { uuid: `${name}-2`, at: DAY_1 + i * 60_000 + 1000, huntingType: hunting, hunting: [name], operator: "W1AW" }),
    ])
    const result = await score(rules, operationActivating(activation, ...inheritedNames), qsos)
    for (const name of inheritedNames) {
      assert.equal(result.qsoScores[`${name}-1`].dupe, false, `${rules.label}: ${name} worked once`)
      assert.deepEqual(result.qsoScores[`${name}-2`].alerts, ["duplicate"], `${rules.label}: ${name} worked twice`)
    }
    const sheet = result.scoresheet as { workedByCall: object; huntedRefs: Record<string, number>; activatedRefs: object }
    assert.deepEqual(Object.keys(sheet.workedByCall).sort(), [...inheritedNames].sort())
    assert.deepEqual(Object.keys(sheet.activatedRefs).sort(), [...inheritedNames].sort())
    assert.equal(sheet.huntedRefs["constructor"], 1)
    assert.equal(Object.getPrototypeOf(sheet.workedByCall), Object.prototype)
  }
  assert.deepEqual(Object.getOwnPropertyNames(Object.prototype).sort(), before)
})
