// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import { test } from "node:test"
import assert from "node:assert/strict"

import { annotateCallsign } from "./annotate.ts"
import { resolveGuess } from "./resolveGuess.ts"

test("annotateCallsign resolves a DXCC entity flag for a plain callsign", () => {
  // W1AW -> United States.
  const result = annotateCallsign("W1AW") as { flag?: string; entityPrefix?: string }

  assert.equal(result.entityPrefix, "K")
  assert.equal(result.flag, "🇺🇸")
})

test("annotateCallsign resolves a different flag for a different country's callsign", () => {
  // G0ABC -> England, its own DXCC entity distinct from Scotland/Wales, with
  // its own subdivision flag emoji rather than the UK's.
  const result = annotateCallsign("G0ABC") as { flag?: string; entityPrefix?: string }

  assert.equal(result.entityPrefix, "G")
  assert.equal(result.flag, "🏴󠁧󠁢󠁥󠁮󠁧󠁿")
})

test("annotateCallsign leaves flag unset for an unresolvable callsign", () => {
  const result = annotateCallsign("XX") as { flag?: string }
  assert.equal(result.flag, undefined)
})

test("annotateCallsign resolves the operator's ITU region and country code (HALO-52)", () => {
  const result = annotateCallsign("W1AW") as { ituRegion?: number; countryCode?: string }
  assert.equal(result.ituRegion, 2)
  assert.equal(result.countryCode, "us")
})

test("annotateCallsign leaves ituRegion/countryCode unset for an unresolvable callsign", () => {
  const result = annotateCallsign("XX") as { ituRegion?: number; countryCode?: string }
  assert.equal(result.ituRegion, undefined)
  assert.equal(result.countryCode, undefined)
})

// A station signing a call-area digit is outside the call area its license
// address is in; reading it as home lets that address place it.
test("annotateCallsign reads a call-area digit as away from home, like /P", () => {
  for (const call of ["KI2D/4", "KI2D/P"]) {
    assert.equal(annotateCallsign(call).locationScope, "portable", call)
  }
  assert.equal(annotateCallsign("KI2D").locationScope, "qth")
  assert.equal(annotateCallsign("EA3/KI2D").locationScope, "prefixed")
})

// lib-callsigns lists no PM among its known indicators, so a check of
// `indicators` alone would read a parachute-mobile station as at home.
test("annotateCallsign reads /PM as away from home, though lib-callsigns does not know it", () => {
  assert.equal(annotateCallsign("KI2D/PM").locationScope, "portable")
})

// The call-info lines tag the station with how it is operating ("Portable",
// "🚢 Maritime Mobile") from the settled guess, so the indicator has to
// survive resolveGuess's merge — not just appear on the annotation entry.
test("the settled guess names the indicator that puts the station away, in app-polo's precedence", () => {
  const cases: Record<string, string> = {
    "KI2D/P": "P",
    "KI2D/M": "M",
    "KI2D/MM": "MM",
    "KI2D/AM": "AM",
    "KI2D/PM": "PM",
    "EA3/KI2D/P": "P",
    "KI2D/QRP/P": "P",
    "KI2D/MM/P": "P",
  }
  for (const [call, indicator] of Object.entries(cases)) {
    const guess = resolveGuess(call, [annotateCallsign(call)], {}) as { awayIndicator?: string }
    assert.equal(guess.awayIndicator, indicator, call)
  }
})

// A park the station is in places it, but it is still portable there.
test("a reference that places the station leaves its away indicator standing", () => {
  const qso = { refs: [{ type: "pota", ref: "US-1234", grid: "FN31pr" }] }
  const guess = resolveGuess("KI2D/P", [annotateCallsign("KI2D/P")], qso) as { awayIndicator?: string; grid?: string }
  assert.equal(guess.grid, "FN31pr")
  assert.equal(guess.awayIndicator, "P")
})

test("a station at home, or merely out of its call area, has no away indicator", () => {
  for (const call of ["KI2D", "KI2D/4", "EA3/KI2D", "KI2D/QRP"]) {
    const guess = resolveGuess(call, [annotateCallsign(call)], {}) as { awayIndicator?: string }
    assert.equal(guess.awayIndicator, undefined, call)
  }
})
