// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane's modem (docs/design/modems.md § The app): Radio A's CW,
// RTTY, FT8 or FT4 modem, the kind its mode and dial call for unless the
// operator picks one, open while the pane is placed, behind a tab too, so
// its spots and a QSO under way keep going while nobody looks at it.

import type { ModemHandle, ModemKind, ModemOpenOptions, ModemState } from "@ham2k/extension-sdk"

import { bandFor } from "../../../shared/bands.ts"
import type { CqSpotter } from "../../../shared/cqSpotter.ts"
import { cqCallIn, ftxCqOf } from "../../../shared/modemCq.ts"
import { FtxQso, ftxPartsOf, type FtxHeard, type FtxStep } from "./ftxQso.ts"

export type Kind = "cw" | "rtty" | "ft8" | "ft4"

export const KINDS: Kind[] = ["cw", "rtty", "ft8", "ft4"]

/// The radio the pane reads: the logging radio, Radio A.
export const RADIO = "A"

/// A framed kind's slot, the time each message takes its turn in.
export const SLOT_MILLIS: Record<string, number> = { ft8: 15_000, ft4: 7_500 }

export const framed = (kind: Kind): kind is "ft8" | "ft4" => kind === "ft8" || kind === "ft4"

/// The tones a CW pitch or an RTTY mark may be read at, as the app's modem
/// takes them.
export const PITCH_RANGE: Record<"cw" | "rtty", { low: number; high: number }> = {
  cw: { low: 200, high: 3000 },
  rtty: { low: 370, high: 2830 },
}

/// How far into our slot a reply may still go in it: past this the slot it
/// answers is taken as heard empty, and the message due goes again. The app
/// keys a message up to 1.5 s into its slot less the keyer's lead (250 ms
/// by default, more for some radios); a deadline past that cut-off would
/// lose the slot every time.
const REPLY_BY_MILLIS = 700

/// The tones an FT8 or FT4 message's lowest may be sent at.
export const TX_HZ_RANGE = { low: 200, high: 3000 }

/// How many decodes the pane keeps: a busy band's last few minutes.
export const DECODES_KEPT = 200

/// How much of a station's copy the pane keeps: enough to read a CQ in, and
/// to show the end of.
const COPY_KEPT = 400

export interface Stream {
  id: number
  state: "acquiring" | "locked" | "lost"
  tracked: boolean
  audioHz?: number
  rfHz?: number
  snr?: number
  wpm?: number
  /// The copy that stands, then the piece still being read.
  copy: string
  pending: string
}

export interface Decode {
  message: string
  /// Milliseconds since midnight UTC of its slot's start, as the modem says it.
  time: number
  /// The slot's start on the app clock.
  timeMillis: number
  snr?: number
  deltaTime: number
  audioHz: number
  dialKHz?: number
  /// The station calling CQ, when it is one.
  cq: { call: string; grid?: string } | null
}

/// Why a QSO's message did not go, as the modem's transmit says it.
export type TransmitProblem = "noComputerAudio" | "dataOff" | "refused" | "unsendable" | "stopped" | "failed" | "busy"

export interface Station {
  /// The call we send; empty while the operation has none.
  call: string
  grid: string | null
}

export interface SessionHost {
  open(kind: ModemKind, options: ModemOpenOptions): ModemHandle
  /// The kind Radio A's mode and dial call for; null while it has not said both.
  kindFor(): Promise<Kind | null>
  /// Radio A's dial, and whether the logging fields in front are its own:
  /// under SO2R, only while the operator is in its set.
  radio(): Promise<{ dialKHz: number | null; operating: boolean }>
  updateDraft(patch: Record<string, unknown>, options: { replace?: boolean; operationUuid?: string }): Promise<{ accepted: boolean }>
  logQso(qso: Record<string, unknown>, options: { operationUuid?: string }): Promise<{ logged: boolean }>
  setTimeout(fn: () => void, ms: number): unknown
  clearTimeout(handle: unknown): void
  spotter: CqSpotter
  /// The app clock.
  now(): number
  /// What went wrong outside any hook call, for the console.
  report(error: unknown): void
  /// Asks the pane to draw what changed.
  changed(): void
  label: {
    decode(decode: Decode): string
    stream(stream: Stream): string
  }
}

