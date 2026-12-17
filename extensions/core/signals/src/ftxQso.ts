// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// One FT8 or FT4 QSO as WSJT-X sequences it (docs/design/modems.md § 9):
// the standard messages, which one goes next, and when the QSO is over.
// Pure: what it hears comes in a slot at a time, and it is asked what to
// send at each of its own.

/// The most times a message goes out with no answer before the QSO is given
/// up: a station that has not heard it five times is not there for it.
export const FTX_TRIES_MAX = 5

/// The most an FT8 or FT4 report carries.
const REPORT_LOW = -30
const REPORT_HIGH = 49

const GRID = /^[A-R]{2}[0-9]{2}$/
const REPORT = /^[+-][0-9]{2}$/
const ROGER_REPORT = /^R[+-][0-9]{2}$/

/// A standard message's parts: who it is to, who it is from, and what it
/// says (a grid, a report, `R` and a report, `RRR`, `RR73` or `73`), or
/// nothing. Null for a CQ and for any message of another shape. A call sent
/// as its hash reads as the call in it, its brackets taken off.
export function ftxPartsOf(message: string): { to: string; from: string; says: string | null } | null {
  const words = message.trim().split(/\s+/)
  if (words.length < 2 || words.length > 3 || words[0] === "CQ") return null
  const call = (word: string) => (word.startsWith("<") && word.endsWith(">") ? word.slice(1, -1) : word)
  return { to: call(words[0]), from: call(words[1]), says: words.length === 3 ? words[2] : null }
}

/// `snrDb` as a report: two digits and a sign, within what a message carries.
export function ftxReportOf(snrDb: number | null | undefined): string {
  const db = Math.min(REPORT_HIGH, Math.max(REPORT_LOW, Math.round(snrDb ?? 0)))
  return `${db < 0 ? "-" : "+"}${String(Math.abs(db)).padStart(2, "0")}`
}

/// What a QSO sends next, in WSJT-X's order: `CQ ME GRID`; `THEM ME GRID`,
/// answering their CQ; `THEM ME -05`, their report, answering their call to
/// our CQ; `THEM ME R-05`, their report, having had ours; `THEM ME RR73`;
/// `THEM ME 73`.
export type FtxStep = "cq" | "grid" | "report" | "rogerReport" | "rogers" | "signoff"

/// One message a slot heard: its text, and how strong it came in.
export interface FtxHeard {
  message: string
  snrDb?: number | null
}

export class FtxQso {
  readonly me: string
  /// Our grid, four characters, as a CQ and a first answer send it.
  readonly grid: string | null
  /// The slots we send in: 0 the first of each pair, 1 the second.
  readonly parity: 0 | 1

  private theirCall: string | null = null
  private theirGridSaid: string | null = null
  private sent: string | null = null
  private received: string | null = null
  private due: FtxStep | null
  private triesMade = 0
  private completed = false
  private unanswered = false

  private constructor(me: string, grid: string | null, parity: 0 | 1, step: FtxStep) {
    this.me = me
    this.grid = grid
    this.parity = parity
    this.due = step
  }

  /// Calling CQ, in slots of `parity`. The first station to answer is the
  /// one worked.
  static cq(options: { me: string; grid: string | null; parity: 0 | 1 }): FtxQso {
    return new FtxQso(options.me, options.grid, options.parity, "cq")
  }

  /// Answering `their` CQ, heard in slots of `theirParity` at `snrDb`: in
  /// the other slots, as they listen in those.
  static answer(options: { me: string; grid: string | null; their: string; theirParity: 0 | 1; snrDb?: number | null; theirGrid?: string | null }): FtxQso {
    const qso = new FtxQso(options.me, options.grid, options.theirParity === 0 ? 1 : 0, "grid")
    qso.theirCall = options.their
    qso.theirGridSaid = options.theirGrid ?? null
    qso.sent = ftxReportOf(options.snrDb)
    return qso
  }

  /// The station worked, once there is one.
  get their(): string | null {
    return this.theirCall
  }

