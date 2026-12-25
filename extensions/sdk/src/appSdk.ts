// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT
//
// The SDK as the app carries it for an extension whose `index.js` is written
// by hand and imports it by name (docs/extensions/plain-scripts.md). The app
// puts one copy of this build into each such bundle as it loads it, which is
// what the build tools do for every other bundle: the copy's module state,
// and so who its `host` calls as, is that bundle's alone.
//
// The timers are named here because nothing injects them into a script no
// build ever saw: the app hands them to the script as its `setTimeout` and
// the rest.

export * from "./index.ts"
export { setTimeout, setInterval, clearTimeout, clearInterval } from "./timers.ts"
