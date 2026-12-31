// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// One bundle's `defineExtension` and `host`, and the identity they share:
// the calls the kernel bound to each of the bundle's extensions when it
// activated them. All shared state lives on the kernel singleton at
// globalThis.__halo; what is here is one tenant's, and none of it is module
// state. index.ts makes the one instance a bundle that carries its own copy
// of the SDK imports. A copy evaluated once for several bundles makes an
// instance for each, so no bundle's code can look up the calls bound to
// another's: with one map of them per module, whichever bundle activated
// last would be who every other bundle's `host` calls as.
//
// Not part of the package's surface: index.ts exports what an extension
// imports.

import type {
  DeviceLocation,
  MapBounds,
  FetchOptions,
  FetchResponse,
  JSONValue,
  ExtensionDefinition,
  LookupRow,
  CallMatchOptions,
  FoundLookupRow,
  FormDefinition,
  FormField,
  ResultMessage,
  SearchSettingsParams,
  SettingsSearchResult,
  StatusBarMessageParams,
  StatusBarProgressParams,
  StatusBarNoticeParams,
  FyiMessageParams,
  HostTheme,
  ThemeControlResult,
  ThemeLayerScope,
  ThemeOverride,
  BandAnnotation,
  VersionInfo,
  PanelRadioState,
  PanelRadioSpectrumSet,
  PanelRadioSet,
  PanelRadioTarget,
  PanelRadioResult,
  PanelRadioRaw,
  PanelRadioRawResult,
  ExtensionWebSocket,
  WebSocketOptions,
  CaptureOptions,
  CaptureStatus,
  ProtocolDestination,
  ProtocolListener,
  ProtocolListenOptions,
  ProtocolMessages,
  ProtocolName,
  ProtocolTransmits,
  ProtocolTransmitResults,
  HdxipPeer,
  ModemHandle,
  ModemKind,
  ModemOpenOptions,
  ModemState,
  ModemStream,
  ModemText,
  ModemDecode,
  ModemSlot,
  ModemTransmitOptions,
  ModemTransmitResult,
  ModemRange,
  ModemSpeed,
  ClusterLine,
  ClusterMatch,
  Spot,
  SpotMark,
  DraftPatch,
  LoggingDraft,
  LoggingSet,
  DraftSuggestion,
  AmplifierKey,
  StationEquipment,
  StationEquipmentResult,
  UpdateSettingResult,
  ViewLayoutList,
  LayoutControlResult,
  LayoutDocument,
  LayoutApplyResult,
  ClusterPostSpotRequest,
  ClusterReply,
  SuggestedQso,
  ClusterStatus,
  ClusterFilters,
  ClusterSpotFilter,
} from "./types.ts"
import type { PanelScenePatch } from "./panelScene.ts"

import { base64ToBytes, bytesToBase64 } from "./base64.ts"
import type { ComposableHookCategory } from "./hookCategories.ts"
import { createExtensionTimers } from "./timers.ts"

interface KernelApi {
  defineExtension(def: ExtensionDefinition): void
  hostCall(method: string, params: Record<string, unknown>): Promise<unknown>
  invokeLocal(
    category: ComposableHookCategory,
    method: string,
    args: unknown,
    online?: boolean,
    key?: string | null,
    forRefs?: unknown[] | null,
  ): Promise<{ key: string; ok: boolean; value?: unknown; error?: string }[]>
  invokeLocalSequential(
    category: ComposableHookCategory,
    method: string,
    initialArgs: unknown,
    fold: (args: unknown, hookResult: unknown, hookKey: string) => unknown,
    online?: boolean,
  ): Promise<{ key: string; ok: boolean; value?: unknown; error?: string }[]>
  log(message: string): void
  registerSocket(listener: (event: Record<string, unknown>) => unknown): number
  updateInterpretation(input: string, interpretation: Record<string, unknown>): void
  getAccountKvKey(extensionKey: string): string
  // The rest are on a kernel before extension API 16, and on `__polo`.
  /// Delivers a socket event, with the kernel's logging and its guard
  /// around the listener.
  socketEvent?(socketId: number, eventJson: string): void
  registerDynamicForm?(formId: string, extensionKey: string, hookObj: Record<string, unknown>): void
  unregisterDynamicForm?(formId: string): void
  host?: {
    showForm(form: FormDefinition, state?: Record<string, any>, extensionKey?: string): Promise<Record<string, any> | null>
  }
}

/// The kernel, as `__halo` — or as `__polo` on an app before extension API
/// 16, which is all such an app defines. A bundle built with this SDK that
/// declares an older level still runs there.
function kernel(): KernelApi {
  const g = globalThis as Record<string, unknown>
  const k = (g.__halo ?? g.__polo) as KernelApi | undefined
  if (!k) throw new Error("kernel not loaded; kernel.js must be evaluated before extension bundles")
  return k
}

/// Who one bundle's `host` calls as. Reached only by the `defineExtension`
/// that fills it and the `host` made from it.
///
/// [adoptTimers] is the `adopt` of the timers that `host` is made with
/// (sdk/src/timers.ts). Every type here is written out or taken from a
/// function, never given a name: a named one would be exported with the
/// package's types, for anyone to build on.
export function createIdentity(adoptTimers: ReturnType<typeof createExtensionTimers>["adopt"]) {
  let currentExtensionKey = "unknown"

  /// Privileged host-call functions handed over by the kernel at activation,
  /// one per extension this bundle defines ('pota' also defines
  /// 'pota-all-parks'). Identity params are injected by the kernel; the `ns`
  /// values `host` passes alongside are ignored fallbacks.
  const hostCalls: Record<string, (method: string, params: Record<string, unknown>) => Promise<unknown>> = {}

  /// The bound `showForm` handed over at activation beside [hostCalls]. On an
  /// app whose kernel hands none out, `host.showForm` falls back to the
  /// kernel's public entry, which takes the extension key from `key`.
  const showForms: Record<string, (form: FormDefinition, state: Record<string, unknown>) => Promise<Record<string, any> | null>> = {}

  /// The bound `log` handed over at activation beside [hostCalls], which
  /// writes a line under the extension's key. On an app whose kernel hands
  /// none out the line goes through the kernel's public entry, with the key
  /// written here.
  const logs: Record<string, (message: string) => void> = {}

  return {
    hostCalls,
    showForms,
    /// Writes [message] as the current extension's, for as long as the
    /// returned function is kept: a socket's failures are logged under the
    /// extension that opened it.
    logFn(): (message: string) => void {
      const bound = logs[currentExtensionKey] ?? Object.values(logs)[0]
      if (bound) return bound
      const key = currentExtensionKey
      return (message) => kernel().log(`[${key}] ${message}`)
    },
    /// The key of the extension this bundle defined last: the namespace its
    /// calls name, which the kernel overrides with the bound call's own.
    key: () => currentExtensionKey,
    defineExtension(def: ExtensionDefinition): void {
      currentExtensionKey = def.key
      kernel().defineExtension({
        ...def,
        // Called on the author's own object, as onActivation is below, so `this`
        // is the same object in all three: state kept on it at activation is there
        // to stop on hide.
        onShow: def.onShow && (() => def.onShow!()),
        onHide: def.onHide && (() => def.onHide!()),
        onActivation(api) {
          if (typeof api.hostCall === "function") hostCalls[def.key] = api.hostCall
          if (typeof api.showForm === "function") showForms[def.key] = api.showForm
          if (typeof api.log === "function") logs[def.key] = api.log
          adoptTimers(def.key, currentExtensionKey, api.timers)
          return def.onActivation(api)
        },
      })
    },
  }
}

/// The host's bound on the bytes one `host.sign` call signs (`kMaxSignBytes`
/// in app/lib/services/extensions/account_keys.dart), checked here too.
const MAX_SIGN_BYTES = 64 * 1024

/// The host's bound on one `host.randomBytes` call (`kMaxRandomBytes` in
/// packages/halo_extension_host/lib/src/engine_runtime.dart), checked here
/// too so a bad length throws at the caller.
const MAX_RANDOM_BYTES = 4096

/// The host's bound on a `host.fetch` request body (`kMaxFetchBodyBytes` in
/// packages/halo_extension_host/lib/src/fetch_policy.dart), checked here too
/// so an oversized body throws before it is encoded for the bridge.
const MAX_FETCH_BODY_BYTES = 16 * 1024 * 1024