/// The QSO the pane runs, and how it stands.
export interface Run {
  qso: FtxQso
  /// The operation it was started in: its fills and its log go there or
  /// nowhere, never into one opened since.
  operationUuid?: string
  /// A message of it is waiting for its slot or on the air.
  transmitting: boolean
  /// The step that message was sent for.
  sendingStep: FtxStep | null
  /// That message is being taken off for the one the QSO moved on to.
  replacing: boolean
  /// The slot index (of the day) the message waiting goes out in, as the
  /// pane works it out: what says whether it is on the air yet.
  dueSlot: number | null
  problem: TransmitProblem | null
  /// The QSO is in the logging fields as a new contact.
  filled: boolean
  /// Logged on 73: null while the log is under way.
  logged?: boolean | null
}

export class SignalsSession {
  /// The kind the operator picked; null reads what the radio calls for.
  chosen: Kind | null = null
  kind: Kind = "cw"
  state: ModemState | null = null
  /// The modem would not open, or stopped, with the app's reason.
  error: string | null = null
  readonly streams = new Map<number, Stream>()
  decodes: Decode[] = []
  run: Run | null = null
  /// FT8 and FT4: the slots a CQ goes out in, the tone it is sent at, and
  /// whether a QSO is logged once it is complete.
  cqParity: 0 | 1 = 0
  txHz = 1500
  logOn73 = false
  station: Station = { call: "", grid: null }
  /// The operation the pane is placed in, as its last render said.
  operationUuid: string | null = null
  /// Radio A's dial, as last read.
  dialKHz: number | null = null

  private handle: ModemHandle | null = null
  private closed = false
  /// The open the app last refused, as the kind and whether the radio said
  /// its dial: asked again once either changes, or the operator picks a
  /// kind, never on every follow.
  private refused: string | null = null
  /// Whether the last follow to land could not read the radio.
  unread = false
  /// The follows asked, and the latest whose read has landed.
  private followed = 0
  private landed = 0
  /// When our next slot goes without the other side's having been read.
  private deadline: unknown = null
  /// The app clock less the real one, as the modem's last slot said: slots
  /// are kept on real UTC, and the app clock travels under developer time
  /// travel.
  private clockOffset = 0
  /// Each slot's decodes, by its time of day, until the slot is read.
  private readonly slots = new Map<number, FtxHeard[]>()

  readonly owner: string
  private readonly host: SessionHost

  constructor(owner: string, host: SessionHost) {
    this.owner = owner
    this.host = host
  }

  get open(): boolean {
    return this.handle != null
  }

  /// Opens the modem the radio, or the operator, calls for, or the one
  /// there is when the radio has not said: the station clears its mode and
  /// dial on every reconnect, and a swap then would drop the copy, the
  /// operator's tone and an FT8 watch's spots.
  async follow(): Promise<void> {
    if (this.closed) return
    const seq = ++this.followed
    let read: [Kind | null, { dialKHz: number | null }] | null = null
    let problem: unknown = null
    try {
      read = await Promise.all([this.host.kindFor(), this.host.radio()])
    } catch (e) {
      problem = e
    }
    // A read slower than the next follow lands after it: what it says is
    // older than what that one said, streak and dial alike.
    if (this.closed || seq < this.landed) return
    this.landed = seq
    if (read == null) {
      // Said once until a read succeeds: asked every two seconds, a radio
      // that cannot be read would fill the console, and the pane would say
      // Starting for good.
      if (!this.unread) this.host.report(problem)
      this.unread = true
      this.host.changed()
      // The operator's pick needs nothing from the radio; Auto has no kind
      // to open until it says one.
      if (this.chosen == null) return
    } else if (this.unread) {
      this.unread = false
      this.host.changed()
    }
    const [wanted, radio] = read ?? [null, { dialKHz: this.dialKHz }]
    this.dialKHz = radio.dialKHz
    // The pick as it stands now: one made while this follow waited holds.
    const kind = this.chosen ?? wanted ?? this.kind
    if (this.handle != null && kind === this.kind) return
    const attempt = `${kind} ${radio.dialKHz != null}`
    if (this.handle == null && this.refused === attempt) return
    this.reopen(kind, attempt)
  }

