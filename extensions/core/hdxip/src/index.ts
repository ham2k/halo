// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP: contacts exchanged with EpicLog, GridTracker and other programs on
// the network, through the app's `hdxip` protocol, which holds the whole
// exchange (acknowledgements, framing, discovery). Three ways in:
//
// - a listener, for the whole app, that takes the contacts programs send
//   and hands them to the captured QSOs, and announces this app over mDNS;
// - an integration, per operation, that sends each contact as it is logged
//   to one program, address or URL;
// - a `transfer` service, a push and a pull per program found advertising
//   HDXIP, in the Exports and Imports panes.
//
// HDXIP has no id for a contact and no delete or replace: a contact sent
// twice arrives twice, so the integration sends only what was logged, never
// what was edited, and a push sends each contact once.

import { defineExtension, host } from "@ham2k/extension-sdk"
import type {
  HdxipMessage,
  HdxipPeer,
  HdxipQueryAnswer,
  HdxipRecordsResult,
  HookContext,
  IntegrationHook,
  IntegrationListenArgs,
  IntegrationObserveArgs,
  JSONValue,
  ProtocolListener,
  PushRecordResult,
  TransferHook,
} from "@ham2k/extension-sdk"

import { tFor } from "./i18n.ts"
import { destinationOf, peerNamed, resolve, targetOf } from "./peers.ts"
import { adifOf, cursorAfter } from "./records.ts"

import manifest from "../manifest.json" with { type: "json" }

const LISTENER = "hdxip"
const SENDER = "hdxip-send"
const SERVICE = "hdxip"

/// HDXIP names no port; this one is the listener's until the operator
/// picks another.
export const DEFAULT_PORT = 4397

type Qso = Record<string, JSONValue>

function portOf(value: unknown): number {
  const port = Number(value)
  return Number.isInteger(port) && port > 0 && port < 65536 ? port : DEFAULT_PORT
}

function textOf(value: unknown): string {
  return typeof value === "string" ? value.trim() : ""
}

function notice(key: string, text: string, ctx: HookContext): void {
  host.statusBar
    .showNotice({ key: `hdxip-${key}`, icon: manifest.icon, title: tFor(ctx)("noticeTitle"), text })
    .catch((e) => host.log(`hdxip: notice failed: ${e}`))
}

// The listener ------------------------------------------------------------

let listener: ProtocolListener<HdxipMessage> | null = null