/// The host's frame limit (`maxWebSocketFrameSize` in
/// packages/halo_extension_host/lib/src/extension_sockets.dart), checked here
/// too so an oversized send throws at the caller instead of failing into a log.
const MAX_FRAME_SIZE = 1024 * 1024

/// [match] as it crosses the bridge, where a `RegExp` cannot: its source
/// and flags.
function clusterMatchParams(match: ClusterMatch): (string | { source: string; flags: string })[] {
  return match.map((pattern) => (pattern instanceof RegExp ? { source: pattern.source, flags: pattern.flags } : pattern))
}

function utf8Length(text: string): number {
  let length = 0
  for (const ch of text) {
    const cp = ch.codePointAt(0)!
    length += cp < 0x80 ? 1 : cp < 0x800 ? 2 : cp < 0x10000 ? 3 : 4
  }
  return length
}

/// `host.webSocket`. [call] is captured once, so a socket's sends go out
/// under the identity that opened it whichever extension is current later.
function openWebSocket(
  call: (method: string, params: Record<string, unknown>) => Promise<unknown>,
  log: (message: string) => void,
  url: string,
  options?: WebSocketOptions,
): ExtensionWebSocket {
  let readyState: 0 | 1 | 2 | 3 = 0
  let protocol = ""
  const failed = (what: string) => (e: unknown) => log(`webSocket ${what} on ${url} failed: ${e instanceof Error ? e.message : String(e)}`)
  const socket: ExtensionWebSocket = {
    url,
    get readyState() {
      return readyState
    },
    get protocol() {
      return protocol
    },
    onopen: null,
    onmessage: null,
    onerror: null,
    onclose: null,
    send(data: string | ArrayBuffer | ArrayBufferView) {
      if (readyState !== 1) throw new Error("WebSocket is not open")
      let frame: Record<string, unknown>
      if (typeof data === "string") {
        if (data.length > MAX_FRAME_SIZE) throw new Error("WebSocket message too big")
        frame = { data }
      } else {
        const bytes = data instanceof ArrayBuffer ? new Uint8Array(data) : new Uint8Array(data.buffer, data.byteOffset, data.byteLength)
        if (bytes.length > MAX_FRAME_SIZE) throw new Error("WebSocket message too big")
        frame = { binary: bytesToBase64(bytes) }
      }
      call("webSocketSend", { socketId, ...frame }).catch(failed("send"))
    },
    close(code?: number, reason?: string) {
      // Checked here as well as by the host so a bad close throws at the
      // caller, as a browser's does, instead of leaving the socket "closing".
      if (code !== undefined && (!Number.isInteger(code) || (code !== 1000 && (code < 3000 || code > 4999)))) {
        throw new Error("close code must be 1000 or 3000-4999")
      }
      if (reason !== undefined && (typeof reason !== "string" || utf8Length(reason) > 123)) {
        throw new Error("close reason must be a string of at most 123 UTF-8 bytes")
      }
      if (readyState >= 2) return
      const before = readyState
      readyState = 2
      call("webSocketClose", { socketId, ...(code !== undefined ? { code } : {}), ...(reason !== undefined ? { reason } : {}) }).catch((e) => {
        // The host kept the socket, so "closing" would be a state no event
        // ever ends — and would refuse every send on a connection still up.
        if (readyState === 2) readyState = before
        failed("close")(e)
      })
    },
  }
  // A bundle built with this SDK can land in an app older than sockets, whose
  // kernel has no registry: say so, rather than a bare TypeError.
  if (typeof kernel().registerSocket !== "function") throw new Error("host.webSocket needs a newer version of HaLo")
  // Registered before the host is asked to connect, so no event can arrive
  // for an id nothing is listening on.
  const deliver = (event: Record<string, unknown>) => {
    switch (event.type) {
      case "open":
        // A close asked for while connecting keeps the socket closing.
        if (readyState !== 0) return
        readyState = 1
        protocol = String(event.protocol ?? "")
        return socket.onopen?.()
      case "message": {
        const data = typeof event.binary === "string" ? base64ToBytes(event.binary).buffer : String(event.data)
        return socket.onmessage?.({ data: data as string | ArrayBuffer })
      }
      case "error":
        return socket.onerror?.({ message: String(event.message ?? "") })
      case "close":
        readyState = 3
        return socket.onclose?.({ code: Number(event.code), reason: String(event.reason ?? ""), wasClean: event.wasClean === true })
    }
  }
  const socketId = kernel().registerSocket(deliver)
  call("webSocketOpen", { socketId, url, ...(options?.protocols ? { protocols: options.protocols } : {}) }).catch((e) => {
    // Refused before any connection existed, so the host will send nothing:
    // the events a browser gives a socket that failed to connect come from
    // the kernel from extension API 16, and from here before it, through the
    // kernel's `socketEvent` when it has one.
    if (readyState === 3) return
    const message = e instanceof Error ? e.message : String(e)
    const k = kernel()
    if (typeof k.socketEvent === "function") {
      k.socketEvent(socketId, JSON.stringify({ type: "error", message }))
      k.socketEvent(socketId, JSON.stringify({ type: "close", code: 1006, reason: "", wasClean: false }))
      return
    }
    // A handler that throws must not keep `close` from coming, or leave the
    // refusal unsaid.
    failed("open")(e)
    for (const event of [
      { type: "error", message },
      { type: "close", code: 1006, reason: "", wasClean: false },
    ]) {
      try {
        Promise.resolve(deliver(event)).catch(failed(`${event.type} handler`))
      } catch (err) {
        failed(`${event.type} handler`)(err)
      }
    }
  })
  return socket
}

/// `host.protocols.listen`. [call] is captured once, as a WebSocket's is, so
/// the listener closes under the identity that opened it.
function openProtocolListener<P extends ProtocolName>(
  call: (method: string, params: Record<string, unknown>) => Promise<unknown>,
  log: (message: string) => void,
  protocol: P,
  options: ProtocolListenOptions,
): ProtocolListener<ProtocolMessages[P]> {
  const failed = (what: string) => (e: unknown) =>
    log(`protocols: ${what} on ${protocol} ${options.port} failed: ${e instanceof Error ? e.message : String(e)}`)
  let closed = false
  const listener: ProtocolListener<ProtocolMessages[P]> = {
    protocol,
    port: options.port,
    ...(options.group !== undefined ? { group: options.group } : {}),
    onmessage: null,
    onerror: null,
    onclose: null,
    close() {
      if (closed) return
      closed = true
      call("protocolClose", { socketId }).catch(failed("close"))
    },
  }
  if (typeof kernel().registerSocket !== "function") throw new Error("host.protocols needs a newer version of HaLo")
  // Registered before the app is asked to listen, so no message can arrive
  // for an id nothing is listening on. The kernel turns a refusal into an
  // `error` and a `close`, as it does a WebSocket's.
  const socketId = kernel().registerSocket((event: Record<string, unknown>) => {
    switch (event.type) {
      case "message":
        if (closed) return
        return listener.onmessage?.(event.message as ProtocolMessages[P], { address: String(event.sender ?? ""), port: Number(event.senderPort ?? 0) })
      case "error":
        return listener.onerror?.({ message: String(event.message ?? "") })
      case "close":
        closed = true
        return listener.onclose?.()
    }
  })
  call("protocolListen", {
    socketId,
    protocol,
    port: options.port,
    ...(options.group !== undefined ? { group: options.group } : {}),
    ...(options.advertise !== undefined ? { advertise: options.advertise } : {}),
  }).catch(failed("listen"))
  return listener
}

