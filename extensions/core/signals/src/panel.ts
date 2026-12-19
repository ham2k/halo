// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane: its modem runs from the moment it is placed until it is
// taken out of every layout, and the scene shows what it reads — a line for
// each FT8 or FT4 message, newest at the bottom as WSJT-X lists them, or the
// copy of each CW or RTTY station — under the controls that steer it and,
// in FT8 and FT4, work a QSO.

import type {
  HookContext,
  JSONValue,
  ModemHandle,
  ModemKind,
  ModemOpenOptions,
  PanelEnvironment,
  PanelHook,
  PanelRadioState,
  PanelScene,
  PanelSceneControl,
  PanelSceneEvent,
  PanelSceneLayer,
  Spot,
} from "@ham2k/extension-sdk"

import { CqSpotter } from "../../../shared/cqSpotter.ts"
import { experimentalBar } from "../../../shared/sceneText.ts"
import { FTX_TRIES_MAX, ftxPartsOf } from "./ftxQso.ts"
import { tFor } from "./i18n.ts"
import {
  type Decode,
  framed,
  type Kind,
  KINDS,
  PITCH_RANGE,
  qsoFor,
  RADIO,
  SignalsSession,
  SLOT_MILLIS,
  type Station,
  type Stream,
  TX_HZ_RANGE,
} from "./session.ts"

export const PANEL_KEY = "signals"

/// How often a placed pane reads the radio, to follow its mode and dial.
const FOLLOW_EVERY_MILLIS = 2_000

/// The modes' own names, the same in every language.
const KIND_LABELS: Record<Kind, string> = { cw: "CW", rtty: "RTTY", ft8: "FT8", ft4: "FT4" }

export interface SignalsHost {
  modems: {
    open(kind: ModemKind, options?: ModemOpenOptions): ModemHandle
    kindFor(radio?: string): Promise<ModemKind | null>
  }
  readRadio(id?: string): Promise<PanelRadioState | null>
  updateDraft(patch: Record<string, JSONValue | null>, options?: { replace?: boolean; operationUuid?: string }): Promise<{ accepted: boolean }>
  logQso(qso: Record<string, JSONValue | null>, options?: { operationUuid?: string }): Promise<{ logged: boolean }>
  spots: {
    put(spots: Spot[]): Promise<void>
    remove(keys?: string[]): Promise<void>
  }
  setInterval(fn: () => void, ms: number): unknown
  clearInterval(handle: unknown): void
  setTimeout(fn: () => void, ms: number): unknown
  clearTimeout(handle: unknown): void
  log(message: string): void
}

export interface Signals {
  panel: PanelHook
  /// Every spot the pane holds, for the spots hook's `fetchSpots`.
  spots(): Spot[]
}

type T = ReturnType<typeof tFor>

/// What a placement's scene remembers between renders: where the operator
/// scrolled it, and whether it keeps to the newest line.
interface View {
  scroll: number
  following: boolean
  maxScroll: number
  /// The decodes its rows show, by row control id.
  rows: Map<string, Decode>
}

