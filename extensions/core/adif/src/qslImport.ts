// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Confirmations read from an imported ADIF file into `qso.qsl`: the paper,
// LoTW, eQSL and Club Log fields `qslFields` (qsl.ts) writes, the ones other
// loggers write for the same facts, and QRZ.com's own.

import type { ImportHook, ImportInterpretArgs } from "@ham2k/extension-sdk"

/// Whether a QSL_RCVD-style enumeration says the contact is confirmed.
///
/// `Y` is the common answer and `V` ("verified") is a stronger one: both mean
/// the confirmation exists, and dropping `V` would quietly discard the best
/// evidence a log carries (Club Log writes it). Compared case-insensitively
/// because ADIF enumeration values are, and loggers do lowercase them.
function confirmed(value: string | undefined): boolean {
  const v = value?.toUpperCase()
  return v === "Y" || v === "V"
}

/// A confirmation date, in either shape loggers write it: ADIF's own
/// `YYYYMMDD`, or the `YYYY-MM-DD HH:MM:SS` stamp LoTW uses for
/// `APP_LOTW_RXQSL`, which some loggers also write into `LOTW_QSLRDATE`.
export function dateMillis(value: string | undefined): number | undefined {
  if (!value) return undefined
  const plain = /^(\d{4})(\d{2})(\d{2})$/.exec(value)
  if (plain) {
    const [year, month, day] = [Number(plain[1]), Number(plain[2]), Number(plain[3])]
    const at = Date.UTC(year, month - 1, day)
    const stamp = new Date(at)
    // `Date.UTC` rolls an impossible date over (20210230 into March) rather
    // than refusing it.
    return stamp.getUTCMonth() === month - 1 && stamp.getUTCDate() === day ? at : undefined
  }
  const at = Date.parse(`${value.replace(" ", "T")}Z`)
  return Number.isNaN(at) ? undefined : at
}

type Medium = { received: true; receivedOn?: number; sentOn?: number; id?: string }

function medium(receivedOn: string | undefined, sentOn?: string | undefined): Medium {
  const result: Medium = { received: true }
  const received = dateMillis(receivedOn)
  if (received !== undefined) result.receivedOn = received
  const sent = dateMillis(sentOn)
  if (sent !== undefined) result.sentOn = sent
  return result
}

/// Each block is gated on a field having a VALUE: the app hands an
/// interpreter only fields that have one, but a confirmation is still read
/// only from a field that says so. LoTW's own dates are checked before its
/// `_RCVD` flag, since a QRZ download carries LoTW dates too.
///
/// The plain `QSL_RCVD`/`QSLRDATE` fields describe a paper card except in a
/// LoTW download, which writes its own confirmation into them; honouring them
/// there would invent a card the operator never received. The app hands a
/// download missing its `<EOH>` its first record's `PROGRAMID` as the header.
/// Trimmed and case-folded because a logger over-declaring
/// `<PROGRAMID:5>LoTW` by one byte drags the newline into the value.
export function qslFromFields(fields: Record<string, string>, headers: Record<string, string>): Record<string, Medium> {
  const qsl: Record<string, Medium> = {}

  // QRZ.com's confirmation belongs with the QRZ.com extension, which reads it
  // here until a release of its own does: without it, a QRZ download imports
  // with QRZ.com's confirmations lost.
  if (fields.app_qrzlog_qsldate) {
    qsl.qrz = medium(fields.app_qrzlog_qsldate)
    if (fields.app_qrzlog_logid) qsl.qrz.id = fields.app_qrzlog_logid
  }

  if (fields.lotw_qslrdate) qsl.lotw = medium(fields.lotw_qslrdate, fields.lotw_qslsdate)
  else if (fields.app_lotw_rxqsl) qsl.lotw = medium(fields.app_lotw_rxqsl, fields.app_lotw_rxqso)
  else if (confirmed(fields.lotw_qsl_rcvd)) qsl.lotw = { received: true }

  if (confirmed(fields.eqsl_qsl_rcvd)) qsl.eqsl = medium(fields.eqsl_qslrdate)

  if (confirmed(fields.app_dxkeeper_clublog_qsl_rcvd)) qsl.clublog = medium(fields.app_dxkeeper_clublog_qslrdate)

  const program = (headers.programid ?? "").trim().toUpperCase()
  if (confirmed(fields.qsl_rcvd) && program !== "LOTW") qsl.qsl = medium(fields.qslrdate, fields.qslsdate)

  return qsl
}

export const QslImport: ImportHook = {
  reads: {
    adif: [
      "qsl_rcvd",
      "qslrdate",
      "qslsdate",
      "lotw_qsl_rcvd",
      "lotw_qslrdate",
      "lotw_qslsdate",
      "app_lotw_rxqsl",
      "app_lotw_rxqso",
      "eqsl_qsl_rcvd",
      "eqsl_qslrdate",
      "app_dxkeeper_clublog_qsl_rcvd",
      "app_dxkeeper_clublog_qslrdate",
      "app_qrzlog_qsldate",
      "app_qrzlog_logid",
    ],
  },
  async interpret({ headers, records }: ImportInterpretArgs) {
    return records.map(({ fields }) => {
      const qsl = qslFromFields(fields, headers)
      return Object.keys(qsl).length > 0 ? { qsl } : null
    })
  },
}
