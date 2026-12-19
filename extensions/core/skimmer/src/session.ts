// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// One skimmer pane's skimmer: open while the pane is placed, behind a tab
// too, so its spots keep coming while nobody looks at it.

import type { JSONValue, ModemHandle, ModemKind, ModemOpenOptions, ModemState } from "@ham2k/extension-sdk"

import { cwCqIn } from "../../../shared/modemCq.ts"
import type { CqSpotter } from "../../../shared/cqSpotter.ts"

/// What a placement's config asks for, as the pane's form keeps it.
export interface SkimmerSetup {
  radio: string
  mode: "cw" | "rtty"
  fromKHz?: number
  toKHz?: number
  maxStreams?: number
  /// What in the form the app would refuse: nothing opens until it is fixed.
  invalid?: "range" | "maxStreams"
}

export function setupOf(config: Record<string, JSONValue>): SkimmerSetup {
  const setup: SkimmerSetup = {
    radio: typeof config.radio === "string" && config.radio !== "" ? config.radio : "A",
    mode: config.mode === "rtty" ? "rtty" : "cw",
    fromKHz: positiveOf(config.fromKHz),
    toKHz: positiveOf(config.toKHz),
    maxStreams: positiveOf(config.maxStreams),
  }
  if (setup.fromKHz != null && setup.toKHz != null && setup.fromKHz >= setup.toKHz) setup.invalid = "range"
  else if (setup.maxStreams != null && (!Number.isInteger(setup.maxStreams) || setup.maxStreams > 64)) setup.invalid = "maxStreams"
  return setup
}

function sameSetup(a: SkimmerSetup, b: SkimmerSetup): boolean {
  return sameSkimmer(a, b) && a.fromKHz === b.fromKHz && a.toKHz === b.toKHz && a.invalid === b.invalid
}

/// What only a new skimmer can change: a range moves the one there is.
function sameSkimmer(a: SkimmerSetup, b: SkimmerSetup): boolean {
  return a.radio === b.radio && a.mode === b.mode && a.maxStreams === b.maxStreams
}

/// A form's positive number, which may come as text, or blank for none.
function positiveOf(value: JSONValue | undefined): number | undefined {
  if (value == null || value === "") return undefined
  const n = Number(value)
  return Number.isFinite(n) && n > 0 ? n : undefined
}

/// How much of a station's copy a pane keeps: enough to read a CQ in, and
/// to show the end of.
const COPY_KEPT = 160

export interface Station {
  id: number
  rfHz?: number
  snr?: number
  wpm?: number
  /// The copy that stands, then the piece still being read.
  copy: string
  pending: string
  /// The call it was last heard calling CQ with, and the CQ: `CQ POTA`.
  call?: string
  cq?: string
}

export interface SessionDeps {
  open(kind: ModemKind, options: ModemOpenOptions): ModemHandle
  spotter: CqSpotter
  /// The app clock.
  now(): number
  label(station: Station): string
}

export class SkimmerSession {
  readonly stations = new Map<number, Station>()
  state: ModemState | null = null
  /// The skimmer would not open, or stopped, with the app's reason where
  /// it gave one. It stays so until the setup changes: opened again on
  /// every render, a refusal would never show.
  stopped = false
  error: string | null = null
  /// Why the app would not move the skimmer to the range asked for, until
  /// a move it takes.
  rangeError: string | null = null
  private handle: ModemHandle | null = null
  private setup: SkimmerSetup | null = null

  readonly owner: string
  private readonly deps: SessionDeps

  constructor(owner: string, deps: SessionDeps) {
    this.owner = owner
    this.deps = deps
  }

