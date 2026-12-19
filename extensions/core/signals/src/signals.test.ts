// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import type { ModemHandle, ModemKind, ModemTransmitOptions, ModemTransmitResult, PanelEnvironment, Spot } from "@ham2k/extension-sdk"

import { CqSpotter } from "../../../shared/cqSpotter.ts"
import { tFor } from "./i18n.ts"
import { createSignals, sceneOf, stationOf, statusOf } from "./panel.ts"
import { SignalsSession, type SessionHost } from "./session.ts"

const t = tFor({})

/// A modem that answers every transmit once the test lets it go.
class FakeModem {
  readonly kind: ModemKind
  readonly sent: { message: string; options?: ModemTransmitOptions; resolve: (r: ModemTransmitResult) => void }[] = []
  stops = 0
  closed = false
  readonly minSnrs: (number | null)[] = []
  handle: ModemHandle

  constructor(kind: ModemKind) {
    this.kind = kind
    const modem = this
    this.handle = {
      kind,
      onstate: null,
      onstream: null,
      ontext: null,
      ondecode: null,
      onslot: null,
      onstop: null,
      onerror: null,
      onclose: null,
      async track() {
        return 1
      },
      async search() {},
      transmit(message, options) {
        return new Promise((resolve) => modem.sent.push({ message, options, resolve }))
      },
      async stop() {
        modem.stops++
      },
      async setRange() {},
      async setSpeed() {},
      async setHints() {},
      async setMinSnr(db) {
        modem.minSnrs.push(db)
      },
      close() {
        modem.closed = true
      },
    }
  }

  /// The last message asked for goes out, or does not.
  finish(result: ModemTransmitResult = { sent: true }): void {
    this.sent[this.sent.length - 1].resolve(result)
  }

  decode(message: string, time: number, snr = -10): void {
    this.handle.ondecode!({ mode: "FT8", message, time, timeMillis: time, snr, deltaTime: 0.1, deltaFrequency: 1200, dialFrequency: 14_074_000 })
  }

  slot(time: number): void {
    this.handle.onslot!({ time, timeMillis: time, slot: Math.floor(time / 15_000) % 2 === 0 ? "first" : "second", decodes: 0 })
  }
}

const settle = () => new Promise((resolve) => setTimeout(resolve, 0))

function harness(options: { kind?: ModemKind | null; operating?: boolean; logged?: boolean; reports?: boolean } = {}) {
  const reports: unknown[] = []
  const modems: FakeModem[] = []
  const drafts: { patch: Record<string, unknown>; replace?: boolean; operationUuid?: string }[] = []
  const logs: Record<string, unknown>[] = []
  const logsTo: (string | undefined)[] = []
  const timers = new Map<number, { fn: () => void; ms: number }>()
  let timerIds = 0
  const spots: Spot[][] = []
  let clock = 0
  const spotter = new CqSpotter(
    "signals",
    { put: async (s) => void spots.push(s), remove: async () => {} },
    { setInterval: () => 1, clearInterval: () => {} },
    () => clock,
    () => {},
  )
  const host: SessionHost = {
    open(kind) {
      const modem = new FakeModem(kind)
      modems.push(modem)
      return modem.handle
    },
    kindFor: async () => (options.kind === undefined ? "ft8" : (options.kind as never)),
    radio: async () => ({ dialKHz: 14_074, operating: options.operating ?? true }),
    async updateDraft(patch, opts) {
      drafts.push({ patch, replace: opts.replace, operationUuid: opts.operationUuid })
      return { accepted: true }
    },
    async logQso(qso, opts) {
      logs.push(qso)
      logsTo.push(opts.operationUuid)
      return { logged: options.logged ?? true }
    },
    setTimeout(fn, ms) {
      timers.set(++timerIds, { fn, ms })
      return timerIds
    },
    clearTimeout(handle) {
      timers.delete(handle as number)
    },
    spotter,
    now: () => clock,
    report: (e) => {
      if (!options.reports) throw e
      reports.push(e)
    },
    changed: () => {},
    label: { decode: () => "" },
  }
  const session = new SignalsSession("pane", host)
  session.station = { call: "N0DEV", grid: "FN42hn" }
  return {
    session,
    modems,
    drafts,
    logs,
    logsTo,
    reports,
    spots,
    timers,
    /// Runs every timer waiting, as though its time had come.
    fireTimers: () => {
      const due = [...timers.values()]
      timers.clear()
      for (const timer of due) timer.fn()
    },
    setClock: (ms: number) => {
      clock = ms
    },
  }
}

