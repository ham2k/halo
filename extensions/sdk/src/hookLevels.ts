// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// The first extension API level whose app calls each of these hook
// categories. The packer refuses a manifest listing one under an older `api`
// (tools/h2kext.mjs), and the app refuses it at install
// (app/lib/services/extensions/manifest_levels.dart). A manifest need not
// list every hook its bundle registers, so the kernel holds what a bundle
// REGISTERS to the same levels. Not re-exported from the SDK's entry point.

import type { HookCategory } from "./hookCategories.ts"

export const HOOK_CATEGORY_API_LEVELS = {
  chasing: 9,
  cluster: 10,
  assistant: 21,
  integration: 29,
  import: 31,
  themes: 34,
  operationLocation: 36,
} as const satisfies Partial<Record<HookCategory, number>>
