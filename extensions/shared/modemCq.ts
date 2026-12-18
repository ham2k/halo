// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Who is calling CQ, read from what a modem heard: a CW or RTTY station's
// copy, as the Skimmer pane reads it, or an FT8 or FT4 message, as the
// Signals pane does.

/// The app's own plausibility check for a callsign (halo_core `looksLikeCallsign`).
const CALLSIGN = /^([A-Z0-9]+\/)?([45]U[A-Z]*|[0-9][A-Z]{1,2}[0-9]|[ACDEHJLOPQSTUVXYZ][0-9]|[A-Z]{1,2}[0-9])[A-Z0-9]+(\/[A-Z0-9]+)*$/

/// A word saying who a CQ is for, between `CQ` and the call: `POTA`, `TEST`,
/// `DX`, `NA`, `SKCC`. Letters only, so a call is never one.
const CQ_FOR = /^[A-Z]{1,6}$/

/// How many words a CQ may carry between its last `CQ` and its call.
const CQ_REACH = 6

export interface CwCq {
  call: string
  /// `CQ` and who it is for, as sent: `CQ POTA`, `CQ TEST`, or `CQ`.
  cq: string
}

/// The CQ a station just finished sending: `CQ`, then within a few words of
/// it, with nothing but `DE` and who it is for between, its call twice, the
/// last whole words of `text`. `CQ DE K1ABC K1ABC`, `CQ POTA DE K1ABC K1ABC`,
/// `CQ TEST K1ABC K1ABC`. Null while the second call is still being read,
/// and once anything else follows it: an old CQ further up the copy says
/// nothing about who calls now.
export function cwCqIn(text: string): CwCq | null {
  const words = text.toUpperCase().split(/\s+/)
  // The last is still being read, or empty after the space that ended the
  // one before.
  words.pop()
  const call = words[words.length - 1]
  if (words.length < 3 || words[words.length - 2] !== call || !CALLSIGN.test(call)) return null
  let i = words.length - 3
  while (i >= 0 && words[i] === call) i--
  const between: string[] = []
  for (; i >= 0 && between.length <= CQ_REACH; i--) {
    const word = words[i]
    if (word === "CQ") {
      // A lone letter is a misread more often than anyone a CQ is for.
      const forWhom = [...new Set(between.reverse().filter((w) => w !== "DE" && w !== call && w.length > 1))]
      return { call, cq: ["CQ", ...forWhom].join(" ") }
    }
    if (word !== call && !CQ_FOR.test(word)) return null
    between.push(word)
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
