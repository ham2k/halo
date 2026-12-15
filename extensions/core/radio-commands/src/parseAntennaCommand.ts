// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Split out of index.ts like parseMuteCommand.ts, so it runs under the
// plain node test runner.

const ANTENNA_MATCH = /^(ANT|TX|RX)(?:(?::|\s+)(.*))?$/i
const STEP_MATCH = /^(NEXT|PREV|PREVIOUS)$/i

export type AntennaAsk = { side: "tx" | "rx"; name?: string; step?: "next" | "prev" }

/// What `input` asks of the antenna of the set the operator is in, or null when it is not an
/// antenna command. `ANT` and `TX` are the transmit antenna, the one a contact credits, and `RX`
/// the receive one. Alone, the app offers the list; `ANT:NEXT` and `ANT:PREV` step through it;
/// anything else after a colon or a space is a name to match, `ANT:hex` or `RX loop`.
export function parseAntennaCommand(input: string): AntennaAsk | null {
  const match = ANTENNA_MATCH.exec(input.trim())
  if (!match) return null
  const side = match[1].toUpperCase() === "RX" ? "rx" : "tx"
  const rest = (match[2] ?? "").trim()
  if (!rest) return { side }
  const step = STEP_MATCH.exec(rest)
  if (step) return { side, step: step[1].toUpperCase() === "NEXT" ? "next" : "prev" }
  return { side, name: rest }
}
