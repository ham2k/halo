// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// `host.modems` — the handle the SDK builds over the kernel's socket
// surface. The app's own rules (the grant, the shared modem, the event
// shapes) are tested through the real kernel in
// app/test/extension/modem_host_calls_test.dart; these cover what only the
// wrapper decides: that the handle exists before the app is asked to open,
// which handler each event reaches, and that a closed handle neither steers
// nor hears.

import { describe, it, beforeEach } from "node:test"
import assert from "node:assert/strict"

interface Call {
  method: string
  params: Record<string, unknown>
}

let calls: Call[]
let listeners: Map<number, (event: Record<string, unknown>) => unknown>
let refuse: string | null
;(globalThis as Record<string, unknown>).__halo = {
  hostCall(method: string, params: Record<string, unknown>) {
    calls.push({ method, params })
    // Refused as an app that does not know the method refuses it: no events.
    if (refuse) return Promise.reject(new Error(refuse))
    return Promise.resolve(method === "modemTrack" ? 3 : method === "modemTransmit" ? { sent: false, problem: "busy" } : null)
  },
  registerSocket(listener: (event: Record<string, unknown>) => unknown) {
    const id = listeners.size + 1
    listeners.set(id, listener)
    return id
  },
  log() {},
}

const { host } = await import("./index.ts")

function deliver(socketId: number, event: Record<string, unknown>) {
  listeners.get(socketId)!(event)
}

describe("host.modems", () => {
  beforeEach(() => {
    calls = []
    listeners = new Map()
    refuse = null
  })

  it("asks the app to open under the id its handle was registered with", () => {
    const cw = host.modems.open("cw", { radio: "B" })

    // Registered first, or the state the app sends at once would arrive for
    // an id nothing is listening on.
    assert.equal(listeners.size, 1)
    assert.deepEqual(calls, [{ method: "modemOpen", params: { socketId: 1, kind: "cw", radio: "B" } }])
    assert.equal(cw.kind, "cw")
  })

  it("hands each event to its own handler, without its type", () => {
    const ft8 = host.modems.open("ft8")
    const heard: [string, unknown][] = []
    ft8.onstate = (s) => heard.push(["state", s])
    ft8.ondecode = (d) => heard.push(["decode", d])
    ft8.onstream = (s) => heard.push(["stream", s])
    ft8.onslot = (s) => heard.push(["slot", s])

    deliver(1, { type: "state", kind: "ft8", problem: null })
    deliver(1, { type: "decode", mode: "FT8", message: "CQ K1ABC FN42", time: 0, timeMillis: 0, deltaTime: 0.1, deltaFrequency: 1200 })
    deliver(1, { type: "slot", time: 0, timeMillis: 0, slot: "first", decodes: 1 })

    assert.deepEqual(heard, [
      ["state", { kind: "ft8", problem: null }],
      ["decode", { mode: "FT8", message: "CQ K1ABC FN42", time: 0, timeMillis: 0, deltaTime: 0.1, deltaFrequency: 1200 }],
      ["slot", { time: 0, timeMillis: 0, slot: "first", decodes: 1 }],
    ])
  })

  it("steers and transmits under its own id, answering track with the stream and transmit with its outcome", async () => {
    const cw = host.modems.open("cw")
    assert.equal(await cw.track({ audioHz: 650 }), 3)
    await cw.search()
    assert.deepEqual(await cw.transmit("CQ K1ABC FN42", { slot: "second", audioHz: 1500 }), { sent: false, problem: "busy" })
    assert.deepEqual(calls.slice(1), [
      { method: "modemTrack", params: { socketId: 1, audioHz: 650 } },
      { method: "modemSearch", params: { socketId: 1 } },
      { method: "modemTransmit", params: { socketId: 1, message: "CQ K1ABC FN42", slot: "second", audioHz: 1500 } },
    ])
  })

  // A range left out is the IQ's edge: sent as undefined, the app would
  // read the key as given and refuse it as no frequency.
  it("opens a skimmer with only the range and cap it was given, and moves it under its own id", async () => {
    const skim = host.modems.open("cwSkimmer", { fromKHz: 7000, maxStreams: 16 })
    await skim.setRange({ fromKHz: 14000, toKHz: 14070 })
    assert.deepEqual(calls, [
      { method: "modemOpen", params: { socketId: 1, kind: "cwSkimmer", fromKHz: 7000, maxStreams: 16 } },
      { method: "modemSetRange", params: { socketId: 1, fromKHz: 14000, toKHz: 14070 } },
    ])
  })

  // A handle that steered after its close would move the modem the pane and
  // other extensions still read, under an id the kernel may have reissued.
  it("once closed, neither steers nor hears, and closes once", async () => {
    const cw = host.modems.open("cw")
    const texts: unknown[] = []
    cw.ontext = (t) => texts.push(t)
    cw.close()
    cw.close()

    await assert.rejects(cw.track({ audioHz: 650 }), /closed/)
    await assert.rejects(cw.transmit("CQ"), /closed/, "a closed handle must not key the radio")
    deliver(1, { type: "text", streamId: 1, text: "CQ", final: true, timeMillis: 0, audioHz: 650 })
    assert.deepEqual(texts, [])
    assert.deepEqual(
      calls.map((c) => c.method),
      ["modemOpen", "modemClose"],
    )
  })

  // An app older than the API sends no events for a method it does not
  // know: without this, the handle would wait for a state that never comes.
  it("ends with onerror and onclose when the app refuses the open without a word", async () => {
    refuse = "unknown host call modemOpen"
    const cw = host.modems.open("cw")
    const seen: string[] = []
    cw.onerror = (e) => seen.push(`error: ${e.message}`)
    cw.onclose = () => seen.push("close")
    await new Promise((resolve) => setImmediate(resolve))
    assert.deepEqual(seen, ["error: unknown host call modemOpen", "close"])
  })

  it("ends once, with onclose, when a close is refused", async () => {
    const cw = host.modems.open("cw")
    const seen: string[] = []
    cw.onclose = () => seen.push("close")
    refuse = "modemClose: modem 1 is not open"
    cw.close()
    await new Promise((resolve) => setImmediate(resolve))
    // Refused, the app sends no close: the handle ends on its own.
    assert.deepEqual(seen, ["close"])
    deliver(1, { type: "close" })
    assert.deepEqual(seen, ["close"], "and only once, should a close arrive after all")
  })
})
