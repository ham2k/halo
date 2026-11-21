// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// `host.protocols` — the listener the SDK builds over the kernel's socket
// surface. The app's own rules (grants, addresses, decoding) are tested
// through the real kernel in app/test/extension/protocol_capability_gate_test.dart;
// these cover what only the wrapper decides: that the listener exists before
// the app is asked to listen, what reaches `onmessage`, and that a refused
// listen ends in `onerror` and `onclose` instead of throwing.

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
    if (refuse) {
      const refusal = new Error(refuse)
      if (method !== "protocolListen") return Promise.reject(refusal)
      // As the kernel does: the refused listener hears why, then its end.
      return Promise.resolve().then(() => {
        const listener = listeners.get(params.socketId as number)!
        listener({ type: "error", message: refusal.message })
        listener({ type: "close", code: 1006, reason: "", wasClean: false })
        throw refusal
      })
    }
    return Promise.resolve(null)
  },
  registerSocket(listener: (event: Record<string, unknown>) => unknown) {
    const id = listeners.size + 1
    listeners.set(id, listener)
    return id
  },
  log() {},
}

const { host } = await import("./index.ts")

const settle = () => new Promise((resolve) => setImmediate(resolve))

function deliver(socketId: number, event: Record<string, unknown>) {
  listeners.get(socketId)!(event)
}

describe("host.protocols", () => {
  beforeEach(() => {
    calls = []
    listeners = new Map()
    refuse = null
  })

  it("asks the app to listen under the id its listener was registered with", () => {
    const listener = host.protocols.listen("wsjtx", { port: 2237, group: "239.255.0.1" })

    // Registered first, or a datagram the app hears at once would arrive for
    // an id nothing is listening on.
    assert.equal(listeners.size, 1)
    assert.deepEqual(calls, [{ method: "protocolListen", params: { socketId: 1, protocol: "wsjtx", port: 2237, group: "239.255.0.1" } }])
    assert.equal(listener.protocol, "wsjtx")
    assert.equal(listener.group, "239.255.0.1")
  })

  it("hands each message and its sender to onmessage, and nothing after close", () => {
    const listener = host.protocols.listen("n1mm", { port: 12060 })
    const seen: string[] = []
    listener.onmessage = (message, from) => seen.push(`${message.type} from ${from.address}:${from.port}`)
    listener.onclose = () => seen.push("close")

    deliver(1, { type: "message", message: { type: "contactinfo", fields: {} }, sender: "192.168.1.20", senderPort: 50123 })
    listener.close()
    // Already on its way when the extension closed: the extension asked to
    // hear no more.
    deliver(1, { type: "message", message: { type: "contactinfo", fields: {} }, sender: "192.168.1.20" })
    deliver(1, { type: "close" })

    assert.deepEqual(seen, ["contactinfo from 192.168.1.20:50123", "close"])
    assert.deepEqual(calls[1], { method: "protocolClose", params: { socketId: 1 } })
  })

  it("a refused listen reports error then close, and never throws", async () => {
    refuse = "protocolListen blocked: extension 'w7abc' does not declare n1mm listen"
    const seen: string[] = []
    const listener = host.protocols.listen("n1mm", { port: 12060 })
    listener.onerror = (e) => seen.push(`error ${e.message}`)
    listener.onclose = () => seen.push("close")
    await settle()

    assert.deepEqual(seen, [`error ${refuse}`, "close"])
  })

  it("transmits a message to an address and port, and rejects what the app refuses", async () => {
    await host.protocols.transmit("pstrotator", { type: "command", azimuth: 85 }, { address: "192.168.1.30", port: 12000 })
    assert.deepEqual(calls, [
      { method: "protocolTransmit", params: { protocol: "pstrotator", message: { type: "command", azimuth: 85 }, address: "192.168.1.30", port: 12000 } },
    ])

    refuse = "protocolTransmit blocked: address must be on the local network"
    await assert.rejects(host.protocols.transmit("n1mm", { type: "contactinfo" }, { address: "8.8.8.8", port: 12060 }), /local network/)
  })
})
