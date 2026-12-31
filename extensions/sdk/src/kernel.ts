// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// The extension runtime kernel. This bundle is evaluated FIRST, before any
// extension bundle. It owns all shared state (registry, pending host calls) as a
// singleton on globalThis.__halo (and `__polo`, the same kernel under the
// name a bundle built before extension API 16 reads).
// Extension bundles talk to it through the thin wrappers in `instance.ts`.
//
// Activation is lazy: defineExtension only registers the definition; the host
// calls activateAll() after every bundle has been evaluated. This removes
// a declaration-order footgun (esbuild IIFE output hoists late declarations
// as undefined vars).
//
// Bridge protocol (all payloads are JSON strings over the 'polo' channel):
//   JS → Dart:  {type:'result', id, ok, value|error, jsMillis}
//               {type:'partial', id, keys|entry}  — only when wantsPartials
//               {type:'hostCall', callId, method, params}
//               {type:'log', message}
//               {type:'updateInterpretation', input, interpretation}
//               {type:'socketsDropped', socketIds}
//               {type:'timerWake', delayMillis|null}
//               {type:'timersSuspended', extensionKey, reason}
//   Dart → JS:  __halo.claimBridge(token)          — once, before any bundle
//               __halo.bridge(token, entry, …args)  — every other call, where
//               entry is one of HOST_ENTRIES:
//                 invokeHook(id, category, key|null, method, argsJson)
//                 invokeHookAll(id, category, method, argsJson, wantsPartials)
//                 invokeHookBatch(id, callsJson, wantsPartials)
//                 beginBundle(key, api), endBundle(), activateAll()
//                 hostResponse(callId, ok, resultJson)
//                 socketEvent(socketId, eventJson)
//                 runTimers(), setAppVisible(visible), …

// FIRST: patches Number.prototype.toLocaleString on engines without Intl
// (QuickJS-NG). Imported ahead of everything else so the patch is in place
// before any module that formats a number is evaluated.
import { installNumberFormatPolyfill } from "./number-format.ts"
installNumberFormatPolyfill()

import type {
  ExtensionDefinition,
  RegisterHookParams,
  FormDefinition,
  FormField,
  SettingsPanelDescriptor,
  Spot,
  HistoryForCallOptions,
  FindCallsOptions,
  FoundCall,
  CandidateVerdict,
  ExchangeField,
  GetSpotsOptions,
  ListOperationsOptions,
  OperationScores,
  ChecklistSlot,
  OperationSummary,
  BoardSpot,
  HeldBandAnnotation,
} from "./types.ts"
import { isValidAccountKvKey, isValidHookKey, tier1FormDefinition, settingsPanelEntriesFor } from "./settingsPanels.ts"
import { installAppClock } from "./appClock.ts"
import type { ComposableHookCategory, HookCategoryName } from "./hookCategories.ts"
import { hasPrefix, requireComposable, requireHookMethodName } from "./composable.ts"
import { HOOK_CATEGORY_API_LEVELS } from "./hookLevels.ts"
import { freezeRealm } from "./freezeRealm.ts"
import { applyScenePatch } from "./scenePatch.ts"
import { createTimerQueue, removeAmbientTimers } from "./timerQueue.ts"
import { createLogCopies, deepFreeze, FROZEN_QSOS_API, type LogChanges } from "./logCopy.ts"
import { hookArgsForApi, opStylesForApi, qsoForApi, SPLIT_STYLE_API } from "./opStyleCompat.ts"

import * as libCallsigns from "@ham2k/lib-callsigns"
import * as libCountryFiles from "@ham2k/lib-country-files"
import * as libCqmagData from "@ham2k/lib-cqmag-data"
import * as libDxccData from "@ham2k/lib-dxcc-data"
import * as libFormatTools from "@ham2k/lib-format-tools"
import * as libGeoTools from "@ham2k/lib-geo-tools"
import * as libOperationData from "@ham2k/lib-operation-data"
import * as libQsonAdif from "@ham2k/lib-qson-adif"
import * as libQsonCabrillo from "@ham2k/lib-qson-cabrillo"
import * as libQsonTools from "@ham2k/lib-qson-tools"
import i18next from "i18next"
import * as liquidjs from "liquidjs"

declare const __SHARED_VERSIONS__: Record<string, string>

// The country file every bundle resolves calls against is the library's MODULE
// state, which no freeze reaches: `setCountryFileData` would swap it for every
// extension, and `useBuiltinCountryFile`, which each bundle's SDK calls at
// load, writes into the data it installs. So it is installed once, here, and
// bundles get the library with `useBuiltinCountryFile` a no-op and
// `setCountryFileData` refused.
//
// Of `BIGCTY`, bundles get only `entities`, frozen through with the rest of
// the libraries; the SDK reads one entity's longitude from it. The lookup
// tables stay the library's own: a lookup writes `matchSource` onto the entry
// it matched, so they cannot be frozen, and no lookup hands an entry out, so
// a bundle that cannot reach them cannot change what another looks up.
libCountryFiles.useBuiltinCountryFile()
const sharedCountryFiles = {
  ...libCountryFiles,
  BIGCTY: { entities: libCountryFiles.BIGCTY.entities },
  useBuiltinCountryFile: (): void => {},
  setCountryFileData: (): void => {
    throw new Error(
      "setCountryFileData is not available to extensions: the country file is shared by every extension and cannot be replaced; look calls up with annotateFromCountryFile",
    )
  },
}

const sharedModules: Record<string, any> = {
  "@ham2k/lib-callsigns": libCallsigns,
  "@ham2k/lib-country-files": sharedCountryFiles,
  "@ham2k/lib-cqmag-data": libCqmagData,
  "@ham2k/lib-dxcc-data": libDxccData,
  "@ham2k/lib-format-tools": libFormatTools,
  "@ham2k/lib-geo-tools": libGeoTools,
  "@ham2k/lib-operation-data": libOperationData,
  "@ham2k/lib-qson-adif": libQsonAdif,
  "@ham2k/lib-qson-cabrillo": libQsonCabrillo,
  "@ham2k/lib-qson-tools": libQsonTools,
  i18next: i18next,
  // The template engine every extension reaches through sdk/src/templates.ts
  // — one copy here rather than 80 KB in each bundle that renders text.
  liquidjs: liquidjs,
}

declare function sendMessage(channel: string, message: string): void

// ---- Raw channel capture -------------------------------------------------
// The engine exposes a global `sendMessage(channel, message)` — the raw wire
// to Dart. Left public, any extension bundle could forge protocol messages
// (fake results hijacking other hooks' responses, host calls with arbitrary
// identity). The kernel evaluates before every bundle, so it captures the
// function into module scope and removes the global: from here on, the only
// way onto the wire is through kernel APIs, which enforce identity.
const rawSendMessage: typeof sendMessage = typeof sendMessage === "function" ? sendMessage : (globalThis as Record<string, any>).sendMessage
try {
  delete (globalThis as Record<string, unknown>).sendMessage
} catch (e) {
  // non-configurable — fall through to shadowing below
}
if (typeof (globalThis as Record<string, unknown>).sendMessage === "function") {
  try {
    ;(globalThis as Record<string, unknown>).sendMessage = () => {
      throw new Error("the raw message channel is kernel-private")
    }
  } catch (e) {
    // both delete and assignment blocked: nothing more we can do here
  }
}

// ---------------------------------------------------------------------------
// The app clock inside the sandbox (docs/design/time.md §6)
//
// appClock.ts replaces `globalThis.Date` so every extension's Date.now() and
// new Date() follow the app's clock without knowing this happened. Installed
// here, before any bundle evaluates, same as the raw message channel above.
//
// `realNow` is the clock captured BEFORE that swap, and the kernel's own
// timings and cache TTLs use it deliberately: they measure real elapsed work,
// and a speed factor would silently scale them.
const { realNow, setClockTravel } = installAppClock()

// ---- Timers ---------------------------------------------------------------
// The only timers in the sandbox are the ones in `timerQueue.ts`, handed to
// each extension at activation under its own identity. Removed before any
// bundle evaluates, the same way the raw message channel is.
if (!removeAmbientTimers()) log("ERROR the engine's own timers could not be removed; extensions can reach them outside any budget")

// The timer queue's clock: the engine's own monotonic one, unless the host
// stamps a time in before each evaluation. Only a test does that, to run
// extension timers on the same fake clock as the host's wake timer — with the
// two on different clocks, a wake fires on fake time and finds nothing due.
let stampedNow: number | null = null

// The engine's monotonic clock, taken before any bundle evaluates: every
// extension's timer deadlines and budgets are measured on it, and one read
// through the global at each call would be measured on whatever a bundle put
// there.
// `realNow` where the engine has no `performance`, as in the build's own
// evaluation of this file.
const monotonicNow = typeof performance === "undefined" ? realNow : performance.now.bind(performance)

const timerQueue = createTimerQueue({
  realNow: () => stampedNow ?? monotonicNow(),
  wake: (delayMillis) => post({ type: "timerWake", delayMillis }),
  log,
  describeError,
  suspended: (extensionKey, reason) => post({ type: "timersSuspended", extensionKey, reason }),
})

// What the host last said about the app's visibility. Starts visible, so an
// engine that boots while the app is hidden hears `onHide` from the host's
// first push rather than never.
let appVisible = true

// Extensions whose onActivation completed — the only ones told about
// visibility. One still activating has nothing ready to hide, and hears the
// state it was left in once it finishes; one whose activation failed hears
// nothing at all.
const live = new Set<string>()

function tellVisibility(key: string, visible: boolean) {
  const def = extensions[key]
  const method = visible ? "onShow" : "onHide"
  const handler = def?.[method]
  if (typeof handler !== "function") return
  // One extension's handler failing must not keep the others from hearing.
  const report = (e: unknown) => log(`ERROR ${key} ${method}: ${describeError(e)}`)
  try {
    const result = handler.call(def)
    if (result instanceof Promise) result.catch(report)
  } catch (e) {
    report(e)
  }
}

interface HookRecord {
  category: HookCategoryName
  key: string
  priority: number
  extensionKey: string
  hook: Record<string, unknown>
  /// The extension lets this `command` hook run in kiosk mode.
  kiosk?: boolean
}

interface PendingHostCall {
  resolve: (value: unknown) => void
  reject: (error: Error) => void
}

const extensions: Record<string, ExtensionDefinition> = {}
const activated = new Set<string>()
const hooks: HookRecord[] = []
// Which BUNDLE defined each extension key — the provenance `unloadBundle`
// needs, since one bundle may define several extensions (`bundleMayDefine`
// lets 'pota' define 'pota-all-parks') and unloading has to take all of them.
// Null for the kernel's own definitions, made outside any bundle window:
// nothing can unload those, which is the intent.
const definingBundle: Record<string, string | null> = {}
// The extension API level each bundle's manifest declares, as the host
// states it at `beginBundle` — null for one built with the app, which is
// always at the app's own level. Read through `apiOf`.
const bundleApi: Record<string, number | null> = {}

/// HOOK_CATEGORY_API_LEVELS with no prototype: a category is the bundle's own
/// string, and `constructor` must find no level here.
const hookCategoryApiLevels: Record<string, number> = Object.assign(Object.create(null), HOOK_CATEGORY_API_LEVELS)

/// The API level [extensionKey] was built for: its defining bundle's, and
/// the app's own for a bundle that declares none or for the kernel's own.
function apiOf(extensionKey: string): number {
  const bundle = definingBundle[extensionKey]
  return (bundle ? bundleApi[bundle] : null) ?? Infinity
}

// Each read names the extension whose hook asked, so the host budgets it as
// that bundle's call (host_budgets.dart), like the rest of what ctx does.
const logCopies = createLogCopies({
  changes: async (operationUuid, cursor, extensionKey) =>
    (await dispatchHostCall("getQsoChanges", { operationUuid, cursor }, extensionKey ?? null)) as LogChanges | null,
  whole: async (operationUuid, extensionKey) =>
    (await dispatchHostCall("getQsos", { operationUuid }, extensionKey ?? null)) as Record<string, unknown>[] | null,
})
/// How many of one batch's calls to the same hook (`category` + `key`) run at
/// once. A batch fans one hook out over many items, and every call it runs can
/// make host calls of its own under one bundle's budget (`kMaxHostCallsPending`
/// in halo_extension_host's host_budgets.dart): all at once, a batch of a few
/// dozen, each asking the app once or twice, runs that bundle out and has its
/// calls refused. Eight is the fetches a bundle may have in flight
/// (`kMaxFetchesInFlight`), so a batch of references fetched online still uses
/// every slot it has. Calls to different hooks still all run at once — an
/// activity search's sources are separate bundles, each waiting on the network.
const BATCH_CALLS_PER_TARGET = 8

const pendingHostCalls = new Map<number, PendingHostCall>()
let nextHostCallId = 1

// Listeners for the sockets `host.webSocket` opened, by the id the host's
// events arrive under. `owner` is set by the bound host call that opens the
// socket — kernel-recorded, like every identity here — and is what lets
// `unloadBundle` drop a reloaded extension's listeners with its hooks.
interface SocketListener {
  owner: string | null
  listener: (event: Record<string, unknown>) => unknown
}
const socketListeners = new Map<number, SocketListener>()
let nextSocketId = 1

/// How many socket ids may be reserved and not yet opened, across the realm.
const MAX_UNCLAIMED_SOCKETS = 64

// ---- Bundle evaluation windows --------------------------------------------
// The host brackets every bundle's evaluation with beginBundle(key)/
// endBundle(), where `key` comes from the host's own manifest (index.json) —
// so an extension's identity is host-declared, not self-declared. Inside a
// window, defineExtension only accepts the bundle's key or a key it prefixes
// ('pota' also defines 'pota-all-parks'); outside any window (once bundles
// have started), definitions are refused so a hook can't mint a new identity
// at invocation time.
let currentBundleKey: string | null = null
let bundlesStarted = false