  get theirGrid(): string | null {
    return this.theirGridSaid
  }

  /// The report we send them, and the one they sent us.
  get ourReport(): string | null {
    return this.sent
  }

  get theirReport(): string | null {
    return this.received
  }

  /// What goes out next; null once the QSO is over.
  get step(): FtxStep | null {
    return this.due
  }

  /// How many times the message now due has gone out.
  get tries(): number {
    return this.triesMade
  }

  /// Whether both reports went across and were acknowledged: a QSO to log.
  get complete(): boolean {
    return this.completed
  }

  /// Whether it ended unanswered (`FTX_TRIES_MAX`).
  get gaveUp(): boolean {
    return this.unanswered
  }

  get over(): boolean {
    return this.due == null
  }

  /// The message due now, or null once the QSO is over.
  get message(): string | null {
    const { me, grid, theirCall: their } = this
    switch (this.due) {
      case null:
        return null
      case "cq":
        return grid == null ? `CQ ${me}` : `CQ ${me} ${grid}`
      case "grid":
        return grid == null ? `${their} ${me}` : `${their} ${me} ${grid}`
      case "report":
        return `${their} ${me} ${this.sent}`
      case "rogerReport":
        return `${their} ${me} R${this.sent}`
      case "rogers":
        return `${their} ${me} RR73`
      case "signoff":
        return `${their} ${me} 73`
    }
  }

  /// What one of the other side's slots said: the messages to us move the
  /// QSO on. Whether it moved.
  heard(slot: Iterable<FtxHeard>): boolean {
    if (this.due == null) return false
    for (const heard of slot) {
      const parts = ftxPartsOf(heard.message)
      if (parts == null || parts.to !== this.me || parts.from === this.me) continue
      if (this.theirCall != null && parts.from !== this.theirCall) continue
      if (this.answer(parts.from, parts.says, heard.snrDb)) {
        this.triesMade = 0
        return true
      }
    }
    return false
  }

  private answer(from: string, says: string | null, snrDb: number | null | undefined): boolean {
    // RR73 has a grid's shape, a square in the Pacific: FT8 sends it as the
    // acknowledgment, and a station repeating it is not calling us.
    const grid = says != null && says !== "RR73" && GRID.test(says)
    const report = says != null && REPORT.test(says)
    const rogerReport = says != null && ROGER_REPORT.test(says)
    const rogers = says === "RRR" || says === "RR73" || says === "73"
    switch (this.due) {
      case "cq":
        // Called: with a grid or nothing as WSJT-X's first answer is, or
        // straight with a report.
        if (!grid && !report && says != null) return false
        this.theirCall = from
        if (grid) this.theirGridSaid = says
        this.sent = ftxReportOf(snrDb)
        if (report) {
          this.received = says
          this.due = "rogerReport"
        } else {
          this.due = "report"
        }
        return true
      case "grid":
        if (report || rogerReport) {
          this.received = report ? says : says!.slice(1)
          this.due = report ? "rogerReport" : "rogers"
          return true
        }
        return false
      case "report":
        if (report || rogerReport) {
          this.received = report ? says : says!.slice(1)
          this.due = "rogers"
          return true
        }
        return false
      case "rogerReport":
        if (rogers) {
          this.completed = true
          this.due = "signoff"
          return true
        }
        return false
      default:
        return false
    }
  }

  /// The message for `sent` went out once. RR73 and 73 end the QSO, both
  /// reports across; any other message left unanswered `FTX_TRIES_MAX` times
  /// ends it given up. A message the QSO moved past while it was on the air
  /// counts for nothing: what is due now has not gone out yet.
  wentOut(sent: FtxStep): void {
    if (sent !== this.due) return
    if (this.due === "rogers" || this.due === "signoff") {
      this.completed = true
      this.due = null
    } else if (++this.triesMade >= FTX_TRIES_MAX) {
      this.unanswered = true
      this.due = null
    }
  }

  /// Ends the QSO where it is: the operator stopped it.
  stop(): void {
    this.due = null
  }
}
