// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Split out of index.ts like parseKeyerCommand.ts, so it runs under the
// plain node test runner.

const MUTE_MATCH = /^(UN)?MUTE(?:\s+(ON|OFF))?$/i

/// What `input` asks of the radio audio heard through the app, or null when
/// it is not a mute command: `MUTE` turns it the other way (`muted` left
/// out), `MUTE ON` mutes, `MUTE OFF` and `UNMUTE` bring it back.
export function parseMuteCommand(input: string): { muted?: boolean } | null {
  const mute = MUTE_MATCH.exec(input.trim())
  if (!mute) return null
  if (mute[1]) return mute[2] ? null : { muted: false }
  if (!mute[2]) return {}
  return { muted: mute[2].toUpperCase() === "ON" }
}