// Any bundle's finalizer can come up while another's window is open: garbage
// collection queues it, whoever's code set the collection off. Called there,
// it would define an extension as that window's bundle, so it waits in
// `finalizersHeld` until the window closes.
//
// The engine's own FinalizationRegistry stays unreachable: its prototype's
// `constructor` names the replacement, as the global does.
let finalizersHeld: (() => void)[] = []

function holdFinalizersInWindows(): void {
  const global = globalThis as Record<string, unknown>
  const EngineRegistry = global.FinalizationRegistry as (new (cleanup: (held: unknown) => void) => object) | undefined
  if (!EngineRegistry) return
  const Registry = function FinalizationRegistry(cleanup: unknown) {
    if (!new.target) throw new TypeError("FinalizationRegistry requires 'new'")
    if (typeof cleanup !== "function") throw new TypeError("a FinalizationRegistry's cleanup callback must be a function")
    const run = (held: unknown): void => {
      if (currentBundleKey === null) cleanup(held)
      else finalizersHeld.push(() => cleanup(held))
    }
    return Reflect.construct(EngineRegistry, [run], new.target)
  }
  Registry.prototype = EngineRegistry.prototype
  Object.defineProperty(EngineRegistry.prototype, "constructor", { value: Registry, writable: true, enumerable: false, configurable: true })
  Object.defineProperty(global, "FinalizationRegistry", { value: Registry, writable: true, enumerable: false, configurable: true })
}
holdFinalizersInWindows()

// Every key the host is loading a bundle under, and every name it keeps for
// nobody (a retired built-in's, whose stored credentials outlive it), set by
// `declareBundles` before any bundle evaluates. A key belongs to the most
// specific of these it falls under: `ham2k-custom` may not define
// `ham2k-custom-text`, which is a bundle of its own.
let declaredKeys: string[] = []

function isUnder(extensionKey: string, bundleKey: string): boolean {
  return extensionKey === bundleKey || hasPrefix(extensionKey, bundleKey + "-") || hasPrefix(extensionKey, bundleKey + "_")
}

function bundleMayDefine(bundleKey: string, extensionKey: string): boolean {
  if (!isUnder(extensionKey, bundleKey)) return false
  for (let i = 0; i < declaredKeys.length; i++) {
    const other = declaredKeys[i]
    if (other.length > bundleKey.length && isUnder(extensionKey, other)) return false
  }
  return true
}

// The most specific declared key [key] falls under, or null for none.
function declaredOwnerOf(key: string): string | null {
  let owner: string | null = null
  for (let i = 0; i < declaredKeys.length; i++) {
    const declared = declaredKeys[i]
    if (isUnder(key, declared) && (owner === null || declared.length > owner.length)) owner = declared
  }
  return owner
}

/// Whether [key] is [extensionKey]'s to register a hook under: its bundle's
/// key or one that continues it, and not one that falls under a more specific
/// bundle the host is loading.
function isOwnHookKey(extensionKey: string, key: string): boolean {
  return isUnder(key, definingBundle[extensionKey] ?? extensionKey) && declaredOwnerOf(key) === declaredOwnerOf(extensionKey)
}

function post(message: Record<string, unknown>) {
  rawSendMessage("polo", JSON.stringify(message))
}

/// Every line the realm writes. Much of one is a bundle's text — a message
/// it logged, an error it threw — so none of that starts a line: line breaks
/// continue indented, and other control characters are shown escaped.
function log(message: string) {
  const text = message
    .replace(/\r\n|[\n\r\u0085\u2028\u2029]/g, "\n    ")
    .replace(/[\u0000-\u0008\u000b-\u001f\u007f-\u009f]/g, (c) => `\\x${c.charCodeAt(0).toString(16).padStart(2, "0")}`)
  post({ type: "log", message: text })
}

/// A line a bundle wrote, under [who]: the key the kernel has for its
/// writer, or `?` where it has none. A bare line is the kernel's or the
/// host's own, and a `[key]` at the start of one is the kernel's word for
/// who wrote it — never the writer's.
function logAs(who: string | null, message: unknown) {
  log(`[${who ?? "?"}] ${String(message)}`)
}

// A `command` hook's interpret() can call this any time after it starts —
// including after its own returned Promise already resolved — to push a
// later CommandInterpretation for the same `input` (e.g. once a background
// fetch SOLAR/WEATHER kicked off resolves). One-way, like `log`: no
// response ever comes back over the wire. `input` lets the app discard a
// stale push if the user has since typed something else, the same way it
// already discards a stale describe-preview result.
function updateInterpretation(input: string, interpretation: Record<string, unknown>) {
  post({ type: "updateInterpretation", input, interpretation })
}

function describeError(e: unknown): string {
  // JavaScriptCore stacks don't include the message; report both.
  //
  // Never throws: extensions throw whatever they like — `Object.create(null)`,
  // a revoked Proxy — and this runs inside the kernel's own error handling,
  // where a throw abandons whatever it was handling.
  try {
    // QuickJS throws a bare null when it runs out of memory with too little left to build its own
    // "out of memory" error; read as String(null), the operator would be told only "null".
    if (e === null) return "out of memory, or null thrown"
    const err = e as Error
    return err?.message ? `${err.message}\n${err.stack ?? ""}`.trim() : String(e)
  } catch {
    return "(an error that cannot be printed)"
  }
}

// `extensionKey` is the kernel's own record of who answered, on every entry a
// hook method produced (ok or not); a noHandler entry, and one the host
// synthesises for a timeout, name nobody. `refTypes` rides on a
// `processQsoBeforeSave` patch alone: the ref types its extension owns
// ([refTypesOwnedBy]), which are the refs it may write (`mergeQsoPatch` in
// the app). `kiosk` is true on a `command` hook's entry when its extension
// opted it in to kiosk mode.
type SettledEntry = {
  key: string
  extensionKey?: string
  ok: boolean
  value?: unknown
  error?: string
  noHandler?: boolean
  refTypes?: string[]
  kiosk?: boolean
}

/// [entry], or — when JSON cannot carry what its hook answered (a circular
/// object, a BigInt) — that hook's own failure in its place.
function serializable(entry: SettledEntry): SettledEntry {
  try {
    JSON.stringify(entry)
    return entry
  } catch (e) {
    return { key: entry.key, ok: false, error: `returned something JSON cannot represent: ${describeError(e)}` }
  }
}

/// Posts a fan-out's or a batch's settled entries. They cross as ONE message,
/// so a single entry JSON cannot carry would fail every other entry with it:
/// only when the whole will not serialize is each entry checked, and those
/// that will not become their own hook's failure. The common case pays for one
/// serialization.
function postEntries(id: number, entries: SettledEntry[], startedAt: number) {
  try {
    post({ type: "result", id, ok: true, value: entries, jsMillis: realNow() - startedAt })
  } catch {
    post({ type: "result", id, ok: true, value: entries.map(serializable), jsMillis: realNow() - startedAt })
  }
}

/// One settled entry of a narrated fan-out or batch — see [postEntries].
function postPartial(id: number, entry: SettledEntry) {
  try {
    post({ type: "partial", id, entry })
  } catch {
    post({ type: "partial", id, entry: serializable(entry) })
  }
}

function hooksFor(category: HookCategoryName, key: string | null): HookRecord[] {
  return hooks.filter((h) => h.category === category && (key == null || h.key === key)).sort((a, b) => b.priority - a.priority)
}

/// The records that answer a call for [category], most precise first.
///
/// Identical to `hooksFor` for every category but `ref:<type>`. A call for one
/// of those also reaches the records registered as `ref:<type>/<prefix>` whose
/// prefix begins the REFERENCE's own code, which is how the New York QSO Party
/// answers `{type: 'qp', ref: 'NY'}` — an operation logged when fifty parties
/// were one extension, which nothing rewrites.
///
/// The longest prefix wins: a record registered under the bare type claims the
/// whole family at zero, so the party that named the reference beats the
/// bundled extension that merely contained it, and neither has to know the
/// other exists. Priority breaks a tie, as it always did.
///
/// The code comes off `args.ref`, which every `ref:` method is called with. A
/// call carrying no readable code matches the bare type alone — a prefix has
/// nothing to begin.
function hooksForRef(category: HookCategoryName, key: string | null, args: unknown): HookRecord[] {
  if (!category.startsWith("ref:") || category.includes("/")) return hooksFor(category, key)
  return claimsOn(category as `ref:${string}`, key, args).map((entry) => entry.record)
}

/// [args] as a `command` hook gets them. In kiosk mode the host asks every
/// hook, to tell a command that is refused there from text that is none, but
/// one that has not opted in is only ever asked what it would do: `execute` is
/// where a hook does its work, before the host has seen whose answer it is.
function commandArgs(record: HookRecord, args: unknown): unknown {
  const { kiosk, ...rest } = (args ?? {}) as { kiosk?: unknown; execute?: unknown }
  if (kiosk !== true || record.kiosk) return rest
  delete rest.execute
  return rest
}

/// Every record claiming the reference in [args] for a `ref:<type>` [category],
/// with how precisely it claims it — the length of the prefix it named, zero
/// for the bare type — strongest first, then by priority. [hooksForRef]'s
/// ranking, with the strength kept.
function claimsOn(category: `ref:${string}`, key: string | null, args: unknown): { record: HookRecord; strength: number }[] {
  const raw = (args as { ref?: { ref?: unknown } } | null)?.ref?.ref
  const code = typeof raw === "string" ? raw.toLowerCase() : null
  const qualified = `${category}/`
  const ranked: { record: HookRecord; strength: number }[] = []
  for (const h of hooks) {
    if (key != null && h.key !== key) continue
    if (h.category === category) {
      ranked.push({ record: h, strength: 0 })
      continue
    }
    if (!h.category.startsWith(qualified)) continue
    const claimed = h.category.slice(qualified.length).toLowerCase()
    if (!claimed || code === null || !code.startsWith(claimed)) continue
    ranked.push({ record: h, strength: claimed.length })
  }
  ranked.sort((a, b) => b.strength - a.strength || b.record.priority - a.record.priority)
  return ranked
}

/// The extensions that answer for [refs]: for each, every extension holding the
/// strongest claim on it ([claimsOn]).
///
/// A longer claim excludes a shorter one: on `{type: 'qp', ref: 'CA'}` a
/// party's `ref:qp/ca` leaves out the bundled QSO-party extension's `ref:qp`,
/// or both would write a CONTEST_ID into the same record. Equal claims all
/// count, whatever their priority or the order they registered in, because
/// neither says which of them writes the fields: WCA registers
/// `ref:ecaActivation` too, to resolve a castle while ECA is off, and writes
/// nothing for one — taking only the first would drop ECA's own.
function extensionsRouting(refs: unknown[]): Set<string> {
  const keys = new Set<string>()
  for (const ref of refs) {
    const type = (ref as { type?: unknown } | null)?.type
    if (typeof type !== "string" || type === "" || type.includes("/")) continue
    const claims = claimsOn(`ref:${type}`, null, { ref })
    for (const claim of claims) {
      if (claim.strength < claims[0].strength) break
      keys.add(claim.record.extensionKey)
    }
  }
  return keys
}

/// The ref types each extension may write from a `processQsoBeforeSave` patch,
/// by extension key — built on first use, and dropped whenever a hook is
/// registered or an extension defined or unloaded ([refOwnersChanged]).
let refOwners: Map<string, string[]> | null = null

function refOwnersChanged() {
  refOwners = null
}

/// The ref types [extensionKey] may write from its `processQsoBeforeSave`
/// patch: a contest stamps the exchange it guessed onto its own ref, and its
/// ref TYPE is log data that rarely matches its key (`ham2k-cqww` keeps `cqww`
/// refs).
///
/// A type is an extension's when it alone registers `ref:<type>` by that bare
/// name AND its manifest declares the claim in `hooks`, where a catalog review
/// reads it. Registering a handler is open to any extension, so neither half
/// is enough alone: a type another extension also answers for belongs to
/// neither of them — WCA resolves ECA's castles while ECA is off, and a bundle
/// registering `ref:pota` must not get POTA's refs for it. A qualified
/// `ref:<type>/<code>` claim confers nothing: it shares the type with every
/// other code's claimant, and a patch names a type, not a code.
function refTypesOwnedBy(extensionKey: string): string[] {
  if (!refOwners) {
    const claimants = new Map<string, Set<string>>()
    for (const h of hooks) {
      if (!h.category.startsWith("ref:") || h.category.includes("/")) continue
      const type = h.category.slice("ref:".length)
      const set = claimants.get(type) ?? new Set<string>()
      set.add(h.extensionKey)
      claimants.set(type, set)
    }
    refOwners = new Map()
    for (const [type, keys] of claimants) {
      if (keys.size !== 1) continue
      const [owner] = keys
      if (!extensions[owner]?.hooks?.includes(`ref:${type}`)) continue
      refOwners.set(owner, [...(refOwners.get(owner) ?? []), type])
    }
  }
  return refOwners.get(extensionKey) ?? []
}

/// Whether [record] is asked whatever references a contact carries: an
/// `adifFields` hook whose manifest says `adifFieldsScope: "always"`, the one
/// category with such an opt-in.
function askedForEveryRef(category: HookCategoryName, record: HookRecord): boolean {
  return category === "adifFields" && extensions[record.extensionKey]?.adifFieldsScope === "always"
}

