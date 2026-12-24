// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// Timers, SDK side: `host.setTimeout` and friends, and the build's `inject`
// file (`buildOptionsFor` in tools/h2kext-build.mjs) — esbuild points every
// bare `setTimeout`, `setInterval`, `clearTimeout` and `clearInterval` in a
// bundle, its npm dependencies included, at the exports here, so a library
// that schedules work runs on the extension's own timers and budget.
//
// Two constraints shape this file:
//
// - Every export replaces the global of the same name wherever a bundle uses
//   it. Beyond the four timer names there are only `adoptExtensionTimers`
//   and `createExtensionTimers`, which no code uses as a global.
// - It imports nothing at runtime. esbuild imports an inject file into every
//   module of the bundle; importing `index.ts` or `instance.ts` back from
//   here closes a cycle, and esbuild answers a cycle by wrapping EVERY module in a lazy
//   initializer — most of a kilobyte in each of 53 bundles, and a change to
//   the order they evaluate in. So the state lives here, and `index.ts` and
//   `instance.ts` import it, not the other way round.

import type { ActivationApi } from "./types.ts"

type BoundTimers = NonNullable<ActivationApi["timers"]>

/// What one bundle's timers are chosen from: the timers the kernel bound to
/// each of its extensions. One per bundle, never one per module: a copy of the
/// SDK that several bundles reach would otherwise set one bundle's timer on
/// another's budget.
interface TimerState {
  bound: Record<string, BoundTimers>
  preferredKey: string | null
  activated: boolean
  refusalsLogged: Set<string>
}

const newState = (): TimerState => ({ bound: {}, preferredKey: null, activated: false, refusalsLogged: new Set() })

function adopt(state: TimerState, key: string, currentKey: string, timers: BoundTimers | undefined) {
  state.activated = true
  state.preferredKey = currentKey
  if (timers) state.bound[key] = timers
}

/// Chosen the way instance.ts's `hostCallFn` chooses.
function boundTimers(state: TimerState): BoundTimers | undefined {
  return (state.preferredKey !== null ? state.bound[state.preferredKey] : undefined) ?? Object.values(state.bound)[0]
}

/// With no timers to hand — before activation, or from a kernel older than
/// extension API 3 — a timer is ignored, as the kernel ignores one it will not
/// keep: an id that never fires, and one log line. Never a throw, because a
/// library guarding with `typeof setTimeout` may call it while its module is
/// still loading, and a throw there stops the whole bundle from defining
/// itself. There is no public fallback: a timer with no owner is one no
/// budget could hold.
function set(state: TimerState, callback: unknown, delay: unknown, repeat: boolean, args: unknown[]): number {
  const timers = boundTimers(state)
  if (timers) return timers.set(callback, delay, repeat, args)
  const why = state.activated ? "this version of HaLo has no timers" : "set before the extension activated"
  if (!state.refusalsLogged.has(why)) {
    state.refusalsLogged.add(why)
    // Before activation the key is not known here; the kernel names the
    // bundle whose evaluation this happens in.
    const who = state.preferredKey !== null ? `${state.preferredKey}: ` : ""
    const g = globalThis as { __halo?: { log(message: string): void }; __polo?: { log(message: string): void } }
    ;(g.__halo ?? g.__polo)?.log(`ERROR ${who}a timer was ignored: ${why}`)
  }
  return 0
}

/// Timers with a state of their own, as one bundle's `host` and
/// `defineExtension` share them: for a bundle whose bare timer names were not
/// pointed at this module's. Its type is left to be read from here, never
/// named: a named one would be exported with the package's types.
export function createExtensionTimers() {
  const state = newState()
  const clear = (id?: number): void => boundTimers(state)?.clear(id)
  return {
    /// SDK-internal: `defineExtension` reports each activation — the
    /// extension's key, the key this bundle's calls are made under
    /// (instance.ts's `currentExtensionKey`), and the timers the kernel
    /// handed over, which a kernel older than extension API 3 does not.
    adopt: (key: string, currentKey: string, timers: ActivationApi["timers"]): void => adopt(state, key, currentKey, timers),
    setTimeout: (callback: (...args: any[]) => unknown, delay?: number, ...args: unknown[]): number => set(state, callback, delay, false, args),
    setInterval: (callback: (...args: any[]) => unknown, delay?: number, ...args: unknown[]): number => set(state, callback, delay, true, args),
    clearTimeout: clear,
    clearInterval: clear,
  }
}

// This bundle's own: every bundle built with this file carries its own copy
// of the module, so no other bundle can reach these.
const own = newState()

export function adoptExtensionTimers(key: string, currentKey: string, timers: BoundTimers | undefined) {
  adopt(own, key, currentKey, timers)
}

export function setTimeout(callback: (...args: any[]) => unknown, delay?: number, ...args: unknown[]): number {
  return set(own, callback, delay, false, args)
}

export function setInterval(callback: (...args: any[]) => unknown, delay?: number, ...args: unknown[]): number {
  return set(own, callback, delay, true, args)
}

/// Clears a timeout or an interval — either name reaches either, as in a
/// browser. An id this extension did not set is ignored, and so is any id
/// before activation, when there can be nothing to clear.
export function clearTimeout(id?: number): void {
  boundTimers(own)?.clear(id)
}

export function clearInterval(id?: number): void {
  clearTimeout(id)
}
