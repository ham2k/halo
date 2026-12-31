# The manifest

`manifest.json` is everything knowable about an extension without running
its code. The packer validates it, the catalog reviews and ranks by it, the
app shows it to the operator before installing and reads it to decide what
the extension may do. Your `src/index.ts` spreads it into `defineExtension`
so the running definition and the file never disagree.

A manifest that uses most of what there is:

```json
{
  "key": "w7abc-lakes",
  "name": "Lakes on the Air",
  "shortName": "LLOTA",
  "version": "1.2.0",
  "description": "Activate and hunt lakes worldwide; spots on llota.app",
  "category": "activity",
  "api": 13,
  "icon": "waves",
  "accentColor": "#2F7FA6",
  "keywords": ["lakes", "activation", "hunting"],
  "hooks": ["activity", "adifFields", "adifImport", "dataFile", "export", "lookup", "ref:w7abcLake", "ref:w7abcLakeActivation", "settingsPanel", "spots"],
  "domains": ["api.llota.app", "llota.app"],
  "relevance": { "continents": ["SA"], "interests": ["portable"] },
  "settings": { "section": "activities" },
  "translations": { "es": { "description": "Activa y caza lagos en todo el mundo" } },
  "sharedDependencies": {
    "@ham2k/lib-callsigns": "^1.0.2",
    "@ham2k/lib-country-files": "^1.0.202605301",
    "@ham2k/lib-dxcc-data": "^1.0.1",
    "@ham2k/lib-format-tools": "^1.1.3",
    "@ham2k/lib-geo-tools": "^1.1.1",
    "@ham2k/lib-operation-data": "^1.1.3",
    "i18next": "^23.16.8",
    "liquidjs": "^10.28.0"
  }
}
```

## Identity

