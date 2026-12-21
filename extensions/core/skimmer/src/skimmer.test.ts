// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { describe, it } from "node:test"

import type {
  ModemHandle,
  ModemKind,
  ModemOpenOptions,
  ModemRange,
  PanelEnvironment,
  PanelRadioSet,
  PanelScene,
  Spot,
  SuggestedQso,
} from "@ham2k/extension-sdk"

import { createSkimmer, type SkimmerHost } from "./panel.ts"
import { CQ_KEPT_MILLIS, RESPOT_EVERY_MILLIS } from "../../../shared/cqSpotter.ts"

const env = {
  width: 400,
  height: 300,
  colors: { surface: "#ffffff", surfaceContainer: "#eeeeee" },
  typography: {
    mono: { fontSize: 14, fontFamily: "RobotoMono" },
    label: { fontSize: 12, fontFamily: null },
    body: { fontSize: 14, fontFamily: null },
  },
} as unknown as PanelEnvironment

type Rendered = { kind: "scene"; title: string; scene: PanelScene } | { kind: "markdown"; title: string; content: string }

/// Every word a render shows, a scene's text layers a line each.
function textOf(out: Rendered): string {
  return out.kind === "markdown" ? out.content : out.scene.layers.flatMap((l) => (l.text?.literal != null ? [l.text.literal] : [])).join("\n")
}

class FakeHandle {
  onstate: ModemHandle["onstate"] = null
  onstream: ModemHandle["onstream"] = null
  ontext: ModemHandle["ontext"] = null
  ondecode = null
  onslot = null
  onerror: ModemHandle["onerror"] = null
  onclose: ModemHandle["onclose"] = null
  closed = false
  ranges: ModemRange[] = []
  readonly kind: ModemKind
  readonly options: ModemOpenOptions
  constructor(kind: ModemKind, options: ModemOpenOptions) {
    this.kind = kind
    this.options = options
  }
  async track() {
    return null
  }
  async search() {}
  async transmit() {
    return { sent: false } as never
  }
  refuseRange: string | null = null
  readonly minSnrs: (number | null)[] = []
  async setMinSnr(db: number | null) {
    this.minSnrs.push(db)
  }
  async setRange(range: ModemRange) {
    this.ranges.push(range)
    if (this.refuseRange != null) throw new Error(this.refuseRange)
  }
  /// The app refuses the open, as it does a radio that is not there.
  refuse(message: string) {
    this.onerror?.({ message })
    this.onclose?.()
  }
  close() {
    this.closed = true
  }
  /// A station at `kHz` sends `pieces`, each final.
  hear(id: number, kHz: number, ...pieces: string[]) {
    this.onstream?.({ id, state: "locked", tracked: false, widthHz: 50, rfHz: kHz * 1000, wpm: 24, snr: 12 })
    for (const text of pieces) this.ontext?.({ streamId: id, text, final: true, timeMillis: clock.now, rfHz: kHz * 1000 })
  }
}

const clock = { now: 1_000_000 }

function fakeHost() {
  const opened: FakeHandle[] = []
  const board = new Map<string, Spot>()
  const puts: Spot[] = []
  let interval: (() => void) | null = null
  const tuned: PanelRadioSet[] = []
  const suggested: { qso: SuggestedQso; operationUuid?: string }[] = []
  /// What the radio and the operation answer a click with.
  const answers: { tune: { accepted: boolean; reason?: string }; work: boolean } = { tune: { accepted: true }, work: true }
  const host: SkimmerHost = {
    modems: {
      open(kind, options = {}) {
        const handle = new FakeHandle(kind, options)
        opened.push(handle)
        return handle as unknown as ModemHandle
      },
    },
    spots: {
      async put(spots) {
        for (const spot of spots) {
          puts.push(spot)
          board.set(spot.key!, spot)
        }
      },
      async remove(keys = []) {
        for (const key of keys) board.delete(key)
      },
    },
    setInterval: (fn) => {
      interval = fn
      return 1
    },
    clearInterval: () => {
      interval = null
    },
    log: () => {},
    // Set A works the logging radio, `radio1`; any other id is its own radio.
    readRadio: async (id) => ({ id: id === "A" ? "radio1" : id, modes: ["USB", "CW", "RTTY"] }) as never,
    async setRadio(args) {
      tuned.push(args)
      return answers.tune as never
    },
    async suggestQso(args) {
      suggested.push(args)
      return { accepted: answers.work }
    },
  }
  return { host, opened, board, puts, tuned, suggested, answers, expire: () => interval?.() }
}

