# An extension without a build

An extension can be two files you write by hand: a `manifest.json` and one
`index.js` in plain JavaScript. No Node, no npm, no build step. The desktop
app runs it from a folder you link, with Developer Mode on, and exports the
`.h2kext` your other devices install.

This suits a small extension, and an agent writing one for a single operator.
With Node installed, the extension tools take the same folder as it is:
[With Node](#with-node). An extension in several files, in TypeScript, or
with npm dependencies of its own is a project built with those tools:
[Getting started](getting-started.md).

## The two files

```json
{
  "key": "w7abc-hello",
  "name": "Hello",
  "version": "1.0.0",
  "description": "A panel that says hello",
  "category": "dashboard",
  "api": 36,
  "hooks": ["panel"]
}
```

```js
// index.js
import { defineExtension, host } from "@ham2k/extension-sdk"
import manifest from "./manifest.json"

defineExtension({
  ...manifest,
  onActivation({ registerHook }) {
    registerHook("panel", {
      key: manifest.key,
      hook: {
        async getPanels() {
          return [{ key: "hello", title: "Hello", icon: "hand-wave-outline" }]
        },
        async render() {
          host.log("rendering")
          return { kind: "markdown", content: "# Hello" }
        },
      },
    })
  },
})
```

The manifest is the one every extension has: [The manifest](manifest.md)
lists its fields.

## Link the folder

On a computer (macOS, Windows or Linux):

1. Turn on **Settings → Developer → Developer Mode**.
2. Under **Extension Folders**, choose **Link a Folder…** and pick the folder
   that holds the two files.

The app loads the extension from the folder, and loads it again every time
you save either file. The folder stays linked: the app loads it at every
start, as long as Developer Mode is on. Turn Developer Mode off and the
extension stops; unlink the folder from its row to forget it.

A linked folder runs with everything its manifest asks for, and no consent
screen is shown for it. Link only a folder whose code is yours.

When something is wrong, the folder's row says what: a missing file, a
manifest rule, an import the app does not serve, or a line of `index.js`
that does not run, with its line number. Until the file loads again, the
extension keeps running as it last loaded.

If the app loses its watch on the folder, because the folder was deleted and
made again or the system refused the watch, the row says that too. Choose
**Reload** on the row to read the files and watch again.

Images under `assets/` do not draw while the extension runs from the folder:
a linked folder has no `assets/` at runtime, as a bundle served by
`h2kext-dev` has none. They draw once the export is installed. Use a `data:`
image to see one while you work.

Outside a development build, a linked folder cannot use the key of an
extension the app already has, installed or built in, nor a key that
continues it (`w7abc-lakes-spots` with `w7abc-lakes` installed) or that it
continues. Uninstall that one first, or pick another key.

## What you can import

Three things, and nothing else:

| Import | What you get |
| --- | --- |
| `"@ham2k/extension-sdk"` | Everything the SDK exports: `defineExtension`, `host`, `hooks` and the helpers. By name in braces, or `* as sdk` |
| `"./manifest.json"` | Your own manifest, as one name: `import manifest from "./manifest.json"` |
| A shared library | A library the app carries, when your manifest lists it under `sharedDependencies`: [Packaging](packaging.md#building) |

The rules:

- **Imports come first.** The app reads the `import` declarations at the top
  of the file, before any other statement. Comments may come before them.
- **One file.** An import of another file of your own (`"./helper.js"`) is
  refused at install. So is a package the app does not carry.
- **A name the SDK does not export stops the script**, with a message naming
  it. A misspelled `hots` fails when the extension loads, not later as
  `undefined`.
- **No `export`, and no `await` outside a function.** Your file runs as the
  body of a function, in strict mode.

The SDK you get is the app's own. A call added in a later API level is there
only on an app that has it: the `ctx.apiVersion` a hook is handed is the
level of the app your extension is running in.

## What the app does with it

The app is your build. It runs `index.js` in a scope of its own, with a copy
of the SDK that is yours alone, exactly as a built bundle carries one. Two
extensions that both declare `const state = {}` at the top do not collide,
and each one's `host` calls as itself.

`setTimeout`, `setInterval`, `clearTimeout` and `clearInterval` are the SDK's
timers, as they are in a built bundle. The sandbox has no others.

An error's stack names the line you wrote. The app adds nothing above your
code.

Each time the files change, the app first runs the new `index.js` alone,
apart from the extensions that are running. A file that does not get through
that never replaces the one that is loaded.

## Export it for your other devices

Open the folder's row in **Settings → Developer** and choose **Export
.h2kext…**. The file is an ordinary bundle: your manifest, your `index.js`
with the SDK built into it, and what is under `assets/` in the folder
([Packaging](packaging.md)). Nothing else in the folder goes in.

The manifest in the file also lists, under `sharedDependencies`, the
libraries the SDK takes from the app. You did not choose them, so the export
declares them, and your `manifest.json` stays as you wrote it.

Install it on a phone or another computer as any file:
[Getting started](getting-started.md#install-it). Developer Mode need not be
on there. The consent screen says the extension is not from the catalog and
that nobody at Ham2K reviewed it: [Trust and isolation](trust.md).

The export is held to every check an install makes, and so is the folder
each time it loads: a folder that runs is one whose export installs. The SDK
inside the file is the exporting app's, so `api` in your manifest is the
level you tested at. Export again after an app update to carry the newer
SDK.

A `manifest.json` and a hand-written `index.js` zipped as they are do not
install. The app refuses an `index.js` that still has its `import` lines,
and says to export it.

## With Node

The extension tools build the same two files, with no `package.json` and
nothing installed in the folder:

```sh
npx @ham2k/extension-tools dev       # serve it to a running app, rebuilding as you save
npx @ham2k/extension-tools pack .    # write <key>-<version>.h2kext
```

`dev` is the server in [Getting started](getting-started.md#iterate):
a desktop app on this machine is asked to run the extension, and a phone is
pointed at the address it prints. `pack` builds your `index.js` and packages
it with what is under `assets/`. Both start from the `index.js` beside the
manifest when the folder has no `src/index.ts`.

The SDK built in is the one the tools bring, and they print its version. The
manifest in the bundle declares that SDK's libraries, as the app's export
does. A folder that has `@ham2k/extension-sdk` installed is built with that
one instead, and its libraries are then yours to declare:
[Packaging](packaging.md#building).

The tools also bundle a second file of your own, or an npm package. The app's
folder link does not, so a folder that imports one runs only through the
tools.

## Growing into a project

When the extension wants TypeScript, tests or a build of its own, start a
project with [Getting started](getting-started.md#create-a-project) and move
your code into its `src/index.ts`. Change the manifest import to
`"../manifest.json"`, and carry your manifest's fields over. The import of the
SDK stays as it is.
