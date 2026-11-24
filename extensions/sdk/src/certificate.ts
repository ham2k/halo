// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A `certificate` account field's value, as the host stores it in the
// account's credentials: the certificate read by the host, keyed by OID,
// with its private key kept by the host alone (docs/extensions/accounts.md).

import { base64ToBytes } from "./base64.ts"

/// A certificate the operator chose for a `certificate` account field.
/// Extension API 32.
export interface AccountCertificate {
  /// The whole certificate, DER.
  der: Uint8Array
  /// The serial number, in decimal.
  serial: string
  /// Its validity, in milliseconds since the epoch.
  notBefore: number
  notAfter: number
  /// Each attribute of the subject and issuer names, as text.
  subject: { oid: string; value: string }[]
  issuer: { oid: string; value: string }[]
  /// Each extension, its value the DER bytes inside it.
  extensions: { oid: string; critical: boolean; value: Uint8Array }[]
}

/// The certificate in [credentials] for the `certificate` field [key], or
/// null when none is chosen. Throws for a value that is not one: the host
/// writes it, so that is a host and extension that disagree.
export function readAccountCertificate(credentials: Record<string, string> | undefined, key: string): AccountCertificate | null {
  const stored = credentials?.[key]
  if (!stored) return null
  const raw = JSON.parse(stored) as {
    der: string
    serial: string
    notBefore: number
    notAfter: number
    subject: { oid: string; value: string }[]
    issuer: { oid: string; value: string }[]
    extensions: { oid: string; critical: boolean; value: string }[]
  }
  if (
    typeof raw?.der !== "string" ||
    typeof raw.serial !== "string" ||
    typeof raw.notBefore !== "number" ||
    typeof raw.notAfter !== "number" ||
    !Array.isArray(raw.subject) ||
    !Array.isArray(raw.issuer) ||
    !Array.isArray(raw.extensions)
  ) {
    throw new Error(`The account's "${key}" field does not hold a certificate`)
  }
  return {
    der: base64ToBytes(raw.der),
    serial: raw.serial,
    notBefore: raw.notBefore,
    notAfter: raw.notAfter,
    subject: raw.subject.map(({ oid, value }) => ({ oid, value })),
    issuer: raw.issuer.map(({ oid, value }) => ({ oid, value })),
    extensions: raw.extensions.map(({ oid, critical, value }) => ({ oid, critical, value: base64ToBytes(value) })),
  }
}
