// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Call-field shortcuts for spotting, ported from
// app-polo's MiscCommands.js:
//   SPOT / SPOTME / SPME / SELFSPOT  — self-spot, optional free-text comment
//   QRV / QRT / QSY / QRX            — self-spot; the Q-code itself becomes
//                                       the start of the comment (e.g.
//                                       "QRT ADIOS" spots with comment
//                                       "QRT ADIOS")
//   CALL:SPOT / CALL:QRV … [comment]  — spot the station typed before the
//                                       colon, HaLo's own
//   SPOTLAST / SPOTEM / SPOTTHEM / SPTHEM [comment] — spot the most recently logged
//                                       QSO, no reference in app-polo (new
//                                       behavior for app-halo)
//   Any of these takes a spot source first, a word stuck to a colon
//   ("SPOT discord: hey", "QRV pota: hunters first"), and goes to that
//   source alone — HaLo's own, no app-polo equivalent. Only parsed here:
//   the app names the sources the word reaches in the preview, and refuses
//   a word none answers to.
//   CLUSTER                          — opens the cluster console
//   RESPOT [minutes|OFF]             — auto-respotting, HaLo's own: the
//                                       Spotting control's "Re-spot every
//                                       N min", at the operator's interval
//                                       or a chosen one
// Neither command resolves *who* gets spotted or *how* — that's Dart's job
// (it owns the QSO list and the extension-hook fan-out); this just parses
// text into a `sendSpots` or `autoRespot` CommandAction. Parsing itself lives in
// spotCommandParsing.ts so it's unit-testable without the extension-runtime
// globals `defineExtension` depends on.

import { defineExtension } from "@ham2k/extension-sdk"
import type { CommandCatalogEntry, CommandInterpretation, HookContext, JSONValue } from "@ham2k/extension-sdk"
import { isClusterCommand, parseCallSpotCommand, parseSelfSpotCommand, parseLastSpotCommand, parseRespotCommand } from "./spotCommandParsing.ts"
import { tFor } from "./i18n.ts"

import manifest from "../manifest.json" with { type: "json" }

// Both hooks are operation-scoped: a self-spot advertises the operation and
// SPOTLAST spots its most recent QSO, so outside an operation's logging
// panel (e.g. the home screen's quick search) they answer with an `error`
// the UI presents rather than a silent non-match.
const SelfSpotCommand = {
  async interpret({ input, operation }: { input: string; operation?: Record<string, JSONValue> }, ctx: HookContext): Promise<CommandInterpretation | null> {
    const parsed = parseSelfSpotCommand(input)
    if (!parsed) return null
    const t = tFor(ctx)
    if (!operation) return { error: t("needsOperation") }
    const { comment, source } = parsed
    return {
      // The comment is free prose for other operators (same as the Spotting
      // control's own comment field), so the call field must not force it
      // to uppercase or treat space as advance-focus. mixedCase, not
      // expectsParams: a bare "SPOT" is already executable on Enter.
      mixedCase: true,
      describe: comment ? t("selfSpotWithComment", { comment }) : t("selfSpot"),
      confirm: comment ? t("selfSpottingComment", { comment }) : t("selfSpotting"),
      commands: [{ sendSpots: { comment: comment || undefined, target: "self", source } }],
    }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [
      {
        command: "SPOT",
        keywords: ["SPOTME", "SPME", "SELFSPOT", "QRV", "QRT", "QSY", "QRX", "CLUSTER", "SELF-SPOT"],
        params: "[source:] [comment]",
        describe: t("catalogSelfSpot"),
        category: t("catalogCategory"),
        needsOperation: true,
        // Types in rather than running: SPOT posts to the public cluster, and
        // it's offered as an empty-field sample to users who don't yet know
        // that — picking it must not publish in one click. Enter still runs
        // the bare form; the [comment] stays optional.
        expectsParams: true,
        suggest: true,
      },
    ]
  },
}

const LastSpotCommand = {
  async interpret({ input, operation }: { input: string; operation?: Record<string, JSONValue> }, ctx: HookContext): Promise<CommandInterpretation | null> {
    const parsed = parseLastSpotCommand(input)
    if (!parsed) return null
    const t = tFor(ctx)
    if (!operation) return { error: t("needsOperation") }
    const { comment, source } = parsed
    return {
      // Free prose for other operators, as SPOT's comment is: mixed case, and
      // space a character rather than advance-focus.
      mixedCase: true,
      describe: comment ? t("spotLastWithComment", { comment }) : t("spotLast"),
      confirm: comment ? t("spottingLastComment", { comment }) : t("spottingLast"),
      commands: [{ sendSpots: { comment: comment || undefined, target: "last", source } }],
    }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [
      {
        command: "SPOTLAST",
        keywords: ["SPOTEM", "SPOTTHEM", "SPTHEM", "CLUSTER"],
        params: "[source:] [comment]",
        describe: t("catalogSpotLast"),
        category: t("catalogCategory"),
        needsOperation: true,
      },
    ]
  },
}

