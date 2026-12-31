# The host API

```ts
import { host, hooks } from "@ham2k/extension-sdk"
```

`host` is the one way out of the sandbox. Every call crosses to the app, is
answered, and is held to a budget; a call that would exceed one is refused
where it is made, never queued and never dropped silently. `hooks` calls
other extensions' hooks without leaving the runtime. The last section lists
the **hook context**, the `ctx` every hook method receives.

The signatures below are the ones in `dist/index.d.ts`, which is the final
word where prose and types disagree.

## Network

### `host.fetch(url, options?)`

```ts
const { status, body } = await host.fetch("https://api.pota.app/park/US-1234", { timeout: 4000 })
```

`options`: `method` (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`), `headers`,
`body`, `redirect` and `timeout` in milliseconds. The answer is
`{ status, body }`, the body as text.

`body` is a string, sent in the charset your `Content-Type` names (UTF-8
when it names none), or from extension API 29 a `Uint8Array`,
sent exactly: only the array's own slice of its buffer, with the
`Content-Type` you set. That is how a file goes up, in a multipart body you
build yourself.

- **Only hosts your manifest's `domains` lists**, over https. A plain
  `http://` host is refused unless it serves http only and Ham2K's proxy
  fronts it (`api` 4). An undeclared host is refused at the call.
- **A wildcard entry never reaches the local network**: loopback, the
  private ranges, link-local, IPv6 unique-local, an IPv4 address written as
  IPv6, the unspecified addresses, and `localhost` or `.local` names. Name
  the host, declare `"local"` under `domains` (extension API 36) for gear
  whose address only the operator knows, or run the app in developer mode.
- **At most 8 in flight per bundle.** A ninth is refused rather than queued,
  so a `Promise.all` over a long list fails past the eighth; run them in
  batches.
- **The app stamps its own `User-Agent`** on every request and ignores yours,
  unless the manifest sets `allowUserAgentOverride`.
- **`timeout` clamps downward only.** You may declare a request not worth the
  app's default wait, never award yourself a longer one. Set it on anything
  optional: a hook fan-out shares one time budget across every extension in
  the category, so a request that stalls costs the others their answers.
  A timeout raced in JS settles your promise and leaves the request running;
  this one stops it.
- **16 MiB each way.** A larger body is refused before anything is sent, a
  string by its UTF-8 bytes; an answer past it is refused as it arrives.
- **A body buys time to send it** (extension API 35). The answer's headers
  come only after the whole body is up, so their wait grows by a second for
  every 16 KiB you send: a 512 KiB upload waits 47 seconds rather than 15.
  Your `timeout` still shortens it.
- **Up to five redirects are followed**, each hop held to the rules above.
  A 307 or 308 sends the body again; a 303, or a 301 or 302 after anything
  but a GET, goes on as a GET without it, and credentials never go to
  another host. `redirect: "error"` (API 29) refuses any redirect instead:
  the call rejects without sending anything on. The server that redirected
  may already have acted on the request, so treat the outcome as unknown.
  On the web build a refused redirect looks like a lost connection, and
  the call says it may have been either. A host the app reaches through
  Ham2K's proxy, which follows redirects itself, refuses `"error"` outright:
  one that serves plain http, and on the web build the others it proxies,
  except LoTW's upload, whose redirects the proxy hands back.

### `host.webSocket(url, { protocols? })`

Extension API 2. Returns at once, connecting, shaped like a browser's
`WebSocket` with `binaryType = "arraybuffer"`: `readyState`, `protocol`,
`send(data)`, `close(code?, reason?)`, and `onopen`, `onmessage`, `onerror`,
`onclose`. The app holds the connection; frames reach your callbacks
whenever the peer sends them, outside any hook call.

```ts
const ws = host.webSocket("wss://stream.example.com/spots")
ws.onopen = () => ws.send(JSON.stringify({ subscribe: "spots" }))
ws.onmessage = (e) => { /* e.data: string, or ArrayBuffer for a binary frame */ }
ws.onclose = (e) => host.setTimeout(connect, nextBackoff())
```

- **The manifest's `webSockets` is its own grant.** `wss://` to a listed
  host; plain `ws://` only to a local-network address, by the same
  definition the fetch rule uses, judged by the name's spelling and not by
  what it resolves to; `"local"` admits every local-network address over
  either scheme. A wildcard reaches none except in developer mode, and
  natively is refused a name that resolves to one too.
- **At most 4 sockets per extension, 1 MiB per frame** either way. An
  oversized `send` throws; an oversized inbound frame closes the socket with
  1009.
- **At most 12 opens a minute per bundle.** Reconnect after a growing delay;
  a loop reconnecting straight from `onclose` is refused at the thirteenth.
- **A refused socket fails the way a browser's does**: `onerror`, then
  `onclose` with 1006, never a throw from `host.webSocket`. The `onerror`
  message says why.
- **A runtime restart closes your sockets without an `onclose`**: the code
  that would hear it is gone. Open them again from `onActivation`.
- On the web build the browser sets the handshake's `User-Agent`, and plain
  `ws://` to a LAN address is blocked as mixed content.

### `host.protocols.listen(protocol, { port, group? })`

Extension API 31. Listens on a UDP port for another program's messages, in
a protocol the app speaks, and returns at once, listening. The app reads
each datagram and hands you the message in it, never its bytes; a datagram
that is not the protocol's is dropped. Messages reach `onmessage` outside
any hook call, as a WebSocket's frames do.

```ts
const n1mm = host.protocols.listen("n1mm", { port: 12060 })
n1mm.onmessage = (message, from) => {
  if (message.type === "contactinfo" && message.qso) remember(message.qso, from.address)
}
// from: { address, port }, where a program that sends from its own socket,
// as WSJT-X does, takes replies.
n1mm.onerror = (e) => host.log(`N1MM: ${e.message}`)
```

| Protocol | Program | Listen | Transmit | A message |
| --- | --- | --- | --- | --- |
| `n1mm` | N1MM Logger+ | its messages, and only its: `contactinfo`, `contactreplace`, `contactdelete`, `lookupinfo`, `RadioInfo`, `spot`, `AppInfo`, `dynamicresults`, and the `radio_setfrequency` and `Spectrum` it takes | all but `dynamicresults` | a contact message as `{ type, fields, qso? }`, its fields as N1MM sent them and the contact as a QSO; every other as `{ type, …fields }`, by N1MM's names with the first letter lowercased: numbers, true or false, times in milliseconds, frequencies in kHz |
| `wsjtx` | WSJT-X | every message | the commands it takes: `reply`, `haltTx`, `freeText`, `highlightCallsign`, `configure`, … | `{ type, id, …fields }`: `heartbeat`, `status`, `decode`, `qsoLogged` with its `qso`, …, the program's `id`, and the message's fields as WSJT-X names them |
| `pstrotator` | PstRotator's UDP Control | commands and answers | the same | `{ type: "command", azimuth?, elevation?, stop?, query? }`, `{ type: "position", azimuth? or elevation? }`, in whole degrees |
| `hdxip` | HDXIP: EpicLog, GridTracker and other logging programs (extension API 35) | batches of contacts, over UDP and TCP on the same port | contacts as ADIF, and a query for a program's contacts | `{ type: "records", transport, program: { id, version }, adifVersion, records }`, each record `{ fields, qso? }`: its ADIF fields by their upper-case names, as text, and the contact the app reads from them |

- **The manifest's `protocols` is the grant**: each protocol with
  `"listen"`, `"transmit"` or both. The install screen names the program and
  what you do with it.
- **A port is one socket**, shared by every extension on it. You hear
  everything that arrives on it, and a datagram a program sends to one
  address reaches all of you.
- `group` joins a multicast group, such as the one WSJT-X is set to send
  to, or names the address a program sends to: this device's, or a
  broadcast. It is a multicast or a local-network address.
- **At most 8 listeners per bundle.** `close()` stops one, and
  `onclose` follows. A port the app cannot bind gives `onerror`, then
  `onclose`, and so does a port another program also listens on when the
  first listener on it names no multicast or broadcast `group`: a datagram
  sent to this device would reach only one of them. A group it cannot join gives
  `onerror` alone.
- **A runtime restart closes your listeners without an `onclose`.** Listen
  again from `onActivation`.
- **HDXIP is an exchange, not a datagram.** `hdxip` listens on the port
  over UDP and TCP at once, and the app holds the whole exchange: it
  acknowledges each record, waits for the ones missing, and hands you one
  message per batch once the batch is complete, or once its sender has
  been quiet for 15 seconds, with what arrived. A program asking for
  contacts is not answered. `group` does nothing for it.
- **`advertise: { name, call? }`** announces an `hdxip` port over mDNS,
  as `_hdxip._udp` and `_hdxip._tcp`, for as long as the listener is open:
  under `name` (`NR0Q-Ham2K`), with the operator's `call`, and the app's
  own program name and version. Another program on the network may already
  hold `name`; the platform then renames yours. An advertisement that fails
  gives `onerror`, and the listener goes on listening. Extension API 35.
- **The web build has no UDP**: every listen ends in `onerror` and
  `onclose`.

### `host.protocols.transmit(protocol, message, { address, port })`

Extension API 31. Resolves once the datagram is sent. The app writes it
from `message`, so a message the protocol cannot say rejects, naming what
is wrong.

```ts
await host.protocols.transmit("n1mm", { type: "contactinfo", qso, fields: { contestname: "CQWWSSB" } }, { address: "255.255.255.255", port: 12060 })
```

- **`address` is on the local network**: this device, a private address, a
  broadcast or a multicast group. Never the internet.
- **N1MM**: `RadioInfo`, `spot` and `AppInfo` go out as N1MM broadcasts
  them, and `radio_setfrequency` and `Spectrum` as N1MM takes them, on its
  port 13064, each from its fields by the names it is heard with. For a
  contact message the app derives the fields from `qso`, and lays
  `fields` over them. Its `ID` is the QSO's `uuid` unless `fields` names
  another, so a later `contactreplace` or `contactdelete` matches it. Which
  program it says it comes from, its `app`, is yours to put in `fields`.
- **WSJT-X** takes commands on the socket it sends from: send them to the
  `from` address and port of a message it sent, naming its `id`. A `reply`
  carries a `decode`'s `time`, `snr`, `deltaTime`, `deltaFrequency`,
  `mode` and `message`, and answers that station as a double-click would.
  A field the command does not have is refused: a `reply` spread from the
  whole `decode` is, for its `new` and `offAir`. A field you leave out is
  false, zero or empty. In `configure`, a number or text you leave out is
  unchanged, but `fastMode` and `generateMessages` always apply: send the
  values a `status` reported to keep them.
- **PstRotator**: a `command` turns, stops or asks for an axis; a
  `position` answers for one axis. The ports are yours to set, to match
  PstRotator's: it listens on one, and answers the address that asked on
  the next.
- **HDXIP** sends `{ type: "records", adif }`, one entry of ADIF text per
  contact, as the `adif` exporter writes it, and resolves once the program
  has answered, with `{ expected, received, confirmed, rejected }`:
  `rejected` names each `adif` entry, by its index, that the program
  refused, with the `reason` it gave, or never acknowledged, with none. `to` takes a
  `transport`, `"tcp"` unless `"udp"`; over UDP the app sends 100 records
  at a time. A TCP program need not say what it took: `confirmed` is then
  false, and `received` is what was sent. Or `to` is `{ url,
  authorization? }`, POSTed to as one batch: a URL on the local network,
  or an https one on a host your manifest's `domains` lists, with
  `authorization` as the request's `Authorization` header. At most 10,000
  records at a time. A program that never answers rejects the transmit
  after about three seconds over UDP, and five to connect over TCP.
- **An HDXIP query**, `{ type: "query", filters? }`, goes to a program over
  TCP and resolves with `{ type: "answer", program, adifVersion, count,
  adif, lastQsoDate? }`: its contacts as one ADIF file, the shape a
  `transfer` hook's `pull` returns, how many there are, and the latest
  `QSO_DATE` among them. A filter names an ADIF field: `QSO_DATE`,
  `QSO_DATE_OFF`, `TIME_ON` and `TIME_OFF` take `[start, end]`, either end
  `null` for open; any other field takes a list of values, any of which
  matches. Every filter must match. An answer may hold a whole log, up to
  500,000 contacts. The transmit rejects when the program goes quiet for
  30 seconds, or stops before sending every contact it said it would.
- **Where the device is only to look at**, in [kiosk mode](commands.md#in-kiosk-mode)
  for a visitor who may not log, a message that commands the other program
  rejects: `radio_setfrequency`, a PstRotator turn, and every WSJT-X command
  but `haltTx`, `replay` and `highlightCallsign`. A stop, a question and a
  contact go out.
- **At most 600 datagrams a minute per bundle**, an HDXIP transmit counting
  as one. The web build rejects every transmit but an HDXIP one to a `url`.

### `host.protocols.discover(protocol)`

Extension API 35, under the manifest's `protocols.hdxip` with
`"transmit"`. Resolves, after about two seconds of looking on each mDNS
type, with the programs advertising `hdxip` on the local network, this
app's own advertisements left out. Each is `{ name, address, port,
transports, program?, programVersion?, call?, adifVersion? }`: its instance
name, the IPv4 address its host name resolves to, its port, the transports
it advertises (`tcp`, `udp`), and what its advertisement says of it. The
web build answers none.

```ts
const peers = await host.protocols.discover("hdxip")
const epicLog = peers.find((peer) => peer.program === "EpicLog")
if (epicLog) await host.protocols.transmit("hdxip", { type: "records", adif }, { address: epicLog.address, port: epicLog.port, transport: "tcp" })
```

- `protocol` is `"hdxip"`; any other rejects.
- On iOS and macOS the operator answers the Local Network prompt the first
  time; until then, and after a refusal, nothing is found.

### `host.captures`

Extension API 32, `requiresCapture`. A [listener
integration](integrations.md#listeners) hands the contacts another program
logs to the app's captured QSOs, follows them with the program's edits and
deletes, and says whether it hears the program.
Each takes the `key` of one of your own listener integrations, switched on;
any other call rejects, as does every call on the web build.

```ts
n1mm.onmessage = (message, from) => {
  const key = message.fields?.id ? `n1mm:${message.fields.id}` : undefined
  if (message.type === "contactinfo" && message.qso) void host.captures.add("n1mm", message.qso, { dedupeKey: key, sender: from.address })
  if (!key) return
  if (message.type === "contactreplace" && message.qso) void host.captures.replace("n1mm", key, message.qso)
  if (message.type === "contactdelete") void host.captures.delete("n1mm", key)
}
await host.captures.status("n1mm", { error: "port 12060 is taken" })
```

- **`add(integrationKey, qso, { dedupeKey?, sender? })`** resolves once
  the app has taken the contact, and rejects one without `their.call` or
  `startAtMillis`. It waits for the operator until they switch its
  `sender` on for your listener in an operation, and then joins that
  operation as it arrives; your contacts without `sender` share one switch.
  The same `dedupeKey`, or
  the same station call, their call, band, mode and start time without one,
  is the same capture, whichever listener captured it first.
- **`replace(integrationKey, dedupeKey, qso)`** and
  **`delete(integrationKey, dedupeKey)`** act on the contact you added under
  that key, or one the app captured under it when it listened for a
  protocol you listen to itself, and resolve false when there is none. A contact still
  waiting is changed or dropped, and a late copy of a dropped one is not
  captured again; one already in a log takes the fields the program
  changed, keeping what the operator or a lookup put there since, or is
  deleted from the log, which the operator can undo. A contact added with a
  `sender` follows that address alone, and any the operator has switched on
  for your listener: from another, both resolve false. The app takes the
  address from the message you are handling, so call them from `onmessage`,
  before you `await` anything.
- **`status(integrationKey, { error })`**: `error` shows on the
  listener's row why it cannot hear, and null clears it.

## Timers

```ts
host.setTimeout(fn, ms, ...args)     host.clearTimeout(id)
host.setInterval(fn, ms, ...args)    host.clearInterval(id)
```

Browser-shaped: extra arguments reach the callback, an id is a number,
either clear reaches either kind. They run outside any hook call, so there
is no `ctx` there. From extension API 3 the build points a bare
`setTimeout` in your bundle, npm dependencies included, at these; the app's
shared libraries run in the kernel and have no timers.

- **Real, monotonic time.** A timer is a duration the app sleeps for; it
  follows neither developer time travel nor a clock set back.
- **`setTimeout` never throws** for a function callback. A timer the app
  will not keep (past the cap, set while suspended, set before activation)
  gets an id that never fires, and the console says so once.
- **At most 16 live timers per extension.**
- **A budget instead of a minimum delay.** Every firing is charged what its
  callback took plus 1 ms per wake. Your callbacks may average **10% of real
  time**, with **five seconds** of burst. The wake charge alone puts a floor
  under intervals: at 10 ms or less none stays within budget. Anything that
  must move faster than a few times a second belongs in a scene binding.
- **Five callbacks in a row that throw** break the budget too; a promise a
  callback returns that rejects later is logged, not counted. So does a
  callback the engine has to interrupt for running past its limit, on native
  builds; the web build's Worker has no such limit, and a callback that never
  returns hangs it, as a hook that never returns does.
- **Breaking the budget suspends your timers** until the runtime restarts.
  Your hooks keep working. The console names the rule; in developer mode a
  notice names your extension.
- **Only a callback's synchronous part is measured.** Keep heavy work there,
  or in small pieces.
- **The app does not pause timers while hidden**, though the platform may:
  iOS suspends a backgrounded app, and a browser slows a hidden tab's timers
  to about once a minute. Stop and restart visible-only work from `onHide`
  and `onShow`.
- **A runtime restart cancels your timers.** Set them again from
  `onActivation`.

## Randomness

### `host.randomBytes(length)`

```ts
const entropy = await host.randomBytes(64)
```

Extension API 29. A `Uint8Array` of `length` bytes from the platform's
secure random source, fresh for each call. The runtime has no `crypto` on
any platform, so a library that signs or makes keys falls back to
`Math.random()` unless you hand it these. Fetch them before running code
that wants them synchronously, and seed the library's generator with them.

- **1 to 4096 bytes a call.** Any other length rejects.
- **No secure source, no answer.** Where the platform has none, the call
  rejects; it never answers from a weaker one.

## Signing

### `host.sign(field, data, hash)`

```ts
const signature = await host.sign("certificate", bytes, "SHA-1")
```

Extension API 32. `data` signed with the private key of your account's
`certificate` field `field` ([accounts.md](accounts.md)): RSASSA-PKCS1-v1_5
over its `"SHA-1"` or `"SHA-256"` hash, as a `Uint8Array`. The key stays
with the app, so a signature is all you ever get from it.

- **Your account's own key only.** Another extension's certificate cannot
  sign for you.
- **No certificate, no signature.** The call rejects when the field holds
  none, saying to choose one in the account settings. That includes a
  certificate chosen on another device: the key stays on the device it was
  chosen on, even when the account's credentials sync.
- **A Test signs with the file just chosen.** While your
  `testCredentials` runs, a certificate the operator picked but has not
  saved signs with its own key, so a Test checks the certificate about to
  be saved. Every other `host.sign` of the account signs with it too until
  the Test ends, an upload running meanwhile included.
- **At most 64 KiB of data a call.** Sign each record, or a hash of a
  larger whole, rather than a file.

## Storage and settings

### `host.kvGet(key)` / `host.kvSet(key, value)`

Key-value storage namespaced to your extension, in memory for the session:
a runtime restart clears it. A bundle holds at most **10 keys**, each key
plus its JSON value at most **4,096 characters**; a `kvSet` past either
throws, and setting `null` frees the key. For a session token, a cursor, the
last answer. Not a cache, not a database.

### `host.keychainSet(key, value)`

Extension API 31. Keeps `value`, any JSON, in the platform's secure storage
under `key`, for your extension alone; `null` removes it. For what the
operator enters that must not sit in plain settings, such as an API key the
operator pastes. Your hooks read it back on `ctx.keychain`, an object of
every key you keep (`{}` with none), from their next call. `ctx.keychain` is
absent, not empty, when secure storage could not be read: say so rather
than treating it as nothing entered. The limits are those of `kvSet`, 10
keys of at most 4,096 characters each; a `keychainSet` past either rejects,
as it does where secure storage cannot be written. Removing your extension
removes them. A settings panel that saves its own values keeps its secrets
here ([Settings panels](settings.md#the-secret-field-type)).

### `host.getSettings()` / `host.setSettings(values)`

`getSettings` is the whole read view: the app's resolved core values (theme,
locale, font scale, distance units, logging toggles, bands and modes,
privacy consents, the active profile's `operatorCall`, `operatorName`,
`operatorEmail`, `operatorClub` and `operatorSection`, `syncEnabled`,
`developerMode`, `appName`, `enabledExperiments`, `opStyle`) plus your
extension's groups under `extensions`, keyed `extension_<key>`: the one
`setSettings` writes, and one for each sub-extension and settings panel
keyed under yours. The app's values are every extension's to read, and
settings are not secrets. Another extension's groups are not in the view.
Credentials and accounts are absent by design: they live in the keychain,
through the `account` hook. The `operator*` fields beyond the callsign are
free-form and may be `''`.

`setSettings` writes into **your** group only; the namespace is added for
you. Persisted by the app, and the storage behind a Tier 1 settings panel's
fields. Your bundle's groups hold at most **131,072 characters** of JSON
between them with the write merged in, counting the group of every
extension the bundle defines; a `setSettings` past that throws and keeps
nothing. [Settings panels](settings.md#reading-and-writing-settings) has the
field-level view.

### `host.searchSettings({ args, kind? })`

For a `command` hook that changes a setting the operator named. `args` is
everything typed after the command word, whole; where the setting's name
ends and the value begins is decided by the app, since only its settings
catalog can tell `AVOID ZERO BEAT N` from `THEME DARK`. `kind` is `set`,
`show` or `hide`; the last two reach only visibility toggles and derive the
value from the verb. Matching is by subsequence over each setting's key,
aliases and label, across the app's settings and your bundle's own, and only
those the Settings screen would show right now. Another extension's settings
never match: not its panels' fields, its accounts, its assistants or its
integrations, and not the Cloud Sync switch, which shows the sync account.
Never rejects: an unmatched query answers
`{ found: false }`. A match carries `key`, `label`, `section`, `fieldType`,
the current value as `valueLabel` (and as `value` for a boolean only), the
coerced new value as `newValue` with its `newValueLabel`, `unchanged` when
they agree, and `expects` when the setting needs a value the text did not
give; a `secret` field's value is never included. `ambiguous` with
`candidates` means several settings matched, and `simple: false` means the
setting wants its own form: both are cases for the `openSettings` action
rather than `updateSetting`
([Commands & templates](commands.md#reaching-the-apps-settings)). This call
re-enters the runtime while your hook awaits it, which is safe; so does
`updateSetting`, and no other host call does.

### `host.updateSetting({ key, value })`

Extension API 23, `requiresSettingsWrite`. Changes a setting on your own
initiative, with nothing typed: an assistant turning on the RST fields as a
contest starts. `key` is the one `searchSettings` answers with, and only a
setting Settings shows right now has one. `value` is what the setting
holds: `true` or `false` for a switch, one option's `value` for a choice, a
number, or text. The operator is told on the status bar which extension set
what, so a change they did not make never comes from nowhere. Answers
`{ accepted }`, with `unchanged: true` when the setting already held the
value, which writes nothing and says nothing. Refusals carry a `reason`:
`invalid` for a key with no setting behind it, a value the setting does not
take, a setting edited in a form of its own (a list, a choice of several,
an account, a secret), one that restarts the extensions when it changes, or
another extension's assistant or its settings, which only the operator
turns on;
`rejected` when the setting refused the value or could not store it, with a
`message` saying so. A change that fails on the way instead rejects the
call, and the operator is shown a notice naming your extension.
Like `searchSettings`, it re-enters the runtime while you await it.

### `host.secret(name)`

A value built into the app, by name, or `null`. An installed extension sees
none, whatever key it claims. Nothing you ship can depend on one; where a
value is public anyway (a client id, a key a program hands out to every
app), make it a constant.

## Talking to the operator

### `host.showForm(form, state?)`

Opens a dialog from a [form definition](forms.md) with `state` pre-filled
and resolves with the submitted values, or `null` when canceled. A dialog is
one extension's at a time: while another extension's dialogs are up, yours
waits for them to close. You may have **3 open**, one over the other, **3
waiting**, and open **10 a minute**; past any of these the call throws, as
it does before your extension has activated. (A
bundle built with an SDK before 1.12.6 opens no dialog: its `host.showForm`
throws, and says to rebuild with a current SDK.)

### `host.showMessage({ presentation, title?, text, icon?, actions? })`

`presentation: "status"` is a line in the footer; `"dialog"` shares the
dialog surface and budget above, opening when the surface is free, and the
call answers at once, so a hook may await it. For a result a hook cannot
carry in its return value, such as a lookup hitting an authentication error.
Where a hook's result can carry a `userMessage` (spot posting), prefer that.

The app marks every dialog and notice of yours with your extension's name
([Forms](forms.md#whose-dialog-it-is)).

### `host.statusBar`

| Call | |
| --- | --- |
| `setMessage({ key, text?, title?, icon? })` | A transient one-line message under `key`, replacing the last one under it |
| `setProgress({ key, text?, title?, icon?, value? })` | A progress bar under `key`; omit `value` for indeterminate |
| `clear(key)` | Removes the message or progress under `key` |
| `showNotice({ key, text, title?, icon?, actions? })` | A richer, dismissible notice over the footer, kept under **Settings → About → Recent Notices** after dismissal; `text` is markdown. Notices queue oldest first, each shown until dismissed; one posted under a key still showing replaces it where it stands. `actions` are buttons: `{ label, type: "link", url }`, `{ label, type: "dialog", title?, text }` or `{ label, type: "account", key, subkey? }`, which opens one of your own extension's accounts and does nothing for any other key |
| `dismissNotice(key)` | Dismisses the notice under `key` |

Keys are namespaced to your extension. You hold at most **8 keys** in the
footer across messages, progress and notices; every string in a call is at
most **1,024 characters**, a notice's `text` **16,384**; messages and
progress reach the footer at most once every **100 ms**, the latest under
each key winning, so a download may post every chunk; notices are **10 a
minute**. Past any of these the call throws.

### `host.fyi`

| Call | |
| --- | --- |
| `post({ key, category, text, icon, priority?, iconColor?, textColor?, radio?, expiresInSeconds?, action? })` | A message on the FYI line under the call info, replacing the one under `key`. `category` is `alert`, `warning`, `operational` or `info`; `priority` `high`, `normal` (the default) or `low`; `text` one line of inline markdown; `icon` a Material Design Icons name; `iconColor` and `textColor` `#RRGGBB`, `#AARRGGBB` or (API 34) [a theme color's name](scenes.md#the-render-environment) such as `tone.good`, drawn in the theme the line is in; `radio` `A` or `B` for a message about one radio, shown in that radio's set alone, omitted for one about the station, shown in both; `expiresInSeconds` takes it down on its own, 1 to 86,400; `action` is run by the tap that puts it away, one of the notice actions above, its `label` not shown |
| `clear(key)` | Takes down the message under `key` |

Extension API 14. The line shows every message's text, the most severe
first — high-priority alerts, then what is under way, then the other alerts,
the warnings and the information — and gives them room in that order, so a
long message late in the line is cut short; a tap opens it in full for a
moment, and a tap on one shown in full runs its `action` and dismisses it.
The operator may dismiss any of yours: the same key posted again within
three minutes stays down, unless it comes back more severe. Keys are
namespaced to your extension. You hold at most **4 messages** on the line;
`text` is at most **256 characters**, every other string **1,024**; past
any of these the call throws. Posts reach the line at most **once a
second**, the latest under each key winning, so post every reading: the
line changes no faster than the operator reads it. `clear` lands at once.

### `host.updateInterpretation(input, interpretation)`

One-way, like `log`. Pushes a later interpretation for the same `input` a
`command` hook's `interpret` was called with, for a hook that answers with a
placeholder and fills it in when a fetch lands. Discarded when the field has
moved on. [Commands & templates](commands.md#answering-later).

### `host.suggestQso({ qso, operationUuid? })`

Extension API 12, `requiresRadioWrite`. Puts a station into the logging
fields of the operation in front, as tapping its spot does: `qso.their.call`,
and `freq`, `band`, `mode` and `refs` where given; nothing else reaches the
fields. With `operationUuid`, only that operation's. Answers
`{ accepted }`, false when no such operation is open. The Chasing view is in
front as an operation is while it is on screen with none open over it, under
the `operationUuid` `''`, for this, `updateDraft` and `draftSuggestions`
alike. It tunes the radio as a
tap does, and it is refused except from inside your own panel's `onEvent`:
it answers the operator clicking something, never a timer or a render.

### `host.updateDraft(patch, { replace?, set?, operationUuid? })`

Extension API 22, `requiresDraftWrite`. Changes the QSO the operator is
composing in the operation in front, or in `operationUuid`'s only (an
assistant passes `operation.uuid` from its `observe`). The patch is laid
over the fields as they stand: a map merges key by key, so
`{ their: { sent: "599" } }` leaves the call; `null` clears a field;
anything else, a list of `refs` included, replaces it whole. Every field is
open to it, the call included, at any moment: the operator may be typing in
another field, which keeps its caret. With `replace: true` the patch is a new
contact instead, as tapping a spot starts one, and needs `their.call`.
A field of the wrong kind rejects, naming it, and changes nothing: `notes`
and the calls are text, `their` and `our` are objects, `refs` is a list of
refs, each with a `type` and plain values (text, numbers, true or false), a
grid is a Maidenhead locator, `lat` comes with `lon`, and `startAtMillis` is
a whole number a `Date` can hold; a number written as text, `freq: "14074"`,
is taken as the number. A top-level field the app does not know goes in as it is, except
`history`, the app's record of where the contact came from, which a patch
never sets or clears. A grid written or cleared without `lat` and `lon`
clears the coordinates beside it, which would otherwise outrank it.
`freq`, `band` and `mode` move the radio with the fields, so a patch naming
any of them also needs `requiresRadioWrite`. `set` (API 35) names the
[logging set](#logging-sets) whose contact it changes. Answers
`{ accepted }`, false when no such operation is open, an existing QSO is
open for editing in place of the draft, or the set is not there.

### `host.logQso(qso, { set?, operationUuid? })`

Extension API 35, `requiresLogWrite`. Logs a contact in the operation in
front, as its Log button logs one, with nobody at the button: an FT8
sequencer logging on the 73, say. With `operationUuid`, only while that
operation is the one in front. `qso` is read as `updateDraft` reads a
patch, and a field of the wrong kind rejects the same way; it needs
`their.call`, and is timed now when it has no `startAtMillis`. While the
contact being composed is this one (the same call, the reports, band and
mode `qso` names, and its grid or none), the logging fields log it, with whatever the
operator added to it; where they would not (an exchange the operation's
scoring still wants), it stays in them for the operator to finish. Any
other contact being composed stays as it is, and this one is logged
beside it. `freq`, `band` and `mode` go in the log as written and move no
radio, so need no radio grant. A contact logged on its own records your
extension as where it came from, as one your command adds does; one the
fields log is the operator's, as their Log button's is. With `set`, only
that [logging set](#logging-sets)'s fields are asked whether they hold it,
and a contact logged on its own is that set's radio's.
Answers `{ logged }`, false when it was not: no such operation in front,
the set not there, or left in the fields.

### `host.getDraft({ set?, operationUuid? })`

Extension API 35. The new contact a [logging set](#logging-sets) holds in
the operation in front, or in `operationUuid`'s only: what the operator has
typed, as it would be logged, the exchange on its refs. Answers
`{ set, qso }`, the set read and its contact, `qso` `null` while the
set's fields hold nothing; `null` when no such operation is open, an
existing QSO is open for editing, or the set is not there. Needs no grant:
it reads what the operator typed, as `observe` hands an assistant.

### Logging sets

Under SO2R the logging panel has two sets of fields, `A` for the logging
radio and `B` for Radio B, each composing its own contact; without it, `A`
alone. `updateDraft`, `logQso` and `getDraft` take `set` (API 35) to name
one: a click on a call a decoder copied from Radio B fills set B's call,
wherever the keyboard is. Left out, `updateDraft` and `getDraft` take the
set the keyboard is in, as `operating` marks its radio in
`host.listRadios`, and `logQso` asks every set whether it holds the
contact, logging it on its own as the keyboard's set's when none does.
Naming `B` while SO2R
is off is answered as no such set, never redirected to `A`; a `set` that
is neither rejects.

### `host.updateScene(instanceId, patch)`

Extension API 25. Changes the scene a placement of your panel shows, now,
with no render: `patch` applied to the scene its last render, event answer
or update left ([Changing a scene in
place](scenes.md#changing-a-scene-in-place)). `instanceId` is the
placement's, from its render args. Answers true when the app applied it,
false when it shows no scene from that placement, or not the one the patch
was taken from, in which case it renders the panel again. Rejects, applying
nothing, when a step cannot apply or the scene it would leave is not a
valid one. Only your own panels' placements.

### `host.showPanel({ panel, title? })`

Extension API 35. Opens one of your own panels, by its descriptor's `key`,
in a pane over the view in front: a card at a pane's width on a large
window, the whole screen on a phone, as the app opens its own detail panes.
It is that panel as a placed pane is, rendered with the view's render
arguments, woken by the same triggers and answering events through
`onEvent`, under an `instanceId` of its own: the panel's id with `#modal`.
That placement keeps its own config, apart from every pane placed in a
layout, `host.updateScene` reaches it by that id, and `onPlacement` hears
it placed while it is open. `title` heads the pane until a render's own
`title` replaces it, as one replaces a tab's.

It answers the operator, so it is called only from your panel's `onEvent`
answering a click, and within the five seconds the app gives that answer:
from a timer, a socket, a render, any other hook, or an event with a
`gesture` or a drag's `change`, it throws, since it would open over what the
operator is doing with nothing on screen asking for it. A command opens one
with its [`showPanel` action](commands.md#interpreting).

It answers at once: `{ accepted: true }`, the pane opening as soon as the
dialog surface is free, or `{ accepted: false, reason }`: `invalid` for no
panel of yours by that key, `open` while that panel is already open in a
pane of this kind, `busy` while another extension's dialog is up, since it
would otherwise open whenever that one closes, and `unavailable` with no
view open to open it over. It
closes when the operator closes it, or when an `onEvent` answer carries
`close: true` ([Events and results](scenes.md#events-and-results)).

It is a dialog as `host.showForm`'s are, on the same surface and the same
budget: one extension's at a time, **3 open**, **3 waiting** and **10 a
minute**, past which the call throws.

### `host.showFullSize(instanceId, show?)`

Extension API 35. Shows a placement of your own panel full size, as the
operator's double tap on its title does, or with `show` `false` puts it
back. `instanceId` is the placement's, from its render args. Only the pane
in the view in front takes it, a dialog or the command palette over that
view included: one in a view under another, or in the pane `host.showPanel`
opened, is `missing`.

Showing answers the operator, as `host.showPanel` does: only from your
panel's `onEvent` answering a click, and from anywhere else it throws. A command shows one
with its [`showFullSize` action](commands.md#interpreting). Putting a pane
back takes nothing from the operator, and any hook may.

Answers `{ accepted }`, and a refusal carries a `reason`: `missing` when no
view in front shows the placement; `editing` while its layout is being
edited; `busy` while the operator has another pane full size, which is not
taken from them; and `unexpandable` for a panel declared `expandable:
false`.

### `host.draftSuggestions`

Extension API 25, `requiresDraftWrite`. The contacts the call being typed
could be, offered on the line under the call info, where the operator picks
one with a tap or Alt-Y. A pick lays the suggestion's `qso` over the contact
as `updateDraft` lays a patch; walking past the last suggestion puts the
contact back as it was.

| Call | Does |
| --- | --- |
| `post({ forCall, drafts, operationUuid? })` | Offers `drafts`, at most ten, for `forCall`: the call field's text you were asked about, `qso.their.call` in an assistant's `observe`. Each is `{ qso, notices?, alerts? }`: the fields a pick fills, and the verdicts `ctx.scoreCandidates` gave it. A `qso` carries `their` (text values, `call` among them, never `sent`: the report is the operator's), `refs` (`{ type, ref }`, text values) and `notes`, and nothing else: a pick fills in the station, never the radio, the time or the record. Anything else rejects, as do a `forCall` or call past 32 characters, and more than 16 verdicts of each kind or one past 64 characters. An empty `drafts` takes your list down. Answers `{ accepted }`, false when no such operation is open |
| `clear({ operationUuid? })` | Takes your list down |

The list shows only while the call field reads `forCall`, or a call picked
from it: one left behind by typing on is never shown, so there is nothing to
take down as the operator types, nor after a contact is logged — a list
posted before the field was last emptied never shows again. Each extension
keeps one list for each operation, `operationUuid`'s or the one in front's,
and the line shows the newest made for what the field reads. While a pick
stands, the line keeps the list it was picked from: a list you post for the
picked call waits until the operator types. Order the drafts as you would have the operator read them:
the line shows as many as fit whole, from the first, so a phone may show
three where a wide panel shows all ten.

### `host.layouts`

Extension API 23, `requiresLayoutControl`. The layouts the operator's views
draw: Operation, Logs, Chase and Home each keep a list, and draw one of them.

| Call | Does |
| --- | --- |
| `list()` | Every view: its `view` name, the `active` layout's id, its `layouts` (`id`, `name` as the operator sees it, `description`, and `mine` on those you made), whether one is `open` now and whether the operator is `editing` its layout; while one is open, the `panels` its arrangement holds |
| `switch({ view, id })` | Draws `id` in every open view of that kind, and in the next one opened. The operator is told on the status bar |
| `focus({ panel, view? })` | Brings `panel`'s tab to the front wherever an open `view` (`operation` unless given) holds it, as a tapped spot brings up the log. Nothing is said: what comes to the front is the change |
| `get({ view, id? })` | Layout `id`, the one drawn when left out, as a layout document in `document`. Secrets are left out of its panels' settings |
| `apply({ view, document, as?, id?, name?, description? })` | Writes `document` as a new layout of yours (`as: "new"`, the default), or in place of (`"replace"`) or added to (`"add"`) your layout `id`. Answers the new layout's `id`, and the panels the view cannot hold as `skipped`. The operator is told on the status bar |
| `remove({ view, id })` | Deletes your layout `id`, and whatever its panes held. The operator is told on the status bar |

`switch` and `focus` answer `{ accepted }`, and a refusal carries a
`reason`: `invalid` for a view or layout id there is no such thing as;
`editing` while the operator is editing that view's layout, which an
extension never changes under them; `missing` from `focus` when no open view
of that kind holds the panel; and `unavailable` from `switch` on a device
that does not offer named layouts, where the operator would have no way to
switch back, or while no view of that kind is open and its list of layouts
has lost their names, which the operator is told when they next open one.
Switching to the layout already drawn is accepted and says nothing.

**A layout document** is a layout file as an object: the
`"ham2k-layout": 1` version, the `view` it came from, its `name`,
`description` and the `extensions` whose panels it places, and an
arrangement under `wide`, `narrow` or both. An arrangement is the view's
`options` and a `root`: a `split` (`horizontal` or `vertical`) with its
`children` and their `weights`, or a set of `tabs`. A tab names a `panel` by
its id, with `instance: true` for one placed once of several, its pane
`options` and its panel's `settings`; or holds a `container` of its own.
`get` answers one, and a file the operator exported reads the same way.

**You change only the layouts you made.** `apply` with `as: "new"` makes
one: it joins the view's list and is not drawn until you `switch` to it.
`replace` and `add` write into it at once, and a view drawing it redraws;
`replace` puts each class the document has in its own place, and a document
of one class into the class on screen. `add` puts the document's panes in a
new column at the right. None of it reaches an edit the operator has open.
A layout stops being yours once the operator saves an edit to it or renames
it, and a copy they make of it is theirs: their work is never overwritten.
Each panel instance you place gets an id of its own with its settings; a
panel placed once keeps the settings it shares with every layout showing
it. A pinned pane, the log on a phone, is put back when the document leaves
it out.

`get`, `apply` and `remove` need a view of that kind open, and refuse
`closed` otherwise. They also refuse `editing` and `invalid` as above, and
`apply` and `remove` refuse `unavailable` on a device that does not offer
named layouts. A `themeOverride` in a view's or a pane's `options` is kept
only from an extension that declares `requiresThemeControl` (API 34);
without it `apply` leaves the overrides out and answers `themeDropped`. The
address of a Web Site pane (`website`) is the operator's to type: `apply`
leaves a document's `url` for one out, and the pane asks for it, unless a pane
of theirs has that very address already. So start from what `get` answers to
change a layout and keep the addresses typed in it.
`apply` answers `invalid` with a `message` for a document
that is not a layout, and `empty` when it places nothing the view can hold.
`notOwn` is a layout that is the operator's, or another extension's. The last
layout a view has is never removed: `remove` refuses it `invalid`. A
`switch`, `apply` or `remove` that fails on the way, rather than being
refused, rejects the call, and the operator is shown a notice naming your
extension.

### `host.themes`

Extension API 34, `requiresThemeControl`. Colors of your own laid over the
operator's theme: a coach dimming the Operation view at night, a contest
helper tinting the pane of its panel.

| Call | Does |
| --- | --- |
| `override({ key, scope, patch })` | Lays `patch` over the operator's colors at `scope`, under your own `key`, in place of what you laid under it before |
| `clear(key)` | Takes your layer `key` away, if you hold one |

**`scope`** is a whole `view` (`operation`, `logs`, `chase` or `home`), one
`layout` of it by its id from `host.layouts.list()`, or the pane that holds
a `panel`, in whichever layout places it. Never both `layout` and `panel`.
A panel's own id reaches every pane holding one of it; an instance's id, as
`host.layouts.list()` names it, reaches that pane alone, over the panel's
layer.

**`patch`** is an override, the shape of a layout's `themeOverride`: a
`theme` by its id, a `mode` (`light` or `dark`), tokens set under `colors`
as a [theme document](themes.md#colors) sets them, and tokens changed in
bulk under `adjust`, by name or by a prefix ending in `*`:

```ts
await host.themes.override({
  key: "night",
  scope: { view: "operation" },
  patch: { mode: "dark", adjust: { "*": { darken: 0.15 } } },
})
```

Your layer sits over the operator's override at the same scope, and under
anything at the next scope in: a layer over the whole view is under a
pane's own override. Several layers at one scope are laid in the order
first stated. The operator is told on the status bar, naming your
extension, when a layer changes the colors and when one is taken away. One
stated again as it was says nothing.

**A layer lasts while your runtime runs.** It is never stored: your
extension disabled or updated takes it away. When the runtime restarts,
your layers stay drawn until your extension has activated again, and the
ones you have not stated again by then go. An assistant states its layers
again when `observe` is called with `open`.

You hold at most 16 layers at once; change one you hold, or clear one, to
lay another.

Both answer `{ accepted }`, and a refusal carries a `reason`, with
`message` saying more where there is more to say: `invalid` for a `key`
that is not 1 to 64 characters, a `scope` naming no view or a `layout` the
view does not keep, or a `patch` that sets nothing, is over 16 KB as JSON
or has something wrong in it; `tooMany` for a new layer past your 16;
`unavailable` where the app draws no themes.

## Reading the app

| Call | Answers |
| --- | --- |
| `host.getVersionInfo()` | `{ platform, edition, version, versionName, buildNumber, gitSha }`; `buildNumber` is `null` on a development build |
| `host.theme.get()` | `{ key, brightness, colors }` (API 34): the app's own theme in the mode it is in, `colors` every color by name as a panel's [render environment](scenes.md#the-render-environment) has them. For a hook that is not a panel; a panel reads its `environment`, the theme of its own pane. Nothing announces a change: ask when you draw |
| `host.getLocation()` | `{ latitude, longitude, accuracyMeters? }`, or `null` when location is unavailable, denied or off. `accuracyMeters` (API 32) is the fix's horizontal accuracy in metres and is present only when reported. Needs `requiresLocation`; may prompt the operator the first time |
| `host.translate(key)` / `host.translateAll(keys)` | One of the app's own strings by dot-path key in the active locale, or `null`; many in one round trip |
| `host.log(message)` | A line in the app's debug output, prefixed with your key |

## Reference data

The rows a `dataFile` registration fills ([Activities](activities.md#datafile))
are read back through five calls. Each row is a `LookupRow`:
`{ category, subCategory?, key, name?, lat?, lon?, flags?, data? }`.

| Call | |
| --- | --- |
| `dbLookupSelectOne(category, key)` | One row by key, or `null` |
| `dbLookupSelectAll(category, query, subCategory?, activeOnly?)` | Rows matching `query` on key and name, the first 100 found. `subCategory` filters in the query, which matters because of that cap: a common word matches thousands of rows worldwide, and filtering afterwards can empty an already-truncated set. `activeOnly` drops rows whose `flags` is 0, the convention for a reference its program has retired |
| `dbLookupSelectByLocation(category, lat, lon, delta, activeOnly?)` | Rows within `delta` degrees of a point |
| `dbLookupFindCalls(category, call, { match?, limit? })` | For a dataset keyed by callsign: the rows whose key `call`, the text being typed, could be, matched as `ctx.findCalls` matches the log, each with its `match`. Closest first, then by key; 20 unless `limit` says otherwise, never more than 100. Keys are compared as stored, so store them uppercase. Rejects as `ctx.findCalls` does. Extension API 25 |
| `dbLookupSelectInBounds(category, bounds, { activeOnly?, limit? })` | Every row inside `{ south, west, north, east }`, nearest the center first, at most `limit` (default 500, never past 1,000); `west` past `east` is a box across the antimeridian. Only an app that sends `SuggestArgs.bounds` answers it, so call it only when `bounds` arrived |

The SDK's `nearbyLookupRows` reads either the point or the bounds case for
a `suggest` hook, and the `referenceActivity` factory uses it for you.

## Accounts

A hook of an extension that registers an `account` finds the operator's
stored `credentials` and `session` on `ctx.account`. `host.setAccountSession(session)`
stores a session (a token, an expiry) for that account, in the keychain
beside the credentials. [Accounts & sync](accounts.md) has the hook.

## The radio

Capabilities in the manifest gate every call; [Radio control](radio.md)
documents them.

| Call | Needs | API |
| --- | --- | --- |
| `host.listRadios()`, `host.readRadio(id?)` | `requiresRadioRead` | |
| `host.setRadio({ id, selection?, … })` | `requiresRadioWrite` | 7 |
| `host.setRadioConnection({ id, selection?, connected })` | `requiresRadioWrite` | |
| `host.setRadioSpectrum({ id, selection?, mode?, spanHz?, refLevelDb?, speed? })` | `requiresRadioWrite` | 6 |
| `host.sendRadioCw`, `host.playRadioVoice`, `host.setRadioPtt`, `host.stopRadioTransmit` | `requiresRadioWrite` | 7 |
| `host.sendRadioRaw({ id, selection?, text \| bytes, replyMs?, until? })` | `requiresRadioRaw` | 11 |
| `host.showRadioSettings({ id, selection? })`: the logging radio's settings dialog, from a panel's click | `requiresRadioWrite` | 36 |
| `host.listEquipment()`: the antenna switches and rotators, and amplifiers from 32 | `requiresRadioRead` | 23 |
| `host.setAntenna({ id, port, antenna })`, `host.setRotator({ id, azimuth, elevation? })`, `host.stopRotator({ id })` | `requiresRadioWrite` | 23 |
| `host.setEquipmentConnection({ id, connected })` | `requiresRadioWrite` | 23 |
| `host.setAmplifier({ id, key })`, `host.setAmplifier({ id, power })`: an amplifier's key or power | `requiresRadioWrite` | 32 |
| `host.modems.open(kind, { radio? })`: the app's CW, RTTY, FT8 and FT4 decoders on a radio's receive audio; `host.modems.kindFor(radio?)`, the one it reads the radio with as tuned | `requiresRadioRead` | 35 |

## The DX cluster

Extension API 10. The app holds one connection to the node the operator
picked, logged in as the operator, and extensions share it.
[Spots](spots.md#cluster) has the hook that receives lines.

| Call | Needs |
| --- | --- |
| `host.clusterStatus()`, `host.clusterLines({ after?, limit? })`, `host.clusterSubscribe({ match?, filter? })`, `host.clusterUnsubscribe()` | `requiresClusterRead` |
| `host.clusterPostSpot({ freq, call, comment? })` | `requiresClusterSpot` |
| `host.clusterSend(command)` | `requiresClusterCommand` |

On the web build every cluster call answers `error: 'unsupported'`.

## Band annotations

Extension API 20. What you say about the bands, for every panel that draws
them: [Spots](spots.md#bandannotations) has the annotation's shape and the
hook that answers for a band.

| Call | Does |
| --- | --- |
| `host.bandAnnotations.put(annotations)` | Adds them, replacing any you put under the same `key`; one without a `key` is only ever added. You hold at most 1,000; a malformed one rejects the call and puts none |
| `host.bandAnnotations.remove(keys?, { source? })` | Takes the ones you put under `keys`, or every one you put; with `source: 'user'` (API 22), the operator's band tags under `keys`, only by key |

They last until you take them, they expire, or the runtime restarts: put
them again from `onActivation`.

## Spots

Extension API 21. Spots on the board as they happen, rather than at the
next `fetchSpots`: [Spots](spots.md#spots) has when each one goes.

| Call | Does |
| --- | --- |
| `host.spots.replace(spots, { source? })` | Replaces every spot `source` holds (your extension's key by default; any key one of your `spots` hooks is registered under) |
| `host.spots.put(spots, { source? })` | Adds them, replacing any held under the same `key`; one without a `key` is only ever added. A push that would leave a source over 5,000 is refused; a malformed spot rejects the call and pushes none |
| `host.spots.remove(keys?, { source? })` | Takes the ones held under `keys`, or every one `source` holds |
| `host.spots.mark(ids, mark)` | An [assistant](assistants.md)'s word on any source's spots, by the `id` `getSpots` hands them with: `{ icon?, color?, note?, boost?, hidden? }` (`color` as `#RRGGBB`), replacing what it said before about those ids. Refused to an extension whose manifest does not list `assistant`; at most 1,000 held |
| `host.spots.unmark(ids?)` | Takes your marks off `ids`, or every mark you put |

## Calling other extensions

```ts
import { hooks } from "@ham2k/extension-sdk"
const entries = await hooks.invokeForRefs("adifFields", "fieldsForOneQSO", { qso, operation }, refs)
// [{ key, ok, value | error }, …] in priority order
```

| Call | Asks |
| --- | --- |
| `hooks.invokeAll(category, method, args)` | Every hook in the category, **your own included**: a hook that delegates within its own category re-enters itself |
| `hooks.invokeOne(category, key, method, args)` | One extension's hook, by key. Prefer this over filtering `invokeAll`'s results |
| `hooks.invokeForRefs(category, method, args, refs)` | Only the extensions that answer for one of `refs`, each by its strongest `ref:` claim, plus for `adifFields` those whose manifest sets `adifFieldsScope: "always"` |
| `hooks.invokeAllSequential(category, method, initialArgs, fold)` | Every hook one at a time in priority order, threading each result into the next call's arguments |

No bridge crossing: these run inside the runtime. They are how an exporter
collects every program's ADIF fields, and how the lookup orchestrator folds
one source's answer into the next.

**Rules:**

- Only the categories meant to be asked by other extensions for data can be
  called this way: `adifFields`, `lookup`, `lookupService`,
  `recentContextLookup`, `callNotes` and `export` (`COMPOSABLE_CATEGORIES`).
  A hook you call runs with its own extension's account and settings, so
  every other category is refused before a hook runs: `account`, `command`,
  `form`, `syncTransport`, `ref:<type>` and the rest, your own extension's
  hooks included. The call rejects with an error naming the category, and
  your hook fails with it.
- The `category` parameter is typed `ComposableHookCategory`, so `tsc`
  catches a refused category at build time. The kernel refuses it whatever
  SDK the bundle was built with.
- To reuse your own code, call the function, not the hook.

## The hook context

Every hook method's second argument. Fields marked `?` are absent on an app
older than the feature; call the optional reads as `ctx.getSpots?.()`.

| Field | |
| --- | --- |
| `online` | Whether the device has a network connection. For an operation without assistance, every lookup runs with it false |
| `developerMode?` | Whether developer options are on |
| `locale?` | The app's active language: `en`, `es`, … |
| `appName?` | "Ham2K Logger", on every platform and edition |
| `edition?` | `dev`, `next` or `prod` |
| `apiVersion?` | The extension API the app speaks, which may be newer than your manifest's `api`: for offering something only where the app can honor it. Absent on an app older than API 33 |
| `distanceUnits?` | `kilometers` or `miles` |
| `decimalSeparator?`, `groupingSeparator?` | What the operator writes numbers with; [Text and locale](localization.md#numbers) |
| `dateOrder?` | `mdy`, `dmy` or `ymd`, the device's order for a numeric date |
| `gridPrecision?` | 6 or 8, how many characters the operator shows a locator with |
| `enabledExperiments?` | Keys of the experiments on for this user |
| `experiments?` | The experiment catalog: `{ key, name, aliases }[]` |
| `opStyle?` | Each logging set's operating style, `{ A, B? }` (`B` under SO2R): `run`, or `normal` for search and pounce, the default. What each new contact records; needs no radio. Absent while the operator does not track styles (Track run / S&P operating styles, in Settings › Logging). API 19 |
| `account?` | `{ credentials?, session? }` for an extension with an `account` hook |
| `getOperation?(uuid)` | One operation's data with `uuid` folded in, a contest's refs marked `contest: true` (API 25), or `null` |
| `listOperations?({ limit?, open? })` | The operator's operations, the most recent first, as the list of operations shows them: `{ uuid, stationCall, title, refs, grid, qsoCount, startAtMillisMin, startAtMillisMax, open, front }`, a contest's refs marked `contest: true`, where `open` is one a view shows now and `front` the one in front. With `open: true`, only the open ones, the front one first, which reads none of the rest. Deleted ones are left out. `limit` is 50 when omitted, never more than 500; a malformed or unknown option rejects; `[]` where the host keeps no log. Extension API 25 |
| `getQsos?(operationUuid)` | Every contact in the operation, oldest first, soft-deleted ones excluded, event markers (`band: 'event'`) included; `null` when the operation is unknown or the host has no log access, distinct from `[]`. Every extension reads one shared copy of the log, which asks the app only for what changed since the last read, so the whole log crosses the bridge once; each call gets a new array. From API 9 its QSOs are that shared copy, frozen: a write throws, so copy what you mean to change. Under an older `api` each call gets QSOs of its own |
| `getScores?(operationUuid)` | The operation's score as the app holds it: each scorer's tallies for the whole operation, as its [`scoring` hook](scoring.md#scoring) last summed them up (a `ContestScorer`'s `summarizeScore`), by scorer key (a contest's or an activity's is its extension's key, the app's own DXCC, states and bands `core`), contests first, then activities, and `core` last: `{ [scorerKey]: { [tallyKey]: ScoreTally } }`. It reads what is held and never scores, so a contact logged a moment ago may not be counted yet. `null` where `getQsos` is, `{}` for an operation not scored yet. Extension API 28 |
| `getChecklist?({ program, holder?, edition? })` | A [chasing program](scoring.md#chasing)'s checklist as the app keeps it, yours or another extension's: each filled slot at the best claim on it, `{ holder, ref, band, mode, level, label? }`, every holder's unless `holder` names one, in the program's current edition unless `edition` names another (an `event` program has none, so name it). `null` where the app keeps no checklist for the program, or has not yet built it from the whole log at the program's current `version`: count the log with `getQsos` then. The checklist takes a contact in a moment after it is logged, so a panel reading it declares the [`checklist` trigger](panels.md#triggers) beside `qsoLogged`. Extension API 35 |
| `getHistoryForCall?(call, options?)` | The most recent contacts logged with `call` across every operation, newest first, five unless `limit` says otherwise and never more than 50; `[]` for none. Options narrow before ordering: `refType` (a ref on the contact or its operation), `refPrefix` (such a ref whose code starts with it, ignoring case; with `refType`, the same ref must pass both), `refsSegmentAware: true` (read an operation's refs as they stood at each contact, so a rove's second park is seen), `operation`/`excludeOperation`, `band`/`excludeBand`, `mode`/`excludeMode` (`SSB` matches its sidebands, `CW`/`PHONE`/`DATA` their families), whole UTC days `fromDate`/`toDate`, exact instants `fromTime`/`toTime` (both also as `…Millis`); all bounds inclusive. A malformed or unknown option, or an include option with no values (`operation: []`), rejects. Every host at API level 2 or later applies them; an older host may ignore the options and answer the latest five unfiltered, so below level 2 re-check on the results what you rely on; an empty answer there means none among the latest five |
| `findCalls?(call, options?)` | The callsigns logged before, across every operation, that `call`, the text being typed, could be: the whole call (`exact`), a call it appears inside (`partial`), or one a single edit away (`oneEdit`: a character changed, added or removed, or two neighbors swapped). A `?` in `call` stands for any one character and turns one-edit matching off. Each comes as `{ call, match, count, lastAtMillis }`: how it matched, how many contacts it has, and when the latest started (`null` when none has a start time). Closest matches first, then the most worked, then the most recent; `[]` for none or no log access. Takes `getHistoryForCall`'s filters, which narrow the contacts counted, with `match` (one kind or a list of them, every kind when omitted) and `limit` (20 when omitted, never more than 100). A `call` holding anything but letters, digits, `/` and `?`, or longer than 20 characters, or a malformed or unknown option, rejects. A partial match reads every callsign in the log, about 12 ms on 300,000 contacts. Extension API 25 |
| `scoreCandidates?(candidates, options?)` | What logging each of `candidates`, an object of QSOs by your own keys, would be in the operation open in front, judged by the scorers that judge the contact being typed: each key's `{ notices, alerts, icons?, value? }`, such as `duplicate` or a new multiplier, absent where no scorer had anything to say. `value` (API 30) is the most points a scorer the operation names gives it, never an `'always'` scorer's nor one a hunted reference brought in; an extension declaring an older API is answered as before, with no `value` and no entry for a candidate a scorer only valued. Each candidate is a QSO as far as it is known: `their.call`, `band`, `mode`, `refs`. The operation is `options.operationUuid`, by default the hook's own `operation`, and only while it is open in front; `null` when it is not, and while the app is still scoring a long log (the first pass after it opens, or a pass running past a second), when asking again shortly answers. In the Chasing view it is always `null`: Chasing judges its spots by the operator's goals, not by scorers. At most 20 candidates a call; more rejects. Extension API 25 |
| `getExchangeFields?(qso, options?)` | The exchange fields the logging row draws for `qso` in the operation open in front: each `text`, `options` and `serial` control of an activity the operation runs, in the order they are sent, with the `extensionKey` of the extension that declared it. `qso` is a contact as far as it is known, `their.call` and `opStyle`, and reaches the activities' [`loggingControls`](activities.md#controls) as the row's own contact does, so a field that follows the call follows yours: ask about `9A1A` and 9A DX answers its county list, about `DL1ABC` its zone. A decoder reads from them what to expect after `5NN`: an `options` list, a `pattern`, a `numeric` field, a `suggestedValue`. The operation is `options.operationUuid`, by default the hook's own `operation`, and only while it is open in front; `null` when it is not, and when an activity could not be asked, as while extensions restart: ask again later. Extension API 35 |
| `getSpotsForCall?(call, maxAgeMinutes?)` | The spots the app already holds for `call`, newest first, no older than `maxAgeMinutes` (default 30) by the spot's own time. Reads the cache and never fetches, so it is cheap enough for a lookup |
| `getSpots?(options?)` | The spots board the app holds, never a fetch. By default the operator's own board, filtered and merged as their Spots Panel shows it, so one spot can stand for several stations (`their.call` comma-joined); `filter: 'all'` starts from every held spot, one per source report, and `filter: 'sources'` (API 19) from those of the sources the operator has on, with none of the panel's other filters. `maxAgeMinutes`, `band`, `mode` (or a family: `SSB`, `Phone`, `CW`, `Digital`) and `source` (a source's hook key, carried on each spot as `hookKey`) narrow it. Each spot carries `annotations` (`worked`, `isSelf`, `notices`) when there is an operation to judge it against (`operationUuid`, or the hook's own `operation`); the verdicts are the ones the app already holds for the operation on screen, so the call never waits on a scorer, and another operation's spots come back unannotated rather than guessed. From API 12 each also carries `display`: `icons`, every icon the row may show as `{ icon, iconColor?, kind }` for `scoring`, `chasing` and `reference` in that order, no icon twice (the panel draws three, at least one of each kind there is while three allow, references giving way first); `icon` and `iconColor`, the first reference's, and all an older host sends; and `emoji`. From API 21 each spot carries its `id` (a merged one its reports' `ids` too), what [`host.spots.mark`](spots.md#spots) names; an assistant's marks come first among `icons` as `kind: "assistant"`, with `display.notes`, `display.boost`, and `display.hidden` on a spot one hid, which only `filter: 'all'` answers with. From API 28 each spot carries `guess`, what the app's offline lookups guess of the station as the operation on screen runs: `state`, `arrlSection`, and `grid` and `lat`/`lon` only where a lookup placed it (never its country's centroid), each part absent where nothing knows it, and the whole until the board has looked the call up, or wherever `annotations` is; the `spots` trigger fires when an answer lands. `annotate: false` returns spots as their sources gave them. The spots the operator makes on this device come under `hookKey: 'local'`: the station being worked, and a call not fully copied (`W1A?`). They are no extension's to push to. The operator's band tags are no spots: `getBandAnnotations` has them. A malformed or unknown option rejects. A panel's `spots` trigger fires whenever this answer may have moved |
| `getBandAnnotations?({ band, station? })` | What is said about the band: what extensions put with `host.bandAnnotations`, the operator's band tags (`source: 'user'`), and what the `bandAnnotations` hooks answer, for `station`'s location, by default the station of the hook's own `operation`. Never waits on a hook: the first read of a band asks them in the background, and a panel's `spots` trigger fires when they answer or anything put changes. Expired ones are left out. Each carries its `band`, `importance` and `source`. [Spots](spots.md#bandannotations) has the shape. API 20 |

The log reads carry a whole log across the bridge the first time; fine when
exporting, not on a per-keystroke path. The spot reads are cheap.
