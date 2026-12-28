# Radio control

An extension reads and commands the operator's local radios through host
calls: what a radio reports, setting its frequency, mode, power and more,
keying it, running its scope, reading what the app's modems hear on it,
and, with the operator's leave, any command in its own protocol. The station's antenna switches and rotators come under
the same capabilities. A [panel scene](scenes.md) is the usual place for them,
and its `spectrum` control and radio values draw from the same radio.

## Capabilities

The radio calls are manifest capabilities, refused unless declared and shown
to the operator at install:

- **`requiresRadioRead`** allows `host.listRadios()` and `host.readRadio()`,
  a scene's `spectrum` control and `radio` values, and a panel's `radio`
  trigger; from API 23, `host.listEquipment()` and the `equipment` trigger;
  from API 35, `host.modems.open()`.
- **`requiresRadioWrite`** allows `host.setRadio()`,
  `host.setRadioConnection()` and `host.setRadioSpectrum()`, and
  transmitting with `host.sendRadioCw()`, `host.playRadioVoice()`,
  `host.setRadioPtt()` and `host.stopRadioTransmit()`; from API 23,
  `host.setAntenna()`, `host.setRotator()` and `host.stopRotator()`; from
  API 35, a modem's `transmit()`. Implies read, since a command answers with the radio's state.
- **`requiresRadioRaw`** (extension API 11) also allows
  `host.sendRadioRaw()`, any command in the radio's own protocol. Implies
  write.

An undeclared call rejects rather than answering null. A capability belongs
to the bundle that declared it and to the sub-extensions it defines under
its own key; a separately installed bundle never inherits one through its
name.

## Reading a radio

`host.listRadios()` lists the configured local transceivers.
`host.readRadio(id?)` answers a local radio's state, or `null` on a host
without this API. `id` is a radio's `id`, or from API 19 `A` or `B` for the
radio a logging set works: `A` the logging radio, `B` SO2R's Radio B, whose
answer has every field empty while there is none. Omitted, the logging radio.

- `frequency` (Hz), `mode`, the connection state, `power`, the transmit
  state. While the radio is live, the frequency is where the app has it: a
  tune set through the app shows there from the moment it is accepted,
  ahead of the radio's report of it.
- `meters`: `signalDbm`, `powerOut`, `swr`, `alc`, `supplyVolts` and
  `compression` (dB, API 23), each only while its driver has a fresh
  reading. `signalDbm` is receive power in whole dBm, refreshed a few times
  a second, expiring two seconds after the last reading. A scene that only draws meters reads them as radio values
  instead, at the radio's rate. The answer never substitutes the app's
  manually entered VFO for a reading the radio did not give.
- `spectrum`: the scope, below.

Extension API 7 adds to the answer:

- `maxWatts`: the model's rated output, where the app knows it; `modes`:
  what `setRadio` accepts for this radio, in its order.
- `tuner`: `inline`, `bypassed`, `tuning` or `failed`; `null` for a radio
  without one or whose driver cannot read it. `canStartTune` (API 9): the
  radio starts a tune apart from putting its tuner in line; false on a radio
  whose in-line already is the tune, and wherever `tuner` is null.
- `passband`: `{ lowHz, highHz }`, the receive filter's edges from the tuned
  frequency as the radio shows them (`100`…`2800` in USB, `-2800`…`-100` in
  LSB, around zero in CW), or `null` where its driver cannot read it.
- `ritXit` (API 36): `{ rit, xit, ritHz, xitHz, shared }`, the radio's
  clarifiers: whether RIT (where it listens) and XIT (where it transmits)
  are on, and each one's offset in Hz from the tuned frequency. `shared`
  means one offset serves both, as on most radios, and the two are the same.
  `canSwitchRit` and `canSwitchXit` say whether the app can switch each one;
  a switch the radio's CAT cannot throw shows as the radio reports it.
  `null` where its driver cannot read them.
- `antennas`: `{ rxPorts, txPorts, rx, tx, separate }`, the radio's ports by
  its own names and which it uses, or `null` where its driver cannot read
  them; `separate` means it picks receive and transmit independently,
  otherwise one port serves both.