  /// The operator picked `kind`, or Auto (null).
  async choose(kind: Kind | null): Promise<void> {
    this.chosen = kind
    this.refused = null
    await this.follow()
  }

  close(): void {
    this.closed = true
    this.shut()
    this.host.spotter.drop(this.owner)
  }

  /// CW and RTTY: every station, or the one at `audioHz`.
  async search(): Promise<void> {
    await this.handle?.search()
  }

  async track(audioHz: number): Promise<void> {
    await this.handle?.track({ audioHz })
  }

  /// The streams it reads, by tone.
  byTone(): Stream[] {
    return [...this.streams.values()].sort((a, b) => (a.audioHz ?? 0) - (b.audioHz ?? 0))
  }

  // -------------------------------------------------------------- the QSO

  /// Calls CQ in the slots the operator picked.
  callCq(): void {
    if (this.station.call === "" || !framed(this.kind)) return
    this.start(FtxQso.cq({ me: this.station.call, grid: fourOf(this.station.grid), parity: this.cqParity }))
  }

  /// Calls the station `decode` was heard from: a CQ answered, a caller
  /// worked as our CQ would have.
  callFrom(decode: Decode): void {
    const me = this.station.call
    if (me === "" || !framed(this.kind)) return
    const qso = qsoFor(decode, { me, grid: fourOf(this.station.grid), slotMillis: SLOT_MILLIS[this.kind] })
    if (qso != null) this.start(qso)
  }

  /// Ends the QSO, and the message it has waiting or on the air.
  stop(): void {
    const run = this.run
    if (run == null || run.qso.over) return
    this.clearDeadline()
    run.qso.stop()
    run.problem = "stopped"
    if (run.transmitting) this.handle?.stop().catch((e) => this.host.report(e))
    this.host.changed()
  }

  get busy(): boolean {
    return this.run != null && (!this.run.qso.over || this.run.transmitting)
  }

  /// Whether the QSO's message is on the air now: its slot has begun.
  get sending(): boolean {
    const run = this.run
    if (run == null || !run.transmitting || run.dueSlot == null || !framed(this.kind)) return false
    return Math.floor(this.realTimeOfDay() / SLOT_MILLIS[this.kind]) === run.dueSlot
  }

  private realTimeOfDay(): number {
    return utcTimeOfDay(this.host.now() - this.clockOffset)
  }

  private start(qso: FtxQso): void {
    const was = this.run
    if (was != null && !was.qso.over) was.qso.stop()
    this.clearDeadline()
    const run: Run = {
      qso,
      operationUuid: this.operationUuid ?? undefined,
      transmitting: false,
      sendingStep: null,
      replacing: false,
      dueSlot: null,
      problem: null,
      filled: false,
    }
    this.run = run
    if (was?.transmitting) {
      // One transmission at a time: the new QSO's first message waits for
      // the old one's to be taken off the radio.
      this.handle
        ?.stop()
        .catch((e) => this.host.report(e))
        .finally(() => this.send(run))
    } else {
      this.send(run)
    }
    void this.progress(run)
  }

  /// Sends the message `run` has due, in the next of its slots there is
  /// still time for.
  private send(run: Run): void {
    const handle = this.handle
    const message = run.qso.message
    const step = run.qso.step
    if (this.run !== run || run.transmitting || handle == null || message == null || step == null) return
    run.transmitting = true
    run.sendingStep = step
    run.dueSlot = this.nextSlot(run.qso.parity)
    this.host.changed()
    handle.transmit(message, { slot: run.qso.parity === 0 ? "first" : "second", audioHz: this.txHz }).then(
      (result) => this.sent(run, step, result.sent ? null : (result.problem as TransmitProblem)),
      (e) => {
        this.host.report(e)
        this.sent(run, step, "failed")
      },
    )
  }

