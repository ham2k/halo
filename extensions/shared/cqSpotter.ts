// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The stations a modem pane hears calling CQ, on the spot board: one spot
// per call, band and mode, put again at most once a minute while the
// station keeps calling, and taken off ten minutes after its last CQ, or
// once no pane that heard it is placed. The Skimmer and Signals panes spot
// by this one rule.

import type { Spot } from "../sdk/src/types.ts"

import { bandFor } from "./bands.ts"

export const RESPOT_EVERY_MILLIS = 60_000
export const CQ_KEPT_MILLIS = 10 * 60_000
const EXPIRE_EVERY_MILLIS = 15_000

export interface SpotSink {
  put(spots: Spot[]): Promise<void>
  remove(keys: string[]): Promise<void>
}

export interface Timers {
  setInterval(fn: () => void, ms: number): unknown
  clearInterval(handle: unknown): void
}

export interface HeardCq {
  /// The pane that heard it.
  owner: string
  call: string
  kHz: number
  mode: "CW" | "RTTY" | "FT8" | "FT4"
  /// On the app clock.
  heardMillis: number
  /// The spot's label: what was heard beside the call.
  label: string
}

interface Held {
  spot: Spot
  heard: number
  put: number
  owners: Set<string>
}

export class CqSpotter {
  private readonly held = new Map<string, Held>()
  private timer: unknown = null

  private readonly sink: SpotSink
  private readonly timers: Timers
  private readonly now: () => number
  private readonly report: (error: unknown) => void

  /// The spots' `spot.source`, naming the pane that heard them.
  private readonly source: string

  constructor(source: string, sink: SpotSink, timers: Timers, now: () => number, report: (error: unknown) => void) {
    this.source = source
    this.sink = sink
    this.timers = timers
    this.now = now
    this.report = report
  }

  /// Every spot held, as `fetchSpots` answers: the board replaces the
  /// source's spots with these at each refresh.
  spots(): Spot[] {
    return [...this.held.values()].map((h) => h.spot)
  }

  heard(cq: HeardCq): void {
    const band = bandFor(cq.kHz)
    if (band == null) return
    const key = `${cq.call} ${band} ${cq.mode}`
    const spot: Spot = {
      key,
      their: { call: cq.call },
      icon: "ear-hearing",
      freq: cq.kHz,
      band,
      mode: cq.mode,
      spot: { timeInMillis: cq.heardMillis, source: this.source, label: cq.label },
    }
    const was = this.held.get(key)
    const now = this.now()
    if (was != null) {
      was.owners.add(cq.owner)
      was.heard = cq.heardMillis
      was.spot = spot
      if (now - was.put < RESPOT_EVERY_MILLIS) return
      was.put = now
    } else {
      this.held.set(key, { spot, heard: cq.heardMillis, put: now, owners: new Set([cq.owner]) })
    }
    this.sink.put([spot]).catch(this.report)
    this.timer ??= this.timers.setInterval(() => this.expire(), EXPIRE_EVERY_MILLIS)
  }

  /// Takes off the stations not heard calling for `CQ_KEPT_MILLIS`.
  expire(): void {
    const now = this.now()
    this.take([...this.held].filter(([, h]) => now - h.heard > CQ_KEPT_MILLIS).map(([key]) => key))
  }

  /// The pane `owner` is no longer placed: what only it heard goes.
  drop(owner: string): void {
    const gone: string[] = []
    for (const [key, h] of this.held) {
      h.owners.delete(owner)
      if (h.owners.size === 0) gone.push(key)
    }
    this.take(gone)
  }

  private take(keys: string[]): void {
    if (keys.length === 0) return
    for (const key of keys) this.held.delete(key)
    this.sink.remove(keys).catch(this.report)
    if (this.held.size === 0 && this.timer != null) {
      this.timers.clearInterval(this.timer)
      this.timer = null
    }
  }
}