// The pane follows the radio, but a radio that has not said its mode and
// dial must not swap the modem: an FT8 watch would drop its decodes and spots
// every time the radio reconnects.
test("the modem follows the radio's kind, and keeps the one it has while the radio says none", async () => {
  let kind: ModemKind | null = "ft8"
  const h = harness()
  ;(h.session as unknown as { host: SessionHost }).host.kindFor = async () => kind as never
  await h.session.follow()
  assert.deepEqual(
    h.modems.map((m) => m.kind),
    ["ft8"],
  )
  kind = null
  await h.session.follow()
  assert.equal(h.modems.length, 1, "no kind said: the one there is stays")
  kind = "cw"
  await h.session.follow()
  assert.deepEqual(
    h.modems.map((m) => [m.kind, m.closed]),
    [
      ["ft8", true],
      ["cw", false],
    ],
  )
  await h.session.choose("rtty")
  kind = "ft8"
  await h.session.follow()
  assert.equal(h.modems[h.modems.length - 1].kind, "rtty", "the operator's pick holds over the radio's")
})

// The reply to a slot can only be chosen once that slot is read: a message
// fixed before it would answer what the station said two slots ago.
test("answering a CQ sends in the other slot, and each reply waits for their slot to be read", async () => {
  const h = harness()
  await h.session.follow()
  const modem = h.modems[0]
  modem.decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  assert.deepEqual(
    modem.sent.map((s) => [s.message, s.options?.slot, s.options?.audioHz]),
    [["K1ABC N0DEV FN42", "second", 1500]],
  )
  modem.finish()
  await settle()
  modem.slot(15_000)
  assert.equal(modem.sent.length, 1, "our own slot read moves nothing")
  modem.decode("N0DEV K1ABC -12", 30_000)
  assert.equal(modem.sent.length, 1, "not before their slot is read whole")
  modem.slot(30_000)
  assert.deepEqual(
    modem.sent.map((s) => s.message),
    ["K1ABC N0DEV FN42", "K1ABC N0DEV R-10"],
  )
})

// Logging on 73 is the operator's choice, and the fields are filled as a new
// contact first so a patch never lands on whatever they typed before.
test("the QSO fills the logging fields as a new contact, then patches them, and logs on 73 when asked", async () => {
  const h = harness()
  await h.session.follow()
  h.session.logOn73 = true
  const modem = h.modems[0]
  modem.decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  await settle()
  assert.equal(h.drafts[0].replace, true)
  assert.deepEqual(h.drafts[0].patch, { their: { call: "K1ABC", grid: "FN31" }, our: { sent: "-10" }, mode: "FT8", freq: 14_074, band: "20m" })
  modem.finish()
  await settle()
  modem.decode("N0DEV K1ABC -12", 30_000)
  modem.slot(30_000)
  modem.finish()
  await settle()
  modem.decode("N0DEV K1ABC RR73", 60_000)
  modem.slot(60_000)
  await settle()
  assert.equal(h.drafts[h.drafts.length - 1].replace, undefined, "later fills are patches")
  assert.equal(h.logs.length, 1)
  assert.deepEqual((h.logs[0] as { their: unknown }).their, { call: "K1ABC", grid: "FN31", sent: "-12" })
  modem.finish()
  await settle()
  assert.equal(statusOf(h.session, t).text, t("qsoLogged", { call: "K1ABC" }))
})

