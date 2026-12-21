// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Skimmer pane: each placement runs its own skimmer from the moment it
// is placed until it is taken out of every layout, behind a tab too, and
// shows what it reads whenever someone looks.

import type {
  JSONValue,
  ModemHandle,
  ModemKind,
  ModemOpenOptions,
  PanelEnvironment,
  PanelHook,
  PanelRadioResult,
  PanelRadioSet,
  PanelRadioState,
  PanelScene,
  PanelSceneControl,
  PanelSceneLayer,
  Spot,
  SuggestedQso,
} from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"
import { setupOf, SkimmerSession, type Station } from "./session.ts"
import { bandFor } from "../../../shared/bands.ts"
import { CqSpotter } from "../../../shared/cqSpotter.ts"
import { experimentalBar, textLayers } from "../../../shared/sceneText.ts"

export const PANEL_KEY = "skimmer"

const PAD = 8
const LINE = 19
const CONTROL_HEIGHT = 40
/// How long the pane says why a click did nothing.
const NOTICE_MILLIS = 10_000

export interface SkimmerHost {
  modems: { open(kind: ModemKind, options?: ModemOpenOptions): ModemHandle }
  spots: {
    put(spots: Spot[]): Promise<void>
    remove(keys?: string[]): Promise<void>
  }
  readRadio(id?: string): Promise<PanelRadioState | null>
  setRadio(args: PanelRadioSet): Promise<PanelRadioResult>
  suggestQso(args: { qso: SuggestedQso; operationUuid?: string }): Promise<{ accepted: boolean }>
  setInterval(fn: () => void, ms: number): unknown
  clearInterval(handle: unknown): void
  log(message: string): void
}

export interface Skimmer {
  panel: PanelHook
  /// Every spot the panes hold, for the spots hook's `fetchSpots`.
  spots(): Spot[]
}

/// Where a pane is scrolled to, and how far it can go, the station each of
/// its clickable frequencies and calls stands for, and why the last click
/// did nothing.
interface View {
  scroll: number
  maxScroll: number
  rows: Map<string, { kHz: number; call?: string }>
  notice: { text: string; atMillis: number } | null
}

