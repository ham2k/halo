// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { describe, it } from "node:test"

import type { ModemHandle, ModemKind, ModemOpenOptions, ModemRange, Spot } from "@ham2k/extension-sdk"

import { createSkimmer, type SkimmerHost } from "./panel.ts"
import { CQ_KEPT_MILLIS, RESPOT_EVERY_MILLIS } from "../../../shared/cqSpotter.ts"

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
  }
  return { host, opened, board, puts, expire: () => interval?.() }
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

  it("put a station calling again at most once a minute, and take it off ten minutes after its last CQ", async () => {
    const { host, opened, board, puts, expire } = fakeHost()
    const { panel, spots } = createSkimmer(host, () => clock.now)
    await panel.onPlacement!(placement("p", true), ctx)
    const start = clock.now
    opened[0].hear(1, 14025, "CQ K1ABC ")
    clock.now += RESPOT_EVERY_MILLIS / 2
    opened[0].hear(1, 14025, "CQ K1ABC ")
    assert.equal(puts.length, 1)
    assert.equal(spots()[0].spot.timeInMillis, clock.now, "fetchSpots gives the last CQ's time, or the spot ages while the station calls")
    clock.now += RESPOT_EVERY_MILLIS
    opened[0].hear(1, 14025, "CQ K1ABC ")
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
    opened[0].hear(1, 7012, "CQ K1ABC ")
    opened[1].hear(1, 7012, "CQ K1ABC ")
    opened[1].hear(2, 7030, "CQ W1AW ")
    await panel.onPlacement!(placement("b", false), ctx)
    assert.deepEqual([...board.keys()], ["K1ABC 40m CW"])
  })

  it("show the stations by frequency, with the problem when there is one", async () => {
    const { host, opened } = fakeHost()
    const { panel } = createSkimmer(host, () => clock.now)
    const args = { panelKey: "skimmer", instanceId: "p", operation: {}, qsoCount: 0, config: { fromKHz: 7000, toKHz: 7040 }, reason: "initial" }
    await panel.onPlacement!(placement("p", true, args.config), ctx)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: "noIq" })
    let out = (await panel.render(args, ctx)) as { title: string; content: string }
    assert.equal(out.title, "CW Skimmer 7000–7040")
    assert.match(out.content, /Waiting for IQ/)
    opened[0].onstate?.({ kind: "cwSkimmer", problem: null, fromKHz: 7000, toKHz: 7040 })
    opened[0].hear(2, 7030, "TEST | `x`")
    opened[0].hear(1, 7012, "CQ K1ABC ")
    out = (await panel.render(args, ctx)) as { title: string; content: string }
    const rows = out.content.split("\n").filter((line) => /^\d/.test(line))
    assert.deepEqual(
      rows.map((r) => r.split(" | ")[0]),
      ["7012.0", "7030.0"],
    )
    assert.match(rows[0], /\*\*K1ABC\*\*/)
    assert.equal(rows[1].split(" | ").length, 5, "a pipe in the copy must not open a cell")
  })

  describe("when something goes wrong", () => {
    const render = (instanceId: string, config: Record<string, string | number>) => ({
      panelKey: "skimmer",
      instanceId,
      operation: {},
      qsoCount: 0,
      config,
      reason: "tick:2",
    })
    const contentOf = async (panel: ReturnType<typeof createSkimmer>["panel"], instanceId: string, config: Record<string, string | number>) =>
      ((await panel.render(render(instanceId, config), ctx)) as { content: string }).content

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
      opened[0].hear(1, 7012, "CQ K1ABC ")
      await contentOf(panel, "p", { radio: "B" })
      assert.equal(board.size, 0)
    })
  })
})
