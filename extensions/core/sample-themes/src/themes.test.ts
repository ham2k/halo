// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import { test } from "node:test"
import assert from "node:assert/strict"

import { loadExtension } from "../../../sdk/src/testing.ts"
import type { ThemeDocument } from "@ham2k/extension-sdk"

import themes from "./themes.json" with { type: "json" }

const load = () => loadExtension(() => import("./index.ts"))

// The operator's pick is stored as `ext:sample-themes:<key>`, and a pick
// stored under the bare key is followed to that id by key: a key that
// changes here leaves either pick on a theme nothing has.
test("the themes keep the keys a pick of one is stored by", async () => {
  const extension = await load()
  const offered = (await extension.runHook("themes", "getThemes", {})) as ThemeDocument[]
  assert.deepEqual(
    offered.map((theme) => theme.key),
    ["night-ops", "park-ranger", "beachfront", "iron-oxide"],
  )
  assert.deepEqual(
    extension.hooks.map(({ category, key }) => `${category}:${key}`),
    ["themes:sample-themes"],
  )
})

// A name is the only part of a theme the operator reads, and the documents
// are data: without the translator it would be English in every language.
test("each theme is named in the operator's language, and is otherwise the document", async () => {
  const extension = await load()
  const english = (await extension.runHook("themes", "getThemes", {}, { ctx: { locale: "en" } })) as ThemeDocument[]
  const spanish = (await extension.runHook("themes", "getThemes", {}, { ctx: { locale: "es" } })) as ThemeDocument[]
  assert.deepEqual(english, themes)
  assert.deepEqual(
    spanish.map((theme) => theme.name),
    ["Operación nocturna", "Guardaparques", "Frente al mar", "Óxido de hierro"],
  )
  assert.deepEqual(
    spanish.map(({ name: _, ...rest }) => rest),
    themes.map(({ name: _, ...rest }) => rest),
  )
})