const Listener: IntegrationHook = {
  async getIntegrations(_args, ctx: HookContext) {
    const t = tFor(ctx)
    return [
      {
        key: LISTENER,
        title: t("listenTitle"),
        description: t("listenDescription"),
        icon: manifest.icon,
        listener: true,
        form: [
          { type: "field", fieldType: "number", key: "port", label: t("port"), description: t("portDescription"), value: DEFAULT_PORT },
          {
            type: "field",
            fieldType: "checkbox",
            key: "advertise",
            label: t("advertise"),
            description: t("advertiseDescription"),
            descriptionOff: t("advertiseDescriptionOff"),
            value: true,
          },
          { type: "field", fieldType: "callsign", key: "call", label: t("call"), description: t("callDescription") },
          { type: "header", title: t("howTo") },
          { type: "markdown", text: t("listenHelp") },
        ],
      },
      {
        key: SENDER,
        title: t("sendTitle"),
        description: t("sendDescription"),
        icon: manifest.icon,
        on: ["qsoLogged"],
        form: [
          { type: "field", fieldType: "text", key: "to", label: t("to"), description: t("toDescription") },
          {
            type: "field",
            fieldType: "select",
            key: "transport",
            label: t("transport"),
            description: t("transportDescription"),
            value: "tcp",
            options: [
              { label: "TCP", value: "tcp" },
              { label: "UDP", value: "udp" },
            ],
          },
          { type: "field", fieldType: "secret", key: "authorization", label: t("authorization"), description: t("authorizationDescription") },
        ],
      },
    ]
  },

  async describe({ integrationKey, config }, ctx: HookContext) {
    if (integrationKey !== SENDER) return null
    const t = tFor(ctx)
    const to = textOf(config.to)
    return to ? t("sendingTo", { to }) : t("notConfigured")
  },

  async listen({ integrationKey, on, config }: IntegrationListenArgs, ctx: HookContext) {
    if (integrationKey !== LISTENER) return
    listener?.close()
    listener = null
    if (!on) return
    const call = textOf(config.call).toUpperCase()
    const opened = host.protocols.listen("hdxip", {
      port: portOf(config.port),
      ...(config.advertise === false ? {} : { advertise: { name: call ? `${call}-Ham2K` : "Ham2K Power Logger", ...(call ? { call } : {}) } }),
    })
    let failing = false
    const setStatus = (error: string | null) => host.captures.status(LISTENER, { error }).catch((e) => host.log(`hdxip: status failed: ${e}`))
    opened.onmessage = (message, from) => {
      if (failing) {
        failing = false
        void setStatus(null)
      }
      const qsos = message.records.flatMap((record) => (record.qso ? [record.qso] : []))
      // One at a time, batch after batch: a batch of hundreds started at
      // once would pass the host's limit on calls awaiting an answer, and
      // what it refused would be lost, the sender long since acknowledged.
      capturing = capturing.then(() => captureAll(qsos, from.address, setStatus, ctx))
    }
    opened.onerror = (event) => {
      failing = true
      host.captures.status(LISTENER, { error: event.message }).catch((e) => host.log(`hdxip: status failed: ${e}`))
    }
    listener = opened
  },

  async observe({ integrationKey, operation, config, changes }: IntegrationObserveArgs, ctx: HookContext) {
    if (integrationKey !== SENDER) return
    // Not awaited: finding a program and its answer can take longer than
    // the app gives an observe hook. Sends go one after another, so each
    // sees what the one before could not send.
    sending = sending.then(() => sendLogged(operation as Qso, config, changes.logged as Qso[], ctx))
  },
}

let capturing: Promise<void> = Promise.resolve()

async function captureAll(qsos: Qso[], sender: string, setStatus: (error: string | null) => Promise<void>, ctx: HookContext): Promise<void> {
  let failed = 0
  let error = ""
  for (const qso of qsos) {
    try {
      // HDXIP has no id for a contact: the app's own key for it (station,
      // call, band, mode, time) is what tells a contact sent again from a
      // new one.
      await host.captures.add(LISTENER, qso, { sender })
    } catch (e) {
      failed++
      error = e instanceof Error ? e.message : String(e)
    }
  }
  if (failed) await setStatus(tFor(ctx)("notCaptured", { failed, total: qsos.length, sender, error }))
}

// Sending each contact as it is logged -------------------------------------

/// What could not be sent yet, by operation: it goes with the next contact.
/// In memory, so a runtime restart forgets it.
const unsent = new Map<string, Qso[]>()

let sending: Promise<void> = Promise.resolve()

async function sendLogged(operation: Qso, config: Record<string, JSONValue>, logged: Qso[], ctx: HookContext): Promise<void> {
  const t = tFor(ctx)
  const key = String(operation.uuid ?? "")
  const waiting = [...(unsent.get(key) ?? []), ...logged]
  unsent.delete(key)
  if (waiting.length === 0) return
  const to = textOf(config.to)
  const target = targetOf(to)
  if (!target) return
  const keep = (qsos: Qso[]) => unsent.set(key, [...qsos, ...(unsent.get(key) ?? [])])
  try {
    const transport = config.transport === "udp" ? "udp" : "tcp"
    const destination = await resolve(target, () => host.protocols.discover("hdxip"), transport, textOf(config.authorization) || undefined)
    if (!destination) {
      keep(waiting)
      notice("send", t("notFound", { name: to }), ctx)
      return
    }
    const adif = await Promise.all(waiting.map((qso) => adifOf(qso, operation)))
    const result = (await host.protocols.transmit("hdxip", { type: "records", adif }, destination)) as HdxipRecordsResult
    // A contact the program refused, saying why, stays refused if sent
    // again; one it never acknowledged may yet arrive, and goes with the
    // next contact.
    const refused = result.rejected.filter((entry) => entry.reason !== undefined)
    keep(result.rejected.filter((entry) => entry.reason === undefined).map((entry) => waiting[entry.index]))
    if (refused.length) notice("send", t("rejected", { to, reason: refused[0].reason }), ctx)
  } catch (e) {
    keep(waiting)
    notice("send", t("sendFailed", { to, error: e instanceof Error ? e.message : String(e) }), ctx)
  }
}

