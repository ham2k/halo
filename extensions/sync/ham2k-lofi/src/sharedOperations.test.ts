// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The shared-operation calls (shared-operations.md §4.4, §6.8). The traps: a
// route naming an operation must say which of two same-uuid operations it
// means, or LoFi answers 409 whenever this account also holds that uuid, and
// an owner's call that says `shared` reaches the other account's; a refusal
// must keep the server's body, because what the app does next is in it —
// `taken` after a 404, `code: "deleted"` with a 410, `code: "ended"` with a
// 409; and a server error must not pass for a refusal, or the host never
// counts the outage.

import { test } from "node:test"
import assert from "node:assert/strict"

import { loadExtension } from "../../../sdk/src/testing.ts"

const kv: Record<string, unknown> = { key: "a-key", token: "a-token" }
const calls: { method: string; path: string; search: string; body: Record<string, unknown> }[] = []
let answer: { status: number; body: Record<string, unknown> } = { status: 200, body: {} }

const lofi = await loadExtension(() => import("./index.ts"), {
  hostCalls: {
    kvGet: ({ key }) => kv[key as string] ?? null,
    kvSet: ({ key, value }) => {
      kv[key as string] = value
      return null
    },
    fetch: async ({ url, method, body }) => {
      const parsed = new URL(String(url))
      calls.push({ method: String(method), path: parsed.pathname, search: parsed.search, body: body ? JSON.parse(String(body)) : {} })
      return { status: answer.status, body: JSON.stringify(answer.body) }
    },
  },
})

const uuid = "0b9f4c0e-6a54-4c1f-9d3e-1f2a3b4c5d6e"

async function call(method: string, args: Record<string, unknown>) {
  calls.length = 0
  return (await lofi.runHook("syncTransport", method, args)) as Record<string, unknown>
}

test("every route naming an operation says which of two same-uuid operations it means", async () => {
  answer = { status: 200, body: {} }
  const routes: [string, Record<string, unknown>, string, string, string][] = [
    ["syncSharedOperation", { uuid, payload: { qsos: [] } }, "POST", `/v1/operations/${uuid}/sync`, "shared"],
    ["listMembers", { uuid }, "GET", `/v1/operations/${uuid}/members`, "shared"],
    ["putMember", { uuid, deviceTag: "abc", member: { status: "left" } }, "PUT", `/v1/operations/${uuid}/members/abc`, "shared"],
    ["getSharing", { uuid }, "GET", `/v1/operations/${uuid}/sharing`, "shared"],
    ["getSharing", { uuid, own: true }, "GET", `/v1/operations/${uuid}/sharing`, "own"],
    ["startSharing", { uuid, code: "K7Q2XM", autoAdmit: null, at: 1 }, "POST", `/v1/operations/${uuid}/sharing`, "own"],
    ["setAutoAdmit", { uuid, autoAdmit: "watch", at: 2 }, "PATCH", `/v1/operations/${uuid}/sharing`, "own"],
    ["rotateJoinCode", { uuid, code: "ABC123", at: 3 }, "POST", `/v1/operations/${uuid}/sharing/code`, "own"],
    ["endSharing", { uuid, at: 4 }, "POST", `/v1/operations/${uuid}/sharing/end`, "own"],
  ]
  for (const [method, args, verb, path, prefer] of routes) {
    await call(method, args)
    assert.deepEqual([calls[0].method, calls[0].path, calls[0].search], [verb, path, `?prefer=${prefer}`], method)
  }
})

test("a member row goes up under `member`, and a sharing change carries when it was made", async () => {
  answer = { status: 200, body: {} }
  await call("putMember", { uuid, deviceTag: "abc", member: { status: "left" } })
  assert.deepEqual(calls[0].body, { member: { status: "left" } })

  await call("endSharing", { uuid, at: 1764518400000 })
  assert.deepEqual(calls[0].body, { at: 1764518400000 })
})