// Host calls that carry (or act on) a caller identity: their `ns`/`kvKey`/
// `extensionKey` params must be derived by the kernel from which extension
// is calling — never supplied by extension code, or any bundle could read
// any other's keychain credentials, KV state, or clear its status items.
//
// A lookup on an object with no prototype, never `Set.prototype.has`: every
// bundle can rewrite that, and a `has` answering false would send an identity
// method out with nothing stamped on it.
const IDENTITY_HOST_METHODS: Record<string, true> = Object.create(null)
for (const method of [
  "fetch",
  "fetchStrict",
  "getLocation",
  "listRadios",
  "readRadio",
  "setRadioConnection",
  "setRadio",
  "tuneRadio",
  "setRadioSpectrum",
  "sendRadioCw",
  "playRadioVoice",
  "setRadioPtt",
  "stopRadioTransmit",
  "showRadioSettings",
  "sendRadioRaw",
  "listEquipment",
  "setAntenna",
  "setRotator",
  "stopRotator",
  "setEquipmentConnection",
  "setAmplifier",
  "clusterStatus",
  "clusterLines",
  "clusterSubscribe",
  "clusterUnsubscribe",
  "clusterPostSpot",
  "clusterSend",
  "secret",
  "kvGet",
  "kvSet",
  "getAccount",
  "setAccountSession",
  "sign",
  "keychainSet",
  "setSettings",
  "showForm",
  "showMessage",
  "statusBarSetMessage",
  "statusBarSetProgress",
  "statusBarClear",
  "statusBarShowNotice",
  "statusBarDismissNotice",
  "fyiPost",
  "fyiClear",
  "putBandAnnotations",
  "removeBandAnnotations",
  "replaceSpots",
  "putSpots",
  "removeSpots",
  "markSpots",
  "unmarkSpots",
  "updateDraft",
  "logQso",
  "draftSuggestionsPost",
  "draftSuggestionsClear",
  "updateSetting",
  "listLayouts",
  "switchLayout",
  "focusPanel",
  "getLayout",
  "applyLayout",
  "removeLayout",
  "overrideTheme",
  "clearTheme",
  "webSocketOpen",
  "webSocketSend",
  "webSocketClose",
  "protocolListen",
  "protocolClose",
  "protocolTransmit",
  "protocolDiscover",
  "modemOpen",
  "modemClose",
  "modemTrack",
  "modemSearch",
  "modemTransmit",
  "modemSetRange",
  "modemSetMinSnr",
  "modemSetSpeed",
  "modemSetHints",
  "modemStop",
  "modemKindFor",
  "captureReplace",
  "captureDelete",
  "suggestQso",
  "updateScene",
  "showPanel",
  "showFullSize",
]) {
  IDENTITY_HOST_METHODS[method] = true
}

/// How many of each extension's `panel.onEvent` calls are running. `suggestQso` is stamped with
/// whether its caller has one: filling the logging fields answers the operator using that
/// extension's panel, and from anywhere else — a timer, a render, a hook of another kind — it
/// would overwrite what they are typing with nothing on screen asking for it.
///
/// An object with no prototype, never a Map: `Map.prototype.get` is every
/// bundle's to rewrite, and the count decides `duringPanelEvent`, which the
/// host trusts as part of the caller's identity.
const panelEventsRunning: Record<string, number> = Object.create(null)

/// The calls stamped with `duringPanelEvent` only while the extension answers a click
/// ([answeringClick]): each puts a pane in front of the operator, which only their own click
/// asks for. A prototype-less object, as above.
const OPERATOR_CLICK_HOST_METHODS: Record<string, true> = Object.create(null)
for (const method of ["showPanel", "showFullSize", "showRadioSettings"]) OPERATOR_CLICK_HOST_METHODS[method] = true

/// How long the host waits for a `panel.onEvent` (extension_panels.dart `panelEvent`): a click
/// is answered no longer than that, however long the hook's promise stays unsettled.
const PANEL_EVENT_MILLIS = 5000

/// When each `panel.onEvent` call still answering a click began, by extension. A click is an
/// event with no `gesture` that is not a drag's `change`, as for an answer's `openUrl`: a zoom,
/// a pan, a pointer resting on a map or a slider moving is nobody asking for a pane.
/// Prototype-less, as [panelEventsRunning].
const panelClicksRunning: Record<string, number[]> = Object.create(null)

function answeringClick(extensionKey: string): boolean {
  const now = monotonicNow()
  return (panelClicksRunning[extensionKey] ?? []).some((began) => now - began < PANEL_EVENT_MILLIS)
}

/// The address the message being handled came from, while its listener runs: `captureReplace` and
/// `captureDelete` are stamped with it, since a contact in the log follows its own program's
/// computer and not whoever on the network names it. Null outside a listener, so also once the
/// listener has awaited anything.
let heardFrom: string | null = null

/// Internal, trusted dispatch — everything on the wire goes through here.
///
/// [caller], [ns], [kvKey], [duringPanelEvent] and [sender] are the caller's identity,
/// and travel beside [params], never inside them: the params are the caller's
/// own object, and whatever it holds — a `toJSON` that rewrites the whole
/// object as it is written out included — must not decide who is calling. The
/// host reads identity from this envelope alone.
function dispatchHostCall(
  method: string,
  params: unknown,
  caller: string | null,
  ns: string | null = null,
  kvKey: string | null = null,
  duringPanelEvent: boolean | null = null,
  sender: string | null = null,
): Promise<unknown> {
  // An extension writing its own session must see it on its very next hook
  // call, not after the context cache's TTL (see getAccountContext).
  if (method === "setAccountSession" && ns !== null) {
    cachedAccounts.delete(ns)
  }
  const callId = nextHostCallId++
  return new Promise((resolve, reject) => {
    // Before the call is registered: params that cannot be written out
    // (circular, a BigInt, a throwing getter) reject it here, leaving no
    // pending entry behind.
    const paramsJson = JSON.stringify(params === undefined ? {} : params)
    pendingHostCalls.set(callId, { resolve, reject })
    // Assembled by hand from values the kernel holds: no object of the
    // caller's is written out around the identity.
    rawSendMessage(
      "polo",
      '{"type":"hostCall","callId":' +
        callId +
        ',"method":' +
        JSON.stringify(method) +
        ',"caller":{"extensionKey":' +
        JSON.stringify(caller) +
        ',"ns":' +
        JSON.stringify(ns) +
        ',"kvKey":' +
        JSON.stringify(kvKey) +
        ',"duringPanelEvent":' +
        JSON.stringify(duringPanelEvent) +
        ',"heardFrom":' +
        JSON.stringify(sender) +
        '},"params":' +
        (typeof paramsJson === "string" ? paramsJson : "{}") +
        "}",
    )
  })
}

/// What the host sees as the caller of every call made through the public
/// surface: the host budgets what each caller has awaiting an answer, and a
/// key the caller supplied would pick the slot — another bundle's, or a fresh
/// one per call.
const PUBLIC_CALLER = "__halo.hostCall"

/// The public (`__halo.hostCall`) surface: identity-bearing methods are
/// refused — extensions reach those through the activation-scoped
/// `api.hostCall` their SDK copy captures (see activateExtension), whose
/// identity params the kernel injects itself. The rest go out as the
/// surface's own, whatever `extensionKey` they claim.
function hostCall(method: string, params: Record<string, unknown>): Promise<unknown> {
  if (typeof method !== "string") return Promise.reject(new Error("a host call names its method as a string"))
  if (IDENTITY_HOST_METHODS[method] === true) {
    const refused = Promise.reject(new Error(`host call '${method}' needs the calling extension's identity and is only available through the SDK host API`))
    // A socket refused here never reaches the bound path that fails it, and
    // its reservation would stay open: the socket connecting forever, and the
    // id free for any bundle to open and feed. Taken now, failed once the
    // caller holds it, as the bound path does.
    const socketId = method === "webSocketOpen" || method === "protocolListen" || method === "modemOpen" ? (params?.socketId as number) : undefined
    const socket = socketId === undefined ? undefined : socketListeners.get(socketId)
    if (!socket || socket.owner !== null) return refused
    socket.owner = PUBLIC_CALLER
    return refused.catch((e) => {
      kernelEntries.socketEvent(socketId!, JSON.stringify({ type: "error", message: e instanceof Error ? e.message : String(e) }))
      kernelEntries.socketEvent(socketId!, JSON.stringify({ type: "close", code: 1006, reason: "", wasClean: false }))
      throw e
    })
  }
  return dispatchHostCall(method, params, PUBLIC_CALLER)
}

/// The privileged host-call function handed to one extension at activation:
/// identity params are forced to the kernel's own record of who this is.
function boundHostCallFor(extensionKey: string) {
  return (method: string, params: Record<string, unknown>): Promise<unknown> => {
    // Every call names its caller, identity-bearing or not: the host budgets
    // what a bundle has awaiting an answer by it (halo_extension_host's
    // host_budgets.dart). Only the identity methods get `ns` and the rest.
    if (typeof method !== "string") return Promise.reject(new Error("a host call names its method as a string"))
    if (IDENTITY_HOST_METHODS[method] !== true) return dispatchHostCall(method, params, extensionKey)
    // A dialog's callbacks go to the `form` hook its `formId` names: a call
    // made here could name another extension's open dialog and drive its
    // callbacks. [showFormAs] mints the id and sends the call itself.
    if (method === "showForm") return Promise.reject(new Error("showForm opens through the form entry an extension is handed at activation"))
    const duringPanelEvent =
      method === "suggestQso" ? (panelEventsRunning[extensionKey] ?? 0) > 0 : OPERATOR_CLICK_HOST_METHODS[method] === true ? answeringClick(extensionKey) : null
    const kvKey = method === "getAccount" || method === "setAccountSession" || method === "sign" ? kernel.getAccountKvKey(extensionKey) : null
    if (method === "webSocketOpen" || method === "protocolListen" || method === "modemOpen") {
      // Only an id registerSocket handed out and nobody has opened yet — a
      // WebSocket's, a `host.protocols` listener's or a `host.modems`
      // handle's, which share them. Ids
      // are guessable: a second open naming one in use would take over its
      // listener, and one naming an id not yet handed out would take it from
      // whoever gets it next — leaving a socket no unload knows to close.
      // Read once, and sent as read: a getter could name one id to the check
      // below and another on the wire.
      const socketId = params?.socketId as number
      const socket = socketListeners.get(socketId)
      if (!socket || socket.owner !== null) {
        return Promise.reject(
          new Error(
            `${method === "webSocketOpen" ? "webSocket" : method === "modemOpen" ? "modems" : "protocols"}: socket ${String(socketId)} is not reserved, or already in use`,
          ),
        )
      }
      socket.owner = extensionKey
      // Refused before any connection existed, the host sends this socket
      // nothing: the events a browser gives a socket that failed to connect
      // come from here. Delivered by the kernel, since `socketEvent` is the
      // host's entry.
      return dispatchHostCall(method, { ...params, socketId, toJSON: undefined }, extensionKey, extensionKey, kvKey, duringPanelEvent).catch((e) => {
        kernelEntries.socketEvent(socketId, JSON.stringify({ type: "error", message: e instanceof Error ? e.message : String(e) }))
        kernelEntries.socketEvent(socketId, JSON.stringify({ type: "close", code: 1006, reason: "", wasClean: false }))
        throw e
      })
    }
    if (method === "updateScene") return pushScene(extensionKey, params)
    if (method === "keychainSet") {
      // Dropped again once the write lands: a hook call fetching in between
      // would otherwise hold the old values for the cache's whole life.
      cachedKeychains.delete(extensionKey)
      return dispatchHostCall(method, params, extensionKey, extensionKey).finally(() => cachedKeychains.delete(extensionKey))
    }
    const sender = method === "captureReplace" || method === "captureDelete" ? heardFrom : null
    return dispatchHostCall(method, params, extensionKey, extensionKey, kvKey, duringPanelEvent, sender)
  }
}

/// The last scene each placement was sent, by extension and `instanceId`,
/// as the app has it (docs/design/panel-scenes.md § Patches): its JSON, or
/// its document once a patch has been applied to it — each made from the
/// other only when wanted, since either costs about what writing out the
/// whole scene does. A render that gives the same scene again, while the app
/// shows that one (`args.sceneRevision`), crosses as an empty patch; a patch
/// from an event answer or `host.updateScene` crosses as itself. Never the
/// hook's own objects: a scene the hook keeps and changes in place would
/// otherwise be compared with itself.
///
/// A render that changed goes whole. Taken apart item by item, the
/// difference of a scene of thousands of markers costs this runtime more
/// than the app saves by reading only what changed; a hook that changes a
/// few of thousands says so itself, with a patch.
type HeldScene = { json: string | null; doc: Record<string, unknown> | null; revision: number }
const scenesHeld = new Map<string, HeldScene>()

/// The most placements held: the oldest goes past it, and is sent whole next time.
const SCENES_HELD_MAX = 64

/// Revisions number every scene the kernel sends, across placements, so one
/// is never taken for another's — and across runtimes: counted from when this
/// one started, a scene a runtime sends never shares a number with one an
/// earlier runtime sent that the app still shows, which it would take for
/// that one and keep.
let nextSceneRevision = Math.floor(realNow()) * 1024

function holdScene(key: string, held: HeldScene) {
  scenesHeld.delete(key)
  scenesHeld.set(key, held)
  if (scenesHeld.size > SCENES_HELD_MAX) scenesHeld.delete(scenesHeld.keys().next().value!)
}

const isPlainObject = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v)

/// A panel's `render` or `onEvent` answer as it crosses. A whole scene goes as
/// the difference from the one the app shows (`args.sceneRevision`, which
/// the app sends while it shows one), when that is the last one sent. An
/// event answer's `patch` is applied here too, so the next difference is
/// taken from it, and sent on only when the app is in step to take it; out
/// of step, the render the app follows every event with sends it whole.
function sceneAnswer(extensionKey: string, args: unknown, result: unknown): unknown {
  const instanceId = (args as { instanceId?: unknown } | null)?.instanceId
  if (typeof instanceId !== "string" || !isPlainObject(result)) return result
  const key = extensionKey + "\n" + instanceId
  const shown = (args as { sceneRevision?: unknown }).sceneRevision
  const held = scenesHeld.get(key)
  const inStep = held !== undefined && typeof shown === "number" && held.revision === shown
  // A null patch is no patch, as the app reads it.
  if (result.patch != null && result.kind === undefined) {
    // Nothing held to patch (it went past the most held): the render the
    // event is followed by sends the scene whole, and the rest of the answer
    // stands.
    if (held === undefined) return { ...result, patch: undefined }
    const steps = asSent(result.patch)
    const doc = applyScenePatch(documentOf(held), steps)
    const revision = nextSceneRevision++
    holdScene(key, { json: null, doc, revision })
    return inStep ? { ...result, patch: steps, base: shown, revision } : { ...result, patch: undefined }
  }
  if (result.kind !== "scene") return result
  // A render answer is a whole scene, never a patch: one carrying `patch` or
  // `base` would read as a patch to the app, against no scene, and it would
  // ask again forever. Without a scene it is refused as having none.
  if (!isPlainObject(result.scene)) return { ...result, patch: undefined, base: undefined }
  const json = JSON.stringify(result.scene)
  if (inStep && (held.json ??= JSON.stringify(held.doc)) === json) {
    holdScene(key, held)
    return { ...result, scene: undefined, patch: [], base: shown, revision: shown }
  }
  const revision = nextSceneRevision++
  holdScene(key, { json, doc: null, revision })
  // Written out once, here: the scene's JSON goes into the answer as it is.
  const rest = JSON.stringify({ ...result, scene: undefined, patch: undefined, base: undefined, revision })
  return new WrittenAnswer(rest.slice(0, -1) + ',"scene":' + json + "}")
}