/// `host.modems.open`. [call] is captured once, as a protocol listener's
/// is, so the handle closes and steers under the identity that opened it.
function openModem(
  call: (method: string, params: Record<string, unknown>) => Promise<unknown>,
  log: (message: string) => void,
  kind: ModemKind,
  options?: ModemOpenOptions,
): ModemHandle {
  // `closed` once the extension closes it or the app does; `ended` once
  // `onclose` has run, which it does once whichever way the handle ends.
  let closed = false
  let ended = false
  const end = () => {
    if (ended) return
    ended = closed = true
    handle.onclose?.()
  }
  const failed = (what: string, e: unknown) => {
    const message = e instanceof Error ? e.message : String(e)
    log(`modems: ${what} ${kind} failed: ${message}`)
    return message
  }
  const live = (method: string, params: Record<string, unknown>) =>
    closed ? Promise.reject(new Error(`modems: ${kind} is closed`)) : call(method, { socketId, ...params })
  const handle: ModemHandle = {
    kind,
    onstate: null,
    onstream: null,
    ontext: null,
    ondecode: null,
    onslot: null,
    onstop: null,
    onerror: null,
    onclose: null,
    async track(options: { audioHz: number }) {
      return ((await live("modemTrack", { audioHz: options.audioHz })) as number | null) ?? null
    },
    async search() {
      await live("modemSearch", {})
    },
    async transmit(message: string, options?: ModemTransmitOptions) {
      return (await live("modemTransmit", { message, ...options })) as ModemTransmitResult
    },
    async stop() {
      await live("modemStop", {})
    },
    async setRange(range: ModemRange) {
      await live("modemSetRange", { ...range })
    },
    async setMinSnr(minSnr: number | null) {
      await live("modemSetMinSnr", { minSnr })
    },
    async setSpeed(speed: ModemSpeed | null) {
      await live("modemSetSpeed", { speed })
    },
    async setHints(words: string[]) {
      await live("modemSetHints", { words })
    },
    close() {
      if (closed) return
      closed = true
      // Refused, the app sends no `close`: ended here, as `onclose` promises.
      call("modemClose", { socketId }).catch((e) => {
        failed("close", e)
        end()
      })
    },
  }
  if (typeof kernel().registerSocket !== "function") throw new Error("host.modems needs a newer version of HaLo")
  // Registered before the app is asked to open, so no event can arrive for
  // an id nothing is listening on.
  const socketId = kernel().registerSocket((event: Record<string, unknown>) => {
    const { type, ...fields } = event
    switch (type) {
      case "state":
        return closed ? undefined : handle.onstate?.(fields as unknown as ModemState)
      case "stream":
        return closed ? undefined : handle.onstream?.(fields as unknown as ModemStream)
      case "text":
        return closed ? undefined : handle.ontext?.(fields as unknown as ModemText)
      case "decode":
        return closed ? undefined : handle.ondecode?.(fields as unknown as ModemDecode)
      case "slot":
        return closed ? undefined : handle.onslot?.(fields as unknown as ModemSlot)
      case "stop":
        return closed ? undefined : handle.onstop?.()
      case "error":
        return closed ? undefined : handle.onerror?.({ message: String(event.message ?? "") })
      case "close":
        return end()
    }
  })
  // The kernel turns a refusal into an `error` and a `close` before this
  // runs; one that does not know the method, an app older than API 35's,
  // leaves the handle to say so itself.
  const { radio, fromKHz, toKHz, maxStreams } = options ?? {}
  const opening = Object.fromEntries(Object.entries({ radio, fromKHz, toKHz, maxStreams }).filter(([, value]) => value !== undefined))
  call("modemOpen", { socketId, kind, ...opening }).catch((e) => {
    const message = failed("open", e)
    if (ended) return
    if (!closed) handle.onerror?.({ message })
    end()
  })
  return handle
}

/// Cross-extension composition inside the runtime (no bridge round-trip).
/// Only the data categories in COMPOSABLE_CATEGORIES can be invoked; the
/// kernel rejects any other, whatever SDK a bundle was built with.
export const hooks = {
  /// EVERY hook in the category — including the CALLER's own. A hook that
  /// delegates within its own category therefore re-enters itself; use
  /// `invokeOne` when you know which extension you want.
  invokeAll(category: ComposableHookCategory, method: string, args: unknown, online?: boolean) {
    return kernel().invokeLocal(category, method, args, online)
  },

  /// One named extension's hook.
  ///
  /// Prefer this over filtering `invokeAll`'s results for the key you wanted.
  /// A contest's `generateExport` delegating the ADIF build is exactly the
  /// recursive shape described above, and loops forever through `invokeAll`.
  invokeOne(category: ComposableHookCategory, key: string, method: string, args: unknown, online?: boolean) {
    return kernel().invokeLocal(category, method, args, online, key)
  },

  /// Like `invokeAll`, but only the hooks of the extensions that answer for one
  /// of [refs] — for each, those holding the strongest `ref:<type>` claim on it
  /// (a `ref:<type>/<code>` prefix beats the bare type) — plus, for
  /// `adifFields`, any whose manifest sets `adifFieldsScope: "always"`.
  /// For a fan-out over programs that must leave out the ones a contact has
  /// nothing to do with, as the full ADIF export does.
  invokeForRefs(category: ComposableHookCategory, method: string, args: unknown, refs: unknown[], online?: boolean) {
    return kernel().invokeLocal(category, method, args, online, null, refs)
  },

  /// Like `invokeAll`, but calls hooks one at a time in priority order,
  /// threading each result into the next call's args via `fold` — needed
  /// when later hooks must see earlier hooks' contributions.
  invokeAllSequential(
    category: ComposableHookCategory,
    method: string,
    initialArgs: unknown,
    fold: (args: unknown, hookResult: unknown, hookKey: string) => unknown,
    online?: boolean,
  ) {
    return kernel().invokeLocalSequential(category, method, initialArgs, fold, online)
  },
}