export function createSignals(host: SignalsHost, now: () => number = () => Date.now()): Signals {
  const sessions = new Map<string, { session: SignalsSession; timer: unknown; view: View }>()
  // The spots' labels are written as the stations are heard, between hook
  // calls: in the language of the last one.
  let t = tFor({})
  const report = (error: unknown) => host.log(`signals: ${error instanceof Error ? error.message : String(error)}`)
  const spotter = new CqSpotter(
    "signals",
    { put: (spots) => host.spots.put(spots), remove: (keys) => host.spots.remove(keys) },
    { setInterval: (fn, ms) => host.setInterval(fn, ms), clearInterval: (handle) => host.clearInterval(handle) },
    now,
    report,
  )

  function open(instanceId: string, config: Record<string, JSONValue>): void {
    if (sessions.has(instanceId)) return
    const session = new SignalsSession(instanceId, {
      open: (kind, options) => host.modems.open(kind, options),
      async kindFor() {
        const kind = await host.modems.kindFor(RADIO)
        return kind != null && (KINDS as string[]).includes(kind) ? (kind as Kind) : null
      },
      async radio() {
        const radio = await host.readRadio(RADIO)
        const hz = radio?.frequencyHz
        return { dialKHz: typeof hz === "number" && hz > 0 ? hz / 1000 : null, operating: radio?.operating !== false }
      },
      updateDraft: (patch, options) => host.updateDraft(patch as Record<string, JSONValue>, options),
      logQso: (qso, options) => host.logQso(qso as Record<string, JSONValue>, options),
      setTimeout: (fn, ms) => host.setTimeout(fn, ms),
      clearTimeout: (handle) => host.clearTimeout(handle),
      spotter,
      now,
      report,
      changed: () => {},
      label: {
        decode: (decode) =>
          [decode.cq?.grid, decode.snr != null ? t("snr", { db: decode.snr }) : null, t("pitch", { hz: Math.round(decode.audioHz) })]
            .filter((part) => part != null)
            .join(" · "),
      },
    })
    session.chosen = kindOf(config)
    const follow = () => session.follow().catch(report)
    const timer = host.setInterval(follow, FOLLOW_EVERY_MILLIS)
    sessions.set(instanceId, { session, timer, view: { scroll: 0, following: true, maxScroll: 0, rows: new Map() } })
    follow()
  }

  function close(instanceId: string): void {
    const held = sessions.get(instanceId)
    if (held == null) return
    sessions.delete(instanceId)
    host.clearInterval(held.timer)
    held.session.close()
  }

  const panel: PanelHook = {
    async getPanels(_args, ctx) {
      t = tFor(ctx)
      return [
        {
          key: PANEL_KEY,
          title: t("title"),
          description: t("description"),
          icon: "waveform",
          on: ["tick:1", "operation"],
        },
      ]
    },

    async onPlacement(args, ctx) {
      t = tFor(ctx)
      if (args.placed) open(args.instanceId, args.config)
      else close(args.instanceId)
    },

    async render(args, ctx) {
      t = tFor(ctx)
      const held = args.instanceId != null ? sessions.get(args.instanceId) : undefined
      if (held == null || args.environment == null) return { kind: "markdown", content: `> ${t("experimental")}\n\n_${t("starting")}_` }
      placeIn(held.session, args.operation)
      return { kind: "scene", scene: sceneOf(held.session, held.view, args.environment, t) }
    },

    async onEvent(args, ctx) {
      t = tFor(ctx)
      const held = args.instanceId != null ? sessions.get(args.instanceId) : undefined
      if (held == null) throw new Error(t("starting"))
      const { session, view } = held
      placeIn(session, args.operation)
      const config = await handle(session, view, args.event, args.config)
      return { values: {}, ...(config != null ? { config } : {}) }
    },
  }

  return { panel, spots: () => spotter.spots() }
}

/// Acts on what the operator did; the placement's config when it changes.
async function handle(
  session: SignalsSession,
  view: View,
  event: PanelSceneEvent,
  config: Record<string, JSONValue>,
): Promise<Record<string, JSONValue> | null> {
  switch (event.action) {
    case "kind": {
      const kind = event.text === "auto" ? null : kindOf({ kind: event.text ?? "" })
      await session.choose(kind)
      return { ...config, kind: kind ?? "auto" }
    }
    case "reading":
      if (event.text === "all") await session.search()
      else await session.track(session.state?.audioHz ?? defaultPitch(session.kind))
      return null
    case "minSnr":
      await session.setMinSnr(event.text === "auto" ? null : Number(event.text))
      return null
    case "pitch": {
      const hz = Number(event.text)
      const range = PITCH_RANGE[session.kind === "rtty" ? "rtty" : "cw"]
      // A tone out of range is not read: the field goes back to the one read.
      if (Number.isFinite(hz) && hz >= range.low && hz <= range.high) await session.track(hz)
      return null
    }
    case "cq":
      session.callCq()
      return null
    case "stop":
      session.stop()
      return null
    case "slot":
      session.cqParity = event.text === "second" ? 1 : 0
      return null
    case "txHz": {
      const hz = Number(event.text)
      if (Number.isFinite(hz) && hz >= TX_HZ_RANGE.low && hz <= TX_HZ_RANGE.high) session.txHz = Math.round(hz)
      return null
    }
    case "logOn73":
      session.logOn73 = event.value === 1
      return null
    case "call": {
      const decode = view.rows.get(event.controlId)
      if (decode != null) session.callFrom(decode)
      return null
    }
    case "scrolled":
      view.scroll = event.value ?? view.scroll
      view.following = view.scroll >= view.maxScroll - 4
      return null
  }
  return null
}

/// The operation the pane is placed in: the call and grid it sends, and
/// where its QSOs go.
function placeIn(session: SignalsSession, operation: Record<string, JSONValue> | undefined): void {
  session.station = stationOf(operation)
  session.operationUuid = typeof operation?.uuid === "string" ? operation.uuid : null
}