// Under SO2R the fields in front may be the other radio's contact.
test("another set's fields are left alone", async () => {
  const h = harness({ operating: false })
  await h.session.follow()
  h.modems[0].decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  await settle()
  assert.equal(h.drafts.length, 0)
})

test("a message that does not go ends the QSO and says why", async () => {
  const h = harness()
  await h.session.follow()
  h.session.callCq()
  h.modems[0].finish({ sent: false, problem: "noComputerAudio" })
  await settle()
  assert.equal(h.session.run!.qso.over, true)
  assert.deepEqual(statusOf(h.session, t), { text: t("noComputerAudio"), problem: true, sending: false })
})

// Stopping must take the message off the radio, not only end the sequence:
// otherwise it keys the transmitter once more after Stop.
test("Stop ends the QSO and the message it has waiting", async () => {
  const h = harness()
  await h.session.follow()
  h.session.callCq()
  h.session.stop()
  assert.equal(h.modems[0].stops, 1)
  assert.equal(statusOf(h.session, t).text, t("stopped"))
})

test("an operation with no call cannot call CQ", async () => {
  const h = harness()
  await h.session.follow()
  h.session.station = { call: "", grid: null }
  h.session.callCq()
  assert.equal(h.modems[0].sent.length, 0)
  assert.equal(statusOf(h.session, t).problem, true)
})

test("FT8 CQs are spotted at the dial", async () => {
  const h = harness()
  await h.session.follow()
  h.modems[0].decode("CQ K1ABC FN31", 0)
  h.modems[0].decode("K1ABC W1AW FN42", 0)
  assert.deepEqual(
    h.spots.flat().map((s) => [s.their?.call, s.freq, s.mode]),
    [["K1ABC", 14_074, "FT8"]],
  )
})

// The Skimmer spots CW and RTTY: two panes spotting one CQ, each by its
// own reading, would put the station on the board twice.
test("a CW CQ is read but not spotted", async () => {
  const h = harness({ kind: "cw" })
  await h.session.follow()
  h.modems[0].handle.onstream!({ id: 1, state: "locked", tracked: true, audioHz: 600, widthHz: 50, rfHz: 14_030_600 })
  h.modems[0].handle.ontext!({ streamId: 1, text: "CQ DE K1ABC K1ABC ", final: true, timeMillis: 0, audioHz: 600, rfHz: 14_030_600 })
  assert.match(h.session.streams.get(1)!.copy, /K1ABC/)
  assert.deepEqual(h.spots, [])
})

// The operator's sensitivity is the app's, kept per kind: the pane shows
// what the modem says it is, one set elsewhere too, and passes a pick on.
test("Min SNR shows the modem's, and a pick reaches it", async () => {
  const h = harness({ kind: "cw" })
  await h.session.follow()
  const shown = () => {
    const scene = sceneOf(h.session, { scroll: 0, maxScroll: 0, rows: new Map() } as never, env, t)
    const control = scene.controls!.find((c) => c.event === "minSnr")!
    return { value: scene.strings![control.value!], options: control.options!.map((o) => o.value) }
  }
  h.modems[0].handle.onstate!({ kind: "cw", problem: null, searching: true, audioHz: 600 })
  assert.equal(shown().value, "auto", "the decoder's own")
  h.modems[0].handle.onstate!({ kind: "cw", problem: null, searching: true, audioHz: 600, minSnr: 12 })
  assert.deepEqual(shown(), { value: "12", options: ["auto", "6", "10", "12", "15", "20", "25", "30"] })
  await h.session.setMinSnr(20)
  await h.session.setMinSnr(null)
  assert.deepEqual(h.modems[0].minSnrs, [20, null])
})

test("the on-air call is the first station call not marked off", () => {
  assert.deepEqual(stationOf({ stationCall: "n0dev, W1AW", stationCallsOff: ["N0DEV"], grid: "FN42" }), { call: "W1AW", grid: "FN42" })
  assert.deepEqual(stationOf({}), { call: "", grid: null })
})

