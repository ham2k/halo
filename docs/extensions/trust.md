# Trust and isolation

This page says what the app assumes about an extension, by where it came
from, and what it keeps one extension from doing to another. The rules are
the same whatever SDK a bundle was built with, and for a bundle built with
none: the kernel and the app hold them, not the SDK.

## Where an extension comes from

The app treats an extension by its source. There are five.

| Source | What it is | Who looked at it | What the operator is asked |
| --- | --- | --- | --- |
| Built in | The app's own extensions, compiled with it: ADIF, scoring, the lookup service, templates, the command sets, sync | Ham2K wrote it | Nothing: it is part of the app |
| Pre-loaded | A catalog release shipped inside the app, byte for byte what the catalog serves | A Ham2K reviewer, as for any catalog release | Nothing at install; it is installed when the operator switches it on, and from then on it is a catalog install |
| Catalog | A release installed from the [catalog](publishing.md) | A Ham2K reviewer read its manifest before anyone could install it. The catalog never runs the bundle | The consent screen, on every install and every update |
| File or link | A `.h2kext` the operator opened, or a link that handed one to the app | Nobody | The same consent screen, which says the extension is not from the catalog and that nobody at Ham2K reviewed it, and names the host a link's bytes came from |
| Dev server | A build the [dev server](getting-started.md#iterate) hands the app | You | To allow the connection. The extension runs until the app quits or the server stops |

What differs between them:

- **The key.** `ham2k-` is refused to a file, a link and the dev server. A
  catalog install holds it only while the app's record says the bundle came
  from the catalog. A key the app builds in is refused to every other source.
- **The bytes.** A catalog install must hash to the catalog's listing, and a
  mismatch is refused before the bundle is opened. Nothing checks a file's
  or a link's bytes against anything.
- **Pulling.** The catalog can revoke a version or disable a key, and the
  app stops loading it at the next update check, a file install of a
  disabled key included.
- **Updates from somewhere else.** An update whose source differs from the
  installed copy's is asked about on its own, naming both, before it may use
  the logins the installed copy saved.
- **What the app keeps for itself.** `host.secret` answers only a built-in
  extension. A built-in extension's dialogs, messages and notices are the
  app's own; every other extension's are marked with its name
  ([Forms](forms.md#whose-dialog-it-is)).

What does not differ: the manifest. A catalog release gets no grant a file
install would not get, and a built-in extension reaches the network, the
radio and the cluster through the same manifest fields as yours.

## What every extension can do

Three things need no grant, and the consent screen lists them on every
install so that an extension asking for nothing is not read as one that can
do nothing:

- **Read the whole log**: every operation and every contact in it, through
  the [hook context](host.md#the-hook-context).
- **Read the operator's callsign, name, email, club and section, and the
  app's settings**, through `host.getSettings`.
- **Show dialogs, messages and notices**, each marked with the extension's
  name and held to the [budgets](concepts.md#the-host).

Everything else is declared in the manifest and shown on the same screen:
the hosts it may reach, and each grant
([Capabilities and consent](concepts.md#capabilities-and-consent)). A call
the manifest does not cover is refused where it is made.

One entry there is a claim and not a grant. An extension whose `hooks` lists
`activity` and a `ref:` entry may
[write a contact as it is saved](activities.md#processqsobeforesave), on an
operation or a contact carrying such a reference: the exchange, where the
other station is, and its own references. Where the contact carries it and the
operation does not, it fills in blanks and replaces nothing. The screen names
the programs it claims. Any other field needs `requiresDraftWrite` or
`requiresLogWrite`.

## Who a call is from

The kernel records your extension's key when your bundle defines it, and at
activation hands your copy of the SDK a host-call function bound to that
key. Who is calling is what the kernel recorded. Nothing in a call's
arguments can name another extension: the app drops a caller named there and
uses the kernel's.

Every call that acts as your extension, or reaches something kept for it,
goes through the bound function:

| What | Calls |
| --- | --- |
| The network | `host.fetch`, `host.webSocket`, `host.protocols`, `host.modems` |
| Storage | `host.kvGet`, `host.kvSet`, `host.keychainSet`, `host.setSettings`, `host.sign`, `host.secret`, and what the app reads for `ctx.account` and `ctx.keychain` |
| The operator's screen | `host.showForm`, `host.showMessage`, `host.statusBar`, `host.fyi`, `host.updateScene`, `host.showPanel`, `host.showFullSize`, `host.draftSuggestions` |
| The log and the board | `host.logQso`, `host.updateDraft`, `host.suggestQso`, `host.spots`, `host.bandAnnotations` |
| The station | `host.getLocation`, every [radio and equipment call](radio.md), every [cluster call](spots.md) |
| The app itself | `host.updateSetting`, `host.layouts`, `host.themes.override`, `host.themes.clear` |

The kernel also has an entry any script in the runtime can call without
being anyone. It refuses every call in the table, so a bundle that skips the
SDK, or calls before it has activated, gets the reads every extension has
and nothing that belongs to an extension: `host.getSettings` there answers
the app's values and no extension's groups.

## What one extension is kept from

These hold between any two extensions, whatever their sources:

- **Storage.** Key-value entries, settings groups, keychain values, account
  credentials and the secrets of a settings panel are kept under the key of
  the extension that wrote them, and no other extension reads or writes
  them. `host.getSettings` shows an extension its own groups only.
- **Grants.** A grant is the bundle's that declared it. A sub-extension
  shares its bundle's grants, and a separately installed bundle whose key
  extends yours (`w7abc-notes-extra` beside `w7abc-notes`) shares nothing.
- **Dialogs.** A dialog answers only to the extension that opened it:
  another extension cannot name it, drive its callbacks or read what the
  operator typed into it. One extension's dialogs are up at a time.
- **Sockets and listeners.** A socket, a protocol listener and a modem
  belong to the extension that opened them, and their events reach no other.
- **The debug output.** The app writes the key on every `host.log` line, and
  marks a line it cannot place `[?]`. No extension writes a line under
  another's key, or one that reads as the app's own.
- **The realm.** The built-ins, the kernel and the shared libraries are
  frozen before any bundle loads, so no extension can replace what another
  calls. What you keep in your own module scope is reachable only from your
  bundle.
- **Hooks.** Only the [data categories](host.md#calling-other-extensions)
  can be called by another extension, and a hook called that way runs as its
  own extension, not as its caller. Every other category is called by the
  app alone. A hook is registered only under its own extension's key, so no
  extension answers a call the app addresses to another's.
- **API levels.** A grant, a hook category or a protocol newer than the
  level a manifest declares is refused at install, held back at start and
  not registered, whoever packed the bundle.

## What isolation does not cover

Every extension runs in one runtime, beside the kernel. The rules above are
the kernel's and the app's bookkeeping, not a wall between engines, and some
things are shared on purpose:

- **The log, the operator's profile and the app's settings** are every
  extension's to read. Do not put anything in a log field, or in a setting,
  that another extension should not see. Credentials go in an
  [account](accounts.md) or the keychain.
- **What your data hooks return** is readable by any extension that calls
  them: a `lookup` answer, an `export`, a `callNotes` entry.
- **Time.** A hook that loops without returning holds the runtime for every
  extension until the engine interrupts it, and the web build's engine never
  does. The [budgets](concepts.md#the-host) bound what one extension can
  queue, not how long one call runs.
- **Priority.** Where the app calls the best hook in a category, an
  extension that registers a higher priority is called in place of yours.
  Priority is not a grant, and nothing reserves a category.

An operator deciding whether to install an extension is deciding whether to
let it read their log and act within what its consent screen lists. Nothing
on this page makes an extension from a file or a link safer than its author.