  private sent(run: Run, step: FtxStep, problem: TransmitProblem | null): void {
    run.transmitting = false
    run.sendingStep = null
    run.dueSlot = null
    if (this.run !== run) return
    if (run.replacing) {
      run.replacing = false
      // Taken off for what the QSO moved on to, which goes in its place.
      if (problem === "stopped" || problem == null) {
        this.send(run)
        this.host.changed()
        return
      }
    }
    if (problem == null) {
      run.qso.wentOut(step)
    } else if (!run.qso.over) {
      run.problem = problem
      run.qso.stop()
    }
    if (!run.qso.over) this.armDeadline(run)
    void this.progress(run)
    this.host.changed()
  }

  /// Our next slot goes with what was heard by then: a slot whose read
  /// never comes (the audio gone, a decoder running late) is one heard
  /// empty, so the message due goes again and counts a try, and the QSO
  /// gives up as an unanswered one does, never waiting on for good.
  private armDeadline(run: Run): void {
    this.clearDeadline()
    if (!framed(this.kind)) return
    const slotMillis = SLOT_MILLIS[this.kind]
    const time = this.realTimeOfDay()
    let slot = Math.floor(time / slotMillis) + 1
    if (slot % 2 !== run.qso.parity) slot++
    this.deadline = this.host.setTimeout(
      () => {
        this.deadline = null
        if (this.run === run && !run.qso.over && !run.transmitting) this.send(run)
      },
      slot * slotMillis + REPLY_BY_MILLIS - time,
    )
  }

  private clearDeadline(): void {
    if (this.deadline == null) return
    this.host.clearTimeout(this.deadline)
    this.deadline = null
  }

  /// The slot (of the day) a message of `parity` would go out in now: this
  /// one while it is under a second and a half old, else the next of that
  /// parity. The app's cut-off comes earlier by the keyer's lead, so a
  /// message asked for in that gap shows as due in a slot it goes after.
  private nextSlot(parity: 0 | 1): number {
    const slotMillis = SLOT_MILLIS[this.kind]
    const time = this.realTimeOfDay()
    let slot = Math.floor(time / slotMillis)
    if (time - slot * slotMillis > 1_500) slot++
    if (slot % 2 !== parity) slot++
    return slot
  }

  /// The QSO moved on: what it knows goes in the logging fields, and on 73,
  /// when the operator asked, into the log.
  private async progress(run: Run): Promise<void> {
    const qso = run.qso
    // Logged, it left the fields: its 73 must not put it back in them.
    if (qso.their == null || run.logged !== undefined) return
    let radio: { dialKHz: number | null; operating: boolean }
    try {
      radio = await this.host.radio()
    } catch (e) {
      // The contact still goes in the log on 73; only the fields wait.
      this.host.report(e)
      radio = { dialKHz: null, operating: false }
    }
    // A progress that started before this one logged the QSO: refilling the
    // fields now would put the logged contact back in them.
    if (run.logged !== undefined) return
    const kHz = radio.dialKHz ?? this.dialKHz
    // Where the radio is goes with every fill: a mode in the fields moves
    // the radio to the fields' frequency, and a fresh contact without one
    // would take the radio off the band.
    const data: Record<string, unknown> = {
      their: { call: qso.their, ...(qso.theirGrid != null ? { grid: qso.theirGrid } : {}), ...(qso.theirReport != null ? { sent: qso.theirReport } : {}) },
      our: { ...(qso.ourReport != null ? { sent: qso.ourReport } : {}) },
      mode: this.kind === "ft4" ? "FT4" : "FT8",
      ...(kHz != null ? { freq: kHz, ...(bandFor(kHz) != null ? { band: bandFor(kHz) } : {}) } : {}),
    }
    // Another set's fields (SO2R's other radio) are another contact.
    if (radio.operating) {
      try {
        if (!run.filled) {
          // Laid over the fields only once it is in them as a new contact: a
          // patch would merge into whatever the operator types after an
          // edit kept the first fill out.
          run.filled = (await this.host.updateDraft(data, { replace: true, operationUuid: run.operationUuid })).accepted
        } else {
          await this.host.updateDraft(data, { operationUuid: run.operationUuid })
        }
      } catch (e) {
        this.host.report(e)
      }
    }
    if (this.logOn73 && qso.complete && run.logged === undefined) {
      run.logged = null
      this.host.changed()
      try {
        run.logged = (await this.host.logQso({ ...data, startAtMillis: this.host.now() }, { operationUuid: run.operationUuid })).logged
      } catch (e) {
        this.host.report(e)
        run.logged = false
      }
      this.host.changed()
    }
  }