function kindOf(config: Record<string, JSONValue>): Kind | null {
  return typeof config.kind === "string" && (KINDS as string[]).includes(config.kind) ? (config.kind as Kind) : null
}

function defaultPitch(kind: Kind): number {
  return kind === "rtty" ? 2125 : 600
}

/// The call the operation sends on the air, and its grid. The first of its
/// station calls not marked off the air; all of them, when every one is.
export function stationOf(operation: Record<string, JSONValue> | undefined): Station {
  const calls = String(operation?.stationCall ?? "")
    .toUpperCase()
    .split(/[\s,;]+/)
    .filter((call) => call !== "")
  const off = new Set(Array.isArray(operation?.stationCallsOff) ? operation.stationCallsOff.map((call) => String(call).toUpperCase()) : [])
  const call = calls.find((c) => !off.has(c)) ?? calls[0] ?? ""
  return { call, grid: gridOf(operation) }
}

/// The operation's grid as the app shows it (docs/design/locations.md): a
/// stored coordinate outranks the locator beside it, except where the
/// locator is the one the operation's refs state.
function gridOf(operation: Record<string, JSONValue> | undefined): string | null {
  const grid = typeof operation?.grid === "string" && operation.grid !== "" ? operation.grid : null
  const lat = coordinateOf(operation?.lat)
  const lon = coordinateOf(operation?.lon)
  if (operation?.gridSource === "refs" || lat == null || lon == null || Math.abs(lat) > 90 || Math.abs(lon) > 180) return grid
  return squareOf(lat, lon)
}

function coordinateOf(value: JSONValue | undefined): number | null {
  const n = typeof value === "number" ? value : typeof value === "string" && value.trim() !== "" ? Number(value) : NaN
  return Number.isFinite(n) ? n : null
}

/// The four-character Maidenhead square `lat`, `lon` is in.
export function squareOf(lat: number, lon: number): string {
  const x = Math.min(Math.max(lon + 180, 0), 359.999999)
  const y = Math.min(Math.max(lat + 90, 0), 179.999999)
  const A = "A".charCodeAt(0)
  return (
    String.fromCharCode(A + Math.floor(x / 20)) + String.fromCharCode(A + Math.floor(y / 10)) + String(Math.floor((x % 20) / 2)) + String(Math.floor(y % 10))
  )
}

// ---------------------------------------------------------------- the scene

const PAD = 8
const GAP = 8
const CONTROL_HEIGHT = 40
const LINE = 19
const STATUS_HEIGHT = 22

interface Placed {
  id: string
  width: number
  height?: number
}

/// Lays `items` out left to right from `y`, onto a new line when one does
/// not fit across `width`: where each goes, and the height they took.
function flow(items: Placed[], width: number, y: number): { at: Map<string, { x: number; y: number }>; height: number } {
  const at = new Map<string, { x: number; y: number }>()
  let x = PAD
  let lineY = y
  let lineHeight = 0
  for (const item of items) {
    const h = item.height ?? CONTROL_HEIGHT
    if (x > PAD && x + item.width > width - PAD) {
      x = PAD
      lineY += lineHeight + GAP
      lineHeight = 0
    }
    at.set(item.id, { x, y: lineY })
    x += item.width + GAP
    lineHeight = Math.max(lineHeight, h)
  }
  return { at, height: lineY + lineHeight - y }
}

/// The least SNRs the operator picks from, in dB: one set elsewhere that is
/// not among them is shown too.
const MIN_SNRS = [6, 10, 15, 20, 25, 30]

function minSnrOptions(current: number | undefined, t: T): { label: string; value: string }[] {
  const dbs = current != null && !MIN_SNRS.includes(Math.round(current)) ? [...MIN_SNRS, Math.round(current)].sort((a, b) => a - b) : MIN_SNRS
  return [{ label: t("minSnrOwn"), value: "auto" }, ...dbs.map((db) => ({ label: t("snr", { db }), value: String(db) }))]
}