const ctx = {} as never
const placement = (instanceId: string, placed: boolean, config: Record<string, string | number> = {}) => ({
  panelKey: "skimmer",
  instanceId,
  placed,
  visible: false,
  fullSize: false,
  config,
})

describe("skimmer panes", () => {
  it("run a skimmer from placement, hidden behind a tab too, and stop it once removed", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("ext:skimmer:skimmer#1", true, { radio: "B", mode: "rtty", fromKHz: 14080, toKHz: 14100 }), ctx)
    assert.equal(opened.length, 1, "a pane nobody looks at still skims, or it spots nothing")
    assert.equal(opened[0].kind, "rttySkimmer")
    assert.deepEqual(opened[0].options, { radio: "B", fromKHz: 14080, toKHz: 14100, maxStreams: undefined })
    await panel.onPlacement!(placement("ext:skimmer:skimmer#1", false), ctx)
    assert.equal(opened[0].closed, true)
  })

  it("move the skimmer for a new range, and open another only for another radio or mode", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = (config: Record<string, string | number>) => ({ panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config, reason: "tick:2" })
    await panel.onPlacement!(placement("p", true, { mode: "cw", fromKHz: 7000, toKHz: 7040 }), ctx)
    await panel.render(args({ mode: "cw", fromKHz: 7000, toKHz: 7040 }), ctx)
    assert.equal(opened.length, 1, "a render of the same setup must not reopen the skimmer, or every tick loses its stations")
    await panel.render(args({ mode: "cw", fromKHz: "7010", toKHz: "7040" }), ctx)
    assert.equal(opened.length, 1)
    assert.deepEqual(opened[0].ranges, [{ fromKHz: 7010, toKHz: 7040 }])
    await panel.render(args({ mode: "rtty", fromKHz: 7010, toKHz: 7040 }), ctx)
    assert.equal(opened.length, 2)
    assert.equal(opened[0].closed, true)
    assert.equal(opened[1].kind, "rttySkimmer")
  })

  it("spot the stations calling CQ at their own frequency, and not the ones working someone", async () => {
    const { host, opened, board } = fakeHost()
    const { panel, spots } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].hear(1, 7012.3, "CQ CQ DE K1A", "BC K1ABC K")
    opened[0].hear(2, 7020.0, "K1ABC DE N0DEV 5NN ")
    assert.deepEqual([...board.keys()], ["K1ABC 40m CW"])
    const spot = board.get("K1ABC 40m CW")!
    assert.equal(spot.freq, 7012.3)
    assert.equal(spot.mode, "CW")
    assert.equal(spot.spot.timeInMillis, clock.now)
    assert.deepEqual(spots(), [spot], "fetchSpots answers with what is held, or each refresh clears the pushed spots")
  })

  // A station's CQ says who it wants; the spot carries it, beside how
  // strong and fast it came in, as a skimmer network's spot does.
  it("label a spot with how the station was heard and the CQ it sent", async () => {
    const { host, opened, board } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].hear(1, 14025, "CQ POTA DE K1ABC K1ABC ")
    opened[0].hear(2, 7030, "CQ DE W1AW W1AW ")
    assert.equal(board.get("K1ABC 20m CW")!.spot.label, "Heard 12 dB 24 WPM - CQ POTA")
    assert.equal(board.get("W1AW 40m CW")!.spot.label, "Heard 12 dB 24 WPM - CQ")
  })

  it("put a station calling again at most once a minute, and take it off ten minutes after its last CQ", async () => {
    const { host, opened, board, puts, expire } = fakeHost()
    const { panel, spots } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("p", true), ctx)
    const start = clock.now
    opened[0].hear(1, 14025, "CQ K1ABC K1ABC ")
    clock.now += RESPOT_EVERY_MILLIS / 2
    opened[0].hear(1, 14025, "CQ K1ABC K1ABC ")
    assert.equal(puts.length, 1)
    assert.equal(spots()[0].spot.timeInMillis, clock.now, "fetchSpots gives the last CQ's time, or the spot ages while the station calls")
    clock.now += RESPOT_EVERY_MILLIS
    opened[0].hear(1, 14025, "CQ K1ABC K1ABC ")
    assert.equal(puts.length, 2)
    clock.now += CQ_KEPT_MILLIS + 1
    expire()
    assert.equal(board.size, 0)
    clock.now = start
  })

  it("take off only what no other placed pane heard when one is removed", async () => {
    const { host, opened, board } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("a", true), ctx)
    await panel.onPlacement!(placement("b", true), ctx)
    opened[0].hear(1, 7012, "CQ K1ABC K1ABC ")
    opened[1].hear(1, 7012, "CQ K1ABC K1ABC ")
    opened[1].hear(2, 7030, "CQ W1AW W1AW ")
    await panel.onPlacement!(placement("b", false), ctx)
    assert.deepEqual([...board.keys()], ["K1ABC 40m CW"])
  })

  it("show the stations by frequency, with the problem when there is one", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = {
      panelKey: "skimmer",
      instanceId: "p",
      operation: {},
      qsoCount: 0,
      config: { fromKHz: 7000, toKHz: 7040 },
      reason: "initial",
      environment: env,
    }
    await panel.onPlacement!(placement("p", true, args.config), ctx)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: "noIq" })
    let out = (await panel.render(args, ctx)) as Rendered
    assert.equal(out.title, "CW Skimmer 7000–7040")
    assert.match(textOf(out), /Waiting for IQ/)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: null, fromKHz: 7000, toKHz: 7040 })
    opened[0].hear(2, 7030, "TEST | `x`")
    opened[0].hear(1, 7012, "CQ K1ABC K1ABC ")
    out = (await panel.render(args, ctx)) as Rendered
    assert.equal(out.kind, "scene")
    const rows = out.kind === "scene" ? out.scene.layers.filter((l) => l.id.startsWith("row")) : []
    assert.deepEqual(
      rows.map((r) => r.text!.literal!.trim().split(/\s+/)[0]),
      ["7012.0", "7030.0"],
    )
    assert.match(rows[0].text!.literal!, /K1ABC/)
    assert.equal(rows[0].text!.fontWeight, 700, "a station with a call stands out")
    assert.equal(rows[1].text!.fontWeight, undefined)
    assert.match(rows[1].text!.literal!, /TEST \| `x`$/, "the copy shows as sent")
  })

  // A frequency is where the radio goes, a call is a contact to start: each
  // click must reach the station drawn under it, even after the list moved.
  it("tune the radio to a station's frequency, and start a contact with its call, on a click", async () => {
    const { host, opened, tuned, suggested } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: { uuid: "op1" }, qsoCount: 0, config: { radio: "A" }, reason: "tick:2", environment: env }
    await panel.onPlacement!(placement("p", true, args.config), ctx)
    opened[0].hear(7, 7012.3, "CQ TEST K1ABC K1ABC ")
    opened[0].hear(8, 7030, "5NN TU ")
    const out = (await panel.render(args, ctx)) as Rendered
    const controls = out.kind === "scene" ? (out.scene.controls ?? []).filter((c) => c.event !== "minSnr") : []
    assert.deepEqual(
      controls.map((c) => [c.event, c.after]),
      [
        ["qsy", "row0"],
        ["call", "row0"],
        ["qsy", "row1"],
      ],
      "painted with its line, under the header's cover, and only a station with a call can be worked",
    )
    // A station heard below K1ABC moves it down the list before the click lands.
    opened[0].hear(9, 7001, "QRL? ")
    await panel.render(args, ctx)
    const click = (control: (typeof controls)[number]) =>
      panel.onEvent!({ ...args, event: { controlId: control.id, action: control.event!, phase: "activate", sequence: 1 } }, ctx)
    await click(controls[0])
    assert.deepEqual(tuned, [{ id: "radio1", selection: "radio1", frequencyHz: 7_012_300, mode: "CW" }])
    await click(controls[1])
    assert.deepEqual(suggested, [{ qso: { their: { call: "K1ABC" }, freq: 7012.3, band: "40m", mode: "CW" }, operationUuid: "op1" }])
  })

  // The operator's sensitivity is the app's, kept for every skimmer of the
  // mode: the pane shows what the skimmer says, and a pick reaches it.
  it("show Min SNR as the skimmer says it, and pass a pick on", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, reason: "tick:2", environment: env }
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: null, minSnr: 15 })
    const scene = ((await panel.render(args, ctx)) as Rendered as { scene: PanelScene }).scene
    const control = scene.controls!.find((c) => c.event === "minSnr")!
    assert.equal(scene.strings![control.value!], "15")
    const pick = (text: string) => panel.onEvent!({ ...args, event: { controlId: control.id, action: "minSnr", text, phase: "activate", sequence: 1 } }, ctx)
    await pick("20")
    await pick("auto")
    assert.deepEqual(opened[0].minSnrs, [20, null])
  })

  // A pick with no skimmer running would reach nothing and snap back to Auto.
  it("offer Min SNR only while a skimmer runs", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, reason: "tick:2", environment: env }
    const offered = async () =>
      ((await panel.render(args, ctx)) as Rendered as { scene: PanelScene }).scene.controls?.some((c) => c.event === "minSnr") ?? false
    await panel.onPlacement!(placement("p", true), ctx)
    assert.equal(await offered(), false, "opened, not yet running")
    opened[0].onstate?.({ kind: "cwSkimmer", problem: null, minSnr: 15 })
    assert.equal(await offered(), true)
    opened[0].onclose?.()
    assert.equal(await offered(), false, "closed by the app")
  })

  // Without a selection the host checks the id against the logging radio,
  // and refuses a pane skimming any other as `changed`.
  it("tune the pane's own radio when it is not the logging one", async () => {
    const { host, opened, tuned } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: { radio: "radio2" }, reason: "tick:2", environment: env }
    await panel.onPlacement!(placement("p", true, args.config), ctx)
    opened[0].hear(1, 14025, "TEST ")
    const out = (await panel.render(args, ctx)) as Rendered
    const qsy = out.kind === "scene" ? out.scene.controls!.find((c) => c.event === "qsy")! : null
    await panel.onEvent!({ ...args, event: { controlId: qsy!.id, action: "qsy", phase: "activate", sequence: 1 } }, ctx)
    assert.deepEqual(tuned, [{ id: "radio2", selection: "radio2", frequencyHz: 14_025_000, mode: "CW" }])
  })

  // A radio transmitting, or no operation in front, is the station's state,
  // not a fault: thrown, it would be reported as one and its words lost.
  it("say in the pane why a click did nothing, for a while", async () => {
    const { host, opened, answers } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, reason: "tick:2", environment: env }
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].hear(1, 14025, "CQ K1ABC K1ABC ")
    const controls = ((await panel.render(args, ctx)) as Rendered as { scene: PanelScene }).scene.controls!
    const click = (event: string) =>
      panel.onEvent!({ ...args, event: { controlId: controls.find((c) => c.event === event)!.id, action: event, phase: "activate", sequence: 1 } }, ctx)
    answers.tune = { accepted: false, reason: "transmitting" }
    await click("qsy")
    assert.match(textOf((await panel.render(args, ctx)) as Rendered).replace(/\n/g, " "), /Could not tune there: the radio is transmitting\./)
    answers.work = false
    await click("call")
    const said = textOf((await panel.render(args, ctx)) as Rendered).replace(/\n/g, " ")
    assert.match(said, /no operation is open in front/)
    assert.doesNotMatch(said, /Could not tune/, "a click says only its own refusal")
    const start = clock.now
    clock.now += 10_001
    assert.doesNotMatch(textOf((await panel.render(args, ctx)) as Rendered), /Could not/)
    clock.now = start
  })

  // A scene's text layer draws one line and cuts the rest: a sentence the
  // operator has to act on must go on as many lines as it takes.
  it("wrap what it says to a narrow pane, rather than cutting it", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const narrow = { ...env, width: 220 } as PanelEnvironment
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, reason: "tick:2", environment: narrow }
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: "outOfRange" })
    const scene = ((await panel.render(args, ctx)) as Rendered as { scene: PanelScene }).scene
    const fits = Math.floor((220 - 16) / (12 * 0.6))
    const lines = scene.layers.filter((l) => l.text?.literal != null && l.text.size === 12)
    assert.ok(
      lines.every((l) => l.text!.literal!.length <= fits),
      "every line fits its pane",
    )
    const said = lines.map((l) => l.text!.literal).join(" ")
    assert.match(said, /Experimental: still being tested, and may change or not work as expected\./)
    assert.match(said, /Tune the radio's scope there, or change the range\./)
    const ys = lines.map((l) => l.y)
    assert.equal(new Set(ys).size, ys.length, "no line drawn over another")
  })

  it("keep the columns lined up, and the whole call clickable, past a long call", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, reason: "tick:2", environment: env }
    await panel.onPlacement!(placement("p", true), ctx)
    opened[0].hear(1, 14025, "CQ KH6/K1ABC/P KH6/K1ABC/P ")
    opened[0].hear(2, 14030, "CQ W1AW W1AW ")
    const scene = ((await panel.render(args, ctx)) as Rendered as { scene: PanelScene }).scene
    const rows = scene.layers.filter((l) => l.id.startsWith("row")).map((l) => l.text!.literal!)
    const columns = scene.layers.find((l) => l.id === "columns")!.text!.literal!
    for (const row of rows) assert.equal(row.indexOf(" 24  12"), columns.indexOf("WPM"), row)
    const long = scene.controls!.find((c) => c.label.includes("KH6/K1ABC/P"))!
    assert.ok(Math.abs(long.width! - "KH6/K1ABC/P".length * 14 * 0.6) < 1e-9)
  })

  describe("when something goes wrong", () => {
    const render = (instanceId: string, config: Record<string, string | number>) => ({
      panelKey: "skimmer",
      instanceId,
      operation: {},
      qsoCount: 0,
      config,
      reason: "tick:2",
      environment: env,
    })
    const contentOf = async (panel: ReturnType<typeof createSkimmer>["panel"], instanceId: string, config: Record<string, string | number>) =>
      textOf((await panel.render(render(instanceId, config), ctx)) as Rendered)

    // Opened again on every two-second render, a refusal would show
    // "Starting…" for good and ask the app again and again.
    it("a refused open shows why, and is not tried again until the form changes", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      await panel.onPlacement!(placement("p", true, { radio: "B" }), ctx)
      opened[0].refuse("no radio B")
      assert.match(await contentOf(panel, "p", { radio: "B" }), /stopped: no radio B/)
      assert.match(await contentOf(panel, "p", { radio: "B" }), /stopped: no radio B/)
      assert.equal(opened.length, 1)
      await contentOf(panel, "p", { radio: "A" })
      assert.equal(opened.length, 2)
    })

    // The pane is a trial: an operator who reads it as finished trusts a
    // station it has not earned. The bar stays put over the stations as they
    // scroll, so it is never scrolled out of sight.
    it("says it is experimental across the top, starting, reading or stopped, wherever it is scrolled", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      assert.match(await contentOf(panel, "q", {}), /^> Experimental: .*\n\n_Starting…_$/)
      await panel.onPlacement!(placement("p", true, { radio: "A" }), ctx)
      for (let i = 0; i < 30; i++) opened[0].hear(i, 7000 + i, "CQ K1ABC K1ABC ")
      await panel.onEvent!(
        { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: {}, event: { action: "scrolled", value: 400 } } as never,
        ctx,
      )
      const out = (await panel.render(render("p", { radio: "A" }), ctx)) as Rendered
      assert.equal(out.kind, "scene")
      const scene = (out as { scene: PanelScene }).scene
      assert.ok(scene.values.scroll > 0, "scrolled")
      const bar = scene.layers.find((l) => l.text?.literal?.startsWith("Experimental:"))
      assert.ok(bar, "the bar is there")
      assert.equal(bar.fixed, true, "it does not scroll away")
      assert.equal(bar.y, Math.min(...scene.layers.filter((l) => l.text != null).map((l) => l.y)), "nothing is above it")
      opened[0].refuse("no radio A")
      assert.match(await contentOf(panel, "p", { radio: "A" }), /^Experimental: [^\n]*\n.*stopped: no radio A/s)
    })

    // Read through impulse noise, stations go missing from the list: an
    // operator not told why would take the band for a quiet one.
    it("says impulse noise is on the band while the skimmer reads through it, and the range again once it passes", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      await panel.onPlacement!(placement("p", true, { radio: "A" }), ctx)
      opened[0].onstate?.({ kind: "cwSkimmer", problem: null, fromKHz: 7000, toKHz: 7040, impulses: true })
      opened[0].hear(1, 7025, "CQ K1ABC K1ABC ")
      assert.match(await contentOf(panel, "p", { radio: "A" }), /Impulse noise on the band/)
      opened[0].onstate?.({ kind: "cwSkimmer", problem: null, fromKHz: 7000, toKHz: 7040 })
      const after = await contentOf(panel, "p", { radio: "A" })
      assert.doesNotMatch(after, /Impulse noise/)
      assert.match(after, /Reading 7000\.0 to 7040\.0 kHz/)
    })

    it("a range or a count the app would refuse opens nothing and says what to fix", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      await panel.onPlacement!(placement("p", true, { fromKHz: 7040, toKHz: 7000 }), ctx)
      assert.equal(opened.length, 0)
      assert.match(await contentOf(panel, "p", { fromKHz: 7040, toKHz: 7000 }), /From must be below To/)
      assert.match(await contentOf(panel, "p", { maxStreams: 100 }), /whole number from 1 to 64/)
      assert.equal(opened.length, 0)
      await contentOf(panel, "p", { fromKHz: 7000, toKHz: 7040 })
      assert.equal(opened.length, 1)
    })

    // A refused move leaves the skimmer reading the old range: it has not
    // stopped, and once a move is taken nothing is wrong.
    it("a refused move says so until a move is taken", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      await panel.onPlacement!(placement("p", true, { fromKHz: 7000, toKHz: 7040 }), ctx)
      opened[0].onstate?.({ kind: "cwSkimmer", problem: null, fromKHz: 7000, toKHz: 7040 })
      opened[0].refuseRange = "too wide"
      await contentOf(panel, "p", { fromKHz: 7000, toKHz: 7400 })
      await Promise.resolve()
      const refused = await contentOf(panel, "p", { fromKHz: 7000, toKHz: 7400 })
      assert.match(refused, /Could not move to that range: too wide/)
      assert.doesNotMatch(refused, /stopped/)
      opened[0].refuseRange = null
      await contentOf(panel, "p", { fromKHz: 7000, toKHz: 7020 })
      await Promise.resolve()
      assert.doesNotMatch(await contentOf(panel, "p", { fromKHz: 7000, toKHz: 7020 }), /Could not move/)
    })

    // Only a placement's removal closes a skimmer: one opened by a render
    // would read and spot for a pane that is gone.
    it("a render opens no skimmer for a pane that was never placed", async () => {
      const { host, opened } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      assert.match(await contentOf(panel, "p", {}), /Starting/)
      assert.equal(opened.length, 0)
    })

    it("another radio takes off what the old one heard", async () => {
      const { host, opened, board } = fakeHost()
      const { panel } = createSkimmer(host, () => clock.now)
      await panel.onPlacement!(placement("p", true, { radio: "A" }), ctx)
      opened[0].hear(1, 7012, "CQ K1ABC K1ABC ")
      await contentOf(panel, "p", { radio: "B" })
      assert.equal(board.size, 0)
    })
  })
})