  // ------------------------------------------------------------ the modem

  private reopen(kind: Kind, attempt: string): void {
    this.shut()
    // What another mode heard is not what this one hears.
    this.host.spotter.drop(this.owner)
    this.kind = kind
    const handle = this.host.open(kind, { radio: RADIO })
    this.handle = handle
    handle.onstate = (state) => {
      this.state = state
      // Nothing then hears whether they still call.
      if (state.problem != null) this.host.spotter.drop(this.owner)
      this.host.changed()
    }
    handle.onstream = (stream) => {
      if (stream.state === "lost") {
        this.streams.delete(stream.id)
      } else {
        const known = this.streams.get(stream.id) ?? { id: stream.id, state: stream.state, tracked: false, copy: "", pending: "" }
        known.state = stream.state
        known.tracked = stream.tracked
        known.audioHz = stream.audioHz ?? known.audioHz
        known.rfHz = stream.rfHz ?? known.rfHz
        known.snr = stream.snr ?? known.snr
        known.wpm = stream.wpm ?? known.wpm
        this.streams.set(stream.id, known)
      }
      this.host.changed()
    }
    handle.ontext = (text) => {
      const stream = this.streams.get(text.streamId)
      if (stream == null) return
      stream.rfHz = text.rfHz ?? stream.rfHz
      stream.snr = text.snr ?? stream.snr
      stream.wpm = text.wpm ?? stream.wpm
      if (text.final) {
        stream.copy = (stream.copy + text.text).slice(-COPY_KEPT)
        stream.pending = ""
      } else {
        stream.pending = text.text
      }
      this.spotStream(stream, text.timeMillis)
      this.host.changed()
    }
    handle.ondecode = (event) => {
      this.clockOffset = event.timeMillis - event.time
      const decode: Decode = {
        message: event.message,
        time: event.time,
        timeMillis: event.timeMillis,
        snr: event.snr,
        deltaTime: event.deltaTime,
        audioHz: event.deltaFrequency,
        dialKHz: event.dialFrequency != null ? event.dialFrequency / 1000 : undefined,
        cq: ftxCqOf(event.message),
      }
      this.decodes.push(decode)
      if (this.decodes.length > DECODES_KEPT) this.decodes.splice(0, this.decodes.length - DECODES_KEPT)
      const slot = this.slots.get(decode.time) ?? []
      slot.push({ message: decode.message, snrDb: decode.snr })
      this.slots.set(decode.time, slot)
      this.spotDecode(decode)
      this.host.changed()
    }
    handle.onslot = (event) => {
      this.clockOffset = event.timeMillis - event.time
      this.slotRead(event.time, event.slot === "first" ? 0 : 1)
    }
    // Escape, between our messages as much as during one.
    handle.onstop = () => {
      if (this.handle === handle) this.stop()
    }
    handle.onerror = (event) => {
      if (this.handle !== handle) return
      this.error = event.message
      this.host.changed()
    }
    handle.onclose = () => {
      if (this.handle !== handle) return
      // Closed by the app, not by this pane: the open was refused, or the
      // modem went with the radio.
      this.refused = attempt
      this.handle = null
      // Nothing hears the other side now: the QSO ends here rather than
      // waiting on slots that never come.
      this.stop()
      this.streams.clear()
      this.host.changed()
    }
  }

