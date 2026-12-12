// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// WRAPPED — opens Wrapped, the operator's year on the air as a deck of
// slides; WRAPPED2025 opens that year's. WRAPPEDDEMO fills it with made-up
// contacts, for designing slides, in developer mode only. The hook only
// recognizes the words; the deck is the app's (`wrapped` in
// command_actions.dart), as the log it reads is not visible from the sandbox.

import { defineExtension } from "@ham2k/extension-sdk"
import type { CommandCatalogEntry, CommandInterpretation, HookContext } from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"

import manifest from "../manifest.json" with { type: "json" }

const WrappedCommand = {
  async interpret({ input }: { input: string }, ctx: HookContext): Promise<CommandInterpretation | null> {
    const match = input
      .trim()
      .toUpperCase()
      .match(/^WRAPPED(DEMO)?(\d{4})?$/)
    if (!match) return null
    const t = tFor(ctx)
    const year = match[2] ? Number(match[2]) : undefined
    if (match[1]) {
      if (!ctx.developerMode) return null
      return { describe: t("describeDemo"), commands: [{ wrapped: { year, demo: true } }] }
    }
    return { describe: year ? t("describeYear", { year }) : t("describe"), commands: [{ wrapped: { year } }] }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [
      {
        command: "WRAPPED",
        describe: t("describe"),
        keywords: ["YEAR IN REVIEW", "STATS", "SUMMARY", "RECAP"],
        category: t("catalogCategory"),
      },
    ]
  },
}

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("command", { key: "wrapped-commands-wrapped", hook: WrappedCommand, priority: 100 })
  },
})