| Field | | |
| --- | --- | --- |
| `key` | required | `<yourcallsign>-<name>`: lowercase letters, digits and hyphens, the callsign first. The namespace for everything the extension stores and the name the app shows when it says where something came from. `ham2k` and `ham2k-` are reserved, and so are the bare keys of the app's own extensions, `pota` and `qrz` among them. |
| `name` | required | What the Extensions panel and the catalog show. |
| `shortName` | | The name where there is little room: a control's label, a locked switch naming the rules it follows, the status line counting the contacts a listener holds. |
| `version` | required | Semantic version. The catalog freezes a version's bytes the first time a reviewer approves it, so a fix is a new version. |
| `description` | required | One sentence for the panel and the catalog. |
| `about` | | What the extension is and does, at more length: markdown, shown on its install screen and in its details in the app, and on its catalog page. Usually written as an `ABOUT.md`; [below](#about). |
| `translations` | | `{ "<locale>": { "name"?, "description"?, "about"?, "keywords"? } }`. A localized `keywords` adds to the base list; both are searched. |

Why a callsign: it is a globally unique namespace every author of this
software already holds, so two people who never met cannot ship the same
key, and nobody has to run a registry.

### About

`description` is one sentence; `about` is the rest of what an operator
deciding whether to install wants to know. What the program is and who runs
it, what the extension does for them, what it asks of them (an account, a
key, a location), where to read the rules. It shows in the app on the
install screen, folded under what the extension may reach so the
permissions stay the question there, and in the extension's details, both
beside its screenshots; and on its catalog page.

It is not release notes, which say what changed and go up with each
published version (`--notes`, [Publishing](publishing.md)). `about` is part
of the manifest, so it changes with a release and is reviewed with it.

Write it in an `ABOUT.md` beside `manifest.json`, and a translation in
`ABOUT.<locale>.md` (`ABOUT.es.md`, `ABOUT.pt-BR.md`). `buildExtension`
and `h2kext-dev` put each file's text into the manifest they ship, as
`about` and `translations.<locale>.about`; the `manifest.json` you edit
stays as it is. Writing `about` straight into `manifest.json` works too,
but giving one text both ways fails the build.

The markdown is CommonMark with GitHub's tables, strikethrough and
autolinks. Links open in the browser. Raw HTML is not shown. Once the
extension is installed, its details draw its own images: an `assets/` file
from its bundle, or a `data:` URI (see [Images in
markdown](panels.md#images-in-markdown)). The install screen and the catalog
page show each image's alt text, so pictures of the extension at work belong
in the [screenshots](publishing.md#screenshots).
The details already show the extension's name, so start with text or a
`##` heading rather than a `#` title. At most 10,000 characters in each
language.

## Listing

| Field | |
| --- | --- |
| `category` | Where the Extensions panel groups it: `activity`, `award`, `contest`, `lookup`, `spots`, `dashboard` or `integration`, in that display order. A value outside the list lands under *Other*. Required in a distributed bundle: without one an extension is treated as part of the app's core, always on and never listed, which is a status only the app's own extensions have. |
| `icon` | A [Material Design Icons](https://pictogrammers.com/library/mdi/) name (`pine-tree`), or a FontAwesome solid name prefixed `fa-` (`fa-tree`). An unknown name draws a placeholder. |
| `accentColor` | `#RRGGBB`, the program's own color; the app tints the extension's icon and its references' chips with it. |
| `keywords` | Extra search terms for the panel and the catalog, beyond name and description. They rank above both: a search that is exactly a keyword lists the extension first. |
| `relevance` | Where, when and for whom the extension matters; below. |

### Relevance

`relevance` ranks; it never hides. The catalog orders its listing by it for
the operator's own callsign, and the Extensions panel's catalog section
shows that order. In a search it orders the matches that answer the query
equally well; how well they answer it comes first. A manifest without one
is worldwide and undated.

```json
"relevance": {
  "countries": ["us"],
  "dates": ["2026-09-19", "2027-09-18"],
  "interests": ["cw"]
}
```

**Where.** Four lists, each an allowlist matched against the operator's own
callsign: `entities` (DXCC prefixes as the country file names them: `K`,
`VE`, `CE`), `countries` (ISO alpha-2: `us`, `cl`), `continents`
(`AF AS EU NA OC SA AN`) and `ituRegions` (`1`, `2`, `3`). A missing or
empty list does not gate. Values within a list are ORed; the lists are
ANDed. Case is the matcher's concern, not yours.

**When.** `dates` lists the UTC days the extension's events start, as
`YYYY-MM-DD`. Start days, not spans. An event on a fixed calendar lists the
occurrences it knows about; one that runs to a weekly rule lists none, since
a list that must be right every week is a list that goes stale. An absent or
empty `dates` says nothing about timing.

**For whom.** `interests` draws on a closed vocabulary: the modes `cw`,
`phone`, `digital`; the band groups `hf`, `vhf`, `uhf`, `microwave`; the
styles `satellite`, `portable`, `qrp`. List one only for an extension
dedicated to it. A contest that permits CW is not a `cw` extension; a
CW-only sprint is. Listing what an extension merely allows makes every
interest match everything.

The packer refuses a `relevance` that is not an object, a key other than
those six, a list that is not a list, an element that is not a non-empty
string, a continent or region outside its set, a country that is not two
letters, an entity prefix that is not letters, digits and `/` (with an
optional leading `*`), a date that is not `YYYY-MM-DD` or names a day that
does not exist, and an interest outside the vocabulary. The matcher reads a
key it cannot parse as "does not gate", so each of these would otherwise
ship a regional extension as a worldwide one.

## Hooks and claims

| Field | |
| --- | --- |
| `hooks` | Every category the extension registers, `ref:<type>` entries included. The app reads this list without evaluating the bundle. |
| `adifFieldsScope` | `"always"`: the full ADIF export asks this extension's `adifFields` about every contact, not only the ones carrying a reference it handles. |

Four entries in `hooks` do more than describe:

- **`activity`** must be listed by an extension that registers one. The
  operation sheet offers to switch on, or install from the catalog, only an
  extension that lists it, and the build fails a bundle that registers one
  its manifest does not declare. The app ignores a
  [`processQsoBeforeSave`](activities.md#processqsobeforesave) patch from an
  extension that does not list it. Beside a `ref:` entry it lets that patch
  write the contacts carrying that reference with no grant; the consent screen
  names each such program, and *Update all* asks again when an update adds one.
- **`settingsPanel`** must be listed by an extension that registers one. The
  catalog decides what to review by it, and the app does not show a panel
  its manifest leaves out.
- **`ref:<type>`** says this extension publishes a control for references of
  that type. An operation carrying a reference of a type no running
  extension handles offers to switch on, or install from the catalog, the
  extension that declares it. List only the types you publish a control
  for; a `ref:` entry for a type you merely decorate or score would offer a
  switch that cannot clear the row.
- **`ref:<type>/<prefix>`**, a *qualified claim*, says this extension answers
  for references of a type it does not publish: the ones whose code starts
  with `<prefix>`. It exists for a type that once held many events in one
  extension and became one extension per event, so a log written before the
  split still finds its program. Nothing is rewritten; the extension reaches
  back for the reference instead. The code is matched as a lower-cased
  prefix and the longest match wins, so `ref:qp` claims a whole family at
  length zero, `ref:qp/ne` and `ref:qp/neqp` both match `NEQP` and the longer
  decides. A claim must be shaped `<type>/<prefix>` with both halves present,
  and must be backed by a control declaring the same claim in its
  `alsoHandles`; a control that answers for a claim the manifest does not
  make is never offered for it, so nothing ever reaches it.
  [Activities](activities.md#claiming-another-types-references) has the
  control side.

`adifFieldsScope` lives in the manifest rather than on the hook so the
packer can check it without running the bundle: a manifest listing
`adifFields` with neither a `ref:` type nor the opt-in is refused.
[Import & export](import-export.md#adiffields) says who is asked when.

## Network

| Field | |
| --- | --- |
| `domains` | The hosts `host.fetch` may call: exact names (`api.pota.app`), a wildcard (`*.example.com`), or `*`. `"local"` (extension API 36) is every address on the operator's local network, and the consent screen says so. |
| `webSockets` | The hosts `host.webSocket` may connect to. Same shapes, plus `"local"`. A host listed only under `domains` gets no socket: consenting to requests is not consenting to a standing connection. |
| `protocols` | The network protocols `host.protocols` may use, each with `"listen"`, `"transmit"` or both: `{ "n1mm": ["listen", "transmit"], "wsjtx": ["listen"] }`. The app speaks `n1mm`, `wsjtx` and `pstrotator` (extension API 31), and `hdxip` (extension API 35). |
| `allowUserAgentOverride` | Lets your `host.fetch` headers set `User-Agent`. Otherwise the app stamps its own canonical one on every request and ignores yours. |
| `requiresAnyDataFileUrl` | Lets your `dataFile` hooks download from any https address, not only your `domains`: for a file the operator points you at, a club's list on a host you cannot name in advance. Never the local network. Shown to the operator at install. Extension API 24; an app before it downloads from any address. |

The rules the host enforces:

- `host.fetch` is **https**. A plain `http://` URL is refused unless its host
  serves http only and Ham2K's services proxy fronts it, in which case the
  request goes out over https through the proxy; `domains` still names the
  original host, and the bundle declares `api` 4 or later.
- **The same rules hold for everything the app fetches for you**: your
  `dataFile` and `geojsonUrlForRef` URLs, a lookup's `image`, your
  account's OAuth issuer and its endpoints. A data file's first address must
  be in `domains` unless you declare `requiresAnyDataFileUrl`; a redirect
  from it may go to any https host, never the local network. A lookup photo
  on a host you did not declare waits for the operator to tap it.
- **A wildcard never reaches the local network**: loopback, the private
  ranges, link-local, IPv6 unique-local, `localhost` and `.local` names.
  Gear in the shack is reachable by naming its host under `domains`, by the
  `"local"` entry when only the operator knows its address, or while the app
  is in developer mode. Natively the host also resolves each name and
  refuses one that answers with a local address, unless `"local"` is
  declared. `"local"` admits no public host and does not open plain
  `http://`.
- **Sockets:** `wss://` to any listed host; plain `ws://` only to a
  local-network address, since gear in the shack rarely has a certificate
  and anything past the router has no such excuse. `"local"` admits every
  local-network address over either scheme, for gear whose address only the
  operator knows; a wildcard reaches none of them, as for `domains`. For
  `ws://` and `"local"` a name counts by its spelling, not by what it
  resolves to. `webSockets` needs `api` 2 or later, and the packer enforces
  it.
- **Protocols** reach only the local network, and only in the directions
  listed. `protocols` needs `api` 31 or later, `hdxip` 35 or later, and the
  packer enforces both. The one exception is an `hdxip` transmit to a `url`
  off the local network: an https one on a host your `domains` lists.
- An undeclared host is refused **at the call**, not at build time.

The install screen names every entry, so declare the hosts you use and no
more.

## Capabilities

Each of these is off unless declared, shown to the operator at install, and
refused at the call where it is missing. Declare the least you need.

| Field | Allows | Implies | API |
| --- | --- | --- | --- |
| `requiresLocation` | `host.getLocation()`, the device's own position | | |
| `requiresRadioRead` | `host.listRadios()`, `host.readRadio()`, a scene's `spectrum` control and `radio` values, a panel's `radio` trigger; `host.listEquipment()` and the `equipment` trigger, and a scene's `rotatorMap` control (API 23), `host.modems.open()` (API 35) | | |
| `requiresRadioWrite` | `host.setRadio()`, `host.setRadioConnection()`, `host.setRadioSpectrum()`, `host.showRadioSettings()` (API 36), and transmitting: `host.sendRadioCw()`, `host.playRadioVoice()`, `host.setRadioPtt()`, `host.stopRadioTransmit()`; `host.suggestQso()` (API 12); a `command` hook's `setVfo`, `setPower`, `swapRadios` and `setAntenna` actions; `host.setAntenna()`, `host.setRotator()`, `host.stopRotator()`, `host.setEquipmentConnection()` and a rotator map turning the rotator (API 23) | read | 7 |
| `requiresRadioRaw` | `host.sendRadioRaw()`: any command in the radio's own protocol, unchecked; the install screen says so in those words | write | 11 |
| `requiresClusterRead` | `host.clusterStatus()`, `host.clusterLines()`, `host.clusterSubscribe()` and the `cluster` hook's `onLines` | | 10 |
| `requiresClusterSpot` | `host.clusterPostSpot()`: spots in the operator's name; a `command` hook's `sendSpots` and `autoRespot` actions, which post to the operator's other spot sources too | cluster read | 10 |
| `requiresClusterCommand` | `host.clusterSend()`: any command in the operator's name | cluster spot | 10 |
| `requiresSettingsWrite` | A `command` hook's `updateSetting`, `updateSettings`, `toggleExperiment`, `setEnterSends`, `setOpStyle`, `setKeyerSpeed`, `showKeyer` and `setAudioMuted` actions; `host.updateSetting()` (API 23): any setting Settings shows, unasked | | |
| `requiresDraftWrite` | `host.updateDraft()`: any field of the QSO the operator is composing, the call included; `freq`, `band` and `mode` also need `requiresRadioWrite`. `host.draftSuggestions` (API 25): contacts offered for the operator to pick; a `command` hook's `updateQso` and `setTime` actions; any field in a [`processQsoBeforeSave`](activities.md#processqsobeforesave) patch, which with neither this nor `requiresLogWrite` sets only the exchange, where the other station is and your own references | | 22 |
| `requiresLogWrite` | `host.logQso()`: a contact logged in the operation in front, on the extension's own, with no operator at the Log button; a `command` hook's `addQso` (except a `note` or `todo` event row), `updateOperation` and `markSegment` actions; any field in a `processQsoBeforeSave` patch | | 35 |
| `requiresLayoutControl` | `host.layouts`: switching the layout a view draws, bringing a panel to the front; reading layouts and writing the extension's own | | 23 |
| `requiresThemeControl` | `host.themes`: colors laid over the operator's theme in a view, a layout or a pane, while the extension runs; a `themeOverride` kept in a layout `host.layouts.apply` writes | | 34 |
| `requiresCapture` | `host.captures`: a [listener integration](integrations.md#listeners) handing the contacts another program logs to the captured QSOs, and saying whether it hears the program | | 32 |

A capability belongs to the bundle that declared it and to the
sub-extensions that bundle defines under its own key. A separately installed
bundle never inherits one through its name, and a bundle defines nothing
under another loaded bundle's key: `w7abc-lakes` cannot define
`w7abc-lakes-spots` while `w7abc-lakes-spots` is a bundle of its own.

## Settings placement

An extension that registers a `settingsPanel` says where it goes:

```json
"settings": { "section": "activities" }
```

| Key | |
| --- | --- |
| `section` | One of the app's settings sections. Prefer one that says what the extension is: `activities`, `hunting`, `contests`, `lookups`, `spotting`, `dashboard`. Four more suit an extension that tunes something the app already has a section for: `logging`, `radio`, `map`, `exports`. |
| `sidebar` | `true` asks for an entry in the Settings sidebar, for a panel that is a category of its own. Reviewed. |
| `common` | `true` lets the panel's fields flagged `common` appear in Common Preferences. Reviewed. |

The packer refuses a `settings` that is not an object, a key other than those
three, a `section` that is not a section key, and a `sidebar` or `common`
that is not a boolean. It does not refuse a placement beyond the usual, but
prints `held for review on the catalog` for each: no section for a
`settingsPanel`, a section outside the list, `sidebar` or `common`. The
catalog holds such an upload for an admin even from a trusted publisher.
[Settings panels](settings.md#where-an-extensions-settings-go) has the
whole rule, and what the app enforces against the manifest.

## Compatibility

| Field | |
| --- | --- |
| `api` | The extension API the bundle is built against: the **lowest** level that has everything it uses. An app that speaks an older level refuses the bundle at install and says so; the catalog offers each app the newest release it can run. [Packaging](packaging.md#api-levels) lists what each level added. |
| `sharedDependencies` | The libraries the app carries that your bundle reaches, with the version range you built against. |

The app carries `@ham2k/lib-callsigns`, `@ham2k/lib-country-files`,
`@ham2k/lib-cqmag-data`, `@ham2k/lib-dxcc-data`, `@ham2k/lib-format-tools`,
`@ham2k/lib-geo-tools`, `@ham2k/lib-operation-data`, `@ham2k/lib-qson-adif`,
`@ham2k/lib-qson-cabrillo`, `@ham2k/lib-qson-tools`, `i18next` and
`liquidjs`, and hands every extension the same instances. Naming one here
makes your build rewrite its imports into lookups on the app's copy, which
is worth roughly thirty times the bundle size. The app checks the ranges
before loading and refuses a bundle it cannot satisfy, naming the library
and both versions.

Like the built-ins, they are frozen ([Concepts](concepts.md)).
`@ham2k/lib-country-files` comes with its built-in country file already
loaded: `useBuiltinCountryFile` does nothing, `setCountryFileData` throws, and
`BIGCTY` carries only `entities`. Look calls up with `annotateFromCountryFile`,
or the SDK's `annotateCallAgainstCountryFile`.

**Declare the version you built against, not the oldest that compiles.** The
check compares versions and cannot see which functions a version has. A
library that gained an export satisfies a `^1.0.0` declaration on a host too
old to have it, and the bundle installs, loads, and throws the first time an
operator reaches the feature. The build's own message suggests the version
installed beside you; take it.

The scaffold declares the eight libraries the SDK's own modules reach, with
open-ended ranges to replace. Importing anything from the SDK pulls them in,
so deleting one from the manifest breaks a build that was working. The
packer refuses a bundle that reaches for a shared library without declaring
it, and one that declares a package the app does not carry. Which versions a
particular build of the app carries is in its `assets/extensions/index.json`,
under `sharedModules`.

## Fields only the app's own extensions use

Three fields are meaningful for the extensions built into the app and
**refused in a distributed bundle**:

- **No `category`** makes an extension core: always on, never listed. An
  installed bundle claiming it would be one the operator could neither see
  nor turn off.
- **`experiments`** gates availability against the app's own experiment
  catalog. A key the app does not define hides the extension permanently,
  with nothing in the UI to explain why.
- **`enabledByDefault`** is a shipping app's answer for extensions it carries
  whether the operator asked or not. An installed bundle is one the operator
  went and got, so the answer is always yes.

`geo` was the earlier name of `relevance`, and a manifest still carrying it
is refused at packing and at publishing rather than ignored: nothing reads
it, so accepting it would publish a regional extension as a worldwide one
and tell its author nothing.

The app itself does **not** refuse `enabledByDefault` or `geo` at install.
The packer and the catalog answer to the author, who can fix the manifest;
refusing at the door would tell the operator instead, who can do nothing
about a published manifest. Neither costs the operator anything: an
installed extension is on because they installed it, and an unread `geo`
makes it worldwide. What the app refuses is what it cannot run.

## What is checked, and where

**The packer** refuses: a missing `key`, `name`, `version` or `description`;
a key that is not `<callsign>-<name>`, uses `ham2k-`, or is not lowercase
letters, digits and hyphens; a missing `api`, one that is not an integer, or
one newer than the packer knows; `webSockets` under `api` 2, a `chasing`
hook under 9, a cluster grant or a `cluster` hook under 10,
`requiresRadioRaw` under 11; `protocols` under 31, `hdxip` under 35, or
naming a protocol or a direction the app does not have; a missing `category`;
`sharedDependencies` naming a package the app does not carry or giving no
range; an `about`, or a translation's, that is not a string, is blank or is
over 10,000 characters; `experiments`, `enabledByDefault` or `geo`; `adifFields` with neither
a `ref:` type nor `adifFieldsScope`; and every malformed `relevance` or
`settings` listed above. It reports all of them at once.

**The app**, at install, checks what the packer cannot know: that the key is
not one the app ships and does not begin `ham2k-` (waived for a bundle the
catalog served under that prefix); that `api` is one this build speaks; that
every `sharedDependencies` range is satisfied by what this build carries;
that `relevance` passes the same rules again; and that no entry name in the
zip escapes its directory. Each has its own message.

It also checks again what decides whether it can run the bundle and what the
bundle may do, for the bundle no packer wrote: that `api` is there and an
integer; that no grant, hook category, `webSockets` or protocol is declared
under an `api` older than the level that added it; that `version` is there;
that each field it reads has the type these pages give it; that the file
is under 16 MB; and that `index.js` does not start with an `import`, which
is a hand-written file nobody exported
([An extension without a build](plain-scripts.md)). A hook category is held to its level when the bundle
registers it too, listed in `hooks` or not: under an older `api` the hook is
not registered, and the log says which.

**The catalog** re-validates everything the packer does, and holds for
review the settings placements above.