export function sceneOf(session: SignalsSession, view: View, env: PanelEnvironment, t: T): PanelScene {
  const width = Math.max(env.width, 200)
  const mono = env.typography.mono
  const label = env.typography.label
  const fontSize = mono.fontSize
  const kind = session.kind
  const ftx = framed(kind)
  const searching = session.state?.searching === true
  const rtty = kind === "rtty"

  const strings: Record<string, string> = {
    kind: session.chosen ?? "auto",
    reading: searching ? "all" : "pitch",
    pitch: String(Math.round(session.state?.audioHz ?? defaultPitch(kind))),
    minSnr: session.state?.minSnr != null ? String(Math.round(session.state.minSnr)) : "auto",
    slot: session.run != null && !session.run.qso.over ? (session.run.qso.parity === 0 ? "first" : "second") : session.cqParity === 0 ? "first" : "second",
    txHz: String(session.txHz),
    pitchLabel: rtty ? t("markHz") : t("pitchHz"),
    txHzLabel: t("txHz"),
  }
  const values: Record<string, number> = { logOn73: session.logOn73 ? 1 : 0, scroll: 0 }

  const controls: PanelSceneControl[] = []
  const items: Placed[] = []
  const add = (control: PanelSceneControl, w: number, h?: number) => {
    controls.push({ ...control, fixed: true })
    items.push({ id: control.id, width: w, height: h })
  }
  add(
    {
      id: "kind",
      kind: "nativeDropdown",
      label: t("kind"),
      value: "kind",
      event: "kind",
      options: [{ label: t("byMode"), value: "auto" }, ...KINDS.map((k) => ({ label: KIND_LABELS[k], value: k }))],
    },
    110,
  )
  if (!ftx) {
    add(
      {
        id: "reading",
        kind: "nativeSegmented",
        label: t("reading"),
        value: "reading",
        event: "reading",
        options: [
          { label: t("allStations"), value: "all" },
          { label: rtty ? t("atMark") : t("atPitch"), value: "pitch" },
        ],
      },
      240,
    )
    add({ id: "minSnr", kind: "nativeDropdown", label: t("minSnr"), value: "minSnr", event: "minSnr", options: minSnrOptions(session.state?.minSnr, t) }, 110)
    if (!searching) {
      add({ id: "pitchLabel", kind: "nativeText", label: strings.pitchLabel, value: "pitchLabel", style: "label" }, 80, CONTROL_HEIGHT)
      add({ id: "pitch", kind: "nativeTextField", label: strings.pitchLabel, value: "pitch", event: "pitch" }, 80)
    }
  } else {
    const run = session.run
    const running = run != null && !run.qso.over
    add({ id: "cq", kind: "nativeButton", label: t("callCq"), event: "cq", disabled: session.station.call === "" }, 110)
    add({ id: "stop", kind: "nativeButton", label: t("stopSending"), event: "stop", variant: "outlined", disabled: !session.busy }, 90)
    add(
      {
        id: "slot",
        kind: "nativeSegmented",
        label: t("slot"),
        value: "slot",
        event: "slot",
        disabled: running,
        options: [
          { label: t("slotFirst"), value: "first" },
          { label: t("slotSecond"), value: "second" },
        ],
      },
      150,
    )
    add({ id: "txHzLabel", kind: "nativeText", label: strings.txHzLabel, value: "txHzLabel", style: "label" }, 60, CONTROL_HEIGHT)
    add({ id: "txHz", kind: "nativeTextField", label: strings.txHzLabel, value: "txHz", event: "txHz" }, 80)
    add({ id: "logOn73", kind: "nativeSwitch", label: t("logOn73"), value: "logOn73", event: "logOn73" }, 150)
  }
  const bar = experimentalBar(t("experimental"), width, env, PAD, LINE)
  const placed = flow(items, width, bar.height + PAD)
  for (const control of controls) {
    const at = placed.at.get(control.id)!
    const item = items.find((i) => i.id === control.id)!
    Object.assign(control, { x: at.x, y: at.y, width: item.width, height: item.height ?? CONTROL_HEIGHT })
  }

  const layers: PanelSceneLayer[] = []
  const fixedLayers: PanelSceneLayer[] = []
  let headerHeight = bar.height + PAD + placed.height + GAP
  const status = ftx ? statusOf(session, t) : null
  if (status != null) {
    fixedLayers.push({
      id: "status",
      x: PAD,
      y: headerHeight,
      width: width - 2 * PAD,
      height: STATUS_HEIGHT,
      fixed: true,
      text: {
        literal: status.text,
        size: label.fontSize,
        color: status.problem ? "error" : status.sending ? "primary" : "onSurface",
        fontFamily: label.fontFamily ?? undefined,
      },
    })
    headerHeight += STATUS_HEIGHT + GAP
  }
  const note = noteOf(session, t)
  if (ftx && note == null) {
    fixedLayers.push({
      id: "columns",
      x: PAD,
      y: headerHeight,
      width: width - 2 * PAD,
      height: LINE,
      fixed: true,
      text: {
        literal: rowText(t("utc"), t("decibels"), t("deltaTime"), t("audioHz"), t("message")),
        size: fontSize,
        color: "onSurfaceVariant",
        fontFamily: mono.fontFamily ?? undefined,
      },
    })
    headerHeight += LINE
  }

  // The body: under the header, scrolling.
  let bodyHeight = 0
  const rowButtons: PanelSceneControl[] = []
  view.rows.clear()
  if (note != null) {
    layers.push({
      id: "note",
      x: PAD,
      y: headerHeight + PAD,
      width: width - 2 * PAD,
      height: 3 * LINE,
      text: { literal: note, size: env.typography.body.fontSize, color: "onSurfaceVariant", fontFamily: env.typography.body.fontFamily ?? undefined },
    })
    bodyHeight = 3 * LINE + 2 * PAD
  } else if (ftx) {
    const me = session.station.call
    const slotMillis = SLOT_MILLIS[kind]
    const decodes = session.decodes
    decodes.forEach((decode, i) => {
      const y = headerHeight + i * LINE
      const toUs = me !== "" && ftxPartsOf(decode.message)?.to === me
      if (i > 0 && decodes[i - 1].time !== decode.time) {
        layers.push({ id: `rule${i}`, x: 0, y, width, height: 1, svg: ruleSvg(width, env.colors.outlineVariant) })
      }
      layers.push({
        id: `row${i}`,
        x: PAD,
        y,
        width: width - 2 * PAD,
        height: LINE,
        text: {
          literal: rowText(
            utcOf(decode.time),
            decode.snr != null ? String(decode.snr) : "",
            decode.deltaTime.toFixed(1),
            String(Math.round(decode.audioHz)),
            decode.message,
          ),
          size: fontSize,
          color: toUs ? "error" : decode.cq != null ? "primary" : "onSurface",
          fontWeight: toUs || decode.cq != null ? 700 : undefined,
          fontFamily: mono.fontFamily ?? undefined,
        },
      })
      // A line is a station to call only while there is a call to call from,
      // and one the QSO would start with.
      if (me !== "" && qsoFor(decode, { me, grid: null, slotMillis }) != null) {
        // Named by the decode, not its place in the list: the list moves on
        // with every slot, and a click answered against the next render must
        // still name the station it was aimed at.
        const id = rowIdOf(decode)
        view.rows.set(id, decode)
        // Painted with its line, under the header's cover: a line scrolled up
        // behind the controls is not clicked through them.
        rowButtons.push({ id, kind: "button", label: t("callRow", { call: callOf(decode) }), event: "call", x: 0, y, width, height: LINE, after: `row${i}` })
      }
    })
    bodyHeight = decodes.length * LINE + PAD
  } else {
    // Each station's figures, then the latest three lines of its copy: the
    // copy grows at the bottom and the oldest of it goes off the top.
    const lineChars = Math.max(16, Math.floor((width - 2 * PAD) / (fontSize * 0.6)))
    let y = headerHeight
    for (const stream of session.byTone()) {
      const locked = stream.state === "locked"
      layers.push({
        id: `figures${stream.id}`,
        x: PAD,
        y,
        width: width - 2 * PAD,
        height: LINE,
        text: {
          literal: figuresOf(stream, locked, t),
          size: label.fontSize,
          color: locked ? "onSurface" : "onSurfaceVariant",
          fontFamily: label.fontFamily ?? undefined,
        },
      })
      y += LINE
      const copy = (stream.copy + stream.pending).replace(/\s+/g, " ").slice(-3 * lineChars)
      layers.push({
        id: `copy${stream.id}`,
        x: PAD,
        y,
        width: width - 2 * PAD,
        height: 3 * LINE,
        text: { literal: copy, size: fontSize, lineHeight: LINE / fontSize, fontFamily: mono.fontFamily ?? undefined },
      })
      y += 3 * LINE + PAD
    }
    bodyHeight = y - headerHeight
  }

  // The header stays put over the rows as they scroll under it.
  fixedLayers.unshift({
    id: "header",
    x: 0,
    y: 0,
    width,
    height: headerHeight,
    fixed: true,
    blocksPointer: true,
    svg: rectSvg(width, headerHeight, env.colors.surface),
  })
  // Across the top, over the header: what the operator is trying.
  fixedLayers.push(...bar.layers)

  const height = Math.max(env.height, headerHeight + bodyHeight)
  view.maxScroll = Math.max(0, height - env.height)
  if (view.following || view.scroll > view.maxScroll) view.scroll = view.maxScroll
  values.scroll = view.scroll

  return {
    version: 1,
    width,
    height,
    values,
    strings,
    layers: [...layers, ...fixedLayers],
    controls: [...rowButtons, ...controls],
    scroll: { value: "scroll", event: "scrolled" },
  }
}