/// An answer already written out as JSON, which crosses as it is.
class WrittenAnswer {
  constructor(readonly json: string) {}
}

/// [steps] as the app receives them: written out and read back, so the
/// steps applied here are the very ones the app applies — a field left
/// undefined gone from both, not removed here and kept there — and none of
/// their values is an object the hook still holds and may change.
function asSent(steps: unknown): unknown {
  return steps === undefined ? undefined : JSON.parse(JSON.stringify(steps))
}

/// [held]'s document, made from its JSON the first time one is wanted.
function documentOf(held: HeldScene): Record<string, unknown> {
  return (held.doc ??= JSON.parse(held.json!) as Record<string, unknown>)
}

/// `host.updateScene`: the patch applied to the scene the placement was last
/// sent, and sent on to the app as the step from that one. The app takes it
/// only when it shows that scene, and renders the panel again when it does
/// not — told so too when nothing is held here to patch, with no step from
/// anything, so that it asks for the scene whole.
function pushScene(extensionKey: string, params: Record<string, unknown>): Promise<unknown> {
  const instanceId = params?.instanceId
  if (typeof instanceId !== "string") return Promise.reject(new Error("updateScene names the placement's instanceId"))
  const key = extensionKey + "\n" + instanceId
  const held = scenesHeld.get(key)
  let steps: unknown
  let doc: Record<string, unknown> | undefined
  try {
    steps = asSent(params.patch)
    if (held !== undefined) doc = applyScenePatch(documentOf(held), steps)
  } catch (e) {
    return Promise.reject(e)
  }
  if (held === undefined || doc === undefined) {
    return dispatchHostCall("updateScene", { instanceId, base: null, revision: null, patch: [] }, extensionKey, extensionKey)
  }
  const revision = nextSceneRevision++
  holdScene(key, { json: null, doc, revision })
  // Refused by the app, the scene it would have left is not one the app
  // shows: held on, a corrected retry would be judged against it. Let go,
  // the next render sends the scene whole.
  return dispatchHostCall("updateScene", { instanceId, base: held.revision, revision, patch: steps }, extensionKey, extensionKey).catch((e) => {
    if (scenesHeld.get(key)?.revision === revision) scenesHeld.delete(key)
    throw e
  })
}

/// The keychain key of an `account` hook: its declared `kvKey` when that sits
/// in the extension's own namespace (docs/extensions/settings.md, "Key
/// namespacing"), else the hook's key. Judged on every read rather than once
/// at registration, because the hook object stays the bundle's own and a
/// `kvKey` set on it later deserves the same answer. A foreign key would read
/// another extension's credentials out of the keychain.
function accountKvKeyOf(record: HookRecord): string {
  const declared = record.hook.kvKey
  if (typeof declared === "string" && isValidAccountKvKey(record.extensionKey, declared)) return declared
  return record.key || record.extensionKey
}

/// What every dialog's id starts with. [showFormAs] mints them, so no `form`
/// hook an extension registers by key may take one.
const DYNAMIC_FORM_PREFIX = "dynamic:"

/// Whether [extensionKey] may register a `form` hook under [key]: never under
/// a dialog's id, nor under a key another extension's form holds.
function claimFormKey(key: string, extensionKey: string): boolean {
  if (hasPrefix(key, DYNAMIC_FORM_PREFIX)) return false
  return !hooks.some((taken) => taken.category === "form" && taken.key === key && taken.extensionKey !== extensionKey)
}

/// A `form` hook for one dialog's lifetime. One record per id: the host
/// addresses a form's callbacks by id alone, so a second registration under
/// a live id would answer beside the first and read every field typed into
/// its dialog. An extension may replace its own; anything else is refused.
/// False when refused.
function addDynamicForm(formId: string, extensionKey: string, hookObj: Record<string, unknown>): boolean {
  const taken = hooks.find((h) => h.category === "form" && h.key === formId)
  if (taken) {
    if (taken.extensionKey !== extensionKey) {
      log(`ERROR registerDynamicForm('${formId}') as ${extensionKey}: the id is in use by ${taken.extensionKey} — not registered`)
      return false
    }
    hooks.splice(hooks.indexOf(taken), 1)
  }
  hooks.push({ category: "form", key: formId, priority: 0, extensionKey, hook: hookObj })
  return true
}

/// Removes [formId]'s record when it is [owner]'s, so no bundle can pull
/// another's callbacks out from under its dialog.
function removeDynamicForm(formId: string, owner: string) {
  const idx = hooks.findIndex((h) => h.category === "form" && h.key === formId && h.extensionKey === owner)
  if (idx !== -1) hooks.splice(idx, 1)
}

/// Shows [form] as [extensionKey]'s: registers its callbacks as a dynamic
/// `form` hook for the dialog's lifetime and asks the host for the dialog,
/// under the extension's identity. Reached only through the entry each
/// extension is handed at activation, so the key is the kernel's own record.
///
/// The only way a `showForm` reaches the host: the host sends a dialog's
/// callbacks to whatever `formId` the call names, so the id is minted here
/// and never taken from a bundle ([boundHostCallFor] refuses the method).
async function showFormAs(extensionKey: string, form: FormDefinition, state: Record<string, unknown>): Promise<Record<string, any> | null> {
  let formId = `${DYNAMIC_FORM_PREFIX}${Math.random().toString(36).substring(2, 10)}`
  while (hooks.some((h) => h.category === "form" && h.key === formId)) formId = `${DYNAMIC_FORM_PREFIX}${Math.random().toString(36).substring(2, 10)}`

  const cleanElements = form.elements.map((el) => {
    if (el.type === "field") {
      const { validate, transform, ...rest } = el
      return rest
    }
    return el
  })
  const cleanForm = { ...form, elements: cleanElements }

  addDynamicForm(formId, extensionKey, {
    getDefinition: async () => cleanForm,
    validateField: async (args: { fieldKey: string; value: any; state: Record<string, any> }) => {
      const field = form.elements.find((el) => el.type === "field" && (el as FormField).key === args.fieldKey) as FormField | undefined
      if (field?.validate) {
        return (await field.validate(args.value, args.state)) ?? null
      }
      return null
    },
    transformField: async (args: { fieldKey: string; value: any; state: Record<string, any> }) => {
      const field = form.elements.find((el) => el.type === "field" && (el as FormField).key === args.fieldKey) as FormField | undefined
      if (field?.transform) {
        return await field.transform(args.value, args.state)
      }
      return args.value
    },
    onChangeField: async (args: { fieldKey: string; value: any; state: Record<string, any> }) => {
      if (form.onChange) {
        return (await form.onChange(args.fieldKey, args.value, args.state)) ?? null
      }
      return null
    },
  })

  try {
    const result = await dispatchHostCall("showForm", { formId, form: cleanForm, state }, extensionKey, extensionKey)
    return result as Record<string, any> | null
  } finally {
    removeDynamicForm(formId, extensionKey)
  }
}

// Hook-context caching: without it, settings and account credentials get
// re-fetched over the bridge before EVERY hook method call — 1-2 extra
// round trips (the account one hitting the platform keychain) multiplied
// by N hooks in every invokeHookAll fan-out, on paths as hot as the
// debounced per-keystroke lookup. Both change rarely; a short TTL bounds
// staleness and the host can force-invalidate (the `invalidateContext` entry)
// when it writes settings or credentials.
const CONTEXT_CACHE_TTL_MILLIS = 3000
// The cache holds the in-flight PROMISE, not the resolved value: an
// invokeHookAll fan-out calls N hooks concurrently, and value-caching would
// let every one of them miss before the first fetch resolves.
let cachedSettings: { value: Promise<unknown>; at: number } | null = null
const cachedAccounts = new Map<string, { value: Promise<unknown>; at: number }>()
// `failedAt` is set only once a read has been refused; an entry without it
// is either answered or still being asked.
const cachedKeychains = new Map<string, { value: Promise<unknown>; failedAt?: number }>()

function invalidateContext() {
  cachedSettings = null
  cachedAccounts.clear()
  // A kept keychain answer stays: nothing the host invalidates for (a
  // setting, a style, a locale) changes it, and the host invalidates often.
  // A refused one is asked again, since what refused it may have changed.
  for (const [key, entry] of cachedKeychains) if (entry.failedAt !== undefined) cachedKeychains.delete(key)
}

function getSettingsContext(): Promise<unknown> {
  if (cachedSettings && realNow() - cachedSettings.at < CONTEXT_CACHE_TTL_MILLIS) return cachedSettings.value
  const value = (async () => {
    try {
      return await dispatchHostCall("getSettings", {}, null)
    } catch (e) {
      return undefined
    }
  })()
  cachedSettings = { value, at: realNow() }
  return value
}

function getAccountContext(extensionKey: string): Promise<unknown> {
  const accountHookRecord = hooks.find((h) => h.category === "account" && h.extensionKey === extensionKey)
  if (!accountHookRecord) return Promise.resolve(undefined)
  const cached = cachedAccounts.get(extensionKey)
  if (cached && realNow() - cached.at < CONTEXT_CACHE_TTL_MILLIS) return cached.value
  const kvKey = accountKvKeyOf(accountHookRecord)
  const value = (async () => {
    try {
      // Trusted kernel path (this is the kernel deriving identity itself,
      // not extension code claiming one) — bypasses the public gate.
      return (await dispatchHostCall("getAccount", {}, extensionKey, extensionKey, kvKey)) as unknown
    } catch (e) {
      return undefined
    }
  })()
  cachedAccounts.set(extensionKey, { value, at: realNow() })
  return value
}

/// What [extensionKey] keeps with `host.keychainSet`, for `ctx.keychain`,
/// asked on the same trusted path as the account: the host answers the
/// kernel's own record of who this is.
///
/// Unlike the account, an answer is kept for the runtime's life, not for the
/// TTL: the values change only through this extension's own `keychainSet`,
/// which drops its entry, and every other writer (an uninstall, an install,
/// a takeover copying another extension's values) restarts the runtime.
/// Re-asking would cost every extension a bridge round trip every few seconds
/// on the hottest hook paths, for values that cannot have changed.
///
/// A refused read is the exception: a keychain locked at launch is asked
/// again once the TTL has passed since the refusal, or at the next
/// `invalidateContext`. A read still being asked is never asked twice: a
/// keychain waiting on the operator's unlock prompt would otherwise get a
/// second prompt stacked behind the first every few seconds.
function getKeychainContext(extensionKey: string): Promise<unknown> {
  const cached = cachedKeychains.get(extensionKey)
  if (cached && (cached.failedAt === undefined || realNow() - cached.failedAt < CONTEXT_CACHE_TTL_MILLIS)) return cached.value
  const entry: { value: Promise<unknown>; failedAt?: number } = { value: Promise.resolve(undefined) }
  entry.value = (async () => {
    try {
      return (await dispatchHostCall("getKeychain", {}, extensionKey, extensionKey)) as unknown
    } catch (e) {
      entry.failedAt = realNow()
      return undefined
    }
  })()
  cachedKeychains.set(extensionKey, entry)
  return entry.value
}

/// The uuid of the `operation` a hook was handed, if it was handed one — the
/// operation a `getSpots` call judges its spots against unless told another.
function operationUuidOf(args: unknown): string | undefined {
  const uuid = (args as { operation?: { uuid?: unknown } } | null | undefined)?.operation?.uuid
  return typeof uuid === "string" && uuid !== "" ? uuid : undefined
}

/// The station call of the `operation` a hook was handed, if it was handed one.
function stationOf(args: unknown): string | undefined {
  const call = (args as { operation?: { stationCall?: unknown } } | null | undefined)?.operation?.stationCall
  return typeof call === "string" && call.trim() !== "" ? call : undefined
}

/// The extension API this app speaks, for `ctx.apiVersion`. A constant rather
/// than a field of the fetched settings: a failed fetch would leave it out, and
/// a hook would read the app as older and offer what this app no longer shows.
/// `api-level.mjs` keeps it in step with `API_VERSION`.
const KERNEL_API_VERSION = 36

