// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// @ham2k/extension-sdk — the surface extensions import. Each extension bundle carries
// its own copy of this module (esbuild bundles it in), while all shared
// state lives on the kernel singleton at globalThis.__halo. That split is
// deliberate: the `defineExtension` and `host` below are this bundle's own
// instance (instance.ts), which is how host KV calls get namespaced to the
// extension without extensions having to pass their own key around.

import { createHost, createIdentity } from "./instance.ts"
import { adoptExtensionTimers, clearInterval, clearTimeout, setInterval, setTimeout } from "./timers.ts"

/**
 * The extension API this SDK describes: the highest `api` a manifest written
 * against it can declare, and the one its types and host calls are for. The
 * SDK's and `@ham2k/extension-tools`' minor version is this number, so a
 * `^1.<api>.0` range names the oldest API an extension needs and admits every
 * later one.
 */
export const API_VERSION = 36

export * from "./types.ts"
export * from "./hookCategories.ts"
export * from "./panelScene.ts"
export * from "./i18n.ts"
export * from "./dxcc.ts"
export * from "./location.ts"
export * from "./modes.ts"
export * from "./scoring.ts"
export * from "./contestSummary.ts"
export * from "./segments.ts"
export * from "./activityScoring.ts"
export * from "./activityExports.ts"
export * from "./activityAdifImport.ts"
export * from "./exportNames.ts"
export * from "./exportSettings.ts"
export * from "./referenceActivity.ts"
export * from "./nearby.ts"
export * from "./refTransforms.ts"
export * from "./templates.ts"
export * from "./templateContext.ts"
export * from "./testOperation.ts"
export * from "./certificate.ts"
export { base64ToBytes } from "./base64.ts"
export { hooks } from "./instance.ts"

// `host` is made apart from `defineExtension`, and marked pure: a bundle
// that never names it is built without it, and without the timers it would
// have carried. Its type is spelled as the function's so that the package's
// types keep each call's documentation, which writing the type out here
// drops.
const identity = createIdentity(adoptExtensionTimers)

export const defineExtension = identity.defineExtension

export const host: ReturnType<typeof createHost> = /* @__PURE__ */ createHost(identity, { setTimeout, setInterval, clearTimeout, clearInterval })