// Push and pull --------------------------------------------------------------

function peerLabel(peer: HdxipPeer, ctx: HookContext): string {
  return peer.program ? tFor(ctx)("peerLabel", { name: peer.name, program: peer.program }) : peer.name
}

async function peerFor(id: string, ctx: HookContext): Promise<HdxipPeer> {
  const peer = peerNamed(await host.protocols.discover("hdxip"), id)
  if (!peer) throw new Error(tFor(ctx)("notAdvertising", { name: id }))
  return peer
}

const Transfer = {
  label: "HDXIP",
  services: [{ key: SERVICE, label: "HDXIP" }],

  async suggestDestinations(_args, ctx: HookContext) {
    return (await host.protocols.discover("hdxip")).map((peer) => ({ id: peer.name, label: peerLabel(peer, ctx) }))
  },

  async suggestPushes({ scope }, ctx: HookContext) {
    if (scope.kind !== "operation" && scope.kind !== "chasing" && scope.kind !== "log") return []
    const t = tFor(ctx)
    return [{ key: "new", service: SERVICE, label: t("pushTo", { name: "HDXIP" }), description: t("transferDescription"), select: { notSentTo: SERVICE } }]
  },

  async push({ destination, records }, ctx: HookContext): Promise<PushRecordResult[]> {
    const peer = await peerFor(destination.id, ctx)
    // HDXIP cannot take a contact back: a deleted one is done with here.
    const sending = records.filter((record) => !record.deleted && record.adif.length > 0)
    const results: PushRecordResult[] = records.filter((record) => record.deleted || record.adif.length === 0).map((record) => ({ uuid: record.uuid }))
    if (sending.length === 0) return results
    const answer = (await host.protocols.transmit(
      "hdxip",
      { type: "records", adif: sending.map((record) => record.adif.join("\n")) },
      destinationOf(peer),
    )) as HdxipRecordsResult
    const refused = new Map(answer.rejected.map((entry) => [entry.index, entry.reason]))
    sending.forEach((record, index) =>
      results.push(refused.has(index) ? { uuid: record.uuid, error: refused.get(index) ?? tFor(ctx)("notAcknowledged") } : { uuid: record.uuid }),
    )
    return results
  },

  async pull({ destination, cursor }, ctx: HookContext) {
    const peer = await peerFor(destination.id, ctx)
    if (!peer.transports.includes("tcp")) throw new Error(`${peer.name}: HDXIP answers a query over TCP, and it advertises only UDP`)
    const filters: Record<string, (string | null)[]> = cursor ? { QSO_DATE: [cursor, null] } : {}
    const answer = (await host.protocols.transmit(
      "hdxip",
      { type: "query", filters },
      { address: peer.address, port: peer.port, transport: "tcp" },
    )) as HdxipQueryAnswer
    const next = cursorAfter(answer.lastQsoDate, cursor)
    return { format: "adif" as const, content: answer.adif, ...(next ? { cursor: next } : {}) }
  },
} satisfies TransferHook

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("integration", { hook: Listener, key: manifest.key })
    registerHook("transfer", { hook: Transfer, key: manifest.key })
  },
})
