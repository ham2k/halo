// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A call-field command aimed at a station: the callsign, a colon, then the
// command — `KI2D:SPOT`, `KI2D:?` (docs/design/logging-fields.md § Commands
// on a station). Each command hook that takes a station splits the input
// here and matches the rest itself, as it matches its own word.
//
// `!` is not the separator: text ending in one is a band tag, so `KI2D!`
// already means something.

const CALL_COMMAND = /^([A-Z0-9]+(?:\/[A-Z0-9]+)*):(.*)$/is

/// The station and the command typed after it, or `null` when the input is
/// not one. The station needs a letter and a digit, as every callsign has:
/// without the letter, `12:34` — a time command — would read as one.
export function splitCallCommand(input: string): { call: string; command: string } | null {
  const match = CALL_COMMAND.exec(input.trim())
  if (!match) return null
  const call = match[1].toUpperCase()
  if (!/[A-Z]/.test(call) || !/\d/.test(call)) return null
  return { call, command: match[2] }
}
