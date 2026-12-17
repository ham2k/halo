// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Who is calling CQ, read from what a modem heard: a CW or RTTY station's
// copy, or an FT8 or FT4 message. The Skimmer and Signals panes read it the
// same way, so a spot from one and the other agree on who calls.

/// The words a CW or RTTY CQ carries between `CQ` and the call.
const CQ_WORDS = new Set(["CQ", "DE", "TEST", "DX", "POTA", "SOTA", "WWFF", "NA", "EU"])

/// The app's own plausibility check for a callsign (halo_core `looksLikeCallsign`).
const CALLSIGN = /^([A-Z0-9]+\/)?([45]U[A-Z]*|[0-9][A-Z]{1,2}[0-9]|[ACDEHJLOPQSTUVXYZ][0-9]|[A-Z]{1,2}[0-9])[A-Z0-9]+(\/[A-Z0-9]+)*$/

/// The call a station just finished sending in a CQ: the last whole word of
/// `text`, when it looks like a call and follows `CQ` with nothing but the
/// CQ words or itself between (`CQ CQ DE K1ABC K1ABC`). Null while the word
/// is still being read, and once anything else follows it: an old CQ further
/// up the copy says nothing about who calls now.
export function cqCallIn(text: string): string | null {
  const words = text.toUpperCase().split(/\s+/)
  // The last is still being read, or empty after the space that ended the
  // one before.
  words.pop()
  if (words.length === 0) return null
  const call = words[words.length - 1]
  if (!CALLSIGN.test(call)) return null
  for (let i = words.length - 2; i >= 0 && i >= words.length - 8; i--) {
    const word = words[i]
    if (word === "CQ") return call
    if (word !== call && !CQ_WORDS.has(word)) return null
  }
  return null
}

const FTX_GRID = /^[A-R]{2}[0-9]{2}$/

/// The station an FT8 or FT4 `message` calls CQ from, and its grid when it
/// says one: `CQ K1ABC FN42`, `CQ DX K1ABC`, `CQ POTA K1ABC FN42`. Null for
/// any other message, and for a call sent only as its hash.
export function ftxCqOf(message: string): { call: string; grid?: string } | null {
  const words = message.trim().split(/\s+/)
  if (words.length < 2 || words.length > 4 || words[0] !== "CQ") return null
  const hasGrid = words.length > 2 && FTX_GRID.test(words[words.length - 1])
  const call = words[hasGrid ? words.length - 2 : words.length - 1]
  if (words.length - (hasGrid ? 1 : 0) > 3) return null
  if (!CALLSIGN.test(call)) return null
  return hasGrid ? { call, grid: words[words.length - 1] } : { call }
}