const env = {
  width: 400,
  height: 300,
  colors: { surface: "#ffffff", outlineVariant: "#cccccc" },
  typography: {
    mono: { fontSize: 14, fontFamily: "RobotoMono" },
    label: { fontSize: 12, fontFamily: null },
    body: { fontSize: 14, fontFamily: null },
  },
} as unknown as PanelEnvironment

// A line under the header must not take the click meant for a control there.
test("each callable line is a button painted with its line, under the header", async () => {
  const h = harness()
  await h.session.follow()
  h.modems[0].handle.onstate!({ kind: "ft8", problem: null })
  h.modems[0].decode("CQ K1ABC FN31", 0)
  h.modems[0].decode("W1AW K9XYZ -05", 0)
  h.modems[0].decode("<...> K9XYZ RR73", 15_000)
  const view = { scroll: 0, following: true, maxScroll: 0, rows: new Map() }
  const scene = sceneOf(h.session, view, env, t)
  const buttons = scene.controls!.filter((c) => c.kind === "button")
  assert.deepEqual(
    buttons.map((b) => b.after),
    ["row0", "row1", "row2"],
  )
  assert.ok(scene.layers.some((l) => l.id === "header" && l.blocksPointer && l.fixed))
  assert.equal(view.rows.get(buttons[0].id)!.cq!.call, "K1ABC")
})

test("a placed pane spots through its own source, and drops its spots when taken out", async () => {
  const put: Spot[] = []
  const modems: FakeModem[] = []
  let removed = 0
  const signals = createSignals({
    modems: {
      open: (kind) => {
        const modem = new FakeModem(kind)
        modems.push(modem)
        return modem.handle
      },
      kindFor: async () => "ft8",
    },
    readRadio: async () => null,
    updateDraft: async () => ({ accepted: true }),
    logQso: async () => ({ logged: true }),
    spots: {
      put: async (spots) => void put.push(...spots),
      remove: async () => void removed++,
    },
    setInterval: () => 1,
    clearInterval: () => {},
    setTimeout: () => 1,
    clearTimeout: () => {},
    log: () => {},
  })
  await signals.panel.onPlacement!({ panelKey: "signals", instanceId: "p", placed: true, visible: true, fullSize: false, config: {} }, {} as never)
  await settle()
  modems[0].decode("CQ K1ABC FN31", 0)
  await settle()
  assert.deepEqual(
    signals.spots().map((s) => [s.their?.call, s.freq]),
    [["K1ABC", 14_074]],
  )
  assert.deepEqual(
    put.map((s) => s.their?.call),
    ["K1ABC"],
  )
  await signals.panel.onPlacement!({ panelKey: "signals", instanceId: "p", placed: false, visible: false, fullSize: false, config: {} }, {} as never)
  await settle()
  assert.deepEqual(signals.spots(), [], "nothing hears whether they still call")
  assert.equal(removed, 1)
})

// Escape stops the app's transmitter, which holds only the message waiting:
// between our messages there is none, and a QSO that never heard the stop
// would key the radio again at its next slot.
test("Escape between our messages ends the QSO", async () => {
  const h = harness()
  await h.session.follow()
  const modem = h.modems[0]
  h.session.callCq()
  modem.finish()
  await settle()
  assert.equal(h.session.busy, true)
  modem.handle.onstop!()
  assert.equal(h.session.run!.qso.over, true)
  assert.equal(statusOf(h.session, t).text, t("stopped"))
  modem.slot(15_000)
  assert.equal(modem.sent.length, 1, "nothing goes after the stop")
  assert.equal(h.timers.size, 0, "no repeat left waiting")
})

