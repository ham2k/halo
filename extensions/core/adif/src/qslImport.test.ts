// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A confirmation read wrongly is worse than one missed: a paper card invented
// for every contact of a LoTW download, or a `V` dropped, changes what every
// checklist built on the log says was confirmed.

import { test } from "node:test"
import assert from "node:assert/strict"

import type { AdifField } from "./fields.ts"
import { qslFields } from "./qsl.ts"
import { QslImport, dateMillis, qslFromFields } from "./qslImport.ts"

const JULY_5_2021 = Date.UTC(2021, 6, 5)
const JULY_9_2021 = Date.UTC(2021, 6, 9)

/// What the app hands the interpreter: lowercased names, only those with a
/// value.
function fieldsOf(adif: AdifField[]): Record<string, string> {
  return Object.fromEntries(adif.filter((f) => typeof f.value === "string" && f.value !== "").map((f) => [f.name.toLowerCase(), f.value as string]))
}

test("what the export writes, the import reads back", () => {
  const qsl = {
    qsl: { received: true as const, receivedOn: JULY_5_2021, sentOn: JULY_9_2021 },
    lotw: { received: true as const, receivedOn: JULY_9_2021, sentOn: JULY_5_2021 },
    eqsl: { received: true as const, receivedOn: JULY_5_2021 },
  }
  assert.deepEqual(qslFromFields(fieldsOf(qslFields({ qsl })), {}), qsl)
})

test("a LoTW download's generic QSL fields are LoTW's, not a paper card", () => {
  const fields = { qsl_rcvd: "Y", qslrdate: "20210705", lotw_qsl_rcvd: "Y" }
  assert.deepEqual(qslFromFields(fields, { programid: "LoTW" }), { lotw: { received: true } })
  // An over-declared PROGRAMID length drags in the newline.
  assert.deepEqual(qslFromFields(fields, { programid: "LoTW\n" }), { lotw: { received: true } })
  assert.deepEqual(qslFromFields(fields, { programid: "N1MM" }).qsl, { received: true, receivedOn: JULY_5_2021 })
})

test("a QRZ download's own confirmation keeps QRZ.com's id for the contact", () => {
  assert.deepEqual(qslFromFields({ app_qrzlog_qsldate: "20210509", app_qrzlog_logid: "629033963" }, {}), {
    qrz: { received: true, receivedOn: Date.UTC(2021, 4, 9), id: "629033963" },
  })
  assert.deepEqual(qslFromFields({ app_qrzlog_logid: "629033963" }, {}), {}, "an id alone confirms nothing")
})

test("V is a confirmation, and so is a lowercase y", () => {
  assert.deepEqual(qslFromFields({ app_dxkeeper_clublog_qsl_rcvd: "V" }, {}), { clublog: { received: true } })
  assert.deepEqual(qslFromFields({ eqsl_qsl_rcvd: "y" }, {}), { eqsl: { received: true } })
  assert.deepEqual(qslFromFields({ qsl_rcvd: "N", lotw_qsl_rcvd: "R" }, {}), {})
})

test("LoTW's own dates confirm it whatever the flag says, in either date shape", () => {
  assert.deepEqual(qslFromFields({ lotw_qslrdate: "2021-07-05 12:30:00", lotw_qsl_rcvd: "N" }, {}), {
    lotw: { received: true, receivedOn: Date.UTC(2021, 6, 5, 12, 30) },
  })
  assert.deepEqual(qslFromFields({ app_lotw_rxqsl: "2021-07-09 00:00:00", app_lotw_rxqso: "2021-07-05 00:00:00" }, {}), {
    lotw: { received: true, receivedOn: JULY_9_2021, sentOn: JULY_5_2021 },
  })
})

test("an impossible date is left out, and the confirmation kept", () => {
  assert.equal(dateMillis("20210230"), undefined)
  assert.deepEqual(qslFromFields({ eqsl_qsl_rcvd: "Y", eqsl_qslrdate: "20210230" }, {}), { eqsl: { received: true } })
})

test("one answer per record, null where the record confirms nothing", async () => {
  const answers = await QslImport.interpret(
    {
      format: "adif",
      headers: {},
      source: { file: "log.adi" },
      records: [
        { qso: {}, fields: { qsl_rcvd: "N" } },
        { qso: {}, fields: { eqsl_qsl_rcvd: "Y" } },
      ],
    },
    {} as never,
  )
  assert.deepEqual(answers, [null, { qsl: { eqsl: { received: true } } }])
})