async function callHookMethod(record: HookRecord, method: string, args: unknown, online = true): Promise<unknown> {
  const member = record.hook[method]
  // Plain data members don't get a ctx — skip the context fetches entirely.
  if (typeof member !== "function") return member
  const [account, keychain] = await Promise.all([
    getAccountContext(record.extensionKey) as Promise<{ credentials?: Record<string, string>; session?: Record<string, string> } | undefined>,
    getKeychainContext(record.extensionKey) as Promise<Record<string, unknown> | undefined>,
  ])
  let developerMode = false
  let locale = "en"
  const settings = (await getSettingsContext()) as
    | {
        developerMode?: boolean
        locale?: string
        appName?: string
        distanceUnits?: string
        gridPrecision?: number
        edition?: string
        enabledExperiments?: string[]
        experiments?: { key: string; name: string; aliases: string[] }[]
        opStyle?: { A: "run" | "normal" | "split"; B?: "run" | "normal" | "split" }
      }
    | undefined
  if (settings?.developerMode) {
    developerMode = true
  }
  if (settings?.locale) {
    locale = settings.locale
  }
  const ctx = {
    online,
    account,
    keychain,
    developerMode,
    locale,
    appName: settings?.appName,
    distanceUnits: settings?.distanceUnits ?? "kilometers",
    gridPrecision: settings?.gridPrecision ?? 6,
    edition: settings?.edition,
    apiVersion: KERNEL_API_VERSION,
    enabledExperiments: settings?.enabledExperiments ?? [],
    experiments: settings?.experiments ?? [],
    opStyle: opStylesForApi(settings?.opStyle, apiOf(record.extensionKey)),
    // Log-data reads (HookContext.getOperation/getQsos in types.ts). Built
    // per call like the rest of ctx but deliberately NOT cached like
    // settings/account above — log data changes with every QSO, and a
    // 3s-stale QSO list is exactly what a caller like SEED can't tolerate.
    // `getQsos` answers from the shared copy, which asks the host what
    // changed on every call (logCopy.ts), so it is never staler than that.
    // Not identity-bearing (no ns/kvKey), but stamped with the caller all the
    // same: the host budgets a bundle's calls awaiting an answer by it.
    getOperation: async (uuid: string) => ((await dispatchHostCall("getOperation", { uuid }, record.extensionKey)) as Record<string, unknown> | null) ?? null,
    // The operations list — see HookContext.listOperations.
    listOperations: async (options?: ListOperationsOptions) =>
      ((await dispatchHostCall("listOperations", { ...options }, record.extensionKey)) as OperationSummary[] | null) ?? [],
    // Null (unknown operation / no log access) passes through untouched —
    // it means something different from [] (see HookContext.getQsos).
    getQsos: async (operationUuid: string) => {
      const qsos = await logCopies.read(operationUuid, {
        frozen: apiOf(record.extensionKey) >= FROZEN_QSOS_API,
        extensionKey: record.extensionKey,
      })
      const api = apiOf(record.extensionKey)
      return api >= SPLIT_STYLE_API || !qsos ? qsos : qsos.map((qso) => qsoForApi(qso, api))
    },
    // The score the app holds, never a rescore — see HookContext.getScores.
    getScores: async (operationUuid: string) =>
      ((await dispatchHostCall("getScores", { operationUuid }, record.extensionKey)) as OperationScores | null) ?? null,
    // The claims table as the app keeps it, never a claim worked out here —
    // see HookContext.getChecklist.
    getChecklist: async (options: { program: string; holder?: string; edition?: string }) =>
      ((await dispatchHostCall("getChecklist", { ...options }, record.extensionKey)) as ChecklistSlot[] | null) ?? null,
    // Reads the host's already-fetched spot cache; never triggers a fetch,
    // so it is cheap enough for the per-keystroke lookup pipeline (see
    // HookContext.getSpotsForCall).
    getSpotsForCall: async (call: string, maxAgeMinutes?: number) =>
      ((await dispatchHostCall("getSpotsForCall", { call, maxAgeMinutes }, record.extensionKey)) as Spot[] | null) ?? [],
    // The whole board, defaulting its operation to the one this hook was
    // handed so a panel's spots come back judged without asking — see
    // HookContext.getSpots. `annotate: false` asks for none, so none is sent.
    getSpots: async (options?: GetSpotsOptions) =>
      ((await dispatchHostCall(
        "getSpots",
        {
          ...options,
          operationUuid: options?.operationUuid ?? (options?.annotate === false ? undefined : operationUuidOf(args)),
        },
        record.extensionKey,
      )) as BoardSpot[] | null) ?? [],
    // The band's annotations, for the station of the operation this hook was
    // handed unless told another — see HookContext.getBandAnnotations.
    getBandAnnotations: async (options: { band: string; station?: string }) =>
      ((await dispatchHostCall(
        "getBandAnnotations",
        {
          band: options?.band,
          station: options?.station ?? stationOf(args),
        },
        record.extensionKey,
      )) as HeldBandAnnotation[] | null) ?? [],
    // Cross-operation log read, backing `call-history` — see
    // HookContext.getHistoryForCall.
    getHistoryForCall: async (call: string, options?: HistoryForCallOptions) => {
      const history = ((await dispatchHostCall("getHistoryForCall", { ...options, call }, record.extensionKey)) as Record<string, unknown>[] | null) ?? []
      const api = apiOf(record.extensionKey)
      return api >= SPLIT_STYLE_API ? history : history.map((qso) => qsoForApi(qso, api))
    },
    // The log's calls the typed text could be — see HookContext.findCalls.
    findCalls: async (call: string, options?: FindCallsOptions) =>
      ((await dispatchHostCall("findCalls", { ...options, call }, record.extensionKey)) as FoundCall[] | null) ?? [],
    // Judged against the operation this hook was handed unless told another
    // — see HookContext.scoreCandidates.
    scoreCandidates: async (candidates: Record<string, unknown>, options?: { operationUuid?: string }) =>
      ((await dispatchHostCall(
        "scoreCandidates",
        { candidates, operationUuid: options?.operationUuid ?? operationUuidOf(args) },
        record.extensionKey,
      )) as Record<string, CandidateVerdict> | null) ?? null,
    // The same operation scoreCandidates defaults to — see
    // HookContext.getExchangeFields.
    getExchangeFields: async (qso: Record<string, unknown>, options?: { operationUuid?: string }) =>
      ((await dispatchHostCall("getExchangeFields", { qso, operationUuid: options?.operationUuid ?? operationUuidOf(args) }, record.extensionKey)) as
        ExchangeField[] | null) ?? null,
  }
  args = hookArgsForApi(args, apiOf(record.extensionKey))
  // A command's `catalog(ctx)` is the one member that takes its context first.
  // Second as well, for a bundle written to the order of all the others.
  if (record.category === "command" && method === "catalog") return await member.call(record.hook, ctx, ctx)
  if (record.category !== "panel" || method !== "onEvent") return await member.call(record.hook, args, ctx)
  panelEventsRunning[record.extensionKey] = (panelEventsRunning[record.extensionKey] ?? 0) + 1
  const event = (args as { event?: { gesture?: unknown; phase?: unknown } } | null)?.event
  const click = event != null && event.gesture == null && event.phase !== "change"
  const clicks = click ? (panelClicksRunning[record.extensionKey] ??= []) : null
  const began = monotonicNow()
  clicks?.push(began)
  try {
    return await member.call(record.hook, args, ctx)
  } finally {
    const running = (panelEventsRunning[record.extensionKey] ?? 1) - 1
    if (running > 0) panelEventsRunning[record.extensionKey] = running
    else delete panelEventsRunning[record.extensionKey]
    if (clicks) {
      clicks.splice(clicks.indexOf(began), 1)
      if (clicks.length === 0 && panelClicksRunning[record.extensionKey] === clicks) delete panelClicksRunning[record.extensionKey]
    }
  }
}

/// What `runHook` throws when nothing registers the category: an answer about
/// the reference ("no program handles this"), not a failure of one — a batch
/// entry says so with `noHandler`, so a host can tell the two apart without
/// reading the message.
class NoHandlerError extends Error {}

/// One host-requested call on the highest-priority hook for `category` (and
/// `key`, when given) — what `invokeHook` runs, and what `invokeHookBatch`
/// runs once per call, so a call routes the same way whichever way it came.
async function runHook(category: HookCategoryName, key: string | null, method: string, args: unknown): Promise<unknown> {
  // Chosen from the args, not the category alone: for a `ref:` category the
  // hook depends on the reference being asked about.
  const record = hooksForRef(category, key, args)[0]
  if (!record) throw new NoHandlerError(`no hook registered for ${category}/${key ?? "*"}`)
  // Tier 1 settings panels (kind: 'simple') are static data, not a
  // getDefinition() function — build the FormDefinition from the registered
  // object directly. Everything else (Tier 2's real getDefinition/
  // validateField/transformField/onChangeField, and any action method on
  // either tier) goes through the generic path below.
  if (category === "settingsPanel" && method === "getDefinition" && record.hook.kind === "simple") {
    return tier1FormDefinition(record.hook)
  }
  const requested = (args as { online?: unknown } | null)?.online
  const online = typeof requested === "boolean" ? requested : true
  if (category === "scoring") args = await withLoggedQsos(record, args)
  const result = await callHookMethod(record, method, args, online)
  return category === "panel" && (method === "render" || method === "onEvent") ? sceneAnswer(record.extensionKey, args, result) : result
}

/// A full rescore names the contacts it read (`qsoUuids`) instead of sending
/// them: they come from the shared log copy here, in the host's order, so the
/// log crosses the bridge once per change rather than once per scorer per
/// pass. Every scorer still finds `qsos` in its args, so a bundle on any SDK
/// folds them unchanged — frozen at the frozen level, copies below it.
///
/// `qsos` the host sent as themselves — a tail, the live paths' replay — are
/// frozen at that level too. A scorer handed writable contacts on most passes
/// and frozen ones on a full pass would fail only on the pass that rescores
/// everything, inside the app and nowhere else.
///
/// Uuids, not "the log", because the host's checkpoint digest counts exactly
/// the contacts it read: one logged since, folded here, would be replayed as
/// the next pass's tail and counted twice. One deleted or edited since is
/// absent or newer here, which the digest no longer matches, so the next
/// pass folds cold (`resolveScoringResume`).
async function withLoggedQsos(record: HookRecord, args: unknown): Promise<unknown> {
  const { qsoUuids, ...rest } = (args ?? {}) as { qsoUuids?: unknown; qsos?: unknown }
  const frozen = apiOf(record.extensionKey) >= FROZEN_QSOS_API
  if (Array.isArray(rest.qsos)) {
    if (frozen) deepFreeze(rest.qsos)
    return args
  }
  if (!Array.isArray(qsoUuids)) return args
  const operationUuid = operationUuidOf(args)
  const qsos = operationUuid ? await logCopies.pick(operationUuid, qsoUuids.map(String), { frozen, extensionKey: record.extensionKey }) : null
  // A log the runtime cannot read is a failed pass, not an empty one: folded
  // as empty, its zero totals would replace the operation's cached score.
  if (qsos === null) throw new Error(`scoreQsos named contacts of an operation whose log cannot be read (${operationUuid ?? "no operation"})`)
  return { ...rest, qsos }
}