// A slot whose read never comes (the audio gone, a decoder running late)
// must count as heard empty: waiting on it, the QSO would hold the radio
// with no end and never give up.
test("a slot never read counts as unanswered, and the QSO gives up after its tries", async () => {
  const h = harness()
  await h.session.follow()
  const modem = h.modems[0]
  h.session.callCq()
  // Our CQ went in slot 0; their reply is read as slot 1 ends, and ours
  // (slot 2, from 30 s) must start by 0.7 s in, inside the app's cut-off.
  h.setClock(16_000)
  modem.finish()
  await settle()
  assert.deepEqual(
    [...h.timers.values()].map((timer) => timer.ms),
    [30_700 - 16_000],
  )
  for (let i = 0; i < 6 && !h.session.run!.qso.over; i++) {
    modem.finish()
    await settle()
    h.fireTimers()
  }
  assert.equal(modem.sent.length, 5, "the CQ went out its five times")
  assert.equal(h.reports.length, 0)
  assert.equal(h.session.run!.qso.gaveUp, true)
  assert.equal(h.session.busy, false)
})

// A message asked for ahead of a slot that then moves the QSO on would go
// out stale: our CQ in answer to a station's report, a cycle lost.
test("a message still waiting when the QSO moves on is replaced by the answer", async () => {
  const h = harness()
  await h.session.follow()
  const modem = h.modems[0]
  h.session.callCq()
  modem.decode("N0DEV K1ABC FN31", 15_000)
  modem.slot(15_000)
  assert.equal(modem.stops, 1, "the CQ waiting is taken off")
  modem.finish({ sent: false, problem: "stopped" })
  await settle()
  assert.deepEqual(
    modem.sent.map((s) => s.message),
    ["CQ N0DEV FN42", "K1ABC N0DEV -10"],
  )
  assert.equal(h.session.run!.problem, null, "taken off for the answer, not stopped")
})

// The fills and the log name the operation the QSO's call was sent from:
// one opened since must refuse them, not take the contact.
test("a QSO's fills and its log go to the operation it started in", async () => {
  const h = harness()
  await h.session.follow()
  h.session.logOn73 = true
  h.session.operationUuid = "op-a"
  const modem = h.modems[0]
  modem.decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  h.session.operationUuid = "op-b"
  modem.finish()
  await settle()
  modem.decode("N0DEV K1ABC R-12", 30_000)
  modem.slot(30_000)
  modem.finish()
  await settle()
  assert.deepEqual(new Set(h.drafts.map((d) => d.operationUuid)), new Set(["op-a"]))
  assert.deepEqual(h.logsTo, ["op-a"])
})

// A refused open said again every two seconds floods the console and
// flickers the pane between Starting and the refusal.
test("a refused open is asked again only once the radio or the pick changes, and says so in words", async () => {
  let dial: number | null = null
  const h = harness()
  const host = (h.session as unknown as { host: SessionHost }).host
  host.radio = async () => ({ dialKHz: dial, operating: true })
  await h.session.follow()
  h.modems[0].handle.onerror!({ message: "modemOpen: no radio A" })
  h.modems[0].handle.onclose!()
  await h.session.follow()
  await h.session.follow()
  assert.equal(h.modems.length, 1)
  const view = { scroll: 0, following: true, maxScroll: 0, rows: new Map() }
  assert.ok(sceneOf(h.session, view, env, t).layers.some((l) => l.text?.literal === t("noRadio")))
  dial = 14_074
  await h.session.follow()
  assert.equal(h.modems.length, 2, "the radio came: asked again")
})

// A follow under way when the operator picks a kind must not reopen the
// radio's kind over the pick when it lands.
test("a kind picked while a follow waits on the radio holds", async () => {
  const h = harness()
  await h.session.follow()
  const host = (h.session as unknown as { host: SessionHost }).host
  const asked: ((kind: "ft8") => void)[] = []
  host.kindFor = () => new Promise((resolve) => asked.push(resolve))
  const following = h.session.follow()
  const choosing = h.session.choose("cw")
  // The pick's own follow lands first, the one it overtook after.
  asked[1]("ft8")
  await choosing
  asked[0]("ft8")
  await following
  assert.equal(h.session.kind, "cw")
  assert.equal(h.modems[h.modems.length - 1].kind, "cw")
})