- `keying`: what the app keys with, while this is the logging radio,
  connected: `canKeyCw`, `cwSending`,
  `keyerSpeedWpm` (the key's own report, `null` before it has given one),
  `keyerSpeedRange`, `canPtt`, `ptt` (whether the app's own latch holds the
  transmitter) and `voiceMemories` (`[{ number, label }]`, empty for a radio
  that plays none). `null` otherwise.
- `lastTransmission`: `{ swrAverage, endedAtMillis }` for the last
  transmission the radio finished since the app started, or `null`.
  `swrAverage` averages the readings taken with RF out and is `null` when
  there were none; `endedAtMillis` is real time, to compare with
  `clock.realNowMillis`.

Extension API 19 adds:

- `set`: `A` for the logging radio, `B` for SO2R's Radio B, `null` for a
  radio no logging set works.
- `opStyle`: how that set is working it, `run` (calling CQ on a frequency of
  its own) or `normal` (anything else: search and pounce, which the app
  labels S&P, and the default), `null` where `set` is. It is the style each
  new contact records as `opStyle`, and it moves with the operator: message 1
  keyed is `run`, and so is a self-spot, unless its comment starts with QRT,
  which is `normal`; leaving the run frequency, or picking a spot, is
  `normal`; coming back to it within three minutes is `run` again. The `RUN` and
  `SNP` commands set it outright. It is `null` too while the operator does
  not track styles: the setting is Never, or When using a Keyer in an
  operation where they have neither keyed a message nor picked a style.
  From extension API 34 it is `split` while the set is working split,
  transmitting elsewhere than it listens, whether or not styles are tracked;
  an extension built for an older level is told `normal` then.
- `reportedFrequencyHz`: the frequency the radio itself last reported.
  It trails `frequencyHz` after a tune until the radio reports it there.
  If the radio reports something else and keeps to it past a hold, about
  one and a half seconds and longer on a radio slow to answer, that report
  becomes `frequencyHz` too: a radio that refused or rounded the tune is
  where it says.

Extension API 31 adds `operating`: true for the radio of the set the
operator is in, which under SO2R is the set the keyboard is in, and
otherwise the logging radio; false for every other. It is the radio a
station-wide control, a map or a switch, can take a click to be for.

Logical receivers keep separate `id`s. When several share a physical radio
the answer may also carry `deviceId`, an opaque string shared by those
receivers, and `channel: { key, label }` (`main` or `sub` on a radio with
two receivers, the label localized); use them to group receiver choices.
Commands and spectrum controls still address the receiver's `id`, never
`deviceId`.

## Addressing by role

Extension API 35. Every call that takes an `id`, and a command's `selection`
and a read's `scope`, also takes an address that names a piece of equipment by
its role in the station.
The host works the address out at each call, so an extension written for
"the second rotator" or "set B's radio" follows the operator's setup as it
changes and works on another station:

| Address | Names |
| --- | --- |
| `set:A`, `set:B`, `set` | The radio a logging set works; a bare `set` is the set the operator is in |
| `set:A/key`, `set:B/antenna` | What that set's position picked: `rx`, `tx` (its radio), `rx2`, `scope`, `key`, `antenna` (also `tx/antenna`), `rx/antenna`, `rotator` (the one turning the set's antenna) |
| `position:1`, `position:2/key` | The same, for the operator's positions in their order |
| `operator/controller` | What belongs to the operator: `controller` (the SO2R switcher), `microphone`, `headphones`, `mixer` |
| `rotator#1`, `radio#2`, `switch#1` | The nth piece of equipment of a kind, in the order the operator lists it: `radio`, `rotator`, `switch` (an antenna switch), `amplifier`, `keyer`, `scope` (an SDR) |
| `tag:tower`, `tag:rotA` | The equipment the operator gave that tag |

A radio command whose `id` is an address and that has no `selection` goes to
the radio the address names now, so `host.setRadio({ id: "set:B", frequencyHz })`
tunes Radio B without a read first.

An address that names nothing on this station is answered as a device that
is not there: a read with every field empty, a radio command `changed`, an
equipment command `invalid`. It never reaches another device. `rotator#3` on
a station with two rotators is not the second, and `set:B` while SO2R is off
keys nothing. A tag on several pieces of equipment names, in a call that
takes one id, the first of the kind that call takes: `tag:tower` on a radio
and a rotator is the rotator to `setRotator` and the radio to `readRadio`. A
`scope` that names a radio's own scope, `set/scope` with no SDR picked, is the
radio's own, as an omitted one is.

A tag is an identifier: a letter, then letters, digits or `_`, up to 32,
matched exactly. Station Configuration offers the operator no way to set
them, so a station usually has none: an address by tag is for a station
that has them, never the only way your extension finds a device.
`listRadios()` and `listEquipment()` answer each one's `tags`.

`A` and `B` alone stay what they are to a read: the radio of that set.

## Setting a radio

`host.setRadio({ id, selection?, ...settings })` sets any of these through
the app's own radio service. API 7.