/// Activates one extension, returning once its onActivation call (and
/// whatever it awaits, e.g. `host.getSettings()` before registering some of
/// its hooks) has actually settled — not just been kicked off. `activateAll`
/// awaits every extension's promise before telling the host activation is
/// complete: without that, an extension whose hook registration depends on
/// an internal await isn't guaranteed to have finished by the time the host
/// considers the runtime started.
async function activateExtension(def: ExtensionDefinition): Promise<string | null> {
  if (activated.has(def.key)) return null
  activated.add(def.key)
  const timerOwner = timerQueue.owner(def.key)
  const bound = boundHostCallFor(def.key)
  try {
    await def.onActivation({
      // Activation is the identity hand-off: this function closes over the
      // extension's kernel-recorded key, and the SDK copy inside the bundle
      // captures it in module scope — unreachable from other bundles.
      hostCall: bound,
      // The log, bound the same way: the only entry that writes a line
      // under an extension's key once its bundle has evaluated.
      log: (message: string) => logAs(def.key, message),
      // Forms, bound the same way: the only entries that open one.
      showForm: (form: FormDefinition, state: Record<string, unknown> = {}) => showFormAs(def.key, form, state),
      registerDynamicForm: (formId: string, hookObj: Record<string, unknown>) => {
        // A `form` hook like any other, so under this extension's own key
        // like any other: the host addresses a form by its key alone, and an
        // id under another extension's key, taken first, is that
        // extension's form refused when it registers.
        if (typeof formId !== "string" || !isOwnHookKey(def.key, formId)) {
          log(
            `ERROR registerDynamicForm('${String(formId)}') in extension ${def.key}: the id is not this extension's own key, or one that continues it — not registered`,
          )
          return
        }
        addDynamicForm(formId, def.key, hookObj)
      },
      unregisterDynamicForm: (formId: string) => removeDynamicForm(formId, def.key),
      timers: {
        set: (callback: unknown, delay: unknown, repeat: boolean, args: unknown[]) => timerQueue.set(timerOwner, callback, delay, repeat, args),
        clear: (id: unknown) => timerQueue.clear(timerOwner, id),
      },
      registerHook(category: HookCategoryName, params: RegisterHookParams) {
        if (!params?.hook) {
          throw new Error(`registerHook(${category}) called with no hook in extension ${def.key}`)
        }
        // A category the app first called at a level above the one this
        // bundle declares: its manifest says it runs on apps that never ask
        // it, and what it may do was agreed to at the level it declares.
        const firstApi = hookCategoryApiLevels[category]
        if (firstApi !== undefined && apiOf(def.key) < firstApi) {
          log(
            `ERROR registerHook(${category}) in extension ${def.key}: '${category}' needs extension API ${firstApi}, and its manifest declares an older one — hook not registered`,
          )
          return
        }
        const hookObj = params.hook as Record<string, unknown>
        if (category === "dataFile") {
          if (typeof hookObj.csvToLookupEntry === "function" && typeof hookObj.mapCsvBatch !== "function") {
            // `headers` arrives once per chunk rather than once per row: the
            // host sends positional rows and the zip happens here, because
            // repeating every column name in the JSON for every row was 61% of
            // the bytes crossing the boundary on SOTA's 181k-row file.
            // Without headers (a `hasHeaders: false` file) the row is passed
            // through positionally, which is the other half of the declared
            // `string[] | Record<string, string>` mapper signature.
            hookObj.mapCsvBatch = async (args: { rows: unknown[][]; headers?: string[] }) => {
              const mapper = hookObj.csvToLookupEntry as (row: unknown) => unknown
              const headers = args.headers
              if (!headers) {
                return args.rows.map((row) => mapper(row)).filter((x) => x !== null && x !== undefined)
              }
              const out: unknown[] = []
              for (const row of args.rows) {
                const cells = row as string[]
                // Short rows leave the trailing keys ABSENT rather than
                // undefined-valued — mappers test `!r.SummitCode`, and a ragged
                // CSV line must behave the same as it did when the host built
                // this object.
                const limit = headers.length < cells.length ? headers.length : cells.length
                // Null-prototype so a column NAME out of a third-party file is
                // only ever data. On a plain `{}`, `obj['__proto__'] = str`
                // hits Object.prototype's setter and is silently discarded —
                // where the host's Dart map round-tripped through JSON.parse
                // would have made it a readable own property.
                const obj: Record<string, string> = Object.create(null)
                for (let j = 0; j < limit; j++) obj[headers[j]] = cells[j]
                const mapped = mapper(obj)
                if (mapped !== null && mapped !== undefined) out.push(mapped)
              }
              return out
            }
          }
          if (typeof hookObj.jsonToLookupEntry === "function" && typeof hookObj.mapJsonBatch !== "function") {
            hookObj.mapJsonBatch = async (args: { entries: unknown[] }) => {
              const mapper = hookObj.jsonToLookupEntry as (entry: unknown) => unknown
              return args.entries.map((entry) => mapper(entry)).filter((x) => x !== null && x !== undefined)
            }
          }
        }
        const resolvedKey = params.key ?? def.key
        // A string, whatever the category: every key reaches the host by name,
        // and an object standing in for one serialises as whatever its own
        // `toJSON` says.
        if (typeof resolvedKey !== "string") {
          log(`ERROR registerHook(${category}) in extension ${def.key}: a hook key must be a string — hook not registered`)
          return
        }
        // The app addresses a hook by its key, and the call goes to the
        // highest-priority hook that holds it. Under a key that is not its
        // own bundle's, a hook would answer in another extension's place, or
        // in the kernel's: its `runtime` hook is what tells the app whose
        // every other hook is. A bundle built with the app keeps the names
        // the app calls it by (`core`, `kernel`).
        if (apiOf(def.key) !== Infinity && !isOwnHookKey(def.key, resolvedKey)) {
          log(`ERROR registerHook(${category}) in extension ${def.key}: key '${resolvedKey}' is not this extension's own — hook not registered`)
          return
        }
        // The sync engine sends the operator's whole log, account and device
        // links through the one transport it finds: only the app's own LoFi
        // extension may be it.
        if (category === "syncTransport" && def.key !== "ham2k-lofi") {
          log(`ERROR registerHook(syncTransport) in extension ${def.key}: only ham2k-lofi provides the sync transport — hook not registered`)
          return
        }
        // Key namespacing (docs/extensions/settings.md; rule itself lives
        // in settingsPanels.ts so it has its own unit tests). Logged and
        // skipped rather than thrown: one bad key shouldn't take down the
        // rest of the extension's hook registrations.
        // A data file may be named `<key>-…`, which can fall under another
        // extension's key: `k2hrc` naming `k2hrc-foo` would read and replace
        // the installed `k2hrc-foo`'s cached files.
        if (category === "dataFile" && declaredOwnerOf(resolvedKey) !== declaredOwnerOf(def.key)) {
          log(`ERROR registerHook(dataFile) in extension ${def.key}: key '${resolvedKey}' belongs to another extension — hook not registered`)
          return
        }
        // The host addresses a form's callbacks by key alone, and whatever is
        // typed into the dialog goes with them: a second `form` hook under a
        // key another extension holds, an open dialog's id included, would
        // answer in its place.
        if (category === "form" && !claimFormKey(resolvedKey, def.key)) {
          log(`ERROR registerHook(form) in extension ${def.key}: key '${resolvedKey}' is a dialog's id, or another extension's form — hook not registered`)
          return
        }
        if (!isValidHookKey(category, def.key, resolvedKey)) {
          log(
            `ERROR registerHook(${category}) in extension ${def.key}: key '${resolvedKey}' is not one this extension may register under (docs/extensions/settings.md, "Key namespacing") — hook not registered`,
          )
          return
        }
        if (category === "account" && typeof hookObj.kvKey === "string" && !isValidAccountKvKey(def.key, hookObj.kvKey)) {
          // Registered all the same, under the hook's own key: the account
          // still works, only not under the name it asked for.
          log(
            `ERROR registerHook(account) in extension ${def.key}: kvKey '${hookObj.kvKey}' must equal '${def.key}' or be prefixed '${def.key}_' — using '${resolvedKey}'`,
          )
        }
        hooks.push({
          category,
          key: resolvedKey,
          priority: params.priority ?? 0,
          extensionKey: def.key,
          hook: hookObj,
          ...(category === "command" && params.kiosk === true ? { kiosk: true } : {}),
        })
        if (category.startsWith("ref:")) refOwnersChanged()
      },
    })
    // An `adifFields` hook the full ADIF export will never ask writes nothing,
    // and the export says nothing about it. The packer refuses a manifest like
    // that; this is for a bundle it never saw, and for a definition that did
    // not spread the manifest and so lost its opt-in.
    const own = hooks.filter((h) => h.extensionKey === def.key)
    if (own.some((h) => h.category === "adifFields") && def.adifFieldsScope !== "always" && !own.some((h) => h.category.startsWith("ref:"))) {
      log(
        `ERROR extension ${def.key} registers adifFields but handles no reference and does not set adifFieldsScope: "always" — the full ADIF export will never ask it`,
      )
    }
    // The full export asks only `fieldsForOneQSO` — one record per contact —
    // so a hook answering combinations alone is missing from the operator's
    // backup, and the file gives no sign of it.
    for (const h of own.filter((h) => h.category === "adifFields")) {
      if (typeof h.hook.fieldCombinationsForOneQSO === "function" && typeof h.hook.fieldsForOneQSO !== "function") {
        log(
          `ERROR extension ${def.key} adifFields '${h.key}' answers fieldCombinationsForOneQSO without fieldsForOneQSO — the full ADIF export will never ask it`,
        )
      }
    }
    log(`activated extension ${def.key}@${def.version}`)
    // Not if a dev reload unloaded it while it was still activating.
    if (extensions[def.key] === def) {
      live.add(def.key)
      if (!appVisible) tellVisibility(def.key, false)
    }
    return null
  } catch (e) {
    const message = describeError(e)
    log(`ERROR activating extension ${def.key}: ${message}`)
    // Whatever timers it set before throwing belong to an extension that
    // never came up.
    timerQueue.cancel(timerOwner)
    // Returned as well as logged: boot tolerates a failed activation (one
    // extension must not take the runtime down), but a dev-loop reload has to
    // be able to SAY the save failed rather than reporting a reload that
    // registered nothing as a success.
    return `${def.key}: ${message}`
  }
}

/// Activates every extension not yet activated, settling only once each
/// onActivation has. `activateExtension` no-ops on anything already marked, so
/// this is equally the boot's "activate all" and a reload's "activate what the
/// new bundle just defined".
function activatePending(): Promise<Array<string | null>> {
  return Promise.all(Object.values(extensions).map(activateExtension))
}