// Each render rebuilds the rows; a click answered against a newer one, the
// list moved on by a slot, must still call the station it was aimed at.
test("a row's button names its decode, not its place in the list", async () => {
  const h = harness()
  await h.session.follow()
  h.modems[0].handle.onstate!({ kind: "ft8", problem: null })
  h.modems[0].decode("CQ K1ABC FN31", 0)
  const view = { scroll: 0, following: true, maxScroll: 0, rows: new Map() }
  const id = sceneOf(h.session, view, env, t).controls!.find((c) => c.kind === "button")!.id
  h.session.decodes.unshift({ ...h.session.decodes[0], message: "CQ W1AW FN42", time: -15_000, cq: { call: "W1AW", grid: "FN42" } })
  sceneOf(h.session, view, env, t)
  assert.equal(view.rows.get(id)!.cq!.call, "K1ABC")
})

// A coordinate outranks the locator stored beside it (locations.md): the
// square sent on the air is the one the station stands in.
test("the grid sent is the operation's coordinate's square, and the refs' locator where they placed it", () => {
  assert.equal(stationOf({ stationCall: "N0DEV", lat: 40.7, lon: -74.0 }).grid, "FN30")
  assert.equal(stationOf({ stationCall: "N0DEV", lat: 40.7, lon: -74.0, grid: "EM79" }).grid, "FN30")
  assert.equal(stationOf({ stationCall: "N0DEV", lat: 40.7, lon: -74.0, grid: "EM79", gridSource: "refs" }).grid, "EM79")
})

// A radio that cannot be read at 73 must not cost the contact: the log
// goes in on its own, and only the fields wait.
test("a QSO is logged on 73 even when the radio cannot be read", async () => {
  const h = harness({ reports: true })
  await h.session.follow()
  ;(h.session as unknown as { host: SessionHost }).host.radio = async () => {
    throw new Error("radio gone")
  }
  h.session.logOn73 = true
  const modem = h.modems[0]
  modem.decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  modem.finish()
  await settle()
  modem.decode("N0DEV K1ABC R-12", 30_000)
  modem.slot(30_000)
  modem.finish()
  await settle()
  assert.equal(h.logs.length, 1)
  assert.equal(h.drafts.length, 0, "whose fields they are is not known")
  assert.ok(h.reports.length > 0, "said, not swallowed")
})

// Two fills under way when one logs: the later must not put the logged
// contact back in the fields.
test("a fill that lands after the log leaves the fields alone", async () => {
  const h = harness()
  await h.session.follow()
  h.session.logOn73 = true
  const host = (h.session as unknown as { host: SessionHost }).host
  const waiting: (() => void)[] = []
  const radio = host.radio
  const modem = h.modems[0]
  modem.decode("CQ K1ABC FN31", 0)
  h.session.callFrom(h.session.decodes[0])
  modem.finish()
  await settle()
  host.radio = () => new Promise((resolve) => waiting.push(() => void radio().then(resolve)))
  modem.decode("N0DEV K1ABC R-12", 30_000)
  modem.slot(30_000)
  modem.finish()
  await settle()
  assert.equal(waiting.length, 2, "the slot's fill and the sent message's")
  const before = h.drafts.length
  waiting[1]()
  await settle()
  assert.equal(h.logs.length, 1)
  waiting[0]()
  await settle()
  assert.equal(h.drafts.length, before + 1, "only the fill that logged")
})

// The modem gone with the radio: a QSO waiting on its slots would hold
// "calling" with nothing to hear or send.
test("the modem closed by the app ends the QSO", async () => {
  const h = harness()
  await h.session.follow()
  h.session.callCq()
  h.modems[0].finish()
  await settle()
  h.modems[0].handle.onclose!()
  assert.equal(h.session.run!.qso.over, true)
  assert.equal(h.session.busy, false)
  assert.equal(h.timers.size, 0)
})