// `KI2D:SPOT [source:] [comment]`: spots the station being typed, as the
// Spotting control's button spots a contact being edited — the entry as it
// stands, under the call before the colon. The app leaves the call in the
// field: spotted, the station is the one to work next.
const CallSpotCommand = {
  async interpret({ input, operation }: { input: string; operation?: Record<string, JSONValue> }, ctx: HookContext): Promise<CommandInterpretation | null> {
    const parsed = parseCallSpotCommand(input)
    if (!parsed) return null
    const t = tFor(ctx)
    if (!operation) return { error: t("needsOperation") }
    const { call, comment, source } = parsed
    return {
      // A comment is prose, as SPOT's is.
      mixedCase: true,
      describe: comment ? t("spotCallWithComment", { call, comment }) : t("spotCall", { call }),
      confirm: comment ? t("spottingCallComment", { call, comment }) : t("spottingCall", { call }),
      commands: [{ sendSpots: { comment: comment || undefined, target: "call", call, source } }],
    }
  },
  // No `catalog`: the palette types an entry's `command` into the field, and
  // no text names a station the operator has not typed.
}

const RespotCommand = {
  async interpret({ input, operation }: { input: string; operation?: Record<string, JSONValue> }, ctx: HookContext): Promise<CommandInterpretation | null> {
    const parsed = parseRespotCommand(input)
    if (!parsed) return null
    const t = tFor(ctx)
    if (!operation) return { error: t("needsOperation") }
    // mixedCase, like SEED: bare RESPOT runs on Enter, yet Space must stay a
    // literal character so "RESPOT 5" can still be typed.
    if ("invalid" in parsed) return { mixedCase: true, error: t("respotUsage") }
    if ("off" in parsed) {
      return { mixedCase: true, describe: t("respotOff"), confirm: t("respotStopped"), commands: [{ autoRespot: { off: true } }] }
    }
    const { minutes } = parsed
    if (minutes === undefined) {
      return { mixedCase: true, describe: t("respotDefault"), confirm: t("respotting"), commands: [{ autoRespot: {} }] }
    }
    return {
      mixedCase: true,
      describe: t("respotEvery", { minutes }),
      confirm: t("respottingEvery", { minutes }),
      commands: [{ autoRespot: { minutes } }],
    }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [
      {
        command: "RESPOT",
        keywords: ["REPEAT", "AUTOMATIC", "CLUSTER", "SELF-SPOT"],
        params: "[minutes|OFF]",
        describe: t("catalogRespot"),
        category: t("catalogCategory"),
        needsOperation: true,
        // Types in rather than running, for SPOT's reason: it can post to the
        // public cluster.
        expectsParams: true,
      },
    ]
  },
}

// Opens the app's cluster console, operation or not: what the node sends and
// a place to type to it are the same with nothing open.
const ClusterCommand = {
  async interpret({ input }: { input: string }, ctx: HookContext): Promise<CommandInterpretation | null> {
    if (!isClusterCommand(input)) return null
    return { describe: tFor(ctx)("openCluster"), commands: [{ navigate: { to: "cluster" } }] }
  },

  async catalog(ctx: HookContext): Promise<CommandCatalogEntry[]> {
    const t = tFor(ctx)
    return [{ command: "CLUSTER", keywords: ["CONSOLE", "TELNET", "DX CLUSTER"], describe: t("catalogCluster"), category: t("catalogCategory") }]
  },
}

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("command", { key: "spot-commands-self", hook: SelfSpotCommand, priority: 100, kiosk: true })
    registerHook("command", { key: "spot-commands-last", hook: LastSpotCommand, priority: 100, kiosk: true })
    registerHook("command", { key: "spot-commands-call", hook: CallSpotCommand, priority: 100, kiosk: true })
    registerHook("command", { key: "spot-commands-respot", hook: RespotCommand, priority: 100, kiosk: true })
    registerHook("command", { key: "spot-commands-cluster", hook: ClusterCommand, priority: 100 })
  },
})