const kernelEntries = {
  defineExtension(def: ExtensionDefinition) {
    // Read once, and kept in a copy the kernel owns: the bundle's own object
    // could answer its own key to the checks below and another extension's to
    // every later read — and the host call handed over at activation, which
    // names its caller to the host, is bound to whatever `key` says then.
    const key: unknown = def?.key
    if (typeof key !== "string") {
      log(`ERROR defineExtension with a key that is not a string — ignored`)
      return
    }
    if (bundlesStarted && currentBundleKey == null) {
      log(`ERROR defineExtension('${key}') outside a bundle evaluation window — ignored`)
      return
    }
    if (currentBundleKey != null && !bundleMayDefine(currentBundleKey, key)) {
      log(`ERROR bundle '${currentBundleKey}' tried to define extension '${key}' — keys must match the host manifest; ignored`)
      return
    }
    if (extensions[key]) {
      log(`ERROR duplicate extension key '${key}' — ignored`)
      return
    }
    extensions[key] = { ...def, key }
    definingBundle[key] = currentBundleKey
    refOwnersChanged()
  },

  /// Host-only, before any bundle: every key a bundle is loaded under and
  /// every name kept for nobody (see declaredKeys).
  declareBundles(keys: unknown) {
    const out: string[] = []
    if (Array.isArray(keys)) {
      for (let i = 0; i < keys.length; i++) {
        if (typeof keys[i] === "string") out[out.length] = keys[i]
      }
    }
    declaredKeys = out
  },

  /// Host-only bracketing of bundle evaluation — see the block comment on
  /// currentBundleKey above.
  beginBundle(key: string, api?: number | null) {
    bundlesStarted = true
    currentBundleKey = key
    // A bundle the dev loop serves after start was never declared.
    let declared = false
    for (let i = 0; i < declaredKeys.length; i++) declared = declared || declaredKeys[i] === key
    if (!declared) declaredKeys[declaredKeys.length] = key
    bundleApi[key] = typeof api === "number" ? api : null
    aliasPoloFor(bundleApi[key])
  },

  endBundle() {
    currentBundleKey = null
    // As jobs of their own, which is how the engine runs them: one that
    // throws or never returns fails alone.
    const held = finalizersHeld
    finalizersHeld = []
    for (const run of held) queueMicrotask(run)
  },

  /// Called by the host once all bundles are evaluated. Deliberately NOT
  /// awaited by the caller (`load()`/`init()` on the Dart side) — the host's
  /// own message-receive loop isn't running until `load()` returns, so
  /// blocking here on an onActivation call that awaits a host round trip
  /// (e.g. call-notes' `getSettings()`) would deadlock. Instead this runs the
  /// activations, awaits them all, and posts a one-shot `activationComplete`
  /// message once they've genuinely settled — picked up later by the
  /// already-running receive loop, same as any other message (HALO-53
  /// review).
  activateAll() {
    void (async () => {
      try {
        await activatePending()
      } finally {
        post({ type: "activationComplete" })
      }
    })()
  },

  /// Removes everything one bundle contributed: every extension it defined,
  /// each one's hooks (dynamic forms included — `registerDynamicForm` pushes
  /// an ordinary `hooks` entry under the extension's key), and their
  /// activation marks, so a re-evaluation of the bundle activates afresh.
  ///
  /// Only the DEV loop reloads a bundle (docs/extensions/in-repo.md#the-dev-server); the
  /// app never unloads one at runtime. Two properties of this runtime are what
  /// make it safe to drop an extension mid-session: every bundle is its own
  /// IIFE closure, so re-evaluating gives genuinely fresh module state, and
  /// its timers are dropped here with everything else, so an unloaded
  /// extension has no pending work left to fire. A hook call already in flight
  /// is the one loose end — its promise may still resolve, and the host
  /// settles it by call id as usual.
  ///
  /// A bundle that defined nothing (never loaded, or failed to evaluate) is
  /// not an error: reload calls this before every evaluation, including the
  /// first one after a failure.
  unloadBundle(bundleKey: string) {
    const keys = Object.keys(extensions).filter((k) => definingBundle[k] === bundleKey)
    for (const key of keys) {
      for (let i = hooks.length - 1; i >= 0; i--) {
        if (hooks[i].extensionKey === key) hooks.splice(i, 1)
      }
      delete extensions[key]
      delete definingBundle[key]
      refOwnersChanged()
      activated.delete(key)
      live.delete(key)
    }
    // The new code never opened these sockets and must not hear their
    // events; the host closes exactly the ids named here.
    const dropped: number[] = []
    for (const [id, socket] of socketListeners) {
      if (socket.owner !== null && keys.includes(socket.owner)) {
        socketListeners.delete(id)
        dropped.push(id)
      }
    }
    if (dropped.length) post({ type: "socketsDropped", socketIds: dropped })
    timerQueue.drop(keys)
    if (keys.length) log(`unloaded bundle ${bundleKey} (${keys.join(", ")})`)
  },

  /// Activates whatever a reloaded bundle just defined, and reports back under
  /// [token] once it has genuinely settled. Distinct from `activateAll`'s
  /// `activationComplete`, which means "the runtime finished booting" and is
  /// awaited once, by everyone — a reload must not be able to answer that.
  activateReloaded(bundleKey: string, token: number) {
    void (async () => {
      try {
        const errors = (await activatePending()).filter((e): e is string => e !== null)
        // Only THIS bundle's failures fail the reload. Another extension that
        // was already broken is not this save's fault, and reporting it here
        // would send the author looking in the wrong file.
        const mine = errors.filter((e) => {
          const key = e.slice(0, e.indexOf(":"))
          return definingBundle[key] === bundleKey || key === bundleKey
        })
        if (mine.length) post({ type: "reloadComplete", token, ok: false, error: mine.join("\n") })
        else post({ type: "reloadComplete", token, ok: true })
      } catch (e) {
        post({ type: "reloadComplete", token, ok: false, error: describeError(e) })
      }
    })()
  },

  invokeHook(id: number, category: HookCategoryName, key: string | null, method: string, argsJson: string) {
    const startedAt = realNow()
    void (async () => {
      try {
        const result = await runHook(category, key, method, JSON.parse(argsJson))
        if (result instanceof WrittenAnswer) {
          rawSendMessage("polo", '{"type":"result","id":' + id + ',"ok":true,"jsMillis":' + (realNow() - startedAt) + ',"value":' + result.json + "}")
        } else {
          post({ type: "result", id, ok: true, value: result ?? null, jsMillis: realNow() - startedAt })
        }
      } catch (e) {
        post({ type: "result", id, ok: false, error: describeError(e), jsMillis: realNow() - startedAt })
      }
    })()
  },

  /// Several single-hook calls in one crossing: each `{category, key, method,
  /// args}` is routed and run exactly as `invokeHook` would run it, all of
  /// them concurrently save that one hook runs at most
  /// [BATCH_CALLS_PER_TARGET] at a time, and the result is one `{key, ok,
  /// value|error}` entry per call, in call order, `key` being the call's index. One call failing
  /// is that entry's `ok: false`, never the batch's; one that nothing registers
  /// also carries `noHandler: true`.
  ///
  /// Narrated like `invokeHookAll` when `wantsPartials` is set — the roster
  /// is the list of indices — so a host that stops waiting keeps every call
  /// that already answered.
  invokeHookBatch(id: number, callsJson: string, wantsPartials = false) {
    const startedAt = realNow()
    void (async () => {
      try {
        const calls = JSON.parse(callsJson) as { category: HookCategoryName; key?: string | null; method: string; args?: unknown; error?: string }[]
        if (wantsPartials) post({ type: "partial", id, keys: calls.map((_, i) => String(i)) })
        const entries: SettledEntry[] = new Array(calls.length)
        const run = async (i: number) => {
          const call = calls[i]
          let entry: SettledEntry
          try {
            // A call the host could not encode arrives carrying why, and fails alone.
            if (call.error) throw new Error(call.error)
            const value = await runHook(call.category, call.key ?? null, call.method, call.args ?? {})
            entry = { key: String(i), ok: true, value: (value instanceof WrittenAnswer ? JSON.parse(value.json) : value) ?? null }
          } catch (e) {
            entry = { key: String(i), ok: false, error: describeError(e), ...(e instanceof NoHandlerError ? { noHandler: true } : {}) }
          }
          if (wantsPartials) postPartial(id, entry)
          entries[i] = entry
        }
        const queues = new Map<string, number[]>()
        calls.forEach((call, i) => {
          const target = `${call.category}\u0000${call.key ?? ""}`
          const queue = queues.get(target)
          if (queue) queue.push(i)
          else queues.set(target, [i])
        })
        const workers: Promise<void>[] = []
        for (const queue of queues.values()) {
          for (let w = 0; w < Math.min(BATCH_CALLS_PER_TARGET, queue.length); w++) {
            workers.push(
              (async () => {
                for (let i = queue.shift(); i !== undefined; i = queue.shift()) await run(i)
              })(),
            )
          }
        }
        await Promise.all(workers)
        postEntries(id, entries, startedAt)
      } catch (e) {
        post({ type: "result", id, ok: false, error: describeError(e), jsMillis: realNow() - startedAt })
      }
    })()
  },

  invokeHookAll(id: number, category: HookCategoryName, method: string, argsJson: string, wantsPartials = false) {
    const startedAt = realNow()
    void (async () => {
      // Same whole-body containment as invokeHook: anything thrown outside
      // the per-record try/catches below (malformed argsJson, a special-case
      // branch, an unserializable aggregate failing inside post()) must
      // still produce a result message — otherwise it becomes an unhandled
      // rejection and the Dart caller burns its full timeout reporting a
      // misleading "timed out" instead of the real error.
      try {
        const args = JSON.parse(argsJson)
        if (category === "account" && method === "getDefinition") {
          const records = hooksFor("account", null)
          const entries = await Promise.all(
            records.map(async (record) => {
              try {
                // A per-edition client (e.g. SOTA's OAuth) is a function;
                // callHookMethod builds it a ctx the same way any
                // other hook method call would. A plain object needs neither.
                // Own try/catch, not just the outer one: one account's oauth2
                // throwing must not blank out every other account's entry too
                // (same per-source isolation invokeHookAll gives every caller).
                const oauth2 = typeof record.hook.oauth2 === "function" ? await callHookMethod(record, "oauth2", {}) : (record.hook.oauth2 ?? null)
                return {
                  key: record.key,
                  ok: true,
                  value: {
                    key: record.key,
                    extensionKey: record.extensionKey,
                    // label/description/fields may each be a function of ctx
                    // (same convention as oauth2 above) so extensions can
                    // localize them via ctx.locale — callHookMethod returns a
                    // plain member as-is, so static values cost nothing extra.
                    label: (await callHookMethod(record, "label", {})) ?? record.key,
                    description: (await callHookMethod(record, "description", {})) ?? null,
                    kvKey: accountKvKeyOf(record),
                    fields: (await callHookMethod(record, "fields", {})) ?? [],
                    oauth2,
                    synchronizable: record.hook.synchronizable ?? false,
                  },
                }
              } catch (e) {
                return { key: record.key, ok: false, error: describeError(e) }
              }
            }),
          )
          postEntries(id, entries, startedAt)
          return
        }
        // One `settingsPanel` registration can surface more than one panel —
        // flattening/entry-shape logic lives in settingsPanelEntriesFor
        // (settingsPanels.ts) so it has its own unit tests; this handles the
        // two things that logic can't own itself: calling a Tier 2
        // registration's `getPanels()` (each an independent, potentially
        // bridge-crossing call, dispatched concurrently like every other
        // category below — not sequentially, there's no fold/ordering need
        // here), and rejecting any returned panel key that fails the same
        // namespacing rule `registerHook` already enforces on the
        // registration key itself (settingsPanelEntriesFor filters these
        // out; logging them here is what makes a dropped panel visible to
        // the extension author instead of just silently missing).
        if (category === "settingsPanel" && method === "getPanels") {
          const records = hooksFor("settingsPanel", null)
          const online = typeof args?.online === "boolean" ? args.online : true
          const perRecord = await Promise.all(
            records.map(async (record) => {
              try {
                const descriptors =
                  record.hook.kind === "dynamic" && typeof record.hook.getPanels === "function"
                    ? ((await callHookMethod(record, "getPanels", {}, online)) as SettingsPanelDescriptor[] | null)
                    : undefined
                for (const d of descriptors ?? []) {
                  if (!isValidHookKey("settingsPanel", record.extensionKey, d.key)) {
                    log(
                      `ERROR settingsPanel getPanels() in extension ${record.extensionKey}: key '${d.key}' must equal '${record.extensionKey}' or be prefixed '${record.extensionKey}_' — panel dropped`,
                    )
                  }
                }
                return { ok: true as const, panels: settingsPanelEntriesFor(record, descriptors) }
              } catch (e) {
                return { ok: false as const, key: record.key, error: describeError(e) }
              }
            }),
          )
          const entries: { key: string; ok: boolean; value?: unknown; error?: string }[] = []
          for (const result of perRecord) {
            if (result.ok) {
              for (const panel of result.panels) entries.push({ key: panel.panelKey, ok: true, value: panel })
            } else {
              entries.push({ key: result.key, ok: false, error: result.error })
            }
          }
          postEntries(id, entries, startedAt)
          return
        }
        if (category === "dataFile" && method === "getDefinition") {
          const records = hooksFor("dataFile", null)
          const entries = await Promise.all(
            records.map(async (record) => {
              // Own try/catch per record — name/description may be functions of
              // ctx (localized, same convention as the account members above),
              // and one throwing must not blank out every other data file.
              try {
                return {
                  key: record.key,
                  ok: true,
                  value: {
                    key: record.key,
                    extensionKey: record.extensionKey,
                    extensionName: extensions[record.extensionKey]?.name,
                    name: await callHookMethod(record, "name", {}),
                    description: await callHookMethod(record, "description", {}),
                    // Through callHookMethod like `name` and `description`, not
                    // read raw: a definition whose URL depends on something the
                    // extension has to ASK for — TOTA's list carries its API key as
                    // a query parameter — supplies a function, and a plain string
                    // still comes back unchanged.
                    url: await callHookMethod(record, "url", {}),
                    deltaUrl: (await callHookMethod(record, "deltaUrl", {})) ?? null,
                    fields: record.hook.fields ?? null,
                    sqliteQuery: record.hook.sqliteQuery ?? null,
                    maxAgeInDays: record.hook.maxAgeInDays,
                    fetchType: record.hook.fetchType,
                    encoding: record.hook.encoding ?? null,
                    category: record.hook.category,
                    csvOptions: record.hook.csvOptions ?? null,
                    jsonOptions: record.hook.jsonOptions ?? null,
                  },
                }
              } catch (e) {
                return { key: record.key, ok: false, error: describeError(e) }
              }
            }),
          )
          postEntries(id, entries, startedAt)
          return
        }
        const online = typeof args?.online === "boolean" ? args.online : true
        const records = hooksFor(category, null).filter((r) => typeof r.hook[method] === "function" || r.hook[method] !== undefined)

        // Narration, for a host that means to salvage it: the roster of hooks
        // about to run, then each entry as it settles, then the final result
        // unchanged. Without it a host that gives up waiting has nothing to
        // keep — every entry is trapped in the `Promise.all` below, however
        // long ago it resolved. The roster comes first because a host seeing
        // only what arrived cannot tell a hook that went quiet from one that
        // was never going to answer.
        //
        // Off unless asked for, because it is not free: each value crosses the
        // bridge a second time, and this same path serves `command.interpret`
        // (per keystroke) and `spots.fetchSpots` (thousands of objects).
        //
        // No timer and no cancellation pair with any of this. A host that
        // stops waiting stops waiting; the hooks below run to completion
        // regardless. See `partialOnTimeout` in ExtensionHost.
        if (wantsPartials) post({ type: "partial", id, keys: records.map((r) => r.key) })

        const entries = await Promise.all(
          records.map(async (record) => {
            let entry: SettledEntry
            try {
              // The extension is the kernel's own record of who answered,
              // for a host that must know (a command's settings actions).
              entry = {
                key: record.key,
                extensionKey: record.extensionKey,
                ok: true,
                value: (await callHookMethod(record, method, category === "command" ? commandArgs(record, args) : args, online)) ?? null,
                ...(record.kiosk ? { kiosk: true } : {}),
              }
              // Only on a patch: most hooks answer a save with null.
              if (entry.value !== null && category === "activity" && method === "processQsoBeforeSave") entry.refTypes = refTypesOwnedBy(record.extensionKey)
            } catch (e) {
              entry = { key: record.key, extensionKey: record.extensionKey, ok: false, error: describeError(e) }
            }
            if (wantsPartials) postPartial(id, entry)
            return entry
          }),
        )
        postEntries(id, entries, startedAt)
      } catch (e) {
        post({ type: "result", id, ok: false, error: describeError(e), jsMillis: realNow() - startedAt })
      }
    })()
  },

  /// In-runtime composition: lets one extension invoke other extensions' hooks
  /// without crossing the bridge (e.g. the ADIF exporter collecting
  /// per-QSO fields from activity extensions). Returns settled entries in
  /// priority order; failing hooks are isolated.
  /// [key] narrows the fan-out to one extension's hook. Passing null means
  /// every hook in the category — INCLUDING the caller's own, which is a
  /// recursion trap for any hook that delegates within its own category (a
  /// contest's `generateExport` asking for ADIF re-enters itself). Target the
  /// hook you actually want whenever you know its key.
  /// [forRefs] narrows it to the extensions that answer for one of those
  /// references ([extensionsRouting]), plus any [askedForEveryRef] — for a
  /// fan-out that must not reach an extension the contact has nothing to do
  /// with. The full ADIF export is one: a program answering every contact
  /// stamps its fields on every log the operator keeps.
  /// Only COMPOSABLE_CATEGORIES may be invoked; any other category rejects.
  async invokeLocal(
    category: ComposableHookCategory,
    method: string,
    args: unknown,
    online = true,
    key: string | null = null,
    forRefs: unknown[] | null = null,
  ): Promise<{ key: string; ok: boolean; value?: unknown; error?: string }[]> {
    requireComposable(category)
    requireHookMethodName(method)
    const routing = forRefs ? extensionsRouting(forRefs) : null
    const records = hooksFor(category, key).filter(
      (r) => typeof r.hook[method] === "function" && (routing === null || routing.has(r.extensionKey) || askedForEveryRef(category, r)),
    )
    return await Promise.all(
      records.map(async (record) => {
        try {
          return { key: record.key, ok: true, value: (await callHookMethod(record, method, args, online)) ?? null }
        } catch (e) {
          return { key: record.key, ok: false, error: describeError(e) }
        }
      }),
    )
  },

  /// Like `invokeLocal`, but calls each matching hook one at a time, in
  /// priority order, threading its result through `fold` to produce the
  /// args for the next hook — needed when later hooks must see earlier
  /// hooks' contributions (e.g. the lookup service's priority-ordered
  /// merge), unlike `invokeLocal`'s parallel fan-out.
  async invokeLocalSequential(
    category: ComposableHookCategory,
    method: string,
    initialArgs: unknown,
    fold: (args: unknown, hookResult: unknown, hookKey: string) => unknown,
    online = true,
  ): Promise<{ key: string; ok: boolean; value?: unknown; error?: string }[]> {
    requireComposable(category)
    requireHookMethodName(method)
    const records = hooksFor(category, null).filter((r) => typeof r.hook[method] === "function")
    let args = initialArgs
    const out: { key: string; ok: boolean; value?: unknown; error?: string }[] = []
    for (const record of records) {
      try {
        const value = (await callHookMethod(record, method, args, online)) ?? null
        args = fold(args, value, record.key)
        out.push({ key: record.key, ok: true, value })
      } catch (e) {
        out.push({ key: record.key, ok: false, error: describeError(e) })
      }
    }
    return out
  },

  /// Called by the host after it writes settings or account credentials, so
  /// the next hook call sees them immediately instead of after the TTL.
  invalidateContext,

  /// Points the sandbox's `Date` at the host's app clock (docs/design/time.md).
  /// The host sends its ANCHOR PAIR rather than an offset, so both sides
  /// compute the same virtual time from the same formula — an offset would be
  /// stale by however long the message took, and under a speed factor that
  /// error would keep growing. Re-sent whenever travel changes and whenever an
  /// engine boots; `anchorRealMillis: 0` means real time.
  setClockTravel,

  /// The timer queue's time until the host stamps another, in milliseconds on
  /// the host's monotonic clock. Sent only by a host given a test clock.
  setMonotonicNow(millis: number) {
    stampedNow = millis
  },

  /// The host's answer to a `timerWake`: fires every timer now due.
  runTimers() {
    timerQueue.run()
  },

  /// Called by the host whenever the app is shown or hidden, and once after
  /// every boot. Tells each live extension through its definition's
  /// `onShow`/`onHide` — on a change only, so the boot push is silent for an
  /// app that is visible.
  setAppVisible(visible: boolean) {
    if (visible === appVisible) return
    appVisible = visible
    for (const key of live) tellVisibility(key, visible)
  },

  hostResponse(callId: number, ok: boolean, resultJson: string) {
    const pending = pendingHostCalls.get(callId)
    if (!pending) return
    pendingHostCalls.delete(callId)
    try {
      const result = JSON.parse(resultJson)
      if (ok) pending.resolve(result)
      else pending.reject(new Error(String(result)))
    } catch (e) {
      pending.reject(e as Error)
    }
  },

  /// Reserves a socket id for [listener]. The SDK's `host.webSocket` does
  /// this BEFORE asking the host to connect, so no event can arrive for an id
  /// nothing is listening on.
  ///
  /// Any script in the realm can call this, so a reservation is nobody's until
  /// an open claims it, which the SDK does in the same turn. Past
  /// [MAX_UNCLAIMED_SOCKETS] the oldest unclaimed one goes: reserving without
  /// opening keeps a listener alive for good, and a count of them could not
  /// be anybody's budget.
  registerSocket(listener: (event: Record<string, unknown>) => unknown): number {
    let unclaimed = 0
    let oldest: number | null = null
    socketListeners.forEach((socket, socketId) => {
      if (socket.owner !== null) return
      unclaimed++
      oldest ??= socketId
    })
    if (unclaimed >= MAX_UNCLAIMED_SOCKETS && oldest !== null) socketListeners.delete(oldest)
    const id = nextSocketId++
    socketListeners.set(id, { owner: null, listener })
    return id
  },

  /// Hands one host-delivered socket event to its listener. `close` is always
  /// the last event a socket gets, so it retires the id.
  socketEvent(socketId: number, eventJson: string) {
    const socket = socketListeners.get(socketId)
    if (!socket) return
    let event: Record<string, unknown>
    try {
      event = JSON.parse(eventJson)
    } catch (e) {
      log(`ERROR malformed socket event: ${describeError(e)}`)
      return
    }
    if (event.type === "close") socketListeners.delete(socketId)
    // A browser logs a failed socket whatever the page does with it; an
    // extension without an onerror would otherwise see only a bare 1006.
    if (event.type === "error") log(`${socket.owner ?? "unknown"} socket ${socketId}: ${String(event.message)}`)
    // An extension's callback failing is its own bug, and must not stop the
    // next event from being delivered — or take the kernel with it.
    const report = (e: unknown) => log(`ERROR ${socket.owner ?? "unknown"} socket ${event.type} handler: ${describeError(e)}`)
    try {
      heardFrom = typeof event.sender === "string" ? event.sender : null
      const result = socket.listener(event)
      if (result instanceof Promise) result.catch(report)
    } catch (e) {
      report(e)
    } finally {
      heardFrom = null
    }
  },

  hostCall,
  // Inside a bundle's evaluation, a line is attributed to that bundle: a
  // library logging as its module loads has no extension key of its own yet.
  // Any other time the caller is any script in the realm, and the line says
  // so, whatever key its text claims.
  log: (message: string) => logAs(currentBundleKey, message),
  updateInterpretation,

  // Every bundle can call this, so an open dialog's id is left out: it is
  // what the host addresses that dialog's callbacks by.
  registeredHooks(): string[] {
    return hooks.filter((h) => !(h.category === "form" && hasPrefix(h.key, DYNAMIC_FORM_PREFIX))).map((h) => `${h.category}/${h.key} (${h.extensionKey})`)
  },

  getAccountKvKey(extensionKey: string): string {
    const accountHookRecord = hooks.find((h) => h.category === "account" && h.extensionKey === extensionKey)
    return accountHookRecord ? accountKvKeyOf(accountHookRecord) : extensionKey
  },

  sharedModules,
  sharedVersions: typeof __SHARED_VERSIONS__ !== "undefined" ? __SHARED_VERSIONS__ : {},
}

