// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Skimmer pane: each placement runs its own skimmer from the moment it
// is placed until it is taken out of every layout, behind a tab too, and
// shows what it reads whenever someone looks.

import type { HookContext, JSONValue, ModemHandle, ModemKind, ModemOpenOptions, PanelHook, Spot } from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"
import { setupOf, SkimmerSession, type Station } from "./session.ts"
import { CqSpotter } from "../../../shared/cqSpotter.ts"

export const PANEL_KEY = "skimmer"

/// How much of a station's copy its row shows.
const COPY_SHOWN = 48

export interface SkimmerHost {
  modems: { open(kind: ModemKind, options?: ModemOpenOptions): ModemHandle }
  spots: {
    put(spots: Spot[]): Promise<void>
    remove(keys?: string[]): Promise<void>
  }
  setInterval(fn: () => void, ms: number): unknown
  clearInterval(handle: unknown): void
  log(message: string): void
}

export interface Skimmer {
  panel: PanelHook
  /// Every spot the panes hold, for the spots hook's `fetchSpots`.
  spots(): Spot[]
}

export function createSkimmer(host: SkimmerHost, now: () => number = () => Date.now()): Skimmer {
  const sessions = new Map<string, SkimmerSession>()
  // The spots' labels are written as the stations are heard, between hook
  // calls: in the language of the last one.
  let t = tFor({})
  const spotter = new CqSpotter(
    "skimmer",
    { put: (spots) => host.spots.put(spots), remove: (keys) => host.spots.remove(keys) },
    { setInterval: (fn, ms) => host.setInterval(fn, ms), clearInterval: (handle) => host.clearInterval(handle) },
    now,
    (error) => host.log(`spots: ${error instanceof Error ? error.message : String(error)}`),
  )
  const label = (station: Station) =>
    [station.wpm != null ? t("wpm", { wpm: Math.round(station.wpm) }) : null, station.snr != null ? t("snr", { db: Math.round(station.snr) }) : null]
      .filter((part) => part != null)
      .join(" · ")

  function open(instanceId: string, config: Record<string, JSONValue>): void {
    let session = sessions.get(instanceId)
    if (session == null) {
      session = new SkimmerSession(instanceId, { open: (kind, options) => host.modems.open(kind, options), spotter, now, label })
      sessions.set(instanceId, session)
    }
    session.apply(setupOf(config))
  }

  const panel: PanelHook = {
    async getPanels(_args, ctx) {
      t = tFor(ctx)
      return [
        {
          key: PANEL_KEY,
          title: t("title"),
          description: t("description"),
          icon: "ear-hearing",
          multiple: true,
          on: ["tick:2"],
          initialConfig: { radio: "A", mode: "cw" },
          form: [
            { type: "field", fieldType: "select", key: "radio", label: t("radio"), options: "$core.radioChoices" },
            {
              type: "field",
              fieldType: "select",
              key: "mode",
              label: t("mode"),
              options: [
                { label: "CW", value: "cw" },
                { label: "RTTY", value: "rtty" },
              ],
            },
            { type: "field", fieldType: "number", key: "fromKHz", label: t("fromKHz"), description: t("rangeDescription") },
            { type: "field", fieldType: "number", key: "toKHz", label: t("toKHz"), description: t("rangeDescription") },
            { type: "field", fieldType: "number", key: "maxStreams", label: t("maxStreams"), description: t("maxStreamsDescription"), placeholder: "32" },
          ],
        },
      ]
    },

    async onPlacement(args, ctx) {
      t = tFor(ctx)
      if (args.placed) {
        open(args.instanceId, args.config)
      } else {
        sessions.get(args.instanceId)?.close()
        sessions.delete(args.instanceId)
      }
    },

    async render(args, ctx) {
      t = tFor(ctx)
      // Only a placement opens a skimmer, so only its removal closes one. A
      // changed form reaches a placed pane through its next render.
      const session = args.instanceId != null ? sessions.get(args.instanceId) : undefined
      session?.apply(setupOf(args.config))
      return {
        kind: "markdown",
        title: titleOf(args.config, t),
        content: session != null ? contentOf(session, t) : `_${t("starting")}_`,
      }
    },
  }

  return { panel, spots: () => spotter.spots() }
}

type T = ReturnType<typeof tFor>

function titleOf(config: Record<string, JSONValue>, t: T): string {
  const { mode, fromKHz, toKHz } = setupOf(config)
  const title = mode === "rtty" ? t("titleRtty") : t("titleCw")
  return fromKHz != null && toKHz != null ? t("titleRange", { title, from: fromKHz, to: toKHz }) : title
}

function contentOf(session: SkimmerSession, t: T): string {
  const status = statusOf(session, t)
  const stations = session.byFrequency()
  if (stations.length === 0) return status ?? t("listening")
  const rows = stations.map((s) =>
    [
      s.rfHz != null ? (s.rfHz / 1000).toFixed(1) : "",
      s.call != null ? `**${s.call}**` : "",
      s.wpm != null ? String(Math.round(s.wpm)) : "",
      s.snr != null ? String(Math.round(s.snr)) : "",
      copyOf(s),
    ].join(" | "),
  )
  const columns = [t("columnKHz"), t("columnCall"), session.mode === "rtty" ? "" : t("columnWpm"), t("columnDb"), t("columnCopy")]
  const head = `${columns.map(escape).join(" | ")}\n---: | --- | ---: | ---: | ---`
  return [status, [head, ...rows].join("\n")].filter((part) => part != null).join("\n\n")
}

function statusOf(session: SkimmerSession, t: T): string | null {
  if (session.invalid === "range") return `_${t("badRange")}_`
  if (session.invalid === "maxStreams") return `_${t("badMaxStreams")}_`
  if (session.stopped) return `_${session.error != null ? escape(t("failedWhy", { error: session.error })) : t("failed")}_`
  if (session.rangeError != null) return `_${escape(t("rangeRefused", { error: session.rangeError }))}_`
  const state = session.state
  if (state == null) return `_${t("starting")}_`
  switch (state.problem) {
    case "noIq":
      return `_${t("noIq")}_`
    case "outOfRange":
      return `_${t("outOfRange")}_`
    case "failed":
    case "noAudio":
      return `_${t("failed")}_`
  }
  return state.fromKHz != null && state.toKHz != null ? `_${t("reading", { from: state.fromKHz.toFixed(1), to: state.toKHz.toFixed(1) })}_` : null
}

/// The end of what the station sent, as code so nothing in it reads as
/// markdown, and with nothing in it that would end the code or the cell.
function copyOf(station: Station): string {
  const copy = (station.copy + station.pending).replace(/[`|\\\n\r]/g, " ").trim()
  if (copy === "") return ""
  return "`" + (copy.length > COPY_SHOWN ? "…" + copy.slice(-COPY_SHOWN) : copy) + "`"
}

function escape(text: string): string {
  return text.replace(/[\\`*_[\]#<>|]/g, (c) => `\\${c}`)
}