/// One bundle's `host`, calling as [identity], with the four timer calls of
/// [timers].
export function createHost(
  identity: ReturnType<typeof createIdentity>,
  timers: Pick<ReturnType<typeof createExtensionTimers>, "setTimeout" | "setInterval" | "clearTimeout" | "clearInterval">,
) {
  /// The bound call for the currently-active extension key, falling back to
  /// any this bundle holds (a bundle's sub-extensions share its identity
  /// prefix), then to the public kernel surface (which refuses
  /// identity-bearing methods — only reachable before activation).
  function hostCallFn(): (method: string, params: Record<string, unknown>) => Promise<unknown> {
    const bound = identity.hostCalls[identity.key()] ?? Object.values(identity.hostCalls)[0]
    if (bound) return bound
    return (method, params) => kernel().hostCall(method, params)
  }

  const host = {
    async listRadios(): Promise<PanelRadioState[]> {
      return (await hostCallFn()("listRadios", {})) as PanelRadioState[]
    },
    /**
     * `id` is a radio's id, or `"A"` / `"B"` for a logging set's radio; omitted, the logging radio.
     * `scope` (API 31), an SDR's id: the radio as drawn through that SDR, its `spectrum` the SDR's.
     * From API 35 either may be an address by role (`set:B`, `tag:left`, `radio#2`); every call
     * that takes an `id` takes one.
     */
    async readRadio(id?: string, options?: { scope?: string }): Promise<PanelRadioState | null> {
      return (await hostCallFn()("readRadio", { ...(id ? { id } : {}), ...(options?.scope ? { scope: options.scope } : {}) })) as PanelRadioState | null
    },
    async setRadioConnection(args: PanelRadioTarget & { connected: boolean }): Promise<PanelRadioResult> {
      return (await hostCallFn()("setRadioConnection", { ...args })) as PanelRadioResult
    },
    /** Sets frequency, mode, power, keyer speed, tuner, passband and antennas. Needs `requiresRadioWrite` and extension API 7. */
    async setRadio(args: PanelRadioSet): Promise<PanelRadioResult> {
      return (await hostCallFn()("setRadio", { ...args })) as PanelRadioResult
    },
    /** @deprecated `setRadio`'s name through extension API 6, still answered by newer hosts. */
    async tuneRadio(args: PanelRadioSet): Promise<PanelRadioResult> {
      return (await hostCallFn()("tuneRadio", { ...args })) as PanelRadioResult
    },
    /** Changes the radio's scope. Needs `requiresRadioWrite` and extension API 6; the result's state reports what the radio took. */
    async setRadioSpectrum(args: PanelRadioSpectrumSet): Promise<PanelRadioResult> {
      return (await hostCallFn()("setRadioSpectrum", { ...args })) as PanelRadioResult
    },
    /** Keys `text` on the logging radio's key, as the keyer area does. Needs `requiresRadioWrite` and extension API 7. */
    async sendRadioCw(args: PanelRadioTarget & { text: string }): Promise<PanelRadioResult> {
      return (await hostCallFn()("sendRadioCw", { ...args })) as PanelRadioResult
    },
    /** Plays one of `keying.voiceMemories` once — never repeating. Needs `requiresRadioWrite` and extension API 7. */
    async playRadioVoice(args: PanelRadioTarget & { memory: number }): Promise<PanelRadioResult> {
      return (await hostCallFn()("playRadioVoice", { ...args })) as PanelRadioResult
    },
    /** Keys or unkeys the logging radio's PTT through the app's own latch. Needs `requiresRadioWrite` and extension API 7. */
    async setRadioPtt(args: PanelRadioTarget & { on: boolean }): Promise<PanelRadioResult> {
      return (await hostCallFn()("setRadioPtt", { ...args })) as PanelRadioResult
    },
    /** Stops all CW, voice and PTT the app is keying, and a tune it started (extension API 9), as Escape does. Needs `requiresRadioWrite` and extension API 7. */
    async stopRadioTransmit(args: PanelRadioTarget): Promise<PanelRadioResult> {
      return (await hostCallFn()("stopRadioTransmit", { ...args })) as PanelRadioResult
    },
    /**
     * Opens the logging radio's settings dialog, its CAT control among them, as the app's Radio panel's tune icon does;
     * any other radio answers `unsupported`. Only while `panel.onEvent` answers a click. Needs `requiresRadioWrite`
     * and extension API 36.
     */
    async showRadioSettings(args: PanelRadioTarget): Promise<PanelRadioResult> {
      return (await hostCallFn()("showRadioSettings", { ...args })) as PanelRadioResult
    },
    /** The station's antenna switches and rotators, and from extension API 32 its amplifiers. `requiresRadioRead`; extension API 23. */
    async listEquipment(): Promise<StationEquipment[]> {
      return (await hostCallFn()("listEquipment", {})) as StationEquipment[]
    },
    /** Routes a switch's `port` to its `antenna`, by the switch's own keys. `requiresRadioWrite`; extension API 23. */
    async setAntenna(args: { id: string; port: string; antenna: string }): Promise<StationEquipmentResult> {
      return (await hostCallFn()("setAntenna", { ...args })) as StationEquipmentResult
    },
    /** Turns a rotator, in true degrees; the device's limits may turn it elsewhere, which `state.target` says. `requiresRadioWrite`; extension API 23. */
    async setRotator(args: { id: string; azimuth: number; elevation?: number }): Promise<StationEquipmentResult> {
      return (await hostCallFn()("setRotator", { ...args })) as StationEquipmentResult
    },
    /** Stops a rotator where it is. Never paced. `requiresRadioWrite`; extension API 23. */
    async stopRotator(args: { id: string }): Promise<StationEquipmentResult> {
      return (await hostCallFn()("stopRotator", { ...args })) as StationEquipmentResult
    },
    /**
     * Presses one of an amplifier's front-panel keys (`key`), or switches it on or off (`power`); exactly one
     * of the two. `requiresRadioWrite`; extension API 32.
     */
    async setAmplifier(args: { id: string; key: AmplifierKey } | { id: string; power: boolean }): Promise<StationEquipmentResult> {
      return (await hostCallFn()("setAmplifier", { ...args })) as StationEquipmentResult
    },
    /** Connects or disconnects an antenna switch, a rotator or an amplifier (extension API 32), as the station's own plug does. `requiresRadioWrite`; extension API 23. */
    async setEquipmentConnection(args: { id: string; connected: boolean }): Promise<StationEquipmentResult> {
      return (await hostCallFn()("setEquipmentConnection", { ...args })) as StationEquipmentResult
    },
    /**
     * Writes any command in the radio's own protocol — one that transmits included — and collects the
     * reply for `replyMs`. Needs `requiresRadioRaw` and extension API 11.
     */
    async sendRadioRaw(args: PanelRadioRaw): Promise<PanelRadioRawResult> {
      return (await hostCallFn()("sendRadioRaw", { ...args })) as PanelRadioRawResult
    },
    /** The app's DX cluster connection, as Settings shows it. Needs `requiresClusterRead` and extension API 10. */
    async clusterStatus(): Promise<ClusterStatus> {
      return (await hostCallFn()("clusterStatus", {})) as ClusterStatus
    },
    /**
     * The node's recent lines after `after`, oldest first, at most `limit` of the newest — of those
     * `match` finds something in, where given (extension API 21). Needs `requiresClusterRead` and
     * extension API 10.
     */
    async clusterLines(args: { after?: number; limit?: number; match?: ClusterMatch } = {}): Promise<ClusterLine[]> {
      const { match, ...rest } = args
      return (await hostCallFn()("clusterLines", { ...rest, ...(match ? { match: clusterMatchParams(match) } : {}) })) as ClusterLine[]
    },
    /**
     * Connects if need be and delivers every new line to this extension's `cluster` hook until
     * `clusterUnsubscribe` — only those `match` finds something in, where given (extension API 21).
     * `filter` asks the node to send at least those spots, and fewer of the rest (extension API 32).
     * Subscribing again replaces `match` and `filter`, leaving out either one dropping it. Needs `requiresClusterRead` and extension API 10.
     */
    async clusterSubscribe(args: { match?: ClusterMatch; filter?: ClusterSpotFilter } = {}): Promise<ClusterStatus> {
      return (await hostCallFn()("clusterSubscribe", {
        ...(args.match ? { match: clusterMatchParams(args.match) } : {}),
        ...(args.filter ? { filter: args.filter } : {}),
      })) as ClusterStatus
    },
    async clusterUnsubscribe(): Promise<ClusterStatus> {
      return (await hostCallFn()("clusterUnsubscribe", {})) as ClusterStatus
    },
    /** Posts a spot, logged in as the operator. Needs `requiresClusterSpot` and extension API 10. */
    async clusterPostSpot(args: ClusterPostSpotRequest): Promise<ClusterReply> {
      return (await hostCallFn()("clusterPostSpot", { ...args })) as ClusterReply
    },
    /** Sends any one command line, in the operator's name. Needs `requiresClusterCommand` and extension API 10. */
    async clusterSend(command: string): Promise<ClusterReply> {
      return (await hostCallFn()("clusterSend", { command })) as ClusterReply
    },
    /**
     * Puts a station into the logging fields of the operation in front, as tapping its spot in the
     * Spots Panel does — call, frequency, band, mode and references; nothing else of `qso` is used.
     * With `operationUuid` (a panel's `operation.uuid`), only that operation's: `accepted` is false
     * when it is not the one in front, or none is open. It tunes the radio as a tap does, so it needs
     * `requiresRadioWrite`, and it is refused outside the extension's own panel `onEvent`. Extension
     * API 12.
     */
    async suggestQso(args: { qso: SuggestedQso; operationUuid?: string }): Promise<{ accepted: boolean }> {
      return (await hostCallFn()("suggestQso", { ...args })) as { accepted: boolean }
    },

    /// Changes the QSO the operator is composing in the operation in front —
    /// `operationUuid`'s only, when given; pass `args.operation.uuid` from an
    /// assistant's `observe`. The patch is laid over the fields as they stand:
    /// a map merges key by key (`{ their: { sent: "599" } }` leaves the call),
    /// `null` clears a field, anything else (a list of `refs` included)
    /// replaces it whole. With `replace: true` it is a new contact instead, as
    /// tapping a spot starts one, and needs `their.call`. A field of the wrong
    /// kind rejects, naming it (`notes: 42`, a `their` that is not an object, a
    /// ref with no `type` or a nested value, a grid that is no locator, a `lat`
    /// without its `lon`); a number written as text is taken as the number. Any field, the call included, whatever the operator is
    /// doing: needs `requiresDraftWrite`, and `requiresRadioWrite` as well for
    /// `freq`, `band` or `mode`, which move the radio. `set` (API 35) names
    /// the logging set, `A` or SO2R's `B`; left out, the set the keyboard is
    /// in. `accepted` is false with no such operation open, an existing QSO
    /// open for editing in its place, or `B` named while SO2R is off.
    /// Extension API 22.
    async updateDraft(patch: DraftPatch, options: { replace?: boolean; operationUuid?: string; set?: LoggingSet } = {}): Promise<{ accepted: boolean }> {
      return (await hostCallFn()("updateDraft", { patch, ...options })) as { accepted: boolean }
    },

    /// Logs `qso` into the operation in front, `operationUuid`'s only when
    /// given, as the operator's Log button does. While the logging fields
    /// still hold that contact (the same call, and the band, mode, reports and grid it
    /// names) they are what is logged, so what the operator added to them goes
    /// in too, and a contact they refuse (an exchange a contest still wants)
    /// stays in them; otherwise it is logged on its own, beside whatever the
    /// fields hold. Needs `their.call`; its fields are read as `updateDraft`
    /// reads a patch, and `startAtMillis`, when left out, is now. With `set`,
    /// only that logging set's fields are asked, and `B` while SO2R is off
    /// logs nothing. `logged` is false when nothing was written. Needs
    /// `requiresLogWrite`. Extension API 35.
    async logQso(qso: DraftPatch, options: { operationUuid?: string; set?: LoggingSet } = {}): Promise<{ logged: boolean }> {
      return (await hostCallFn()("logQso", { qso, ...options })) as { logged: boolean }
    },

    /// The new contact a logging set holds in the operation in front,
    /// `operationUuid`'s only when given: `set`'s, `A` or SO2R's `B`, or with
    /// none the set the keyboard is in. Answers which set it read and its
    /// contact as it would be logged, `qso` null while its fields hold
    /// nothing; `null` with no such operation open, a logged QSO open for
    /// editing, or `B` named while SO2R is off. Extension API 35.
    async getDraft(options: { set?: LoggingSet; operationUuid?: string } = {}): Promise<LoggingDraft | null> {
      return (await hostCallFn()("getDraft", { ...options })) as LoggingDraft | null
    },

    /// Changes the scene a placement shows, now, with no render: `patch`
    /// applied to the scene its last render, event answer or update left —
    /// a spot arriving on a socket, a marker moved. `instanceId` is the
    /// placement's, from its render args. True when the app applied it; false
    /// when it shows no scene from this placement to apply it to, in which
    /// case it renders the panel again. Refused, and not applied, when a step
    /// cannot apply. Extension API 25.
    async updateScene(instanceId: string, patch: PanelScenePatch): Promise<boolean> {
      return (await hostCallFn()("updateScene", { instanceId, patch })) === true
    },

    /// Opens one of your own panels, by its descriptor's `key`, in a pane over
    /// the view in front, as the app opens its own detail panes. It renders and
    /// answers events as a placed pane does, under an `instanceId` of its own,
    /// and an event answer's `close: true` closes it. Only from your panel's
    /// `onEvent` answering a click; a command opens one with its `showPanel`
    /// action. Answers at once, `accepted` or a refusal: `invalid` for no panel
    /// of yours by that key, `open` while it is already open, `busy` while
    /// another extension's dialog is up, `unavailable` with no view to open it
    /// over. Shares the dialog surface
    /// and budget with `showForm`. Extension API 35.
    async showPanel(args: { panel: string; title?: string }): Promise<{ accepted: boolean; reason?: "invalid" | "open" | "busy" | "unavailable" }> {
      return (await hostCallFn()("showPanel", { ...args })) as { accepted: boolean; reason?: "invalid" | "open" | "busy" | "unavailable" }
    },

    /// Shows a placement of your own panel full size, as the operator's double
    /// tap on its title does, or with `show: false` puts it back. `instanceId`
    /// is the placement's, from its render args. Showing is only from your
    /// panel's `onEvent` answering a click; a command shows one with its
    /// `showFullSize` action. Refused `missing` when no view in front shows
    /// it, `editing` while its layout is being edited, `busy` while the
    /// operator has another pane full size, and `unexpandable` for a panel
    /// declared `expandable: false`. Extension API 35.
    async showFullSize(instanceId: string, show = true): Promise<{ accepted: boolean; reason?: "missing" | "editing" | "busy" | "unexpandable" }> {
      return (await hostCallFn()("showFullSize", { instanceId, show })) as { accepted: boolean; reason?: "missing" | "editing" | "busy" | "unexpandable" }
    },

    /// The contacts the call being typed could be, offered on the line under
    /// the call info: the operator picks one with a tap or Alt-Y, which lays
    /// its `qso` over the contact. `forCall` is the call field's text the list
    /// was made for, `args.qso.their.call` in an assistant's `observe`; the
    /// list shows only while the field reads it, or a call picked from it, so
    /// one left behind by typing on is never shown. At most ten drafts, in the
    /// order you would have the operator read them: the line shows as many as
    /// fit, from the first. Each extension keeps one list per operation,
    /// `operationUuid`'s or the one in front's, and an empty list takes yours
    /// down; the newest made for what the field reads is the one shown.
    /// `accepted` is false when no such operation is open. Needs
    /// `requiresDraftWrite`. Extension API 25.
    draftSuggestions: {
      async post(params: { forCall: string; drafts: DraftSuggestion[]; operationUuid?: string }): Promise<{ accepted: boolean }> {
        return (await hostCallFn()("draftSuggestionsPost", params)) as { accepted: boolean }
      },

      /// Takes your list down.
      async clear(options: { operationUuid?: string } = {}): Promise<void> {
        await hostCallFn()("draftSuggestionsClear", options)
      },
    },

    async fetch(url: string, options?: FetchOptions): Promise<FetchResponse> {
      const { body, ...rest } = options ?? {}
      if (rest.redirect !== undefined && rest.redirect !== "follow" && rest.redirect !== "error") {
        throw new TypeError(`fetch redirect must be "follow" or "error"`)
      }
      // A byte body or `redirect` goes as `fetchStrict`: an app older than API
      // 29 reads neither, and would send no body or follow the redirect without
      // a word; it knows no `fetchStrict`, and refuses the call instead.
      const call = rest.redirect === undefined ? "fetch" : "fetchStrict"
      if (body === undefined || body === null || typeof body === "string") {
        if (typeof body === "string" && utf8Length(body) > MAX_FETCH_BODY_BYTES) throw new RangeError(`fetch body is more than ${MAX_FETCH_BODY_BYTES} bytes`)
        return (await hostCallFn()(call, { url, ...options })) as FetchResponse
      }
      if (!ArrayBuffer.isView(body)) throw new TypeError("fetch body must be a string or a Uint8Array")
      // Only the view's own slice: a subarray shares its parent's whole buffer.
      const bytes = new Uint8Array(body.buffer, body.byteOffset, body.byteLength)
      if (bytes.length > MAX_FETCH_BODY_BYTES) throw new RangeError(`fetch body is more than ${MAX_FETCH_BODY_BYTES} bytes`)
      return (await hostCallFn()("fetchStrict", { url, ...rest, bodyBase64: bytesToBase64(bytes) })) as FetchResponse
    },

    /// A WebSocket to a host the manifest's `webSockets` lists — see
    /// `ExtensionWebSocket`. Returns at once, connecting, as a browser's does.
    webSocket(url: string, options?: WebSocketOptions): ExtensionWebSocket {
      return openWebSocket(hostCallFn(), identity.logFn(), url, options)
    },

    /// The network protocols the app speaks: listen for one's messages on a
    /// port, or transmit one to the local network, as the manifest's
    /// `protocols` grants. Extension API 31.
    protocols: {
      /// Returns at once, listening; see `ProtocolListener`.
      listen<P extends ProtocolName>(protocol: P, options: ProtocolListenOptions): ProtocolListener<ProtocolMessages[P]> {
        return openProtocolListener(hostCallFn(), identity.logFn(), protocol, options)
      },
      /// Resolves once the datagram is sent, or for `hdxip` once the peer
      /// has answered, with its answer; rejects for a message the protocol
      /// cannot say, or an address off the local network.
      async transmit<P extends keyof ProtocolTransmits>(
        protocol: P,
        message: ProtocolTransmits[P],
        to: ProtocolDestination,
      ): Promise<ProtocolTransmitResults[P]> {
        const where =
          "url" in to
            ? { url: to.url, ...(to.authorization !== undefined ? { authorization: to.authorization } : {}) }
            : { address: to.address, port: to.port, ...(to.transport !== undefined ? { transport: to.transport } : {}) }
        return (await hostCallFn()("protocolTransmit", { protocol, message, ...where })) as ProtocolTransmitResults[P]
      },
      /// The programs advertising `hdxip` on the local network, after a
      /// couple of seconds of looking: none on the web. Under the manifest's
      /// `protocols.hdxip` "transmit". Extension API 35.
      async discover(protocol: "hdxip"): Promise<HdxipPeer[]> {
        return ((await hostCallFn()("protocolDiscover", { protocol })) as HdxipPeer[] | null) ?? []
      },
    },

    /// The app's own modems on a radio's receive audio: CW, RTTY, FT8 and
    /// FT4, under the manifest's `requiresRadioRead`. One per radio and kind,
    /// shared with the Signals pane and every other extension reading it.
    /// And a `cwSkimmer` or `rttySkimmer` on the radio's IQ, the handle's own.
    /// Extension API 35.
    modems: {
      /// Returns at once, opening; see `ModemHandle`.
      open(kind: ModemKind, options?: ModemOpenOptions): ModemHandle {
        return openModem(hostCallFn(), identity.logFn(), kind, options)
      },

      /// The kind a radio's mode and dial call for, as the app's band plan
      /// reads them: `ft8` or `ft4` on an upper sideband or data mode in their
      /// windows, `rtty` in RTTY and the other data modes, `cw` in every other.
      /// `radio` as `open` takes it; omitted, Radio A. Null while the radio has
      /// not said both its mode and its dial, as it is connecting.
      async kindFor(radio?: string): Promise<ModemKind | null> {
        return ((await hostCallFn()("modemKindFor", radio ? { radio } : {})) as ModemKind | null) ?? null
      },
    },

    /// The contacts a listener integration hears, for the app's captured
    /// QSOs, under the manifest's `requiresCapture`; `integrationKey` is one
    /// of your listener integrations, switched on. Extension API 32.
    captures: {
      /// Resolves once the app has taken the contact: one under a key already
      /// captured, by any listener, is that capture. Rejects for one with no
      /// `their.call` or no `startAtMillis`.
      async add(integrationKey: string, qso: Record<string, JSONValue>, options?: CaptureOptions): Promise<void> {
        await hostCallFn()("captureAdd", { integrationKey, qso, ...options })
      },
      /// The program changed the contact you added under `dedupeKey`, or the
      /// app did when it listened for a protocol you listen to itself: one still waiting
      /// becomes `qso`, and one in a log takes the fields the program changed,
      /// keeping what the operator added since. Resolves false when there is
      /// none under that key, and for one that came from another address than
      /// the message you are handling, unless the operator switched that
      /// address on: call it from `onmessage`, before you await anything.
      async replace(integrationKey: string, dedupeKey: string, qso: Record<string, JSONValue>): Promise<boolean> {
        return (await hostCallFn()("captureReplace", { integrationKey, dedupeKey, qso })) === true
      },
      /// The program deleted the contact you added under `dedupeKey`, or the
      /// app did when it listened for a protocol you listen to itself: one still waiting
      /// is dropped, and one in a log is deleted there. Resolves false as
      /// `replace` does, and is called where it is.
      async delete(integrationKey: string, dedupeKey: string): Promise<boolean> {
        return (await hostCallFn()("captureDelete", { integrationKey, dedupeKey })) === true
      },
      /// Whether you hear the program, for the integration's row in the Listen
      /// for Other Apps dialog.
      async status(integrationKey: string, status: CaptureStatus): Promise<void> {
        await hostCallFn()("captureStatus", { integrationKey, ...status })
      },
    },

    async kvGet(key: string): Promise<JSONValue | null> {
      return (await hostCallFn()("kvGet", { ns: identity.key(), key })) as JSONValue | null
    },

    /// The device's current GPS position, or null when location is
    /// unavailable, denied, or off — for a command (e.g. WEATHER) that needs a
    /// location fix and has no operation grid to fall back to. May prompt the
    /// user for location permission the first time it's called.
    async getLocation(): Promise<DeviceLocation | null> {
      return (await hostCallFn()("getLocation", {})) as DeviceLocation | null
    },

    /// Read-only build identity — platform, edition, version, build number,
    /// git sha — for a command (REPORT) that needs to say exactly what build it
    /// ran on. `buildNumber` is null on Dev; see VersionInfo.
    async getVersionInfo(): Promise<VersionInfo> {
      return (await hostCallFn()("getVersionInfo", {})) as VersionInfo
    },

    /// The app's settings, read-only: resolved core values (theme, locale,
    /// units, logging toggles, bands/modes, privacy consents, the active
    /// profile's operatorCall, ...) plus this extension's settings groups
    /// under `extensions`, and no other extension's. Never includes credentials or accounts — those
    /// live in the platform keychain via the account hook system, not in
    /// settings.
    async getSettings(): Promise<Record<string, JSONValue>> {
      return (await hostCallFn()("getSettings", {})) as Record<string, JSONValue>
    },

    /// Writes settings into THIS extension's own group (read back as
    /// `extensions.extension_<key>` in getSettings). The namespace
    /// is injected here — core settings and other extensions' groups are not
    /// writable.
    async setSettings(values: Record<string, JSONValue>): Promise<void> {
      await hostCallFn()("setSettings", { ns: identity.key(), values })
    },

    /// Resolves what a SET/SHOW/HIDE command names against the app's settings.
    ///
    /// The catalog it searches is built from the app's declarative settings
    /// registry, so it reaches the app's settings and the calling extension's
    /// own, never another extension's, and respects the same `devMode`,
    /// `environment` and `visibleWhen` visibility rules as the settings
    /// screen. None of that data — option lists, current values, commit routing
    /// — exists on this side of the bridge, which is why the settings commands
    /// ask rather than carrying their own list.
    ///
    /// `kind` narrows the search: `'show'`/`'hide'` reach only visibility
    /// toggles and derive their own value from the verb, so `value` is for
    /// `'set'` only. Never rejects: an unmatched query answers `{found: false}`,
    /// which is the normal state of a half-typed command.
    async searchSettings(params: SearchSettingsParams): Promise<SettingsSearchResult> {
      return (await hostCallFn()("searchSettings", { ...params })) as SettingsSearchResult
    },

    /// Sets the setting `key` names — the key `searchSettings` answers with —
    /// to `value`, on the extension's own initiative: `true`/`false` for a
    /// switch, an option's value for a choice, a number, or text. The operator
    /// is told on the status bar. Needs `requiresSettingsWrite`. Extension API 23.
    async updateSetting(args: { key: string; value: JSONValue }): Promise<UpdateSettingResult> {
      return (await hostCallFn()("updateSetting", { ...args })) as UpdateSettingResult
    },

    async kvSet(key: string, value: JSONValue): Promise<void> {
      await hostCallFn()("kvSet", { ns: identity.key(), key, value })
    },

    /// Keeps [value] in the platform's secure storage under [key], for this
    /// extension alone, and `null` removes it: for what the operator enters
    /// that must not sit in plain settings, such as an API key. Hooks read it
    /// back on `ctx.keychain` from their next call. At most 10 keys, each key
    /// and its JSON at most 4,096 characters; rejects past either, and where
    /// secure storage cannot be written. Extension API 31.
    async keychainSet(key: string, value: JSONValue): Promise<void> {
      await hostCallFn()("keychainSet", { key, value })
    },

    async setAccountSession(session: Record<string, string>): Promise<void> {
      const kvKey = kernel().getAccountKvKey(identity.key())
      await hostCallFn()("setAccountSession", { ns: identity.key(), kvKey, session })
    },

    /// Presents a ResultMessage imperatively — for hooks whose results can't
    /// carry a `userMessage` (e.g. a lookup hitting an auth error). Hooks
    /// that CAN return one (spots posting) should prefer that instead. A
    /// `dialog` shares the one dialog surface with `showForm` under the same
    /// budget (AGENTS.md), opening when the surface is free; the call answers
    /// at once, so a hook may await it.
    async showMessage(message: ResultMessage): Promise<void> {
      await hostCallFn()("showMessage", { ...message, ns: identity.key() })
    },

    /// Looks up a string from the app's own translations (app/lib/i18n/
    /// {en,es}.i18n.json) by its dot-path key (e.g. "settings.theme.title"),
    /// in whatever locale is currently active — there's no separate
    /// extension-i18n system, this is the same source of truth the rest of
    /// the app reads via its generated `t[key]` lookup. Returns null if the
    /// key doesn't exist or isn't a plain string (e.g. it needs interpolation
    /// params, which this doesn't support).
    async translate(key: string): Promise<string | null> {
      return (await hostCallFn()("translate", { key })) as string | null
    },

    /// Same lookup as `translate`, but for many keys in one bridge round
    /// trip — for a panel with a dozen-plus labels, that's a dozen-plus
    /// fewer JS↔Dart hops than calling `translate` in a loop. Missing/non-
    /// string keys come back as null, same as `translate`.
    async translateAll(keys: string[]): Promise<Record<string, string | null>> {
      return (await hostCallFn()("translateAll", { keys })) as Record<string, string | null>
    },

    /// A build-time secret by name, or null when this build has no such value.
    ///
    /// "Secret" in the sense every cloud platform uses it — real credentials and
    /// plain per-build configuration alike: an award's API key, an OAuth client
    /// id that differs per edition, a token tied to whoever's account pays.
    ///
    /// An extension reads the names that start with its own key — `sota` reads
    /// `SOTA_*`. The kernel binds the caller's identity onto the call, so asking
    /// for anything outside that prefix returns null. See
    /// `app/lib/config/secret_policy.dart` for the two escape hatches.
    ///
    /// Expect null and degrade: a fresh checkout, a fork, and every CI build
    /// without the value configured all have none, and a hook that throws
    /// instead of returning empty takes its whole feature down for them.
    ///
    /// This is a stopgap around a flat map. A real secrets service, and flags to
    /// gate the calls that use these, are follow-up work.
    async secret(name: string): Promise<string | null> {
      return (await hostCallFn()("secret", { name })) as string | null
    },

    /// [length] bytes, 1 to 4096, from the platform's secure random source,
    /// fresh for each call. The runtime has no `crypto` on any platform, and a
    /// library such as a signer falls back to `Math.random()` without one.
    /// Fetch them before running synchronous code that needs them.
    /// Rejects where the platform has no secure source, never answering from a
    /// weaker one, and rejects any answer that is not exactly [length] bytes.
    /// Extension API 29.
    async randomBytes(length: number): Promise<Uint8Array> {
      if (!Number.isInteger(length) || length < 1 || length > MAX_RANDOM_BYTES) {
        throw new RangeError(`randomBytes length must be an integer from 1 to ${MAX_RANDOM_BYTES}`)
      }
      const answer = await hostCallFn()("randomBytes", { length })
      const bytes = typeof answer === "string" ? base64ToBytes(answer) : null
      if (bytes?.length !== length) throw new Error(`randomBytes asked for ${length} bytes and the host answered ${bytes?.length ?? "none"}`)
      return bytes
    },

    /// [data] signed with the private key of this extension's own account
    /// field [field], a `certificate` field: RSASSA-PKCS1-v1_5 over [hash].
    /// The key never leaves the host. Rejects when the field holds no
    /// certificate, and for more than 64 KiB of data. Extension API 32.
    async sign(field: string, data: Uint8Array, hash: "SHA-1" | "SHA-256"): Promise<Uint8Array> {
      if (typeof field !== "string" || !field) throw new TypeError("sign names a certificate field")
      if (!(data instanceof Uint8Array) || data.length > MAX_SIGN_BYTES) {
        throw new RangeError(`sign takes a Uint8Array of at most ${MAX_SIGN_BYTES} bytes`)
      }
      if (hash !== "SHA-1" && hash !== "SHA-256") throw new RangeError("sign hashes with SHA-1 or SHA-256")
      const answer = await hostCallFn()("sign", { field, data: bytesToBase64(data), hash })
      if (typeof answer !== "string") throw new Error("sign: the host answered no signature")
      return base64ToBytes(answer)
    },

    async dbLookupSelectOne(category: string, key: string): Promise<LookupRow | null> {
      return (await hostCallFn()("dbLookupSelectOne", { category, key })) as LookupRow | null
    },

    /// [subCategory], when given, filters IN THE QUERY rather than after —
    /// which matters because of `limit`: a common word ("trail") can match
    /// thousands of rows worldwide, and the query only returns the first 100
    /// it happens to find. Filtering by subCategory afterward, in the caller,
    /// can end up filtering an already-truncated set down to nothing even
    /// though a real match exists — POTA, which scopes by the caller's own
    /// DXCC entity, passes it here instead, so the limit applies to the
    /// already-narrowed set. SOTA scopes by entity too but needs a PREFIX
    /// match ([subCategory] here is exact-equals only), so it still filters
    /// after the fact and is exposed to the same truncation bug this exists
    /// to avoid.
    ///
    /// [activeOnly] drops rows whose `flags` is explicitly 0 — the convention a
    /// data-file mapper follows for a reference its program has RETIRED — and is
    /// in the query for the same `limit` reason: retirements cluster (a program
    /// delists a whole class at once), so a search for a word that class shares
    /// can fill the cap with retired rows and leave the live matches just past
    /// it. A row that never said (`flags` null) is NOT retired and survives.
    async dbLookupSelectAll(category: string, query: string, subCategory?: string, activeOnly?: boolean): Promise<LookupRow[]> {
      return (await hostCallFn()("dbLookupSelectAll", { category, query, subCategory, activeOnly })) as LookupRow[]
    },

    /// The rows of a dataset keyed by callsign whose key [call] — the text
    /// being typed — could be, as `ctx.findCalls` matches the log: closest
    /// first, then by key, each with how it matched. API 25.
    async dbLookupFindCalls(category: string, call: string, options: CallMatchOptions = {}): Promise<FoundLookupRow[]> {
      return (await hostCallFn()("dbLookupFindCalls", { category, call, ...options })) as FoundLookupRow[]
    },

    async dbLookupSelectByLocation(category: string, lat: number, lon: number, delta: number, activeOnly?: boolean): Promise<LookupRow[]> {
      return (await hostCallFn()("dbLookupSelectByLocation", { category, lat, lon, delta, activeOnly })) as LookupRow[]
    },

    /// Every row inside `bounds`, nearest its centre first, at most `limit`
    /// (default 500, never past 1000). `west` past `east` is a box across the
    /// antimeridian. Only an app that sends `SuggestArgs.bounds` answers this
    /// call — so call it only when `bounds` arrived, as `nearbyLookupRows` does.
    async dbLookupSelectInBounds(category: string, bounds: MapBounds, options: { activeOnly?: boolean; limit?: number } = {}): Promise<LookupRow[]> {
      return (await hostCallFn()("dbLookupSelectInBounds", { category, ...bounds, ...options })) as LookupRow[]
    },

    async showForm(form: FormDefinition, state: Record<string, any> = {}): Promise<Record<string, any> | null> {
      const bound = identity.showForms[identity.key()] ?? Object.values(identity.showForms)[0]
      if (bound) return bound(form, state)
      // An app from before the kernel handed each extension a form entry of
      // its own opens the dialog through one that takes the key from its
      // caller. No app since has that entry on `__halo`.
      const older = kernel().host
      if (!older) throw new Error("showForm is for an extension's own hooks, after it has activated")
      return older.showForm(form, state, identity.key())
    },

    statusBar: {
      /// A transient single-line message, replacing any prior message under
      /// the same `key`. `key` is automatically namespaced to this extension —
      /// other extensions can't see or clear it. An extension holds at most
      /// eight keys in the footer, and its messages and progress reach it once
      /// every 100 ms, the latest under each key winning (AGENTS.md).
      async setMessage(params: StatusBarMessageParams): Promise<void> {
        await hostCallFn()("statusBarSetMessage", { ...params, ns: identity.key() })
      },

      /// A transient progress bar under `key`; omit `value` for indeterminate.
      async setProgress(params: StatusBarProgressParams): Promise<void> {
        await hostCallFn()("statusBarSetProgress", { ...params, ns: identity.key() })
      },

      /// Removes the message/progress item under `key`, if any.
      async clear(key: string): Promise<void> {
        await hostCallFn()("statusBarClear", { key, ns: identity.key() })
      },

      /// A richer, dismissible notice, replacing any prior undismissed notice
      /// under the same `key`. Stays in the user's notice history after
      /// dismissal. At most ten a minute, its `text` at most 16,384 characters.
      async showNotice(params: StatusBarNoticeParams): Promise<void> {
        await hostCallFn()("statusBarShowNotice", { ...params, ns: identity.key() })
      },

      /// Dismisses the active notice under `key`, if any.
      async dismissNotice(key: string): Promise<void> {
        await hostCallFn()("statusBarDismissNotice", { key, ns: identity.key() })
      },
    },

    fyi: {
      /// A message on the FYI line under the call info, replacing the one under
      /// the same `key`, which is namespaced to this extension. You hold at most
      /// four messages there; `text` is one line of at most 256 characters;
      /// posts reach the line at most once a second, the latest under each key
      /// winning. The operator may dismiss any of them (AGENTS.md).
      async post(params: FyiMessageParams): Promise<void> {
        await hostCallFn()("fyiPost", { ...params, ns: identity.key() })
      },

      /// Takes down the message under `key`, if any.
      async clear(key: string): Promise<void> {
        await hostCallFn()("fyiClear", { key, ns: identity.key() })
      },
    },

    theme: {
      /// The app's own theme in the mode it is in: its key, `light` or `dark`,
      /// and every color by name, as a panel's `environment.colors` has them.
      /// A panel reads its `environment` instead, which is the theme of its own
      /// pane. Ask again when you draw: nothing announces a change.
      /// Extension API 34.
      async get(): Promise<HostTheme> {
        return (await hostCallFn()("themeGet", {})) as HostTheme
      },
    },

    /// Layers of your own over the operator's theme: a view, one layout of it,
    /// or the pane that holds a panel. Held while your runtime runs, never
    /// stored: state them again when called with `open`. Needs
    /// `requiresThemeControl`. Extension API 34.
    themes: {
      /// Lays `patch` under `key` over the operator's colors at `scope`, in
      /// place of what you laid under `key` before. The operator is told on
      /// the status bar when the colors change.
      async override(args: { key: string; scope: ThemeLayerScope; patch: ThemeOverride }): Promise<ThemeControlResult> {
        return (await hostCallFn()("overrideTheme", { ...args })) as ThemeControlResult
      },
      /// Takes away your layer `key`, if you hold one.
      async clear(key: string): Promise<ThemeControlResult> {
        return (await hostCallFn()("clearTheme", { key })) as ThemeControlResult
      },
    },

    /// What you say about the bands, held for every panel that draws them
    /// (`HookContext.getBandAnnotations`) until you take it, it expires, or the
    /// runtime restarts — put it again from `onActivation`. Extension API 20.
    bandAnnotations: {
      /// Adds [annotations], replacing those you put before under the same
      /// `key`; one without a `key` is only ever added, and goes only with a
      /// `remove()` of all yours. You hold at most 1,000. A malformed one
      /// rejects the call and puts none.
      async put(annotations: BandAnnotation[]): Promise<void> {
        await hostCallFn()("putBandAnnotations", { annotations, ns: identity.key() })
      },

      /// Takes the ones you put under [keys], or every one you put. With
      /// `source: 'user'`, the operator's band tags under [keys] instead — those
      /// the operator takes down on your panel; only by key. Extension API 22.
      async remove(keys?: string[], options?: { source?: "user" }): Promise<void> {
        await hostCallFn()("removeBandAnnotations", { keys, ns: identity.key(), ...(options?.source ? { source: options.source } : {}) })
      },
    },

    /// The layouts the app's views draw: which one each draws, switching it,
    /// bringing a panel to the front, and the extension's own layouts. Needs
    /// `requiresLayoutControl`. Extension API 23.
    layouts: {
      /// Every view the operator arranges, with its layouts.
      async list(): Promise<ViewLayoutList[]> {
        return (await hostCallFn()("listLayouts", {})) as ViewLayoutList[]
      },
      /// Draws `view`'s layout `id`, in every open view of that kind and the
      /// next one opened. The operator is told on the status bar.
      async switch(args: { view: ViewLayoutList["view"]; id: string }): Promise<LayoutControlResult> {
        return (await hostCallFn()("switchLayout", { ...args })) as LayoutControlResult
      },
      /// Brings `panel`'s tab to the front in every open `view` (`operation`
      /// unless given) whose arrangement holds it.
      async focus(args: { panel: string; view?: ViewLayoutList["view"] }): Promise<LayoutControlResult> {
        return (await hostCallFn()("focusPanel", { ...args })) as LayoutControlResult
      },
      /// `view`'s layout `id` — the one it draws when left out — as a layout
      /// document, secrets left out. Needs a view of that kind open.
      async get(args: { view: ViewLayoutList["view"]; id?: string }): Promise<LayoutControlResult & { document?: LayoutDocument }> {
        return (await hostCallFn()("getLayout", { ...args })) as LayoutControlResult & { document?: LayoutDocument }
      },
      /// Writes `document` as a new layout of yours (`as: "new"`, the default:
      /// listed, not drawn; `switch` draws it), or in place of (`"replace"`) or
      /// added to (`"add"`) your layout `id`. Only the layouts you made are
      /// yours, until the operator saves an edit to one or renames it. Needs a
      /// view of that kind open. The operator is told on the status bar.
      async apply(args: {
        view: ViewLayoutList["view"]
        document: LayoutDocument
        as?: "new" | "replace" | "add"
        id?: string
        name?: string
        description?: string
      }): Promise<LayoutApplyResult> {
        return (await hostCallFn()("applyLayout", { ...args })) as LayoutApplyResult
      },
      /// Deletes your layout `id`. The operator is told on the status bar.
      async remove(args: { view: ViewLayoutList["view"]; id: string }): Promise<LayoutControlResult> {
        return (await hostCallFn()("removeLayout", { ...args })) as LayoutControlResult
      },
    },

    /// Spots pushed onto the board as they happen, rather than waiting for the
    /// app's next `fetchSpots` (every two minutes). Each goes under `source`, a
    /// key one of your `spots` hooks is registered under — your extension's own
    /// key by default — whose `sourceName` names them in the Spots Panel. A
    /// source of yours that `fetchSpots` answers for is replaced by that answer
    /// at each fetch, with what you pushed while it was out applied on top; one
    /// with no `fetchSpots` holds what you push until your extension is
    /// unloaded or reloaded. Either way, a spot goes once it is three hours
    /// old. A push that would leave a source over 5,000 spots is refused (a
    /// removal never is), as is a malformed spot, and any push before the app
    /// has a spots board. Extension API 21.
    spots: {
      /// All of `source`'s spots: these replace whatever it held.
      async replace(spots: Spot[], options: { source?: string } = {}): Promise<void> {
        await hostCallFn()("replaceSpots", { spots, ...options, ns: identity.key() })
      },

      /// Adds [spots], each replacing the one held under the same `key`; one
      /// without a `key` is only ever added, and goes only with a `remove()` of
      /// all of `source`'s.
      async put(spots: Spot[], options: { source?: string } = {}): Promise<void> {
        await hostCallFn()("putSpots", { spots, ...options, ns: identity.key() })
      },

      /// Takes the spots held under [keys], or every one of `source`'s.
      async remove(keys?: string[], options: { source?: string } = {}): Promise<void> {
        await hostCallFn()("removeSpots", { keys, ...options, ns: identity.key() })
      },

      /// Puts [mark] on the spots under [ids] — any source's, by the `id` (or a
      /// merged spot's `ids`) `ctx.getSpots` hands them with — replacing what
      /// you said about them before. Only for an extension whose manifest
      /// declares `assistant`; refused for any other. Your marks stand through
      /// refreshes, since an id outlives the spot it was read from, until you
      /// take them or the runtime restarts. You hold at most 1,000.
      async mark(ids: string | string[], mark: SpotMark): Promise<void> {
        await hostCallFn()("markSpots", { ids: typeof ids === "string" ? [ids] : ids, mark, ns: identity.key() })
      },

      /// Takes your marks off the spots under [ids], or every mark you put.
      async unmark(ids?: string | string[]): Promise<void> {
        await hostCallFn()("unmarkSpots", { ids: typeof ids === "string" ? [ids] : ids, ns: identity.key() })
      },
    },

    log(message: string): void {
      identity.logFn()(message)
    },

    /// Browser-shaped timers, on real time, bound to this extension and held to
    /// its budget (docs/extensions/README.md, "Timers"). A bundle built for
    /// extension API 3 reaches these from a plain `setTimeout` too, npm
    /// dependencies included (sdk/src/timers.ts).
    setTimeout: timers.setTimeout,
    setInterval: timers.setInterval,
    clearTimeout: timers.clearTimeout,
    clearInterval: timers.clearInterval,

    /// Pushes a later CommandInterpretation for the same `input` a `command`
    /// hook's `interpret()` was called with — see CommandHook's doc. One-way,
    /// like `log`: call it, don't await anything back.
    updateInterpretation(input: string, interpretation: Record<string, unknown>): void {
      kernel().updateInterpretation(input, interpretation)
    },
  }
  return host
}

/// What one bundle imports as `defineExtension` and `host`, with timers of
/// its own. The seam for a copy of the SDK that several bundles reach: each
/// is handed its own, made while it alone is evaluating.
export function createSdk() {
  const timers = createExtensionTimers()
  const identity = createIdentity(timers.adopt)
  return { defineExtension: identity.defineExtension, host: createHost(identity, timers) }
}