- `frequencyHz`; `dial: true` says it comes from an on-screen dial turning
  rather than a typed target, and on the logging radio the app settles it as
  it would the radio's own knob. Sent without a `mode`, a move into another
  part of the band plan may change the mode to match, as the operator's
  settings say.
- `mode`: one of `modes`. Send it beside a frequency that has a mode of its
  own, such as a spot's, even when the radio is in it already.
- `powerWatts`: up to `maxWatts` where stated. On the logging radio it goes
  through the app's VFO, so it is the power the next contact logs.
- `keyerSpeedWpm`: the logging radio's keyer, which clamps to its range;
  `keying.keyerSpeedWpm` says what it took.
- `tunerInline`: puts the antenna tuner in line or bypasses it. On a radio
  whose tuner has no other way in, in line is a tune, a carrier on the air;
  other radios switch it without transmitting.
- `startTune: true` (API 9): starts a tune, a carrier on the air until the
  tuner settles, read back through `tuner` as `tuning`. **Only for an
  operator's explicit press**; never on a hook's own initiative. It goes
  alone: in the same call as any other setting it is `invalid`, and it is
  `unsupported` where `canStartTune` is false. It is the radio's own tune,
  not one of the keying calls below, so it reaches whichever radio the panel
  shows. A start while one is running is ignored, and
  `stopRadioTransmit` (or Escape) ends a tune the app started.
- `passband`: `{ lowHz, highHz }`, as `passband` reports it. A radio that
  sets only a width from a table takes the nearest, keeping its own shift;
  read the result back from `passband`. It applies to the mode the radio is
  in, and a call that also changes `mode` is `invalid`.
- `antenna`: `{ rx?, tx? }`, ports from `antennas`; without `separate`,
  either names the one port and two different ones are `invalid`. An `rx`
  naming the `tx` asked for in the same call is taken even where `rxPorts`
  does not list it yet.
- `ritXit` (API 36): `{ rit?, xit?, ritHz?, xitHz? }`, any of the four:
  `rit` and `xit` switch each clarifier, `ritHz` and `xitHz` are offsets in
  whole Hz, up to ±9999. Where `shared`, either offset sets the radio's one,
  and two different ones are `invalid`. A switch whose `canSwitchRit` or
  `canSwitchXit` is false is `unsupported`. A radio with less range clamps
  to its own; read the result back from `ritXit`.

Omitting `selection` follows the designated logging radio; an explicit
`selection` pins the command to that local radio without changing the
designation.

**Answers.** The host rejects a changed designation (`changed`), a
disconnected or stale radio (`disconnected`), a transmission in progress
(`transmitting`), and a malformed command or a value out of range
(`invalid`); a setting this radio cannot take (a tuner, passband, antenna or
clarifiers its readout has as `null`, a keyer speed without `keying.canKeyCw`) answers
`unsupported`. An accepted result means **requested, not confirmed**; only
the state the radio reports afterwards confirms it, as `reportedFrequencyHz`
(API 19) does for a tune. Drivers keep their own
protocol and echo handling.

