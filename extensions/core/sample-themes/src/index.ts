// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The themes that come with the app beside its own (docs/design/themes.md
// §8), offered the way any extension offers one (docs/extensions/themes.md).
// They are examples as much as themes, so each shows something a theme can
// do: Night Ops is made for a single mode, and Park Ranger, Beachfront and
// Iron Oxide give each mode its own neutrals in `colors` and recolor the
// hues as well.
//
// The documents are themes.json, which the app's tests read too: each must
// resolve with nothing wrong, since an operator exports one to start a
// theme of their own.

import { defineExtension } from "@ham2k/extension-sdk"
import type { HookContext, ThemeDocument } from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"

import manifest from "../manifest.json" with { type: "json" }
import themes from "./themes.json" with { type: "json" }

export const Themes = {
  async getThemes(_args: Record<string, never>, ctx: HookContext): Promise<ThemeDocument[]> {
    const t = tFor(ctx)
    // Through `unknown`: TypeScript reads the file as one array, where a key
    // one document sets and another leaves out is `undefined`, which a
    // theme's colors never are. The app's tests check each document.
    return (themes as unknown as ThemeDocument[]).map((theme) => ({ ...theme, name: t(theme.key) }))
  },
}

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("themes", { key: "sample-themes", hook: Themes })
  },
})