export function createSkimmer(host: SkimmerHost, now: () => number = () => Date.now()): Skimmer {
  const sessions = new Map<string, SkimmerSession>()
  const views = new Map<string, View>()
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
  const label = (station: Station) => {
    const figures = [
      station.snr != null ? t("snr", { db: Math.round(station.snr) }) : null,
      station.wpm != null ? t("wpm", { wpm: Math.round(station.wpm) }) : null,
    ]
      .filter((part) => part != null)
      .join(" ")
    return figures !== "" ? t("heard", { figures, cq: station.cq ?? "CQ" }) : t("heardCq", { cq: station.cq ?? "CQ" })
  }

  function open(instanceId: string, config: Record<string, JSONValue>): void {
    let session = sessions.get(instanceId)
    if (session == null) {
      session = new SkimmerSession(instanceId, { open: (kind, options) => host.modems.open(kind, options), spotter, now, label })
      sessions.set(instanceId, session)
      views.set(instanceId, { scroll: 0, maxScroll: 0, rows: new Map(), notice: null })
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
            { type: "field", fieldType: "number", key: "maxStreams", label: t("maxStreams"), description: t("maxStreamsDescription"), placeholder: "64" },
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
        views.delete(args.instanceId)
      }
    },

    async render(args, ctx) {
      t = tFor(ctx)
      // Only a placement opens a skimmer, so only its removal closes one. A
      // changed form reaches a placed pane through its next render.
      const session = args.instanceId != null ? sessions.get(args.instanceId) : undefined
      session?.apply(setupOf(args.config))
      const view = args.instanceId != null ? views.get(args.instanceId) : undefined
      const title = titleOf(args.config, t)
      // The app draws a quote as a tinted box: the bar, until there is a scene to draw it in.
      if (session == null || view == null || args.environment == null)
        return { kind: "markdown", title, content: `> ${t("experimental")}\n\n_${t("starting")}_` }
      return { kind: "scene", title, scene: sceneOf(session, view, args.environment, t, now()) }
    },

    async onEvent(args, ctx) {
      t = tFor(ctx)
      const view = args.instanceId != null ? views.get(args.instanceId) : undefined
      if (view == null) return { values: {} }
      const event = args.event
      if (event.action === "scrolled") view.scroll = event.value ?? view.scroll
      if (event.action === "minSnr") {
        await sessions.get(args.instanceId!)?.setMinSnr(event.text === "auto" || event.text == null ? null : Number(event.text))
        return { values: {} }
      }
      const row = view.rows.get(event.controlId)
      if (row == null) return { values: {} }
      const { radio, mode } = setupOf(args.config)
      const modeName = mode === "rtty" ? "RTTY" : "CW"
      // A refusal is the radio's or the operation's state, not a fault: the
      // pane says it, as the follow-up render draws.
      view.notice = null
      const refused = (text: string) => {
        view.notice = { text, atMillis: now() }
      }
      if (event.action === "qsy") {
        // Pinned to the pane's radio by its own id: a radio that is not the
        // logging one is refused as `changed` without a `selection`.
        const state = await host.readRadio(radio)
        if (state?.id == null) {
          refused(t("qsyRefused", { why: t("radioDisconnected") }))
        } else {
          const result = await host.setRadio({
            id: state.id,
            selection: state.id,
            frequencyHz: Math.round(row.kHz * 1000),
            ...(state.modes?.includes(modeName) ? { mode: modeName } : {}),
          })
          if (!result.accepted) refused(t("qsyRefused", { why: whyRefused(result.reason, t) }))
        }
      } else if (event.action === "call" && row.call != null) {
        const operationUuid = typeof args.operation?.uuid === "string" ? args.operation.uuid : undefined
        const qso: SuggestedQso = { their: { call: row.call }, freq: row.kHz, band: bandFor(row.kHz) ?? undefined, mode: modeName }
        const { accepted } = await host.suggestQso({ qso, ...(operationUuid != null ? { operationUuid } : {}) })
        if (!accepted) refused(t("callRefused"))
      }
      return { values: {} }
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

/// The least SNRs the operator picks from, in dB: one set elsewhere that is
/// not among them is shown too.
const MIN_SNRS = [6, 10, 15, 20, 25, 30]

function minSnrOptions(current: number | undefined, t: T): { label: string; value: string }[] {
  const dbs = current != null && !MIN_SNRS.includes(Math.round(current)) ? [...MIN_SNRS, Math.round(current)].sort((a, b) => a - b) : MIN_SNRS
  return [{ label: t("minSnrOwn"), value: "auto" }, ...dbs.map((db) => ({ label: t("snr", { db }), value: String(db) }))]
}

/// The pane: the experimental bar, what the skimmer is doing and the
/// columns, all staying put, over the stations by frequency, scrolling.
export function sceneOf(session: SkimmerSession, view: View, env: PanelEnvironment, t: T, nowMillis: number): PanelScene {
  const width = Math.max(env.width, 200)
  const mono = env.typography.mono
  const label = env.typography.label
  const layers: PanelSceneLayer[] = []
  const bar = experimentalBar(t("experimental"), width, env, PAD, LINE)
  const fixed: PanelSceneLayer[] = [...bar.layers]
  let headerHeight = bar.height + PAD
  // Only while a skimmer runs: a pick with none would go nowhere, and the
  // dropdown would snap back to Auto as if it had been taken.
  const running = session.state != null && !session.stopped
  const controls: PanelSceneControl[] = []
  if (running) {
    controls.push({
      id: "minSnr",
      kind: "nativeDropdown",
      label: t("minSnr"),
      value: "minSnr",
      event: "minSnr",
      options: minSnrOptions(session.state?.minSnr, t),
      x: PAD,
      y: headerHeight,
      width: 120,
      height: CONTROL_HEIGHT,
      fixed: true,
    })
    headerHeight += CONTROL_HEIGHT + PAD / 2
  }
  const say = (id: string, text: string, problem: boolean) => {
    const lines = textLayers(
      id,
      text,
      { x: PAD, y: headerHeight, width: width - 2 * PAD, lineHeight: LINE },
      { size: label.fontSize, color: problem ? "error" : "onSurfaceVariant", fontFamily: label.fontFamily ?? undefined },
    )
    fixed.push(...lines)
    headerHeight += lines.length * LINE
  }
  const stations = session.byFrequency()
  const status = statusOf(session, t) ?? (stations.length === 0 ? { text: t("listening"), problem: false } : null)
  if (status != null) say("status", status.text, status.problem)
  if (view.notice != null && nowMillis - view.notice.atMillis < NOTICE_MILLIS) say("notice", view.notice.text, true)
  else view.notice = null

  // The call column is as wide as the longest call, so the columns after it
  // line up and the whole call can be clicked.
  const callChars = Math.max(8, t("columnCall").length, ...stations.map((s) => s.call?.length ?? 0))
  if (stations.length > 0) {
    const columns = rowText(t("columnKHz"), t("columnCall"), session.mode === "rtty" ? "" : t("columnWpm"), t("columnDb"), t("columnCopy"), callChars)
    fixed.push({
      id: "columns",
      x: PAD,
      y: headerHeight,
      width: width - 2 * PAD,
      height: LINE,
      fixed: true,
      text: { literal: columns, size: mono.fontSize, color: "onSurfaceVariant", fontFamily: mono.fontFamily ?? undefined },
    })
    headerHeight += LINE
  }

  // Each station on a line; one with a call stands out. Its frequency tunes
  // the radio there, and its call starts a contact with it.
  const charWidth = mono.fontSize * 0.6
  const chars = Math.floor((width - 2 * PAD) / charWidth)
  view.rows = new Map()
  stations.forEach((s, i) => {
    const line = rowText(
      s.rfHz != null ? (s.rfHz / 1000).toFixed(1) : "",
      s.call ?? "",
      s.wpm != null ? String(Math.round(s.wpm)) : "",
      s.snr != null ? String(Math.round(s.snr)) : "",
      "",
      callChars,
    )
    // The newest copy, at the end, is the part to keep; with no room for
    // it, none, so the layer does not cut the line's end.
    const room = chars - line.length
    const copy = (s.copy + s.pending).replace(/\s+/g, " ").trim()
    const shown = room < 2 ? "" : copy.length > room ? "…" + copy.slice(-(room - 1)) : copy
    layers.push({
      id: `row${i}`,
      x: PAD,
      y: headerHeight + i * LINE,
      width: width - 2 * PAD,
      height: LINE,
      text: {
        literal: (line + shown).trimEnd(),
        size: mono.fontSize,
        color: s.call != null ? "primary" : "onSurface",
        fontWeight: s.call != null ? 700 : undefined,
        fontFamily: mono.fontFamily ?? undefined,
      },
    })
    if (s.rfHz == null) return
    // Named by the station, not its place in the list: the list reorders as
    // stations come and go, and a click answered against the next render
    // must still name the station it was aimed at.
    const kHz = s.rfHz / 1000
    const y = headerHeight + i * LINE
    view.rows.set(`qsy${s.id}`, { kHz })
    controls.push({
      id: `qsy${s.id}`,
      kind: "button",
      label: t("qsyRow", { kHz: kHz.toFixed(1) }),
      event: "qsy",
      x: PAD,
      y,
      width: 8 * charWidth,
      height: LINE,
      after: `row${i}`,
    })
    if (s.call != null) {
      view.rows.set(`call${s.id}`, { kHz, call: s.call })
      controls.push({
        id: `call${s.id}`,
        kind: "button",
        label: t("callRow", { call: s.call }),
        event: "call",
        x: PAD + 10 * charWidth,
        y,
        width: s.call.length * charWidth,
        height: LINE,
        after: `row${i}`,
      })
    }
  })

  // The header stays put over the rows as they scroll under it.
  fixed.unshift({
    id: "header",
    x: 0,
    y: 0,
    width,
    height: headerHeight,
    fixed: true,
    blocksPointer: true,
    svg: rectSvg(width, headerHeight, env.colors.surface),
  })

  const height = Math.max(env.height, headerHeight + stations.length * LINE + PAD)
  view.maxScroll = Math.max(0, height - env.height)
  view.scroll = Math.min(view.scroll, view.maxScroll)
  return {
    version: 1,
    width,
    height,
    values: { scroll: view.scroll },
    strings: { minSnr: session.state?.minSnr != null ? String(Math.round(session.state.minSnr)) : "auto" },
    layers: [...layers, ...fixed],
    controls,
    scroll: { value: "scroll", event: "scrolled" },
  }
}

/// Why the radio did not take a tune, in the operator's words.
function whyRefused(reason: PanelRadioResult["reason"], t: T): string {
  switch (reason) {
    case "disconnected":
      return t("radioDisconnected")
    case "transmitting":
      return t("radioTransmitting")
    case "changed":
    case "busy":
    case "expired":
      return t("radioBusy")
    default:
      return t("radioRefused")
  }
}

/// What the skimmer is doing, when there is something to say; a problem is
/// one the operator has to do something about.
function statusOf(session: SkimmerSession, t: T): { text: string; problem: boolean } | null {
  const problem = (text: string) => ({ text, problem: true })
  const note = (text: string) => ({ text, problem: false })
  if (session.invalid === "range") return problem(t("badRange"))
  if (session.invalid === "maxStreams") return problem(t("badMaxStreams"))
  if (session.stopped) return problem(session.error != null ? t("failedWhy", { error: session.error }) : t("failed"))
  if (session.rangeError != null) return problem(t("rangeRefused", { error: session.rangeError }))
  const state = session.state
  if (state == null) return note(t("starting"))
  switch (state.problem) {
    case "noIq":
      return note(t("noIq"))
    case "outOfRange":
      return problem(t("outOfRange"))
    case "failed":
    case "noAudio":
      return problem(t("failed"))
  }
  if (state.impulses) return note(t("impulses"))
  return state.fromKHz != null && state.toKHz != null ? note(t("reading", { from: state.fromKHz.toFixed(1), to: state.toKHz.toFixed(1) })) : null
}

function rowText(kHz: string, call: string, wpm: string, db: string, copy: string, callChars: number): string {
  return `${kHz.padStart(8)}  ${call.padEnd(callChars)} ${wpm.padStart(3)} ${db.padStart(3)}  ${copy}`
}

function rectSvg(width: number, height: number, color: string): string {
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}"><rect width="${width}" height="${height}" fill="${color}"/></svg>`
}