/// A decode's row button: its slot, tone and message.
function rowIdOf(decode: Decode): string {
  let hash = 5381
  for (let i = 0; i < decode.message.length; i++) hash = ((hash * 33) ^ decode.message.charCodeAt(i)) >>> 0
  return `call-${decode.time}-${Math.round(decode.audioHz)}-${hash.toString(36)}`
}

/// What the body says in place of lines while it has none to show.
function noteOf(session: SignalsSession, t: T): string | null {
  // The app's refusal is written for the extension's author; the operator
  // reads what to do about it.
  if (session.error != null) {
    if (/\bno radio\b/.test(session.error)) return t("noRadio")
    if (/not available/.test(session.error)) return t("unavailable")
    return t("couldNotStart")
  }
  const state = session.state
  // A modem running reads on; with none open, the pane has nothing to show
  // but why.
  if (session.unread && !session.open) return t("cannotReadRadio")
  if (state == null) return t("starting")
  switch (state.problem) {
    case "noAudio":
      return t("noAudio")
    case "dataOff":
      return t("dataOff")
    case null:
    case undefined:
      break
    default:
      return t("failed")
  }
  const empty = framed(session.kind) ? session.decodes.length === 0 : session.streams.size === 0
  return empty ? t("listening", { mode: KIND_LABELS[session.kind] }) : null
}

