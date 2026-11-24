// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// `host.sign` and `readAccountCertificate`: what only the SDK decides. The
// bytes go to the host as Base64 and the signature comes back as bytes; a
// call the host would refuse throws at the caller without reaching it; and
// a certificate field's stored view reads back with its bytes decoded. The
// signing itself is tested on the host (app/test/extension/pkcs12_test.dart).

import { describe, it, beforeEach } from "node:test"
import assert from "node:assert/strict"

let calls: { method: string; params: Record<string, unknown> }[]
let answer: unknown
;(globalThis as Record<string, unknown>).__halo = {
  hostCall(method: string, params: Record<string, unknown>) {
    calls.push({ method, params })
    return Promise.resolve(answer)
  },
}

const { host, readAccountCertificate } = await import("./index.ts")

describe("host.sign", () => {
  beforeEach(() => {
    calls = []
    answer = Buffer.from([9, 8, 7]).toString("base64")
  })

  it("sends the bytes as Base64 and answers the signature's bytes", async () => {
    const signature = await host.sign("certificate", new Uint8Array([1, 2, 255]), "SHA-1")
    assert.deepEqual(Array.from(signature), [9, 8, 7])
    assert.deepEqual(calls, [{ method: "sign", params: { field: "certificate", data: "AQL/", hash: "SHA-1" } }])
  })

  it("throws for what the host would refuse, before calling it", async () => {
    // A string the host would decode as Base64 would sign other bytes than
    // the extension meant; the hash is fixed by what LoTW-style services take.
    for (const [field, data, hash] of [
      ["", new Uint8Array(1), "SHA-1"],
      ["certificate", "AQID" as unknown as Uint8Array, "SHA-1"],
      ["certificate", new Uint8Array(64 * 1024 + 1), "SHA-1"],
      ["certificate", new Uint8Array(1), "MD5" as "SHA-1"],
    ] as const) {
      await assert.rejects(host.sign(field, data, hash))
    }
    assert.equal(calls.length, 0)
  })

  it("rejects an answer that is not a signature", async () => {
    answer = null
    await assert.rejects(host.sign("certificate", new Uint8Array(1), "SHA-256"))
  })
})

describe("readAccountCertificate", () => {
  const view = {
    der: Buffer.from([0x30, 0x03]).toString("base64"),
    serial: "12345",
    notBefore: 1,
    notAfter: 2,
    subject: [{ oid: "1.3.6.1.4.1.12348.1.1", value: "W1AW" }],
    issuer: [],
    extensions: [{ oid: "1.3.6.1.4.1.12348.1.4", critical: false, value: Buffer.from("291").toString("base64") }],
  }

  it("reads the host's view with its bytes decoded", () => {
    const certificate = readAccountCertificate({ certificate: JSON.stringify(view) }, "certificate")
    assert.deepEqual(Array.from(certificate!.der), [0x30, 0x03])
    assert.equal(certificate!.subject[0].value, "W1AW")
    assert.equal(new TextDecoder().decode(certificate!.extensions[0].value), "291")
  })

  it("answers null for a field with no certificate, and throws for one that holds something else", () => {
    assert.equal(readAccountCertificate({}, "certificate"), null)
    assert.equal(readAccountCertificate(undefined, "certificate"), null)
    assert.throws(() => readAccountCertificate({ certificate: JSON.stringify({ der: 1 }) }, "certificate"))
  })
})
