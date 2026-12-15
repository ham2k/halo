// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Contacts as ADIF, the form HDXIP carries them in: written by the app's
// own ADIF exporter, so a peer gets every field an export would carry,
// references included.

import { hooks } from "@ham2k/extension-sdk"
import type { JSONValue } from "@ham2k/extension-sdk"

type Qso = Record<string, JSONValue>

/// [qso] as the ADIF exporter writes it, within [operation].
export async function adifOf(qso: Qso, operation: Qso): Promise<string> {
  const entries = await hooks.invokeOne("export", "adif", "generateExport", { operation, qsos: [qso], exportType: "adif" })
  const entry = entries.find((candidate) => candidate.ok)
  const content = (entry?.value as { content?: unknown } | undefined)?.content
  if (typeof content !== "string") throw new Error(entries[0]?.error ? String(entries[0].error) : "the ADIF exporter did not answer")
  return content
}

/// Where the next pull starts: the later of the latest QSO_DATE a pull
/// brought and the cursor it had. A pull asks from that day on, so a
/// contact logged later on the same day still comes, and one already
/// imported is matched again rather than added twice.
export function cursorAfter(lastQsoDate: string | undefined, cursor: string | undefined): string | undefined {
  const dates = [cursor, lastQsoDate].filter((date): date is string => !!date && /^\d{8}$/.test(date))
  return dates.sort().pop()
}