**A device only to look at.** An operator can leave the app out for visitors
who may look but not log ([kiosk mode](commands.md#in-kiosk-mode)). A radio
then reads `canTune: false`, `keying: null`, and `canSwitchRit` and
`canSwitchXit` false, and every command on this
page answers `disconnected`, except changing the scope and the ones that
stop something. A modem's `transmit()` answers `refused`.

**Pacing.** Accepted requests are spaced at least 250 ms apart, since a
dragged control would otherwise flood the CAT link, and wait their turn in
one queue for every extension. At most **four** of yours may be in the queue
at once, the one being sent included; a fifth answers `busy` without
sending, so a panel told so sends its latest value again once an earlier
call answers, and a dragged control lands where it is rather than
everywhere it has been. A call that cannot go out within **two seconds** of
being made answers `expired` and sends nothing.

## The radio's settings

`host.showRadioSettings({ id, selection? })` (API 36) opens the dialog the
app's own Radio panel opens from its tune icon: the settings of the radio
the app follows, its CAT control among them. It is for the logging radio
alone, since what the dialog sets is what the app does with that radio, and
any other answers `unsupported`; it opens whether or not the radio is
connected. Like `host.showPanel`, it puts something in front of the
operator, so it works only while the panel's `onEvent` answers a click, and
throws otherwise.

## Keying

The keying calls transmit, and act only on the logging radio; a panel pinned to another radio is answered `unsupported`
rather than keying the logging radio behind the operator's back. API 7.

- `host.sendRadioCw({ id, selection?, text })` keys `text` (up to 1,000
  characters) on the key in use, as the keyer area's messages do.
- `host.playRadioVoice({ id, selection?, memory })` plays one of
  `keying.voiceMemories` once. It never arms a repeat.
- `host.setRadioPtt({ id, selection?, on })` keys or unkeys PTT through the
  app's own latch, so Escape releases it as it does the operator's own.
  `on: false` releases whatever key the app holds and is never refused; a
  radio that does not take the key answers `on: true` with `disconnected`.
  While the station's other radio is still on the air, `on: true` is
  accepted and the key goes down once that radio is off it, or not at all
  after two seconds; `ptt` reads false until then, and `on: false` takes the
  waiting key back.
- `host.stopRadioTransmit({ id, selection? })` stops every CW message, voice
  memory, PTT and tune the app is keying, as Escape does, whatever radio the
  identity names: a stop is the one call here that is never refused.

A radio that cannot do what is asked answers `unsupported`; one that is not
connected, `disconnected`. These are not paced and not refused for a
transmission in progress.

## Connecting

`host.setRadioConnection({ id, selection?, connected })` starts or ends a
local CAT connection. Acceptance starts the operation; follow the reported
connection state for completion. It does not switch the hardware's power or
transmit.

## Raw commands

`host.sendRadioRaw({ id, selection?, text | bytes, replyMs?, until? })` (API
11, `requiresRadioRaw`) sends commands in the radio's own protocol: exactly
one of `text`, sent as UTF-8, or `bytes` (each 0 to 255), up to 4,096 bytes.
**Nothing about them is checked.** They may transmit, change any setting or
put the radio somewhere the app's own controls never would; that is what the
operator agreed to at install. It reaches any local radio, is neither paced nor refused for a transmission in progress, and goes
one call at a time per radio; past eight waiting the next is `busy`.

- `replyMs`, up to 2,000: how long to wait for the reply. Omitted or 0, the
  call answers as soon as the commands are handed to the driver, with no
  `reply`.
- `until`, text or bytes, needs `replyMs`: the reply ends just after its
  first occurrence.
- The answer carries `reply: { text, bytes }`, possibly empty, at most
  64 KiB, with `text` its UTF-8 reading.

What the commands are, and what the reply holds, is the protocol's. Where
the app's driver keeps one question on the wire and reads the next reply as
its answer, a raw command waits its turn in that queue (written beside it,
its answer would be read as the answer to the driver's question), or, on a
FlexRadio, is numbered as the driver's own are; the app's own polls may come
between two calls. The reply is then the answers to the raw commands alone,
once each has come or the window closes:

| Radio | Commands | Reply |
| --- | --- | --- |
| Icom CI-V | `bytes`: whole frames, `FE FE` … `FD`, one at a time; the app addresses each to the radio from itself, whatever its address bytes say | each frame's answer frame (`FB`/`FA`, or its data) |
| Yaesu binary (FT-817/857/897) | `bytes`: five-byte commands | what the radio sends for each before it falls quiet; not read by the app |
| FlexRadio | `text`: one command per line, without `C<seq>\|`; the app numbers each like its own | each one's `R` line |
| Ham Radio Deluxe | `text`: one command per line, without the radio's context, which the app adds | each one's reply text, one per line |
| DXLab Commander | `text`: one whole message (`<command:10>CmdGetFreq<parameters:0>`) | the field it is answered with; without `replyMs` it goes out as a set, waiting for nothing |
| flrig | `text`: one XML-RPC call, which the app posts | the response's body |

Every other radio's commands (Kenwood, Elecraft, Yaesu ASCII, rigctld,
N3FJP, Guohetec, Thetis, TCI) are written as given, several back to back
(`FA00014074000;MD2;`) in one write with none of the app's own between them,
since each of their answers names what it answers. The reply there is
everything the connection received in the window, the answers to the app's
own polls included, so `until` is worth setting.

The app's driver still reads what the radio sends, so a raw command's effect
shows in `readRadio` as a change at the front panel would, and a command
that confuses the driver confuses the app. A radio that is not connected
answers `disconnected`; one whose driver takes no raw commands (a
placeholder radio), `unsupported`; a malformed call, or commands that are
not the protocol's (CI-V bytes that are not whole frames), `invalid`. A
refusal heard within a second of a raw command on a protocol whose refusals
name no command (`?;`, rigctld's `RPRT`) is taken as the raw command's, not
counted against the app's own reads.

## The scope

`readRadio()` carries `spectrum` (absent on an app without a band scope):
`null` for a radio without a scope, otherwise its settings as the radio
reports them (`mode`, `spanHz`, `lowHz`/`highHz`, `refLevelDb`, `speed`),
what it accepts (`spansHz`, `refMinDb` … `refStepDb`, `modes`, `speeds`) and
`problem`, why it cannot run, in the operator's language. The settings are
known only while a `spectrum` control has the scope running, and `null`
otherwise. `autoSpan` (API 12) is true where the app sizes the scope itself
for its displays (a sweep it computes, whose width changes nothing on the
radio): it runs at the narrowest span covering the widest `spectrum`
control's `span` on screen, each control cropping its own width from it, and
narrows again as wider ones go. A panel there names its width with `span`
and leaves `spanHz` alone; setting `spanHz` too has the panels take turns.

`host.setRadioSpectrum({ id, selection?, mode?, spanHz?, refLevelDb?, speed? })`
(API 6) changes them; a span between two the radio offers is snapped to the
nearer. It answers `stopped` when no control is running the scope; nothing
is queued for later.

A panel drawing its radio through an SDR or a FlexRadio (a band scope's
`scope`, API 31) reads and sets that scope instead: `host.readRadio(id, { scope })`
answers the radio with its `spectrum`, and `scope` in `setRadioSpectrum`'s
arguments changes it. Where the control would draw nothing (the `scope` is
none of the station's, or it follows another radio) the radio reads with
`spectrum` `null`, and a set answers `disconnected`; while no control draws
the scope yet, a set answers `stopped`. A scope of the station's that cannot
draw for the radio just now (an SDR not yet connected or that the operator
Disconnected, a FlexRadio still taking its slice or with none for it) reads
as a `spectrum` whose `problem` says why, so a control shown only for a
radio with a spectrum is still shown.

## Antenna switches and rotators

Extension API 23. `host.listEquipment()` answers every antenna switch and
rotator the operator has set up, connected or not, and from extension API 32
every amplifier ([Amplifiers](#amplifiers)):

```ts
// { id, kind: "antennaSwitch" | "rotator", name, connected,
//   antennas?: [{ key, name }],
//   ports?: [{ key, label, antenna?, auto, band?, transmitting }],
//   azimuth?, elevation?, target?: { azimuth, elevation? }, beamWidth? }
host.setAntenna({ id, port, antenna })        // by the switch's own keys
host.setRotator({ id, azimuth, elevation? })  // true degrees
host.stopRotator({ id })
host.setEquipmentConnection({ id, connected })  // API 23
```

A switch names its antennas and its radio ports by its own keys, never by
position. A port marked `auto` is choosing its antenna from band data
itself, and a selection made there stands until the next band change. No
antenna is switched while a radio the switch may be feeding transmits.
A rotator's `azimuth` and `elevation` are where it points, and `target`
where it was told to turn, until it gets there, is stopped, or stalls short
of it. An `azimuth` is taken modulo 360, so -10 turns it to 350; an
`elevation` outside 0–180 is `invalid`. Its limits may turn it somewhere other
than asked; the answer's `state.target` says where. From API 23, `beamWidth`
is the antenna's beam in degrees where the device knows it, as a directional
switch does; a rotator alone never does.

`setEquipmentConnection` (API 23) connects or disconnects a switch or a
rotator, as the station's own plug does. It never waits behind other
commands, and `accepted` means the connection was asked for: `connected`
says when it is up. Its one refusal is `invalid`, for no such device or a
`connected` that is not a boolean.

A scene's [`rotatorMap` control](scenes.md#rotator-map) shows a rotator under
`requiresRadioRead` and turns it on a click or a drag under
`requiresRadioWrite`.

Each command answers `{ accepted, reason?, state }`, `state` being the
device as `listEquipment` describes it. `accepted` means sent, not done:
the device's reports confirm it. Refusals: `invalid` for no such device of
that kind, or a key it does not have; `disconnected`, also for a switch that
has not yet said what it has; `transmitting`; `failed` when the device's
driver could not send it, which the operator is told of; `busy` and
`expired`. Commands to one device go out at least 250 ms apart, in the order
they were made, under `setRadio`'s rules: four of one extension's may wait at
once, the one being sent included, and a fifth is answered `busy`; one still
waiting two seconds after it was made is answered `expired`. `stopRotator`
never waits, and the turns still waiting for that rotator answer `expired`.

The `equipment` [trigger](panels.md#triggers) fires when a switch routes a
port to another antenna, its antennas or a port's `auto` or `band` change, a
device connects or drops, or a rotator is told to turn, arrives or stops; not
when a port's `transmitting` flips, nor for each heading a turning rotator
reports.

## Amplifiers

Extension API 32. `host.listEquipment()` lists each amplifier the operator
has set up with `kind: "amplifier"`, its report in `amplifier`:

```ts
// { id, kind: "amplifier", name, connected, heldOn, canPowerOn,
//   amplifier?: { model, operate, transmitting, input, band?, antenna?,
//     tuner?, receiveAntenna?, level, outputWatts, swr, antennaSwr,
//     volts, amps, temperature, lowerTemperature?, combinerTemperature?,
//     warning?, alarm? } }
host.setAmplifier({ id, key })    // "operate" | "tune" | "antenna" | "input" | "level" | "bandDown" | "bandUp"
host.setAmplifier({ id, power })  // true switches it on, false off
```

`amplifier` is absent until the amplifier reports, and while it does not
answer: an amplifier that is switched off sends nothing, so a connected
amplifier with no `amplifier` is most often off. `band` is named as `20m`.
`temperature` is in the unit the amplifier is set to show, which it does not
say. `lowerTemperature` and `combinerTemperature` come only from a model with
a second heatsink and a combiner.

A key is one press of the amplifier's own front-panel key. `operate` toggles
operate and standby; `antenna`, `input` and `level` step to the next; the
amplifier's next report says where it landed. Pass `key` or `power`, never
both; either alone with any other value is `invalid`. A key the amplifier
does not have on its panel is `unsupported`: an Elecraft KPA500 has only
`operate`, `bandDown` and `bandUp`, and a KPA1500 adds `tune` and `antenna`.
Neither has an output level, and both report `level` as `high`. A key while
the amplifier does not answer is `disconnected`.

`power: true` switches the amplifier on. An SPE Expert is switched on by
holding its port's DTR line high, and the app raises it again at every
connect. While it is held, `heldOn` is `true` and the amplifier's own power
switch cannot turn it off; `power: false` lowers the line and presses OFF.
Only a serial port the app opens itself, on a computer or in a browser, can
hold the line. An Elecraft amplifier is switched on and off by a command,
which only its serial port takes while it is off. `canPowerOn` says whether
this connection can switch it on, and `power: true` where it cannot is
`unsupported`. Both answer once the command is sent: half a second or so
for `true`, or up to a few seconds on a KPA500, which is first asked
whether it is on.

Commands to an amplifier are paced and queued as a switch's are, and answer
`{ accepted, reason?, state }` the same way. `setEquipmentConnection`
connects and disconnects one too.

The `equipment` trigger fires when an amplifier goes to operate or standby,
changes band, antenna, input or level, warns or trips, connects or drops, or
stops or starts answering; not for its output, SWR or temperature while it
transmits.

## Modems

Extension API 35. `host.modems.open(kind, { radio? })` reads a radio's
receive audio with one of the app's own decoders: `cw`, `rtty`, `ft8` or
`ft4`; or, as `cwSkimmer` or `rttySkimmer`, every CW or RTTY station in a
range of its IQ. `radio` is a radio's `id`, `A` or `B`, or an
[address](#addressing-by-role), as `host.readRadio()` takes; omitted, Radio A.
A letter or an address names the radio at the time of the open, and the
handle stays on that radio; one that names no radio here is refused. It returns at once, opening, and what
the modem reads reaches your handlers outside any hook call:

```ts
const ft8 = host.modems.open("ft8")
ft8.ondecode = (d) => {
  // { mode, message, time, timeMillis, snr?, deltaTime, deltaFrequency, dialFrequency?, rfHz? }
  if (d.message.startsWith("CQ ")) host.log(`${d.message} at ${d.dialFrequency} +${d.deltaFrequency} Hz`)
}
ft8.onstate = (s) => s.problem && host.log(`FT8: ${s.problem}`) // { kind, problem, searching?, audioHz?, minSnr?, speed? }

const cw = host.modems.open("cw", { radio: "A" })
cw.onstream = (s) => {} // { id, state, tracked, audioHz, widthHz, rfHz?, snr?, wpm? }
cw.ontext = (t) => {}   // { streamId, text, final, timeMillis, audioHz, rfHz?, snr?, confidence?, wpm?, voice?, own? }
const id = await cw.track({ audioHz: 650 }) // read one station at 650 Hz
await cw.search()                           // find every station, up to four
```

`host.modems.kindFor(radio?)` names the kind the app reads the radio with
as it is tuned: `ft8` or `ft4` on a sideband or data mode with the dial in
their window, `rtty` in RTTY and the other data modes, `cw` in every other;
`null` while the radio does not say its mode and frequency. A panel that
follows the radio opens that kind, and asks again when the radio moves.

- **The modem is the app's, and shared.** There is one per radio and kind,
  read by every extension that opens it, the app's own Signals pane among
  them. `track()` and `search()` change what it reads for all of them; the
  last change holds. `onstate` tells each of them what it reads now,
  first when the handle opens and again whenever that changes. A handle
  opened on a modem already reading hears its streams as they are, after
  that first `onstate`.
- **CW and RTTY read streams**, one per station. A search finds up to four;
  `track()` reads one at a tone (in RTTY, the mark) and resolves with its
  stream's id, or `null` while there is no audio to read. A stream is
  `acquiring`, `locked` or `lost`, its last event; every stream is `lost`
  when the modem stops, as it does when the radio's audio goes away or
  comes in on another device, and a new modem numbers its streams afresh.
  Its text arrives in pieces, `final` once it will not be read again
  differently; a piece that is not final replaces the last one that was
  not. In CW a word is final once five more characters follow it, or the
  station pauses, read whole at the speed that fits it; until then it,
  and what was read mark by mark after it, may still read differently. A CW stream tells apart two stations
  taking turns on it, and its text's `voice` says which sent each word.
  `own: true` marks a word that began while the radio was on the air: the
  operator's own sending, heard in the radio's sidetone or monitor, on the
  stream of whatever station sits at their pitch. A
  CW stream the search found moves with the radio's dial, its
  `audioHz` following its station, and is `lost` once moved past 300 to
  1200 Hz. `rfHz` is where the station is on the air while the radio's
  mode says: on USB and LSB, and in RTTY from the mark. With the radio in
  CW mode a stream has none: the app does not know the radio's CW pitch.
- **FT8 and FT4 read decodes**, one per message, each once its slot has
  been read. Their fields are named as in WSJT-X's `decode`, so code that
  reads WSJT-X through `host.protocols` reads these too: `time` in
  milliseconds since midnight UTC, `snr` in whole dB, `deltaTime` in
  seconds, `deltaFrequency` the tone in Hz. `mode` is `FT8` or `FT4`, where
  WSJT-X writes a symbol. `dialFrequency` is the dial in Hz while the slot
  was heard, and `timeMillis` the slot's start. They take no `track()` or
  `search()`: they read the whole passband.
- **The operator sets how weak a station is read.** CW and RTTY, and their
  skimmers, read nothing under a least SNR: `await cw.setMinSnr(15)` reads
  only stations 15 dB or more over the noise, 3 to 40, and
  `setMinSnr(null)` goes back to the decoder's own. Noise read as E, I and
  S at the decoder's own is what a higher one leaves out. It holds for every
  reader of the kind on every radio, the app's own panes among them, and
  the app keeps it, a skimmer's apart from its radio's decoder's; `onstate`
  says it as `minSnr`, left out at the decoder's own.
- **CW expects a speed.** `await cw.setSpeed({ wpm: 28, lowWpm: 25, highWpm:
  35 })` has the decoder weigh what a station's marks say of its speed
  against 28 wpm and a normal range of 25 to 35: a burst of noise, or a
  station's first letters, leans on it, and a station keyed past the range
  is read at its own speed once its marks are enough. The range is no
  limit; left out, it is the decoder's own around `wpm`. `setSpeed(null)`
  goes back to the decoder's own. It steers as `search()` does, shared by
  every reader of the radio's CW modem; on a skimmer it holds for the
  channels it opens from then on. `onstate` says it as `speed`.
- **CW expects words.** `await cw.setHints(["9A1AA", "K1ABC", "15"])`
  has the decoder read those words more readily than others: a call
  keyed with a dash a little short reads as the call expected rather than
  one a dot away. Give it what the operation expects to hear — the calls
  worked and spotted, the exchange — upper case, 1 to 20 letters, digits,
  `/` or `?`, at most 2000; each call replaces the words before, and `[]`
  clears them. It steers as `setSpeed()` does.
- **A modem puts nothing on the spot board.** An extension reading one
  spots what it chooses, through its own spots source.
- **FT8 and FT4 say each slot they read**, after its decodes, with
  `onslot` (`{ time, timeMillis, slot, decodes }`), a slot that held
  nothing too: `slot` is `first` or `second` of each pair of slots, the
  pair a station sends in turn. A reply to a slot goes out once it has
  been read.
- **FT8 and FT4 transmit**, with `requiresRadioWrite`:

  ```ts
  const { sent, problem } = await ft8.transmit("K1ABC N0DEV FN42", { slot: "second", audioHz: 1500 })
  ```

  `transmit(message, { slot?, audioHz? })` sends one message once, in the
  next slot that is `slot`, or the next of either, half a second into it
  as WSJT-X does, and up to a second late when it is asked for late in
  the slot. `audioHz` is its lowest tone, 200 to 3000; omitted, 1500 Hz. It resolves once the message went out,
  `{ sent: true }`, or did not, with a `problem`:
  `noComputerAudio` (this computer cannot key the radio: it is not
  connected here, or takes no key from here), `dataOff` (the operator set
  the radio's Data to None, keeping modems off it), `refused` (its keyer would
  not), `unsendable` (not a message FT8 or FT4 can carry), `stopped` (the
  operator stopped it, as Escape stops every transmission, or your handle
  closed), `failed` (making or playing it went wrong), or `busy` (another
  message on the radio, in either mode, holds it: one transmission at a
  time). `stop()` takes the handle's message off, waiting or on the air,
  as Escape does, and it resolves `stopped`; closing the handle does the
  same. When the operator stops transmitting, with Escape or the keyer's
  stop, every FT8 and FT4 handle hears `onstop`, whether or not a message
  of its was waiting: a QSO you sequence is between messages most of the
  time, and ends there. It keys the radio as the operator's voice messages do, and
  takes no `track()` or `search()` handle: CW and RTTY do not transmit.
  The app sends what you give it, uppercased; sequencing a QSO, and
  logging it ([`host.logQso`](host.md#hostlogqsoqso--set-operationuuid-)), is
  the extension's.
- **A `cwSkimmer` or `rttySkimmer` reads a band**, from the radio's IQ: an
  SDR's, a Flex's DAX IQ, or one picked as the radio's scope. It is the handle's own, not
  shared, and runs beside the radio's other modems; two read two bands.

  ```ts
  const skim = host.modems.open("cwSkimmer", { radio: "A", fromKHz: 7000, toKHz: 7040, maxStreams: 32 })
  skim.ontext = (t) => {} // { streamId, text, final, timeMillis, rfHz, snr?, confidence?, wpm?, voice? }
  await skim.setRange({ fromKHz: 14000, toKHz: 14070 })
  ```

  `fromKHz` and `toKHz` are on the air; either omitted is the edge of the
  IQ, and past 250 kHz wide it reads the middle 250. It reads up to
  `maxStreams` stations at once, 1 to 64, 64 omitted. Its streams always
  have `rfHz` and never `audioHz`, and are never `tracked`. An RTTY
  station is 45.45 baud at a 170 Hz shift, and its `rfHz` is its mark, the
  higher tone. `setRange()`
  moves it, and the stations it read outside the new range are `lost`, as
  every one is when the radio retunes its IQ. It takes no `track()`,
  `search()` or `transmit()`. While it is open the radio's scope runs, as
  it does for a display. `onstate` (`{ kind, problem, fromKHz?, toKHz?, minSnr?, speed?, impulses? }`)
  says `noIq` while there is no IQ to read: the radio is not connected,
  its scope has not started yet or cannot run, or it is one the radio
  sweeps itself. A skimmer just opened often says it for a moment, and it
  passes on its own once the IQ comes. It says `outOfRange` while none of
  its range lies in the IQ, a range on another band than the radio's
  scope, and reads again once the scope moves there or `setRange()` meets
  it. `impulses` is `true` while impulse noise, from a power line or an
  engine nearby, comes faster than the skimmer can look past: it still
  reads, through the noise, and may miss stations.
- **A modem reads what the app hears.** While the radio's receive audio
  does not reach this device (no Receive Audio is picked for it, or it is
  not connected), `onstate` says `noAudio`, and the modem reads again once
  it does. While the operator has set the radio's Data to None, it says
  `dataOff` instead, and nothing is read or sent on that radio.
- Figures not known yet are left out, never zero.
- **At most 8 modems per bundle.** `close()` ends one, and `onclose`
  follows. An open the app refuses — a kind it does not know, a radio that
  is not there, a build without modems (they are an experiment for now), or
  the web — gives `onerror`, then `onclose`.
- **A runtime restart closes your modems without an `onclose`.** Open them
  again from `onActivation`.

## Example

`ki2d-radio-panel` in [ham2k/extensions](https://github.com/ham2k/extensions)
is a published scene panel, a full front panel: it samples state once a second while visible, keeps
knob motion and readout updates local, sends tuning continuously during a
drag paced by the app, and shows the requested value at once while the
confirmation status tells pending from reported.