test("joining, leaving, copying and listing use the device's own routes", async () => {
  answer = { status: 200, body: { shared_operations: [] } }
  assert.deepEqual(await call("listSharedOperations", { uuids: [uuid, "other"] }), { shared_operations: [] })
  assert.deepEqual([calls[0].path, calls[0].search], ["/v1/shared_operations", `?uuids=${uuid},other`])

  await call("joinSharedOperation", { code: "K7Q2XM", call: "N0CALL", deviceName: "Galaxy" })
  assert.deepEqual(
    [calls[0].method, calls[0].path, calls[0].body],
    ["POST", "/v1/shared_operations/join", { code: "K7Q2XM", call: "N0CALL", deviceName: "Galaxy" }],
  )
  // An empty `call` would replace the account's on the member row.
  await call("joinSharedOperation", { code: "K7Q2XM", deviceName: "Galaxy" })
  assert.deepEqual(calls[0].body, { code: "K7Q2XM", deviceName: "Galaxy" })

  await call("leaveSharedOperation", { uuid, purged: true })
  assert.deepEqual([calls[0].method, calls[0].path, calls[0].search], ["DELETE", `/v1/shared_operations/${uuid}`, "?purged=true"])

  await call("copySharedOperation", { uuid })
  assert.deepEqual([calls[0].method, calls[0].path], ["POST", `/v1/shared_operations/${uuid}/copy`])

  // Not under `operations/<uuid>`: the operation is the account's own, but
  // LoFi may not hold it, and what waits is read for the owner alone.
  await call("getProposedOperation", { uuid })
  assert.deepEqual([calls[0].method, calls[0].path, calls[0].search], ["GET", `/v1/proposed_operations/${uuid}`, ""])
})

test("a refusal is data that keeps what the server said", async () => {
  answer = { status: 410, body: { error: "This operation was deleted", code: "deleted", taken: { qsos: ["q1"] } } }
  const result = await call("syncSharedOperation", { uuid, payload: { qsos: [] } })
  assert.equal(result.error_status, 410)
  assert.equal(result.code, "deleted")
  assert.deepEqual(result.taken, { qsos: ["q1"] })
  assert.equal(typeof result.error, "string")

  answer = { status: 409, body: { error: "This operation's sharing has ended", code: "ended" } }
  const ended = await call("rotateJoinCode", { uuid, code: "ABC123", at: 5 })
  assert.deepEqual([ended.error_status, ended.code], [409, "ended"])
})

test("a server error throws rather than read as the server's answer", async () => {
  answer = { status: 503, body: { error: "Service Unavailable" } }
  await assert.rejects(call("syncSharedOperation", { uuid, payload: { qsos: [] } }))
  await assert.rejects(call("joinSharedOperation", { code: "K7Q2XM", deviceName: "Galaxy" }))
})

// JOIN stays out of sight with shared operations still behind their
// experiment: neither matching nor listed. Once on, the code goes to the app
// as typed, which reads it as LoFi does and answers with how the join went.
test("JOIN answers only with the shared experiment on, and hands the app the code", async () => {
  const join = (input: string, enabledExperiments: string[]) =>
    lofi.runHook("command", "interpret", { input }, { key: "ham2k-lofi-join", ctx: { enabledExperiments } }) as Promise<Record<string, unknown> | null>
  const catalog = (enabledExperiments: string[]) =>
    // Called with the context alone, as `CommandHook.catalog` declares.
    lofi.runHook("command", "catalog", { enabledExperiments }, { key: "ham2k-lofi-join" }) as Promise<unknown[]>

  assert.equal(await join("JOIN K7Q2XM", []), null)
  assert.deepEqual(await catalog([]), [])

  assert.deepEqual((await join("join k7q-2xm", ["shared"]))?.commands, [{ joinSharedOperation: { code: "k7q-2xm" } }])
  assert.deepEqual(await join("JOIN", ["shared"]), { expectsParams: true })
  assert.equal(await join("JOINT", ["shared"]), null)
  assert.equal((await catalog(["shared"])).length, 1)
})
