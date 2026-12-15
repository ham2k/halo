// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import assert from "node:assert/strict"
import { test } from "node:test"

import { destinationOf, peerNamed, resolve, targetOf } from "./peers.ts"
import { cursorAfter } from "./records.ts"

const epicLog = { name: "NR0Q-EpicLog", address: "192.168.1.20", port: 5000, transports: ["tcp", "udp"] as ("tcp" | "udp")[] }

test("what the operator types says how to reach the program", () => {
  assert.deepEqual(targetOf("https://log.example.org/hdxip/submit"), { kind: "url", url: "https://log.example.org/hdxip/submit" })
  assert.deepEqual(targetOf(" 192.168.1.20:5000 "), { kind: "address", address: "192.168.1.20", port: 5000 })
  assert.deepEqual(targetOf("shack.local:5000"), { kind: "address", address: "shack.local", port: 5000 })
  // A port out of range is no address, so it is taken for a name and found
  // nowhere, rather than sent to a port that cannot exist.
  assert.deepEqual(targetOf("shack:70000"), { kind: "name", name: "shack:70000" })
  assert.deepEqual(targetOf("NR0Q-EpicLog"), { kind: "name", name: "NR0Q-EpicLog" })
  assert.equal(targetOf("  "), null)
  assert.equal(targetOf(undefined), null)
})

test("a named program is found by its advertised name whatever its case", async () => {
  assert.equal(peerNamed([epicLog], "nr0q-epiclog"), epicLog)
  assert.deepEqual(await resolve({ kind: "name", name: "NR0Q-EPICLOG" }, async () => [epicLog], "udp"), {
    address: "192.168.1.20",
    port: 5000,
    transport: "tcp",
  })
  // Not advertising right now: nothing to send to, rather than a stale address.
  assert.equal(await resolve({ kind: "name", name: "gone" }, async () => [epicLog], "tcp"), null)
})

test("a peer that takes TCP gets TCP; one advertising only UDP gets UDP", () => {
  assert.equal((destinationOf(epicLog) as { transport: string }).transport, "tcp")
  assert.equal((destinationOf({ ...epicLog, transports: ["udp"] }) as { transport: string }).transport, "udp")
})

test("an address keeps the transport the operator chose; a URL carries its authorization", async () => {
  assert.deepEqual(await resolve({ kind: "address", address: "10.0.0.5", port: 9 }, async () => [], "udp"), { address: "10.0.0.5", port: 9, transport: "udp" })
  assert.deepEqual(await resolve({ kind: "url", url: "https://x.org/s" }, async () => [], "tcp", "Bearer abc"), {
    url: "https://x.org/s",
    authorization: "Bearer abc",
  })
})

test("the pull cursor moves to the latest day pulled and never back", () => {
  assert.equal(cursorAfter("20260714", undefined), "20260714")
  assert.equal(cursorAfter("20260714", "20261101"), "20261101")
  assert.equal(cursorAfter(undefined, "20261101"), "20261101")
  assert.equal(cursorAfter(undefined, undefined), undefined)
  assert.equal(cursorAfter("2026-07-14", undefined), undefined)
})
