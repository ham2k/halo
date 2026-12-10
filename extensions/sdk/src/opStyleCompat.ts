// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// The operating style as an extension's API level knows it. `split` (a set
// working split, docs/design/station-model.md § 5.2) is API 34's: an
// extension declaring an older level knows only `run` and `normal`, and a
// switch over those two would match neither. Split is the pouncing side of a
// pileup, so it reaches such an extension as `normal`.

/// The first extension API whose operating style can be `split`.
export const SPLIT_STYLE_API = 34

const older = (style: unknown): unknown => (style === "split" ? "normal" : style)

/// `ctx.opStyle` for an extension at [api].
export function opStylesForApi<T>(styles: T, api: number): T {
  if (api >= SPLIT_STYLE_API || styles === null || typeof styles !== "object") return styles
  const out: Record<string, unknown> = {}
  for (const [set, style] of Object.entries(styles as Record<string, unknown>)) out[set] = older(style)
  return out as T
}

/// A contact for an extension at [api]: a copy where it recorded `split`, itself otherwise, frozen
/// as it came.
export function qsoForApi<T>(qso: T, api: number): T {
  if (api >= SPLIT_STYLE_API || qso === null || typeof qso !== "object") return qso
  const record = qso as Record<string, unknown>
  if (record.opStyle !== "split") return qso
  const copy = { ...record, opStyle: "normal" }
  return (Object.isFrozen(record) ? Object.freeze(copy) : copy) as T
}

/// A hook's arguments for an extension at [api]: the keyer's style, and the contacts handed in.
/// Arguments with none of them are returned as they are.
export function hookArgsForApi(args: unknown, api: number): unknown {
  if (api >= SPLIT_STYLE_API || args === null || typeof args !== "object" || Array.isArray(args)) return args
  const record = args as Record<string, unknown>
  let out: Record<string, unknown> | null = null
  const set = (key: string, value: unknown) => {
    if (value === record[key]) return
    out ??= { ...record }
    out[key] = value
  }
  const keyer = record.keyer as Record<string, unknown> | undefined
  if (keyer && typeof keyer === "object" && keyer.opStyle === "split") set("keyer", { ...keyer, opStyle: "normal" })
  if ("qso" in record) set("qso", qsoForApi(record.qso, api))
  if (Array.isArray(record.qsos) && record.qsos.some((qso) => (qso as Record<string, unknown> | null)?.opStyle === "split")) {
    set(
      "qsos",
      record.qsos.map((qso) => qsoForApi(qso, api)),
    )
  }
  return out ?? args
}
