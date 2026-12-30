# Packaging

An extension travels as one file, a `.h2kext`, that the app installs from a
file, a link or the catalog. This page is the format, the build that
produces its contents, the key that names it, the packer that checks and
writes it, and the API levels it declares.

## The bundle

A `.h2kext` is a **zip**:

```
manifest.json     required: identity and capabilities
index.js          required: your extension, built
assets/           optional: icons, images your markdown shows, data, license text
```

A zip rather than a tarball because the app must read `manifest.json`
without running any JavaScript and often without unpacking the rest: to
list an installed-but-disabled extension, and to show the operator what a
file asks for before they agree to install it. A zip's central directory
makes that a seek. It also opens by double-click on a desktop, like the
other archive formats that are zips underneath.

A bundle is **16 MiB at most**: the app never downloads more, the catalog
refuses more, and `h2kext-publish` refuses to send more.

## Building

```sh
npm install @ham2k/extension-sdk
npm install --save-dev @ham2k/extension-tools esbuild
```

```js
// build.mjs
import { build } from "esbuild"
import { buildExtension } from "@ham2k/extension-tools"

await buildExtension(build, { dir: import.meta.dirname })
```

`buildExtension` reads `manifest.json`, compiles `src/index.ts` into
`build/index.js`, and copies the manifest alongside, ready for the packer.
A folder with no `@ham2k/extension-sdk` installed is built with the one the
tools depend on, and the manifest written alongside then declares the
libraries that SDK takes from the app.
Its esbuild settings are requirements of the sandbox: one IIFE, because the
sandbox evaluates a script and has no module loader; `neutral`, because
there is no Node and no DOM; `es2020`, because that is what the engine
speaks. esbuild is yours to bring, so there is only ever one copy of it.

**Shared libraries.** Everything your manifest's `sharedDependencies` names
becomes a lookup on the instance the app already holds; everything else you
import is bundled as usual. The difference is not small:

| | bundle | packaged |
| --- | --- | --- |
| dependencies inlined | 1,430 KB | 218 KB |
| using the app's | 22 KB | 7 KB |

Using one of the app's libraries **without** declaring it fails the build,
naming the library and the two ways out. The alternative, a bundle that
silently carries its own copy with its own module state, is the failure
nothing would ever report. If the second copy is what you want, which is how
you use a version the app does not carry, say so:

```js
await buildExtension(build, { dir: import.meta.dirname, inline: ["liquidjs"] })
```

The preset also settles a trap every hand-written esbuild configuration
hits: the SDK reaches `liquidjs`, whose package entry points are its Node
builds, and `platform: 'neutral'` ignores the `browser` field that would
pick the right one, so a hand-written build fails on unresolvable Node
built-ins before it compiles anything.

**The activation check.** After compiling, the build activates the bundle
against a stand-in host and fails if it registers a settings panel the
manifest does not declare, since the app does not show an undeclared panel.
If activation needs more than the stand-in provides, the build succeeds and
prints a warning that the check did not run.

## Keys

An extension key is **`<yourcallsign>-<name>`**:

```
ki2d-my-clock        w7abc-notes        2e0abc-contest-helper
```

Lowercase letters, digits and hyphens, the callsign first. A callsign is a
namespace every author of this software already holds, globally unique,
free, and already meaningful to everyone here, so two people who never met
cannot ship the same key. The packer refuses anything else.

`ham2k-` is reserved for Ham2K's own extensions. There is no signing, so
anyone could claim it, and the key is what the app shows when it says where
something came from. The bare keys of the app's own core extensions are
reserved too; the app refuses a collision at install, since a standalone
packer cannot know what the app it is installed into contains.

The key is also your extension's identity in the app: it namespaces
everything the extension stores, and an installed bundle with the same key
**updates in place**, keeping what the earlier version stored.

## The packer

```sh
npx h2kext-pack build                      # writes <key>-<version>.h2kext here
npx h2kext-pack build -o my-extension.h2kext
```