  /// A slot is read whole: one of the other side's moves the QSO on, and
  /// the reply goes out in ours, which has just begun.
  private slotRead(time: number, parity: 0 | 1): void {
    const said = this.slots.get(time) ?? []
    for (const key of this.slots.keys()) if (key <= time) this.slots.delete(key)
    const run = this.run
    if (run == null || run.qso.over || parity === run.qso.parity) return
    this.clearDeadline()
    if (run.qso.heard(said)) void this.progress(run)
    if (!run.transmitting) {
      this.send(run)
    } else if (run.sendingStep !== run.qso.step && !run.replacing) {
      // The message waiting was asked for before this slot moved the QSO
      // on: what goes now is the answer to it.
      run.replacing = true
      this.handle?.stop().catch((e) => this.host.report(e))
    }
    this.host.changed()
  }

  private spotDecode(decode: Decode): void {
    if (decode.cq == null || decode.dialKHz == null) return
    this.host.spotter.heard({
      owner: this.owner,
      call: decode.cq.call,
      kHz: decode.dialKHz,
      mode: this.kind === "ft4" ? "FT4" : "FT8",
      heardMillis: decode.timeMillis,
      label: this.host.label.decode(decode),
    })
  }

  private spotStream(stream: Stream, heardMillis: number): void {
    const call = cqCallIn(stream.copy + stream.pending)
    if (call == null) return
    // In CW the radio's mode does not place the stream; the one at the
    // pitch is the station the dial is on.
    const kHz = stream.rfHz != null ? stream.rfHz / 1000 : stream.tracked ? this.dialKHz : null
    if (kHz == null) return
    this.host.spotter.heard({
      owner: this.owner,
      call,
      kHz,
      mode: this.kind === "rtty" ? "RTTY" : "CW",
      heardMillis,
      label: this.host.label.stream(stream),
    })
  }

  private shut(): void {
    const handle = this.handle
    this.handle = null
    this.clearDeadline()
    const run = this.run
    if (run != null && !run.qso.over) {
      run.qso.stop()
      run.problem = "stopped"
    }
    this.streams.clear()
    this.decodes = []
    this.slots.clear()
    this.state = null
    this.error = null
    // Closing the handle takes its message off the air.
    handle?.close()
  }
}

/// Starts a QSO with the sender of `decode`, or with whoever it calls us
/// from: a CQ answered, a caller worked as our CQ would have.
export function qsoFor(decode: Decode, options: { me: string; grid: string | null; slotMillis: number }): FtxQso | null {
  const { me, grid } = options
  const theirParity = (Math.floor(decode.time / options.slotMillis) % 2) as 0 | 1
  if (decode.cq != null) {
    return FtxQso.answer({ me, grid, their: decode.cq.call, theirParity, snrDb: decode.snr, theirGrid: decode.cq.grid })
  }
  const parts = ftxPartsOf(decode.message)
  if (parts == null || parts.from === me) return null
  if (parts.to === me) {
    const qso = FtxQso.cq({ me, grid, parity: theirParity === 0 ? 1 : 0 })
    qso.heard([{ message: decode.message, snrDb: decode.snr }])
    return qso.their == null ? null : qso
  }
  return FtxQso.answer({ me, grid, their: parts.from, theirParity, snrDb: decode.snr })
}

/// The first four characters of `grid`, as FT8 and FT4 send one.
export function fourOf(grid: string | null | undefined): string | null {
  return grid == null || grid.length < 4 ? null : grid.slice(0, 4).toUpperCase()
}

/// Milliseconds since midnight UTC of `millis`.
function utcTimeOfDay(millis: number): number {
  return ((millis % 86_400_000) + 86_400_000) % 86_400_000
}
