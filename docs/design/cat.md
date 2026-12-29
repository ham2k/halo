# CAT — station equipment and radio control

Controlling radios — and eventually antenna switches, rotators and relay boards — from the app.
Station Configuration itself is available to everyone; keying, Enter Sends Messages and the CAT
server are still experiments (app/experiments.yaml).

This document records the shape of the layer and, more importantly, *why* it is that shape. The
model it serves is in [data-model.md](data-model.md) § Stations.

## The constraint that decides everything: JS cannot hold a connection

The obvious design is "equipment is another extension type" — extensions already contribute
activities, contests, spots, lookups and exports. That does not work here, and it is worth being
precise about why, because the reason is structural and not going to change on its own.

`packages/halo_quickjs/src/halo_qjs.h` exports exactly ten `halo_qjs_*` functions, and none of
them opens a serial port or a raw TCP socket. What the sandbox does have — timers, and WebSockets
to hosts a manifest names — the host lends it, and neither is a serial port or a raw TCP stream.
JS runs only when Dart calls into it: a hook, a socket frame, a timer's wake.

So a JS hook cannot:

- hold a serial or raw TCP handle to a radio,
- buffer a partial frame from one across time,
- push an unsolicited frequency change up to the app.

All three app-polo drivers do all of those things (`FlexRadioDriver` runs a 60 s resync
`setInterval`; the FT-891 and IC-705 drivers run 5 s poll loops; all three keep mutable session
closures). That code does not port. On top of that, the JS runtime restarts on any extension
enable/disable and on a crash-backoff — driver state in JS would evaporate mid-QSO while the
socket stayed open, a failure mode polo had no analogue for.

HaLo's own precedent already answers this. Every long-lived concern in the app keeps its loop in
Dart and lets the extension supply one stateless call:

| Concern | Dart owns | Extension supplies |
|---|---|---|
| Sync | `SyncEngine`'s loop | `syncTransport` — moves one payload |
| Data files | `DataFileManager`'s scheduling, download, cache | `dataFile` — a URL and a row mapper |
| Spots | `SpotsPanel`'s `Timer.periodic` | `spots.fetchSpots` — one fetch |

**CAT follows the same rule: Dart owns transports, sessions, timers, framing and state.**
Handlers are Dart classes in a registry. There is no `equipment` hook category, and adding one for
a capability with no author waiting on it would be speculative surface.

When a third-party author does need to define a rig, the bolt-on point already has a precedent:
`SettingsView` merges Dart `SettingsGroup`s and JS `settingsPanel` hooks into one sorted list.
`EquipmentRegistry` can gain an extension-fed source the same way. The likely shape is a
*declarative* rig definition — command templates, response patterns, a poll list, interpreted by
Dart — not executable JS.

## Layering

```
Settings → Station Configuration      app/lib/views/station_panel.dart
   │ reads/writes
CatService (ChangeNotifier)          app/lib/services/cat/cat_service.dart, and its parts:
   │                                    cat_connection.dart       — connect, retry ladders, teardown
   │                                    cat_readings.dart         — what an arriving reading does
   │                                    cat_equipment_store.dart  — stored equipment, secrets in the keychain
   │                                    cat_peer_offers.dart      — radios offered to and followed from peers
   │                                    cat_keying_surface.dart   — CW, voice and PTT forwarders
   │                                    cat_tracking.dart, cat_discovery.dart, cat_vfo_snap.dart, …
   ├── EquipmentRegistry              equipment_registry.dart   — the variants derived from the models
   │     └── models                   equipment_models_<family>.dart, equipment_bridges.dart
   ├── transports                     transports/tcp_transport.dart (conditional export)
   └── per-node _NodeRuntime          connection + session + status, keyed by node uuid
   │ writes vfoA (P3)
RadioService                          app/lib/services/radio_service.dart
   │ VfoStore
LoggingControls                       packages/halo_widgets/lib/src/logging_controls.dart
```

### Transport ≠ driver

A **transport** knows about sockets and bytes and nothing about radios. A **driver** knows about a
radio's protocol and is handed nothing but already-framed bytes. This is what polo concluded and
wrote into its own code — `Ic705Driver.js`'s header: *"This driver only deals in already-framed
bytes handed to it by a transport — it has no idea whether those bytes arrived over the network,
USB-serial, or anything else."* Its architecture review explicitly *undid* the one place the
separation had leaked (radio-model identification by USB VID/PID had ended up inside the transport).

The (model × transport) pair is still what a configured node is bound to — that pair is what decides
the connection settings, and `EquipmentVariant.key` is what a node stores. What changed is who
authors it and what the operator picks.

The authoring and picking unit is an **`EquipmentModel`**: one radio, named once, holding a variant
per transport it can be reached over. The operator picks "Icom IC-705" and then how it is
connected; a model with one variant never asks. The registry **derives** the flat `EquipmentType`
list from the models, so a model and its pairings cannot disagree about which variants exist.

Everything that varies between a radio's transports lives on the variant, and that list is longer
than it looks — for the IC-705 the driver's overrides, the prefilled defaults, the hardware-verified
status and the troubleshooting notes *all* differ between WiFi and USB. Hoisting any of them onto
the model would be wrong for the one radio that has two variants.

The reason this beats a flat list of pairs is not tidiness, it is that the flat list asked the
operator the wrong question first. Finding an IC-705 under "Icom (CI-V) — USB serial" requires
already knowing the radio speaks CI-V. The name on the front of the radio is what they have.

Two consequences worth stating, because both are load-bearing:

- **Variant keys are persisted, and renaming one requires a forwarding entry.** Nothing fails when a
  key changes on its own — the node simply stops resolving, and the panel shows it as a type that no
  longer exists with everything the operator configured still inside it. So a rename goes in two
  places: the variant, and `renamedTypeKeys` in `equipment.dart`, which is applied when a record is
  read so the new key is what gets written back at the next save. Those entries are permanent —
  the record being migrated was written by a build with no upper bound on its age. The shipped key
  set and every forwarding entry are asserted in `cat_equipment_registry_test.dart`, so a rename has
  to be a deliberate edit and cannot point at a pairing that no longer exists.
- **A secret belongs to the catalogue, not to the pairing a node is on.** The editor renders every
  variant's fields at once, so a node bound to a transport with no credentials of its own still
  arrives at storage carrying the password belonging to the transport beside it. `_stashSecrets`,
  `storedSecretFields` and `removeNode` therefore all ask `EquipmentRegistry.allSecretFields`;
  scoping any of them to the node's own pairing writes that password into the plain prefs blob, or
  strands it in the keychain, or hides that it exists. Only `_configWithSecrets` — "what does THIS
  connection need?" — is the pairing's question.
- **Two variants of one model may not disagree about a default.** All of their `defaultConfig`s seed
  the form together (that is what makes switching transport land on sensible values with no
  re-seeding logic), so a key they prefill differently has one box and one of the two answers is
  unreachable. A registry self-check forbids it, because there is no run-time symptom.
- **Every real transceiver also runs as the placeholder.** The registry derives one more variant
  per model with a maker (key `<model>-placeholder`, `placeholderVariantFor`): the model's name on
  the placeholder radio's driver and transport, offered after the model's own pairings in the
  editor's connection choice. It is
  how an operator puts their own rig on the log before there is a cable or an address for it —
  except on iOS, where a radio with no other pairing is left out of the catalogue (§ Bluetooth LE serial).
  Bridges and the stand-alone placeholder get none. The keys are derived but still persisted, so
  the shipped-key test lists them one by one.
- **A node with no port or address is *unconfigured*, not invalid.** `EquipmentTransport.isUnconfigured`
  says so (a blank serial port, a blank host); the editor then skips that transport's own checks,
  the row says "Not configured" and its plug is disabled, and `_connect` answers
  `_ConnectOutcome.unconfigured` without trying — which the retry ladders treat as done, not as a
  failure to retry.
- **The editor's tabs are the model's own pairings; the derived ones wait behind Other.** The
  connection choice shows the variants a model declares, then the placeholder, as tabs. A variant
  the registry derives for every model of its kind (`EquipmentModel.offersBehindOther` — Serial
  over TCP for any serial model, Bluetooth LE too for a serial radio) sits in the menu of a last
  **Other…** tab instead: the same few on every model would otherwise bury the ways this one is
  connected. The menu opens under its tab. A pick from it
  becomes a tab, ahead of the placeholder, for as long as the editor is open, and a node already
  on one opens with it as a tab. The menu lists only what is not a tab yet, and Other goes once nothing is left behind it — or
  never shows, for a model with none to offer (`EXP 500MP` off, say).
- **Bluetooth serial is the serial transport under another name.** A paired radio's SPP profile is
  one more serial port to the OS, so `BluetoothSerialTransport` subclasses `SerialTransport` and
  changes only its key and which ports it ranks first (those with no USB identity). A model offers
  it only where the radio, or the interface made for it, has one — the IC-705, the Q900, and the
  TX-500MP through a LiNK500MP — with the same defaults as its USB variant, which the registry's
  self-checks require. Bluetooth **LE** is a different transport altogether; see § Bluetooth LE
  serial.
- **Re-typing a node drops its connection.** Switching transport replaces both the transport and
  the driver, and a live runtime holds a session the old driver built over a connection the old
  transport opened. `CatService.updateNode` disconnects on a typeKey change *only* — an edited host
  or a corrected name must not drop a working radio.

The editor renders every supported variant's fields at once and narrows them with FormRenderer's
`visibleWhen`, rather than rebuilding per transport. That inherits one contract, stated in
FormRenderer's own `_visibleElements` doc: a hidden field is still registered, still holds its
value, and is **still passed to the validator on submit**. So the editor resolves the pairing from
the form's `transport` value and asks only that one — otherwise the IC-705's serial port, required
and invisible, would refuse to save a perfectly good WiFi radio. The upside of the same contract is
why it is worth it: switching transport and back keeps what was typed, with no state to thread.
A driver field that declares a `visibleWhen` of its own (a rotator's elevation fields, shown only
for an az/el rotator) keeps it: the editor passes both, as a list FormRenderer reads as "all of",
rather than replacing the driver's with its transport condition.

The **protocol codec stays one shared pure file per protocol family**. Duplicating glue is cheap;
duplicating frame parsing duplicates parsing bugs. Polo's evidence is unambiguous — its pure codec
files were its highest-confidence code, and every bug it had to fix lived in an I/O layer.

### One connection, several receivers

A remote K4 and a FlexRadio are each one connection however many of their receivers the station
uses. `SharedConnectionPool` (transports/shared_connection.dart) holds one physical connection per
radio, keyed by what names the radio (the K4's pairing identity, the Flex's host and port), and
leases it to each receiver's node. One owner speaks the protocol on it (`K4SharedSession`,
`FlexRadio`) and reads the wire once; each node's session is a facade the owner hands out, which
routes its receiver's reports to its own node. The last lease released closes the connection.

The reason is the radio's, not tidiness. The K4 has one auto-info stream, one key queue and one
transmitter to own. A Flex's second `sub slice all` breaks the audio of the slices the first one
covers, in the operator's headphones, and a meter socket, DAX stream and client binding are each
one per connection. What is the radio's — the K4's TX owner, the Flex's transmitter, CWX buffer
and DVK — has one owner at a time among the receivers, and what it reports reaches every node of
it.

The leases must agree on how the connection is opened: a Flex's slices take their host, port and
driver settings from the radio's own entry, never their own, so a slice's computer voice
settings cannot make it ask for a different connection.

**A Flex with several stations (multiFLEX).** Each GUI station on a Flex has its own transmit
slice, its own `transmit` object (the power read back, the TX frequency), its own DAX channel
numbers, and `xmit 1` keys the transmit slice of the station a client is bound to (captured on a
FLEX-6600, 4.3.16). Any binding can read and tune any slice. So a slice is followed on a
connection bound to the station holding it: the pool keys one per station, `host:port#<client
id>`, from the station the radio last said holds the slice, and that connection binds to it by
its id. A slice no station is known to hold yet rides the plain `host:port` connection, bound to
the owner of the first slice it follows, and moves onto its station's once the radio says whose
it is. On a connection bound to another station, a slice is not keyed (it reads why), gets no
DAX stream, and its station's slices alone count when a free DAX channel is chosen or the TX
flag moved.

A slice is named by its letter and whose it is, since two stations both letter theirs from A:
"Slice A on this app" for HaLo's own, "Slice C on AetherSDR" for another program on this
computer, "Slice A on SmartSDR at MOCHIMA" for one elsewhere (`CatDevices.flexSliceName`). The
program is the client's `program` without the platform SmartSDR adds (`SmartSDR-Win`); the
computer is its `station`, left off when the client named none (the program stands in for it).
"This computer" is HaLo's own station name, compared without case, by its first host label, and to
the 15 characters a NetBIOS name keeps; HaLo's station going by the program's name, on a computer
with no name of its own, matches nobody.

**HaLo's own station on a Flex.** "New Slice", offered while the radio has a slice free where a
set is put on the radio (its picker's question, and the Slice field in its editor), registers HaLo as a GUI client of the radio (`client gui`, program `Ham2K`, station
this computer's name or the one the Flex's editor gives it) on a connection of its own, beside the
one bound to another station; the pool keys it `host:port#station`. The radio opens a slice and a
panadapter for a new station by itself, and each later "New Slice" opens another with
`display pan create`. The radio keeps a station's slices under the id it gave it (`client gui`'s
answer), which is kept on the radio's entry and read as the station's connection opens, so the
next connection brings them back. Each station letters its own slices from A, and the radio's
number for one can change between connections, so an entry of HaLo's own (`<device>/rx:own-A`)
finds its slice by its letter among the slices HaLo's handle holds. A slice is HaLo's by the
radio's client id for it, not by name: SmartSDR on the same computer goes by the same one. An X on
an owned slice's pill closes it on the radio, with the split slice HaLo opened for it
(`display pan remove`, which takes every slice on the panadapter with it, or `slice remove` of
each while a third slice is on that panadapter: a split slice opens on its set's).
So does nothing using it. Read slice by slice on the radio, a slice of HaLo's station is in use
while an entry in a role reads it — the Main VFO, Radio B, a position's slot, a scope following
another radio — by its letter or by its number (the radio's own entry reads slice 0, which "New
Slice" makes HaLo's on a radio with no other), or while it is a set's split. One that has been in
no use for 30 seconds is closed, its entry's or not: a leftover's entry may ride the radio's
connection all the same. The 30 seconds are a swap of two SO2R sets' radios through their pickers,
which leaves one slice in no role until the second pick. Left open, an unused slice plays through
the radio's speaker beside the slice in use, takes one of the radio's few receivers, and comes back
at every connection. Its entry goes, its name, settings and position's picks kept on the device
(`flexClosedSlices`) for the next slice of its letter, which comes back under the same id: a panel
or an extension pinned to it finds it again; an entry reading it by number goes too. Only as a live
connection to HaLo's station describes the slices, never by the numbers a past connection listed,
and not while "New Slice" or a picked slice is being added, which has no role until its pick lands.
A Radio panel or an extension setting naming a slice is no use of it, and neither is a peer device
driving it: a station cannot tell which of the radios it offers a peer picked. Another station's
slices are that station's, and stay.

A Flex slice entry that nothing of the operator's is on — no set logs from it, no position has
picked it, it has no picks or settings of its own — goes once its connection has settled that the
radio is not running that slice: closed in SmartSDR, say. One whose own connection is not up goes
the same way once a live connection to the radio says the slice is closed, and nothing of the
operator's has been on it for a while; never while the radio is off, nor for a slice still open,
whoever holds it. Slice A is the radio's own entry and stays; a slice a set logs from stays and
says it is not open.

A receiver that finds the connection dead (gone silent, or its driver says so) closes it for every
receiver on it: released alone, the other receivers would keep the dead connection open, and its
reconnect would lease the same one again.

### Drivers never touch app state

A session is constructed with an `EquipmentSink` — `send` and `report` — and never sees a socket,
a timeout, a reconnect policy, or any store. Polo's drivers called `dispatch(setVFO(...))`
directly, which works for exactly one radio and couples every driver to the app's state shape.
Reporting readings to the manager instead is what makes a driver testable with a plain fake sink,
and what makes a second device a map lookup rather than a rewrite.

`CatService` is the only writer of CAT-sourced state.

The sink carries twelve kinds of report, and the differences between them are load-bearing:

| Report | Lands on | Says |
|---|---|---|
| `report` | `EquipmentState.vfo` | where the radio is |
| `reportPower` | `.power` | RF output, watts; never called by a driver that has not asked |
| `reportDiagnostic` | `.diagnostic` | what the driver worked out, in the device's editor and the equipment report, never a row |
| `reportProblem` | `.problem` | connected, answering, and unable to do what was configured |
| `reportChannels` | `.channels` | every channel the equipment offers, for equipment with several |
| `reportTransmitting` | `.telemetry.transmitting` | keyed or not; gates relays and the snap, so "receiving" and "nobody asked" must differ, and a driver that cannot tell never calls it |
| `reportMeter` | `.telemetry.meters` | one meter's reading, stamped; readings expire rather than clear, so an unkeyed radio keeps its last panel |
| `reportKeyerSpeed` | `.keyerSpeed` | the radio's WPM as it reports it, only from a `CwKeyerSession` |
| `reportCwProgress` | `CatService.cwProgress` | what the keyer is sending on the app's behalf, null when idle |
| `reportVoiceActivity` | `CatService.voiceActivity` | what the voice keyer is playing or recording for the app, null when idle |
| `reportSwitchState` | `.switchAntennas`, `.switchPorts` | what an antenna switch routes where — both lists together, since a port names its antenna by key |
| `reportAlive` | `.stale` (re-armed) | the equipment answered with nothing about its state; only ever for something the radio sent. The CI-V driver calls it for every frame from its radio, since a TX-status or meter answer carries no reading and a radio answering only those is still there |

A capability few drivers have reports through a **sink of its own** instead,
which `CatService`'s sink implements and a driver reaches with
`if (sink case final TunerSink t)` — so the many fakes and sinks with no use
for it need not grow a method:

| Sink | Lands on | Says |
|---|---|---|
| `SpectrumSink` | `CatService.spectrumFrames`, `.spectrum`, `.spectrumProblem` | the scope's sweeps and settings (§ Spectrum) |
| `TunerSink` | `.tuner` | the radio's antenna tuner: in line, bypassed, tuning, or failed; null for a radio that answered it has none |
| `PassbandSink` | `.passband` | the receive filter's edges in Hz from the tuned frequency; null once it cannot be known (a mode the driver cannot read it in) |
| `RitXitSink` | `.ritXit` | the radio's RIT and XIT: each switched on or off, each one's offset in Hz from the dial, whether one offset serves both, and which switches its CAT throws; null where the driver cannot read them (§ RIT and XIT) |
| `MonitorLevelSink` | `.monitorLevel` | the radio's own transmit monitor level for its mode, 0…1 — voice monitor in phone and data, sidetone in CW; 0 while it is switched off; null where the driver cannot read it for the mode (§ The transmit monitor) |
| `RadioVolumeMuteSink` | `.radioVolumeMutes` | which of those outputs the radio has muted, for one with a mute of its own; the level is kept while muted (§ The radio's own volume) |
| `ReceiverAudioSink` | `.receiverAudio` | the node's receiver as the radio mixes it on its own outputs: a FlexRadio slice's `audio_level`, `audio_pan` and `audio_mute`, as 0…1, -1…1 and a mute (§ The radio's own volume) |
| `RadioVolumeSink` | `.radioVolumes` | the radio's own volume per output, 0…1: its AF gain, or a FlexRadio's speaker and headphones; an output absent until read, and gone once it cannot be (§ The radio's own volume) |
| `RadioAntennaSink` | `.antennas` | the transceiver's own antenna ports and which it uses — not an antenna switch's, which are `reportSwitchState` |

**A problem is not a connection error.** `EquipmentStatus.error` feeds the retry ladder, and the
conditions that belong there are ones a retry can clear — a radio switched off, a port held by
another program. A Flex pointed at a slice the radio is not running is neither: the link is up, the
radio is answering, and only the operator can fix it. Routing it through the failure path would poke
the radio forever over a setting; leaving it unsaid is worse, because a connected row whose
frequency never arrives is indistinguishable from a dead radio. So it is its own field, rendered
with an error's weight and none of its behaviour.

**A radio that would key somewhere else keys nothing** (`TransmitGatedSession.cannotTransmit`).
A Flex slice the radio is not running has no transmit flag to take, and `xmit`, `cwx send` and a
DVK play all go out on the slice that holds it, at that slice's frequency: under SO2R on one Flex,
Radio B's message would go out on Radio A's. Once the slice is reported missing, keying treats the
radio as one that cannot key (CW, voice memories, the computer's voice, the PTT key), the keypress
says the problem's words (`keyerOrSay`), and the session refuses a key regardless. The check is made
where a key starts — a send, a play, what a peer is offered (`CatKeying.cannotTransmitFor`) — and
never in the keyer lookups: a stop, a recording (which keys nothing) and a send's progress still
reach the session, so a message going out when the slice closed is stopped all the same. Before
the radio has described its slices nothing is refused: the slice is presumed there.

**CW that would sound only in the sidetone is sent, and the keypress says so**
(`CwSidetoneSession.cwSidetoneOnly`). A K3 with VOX off in CW sends `KY` text, and its key jack,
in sidetone only until PTT is keyed. The session reads `VX;` on every poll in CW, after the poll's
`MD` and `IF` — VOX is a front-panel key, kept per mode, and `VX` answers for the mode the radio
is in, so an answer that arrives once those say the radio left CW is dropped. The CW keypress
(`cwKeyerOrSay`) shows the warning and keys anyway: an operator holding PTT on the radio does go
on the air, and voice and PTT keying are not touched. The radio is asked, not the CW Keying pick, so
a WinKeyer on the K3's key jack is warned of too — unless it drives PTT itself, which keys the
radio. Only a keypress warns: keyboard-mode typing after it, a repeat, a peer's request and an
extension's send go out unwarned.

## Cancellation, and the races it prevents

`EquipmentTransport.connect` takes a `CatCancelToken` **in its first signature**, deliberately.
Dart has no `AbortController`, and `Socket.connect(..., timeout:)` returns a future that cannot be
cancelled — so without an explicit token, a superseded connection attempt holds its socket through
the entire handshake timeout. Polo's comment on why that matters is worth keeping: *"some radios
don't take kindly to two overlapping connection attempts hitting them at once."* Retrofitting
cancellation across every transport is exactly what cost polo a whole hardening pass.

Every piece of per-connection state is **keyed by node uuid**, not held in a service-level field.
Polo's connection layer was module-level singletons (`activeConnection`, `connectAttemptSeq`,
`vfoSubscriberCount`), and that is what blocked a second device. Doing it per-node costs nothing
now and is a rewrite later.

The guards, and the polo bug each one prevents:

| Guard | Without it |
|---|---|
| Per-node attempt sequence, checked after `connect` resolves | Overlapping connects leak the loser's socket |
| Session identity compared in the `closed` handler | A stale connection's close clobbers the live one's status |
| Cancel token passed into `connect` | A superseded attempt runs its full handshake against the radio |
| `session.teardown()` before `connection.close()`, each in its own guard | Abandoned sessions accumulate on the radio — polo saw an IC-705 refuse new connections *across a power cycle* |
| `send` swallows write errors | A stale write throws into an unguarded driver timer |
| Updates start on connect, refcounting only governs *stopping* | Connect-before-any-UI-subscriber connects successfully and then never asks the radio anything: green status, frozen frequency |

## Framing

`EquipmentSession.handleData` receives raw chunks and **must not assume a chunk is a whole frame**.
Polo's FlexRadio driver split each chunk on `\n` with no residual buffer, so a status line
straddling two TCP reads was mangled. The Dart port keeps a residual buffer; there is a test for it.

**CI-V goes out one command at a time.** The bus has no flow control, and an IC-7300 keeps only the
LAST of several commands that arrive back to back: a DEVLOGCAT recording showed the five-query poll
answered once, and the frequency read — first in the burst — never, while the TX watch sent alone
was answered every time. So `IcomCivSession` queues everything it sends and releases the next
command when the radio answers the last — a data answer repeating its command byte, or an ACK or
NAK, which name none — or after a second, over a cable and the network pairing alike. The wait is
long on purpose: inside the radio CI-V is one half-duplex line, so a command sent while a slow
answer is still going out collides with it, and the radio may read the wreckage as a command of its
own. hamlib waits 700-1000 ms on the same radios. A transceive broadcast is not an answer, and
neither is a data answer for a command that already timed out. The first unanswered command of a
session is reported as a driver diagnostic.
Only polls are merged — a read identical to one already waiting is not queued twice, so a radio that
is switched off builds no backlog of stale questions; sets and read-backs always queue in order,
because a band change restates its frequency after its mode. A stop (CW `0x17 0xFF`, voice
`0x28 0x00 0x00`) or a PTT set goes ahead of everything waiting and drops the queued frames it
stops — but still waits out the one exchange on the wire, so behind a command the radio never
answers it goes out up to a second late. That is deliberate: sent over an answer still coming in,
the stop is the frame the collision garbles, and a lost unkey is worse than a late one. hamlib keeps
the same one-at-a-time discipline.

## Persistence

Equipment lives in one versioned JSON map under a single SharedPreferences key, via the existing
`_jsonMapPref` primitive — the same shape as `profiles`, `layout`, `syncState` and `radioVfoState`,
and for the same reason given in DESIGN.md § 6: a handful of config records, not per-row data.

It is **device-local and not synced**. Physical equipment is per-shack, and every comparable
setting in the app is device-local already.

**Live status is never persisted.** Polo shipped a stale `connected` flag, and then a data-loss bug
from renaming a persisted key that needed a rehydrate reducer to recover from. The stored record is
what the user configured; everything about a connection is rebuilt at runtime.

## Units and modes, fixed at the manager boundary

- **Frequency is kHz with decimals**, matching `Vfo.freq`. Polo shipped a driver reporting Hz and
  got frequencies 1000× too large; it also learned not to round to whole kHz.
- **`SSB` is resolved to `USB`/`LSB` before a driver ever sees it** — at the VFO for anything this
  device tunes, and again at the manager boundary for anything that reaches a driver without passing
  through it. No CAT protocol has an "SSB" mode. The convention: 160/80/40 m are LSB, everything else
  USB (including 60 m, which is channelized USB by international agreement despite being below
  10 MHz).
- **A digital mode reaches a driver as `DATA-USB`.** No radio has an FT8 mode. A driver handed
  one sends nothing, and a cross-band tune leaves the rig in whatever its band recall brought back.
  `CatService.tuneNode` translates the mode through `halo_core`'s `radioModeForAppMode`, the same
  translation the CAT server uses to answer "what mode is the radio in?". The reverse direction keeps
  the operator's word: when the Main VFO's radio reports exactly the radio form of VFO A's mode
  (DATA-USB for FT8), VFO A keeps FT8. That holds for a local radio1 and for a peer's radio alike,
  through one rule, `appModeForRadioReport`. Any other report, plain USB included, is the operator
  changing the rig, and the app follows. Each driver puts DATA-USB on its own name for it: `MD0C;` on a Yaesu, `PKTUSB` for
  rigctld, `USB-D` for flrig, `DIGU` on a Flex, DATA A (`MD6;DT0;`) on a K4 or K3. Where the protocol has
  only a DATA *submode* beside the base mode (Icom `0x1A 0x06`, the TS-590's `DA`), the driver sets
  the base mode, then switches the submode on. For plain USB/LSB/FM it switches the submode off.
  The Station dialog's **Radio Mode** picker speaks the radio's modes directly. Each driver's
  `settableModes` lists what its own `setMode` table can send, in its own names (the ones its session
  reports), and `CatService.setRadio1Mode` sends one without touching VFO A: the report comes back
  the usual way and `appModeForRadioReport` decides whether the logged mode follows. One driver
  can serve radios with different modes — CI-V covers an IC-705 with DV and WFM and an IC-7300
  with neither — so a named model pins its own list in `overrides` (`civRadioModesConfigKey`);
  the family's generic entry offers everything the driver can send.
  It takes the flag as set at once: the poll's mode answer arrives before the radio confirms the
  flag, and reported against the old one it would put USB in the log. The poll also asks for the
  submode before the mode, and the driver reads it back, so a rig in USB-D reports DATA-USB rather
  than USB. An Icom without the submode on the generic entry, which cannot pin it, stops being
  asked as any read the radio may lack does (§ Tuner, passband and the radio's own antenna ports),
  and a diagnostic says so. An entry whose radio has no submode (`civDataMode: false` on the IC-706MKIIG and G90; any Kenwood
  without `dataMode`) is put in the base mode. It then reports USB, so the log says USB. The
  IC-7200 has the submode on `0x1A 0x04`, and its filter width on `0x1A 0x02` rather than the
  line's `0x03` (hamlib's `RIG_IS_IC7200` cases); its entry pins both (`civDataModeSub`,
  `civFilterWidthSub`), since its `0x03` is its menu (hamlib's VOX delay is `1A 03 55`). The
  submode is asked only where the base mode has one, as hamlib asks it, so a radio that refuses it
  in CW keeps it for USB.
- **A Kenwood-protocol radio can have its own `MD` table**, pinned per entry as `modeDialect`. Lab599's
  TX-500 and TX-500MP have no RTTY, and in their LAB599 CAT protocol `MD6` is DIG — so `6` reads and
  sets as DATA-USB there, and RTTY is not offered. The same radios also offer the TS-2000 protocol,
  which has no command for DIG, and the operator picks between them in the radio's own menu. The
  session asks `ID;` on each poll until it answers (one sent before the operator hands CAT to a LiNK500MP
  goes unanswered): `500`/`505` is LAB599, `019` is TS-2000, and on TS-2000 a DIG
  request goes out as its USB base, as on any radio without a DATA submode. The spec for all of it is
  Lab599's CAT protocol reference, rev. 3 (downloads.lab599.com/DOCS/Lab599-CAT-protocol-r3.pdf).
  Its `PC` is a share of the rated output too, not watts: 10–100% of 10 W, or of 7 W on 6 m (the
  manual's menu 08). Sets are clamped to that 10–100 — below it the radio ignores the write — and
  read back. The entries carry `maxWatts: 10`.
- **The TX-500 line's stream drops GPS sentences.** The LiNK500MP can mix its GPS receiver's NMEA-0183
  into the CAT channel, and a sentence holds no `;`: framed as CAT it fuses with the command after it
  and loses that command. So the LAB599 dialect's framer cuts each `$`-led sentence out through its
  line end, before framing (`AsciiCatFramer.dropsNmea`), holding one split across reads until it
  ends — but never longer than NMEA's 82 characters, after which the `$` is noise. Only that dialect:
  the Elecraft line uses `$` inside its own commands (`MD$`, the sub receiver).
- **A CI-V mode set carries no filter byte**, so the operator's filter survives a mode change (polo
  sent `01` and forced FIL1 every time). The exception is an entry pinning `civModeWithFilter` —
  the Xiegu G90, which ignores a set without one: it sends the filter the radio last reported for
  that mode, or the one in use for a mode not yet seen, or FIL1 if the radio's answers carry none.
  A set asked for before the radio's first mode answer waits for it rather than being dropped.

## Testing a radio with no radio

1. **Codec tests** — sessions are pure given a fake sink. The FlexRadio fixtures are real lines
   captured from a live FLEX-6600 (SmartSDR v4.2.20.41343), carried over from polo's spec.
2. **Session timing** — `fakeAsync` for the resync interval. Keep these out of `testWidgets`.
3. **Loopback** — a real `ServerSocket` on 127.0.0.1 playing a scripted dialogue against
   `CatService`. This is the only tier that catches framing across chunk boundaries, cancellation,
   and the ordering races above.
4. **Development Tools** — catalogue entries, not test fixtures: the Add dialog's last shelf, drawn
   in the developer-mode orange and offered only in developer mode (`developmentToolModelKeys`),
   since an operator who picked one to log with would be logging a rig that does not exist. A node
   already on one keeps connecting with developer mode off; only the offer is held back. Each is a
   driver over the placeholder transport, which has no I/O at all (`placeholder_transport.dart`):
   the **Simulated Radio** (`placeholder_radio_driver.dart`, stored as `placeholder-radio`, which
   nodes already carry) holds frequency, mode and power and reports every set straight back — its
   driver is also every real radio's "no connection yet" pairing, so its form's opening line speaks
   to an operator naming a rig, not to a developer; the **Simulated Rotator**
   (`simulated_rotator_driver.dart`) turns 6°/s the shorter way to wherever it is sent; the
   **Simulated Antenna Switch** (`simulated_switch_driver.dart`) has as many antennas and radio
   ports as its settings say, 8 × 2 unless told otherwise, and takes every selection at once; the
   **Simulated Amplifier** (`simulated_amplifier_driver.dart`) comes up in standby, with two inputs
   and two antennas, makes 20 times the drive up to 250, 500 or 1000 W by its level, and has no
   band, since it hears no radio. They
   prove nothing about any driver — what they make reachable is everything *above* one, on a build
   where §Platforms leaves no other equipment connectable: the Station panel, Smart VFO Snap, zero
   beat, the radio1/radio2 assignment, power, the rotator map, the switch's ports, an amplifier's output. The transport's
   knobs (connect delay, drop-after, refuse to connect) and the radio's reply delay are there
   because the states worth checking by hand are the slow and failing ones. A protocol emulator —
   real driver bytes parsed and answered — would live at the transport and is a different thing;
   this is not it.

None of that tests what a radio actually emits. Polo shipped **one** driver proven against real
hardware and deleted the one it could not make reliable. What each driver has and has not met is
recorded in its own header comment and nowhere else. Deliberately not in the UI: a caveat on a
catalogue entry reads as a warning about the RADIO rather than about our definition of it, and an
operator picking the only entry their rig has cannot act on it either way — so it worries everyone
and helps no one. What a driver has been tried against belongs in the source, where the person who
could change it is reading.

For a rig nobody here has, the field has to record what it emits: `DEVLOGCAT` logs every chunk
each way, timestamped in real time, beside what `CatService` decided about the link (connecting,
connected, not responding, answering again, closed and the transport's reason) and what the driver reported as a diagnostic,
then sends the file — see [telemetry.md](telemetry.md) § The traffic recording. It is fed in
`CatService` and `_NodeSink.send`, so every transport and driver is covered without either knowing.

## Serial, and what it costs

The FT-891 is the first driver on a second transport, and it is what proves the split: Yaesu CAT is
ASCII terminated by `;` over a serial port, FlexRadio is a different text protocol over a socket, and
neither driver nor transport had to learn anything about the other.

The **older** Yaesu portables — FT-817/818, FT-857, FT-897 — are on a serial port too and share
nothing else with that: five binary bytes per command, four parameters then an opcode
(`yaesu_binary_codec.dart`). One manufacturer, two protocols, one transport, and the split is what
lets the second cost a codec and a driver rather than a rework.

The ASCII line is one protocol, not one radio. Where a model leaves it, its catalogue entry pins
the difference as driver config the operator never sees, rather than a new driver: the FTX-1's
`PC` names the unit it drives (`yaesuHeadPower`, §Power), and the FT-2000's and FTDX5000's is a
0-255 level of the rated output their `ID` names (`yaesuRelativePower`); the FT-450 and the
generation before the FT-891 (FT-950, FTDX1200, FT-2000, FTDX3000, FTDX5000) carry eight digits of
Hz in `FA` and `IF` instead of nine (`yaesuFrequencyDigits`); and the FT-450 has three CW text
memories of forty characters instead of five of fifty (`yaesuKeyerMemory`, the
one the app writes and plays through; `yaesuKeyerMemoryChars`). The FT-710 plays a text memory with
`KY0n;` rather than the line's `KY6;`–`KYA;` (`yaesuKeyerPlayByChannel`). A width is never guessed
from an answer: an eight-digit read on a nine-digit radio is a frame that lost a byte.

### RTS and DTR

Every serial connection drives both control lines to a stated level, on every platform, and never
leaves them where opening the port put them — macOS, Linux and most Windows drivers raise both on
open, and libserialport's `setFlowControl(none)` does not lower them (a line it is not told about is
left alone). Two node settings say where they go (`rtsHigh`, `dtrHigh` in
`serial_transport_config.dart`), and **both are off unless the operator turns them on**, on every
entry in the catalogue but the few whose radio is known to wait for RTS — the Orions and Kenwood's own
(the TS-590SG, the TS-480SAT and HX, the TS-2000 and the generic Kenwood), whose ports use RTS/CTS as their handshake. Each
of those prefills RTS high as a default the operator can turn off, and `cat_serial_lines_test.dart`
names every one, so a new one is a deliberate edit; the other rigs on Kenwood's protocol keep it low.
A prefill is where an added node starts, never what an existing one reads: the editor opens a serial
node that stored neither key with both boxes off, as it connects, so an unrelated save cannot raise a
line on a radio that was working. The Yaesus
reached through their own USB port raise it a different way, because the same entry is just as often
used through a Digirig: their `port` restriction carries `rtsHigh: true`, and picking a port in the
editor ticks **Hold RTS high** when the restriction suggests that port — the radio's CP2105 — and
unticks it for any other, Windows' "Standard COM Port" included. On Linux and the web nothing tells
the bridge's two ports apart, so the second (PTT and keying) ticks it too, and transmits if the
radio's PC KEYING is set to RTS. A port no longer present leaves the box alone, an action that picks
a port (the web's "add a USB device") sets it the same way, and a node keeps what it stored; nothing
changes at connect:

- **RTS** is the PTT line on a Digirig, a SignaLink and most home-made cables, so a high RTS keys the
  transmitter the moment the app connects. The radio that wants it is a Yaesu with CAT RTS on, which
  waits for it before answering, and with RTS low it may answer once as the port opens — the burst
  it was holding — and then nothing. The troubleshooting notes name both fixes: CAT RTS off at the
  radio, or the setting.
- **DTR** keys CW or PTT on many cables, and a radio's own USB port can be set to transmit from it
  (an Icom's USB SEND). What wants it high is an older RS-232 interface that draws its power from the
  line — some FT-817 cables — and the FT-8x7 notes say so.

Absent keys read as low, so a node saved before these settings existed holds both lines low. A
radio's own Bluetooth serial profile has no wire behind either line, so it offers neither and its
target says so (`noControlLines`): the transport leaves the lines alone and reads nothing back, since
a Bluetooth driver that refused a modem-control write would otherwise fail a link that never had
them.

**The desktop connection reads the lines back and refuses the port when they are not where it asked**
(`serialLinesMismatch`). libserialport can report success without having set them: it never clears
hardware flow control another program left on the port — it tests and clears `CRTSCTS` in `c_iflag`,
where the bit is not — and with that flag on, the driver raises RTS by itself; and a setup error that
sets no errno is never thrown. The readback goes through a second wrapper around the same open port
(`SerialPort.fromAddress`), because the port's own `config` answers from what was just written.
A refusal is its own failure class, `serial:lines`, so it reads distinctly on the row, in
`radio_connect_failed` and in a DEVLOGCAT recording — and it stops the idle retry until the operator
presses Connect. Left flow control lasts until the cable is replugged, and every retry would open the
port again, which raises RTS: a key-up per attempt for the rest of the session. libserialport opens
with `HUPCL` cleared, so closing a refused port does not lower the lines either; the message sends the
operator to replug, which does. Every equipment report states the levels the
connection applies (`effectiveSettingLines`), whether or not the node stores them. Android cannot
read the lines back, and Web Serial's `setSignals` is best effort; on those two the lines are set
without confirmation. Android does hear a refused write, and refuses the port (`serial:lines`) only
when the line was asked high: every bridge driver in usb-serial-for-android writes both lines low as
it opens, and its CDC driver leaves them where the device put them, so a refused low has been raised
by nothing — and a radio's own CDC port that refuses line-state requests would otherwise be
unusable. On desktop the open itself still raises both lines for the few milliseconds before the
configuration lands; nothing in libserialport can open a port with them held.

The lines and both cadences are fields most operators never touch, and the equipment editor keeps
them out of the way by what they configure. Under the name come the category's own questions (an
antenna's bands, a receiver's radio), then two category bands. **Connection**, only for equipment
that is connected at all, holds the transport tabs (labelled for a screen reader, not on screen:
the band shows it), the chosen pairing's own fields, and an **Advanced Settings** disclosure,
closed by default, over the fields its TRANSPORT marks `advanced` — the serial lines, the USB
driver (FormRenderer's `type: 'disclosure'`; an error inside it opens it). Which fields those are
is read from each transport's `recognizedConfigKeys`, never from its elements: building those
enumerates serial ports, and the open editor rebuilds every few seconds. **More** holds the fields
its DRIVER marks `advanced` — the poll and meter cadences, a rotator's limits — and the
troubleshooting notes. A switch's or a rotator's live state and wiring bring bands of their own
and stand between the two. Either band goes when the chosen pairing leaves nothing under it
(FormRenderer's `hideWhenEmpty`).

### A port that stops answering

libserialport is synchronous FFI, and on Windows an open, a write, a line change or a close can
block for good against a driver that has wedged: a USB bridge that stops taking data (RF into the
USB, power saving, a glitching cable), or an adapter that vanished with its handle open. A driver's
poll timer writes several times a second, so on the isolate that pumps the UI that would be a
frozen app, with no drawing, no input and no CAT server, and nothing left running to notice.

So on desktop each serial connection's port lives on its own isolate (`serial_port_worker_io.dart`)
from open to close, reads included, and the UI isolate only ever waits on a message, with a limit
on every wait:

- **Open** gets 15 s, enough for a paired radio's Bluetooth serial port, which connects to the radio
  as it opens. The configuration and the RTS/DTR readback above run there too.
- **Each write** carries a 2 s timeout in the worker and is acknowledged. A short write or a write
  error ends the connection with its reason, and `CatService` reconnects as it does for any dropped
  link; the writes already queued behind it are dropped rather than each waiting out its 2 s, so
  the close behind them is not held up. A worker that answers nothing for 5 s while commands are
  waiting is stuck, not slow, and ends it the same way. A command that held the worker for 4 s or
  more counts as that stall even when it finishes: the connection is already declared dead, so the
  commands queued behind it are answered as not done and never reach the port — carried out late,
  they would be half a sequence, a PTT key whose release was dropped.
- **A DTR change** on an open port (§ SPE Expert's Power On) is a command in the same queue,
  answered in turn with the writes around it. A refused change throws the system's words to the
  caller and leaves the connection up; one the driver never finishes is a stall like a write's.
- **Close** waits up to 3 s for the worker to end when the operator disconnects or the app quits.
  A port that failed reports `closed` at once, so the row and the driver stop treating it as live.

An open waits for any earlier worker on the same port whose owner has let go of it — a cancelled
open, a close still running, a slow Bluetooth link coming down — for as long as an open may take,
instead of failing as busy beside it. (`/dev/tty.X` and `/dev/cu.X` are the same port on macOS.)

A worker that stopped answering is **stuck**: one silent for 5 s with commands waiting, one whose
open outlasted its 15 s (a cancelled open is held to the same deadline, since the thread it holds is
the same), or one an open waited for in vain. The next connect to its port is refused at once
(`SerialFailure.stuck`, which tells the operator to unplug and replug the cable) instead of blocking
another thread on the same driver. The mark belongs to the worker and clears when that worker ends.
A quit that finishes with any worker still running ends the process itself, after the database is
closed: the VM waits for every isolate to finish, and one blocked in a driver never does.

**A replugged cable reconnects at once.** The idle retry backs off from 30 s to 8 minutes, which
spares a radio that is there and refusing, but a cable that comes back would wait out whatever step
the backoff had reached. So while the designated radio's last attempt found its port gone
(`SerialFailure.missing`), the loop asks the transport every 3 s whether the port is listed
(`EquipmentTransport.targetPresent`: libserialport's names, on desktop only — never an open), and
once it has seen the port gone and then back, tries at once with the backoff started over. Only the
return counts: a port that is listed yet still fails to open as missing stays on the backoff, as
does any other failure — a port listed all along says nothing about the radio. The watch starts at the
drop itself, not only once an attempt has found the port missing: a cable pulled again within a
minute of coming back gets no drop burst, so nothing else would find it gone. Android names a USB
device by its bus path, which a replugged adapter does not get back, so it has no watch.

### A protocol with no framing at all

Every other protocol here delimits its messages — `;` for Yaesu ASCII and Kenwood, `FE FE … FD` for
CI-V, a newline for FlexRadio. This one has **nothing**: no preamble, no terminator, no length, and
no echo of the command. A reply is bare bytes, and the only thing that says what they mean is which
question is outstanding.

So `YaesuBinarySession` sends **one command at a time** and reads back exactly that command's reply
length, which the codec carries on the command itself. A whole exchange is ten bytes — 21 ms at 4800
baud — so serialising costs nothing, and it is what keeps a one-byte status answer from being read as
the head of a five-byte frequency.

Three rules hold it together, and each exists for a failure that is otherwise silent:

- **The deadline is between BYTES, not around the answer.** Yaesu's own chart allows 200 ms between
  the bytes of a command, so a five-byte answer may legitimately take 800 ms; a whole-answer deadline
  abandons a radio that is answering perfectly well, every time.
- **Giving up on an answer starts a resync, not the next command.** The abandoned reply's remaining
  bytes are still coming and are indistinguishable from the next one's, so nothing is sent until the
  line has been quiet and everything arriving meanwhile is dropped. Skip this and a stalled `01 42 34`
  hands its late `56` to the following TX-status read, where bit 7 clear reports a *receiving* radio
  as keyed — a reading that gates antenna relays.
- **A byte arriving with nothing outstanding is discarded, never buffered.** Keeping it offsets every
  later reply by one for the life of the connection.

What the chart does not settle is recorded where it is read rather than worked around: whether Set
Frequency acknowledges (tolerated either way, so a guess cannot desynchronise anything), and the
polarity of the PTT bit, which Note 4 labels and never defines — taken as `0 = keyed`, the only
reading under which a receiving radio's idle `0xFF` is not also a high-SWR alarm.

These three radios have no auto-information either, so the poll is not a backstop the way it is on
the ASCII line: it is the only way a dial turn is ever seen, which is why the TX watch's own answers
never defer it.

### The costume and the radio underneath

A Guohetec Q900 answers that same five-byte chart, and its manual tells people to pick an FT-817 in
their logging software. Doing so is why one arrived as a bug report. The compatibility is an
emulation — undocumented, partial, and sharing its port with the radio's *own* protocol, which is
the worst possible neighbour for a stream that carries no framing: one packet the emulation does not
account for and the count is lost for good, leaving a connected radio that never reports a
frequency.

So the Q900 is driven natively instead (`guohetec_codec.dart`, `guohetec_driver.dart`), from the
protocol its manual publishes in full and licenses for free distribution. That one is framed —
`A5 A5 A5 A5`, a length, a command, a CRC-16 — which is what lets its driver skip everything the
section above describes: no one-command-at-a-time pump, no inter-byte deadline, no resync. It also
answers more, and in one exchange: both VFO frequencies, both modes, the transmit state, the supply
voltage and the meters. The FT-817 chart needs three exchanges for less and cannot read the second
VFO at all, so a split operator's transmit frequency is invisible to it.

Its own sharp edge is the reverse of the Yaesu one. Nothing about the wire is ambiguous; what is
missing is a command that sets **one** VFO. Tuning means transmitting a value for the other one too,
so the session tunes only from a picture the radio has given it, and holds a retune that arrives
before the first status sync rather than inventing the half it cannot see.

The PMR-171 speaks the same protocol and gets an entry when someone can test one.

### Ten-Tec's Orion command set

The Eagle (599), the Orion (565) and the Orion II (566) speak one plain-text command set
(`tentec_codec.dart`, `tentec_driver.dart`), written from Ten-Tec's programmer's reference guides
for the Orion (Rev 1.2) and the Eagle (Rev 1.001) and the Orion's V3 firmware addendum. A set is
`*AF14074000`, a query `?AF`, an answer `@AF14074000`, each line ending in a carriage return. The
Eagle's set is the Orion's with things taken away, so one codec serves both and the differences are
asked of a `TenTecDialect` the catalogue entry pins.

Answers name what they answer, which would allow several questions on the wire at once, except for
one thing: **the Eagle's refusal is a bare `Z`.** With two questions out, a refusal cannot be pinned
on either, and pinned on the wrong one it is blamed on a read the radio has while the command it
refused goes unreported. So the driver keeps one question in flight (`request_queue.dart`), and
every set — PTT included, sent ahead of the queued polls — is followed by the 200 ms pause the
Eagle's guide asks for "to maintain proper transmit and receive transition timing". The refusal of a
set therefore arrives while nothing is outstanding, and is not mistaken for the answer to the
read-back behind it. An Orion names what it refused (`Z!xx`), so its refusal of a CW character,
written past the queue, is never taken for the question's either. An Eagle older than firmware 1.736
refuses the filter-width set and answers the width query, which is exactly the case this protects.

What the guides leave open, the driver does not guess:

- **`?S` answers `@SRM` while receiving and `@STF` while keyed.** The shape of the answer is the
  transmit state, and the transmit answer carries forward and reflected power. The receive number is
  not reported as a meter: the Eagle's guide calls `16` "dbm" and the Orion's calls `10` an
  S-meter reading, so its unit needs a capture first.
- **The Orion keys CW one character per command** (`/c`) and its guide says nothing of buffering,
  so each character is written at its own PARIS start time rather than all at once.
- **No probe uses `X`.** The Eagle answers it with its name, but on an Orion `XX` restarts the
  radio. The firmware is read with `?V`.
- **An Eagle in split is taken out of split before a retune to another band.** Its front panel
  refuses a cross-band split and its guide warns that the serial port does not.
- **RTS is prefilled high**, an exception to [RTS and DTR](#rts-and-dtr): the Orion wires RTS/CTS
  as its handshake and may not answer with RTS low. A default, not an override, because on an
  interface that keys PTT from RTS it transmits; the notes say so.

Ten-Tec's other CAT radios, the Omni VII, Argonaut VI and Jupiter, speak other protocols and are not
covered.

Serial is `flutter_libserialport` (FFI, the same shape as the existing `halo_quickjs` plugin), behind
the same conditional-export barrel as TCP. Android drives the USB chips itself, through
[usb-serial-for-android](https://github.com/mik3y/usb-serial-for-android) behind our own
`UsbSerialChannel.kt` (`UsbManager`, the runtime permission flow, and a byte pipe to Dart), and iOS
has no USB host API at all without MFi.

**On Android the chip is the app's problem.** No OS driver sits under the port: the library speaks
each bridge's protocol itself and picks the driver by the device's USB ids, falling back to any
device with a CDC-ACM interface pair. A chip it does not list — a bridge sold under ids of its own —
gets no driver. Such a device is still listed, tagged **no driver**, and the **USB chip driver**
advanced setting (Android only) forces one of the library's drivers onto it. Connecting one without
that fails as `serial:unsupported`, checked before the permission request so an undrivable device
never puts a dialog up, and the failure carries the device's `vvvv:pppp` ids into DEVLOGCAT and
`radio_connect_failed`, so the next chip worth adding names itself. A radio's own CDC port may refuse
a baud rate it has no use for; that refusal is logged, not fatal, while a real UART behind a bridge
that refuses one fails the open.

**Baud is the operator's to set.** app-polo hardcoded 4800 with no UI, which its own notes call out
as a silent-failure mode — a radio whose CAT menu says 38400 answers with garbage and no error, and
nothing on screen suggests why.

**Enumeration must not throw.** The port list comes through `dart:ffi`, so it fails outright when the
native library is missing — a Linux box without libudev at runtime, or any test process. It degrades
to an empty list, because the port picker saying "no serial ports found" is far better than the
equipment editor failing to open.

**One picker entry per port, where the platform can tell them apart.** On desktop the OS names each
port and nothing in the app knows two of them are siblings. Android is different: it hands over one
*device*, which may carry several serial ports (the X6100's two CDC ports, with CI-V on the second; a
CP2105's or FT2232's two vendor-class ones). There `serial_transport_io.dart` asks its own
`UsbInterfacesChannel` for the interface descriptors and splits such a device into
`<device>#<interface>` entries labelled "port N of M" in descriptor order; the entry's position in
that order is the port number the library opens. A CDC port's line coding and control lines go to
that port's own control interface, found through its interface association. A radio that knows which port carries CAT declares it as a
`port` restriction on its variant — `{'index': n}`, plus `'vendorId'` to confine it to one maker's
bridges — and the picker then **points at** that port of a split device: it sorts first, renders bold
and is tagged, with every sibling still listed under it.

**It ranks; it never excludes.** What the catalogue knows is where CAT usually is, not where it must
be. Both of an IC-705's ports leave the factory set to CI-V and either can be switched; the same
radio reached through somebody else's two-port cable has a different answer again; and an operator
who moved CI-V deliberately would face a picker with no way to say so and nothing on screen
explaining what became of the other port. A wrong guess costs a bold row. A wrong exclusion costs the
radio. The ordinal stays in the label for the same reason — with both ports on screen under one
description, "port 2 of 2" is the only thing telling them apart. On desktop, where nothing is split,
the model notes still say which port to pick.

**A picker entry reads as hardware.** The port field is not a `DropdownButtonFormField` but a
`RowSelectField` (halo_widgets), reached by any `select` whose options carry a `trailing` or `tags`:
one string per item cannot give a column of near-identical device nodes anything to be scanned down.
Each row is the hardware's name in bold, then its tags, then the node hard right — `CP2105
Dual USB to UART · [suggested] · usbserial-00F8E1EB0`, with `/dev/` and macOS' `cu.` taken off. A
port whose descriptors are unreadable, or whose description is only its own node again (macOS answers
that for `Bluetooth-Incoming-Port` and `debug-console`), gets a name made from the node — separators
out, words capitalised — and then no node column, because a name derived from the node says nothing
the node did not. The flat one-line form survives as
`SerialPortOption.label` for the equipment report, and inverts on Windows — `COM3 — Silicon Labs
CP2105` — because there the COM number is the identifier the operator sets in every other program.

The control is a `MenuAnchor`, which buys two things a `DropdownButton` cannot: the menu is part of
the field's own tree, so a refresh WHILE IT IS OPEN adds the port that was just plugged in, and a
value that vanishes from the rows renders as an empty field instead of asserting "there should be
exactly one item with [DropdownButton]'s value" — which is what unplugging a cable with the list down
used to do.

**macOS names a bridge's ports after the device, which is enough to pair them.** That platform
appends the port index to the device's serial number — a CP2105 presents `cu.usbserial-00F8E1EB0` and
`…EB1` — so two names differing only in a final digit, under one description, are two ports of one
device (`SerialTransportConfig.withInferredSiblings`). That is the only thing on that platform that
says so: the USB ids do not read, and the OS named the ports separately. The rows then carry the same
"port N of M" Android's split does, and a radio's declared `index` narrows its SUGGESTION to the one
port — the same claim it makes everywhere else. `vendorId` scopes that claim and nothing else: it
cannot be checked on macOS, where no ids read, so gating a `match` pattern on it would switch off the
one clause that works on that platform. Deliberately macOS-only: Linux's `ttyUSB0`/`ttyUSB1` have the
identical shape and are usually two separate adapters, and that platform reads the ids that say what is really one device.

**The picker ranks what it cannot narrow.** Where the ports are siblings only the operator can see —
desktop, where the restriction above has nothing to act on — the same `port` restriction may carry a
`suggest` clause instead: `{'usb': [{'vendorId':…, 'productId':…}], 'match': [<regexp>]}`. Either
clause matching puts that port first, in bold, tagged `[suggested]`. Both describe the same chip on
purpose, because neither works everywhere: on macOS libserialport cannot read `vendorId`/`productId`
at all — they throw per port, per field — while `description` answers in full, so there the pattern
is the clause that bites and the exact ids are the one that bites everywhere else. A malformed clause
suggests nothing rather than throwing — this is catalogue data rendering a picker — and a
registry-wide test pins its shape so a typo is caught in the suite instead of silently switching the
rule off.

**And it says which port just appeared.** No platform exposes a plug-in timestamp, so
`SerialPortSightings` remembers what each enumeration saw: a port absent from the FIRST look and seen
under five minutes ago is marked `✨ … [just now]` and sorts ahead of the rest. The baseline is what
does the suppressing, not the clock — with the window alone the whole thing would stay silent for
five minutes after launch, which is exactly when a cable gets plugged in. A sighting is forgotten
when its port goes, so unplugging and replugging reads as new again. A suggested port outranks a
recent one: what the radio's own definition knows beats what happened to be plugged in last.

The equipment editor re-enumerates every three seconds while it is open (`showFormPane`'s
`refreshElements`) and republishes the form only when the element list actually differs — an
unchanged republish rebuilds every field, which would close an open dropdown under the operator's
cursor. Descriptor reads are cached per port name for the same reason they are not repeated on a
timer: reading them means opening the port, and doing that every three seconds would poke a port a
live CAT session is holding — including the ones that refuse to open, since those ARE the busy ones.
The cache expires after 30 seconds, because a port name does not identify hardware: Windows hands
`COM3` to whatever is plugged in next, and cached for the session an adapter swapped for another
would wear the old one's description and USB ids — which is what a `suggest` pattern matches on and
what an equipment report quotes.

Platform cost, none of it optional:

- `com.apple.security.device.serial` in **both** macOS entitlement files. A sandbox relaxation, not
  one of the AMFI-restricted entitlements that break spawning — but verify against a real port on a
  **signed Release build**, since Debug passes regardless.
- `libudev-dev` in the Linux CI dependency list, and `libudev-dev:arm64` in the arm64 cross build.
  libserialport configures through udev; without it the build fails with a CMake error in a
  transitive dependency that never mentions serial.

### The IC-705's held session, and why a retry cannot break it

Observed on hardware, not inferred. With the radio holding a session, a
connect attempt still completes the whole UDP handshake — pkt3 -> pkt4 ->
pkt6 all succeed, and the radio then sends its own idle keepalives at us
continuously (2,936 of them across ten attempts). What never arrives is the
`0x60` login answer. So the transport is healthy and the login is simply
ignored: from the app, a busy radio and a refused one are indistinguishable,
which is why `IcomLoginTimeout` says what it says instead of reporting a
bare timeout.

Two things follow, and both matter:

- **A wrong credential is probably NOT this, but that is inherited, not
  observed.** The `0xffff...fe` rejection check exists in both the transport
  and the spike, and neither has ever been run against a radio with a bad
  password — it comes from the wfview/kappanhang lineage. If this radio
  IGNORES a bad login rather than refusing it, a stale credential and a held
  session are indistinguishable from here. So retyping the password is the
  cheapest first test, not the one to rule out. Confirming it needs one
  deliberate wrong-password attempt against a known-good radio, which would
  settle it permanently.
- **A failed attempt cannot release anything.** `logout()` returns early
  when `_authId` is null, and after a login timeout it always is — so the
  only cleanup is the UDP-level disconnect. If the radio counts the login
  ATTEMPT as holding the session, we have no way to say otherwise, which
  would explain why retrying tends to prolong the state rather than clear
  it. Worth testing a logout with a zeroed or echoed auth id, but that needs
  the radio in a known-good state to try, not more retries against a wedged
  one.

Sockets are not the problem: ten failed attempts left three UDP sockets
open, which is one in-flight attempt. Teardown works.

**Retrying makes it worse, and it is worth knowing why that is surprising.**
Riding out a transient state by retrying inside the transport is the obvious
move — the operator can do nothing with "try again shortly" that the app
cannot do for them. Measured on the radio, it is wrong:

| attempts per Connect | pkt4/pkt6 handshake timeouts |
|---|---|
| 1 | **0** across ~10 attempts |
| 3 | **2** |

Each attempt opens a session the radio has to track, so retrying moves it
from "completes the handshake, ignores the login" to "ignores the handshake
too". Fifteen seconds of retries was never going to be the time it needs; it
was only ever enough to add three more sessions. `connect` makes ONE attempt,
and the comment above it carries this table so the idea is not re-derived.

**Two things left to try, both needing the radio in a known-good state**
rather than a wedged one:

1. **Wait for the logout to be acknowledged.** The logout is fire-and-forget
   over UDP; a wfview capture reportedly shows the radio acking it, but the
   capture committed here is from a FAILED run and contains no successful
   logout to derive the packet shape from. Guessing a matcher risks
   rejecting a good ack, which would be worse than not checking.
2. **Keep the session id stable across reconnects.** `localSid` is derived
   from an ephemeral local port, so every reconnect looks to the radio like a
   DIFFERENT client — while it is still holding the previous one. If it keys
   held sessions by SID, binding a stable port would let a reconnect replace
   our own session instead of queueing behind it. That is a plausible root
   cause for the whole limitation, and it is a guess about protocol
   semantics until it is tried.

## Bluetooth LE serial

**Behind `EXP 500MP`**, with the Lab599 TX-500 line it was built for: neither has met hardware. The
gate (`isBehindTx500Experiment`, applied by `EquipmentRegistry.offeredVariants`) holds
back only the catalogue's offer — the Lab599 models, and the `-ble` pairing of every radio. A node
already on one keeps it in its editor and keeps connecting with the experiment off.

A BLE serial bridge — a LiNK500MP in its Mode 4 (Mode 3 is its Classic Bluetooth), an HM-10 module
on a CAT cable — carries a radio's serial CAT without the OS ever presenting a port.
`BleSerialTransport` scans for the bridge, connects, and moves the bytes through two GATT
characteristics itself. That is what reaches iOS, which has no serial ports at all and no Classic
Bluetooth serial without Apple's MFi program — so there `SerialTransport`, and with it Bluetooth
serial, reports itself unsupported, and the catalogue offers no pairing that could only fail. A
radio left with nothing on iOS but its placeholder pairing is not offered at all (a node already on
it keeps it); elsewhere the placeholder alone still lists a radio, which on web is how a networked
rig gets named on the log. The TX-500 entries' notes follow suit: on iOS they are the LiNK500MP's
Mode 4 alone.

- **Every serial radio gets it, derived.** `bleSerialVariantFor` gives each real transceiver with a
  serial variant a `<model>-ble` one: the same driver, with the driver's own pins, prefills and
  restrictions, and none of the port's — no port, no baud, no RTS/DTR, because the bridge has the
  wire to the radio and its rate is set there. Every model rather than a chosen few, because which
  bridge is on the operator's radio is not the catalogue's to know. The keys are derived but
  persisted, so the shipped-key test lists them.
- **No published GATT table for the LiNK500MP exists**, so the pipe is found rather than declared
  (`ble_serial_profiles.dart`): Nordic UART, the HM-10/CC254x `FFE0`/`FFE1`, and Microchip's
  Transparent UART are recognized by name; anything else is used by shape only when it is the ONLY
  non-standard service with one writable and one notifying characteristic — counting only the
  services the device advertised, where any candidate is among them. That is Lab599's own guidance
  for the LiNK500MP (its read, write and notify UUIDs come from the advertisement), and the
  advertised list is stored with the device (`bleDeviceServices`) so a connect after a restart has
  it without a scan. Two candidates fail rather than guess, since writing CAT into the wrong vendor characteristic could change the bridge's own
  settings. A failure names the device's services, which is what an operator can send to get a
  bridge added. The HM-10 layout drops writes over 20 bytes without refusing them, so it is held to
  20 whatever the MTU says.
- **Writes are serialized and chunked** to the negotiated MTU, without response wherever the
  characteristic allows: two writes in flight may land in either order, and a command split across
  them would be garbled.
- **The device is stored as the platform's handle** (`bleDevice`) — an address on Android, Windows
  and Linux, a per-host UUID on Apple platforms — with its advertised name beside it
  (`bleDeviceName`) and its advertised services, set through `EquipmentTransport.fieldChanged` as the
  operator picks. A node is
  device-local, so a per-host handle is enough. Connecting needs no scan: Apple's plugin path falls
  back to `retrievePeripherals` for a known UUID.
- **Only the platform's failures are the bridge's.** The gateway wraps what the Bluetooth stack
  reports (`UniversalBleException`, `PlatformException`) as `BleSerialPlatformError`, and only that,
  or a connect timeout, becomes the `CatUnreachable` `BleSerialUnavailable` that stays out of the
  crash reports. Anything else out of the gateway is this app's bug and stays loud. A timeout gets
  the bridge's message, not the shared one that tells the operator to check the radio.
- **Permission is asked only by the editor's Scan.** A background connect prepares without prompting
  and fails with the reason, so no permission dialog appears out of a reconnect ladder at launch.
- **One platform scan, shared.** `universal_ble` runs a single scan per process: a second
  `startScan` replaces the first's filter and any `stopScan` ends it for everybody. Peer discovery
  and the device picker both take a lease from `BleScanCoordinator`, which runs the union — filtered
  while every lease names services, unfiltered while any does not — and gives each lease only the
  results it asked for. Nothing else may call the plugin's scan. A stop that fails still clears the
  record of what is running: Android refuses one while Bluetooth is off, and a kept record would skip
  the start that follows Bluetooth coming back.
- **Every step is a DEVLOGCAT note** (`BleSerialTransport.onNote`, wired by `HaLoServices`): a scan's
  sightings, the GATT table a connect discovered, the pipe and chunk size picked from it, and each
  failure in the platform's own words — a field recording is the only way a bridge nobody here has
  met gets debugged. The handle never appears: on Android it is the bridge's hardware address, so
  it is scrubbed from platform errors and left out of the setup lines (`configLines`), and a scan
  names only devices advertising a serial profile or a vendor UUID, not the phones and earbuds
  around the operator.
- **Not on web.** The plugin is kept off that build, as for peer sync; the transport reports itself
  unsupported there and its variants are not offered.

## Serial over TCP

A network serial bridge — ser2net in raw mode, a serial device server in its TCP-server mode,
socat — hands a device's serial port to a TCP socket, which is how a remote station's radio,
rotator or amplifier is reached when nothing at the station speaks a network protocol of its own
(a K3, an FT-891, an SPE Expert). `SerialTcpTransport` is the TCP transport under its own key and
label, so the editor files it with the derived pairings behind Other rather than beside a
model's own network pairing.

- **Every serial model gets it, derived**, whatever its kind — a bridge carries any serial
  protocol, so unlike Bluetooth LE it is not kept to radios: `serialTcpVariantFor` gives each
  model with a serial variant a `<model>-serial-tcp` one, with the same driver and the
  driver's own pins, prefills and restrictions, and of the port's only its speed
  (`serialTcpLinkBaudKey`, the serial pairing's `baudRate`): prefilled with the model's serial
  default, under Advanced Settings, so a driver that paces by baud paces for the wire behind the
  bridge rather than for the network in front of it. A field rather than Bluetooth LE's pin: a
  bridge runs at whatever its operator set, and that speed is never sent anywhere. Not gated: nothing about
  a raw socket is new to the app. The keys are derived but persisted, so the shipped-key test
  lists them.
- **Its port has its own key** (`serialTcpPort`): the serial pairing keeps the port's name under
  `port`, and a radio with its own network pairing keeps its LAN port under `tcpPort` — a K4's
  9200 has no business in a bridge's box, and a bridge has no standard port to prefill.
- **Raw bytes only.** Telnet and RFC 2217 framing would reach the driver as garbage, and nothing
  here negotiates them; the pairing's notes tell the operator to set the bridge to raw. RTS, DTR
  and the real speed are the bridge's to set.
- **Not a reason to list a model on iOS.** An iPhone has no serial ports, and a serial-only radio,
  rotator or amplifier stays out of its catalogue (`offeredVariants`) even though a bridge could
  reach it; a node already on Serial over TCP keeps it.
- **A model's own network pairing never replaces it.** Any device with a serial port is offered
  Serial over TCP, even one that also has a TCP pairing of its own — a GS-232 (`gs232a-tcp`), an
  OTRSP box (`otrsp-tcp`), an NMEA receiver (`nmea-gps-tcp`) — so a bridge in front of its port
  always has the same pairing, under the same name, as any other device's. Those own pairings stay
  too: they predate the derived one and are stored on nodes. The NMEA one is a network NMEA source
  as much as a bridge; the GS-232's and OTRSP's are bridges without the settle wait.
- **A bridge loses what arrives while it opens the device's port**, so the connection stays quiet
  for `serialTcpSettle` (half a second) after the accept. What a driver sends first is its
  one-shot setup — a K3's `AI2;`, a K4's `K40;K31;` — and nothing sends it again: lost, a K3 is
  followed only at poll rate, and a K4 rejects every `IF` reply. A K3 behind ser2net at a remote
  station answered `FA`, `MD`, `IF` and `PC` in raw mode, 60–160 ms apart over the internet, and
  lost the first command after a connect; the app followed it on this pairing.
- **Most bridges take one client per port** and hang up on any other at once, some saying why first
  (ser2net's "Port already in use"). A hang-up inside the settle window fails the connect
  (`SerialTcpBridgeClosed`, reason `bridge_closed`) and never shows the radio connected. The row
  quotes the last line the bridge sent, which is its reason, ahead of any banner; a bridge that said
  nothing gets the likely cause instead, another program holding the radio's port. The guess never
  follows a quote: ser2net also hangs up when it cannot open the device, and says so. A
  close after the window is an ordinary drop. A network radio's own TCP pairing has no settle window
  and no such check: it is not delayed for a case a bridge creates.

## Platforms

**Serial works on web**, through the Web Serial API — so a USB-attached rig is controllable from a
browser build, and the settings section is NOT hidden there. Sockets are what web lacks: TCP and the
Icom network transport have no web implementation, so a radio needing either throws on connect.

The transport layer sits behind the codebase's conditional-export barrel
(`export 'x_stub.dart' if (dart.library.io) 'x_io.dart';`) and the socket stubs **throw**, per the
convention `web_download_io.dart` states: a silent no-op is the failure mode to avoid.

The one deliberate exception is **discovery**, whose stub returns an empty stream instead. The rule
exists because a silent no-op turns "this cannot work here" into "this didn't happen to work" — but
discovery's honest answer genuinely *is* "nothing announced itself", and every caller already has to
handle that. A throw there would be an error the UI has to special-case to say the same thing.

A consequence for development: the usual "here's a web build to check" hand-off DOES work, for a
serial rig. A radio on TCP or the Icom network needs `flutter run -d macos`.

### Entitlements

Discovery binds a UDP port, which is a *listening* socket — that needs
`com.apple.security.network.server`, not just `network.client`. It was in `DebugProfile.entitlements`
and **absent from** `Release.entitlements`, so discovery would have worked in every development build
and failed silently in the shipped, signed app. It is now in both.

Like `network.client` and the Sparkle mach-lookup exceptions, this is a sandbox relaxation, not one
of the AMFI-restricted entitlements that make the app fail to spawn without a provisioning profile.
Even so: **verify discovery on a signed Release build**, because Debug passes regardless. That is
this repo's own hard-won rule.

Still to come as transports grow: serial needs `com.apple.security.device.serial`, and Linux CI
needs `libudev-dev`.

On **iOS**, receiving broadcasts additionally needs `NSLocalNetworkUsageDescription`, and multicast
needs `com.apple.developer.networking.multicast` — a restricted entitlement Apple grants only on
application. The usage description is set; the multicast entitlement is not, and iOS ships no
entitlements file at all until Apple approves that request, so multicast discovery finds nothing
there; manual entry still works. Bonjour browsing through the OS (`NSBonjourServices`) is not
multicast the app sends, and works without it.

## Discovery

A FlexRadio announces itself over UDP broadcast on 4992 — the same port number as its TCP API, but a
different protocol and a different socket. The payload is a VITA-49 frame wrapping plain ASCII
`key=value` pairs (`model`, `serial`, `nickname`, `version`, `ip`, `port`).

**Discovery is a capability of an equipment TYPE, not of a transport.** The announcement is protocol
knowledge — a Flex broadcast means nothing to a rigctld bridge reachable over the same transport —
and putting radio identification inside a transport is precisely the inversion polo's own
architecture review called out and undid. So the shared UDP plumbing is transport-level
(`udp_broadcast.dart`, behind the same conditional-export barrel), and the parsing lives next to the
driver that owns that protocol.

Two rules the UI follows:

- **A manual path is always offered.** A radio on another subnet, or behind a router that doesn't
  forward broadcasts, never announces. Neither polo branch had a manual path, and both were unusable
  without one.
- **Already-configured equipment is filtered out of the found list.** A Flex re-announces every few
  seconds; offering to add it again each time is how you end up with six copies of one radio.
  Findings are keyed by serial where the protocol offers one, so a radio that changes address
  updates in place instead of appearing twice.
- **"Already configured" is per channel, not per radio**, for equipment that offers several
  (`EquipmentDriver.channelKey`, such as a FlexRadio's slices). A Flex with slice A
  set up is still something you could add, so it keeps being offered, each offer carrying the lowest
  channel not yet spoken for and named after it from the second on. Filtering per radio instead is
  what left the second slice reachable only by typing the address in from the catalogue. An offer
  for a radio already configured adds that slice to it, as `<device>/rx:<slice>`
  ([station-model.md § 4.2](station-model.md#42-addresses)): a Flex is one device in Station
  Configuration however many of its slices are configured, its row has no slice, and its editor
  asks for none. The slice A entry is the device, made from the address for a radio stored with
  none; an edit to the device is every slice's, and removing it removes them all.

A **SOTAcat** is found by Multicast DNS rather than broadcast: it publishes a `_sotacat._tcp` service
record (SRV = its rigctld port, TXT `id=` a stable id and `fw=` its firmware), and the app asks for
it with one-shot PTR queries every few seconds (`mdns_io.dart`). A found unit is stored by its SRV
**host name** (`sotacat.local`), not the address it answered from: it goes to the field on whichever
hotspot is at hand, and an address taken at discovery is wrong by the next activation.

### `.local` host names

Any TCP or Icom network host ending in `.local` is resolved by racing the OS resolver against a
one-shot mDNS A query sent from each IPv4 interface (`lookupHost`); the first ADDRESS wins, and a
fast failure from one side does not settle the race. Android, and a Linux without nss-mdns, do not
resolve `.local` at all, and there the mDNS answer is the only one; Windows does, but not reliably.
On macOS and iOS, mDNSResponder IS the OS resolver, so the race is skipped and the OS answers alone.
A TCP connect dials the NAME when the OS resolves it (`connectTarget`), so `Socket.connect` still
tries every address the name has rather than the one the race found.

"One-shot" (RFC 6762 §5.1) is what keeps this small: a query sent from an ephemeral port, with the
QU bit set, is answered by unicast to that port. The app never binds 5353 (the OS responder holds it
on macOS and Windows) and never joins the group (Android delivers multicast only under a Wi-Fi
multicast lock). One socket per interface because a multicast datagram leaves by one interface, and
a laptop on Ethernet and on a SOTAcat's own access point must ask both.

iOS refuses to send multicast without the restricted entitlement (§ Entitlements), so there the OS
resolver answers lookups alone, and the browse goes through `NetServiceBrowser` on the
`ham2k/bonjour` channel — which needs the type listed under `NSBonjourServices` in Info.plist, and
finds nothing, silently, for one that is not.

Discovery holds a bound socket, so it runs only while the Add dialog that shows its results is open.
What it found is the dialog's FIRST shelf and the one that opens itself; its spinner is a row of that
shelf, retired after a few seconds, because a UDP listen has no terminal state and a spinner tied to
the activity would turn for the whole visit.

The rest of the dialog is the catalogue, shelved by maker: one shelf per brand in `featuredBrands`
(equipment_brands.dart), then the software intermediaries — flrig, rigctld, Ham Radio Deluxe, N3FJP
and DXLab Commander, which name a program rather than a maker — then Other Brands, then the equipment added by name rather than picked by
model. One shelf open at a time, headers pinned. A QUERY flattens the lot into one list across every
shelf, since the answer to "which brand?" is the row itself and headings over one-row groups would be
most of what came back.
A bind that fails — the port already held, or a sandbox refusing it — surfaces as a reason in that
dialog rather than an empty list, since "nothing found" and "we never got to look" are otherwise
indistinguishable.

**The Station page is what is in use**: the current configuration, then CAT Control Preferences, whose
first row, Equipment Inventory, opens everything the station is made of in a pane of its own, with
Add Equipment in its header. That pane lists every device open under a plain heading per kind, with a
search box above that narrows it by name, connection and model. Add Equipment always offers a New
Antenna, since the wiring, the rotators and the antenna commands read antennas whatever is logged; a
New Key only while the key is tracked on QSOs, the one thing that reads it. The page lists no device it does not use, since every picker on it adds
what it lists:

**Every list that picks equipment ends in "Add New…"** — the radio menus, the antenna, key, GPS,
SO2R switch, scope and second-receiver pickers, the CW Messages key, a Radio pane's radio, and in an
editor a port's or jack's Connected To, a switch's radio port, a rotator's antennas and a dipole's or
beam's rotator. It opens the same dialog narrowed to what the list holds
(`AddEquipmentDialog.categories`; discovery only for a radio), and where one model is all that fits —
an antenna, a key — goes straight to its editor. A key picker narrows it further to what keys as it
comes (`accepts`: a keyer, or a radio whose driver keys CW with its default settings), and picks the
device saved only if it still keys. A radio wired through a switch has no Add New on its antenna
pickers: they list what the switches reach, and a new antenna is on no port until a switch's own
Connected To puts it there. The device is added at once and takes nothing over (`designate: false`:
not the VFO, not the radio in use's antenna, key, scope or GPS), and its editor still saves as it is
edited, so a Connect in it reaches what is on screen; but its footer is **Cancel** and **Save**
(`showFormPane`'s `onDiscard`), and Cancel, like Escape and the close button, takes the device back
out unasked — the operator only just asked for it, and a Remove confirmation would question a choice
they never made. A click beside the pane does nothing: it would throw away what was typed. Taken
back out, the wiring is put back as it was before the add (`CatService.removeAdded`), since the
editor's saves may have moved other devices' edges or rotations onto it. Saved, it is the list's
pick: a set's radio, the field's value, one more antenna a rotator turns, a port of a new switch or a
jack of a new radio for a wiring field.

## The VFO, in both directions

The radio designated **`radio1`** — data-model.md's term for the transceiver providing `vfoA` —
drives the logging panel, and the logging panel drives it back. It's auto-assigned to the first
transceiver added, so a one-radio shack never has to think about it.

### The picks belong to the radio

An antenna and a key are attached to a rig, not to a station, so
`CatService.designatedFor`/`setDesignated` answer for whatever is driving
`vfoA` right now: the store is `radio → category → uuid`, keyed by the same
value the main-VFO picker carries (a local node's uuid, `peer:‹device›:‹radio›`
for a peer's radio, `none` for None). A shack whose second rig runs a different
wire and its own paddle states that once; switching `radio1` restores what that
radio was last set to, and switching back restores the first one's.

Three states, not two. An **absent** category is "never decided" and falls to
`_defaultDesignation` — which for a key is the radio itself, when its own CAT
can key, so a keying rig needs no pick at all; nothing about a radio implies an
antenna, so there is no equivalent there. A category stored as **null** is the
operator having answered None, and outranks the default. Anything else is their
pick. Collapsing absent and null would make "None" un-storable on a keying
radio.

Because the effective key changes when `radio1` does, every writer of `_radio1`
owes the outgoing keyer exactly what an explicit pick owes it — stop its
message, clear `cwProgress`, re-read the new one's speed — or a radio the
operator has stepped off goes on keying with nothing showing it and the Stop
control pointing somewhere else. Three paths move it (`setRadio1`, `addNode`
taking the VFO for the newest transceiver, `removeNode` clearing it), and
only one of them is about keys at all, so the
debt is paid by a wrapper — `_withKeyInUseTidied` — rather than by a line each
of them has to remember.

The two directions have to not chase each other, and three things make that work:

- **An origin tag.** `RadioService.setVfo` takes a `VfoOrigin` (`user`, `radio` or `dial`) as an
  extra optional parameter beyond `VfoStore`'s signature — which Dart lets an override add, so every
  existing caller keeps meaning `user` and only CAT says otherwise. CAT ignores notifications it
  caused: forwarding one would tell the radio to go where it already is, and the radio's
  confirmation of that would arrive as another notification. `dial` is the operator turning an
  on-screen dial (an extension's `setRadio` with `dial: true`): forwarded exactly as `user` is, and
  different only to Smart VFO Snap (§ Smart VFO Snap).
- **A per-node record of what was last exchanged**, compared per field. Without it, a mode-only
  change re-sends the frequency to a radio that hasn't confirmed the previous one. It is also what
  completes a partial reading: a rig echoing a mode with no frequency in it is answered with the
  frequency it was last TOLD, not the one it last said, so the panel doesn't bounce back to where
  the rig came from between the two halves of a tune. The two agree except while a tune is
  unconfirmed — and a tune the rig REFUSED (out of range, VFO locked) is indistinguishable from one
  it has not answered yet, so for that window the app shows where it asked the rig to be. The rig's
  next frequency report settles it either way.
- **An order for the two commands**, because rigs disagree about what a tune means. Within a band
  the mode leads and the frequency follows: some radios read an incoming frequency against the mode
  in force — a per-mode offset or band edge — so tuning first and switching mode after lands
  off-target. Crossing a band it is **frequency, mode, frequency again**, with the mode sent even
  when it hasn't changed: a rig that recalls a per-band mode would overwrite a mode stated before
  the frequency, and the app would then follow the rig into a mode nobody asked for, so the mode is
  stated once the rig is on the new band and the frequency restated in case setting the mode moved
  it. The band is measured against what was last sent, and with nothing to compare against it counts
  as changed — a freshly connected rig is wherever its operator left it, which is exactly when the
  recall bites, as is a frequency outside every band plan. A **band pick** names no frequency and
  takes its own route (§ Picking a band).
- **Dropping no-op writes at the store.** `Vfo` gained value equality, so a radio restating what it
  already reported — every status push, every re-subscription's refresh — is not a change and notifies nobody.
  This has to live *at the store*, and only there. `CatService` deduping against its own cache as
  well looks like the same saving and is not: clear `vfoA.freq` (pick a band, empty the frequency
  field) and the radio has not moved, so every later report matches CAT's cache and is swallowed —
  permanently, until the operator turns the knob.

`SSB` is resolved to `USB`/`LSB` where a mode is **requested** — `RadioService.setVfo`, which every
writer of the VFO goes through: a tapped spot, the `setVfo` command, the mode picker. A sideband
already stored is still a derived value, so **moving band re-derives it** unless the write states a
mode of its own: a band pick carries no mode at all, and carrying USB from 20 m onto 40 m would log
and transmit the wrong sideband. A mode named in the write is taken as stated — an operator
deliberately on the far sideband keeps it, and a sideband the rig reports is never second-guessed (its mode may be, where the operator
tunes into another part of the band: § The mode follows the frequency). `SSB` is what
those say; it is not a mode a radio can be put in, and it is not what an operator on 40 m is running,
so the panel, the logged QSO and the rig all name the same sideband. Resolving it only at the CAT
boundary left a shack with no radio attached resolving nothing at all, and logging "SSB" for a spot
that named a band. `halo_core`'s `resolveSideband` is the one implementation. The logging panel's
writes always state its mode, so every way it names a band without one — the Band field, its arrows,
a `40m` command — re-derives the panel's sideband first (`RadioControlModel.modeForBandMove`);
otherwise the old band's sideband goes out as stated.

`CatService` still calls it on the way to a driver — no CAT protocol has an "SSB" mode, and a mode
can reach one without passing through this device's VFO (a peer driving a rig we offer). It is
idempotent, so the second call is a guard, not a decision.

**The rule is a split through HF, not a band lookup.** Below 9 MHz voice is lower sideband, at or
above it upper, and the one exception is 5–6 MHz: 60 m is channelized USB by international agreement
despite sitting below the split. Every amateur band lands on the correct side, so nothing has to
agree with a band table for this to be right — and a frequency in a gap between bands, or on an
allocation no table here carries, still gets the answer an operator would give instead of a shrug.
Those shrugs were holes: a frequency nothing allocated had no convention, which let a stored sideband
be silently rewritten and dropped out of an exported file.

With no frequency, the band answers: upper for every band except 160/80/40 m and the LF/MF ones, each
listed under **both** spellings in circulation (`2190m`/`2200m`, `80m`/`75m`) because a contact
carrying the other one arrives from an import or a spot feed. A manual band pick leaves exactly that
state behind.

`expectedSideband` therefore answers **null only when neither a frequency nor a band was stated at
all** — which is the one thing `resolveSideband` cannot say, since a driver has to be told some
sideband and it falls back to upper. Callers that must not guess check `expectedSideband` first:
`RadioService.setVfo`, and the logging panel's `RadioControlModel.resolveMode` for the picks that never
reach the VFO.

#### Showing it back: `SSB` unless it contradicts

Resolving on the way in makes the log correct and the display wrong. Which sideband you run is a
property of where you are, so a panel and a list that spell it out are repeating what the frequency
beside them already says — and worse, they read as **two modes where one was worked**: an operator
who works phone on 20 m and 40 m has `USB` and `LSB` in the log, which grew the QSO list a Mode
column for a single-mode operation.

So the display collapses it. `halo_core`'s **`displayMode`** answers `SSB` for the sideband that
place runs, and spells out the one it doesn't; **`isUnexpectedSideband`** says which case it is, and
the spelled-out sideband is painted in the theme's error color. `SSB` itself never contradicts
anything — it names no sideband.

It applies wherever a mode is *shown*: the Radio chip and its Mode dropdown, QSO rows in the logging
panel and the Logs view, spot rows, the call-info history line and map popups (the last two are plain
text a backend renders, so there the odd sideband is spelled out uncoloured). It does **not** apply
where the point is what the radio is actually doing: the radio front panel shows the driver's own
`USB`/`LSB`, and so does any other view of exact rig state.

A spot this app **posts** is a display too — read by other operators on someone else's board, next to
the frequency that already says which sideband that place runs — so it carries the same collapsed
mode. `ExtensionService.sendSpot` is the one seam, and it has to correct **both** spot paths: a
self-spot carries `mode` as an argument, while spotting someone else's QSO carries no mode at all and
each poster reads `qso.mode` JS-side, so the QSO copy sent out is what gets normalized. SOTA narrows
it further on its own (`ham2k-sota`'s `src/spotMode.ts`), because SOTAwatch accepts only
`AM/CW/Data/DV/FM/SSB` — a deliberately odd sideband folds to `SSB` there rather than being rejected.

What is **stored** is untouched — the sideband, always. The collapse is a rendering rule, and every
scorer, dupe check and exporter still sees what the operator worked.

The QSO list's Mode column earns its place on displayed modes, plus an override: any contact on a
sideband its place does not run forces the column. The count alone cannot reach the case worth
catching — a rig left in `USB` on 40 m for a whole session shows that one mode on every row, so the
column, which is the only thing carrying the warning, would be dropped with it.

The **More pane** is seeded with the displayed mode and resolves whatever comes back, without asking
whether the select moved — the pane can move the frequency, and an untouched `SSB` has to re-derive
against where the contact now is. The round trip loses nothing wherever anything was stated: the
sideband a place runs comes back as `SSB` and resolves to that same sideband, and the one it does not
run is spelled out and passes through untouched.

The exception is the one state with nothing stated at all — neither a frequency nor a band. There the
collapse cannot be undone on the way back in, so the pane is seeded with the **stored** mode instead
(`RadioControlModel.modeForEditing`); otherwise an untouched save would swap a recorded sideband for a generic `SSB`
the select does not even offer back. The Logs view's own editor guards the same state the same way.

Where the display's error color goes, `alert` must not: the chip's alert condition and the coloured
run's are written to match. A frequency in a gap between bands alerts (no band) and still has an
expected sideband, so neither half implies the other, and error text on the chip's own red alert
fill is invisible.

The one place the two sides meet is the ADIF export (`extensions/core/adif`). ADIF spells voice SSB
as `MODE=SSB` with `SUBMODE=USB`/`LSB`, and the submode is dropped **only on a positive match** with
the sideband that place runs — never merely because nothing contradicts it, which is equally true of
a contact stating neither a frequency nor a band, and there nothing can re-derive what was dropped.
Submodes that name an emission (`FT4` under `MFSK`) are unconditional: dropping one loses which mode
was worked.

The rule is a TypeScript twin of the Dart pair, in `@ham2k/extension-sdk`'s `modes.ts`. The two must
answer identically — the app decides which sideband to log and the exporter decides whether that is
worth writing down, so where they disagree the file contradicts the panel the operator worked from.
Being arithmetic plus one small set, rather than a band-table lookup, is what keeps them identical by
construction instead of by maintenance: an earlier version delegated to lib-operation-data's
`bandForFrequency`, whose edges are wider, whose 60 m starts at 5300 where ours started at 5250, and
which retries an unmatched argument as MHz — 10300 kHz came back as `3cm`.

### The VFO the app shows

Each VFO in `RadioService` is two: **`vfo`**, what the app shows and logs, and **`realVfo`**, the
radio's own last report. An operator's write (`user` or `dial`) lands in `vfo` at once and is held
there as a tune; a `radio` write is a report, and always becomes `realVfo`. It reaches `vfo` only where
it does not contradict a tune still in its hold. A report that confirms the tune ends the hold, field
by field. One that contradicts it is the radio answering a poll sent ahead of the tune, or announcing
a step a drag has already passed, and is kept out of `vfo` until the hold runs out. If no report has
confirmed the tune by then, the last one stands: a radio that refused or rounded the tune is where
it says. A VFO with no radio behind it never hears a report, so the operator's value simply stays.
A QSO logged inside the hold logs the tune, even against a report already held back: the hold is
there because that report is, more often than not, the past.

Only what a write changes is a tune, a sideband the frequency carried across an edge included:
restating what `vfo` already shows sends the radio nothing, so nothing waits on it, and the release
a held report is waiting on stands. And a report is only what the radio said: a reading that leaves a
field out, as a mode-only frame does, has the gap filled from what the radio was sent
(`_applyReading`'s merge), which is the tune itself, so while that field's tune is unconfirmed
RadioService is not given it (`_asReport`). Taken as the radio's word it would confirm what the
radio never said. For the same reason the echo guard (`lastSent`, which `tuneNode` checks a tune
against) keeps what was sent for an unconfirmed field rather than taking the held report: taken,
the operator tuning back onto the stale value (a scroll reversing onto the step it came from) would
send nothing. When the hold runs out it goes back to the report, so a refused tune asked for again
is sent again.

The hold is 1.5 s until the radio has answered a tune, then three times its smoothed answer time,
within 1–5 s: a remote rig over a slow link holds longer than a wired one, and a fast radio that
rounds a tune shows the truth sooner. An answer that comes after the hold, within the 5 s, is timed
too: timed only inside it, the hold of a slow link would never grow past where it started. A frequency within 10 Hz of the tune confirms it, since a
radio stepping 10 Hz lands on its own step.

Every radio has one: radio1 and Radio B under `vfoA` and `vfoB`, and any other radio under its own
node id (`CatService.vfoKeyFor`), which CAT feeds its reports into and forwards an operator's write
from (`_onNodeVfoChanged`), as it does for `vfoA`. Only the app VFOs persist. Consumers read `vfo`:
the logging fields and the QSO they log, the band scope, the Radio panel, and an extension's
`readRadio` and scene `radio.frequencyHz`, through `CatService.vfoFreqKHzFor`, which gives the tune
only while it is unconfirmed and the radio is live, and the radio's own report otherwise: a frequency
typed while the radio is away never reached it, and a radio's own VFO is not fed its reports while it
fills radio1's or Radio B's role.
`readRadio`'s `reportedFrequencyHz` and the station rows show the report. A report that moves only
`realVfo` notifies nobody through `RadioService`; CatService notifies each one.

### Split, and a second receiver

A VFO's `freq` is where the operator listens, the dial: what a scope centres on, a band map marks
and a spot is matched against. **`txFreq`** is where the transmitter goes when that is elsewhere
(split, [station-model.md § 5.2](station-model.md)), null for simplex. A contact logs `txFreq` as
its own frequency and `freq` as `their.freq`, which ADIF writes as `FREQ_RX`. A spot whose comment
says the station listens up (`UP 5`; a bare `UP`, or `UP 1`, is 1 kHz in CW and 5 elsewhere) is
picked as a split contact — a bare `UP` only in capitals, alone or after a calling word (`QRZ? UP`,
`LSN UP`), and never a number with a unit (`UP 10W`), so `setting up on 14.285` is not one — heard on the spot and worked that far up; any other spot is worked where
it is and ends a split. A dial
moved to another band drops the split, which a radio's other VFO would have left on the band behind.

While split, a frequency the operator or a command asks for is where to transmit: `RadioService.setVfo`
takes a frequency written without a split as the transmit one, within the band, and on another band
moves the dial there and ends the split. A write that states the split (the logging panel's receive
side, Smart VFO Snap settling the radio's own dial, a swap) is taken as stated. A step key or a MIDI
knob steps from `RadioService.tuningFreq`, the side a frequency would move, so a step lands one step
from where the transmitter is, not one step from the dial. A split the app sets, or ends, is held
against the radio's reports as a tune is: a poll answered from before it does not undo it. The logging panel shows
the two as A and B, the radio's own VFOs ([logging-fields.md § Split](logging-fields.md)): a driver
whose protocol says which one the radio listens on reports it (`VfoReading.listensOnB`). The Station
panel's Radio Controls offer a Split switch for a radio whose driver sets it, its Normal or Running
mode, Swap A/B to trade the two, and Copy A to B to put the transmitter where it listens. One mode serves both sides, and a driver whose split VFO has a mode of
its own is told it with the mode (`setSplitMode`): `MD$` on the K3 and K4, CI-V `0x26`, hamlib's
`set_split_mode`, flrig's VFO B, the Flex split slice.

A driver reports split in its `VfoReading`: `split` true with `txFreqKHz`, false for simplex, and
**null when it did not say**. Null is not simplex. A radio whose protocol has no split, or whose
answer was refused, never claims to be off it, so the app never turns off a split it cannot see:
`tuneNode` sends a `SplitSession` split off only where the radio said it was on, and sends a split
after the receive frequency, which some radios place it from. A radio whose driver has no split
at all (no `SplitSession`), or whose backend refused it (`SplitRefusingSession`: rigctld, flrig, a
Yaesu refusing `ST`), transmits where it listens: each of its reports ends a split the app's VFO
holds, at once, and Radio Controls offer none. A spot's `UP 5` would otherwise log a frequency the
radio never went to.

| Driver | Reads | Sets |
| --- | --- | --- |
| Kenwood, K3, local K4 | `IF`'s split flag (three past the mode), the other VFO's `FA`/`FB` | the other VFO, then `FT` |
| Networked K4 | `FT`, and VFO B, where Sub listens: Main's split | `FB`, `FT1` |
| Icom CI-V | `0x0F`; `0x25 0x01`, the other VFO (IC-7300 and later; older radios refuse it and show split without where) | `0x25 0x01`, `0x0F` |
| Yaesu ASCII | `ST` (`ST2` the FTDX10's quick split), `FB` | `FB`, `ST1` |
| Flex | only a split the app made: the slice it opened for it, while open, read by no other set, and holding the flag (or the other SO2R set holds it, or the flag is between slices); its station's flag on any other slice is where the radio transmits, and no split | that slice tuned; with none, one opened on the same panadapter in the same mode and given the flag, and closed when the split ends |
| rigctld | `get_split_vfo`, `get_split_freq` | `S 1 VFOB` (`VFOA` while it listens on B), `I` |
| flrig | `rig.get_split`, `rig.get_vfoB` | `rig.set_vfoB`, `rig.set_split` |
| TCI | `split_enable`, channel 1's `vfo` | the same |
| Thetis | `ZZSP`, `ZZFB` | the same |
| TenTec | `@KV`: the transmitter on another VFO than the main receiver | `*KV`, the other VFO |

A Flex marks no slice as another's split. SmartSDR's and AetherSDR's SPLIT opens a slice on the
same panadapter, in the same mode, 5 kHz up, and moves the flag to it (captured on RadioRoom) — on
the wire, the same as a second slice the operator opened and transmits on, and under SO2R the other
set's slice holds the flag half the time. Read from the flag, a station with two slices would log
one's contacts where the other transmits, so a split made outside the app is not read.

Not yet: the FT-817 family says split only while keyed and has no transmit frequency to read
without swapping VFOs on the operator; Guohetec's status carries no split flag; Commander, HRD and
N3FJP are not read.

Under SO2R on one Flex, the transmit flag moves between the two sets with each transmission, and
the split slice is one of them: a flag on the other set's slice, or on the slice the other set is
split to, leaves a set split to where it was, and its next transmission takes the flag back to its
split slice, not its own. A split begun or ended while the other set holds the flag leaves it there.
The two sets need not share a connection: a slice of the app's own station picked by number rides
one apart from the station's own slice, so which slices are another set's is read across every
connection the app has to the radio.

Behind the `rx2` experiment, a position's **second receiver** (`rx2`) is another of the station's receivers, heard beside it
and never logged from, and what it follows: nothing (tuned on its own, as dual watch), the receive
frequency, or the transmit frequency, hearing both sides of a split. The app keeps that link,
retuning it whenever the set's VFO moves, the radio's own knob included.

### Radio B, for SO2R

Behind the `so2r` experiment, a second role: **`radio2`** (`CatService.radio2`), the transceiver
providing `vfoB`, which set B of the logging panel follows ([logging-fields.md](logging-fields.md)
§ SO2R). Stored as set B's position ([station-model.md](station-model.md) § 9) and picked in
Station Configuration's Current Configuration band, as set B's block under set A's. It is the same wiring as `radio1`, narrowed:

- **Local rigs only.** A peer's radio is never Radio B.
- **Never radio1's rig at the same time.** Each set's picker offers the other's rig, and picking it
  takes it: `setRadio2` on radio1's rig leaves set A with no radio, and radio1 taking Radio B's rig
  clears Radio B — two VFOs tuning one radio would fight over it.
- **Readings and tunes stay on their own VFO.** `_applyReading` writes a radio2 report to `vfoB`
  tagged `radio`, and `_onVfoChanged` dispatches on `RadioService.lastVfoKey`: a `vfoB` change
  retunes radio2 (`_retune`) and nothing else — a band picked by name included, which moves Radio
  B exactly as § Picking a band moves radio1, from Radio B's own memory of where it was on each
  band. A panel or a peer tuning Radio B writes `vfoB` as one tuning radio1 writes `vfoA`, so set
  B's fields move with the tune; power alone goes to the rig, whose report brings it to `vfoB`.
  Smart VFO Snap and the idle retry's nudge stay radio1's; the keyer's repeat watches the VFO of
  the radio keying is for, so pouncing with one radio never ends the CQ the other is repeating.
- **Inert with the experiment off.** `radio2` answers null, so a stored pick neither drives `vfoB`
  nor auto-connects — and is back when SO2R is turned on again. The service applies the
  experiment's change, and every change of `radio2`, through `_withKeyInUseTidied`: either moves
  Radio B's key in use, and everything Radio B's keyer had going stops, waiting messages and repeat
  included, rather than going on with nothing to show or stop it.
  Turning the experiment on connects Radio B, as a launch would.
- **No relay moves while either radio transmits.** `selectAntenna` asks Radio B as well as radio1:
  nothing says which radio a two-radio switch's port feeds.

**Each radio has its own antenna and key.** The picks were already per radio (§ The picks belong
to the radio); `designatedFor` and `setDesignated` take an explicit `radio:`, and Station
Configuration shows Radio B's pair under the Main VFO's while SO2R is on. A contact logged on Radio
B records Radio B's rig, antenna, key and power. Its voice memories are its own too: the labels and
measured lengths are stored per radio (`voiceMessageLabel(n, radio:)`), since the audio is in each
rig — and so is its Phone Keying pick (`voiceKeyingSourceFor`), on a line of its own under the pair:
its rig's memories, or the computer's recordings through its rig's own sound device (§ The
computer's voice keyer).

**SWAP trades the two radios' places** (`radio-commands`, the `swapRadios` action). The VFOs move
with the logging panel's entries ([logging-fields.md](logging-fields.md) § SO2R). Each radio takes the
other's Run or S&P and its run frequency first (`swapStyles`, § Operating style there), or the entries'
retunes would read as both sets leaving their own. The rest is `swapRadioSettings`: when the two are
slices of one radio (`so2rAudioRadio`), the other's antenna ports (`RadioAntennas`, `setNodeAntenna`) and antenna
in use (`designatedFor(kCategoryAntenna)`), which go together or each radio's next contact credits
the wire the other is now on. Two different rigs keep both: a port name is the same wire only on
one radio — an IC-7610's ANT2 is not a TS-890's — and each rig is still on its own wire. Power and
keys stay: they belong to the rig, not the frequency. Refused while either radio is on the air or
has a message going, repeating or waiting (`RadioKeyer.busy`), which a retune would carry onto the
other radio's frequency, and so never under RF. A rig that is not connected does not stop it: its
entry and VFO move, it does not, and the panel says so — when it connects, its own frequency wins.

**Each radio has a keyer of its own.** Radio1's and Radio B's: each its own key in use, voice
memories, PTT, repeat chain, message going out and messages waiting (`CatKeying`, one per radio;
Radio B's asks the station through `_RadioBKeyingStation`). `CatService.keyer(radio)` is that
radio's (`RadioKeyer`). The two never share a key — a key keys one message at a time, and two
keyers on it would stop each other's: Radio B's picker leaves radio A's key out and `setDesignated`
refuses it, radio A taking Radio B's key leaves Radio B with None, and a pick that collides anyway
(radio1 switched to a rig whose own pick is Radio B's key) reads as None for Radio B
(`designatedFor`). The exception is a keyer of its own while an OTRSP box is the switcher
(`keyServesBothSets`): its output goes into the box, which sends it to the radio it has the
transmit focus on, so both sets may pick it (§ The SO2R switcher). The service's own keying API —
what the function keys, the WPM command and the keyer control use — answers for the set the
operator is in, which the logging panel of the view in front reports (`noteOperatorSetFor`): a
view coming back to the front brings its own set with it, so closing an operation in set B over
one in set A keys radio A again, from the moment it is dismissed rather than once it has slid
away. Outside SO2R that is radio1's. Each set's keyer line is its radio's:
its message, countdown and what waits. The keyer control is one for both sets, in the shared strip,
and is the operator's set's radio's: its buttons, Run or S&P, keyboard mode, and the CW and Phone
Keyer dialogs it opens. The CW messages, their sets and labels, and the repeat are the radios'
both; the keyer speed is each key's own, and the voice memories, their names and lengths
each rig's — the audio is in the radio — while the computer's recordings are one set for both,
each radio playing them through its own rig's sound device under its own pick. A panel
keys the radio it names, radio1 or Radio B. Set B with no Radio B keys nothing at all rather than
falling back to radio A, and says so in the status bar. `isTransmitting` says which radio is on
the air — its rig's own report, its held PTT, or its keyer keying — and that set's pill, rule and
Radio control turn red.

**One radio on the air at a time, taking turns** (`KeyingStation.clearToSend`, `_So2r._pump`).
What a keyer sends — a message, a memory, a sequence — first asks for its turn. On the air is
the rig's word as much as the app's: its keyer keying, its PTT key held, or its rig reporting it
transmits — a mic, a footswitch, an external keyer, or a message the app stopped and the rig has
not yet unkeyed from. What the app did not key is waited out, never cut off. A turn is given as the
rig's report comes in, so how soon depends on how often the rig says: a Flex pushes its interlock,
and a polled rig is asked at its meter cadence (`telemetryInterval`), as fast as its link affords.

- **A repeat's send waits** while the other radio is on the air, whatever its delay, and goes the
  moment it is quiet; two repeating radios so take turns, neither keying over the other. A
  memory asked for and not yet heard starting (`CatKeying.voiceStarting`) is on the air too.
- **An operator's message stops the other radio's** — its message and any sequence it is part
  of (`CatKeying.interrupt`) — and goes once that rig says it is receiving: keyed at once, the two
  would overlap. On two slices of one Flex, an unkey from the slice that no longer holds the key
  lifts nothing the other slice keyed; a CW or DVK stop from either stops the radio's one buffer,
  as the operator's Escape must. What the operator keyed on the other radio and is still waiting there goes too. That
  holds unless the station's setting *Messages queued
  instead of interrupting* (`SettingsService.so2rQueueMessages`, off by default, in the
  preferences' Keyer section) is on: then it waits its turn like a repeat. A message that reaches
  its keyer after its keypress — rendered, or a thanks waiting on its contact's log — is dropped
  when the other radio was keyed in between (`keyMark`, `keyedOverSince`): going at once it would
  have been stopped, and going now it would stop the newer one. Queued, it waits its turn.
- **A radio's queue is one turn.** A voice memory keyed while its radio plays joins that
  radio's queue (§ Voice keying), so the radio plays out everything queued there before the
  other radio's turn — A's F1, then B's F4 waiting, then A's F2 pressed during F1 plays F1, F2,
  F4. A memory keyed behind one still waiting for the other radio joins that one in its place
  (`WaitingSend.then`), shown faded after it on the line: B's F4 and F3, pressed while A plays,
  wait together and go out as one turn, under one key. Not queued, B's F4 stops A's queue with
  what A is playing.
- **The other radio's CQ resumes after it.** A repeat interrupted, held off, or counting down
  when the operator keyed the other radio sends message 1 again the moment that radio is quiet,
  rather than at the end of another wait (`KeyerRepeat.sendNow`). Keying the repeating radio
  itself ends its repeat, as it does with one radio. The app's PTT key going down on one radio
  is the operator keying it, queued messages or not: it takes the other radio off the air
  through that radio's own keyer, keys once that rig is receiving, and the other's repeat resumes
  after it too. Pressed again before then, let go in Hold mode, or with anything else keyed
  first, the key is taken back; still waiting after two seconds (`so2rPttWait`), it is given up,
  since nothing shows the wait and a key going down long after its press puts an open mic on the
  air with nobody at it.

What waits shows in its radio's keyer line under an indeterminate bar (`CatKeying.waiting`), in place of a
repeat's countdown: how long the other radio has left is not something this one can know. The
oldest waiting send goes first. Escape stops both radios, their repeats and everything waiting —
except, with messages queued, while anything but a repeat waits: then only what is on the air
stops (`CatKeying.stopCurrent`, which keeps what was queued behind it), the waiting messages go
next, and a repeat stopped mid-CQ resumes after them. Pressed again with only repeats left, it ends
those. A call typed in a set stops its own radio's message 1, never the other's, and a message 1
waiting there goes with it; a send waiting for its repeat ends when that repeat does, and a stop
of a radio's CW or voice drops what of it was waiting. Radio B going — changed, removed, or SO2R
turned off — lets go of whatever radio A was holding for it.

With a Radio B picked, while either set works split — its radio reports one, or the
operator set it — a status-bar notice names the set and offers **End split**, which clears that
VFO's transmit frequency and so ends the split on the radio (`So2rSplitWatch`). It goes up when a
split starts, not on every VFO change: one the operator dismissed stays down until that split ends. With
no Radio B there is one radio, and split is supported as it is outside SO2R.

### The SO2R switcher

Behind `so2r`, with a Radio B: what puts the two radios in the operator's headphones
(`cat_so2r_audio.dart`), and, for an OTRSP box, where the operator's key, PTT and microphone go.
The box's band, mode and auxiliary outputs are left alone. Picked in Station Configuration under
Radio B's lines, like the key in use: None, a switcher node (category `so2rSwitch`), **Built into** the radio when both
SO2R radios are slices of one (`so2rSwitchRadios`), or **This Computer** when both are heard
through HaLo (`so2rSwitchComputer`), with its settings — stereo, and listening
while transmitting — in a dialog beside the pick (`so2r_switch_dialog.dart`). The pick is the station's, stored with the
equipment as `so2rSwitch`, and gone with its node; a switcher node picked is kept connected, as
the radios are — brought up when it is picked, when Radio B is, and when SO2R is turned on — and
picking one connects it alone.

**What the operator hears** is one rule (`wantedSo2rAudio`, `so2r_audio.dart`): the radio of the
set they are in, in both ears; both radios in stereo — A left, B right — while
`SettingsService.so2rStereo` is on; and, while exactly one radio is on the air
(`isTransmitting`) and `so2rListenWhileTransmitting` is on (the default), the other radio —
calling CQ on one radio is listening on the other. In stereo both are heard already, and only the
focus moves. A `So2rAudio` carries a focus even in stereo, because OTRSP's `RX1S` and `RX2S` are
one stereo and the radio named is what a box without stereo plays instead. Backslash toggles
between both radios and the one in focus (`so2r.stereo`, rebindable in Keyboard Shortcuts), and is
free while nothing is switching.

**Told on a change, never on a timer.** The service sends only what differs from what that
session was last told, and again to a session that is new — a reconnect. So a box the operator
switches by hand is not switched back until what they should hear changes. What the picked box
says it is set to (`So2rSwitchSink`) is what the SO2R pills show, with headphones on each radio heard
([logging-fields.md](logging-fields.md) § SO2R); `CatService.so2rAudio` is null, and the pills
show none, with nothing switching.

**OTRSP** (`otrsp_driver.dart`; K1XM's spec, v0.9) is plain text ended by a bare CR, over the box's
serial port (9600 prefilled) or TCP, which the spec allows since v0.9 and names no port for. On
connect, `?NAME` and `?FW` name the box on its row and `ERX1` turns on its RX events, which answer
at once with the current setting and then on every change, a front-panel switch included. A bare
`?` every 10 s (`otrspPingInterval`) is answered with `?`: a box says nothing between changes,
and the silence watchdog would otherwise mark a healthy one Not Responding. **RTS and DTR are held
low on every OTRSP serial pairing**, an override rather than a default: OTRSP keys PTT on RTS and
CW on DTR, so a line ticked high is a transmitter keyed for as long as the port is open. The
catalogue has the generic entry and the boxes that say they speak it — DX Engineering's RigSelect
Pro, the YCCC SO2R Box and SO2Rduino — each the generic serial pairing under its own name.
Reverse stereo, set on a box by hand, reads as stereo.

**An OTRSP box's transmit focus goes to the radio about to be keyed** (`_transmitFocusTo`): `TX1`
or `TX2`, sent before a PTT key, a CW message or a voice memory goes out on a set's radio — where
one transmitter at a time is already enforced (§ PTT) — so the key, the PTT and the microphone the
box carries reach that radio. Told before every key, the radio it already has included: the app
cannot read the box's focus back, and one switched by hand, reset, or that lost a command would
otherwise send the key to the other radio; idle, the box keeps what it was last told or set to by
hand. PTT stays each radio's own CAT PTT and CW the key in use: the box's RTS and DTR stay low
(above).

A keyer both sets share (`KeyingStation.keyInUseShared`) keys one set's message at a time, the set
whose keyer last sent it one (`KeyingStation.cwSenderOn`, one record for both sets, cleared when
that message ends, that set's key moves off the keyer, or the keyer's link drops). One rule,
`KeyingStation.ownsCwOn`, says whose message it is for every progress report, stop and change of
key, a far station's stop included: only the sender's keyer line shows it, only its radio is on
the air, and a stop in the other set, or the other set's key moving off the keyer, leaves it
going. A message keyed before the keyer was shared stays its sender's; one keyed from the
keyer's own buttons is the set's whose key alone it is, and neither set's while both share it.
The other set's message waits its turn rather than joining the keyer's buffer, since appended it
would go out on whichever radio the focus was on when the buffer reached it, and a key that takes
no turn — a CAT client's PTT, a far station's message — stops the other set's message on any
keyer the box routes before the focus moves, shared or no longer. While the box is not connected
the shared keyer keys for neither set (`KeyingStation.keyInUseUnrouted`), a far station's
message included: its output would reach whichever radio the box last had. The focus and the
key go out at once, on two links, with no wait for the box's relay; untried on a real box.
Radio B's pick of radio1's keyer lasts only while a box is the switcher; picking another switcher,
or deleting the box, clears it, and a message Radio B was keying through it stops.

**A FlexRadio is its own switcher** when Radio A and Radio B are two different slices of it —
the driver names the radio by its address and the slice as the session will read it
(`so2rAudioReceiverWith`), and two nodes on one slice are not offered, since they would switch that slice against
itself. Each slice's session switches its own audio (`So2rRadioAudioSession`,
`flex_so2r_audio.dart`): the slice out of focus is muted (`audio_mute=1`) with its pan left alone,
the one in focus centred and unmuted, and in stereo A is panned hard left and B hard right. Both
slices or neither: with one slice's link down the other is given its own audio back, since one
muted alone is nothing in the headphones.

**Every field of a change is sent, never compared with the slice's status.** A radio that does
not report its own audio back, or reports it late, would otherwise read as already unmuted and
the unmute would never go — and a mute the operator set by hand would keep the radio in focus
silent. Only a change sends: between two, a pan or mute the operator moves on the radio stays
where they put it. What the operator had each slice at is taken from its status before the first
switch and put back when the switching stops — the pick changing, Radio B changing, SO2R turned
off, or the session closing. A session closing switched leaves it owed, by radio and slice, for
the launch, with what it left the slice at: the next session on that slice puts it back only if
the slice still reads that way, so a link that dropped mid-mute is restored, and a restore that
landed is not replayed over what the operator has set since. A relaunch in between does leave
the slice switched.

**This computer is a switcher** when both SO2R radios are heard through HaLo, by their own audio
or a sound card (docs/design/audio.md § 7): the audio engine sets each radio's routes in the ears
the rule gives it (`So2rEar`), at its mix level (`RadioAudio`, `CatService.so2rComputerEar`). Its
mixer is the app's own, so nothing is owed back: when the switching stops each radio is in both
ears at its level again. A radio no longer heard here stops it switching, since muting the other
for one in its own speaker would leave the operator hearing only the radio out of focus.

### A paired device's panel, over the peer link

Peer device sync's ephemeral channel carries the VFO between paired devices
(`PeerChannels`, `app/lib/services/peer/peer_channels.dart`): the phone at the
picnic table sees — and tunes — the radio plugged into the laptop.

It is a bridge through `RadioService`, deliberately NOT a peer-backed
equipment node in the registry. Everything in this document above the
`EquipmentSession` boundary is transport-blind, so feeding `vfoA` directly
inherits the whole two-direction machinery — the origin tag, the per-node
exchange record, the store's no-op dropping, Smart VFO Snap — where a
registry node would need a live session injected into a const-constructed
transport map and the radio1 reconnect loops taught about session lifetimes.
The accepted cost: a remote radio has no equipment record and no settings of
its own — it is named in the Station panel's Current Configuration band, as
the thing driving the VFO, but there is nothing there to connect or edit.

**A remote radio is picked, never inferred.** A device offers every
transceiver it has *connected* as a `catOffer`, and the peers list those
beside their own rigs in the Station panel's one Main VFO picker —
`CatService.radio1` is the pick — ONE slot holding a `MainVfo`, a sum of
`LocalRadio` and `PeerRadio`, because `vfoA` is one VFO. Exclusivity is a
property of that type rather than a pair of clears each writer remembers, and
`radio1` means the ROLE throughout the app, filled by a rig here or one on
another device. Code that needs a session, a runtime or an `EquipmentNode`
matches `LocalRadio` and gets a uuid; the peer bridge narrows the same pick
to its own `PeerStationRadios.followedPeerRadio`, which is a device and a
radio to address a message to. It persists like a local pick does: a peer that is away shows as unavailable rather than handing
the panel silently back to a local rig, and re-engages by itself when it
returns. For the same reason, `addNode`'s "newest transceiver wins" rule
stops at a remote pick — configuring a rig is not reaching for it.

Offering and controlling are independent, and a device does both at once
without either being a mode it falls into. As an **offerer** it reports each
offered radio's VFO as `catStatus` and honors a `catSet` naming one of them,
through `PeerStationRadios` — `radio1` via `RadioService.setVfo` (the funnel
a local keystroke takes, so the logging panel follows and the snapper
measures), any other node via `CatService.tuneNode`, which is
`_onVfoChanged`'s echo discipline extracted so a rig that is not `radio1`
can be driven at all. As a **controller** it applies `catStatus` from the
picked device *and* radio, and forwards its operator's own tunes to that
peer alone, addressed rather than broadcast. Everything else on the wire is
dropped: a report nobody picked, a tune for a radio this device does not
offer, and — because only connected radios are offered — a tune to a rig
whose link is down, which would otherwise move app state and reach the
asker looking exactly like the rig confirming.

An offer and each `catStatus` go round the whole group, by way of whichever
devices are linked, so the picker lists radios no direct link leads to
([peer-network.md](peer-network.md) §5.1). A tune and a key request go only
over a direct link: picking a radio opens one and keeps it, and until it is
up the radio's frequency is not followed and `radio1IsLive` is false.
Followed sooner, the main VFO would read as live over a dial this operator
cannot turn.

The pick also decides what KEYS — see § Keying a peer's radio, where the same
offer says whether that station will key a message for its controller.

Only trusted, established sessions carry any of this (`peer_session.dart`'s
gates); the pick is what stands between a paired device and a transmitter
nobody pointed it at. `catStatus`/`catSet` naming a radio is what took
`peerProtocolVersion` to 3: a v2 controller broadcasts `catSet` on every
tune with no pick behind it, so a v3 offerer reading one without a radio id
would hand out a transmitter on an older build's say-so.

### The persist was the hot spot

`RadioService.setVfo` used to call `notifyListeners()` **and** an unawaited full SharedPreferences
write on *every* call. Turning a push-model radio's knob reports every step, so that was a
`jsonEncode` plus a platform-channel write per step, with unordered `unawaited` futures able to land
stale. Writes are now debounced (2 s trailing) and chained rather than concurrent, and
`flushPendingWrites()` is there for anything that needs them landed.

### Never over the operator

The panel follows the VFO only when the operator has nothing newer. The guard is `RadioControlModel`'s
`_freqTouched` dirty flag (`logging_controls_radio.dart`), **not** a focus check: expanding the Radio control focuses the frequency field, so
refusing to follow while focused would refuse exactly when the operator is watching the radio.

The dirty flag is set on a real edit only. A `TextEditingController` notifies on *selection* changes
too, and focusing the field moves the cursor — so without a text baseline, merely opening the Radio
control would look like an edit. The Time control (`TimeControlModel`) had already hit this exact trap and
solved it the same way; the radio model's `_lastFreqText` mirrors the time model's `_lastText`.

Seeding also had a latent bug that live CAT would have made obvious: it set the mode without
re-deriving the default RSTs, so a radio on CW left `59` sitting in the report fields. It now does
what the model's `setMode` and the setVfo command both do — re-derive them, unless the operator has edited one.

The flag holds off the **frequency**, not the whole update. A mode the rig reports while a frequency
is being typed still lands — otherwise it is dropped, and the pending push then sends the panel's
stale mode back and takes the rig out of CW. And because nothing else ever reset the flag, it is
cleared at each QSO boundary (`_wipe`, an editing session closing): an abandoned partial entry of
three characters or fewer arms no debounce, so live follow used to stay off for the rest of the
session.

An open QSO is never followed. Its recorded freq/band/mode is where the contact actually happened,
and ambient radio state must not rewrite it.

### A suggestion moves the radio

Tapping a spot is the other direction, and the sharpest one: a suggested QSO is specific operator
intent — *work THIS station* — so it sets the VFO immediately, and with a radio connected that
retunes the rig. This is the opposite of the ambient seed it overrides, which only ever reads.

Two limits. It fires only when the suggestion actually carried radio state, so a bare callsign (a
deeplink, say) never retunes anything; and never while an existing QSO is open for editing, matching
the guard every other write site uses.

### Avoiding zero beat

Everyone who taps the same CW spot otherwise transmits on exactly the same frequency, and a pileup
stacked on one note is one the activator cannot pick a callsign out of. **Avoid Zero-Beating on
Spots** (`app/lib/services/cat/zero_beat.dart`) moves a CW suggestion a few Hz off the spotted
frequency. It is **off** by default, for the same reason Smart VFO Snap is: the frequency an operator
transmits on and logs is theirs to choose, so anything that moves it is opted into rather than out
of. That this one only redirects a retune the operator just asked for, rather than moving the radio
uninvited, makes it the milder of the two — not an automatic one. Its range knob is offered
alongside it, without developer mode: whoever switched the feature on is exactly who might want to
tune the spread.

**Only with `radio1` connected.** With no rig under CAT the app changes no frequency at all — the
operator reads the number off the screen and dials it in, so an offset would hand them digits to
hand-tune for no benefit and leave the log claiming a frequency they never transmitted on. A rig
connected in the shack but not driving the logging panel doesn't count either; nothing would retune.

The offset is applied in **`OperationView._suggestQso`** — the one place every suggestion passes
through that can also read the settings, `halo_widgets` being a package below the app. Applying it
there, once, is also what keeps the frequency field, the logged QSO and the VFO on the same number:
everything downstream reads that one value. Two rejected placements say why:

- **In `CatService`, offsetting only what goes to the radio.** The app would then display a
  frequency the rig is not on, and a CAT read-back could pull the field to the offset value anyway.
  Worse, the de-dupe guard there compares against the value actually sent, so a redraw on each push
  would retune the rig on every rebuild.
- **In `suggestedQsoFromSpot`.** It reaches exactly the same taps, so it buys nothing — and it sits
  in `spots_panel.dart`, which would then need the settings and the CAT state threaded into a
  function whose job is mapping a spot's fields.

**The draw excludes a dead zone.** Offsets land between 40% and 100% of the range either side, and
never closer than an absolute 8 Hz whichever is larger — so the 10 Hz setting spans 8–10 Hz, not
4–10 Hz. A uniform draw across ±25 Hz puts some operators within a couple of Hz of the spot, which
is a zero beat, so for them the feature did nothing; and 4 Hz against a ~600 Hz sidetone is no
better. A range narrower than the floor collapses to a fixed offset at its own edge rather than
inverting into an empty span. The side is taken from which half of the draw it fell in, not from its
low bit: the low bit ties side to distance, making every offset above the spot a near one and every
offset below a far one.

**CW only**, via `superModeForMode` — a few Hz is separable by ear on CW, inaudible on phone, and
wrong for a data decoder expecting the tone where the spot said it would be. Note that only literal
`CW` maps to `'CW'` there, so a `CWR` spot is classed Digital and left alone.

**An offset that would leave the band flips to the other side**, and is dropped entirely if that
side fails too — `staysInBand` is shared with Smart VFO Snap, which needs the same answer for its
own reason. Without it a spot near a band edge would retune the rig outside the band, log the
contact there, and clear the VFO's band — which the Spots panel's `auto` filter reads, so the
filter would quietly stop filtering.

**Below 1000 kHz nothing moves**, so 630 m and 2190 m are left exactly on the spot. The cutoff is
re-applied to the MOVED value as well as the spot's, since it is the frequency the field will be
asked to round-trip that matters. The offsetted
value round-trips through the frequency field (`fmtFreqInput` out, `parseFreq` back), and
`parseFreq` reads a sub-1000 value carrying a decimal point as MHz — a 630 m spot at a whole `474`
kHz works today and would come back as `474.021` → `474021` kHz, logged and sent to the rig. The
weakness is `parseFreq`'s, and fixing it there would change how hand-typed input is read; the guard
keeps this feature from turning a working case into a broken one meanwhile.

**The draw is remembered per spot — the draw, and nothing else.** Two requirements pull against each
other here, and `ZeroBeatOffsetter` exists to hold both:

- *The same spot must land on the same frequency.* Each tap builds a fresh suggestion, which
  `LoggingControls` pushes to the VFO, so re-drawing would physically retune the rig tens of Hz — an
  operator tapping a spot again to re-read its reference info would hear the radio move mid-exchange.
- *Every call must return a new map.* `didUpdateWidget` re-applies a suggestion only when the map is
  a different instance. Caching the **result** therefore breaks far more than this feature: the panel
  stops refilling, the callsign stops restoring, the spot sources stop reloading and the VFO push
  stops firing — on every spot, phone included, and with the feature switched off.

So the draw is cached and everything else is re-evaluated per call, which is also why switching the
setting off takes effect on the very next tap of the same spot rather than after tapping some other
one. The cache holds 32 spots, evicting by last use — insertion order would drop the spot being
worked all session in favour of one glanced at once — and a spot that is never offset spends no
slot, so browsing a phone-heavy list cannot evict the CW spot in progress.

`avoidZeroBeat` is checked before `services.cat` is read. That getter is a `late final`, so reading
it builds a CatService — registry, stored equipment, a RadioService listener held for the process —
and this runs on every spot tap.

Smart VFO Snap does not undo it: the snapper only reacts to readings from the radio, app writes
arrive as `VfoOrigin.user` and rebase it, and its smallest-move rule leaves anything under 200 Hz
where it is regardless.

### The mode follows the frequency

A typed frequency has always brought the band plan's mode with it (`modeForFrequency`), at once and
wherever it lands. Every other tune names only a frequency — the radio's own knob, a click or drag on
a scope, a step key, a MIDI knob, an extension's dial — and **Mode Follows Frequency** (Radio
settings, on by default) gives those the same answer more carefully. `modeToFollow` in
`app/lib/services/cat/cat_mode_follow.dart` is the rule; `_noteModeMove`, in the same file, is when
it is asked.

- **Only a move into another segment.** The mode the band plan gives where the VFO last rested is
  compared with the one it gives where it settles. Within a segment the operator's choice stands: CW
  at 14.250 survives a nudge of the dial, which guessing at every move would undo.
- **Only once settled**: a second for a knob or an on-screen dial, plus a polled radio's interval as
  for Smart VFO Snap, so a sweep does not pick up FT8 on its way past 14.074; 300 ms for a click or a
  step key, which has arrived but may be one of several.
- **A mode named is an answer.** A write that states its mode, even the one already in force, leaves
  nothing to follow: a tapped spot, the logging panel, the mode picker. So does a mode that changed
  during the move, by the radio or the operator, and a tune from another program or a paired device.
- **Never while split**: the listening side crossing a segment says nothing of the mode the
  transmitting side is in. A driver that cannot read a split cannot say so. What the app can tell is
  that its radio went to the transmit frequency for an over and came back, which is no move.
- **Never on the air**, then or after: a move the radio transmits during is dropped, however short the
  over, since the contact began in that mode. A driver that cannot read the transmit state is only
  known to be on the air while the app keys it.
- **A radio is not told what it just said.** Its first report of a frequency on connecting, or on
  becoming the radio of a VFO, is where it is and not a move, and a move is dropped if another radio
  drives the VFO by the time it settles.
- **Only with the operator's region known**, which it is once an operation has been opened: the
  worldwide plan puts phone where some may not transmit it.
- **Tuned from the app, the frequency is sent again after the mode**, for a radio that shifts it as the
  mode changes. A shift of up to 1.5 kHz that the radio reports in the minute after is not taken for a
  move, or one across a segment's edge would change the mode back and forth for good.

Two moves only the radio reported keep its mode, since a knob looks the same as a memory or another
program's tune. One is **to another band**, which radios recall with a mode of their own. The other is
**in a data mode**: WSJT-X going from FT8 to WSPR on 14.0956 lands in the CW segment, and must not
find its radio in CW. The exception is a data mode this put the radio in within the last minute, or
an operator who paused on 14.074 would be in FT8 for the rest of the band. After that minute they
have gone to work there, maybe with a program the app cannot see.

Smart VFO Snap's write is the end of the knob's move, not a tune of its own: the move goes on being
the radio's, and settles as it would have.

It covers `vfoA` and `vfoB`; a radio no logging set works keeps the mode it is put in.

## Picking a band

A band named with no frequency — the Band dropdown, `40m` typed into the Frequency field, a `40M`
command, an extension's `setRadio` with only a band — moves radio1 to that band, and a pick in
SO2R's set B moves Radio B the same way (`cat_band_pick.dart`). Without it a pick only clears the app's frequency: the radio stays where it
is, and its next report puts the app straight back on the old band. No CAT radio, nothing moves
(the band alone is recorded, as before); a pick of the band the radio is already on sends nothing,
and the radio's next report fills the frequency back in.

- **The app picks the frequency and keeps its mode.** Where this radio was last heard on that band
  in the same mode family — CW, phone, FM, RTTY or data (`bandModeFamily`;
  `_NodeRuntime.lastFreqByBand`, kept for the session, across reconnects) — failing that
  `halo_core`'s `defaultFrequencyForBand`, for the operator's IARU region (`RadioService.ourItuRegion`
  / `ourCountryCode`, set by the operation from its own callsign), on every band the app names:
  - a digital mode on its dial frequency, RTTY at the start of its segment, FM on the region's
    calling frequency — Region 2's 146.520 is out of band in Region 1, which calls on 145.500;
  - 60 m, and every band from 6 m up, where people listen: the US channels on 60 m in Region 2,
    the WRC-15 allocation elsewhere; the calling frequencies above (144.200 or 144.300, 1296.100 or
    1296.200, 2304.100 or 2320.200), because there the start of a segment is where nobody is;
  - otherwise the start of the mode's segment in the region's band plan. A US callsign — Puerto
    Rico, Guam and the other territories included, whatever their region — is placed as a General,
    from its own table, because the band plan's US segments are the Extra class's —
    14225 on 20 m phone, not 14150. CW starts 100 Hz in so the signal does not straddle the
    segment's edge; phone on a lower-sideband band starts 3 kHz in so the sideband fits.

  The write is an ordinary typed frequency, so the cross-band order above applies.
- **Not the radio's own band stack**, even on a radio that has one. A FLEX-6000 takes
  `display pan set <pan> band=20`, but on RadioRoom (FLEX-6600, 4.2.20) the app was not told
  where the recall put the slice within the grace below, and a mode sent behind the command was
  overwritten by the recalled one. No capture says which part of the exchange is missing. Hamlib
  offers a direct band select only on the newer Yaesus (`BS`); for Icom and Elecraft it is in the
  vendors' references (`0x1A 0x01`, `BN`) and nowhere proven against a radio here.
- **The radio is read back at once** (`ReadBackSession.readBack`): a polled radio is asked for its
  frequency right behind the tune, and polled fast for a while after, instead of answering on its
  next poll — three seconds away, five on an Icom, longer where the operator has slowed polling.
  A radio that announces its own changes (a FlexRadio) has nothing to add.
- **Reports from the band being left are held back** until the radio reports the picked band, for
  at most `catBandPickGrace` (3 s). A poll answered before the radio moved would otherwise put the
  app back where it came from. Only a report with a frequency in it counts: one of the mode alone is
  completed from the frequency just sent, which says nothing about where the radio is. A radio
  that reports another band throughout — the pick refused, the command ignored — is followed there
  when the grace runs out, so the app never shows a band the radio is not on; one that has said
  nothing is only slow, and its next report is followed as any is. Any other write by the operator
  ends the hold at once, and a second pick made while the first is on its way re-sends the tune
  even to the band the radio last reported, since that is the band it is leaving.

## Power

Power travels with the radio exactly as frequency and mode do, and takes the same route:
`Vfo.power` is the app's one value for it, every surface writes it through
`RadioService.setVfo('vfoA', power:)`, and `CatService._onVfoChanged` forwards an operator's write to
`radio1`'s session. There are four such surfaces — Station Configuration's compact Power field, the
optional Power logging control, the More pane's Power field, and the POWER command (`extensions/core/radio-commands`'s
`PowerCommand`, e.g. "5W" typed into the call field, dispatched through `HaLoServices`'s
`handleCommandAction` `setPower` case because it has no QSO-scoped widget state to touch, unlike
BAND/MODE/frequency) — and one value is what keeps them agreeing. An extension's `setRadio` with
`powerWatts` takes the same route on radio1, so the power a panel sets is the power the next QSO
logs; on any other radio it goes to that node alone (`CatService.setNodePower`, with the same echo
guard), since there is no app-wide value to keep in step.

Both directions therefore need the same echo discipline the VFO does. `EquipmentState.power` (a
plain `num?` watts, parallel to `vfo`) is set by `EquipmentSink.reportPower`, which also writes the
reading to the VFO as `VfoOrigin.radio` so it doesn't come straight back at the radio;
`_NodeRuntime.lastSentPower` is `lastSent`'s counterpart for the other direction, without which
every VFO notification — a typed frequency, a band pick — would re-send a power command the radio
already obeyed. What is displayed is the live reading when there is one and `Vfo.power` when there
isn't. `SettingsService.currentPower` is the pre-VFO home of the manual value: it is migrated into
the VFO once, at startup (`HaLoServices._buildRadioService`), and never written again — a fallback
read inside `displayedPower` instead would leave the surfaces that read `Vfo.power` directly (the
logging control, the More pane) showing nothing while Station Configuration showed 100.

Only a *change* of `Vfo.power` is a command to the radio (`_lastSeenVfoPower`). Every VFO
notification reaches `_onVfoChanged`, so sending on each one would re-assert a remembered power
nobody stated this session — and since a driver's reading rides into the VFO too, an IC-705's
battery-derated *display* value (`icom_civ_driver`) would come back out as a real RF-power set.

A cleared power (`clearPower: true`) is the operator saying they don't know it, not a command to run
the radio at nothing: nothing is sent to the rig, and a QSO logged with the field empty carries no
`power` at all.

With an amplifier in line, the pill and the contact carry its output instead (§ Amplifiers, "Output is
estimated"); everything in this section is still the radio's own power.

Every driver's protocol represents power differently, and confidence differs between reading and
writing it:

- **flrig** has a genuine absolute-watts concept on both sides (`rig.get_power`/`rig.set_power`), so
  no conversion is guessed either way. `get_power` answers a typed `<i4>` where frequency and mode
  answer bare text, so the driver reads XML-RPC values in both forms. flrig answers 0 with no rig
  behind it, and the driver reads that as no reading — passed on, it would reset the operator's
  power on every poll.
- **rigctld** reports no power reading. Hamlib's watts level, `RFPOWER_METER_WATTS`, is a measured
  output meter — 0 W between overs, a speech sample on SSB — so it fills the meter strip while the
  radio is keyed and never the station's power: reported as power, the 0 W between overs would replace
  the operator's on every QSO logged. It is read-only too — a `set_level` against it is rejected by
  every correct backend. Writing goes through `RFPOWER` instead, a 0.0-1.0 fraction of the rig's own
  maximum with no command that states what that maximum is, so the write path carries the same
  assumed-ceiling guess as the four below it.
- **The K4** is the exception on the Kenwood driver: `PCX` reads real watts in explicit L/H/X ranges
  ([k4-cat.md](k4-cat.md)).
- **Kenwood, FT-891, Icom CI-V, FlexRadio** represent power as a relative scale (Kenwood/FT-891's
  `PC` 0-100, a Kenwood's in watts up to its entry's `maxWatts`, 200 on the TS-480HX; CI-V's 0-255 level; SmartSDR's `rfpower` 0-100) with no command that states the radio's
  own maximum, on both reads and writes. Each driver documents its own assumption (see
  `civ_power.dart`'s `civAssumedMaxWatts`). The Icom CI-V driver is model-agnostic — the ceiling
  comes from `IcomCivSession.maxWatts`, sourced from the pairing's config rather than hardcoded — so
  every named radio in `equipment_models_icom.dart` rated anything but 100W overrides it with its
  real SSB/CW ceiling (the IC-705 and X6100 10W, the G90 20W, the IC-7760 200W), and a registry test
  lists every named CI-V entry's rating so a new one cannot fall back to the guess unnoticed. A radio
  whose 100% level is worth different watts on different bands pins `civBandMaxWatts` — the IC-9700's
  75W on 70cm and 10W on 23cm, the IC-905's 2W above 1200MHz — and the session rates reads and sets
  against the band of its last frequency, reported or set — a power set sent right behind a tune is
  rated for the band tuned to. Crossing a ceiling, the level is read again rather than re-rated: a
  radio may hold a different one per band. A lower AM ceiling (the IC-7760's 50W carrier)
  is not modeled. At 20W and below the 0-255 level actually resolves to sub-watt
  steps, so the driver reports one decimal place there instead of rounding to a whole watt. The
  FTX-1 is the exception on the Yaesu side: its `PC` names the unit first (`PC1010;` the field head,
  0.5-10 W; `PC2100;` the SPA-1, 5-100 W), so its entry pins `yaesuHeadPower` and a power change
  waits until the radio's first answer says which unit to address. That form is hamlib's, not a
  capture, so an answer in the FT-891's form is taken in that form, and one in neither form stops
  the wait with a console line rather than holding every change forever. None of
  the six drivers' power path has met real hardware — each driver's header says what it has been
  tried against, and that is always its frequency/mode path rather than every capability it carries.
- The IC-705's SET level (0x14 0x0A) doesn't drop when it's running off its own battery, even though
  actual output does — confirmed LIVE (5W actual against a 10W SET level on battery). CI-V has no
  command for actual transmitted power outside a live transmission (the RF-power METER, 0x15 0x11,
  reads 0 at rest — Icom's guide says so outright), so `IcomCivSession` infers battery vs. external DC
  from the DC-input meter (0x15 0x15) instead, and clamps the reported watts to `batteryMaxWatts` (5,
  from `ic705Model`'s override) whenever that reading is below `civBatteryMeterCeiling`. The threshold
  and both wattage figures come from one bench session each, not a published spec. That comparison is
  against the RAW reading, which is what saved it: the meter was long documented here as tenths of a
  volt, and Icom's own guide gives a two-segment curve instead (`00 13`=10 V, `02 41`=16 V on an
  IC-7300MK2). No voltage is reported from it at all now — that curve is a 13.8 V radio's, and the
  file describes the whole line.

## CW keying

A radio whose CAT protocol can key CW from text keys the app's messages: F1-F8 in the Operation
and Chasing views (`KeyingHost`, the same keys in both) send the eight templates under Radio settings (`cwMessage1..8`), the Station dialog's CW Keying
line picks the key and the speed and opens the editor, and `20WPM` typed into the call field sets the
speed the way `5W` sets power. The editor is the **CW Keyer** dialog — the key, the message sets, message 1's repeat and Enter
Sends Messages, all applied as they change —
reached from that line, the keyer control and a row of its own in Settings → Radio; the settings it edits stay declared for SET/SHOW but are not Settings rows
(`listed: false`).

It is a **capability, not a transceiver method**: `CwKeyerSession` (driver.dart) sits beside
`AntennaSwitchSession` rather than adding three methods to `TransceiverSession`, because most
protocols in this layer (flrig, HRD, N3FJP, Commander) have no such command, "this radio ignores sendCw"
must never look like "the text was empty" — and a keyer of its own (a K1EL WinKeyer,
`kCategoryKeyer`) has no VFO to be a transceiver with. A transceiver that keys implements both.

**What keys is the key in use** — and it can be on another device, once a peer's radio fills radio1
(§ Keying a peer's radio); everything below is about a key of this station's own. The Station
dialog's "CW Keying" pick offers the keyers, — as "via ‹radio›" — every radio whose driver says
`canKeyCw`, and, while a peer's radio fills radio1 and its station keys, that peer as "Key on
‹device›"; `CatService.canKeyCw` is that designated node's session being a `CwKeyerSession`, and
connected. A station with a WinKeyer and a keying radio therefore says which one the messages go
through, and a radio whose CAT keys is its OWN keyer until something else is picked (§ The picks
belong to the radio).

**The paddle a contact logs is a pick of its own** (`kDesignationLoggedKey`, "Key in Use"), per
radio like the antenna, and shown beside it only while the operator tracks the key in station info.
A plain key keys nothing here, so it is never in the CW Keying pick: one pick for both would make
recording a Bencher stop the radio keying, or keying through the radio record no key. A newly added
paddle becomes the logged key; a store from before the two were apart moves a paddle picked as the
key in use there (`_moveLoggedKeys`). The function keys and
the WPM command exist only while `canKeyCw` holds; `setKeyerSpeed` returns whether anything could
take the value, so the WPM command fails out loud ("No connected radio can key CW") instead of
confirming a change nothing heard.

The Station dialog's **keying lines are laid out from CAPABILITY, never from the link**: CW Keying
with its options, and Phone Keying with its source (`VoiceKeyingSource`: none, the radio's memories,
recordings on this computer, or those and words). A control that came and went with the connection
would move under the operator every time the radio blinked. Keyer speed and the two message dialogs
are the keyer area's, not the Station dialog's: the dialog picks what keys, and the keyer is where it
is used. The two message dialogs open with the same picker as their first row (keying_pickers.dart).
CW Keying is in the Audio, Band Scope, Keying & Data dialog (audio.md § 11). The key a QSO logs sits beside the
antenna in Current Configuration when the operator tracks it in station info
(`stationInfoTrackedFields`), and nowhere otherwise: what keys is no station info.

Four sessions implement `CwKeyerSession` — the Icom CI-V driver, the Yaesu one,
FlexRadio's and the WinKeyer's — so the IC-7300 and IC-705, the FT-891, FT-710 and FTDX10, the
FLEX-6000 line and a K1EL WinKeyer — plus the placeholder radio, which keys nothing but remembers a
speed, so the surfaces can be driven on a web build with no rig. A fifth, the Kenwood driver, keys
through `KY` on the entries that name a dialect (below). A sixth, rigctld, keys through Hamlib's `+b`
(`send_morse`), stops with `+\stop_morse` and sets the speed as the `KEYSPD` level — on the entries
that pin `cwKeyer` (the SOTAcat). Neither takes a VFO argument even on a `--vfo` daemon:
`send_morse` reads the rest of the line as its text, so a `currVFO` there is keyed. Both go out in
the extended form so a refusal comes back under its own header: a refused `send_morse` keyed
nothing, so the queue is dropped and the strip stops showing it, and either refusal is left as a
developer diagnostic.

**Whether a radio keys is a fact about its entry, asked of its node.** `EquipmentDriver.canKeyCw` is
the driver's word, but a driver serves a line — the CI-V driver an IC-706 as much as an IC-7300, the
Kenwood driver a QMX as much as a K4 — so what the service reads is `canKeyCwWith(config)`, the
driver's answer for THAT node's merged config (`CatService._radioKeysCw`): `cwKeyer` on Icom and
Yaesu (absent means yes, the line's documented default), `cwDialect` on Kenwood (absent means no),
`cwKeyer` on rigctld (absent means no: which backend is behind a daemon cannot be asked without keying
it, and most answer `send_morse` with `RPRT -4`).
The named entries pin these as overrides, the way the IC-705 pins its addresses; the GENERIC entries
(and rigctld, whose absent `cwKeyer` already means no) prefill them off and, under developer mode,
show them as fields (keyer_config.dart; the
Kenwood driver's own dialect pickers) — the catalogue does not know which rig is behind a generic,
and a rig with no keyer offered as the key in use keys nothing while the strip shows a message going
out. A node stored before the field existed has no key and keys as it always did.

**The speed is the radio's.** `EquipmentState.keyerSpeed` is set only by `EquipmentSink.reportKeyerSpeed`,
sessions read it once at connect and never poll it (neither protocol announces a knob turn, and a
question the radio almost never has a new answer to does not belong in the poll), and every set is
followed by a read-back so what shows is what the radio took — the CI-V level rounds to a WPM and
both radios clamp. The one moment a fresh value matters is the dialog opening, so
`showCwMessagesDialog`, which holds the speed field, calls `refreshKeyerSpeed` first. No echo guard, unlike power: a set is
only ever the operator's explicit ask, and neither radio announces a knob turn, so the last value
the app saw is not the value the radio is on.

**Messages are templates.** Liquid (docs/extensions/templates.md), rendered on each keypress through
the core `templates` extension's `template` hook against the operation and the DRAFT contact — the
same `templateContext` a panel gets, so `{{ qso.call }}` means the same thing in a message as in a
pane. The renderer lives in the extension runtime and nowhere else, which is why a hook exists for
it. A template that does not parse is shown as a notice, not keyed with its braces in Morse. One
message can include another, rendered (`{{ keyer.msg1 }}`); the render carries the chain of messages
being expanded, and one that reaches itself is an error naming the loop rather than a message
silently missing the part that looped. A key's label is a template too, and a blank one stands for
the message itself (`{{ keyer.msgN }}`), so a key reads what it sends. The
handler is a `HardwareKeyboard` handler in `OperationView` (which owns the draft QSO), claimed only
while that route is front-most — a dialog over it, the message editor included, keeps the keyboard —
and only for a bare function key with a message behind it — or its stand-in ⌥1-⌥8 (Alt+1-8), by the
physical key since Option turns the digits into other characters on a Mac, for a laptop or tablet
keyboard with no function row, and not while the keyboard is in free text (any text field outside the
entry row — notes, keyboard mode's own field), where on Spanish, Nordic and German Mac layouts
⌥-digits type '@', '[' and '|'; Escape is claimed only while
something — a message, a chain, a repeat — is running, and stops all of it.

**Neither protocol says when its keyer is free**, and both hold less than a CQ. CI-V's `0x17` takes
30 characters and NAKs a second command while the first is still keying; a Yaesu memory takes 50.
`CwSendQueue` (cw_send_queue.dart) sanitizes to the characters both keyers document, splits on word
boundaries to what fits, and sends the next piece only after the previous one's Morse duration at the
current speed (PARIS timing, the default 20 WPM until the radio has said) — a chunk boundary falling
on a word gap is what makes the wait invisible on the air.

**Keyboard mode** keys what the operator types, as they type it (`CwLiveTyping`,
cw_live_typing.dart): the keyboard button at the end of the CW strip, or ⌥K / Alt+K (by the physical
key, since Option makes K a '˚' on a Mac; not ⌘K, the command dialog's), puts a field beside the
message going out. What is typed is held in the app and handed to the key in use through `sendCw`, a piece at
a time — only while the key is idle, and only what is ready: every word finished with a space at once,
the rest after a 500 ms pause. Handed over is "sent": no keyer here can take back what it was given,
so Backspace reaches exactly what is still held, the line is the same on every keyer (a peer's radio
included), and nothing below `sendCw` knows the mode exists. Words are the piece because the queue
ends every piece with a word gap; a piece cut mid-word keys a gap inside the word. Enter or ⌥K again ends the mode
and hands everything held over behind what is keying; five seconds without a keystroke ends it the way
Enter does, and so does the strip closing. Escape in the field ends it and stops the key. Any other
stop — a tap on the message — drops every word typed, handed over or held, and leaves the mode on and
empty for a fresh message: a stop abandons what was being sent, all of it. Either way the mode listens to `cwStops`, bumped
ahead of every stop, because the quiet a stop leaves reads exactly like a message ending, and taken as
"free" it would key what is held right after the operator asked for silence — Escape reaches the
operation view's handler, and its stop, before the field. The
key going away ends it too, since `sendCw` would take the rest to nothing. Starting it ends a CQ repeat,
as a message key does. The field binds Space
itself, since the logging panel's Space moves to the next field.

The two dialects differ in a way that shapes what the app can promise. FlexRadio's CWX and the
FTDX10's memory path have keyed on hardware; Icom's `0x17` and the WinKeyer have not.

- **Icom CI-V** has the plain command: `0x17 <text>` keys it, `0x17 0xFF` aborts what is keying,
  `0x14 0x0C` reads and sets the speed (0-255 over 6-48 WPM; the linear conversion is within one
  step of hamlib's table for the same command). Not on every radio: the IC-706MKIIG and IC-7200
  (no `send_morse` in hamlib) pin `cwKeyer: false`.
- **FlexRadio SmartSDR** has CWX, a text buffer on the radio: `cwx send "<text>"` (spaces as
  0x7F, the API's rule) queues a whole message, `cwx clear` empties it — a real stop — and `cw wpm`
  sets the speed the `cwx wpm=` status (`sub cwx all`) reports back on its own. The queue still
  paces one message behind another so the indicator tracks what is keying, not what was handed over;
  CWX's own `sent=` progress is not read yet.
- **K1EL WinKeyer** (WK2/WK3, `winkeyer_driver.dart`) is a keyer, not a radio: its own serial port
  at a fixed 1200 baud with TWO stop bits (the serial transport's `stopBits`, pinned by the model,
  never a field). Host mode is opened with serial echoback on, so the keyer echoes each character as
  it keys it and its status byte says when it is busy and when its buffer is nearly full — the only
  keyer here with real feedback. Progress is therefore what it reports
  (`CwSendProgress.sentCount`, which the keyer line shows in place of the estimate), the send is
  throttled by its XOFF rather than by arithmetic, and `stopCw` clears its buffer. The speed pot
  reports as it moves; a set is reported as taken since the keyer does not echo it. Host mode is
  closed on teardown so the paddle keys standalone again. From the host-interface documents alone.

  **The keyer's own registers are ours to write, every connect.** They persist in the box between
  sessions, so one this driver leaves alone keys with whatever the operator's last program chose.
  PINCFG is the one that bites: it selects which of the two key/PTT jacks is live, and a value
  holding PTT with no key output makes the keyer sit on a dead carrier for exactly the length of
  every message and key nothing (HALO-524 — the giveaway is that it stays down through the WORD
  spaces, which no keying parameter on the chip can do). So `_configure()` writes PINCFG, mode,
  weight, ratio, key compensation, the PTT delays and a speed, and it runs only once the version
  byte has come back: until then the keyer is still closed and takes admin commands only, which is
  why the host open goes out ALONE. The two PINCFG choices nothing can discover — which jack the rig
  is on, and whether to drive its PTT — are config fields, defaulting to port 1 with PTT off.

  **The speed is remembered on the node, because this keyer cannot be asked for it.** Every other
  keyer here is a radio, and the radio owns its speed — `refreshKeyerSpeed` reads its keyer menu, so
  the rig is the record. A WinKeyer with no speed pot has nothing to read back, so an unremembered
  speed resets to the default on every reconnect, which mid-contest is a CQ going out slow with no
  notice. `EquipmentDriver.remembersKeyerSpeed` marks the equipment that needs this; `CatService`
  writes `keyerSpeedConfigKey` into the node's config, and the driver reads it at `createSession`.
  Stored in the config but never a FIELD — remembered state, not a setting to edit, the same way the
  IC-705's controller address is read straight out of the map.

  Written only from the OPERATOR'S set, never from a reported speed. A report is also how a pot
  answers — and on a keyer whose pot is absent, how its floating ADC answers — so remembering
  reports would write that reading to disk and hand it back on every connect afterwards.

  Written as individual commands rather than the `<0F>` Load Defaults block the manual recommends,
  deliberately: that block is not portable across firmware. Slot 9 is 1st Extension on WK2 but X2
  Mode on WK3, and slot 15 is unused on WK2 but X1 Mode on WK3, so one block sent to the wrong
  generation loads a millisecond count into a register whose bits are SO2R mode, paddle mute and
  paddle-status reporting.
- **Kenwood CAT** (`kenwood_driver.dart`, on the entries that name a `cwDialect`) is `KY` in two
  shapes: the Kenwood line proper wants `KY ` and the text padded with spaces to a fixed 28-byte
  command, and `KY0;` empties its buffer — from hamlib's account of the TS-590, no Kenwood document
  of ours; the Elecraft line (K3, KX2, KX3, K4, and reportedly a QMX) takes `KY text;` as is, up to
  24 characters, and `KY @;` terminates a message, the `@` the programmer's reference reserves for
  it. The Elecraft keyer also takes `(` as KN, and the K4 `|` to end an FSK/PSK transmission at
  once; the driver hands the queue that wider alphabet, so neither is stripped — less the `@`, which
  in text would end the message there. Keyboard mode types what the key in use keys
  (`CwAlphabetSession`), so a `(` reaches the radio and an `@` is not shown as typed; over a peer
  it types the shared alphabet, as the far radio's is not reported. `KS` is the speed
  on both (4-60 and 8-50). `KY;` only ever says whether the buffer is full, never when it empties, so the queue paces chunks by arithmetic like the CI-V session's. The KX2
  and KX3 entries pin the Elecraft dialect, the TS-590SG and TS-480 the Kenwood one; the QMX and
  QCX pin none. The K4 entry keys Elecraft-style at its own 8-100 WPM; see [k4-cat.md](k4-cat.md).
- **Yaesu CAT has no "key this text" command at all.** What it has is five text memories the
  operator can also fill from the front panel: `KM<n><text>;` writes one, `KY6;`-`KYA;` play them
  back. Keying from the app is therefore WRITE-THEN-PLAY through memory 5 (`yaesuAppKeyerMemory` —
  the last, so the four most people fill first survive), and whatever the operator had there is
  gone. The FT-450 (three memories of forty) and the FT-710 (`KY0n;`) pin their own, see §Serial. There is no stop: `Ft891Session.stopCw` only empties the queue, and the piece already
  playing plays out — reported to its estimated end, so the keyer line does not claim it stopped. `KS;` is the speed, 4-60. The session polls the keyer's status every ten seconds (`0x15`) because a keyer in host mode
  pushes nothing while idle, and the reply restates the speed so the node never reads as stale; a
  port that answers nothing within three seconds of host open is reported as having no keyer on it,
  and a message whose echoes stop arriving is given up on past its own timeline plus a grace, with
  the queue cleared and a problem shown until the keyer speaks again.

**The keyer is one of the logging panel's secondary controls** (`keyerHostControl`, handed to the
strip as a `ControlStripSettings.hostControls` entry and placed after Radio; the operator can hide
it). Its chip reads the speed ("25 WPM", key icon) or "Voice" (microphone), or what is going out
while something is. Its panel holds what starts a message: Enter Sends Messages, a button per
message up to the last one with anything in it — one with nothing to send disabled, "M1".."M8" for
one with no label — then keyboard mode, the repeat switch and the way to the message dialog.
A long press or a right click on a message's button opens that message's own dialog
(`showCwMessageDialog`, `showVoiceMessageDialog`) and sends nothing, disabled button or not; a CW
edit saves into the set in use on that dialog's Save.
`KEYER` (or `MACROS`) in the call field opens it without sending anything.

**What is going out is shown** in the logging panel's FYI area ([logging-fields.md](logging-fields.md)
§ The FYI area), at the bottom of the info area under the stats or the call info, as that radio's
operational item (`KeyerLineModel`, `KeyerLineItem`, hosted by `FyiArea` — outside the area's
cross-fade, so a keystroke in the call field does not remount it): the keyer's icon, the message
with its sent characters set apart, a bar pacing through it, and what waits behind it. The line
is there while something is going out — a message, a voice memory, the wait in a repeat, keyboard
mode's field — and a second after nothing is, and the area slides away with it. The queue reports each message as it starts (`EquipmentSink.reportCwProgress`,
`CatService.cwProgress`) with a per-character timeline from the same PARIS arithmetic the pacing
uses — the radio reports nothing about its progress, so the indicator is an estimate that is right
to the extent the pacing is. A paddle at the rig empties the radio's buffer but not the queue, whose
next chunk would go out on its timer, seconds later. So a session that reads the radio's transmit
flag hands it to the queue (`CwSendQueue.radioTransmitting`): once the radio has keyed the
message, an unkeyed spell inside one chunk of two seconds past two word gaps AND eight reports in a
row (`cwBreakInReports`), with more still to write, is a break-in, and the session reports it and
stops as Escape does — which ends a repeat (below). The count is for radios whose flag drops between
elements under full break-in, where a slow poll can land in a few gaps running; it never makes the
watch sooner, and a poll too slow to make it before the chunk's timer misses the break-in. A source
told every change as it happens (`reportsEveryChange`: a remote K4, whose AI4 pushes each TX and RX
and which polls nothing) needs no count. Not judged before the radio has stated its speed, at a
speed other than the chunk was paced at (either way the radio can finish a chunk seconds before its
timer), nor with nothing left to write. A knob turned since connect is news only when asked for, so
the session asks again as each message starts on a silent queue (`onStart`): the answer lands while
the first chunk keys, and that chunk is then not judged. Only the Kenwood line hands its flag over;
every other session pacing through the queue (Icom, Yaesu, TCI, Thetis, rigctld, TenTec, Flex) does
not yet.

**Messages come in SETS.** `CwMessageSet` (cw_message_set.dart) is an id, a name, the eight templates
and their labels; `cwMessageSets` holds them all and `cwMessageSet` holds the id of the one in use
(a set stored before sets had ids takes its name as one, so an older pick still finds it), which is
what `cwMessage(n)` reads and what the function keys send. The keys address a message WITHIN the
active set, so Settings and `SET` follow the operator's pick rather than editing a ninth hidden
copy — `RadioSettingsGroup.commit` routes those keys into the set. An install with nothing stored is
seeded with a Default worth keying and a POTA that differs from it only in the CQ; one whose F1-F8
were written before sets existed keeps them as a set of its own, placed first and therefore active,
so an upgrade never changes what the keys send. The editor stores as it goes: a pick in its header
is the set in use at once, and a row's Save writes that message — so a pane closed by a tap outside
never drops an edit that looked made. Its way out is **Done**; beside it, from the first change on,
**Revert** puts back every set the dialog touched as it was before its first edit, and the set that
was in use when it opened — not only the set on screen, which would leave the ones the operator
moved away from edited. The keyer's behaviour (repeat, ESM) is not reverted. Naming, copying,
filing, exporting and deleting sets is the **set manager's**, reached from the picker's pinned
**Manage CW Sets…** footer and shared with voice sets and keyboard shortcut sets (`SetCategory`, `app/lib/services/sets/`):
sets are filed in folders, nested, stored with them in the Radio group (`cwMessageSetTree`), while
which folders the picker shows open is kept apart (`setFoldersOpen`), as a settings section's fold
is: how a list was left is not a setting. Each action is written as it is taken; a delete asks first. A set exports to a
file of its own (`.h2kset`, YAML; a voice set's `.h2kvoice` is a zip of that YAML and its
recordings, each entry capped by what it inflates to and checked against its checksum), and an import is a new set beside the
others, renamed where its name is taken and never put in use.
Turning Enter Sends Messages on (`EXP ESM`) adds one more, **ESM Messages**, and puts it in use: ESM
reads messages by position, N1MM's — F1 CQ, F2 exchange, F3 thanks, F4 my call, F5 their call, F8
again ([logging-fields.md](logging-fields.md) § Enter Sends Messages) — which the Default, whose F2
answers a caller in one key, is not laid out for. It is added once, ever: a set the operator
renamed or deleted stays that way when the experiment comes back.

**Message 1 can repeat**, and only message 1: it is the CQ, and a repeating exchange would key over
the contact it is answering. A switch (`cwRepeat`, `voiceRepeat`) says whether it does, and a
cooldown of one to ten seconds (`cwRepeatDelay`, `voiceRepeatDelay`) is the wait between the message
ENDING and it going again — from the end, not from the keypress, or a chain
would key over its own message. One engine serves both keyers (`CatService.armKeyerRepeat`): the
send is supplied by whoever armed it, since rendering a template against the draft is the operation
view's job while a voice memory needs nothing prepared. The keyer line shows the wait in the place
and shape of the message going out, one item among the FYI area's others: a return arrow where a
memory's play icon stands, what goes again as the line showed it going out — the message, a
memory's words or its label — and under them a bar that EMPTIES, for the whole chain — including the render-long gap between a wait
ending and the next message reaching the radio, which is why `keyerRepeatActive` is a notifier and
not a getter. A chain ends on Escape or a stop, on a tap of the countdown, on another message, on a
call entered, on the switch going off, and in any case after five minutes — an unattended CQ that
keys forever is a transmitter nobody is watching. A keypress by itself stops nothing, and message 1's
own key over its chain is ignored: the CQ it asks for is the one already repeating, and ending the
chain there would cost the operator its countdown for a press made by habit.

**A chain also ends when the VFO leaves its frequency**: more than 50 Hz for CW, 300 Hz for voice,
or onto another band, measured from where the LAST repeat went out (`KeyerRepeat.noteVfo`). Any move
counts — the radio's own knob as much as a frequency typed, a band picked, or a spot tapped in the
app — since the operator has gone to chase a caller or dodge QRM, and the next CQ would call where
nobody answered. Re-measured at every send, so a few hertz of nudging per repeat never adds up to a
stop. The band is what a station with no frequency to read goes on; a frequency that merely goes
missing on the same band — an emptied Frequency field — is no move. The radio's own readings while it
transmits are skipped: working split, a rig may report its transmit frequency while keyed, and every
split CQ would end at its first send. Like a keypress, a QSY leaves a message already keying to play
out — and a repeat that was mid-render when its chain ended keys nothing.

**A chain also ends when the operator takes the radio**: the paddle cutting message 1 off, or the
radio going on the air during the wait (`KeyerRepeat.noteRadioTransmitting`). The app keys nothing in
a wait, so that is a paddle, a mic or the PTT answering someone, and the next CQ would go out over
the contact they started. A break-in is its own report (`CwBreakInSink`, from the Winkeyer's status
and the paced queue's watch), made ahead of the message's end by `stopCwOnBreakIn`, since a finished
message and a cut-off one otherwise end alike; it ends what Escape ends short of the stop itself —
the chain, the CW sends waiting for the other radio, and keyboard mode's held words (`cwStops`).
Keying counts only after the radio has stood unkeyed for two seconds (`keyerRepeatQuiet`), longer
than any gap inside a message: a radio still finishing a CQ the pacing estimate ended early — no
stated speed, or one turned down mid-message — unkeys between words and keys again, and that is the
CQ. Only a radio that reports its transmit state can end a chain this way, and only the keyer's own
radio, and not one sharing its transmitter with another node (a K4's two receivers): there the other
keyer's message reports this radio keyed too, and the other radio keying is the turn-taking above.
Over a peer link the far station carries both in its key status (`PeerKeyStatusPayload.transmitting`
and `cwBrokenIn`), the break-in read only on the status that ends the message, since it stands until
the next one starts. That status goes out on each TX and RX of the far radio too, and one that only
flips the flag starts no wait: landing between the arm and the far side's first progress report, it
would send the message again behind itself.

What stops is decided by what the operator did, the same for CW and voice:

- **Escape** stops every message, Enter Sends Messages chain and repeat (`CatService.stopKeying`),
  whoever started it — a peer's included — and is claimed only when there was something to stop.
  The operation view's key handler does the stopping; the logging fields, which hear the same
  keystroke after it, read its answer (`escapeStoppedKeying`) rather than asking again, since asked
  again the stop just made reads as nothing running and the Escape also ends a QSO edit.
- **A tap** on the keyer line's message stops that keyer's message and everything behind it; a
  tap on the countdown ends the repeat.
- **A call entered** — any operator input into the callsign field: a key, the on-screen keyboard, a
  paste, the numbers row (`LoggingSession.onCallTyped`, which hears none of the panel's own writes,
  the wipe after an Enter above all) — stops message 1, any Enter Sends Messages chain holding it,
  and any repeat (`CatService.stopMessageOne`). A command typed there is input like any other: its
  first character stops the CQ. Every other message plays out: an exchange or a TU
  keying while the call is corrected is the contact being worked. The CW queue carries no message
  numbers, so "message 1 is on the air" is "the newest send held message 1 and the key is still
  busy" — a message queued behind it makes it not message 1, and one queued ahead of it goes with
  the stop. A voice chain holding memory 1 stops whole, whichever memory is playing, since CW keys
  the same chain as one message the queue cannot split. Only this operator's own message 1: the
  mark is set only on a send the keyer (or the peer link) took, ends with the message it marked, and
  a peer's play or message on a shared transmitter never carries it — their CQ is theirs to stop.

Every send that keys NOTHING cancels too (a failed render, a dead runtime, a message that
sanitizes away, a radio gone between repeats): the wait starts on the message ending, so a chain
armed with nothing running would wait for an end that never comes.

Whether either radio actually TRANSMITS is its own break-in setting; with break-in off both key only
the sidetone. Deliberately not touched from here — an app that flips break-in on so its message goes
out has put RF on the air from a radio the operator set up not to.

The CW path has still not met hardware; both drivers say so in their headers, which is where what a
driver has been tried against is recorded. The VOICE path has — see below.

## Telemetry: what the radio is doing

Where the VFO says where the radio is pointed, telemetry says what it is *doing* — keyed or not,
and what its meters read while it is. `EquipmentState.telemetry` holds it, `EquipmentSink`'s
`reportTransmitting` and `reportMeter` are how a driver contributes, and `EquipmentDriver.telemetryMeters`
declares what a driver can offer before it has offered anything.

**Meters are read only while the radio is transmitting.** SWR and ALC read zero at rest and output
power is not a thing that exists there — CI-V's RF-power meter answers 0 outside a live
transmission, which is not a defect but the point. So the cadence has two gears
(`telemetry_poller.dart`), and they are the opposite of `AdaptivePoller`'s: that one polls hardest
while the dial is *moving* and eases off when it settles; this one spends nothing while the radio is
receiving and everything while it is keyed.

**The watch asks on every cycle, transmitting or not.** It is the only question that can hear the
radio UNKEY — CI-V, Yaesu and Hamlib all announce nothing about the PTT — so a cycle that only read
meters while transmitting would leave the app believing the rig was keyed for the life of the
connection. And what it defers is nothing: the state poll (`AdaptivePoller`) backs off on data the
RADIO volunteers, never on an answer to a question of the app's own. Counted as data, a watch
answering several times a second re-arms that timer before it can ever fire, and the frequency
arrives only on the 9-second staleness ceiling — a dial turn nine seconds late, on exactly the
radios where the poll is the only source there is.

**The TX watch is its own poll, not a field on the state poll**, and that is the piece worth
defending. Folded into the CI-V driver's five seconds or the Kenwood's three, a ten-second over is
noticed halfway through and a short one not at all — and a strip that lights up after the operator
has stopped talking is worse than no strip. The watch is one short exchange (16 bytes on CI-V, 7 on
a Yaesu), which is what makes running it several times a second affordable at all.

**One setting, two floors.** The operator states a single interval per node
(`telemetryInterval`, default 200 ms) and each cadence is that number held against its own budget:
`cycleBytes × 10 ÷ baud ÷ 0.25`, the same 25% duty cycle adaptive_poller.dart reasons in. An FT-891
at 4800 can afford the watch at 200 ms and a four-meter cycle no faster than ~430 ms; the same radio
at 38400 affords both. The clamp is **one-directional**: an operator may ask for slower — a shared
line, a bridge, a rig they do not want chattered at — and only the fast end is a wire fact they
cannot overrule. A link that states no speed (TCP, flrig, rigctld) is *unmeasured*, not infinitely
fast, and gets a flat floor rather than an arithmetic answer computed from a baud rate that does not
exist.

**The state poll's idle rate is the operator's as well** (`pollInterval`, `poll_config.dart`). On an
`AdaptivePoller` it moves the slow end only (3 s by default) and leaves the 200 ms it drops to while
the dial moves alone, because that half is what makes a spun dial look live; the staleness ceiling
moves with it (three idle intervals). CI-V's fallback poll is fixed, not adaptive, and the setting is
simply its period (5 s by default). It is capped at 10 s, a third of `catStaleAfter`: for most
polling drivers the poll is the only proof the radio is still there, and a slower one would show a
healthy radio as not responding between answers. The reason to raise it is the same as for the meter
cadence: a bridge or a shared line that should be asked less often.

Three consequences that bit during the build, all worth keeping:

- **A fast watch starves a guarded state poll.** flrig serializes one request at a time, and its
  state poll originally waited for an idle socket. With a watch running many times faster there is
  almost always a request in flight, so the frequency stopped updating altogether — visible as a
  driver that had gone quiet, with nothing pointing at the cause. The guard is the QUEUE alone: one
  request in flight and an empty queue is a healthy session, not a backlog.
- **A fast watch's answers starve a deferred state poll.** A poll that waits whenever the radio has
  just said something (`AdaptivePoller.noteData`) must count only the answers to the state poll
  itself. rigctld answers every `+t` with a header, a value and a status (`get_ptt:`, `PTT: 0`,
  `RPRT 0`) several times a second. Counting any of those lines as news re-arms the poll before it
  fires, so the frequency is read only on the 9-second staleness ceiling. The driver therefore keeps
  an allow-list of the state answers (`Frequency:`, `Mode:`). A deny-list of telemetry lines is
  starved again by the next line a new question brings.
- **A level's value is unlabeled.** Hamlib labels `+f`'s answer (`Frequency: …`) but not `+l`'s:
  `get_level: SWR`, then a bare `1.5`, then `RPRT 0` (`get_level: currVFO:SWR` on a `--vfo` daemon;
  captured from rigctld 4.7.2, the same in 4.5). The level is named only by the header line before
  it, so that is what the driver reads it by.
- **Nothing goes out before `\chk_vfo` is answered.** A read sent ahead of the probe reaches a
  `--vfo` daemon with no VFO; it takes the next line it is sent as the missing argument and runs what
  is left of that line as one-letter commands (`get_level: None:+l`, captured from 4.7.2 `-o`). So
  the session sends the probe alone and starts polling from its answer: `ChkVFO: 0/1`, an `RPRT` from
  a daemon too old to know it (plain), or two seconds of silence (plain).
- **The transition burst fires from inside a response.** The meter read that matters most is the one
  triggered by the PTT answer saying the rig has just been keyed — and at that moment the request
  being answered is still the outstanding one. A driver that guarded the burst on "nothing
  outstanding" would drop it for every transmission, at exactly the moment there was finally
  something to measure.

**Readings expire; they are never cleared.** A driver stops polling the instant the radio unkeys,
which is the normal end of every transmission and not a reason to blank the panel the operator is
looking down at. So each reading is stamped (`nowMillis`, never `DateTime.now()` — time.md) and the
reader drops it after `meterLinger`. A strip that kept the last value would show the SWR of a
transmission from an hour ago, on a different band, as though it were current.

**A meter answering with the number it answered last time is not news.** Three meters on a 200 ms
cycle is fifteen state writes a second into a `ChangeNotifier` the whole station listens to. The
timestamp still moves — that is what keeps a steady reading from expiring mid-over — but the write
does not notify. This is the one place in `CatService` where "the state changed" and "something is
worth repainting" genuinely differ.

**"Receiving" and "nobody knows" are different answers**, which is why `transmitting` is nullable
and why a driver's first answer is reported even when it is "receiving". Most drivers here can say
nothing at all, and a shack full of them has to go on working exactly as it did before any of this
existed.

**Each node keeps an SWR average per transmission** (`_NodeRuntime`, `CatService.swrAverageFor` and
`lastTransmissionFor`): the running one while the radio is keyed, and the last finished one —
`swrAverage` and `endedAtMillis`, in real time — after. A single reading is the wrong thing to hold
on screen once the over ends: it is whichever sample the poll happened to land on. Three rules decide
what counts:

- **Only readings with RF out.** Between words on SSB a radio reads SWR 1.0 at no power, which would
  flatter every average. A reading counts only while the last power-out reading is above zero.
- **A reading in the second before keying counts.** A polled driver reads its meters on the
  transition, and reports the first of them just BEFORE it reports the transmission itself; dropped,
  a short over would have nothing to average.
- **A key-down within 500 ms of the last key-up continues that transmission.** CW break-in unkeys
  between characters, and averaging each element alone would leave a reading or two per average; a
  break-in over averages as one.

The averages are for what draws the radio live — an extension's `readRadio().lastTransmission` and a scene's
`radio.swrAverage` ([panel-scenes.md § Radio values](panel-scenes.md#radio-values)). Every meter
reading and TX change also fires `CatService.meterReadings`, which, unlike the service's own
notification, includes the receive signal: only those scenes listen to it.

### What each driver can actually say

Every scale a reading is turned by lives in `drivers/info/`, as JSON, one file per model —
`meter_calibration.dart` reads them and `info/README.md` is the format. Not in the drivers, because
they are data: edited far more often than the code, checked against a manual or a bench sheet, and
contributed by anyone with a radio. A radio with no table reports NOTHING rather than a guess.

The two manufacturers differ in a way the mechanism has to carry. Icom publishes ONE set of
breakpoints for the current CI-V line, so its driver names the file (`defaultMeterInfoKey`) and an
entry overrides it only where a radio is known to differ. Yaesu publishes no scale at all and aligns
each meter per radio, per band, in service mode — so there every entry names its own file, and the
generic Yaesu entry names none.

| driver | TX state | meters |
|---|---|---|
| Icom CI-V | `0x1C 0x00`, polled | power out, SWR, ALC (`0x15`, Icom's own published breakpoints) |
| flrig | `rig.get_ptt` | `get_pwrmeter` (watts outright), `get_swrmeter` (a ratio); flrig 2.0.12 has no ALC or voltage method |
| rigctld | `+t` | `RFPOWER_METER_WATTS`, `SWR`, `ALC`, `VD_METER`; a level refused with `RPRT -1`/`-4`/`-11` is not asked again on that connection |
| Ham Radio Deluxe | `get button-select TX`, where `get buttons` lists a TX button; slowed after two unanswered | none: HRD's meters are per-radio sliders in unstated units |
| DXLab Commander | `CmdSendTX`, slowed after two unanswered | none: Commander publishes no meter message |
| N3FJP | none: the API has no PTT read | none |
| FlexRadio | `interlock state=`, PUSHED — costs nothing; it speaks for the whole radio, so a slice whose transmit flag (`tx=1`) is on another of the app's radios' slices — or a slice the radio does not have — reads it as receiving, and one keying takes the flag from there first; a flag on a slice no session reads is the operator's, left where it is | power out and SWR: the transmitter's `FWDPWR` (dBm, turned to watts) and `SWR` meters, from the VITA-49 meter stream that carries the slice's LEVEL; tenths, at most four a second |
| Yaesu (FT-891) | `TX;`, polled | power out, SWR, ALC, volts, and COMP (`RM3`) on the first keyed poll of an over and one in four after it, closer together at a slow interval — for a radio whose entry names a table |
| Yaesu (FT-817/857/897) | bit 7 of `F7`, polled | none: the PO meter is a 0-15 nibble and HI SWR is one bit, neither with a published scale |
| Kenwood | the flag in `IF`, one place ahead of the mode; on a TX-500 in LAB599, `PT;` too, which still answers in DIG, where `IF` does not | for an entry whose calibration file scales them: the S-meter and power out from `SM0;`, SWR, COMP and ALC from a bare `RM;`; on the TX-500 line, volts from `VL;`; on a K3 or K3S, power out or ALC from `BG;` and SWR from `SW;` — see below |

**Kenwood's meters** come from two reads, neither of which selects anything on the radio's panel:

- **`SM0;`** reads the bar graph, which is the S-meter while receiving and power out while keyed (the
  TS-590S reference says so; the TS-480's and Lab599's give the range alone). Which of the two an
  answer is depends on when the radio read it, so each reading is held until the next `IF` (or a
  TX-500's `PT`) and reported only if that still says what the session thought when the reading
  came: an S9 answered just after the unkey would otherwise stand on the strip as power out for the
  meter linger. A strength table's 0 dB is S9, reported as −73 dBm.
- **A bare `RM;`**, asked only while keyed, reads SWR, COMP and ALC. `RM` with a digit SELECTS the
  meter the radio displays, which would change the operator's own front panel, and is never sent. The
  TS-590S answers all three every time, and the TS-2000 only the one its operator has selected.
  Kenwood's TS-480 reference describes the TS-2000's behaviour, on 0–10; Hamlib reads all three
  from it, on 0–20, and the TS-480 tables follow Hamlib's scale. The driver takes each answer by the
  meter it names, so one answer or three both read, but a radio answering on 0–10 would read low
  until a capture corrects the table. Not asked while receiving: the TS-590S answers ALC then too,
  during voice-memory recording.

Every answer is in dots (0–20 on a TS-480, 0–30 on a TS-590, TS-2000 or TX-500) on a scale no
Kenwood reference states, so the driver meters only what an entry's calibration file scales; a
generic Kenwood names no file and reads none. The S-meter and SWR scales, and the TS-590's power
curve, are Hamlib's; every other row is PROVISIONAL, linear after Hamlib's own scaling, until a
capture replaces it. The TS-480SAT and HX are separate entries because their power scales differ.
The RGO ONE answers on 0–15 and numbers its `RM` meters its own way (`0` power, `1` ALC, `2` SWR,
`3` COMP), so its file scales the S-meter alone, PROVISIONAL from its manuals, until a capture says
what its transmit dots mean. That capture is a developer-mode switch on every entry on this driver
but the K4 (the Elecrafts and QRP Labs rigs included), which asks `SM0;` on every watch and `RM;`
while keyed whether or not a table exists, and shows the raw dots on the diagnostic line and the
console, or the whole answer, quoted, when it is not in the shape the driver reads. Like the
transmit flag, the meters wait on the `IF` mode offset: until it is learned no reading is confirmed,
the S-meter's included. The TX-500 side of the session is the `_Lab599` mixin in
`kenwood_lab599.dart`; the meters are `kenwood_meters.dart`.

**The K3 and K3S** read their transmit meters with their own commands, from Elecraft's K3S/K3/KX3/KX2
Programmer's Reference (rev. G5) and the K3S Owner's Manual (rev. A1), and need no calibration file.
While keyed, `TM;` then `BG;` then `SW;`. `BG` is the panel's bargraph: power out under `TM0`, ALC
under `TM1`, the S-meter while receiving — its answer ends in `T` or `R`, and only a `T` on a known
`TM` is read. `TM` is the panel's METER switch, so it is read and never set. Power is 0–12 bars, a
watt each while the set power (`PC`) is 12 W or less and ten watts each above it, where the manual
says the scale changes; ALC is 0–7, reported as a share of 7. `SW` is SWR in tenths, outright, and
holds the last over's figure after the unkey, so only a keyed reading counts. The bar scales are
the manual's, not a capture's. The K3 side of the session is the `_ElecraftK3` mixin in
`kenwood_k3.dart`.

Two things are still deliberately missing:

- **The TS-890S and TS-990S.** `info/kenwood/` holds their tables, but no entry: neither has `MD`
  (both report mode with `OM`), the TS-890S has no `IF`, and the TS-990S's `IF` carries no transmit
  flag, so this driver could neither read their mode nor see them keyed. Their meters also speak
  another `RM`: numbered 1 ALC, 2 SWR, 3 COMP, 4 drain, 5 supply, on 0–70, each answered only once
  `RMn1;` has enabled it (which the radio forgets at power-off, and which leaves the display, `MT`'s,
  alone); the TS-890S's `SM;` takes no receiver digit.
- **An Icom's supply voltage.** Icom's Vd scale is a two-segment curve for a 13.8 V radio, and the
  CI-V file describes the whole line — an IC-705 runs on USB, a battery or external DC and almost
  certainly does not share it. The battery-derating check above is unaffected: it compares the raw
  reading against a raw bench threshold.

The Yaesu driver also keeps a **bench capture** — a developer-mode switch that reads `RM` and reports
the raw 0-255 to the diagnostic line and the console, converting nothing. That is how a table gets
built in the first place, and it stays available on a radio that already has one, because measuring a
radio with a table is how a wrong table is found.

Kenwood's TX state is worth one more line: the line has **no readable transmit-status command** —
its `TX;` is the command that KEYS the radio, which this app never sends to ask anything, only to key
the operator's own PTT (§ PTT) — so the flag in `IF` is the only way to ask. It sits immediately before the mode (P8, then P9) on every documented
generation of the packet, so it is read against the mode offset the driver already learns rather
than against a second guess of its own, and says nothing at all until that offset is settled.

### The alert, and the two things TX state is allowed to stop

`swrAlertThreshold` is **1.8** — not where a rig folds back, but where the ANTENNA is telling you
something: a wet feedline, a wrong band, an ATU that never found a solution. The Radio panel's meter
strip lights it in the error weight, with a glyph and a named semantics label beside it, because
colour alone is not a message an operator who cannot use hue can read.

The strip's slots are reserved from `telemetryMeters` — the DRIVER's claim, not what has arrived —
so the first transmission fills them instead of creating them. A row that appeared mid-over would
shove the frequency up the pane at the moment the operator was watching it.

**A silent radio is not a transmitting one.** Nothing in any of these protocols announces an unkey,
so a rig unplugged or switched off mid-over leaves its last word — "transmitting" — standing for the
rest of the session. `radio1IsTransmitting` therefore reads `EquipmentState.stale` as well: a gate
that fails closed on an answer known to be out of date, with nothing on screen to say why, is worse
than one that reopens.

Knowing the radio is keyed is what lets the app refuse two things:

- **No antenna relay moves under RF.** Switching one is what destroys it, and a switch with no RF
  sensing of its own (the Sierra CX-1 has no PTT input) has only what the radio says. Refused, not
  queued: a selection made a moment ago is not worth honouring after the over ends.
- **Smart VFO Snap keeps its hands off a transmitting rig**, checked both when a burst is fed and
  again when the settle timer fires — the operator can key the radio during the delay, and that
  timer is the line that actually moves it.

Tuning commands are deliberately NOT blocked: rigs disagree about what they do with one mid-over,
and a refused tune is worse than a late one.

## Voice keying

The same eight keys, in a Phone mode: while the DRAFT contact's mode is Phone (`superModeForMode`
— SSB, FM, AM and the digital-voice modes), F1-F8 and the keyer control's buttons play the radio's own
voice memories, Escape stops one, and the **Phone Keyer** dialog names each memory and — on a radio
whose CAT can — records into it, beside memory 1's repeat and Enter Sends Messages, which apply as
they change. The draft's mode and not the radio's, the same reasoning as the messages being templates
against the draft: the message is for the contact being logged, and a rig left in USB while the
operator logs CW keys CW.

In a Digital mode (`superModeForMode` says neither CW nor Phone — FT8, RTTY, PSK) nothing keys:
F1-F8, ⌥1-⌥8 and ⌥K (keyboard mode) are left unclaimed, keyboard mode already on ends, Enter Sends Messages is off whatever its switch says (Enter
logs), and the keyer control's chip stays in the strip, reading
"Keyer" by the key icon, disabled, so the row keeps its shape. A tap, the keyboard and `KEYER` all leave it shut, and one open when the
draft's mode turns Digital closes.

**A memory keyed while one plays queues behind it** (`CatKeying.queueVoiceMemory`), as a CW
message queues behind itself on the key: F1 then F4 plays both, in order, and a memory queued never
repeats — it ends memory 1's repeat, as any other memory does. A radio's own memories each key and
unkey; the computer's voice keyer plays the queue under one key (§ The computer's voice keyer). The
keyer line shows what waits after the memory playing, faded and outside its bar, as a CW message's
queue is (`CatKeying.voiceQueue`), and a tap on one drops it alone. The
Phone Keyer dialog's Play and an extension's play still replace what is playing: those are someone
listening, not the operator working a contact.

**The messages are audio in the radio, so the app stores only a label.** `voiceMessageLabel1..8`
(Radio settings, like the CW ones) is the whole of it — nothing to render, nothing to sanitize, and
no `voiceMessage$n` beside it. A memory is keyed by NUMBER, and every surface offers exactly as many
as radio1's session says it has (`voiceMemoryCount`: 8 on an Icom, 5 on a Yaesu, 4 on a TS-590, 8
on a K4, 2 on a KX2/KX3, 8 of a FlexRadio's 12), which is why the labels are eight and a radio with fewer shows fewer.

**Unless the radio names them itself.** A FlexRadio's DVK holds a name and an exact length per slot,
which every SmartSDR client sees. A `RadioNamedVoiceMemories` session reports them
(`EquipmentSink.reportVoiceMemories`, into `EquipmentState.voiceMemories`), and while that radio is
radio1 — or is the radio a peer keys — they ARE the labels and lengths: the settings' copies are for
radios that keep neither, and one shown over the radio's own would name audio by a label no other
client of that radio sees. Renaming in the Phone Keyer dialog writes to the radio — only when the
label was changed, since the field may hold what showed before the radio said otherwise — and a play
is not measured, since the radio already said how long the memory runs; a memory with no length
reads "Empty" rather than "Unknown length". Disconnected, the settings answer
again.

**Radio1 plays, not the key in use** — a peer's radio1 included, whose memories play over the link
and whose labels and measured lengths come with them (§ Keying a peer's radio). `VoiceKeyerSession` (driver.dart) sits beside `CwKeyerSession`,
a capability for the same reasons — but `CatService.canPlayVoice` is radio1's session being one, and
connected, with no designation in between: the memories are the transceiver's, a WinKeyer has none,
and a second radio's are that radio's. A driver shared across a line (Kenwood CAT) creates sessions
that implement it for rigs that have no voice keyer at all, which is what a `voiceMemoryCount` of
zero is for — a QMX on the Kenwood driver is not a voice keyer, and the catalogue entry, not the
driver, says so (`voiceDialect`/`voiceMemories` overrides, the way `ifModeOffset` is pinned). The
TS-590SG and TS-480 pin zero too: their memories need an optional voice unit the app cannot detect.
The Icom and Yaesu drivers honour `voiceMemories` the same way (the IC-706, IC-7100, IC-7200, X6100
and G90 pin zero), and the generic entries prefill zero and ask under developer mode — see § CW keying on why
a generic asks. rigctld is the same, with `voiceMemories` absent meaning none: Hamlib's
`\send_voice_mem N` and `\stop_voice_mem`, plain and with no VFO argument even on a `--vfo` daemon
(the `+` form there waits for an argument it never gets), on the entries that pin a count — the
SOTAcat's two. Hamlib has no command that records.

**The radio says when it is done, or the ceiling does.** No protocol here reports a memory's
progress, and only some answer "still playing?", so a session reports `VoiceActivity` (memory,
playing or recording — `EquipmentSink.reportVoiceActivity`, `CatService.voiceActivity`) as it sends
the command and then asks its own question every second (voice_activity_tracker.dart): Yaesu's `PB0;`
answers the channel playing, the K4's `DA;` answers `DA0;` when idle, Icom and the KX line have no
such read so they are asked whether they are transmitting (`0x1C 0x00`, `TQ;`, and rigctld's `+t`) —
a voice memory transmits. Past the radio's own memory length — `VoiceKeyerSession.voiceMemoryCeiling`, pinned per
named entry from its manual (`voiceCeilingSeconds`: an Icom's 90, the FT-891's 20, the FTDX10's 90,
a KX2/KX3's 15) and `voiceActivityCeiling` (15 s) on a generic entry or a radio whose manual has not
been read for it — the session STOPS it on the radio through its own stop and clears what it showed,
since a recording never ends on its own and an activity the app no longer shows is one the operator
can no longer stop. A poll answering "not going" before any answered
"going" is the one thing the polls can say about a REFUSED play — the memory empty, the radio not in
a voice mode, which no protocol reports outright — so it is shown as doubtful (`VoiceActivity.doubtful`,
"Playing M3?") for a second and then stopped and cleared, rather than as a play that simply ended.
Doubt is not an end: the polls and the ceiling run on through it, a "going" on the next poll takes
the question mark away (a radio can need more than a second to key up), and the doubt's own expiry
sends the stop too — a stop to an idle radio costs nothing, and a memory on the air behind a cleared
strip would be one the operator cannot stop. A ceiling stop leaves a developer diagnostic on the
node, since a memory that keeps ending at fifteen seconds is an entry missing its length.
The keyer line paces a memory with a bar once it knows how long it runs, and an INDETERMINATE bar
until then: a bar pacing a duration the app guessed would be a guess dressed as a measurement.
It learns the duration by timing an ordinary play — the command out, the radio's own end signal in
(`voiceMessageDurationMs1..8`, milliseconds because a length rounded to the second finishes visibly
early or late). Every play measures, so a memory is measured the first time it is used and there is
nothing to press; three plays are not measurements, though — one the radio DOUBTED (a refused
memory, whose "length" would be the doubt linger), one the ceiling stopped (that timed the app's own
limit), and one the operator stopped (it never reached its end). Recording is timed by nobody: that
would measure how long a button was held.

Per dialect. The **Yaesu path has met hardware** (an FT-891 and an FTDX10) and cost this section
most of what it says; every other dialect is still from the manuals and hamlib:

- **Icom CI-V**: `0x28 0x00 nn` (01-08) transmits T1-T8, `0x28 0x00 0x00` stops. Documented on the
  IC-7300MK2 and IC-7610, reported working on the IC-7300 and IC-705 whose guides omit it. A play
  the radio refuses (not in a voice mode, the memory empty) ends at the first transmit-status poll,
  a second later, and NOT on the NAK: CI-V's ACK/NAK names no command and sends are not awaited, so
  a NAK in flight from a meter read would end a memory that is on the air. Nothing in CI-V records
  a memory: `canRecordVoice` is false, and the dialog says to use the front panel. Every named entry
  pins its `voiceMemories` (eight on the modern line, zero on the IC-706, the IC-7100, the IC-7200,
  the X6100 and the G90); an absent key is a generic entry's node and means none.
- **Yaesu** (FT-891, FT-710, FT-991A, FTDX10/101 — hamlib lists both commands valid on all of them):
  `PB0n;` plays, `PB00;` stops — but `PB` only starts the DVS, it does NOT key the transmitter, so
  a play is `TX1;` first (an unkeyed radio plays the memory into the monitor and nothing reaches
  the air). **Nothing is polled.** Both DVS reads lie on this radio: `PB0;` answers `PB00;` while a
  memory plays in transmit, and `LM0;` answers `LM00;` while the panel blinks REC — each read as a
  refused activity, each stopping a real one about two seconds in. All of this is hardware, against
  the manual, which documents a channel answer for both.

  What ends a play is the radio's OWN `TX0;`: it unkeys itself when the memory finishes, and
  Auto-Information pushes that unsolicited (`BY10;` … `TX0;` at the end of a capture). So the app
  keys, sends `PB0n;`, and waits — no reads at all — with the ceiling behind it, and every end
  unkeys whatever the app keyed, since a radio left transmitting with an open microphone is the one
  outcome worse than a message cut short. That `TX0;` is also what TIMES a memory
  (`voiceMessageDuration`, § below). Recording does not key: `LM0n;` records from the microphone off
  the air and `LM00;` stops it; its ceiling and the operator's stop are what end one, which is what
  ends a recording anyway. The frequency/mode/power poll stands down for any voice activity. Five memories, pinned on the named entries; absent means none.
- **Kenwood CAT**, by dialect, which a developer picks on the generic entries: `pb` — `PBn;`/`PB0;`,
  the TS-590 generation (the TS-890/990 speak a different `PB`, a message list to open first, and
  are not a dialect yet); `k4` — `PBn;` (an alias of `DAMPn;`) plays, `DA0;`
  stops anything (its reference's one stop for playback and recording alike), and recording is
  `DARM;` then, on stop, `DA0;` and `DAMSn;` to save it as message n; eight. The KX2
  and KX3 are `kx` — no message command at all, only switch emulation: `SWT11;` (MSG) then `SWT19;`
  or `SWT27;` (the 1 and 2 keys), `RX;` to stop, two memories. The K3 and K3S are `k3`: a tap of
  M1–M4 (`SWT21;`, `SWT31;`, `SWT35;`, `SWT39;`) plays that message and keys the radio, `RX;` stops
  it, `TQ;` follows it; four memories, in whichever of the radio's two banks is selected. Voice
  messages need the KDVR3 option, so the K3 entries ask `OM;` at connect and report no memories
  once it answers without its `D`; until then, the entry's four. Nothing in its CAT records, so the
  memory's dialog gives the KDVR3's front-panel procedure (`EquipmentModel.recordingHelp`), from
  the K3S Owner's Manual (rev. A1, p. 31): REC first, never PTT, which transmits instead.
- **FlexRadio** (SmartSDR+ only — its DVK is a licensed feature), from FlexRadio's own API reference,
  [TCPIP-dvk](https://github.com/flexradio/smartsdr-api-docs/wiki/TCPIP-dvk), with the status and
  licence lines captured from a FLEX-6600 on 4.2.20 and play, stop, record and rename verified on it.
  `dvk playback_start id=n` plays and keys the radio itself, `dvk rec_start id=n` records (without
  keying, ten seconds at most, the radio stopping and saving it there), and the stops are bare —
  `dvk playback_stop`, `dvk rec_stop` — since there is one keyer doing one thing. `dvk set_name
  id=n name="…"` names a slot: at most 61 characters, no `"` or `|`, runs of spaces collapsed, which
  is how the name is shown before the radio confirms it. `sub dvk all` answers the status and one
  `dvk added id=n name="…" duration=<ms>` per slot, and every state change after that — the radio
  ending a play or a recording by itself included — is pushed to every subscribed client, as is the
  bare `dvk id=n name="…" duration=<ms>` update after a rename or a recording. So nothing is polled:
  the status (`playback`, `recording`, `preview`, `idle`) confirms and ends an activity, and a play's
  ceiling — its slot's own length plus 3 s; a recording's is `voiceCeilingSeconds` — is only a
  backstop. A non-zero `R` reply to a start is the radio REFUSING it (an unparseable command, no
  such slot, no licence), which no status says, so it is doubtful at once — matched to the start it
  answers, not to whatever plays that memory now. A start stops whatever is going first: the
  reference warns that an operation started over another can leave the keyer inconsistent. A slot
  the radio says is EMPTY is refused here and never sent, because a play of one answers `0` and can
  leave the radio keyed. A refused rename re-reads the slots (`sub dvk all`), so the slot does not
  keep a name the radio never took. SmartSDR's default names (`Recording 3`) read as no name.

  An unlicensed radio answers every `dvk` command with `50004001`, and the status line's `enabled=`
  is always 1. `sub license all` answers at once with every feature, the keyer's among them
  (`license feature name=DIGITAL_VOICE_KEYER enabled=1 reason=PLUS`, captured). Either the licence
  line's `enabled=0` or a `50004001` reply makes the session hold NO memories — `voiceMemoryCount` 0
  and an empty `reportVoiceMemories`, which is what makes the surfaces read the new count — and so
  does the `status=disabled` or `enabled=0` the reference defines as unavailable. A radio without
  SmartSDR+ is then a radio without a voice keyer: its keys disabled, F1-F8 free, and no problem on
  its row. Until any of these has said, the memories are offered.
- The **placeholder radio** "plays" for four seconds and records until stopped, so the surfaces run
  on a web build.

## The computer's voice keyer

**The messages can be recordings on this computer instead** (computer_voice_keyer.dart, desktop
only). Where phone messages come from is **Phone Keying**
(`VoiceKeyingSource`, `voiceKeying` in the Radio settings group): None, the radio's own memories
(offered where the radio has some), audio on this computer (offered where this device can play
it), or audio and words on this computer (the same, under `EXP WORDS` — see § Voiced words),
picked on the Station panel's Phone Keying line and atop the Phone Keyer pane. The pick is
each radio's own (`voiceKeyingSourceFor`, read through `CatKeying.radio`): under SO2R Radio B has a
Phone Keying line of its own under its antenna and key, and set B's pane shows its pick — None on
one radio never silences the other — and None says so ("Phone keying is off") rather than blaming
the radio. The recordings are kept in
**sets** the way CW messages are. With the computer picked, the Phone Keyer pane's **Message Set**
picker, the last row above the messages, lists **Sound files on this computer** — the default set,
always there, neither renamed nor deleted, its name from the translations — then the operator's
sets (`voiceMessageSets`: an id, a name and eight labels each), and the pick (`voiceMessageSet`)
is one for the app, like CW's: a recording is the operator's voice and not a rig's, so swapping
radios keeps the CQ. A stored pick whose set is gone means the default set, never another of the
operator's. The sets are named and recorded with no radio connected at all. A set's recordings
are `<app data>/voice-messages/<set id>/<n>.wav` — under the id, so a rename moves nothing. A
duplicate, made in the set manager like a CW set's, copies the recordings with the labels. A
message's dialog has **Open File**, which opens the
folder its file is in — made first if needed, the file selected where the system can (`open -R`,
`explorer /select`; Linux's `xdg-open` only opens the folder) — rather than the file, which the
system would play. Nothing in the pane is reverted: a recording is
written as it ends, and deleting a set — which deletes its recordings — asks first. The recordings
go before the set does, so a delete that fails partway leaves the set listed to delete again, and
a copy or import that fails partway removes what it had written: nothing is left on disk under a
set the app does not list. The sound devices and the two delays stay on the radio's equipment node,
because they describe this shack's wiring — which sound card feeds which radio — and equipment is
device-local, never synced; they are edited in their own dialog, behind the button beside Phone
Keying's pick — each radio's own under SO2R, named for the radio and labelling its output "Send
audio for Radio B to", and the same device may be picked for both, since the radios take turns on
the air (§ Radio B, for SO2R).

**A `VoiceKeyer` like the radio's own.** `VoiceKeyerSession` is the radio's memories;
`ComputerVoiceKeyer` is the other implementation of the same interface, built by
`CatKeying.voiceKeyerFor` while the computer is that radio's pick, for the keying's own radio — radio1, or
Radio B for Radio B's keying — when its session is a `PttSession`, the only way it can key. Each keyer
on its own rig's node: its output device, its input and its delays. A radio this device only offers a
peer plays its own memories, since a keyer for it would take its sound device or DAX source and play
this desk's recordings into it. A radio whose session cannot key plays nothing while the computer is
picked: never its own memories in their place, and the pane says why. Recording keys nothing, so with
no radio1 to key — none picked, or one not connected over a session that can — a `ComputerVoiceKeyer`
with no `PttSession` records the messages (`CatKeying._recorder`, radio1's keying alone: the desk has
one microphone), from the system default input until a radio's entry picks one, and plays nothing. The radio's own keyer takes over as it connects, ending a recording running
there, which is kept. A keyer dropped mid-message — its radio going — ends a repeat of that message
rather than starting its wait. While the computer is picked the radio's own list of
memories (a FlexRadio's DVK names) is not read at all, or a label typed for a recording would rename
a slot on the radio. `CatKeying.syncComputerKeyers` builds and drops the keyers on the service's own
notifications (the source or a set picked, a session opened or closed), never inside a getter: dropping one stops its message, and a report of that from inside a
widget's build would rebuild others mid-build. Every surface reaches it the way it reaches a radio's
memories: F1-F8, the keyer control, the dialog, repeat, Enter Sends Messages, one transmitter at a
time, a peer's request. Eight memories, always; recording always works, from the picked input or
the system default; and a message's length is its file's, read before it has ever played, so
nothing is measured (a timed play would add the delays to it). The surfaces ask for every message's
length on every rebuild, so lengths are cached by path and modification time, and the disk is asked
again at most once a second: the app's own writes (a recording kept, a set copied or deleted) show
at once, and a file put in the folder by hand within that second. The sets, the set in use and the
source are decoded once per write of the Radio group, for the same reason.

**The radio's transmit audio is switched to the computer where CAT can do it.** Keyed plainly, a
radio set up for its microphone transmits the microphone, and the recording never goes out — a Flex
with `dax=0` sends its idle mic input through the speech processor, which comes out as hiss. So a
session that can switch implements `ComputerAudioPttSession`, and the keyer keys through it. A Flex
(flex_dax_switch.dart) sends `transmit set dax=1` before `xmit 1` and `transmit set dax=0` after `xmit 0`, unless its
status already said `dax=1`, which is left alone. The `dax=0` waits for the interlock to report the
radio back to receive: sent while it is still unkeying, it is answered with success and not
applied, which on a FLEX-6600 left DAX on, and the operator's mic dead, after every message. A
`dax=0` that the next status still answers with `dax=1` is sent again, up to three times, then
reported (`FlexDaxLeftOn`). A teardown while keyed sends it straight after its unkey, never before
(the mic would go out between them), and cannot wait, so there it may not take: the debt is kept
by the radio's address, and the next session to that radio sends it once the radio reports
receive with DAX still on. A message keyed while a `dax=0` is on its way sends its own `dax=1`
whatever the last status said: that `dax=1` is about to be undone, and a message keyed on it goes
out on the mic — M1 straight after a manual over. A plain key (['], a CAT client) while a
message's `dax=0` is still owed sends it before `xmit 1`, taking it over from the other slice's
session, since the restore's wait for receive would otherwise put the operator's over out on DAX
with the mic dead; sent while the radio is still unkeying that message it does not take, so it
goes again once the radio reports the key on the air, where a change of `dax` is applied. A plain
key with nothing owed leaves DAX alone: a digital-mode program keying through the CAT server
runs on the DAX the operator turned on. A TS-590SG keys with `TX1;` (DATA SEND,
the audio its data menu routes from ACC2 or USB) and unkeys with the same `RX;`; the entry pins it
(`dataSend`), because the Kenwood driver serves rigs whose `TX` takes no parameter. An Elecraft K4
over USB or its LAN CAT port has its voice modes' input set to LINE IN for the message (below).
Everything else keys plainly, and the pane asks the operator to set the radio's transmit audio
themselves.

**A Flex takes the recording over the network, with no sound device** (flex_dax_tx.dart). A
session that can carry the audio itself implements `NetworkTransmitAudioSession`, and its output is
offered first in the picker as **Send to radio over network** — and is what plays when no output is
picked. It is offered only where the session says this connection can carry it
(`sendsTransmitAudio`): a Flex whose UDP socket opened, an Icom over its network link on a model
whose transmit source is known, a K4 over its secure remote connection (below) — never a radio on a
serial port, where the recording would
play into nothing. The Flex session creates its own `dax_tx` stream (`stream create type=dax_tx`, owned by this
client, `tx=0`), claims it as the radio's DAX source with `stream set <id> tx=1` only as a message starts — the
stream is made as the radio connects, and claimed then it would take a digital-mode program's DAX
transmit audio on the same radio — and again for each message, since another client can claim it
back — and sends the recording on the UDP socket its
meters arrive on, to port 4991. The packet is what the radio's own DAX audio carries (class
`0x534C03E3`, 128 frames of 24 kHz stereo float32, big-endian, UTC seconds and a sample count) but
VITA type 1, IF data with a stream id: as type 3, the type the radio's own packets carry, a
FLEX-6600 transmits nothing. Packets are paced against a monotonic clock, four ahead; nothing goes
out before the radio grants the stream, and the message waits for the grant rather than losing its
start. The pacing, and the silence below, are the shared `PacedTransmitAudio`
(paced_transmit_audio.dart) the Icom output uses too. A radio keyed with nothing arriving on its
DAX transmits noise, so the output is fed silence
whenever the radio may be on the air: from just before the key (`SilenceFedOutput.startSilence`,
which the keyer calls, and which decodes the recording there, before the key — decoded as it
plays, the feed would stop for as long as that takes; a file that will not decode is refused
unkeyed), through the key-up delay, into the message on the same clock, and for a
second after it ends or stops, while the radio unkeys. The output goes with the session's
socket, and closing it removes the stream. It is also gone — the keyer told the radio is not taking
its audio, and the CAT recording why — when the radio refuses the stream or the claim, does not
answer `stream create` within two seconds, or a packet will not send. A GUI client's virtual sound device (AetherSDR's "TX")
is the other route, and on that FLEX-6600 no audio played into it reached the transmitter, with
DAX on or off.

**An Icom on its network link takes the recording on the link's audio stream** (icom_lan_audio.dart).
Not yet met on hardware: the packet and each model's menu item come from reading wfview's source for
the facts of the format (none of its code is copied; it is GPLv3), and nothing here has keyed a
radio. The stream request already asks for 16-bit linear PCM, mono, little-endian (codec `0x04`) at
48 kHz both ways, so that is what goes out: ten-millisecond packets of 480 frames, inside the 1364
bytes of audio a packet carries. A packet is a `0x18`-byte header — its length, type 0, the
session's outer sequence, the two session ids, marker `0x0080` at 16, then the audio's own counter
at 18 and its length at 22, those two big-endian — followed by the samples, sent tracked so the
radio can ask for one again. The audio channel is a UDP session of its own on the radio's audio port
(50003), with the same `pkt3`–`pkt6` handshake and keepalives as CI-V. Its socket is bound at every
connect, because the stream request names it, but the session is opened only when the voice keyer
first wants to play to the radio, and kept until it is lost or the connection closes: once open,
the radio streams its receive audio at it (about 96 KB/s, dropped unread), which an operator on
WiFi who never plays a message should not pay for. Its handshake steps wait a second each, not
the three of the connect's — the keyer keys as it asks, and the radio is on the air with nothing
to send meanwhile — and a radio that will not open it leaves CI-V alone, says why in the CAT
recording, and is asked again at the next message. Silence on it ends the audio, not the
connection, and the next message opens a new one; a disconnect mid-handshake still ends the
radio's half of it; the teardown ends it first, then serial, then control, as the capture's client
does. The radio's audio port is no field, so it is the factory 50003 only where the node's control
and serial ports are the factory ones too; on other ports the radio is not offered as the output,
rather than sent audio at a port that may be another radio's.

The radio transmits that audio only while **DATA OFF MOD** (the SSB/AM/FM source with DATA off) is
**LAN** — **WLAN** on the IC-705; otherwise its mic, most often. So the session switches it for each
message and puts it back after, as a Flex's `dax` is: it reads the setting as the output opens, sends
the LAN set ahead of the key (both ahead of the queue, so the key cannot go first), and after the
unkey sets the value it read and reads it back. CI-V's ACK and NAK name no command, so the set is
read back just after the key: anything but LAN — refused, or a menu item that is not this model's —
and the radio's mic is on the air under the recording, so the message stops with its output
(`IcomLanModRefused`, which the Phone Keyer pane reports), the unkey puts the source back, and the
radio is not offered again on that connection. A restore read back as not taken is sent again half
a second later, three times at most, and then reported (`IcomLanModLeftOn`): the operator's mic is
dead until they set it back. A radio already on LAN is the operator's choice and is left on it. The
unkey restores whenever a restore is owed, even with the output gone mid-message. A teardown while
keyed sends only its unkey: a radio keeps the last of two frames sent back to back, and a restore
that took the unkey's place would leave it transmitting. The restore is owed instead, by the radio's
address for the launch, as a Flex's DAX is, and the next session to that radio reads the setting as
it starts: still LAN, it is put back; moved since, the operator's choice stands. It switches only
while the recording goes over the network: played into a sound device on the same connection, LAN
would take the audio from nothing, so that key is a plain one. Each network variant pins its own
item and LAN value (`civLanMod`, the two bytes after `0x1A 0x05` and the value): IC-705 `0118` = 3,
IC-7300 MK2 `0084` = 5, IC-7610 `0091` = 5, IC-7760 `0129` = 9, IC-9700 `0115` = 5, IC-905
`0126` = 3, IC-7850/7851 `0063` = 9. The LAN MOD level, the setting before each, is left as the
radio has it.

**An Icom on USB switches DATA OFF MOD to USB** for a message played into its own codec
(icom_civ_computer_audio.dart), the same switch as LAN's: read, set ahead of the key, read back
after it, restored after the unkey and owed across a teardown. The keyer tells the session which
device each message plays into before it keys, and clears it after the unkey, so it never
decides the source for the operator's own key through a sound card. Only one whose name holds `USB
Audio CODEC`, the built-in codec's, switches, and only when it is the radio's own: the device picked
as its Receive or Transmit Audio, or, with neither picked, the only device of that name. Interfaces
on the radio's jacks built on the same chip (a SignaLink, some RigBlasters) call themselves the
same, and USB takes nothing from them, so a message played there keys plainly, with a diagnostic
saying so. Refused, the session unkeys at once rather than leave the mic on
the air for the message, the keyer stops it and says the radio would not switch, and later messages
on the connection key plainly; the refusal is reported as `icom:usb-mod-refused`, naming the item a
model's entry may pin wrong. Each USB entry with a codec pins its item and USB value
(`civUsbMod`), from the manuals and CI-V references, not yet met on hardware: IC-705 `0118` = 1,
IC-7300 `0066` = 3, IC-7610 `0091` = 3, IC-9700 `0115` = 3, and the IC-7300 MK2 `0084` = 3, inferred
from its LAN item's list. A fourth byte names the CI-V address the item is for, where a sibling
reached through the same entry numbers it differently (the IC-7300's, at `0x94`). A model with no
pin keys plainly, and the operator sets the source on the radio.

**An Elecraft K4 over USB or its LAN CAT port plays the recording from its own sound card**
(k4_setting_switch.dart). Not yet met on hardware; the commands are from Elecraft's K4 Programmer's
Reference. In the voice modes the K4 transmits what `MI` picks — the front or rear mic, LINE IN, or
a mic with LINE IN — so the session sets `MI2;` (LINE IN alone) ahead of the key and puts the
operator's input back after the unkey: read first when it is not yet known, as the Icom's source
is, read back just after the key — anything but 2 is the mic on the air, so the session unkeys,
the keyer stops the message and says the radio would not switch its audio, and later keys on the
connection are plain ones (`K4SettingRefused`) — and after the restore, sent again half a second
later up to three times and then reported (`K4SettingLeftOn`). An input already on LINE IN is the
operator's choice and left on it. A reply names the setting but not the question, so each is
matched to the oldest read unanswered: a message keyed before the last one's restore is read back
takes that late reply as no answer of its own, and reads still unanswered after two quiet seconds
are given up on — a restore among them is sent again — so one lost reply cannot shift every later
answer onto the wrong question. Where LINE IN comes from (`LI`, the
K4's USB sound card or its LINE IN jack) is the shack's wiring, already set for the data modes,
which always transmit LINE IN, so it is left alone. A teardown while keyed sends the restore behind
its unkey — the K4 takes ASCII commands in order, so it cannot take the unkey's place — but nothing
reads it back, so it is owed by the radio's address or serial port for the launch, and the next
session reads `MI` as it starts: still 2, it is put back; moved since, the operator's choice stands.

The same `MI` is the input the Audio dialog names and picks (k4_mic_input.dart, audio.md § 11.3
item 8), MI0…MI4 as FRONT, REAR, LINE IN (the K4's MIC INP names), FRONT + LINE IN, REAR + LINE IN. Its
reads go through the switch, whose reply matching holds only while it asked every question. While
a message has MI at LINE IN, the input shown is the one owed back, and a pick is not sent but becomes
what is put back after the unkey; a pick also forgets a restore an earlier session owed. A pick
is shown at once but not taken as what the radio holds until it is read back — a message keyed
before then still sets LINE IN and checks it — and one read back as something else, or never read
back, says so in the radio's diagnostics. Read as
the session starts and after each pick, so a change made on the radio's own menu shows at the next
connection. Over the secure remote connection, where no switch keeps MI, it is read and set
directly. A FlexRadio's input is read from `mic list` at connect and the transmit status's
`mic_selection`, and set with `mic input <name>` (RadioRoom, 4.3.16: MIC, BAL, LINE, ACC, PC), each
shown by that name; PC, SmartSDR's own microphone, is offered only while it is the one in use.
A refused pick goes back to what the radio last stated or took, never to a pick still in flight.

**A K4 over its secure remote connection takes the recording on that connection** (k4_remote_audio.dart,
k4-remote.md § Transmit audio). Not yet met on hardware: the packet layout is from QK4's source
(GPL-3.0, read for the facts of the format; none of its code is copied). The recording goes as
remote audio packets of 720 frames (60 ms, the K4's default streaming latency), raw 16-bit at
12 kHz with the mono copied to both channels, paced one packet ahead of the one playing — four
would leave the radio a quarter of a second to play after the end is reported, past the unkey
delay. Raw needs the connection's encoding (`EM`) at EM1, so `EM1;` goes ahead of the key and the
connection's own EM after the unkey, read and read back and retried as `MI` is; an EM read back as
anything else stops the message with its output, and the radio is not offered again on that
connection. Every audio packet keys the K4, so this output feeds no silence: nothing goes out
during the key-up delay, and nothing after the message, which ends before the keyer's `RX;`. Each
receiver's entry has its own keyer and its own output, so one opening never cuts the other's
message short; one transmitter carries them, so a receiver keying stops the other's message still
playing. A packet the connection will not take stops the message as a lost link does.

**A play keys, waits, plays, waits, unkeys.** The radio is keyed over CAT, the audio starts after
the **key-up delay** (250 ms unless changed: a radio, and an amplifier behind it, switch to
transmit before the first syllable can go out), and the radio is unkeyed after the **unkey delay**
past the end (150 ms: the end is reported when miniaudio has handed the device the last of the
file, and the device's own buffer is still sounding — which is why the device is never closed at
the end of a file). **A message queued behind it plays under the same key**
(`ComputerVoiceKeyer.following`): the unkey delay is the space between the two, the next has no
key-up delay, and the radio unkeys after the last — with PTT dropped between them, the other SO2R
radio could take the air in the gap. A queued message the keyer cannot play, or that throws as it
starts, unkeys at once, and one still being made holds the key no longer than
`computerVoicePlayMargin`, then keys again for itself, with its lead, once made — its refusal, if
it is refused, still shown; each is its own play to
the bar (`VoiceActivity.take`), the same memory twice included. Any stop — Escape, a disconnect,
picking another set — stops the audio and unkeys; a recording keeps to the set it started in. `'` stops it too and then keys for the operator's own voice,
as it does over a radio's memory (§ PTT): the radio drops and comes back in one press. A radio that said
it was transmitting and then says it is not has dropped the key itself (its time-out timer) and the
message stops with it, the rule `CatPtt` follows (§ PTT). A play whose end never comes is stopped at
its own length plus the delays plus two seconds. A play that fails once keyed — the device fails
as the audio starts, goes away, or the radio stops taking its audio — unkeys and ends doubtful, as
a refusal does, and a doubtful end stops a repeat: played again it would fail again, keying the
radio for its key-up delay each time. While it holds the key, the radio reads as on the
air (`computerKeyed`), the same as for the app's PTT key, for a radio that cannot report TX.

**The radio's sound device is held open.** Opening a device costs ~10 ms on macOS (more the first
time, and unmeasured elsewhere), which inside a message would come out of the key-up delay. So
`halo_audio`'s `AudioOutput` opens the device and keeps it running, silent between files; a play
is a file open and a decoder swap. The keyer opens it as it is built, closes it after **five
minutes** with nothing played (`computerVoiceIdleRelease`), and opens it again before keying the
next message. A device that goes away under it — unplugged — stops a message going into it and is
looked for again on the next play. It counts as gone only if it is not running again a
second after it stopped: a device the system moves (a PulseAudio stream suspended and
resumed, a default moved to a new default) stops and starts, and a message keeps playing
into it. The device list is read once and again only when a stored
device is not on it or will not open.

**Nothing is keyed until the audio has somewhere to go.** The output device is matched before the
radio is keyed — by id, then by name when the id changed, never by a name two devices share — and a
message with no recording, no device picked, or its device unplugged is refused the way a radio
refuses a memory: shown doubtful for a second, the radio never keyed, and the reason on the Phone
Keyer dialog. A file that is there and will not decode (an .m4a renamed to .wav) is said to be one —
"Can't play this file" on its row, and its own reason — rather than "Not recorded", which would send
the operator to record over it; a new set copies it like any other. A file that breaks off partway
through playing (`AudioPlayback.failed`, a read error rather than the end of the file — the C
decoders end only on `MA_AT_END`, so a decode, a normalize and a DAX message fail rather than come
out cut short) unkeys and ends doubtful with the same reason. **The system default is never a stand-in for the output**: it is the laptop's speakers
far more often than the radio, and a CQ played into them while the radio transmits silence is worse
than no CQ.

**A recording does not replace a message until it is done.** It records off the air (nothing is
keyed) into `<n>.wav.recording`, 16-bit mono 48 kHz, and is moved over the message only when it
stops with a readable file of at least 300 ms whose loudest sample rose above about -60 dBFS — a
Record pressed and stopped by mistake, or a muted input or a refused microphone permission (which
macOS answers with silence, not an error), replaces nothing, and the silent one says so. So does a
recording that failed, and each says why: one cut short — a write to the file failed, or the device
is no longer running at Stop, having gone away mid-recording, which `AudioRecording.stop` throws
for, since what was heard before it would pass the level check — or one written and not readable
back. Running at Stop rather than any stop on the way: a default input the system moves to a new
default is stopped and started again, recording on, and is no failure; and a
recording that could not be renamed over the message (on Windows, a file held open by Listen, which
Record therefore ends first) is a file failure, not the sound device's. None leaves its
`.recording` behind. A kept
recording is **trimmed and normalized** first (`halo_audio_normalize`). A recording runs from
Record to Stop, and the room before and after the voice, raised with it, is quiet through the
computer's speakers and hiss on the air once a radio's speech processor lifts it. So it is cut to
the sound in it: 10 ms stretches whose RMS is 12 dB above its noise floor (the quietest tenth of
them), or within 20 dB of its loudest stretch when that is the lower bar — a recording with little
room in it keeps its soft speech — joined across gaps of up to 150 ms, and counted only where that
spans 40 ms. The join keeps a soft word that dips under the line between its parts; the 40 ms drops
the click of Record or Stop, which a mouse beside the mic puts at an end of every recording, and
which would otherwise hold in all the room between it and the voice. The last 100 ms is dropped
before anything is measured, because Stop is pressed there and its click can run past 40 ms. 100 ms
is kept before the sound and 200 ms after, faded in and out. The line is set from the room, not the voice's peak: a
laptop mic's room comes within 30 dB of the voice, and a line set from the peak kept 0.6 s of room
before it. Then it is rewritten with the loudest sample of what is kept at
-1 dBFS — a click trimmed away setting the gain would leave the voice as quiet as before — raised by at most +20 dB and never lowered. A laptop mic at its default gain records a voice
peaking around -15 dBFS, which sounds fine through speakers turned up and barely moves a radio's
transmit audio, which nothing turns up; the cap keeps a faint recording from going out as room
noise. A recording that will not normalize — or whose normalized copy will not take its place — is
kept as recorded, its partial copy removed, and the failure reported, since every recording would otherwise go out untrimmed without anyone hearing of
it. Every sound-system failure the keyer deals with — a device that would not list or open, a play,
a recording or a Listen that failed — is reported with the reason the sound system gave, wrapped in
`VoiceAudioFailure` so `ErrorPolicy` uploads it without the generic notice: the dialog has already
said what happened in words the operator can act on (error-reporting.md, `voice-audio-failure`).
The wrapper keeps the reason and drops the path a file or process error carries, which names the
operator's OS account, and each reason goes up once a session: a device another program holds
fails the same way on every key pressed.
Sound files put in a set's folder by
hand play as they are. It stops by itself at a minute. **Listen** in a message's dialog plays it
on the computer's default output, unkeyed, so the operator hears what they recorded without putting
it on the air.

**Elsewhere, the radio must take its transmit audio from the sound device.** Where the session
cannot switch it (above), a CAT key does not say where the audio comes from: an Icom whose entry
pins no USB item, in SSB, transmits its microphone unless DATA OFF MOD includes USB, and a Yaesu
needs its SSB mod source on REAR/USB — from the manuals, not yet met on hardware. The pane says so;
per-brand notes and further switching sessions follow hardware time.

**halo_audio** (`packages/halo_audio`) is miniaudio compiled into the plugin through a flat C shim,
arranged like halo_quickjs ([js-engine.md](js-engine.md) § 7): statically linked into the macOS app,
a plugin library on Windows and Linux, a host build for `flutter test`, and nothing on the web or
mobile (`HaloAudio.isSupported`). On Apple it links CoreAudio rather than dlopening it, which
notarization refuses. A device is named by its miniaudio id written as hex, stable across reboots on
CoreAudio and WASAPI, not on every Linux backend — which is why the name is stored beside it.
Recording needs the macOS `device.audio-input` entitlement and a microphone usage string; playing
needs nothing.

## Voiced words

**A phone message played from the computer can be a template, said from the operator's own
recordings of each letter, digit and phrase** (voice_words.dart, voiced_words.dart; under the
private `words` experiment, `EXP WORDS`). It is how a phone message says the
other station's call and the report — what no recording made in advance can hold. A message's
template is kept in its set beside its label (`VoiceMessageSet.templates`), and a message with one
is said from it; empty, the message is its recording, as before. **Words are their own Phone Keying
pick**, "Audio and words from this computer" (`VoiceKeyingSource.words`, `CatKeying.saysWords`),
offered only with the experiment: under "Audio from this computer" a template is kept and never said,
its field and the Word Recordings row do not show, and the message plays its recording — the
operator picked their recordings, and hears them. Picked without the experiment, words read as audio
alone, so the recordings keep playing when it goes off. Only the computer's voice keyer
says one — on either radio, from the one word set, Radio B's keying saying it through radio1's
maker: a radio's own memories and a peer's radio play what they hold.

**Each word is three takes.** The operator reads it three times run together, the way it is said in
a call ("Kilo kilo kilo"), and the recording is kept as an opening, a middle and a closing take
(`WordTake`). A word sounds different where it falls — the closing one drops, and is what makes a
call end like a call rather than like a list — and words read one at a time, with a pause after
each, sound like a list however they are trimmed: a trial against real recordings found that only
words read run together joined into something that sounded said. The three takes keep one gain, so
the closing take keeps the drop it was said with, brought to a common loudness across words
(`wordTakes`). **A phrase of several words is recorded once** (`VoiceWord.once`): it carries its own
rise and fall, and that one recording is its take wherever it falls.

**A word keeps up to five of each take** (`voiceWordReadings`), a reading's three takes kept and
deleted each on its own — a bad closing take goes without the good opening one said with it — and a
message draws **each take from any reading that has it, on its own** (`VoicedWords._anyReading`): a
word said twice in a message, or a message said twice, does not sound the same twice, as one reading
of every word makes a CQ on repeat sound like a recording. A word is recorded while it has every
take — a message can say it wherever it falls — and records another reading while every take has
room. The
takes of one reading keep its gain; across readings each is brought to the common loudness, so
mixed takes sit at one level.

**Splitting a recording into takes.** A line read run together is cut at the pair of dips that
splits it most evenly, deeper dips breaking near-ties (`splitReading`): the three takes are one
word, about one length, and a pause's length alone takes the stop inside a word — the "sk" of
Whiskey — for the gap between two. Run together, two takes meet at their cut with no quiet between
them, so each keeps to its side of it: the lead-in and tail a take is given for its soft ends would
otherwise carry the next word's first consonant, or the last one's vowel. The pane records one word at a time; `splitReading` also cuts a
reading of several words, one line each with a breath between, and the lines are its longest gaps, as many as there are words less one: a breath between
lines can be shorter than the stop in "eight, eight, eight", so no fixed pause length tells them
apart, and lines no further apart than the pauses inside them are refused rather than guessed. A once
phrase's line is kept whole, its own pauses inside it. Read with a pause after every word, the runs
are one per take, and go to the words in order. Different words read run together — a call, for
Record All — are cut by `splitSaid` at the dips that best fit each word's expected length, deeper
dips breaking near-ties: the operator's own middle takes of the word where there are any, else a
guess (`voiceWordLengthGuess`, 300 ms and 80 per syllable — most words run 350-550 ms whatever
their syllables, so a count alone overstates "November" against "Golf"). Against calls joined from
real takes, own lengths put five cuts in six within 60 ms; the guess, before any take is recorded,
about the same with the words apart and fewer run hard together — so what was just read stays in
view to listen to and redo. The words share one gain, from those inside the call
(`saidTakes`), so its last keeps the drop it was said with. A recording
that does not split says why (`VoiceWordSplitProblem`) and changes nothing.

**Whose words.** A word set is an operator's: the open operation's operator, else its station call
(`operatorCallFor`), else the profile's — a club station's operators each say messages in their own
voice. A set holds A-Z as the ITU phonetics, 0-9, "stroke", the phrases every set has
(`fixedPhraseWords`: "/P", "/M", "QSL", "QSL?", "QRZ", "TU", "QRP" — spelled while not recorded,
since they are there whether or not the operator says them), plus phrases the operator adds
("CQ POTA", "de") — refused by name while not recorded — each with an id that names its files, so editing the text keeps the
recording. The takes are `<voice messages>/words/<CALL>/<key>-{i,m,f}.wav` (a once phrase's one
recording `<key>.wav`), a later reading's `<key>~<n>-{i,m,f}.wav`, each take in the first place free of it, the call with anything
but letters and digits made `_`; the phrases are in the Radio group by call (`voicePhrases`). The
**Word Recordings** pane, from the first row of the Phone Keyer pane's messages while the radio says
words — they are what its messages are made of — lists the words, one row each: the word, its
takes as pills in a strip that scrolls, in the order recorded (by when each file was written: a
place a deleted take left is filled again, so the places alone do not say), and a record button
(an icon alone, until a take has five). A pill is drawn as where its take falls in a part — a ray
ending (opening), a segment (middle), a ray starting (closing) — a tap plays that take alone, and
its X deletes it alone, once confirmed, since a take recorded well is not got back. Below the list, the **Try saying** field says its text in the operator's words, lighting each
take on its pill as it is said and bringing its row into view — which reading a message drew each
take from is otherwise heard and never seen — and keeps its text across the pane's openings.

**Delete All**, beside the operator's call, deletes every take of the set once confirmed; its
phrases stay, to be recorded again. **Record All**, under it, collects takes faster than a word at a time: the
operator reads calls as on the air ("AB1C", in a large type, "alpha bravo one charlie" under it),
each cut into its words, every word kept as the take it is where it falls, in the first place free
of it. The places to fill (`voicePromptSlots`) are every letter and digit opening a call, inside one
and closing it, "stroke" inside a call and a slashed suffix closing one, the only places they are
said. A message needs no more of those words (`VoiceWord.saidIn`), so a set Record All filled says
every suffix; a word the planner places where it has no take — "/P" read alone, placed as an
opening — is said from one it has. Phrases are recorded on their own rows: "TU" or "QRP" read after
a call sounds like neither.
Each prompt (`nextVoicePrompt`) is one call, at times with a suffix ("/P", "/4"), built around
places the set still lacks — a missing opening letter first, a closing one last — with no character
twice ("JJ5L" is no fun to say), and drawn from the better few of a handful rather than the best,
so the calls vary for a few readings more; each is scored by what the planner makes of it, so it is
cut as a message would say it. A progress bar counts the
set being collected: the first until every place has a take (about 38 calls), then the second, on to five. When a reading ends cut cleanly its words play back
apart (`listenToTakes`, 300 ms between), each pill lit as it plays, so a bad cut is heard rather
than found later in a message; Space takes the reading and shows the next call, Backspace deletes
its takes and records the same call again. Space also starts and stops a recording, bound on the
dialog itself so a focused button never takes the key, and a session runs from the keyboard.

**Saying a message.** The template is rendered by the core `templates` hook against the operation
and the draft, as a CW message is, at play time — so a repeat says the call as it is now — through a
renderer the operation view attaches (`VoicedWords.attach`), which is also what says whose words to
use. `{{ phone.msgN }}` is message N's own recording, played as recorded: it is replaced with a
private-use mark before rendering (`markVoicedMessages`), which the renderer passes through as text,
so the extension knows nothing of phone messages. A message N that is itself said with words is
its template instead, one level deep — what it says, not a recording it may not have — so a message
naming itself, or two naming each other, end at a mark. The text is then planned (`planVoicedText`):
phrases first, longest first, on whole words — a phrase written with its punctuation ("QRZ?") is a
recording of its own and matches only as written, one without matches whatever punctuation surrounds
it where none matches as written; each word left is a part of its own — one with a
letter and a digit is a call, said as its prefix through the digit, then its suffix, with
"stroke" before what follows a slash, spelled — except a call's last slash part, which is a
slashed phrase where the set has one ("/P" said as the operator says it, "portable"); anything else
is spelled. No phrase is matched inside a word: KI2TU is a call, never "KI2" and "TU". A part starts
on an opening take and ends on a closing one; a part of one word takes the opening take first in
the message, the closing take last, and the middle one between. Each take's decay is cut where it
falls 20 dB under its own peak, with a 30 ms fade (`cutWordTail`) — shallower and the cut takes real
endings, the "t" of Eight and the "x" of Six — and the takes are laid down at the word set's spacing
(`VoicedPacing`, set in the Word Recordings pane, stored by call as `voicePacing`; letters −100 to 100 ms,
words 0 to 200): by default overlapping
40 ms within a group and 150 ms between parts — longer, and a call sounds read from a list — with a
call's prefix and suffix 80 ms further apart than its letters, and "stroke" or a slashed phrase 120 ms. Each word is
said at the set's speed (0.5 to 1.5 times, `changeTempo`), stretched at its own pitch by WSOLA —
resampled, the voice would rise with the speed. The pauses and the speed are folded under Advanced
Settings in the Word Recordings pane, below the list and the Try saying field. A part is marked
where it starts (`startsPart`), not told by its gap, which the operator may set either way round. The result is written as one file and played like any
recording.

**Made before anything is keyed.** `ComputerVoiceKeyer.prepare` makes the message as it is asked for,
showing it going out meanwhile, and keys only once it is made. A template that does not render, a
word not recorded or a character no word spells (named, every one), a `{{ phone.msgN }}` with no
recording, or no operation open to render against, is refused the way a missing recording is —
doubtful, unkeyed, the reason on the Phone Keyer pane — and on the status bar, since a key that keys
nothing must not look like one that worked. A stop, or another message, while one is being made drops
it when it is ready. The made files take turns among four names, so the one being written is never
one a stopping play still holds open on Windows. The message editor shows what a template says for
the draft as it is, and which of its words are not recorded yet.

**Shown as it is said.** The plan records where each piece is written in the rendered text
(`VoicedPlan.spans`), and the join where each starts in the audio. The made message carries both as a
`VoiceScript`, and its activity carries the script and the message's length from the key, the lead
included: nothing measured either before the play. A network output's `heardAfter` — how long after a
packet goes the operator hears it in the monitor, 200 ms for a Flex's DAX, by ear — moves both later,
so the words and the bar keep pace with what is heard rather than with what is sent. The keyer line shows the words in place of the
label, the ones said set apart as a CW message's sent characters are, through the letter or phrase
being said, and paces its bar by that length. A message with no label is labelled by its template
everywhere a label shows, the label editor excepted. A peer gets the length, not the words.

## PTT

**Control PTT with Keyboard** (Radio settings, just before Smart VFO Snap): No (the default), Toggle or Hold. In a Phone mode — the DRAFT's, as for the voice
memories — Toggle keys radio1 over CAT on `'` and unkeys it on `'` again; Hold keys it while `'` is
down and unkeys it as the key comes up. `'` is the PTT key unless rebound (`radio.ptt`); a PTT Key row
under the setting names it, and opens its key editor. Stored as
`pttKeyMode`, not as a string under the older `pttKey` — an older build reads that as a bool and would
throw on a synced string; a store holding only `pttKey: true` reads as Toggle, which is what it did.
Escape unkeys either one too, alongside every message it stops. A held key also drops when the app
stops being in front (`AppLifecycleListener`): with the window's focus gone the key-up never arrives,
and the transmitter would stay on until the timeout. A press in Hold over a key someone else holds —
a CAT server client's — neither takes it nor drops it, and its release drops nothing. Not with ⌘, Ctrl or
⌥ held. The key is matched by the CHARACTER it typed (`event.character`), not by its name: US
Shift+`'` types `"` and a German or Swiss layout types `'` with Shift, and the platforms disagree
about which key name either one reports. The view tracks the draft whenever PTT is possible, not only
for the keyers — on a radio with no voice memories and a station with no CW messages, the draft's
mode would otherwise never be known — and before it has heard one it reads the radio's mode, which is
what a fresh draft takes: turning the setting on mid-operation publishes no new draft to hear.

**Keying PTT ends this operator's own keying first** — a CQ repeat, an Enter Sends Messages sequence, a
memory or a CW message going out — the way Escape does. The operator's voice replaces whatever was
queued: a repeat left armed would play its CQ over them when its wait ran out, and a memory left
playing ends with the radio's own unkey under their key (the FT-891's `TX0;`).

**One handler for the station** (`PttKeyboard`, cat_ptt.dart), registered with the keyboard once and
kept for the service's life, however many surfaces can key. While a key is held, `'` or Escape drops
it from anywhere — another field, a dialog, Settings, an operation that has since closed — because
the transmitter is on and the key that put it there has to take it off. Only KEYING asks the surfaces:
each operation view registers a `PttKeyTarget` that names the radio `'` keys from it, or null, and
only the view in front ever names one. Two views each handling the key themselves would disagree
about whether it is held — the one behind would unkey and the one in front key again on the same
press. The auto-repeats and the release of a press that went to PTT go nowhere, or holding `'` down to
talk would type a run of apostrophes into the field.

**Where the keyboard is decides whether `'` keys** (`fieldTakesKey`, key_bindings.dart — the rule
every shortcut on a typing key follows, [keyboard-shortcuts.md](keyboard-shortcuts.md)). In the
main fields — the call, the reports and every exchange field, a name or a state included — `'` is PTT:
that is where the operator works a contact. The one exception is the call field while it reads a
command that takes free text, as NOTE does, which keeps the character; it is asked of the field's own
formatters, so the call field answers for the mode it is in. In the secondary controls the formatters
decide outright: a field that lets the character through keeps it (a note), one that would filter it
out (the frequency) lets it key the radio — asked without the length limit, since a field that is full
right now still takes `'` as text. Any other text field keeps it whatever it filters — outside the
logging fields `'` never keys while the operator types — and with no field focused it is PTT.

`PttSession` (driver.dart) is a capability like the keyers, on every protocol with a documented PTT
set: CI-V `0x1C 0x00 01/00`, Yaesu `TX1;`/`TX0;` and the FT-8x7's binary `0x08`/`0x88`, Kenwood and
Elecraft `TX;`/`RX;`, FlexRadio `xmit 1/0`, flrig `rig.set_ptt`, rigctld `T 1/0`, the Guohetec
radios, and Ten-Tec `*TK`/`*TU`. HRD, Commander and N3FJP document none and are not keyed. (HaLo's own
CAT server, § CAT server, does answer PTT in those protocols; that is the other direction.) A session that keyed unkeys in its
teardown, ahead of anything queued: no protocol here has a dead-man's switch, and only the driver can
put the unkey ahead of its own queue. A driver marks itself keyed BEFORE a key goes out and clears the
mark only AFTER an unkey has: either command throwing leaves the teardown an unkey to send. PTT on a serial line (RTS/DTR, § RTS and DTR) is not offered;
neither is a peer's radio.

**The key belongs to the radio it keyed** (`CatPtt`), not to the Main VFO role. Its TX reports and its
release go to that radio's session whatever Main VFO points at since: moving the role, or adding a
radio that takes it, leaves the key where it is, and `'`, Escape and the timeout still reach it. A
session that closes is forgotten (`forget`): its own teardown unkeys the radio, and the next `'` keys
the new session rather than spending a press on an unkey for a closed connection.

**One transmitter at a time, whoever asks** (`CatService.yieldTransmitter`). Before anything transmits
on a radio — a PTT key, a CW message, a voice memory, this operator's or a peer's request on a radio
this station offers — every other radio of the station goes quiet: its CW queue stops and its voice
memory stops (`CatKeying.quietOthers`). The app's PTT key drops before a CW message or a voice memory
on ANY radio, the one it is on included: the message takes the transmitter over. What it stops is
stopped the way every other stop is — a memory cut short is not timed, and only the chain of what was
stopped is cancelled: left armed, a stopped CQ would come back after its wait and take the transmitter
back, and the chain whose own send is quieting the others is not what went quiet. A CW message's radio
is the one whose keyer sends it — the key in use itself when that is a radio's own keyer, radio1 when
it is a keyer of its own. A keyer that is no radio (a Winkeyer) is left alone: it keys for radio1, and
a message about to go to it queues behind what it is sending. This is the interlock two-radio
operation builds on — the operator starts a message on one radio while the other is still on the
air, and the one they reached for is the one that transmits.

**The app's key follows the radio.** What the app holds is its own key; whether the radio TRANSMITS is
the radio's report. A radio that said it was transmitting and then says it is not has dropped the key
itself — its own time-out timer, a mic switch — and the app's key goes with it, so the next `'` keys
again rather than unkeying a key nobody holds. The unkey is sent anyway: a CAT key is latched, and a
report that was transient or misread would otherwise leave the radio keyed with no timeout left. Before the radio has confirmed, a "not transmitting" is
the poll that was already on the wire and is ignored. Nothing else is read into silence: a slow TX
watch (a shared serial line, a busy flrig), a radio that cannot report, and one that refused the key
all look the same, and a fixed wait before calling a key refused would unkey a working radio whose
watch is slower than the wait. The **one-minute** timeout (`pttTimeout`) bounds them all: a key
forgotten under a mic cable is a minute of dead carrier, not an hour. One protocol cannot promise the
teardown unkey: flrig drops a request that arrives while it is answering another, and its TX watch
keeps a `get_ptt` in flight most of the time, so a disconnect mid-answer can lose the unkey; the
radio's own time-out timer is what is left. flrig and rigctld also answer a refused PTT set with a fault
the drivers do not surface, so a refused unkey reads as done until the radio's TX watch says otherwise.

**On the air means either** (`radio1IsTransmitting`): radio1 says it is transmitting, or the app holds
its key — which a radio that cannot report TX never confirms. The radio's own word goes stale with its
silence; the app's key does not: RF in the CAT cable silences a radio exactly while it transmits, and a
key read as "off" then would reopen the antenna lock under the carrier. The key has its own minute. A
radio that refused the key (TX inhibit) likewise reads as on the air until `'`, Escape or the timeout
— the cost of reading nothing into silence. The antenna lock and Smart VFO Snap read it (§ The alert,
and the two things TX state is allowed to stop), so neither acts on a transmitter the app just keyed.
The indicators read it too, and ALSO light for a key the app holds on any other radio — one left behind
when Main VFO moved is still the operator's to drop: the Radio chip's glyph becomes a red dot.

## Keying a peer's radio

A remote radio picked as Main VFO (§ A paired device's panel, over the peer link) is keyed as well
as tuned (HALO-585): F1-F8, the keyer control, `WPM`, Escape and both message dialogs work against it
exactly as against a rig on this desk, because every one of them reads nothing but `CatService` —
`canKeyCw`, `sendCw`, `cwProgress`, `canPlayVoice`, `playVoiceMemory` — and that is where the one
decision about which side keys is made (`app/lib/services/cat/cat_keying.dart`, with the far side's
state in `peer_keying.dart`).

**The far station keys with its own key in use.** A request names a RADIO; what that station puts
the message through is its business, so a shack whose keying goes through a WinKeyer can be keyed
from the phone at the picnic table. That also means a device offering a radio advertises keying only
when it keys with something of its OWN (`CatKeying.keysCwLocally`): a station whose radio1 is itself
a third device's rig offers its radios as unkeyable, and a request is never relayed onward — two
hops would put a transmitter on the air for an operator who picked neither end of them.

**A station offers keying only while an operation is on screen on it** (`CatService.operationOnScreen`:
the front operation, and its view the current route — or, with none open, Chasing on screen, which
stops a message as an operation's view does). Its view is what stops a message — Escape, the keyer
line — and elsewhere on Home, or in Settings over the operation, nothing there could stop one a peer
started. Each request asks again rather than trusting the offer, which goes out only as the
station changes.

**Voice is the radio's, not the station's.** The memories are audio inside the transceiver, so a
request plays the memory of the radio it names — the per-node path, the voice counterpart of
`tuneNode`. The COUNT, the labels and the measured lengths all come from the owner: a label written
here would name somebody else's recording and a length measured here would pace a bar against audio
this station has never played, so while a peer radio is picked the Phone Keyer dialog shows that
device's names and will not edit them (`CatService.voiceMessagesAreLocal`).

**A peer's key is a default, not a designation.** The key in use is stored per radio in use
(§ The picks belong to the radio), and a peer's keying is no node of this station to name — so
`peerKeyIsInUse` answers "nothing was chosen for this radio, and the peer says it keys". An explicit
None still means None, and a local key chosen for that radio still wins; the CW Keying picker
lists the peer as `Key on ‹device›` so the choice can be undone. This is also why an ANSWER is
stored even when it matches the default it replaces (`setDesignated`): "nothing chosen" and "chose
None" resolve alike today and decide differently tomorrow.

**Progress is relayed, never re-estimated.** `keyStatus` carries the owner's own pacing arithmetic,
its `CwSendProgress.id` included, plus a WinKeyer's real `sentCount` — the far queue is what is
actually waiting on those numbers, and a second estimate here would drift against it. A status is
the WHOLE state every time and an empty one is the state that matters: it is how a message ending
crosses, which is also what starts a repeat's wait on the controller. The repeat chain stays with
the operator who armed it (`armKeyerRepeat` supplies the send), and breaks on their own Escape or entered call.

**A stop is a stop, whoever asked.** A peer's `stopCw` or `stopVoice` ends the local repeat chain too:
the transmitter is shared, and a stop that left an unattended CQ re-keying it five seconds later is
worse than a message cut short. A peer's PLAY arms nothing and ends nothing — the chain belongs to
the operator who armed it, on their own device.

**Trust is the same trust a tune has** (`catSet`, and the security note at the head of
`peer_protocol.dart`): a trusted, established session, and a radio the addressee is currently
offering. Keying puts RF on the air rather than moving a dial, which is a difference of consequence
and not of permission — the same reason that protocol must never ride a transport admitting anything
but the operator's own paired devices. A peer that walks away withdraws what it could key while the
PICK stands, so the strip goes quiet instead of showing a message over a device that is gone — and
takes with it any repeat chain it was going to end, since the report that would end one can no
longer arrive. A withdrawn radio's status goes with its offer for the same reason: kept, it would be
re-adopted when that rig reconnects, as a phantom message over a quiet transmitter.

## Smart VFO Snap

Behind the private `snap` experiment (`EXP SNAP`): with it off the setting is not offered, and one
stored on does nothing (`SettingsService.smartVfoSnap`). The snap retunes the radio as the operator,
so it starts a hold of the VFO the app shows (§ The VFO the app shows), and a knob turned again
within that hold is not shown until the hold runs out — one of the things to settle before it comes
out.

Off by default, and it is the only thing in the app that moves the operator's radio without being
asked to — so almost all of its design is about when to keep its hands off. The rules are
`app/lib/services/cat/vfo_snap.dart`; when to ask them is `_noteSnapReading` in
`app/lib/services/cat/cat_vfo_snap.dart`.

The shape: the knob's own moves are watched, and once the VFO has held still for the settle delay
the app decides whether the operator was *arriving somewhere* or *tuning a signal*. Arriving
somewhere gets rounded to a grid; tuning a signal is left exactly where it is.

**Distance decides the grid. Speed only ever disqualifies.** In order, against the four numbers the
operator can set (defaults in brackets):

1. moved ≥ **long move** [2 kHz] → round to a whole kHz, *and stop here* — speed is not consulted;
2. moved < **smallest move** [0.2 kHz] → leave it alone;
3. average speed < **slowest move** [0.5 kHz/s] → leave it alone;
4. otherwise ≥ half a long move → 250 Hz, else → 100 Hz.

Each rule is answering a specific way of being wrong:

- **The long-move rule is checked FIRST, before the speed floor**, because a sweep across the band
  usually *ends* slowly — easing in over the last turn of the knob is how anyone lands on a signal,
  and averaging that over the burst drags the speed under any useful floor. A long haul is a search
  for a clear slot however it finished.
- **The smallest-move rule holds whatever the speed was.** A 120 Hz correction made quickly measures
  at 6 kHz/s, and rounding it moves the rig off the voice the operator was zero-beating — the single
  worst thing this feature can do.
- **The speed floor** is what separates a nudge that *arrives* from a deliberate creep that is
  someone placing the VFO exactly.
- **An unmeasurable speed is not a slow one.** A burst of a single reading — which is every burst on
  a polled radio — yields no speed at all, and the floor is skipped rather than applied against a
  zero. Treating it as slow would turn the feature off on that hardware entirely.
- **The speed is measured strictly between the burst's own readings.** Nothing says *when* the VFO
  left the resting frequency, only that it had by the first reading of the burst — so that first
  step's distance is deliberately not counted. Charging it to an interval that begins after it
  divides a longer journey by a shorter time, and on a polled radio (whose poller sits at 3 s until
  it sees a change, then drops to 200 ms) the overestimate is big enough to carry a deliberate creep
  over the floor.

The **settle delay** [300 ms] is the one that decides whether this feels immediate or laggy, and it
costs something at both ends: too short chops a slow move into pieces that each measure as a fine
adjustment, too long leaves the frequency jumping after the operator has moved on to the callsign
field. It is read per reading, so changing it takes effect on the next turn of the knob rather than
at the next reconnect.

**On a polling session the driver's own cadence is added to it.** The setting means "how long a
settled VFO should sit before the app acts", and on a radio that has to be asked, that is not how
long the app must wait: between polls no readings arrive whether the dial is still or spinning, so
the first poll period is silence carrying no information. `EquipmentSession.expectedUpdateInterval`
is what each driver contributes. Null — FlexRadio, and CI-V once transceive proves itself — is a
different claim from a short interval: it says every quiet millisecond is evidence, so nothing is
added.

**A backstop is not a cadence, and telling them apart is the whole difficulty.** Three of these
drivers poll *and* expect to be pushed to, precisely because the radio-side setting that does the
pushing (Yaesu `AI1;`, Icom transceive) cannot be read back:

| driver | reports | contributes |
|---|---|---|
| flrig, rigctld, HRD, Commander | poll only — these servers push nothing at all | `AdaptivePoller.interval` |
| N3FJP | pushes every change (API 0.8 on); the `READBMF` poll is the backstop | `AdaptivePoller.interval` |
| FT-891 | `AI1;` pushes, poll is the backstop | `AdaptivePoller.interval` |
| FT-817/857/897 | poll only — this protocol has no auto-information at all | `AdaptivePoller.interval` |
| Icom CI-V | transceive pushes, the 5 s poll is the backstop | 5 s **until an unsolicited frame arrives**, null after |
| FlexRadio | streams; nothing backs them up — re-subscribing breaks a slice's audio | null |

Measured on a bench IC-705 over both WiFi and serial, updates arrive far faster than the 5 s poll —
transceive is on, and reading `_pollInterval` as the cadence would charge the snap five seconds on
the hardware it works best on. So CI-V decides from what it sees: command `0x00` is the radio
announcing on its own, `0x03` is an answer to our read, and only the former proves anything. The
claim is one-way — transceive is a menu setting, not something that lapses between frames.

Two details worth not rediscovering:

- **The interval is read when the timer is ARMED, from the cadence in force during the movement.**
  `AdaptivePoller` is at its fast interval then, having just seen a change (both poll drivers call
  `noteChange()` *before* handing the reading up), and eases off the moment the dial stops — so
  re-reading it when the timer fires would chase the back-off and settle later and later. The 3 s
  slow interval can therefore never be added: a radio quiet enough to reach it has no burst open.
- **FlexRadio never re-subscribes.** Re-subscribing to a slice, `all` or one by number, breaks
  that slice's receive audio for a moment, in the radio's own headphones too (heard on a FLEX-6600
  on 4.2.20; the other subscriptions are silent). Each subscription is sent once per session. The
  radio sends the client that changed a slice no status for a tune, filter or antenna change, so
  each reads as done on its `R|0|` acknowledgement; a mode change it does echo, ahead of the
  acknowledgement, and the echo is what it took (an unknown mode name is accepted as DIGU). A
  refusal re-reads nothing: a refused tune or filter comes with a push of where the slice stayed,
  a refused antenna leaves the one already read, and a refused tune re-reports the frequency the
  slice last read in case no push came. The radio never clamps a filter — it takes the edges as
  sent or refuses them. The 25 s `ping` proves the link is alive. A subscription dying over a
  healthy socket, never seen on hardware, would show frozen values until the next connect; the one
  exception is a radio that has described no slice at all once the connect settles, which is asked
  `sub slice all` once more. A tune, filter or antenna change an extension sends raw is never read
  back, for the same reason.

What this actually buys, in practice, is **200 ms** — `kPollFast` — on the drivers that are really
polling while the dial moves. Small against a 300 ms delay, and worth having only because the
alternative is settling inside a silence that proves nothing.

All four are `select` fields over preset values rather than free-entry numbers: trying one is a
single tap, and no half-typed value is ever committed and acted on. They sit in the
`current-radio-extended` bucket, behind the tune dialog's "show more settings", and are **developer
mode only** — they exist to find the defaults, not to be shipped as choices.

They are *emitted* only in developer mode rather than merely flagged `devMode: true`. The flag hides
an element inside `FormRenderer`, but `showSettingsForTarget` decides whether to offer "show more
settings" from whether the bucket is empty — so flagging alone would leave every other operator a
disclosure that expands to nothing. The flag is set as well, for the dev-mode accent colour and for
Settings.

What it refuses, and why each one is not an edge case:

- **Anything but phone**, checked on *every* reading rather than once when the movement starts. CW
  and data operators tune to exact frequencies; a rig switched to CW mid-sweep must abandon the
  movement, not settle it under the mode it started in.
- **A snap that would reach a band edge.** Rounding to nearest moves the VFO at most half a grid
  step, and half a step is enough: 7299.7 rounds to 7300.0. The check is *strictly* inside the
  band's limits, because `bandForFrequency` answers with the band at either limit, and a carrier on
  the edge puts its sideband outside.
- **Anything the operator stated exactly** — a typed frequency, a band pick, a tapped spot. Those
  arrive as `VfoOrigin.user` and both cancel a pending snap and become the new resting point. An
  on-screen dial is not exact: its moves arrive as `VfoOrigin.dial` and are fed to the snapper as
  readings, so a knob turned in an extension's panel settles like the radio's own.
- **A radio that isn't `radio1`.** One snapper, not one per node: the setting is about the VFO the
  app is driving, which is also why it is a plain app setting rather than per-equipment config.

The settled value is written back as `VfoOrigin.user`, deliberately: the snap is a decision about
where the operator meant to be, so it takes the same path a typed frequency does and the existing
`_onVfoChanged` retunes the rig. Tagging it `radio` would leave the app showing a frequency the rig
is not on. `settle()` takes its own answer as the new resting point, so the radio's confirmation of
the snap reads as no movement rather than as the start of another one.

**A polled radio reports a whole knob turn as one jump.** The FT-891 and the CI-V drivers report
every few seconds, so distance decides alone (see the unmeasurable-speed rule above). Telling a
still-turning knob from a settled one is what the added poll period above buys.

**A restated frequency is not movement.** Every polled driver calls `report` on each poll whether or
not the value changed, and `AdaptivePoller`'s fast cadence is 200 ms — shorter than any settle delay
on offer. So `VfoSnapper.report` answers false for a reading that repeats the last one: the burst
survives, but the caller does not re-arm its quiet period. Re-arming there would push the settle out
for as long as the poller stayed fast — seconds, on a 300 ms setting.

The settings live under `target: 'current-radio'` (settings_registry.dart), reached from the tune
icon beside the Station panel's transceiver picker.

## Antenna switches

The first equipment in this layer that is not a radio, and what it cost is
one interface split.

`EquipmentSession` used to require `setFrequency`/`setMode`/`setPower`. The
type-only categories (antenna, CW key) dodged that by throwing out of
`createSession`, which works only for equipment that never connects. A switch
connects, so it would have had to no-op three tuning methods — leaving "this
radio ignores setFrequency" and "this is not a radio" the same shape. The
base now carries only what is about a *connection*, `TransceiverSession` adds
the three tuning methods, and `AntennaSwitchSession` adds `selectAntenna`.
`CatService` narrows with `is` at the three sites that tune, all of which
already acted on the designated radio alone.

The same rewrite fixed a guard that had quietly become wrong:
`_EquipmentTile` asked `category != kCategoryTransceiver` to decide whether to
draw a plug. That was the same question as "has nothing to connect to" only
while every other category was inert. It asks the **transport** now
(`NoneTransport`), or the first non-radio driver that connects would have had
no way to connect.

**A switch's state is live, and reported as one picture.** `reportSwitchState`
takes the antenna ports and the device ports **together** rather than as two
calls, because a port names its antenna by key and means nothing without the
list to resolve it against — reported separately, every reconnect would put a
frame on screen where each port pointed at an antenna that had not arrived,
and the panel would draw an empty selection over a switch that was answering
perfectly well. Neither list is ever persisted, for the reason § Persistence
gives: a remembered routing is a claim about relays nobody has asked in a
while.

**Which side the radios are on is the operator's to say.** An Antenna Genius
reports `ports=2 antennas=8` because that is how the box is *built*; the same
hardware run backwards is a 2x8, and nothing on the wire can tell. So the
counts come from the device and the wiring is a config field
(`switchLayout`) — the one thing the switch cannot know about itself.

The two options are named by what is on each side — "8 Antennas, 2 Radios" —
rather than as a default and a deviation from it. The operator is looking at
their own coax, and only one of the two counts matches what they plugged in
where; "as sold" asks them to know how the product is marketed instead. The
counts come from the driver's catalogue defaults, which are the 8x2's, and the
Station panel relabels them from what a connected switch actually reported —
an 8x1 has one device port and would otherwise be offered a count it can see
is wrong, on the one field whose whole job is matching the box in front of
it.

**The silence watchdog was fed by `VfoReading`s alone.** So a switch — which
has no VFO and never reports one — was marked `stale` ("Not Responding") 30
seconds after every connect, over a perfectly healthy socket. That was
invisible while this layer held only radios, and it is the shape of bug the
whole category was always going to find: anything the manager derives from a
*reading* silently excludes equipment that does not make readings. Any report
from the equipment now re-arms it (`_noteAlive`), and `staleAfter` joined
`reconnectDelay`/`idleRetryFirst` as injectable, for the reason those give.

That fixed the false positive but not the real silence: a switch that pushes
only on change says nothing at all while nobody touches it. So
`AntennaGeniusSession` re-issues `sub port all` every 10 s — a backstop, not a
cadence, deliberately under the 30 s window with room for one to go missing.
It is the same command bring-up uses, verified idempotent on hardware
(re-subscribing answers with the full port list and accumulates nothing), so
the exchange that proves the link is alive also repairs a push that was never
delivered. `expectedUpdateInterval` stays null regardless: it describes how a
change reaches us, and a change still arrives the moment it happens.

FlexRadio has the same shape of silence — a slice status is pushed only when
something changes — so an idle Flex would read as Not Responding. It cannot
re-subscribe the way the Antenna Genius does, since that breaks a slice's
audio, so `FlexRadioSession` sends `ping` every 25 s
(`flexRadioPingInterval`) and reports every `R` acknowledgement through
`EquipmentSink.reportAlive` — a word that carries no reading, admitted because
on this radio status and acknowledgements share one socket, so the
acknowledgement vouches for the path the readings take. That is the condition
for calling it at all, and it is a driver's call rather than the manager
counting bytes because a CI-V or RS-485 bus echoes our own polls: a byte
counter would keep a dead serial radio green (the `stale` doc on
`EquipmentState` and the sink method carry the contract). The watchdog's
window is `catStaleAfter`, public so both drivers' tests derive from it.

**A radio the operator picks is connected.** Picking one as the Main VFO or Radio B, or picking
the one already there again, connects it as Connect would, lifting an earlier Disconnect of it: the
pick says the operator wants it now, and the idle retry leaves a deliberate Disconnect alone.

**A designated radio that stays silent is reconnected.** The stale mark only
reports a silence; a link that stays open while the radio answers nothing never
closes, so nothing else fires. The Icom network session is the known case: its
keepalives keep flowing after the radio stops answering CI-V. So radio1 and
radio2, once they have kept answering for a whole `silentDropAfter` (60 s,
twice the stale window), are dropped after that long without a word. The stale
mark arms the drop, so the row reads "not responding" for half a minute first.
They go through the same path as a connection that closed on its own: a
teardown that releases the radio's login, the cooldown-limited burst, then the
idle retry.

What a reconnect cannot fix, it must not loop on. A radio silent since its
connect is misconfigured (a wrong CI-V address, the wrong port), and one that
answers once and then stops (a Yaesu with CAT RTS on) does the same after
every reconnect, so neither is ever armed: a successful connect resets the
idle retry's backoff, and the drop would come back every minute for good. A
radio that works for a while after each connect and then goes silent (an
IC-7300 with its CI-V speed on Auto) is armed, so it gets three drops in a row,
each ending a session shorter than ten windows, and the fourth silence is left
as "not responding". A Connect by hand starts the count again. A keyer device
is never covered, since it reports nothing while idle.

Transmitting holds the drop off, because RF in the CAT cable silences a radio
exactly while it transmits. A radio the app is keying is not judged until the
key drops, and the release gives every pending drop a whole window again: the
radio's next poll may be seconds after the unkey. A radio whose last word was
that it went on the air (its own mic, a footswitch, VOX) is held off for five
windows, not forever, since a radio switched off mid-over says the same. A
radio un-designated while its silence runs is left alone, since nothing would
reconnect it. And the burst is skipped when anything else touched the node
during the teardown, so a Connect the operator pressed then is not cancelled
part-way by a second login.

**The routing lives in the equipment's editor, not on its row.** The equipment
list is what the station is made OF; a control surface there would make the
switch the one row in it that does something. So the editor grows a **Current
State** section for a connected switch — one picker per device port — and the
row stays the same shape as every other node's. It sits ABOVE the **Wiring**
section that holds the layout and the antenna links: an operator opening this
dialog mid-operation wants to know what the switch is doing, where how it is
wired is answered once and rarely revisited. The layout field is the driver's
own, lifted out of the connection block and re-emitted under Wiring so it sits
with the links it belongs with.

Those pickers are the only fields in that form that act as they are touched
rather than on save: routing a port is a command, and an operator who then
cancels the pane has still moved the relay. Their keys are stripped before the
values are stored (`switchPortRoutingFormKey`), because persisting where a
port is pointing is exactly the stale claim § Persistence forbids. Two known
limits: the pickers do not follow the switch while the pane is open —
FormRenderer reads an initial value once — and a port that is transmitting is
rendered disabled, which required teaching `select` to honour `disabled` at
all. It did not: the renderer's own note said a select carrying the attribute
renders fully editable, "worse than the attribute not existing". Offering the
control, taking the tap and having the driver refuse it would put the form out
of step with the hardware, with the refusal landing on a panel the operator
cannot see behind the pane.

**The switch names the radio on each port, and the app does not act on it.**
A port line carries the driving radio's own nickname, its band and its
frequency (`nickname=RadioRoom band=5 freq=14.074000`), so Current State says
what each port is *doing* rather than only what it is connected to.

That is most of the question a transceiver's own antenna ports exist to
answer, arriving for free — and it is deliberately not joined to an
`EquipmentNode`. The operator's name for a radio and the name the radio gave
itself are different strings, and matching them would silently mis-attribute a
QSO the first time they disagreed. `SwitchPort.radioName` is what the switch
said, nothing more.

Two things the wire does not spell out and the code depends on: a port names
the radio it is CONFIGURED to follow whether or not that radio is on a band
(the bench 8x2 named the same Flex on both ports while reporting `band=0` for
one), so this is "which radio feeds this port", not "which radio is using it";
and `freq=0.000000` is "nothing to say" rather than a frequency, the same
one-field-two-meanings convention as `rxant=0` and `band=0`. The frequency is
MHz on the wire and kHz past the driver's boundary, per § Units — the
conversion app-polo shipped wrong.

The line also carries `source=` naming what drives the port (`AUTO` and `FLEX`
observed). It is not parsed: `auto` already carries the behaviour and
`radioName` the identity, so a third field would be surface with no reader.

**A problem stands until the thing that caused it goes away.** Reporting null
on every successful reply looks equivalent to that and is not, once a resync
exists: the 10 s `sub port all`'s own acknowledgement is a successful reply, so
a "that port is transmitting" warning — or a refusal for a verb the firmware
does not have — was wiped within ten seconds while the condition still held.
The session therefore tracks what its standing problem is ABOUT, and only the
matching event clears it: a command succeeding retires a refusal and says
nothing about a keyed port, which only that port unkeying can clear. No unit
test could see the original bug, because none of them let the resync timer
fire.

**Antenna ports are named by number AND name** — "Antenna on port 1 - Hex".
The number is what is printed beside the socket on the back of the box; the
name is what an operator with three antennas actually knows them by. Neither
alone matches a row to a piece of coax.

**The operator's antennas are linked to the switch's ports, not renamed by it.**
A switch calls its port whatever somebody typed into the switch's own web page,
possibly years ago; the app already has antenna nodes with the operator's own
names and band coverage. The link field is emitted by the station panel
(`station_panel_annotations.dart`), not by the driver, for exactly the reason
the antenna `bands` field beside it is: a driver is pure catalogue data with no
access to the station's inventory. When the switch is disconnected the editor
falls back to `EquipmentDriver.antennaPortCount` — the case that matters, since
setting a switch up is something an operator does before ever connecting it.

**Wiring is a line per antenna port: the operator's name for it, then the
antenna on it.** The name box is labelled with the port as the switch names
it, and the name typed there (`portName_<key>`, beside the link's
`antennaNode_<key>`) is what the port is called wherever it is shown — the
Current State pickers, the status beside Connect — ahead of the linked
antenna's name, which is ahead of the switch's own. An operator naming a
port has said what they call it; the antenna linked to it is a guess at
that, and the switch's name a guess made by someone else, maybe years ago.

**The link is a wiring edge, not a setting of the switch.** The editor's
`antennaNode_<key>` and `portFeeds_<key>` fields are form keys only: on save,
`CatService` takes them out of the node's config and into the station's
`wiring` list (§ The antenna graph), and opens the editor from the edges. What
feeds a port is an antenna or another switch's radio port, and each radio port
says which radio jack it goes to, so a chain of switches is wired from the
switches' own rows. A radio's entry has an Antenna Ports section of the same
shape, for an antenna plugged straight into the radio.

### 4O3A Antenna Genius

Verified against an 8x2 on firmware 4.1.16. 4O3A does not publish the
protocol, so `antenna_genius_codec.dart` and its test fixtures ARE the
specification — every constant in either is something the switch actually
said, and the verb set was enumerated by probing.

It is the SmartSDR API's envelope, which is no coincidence: `C<seq>|verb sub`
out, `R<seq>|code|payload` back, `S0|payload` unsolicited, `\n`-terminated.
So the framing is shared — `line_framer.dart`, extracted from the FlexRadio
driver, per this document's own rule that duplicated frame parsing duplicates
parsing bugs.

Three findings that a reading of the wire would not have given, and that the
code depends on:

- **`port set N rxant=X` succeeds while the port is in AUTO, and does not
  clear it.** `auto` is not settable over this API at all (`port set 1 auto=1`
  is refused). So the app cannot take a switch out of band-following, and a
  selection the operator makes stands only until the next band change — which
  is why the port rows say `following band data` rather than hiding it. A port
  that silently reverted would read as the app having failed to send.
- **`txant` follows `rxant` on the switch's own side.** One write moves both,
  except on a port its owner configured receive-only — where moving tx is not
  ours to do anyway.
- **A non-zero response code is not a connection error.** The switch is
  answering, and reconnecting cannot make it accept a verb it does not have,
  so it goes through `reportProblem` — the line § Drivers never touch app
  state draws.

Two traps in the payloads, both of which read as working code:

- **`rxant=0` is "no antenna", not antenna zero**, and `band=0` is the band
  table's own `None` entry. The switch uses one field for both meanings, so a
  literal read routes the panel at a port that does not exist.
- **An all-zero band mask marks an unwired port.** An 8x2 with three antennas
  set up still reports all eight, distinguishable only this way; without the
  check the operator picks their antenna from a list padded with five entries
  called `Antenna_4` upwards.

`selectAntenna` **refuses a port that is transmitting** rather than queueing
it. Switching a relay under RF is what destroys one, the switch does not
refuse it for us — it accepted every `port set` it was given on the bench —
and a selection made during someone else's transmission is stale by the time
the port unkeys.

**Nothing is published until bring-up finishes.** The switch answers `antenna
list` with one line per antenna port and sends each in its own TCP segment, so
publishing per line — or per chunk, which is barely better — rebuilds the
Station panel seven to ten times on every connect, each rebuild showing one
more antenna than the last. That was measured against the hardware, not
inferred; the unit tests fed whole chunks and saw none of it. The `sub port
all` reply is answered last and is an exact boundary, which is why it is used
rather than a settle timer. It releases the picture whether the subscription
was accepted or REFUSED — a switch that will not subscribe still answered the
inventory, and a blank panel on an otherwise fine connection is worse than a
partial one.

**It announces itself**, on UDP broadcast 9007 — the same port number its TCP
API listens on, and the same non-relationship a Flex's 4992 has: a different
protocol on a different socket. Unlike the Flex there is no VITA-49 wrapper,
just a CRLF-terminated ASCII line:

    AG ip=10.0.0.67 port=9007 v=4.1.16 serial=00-00-00 name=Antenna_Genius
       ports=2 antennas=8 mode=master uptime=6143110

Keyed by serial, per § Discovery's rule about a re-announcing device. The
announcement carries `ip=` and the address is taken from it rather than from
the datagram's sender: the switch is stating where to connect, which is
something the packet's envelope does not know. A datagram that does not open
with `AG ` is ignored — 9007 is a port number, not a protocol.

### The antenna graph

The station's wiring, read live (station-model.md § 7; `antenna_graph.dart`,
`cat_antennas.dart`). Edges are `{port, fedBy}` records in the station blob's
`wiring` list: `port` is a switch input, `<switch>/switch:<key>/in:<port>`,
and `fedBy` an antenna node or another switch's output. A radio's own jacks are
a switch too, `<radio>/switch:ant`, with `tx` and `rx` as its outputs, so a
receive-only jack reaches the receiver and never the transmitter. A radio that
names no jacks has one, `ANT`; wiring made against it moves to the first jack
the radio names once it connects, or it would describe a jack the radio does
not have. The jacks a radio names are kept in the blob's `radioJacks`, by its
device entry, so its editor offers them while it is disconnected. Switch settings older than the graph load as edges, and the keys
leave the switch's config, so a build older than the graph reading the blob
loses the switches' antenna links. Removing equipment removes its edges.

The switches the wiring runs through from each set's radio are in use with it
(`antennaSwitchesInUse`): listed under Current Configuration, beside the radio,
and among the nodes the app keeps connected. Picking the radio, or saving wiring
that brings a switch into use, connects it then, as picking the radio connects
the radio; a switch the operator disconnected by hand stays disconnected, and
one that did not answer is the reconnect loop's. A switch wired to no set's
radio is left alone: connecting every switch in the station would be traffic
nobody asked for. One the sets stop using (another radio picked, wiring
changed) is disconnected, as the app letting go rather than the operator
switching it off, so it comes back with the radio that uses it, unless another
switch in use shares its Everyware server's connection or the app keeps it
connected for something else. A switch the operator connected by hand while
no set used it is theirs, and stays connected.

A switch's editor holds what feeds each of its inputs and which radio jack
each of its radio ports goes to. A radio port that feeds another switch is
that switch's edge, edited there and left alone by a save of this one: the
radio-port picker offers radio jacks only, and a value it cannot show would
otherwise save as "nothing". A stored value no list offers any more (a port
the switch stopped reporting, a jack renamed) is offered too, named by its
device and port, so the field never shows a blank where wiring is. Before a
switch reports its radio ports they are its driver's (`devicePorts`): a
CX-1's common port is `C`, as its session will report it, not `1`. An antenna added from a wiring row ("New
Antenna…") is wired, never picked, unlike one from the Add dialog: picked,
routing would throw the switch onto an antenna the operator was only
describing.

**A pick that is connected elsewhere is a move, asked about first.** One cable
goes to one place, so picking an antenna, a switch's or an amplifier's radio
port, or a radio's jack that is on something else already asks, naming both
(`edgesTakenBy`, `station_panel_wiring.dart`). Move takes it off the other end
in the same save; Cancel puts the picker back. What the field itself held is
replaced without asking, since the picker showed it. An antenna stored on two
ports, by a splitter set up before this, stays on both until one of them is
edited: a save moves only what changed or was picked, though it writes every
field. A pick is told to the save (`updateNode`'s `picked`), since picking what a
port already has moves it off the other one and leaves the form as it was. A
device added from inside another's editor can take that editor's wiring too, a
pick there not saved yet included, so the fields it took are emptied there, or
the next save would take them back. Arrow keys on these pickers open the menu
rather than step through it, so an antenna that asks is not in the way of the
ones past it.

**An amplifier is read through, never set.** An amplifier with antenna ports of
its own (an SPE Expert) is in the wiring as `<amp>/switch:amp`: its antenna
ports are inputs, fed by antennas or a switch's radio port, and its radio
inputs are outputs, wired to a radio's jack, edited in its own editor as a
switch's are. Its report says which input is selected and the antenna port it
transmits on, and a receive antenna apart where it has one; the walk reads the
selected input through them, the receive side through the receive antenna, so a
radio on one jack still receives apart behind it. Nothing presses its keys
(§ Amplifiers, "Keys, not settings"): it picks its antenna by its own band
memory. A route through a port it is not on is refused at once, and the pick
stays on what is connected, rather than waited on. One that says nothing (off,
or not connected) is taken as on the way: the switches beyond it are still
routed, and the antenna read is the set's pick, as for any silent switch. It is
no setting a route holds either, so its receive antenna never conflicts with the
transmit route through the same input. An amplifier that starts
reporting, or moves (a band change), is where the set is, and the pick follows
it. Walked through, never one of the switches the app sets, but listed
under Current Configuration and connected with the radio as they are
(`amplifiersInUse`). Its editor offers
the antenna ports of the model it reports, four on a 1.3K-FA and six on a
2K-FA by the programmer's guide, and six on a 1.5K-FA or before it reports,
since the guide gives no count for it; two inputs on each.

**A rotator turns antennas.** A rotator's editor lists the antennas it turns,
under Wiring, kept in the station blob's `rotations` (antenna to rotator) and
taken out of the rotator's config on save, as the Wiring fields are. One mast
turns once: an antenna listed on a second rotator leaves the first, asked about
first as a wiring move is. The same
pair is edited from the antenna's end too: a dipole's or a beam's editor has a
Rotator field under Wiring (the types that point somewhere; a vertical's has
none), which writes the same `rotations` entry. A set's
rotator is the one turning the antenna the set transmits on (`rotatorInUse`),
or where none does, the one turning the antenna it receives on apart, so a
rotatable receive loop is aimed while listening; it changes when the antennas
do, a hand move on a switch included, and is None on antennas no rotator
turns. It is what `set:A/rotator` names, and a scene rotator panel that names
no rotator turns the operator's set's. The rotators on a set's transmit and
receive antennas are listed under Current Configuration beside the switches
and kept connected while in use (`antennaEquipmentInUse`); a set with no local
radio has none, as it has no switches in use. One the app connected for
coming into use is let go when the set's antennas leave it; one the operator
had connected already, to turn a mast ahead of switching to it, stays
connected. A station that lists no antenna on any rotator has as its set's
rotator the position's `rotator` pick, where one is stored, and a panel naming
none turns its first rotator. Removing an antenna or a rotator removes its
entries, and so does loading one that names equipment that did not load; a
rotator retyped into something else turns nothing.

**One resolver.** `antennaInUse` walks the wiring from the radio's transmit
output through each switch as it says it is now; where the wiring says nothing
of that radio, or a switch on the way says nothing, it is the set's pick. The
antenna a contact credits and the Station panel's antenna row both ask it, and
the row offers only what the wiring reaches (`antennasReachable`) once the
wiring describes the radio, and then no None: a switch always has its radio
port on some antenna.

**A pick is routed.** Picking an antenna, picking it again, a radio becoming a
set's, or wiring saved sets the switches and the radio's jack on the path with
the fewest changes. A
switch that cannot be set (a radio that names no jacks) may lie on the path
only where it is already right. Under RF nothing moves: the route is held and
sent as soon as no set's radio transmits, as `selectAntenna`'s own refusal
requires. Nothing reports that a radio's TX state is over when the app's own
PTT or keyer lets go of a radio that says nothing of it, so a held route is
also sent from the service's own change notifications. Contention between sets
for one antenna is the switch's to settle: an Antenna Genius refuses a port
the other radio is on, and the app routes nothing around it.

**A receive antenna of its own.** On a radio that picks its receive antenna
apart from its transmit one (`RadioAntennas.separate`, a Flex), a set has a
second pick, `rxAntenna` (station-model.md § 5.4): an antenna routed through
the radio's receive output, its RX_A or another jack. The set's antenna row
then reads RX Antenna, then TX Antenna; elsewhere it is one Antenna field. Each
antenna in those lists shows its route, the radio's jack then each switch's
port by the short label the operator gave it ("ANT1 → Port 2"), and each
set's row is in the Radio Controls dialog, among the rig's controls (Radio
B's labelled for it), and not on the Station Configuration page. "Same as
transmit", the default, routes the receive output to the antenna transmit is
on: routing the transmit antenna then moves receive with it, and with an RX
antenna picked it moves transmit alone, so a Beverage stays on receive. A
receive route never moves a switch the transmit route runs through, since the
transmit antenna is the one a contact credits: an antenna only reachable that
way is not offered for receive. A transmit route goes around the receive route
where it can, and through it where it cannot. On any
other radio one jack serves both, a receive route would move transmit too, and
there is no RX Antenna row.

**Typed and keyed picks.** `ANT` and `TX` pick the transmit antenna of the
set the operator is in (Radio B's under SO2R, as the keyer keys it), `RX` its
receive antenna (`setAntenna`; `antenna_picker.dart`). Alone they open a
picker; `ANT:NEXT` and `ANT:PREV` step through the same list, wrapping; `RX`'s
list starts at "Same as transmit" and leaves out the antenna transmit is on, which
reads back as the same thing and would stall a step; any other word, `ANT:hex` or `RX loop`, picks the antenna named most like it
(`closestAntenna`: the name, then a name starting with it, a word starting
with it, a name holding it, its letters in order). The list
(`antennaChoices`) is what the wiring reaches from that set's radio, all
antennas where it says nothing of it, narrowed to those whose Bands include
the set's VFO band; an antenna with no bands checked is on every band. ⌘T and
⌘R run TX and RX, ⌥T and ⌥R their NEXT, and ⇧⌥T and ⇧⌥R their PREV. `RX` on a radio that cannot receive apart says so rather
than moving transmit.

**Live wins, and the pick follows.** A switch turned by hand, from its own
panel or web page, is the antenna the set is on: the pick takes its value, so
the next contact credits what was actually used and nothing turns it back.
Two moments are not the operator's choice and are kept apart from one:

- a switch or radio that has just started reporting is wherever it was left,
  so it is routed to the pick instead;
- for 5 s after a route is sent, the old position a switch still reports is
  the route on its way, and is not read as a hand move.

A route the switches have not taken when those 5 s are up was refused: a busy
or locked port, a command a switch dropped. What they stayed on becomes the
pick, as a hand move would, and a status-bar message says the switches did not
move (`AntennaRouteWatch`), since otherwise the picker would only seem to
ignore the operator. Only a side the route changed is waited on, and the
message names the side that did not move. The wait has its own timer, one for
every set's route, set for the earliest still running: a switch that refuses
says nothing new to set it off.

## Rotators

The second kind of equipment in this layer that is not a radio, and it took
no new split: `RotatorSession` sits beside `AntennaSwitchSession` (turn to a
heading, stop), and the heading comes up through a sink of its own,
`RotatorSink`, as the tuner's does — so the many fake sinks with no use for
a rotator did not grow a method. `EquipmentState.rotator` holds it, live and
never persisted, for the switch's reason: a remembered heading is a claim
about a mast nobody has asked in a while.

**Every heading report re-arms the silence watch, changed or not.** A rotator
that is not turning answers every poll with the same azimuth and says nothing
else, so a watch fed only by changes would mark an idle rotator Not
Responding — the switch's lesson, learned before it could happen here.

**The controls live in the editor.** The equipment row
stays the same shape as every other node's, as with a switch: a saved
rotator's editor grows a Current State section whose band carries the
heading ("Current State: 45° azimuth, 30° elevation", "az"/"el" on a phone;
"Current State: disconnected"), over one row holding a target azimuth (and
elevation, on an az/el rotator), Turn and Stop. Unlike the switch's section
it shows while disconnected, its controls greyed: the pane is where a rotator
is turned, so it is where it is connected — with the Connect that ends every
editor's Connection (below). Every equipment editor sets a host beside its
port, two to one, and a login's user beside its password, half each; a
rotator's also sets its serial port beside its speed. Unlike the
switch's pickers, the readout follows the rotator while the pane is open —
the editor republishes its elements every second for saved equipment —
because a heading is mostly watched while it moves — but rebuilds the
connection's own fields only at the usual three seconds: building them lists
the serial ports, synchronously on the UI isolate.

**Every saved equipment's Connection ends in Connect**, a labelled
borderless button led by the station row's plug, in the row's colors, with
what the connection says beside it on the same line — green while it is up
and well, red when it failed or has a problem: why it failed,
that it is connecting or not responding, a problem the driver reported, or
once it is up what the equipment itself said — a radio's mode and
frequency, a rotator's heading, what a switch routes, how many devices a
server carries. Connect reaches the equipment as saved, not as edited, as
the row's plug does; it is here too because Connect pressed in the pane
fails where the row's own message is out of sight. Equipment with nothing
to connect (an antenna, a key) has none; an Everyware device has one though
it has no fields of its own there, and it acts on its server. The target boxes are a command's arguments: their
keys are stripped before the record is stored, the Save validator skips them,
and Turn checks them itself, so a heading typed and never sent cannot block a
rename. A turn the limits held short says where it is going instead, since
the box still says what was typed. A stale rotator reads "not responding",
its heading withheld and Turn greyed; a driver problem (the GS-232's refusal)
takes the place of "Waiting for the controller…", which it would otherwise
say for good.

**Everything above the session speaks true headings.** A node's offsets
(`rotator_config.dart`, in the editor beside the address) are what to add to
the controller's degrees when its zero is not true north; its limits, under
Advanced, are in the controller's own degrees, since they are its end stops.
The session converts both ways: a reading comes up offset, and a turn goes
down with the offset taken off and fitted inside the limits — with overlap
(a maximum past 360) the nearer of the two ways to a heading from the last
reading, and past the limits the nearer limit. `rotateTo` returns the true
heading it actually turns to, and that is the target CatService holds: a
target of 300 on a mast that stops at 270 would never be arrived at. The poll
interval is the shared poll field's key, bounds and blank rule
(`poll_config.dart`), in a rotator's words.

**The target is state, and it ends at the heading.** `rotateTo` records
`EquipmentState.rotatorTarget`, a position on every axis the turn named, so
the editor's Turn and the panel's tap draw the same turn; it clears on Stop,
on a disconnect (the state resets), and when a report comes within
`rotatorArrivedWithin` (3°) of it on each of those axes — a controller coasts
to a stop a degree or two short and reports whole degrees, so a target held
until hit exactly could be held for good, and one judged on azimuth alone
ends a turn in elevation alone at its first poll. It also clears after
`rotatorStalledAfterReadings` (5) readings in a row find the mast where the
last one left it: a GS-232 says nothing when it is stopped at its own panel or
meets a stop of its own, and the map would otherwise show a turn in progress
until Stop is pressed in the app. Counted in readings, not seconds, so a slow
poll interval is not taken for a stall. A heading changed at the controller's
own knob sets none, and is not drawn as a turn.

**The Rotator panel** is `ham2k-rotator`, a catalog extension the app
pre-loads ([extension-install.md](extension-install.md)), drawing a
`rotatorMap` scene control
([panel-scenes.md § Rotator map](panel-scenes.md#rotator-map)). Its map is
azimuthal equidistant and centred on the station — the one projection on
which every great circle from the centre is a straight radius, so the beam is
a radius and a click's angle IS the heading to send. The centre is the
panel's own location if set — a grid or a `lat, lon` pair — else the
operation's coordinate rather than its grid, since every heading is measured
from it (locations.md); with neither it is a bare compass, still true and
still clickable. A location the panel names and cannot read is said so,
never replaced by the operation's: the map would be right and every bearing
on it wrong. The world is Natural Earth's 1:110m, bundled as
`assets/geo/world-110m.json` by `scripts/world-outlines.py`, and its 1:50m
(`world-50m.json`) from 8x, drawn only where the view shows it
([panel-scenes.md](panel-scenes.md#map)). Land and night
are filled shapes, in even-odd, the lakes holes in the land. The projection's rim is a single point — the
antipode — and a polygon round it projects inside out (New Zealand seen from
Spain), so whenever the antipode is inside the land or the night the whole
disc is filled with it too, which turns it back; a step of a ring near the
antipode is split until no piece cuts across the disc. The outlines are
lines, broken near the antipode.

### Yaesu GS-232A

`gs232_codec.dart` and `gs232_driver.dart`. From the GS-232A manual, not from
a capture — no rotator has been on the bench. The protocol is also what most
third-party controllers speak (K3NG, ERC, PstRotator's serial side), which is
why the model is the one an operator with any of them picks.

- **It never speaks unasked.** No echo, no reply to a set command, and a turn
  from the front panel is reported by nothing — so the session polls, `C` or
  `C2`, every second (`gs232PollInterval`), and that poll is the only way the
  heading is ever read.
- **Two dialects answer the same query.** A GS-232A says `+0123` and
  `+0123+0045`; a GS-232B, and the emulators built after it, say `AZ=123` and
  `AZ=123  EL=045`. The parser takes either, so nothing else depends on which
  one a controller speaks.
- **Angles are three digits, the terminator a bare CR.** `M5` is not `M005`
  to the controller, and a CRLF leaves the LF to prefix the next command.
- **There is no elevation-only turn.** `W` always carries an azimuth too, so
  a heading with no elevation is sent as `M`, which leaves the elevation where
  it is — sent as `W` it would have to invent one.
- **Which axes the rotator turns is the operator's to say** (`rotatorAxes`).
  An az-only rotator on an az/el interface reports an elevation from its
  unconnected input, so an az-only node drops whatever elevation arrives.
- **`?>` is a problem, not an error.** The controller is answering — set to
  another protocol, or asked `C2` on an az-only interface — and a reconnect
  cannot change that. It is reported once and cleared by the next position.

Reached over its own serial port (9600 prefilled; the interface's DIP
switches go from 150 to 9600) or over the network through a serial-to-TCP
bridge, which speaks the same bytes and has no standard port to prefill —
both as its own Network pairing and as the derived Serial over TCP one.

### PstRotator

`pstrotator_codec.dart` and `pstrotator_driver.dart`, over
`transports/udp_transport*.dart`. From PstRotator's User's Manual (Rev 7.5,
"UDP Control"), not from a capture. PstRotator (YO3DMU) drives whatever
controller it is set up for, so this one node reaches all of them over the
network.

- **UDP Control only.** The manual also describes a rotctld server (only
  while its Gpredict tracker is selected — the rotctld node below reaches
  it), N1MM rotor broadcasts on 12040
  (they turn the rotator, and nothing reports a heading back), and a TCP
  link between two PstRotator instances with no published protocol. UDP
  Control is the one that both turns the rotator and says where it points.
- **The answers come back on the next port up.** Commands go to the node's
  port (12000 prefilled, PstRotator's default) and PstRotator answers to the
  sender on that port + 1, which the transport binds — exclusively: two
  listeners on it would each get some of the answers. Held a moment longer
  (this node's own socket, on a reconnect) it is waited for; held for good
  it is a failed connect that names the port (`UdpReplyPortTaken`, a
  `CatUnreachable`, only for EADDRINUSE), not a node that silently never
  hears. Answers are read from any address the host has (`replyAddresses`):
  a PC with two interfaces on one network answers from whichever it routes
  by, not necessarily the one dialled. A datagram from anywhere else is
  dropped, since its `AZ:` would be read as the rotator's heading and as
  proof of life; a PC answering from an address its name does not resolve
  to shows as not responding, and the console says which address was
  dropped.
- **"Connected" proves nothing about PstRotator, and nothing about it ends
  the connection.** UDP has no handshake: the connect binds the reply port
  and resolves the host. PstRotator says nothing while UDP Control is off or
  it has no controller of its own, so a node that never hears it reads not
  responding, and its troubleshooting notes say where to look. A send the OS
  refuses (a PC asleep, a Local Network grant not given) makes the SDK close
  the socket, so the transport binds the reply port again rather than let
  the node drop — nothing reconnects a rotator — and the silence watch says
  the rest. Every answer counts as life, an azimuth still waiting for its
  elevation included.
- **It never speaks unasked**, like the GS-232: the session polls `AZ?` (and
  `EL?` on an az/el node) at the poll interval. Answers are `AZ:xxx.x` and
  `EL:yy.y`, read in whole degrees. One report per poll, on the answer that
  completes it — the elevation, on an az/el node — because the stall rule
  (`rotatorStalledAfterReadings`) counts reports, and two a poll would give
  up on a turn in half the time.
- **A turn is one envelope** — `<AZIMUTH>` and `<ELEVATION>` together, the
  manual's several-commands-to-a-message — so a lost datagram cannot leave
  the mast turned on one axis only. Stop is `<STOP>1</STOP>`.
- **No offsets and no limits.** PstRotator has its own calibration and its
  own end stops, so what it reports is already a true heading; the same
  correction set here as well would apply twice. The node carries the axes
  and the poll interval only, and `rotateTo` returns what it was asked.

### BuddiHex mast rotator

`buddihex_codec.dart` and `buddihex_driver.dart`, over
`transports/udp_transport*.dart`. A WiFi rotator built from an open design
for the MastWerks mast of Buddipole's BuddiHex antenna: an ESP8266
controller, a compass on the mast and a motor on its crank. From the
controller's firmware ([rotatorControllerESP8266](https://github.com/mdannhardt/rotatorControllerESP8266),
MIT, 3.0.1), not from a capture: no BuddiHex rotator has been on the bench.

- **PstRotator's commands, its own query.** The controller takes
  PstRotator's `<AZIMUTH>` turn and `<STOP>` as they are, and answers
  `<PST>AZ?` too, so a PstRotator node already turns one. This node polls
  the firmware's own `GET_BEARING` instead, because its answer also says
  when the mast is stuck (`:Stuck`: the compass not five degrees on in
  five seconds, and the motor stopped) and when the compass has failed
  (`-1:Error!`, `-2`, `-3`, and a heading of `0`, which is what a read gives
  when the compass was not ready — its headings run 1 to 360). Both are
  problems, not a dropped connection: a reconnect would not move the mast
  or mend the compass, and the controller still answers. Stuck stands until
  a turn more than five degrees away; a smaller one is a timed nudge that
  leaves the flag set, and the problem says so.
- **A turn is refused while the compass is faulted.** The controller drops
  every turn then, so the session's `rotateTo` answers null and sends
  nothing, and no target is set that no reading could arrive at.
- **Polled every two seconds.** Each answer holds the controller's loop for
  a quarter of a second while it reads the compass (its wait-for-ready loop
  always runs to its end), time its own arrival check waits behind.
- **Answers come back to whichever port asked.** Unlike PstRotator, which
  answers a fixed port after its own, the controller replies to the
  sender's port, so this node's UDP transport has no reply offset and binds
  a port the system picks (`replyPortOffset: null`). Two BuddiHex rotators
  then never contend for one reply port.
- **Prefilled for where it is first found.** Until it is given the
  shack's WiFi, the controller makes a network of its own (`ESP-` and the
  last six hex digits of its MAC), on which it is 192.168.4.1; port 4210
  is fixed in the firmware.
- **No offsets and no limits**, for PstRotator's reason: the controller
  corrects the compass by its own declination calibration ("Calibrate
  North" on its web page) and picks its own way round the mast's cable. It
  holds that calibration only until it is switched off, which its
  troubleshooting notes say. Azimuth only.

### Hamlib rotctld

`rotctld_codec.dart` and `rotctld_driver.dart`, over the TCP transport (4533
prefilled). From a capture of `rotctld -m 1` (Hamlib 4.7.2), and checked
against that daemon through CatService. A `rotctld` the operator runs
reaches any controller Hamlib has a backend for, and PstRotator answers the
same protocol with its Gpredict tracker selected.

- **Plain `p`, not `+p`.** `p` answers two bare lines, azimuth then
  elevation; `+p` labels them. Plain is what Gpredict sends, so it is what
  a daemon that is not Hamlib most likely answers. The session pairs bare
  numbers; an `RPRT` or any other line resets the pairing.
- **The daemon knows the limits.** `\dump_state`, asked once at connect,
  names the limits it enforces — -180 to 450 for the dummy, -180 to 180 for
  many, whatever `-C min_az=…` set — and a turn outside them is `RPRT -21`.
  Not `\dump_caps`, whose limits are the backend's own: a daemon started
  with `-C min_az=0,max_az=360` still reports -180 there and refuses -90.
  So a node carries offsets (Hamlib passes the controller's degrees
  through) but no limit fields, and a turn is placed inside the reported
  range: `RotatorCalibration.controllerAzimuth` counts 270 as -90 where the
  range starts below 0. Its answer is `key=value` lines ending in `done`
  from protocol version 1 (Hamlib 4.5), four bare numbers in version 0, and
  no `RPRT` either way — so no `p` goes out until it has been answered, or
  for `rotctldStateWait` on a daemon that does not know it (an unknown
  command is answered by nothing), which keeps a full turn. A reported
  range whose minimum is not below its maximum is ignored.
- **`P` takes both axes, always.** Sent one, the daemon takes the next line
  as the elevation. An azimuth-only turn — every turn on an az-only node,
  which is the default — sends the elevation last reported, or last sent:
  an az/el rotator on that default would otherwise drop to the horizon.
- **Answers come in the order asked.** The session keeps what it sent —
  the state, each `p`, each `P` and `S` — and gives each `RPRT` to the
  oldest outstanding: a `p` that failed is a failed read, a `P` or `S` a
  refused command. A position gives up on anything asked ahead of its `p`
  (an `S` a Gpredict-mode server does not know). A `p` is never asked while
  another is outstanding, so a backend that is timing out cannot stack
  polls in front of a turn. A refused command is a problem until a command
  is answered `RPRT 0`; a failed read, or a line that is not rotctld at
  all, is one until a position answers again — and that line does not
  count as the node answering.

## Amplifiers

A linear amplifier read and worked over its own control port: `kCategoryAmplifier`,
`AmplifierSession` (`pressKey`, `canPowerOn`, `powerOn`, `powerOff`) and `AmplifierSink.reportAmplifier`, its
state an `AmplifierStatus` that lives in `EquipmentState.amplifier` and is never persisted.
The models are in `equipment_models_amplifiers.dart`.

The choices the layer makes for every amplifier:

- **Keys, not settings.** The commands are the amplifier's own front-panel keys, one press
  each: `operate` toggles, `antenna`, `input` and `level` step. Nothing here asks for "level
  HIGH" and presses until it arrives. The next report says where a press landed, and a
  loop that pressed toward a target would press again on a report that came before the
  amplifier acted.
  Each driver says which keys its amplifier has (`EquipmentDriver.amplifierKeys`), and
  any other is `unsupported`. The equipment editor has none of them, nor Power On and Off: it is
  for setting the amplifier up, and its connection line reads what the amplifier reports. The app's
  one key is Operate, beside the Power fields; extensions reach the rest.
- **The band is the amplifier's.** It follows the radio's CAT or band data by itself, as it
  does with no computer at all, so nothing here sets it from the app's VFO. Band Down and
  Band Up are the keys they are.
- **Its antenna ports are read, not routed.** Where it has them, they are in the station's
  wiring (§ The antenna graph), and the antenna it is on is the set's.
- **Silence is "off".** A switched-off amplifier on its own USB port still enumerates (the
  port's bridge is powered by the cable) and answers nothing. The stale mark therefore
  clears the report, as a GPS receiver's fix is cleared, and the row reads "Off, or not
  answering", not in red, rather than "Not responding". A polled amplifier is marked after five
  polls, and never under 5 s, rather than after the 30 s of everything else: contacts are logged
  at the output its last report makes. A session told that its amplifier is off
  (a KPA1500's `^ON0`) clears the report at once, with `reportAmplifier(null)`.
- **It connects with its radio.** One on a set's wiring is an auto-connect target
  (§ The antenna graph), since a contact is logged at its output only while it is connected. Not
  one held on by its DTR line (`amplifierHeldOn`): connecting that one switches it on, which is
  the operator's to do, never a launch's or a retry's. Whether merely opening an SPE's port
  switches it on is unverified. It gets no silent drop: an amplifier that is off is not a dead
  link to reconnect. Taken out of the wiring, it is let go only if the app connected it, as a
  rotator is, since closing the port may switch it off; a Connect or Disconnect the operator
  presses makes it theirs. One that cannot be reached holds the retry loop's shared backoff at its
  ceiling, so a logging radio that drops starts the backoff over.
- **Output is estimated.** `Vfo.power` and every Power field stay the radio's. Where the
  station's wiring puts an amplifier on a set's live transmit route (`amplifierInLine`), the
  Power pill shows what the amplifier makes of that power, and a new contact logs it as `power`,
  so ADIF's `TX_PWR` carries it, with the radio's own and the amplifier's name beside it as
  `our.drivePower` and `our.amplifier`. The estimate never enters a field, the entry or the
  VFO, since any of those would send it to the radio as its own power: it is worked out for
  display, and at the save (`_withAmplifier`). An edited contact already has its output and is
  left alone, as is a call added to one, and a contact a command or another program logs keeps the
  power it states: only the entry's own (`fromEntry`), and a power just captured from the radio, are
  the radio's.
  The Power logging control and Station Configuration's Radio Controls show the same
  `AmplifierControls`: the amplifier's name, its output as the field is typed, and its Operate
  key. Radio Controls has Radio A's alone, as its Power field is.
  - A driver that knows its amplifier implements `AmplifierOutput`: drive times a nominal gain,
    up to a limit, rounded (to 5 W under 100, 50 W under 500, 100 W above), because the gain is
    a published figure and not a measurement. Measured forward power is not used: it is there
    only while keyed, and on SSB it follows the voice.
  - In standby, with an alarm tripped (both makers' manuals say one puts the amplifier in standby),
    on a band it does not cover (`AmplifierOutput.covers`: a radio with no jacks named may send VHF
    out of another connector), and while it is not connected or not answering, the radio's power
    stands, as it does for a driver with no figures. One reporting that it is on another of its
    inputs is amplifying some other radio, and is not in line. Only the first amplifier on the
    route counts.

  | | Gain | Limit |
  |---|---|---|
  | KPA500 | 15 | 500 W |
  | KPA1500 | 30 | 1500 W |
  | SPE 1.3K-FA | 40 | LOW 500, MID 900, MAX 1300 W (1100 W on 6 m) |
  | SPE 1.5K-FA | 30 | LOW 500, MID 1000, MAX 1500 W |
  | SPE 2K-FA | 30 | LOW 500, MID 1000, MAX 2000 W |

  Each driver's `outputFor` says where its figures come from. The gains of the 1.5K-FA and
  2K-FA are the least certain: SPE states only "up to 15 dB".

### SPE Expert

The 1.3K-FA, 1.5K-FA and 2K-FA, from SPE's Application Programmer's Guide rev 1.1, which
covers all three. `spe_expert_codec.dart` is the wire; nothing has been verified on
hardware.

- **One catalogue entry for all three** (`spe-expert`). They speak one protocol and every
  status names its sender (`13K`, `15K`, `20K`, as `AmplifierStatus.model`), so the
  operator never has to say which one it is; the 2K-FA's second heatsink and combiner
  temperatures are read from its report, not set on the node.

- **Frames are counted, never split on line endings.** A status is `AA AA AA 43`, 67
  characters, a two-byte checksum (sum mod 256, then sum / 256) and CR LF. Its high byte is
  about 13, which is CR, so a framer looking for CR LF cuts every status short. Only the
  low byte is checked: the guide's own example proves it (its `%`), and nothing proves the
  high one.
- **The 67 characters are 19 fixed-width fields between commas, one at each end.** A
  report whose operate, transmit or level letter is not one of its own is refused whole:
  spe-remote, which drives these amplifiers on hardware, saw torn frames at fast polls, and
  a shifted field reads as standby mid-over.
- **Polled once a second, five times a second while it transmits, and 150 ms after a key.**
  Faster fills the amplifier's input and drops keys, as spe-remote measured.
- **Power On is a held DTR line.** SPE's manuals say an amplifier switched on from a
  computer is "kept ON by a remote device (transceiver or USB port)", and that its own
  switch then cannot turn it off. So On takes DTR low for half a second, raises it, and
  stores `dtrHigh` on the node, which is § RTS and DTR's own setting: every connect raises
  it again, and a reconnect does not switch the amplifier off. Off lowers it and presses OFF
  (`0x0A`) whatever the line did, since an amplifier switched on at its panel goes off only
  at the key. An amplifier already answering is on, so On only raises the line: half a
  second low would switch a held one off, mid-over or not. `setAmplifierPower` runs one
  power command per amplifier at a time, line and stored hold together, so an Off pressed
  during On's half second lands after it.
  Off clears a stored hold over any connection, since one left on a node moved to a bridge
  would raise the line again once moved back. The editor says when a hold is stored, and an
  amplifier with one waits for the operator's Connect. A port that refuses the line is reported (`cat:amplifier-power`). The
  sequence is the SPE session's (`powerOn`, `powerOff`), and it moves the line on the open
  port through `ControlLinesSink`, which hands it a `ControlLinesConnection`: the desktop
  and Web Serial connections are one, Android's and a Serial over TCP bridge's are not, so
  neither offers On. Storing the hold is `CatAmplifiers.setAmplifierPower`'s.
  Unverified: whether quitting the app, or unplugging the cable, switches the amplifier off;
  and whether the USB port wants RTS raised as well, as the MIT-licensed clients'
  power-on sequence does.
- **Not here:** the display mirror SPE's own program draws, from undocumented `0x80`/`0x81`
  commands and `0x6A` frames. The framer skips such a frame should a port carry one.

### Elecraft KPA500 and KPA1500

`elecraft_amp_codec.dart` and `elecraft_amp_driver.dart`, from Elecraft's KPA500
Programmer's Reference rev A2 and the KPA1500 Programming Reference revised 5/5/2024 for
firmware 03.02. Nothing has been verified on hardware.

- **One command set, two entries.** `^` and two or three letters, data, `;`. A GET is the
  letters alone and is answered in the SET's format; a SET is answered by nothing. Each model
  is its own catalogue entry, since neither names itself in what it reports: the KPA1500
  over its USB port or its TCP server (port 1500, one client at a time), the KPA500 over its
  PC serial port.
- **One GET at a time.** Neither has flow control, and the KPA1500's reference warns its
  input buffer is small, so the session sends a GET only once the last is answered, or a
  second has passed without an answer. Keys and power commands go ahead of the round's reads,
  but never over a GET still out. A round reads operate, band, forward power and SWR,
  temperature and the fault, and on a KPA1500 first whether it is on (`^ON`) and then its
  antenna and whether the tuner is in line. A round is one report, every second; on the air,
  every quarter second, and only power and SWR, operate, volts and amps, temperature and the
  fault. Volts and amps are read only there, and report zero while receiving, as
  `AmplifierStatus` says. It transmits when its forward power is above zero: neither says so
  otherwise.
- **A sleeping KPA1500.** Switched off, its processor stays up on a small supply and wakes for
  characters at its USB port, so it may answer the polls. An `^ON0` ends the round there,
  sends no report, and does not count as an answer: it reads as off, not as standby.
- **The same fields read differently.** `^WS` is watts and the SWR in tenths on both, three
  digits of watts on a KPA500 and four on a KPA1500. `^VI` is tenths of a volt on both, but
  tenths of an amp on a KPA500 and whole amps on a KPA1500.
- **The SPE's shape.** Neither has an output level or a second input: each reports `level`
  as high and `input` 1, so the status extensions read keeps its shape, and the editor leaves
  the level out. A KPA1500's antenna numbers past 2, for an external switch, name no port:
  which connector carries one is per band, and not read here.
- **Faults.** A KPA1500's `^FL` codes map onto the alarm kinds from its reference's table. A
  KPA500's reference lists none, so any fault there is `other`.
- **Keys.** Operate is `^OS` set to the other of what it was last read or set to; Band Down
  and Band Up set `^BN` one either way from there, stopping at 160 m and 6 m. Stepping from
  the last SET, not the last read, is what makes a second press before the first is read
  back a second step. On a KPA1500, Antenna is `^AN0`, the
  panel's ANTENNA (the next antenna enabled on the band), and Tune is `^FT`, a full-search
  tune for which the radio has to send the carrier. Each is followed by the GET that reads
  where it landed, and the report comes once that is in.
- **Power.** Off is `^ON0`. On is over a serial port only, since a switched-off amplifier
  answers nothing on the network: a KPA1500 wakes on characters at its USB port, so `;;;;`
  goes first and `^ON1` a moment later, whatever it last said, since one already on ignores
  it. A KPA500 waits in its boot block for `P`, but a `P` reaching the running firmware is
  the start of a garbled command, so it is asked `^ON` first and sent `P` only when that
  goes unanswered. The session decides this itself rather than from the service's
  `answering`, whose stale mark still says answering for half a minute after the amplifier
  goes off. Nothing holds it on, so no DTR hold is stored, and a DTR high set by hand in the
  Advanced settings stays the operator's: `EquipmentDriver.powerHeldByLine` is false, and
  neither `heldOn` nor Power Off reads or touches it.

## Green Heron Everyware

`everyware_codec.dart`, `everyware_server.dart` and `everyware_devices.dart`
in `drivers/`, `transports/everyware_transport.dart`, `cat_everyware.dart`,
and the models in `equipment_models_green_heron.dart`. From a capture of WU2X's server (three rotors, seven
switches) and from GHMac's [protocol notes](https://github.com/mikeg-dal/GHMac/blob/main/docs/PROTOCOL.md)
(MIT) for what an open server cannot show: the login, and the commands no
one was asked to send.

An Everyware server shares a station's rotators and switches with every
client on the network, one TCP connection each. The wire is CP1252 text, a
message a line, fields split by U+001F and a switch position's sub-fields by
U+001D. On connect the server pushes everything it has — `ADD` per rotor,
`SWITCHADD` per switch — and from then on it never goes quiet: every rotor's
`POINT` about once a second and every switch's `SWITCHUPDATE` every few
seconds, moving or not. A client turns a rotor with `TURN␟name␟heading` and
`STOP␟name`, and picks a switch position with `SET_SWITCH␟name␟position`.

**The first equipment that has equipment under it.** The server node holds
the address and the login and owns the one connection; each rotor or switch
the operator switches on in its editor is an entry of its own, under the
server's id as `<server>/rotator:<name>` or `<server>/switch:<name>`
([station-model.md § 4.2](station-model.md#42-addresses)), which every panel
takes for an ordinary rotator or antenna switch. The kind in that id is the
device's on the wire, so a map switch, picked as a rotator, is a `switch:`
and keeps its id when it is retyped. An entry stored before had an id of its
own, forwarded to this one on load. **Devices** lists
every device the server announced, a row each with its kind and a switch on
the right — what the server reports live while it is connected, and what it
last reported (kept on the server node, `everywareKnownDevices`) while it is
not, so a device can be switched off without connecting first. What a
connect announces is merged into that list rather than replacing it — the
server announces one device at a time, and replaced at each the list would
be saved ever longer on every connect, and left short by a link dropped
part-way; only a device the server withdraws leaves it, its last one
included. A save from the
editor keeps the list the service has, not the one the editor opened with. The
switches fold into the server's list on save; a device node is made for each
one switched on and removed for each switched off, a device removed from its
own editor is switched off on its server, and removing the server removes
its devices, since nothing else could reach them. A device is keyed by kind and the server's name for it, the only
identity a device has on the wire, so a device the server renamed is a new
node. A bank switch (type 4) and a stack (`STACKADD`) are listed but
greyed, never made nodes: a bank's positions are each on or off, and a stack
switches several antennas in at once, neither of which a one-selection
switch can show — and there is nothing to verify either against.

**A device rides its server's connection.** Its "connection" is an
`EverywareDeviceConnection` the server's session (the hub) hands out: the
hub's lines about that one device, starting with everything already said
about it — the announcement, the last position, the last locks — and its
commands going out over the hub's socket. One socket, not one per device,
because the server takes four clients unless told otherwise, and a station
with a rotor and three switches would fill it alone. So the device sessions
read plain protocol lines and never see another device's. A device follows
its server: it comes up when the server first announces something — not
when the socket opens, since a server refusing the login announces nothing,
and a device up before that would read connected to nothing — drops when
the server's connection does, and its Connect and Disconnect are the
server's, from its row or anywhere else — except while the server is up or
on its way: up and announcing, a device's Connect brings up that device
alone, and connecting or not yet announcing, it does nothing, since the
device comes up with the first announcement. Either way, reconnecting the
server for one device would restart its login and drop every other. A device the server has not named
within `everywareAnnounceWait` (10 s) says the server no longer has it: one
renamed or removed on the server while the app was away would otherwise read
connected while nothing ever comes. Nothing reconnects the server after a
drop, as nothing reconnects any rotator.

**The silence watch needs nothing special**, because the server repeats
itself: a rotor's own `POINT`s keep its node alive, and a switch's
`SWITCHUPDATE`s every few seconds keep its node alive, well inside the 30 s
window. Every repeat counts, the ones with no heading to report included —
a fixed antenna's 999, an unreachable controller's stale heading, a
direction the server calls `UNKNOWN` — or the node would go "not
responding" over the reason it already has.

**Rotors** report whole degrees, as every rotator here does; at rest the
controller's tenths flicker between two readings a step apart (248.6, 249.2),
which a whole degree mostly absorbs. The server already speaks true headings
— the controller behind it has its own calibration and end stops — so the
node carries no offsets and no limits, as PstRotator's does not. A turn
showed its first movement about six seconds after the command, with the old
heading repeated every second meanwhile; reported, five of those would end
the turn as stalled (`rotatorStalledAfterReadings`) before the mast moved.
So for `everywareTurnStartWait` (10 s) after a turn, or until the heading
first changes, an unchanged heading is only a sign of life. Status `1` or `5`
means the server cannot reach the controller: the heading is withheld and
the node says why. Above 360 is a fixed antenna's "no heading".

**Switches** are one port, named for the switch, whose antennas are its
positions — buttons and a band switch (each position a frequency range)
alike. `SWITCHLOCKS` names the positions another switch's selection holds;
they are reported unconfigured, which keeps them out of the picker, and a
selection of one is refused rather than sent, its refusal standing until a
selection goes through.

**A directional switch is a rotator.** A map switch (a 4-square, a
crossfire array; each position a direction with a beamwidth) points an
antenna, so its node is a rotator's (`gh-everyware-directional`), driven and
drawn like any other: its heading is the selected direction's, and a turn —
the editor's Turn, a tap on the rotator panel — picks the open direction
nearest the heading asked for and is answered with that direction's heading,
so the turn arrives the moment the switch reports it. With every direction
locked out it says so and answers with where it already points, never with
the heading asked for, which would be drawn as a turn that never comes. Its
turn is held while radio1 or radio2 transmits, as an antenna switch's
selection is: it throws relays. Stop has nothing to stop. Each direction
announces its own beamwidth, which its reading carries
(`RotatorPosition.beamWidth`) and the rotator panel draws in place of its
own setting: a rotator turns whatever antenna is on it and never knows. A
bidirectional direction fires both ways, and is drawn along the lobe nearer
the heading last asked for: picked for its back and drawn along its front,
it would read as pointing away from the station it was turned toward.

Its kind is known only from the server's announcement, so a map switch
ticked before the server said what it is is made a plain switch, and
retyped where it stands — the same node, its name, links and every panel
pointed at it kept — once the server says. Only from what the server has
announced on the current connection: it announces one device at a time, and
a device not announced yet is not a different kind, only not said yet;
read as one, a directional switch would turn into a plain switch and back
on every connect. The reconciles a burst of announcements starts run one at
a time per server.

**A switch moves by itself only when its node opts in** (Automatic
Switching, off by default), because the station is shared and the antenna
moved is everyone's. A band switch then follows a radio's frequency — Radio
A's, or with SO2R, Radio B's, picked per switch, since each radio has its own
band switch and one moved with the other radio is on the wrong band — by the
Everyware client's own rule so an operator moving
between the two sees one behaviour: the current position stays while its
range still covers the frequency; a position called OFF or with DUMMY in its
name is parked and stays; otherwise the first range covering it, skipping a
locked one; nothing covering it leaves the switch alone. A directional
switch points the nearest open direction toward the station in the call field, a
bidirectional position counting its back too: the operation and chase
views hand the bearing over once per call a lookup answers for
(`steerEverywareTowardCall`), since the call field is the view's and not
CatService's — never per keystroke, which would click a shared station's
relays as the call is typed. Neither moves while radio1 or
radio2 is transmitting, as `selectAntenna` refuses then; the next change
asks again. The server repeats the old position until the relay moves, so a
selection sent stands in for the switch's word until the switch reports it,
or for `everywareSelectionPending` (5 s) — long enough not to send it twice,
short enough that a refused one is asked again.

**The login** is optional and only ever asked: `USER:`, the user name, then
`PASS:<challenge>`, answered with 32 raw bytes and no line end —
SHA-256(user ‖ challenge ‖ SHA-256(user ‖ the low byte of each UTF-16 unit
of the password)). The password is the transport's secret, kept in the
keychain like a radio's. A refusal is the server's problem, and stays on
its row as the reason when the server then hangs up. A keepalive NUL goes out from 10 s and every 5 s
after, alone in its write and skipped within 5 s of a command: the server
reads raw chunks, and a NUL right behind a command corrupts it.

## Tuner, passband and the radio's own antenna ports

Three more capabilities beside `CwKeyerSession` (driver.dart), each a session interface with a sink
of its own (§ Drivers never touch app state): `AntennaTunerSession.setTuner(inline:)`,
`PassbandSession.setPassband` and `RadioAntennaSession.setAntenna(rx:, tx:)`. `CatService`'s
`setNodeTuner`, `setNodePassband` and `setNodeAntenna` address one node and do nothing for a session
without the capability. Their caller is an extension's `setRadio`
([radio.md](../extensions/radio.md)), and what it reads back is `EquipmentState.tuner`, `.passband`
and `.antennas`.

| driver | tuner | passband | antenna ports |
|---|---|---|---|
| Icom CI-V | `0x1C 0x01` | `0x1A` filter-width index, SSB/CW/RTTY and AM tables | `0x12`, for an entry that pins its port count |
| Yaesu (FT-891 driver) | `AC` | `SH` with `IS` and `NA`, tables chosen by the radio's `ID` answer | `AN`, ports by `ID` |
| Kenwood | `AC` (TS-480/590/890/990); the K3's `DS` icon byte under `K31`, set by holding its ATU key; the K4's `AT` and `TU` ([k4-cat.md](k4-cat.md#built-in-antenna-tuner)) | per a dialect the entry pins: the TS-590SG's `SL`/`SH`, `FW` and `IS`; Elecraft's (the K4 included) `BW` and `IS` | `AN`, per a dialect the entry pins (one port of two, or the TS-590's with its RX ANT jack); never the K4's |
| FlexRadio | `atu` | the slice's `filter_lo`/`filter_hi` | the slice's `rxant`/`txant`, chosen separately |

- **Switching a tuner never transmits; a tune is its own act, and only ever the operator's.** On
  Icom, Yaesu and Kenwood "in line" puts the tuner in on the setting it remembers, without
  transmitting. Each protocol's start-a-tune value (CI-V's `0x02`, Yaesu's `AC002;`, Kenwood's P3
  `1`, sent with P2 `1` so the tune goes through the tuner; the K4's `TU3`, after `AT2` from Bypass) goes out only from
  `AntennaTunerSession.startTune`, whose one caller is an extension's `setRadio({startTune: true})`
  — an operator pressing a button. Nothing in the app starts a tune on its own. The driver refuses
  one while the radio transmits, while its tuner reads as tuning, and on a radio that has not yet
  answered its tuner read, where a carrier would go into an antenna nothing matches; `CatService`
  also drops a second start within three seconds, before the first shows in the radio's reports,
  and one while the app's own CW or voice message is going, whose gaps read as receiving.
  Escape (`stopKeying`) ends a tune the app started — `AntennaTunerSession.stopTune`, which puts
  the tuner in line (on the K4, `TU0`), is sent even while transmitting, and goes again on the next press while the
  radio still reads it as tuning, since a stop it dropped leaves the carrier on — but not one started at the radio, which
  is the operator's there. The start and stop values come from the CAT manuals, not a capture. A FlexRadio has no in-line switch: its tuner
  engages only by TUNING, so there "in line" is a carrier on the air, briefly, from its memory for
  the frequency when it has one, and `canStartTune` is false — a separate tune would be the same
  carrier again. Kenwood's set touches only the transmit-side AT and hands the receive-side one back
  as the radio last reported it, since that one is the operator's choice.
- **The K3's ATU and DATA submode need its extended command mode, and the radio is left as it was found.** Only
  `DS` reports whether the KAT3 is in line, in an icon byte that is clear unless `K31` is in effect
  — and `K31` is a radio setting, still in effect for the next program to connect. So the session
  asks `K3;` on connecting, switches `K31` on only if the answer was `K30`, and in that case sends
  `K30` when it stops. A connection that drops has no chance to, and leaves `K31` on, as most K3
  software runs anyway. `K31` also puts the DATA submode in `IF`, where the K4 has it, so the K3
  reads it the K4's way: DATA A as DATA-USB (DATA-LSB reversed), AFSK A and FSK D as RTTY, PSK D as
  PSK. Before `K31` is confirmed — the session asks `K3;` until it answers `K31` — that position is
  a fixed `0`, and a K3 in DATA reports no mode at all: RTTY reported meanwhile would replace an
  FT8 the operator set, and the DATA-USB after it would not bring FT8 back. An `MD6` or `MD9`
  reports nothing either, since `MD` has no submode; under `K31` it asks for the `IF` instead. `K31` changes `FW`'s format and `SM`'s scale
  too; the K3 entries read neither. There is no command to put the ATU in line or bypass it, only a hold of the ATU key
  (`SWH19`), which toggles: the set holds it only when the last `DS` read differs, and takes the
  change as made until the read-back says otherwise, so a second request does not toggle it back.
  No tune: `canStartTune` is false, and `stopTune` does nothing rather than hold the key.
- **A passband is edges, not a width.** Hz from the tuned frequency as the radio draws them — `100`
  to `2800` in USB, negative in LSB — so one shape describes a Flex's free edges and a table radio's
  width plus shift. A radio that sets only a width from a table takes the nearest one and keeps its
  own shift; its report says where it landed. Yaesu does not say where `SH`'s width sits, so an SSB
  passband is placed about 1500 Hz from the carrier (`yaesuSsbPassbandCentreHz`) and moved from
  there by the IF shift.
- **A port count is catalogue data.** Nothing in an Icom's `0x12` answer or a Kenwood's `AN` says how
  many ports the radio has, and a one-port radio may still answer — the KX3 accepts every K3 command.
  So the entry pins it (Icom's `civAntennaPortsConfigKey`, Kenwood's `antennaDialectKey`, Yaesu's
  table by `ID`), and an unpinned radio is never asked: a choice offered that the radio does not have
  is worse than none. The K3 is the one radio that says: its ANT2 jack comes with the KAT3 ATU and
  its RX ANT with the KXV3, so its entry reads neither until `OM;` names its modules, and offers
  only the jacks they bring — none with neither. Its receive choice is the TS-590's (the transmit
  port or RX ANT), in two commands: `AN` for the port, `AR` for RX ANT.
- **A read the radio may lack is asked slowly, and given up on.** The tuner, the filter and the
  ports move when someone presses a button, so the Yaesu and Kenwood drivers read them every fifth
  state poll (about every fifteen seconds at the default idle rate) and the filter again at once on a
  mode change; CI-V reads them on its own slow state poll. A radio without one refuses on every poll
  for the whole connection, so two refusals with no answer between stop the asking — two, not one,
  because a CI-V NAK and a Kenwood or Yaesu `?;` name no command, and one arriving late for
  something else must not cost a radio its readout. A CI-V radio may instead ignore the read — the
  Xiegus' way — and since CI-V sends one command at a time, each silence holds the bus for a whole
  answer timeout; three of them stop the asking too, three because a lost answer says less than a
  refusal. A silence counts only once the radio is heard sending something after it, and not if
  another command went unanswered first, so a radio switched off for a while keeps its reads however
  often it is; a late answer clears it. Neither counts on the air,
  where a radio may set aside a read it answers on receive — the K3 line answers `?;` to whatever it
  will not take while transmitting. The bookkeeping is one
  class, `OptionalRead` (drivers/optional_read.dart), used for every such read — the Icom DATA
  submode's included. What a known model lacks is pinned instead of learned, and no answer reopens
  a pinned read: the G90 and X6100 have no filter-width command (`civFilterWidth: false`, hamlib's
  `x1ax03_supported`).

### The transmit monitor

`MonitorLevelSession.setMonitorLevel` and `MonitorLevelSink.reportMonitorLevel` carry the radio's
own transmit monitor — what the operator hears of their own signal through the radio — as one
level for the mode the radio is in, as SmartSDR's MON slider is: the voice monitor in phone and
data, the sidetone in CW. A radio whose command does not reach its sidetone reports null while in
CW, so the Monitor slider ([audio.md](audio.md) § 6) is gone rather than moving something nobody
hears. A monitor switched off reads 0; a level above 0 switches it on, and 0 only turns it down.
`CatService.setNodeMonitorLevel` addresses one node, and coalesces a slider's drag to one set per
100 ms, the last always sent: sent per frame, a drag queues dozens of commands on a radio that takes
one at a time. A driver reports a set at once, re-reads the level on a mode change and on its slow
poll — every fifth for the Kenwood, Yaesu and rigctld drivers, each state poll's mode answer for CI-V,
every poll for Thetis — or hears it pushed (FlexRadio, TCI), and stops asking a radio that refuses
it (§ Tuner, passband and the radio's own antenna ports). The K4 over its network link reads it
only when its mode moves to another of the three classes.

| driver | level | switch | in CW |
|---|---|---|---|
| FlexRadio | `transmit set mon_gain_sb` / `mon_gain_cw`, 0–100, from the transmit object | `sb_monitor` (`transmit set mon=1`), `sidetone` (`cw sidetone 1`) | the sidetone |
| Elecraft K3, KX2, KX3 | `ML`, 0–60, the current mode's | — | the sidetone |
| Elecraft K4 | `MLm`, 0–100, m by mode: 0 CW and direct data, 1 AF data, 2 voice | — | the sidetone |
| Kenwood TS-890S, TS-990S | `ML`, 0–20 (890S) or 0–255 (990S) | `MO0` | null |
| Kenwood TS-590S, TS-590SG, TS-480, TS-2000 | `ML`, 0–20 (590SG) or 0–9 | `ML000` is off | null |
| Yaesu (FT-891 driver) | `ML1`, 0–100, or 1–255 on the FT-2000 and FTDX5000; by `ID` | `ML0` | null |
| Icom CI-V | `0x14 0x15`, 0–255, for a model that pins it | `0x16 0x45` | the sidetone menu item (`0x1A 0x05`) pinned per model, else null |
| TCI | `MON_VOLUME`, −60…0 dB, pushed | `MON_ENABLE` | null |
| rigctld | `MONITOR_GAIN` | `MON` | null |
| Thetis | `ZZTM`, 0–100 | `ZZMO` | null |

The TS-480, TS-2000, FT-710, FTDX1200, the FT-2000's and FTDX5000's switch, IC-705, IC-7610, IC-7760 and IC-785x rows come from hamlib and
wfview, not a manufacturer's reference, and none of the table but the FlexRadio's reads has been
seen on a radio.

### The radio's own volume

`RadioVolumeSession.setRadioVolume` and `RadioVolumeSink.reportRadioVolume` carry the volume the
operator hears a radio at on its own speaker or headphones, for Audio Mixing's Radio Volume
([audio.md](audio.md) § 6). Most radios have one (`RadioVolume.volume`): their AF gain, the same
level a MIDI controller's AF row sets, so `setAfGain` goes through it and the slider shows where
the knob put it. A FlexRadio has no single volume but two outputs, `RadioVolume.speaker` and
`.headphones`: the radio status's `lineout_gain` and `headphone_gain`, 0–100, set with `mixer lineout
gain` and `mixer headphone gain`; a slice's own `audio_level` is the slice's, not the radio's.
The FlexRadio announces a change to every client subscribed to `radio` except the one that set
it; every other driver reads it at every state poll, since none of those protocols announces a
turn of the knob. Each reports it only on a change, and reports a set at once, so a drag does not snap back to the last poll's answer. A read
the radio refuses is given up for the connection, as the monitor's is, and the slider with it.

| Driver | Read and set | Range |
| --- | --- | --- |
| FlexRadio | `radio lineout_gain=`, `headphone_gain=`; `mixer lineout gain`, `mixer headphone gain` | 0–100 |
| Icom CI-V | `0x14 0x01` | 0–255 |
| Yaesu | `AG0` | 0–255 |
| Kenwood | `AG0`, on the TS-590SG and TS-480 (`receiveLevels`); Elecraft's and Lab599's take other ranges and have none | 0–255 |
| flrig | `rig.get_volume`, `rig.set_volume`; a fault retires the read | 0–100 |
| rigctld | `AF` | 0…1 |

A FlexRadio also mutes each output apart from its gain (`lineout_mute`, `headphone_mute`, set
with `mixer lineout mute 1`), and the panel offers that mute beside its slider: a muted output
still states its gain, which alone would show a level nobody hears. Each slice is mixed on the
radio too: `RadioVolumeMuteSession` and `ReceiverAudioSession` carry the outputs' mutes and the
slice's `audio_level`, `audio_pan` (0 left, 100 right) and `audio_mute`, which Audio Mixing shows
as that slice's level, balance and mute while the radio is heard on its own. The AF gain a
controller sets is the slice's `audio_level`, the same level. A slice's set is taken as its own
once the radio answers `R|0`, as an antenna's is, since the radio tells only its other clients.

Only the FlexRadio's has been tried on a radio: RadioRoom (FLEX-6600, 4.3.16) states both gains
and their `lineout_mute` and `headphone_mute`, answers both `mixer` sets `R|0`, and sends the new
gain to its other clients; a slice states `audio_level=50 audio_pan=45 audio_mute=0`.

### RIT and XIT

`RitXitSession.setRitXit` and `RitXitSink.reportRitXit` carry a radio's clarifiers as one value,
`RitXit`: whether RIT (where it listens) and XIT (where it transmits) are on, each one's offset in
Hz from the dial, `shared` where one offset serves both — every radio here but a FlexRadio slice and
TCI — and `ritSwitches`/`xitSwitches`, whether its CAT throws each switch. A switch it cannot throw
is shown as the radio reports it and never moves: an FT-891 moves its offset over CAT and switches
nothing. `CatService.changeNodeRitXit` takes a change from what the radio last reported (switch one,
`nudged`, `cleared`) and does nothing before the radio has reported, since a change made from
nothing would switch off what the radio has on. The driver sends only what differs, and reports the
result: FlexRadio on the slice's reply, every other driver at once, the read-back or next poll
correcting a refusal. A driver that reports a set at once passes over the answers to reads asked
before it: those radios answer in turn, so such an answer comes after the set carrying what the
radio had, and taken it would pull the offset back, with a held key's next step worked from there.
Where the driver reads back each set (TCI, the K4's shared session), the last read-back always
stands, so a set the radio refused shows what it has.

A refused set is also said: `setRitXit`'s `refused` is called once, and `changeNodeRitXit` turns it
into one status-bar notice for the panel, the keys and MIDI alike. Without it the control snaps back
on the next read, and the key seems to do nothing. A driver calls it only on the radio's word:
FlexRadio on an error reply; Icom on a NAK while one of the set's own frames is on the wire (a NAK
names no command); rigctld on an error under the set's own header, which is why its RIT and XIT
sets alone go out extended; Kenwood and Yaesu only when a `?;` comes after the set *and* the next
read-back disagrees with it. A `?;` names no command and may answer any read of the poll, and a
read-back that differs may be the operator turning the knob, so neither alone counts. TCI, the K4's
shared session and Thetis never call it; the read-back shows what the radio has.

A read that fails is said too, and given up as other optional reads are (`OptionalRead`): a Yaesu
`IF` with no clarifier the app can read, and a rigctld `get_rit`/`get_xit` error that does not
retire the read at once. A timeout, an I/O or bus error, or Hamlib's powered-off never counts, since
a radio switched off fails every read that way, and neither does an error on the air. Thetis
judges RIT (`ZZRT`, `ZZRF`) and XIT (`ZZXS`, `ZZXF`) apart: a build that refuses one keeps the other, the refused one shown off and not switched. A pair
counts as answered only once both its commands have answered, since one answering beside a `?;`
for the other would otherwise clear the refusal every poll.

A nudge moves what is on: XIT's offset when XIT alone is on, RIT's otherwise, both when both are on
and the offsets are separate. A step is 10 Hz in CW and the data modes and 50 Hz in phone. Clear
zeroes the offsets and leaves the switches, as a rig's own CLEAR does. The offset stops at ±9.999
kHz (`RitXit.maxHz`).

The clarifiers change nothing about what is logged: a contact logs the VFO as shown, whatever XIT
moved the transmitter by.

The operator reaches them on the Radio panel, in a row under the frequency shown only for a radio
whose driver has read them; through the `radio.rit*` keys ([keyboard-shortcuts.md](keyboard-shortcuts.md)),
which say so on the status bar for a switch the radio cannot throw;
through a MIDI controller's RIT/XIT Offset knob and Clear button, which set the offsets and leave
the switches as the radio has them; and an extension reads them as
`readRadio`'s `ritXit` (API 36).

| driver | read | switches | offset |
|---|---|---|---|
| FlexRadio | the slice's `rit_on`, `rit_freq`, `xit_on`, `xit_freq`, pushed | `slice set <n> rit_on= xit_on=` | each its own, `rit_freq=` / `xit_freq=` |
| Icom CI-V | `0x21 0x00` (offset), `0x21 0x01` (RIT), `0x21 0x02` (∆TX), each state poll | `0x21 0x01`, `0x21 0x02`; RIT alone on a radio that refuses ∆TX | shared, `0x21 0x00`: two BCD bytes, low pair first, then a sign byte |
| Kenwood, Elecraft K3/KX | the `IF` answer's offset and switches | `RT`, `XT` | shared: `RC;` then `RU`/`RD` with an amount (4 digits on the TS-890S/990S, else 5); `RO±nnnn;` on an Elecraft |
| Elecraft K4 | `IF`; on the shared session `RT`, `XT`, `RO` for Main, read back after a set | `RT`, `XT` | shared, `RO±nnnn;` |
| Yaesu (FT-891 driver) | the `IF` answer, each state poll and pushed | `RT`/`XT` (FT-991A, FTDX10, FTX-1, FTDX3000, FT-950, FTDX1200, FT-2000, FTDX5000), `RT` alone (FT-450), `CF` (FT-710), none (FT-891 and the generic entry) | shared: `RC;` then `RU`/`RD` with 4 digits |
| TCI | `RIT_ENABLE`, `RIT_OFFSET`, `XIT_ENABLE`, `XIT_OFFSET` for receiver 0, pushed | the same | each its own |
| rigctld | `+j`, `+z` and the `RIT`/`XIT` functions, every fifth poll | `+U RIT`, `+U XIT`; a backend without them is on while its offset is not 0, so its switch only goes off | each its own, `+J`/`+Z` |
| Thetis | `ZZRT`, `ZZXS`, `ZZRF`, `ZZXF`, each state poll | `ZZRT`, `ZZXS` — never `ZZXT`, Thetis's X2TR switch | each its own, sign and five digits |

The Lab599 TX-500, a K4's Sub receiver, the generic Elecraft entry and the Ten-Tec drivers offer
none: the generic Elecraft entry may be a K2, whose `RU`/`RD` take no amount and which has no `RO`. None of the table's clarifier
commands has been seen on a radio yet: the FlexRadio fields are FlexLib's, the Thetis commands its
`CATCommands.cs`, and the rest come from hamlib and the manufacturers' CAT references, as each
driver's comments cite them.

## Software intermediaries

A program the operator already runs may own the radio's port — flrig, a rigctld daemon, Ham Radio
Deluxe's Rig Control, an N3FJP logger, DXLab Commander — and answer for it over TCP. Each is a
catalogue model of its own (equipment_bridges.dart) on the shared TCP transport, with a driver for
its protocol. Where HaLo also *serves* that protocol (§ CAT server), the driver and the server share
one codec file (`hrd_codec.dart`, `n3fjp_codec.dart`).

flrig and rigctld were built against the real programs. **HRD, N3FJP and Commander were built from
published protocol descriptions alone**, with no capture of any of them; their troubleshooting notes
say so and ask for a report. The HRD and N3FJP drivers are run against HaLo's own emulations
(`cat_server_own_drivers_test.dart`), which proves only that the two halves agree — both were read
from the same documents.

- **One request at a time, and none waits forever** (`request_queue.dart`). HRD's replies name no
  command, so an answer belongs to the oldest question, as with flrig. Commander's do, but its
  document says nothing about two messages in one read, and a server that parses only the first
  would drop the second. So both keep one message on the wire. Unlike flrig, a question that goes
  unanswered is given up on (2 s for HRD, 1 s for Commander): without a capture there is no knowing
  which commands a given version ignores, and one it ignores would otherwise stop every poll behind
  it. A Commander set, which has no answer, is followed by a 100 ms pause instead.
- **A timeout is followed by silence.** An answer that arrives after its question was given up on
  would be read as the answer to the next one, and on HRD every answer after it too, for the life of
  the connection. So nothing is sent for 500 ms after a timeout, and a late answer lands while
  nothing is outstanding. HRD also checks each answer's shape (whole Hz for a frequency, `0`/`1` for
  PTT), which catches an answer later still.
- **A PTT watch the peer ignores slows down rather than stopping.** Some radios behind HRD or
  Commander have no readable PTT, and each unanswered question holds the wire for a timeout while the
  frequency poll waits. After two misses the watch asks every five seconds, and one answer restores
  it: a peer that was only busy keeps its PTT.
- **HRD's mode is an item in the radio's own dropdown.** The dropdown's name (`Mode`, `Main Mode`)
  and its items (`PKT-U`, `USB-D`, `DATA-U`) differ by radio family, so a session learns both at
  connect (`get dropdowns`, `get dropdown-list`), reads every family's spellings
  (`appModeForHrdMode`), and sets a mode by the radio's own item and its index. Before the list is
  known, or for a mode the radio lacks, nothing is sent: a guessed index selects whatever sits there.
  The dropdown is `Mode`, else one starting with it (`Mode A`), else `Main Mode`, and only then any
  naming a mode — `AGC Mode` listed first is not the radio's mode. An opening question that goes
  unanswered is asked again ahead of the polls, up to three times; one answered with an error (HRD
  up, its radio not yet) is asked again with the polls until it answers. Either way, a missed one
  would leave the session without what it teaches until a reconnect, while the frequency kept the
  row looking healthy. A radio with no recognisable mode dropdown says which dropdowns it has, as a
  diagnostic.
- **Commander reads a set's frequency in its machine's locale** — `14074,5` in Germany — while
  `CmdGetFreq` answers in a fixed form. A session asks `CmdSendFreq` (locale form) with every poll
  until an answer settles the separator: one that could be either (`0,000` from a radio that is off,
  `14,010`, `1,296,100`) teaches nothing. After three go unanswered it stops asking. Until then, or
  for good, a set goes out in whole kHz, which reads the same in every locale — half a kHz off
  rather than 1000×. Both questions reply as `CmdFreq`, so the frequency read accepts only the fixed
  form, and a late locale answer is also kept off it by the silence after a timeout.
- **N3FJP speaks a log's modes**: `SSB`, `FT8`, `DATA`. A report goes through `radioModeForAppMode`
  like any other app mode, so `SSB` becomes the sideband for its frequency and `FT8` DATA-USB. N3FJP
  answers `READBMF` with or without a radio behind it, so `RIGENABLED` answering `None` is reported
  as a problem: the row is connected, and what it follows is what was typed into N3FJP. It is asked
  with every poll, so the problem follows N3FJP's rig interface being set up or lost mid-session.
- **None of the three sets power or keys the transmitter.** HRD's power is a per-radio slider,
  N3FJP's API has no power, and Commander's `cwchars` (CW from text) is not wired to the keyer.

### Thetis, for an ANAN

An Apache Labs ANAN has no CAT of its own: the radio speaks OpenHPSDR to Thetis, the Windows program
that runs it, and Thetis serves CAT for it on a TCP/IP server (port 13013 by default). So the
catalogue's ANAN entry (`anan-thetis`, under Apache Labs) is a radio on the shared TCP transport
whose driver speaks Thetis's `ZZ` command set (`thetis_codec.dart`, `thetis_driver.dart`). It is
**built from the CAT Command Reference Guide that ships with Thetis alone**, with no capture; its
troubleshooting note says so and asks for a report. It is the entry's second variant: Thetis also
serves TCI (below), which is offered first.

- **`ZZ`, not the TS-2000 emulation Thetis also answers.** TS-2000's `MD` has no code for DIGU
  (Thetis reports it as FSK-R), and `ZZMD` names DIGU and DIGL outright, as `DATA-USB` and
  `DATA-LSB`. Every `ZZ` answer names its command, so nothing is read by its place in a packet
  and the Kenwood driver's learned `IF` offset has no counterpart here. The shared framer reads
  `ZZFA…;` as command `ZZ`; the codec splits off the real one.
- **Polled, never pushed.** `ZZAI1` needs a checkbox in Thetis's Setup, and it would change a
  setting the operator's other CAT clients on the same server share. A poll asks `ZZFA`, `ZZMD`
  and `ZZPC`; the TX watch asks `ZZXV`, whose MOX or TUNE bit says the radio is on the air — a
  tune carrier counts, since nothing may switch an antenna under it.
- **VFO A only.** The reference says Thetis's VFO A is always the receive VFO, so it is the one
  read and tuned.
- **Power is drive.** `ZZPC` is 0–100% of the radio's rated output, which a field holds (100 W
  unless set), because one entry serves every ANAN: the 10E's 10 W and the 8000DLE's 200 W read
  through the same command. No meters: `ZZRM` gives no unit for its answers.
- **CW goes through CWX**: `ZZKY` with the text padded to 24 characters, `ZZSS` to stop at once,
  `ZZKS` for 1–99 WPM. Paced by arithmetic like the Kenwood `KY`.

### TCI: Thetis and ExpertSDR3

TCI is Expert Electronics' protocol for a program that runs an SDR: ExpertSDR3 serves it for
SunSDR radios, and Thetis serves it for an ANAN. One driver (`tci_codec.dart`, `tci_driver.dart`)
serves both catalogue entries: the ANAN's first variant (`anan-thetis-tci`), and the SunSDR's only
one (`sunsdr-tci`, under Expert Electronics). It is **built from the TCI 2.1 specification alone**
([ExpertSDR3/TCI](https://github.com/ExpertSDR3/TCI), MIT-licensed), with no capture, and the
troubleshooting notes say so.

- **A WebSocket, not a byte stream.** `WebSocketTransport` (`transports/websocket_transport*.dart`)
  puts text frames on `EquipmentConnection.data` and binary frames on a stream of their own
  (`BinaryFramesConnection`, reached through `BinaryFramesSink`). IQ on `data` would reach the
  command parser and fill the CAT traffic log. The binary stream is broadcast, so a frame nobody
  listens for is dropped rather than buffered. Plain `ws://` at the root path: the spec names no
  path, and both servers listen unencrypted. Both default to port 50001 (ExpertSDR2 used 40001).
  The ANAN's TCI variant keeps it under `tciPort`, because its CAT variant's `port` is 13013 and
  the editor shows one field per key.
- **Pushed.** The server sends its state on connect and every change after, to every client. The
  session also reads the VFO, mode, drive, TRX, TUNE, macro speed and `DDS` once on connect, for
  a server that sends less. A quiet server says nothing, so the session reads the VFO every 10 s
  to stay inside `catStaleAfter`.
- **Receiver 0, channel 0.** A `VFO`, `MODULATION`, `TRX` or sensor reading for another receiver
  or channel is another node's, and is ignored.
- **Modes in the server's spelling.** ExpertSDR3 has one `CW` and calls FM `NFM`. Thetis is
  assumed to have `CWL`/`CWU`, as its `ZZMD` does. A set picks whichever spelling the server's
  `MODULATIONS_LIST` offers. CW-R is read but not offered as settable, since ExpertSDR3 has no
  reverse CW.
- **Power is drive**, 0–100% of a rated-output field (`rated_power_config.dart`, shared with the
  Thetis CAT driver). `TRX` or `TUNE` means on the air, and `TUNE` is also reported as a tune
  carrier. `RX_SENSORS` gives the signal in dBm. `TX_SENSORS` gives power out and SWR, read only
  while on the air.
- **CW goes as `CW_MACROS`**, whole, since the server queues macros itself. The queue only
  estimates when it is done, for progress. A comma is sent as `~`, as the spec asks.
  `CW_MACROS_STOP` stops at once. The speed is `CW_MACROS_SPEED` (1–60), not the paddle's
  `CW_KEYER_SPEED`.

## CAT server

The other direction: HaLo as the thing other programs connect to. Ham Radio Deluxe, flrig, rigctld
and N3FJP's loggers all offer a TCP port through which WSJT-X, fldigi, GridTracker and friends read
and tune the radio. HaLo can stand in for any of them, so those programs follow the Main VFO radio
while HaLo holds the connection to it. It lives in `app/lib/services/cat_server/`, and its settings
are one row in the Radio section (behind `EXP SERVER`), opening a dialog: the protocol (or Disabled), the port,
"Open access" and "Allow apps to transmit" (both off by default).

| Protocol | Default port | Pinned against |
|---|---|---|
| Hamlib `rigctld` | 4532 | a real `rigctld -m 1`, and what Hamlib's NET client (`rigctl -m 2`, the backend WSJT-X uses) sends while opening a radio |
| flrig XML-RPC | 12345 | what Hamlib's flrig backend (`rigctl -m 4`) sends |
| Ham Radio Deluxe® IP server | 7809 | published descriptions of the frame and command set; no capture yet |
| N3FJP API | 1100 | N3FJP's published API document; band, mode and frequency only |

**One server at a time.** The operator picks which program HaLo stands in for. Picking another
closes the first. Each program keeps its own port, starting at the port that program uses by
default, which is where its clients look first. A custom port is usually there because the real
program still holds the usual one, so it survives a switch to another program, or to Disabled, and
back. Until **Open access** is turned on, only this computer can connect (both `127.0.0.1` and `::1`, because a client told
`localhost` may resolve either). The port field saves as
it is typed, so a change waits a moment before the server rebinds. Otherwise every prefix of the port
being typed would be a socket opened and closed. A rebind waits for the old socket to close, since a
port still held cannot be bound again. A bind that fails is retried every ten seconds, because the
usual cause is the program being replaced still holding the port. If something already holds `::1` on
that port, the bind fails rather than serving `127.0.0.1` alone. Otherwise `localhost` clients would
reach the other program while the status said "listening".

**What the servers serve is `vfoA`, not a driver session.** Reads come from `RadioService.vfoA` and
writes go to `setVfo` with the default `user` origin, which is the funnel a keystroke in the logging
panel takes. That is what moves the panel along with the radio, lets Smart VFO Snap and the echo guard
see the change, and reaches a peer's radio when that is the Main VFO. A `radio` origin would be taken
for the radio's own echo and never sent to it.

**No radio, no answers.** Every server refuses to report or tune unless a Main VFO radio is connected
(`CatServerRig.available`): a local node that is connected and not stale, or a peer radio its device is
offering. A client that saw a frequency with nothing behind it would believe it was in control. Each
refuses in its own protocol's words (`RPRT -6`, an XML-RPC fault, `ERROR:`), and N3FJP answers
`READBMF` the way N3FJP does with no rig attached.

**PTT only when the operator allows it** ("Allow apps to transmit", `CatServerSettings.allowTransmit`).
With the setting off, or with a Main VFO radio that cannot be keyed (a peer's, or a protocol with no
`PttSession`), every protocol refuses a key in its own words. rigctld's `T` answers `RPRT -11`, flrig
faults `rig.set_ptt`, HRD errors on the `TX` button, and N3FJP ignores `RIGTX`, whose API has no reply.
A client then falls back to its own keying (VOX, a serial line). A key that did not go out is refused
the same way, because a client told OK believes it is on the air. rigctld's `dump_state` claims
`ptt_type=1` whenever the setting is on, whether or not a radio could be keyed at that moment.
Hamlib's client reads it once, at open, and refuses its own `T` for the whole session while it is 0,
so a client that connects before the radio does would otherwise never offer PTT.

A client's key is the station's one key (`CatPtt`, § PTT), set rather than toggled, and the client
owns it (`CatServerPtt`). Keying ends the operator's own keying first, the same as `'` does. A client
is refused while anyone else holds the key, the operator or another client, so it never takes over a
transmission it did not start. A refused key changes nothing. Escape drops a client's key from
anywhere. `'` drops it only where `'` is the PTT key: a client running FT8 transmits half of every
minute, and would otherwise take every apostrophe typed into a note. A CW message or voice memory
takes over from a client's key. Its cap is `catServerPttTimeout`,
three minutes rather than the operator's one, because a JS8 or fldigi text transmission runs longer
than a minute. A client's unkey drops only its own key, on whichever radio it went to. The Main VFO
may have moved since, and the unkey still reaches the radio that was keyed. An unkey never ends the
operator's over, or another client's. That matters most for a program that sends PTT off as it
opens: it is accepted whatever the setting, and changes nothing it does not own. A client that keyed
and then disconnected sends no unkey, so its connection drops its key as it closes. Server shutdown
ends the clients before anything else, so a socket that fails to close cannot leave a key behind, and refuses a client that connects while it closes.
Unticking the setting drops any client's key at once, because that is how the operator stops a
transmission they did not start. Open access does not narrow any of this: a client on the network
may key the same as a local one, and the checkbox's description says so.

Three things the captures showed, each of which fails a client with nothing on screen but a timeout:

- Hamlib's flrig backend starts every request with `<?clientid="hamlib(…)"?>`, which is not a
  well-formed processing instruction. flrig tolerates it, and a strict XML parser faults every call,
  so the request body is read with patterns.
- Hamlib compares flrig's status line against exactly `HTTP/1.1 200 OK`.
- rigctld's `\get_lock_mode` answers a value and then an `RPRT` line, and Hamlib's client reads both.
  With one line, every later reply is read one command late.

N3FJP speaks first: a `READBMFRESPONSE` goes to every client when band, mode or frequency changes,
and GridTracker relies on that rather than polling. A push that follows a client's own `CHANGEFREQ`
waits until that command's reply is out.

**What a client sends is checked.** A frequency must be finite and inside the radio spectrum:
`NaN`, `Infinity` and `1e400` all parse as numbers, and any of them in `vfoA` reaches the logging
panel, a logged contact and the radio. A mode must be one the app knows, and `CW-R` becomes `CW`,
as it does for a radio's own report. A client that sends more than a request's worth without
finishing one, or leaves more than a megabyte of replies unread, is hung up on.

**A failure says what to do.** When another program holds the port, or the system won't let the app
listen there, the status says so in the app's language and suggests what to try; any other network
error shows the system's text. A bind that fails for a reason other than the network is a bug. It is
reported, still shown, and not retried.

**Browsers are turned away.** A web page open in the operator's browser can POST to
`localhost:<port>` without asking, and a line-based protocol would read each line of the body as a
command, so any page could retune the radio. flrig refuses a request carrying an `Origin` header;
browsers always send one on a POST, and no flrig client does. rigctld, N3FJP and HRD's text form hang
up when a connection's first line is an HTTP request line, which none of their clients ever sends.
HaLo's peer link refuses browsers for the same reason.

Web cannot listen, so the section is hidden there and the socket stub throws.

## Spectrum

A radio's band scope — its spectrum and waterfall — drawn in an extension's scene panel
([panel-scenes.md § Band scope](panel-scenes.md#band-scope)).

**The sweeps never cross the extension bridge.** A sweep arrives up to thirty
times a second with hundreds of points; pushed through `render` as artwork,
every one would re-validate and re-draw a whole scene. So a driver streams
`SpectrumFrame`s in Dart (`spectrum.dart`), the host paints them, and the
extension only places the control and reads or sets the radio's scope settings
(`readRadio().spectrum`, `setRadioSpectrum`).

**The scope runs only while a display that is seen listens.**
`CatService.spectrumFrames(uuid)` is a broadcast stream: its first listener
calls the session's `startSpectrum`, its last one leaving calls
`stopSpectrum`, and a pane behind another dock tab or a hidden app does not
listen. On a serial line a sweep nobody draws is most of the bandwidth the VFO
and the keyer share. The stream outlives a reconnect, so a display keeps
drawing when the radio drops and comes back. Sweeps are never
`EquipmentState` — they would wake every listener of the station thirty times
a second — but the scope's settings and its problem are, and both are cleared
when it stops: what a stopped scope was set to is not what it is, since the
radio's own knob moves it while nothing listens. `setSpectrum` on a stopped
scope answers false, and the host API says `stopped`, rather than queueing a
change for whenever a display next opens.

**One scope, displays of different widths.** Each scene spectrum control
drawing a scope tells `CatService.wantSpectrumWidth` the width its `span` crops
to. Where the sweep is computed here and a wider one changes nothing on the
radio (`SpectrumCapabilities.autoSpan`, a FlexRadio's DAX IQ), the scope runs
at the narrowest span covering the widest display, or its widest, and each
display crops its own width from it: a band map can take in all 168 kHz while
the radio panel shows 50. A display leaving narrows it to the widest left; one
that names no width asks for none, so with none naming one the span stays where
it was until the scope stops. A rate the radio refuses leaves the stream at the
rate it had, which its status reports, and is not asked again until the displays
need a different span or the scope starts again. Elsewhere the span is the
radio's own — widening an Icom's would change the radio's own screen, and
cropping its few hundred points gets coarse — and a panel sets it with
`setRadioSpectrum`, as before, or a native zoom fits it to the widest display
(panel-scenes.md).

**Several scopes: a sweep of its own per span.** Cropped from the widest, a
narrow display shows few of its points: 24 kHz of a 384 kHz sweep is a
sixteenth of them. Where the radio runs more than one sweep of a receiver at
once (`MultiScopeSession`), each narrower span the displays show gets a sweep
of its own (`openScope`), and each display draws the sweep run for its span
(`spectrumFrames(uuid, owner:)`, read at every sweep); the session's own runs
at the widest, as above. The sweeps beyond it follow the displays as they
come and go, and are given a new span rather than closed and opened again: a
zoom passes through several spans, and on some radios each sweep is a
panadapter. A display's recentre moves its own sweep. An extension's
`setRadioSpectrum` changes the session's own, and gives every sweep its
speed and reference level, which are the receiver's look. A sweep the radio
turns down, or that fails later, is closed and its displays crop the narrowest
wider one. One turned down for want of one free (every panadapter in use, no
sweep to spare: `SpectrumScope.turnedDown`) is asked for again after 10 s,
then after waits doubling to 2 minutes (`spectrumScopeRetryFirst`,
`spectrumScopeRetryLongest`): what was in the way, another program's
panadapter or a DAX channel, may since have gone, and a radio with none free
is not asked every few seconds. A display arriving or leaving, or a sweep
drawn, starts the waits over. One that failed, a pan the radio made and sends
nothing for, or a driver that threw, is not asked for again until the scope
starts again: it would only fail the same way. HaLo's own
Flex station runs one as a pan of its own (below). A Flex followed on
another station through DAX IQ, and a TCI server, transform the same IQ
again for each narrower display (`iq_sub_scope.dart`,
`MultiScopeSession.scopesTakeAnySpan`): at the display's own width rather
than one of the IQ rates' spans, since a crop of a rounded-up span would
spread it over few of its points. Where sweeps take any span, a display gets
one of its own whenever cropping the session's sweep would stretch each of
its points over more than three pixels (`spectrumPixelsPerPoint`, the rule a
zoom fits a radio's own span by too): each display
says how many logical pixels wide it draws (`wantSpectrumWidth`'s `pixels`),
and the session's last sweep says how many hertz a point covers. So a lone
band scope zoomed to 2.6 kHz of a Flex's 21 kHz gets a sweep of its own,
where cropping would draw a hundred points seven pixels wide. Its transform
is the smallest whose bins are no wider than three of the display's pixels
(`SpectrumRequest.binHz`, the finest any display drawing it asks for). A bin
is only as narrow as the transform's window is long, and a window longer
than a waterfall row smears keying across rows, so the scope's speed caps it:
about 340 ms at slow, 180 ms at mid and 90 ms at fast, and never past 16k
points. Past the cap, the bins stay as fine as the cap allows and are drawn
wider. A display that says no width in pixels gets the transform that gives
its span between a thousand and two thousand points. It is centred on the receiver's frequency (the slice's, or the VFO)
until a display moves it, never past the clear middle of the IQ; a display
moved past that moves the session's IQ there, as a recentre of its own scope
does, and a middle a display put is let go for the receiver's once the IQ
has moved away from it. An SDR on its own antenna, behind rtl_tcp or on this
computer's USB, does the same from IQ at up to a few megahertz, where even
16k points would give a narrow span a few hundred: each narrower sweep first
mixes every sample to its band and halves the rate by half-band filters
(`iq_decimator.dart`, `drivers/sdr_sub_scope.dart`) for as long as the band
stays half again as wide as the display's span, short seven-tap filters
first, an eleven-tap one for the third halving from the end and a sharp
47-tap one for the last two, so what would fold onto the band shown is 70 dB
down or more. The band follows the linked radio's dial, moved only as the
display nears its edge, since each move restarts the filters, and a middle a
display put is let go for the dial once the SDR's IQ moves past it. The
receiver's DC offset is taken out first, followed over about 50 ms of
samples: the SDR tunes its middle onto the dial, and the narrower sweep
would draw the offset as a carrier on the dial marker. A sweep that fails is
dropped, saying so, and the others go on. While one runs, every sample is
converted, where the SDR's own sweep converts only its windows: about 2 to
5% of a core per sweep at 2.4 MHz. A SpyServer sends finished
sweeps and no IQ, and an IF tap's sweeps are relabelled around the dial, so
both keep cropping (neither session is a `MultiScopeSession`). No more than three sweeps run beyond the widest
(`spectrumExtraScopesMax`), each a pan of the radio's or a transform of
every sample; a display past them crops the narrowest that covers it. A
display cropping a coarser sweep than its own says why in a small caption
over its picture (`CatService.spectrumCroppedWhy`): the radio's reason, in
words with no code of the radio's (that goes to the console log), or the cap.
Otherwise it would look like a radio that resolves nothing finer. The caption
is up for ten seconds the first time the display can show that reason, and
not again for it until the display is hidden, shows another radio, or the
picture goes (the radio dropping, its scope stopping) and comes back: a zoom,
a pan or a retry refused alike would only repeat what the operator has read.
One a problem or a pause in the sweeps covers before its ten seconds are up
shows in full once the picture returns. An
SDR's IQ, at up to 2.4 MS/s and not sized by the app, gets none yet, and a
radio with one scope (Icom, K4) crops as before.

A display beside the radio's own, such as a band map, is a **secondary** one
(a scene band scope's `secondary`): it draws the session's own sweep, the
widest, and asks no width of it, no move and no span. Counted among the
widths, a band map showing a whole band would run the scope that wide for
every display, and on a Flex mirrored through DAX IQ spend the radio's DAX
budget on it. Its zoom and pan are its own, and what it shows past the sweep
is drawn as no reading. That holds while another display that may move the
scope shows the radio: one neither secondary nor on a panel that may not
command the radio (`wantSpectrumWidth`'s `leads`, `spectrumLedElsewhere`).
Without one, it names its width and moves the scope as any display does,
since asking nothing, or leaving the scope to a display that cannot move it,
it would leave the sweep where it started while the dial walked out of it.
Two secondary displays then both ask, and the scope runs for the wider. A
leader arriving or leaving is told to CatService's listeners after the
frame, once however many came, and ahead of sizing the scope, so a secondary
display giving way has given its width back first.

Receivers exposed as separate logical radios each have an ordinary
`SpectrumSession`, addressed by their own radio UUID. Demand, settings and
problems belong to that radio, even when its physical connection is shared.
`readRadio(id).spectrum` and `setRadioSpectrum` address the selected radio's
scope. K4 secure Main and Sub use this model; their shared owner routes PAN
packets to the corresponding receiver presenter without an additional
spectrum-channel API.

Levels are dB on the radio's own scale — not calibrated dBm — with a drawing
floor and ceiling reported by the radio or estimated locally, and the noise
estimated on every radio, which a scene places things above. A display maps
that range to its height and an operator's contrast moves from there.

An estimated floor (`NoiseFloor`) tracks the noise on every sweep but moves
only once it has stood more than 3 dB away for 3 seconds. Following every
sweep, the trace, the waterfall's colors and a scene's level labels all
shimmer together, and a static crash — a band-wide burst well under a
second — lifts and drops the whole picture. The reference level is the
operator's, not noise, and shows at once. A sweep from another band starts
the estimate over, so a QSY between a quiet band and a noisy one is scaled
right from its first sweep rather than after the settling time. For the
settling time after starting over, a move past 3 dB shows without waiting:
the first sweep may be partly the old band's, or the radio's retune
transient, and held it would mis-scale the new band just the same.

**While the radio transmits**, many scopes stop, and a Flex's DAX IQ is
dropped (below). Once a scope of a radio that says it is keyed falls silent —
for 250 ms, or two and a half of its usual gaps between sweeps if longer, so
a slow scope sweeping on (a K4 at slow speed, every 250 ms) is not striped
with them — its displays get sweeps with nothing in them, 15 a second, flat
at the noise of its last real one, over its window and scale
(`CatService.spectrumFrames`, `spectrumQuietAfter`). They go on for up to a
second after the radio is last seen keyed (`spectrumQuietTail`), while the
scope has not come back: a Flex's IQ returns 300 ms after the unkey, and a
polled radio's unkey is heard late. The waterfall rolls on
rather than stretching that last sweep down the whole over, and the trace
settles to the noise through its own averaging rather than holding signals
no longer heard. A scope that sweeps on while keyed, as a Flex's own
panadapter does, is drawn as it sweeps; a scope that stops while the radio
receives is left stopped. A radio that is not itself keyed gets them while
its scope is silenced for another of the app's radios — one Flex's IQ is
dropped for whichever slice keys it, so SO2R's other radio on that Flex
would otherwise freeze (`SpectrumSilencedSession`). An SDR on its own
antenna is not the radio that transmits, and gets none.

### Elecraft K4 (LAN TCP 9201)

The K4 Ethernet pairing opens a separate spectrum connection to the same
host on port 9201 while a visible display listens. It receives passively,
decodes checksum-verified Main `A` frames, and closes when the last
listener leaves or the CAT session stops. Failed or stalled spectrum links
retry independently; they do not disconnect CAT or interrupt keying.

The packet's center and sample rate place its 2048 ascending bins. Its
center can stay fixed while VFO A moves, so the VFO only places the receive
marker. The LAN and secure pairings use the same presenter. It publishes
every bin by default with the first and last bin frequencies as the sweep
edges. Each display can zoom and pan over that sweep. An explicit
`setRadioSpectrum({ spanHz })` request crops the selected receiver's
shared sweep around the packet center, bounded by the available samples.
When a Band Scope zoom or pan reaches beyond that coverage, a panel with
radio write access can widen the K4's shared panadapter span. A zoom in can
narrow it for finer bin spacing when no other HaLo display asks for a width of the sweep.
The radio still places the sweep center. See [k4-cat.md](k4-cat.md#app-integration).

HaLo uses the radio's `#REF` readback as its display floor and estimates
the floor from the bins until a reply arrives. Reference adjustment and
sweep-speed controls are local to HaLo. This pairing displays Main only;
Sub and mini-pan packets do not keep a stalled Main stream alive.
USB spectrum and remote services on 9204/9205 are not part of this pairing.
See [k4-cat.md](k4-cat.md) for wire fixtures and hardware evidence.

The separate secure pairing on port 9204 exposes Main and Sub as logical
radios with receiver-aware CAT controls and independent spectra. See
[k4-remote.md](k4-remote.md) for connection ownership, split and diversity.

### Icom (CI-V `0x27`)

The IC-705/7300/7610/7760/9700/905/7850/7851 entries pin `civScope`. Captured from an IC-705 over
WiFi:

- Over the network a sweep is one `27 00` frame — `00, receiver, division 1 of
  1, mode, center (5 BCD), span (5 BCD), out-of-range` and 476 amplitude bytes
  0–160 — four a second at slow speed, thirty at fast. A serial radio splits it
  into divisions; `CivScopeAssembler` puts them back and drops a sweep with a
  gap rather than drawing two halves of different ones side by side.
- **The amplitudes are screen steps, not dB.** Icom's guides say only that
  the data range "is basically the same as the display size of the scope".
  Each step is taken as half a dB, as measured on the IC-705 (a REF change of
  20 dB moves the trace about 40 steps); 160 steps over 8 grid lines there and
  200 over 10 on an IC-7610 are both 20 steps a line, which fits, but that is
  an inference. The scale differs by model, and the entries pin it:
  `civScopeTop` (0–160 where absent, 0–200 on the IC-7610/7760, 0–136 on the
  IC-7850/7851) and `civScopeRefRange` (−20…+20 dB where absent, −30…+10 on
  the IC-7610/7760, which refuse a REF past +10). The 7610/7760/7850 send 689
  points a sweep, the rest 475; the assembler is length-agnostic.
- **Automatically adjust bandscope** (`civScopeAdjust`, on by default), in
  the radio's equipment editor, stored on the radio as it is picked: on an
  Icom the scope HaLo draws is the radio's own screen, so the choice belongs
  to the radio. The session reads it when it starts, so a change reconnects a
  connected radio. A Flex, an SDR or a K4 streams a scope of its own that leaves the
  radio's front panel alone, and has no such choice. Left as the radio has it, HaLo sends the scope nothing: its
  capabilities offer no span, REF, speed, mode or recentring, so a display
  zooms and pans only within the sweep, and it draws the radio's own screen, 0
  at its bottom, as REF leaves it. Adjusted, HaLo owns three things:
  - *REF.* It moves REF until the noise sits `NoiseFloor.belowNoiseDb` up the
    display, reading a second of sweeps at a time after a second's quiet
    following each REF move or band change, and places the display by the
    noise as every other radio's is placed. REF is still needed there: at the
    REF an IC-705 is often left at, its noise reads 0 — clipped by the radio —
    and on 40 m even +20 lifts it only about 6 dB. The target never goes below
    5 dB, or a clipped reading would count as on target. A REF set through a
    panel moves the target with it. The band is the dial's, not the sweep's
    middle: a sweep panned across a band edge would start every reading over.
    REF is read again on a new band, after the switch to Scroll-F, after a
    change of the edges' width, and whenever steering holds at a limit: the
    radio brings back the REF it keeps for the band (and maybe the mode), and
    steered from the last one heard, an IC-705 sat at a REF it was not at,
    its noise clipped, believing +20 was as far as it went. A new width also
    starts the reading over, since the noise in each point moves with it.
  - *The mode.* Centre mode moves the whole picture on every step of the dial.
    The first sweep in any other mode than Scroll-F has its window written
    into the selected fixed-edge preset (`27 16` reads which, `27 1E` writes
    it), and then the scope is switched to Scroll-F, so the picture does not
    jump. A switch back on the radio's panel is undone, at most once per 2 s,
    and the preset (`27 16`) is asked again at that pace while its answer is
    missing, since the edges are never written before it is known. A radio
    that refuses the switch to Scroll-F or that read is left in its own mode
    for the display, unreported: asked again every 2 s, its refusal would
    flicker as a notice cleared by each sweep. Neighbouring band ranges
    share their ends; the dial on one belongs to the range it begins.
    The display's close gives the radio back the mode it had.
  - *The edges.* The scope then `canRecenter`: a scene's `follow` moves the
    window before the dial reaches its edge, where the radio would scroll it,
    and a pan past the sweep moves it; a span asked for is the edges' width.
    It says so only while Scroll-F holds, the preset is known and the dial
    is inside a band range: before the switch lands, after Scroll-F is
    refused, while the radio's panel has switched it back, or with the dial
    off every range, the sweep stays where the radio puts it, and a display
    keeps its window inside that sweep as it does for a scope the app
    cannot move.
    Edges are whole kHz, at most 1 MHz apart, and inside the band range of
    the operating frequency, numbered per model (`civScopeEdgeRanges`, pinned
    for the IC-705, IC-9700 and IC-905), with the dial a kHz inside them:
    Scroll-F scrolls edges that leave the dial out back over it, nowhere near
    the window they were placed for (observed on an IC-705), so a window
    panned past the dial gets what of it edges about the dial can cover, the
    rest drawn as filler. Each write is followed by selecting the same
    preset (`27 16 00 <n>`): the IC-705's current firmware stores edges
    written to the preset on screen without redrawing it until it is selected
    (observed: ACKed, the sweep unmoved), where the firmware before it drew
    them at once. A refusal of that selection is not the takeover's. Edges the radio
    shows already are not written again. A refused edge write is not
    reported, nor asked again:
    a radio sold for narrower bands refuses at their ends, and its own scroll
    still keeps the dial in view. A pan or zoom is said done only once edges
    went to the radio (`spanSetsEdges` in its capabilities marks a span as
    their width), so a window never runs off after a scope that did not
    move.

  The radio keeps the REF and edges it is left with, per band; on an IC-9700
  or IC-7850/7851 the Main and Sub scopes share REF. In every mode but centre
  a sweep's header carries its edges, Scroll-C's included.
- **A sweep is never an answer.** It repeats the scope's command byte, and the
  session's one-command-on-the-wire discipline frees the wire on an answer: a
  sweep taken as the answer to a pending scope read would release a burst the
  radio drops.
- The data output (`27 11`) is switched on with the display and off with it.
  The scope itself (`27 10`) is the radio's own screen, so it is turned off
  again only if the display turned it on. The output is sent again after the
  scope is turned on, because whether turning it on resets the output has not
  been pinned down.
- **Requires CAT at 115200 bps.** At fast speed the sweeps alone are ~15 kB a
  second over the network; on a much slower line they would leave little room
  for the VFO, the TX watch and the keyer. The network pairing has no line to
  budget, and the registry hands a driver no baud rate its transport has no
  field for — a node switched from serial to WiFi keeps the one it had in its
  config, and with it a meter cadence paced like a 19200 cable.

### Flex: mirrored through DAX IQ

This app is a non-GUI client bound to the GUI client that owns the slice.
Captured on a FLEX-6600 (4.2.20) with AetherSDR as that client:

- A bound client receives every `display pan`/`display waterfall` status and
  none of their FFT or waterfall packets.
- Its `display pan create` is answered with ids, but the pan belongs to the
  GUI client, brings a slice with it, and appears in the GUI client's window.
  Its data still goes there.
- DAX IQ does reach it. The connection (`flex_dax_iq.dart`) assigns a free
  channel (1–4) to the slice's pan — or uses the one it already has, which is
  then another client's to keep — opens `stream create type=dax_iq`, and each
  slice's scope computes the spectrum locally (`spectrum_fft.dart`,
  `flex_spectrum.dart`). The last display on the pan to close removes the
  stream and hands back a channel the connection assigned.
- **One stream a pan.** Every scope of the connection's on a pan draws the
  same stream, which runs at the widest rate they ask. Each stream draws on the
  radio's DAX IQ budget (16 units, a 192 kHz stream 8: RadioRoom, 4.3.16), so
  two of HaLo's slices on one pan would spend twice what one does, and a
  channel handed back by the first display to close would leave the other's
  with no IQ.
- **A free channel waits for every pan.** The radio describes every pan before
  it answers `sub pan all`, in no order, so a free channel is chosen only once
  that answer is in. Chosen as the slice's own pan was described, it could be
  one a pan described after already has, and the two pans' IQ would mix. A pan
  that already has a channel needs no such wait.
- The stream's status line arrives **before** the `stream create` reply, and
  carries its rate; it is held until the reply names the stream. A reply that
  arrives after the display stopped, or the slice moved pans, is handed
  straight back. A refused stream gives its channel back, says why, and is not
  asked for again until the display or the pan changes — pan statuses arrive
  several times a second.
- The DAX decimation filter rolls off the outer sixteenth of each side —
  measured, 30 dB down at the edge and flat a sixteenth in — so that much is
  cut, and the spans offered are the half-widths actually shown (±10.5, ±21,
  ±42, ±84 kHz for 24–192 kHz streams).
- The window is the app's to place (`SpectrumCapabilities.canRecenter`): a
  `SpectrumRequest.centerHz` sends `display pan set <pan> center=`, which a
  scene's `follow` uses. The IQ is centred on the slice's pan, so this moves
  the operator's SmartSDR panadapter too — one window, not two that disagree.
  The new centre is applied locally at once: the radio does not echo the
  change to the client that made it, and every sweep is placed by it. A
  refusal puts the old centre back, or every sweep after would be labelled
  where the IQ is not. The radio's answer applies it again — the latest move's
  only: a status the radio sent before taking the move (captured after a band
  change, FLEX-6600 4.3.16) arrives after it was recorded and would put back
  where the pan was.
- **A tune can move the pan, and the radio does not say so.** A slice tuned
  out of its pan takes the pan with it, and the client that tuned hears
  nothing of the move: after a jump to a spot every sweep would be drawn
  tens of kilohertz from its signals. So 300 ms after the last tune the radio took, the
  connection asks `sub pan all` again, which describes every pan in full
  before it answers (captured the same way): once a knob's run of tunes
  settles, not per step.
- **Nothing is drawn while the radio transmits.** The interlock speaks for the
  whole radio (`PTT_REQUESTED`, `TRANSMITTING`, `UNKEY_REQUESTED`), and while
  it does every pan's IQ is the transmitter bleeding into the receivers — a
  stream that kept arriving through an over on RadioRoom. Drawn, it is a band
  of solid color; folded into the noise floor, it leaves the display too dark
  for seconds after. The IQ is dropped until 300 ms after the interlock says
  the radio stopped, for packets still on their way, and the first transform
  after starts afresh; the gap is filled as for any scope that stops while
  keyed (§ Spectrum).

Mirroring shows the operator's own panadapter, which is what a logger beside
SmartSDR or AetherSDR wants. It is how HaLo draws a slice it follows on
another station; its own station's slices take the radio's FFT instead.

### Flex: the radio's FFT on HaLo's own station

A slice HaLo opens on its own station (§ One connection, several receivers)
comes with a panadapter HaLo owns, and the radio sends its FFT (VITA class
0x8003, the pan's id as the stream id) to the owner alone — so
`flex_pan_spectrum.dart` draws that, and spends no DAX IQ channel or IQ
budget on it. Captured on RadioRoom (FLEX-6600, 4.3.16):

- A sweep comes split across packets: each carries its start bin, its bin
  count, the bin size (2), the total bins and the frame index ahead of
  big-endian u16 values. A sweep is drawn once every bin of one frame
  index is in; one missing a packet is dropped, not drawn half empty.
- The values are rows of the pan's own window, row 0 at `max_dbm` and the
  last at `min_dbm` (`y_pixels` rows): converted, a level is dBm. A bin
  weaker than `min_dbm` comes one row past the last, `y_pixels` itself, and
  on a quiet band nearly every sweep has one: it is the floor. Only a row
  further down marks a sweep from before a height change, which is dropped.
- The pan is HaLo's alone, so it is shaped for HaLo: 2048 points, the
  radio's own resolution (a 2048th of the span; more points only
  interpolate, and the radio sends no more than 4096), 400 rows,
  and a fixed −150 to −10 dBm window, a third of a dB a row, scaled locally
  like every other radio's (§ Spectrum, `NoiseFloor`). The reference level
  stays local. The radio's waterfall tiles (0x8004) arrive too and are not
  used: HaLo draws its waterfall from the sweeps, as for every radio. Every
  pan carries a waterfall, 2400 to 3400 bins a line every 80 ms, a few
  hundred KiB/s for three pans, which a VPN tunnel cannot spare; the radio
  has no way to stop them. So each waterfall of a pan this connection owns
  is asked for `line_duration=1` once. The value is a speed, not a period:
  100 doubles the tiles, and 1 sends about a line a second. Another
  station's waterfalls are what its operator watches, and are left alone.
- The radio sends no status to the client that changed a pan; its answer
  to the command is the only word that the change took. A status already on
  its way still names the pan as it was, and a sweep in flight was made
  before the change, so sweeps are read by what the radio has said and
  answered, never by what HaLo has only asked. Read by HaLo's request, the
  radio's own window (below) puts a noise row near −120 dBm 8 dB low; read
  by statuses alone, the first pan a station gets (50 by 20) keeps reading
  as 20 rows tall while the radio sends 400, and every level lands twenty
  times too low. A refusal leaves what the radio last said.
- A sweep not as wide as the pan, or with a row past its last, is from
  before the pan took its shape and is dropped, not drawn; the scope's
  problem clears only for a sweep that is drawn. A pan the radio removes
  is said to be missing.
- The radio puts its own window (−135 to −40) back by itself, alongside a
  change of RF gain or preamp; HaLo asks for its own again whenever a status
  brings a different one.
- Width, speed and centre are the pan's own (`display pan set` `bandwidth=`,
  `fps=`, `center=`). The width and speed shown change at once, and go back
  on a refusal. The width and speed the displays asked for are kept and
  given to every pan as it is shaped, so one asked before the slice names
  its pan, or for a pan the slice has left, still arrives. Spans run ±1.5 to
  ±384 kHz, and follow the displays (`SpectrumCapabilities.autoSpan`): no
  other window changes with them.
- A display at another span than the slice's pan gets a pan of HaLo's own
  (`display pan create x=2048 y=400`, answered with the pan's id), centred
  on the slice until the display moves it, and removed (`display pan
  remove`) when the display closes or the slice leaves: the radio keeps a
  GUI client's pans for its next connection, so one left behind would come
  back at every connect. One closed before the radio answers is removed
  once it does. The radio tells the client that made it nothing, so the
  record of it starts empty and holds what HaLo's accepted sets say. A pan
  the radio will not make is a problem, which closes that sweep.
  On HaLo's own station a new pan comes with a new slice (it is how "New
  Slice" opens one: § HaLo's own station on a Flex), which HaLo removes
  (`slice remove`) as soon as it knows the slice is on that pan, whether its
  status comes before the answer to the pan (RadioRoom, 4.3.16) or after it.
  The pan and its FFT outlive the slice, and a recentre still moves it.
  Kept, the slice would take one of the radio's few receivers for every such
  display. Until it is gone it is none of HaLo's lettered slices and the
  picker does not offer it: the radio letters it like any of the station's,
  and a node waiting for a slice it closed would otherwise take it for its
  own. A slice of HaLo's on a pan the radio had not said of before the
  answer is held back the same way until the answer says which pan is the
  sweep's, and is then told to its node, which heard nothing of it
  meanwhile. So a sweep's pan is asked for only once the radio has answered
  `client gui`: asked for sooner, it would hold back the station's own
  slices, which the radio brings back before that answer. On a station the
  radio refused, a sweep is a problem, which closes it. The pans made are
  kept on the radio's entry (`flexSweepPans`) until the radio says each is
  removed, which it says to the client that removed it too. A connection
  that drops leaves them on the radio, which brings them back to the
  station's next connection and describes them before it answers `client
  gui`; then each that is still the station's with no slice in use on it is
  removed, and the list forgotten. A pan id the radio hands out again may by
  then be another station's pan or one of HaLo's slices', and neither is
  removed.

Several slices share a connection, and both ways keep one record of the
pans per connection, which every slice's scope on it reads:

- The connection subscribes to the pans (`sub pan all`) for the first
  slice wanting a display, and keeps the subscription for its life. The
  radio describes each pan in full once per subscription and sends only its
  changes after, so a slice that joins later starts from the record.
  Withdrawn when the last display closed, the radio would say nothing of a
  pan's changes until it described the pan again, and a display opened
  meanwhile, or as the two crossed, would act on what the record last said.
- The connection merges each status into the record once, before any
  scope reacts to it: merged by each in turn, a later scope would put back
  what an earlier one wrote in reacting.
- The radio sends the client that changed a pan nothing, and HaLo's slices
  share one client, so HaLo's own changes go into the record as well: a
  centre, a width or a shape the radio took, a DAX channel assigned or
  handed back. Kept to what each heard itself, a second slice on the pan
  would label its sweeps where the pan was, or take the same DAX channel.
  A change the radio takes is also told to every scope as a status would be,
  so another slice on the pan shows its new width and speed.
- Each UDP datagram goes to every slice's scope, so two slices on one pan
  both draw its FFT. A scope claims only its own pan's FFT; the connection's
  DAX IQ takes its streams' datagrams and hands each to every scope on the
  pan. A datagram neither claims goes to the meter codec.

### TCI: computed from the IQ stream

TCI defines no spectrum of its own, but it streams the receiver's IQ as binary frames on the same
WebSocket. `tci_spectrum.dart` asks for it with `IQ_SAMPLERATE` and `IQ_START:0`, and computes the
sweeps with `spectrum_fft.dart`, as the Flex does.

- **The rate is this client's own** (48, 96, 192 or 384 kHz), so the scope is `autoSpan`. The
  frames' own header says the rate, and that is what is used when the server refused the one
  asked for.
- **The spec does not say where the IQ is centred.** This takes it to be the receiver's `DDS`,
  the centre the spec gives a receiver. A `centerHz` request sets `DDS`, which moves the server's
  own panadapter too, and nothing is placed until the server answers with the `DDS` it took.
- **The edge trim is the Flex's sixteenth, not measured on any TCI server.**
- **A server that sends no IQ is said to.** Five seconds without a frame reports that. Thetis
  streams IQ over TCI from 2.10.3.13 on.

## SDR receivers

A receive-only SDR — an RTL-SDR or Nooelec NESDR, an SDRplay RSP, an Airspy —
as equipment of its own category (`kCategorySdr`), listed under Other
Equipment and offered only while `EXP SDR` is on (stored as `fall`; private,
so not listed in the Experiments screen). With it
off, a linked SDR already in the station draws nothing and the radio shows its
own scope; the scene's source reads the experiment live, as `readRadio` does,
so both follow a toggle together. It exists to be a spectrum source: it has no
VFO, nothing logs from it, and nothing tunes it but the app.

**It draws a radio's spectrum, not its own.** A radio's position picks it as
its `scope` ([station-model.md](station-model.md) § 5), in that set's Spectrum
From line, and it stays that radio's when another radio is Main. A new SDR is
the scope of the local radio in use. Under SO2R one SDR is never both sets'
scope: it follows one dial (`CatService.linkedRadioFor`), and the other radio
would draw the wrong band under its own. `CatService.spectrumNodeFor`
answers "where does this radio's spectrum come from" in one place, for the
scene control (`CatSpectrumSource`) and for `readRadio().spectrum` and
`setRadioSpectrum` alike: the picked SDR when there is one — it wins over the
radio's own scope, since picking it is the operator saying which picture they
want — otherwise the radio. An SDR the operator disconnected hands the radio
its own scope back; one that failed to connect does not, and says why, so the
picture does not swap each time a server comes and goes. The dial marker, overlays and a scene's `radio.`
values still read the radio, so no extension needs to know an SDR exists.

An extension may still name one (API 31): a scene band scope's `scope` takes an SDR's id, from the
`$core.scopes` system list, and draws its radio through that SDR, which follows the radio's dial
while the control is seen (`CatService.followSdr`); clicks tune the radio. `readRadio(id, {scope})`
and `setRadioSpectrum`'s `scope` read and set that SDR's scope, so a panel's levels and span are
the ones it draws. An SDR has one tuner, and the station's link holds it: a display asking for
another radio would otherwise retune the scope the operator picked for theirs. An SDR no position
picked follows the display that began asking last, and when it goes the one before it; a display
changing its radio keeps its place. A display whose SDR
follows another radio draws nothing and names that radio, but keeps its ask, so it has the SDR once
it is free; `readRadio`/`setRadioSpectrum` refuse the same scope, so a panel never moves a picture
drawn for another radio, and `setRadioSpectrum` refuses one no display draws yet, whose next display
would meet the panel's settings. `CatService.scopeWhyNot` is that rule, for the scene and the panel
calls alike; an SDR the operator Disconnected says so there rather than naming the radio whose
station link it still has. An ask lasts while its display is seen and is never stored: the SDR's saved
link is the station's. Only where SDRs are: with the experiment off, `$core.scopes` is empty and a
band scope naming one draws nothing, saying the SDR is not available.
An SDR no display has connected reports its spectrum as waiting (or the
reason it could not connect) rather than absent, so a panel that shows its control only for a radio with a spectrum
still shows the one display that connects it.

**A Flex as a scope.** A FlexRadio offers a scope for another radio's band, `<flex>/scope:follow`
(`CatService.flexFollowScopeOf`), beside the SDRs in a position's Spectrum From line and in
`$core.scopes`, under the same experiment; never for one of its own slices, which has a scope of its
own and could be the very slice taken to follow it, and a pane drawing one that way asks nothing of
it. It draws with one slice of HaLo's own station
(§ HaLo's own station on a Flex) that follows the linked radio's dial (`FlexScopeFollower`): the
highest-lettered of HaLo's slices that is free, D before B before A, since A is the one an operator is
likeliest to log on. Free is one rule (`stillFree`): no logging set works it, it is not the radio it
would follow, the operator has not Disconnected it, which taking it would undo, and the radio has not
closed it, which connects and never becomes a slice to tune. With none free it
opens one as "New Slice" does, unless the operator Disconnected one of HaLo's slices, since opening
connects HaLo's station; a radio that opens none is asked again only after 30 s, and meanwhile the
pane says which: it has no slice left, one of HaLo's slices is Disconnected, the Flex is not
connected, or it would not open one. No slice is taken while one is being opened: it is a free slice of the
station's before the open answers. A slice SmartSDR or a Maestro holds is never taken: retuning it would
move the operator's own screen. The slice is muted while it follows, as an SDR makes no sound, and it
follows the dial onto any band. Both wait until the radio has said which slice it is, before which
the radio drops them, and are sent again after a reconnect, the radio keeping a slice as it last was. A slice let go while it cannot be told is owed its mute, sent once it is ready and
followed by none, and kept as its earlier mute by the next to take it.
A slice whose connect fails is tried again every 30 s, its error on the pane meanwhile. It is wanted while its radio is connected and set A's or B's radio picks it, or a display
asks for it; a position of a radio no set works is kept for when one does, holds no slice, and links
the Flex to no radio. A Flex being removed counts as no scope from the start, its slice handed back
first: taken apart entry by entry, it would otherwise take each free slice as the one before goes. It is
let go 30 s after: a slice it found is left open with its mute as it was, one it opened is closed, and
one a set logs on by then is handed back, never closed; each is unmuted before any close, so one the
radio does not close is left as any other slice of the station's. As the app quits, before the radios
are let go, every slice is handed back unmuted and none is taken again; nothing is closed then, the
connection a close would go over closing too, so an opened slice is the first one taken next time.
Its drawing slice is `CatService.scopeNodeFor`, and that slice's dial marker, readings and clicks are
the linked radio's (`radioDrawnBy`). A display asks before anything draws, since the slice is taken
only once asked, and a Flex still taking or connecting one reads as waiting, as an SDR not yet
connected does. A set's radio whose picked Flex has no slice following it, or one that failed, draws
nothing of its own scope and says why on its panes (`flexPickProblem`), as a picked SDR that failed
does: its own scope is not the picture the operator chose, and would stream for nothing. Its panes
draw the Flex's scope's address meanwhile, no node, so they subscribe afresh once it can draw. `readRadio`
reads it as a spectrum with that problem, and `setRadioSpectrum` answers `disconnected`. A radio no
set works keeps its own scope.

**Two ways to wire one** (`sdrTuning`):

- *Its own antenna*: the app tunes it to the linked radio's dial and may place
  its window (`canRecenter`). In fixed mode it moves only when the dial leaves
  the window, so a panel's `follow` places it with margins and is not fought
  over; in center mode it sits on the dial, retuned at most four times a
  second. An upconverter's oscillator is a frequency offset added to what the
  device is told and never to a label.
- *The radio's IF output*: tuned once to the IF, and every sweep is relabelled
  around the dial, mirrored for an inverted IF. Its window is the radio
  mixer's, so it cannot be recentered.

The session reads the linked dial through its sink (`SdrSink.linkedVfoHz`) on
each sweep: a driver never reaches into app state, and a sweep is when the
dial is needed.

**Connected only while a display wants it.** An rtl_tcp server streams for as
long as a client holds it — megabytes a second, with no pause command — and
serves one client at a time, so an SDR held open idle wastes the link and
locks every other program on the station out of the dongle. The first display
connects it, it is let go a few seconds after the last one leaves, and a
failed connect or a drop is retried after a pause while a display waits. The
operator overrides both ways: their Connect keeps it connected with no
display, their Disconnect keeps it off. A release is neither.

**Why it dropped is what a display shows while it is retried.** A session
that cannot go on — a server it cannot use, a stream it can no longer read —
says why and closes the connection (`SdrSink.dropConnection`), which is then
retried like the server's own drop; a connection that ends with nothing said
reads as a server that is full, without a receiver, or out of reach, and a
connect that fails gives its own reason. `sdrConnectionProblem` keeps the
latest through the retries until a sweep is drawn, no display wants the SDR,
or the operator connects, disconnects or edits it: a server that fails the
same way on every try would otherwise read as one still being waited for,
flashing a wait between tries.
Nothing is held: a receiver plugged in or a server restarted is picked up on
the next try.

One function, `_settleSdr`, makes every one of those decisions, from the state
as it is when called — on a display arriving or leaving, at the end of every
connect and disconnect, and from its timers. While a connect, a release or an
edit of the SDR is under way it does nothing, and each settles it again as it
ends: a display that comes and goes before a connect has said `connecting`
would otherwise start a second one, which supersedes the first on a server
that takes one client. Any edit to an SDR's setup reconnects it, since the
session reads it all at the start. A network SDR's connects skip the
auto-connect crash mark, which guards a native open that can wedge the
process — a socket cannot; one on USB is such an open, so its connects are
marked like a radio's. Its IQ is kept out of the CAT
traffic log, which a few megabytes a second would fill in moments.

**The samples are mostly thrown away.** `SdrSpectrum` converts one FFT window
per sweep — a few thousand samples out of millions a second — and skips the
rest unread. After every retune or rate change it discards a tenth of a second
of IQ, which belongs to the old setting and drawn at the new one smears a
signal sideways. The DC spike every zero-IF receiver has is removed from the
middle bin, where the dial marker sits in center mode.

**rtl_tcp** (`rtl_tcp_driver.dart`) opens with `RTL0`, the tuner type and its
gain count, then streams unsigned 8-bit I/Q; commands are five bytes, never
answered. SDRplay's rsp_tcp speaks the same protocol. None of this has been
on the bench: the edge trim, the settle time and rsp_tcp's rates are
untested assumptions, and `equipment_models_sdr.dart` says so.

**SpyServer** (`spyserver_driver.dart`; the wire protocol, compiled from open
clients and captures of the official server, is
[spyserver-protocol.md](spyserver-protocol.md)) serves an Airspy, an Airspy
HF+ or an RTL-SDR, often over the internet, and computes the spectrum itself.
The app asks for that — 2048 bins of one byte, a few tens of kilobytes a
second — rather than IQ, with a narrow IQ alongside because the spectrum
alone arrives empty. The IQ is the narrowest the receiver offers, except from
a server older than 2.0.1920, which sends no spectrum below about 20 kS/s of
IQ: there it is the narrowest at or above that. `SdrSpectrum` takes those
finished sweeps (`serverSweeps`) through the same tuning and labelling as
computed ones, with nothing trimmed and the server's frame rate as its only
speed. The spans are halvings of the receiver's usable bandwidth, not its
sample rate.

The server never answers a setting; it clamps in silence. So the session
works out for itself where a window can go (`SdrTuner.tunable`) and the labels
use that: only the first client connected may retune the receiver, and every
other one can place its window only inside what the receiver already hears
and the server's operator allows, moved back inside when another client
retunes it. A dial no window can reach is said so (`spectrumSdrUnreachable`)
rather than drawn: an IF tap is never moved off the IF, and an independent
window clamped away from the dial would show a band the dial is not on.

Every way a session ends — a server with no receiver, or that is not a
SpyServer this speaks or never answers the hello, a stream out of step with
no marker to find the next message by, a stream that brings no sweep within
a ping interval or two — drops the connection with the reason, as above. Its
window is clamped the way the server clamps it, so a range narrower than the
window lands it on the top, far from a dial below. The server is silent while
its streams are off, so it is pinged every few seconds. The span rule, the
byte-to-dB scale, the receiver following the window, the spectator's bounds
and the IQ rate old servers need were measured against public servers from
2.0.1700 to 2.0.1922 ([spyserver-protocol.md](spyserver-protocol.md) §12).

**On this computer's USB** (`sdr_usb_driver.dart`, `sdr_usb_transport.dart`,
the `halo_sdr_usb` package), desktop only: an Airspy R2 or Mini, an Airspy
HF+, or an SDRplay RSP, as one more variant of the same model beside its
network one. The vendor libraries call back on threads of their own with
blocks of samples; each block goes into a ring in the package's C shim, and
the session reads the stretch written since its last read twenty times a
second, handing it to `SdrSpectrum` as a stream, which converts only the
windows it draws. So the 2.5–10 MS/s of an Airspy never cross into Dart, and
the spectrum is the same code an rtl_tcp server's is. A reader that falls
more than half the ring behind takes only the newest half, never samples the
receiver is overwriting. Everything that reaches the hardware — opening it,
starting, stopping, a rate change, a retune — runs on a worker isolate of the
receiver's own, in the order it was asked for: opening one enumerates USB or
talks to SDRplay's service, and a rate change restarts an Airspy's stream,
any of which would stall the UI. Reading the ring stays on the UI isolate,
being a lock and a copy; while a command is on its way, the receiver reads
as whatever was asked of it, so a restart for a new rate is not taken for a
receiver gone, and from its close on it reads as gone. The connection carries the open receiver to the
session (`SdrSink.usbDevice`) and no bytes; a receiver that stops, or sends
nothing for two seconds, is dropped with the reason, as a network SDR is,
and opened again while a display waits — so one plugged back in is picked up.
A rate change or a retune moves the reading past what is already in the ring:
the spectrum's settle is counted at the new rate, and a stretch sampled at a
wider one outlasts it. An HF+ hears nothing between its HF and VHF ports, 31
to 60 MHz, so a dial there reads as out of reach.

libairspy and libairspyhf (BSD-3) are compiled into the package, with one
change of ours that upstream lacks and a re-vendor must keep: a receiver's
lists of sample rates, sample-rate architectures and attenuation steps are
taken at most 64 entries long and never empty, each read into exactly the
buffer allocated for it, so a device cannot choose how much is allocated or
written past it. libusb
(LGPL-2.1) is a library of its own, so it can be replaced: a framework built
from the vendored source on macOS (`tool/build_libusb_macos.sh`, committed),
libusb's own release DLLs on Windows, the system's on Linux, where a build
machine without its development files builds without USB receivers rather
than failing. MSVC has no `pthread.h`; the few calls the Airspy libraries
make are mapped onto Win32 in `src/win32/pthread.h`. The macOS app carries
`com.apple.security.device.usb`.

SDRplay's API is proprietary and not shipped: the operator installs it with
SDRplay's software, and the package loads it at runtime — on Windows from
where SDRplay's installer records it, on Linux by its library name — with
declarations of our own written to the layout SDRplay publishes for API 3.x,
refusing any other major version. A signed, sandboxed macOS app may not load
a library it did not ship, so on a Mac an RSP connects through rsp_tcp, and
its USB variant says so. An HF+ and an RSP are left on their own AGC; an
Airspy R2 or Mini takes a linearity gain step.

None of this has met a receiver: it is tested against a fake receiver, and
the ring against a tone the package's host build writes.

An RTL-SDR has no USB path: librtlsdr is GPL-2.0, and a sandboxed macOS app
cannot load a copy the operator installed.

## GPS receivers

A USB GPS dongle or a serial puck — a VFAN UG-353, a GlobalSat BU-353, anything built on a u-blox
or SiRF chip — is a Station Configuration node of its own category, `gpsReceiver`, on the serial
transport. None of the desktop operating systems hands such a receiver's position to an app:
Windows' location service reads only receivers that ship a sensor driver for it, macOS's never reads
an external one, and Linux's GeoClue needs configuring by hand. Each shows up as a plain serial
port (`COM3`, `/dev/cu.usbmodem…`, `/dev/ttyACM0`), which the CAT layer already knows how to open
on every desktop platform, on Android, and through Web Serial in a Chromium browser.

**The wire is NMEA 0183** (`drivers/nmea_codec.dart`, one parse per line): a receiver streams text
sentences once a second from the moment the port opens, and the session only listens. Two sentences are read, GGA
and RMC, from any talker — a multi-constellation receiver reports its combined fix as `GN`, not
`GP`. GGA's quality 0 and RMC's status `V` are "no fix", reported as a reading with no position
rather than as silence: a receiver indoors is still there, and says so every second. A receiver
claiming a fix whose position does not read is dropped instead — reported as "searching", it would
send the operator outdoors for a fix the receiver already has. A sentence without a matching
checksum is dropped, since a lost digit moves the station hundreds of kilometres, and every
receiver sends one. Every well-formed sentence counts as the receiver being alive, GSV and GSA
included; a device on the wrong port printing lines of its own goes "not responding".

**Accuracy is the receiver's HDOP times 5 m** (`gpsRangeErrorMetres`), two HDOP for a receiver that
has not said. Conservative on purpose: the setup sheet keeps the most accurate fix it sees and
refuses one vaguer than 500 m ([locations.md](locations.md)), so a receiver claiming better than
it is would outrank a fix that really was. A receiver that sends GGA is read from GGA alone: RMC
carries no HDOP, and reading both would report twice a second, the RMC with the previous second's
satellites. RMC answers only for a receiver set to send nothing else.

**Which source places the station is the station's pick, not a radio's** (`cat_gps.dart`). With
a receiver configured, Current Configuration shows a row for it under both logging sets, shaped
like a radio's — the picker, the GPS glyph, the source in use with its fix, and its plug — offering
each receiver and the operating system's own service, named as the operator knows it on that
platform ("Windows Location Services", "macOS Location Services"…). Unanswered, the first receiver is picked, and
the newest receiver set up takes over from an earlier pick, the operating system included —
setting one up is the operator saying where the fix should come from. The picked receiver is an
automatic connection target, like the radio in use, and the only one kept connected: picking
another source, or setting up a new receiver, lets the old one go (not as the operator's
Disconnect), so its serial port is free for gpsd or another program; the new pick is connected
at once, even one the operator had disconnected (picking it is asking for it), and removing the
picked one connects whichever takes over.

**A connected receiver outranks the operating system rather than backing it up.**
`GpsReceiverFeed` hands the picked receiver's state to `LocationService.setReceiver`, which closes
the OS stream and stops asking for its permission while one is set. Connected with no fix reads
`determining`: falling back to the OS there would put a Wi-Fi estimate on screen every time the
receiver is indoors. A receiver that is not connected, or has gone quiet behind a port still open,
is no receiver, and the operating system answers again — unplugged, or not reconnected after a web
page load (the web reconnects nothing on its own), it would otherwise leave the station unlocated
with a working location service right there. That return opens the OS stream without asking for
permission: it is the receiver going, not the operator asking for a fix, and the listener may be
peer sharing, which never prompts. The stale mark clears the reading, so the first sentence after
a silence cannot serve the old fix as new, and an `available` from a receiver is always a live
one: the setup sheet's capture rule holds unchanged. The Location screen names the receiver its fix
comes from.

**Readings are filtered where they arrive** (`gpsReadingSupersedes`, in `onGps`): a fix gained or
lost, a move of 50 m — the OS stream's own `distanceFilter` — a more accurate fix wherever it is,
or a search's satellite count changing. A receiver standing still wanders a few metres every
second, and each report would wake every listener of the station, re-run the nearby search and go
out to paired devices; accuracy counts so the setup sheet still sees a receiver's fix improve as it
settles.

Android offers receivers too, through USB OTG like a radio's serial cable, and one picked there
replaces the phone's own GPS, by the same rule. iOS has no serial transport, so a receiver there is
one reached over the network, below.

### Over the network, and gpsd

The same NMEA session reads a receiver that is not plugged in here, two ways, as two more pairings
of the GPS Receiver entry. **TCP** connects to a port that serves NMEA — a phone app sharing its
GPS, a serial server with the receiver on it — prefilled with NMEA's registered port, 10110, and
storing it under `tcpPort`, since `port` is the serial device's path. **UDP** is for a sender that
pushes datagrams instead: `UdpListenTransport` (`transports/udp_listen_transport*.dart`) binds a
port here, 10110 again, takes every datagram from any sender — the phone is whatever address the
network gave it today, and the operator has no host to name — and sends nothing back. The port is
not shared (`reuseAddress: false`): a datagram reaches one of the sockets sharing a port, so a
chart plotter listening beside it would take some of the fixes. Held, the bind fails and says so,
after a few tries a tenth of a second apart, since this node's own socket closed on a reconnect is
released only after `close` returns. One way round it cannot be stopped: on Windows, a program
binding after this one with `SO_REUSEADDR` takes the port over, since Dart has no exclusive bind,
and the receiver then reads as gone quiet. Any other bind failure, and a port outside 1–65535
(`0` would bind any port, connect, and hear nothing ever), is worded as the port with the OS's own
detail rather than as a network that cannot be reached. Neither has sockets on the web.

A sender pushing datagrams may end each without a line ending, so the session ends a sentence at
the `$` starting the next as well as at a line ending; such a datagram's last sentence waits for the
next one. It decodes Latin-1, which takes every byte, and keeps no more than 4 KB waiting for an
end.

**gpsd** is an entry of its own (`drivers/gpsd_driver.dart`), on `localhost:2947` by default:
most Linux machines run it for a plugged-in receiver, and then it holds the device, so nothing else
can open the port. On connect the session asks for the receiver's NMEA
(`?WATCH={"enable":true,"nmea":true}`), which gpsd writes for a receiver speaking a binary protocol
of its own too, and reads it with the NMEA session unchanged — accuracy stays HDOP × 5 m rather
than gpsd's own error estimate, one parser rather than two. Of gpsd's own JSON it reads only what
the NMEA cannot say, which would otherwise read as a receiver gone quiet: DEVICES with none listed
(gpsd has no receiver), and ERROR (gpsd refused what it was asked), both shown on the row. gpsd
sends DEVICES only when asked, so a DEVICE — a receiver plugged in or pulled out later — asks again,
and NMEA arriving at all clears "no receiver", since gpsd relays nothing else. The `$` that ends a
sentence does not split a line opening with `{`, whose JSON strings may hold one.

**Connected and nothing heard is not "searching".** A receiver without a fix still reports one
every second, so the row says "Waiting for NMEA data" until the first GGA or RMC: a firewall, a
sender aimed at another address or port, a port that is not NMEA. And the picked receiver is
dropped and reconnected when it goes silent, as a radio is (`_armSilentDrop`): it talks every
second, and a phone that went to sleep while sharing over TCP leaves a half-open socket nothing
else would ever close.

## MIDI controllers

Behind `EXP MIDI` (private). A knob box, DJ controller or footswitch is a Station Configuration
node of its own category, `midiController`, whose controls drive Radio A and — while SO2R is on —
Radio B: VFO coarse and fine encoders, PTT, power, keyer speed, band up and down, next mode, the
passband's two edges, F1–F8 and Stop.

**Nothing in CAT connects it.** Its transport is `none`, like an antenna's or a key's;
`MidiService` (`app/lib/services/midi/`) binds its device and feeds a `MidiController`, which acts
through `MidiStation`. That is the same path a panel takes (`PanelRadioService`): Radio A through
`vfoA` and Radio B through `vfoB` — so the logging fields follow the knob and Smart VFO Snap
settles it (`VfoOrigin.dial`) — and PTT through the app's own latch, so SO2R's one-radio-on-the-air
rule and `CatPtt`'s timeout hold for a footswitch as for the PTT key. F1–F8 go to the operation in
front (`CatKeying.messageKeyRequests`), which keys them exactly as its function keys do, rendered
against its draft. Nothing asks the platform for MIDI until the experiment is on and a controller
node exists: on the web that first ask is a permission prompt.

**The node's config is edited in its own pane** (`midi_controller_pane.dart`), not the equipment
form. Learn writes the mapping the moment a control moves, and the form saves back the config it
was opened with, which would undo it. The device is stored by NAME: an id is the platform's own and
does not survive a replug everywhere.

What the controller does that a keyboard does not:

- **Coalescing.** An encoder can send hundreds of messages a second and each target costs a CAT
  command, so ticks and fader values are summed per target and applied every 40 ms — one tune per
  radio however many of its knobs turned, coarse then fine, each snapped to its own step's grid.
- **A hold against lagging echoes.** Nothing in CatService holds a dial move's echo (only a band
  pick has one, `catBandPickGrace`), so a radio whose poll lags a fast knob writes an older
  frequency back into `vfoA`. Stepping from that would walk the dial backwards, so for
  `midiHoldMillis` after a tune the controller steps from what it sent rather than from the VFO —
  but only while the VFO shows a frequency the knob sent (or started from). One it never sent is a
  change made elsewhere, a spot clicked or the radio's own dial, and the next step builds on it
  rather than tuning back. Keyer speed and the passband hold the same way.
- **Safety.** A device that disappears takes its key with it; Learn releases what the controller
  keyed before it starts swallowing messages; a toggle press never takes over a key something else
  put down, and once the controller's own key is dropped elsewhere (Escape, the timeout) its release
  leaves alone whatever keys that radio next; PTT keys only in a Phone mode; a Digital mode is never
  tuned. Removing the node closes its device.

A control the controller maps to nothing can still press a Keyboard Shortcuts command bound to
it ([keyboard-shortcuts.md § MIDI](keyboard-shortcuts.md#midi)); the controller's own mapping
wins where both name a control.

**AF gain, RF gain and mute** are a session capability of their own, `ReceiveLevelSession`: each
level 0…1 of the radio's range, write-only — nothing reads one back, so the radio's own knob is
not followed. Each driver says which of the three it takes, and only where the command and its
range are known for the whole entry:

| Driver | AF | RF | Mute |
|---|---|---|---|
| Hamlib rigctld | `L AF` | `L RF` | `U MUTE` |
| flrig | `rig.set_volume` (0–100) | `rig.set_rfgain` (0–100) | — |
| Icom CI-V | `0x14 01` (0–255) | `0x14 02` (0–255) | — |
| Yaesu ASCII (FT-450 … FTX-1) | `AG0` (000–255) | `RG0` (000–255) | — |
| Kenwood TS-590SG, TS-480 (`receiveLevels` pin) | `AG0` (000–255) | `RG` (000–255) | — |
| FlexRadio | slice `audio_level` (0–100) | — (the panadapter's, per model) | slice `audio_mute` |

The Elecraft line, the K4, the Lab599 radios and the QRP Labs radios answer `AG` and `RG` on
ranges of their own, so the Kenwood driver sends them neither until an entry pins one. Where a
radio has no mute, the controller's Mute takes the AF gain to zero and back to where the
controller last set it — so it waits for the AF control to have moved once — and moving the AF
gain ends it.

Not here yet: Bluetooth MIDI beyond what the
OS already presents as a MIDI device (macOS and iOS through CoreMIDI) — `flutter_midi_command`'s BLE
companion runs its own universal_ble scans, which `BleScanCoordinator` forbids; and MIDI output
(LEDs, motor faders).

## Where this is going

Shipped: the type registry, the TCP transport, the FlexRadio driver, UDP discovery, a Station
Configuration panel that finds a radio and connects to it, and the VFO wired in both directions.

### Reconnecting at launch

The designated radio is reconnected on launch, with a couple of retries — the radio may still be
powering up, or the WiFi still associating. It gives up quietly after those rather than nagging;
Settings is always there.

The retry never fights the operator, and that is the whole design. app-polo's auto-reconnect was the
source of all four of its connection races, because it could not tell "the connect failed" from
"someone else took this over". So `_connect` returns an outcome — connected, failed,
**superseded** or **held** — and the loop stops dead on anything but a failure. It also checks before each
attempt whether the node is already connected *or mid-connect*, so a Connect that lands between
retries ends the loop instead of being stomped on. Both cases have tests.

And it never repeats a connect that killed the previous launch. A connect that blocks the isolate
that pumps the UI (synchronous FFI, a plugin waiting on the platform thread; a desktop serial port
cannot, § A port that stops answering) does not fail: it stops the launch dead, before any window
appears, which on Windows leaves the single-instance guard handing every later launch to
a corpse (HALO-525). So every automatic connect writes the node down before it makes the call and
erases it when the call returns; a launch that finds a mark still standing leaves that node alone,
reports it as **held**, and says so in a notice naming the rig. Only a Connect the operator pressed
lifts a hold — a launch that cleared its own would merely take turns, hanging and starting, which
nobody could tell from a random fault. See `services/cat/auto_connect_guard.dart`.

**Quitting disconnects every radio**, side by side with the app's other connections (peer sync,
the cluster, the CAT servers), and before the database closes (`services/app_exit.dart`). An Icom
that is never told its session ended keeps holding it, and refuses the next connect until it times
out. On the desktop the app waits for the disconnects, but only if the quit asks it to: Windows
asks only when it counts the closing window as the process's last top-level one, and it counts
windows that plugins create, so the runner asks the app itself about a close the engine let
through (`windowClosing`). On Android and iOS nothing waits: `detached` is best effort, and an app
killed in the background disconnects nothing.

The connect itself, and the shutdown at quit, run under a watchdog isolate
(`services/hang_watchdog.dart`). The mark keeps the *next* launch out of a call that does not return; the
watchdog ends the process stuck *in* one, so that there is a next launch rather than a corpse
holding the window. It measures silence from a heartbeat, not elapsed time on the call, so a
connect waiting out a TCP timeout or a keychain prompt is never mistaken for a wedged isolate.

Not shipped: reconnect after a live connection drops mid-session. That one needs a backoff and a
superseded sentinel of its own, or a retry storm ends up fighting the user.

Next, in order:

1. **Hardening** — the manager-level staleness watchdog exists (`catStaleAfter`, `_noteAlive`);
   what each push-only driver still hand-rolls is the probe that feeds it (the Antenna Genius
   10 s resync, the FlexRadio 25 s ping). The remaining step is the manager driving that probe
   for sessions with a null `expectedUpdateInterval`, at which point `reportAlive` and the
   per-driver timers go — not before, or the idle-Flex flicker comes back. Also: reconnect with a
   superseded sentinel.
2. **A second driver for breadth** — Hamlib `rigctld` over TCP. Same transport, a completely
   different protocol, so it is what actually validates the driver abstraction, and it buys
   hundreds of radios for one codec.
3. **Desktop serial**, then the rest of the data model — ports, port-to-port connections, and named
   station configurations.

Deliberately *not* on that ladder until something needs them: boot auto-reconnect (the source of
every one of polo's connection races), BLE, Bluetooth Classic, and iOS.

### IC-705 over WiFi: SOLVED, with one robustness gap

Bench session 2026-07-29 with a real IC-705, `app/tool/ic705_spike.dart` (dist-only: the tool and its capture are a photograph of one bench, so the publish filter drops both). **A complete CI-V exchange
over WiFi now works** — connect, login, auth, stream request, serial open, read frequency, decode —
in **292 ms**, returning the radio's true frequency. app-polo never reached this and deleted its
attempt; the protocol is no longer the unknown.

The breakthrough came from capturing wfview's traffic. To be precise about the boundary: **the wire
protocol is a fact about the radio, not wfview's copyrightable expression**, so observing packets is
clean-room. wfview's *source* was not read for any of this; it is GPLv3 and this codebase is
MPL-2.0, so it may be read for the facts of a format, never copied (the transmit audio packet, in
§ The computer's voice keyer, is the one fact taken that way).

**Five bugs, four of which app-polo also had:**

1. **The `0x90` stream request must name OUR OWN local ports**, not 50002/50003. polo sent the
   radio's own port numbers back at it, which told the radio to send CI-V to itself. This is the
   whole of the "serial stream alive, no payload" symptom, in both implementations.
2. **The audio fields cannot be zeroed.** A real bound audio port and a real sample rate (48000) are
   required or the radio rejects the request — it answers `0x50` with `ffff` at offset 56 instead of
   echoing its ports. The socket is bound at every connect and read only once the voice keyer opens
   its session (§ The computer's voice keyer).
3. **The answer to our request is an `0x50`, not a `0x90`.** The radio also sends a `0x90`, but
   afterwards and unprompted. Waiting for the `0x90` times out on a request that was already
   accepted.
4. **The CI-V controller address is `0xE1`**, not the `0xE0` a PC conventionally uses on a wire.
   polo's removal commit credits a wrong controller address as a bug it found on hardware and lost.
5. **The serial-open magic byte is `0x04`**, not `0x05` — polo's other lost fix.

Plus two of our own: **the local session ID derives from the local PORT alone**, little-endian in the
top half (control port `0xFCC2` → SID `c2fc0000`), not from the IP; and **idle packets must share the
outer sequence counter** rather than all sending zero.

**Session release — the "inconsistent run to run" mystery, solved.** wfview sends a `0x40` auth
packet with **magic `0x01` — a logout — immediately before the control disconnect**, and the radio
acknowledges it. Without that the radio keeps the login alive and refuses every later login. That is
the entire symptom that killed polo's attempt, and polo never diagnosed it: its transport built a
disconnect packet it never called, and never had a logout at all.

**The remaining gap:** the gate is 10 consecutive cold starts and we reach **1/10**. A single
connection is fast and correct; back-to-back reconnects still fail at login roughly nine times in
ten. The logout is sent and acknowledged, so the radio needs either more settling time than the
spike's one-second gap, or something further in the teardown. This is a robustness problem with a
known mechanism, not an unknown protocol — a very different position from where polo stopped.

**Also established:** the radio IS discoverable. polo's transport says there is no known beacon and
callers should offer manual entry — but a **unicast `pkt3` sweep of the subnet** finds it instantly
and it answers with a valid `pkt4`.

`docs/design/ic705-spike-capture.log` holds an annotated exchange (dist-only, as above).

### The LAN-port Icoms: the IC-705's protocol, unproven on them

The IC-7300 MK2, IC-7610, IC-7760, IC-9700, IC-905, IC-7850 and IC-7851 are listed with the same
RS-BA1 server function as the IC-705 in Icom's RS-BA1 guide (A7463-2EX-8), and each has a network
variant on the same transport. None has been connected. Each pins the network controller address
0xE1 and prefills its factory CI-V address — a prefill rather than the IC-705's pinned A4, because
CI-V ADDRESS is in each radio's menu and nothing shows the network ignores it.

Every network entry, the IC-705's included, takes the radio's **Control Port** and **Serial Port**
(UDP) as fields named after the radio's own menu, prefilled with the factory 50001 and 50002. Both
can be changed on the radio, and a radio reached from outside its network is forwarded to on
whatever ports the router gives it. A node saved without them connects on the factory port, which is
what every such node always did; in the editor, a cleared or unparseable port, a fractional one and
the same port for both are refused rather than replaced by a guess. The list row names the control port only
when it is not 50001, so two radios behind one router read differently. The audio port is not a
field: the radio's is addressed only for transmit audio, at the factory 50003, and the one the
stream request names is our own.

The radio names itself. Its unsolicited `0xa8` carries, after the stream token at 66, a 32-byte
zero-padded name at 82 (`IC-705` on the capture; then `ICOM_VAUDIO` at 114 and the CI-V address
at 148), and the `0x90` stream request sends that name back in the same field. So nothing
hardcodes a model name, and a renamed radio is still named the way it named itself.

What would break first, from what only the IC-705 has shown:

- **The capabilities layout.** Read at the IC-705's offsets. The packet is matched by type 0 and a
  length header that agrees with the datagram, at 168 bytes or more — its first byte, `a8`, IS the
  length, so a match on it would take only 168. What is read (length, name, CI-V byte) goes to the
  log, the one trace of a layout that differs.
- **A scope sweep over the network** was seen as one division on the IC-705. Icom's IC-7850/7851
  firmware notes say a sweep's fifteen divisions arrive together over the LAN, which
  `CivScopeAssembler` reassembles like a serial radio's.
- **The IC-905's 10 GHz band** takes six-byte frequencies (its CI-V guide, A7711-9EX-2:
  "When the 10 GHz band is selected, the number of digits is 12"). `encodeBcdFrequency` writes six
  from 10 GHz up. The sweep header's frequencies are six bytes there too, and the assembler reads
  five, so from 10 GHz up the session draws no sweep and says the band cannot be shown. Whether the
  header's second frequency also grows is not in the guide.

### Known, not fixed here

- **`parseFreq` misreads sub-MHz frequencies.** `fmtFreqInput(475.5)` gives `"475.5"`, which
  `parseFreq` reads back as 475500 kHz, because of its "a decimal point below 1000 means MHz"
  heuristic. That makes 630 m (472–479 kHz) and 2190 m (135.7–137.8 kHz) round-trip wrong. It is
  pre-existing and equally reachable by typing, but a CAT-connected radio on those bands would hit
  it without anyone typing anything.
- **`spots_panel`'s recompute is NOT unconditional** — an earlier draft of this document said it
  was, and that was wrong. It already returns early when band and mode are both unchanged. What is
  true is that the merge pipeline behind it is uncached and roughly quadratic, so it is expensive
  whenever it *does* run. That is independent of CAT.
- **`RadioService` and `CatService` are never disposed** — both are `late final` on `HaLoServices`,
  which has no `dispose()`. Their timers and listeners live for the process. Harmless for
  process-lifetime services, but it means neither can own anything that must be torn down.
