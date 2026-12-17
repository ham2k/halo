// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Who is calling CQ, read from a skimmed station's copy. The same rule as the
// Signals pane's (app/lib/services/modem/decoder_spots.dart `cqCallIn`): a
// spot from one and the other agree on who calls.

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