/// The FT8 and FT4 status line: what the QSO does now, or why it cannot.
export function statusOf(session: SignalsSession, t: T): { text: string; problem: boolean; sending: boolean } {
  const line = (text: string, problem = false, sending = false) => ({ text, problem, sending })
  if (session.station.call === "") return line(t("noCall"), true)
  const run = session.run
  if (run?.problem != null && run.problem !== "stopped") {
    const key = run.problem === "failed" ? "sendFailed" : run.problem
    return line(t(key), true)
  }
  if (run == null) return line(t("clickToCall"))
  const qso = run.qso
  const their = qso.their
  if (qso.over) {
    if (qso.complete && their != null) {
      if (run.logged == null) return line(t("qsoComplete", { call: their }))
      return run.logged ? line(t("qsoLogged", { call: their })) : line(t("qsoNotLogged", { call: their }), true)
    }
    if (qso.gaveUp) return line(their == null ? t("noAnswerCq") : t("noAnswer", { call: their }))
    return line(t("stopped"))
  }
  const message = qso.message ?? ""
  if (session.sending) return line(t("sending", { message }), false, true)
  return line(t("next", { message, n: qso.tries + 1, max: FTX_TRIES_MAX }))
}

function figuresOf(stream: Stream, locked: boolean, t: T): string {
  return [
    stream.rfHz != null ? `${(stream.rfHz / 1000).toFixed(3)} kHz` : t("pitch", { hz: Math.round(stream.audioHz ?? 0) }),
    locked && stream.wpm != null ? t("speed", { wpm: Math.round(stream.wpm) }) : null,
    locked && stream.snr != null ? t("snr", { db: Math.round(stream.snr) }) : null,
  ]
    .filter((part) => part != null)
    .join(" · ")
}

/// The station a line's click calls: the CQ's caller, or the sender.
function callOf(decode: Decode): string {
  return decode.cq?.call ?? ftxPartsOf(decode.message)?.from ?? decode.message
}

function rowText(time: string, snr: string, dt: string, hz: string, message: string): string {
  return `${time.padStart(6)} ${snr.padStart(3)} ${dt.padStart(4)} ${hz.padStart(4)}  ${message}`
}

function utcOf(timeOfDay: number): string {
  const seconds = Math.floor(timeOfDay / 1000)
  const two = (n: number) => String(n).padStart(2, "0")
  return `${two(Math.floor(seconds / 3600))}${two(Math.floor(seconds / 60) % 60)}${two(seconds % 60)}`
}

function rectSvg(width: number, height: number, color: string): string {
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}"><rect width="${width}" height="${height}" fill="${color}"/></svg>`
}

function ruleSvg(width: number, color: string): string {
  return `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} 1"><rect width="${width}" height="1" fill="${color}"/></svg>`
}
