// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
import { defineExtension, host } from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"
import { createSignals } from "./panel.ts"

import manifest from "../manifest.json" with { type: "json" }

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    const signals = createSignals(host)
    registerHook("panel", { key: manifest.key, hook: signals.panel })
    registerHook("spots", {
      key: manifest.key,
      hook: {
        sourceName: tFor({})("spotsSource"),
        async fetchSpots() {
          return signals.spots()
        },
      },
    })
  },
})