The directory holds your built `index.js`, your `manifest.json` and
optionally `assets/`. The packer packages; it does not compile. The one
`index.js` it builds first is one written by hand, which has no build of its
own: [An extension without a build](plain-scripts.md#with-node). It reports
every problem at once rather than one per run:

```
h2kext-pack: ./build is not ready to package:
manifest.json: missing required field 'name'
manifest.json: key 'my-clock' must start with your callsign — 'my' is not one (e.g. ki2d-my-clock)
manifest.json: missing 'api' — declare the extension API this was built against (currently 13)
```

It refuses what would install cleanly and then misbehave where you cannot
watch it: a malformed `relevance` that would ship a regional extension as a
worldwide one, a `webSockets` entry under an API level that has no sockets,
a `chasing` hook under a level whose apps would never ask it anything.
[The manifest](manifest.md#what-is-checked-and-where) lists every rule. It
prints `held for review on the catalog` for a settings placement a
reviewer will have to accept, so that is no surprise either.

`--force-name` waives the naming convention. It exists for Ham2K's own
packaging, which builds the extensions that ship inside the app under bare
keys and the reserved prefix; it does not waive what the runtime needs of a
key.

The format and its rules live in `@ham2k/extension-tools`, free of any
dependency on the app's repository, which is what lets all of this run
outside it.

## API levels

The extension API is numbered, and your manifest's `api` is the **lowest**
level that has everything you use. An app speaking an older level refuses
the bundle at install and says so; the catalog offers each app the newest
release it can run. A grant or a hook category from a later level than
your `api` is refused with the manifest that declares it, and a hook
registered in such a category is not registered. The SDK's minor version is
the level it describes (SDK 1.22 is API 22) and `API_VERSION` exports it. A
level is final once an app that speaks it is released; until then the newest
row can still grow, and its SDK is not yet on npm.

| Level | Adds |
| --- | --- |
| 1 | The hook categories, the host calls and the manifest as described on these pages, where no later level is named |
| 2 | `host.webSocket` and the manifest's `webSockets` |
| 3 | Timers (`host.setTimeout` and friends, with a bare `setTimeout` rewritten to them at build), `onShow` and `onHide` |
| 4 | `host.fetch` to a plain-`http://` host that Ham2K's proxy fronts |
| 5 | Panel scenes: the `scene` content kind, native controls, `strings`, `layout`, `after`, control `opacity` |
| 6 | The scene's `spectrum` control and `host.setRadioSpectrum` |
| 7 | `host.setRadio`, the keying calls (`sendRadioCw`, `playRadioVoice`, `setRadioPtt`, `stopRadioTransmit`), what `readRadio` adds with them, the scene's `radio` values, scale bindings, text glow, two-axis and menu knobs, the spectrum's `follow`, `span` and label `decimals` |
| 8 | The `developer` settings target |
| 9 | The `chasing` category; the log's QSOs frozen in `ctx.getQsos` and a scorer's `qsos`; `canStartTune` and `startTune` |
| 10 | The DX cluster: the `cluster` category, the `host.cluster*` calls and the three cluster grants |
| 11 | `requiresRadioRaw` and `host.sendRadioRaw`; `n1mm-history:` data-file URLs |
| 12 | `host.suggestQso`; scenes with up to 512 layers and 256 controls, `scroll` and `zoom`, `hoverSet`, `tapAt`, `scrollThrough`, `invertDrag`, the spectrum's `rising` and `autoSpan`; `display` on `ctx.getSpots` |
| 13 | A panel's `radio` trigger; the radio's dial among a scene's radio values and strings; `when` on layers and controls |
| 14 | `host.fyi`: messages on the FYI line under the call info |
| 15 | `incomplete` on a live scoring verdict: the fields a contact still needs before Enter logs it |
| 16 | the kernel is `globalThis.__halo`; `__polo`, its name before, answers only once a bundle declaring a lower level is loaded, and only it carries `registerDynamicForm`, `unregisterDynamicForm` and `host.showForm`, which take the extension's key from their caller |
| 17 | a spectrum's own gestures: the host tunes on a click or the wheel, zooms and pans, and draws an axis, unless the scene's `gestures` and `scale` say otherwise; a spectrum's `layers`, placed by frequency |
| 18 | logging fields drawn as one control (`group`), typed straight through (`autoadvanceWhen`, `autoadvanceBefore`), with a `suffix` after the value and our exchange beside it (`ourExchange`); a serial's `placeholder`; display-only fields (`editable: false`, `value`) and optional ones (`chars.min: 0`) |
| 19 | a radio's logging `set` and operating `opStyle` in `readRadio` and `listRadios`, its `reportedFrequencyHz` in `readRadio` and the scene's `radio.reportedFrequencyHz`, and `readRadio('A')` / `readRadio('B')` for a set's radio; the operation's `uuid` in `processQsoBeforeSave`; a command's `setOpStyle`; `ctx.opStyle`; templates' `keyer.opStyle`; `getSpots`' `filter: 'sources'` |
| 20 | band annotations: the `bandAnnotations` hook, `host.bandAnnotations.put` and `remove`, `ctx.getBandAnnotations`; the operator's band tags leave `getSpots` for it; the band scope's `minWidthHz` and `maxWidthHz`, its `vfoLabel`'s `arrow`, up to 512 of its `layers` and 256 `annotations`, and an annotation's `collapsed` |
| 21 | spots pushed as they happen: `host.spots.replace`, `put` and `remove`, and a spot's `key`; `match` on `host.clusterSubscribe` and `clusterLines`, so only the lines asked for reach an extension; an operation's `ownerCall`; the `keyerSets` hook; the `assistant` hook category; spot marks (`host.spots.mark` and `unmark`) and a board spot's `id` and `ids` |
| 22 | the band scope's `window`: where it centers over a sweep, and its axis, marks and gestures over a blank picture while no sweep comes; its `centerHz`, an annotation's `baseline`, `stretch`, `more`, `badge`, `openBorder`, `openBackground` and `padding: { x, y }`, a collapsed annotation's `width: 'box'`, a zoom's commit of its middle, and its axis labels' and ticks' `align`; an annotation's `secondaryEvent`, sent on a right-click; `host.bandAnnotations.remove(keys, { source: 'user' })`, the operator's band tags by key; `host.updateDraft` and its `requiresDraftWrite` grant; `ham2k` data files, a Ham2K service's dataset kept current by deltas, with `deltaUrl` and `fields` |
| 23 | antenna switches and rotators (`host.listEquipment`, `setAntenna`, `setRotator`, `stopRotator`) under the radio grants, and the `equipment` trigger; the `rotatorMap` scene control and a `nativeButton`'s `icon` variant, a form `row`'s `label` and a text field's `valueFormat`, `host.setEquipmentConnection`, a rotator's `beamWidth` in `host.listEquipment`, and a scene binding's `offset`; `host.updateSetting`; `host.layouts` and its `requiresLayoutControl` grant; a panel descriptor's `config`, `initialConfig` and `file`, a render result's `form` and `menu`, an event answer's `config`, the system lists `$core.radios`, `$core.rotators` and `$core.antennaSwitches`, and a system-list select's `none`; the `compression` meter, in `readRadio()`'s `meters` and as `radio.compression`; a scene's `cells`, drawn at their own size, the layout's `grid` and `cell` nodes, and a layout up to 12 deep and 512 nodes; a slider's or knob's `invertScroll`; a scene's named `sources` (radios, rotators and antenna switches) and a band scope naming one; a layer's `clipX` and `clipY` reveal, and a binding's peak `hold`; the band scope's `waterfallFloor` gesture, an Alt-drag along the waterfall's levels |
| 24 | every address the app fetches for an extension held to its `domains`: its data files, outlines, lookup photos and OAuth sign-in; the `requiresAnyDataFileUrl` grant |
| 25 | `ctx.listOperations`, the operator's operations with which are open; `ctx.findCalls`, the callsigns in the log the text being typed could be, and `host.dbLookupFindCalls`, the same over a dataset keyed by callsign; `ctx.scoreCandidates`, what logging a candidate contact would be in the operation in front; a scene `patch` in an event answer and `host.updateScene`, changing a scene in place; `image` scene layers and a map's `images`, from `assets/`, `data:` or a declared https host; the `map` scene control: Web Mercator, equirectangular, Miller, Patterson, azimuthal equidistant and Robinson projections, markers, great-circle lines and distance circles in named styles, with radii and widths that follow the zoom; an event's `lat` and `lon`, and the `reset` gesture; `host.draftSuggestions`, those contacts offered on the line under the call info; an export option's `instructions`; `sqlite` data files, a SQLite database read with `sqliteQuery`; an export type's `choices`, settings of its own on its page in Settings → Exports, which reach `generateExport` and the program's `adifFields` hook in the file's `exportSettings`; a contest's refs marked `contest: true` in the operation and segments a hook is handed and the operations `getOperation` and `listOperations` answer; the template filter `refLabels: "long"` and `refLabels: "name"`, naming each reference |
| 26 | the `globe` projection of a scene's `map` control: the Earth as a globe turned by a drag with north kept up, shaded by its `depth`, with its `atmosphere` round it |
| 27 | a panel's `expandable`, which keeps a double tap on its title from showing it full size |
| 28 | a scene `map`'s `dwell`: a pointer resting on the map sends the place under it; the system list `$core.radioChoices`, and system lists in a panel's own `form`; the band scope's `secondary`; `ctx.getScores`, the operation's score as the app holds it; the `transfer` hook category: pushing contacts to a service, with suggestions per scope, a destination per station callsign, and what the service said written back on each contact |
| 29 | the `integration` hook category, and an integration's `describe`; `host.randomBytes`, bytes from the platform's secure random source; `host.fetch` with a `Uint8Array` body and `redirect: "error"`; the `file` account field; the `chasing` and `log` push scopes, asked from the Chasing and Logs views |
| 30 | a spot candidate's `value` in a `scoreCandidates` answer and in `ctx.scoreCandidates`: what logging it would score, so the spot keys can pass over a station worth nothing |
| 31 | `host.keychainSet` and `ctx.keychain`: values an extension keeps in the platform's secure storage; a scene event answer's `openUrl`, a page opened in the browser, and a scene event's `modifiers`, the keys held; a band scope's `scope`, an SDR to draw its radio through, with `scope` in `host.readRadio` and `host.setRadioSpectrum`, and the `$core.scopes` system list; a form field's description saying the chosen option with `${value}`, an option's `phrase`, and a checkbox's `descriptionOff`; the `import` hook, reading an imported file's fields into the contact, with confirmations read by the core ADIF extension instead of the parser; a `transfer` hook's `pull`; `host.protocols` and the manifest's `protocols`: N1MM, WSJT-X and PstRotator messages heard and sent on the local network; a `loggingControls` request's `qso.opStyle`, the style of the logging set asking; `operating` in `host.listRadios` and `host.readRadio`, the radio of the set the operator is in |
| 32 | the `certificate` account field: a `.p12` file the app opens with its password, keeping the private key itself; `readAccountCertificate`, its certificate read by OID; `host.sign`, bytes signed with that key; an integration's `listener` and its hook's `listen`: listening for another program for the whole app, switched on from an operation's Integrations dialog, with `host.captures` and its `requiresCapture` grant handing the contacts it hears to the captured QSOs, and following them with the program's edits and deletes; amplifiers in `host.listEquipment` and the `equipment` trigger, `host.setAmplifier` pressing an amplifier's keys and switching it on and off, the `unsupported` refusal, and the `$core.amplifiers` system list; a cluster subscription's `filter`, the spots it asks the node to send, with the node's `program`, `version` and `callsign` and the `filters` in effect in `host.clusterStatus()`; `accuracyMeters` from `host.getLocation()`, the fix's horizontal accuracy |
| 33 | `sendSpots`' `call` target, spotting the contact being typed under a callsign the command names (`KI2D:SPOT`); `findInLog`'s `focus: false`, opening the Find bar with the keyboard left where it is (`KI2D:?`); an integration's `chasing`: `false` for one that works only in an operation, which the Chasing view neither lists nor calls; a listener's row in the Chasing view's Integrations dialog, its senders' contacts added to the Chasing log; shared operations on the `syncTransport` hook: `listSharedOperations`, `joinSharedOperation`, `leaveSharedOperation`, `copySharedOperation`, `syncSharedOperation`, `listMembers`, `putMember`, `getSharing`, `startSharing`, `setAutoAdmit`, `rotateJoinCode` and `endSharing`; `suggestExportOptions`' `exportSettingsByType`, every export type's settings while the files are listed; `ctx.apiVersion`, the extension API the app speaks; a transfer service's `chunkSize`, the records each `push` call takes; `importFiles` on the `syncTransport` hook's `sync`, the log files the account imported, both ways once the server says it takes them (`meta.flags.imports`); `importFileCopyRequest` on the `syncTransport` hook, the request that reaches the account's copy of a file it imported; a lookup's `purpose`, `spots` for the spots board asking about every spotted call; a chasing program's `settings`, asked for on its goal's row in the Chasing sheet and handed to `holdersFor` and `importClaims` as `settings`, with `settingLabels` in its `translations`; a spot or typed call judged against `holdersFor`'s first holder once the operator sets any, and given no verdict when it answers none |
| 34 | `opStyle` `split`: a logging set working split, transmitting elsewhere than it listens, in `host.readRadio` and `host.listRadios`, `ctx.opStyle`, the keyer's payload, the contacts `ctx.getQsos` and `ctx.getHistoryForCall` read, and the contacts and `qso` hooks receive; an older extension is told `normal` in each; `proposed_operations` in `sync`'s answer, and `getProposedOperation` on the `syncTransport` hook, what members' devices kept of an operation while the owner's were away; a reference's `locationChoices`, the states it lies across, for an activator to say which one they are in; the `themes` hook category: themes an extension offers, picked by the operator beside the app's own; every theme token's color in a panel's `environment.colors`, with the theme's key in `environment.theme`; a theme color's name wherever a scene or `host.fyi` takes a color; `host.theme.get`, the app's theme for a hook that is not a panel; the theme's colors as `--h2k-` CSS custom properties in an HTML panel; `host.themes` and its `requiresThemeControl` grant, colors laid over the operator's theme in a view, a layout or a pane, and a layout document's `themeOverride` kept only under that grant, with `themeDropped` in `host.layouts.apply`'s answer |
| 35 | a command's `setAudioMuted`: every radio heard through the computer muted, back on, or turned the other way; the `hdxip` protocol: HDXIP batches of contacts heard on a UDP and TCP port, announced over mDNS with `advertise`, and sent to a program on the local network or POSTed to a URL, with the peer's answer in what `host.protocols.transmit` resolves with; `host.protocols.discover`, the programs advertising HDXIP on the local network; addresses by role, `set:B`, `rotator#2` or `tag:tower`, wherever a radio or equipment call, a read's `scope` or a scene takes an id, and the `tags` the operator gave each radio and piece of equipment in `host.listRadios`, `host.readRadio` and `host.listEquipment`; `ctx.getChecklist`, a chasing program's checklist as the app keeps it, and the `checklist` panel trigger as it changes; `host.logQso`, a contact logged in the operation in front on the extension's own, and its `requiresLogWrite` grant; a transfer service's `chunkSize` up to 2,500, and `timeLimitMillis` on `push`, the time each call has; a `host.fetch` with a body waiting a second longer for its answer for every 16 KiB it sends; `host.showPanel` and the command action `showPanel`, one of an extension's panels opened in a pane over the view in front, and an event answer's `close` closing it; `host.showFullSize` and the command action `showFullSize`, a placement shown full size or put back; `ctx.getExchangeFields`, the exchange fields the logging row draws for a contact in the operation in front; the `richText` scene control: runs of styled text that wrap, scroll and follow the end as they grow, each run in its own color, weight, italic, underline or strikethrough, its own typography role, and boxed to a `width` as a pill, sending its own event when tapped and opening its own menu; `set` on `host.updateDraft` and `host.logQso`, naming SO2R's logging set, and `host.getDraft`, the contact a set holds; a band scope annotation's `strikethrough`, a line through its text; up to 1,024 layers in a scene, and 1,024 in a band scope's `layers`; a modem's `setMinSnr`, the least SNR read by every reader of its kind, and `minSnr` in `onstate`; a CW modem's `setSpeed`, the speed it expects, and `speed` in `onstate`; `impulses` in a skimmer's `onstate`, impulse noise faster than it can look past; a CW modem's `setHints`, the words it expects; and `voice` on a CW text, which of the stations taking turns on its stream sent each word, and `own`, a word read while the radio was on the air |
| 36 | a panel descriptor's `integration`, the integration whose switch and settings the pane's settings show in an operation, with `integrationOn` in each render and a render with `reason: "integration"` when it is switched; `"local"` under `domains`: every address on the operator's local network for `host.fetch`, as `webSockets` has it; `__polo`'s `registerDynamicForm` and `host.showForm` refuse, so a bundle built with an SDK before 1.12.6 opens no dialog; the key on a `host.log` line written by the app, and `[?]` on a line from `console.log` or from a bundle built with an older SDK; a hook key held to its extension's own key in every category, an id handed to `registerDynamicForm` with it; a bundle's settings groups held to 131,072 characters of JSON between them, an account session to 16,384, and a bundle to sessions for 32 accounts; `ritXit` in `host.readRadio`: whether a radio's RIT and XIT are on, each one's offset, and whether the app can switch each, and `ritXit` in `host.setRadio` to switch and move them; `host.showRadioSettings`, the logging radio's settings dialog from a panel's click; `kiosk: true` when registering a `command` hook, which lets its commands run in kiosk mode; a command's `setVfo`, `updateQso`, `setTime`, `addQso`, `updateOperation`, `markSegment`, `sendSpots` and `autoRespot` held to the grants that cover them, an `addQso` of a `note` or `todo` event row aside, and a command's answer to a callsign passed over; a wildcard under `webSockets` kept off the local network, as under `domains`; `host.captures.replace` and `host.captures.delete` held to the address the contact came from, or one the operator switched on; the `operationLocation` hook for state and county in operation setup |

The packer enforces the levels it can tell from the manifest alone:
`webSockets` needs 2, `chasing` needs 9, a cluster grant or a `cluster`
hook needs 10, `requiresRadioRaw` needs 11, an `assistant` hook 21, and
`requiresDraftWrite` 22, `requiresLayoutControl` 23, an `integration` hook
29, an `import` hook and `protocols` 31, `requiresCapture` 32, and a
`themes` hook and `requiresThemeControl` 34, and the `hdxip` protocol and
`requiresLogWrite` 35, and an `operationLocation` hook 36. The rest is on you: a bundle
that calls `host.setRadio` under `api: 5` installs on an app that has no
such call and fails there.

Which versions of the shared libraries a given build of the app carries is
in its `assets/extensions/index.json`, under `sharedModules`. The scaffold
writes open-ended ranges (`^1.0.0`) into `sharedDependencies`; replace them
with the versions the build suggests before you ship.

## Before you ship

- `npm run typecheck`: a hook that typechecks is registered under a category
  the app knows, with the methods it calls, spelled as it calls them.
- `npm run build`, and read the activation check's output.
- `npm run pack`, clean. The packer is the strongest evidence available
  outside the app.
- Install the file in your own app (**Settings → Extensions & Features →
  Install from file…**) with **Settings → Developer → Developer Mode** on, so
  budget warnings reach you as notices, and exercise every hook you
  registered. The dev server is for the loop while you write; the installed
  file is the one path that runs everything the operator's install will.
- Check `api` against the table above, and `sharedDependencies` against the
  versions the build suggested.

Then [Publishing](publishing.md).