  /// Reads what `setup` asks for: a new range moves the skimmer, and
  /// another radio, mode or count opens it afresh.
  apply(setup: SkimmerSetup): void {
    const was = this.setup
    this.setup = setup
    if (was != null && sameSetup(was, setup) && (this.handle != null || this.stopped)) return
    if (setup.invalid == null && this.handle != null && was != null && sameSkimmer(was, setup)) {
      const handle = this.handle
      handle.setRange({ fromKHz: setup.fromKHz, toKHz: setup.toKHz }).then(
        () => {
          if (this.handle === handle) this.rangeError = null
        },
        (e) => {
          if (this.handle === handle) this.rangeError = messageOf(e)
        },
      )
      return
    }
    this.stop()
    // What another radio or mode heard is not this pane's any more.
    if (was != null && !sameSkimmer(was, setup)) this.deps.spotter.drop(this.owner)
    if (setup.invalid == null) this.start(setup)
  }

  /// Read nothing under `db`, or at the skimmer's own least: for every
  /// skimmer of this mode, kept by the app.
  async setMinSnr(db: number | null): Promise<void> {
    await this.handle?.setMinSnr(db)
  }

  close(): void {
    this.stop()
    this.setup = null
    this.deps.spotter.drop(this.owner)
  }

  /// The stations it reads, by frequency.
  byFrequency(): Station[] {
    return [...this.stations.values()].sort((a, b) => (a.rfHz ?? 0) - (b.rfHz ?? 0))
  }

  get mode(): "cw" | "rtty" {
    return this.setup?.mode ?? "cw"
  }

  get invalid(): SkimmerSetup["invalid"] {
    return this.setup?.invalid
  }

  private start(setup: SkimmerSetup): void {
    const handle = this.deps.open(setup.mode === "rtty" ? "rttySkimmer" : "cwSkimmer", {
      radio: setup.radio,
      fromKHz: setup.fromKHz,
      toKHz: setup.toKHz,
      maxStreams: setup.maxStreams,
    })
    this.handle = handle
    handle.onstate = (state) => {
      this.state = state
    }
    handle.onstream = (stream) => {
      if (stream.state === "lost") {
        this.stations.delete(stream.id)
        return
      }
      const station = this.stations.get(stream.id) ?? { id: stream.id, copy: "", pending: "" }
      station.rfHz = stream.rfHz ?? station.rfHz
      station.snr = stream.snr ?? station.snr
      station.wpm = stream.wpm ?? station.wpm
      this.stations.set(stream.id, station)
    }
    handle.ontext = (text) => {
      const station = this.stations.get(text.streamId) ?? { id: text.streamId, copy: "", pending: "" }
      this.stations.set(text.streamId, station)
      station.rfHz = text.rfHz ?? station.rfHz
      station.snr = text.snr ?? station.snr
      station.wpm = text.wpm ?? station.wpm
      if (text.final) {
        station.copy = (station.copy + text.text).slice(-COPY_KEPT)
        station.pending = ""
      } else {
        station.pending = text.text
      }
      this.listen(station, text.timeMillis)
    }
    handle.onerror = (event) => {
      if (this.handle !== handle) return
      this.stopped = true
      this.error = event.message
    }
    handle.onclose = () => {
      if (this.handle !== handle) return
      this.handle = null
      this.stopped = true
      this.stations.clear()
    }
  }

  private listen(station: Station, heardMillis: number): void {
    const heard = cwCqIn(station.copy + station.pending)
    if (heard == null || station.rfHz == null) return
    station.call = heard.call
    station.cq = heard.cq
    this.deps.spotter.heard({
      owner: this.owner,
      call: heard.call,
      kHz: station.rfHz / 1000,
      mode: this.mode === "rtty" ? "RTTY" : "CW",
      heardMillis,
      label: this.deps.label(station),
    })
  }

  private stop(): void {
    const handle = this.handle
    this.handle = null
    this.stations.clear()
    this.state = null
    this.stopped = false
    this.error = null
    this.rangeError = null
    handle?.close()
  }
}

function messageOf(e: unknown): string {
  return e instanceof Error ? e.message : String(e)
}
