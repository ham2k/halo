// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// COUNTRY names the DXCC entity, and a reader checks it against DXCC. A
// lookup's `country` can be the station's mailing address instead: a KP4
// station with a US address, exported as United States beside DXCC 202, is
// refused by QRZ.com Logbook (PR is no US state), and an Alaska contact
// written that way never confirms.

import { test } from "node:test"
import assert from "node:assert/strict"

import { loadExtension } from "../../../sdk/src/testing.ts"

const adif = await loadExtension(() => import("./index.ts"))

async function exported(their: Record<string, unknown>) {
  const qso = { uuid: "q1", startAtMillis: Date.UTC(2026, 7, 22, 18, 9), freq: 14250, mode: "SSB", their: { call: "KP4QVQ", ...their } }
  const result = (await adif.runHook(
    "export",
    "generateExport",
    { operation: { stationCall: "K2NKP" }, qsos: [qso], exportType: "adif" },
    { key: "adif" },
  )) as {
    content: string
  }
  return result.content
}

test("COUNTRY names the entity DXCC writes, not the lookup's mailing-address country", async () => {
  const content = await exported({ guess: { entityName: "Puerto Rico", dxccCode: 202, country: "United States" } })
  assert.match(content, /<COUNTRY:11>Puerto Rico/)
  assert.match(content, /<DXCC:3>202/)
})

test("a DXCC code the contact holds names COUNTRY over the callsign's", async () => {
  // An import from a mainland call operating in Hawaii keeps 110: a COUNTRY
  // from the call would name a second entity beside it.
  const content = await exported({ dxccCode: 110, guess: { entityName: "United States", dxccCode: 291, country: "United States" } })
  assert.match(content, /<COUNTRY:6>Hawaii/)
  assert.match(content, /<DXCC:3>110/)
})

test("COUNTRY is spelled as readers spell the entity, not as the country file abbreviates it", async () => {
  // BIGCTY's "Fed. Rep. of Germany" matches no entity a reader knows by name.
  const content = await exported({ guess: { entityName: "Fed. Rep. of Germany", dxccCode: 230, country: "Germany" } })
  assert.match(content, /<COUNTRY:7>Germany/)
})

test("a call no entity resolves still gets the lookup's country", async () => {
  const content = await exported({ guess: { country: "Antarctica" } })
  assert.match(content, /<COUNTRY:10>Antarctica/)
})

test("a COUNTRY the contact itself records (an import's) is still the one written", async () => {
  const content = await exported({ country: "Puerto Rico", guess: { entityName: "United States", dxccCode: 291, country: "United States" } })
  assert.match(content, /<COUNTRY:11>Puerto Rico/)
})
