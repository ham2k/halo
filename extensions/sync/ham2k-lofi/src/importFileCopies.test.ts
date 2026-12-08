// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The request for a copy of a file the account imported (HaLo's
// docs/design/imports.md §2). The app sends it itself, so the traps are in
// the credentials: a request with no token fails every time, and one renewed
// after a 401 that still carries the refused token fails every time too.

import { test } from "node:test"
import assert from "node:assert/strict"

import { loadExtension } from "../../../sdk/src/testing.ts"

const kv: Record<string, unknown> = { key: "a-key", token: "a-token" }
let registrations = 0

const lofi = await loadExtension(() => import("./index.ts"), {
  hostCalls: {
    kvGet: ({ key }) => kv[key as string] ?? null,
    kvSet: ({ key, value }) => {
      kv[key as string] = value
      return null
    },
    fetch: async () => {
      registrations++
      return { status: 200, body: JSON.stringify({ token: `token-${registrations}`, client: {} }) }
    },
  },
})

const uuid = "0b9f4c0e-6a54-4c1f-9d3e-1f2a3b4c5d6e"

async function requestFor(args: Record<string, unknown>) {
  return (await lofi.runHook("syncTransport", "importFileCopyRequest", { uuid, ...args })) as { url: string; headers: Record<string, string> }
}

test("the request names the copy and carries this device's token", async () => {
  const { url, headers } = await requestFor({})
  assert.equal(new URL(url).pathname, `/v1/import_files/${uuid}/copy`)
  assert.equal(headers.Authorization, "Bearer a-token")
  assert.equal(registrations, 0)
})

test("a renewed request registers again rather than repeat the refused token", async () => {
  const { headers } = await requestFor({ renew: true })
  assert.equal(registrations, 1)
  assert.equal(headers.Authorization, "Bearer token-1")
  assert.equal((await requestFor({})).headers.Authorization, "Bearer token-1")
})
