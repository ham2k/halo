// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where contacts go: what the operator typed as the place to send them, a
// program found advertising HDXIP, and which transport each takes.

import type { HdxipPeer, ProtocolDestination } from "@ham2k/extension-sdk"

/// A place to send to, as the operator typed it: a URL to POST to, an
/// address and port, or the name a program advertises itself under, which
/// is found again on every send since its address may have changed.
export type Target = { kind: "url"; url: string } | { kind: "address"; address: string; port: number } | { kind: "name"; name: string }

export function targetOf(value: unknown): Target | null {
  const text = typeof value === "string" ? value.trim() : ""
  if (!text) return null
  if (/^https?:\/\//i.test(text)) return { kind: "url", url: text }
  const hostPort = text.match(/^([A-Za-z0-9.-]+):(\d{1,5})$/)
  if (hostPort) {
    const port = Number(hostPort[2])
    if (port >= 1 && port <= 65535) return { kind: "address", address: hostPort[1], port }
  }
  return { kind: "name", name: text }
}

/// The peer advertising under [name], compared without regard to case.
export function peerNamed(peers: HdxipPeer[], name: string): HdxipPeer | undefined {
  const wanted = name.trim().toLowerCase()
  return peers.find((peer) => peer.name.toLowerCase() === wanted)
}

/// TCP where the peer takes it, since it answers in one exchange however
/// many records there are; UDP only for a peer that advertises nothing
/// else.
export function destinationOf(peer: HdxipPeer): ProtocolDestination {
  return { address: peer.address, port: peer.port, transport: peer.transports.includes("tcp") || peer.transports.length === 0 ? "tcp" : "udp" }
}

/// Where [target] goes, finding a named one among [peers]; null when no
/// program advertises that name now.
export function resolve(
  target: Target,
  peers: () => Promise<HdxipPeer[]>,
  transport: "tcp" | "udp",
  authorization?: string,
): Promise<ProtocolDestination | null> {
  switch (target.kind) {
    case "url":
      return Promise.resolve({ url: target.url, ...(authorization ? { authorization } : {}) })
    case "address":
      return Promise.resolve({ address: target.address, port: target.port, transport })
    case "name":
      return peers().then((found) => {
        const peer = peerNamed(found, target.name)
        return peer ? destinationOf(peer) : null
      })
  }
}