// Followed every two seconds, a radio that cannot be read would report
// each time and leave the pane on Starting with no reason given.
test("a radio that cannot be read is said once, in the pane, until it can be", async () => {
  const h = harness({ reports: true })
  const host = (h.session as unknown as { host: SessionHost }).host
  const radio = host.radio
  host.radio = async () => {
    throw new Error("no answer")
  }
  await h.session.follow()
  await h.session.follow()
  assert.equal(h.reports.length, 1)
  const view = { scroll: 0, following: true, maxScroll: 0, rows: new Map() }
  assert.ok(sceneOf(h.session, view, env, t).layers.some((l) => l.text?.literal === t("cannotReadRadio")))
  host.radio = radio
  await h.session.follow()
  assert.equal(h.modems.length, 1, "read again: the modem opens")
  const texts = sceneOf(h.session, view, env, t).layers.map((l) => l.text?.literal)
  assert.ok(texts.includes(t("starting")))
  assert.ok(!texts.includes(t("cannotReadRadio")), "read, it no longer says it cannot be")
  host.radio = async () => {
    throw new Error("no answer")
  }
  await h.session.follow()
  assert.equal(h.reports.length, 2, "a new streak is said again")
})

// The operator's pick needs nothing from the radio: blocked on the read,
// the pane would say it cannot read the radio and never open what was picked.
test("a kind picked while the radio cannot be read opens", async () => {
  const h = harness({ reports: true })
  const host = (h.session as unknown as { host: SessionHost }).host
  host.radio = async () => {
    throw new Error("no answer")
  }
  await h.session.follow()
  assert.equal(h.modems.length, 0, "Auto has no kind to open")
  await h.session.choose("ft8")
  assert.deepEqual(
    h.modems.map((m) => m.kind),
    ["ft8"],
  )
})

// Followed every two seconds, a read slower than that lands after the next
// one: an old failure must not say a radio read since cannot be read.
test("a read that lands after a newer one is not heard", async () => {
  const h = harness({ reports: true })
  const host = (h.session as unknown as { host: SessionHost }).host
  const reads: { resolve: (r: { dialKHz: number | null; operating: boolean }) => void; reject: (e: unknown) => void }[] = []
  host.radio = () => new Promise((resolve, reject) => reads.push({ resolve, reject }))
  const older = h.session.follow()
  const newer = h.session.follow()
  await settle()
  reads[1].resolve({ dialKHz: 14_074, operating: true })
  await newer
  reads[0].reject(new Error("timed out"))
  await older
  assert.equal(h.session.unread, false)
  assert.equal(h.reports.length, 0)
  assert.equal(h.modems.length, 1)
})

// The pane is a trial: an operator who reads it as finished trusts a decode
// or a sent message it has not earned. The bar stays put over the controls
// and the rows as they scroll, so it is never scrolled out of sight.
test("says it is experimental across the top, above the controls, wherever the rows are scrolled", async () => {
  const h = harness()
  await h.session.follow()
  const view = { scroll: 500, following: false, maxScroll: 0, rows: new Map() }
  const scene = sceneOf(h.session, view, env, t)
  const words = scene.layers.filter((l) => l.id.startsWith("experimental") && l.text != null)
  assert.equal(words.map((l) => l.text!.literal).join(" "), t("experimental"), "the bar says it all, on as many lines as it takes")
  assert.ok(
    words.every((l) => l.fixed),
    "it does not scroll away",
  )
  const bar = scene.layers.find((l) => l.id === "experimentalBar")!
  assert.ok(
    words.every((l) => l.y + l.height <= bar.y + bar.height),
    "its words sit on the bar",
  )
  for (const control of scene.controls!.filter((c) => c.fixed)) assert.ok(control.y! >= bar.y + bar.height, `${control.id} is under the bar`)
})