// ---- The host's entries ----------------------------------------------------
// Evaluating bundles, invoking hooks, answering host calls, delivering socket
// events and timers, moving the clock: everything the host calls into the
// kernel stays off the global. Every bundle shares this realm, so an entry on
// the global is one any bundle can call — to run another extension's hook
// with that extension's context and account, settle its host calls, forge its
// socket events, unload it, or move the app's clock. The host proves itself
// with a token it hands over once, right after evaluating the kernel and
// before any bundle runs, and `bridge` refuses every call without it.
const HOST_ENTRIES = [
  "declareBundles",
  "beginBundle",
  "endBundle",
  "activateAll",
  "unloadBundle",
  "activateReloaded",
  "invokeHook",
  "invokeHookBatch",
  "invokeHookAll",
  "invalidateContext",
  "setClockTravel",
  "setMonotonicNow",
  "runTimers",
  "setAppVisible",
  "hostResponse",
  "socketEvent",
] as const
type HostEntry = (typeof HOST_ENTRIES)[number]

let bridgeToken: string | null = null

/// Hands the kernel the token every later `bridge` call must carry. Once: a
/// second claim, a bundle's included, throws.
function claimBridge(token: unknown): void {
  if (bridgeToken !== null) throw new Error("the host bridge is already claimed")
  if (typeof token !== "string" || token.length < 32) throw new Error("the host bridge needs a token of at least 32 characters")
  bridgeToken = token
}

/// The host's way into the kernel: [entry] is one of HOST_ENTRIES, called
/// with the arguments that follow.
///
/// Dispatched through a switch with the arguments named, never as
/// `kernelEntries[entry](...args)`: a lookup by the caller's string reaches the
/// prototype, and a spread runs Array.prototype's iterator, which a bundle
/// can rewrite to watch every argument the host passes — host results,
/// credentials included.
function bridge(token: unknown, entry: HostEntry, a?: any, b?: any, c?: any, d?: any, e?: any): unknown {
  if (bridgeToken === null || token !== bridgeToken) throw new Error(`${String(entry)} is the host's to call`)
  switch (entry) {
    case "declareBundles":
      return kernelEntries.declareBundles(a)
    case "beginBundle":
      return kernelEntries.beginBundle(a, b)
    case "endBundle":
      return kernelEntries.endBundle()
    case "activateAll":
      return kernelEntries.activateAll()
    case "unloadBundle":
      return kernelEntries.unloadBundle(a)
    case "activateReloaded":
      return kernelEntries.activateReloaded(a, b)
    case "invokeHook":
      return kernelEntries.invokeHook(a, b, c, d, e)
    case "invokeHookBatch":
      return kernelEntries.invokeHookBatch(a, b, c)
    case "invokeHookAll":
      return kernelEntries.invokeHookAll(a, b, c, d, e)
    case "invalidateContext":
      return kernelEntries.invalidateContext()
    case "setClockTravel":
      return kernelEntries.setClockTravel(a, b, c)
    case "setMonotonicNow":
      return kernelEntries.setMonotonicNow(a)
    case "runTimers":
      return kernelEntries.runTimers()
    case "setAppVisible":
      return kernelEntries.setAppVisible(a)
    case "hostResponse":
      return kernelEntries.hostResponse(a, b, c)
    case "socketEvent":
      return kernelEntries.socketEvent(a, b)
  }
  throw new Error(`no host entry ${String(entry)}`)
}

/// What every bundle reaches as `__halo`, named one by one: an entry added
/// to [kernelEntries] stays the host's until it is listed here.
const kernel = {
  defineExtension: kernelEntries.defineExtension,
  hostCall: kernelEntries.hostCall,
  invokeLocal: kernelEntries.invokeLocal,
  invokeLocalSequential: kernelEntries.invokeLocalSequential,
  registerSocket: kernelEntries.registerSocket,
  log: kernelEntries.log,
  updateInterpretation: kernelEntries.updateInterpretation,
  registeredHooks: kernelEntries.registeredHooks,
  getAccountKvKey: kernelEntries.getAccountKvKey,
  sharedModules: kernelEntries.sharedModules,
  sharedVersions: kernelEntries.sharedVersions,
  claimBridge,
  bridge,
}

/// What a bundle below extension API 16 reaches as `__polo`: the same, plus
/// the names only an older SDK calls, none of which does what it did.
const OLDER_FORMS = "this extension was built with an SDK before 1.12.6, whose dialogs the app no longer opens: it needs rebuilding with a current one"
const olderKernel = {
  ...kernel,
  // An SDK before 1.12.6 opens a dialog through these, naming the extension
  // it is for as it likes. They refuse, and say why: a dialog opened here
  // would be nobody's, or whoever's the caller said. An SDK since uses the
  // entries each extension is handed at activation.
  registerDynamicForm: (_formId: string, _extensionKey: string, _hookObj: Record<string, unknown>) => {
    throw new Error(OLDER_FORMS)
  },
  unregisterDynamicForm: (_formId: string) => {},
  host: {
    showForm: (_form: FormDefinition, _state?: Record<string, any>, _extensionKey?: string): Promise<Record<string, any> | null> =>
      Promise.reject(new Error(OLDER_FORMS)),
  },
  // An SDK before 1.16 delivers a refused open's error and close itself,
  // through this name. The kernel has already delivered both, so this does
  // nothing: one that delivered would hand any bundle another extension's
  // socket.
  socketEvent: (_socketId: number, _eventJson: string) => {},
}

/// The extension API level whose SDK reaches the kernel as `__halo`. A bundle
/// below it — built with an SDK before 1.16 — reads `__polo`, which answers
/// with [olderKernel] once the first such bundle begins. A bundle built with
/// the app declares no level and needs no alias.
const HALO_GLOBAL_API = 16
let poloAliased = false

function aliasPoloFor(api: number | null): void {
  if (api !== null && api < HALO_GLOBAL_API) poloAliased = true
}

// Every bundle shares this realm. A writable `__halo`, or a kernel whose
// members can be reassigned, lets one bundle wrap another's traffic — host
// results, credentials included — and so does a rewritten or replaced
// `JSON`, which every message crosses. Neither name can be rebound, and
// `freezeRealm` at the end of this file freezes them through, with the rest
// of the realm's built-ins.
Object.freeze(JSON)
Object.defineProperty(globalThis, "JSON", { value: JSON, writable: false, configurable: false, enumerable: false })
// What `JSON.stringify` asks every object it writes, the kernel's messages
// included: a `toJSON` a bundle put on these prototypes would rewrite any of
// them — into a host call naming another extension, say. An object's own
// `toJSON` still works.
for (const prototype of [Object.prototype, Array.prototype]) {
  Object.defineProperty(prototype, "toJSON", { value: undefined, writable: false, configurable: false, enumerable: false })
}
Object.freeze(olderKernel.host)
Object.freeze(kernel.sharedModules)
Object.freeze(kernel.sharedVersions)
Object.freeze(kernel)
Object.freeze(olderKernel)
Object.defineProperty(globalThis, "__halo", { value: kernel, writable: false, configurable: false, enumerable: true })
// Defined now, before any bundle, and never configurable, even while it
// answers nothing: a name left free could be claimed by the first bundle to
// evaluate, and every older bundle after it would talk to that bundle's
// kernel instead.
Object.defineProperty(globalThis, "__polo", { get: () => (poloAliased ? olderKernel : undefined), configurable: false, enumerable: false })

// Route console.log to the host so extension debugging output is visible.
// One `console` for the realm, so its lines are attributed as the public
// `log` entry's are.
;(globalThis as Record<string, unknown>).console = {
  log: (...args: unknown[]) => logAs(currentBundleKey, args.map(String).join(" ")),
  warn: (...args: unknown[]) => logAs(currentBundleKey, "WARN " + args.map(String).join(" ")),
  error: (...args: unknown[]) => logAs(currentBundleKey, "ERROR " + args.map(String).join(" ")),
}

// Built-in runtime introspection: the Developer panel's "Active Extensions"
// listing calls this — versions live only in each bundle's defineExtension
// manifest, so the runtime is the one place they can be read from.
kernel.defineExtension({
  key: "kernel-info",
  name: "Kernel info",
  version: "0.0.1",
  onActivation({ registerHook }) {
    registerHook("runtime", {
      key: "kernel",
      hook: {
        listExtensions: async () =>
          Object.values(extensions)
            .filter((def) => activated.has(def.key))
            .map((def) => ({ key: def.key, name: def.name, version: def.version, description: def.description ?? null })),
        // What actually registered, as opposed to what a manifest's `hooks`
        // array claims. The two disagree exactly when something is wrong —
        // an activation that threw halfway, a hook whose key the namespacing
        // rule refused — which is what a caller asking this wants to see.
        // Methods are the hook object's own function-valued keys, in
        // registration order; anything else on it is configuration
        // (`sourceName`, `kvKey`, `scope`) and is not callable.
        listHooks: async () =>
          hooks.map((record) => ({
            category: record.category,
            key: record.key,
            extensionKey: record.extensionKey,
            priority: record.priority,
            methods: Object.keys(record.hook).filter((name) => typeof record.hook[name] === "function"),
          })),
        // The host's, for when the operator opens a very large operation or
        // leaves one: beside another operation's copy, a hundred thousand
        // contacts' copy outgrows the engine's memory ceiling.
        releaseLogCopies: async (args: { keep?: unknown }) => {
          logCopies.release(typeof args?.keep === "string" ? args.keep : "")
        },
      },
    })
  },
})

// Built-in bench hooks, used to measure pure bridge round-trip latency
// (echo) and JS compute throughput (spin) with no extension code involved.
kernel.defineExtension({
  key: "kernel-bench",
  name: "Kernel benchmarks",
  version: "0.0.1",
  onActivation({ registerHook }) {
    registerHook("bench", {
      key: "kernel",
      hook: {
        echo: async (args: unknown) => args,
        spin: async (args: { iterations?: number }) => {
          const n = args?.iterations ?? 1_000_000
          let acc = 0
          for (let i = 0; i < n; i++) acc = (acc + i * 31) % 1_000_003
          return { iterations: n, acc }
        },
      },
    })
  },
})

// Last, once everything above has put on the realm what it puts there — the
// app clock's Date, the number-format polyfill, `console`, the frozen `JSON`
// and the kernel's own globals — and before any bundle evaluates
// (docs/design/js-engine.md, "Frozen realm").
freezeRealm([kernel, olderKernel], [sharedModules.i18next])

log("kernel ready")
