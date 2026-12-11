// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// `host.theme.get` — the wrapper decides one thing, the name of the call the
// app answers (`themeGet`, app/test/extension/theme_host_call_test.dart). A
// name the app does not know is a rejection in every extension that asks.

import { describe, it } from "node:test"
import assert from "node:assert/strict"

const calls: { method: string; params: Record<string, unknown> }[] = []
const theme = { key: "ham2k", brightness: "dark", colors: { surface: "#191c1e", "band.20m": "#123456" } }
;(globalThis as Record<string, unknown>).__halo = {
  hostCall(method: string, params: Record<string, unknown>) {
    calls.push({ method, params })
    return Promise.resolve(theme)
  },
}

const { host } = await import("./index.ts")

describe("host.theme.get", () => {
  it("asks the app for its theme and answers what it said", async () => {
    assert.deepEqual(await host.theme.get(), theme)
    assert.deepEqual(calls, [{ method: "themeGet", params: {} }])
  })
})
