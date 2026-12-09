// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DIAGINFO — opens the diagnostic report: version, device, log, sync and
// extensions, for the operator to copy or send to Ham2K. The hook only
// recognizes the word; the report is the app's (`diagInfo` in
// command_actions.dart), as nothing it reads is visible from the sandbox.

import { defineExtension } from "@ham2k/extension-sdk"
import type { CommandCatalogEntry, CommandInterpretation, HookContext } from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"

import manifest from "../manifest.json" with { type: "json" }

const DiagInfoCommand = {
  async interpret({ input }: { input: string }, ctx: HookContext): Promise<CommandInterpretation | null> {
    if (input.trim().toUpperCase() !== "DIAGINFO") return null
    return { describe: tFor(ctx)("describe"), commands: [{ diagInfo: {} }] }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [
      {
        command: "DIAGINFO",
        describe: t("describe"),
        keywords: ["DIAGNOSTICS", "SUPPORT", "SYSTEM INFO", "DEBUG", "REPORT"],
        category: t("catalogCategory"),
      },
    ]
  },
}

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("command", { key: "diag-commands-diaginfo", hook: DiagInfoCommand, priority: 100 })
  },
})
