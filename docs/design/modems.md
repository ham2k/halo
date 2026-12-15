# Modems

A **modem** turns a signal into text, or text into a signal: Morse read from
a radio's receive audio, FT8 decoded from a band's worth of it, an FT8 reply
made into audio for the transmitter. The app runs its modems natively, on
threads of their own; the app's views and its extensions drive them and read
what they find.

Status: phase 1 (§ 9) implemented behind **EXP MODEM**: the host, the tap, a
CW decoder, the app's `ModemService` and the CW Decoder pane. The rest is
design. Neither tester notes nor release notes mention modems before the
experiment ships.

## 1. Decisions

- **Modems are built in.** An extension controls a modem and reads its
  output; it does not supply one. The extension sandbox loads no native code,
  and signal processing in JavaScript would stall the runtime every extension
  shares. A modem from outside the app would be a plugin system for native
  code, a much larger trust question.
- **A modem reads a tap, not a route.** The engine's clocking rule
  ([audio.md § 3](audio.md#3-the-clocking-rule)) puts one bridge on every
  crossing between two clocks. A modem keeps no clock: it takes samples as
  they come. So it reads a copy of its source on the source's own clock, with
  no resampler steering it, and each read says which frames it holds and when
  the newest arrived on the engine's monotonic clock — what FT8's time
  offset is measured from.
- **The host does the plumbing; a kind reads one signal.** The host taps the
  source, takes one channel of it (§ 3) and brings it down to the rate the
  kind runs at (CW: 8 kHz; FT8: 12 kHz). A kind is a plain function of
  samples to events, so it is tested offline on recordings made in the
  test, with text the test names.
- **Everything a modem reads is text on a stream.** A stream is one signal:
  a centre, a width, a state and its figures (SNR, speed). Its text arrives in
  pieces. That one shape carries continuous text (CW, RTTY, PSK) and framed
  messages (an FT8 decode is a single final piece).
- **One modem per radio and kind, shared.** The app's pane and two
  extensions reading CW on one radio read one decoder: leases on an
  instance, closed with the last.

## 2. The tap

An engine endpoint of its own kind (`HALO_AUDIO_KIND_TAP`): a sink the
engine connects to a source with an ordinary route, whose ring nothing on a
clock drains. `halo_audio_engine_add_tap(engine, source, seconds)` makes one,
holding up to 10 s; `halo_audio_engine_tap_read` copies what it holds.

- The source's callback stamps the tap's route after each write — the
  ring's write position and the monotonic time — under a sequence lock, so a
  reader on another thread takes the pair whole.
- A read reports the frame index its first sample sits at on the tap's own
  timeline, which counts frames the ring dropped while the reader fell
  behind, at the place in the ring they were dropped: the source's thread
  marks each loss where it happens, and a read never crosses one. A reader
  that fell behind sees a jump where the loss was, never a splice, and what
  it reads before the loss keeps its place.
- Once the source closes, a read returns −2, and the host says so (§ 3).
- `halo_audio_engine_connect` refuses a tap: only `add_tap` makes its route.

## 3. The host

`halo_modem.c`, compiled into halo_audio's library with the engine. It
holds a list of kinds, each a table of functions (`ModemKind`: `create`,
`destroy`, `set`, `track`, `untrack`, `process`, `gap`).

- **One worker thread per modem.** It reads the tap up to 100 ms at a
  time, sleeping 20 ms when it is empty, and decimates with a
  Blackman-windowed FIR (`8·d + 1` taps, cut at 0.45 of the kind's rate).
  It keeps the tap's endpoint itself rather than look it up by id each
  read: the endpoint table's other slots are the control side's to free.
- **The left channel.** A stereo source is read on its left alone: a
  radio's codec carries its main receiver left and its sub receiver right,
  and the main receiver is the one the dial says where it is.
- **A loss in the tap** moves the kind's timeline on by what was lost,
  restarts the decimator from silence, and tells the kind (`gap`): a CW
  stream ends its keying unread and its word, and keeps its levels and
  speed.
- **Control** (`halo_modem_set`, `_track`, `_untrack`) is queued under a
  mutex and applied between blocks. `halo_modem_set` refuses a key the kind
  does not know; `_track` returns the new stream's id at once.
- **Events** are JSON lines in a buffer (256 KB at most; past that they are
  counted and reported lost). The host posts the modem's token to Dart's
  port, at most every 200 ms, and Dart takes the lines
  (`halo_modem_take`). Posts go through `halo_audio_post` like the engine's,
  never a `NativeCallable`.
- **Offline**, `halo_modem_new` makes a modem with no thread and no tap:
  `halo_modem_feed` runs samples through it on the caller's thread. The
  tests use it.
- `halo_modem_close` joins the thread and closes the tap. An engine closes
  its modems before its endpoints: a modem's thread reads the engine.

### Events

```json
{"t":"stream","id":3,"state":"locked","hz":702.5,"width":100,"snr":24.1,"wpm":22.0}
{"t":"text","stream":3,"final":true,"frame":1234560,"us":81234567890,"text":"CQ ","snr":24.1,"conf":0.9,"wpm":22.0}
{"t":"stopped","why":"source"}
{"t":"lost","events":12}
```

- A stream is `acquiring`, `locked` or `lost`; `lost` is its last event.
- `frame` counts 48 kHz frames on the tap's timeline; `us` is when that
  frame arrived on the engine's monotonic clock (`AudioEngine.nowMicros`),
  absent when the tap had not yet stamped.
- Figures absent from an event are not known yet, never zero.
- Numbers are written as integers and a three-digit fraction, never
  through `printf`'s `%f` or `%g`: those follow the process's locale, which
  GTK sets from the desktop's, and a decimal comma is not JSON.

In Dart, `AudioEngine.openModem(source, kind)` opens one on a source, and
`Modem.offline(kind)` one to feed; both give a `Modem` with an `events`
stream of `ModemStreamEvent`, `ModemTextEvent`, `ModemStoppedEvent` and
`ModemLostEvent`. The stream delivers asynchronously, so a listener may
close the modem from inside its handler.

## 4. CW

`halo_modem_cw.c`, written for the app rather than taken from a library
(§ 8). It runs at 8 kHz. Each stream:

- **Filters.** A mixer to baseband, then a 6th-order Butterworth low-pass
  (three biquads) at half the stream's width, so a neighbour's key clicks
  stay out; power in 4 ms blocks.
- **Finds its floor and peak.** The floor follows the median of the blocks'
  power in dB (fast while settling, slow while keyed), read 1.6 dB above it.
  The peak rises only on blocks 10 dB over the floor. A stream keys only with
  10 dB between them.
- **Keys** at the peak less half the SNR (6 dB at most), with hysteresis,
  and holds a change for a quarter of a dot.
- **Learns its speed** from its last 16 marks, split in two clusters (dots
  and dashes, at least 1.7 apart). Until it has a split, a new station's
  keying is held and replayed once it does, so the first characters read
  right; a first word with no split at all is replayed at its word gap.
  A mark longer than a dash at 5 WPM is a carrier or a tune and is never
  learnt. Three seconds without a mark forget the speed.
- **Reads** a character gap at two dots and a word gap at five, and the
  prosigns `<AR>` `<SK>` `<KN>` `<HH>`.
- **Reports** its figures every 2 s, and falls back from `locked` to
  `acquiring` after 5 s with no character.

**Search** (`set("search", n)`, n streams at most): a spectrum of 91 bins
from 300 to 1200 Hz, every 250 ms (Goertzel on eight Hann windows of 512
samples). A peak 12 dB over the median and not in a stronger one's shadow
(150 Hz, 25 dB) is a station. Each stream claims the station nearest it
within 60 Hz, and a found stream moves halfway to it each time, reporting
where it is; a station no stream claims opens one, however near another
stream that has its own. A found stream closes after 15 s without a mark.
Turned on again, the search starts its window afresh. The first character
of an over can be gone before the spectrum sees the station.

## 5. The app

`ModemService` (`app/lib/services/modem/`), one per app in
`HaLoServices.modems`.

- `watchCw(radio)` leases the CW watch on a station node; `release()` ends
  the lease, and the last closes the modem.
- A watch follows the station: its modem opens on the radio's receive
  endpoint (`RadioAudio.loopEndpoints`, role `receive`) while one exists,
  opens again on the new one after a reconnect, and says `noAudio` in
  between. In phase 1 a radio is read only while its receive audio reaches
  the engine, which is while its set's Listen to Audio is On This Computer.
- It keeps each stream's figures and its last 600 characters, and either
  searches (four streams) or reads one stream at a pitch.
- **A stream's frequency** is the dial plus its pitch on an upper sideband
  and minus it on a lower one (`rfHzFor`), restamped as the dial moves. In
  CW the dial is where the radio hears its own CW pitch, which the app does
  not know, so a CW-mode stream shows its pitch instead.

`modemsAvailable(settings)` is the gate: the `modem` experiment, on a device
with the engine.

**The CW Decoder pane** (`operation/cw_decoder_panel.dart`) is a dock panel
in the operation view, registered while the experiment is on
([layouts.md](layouts.md)). It reads the logging radio, all stations or one
at a pitch, a line for each: its frequency or pitch, speed and SNR, and the
last three lines of its text.

## 6. Extensions: `host.modems`

```ts
const cw = await host.modems.open("cw", { radio: "A" })
cw.onstream = (s) => {}  // { id, state, audioHz, widthHz, snr, wpm }
cw.ontext = (t) => {}    // { streamId, text, final, timeMillis, rfHz, audioHz, snr, confidence, wpm }
cw.onerror = (e) => host.log(e.message)
cw.onclose = () => {}
const id = await cw.track({ audioHz: 600, widthHz: 100 })
await cw.set({ search: 4 })
```

- A lease on the app's shared modem (§ 1), with the lifecycle of
  `host.protocols.listen`: events arrive outside hook calls, a runtime
  restart closes handles with no `onclose` (reopen from `onActivation`), a
  bundle holds a capped number of handles, and on the web every open ends in
  `onerror` then `onclose`.
- A capability for receive (`requiresModemReceive`, implying radio read) and
  one for transmit (§ 7).
- FT8 decodes carry WSJT-X's `decode` field names (`snr`, `deltaTime`,
  `deltaFrequency`, `mode`, `message`), so an extension that reads WSJT-X over
  UDP reads the built-in decoder with the same code.
- It lands in the open API level, with its page in `docs/extensions/`.

## 7. Transmit

A modulator's audio enters the engine as a pushed source routed to the
radio's transmit sink through the transmit gate; keying is
`ComputerAudioPttSession` and `CatKeying`, unchanged. FT8 slots are timed on
`realNowUtc()`, never the app clock, or developer time travel would move a
transmission off the air's 15-second schedule ([time.md](time.md)).
`requiresModemTransmit` implies `requiresRadioWrite`; a transmission starts
only on the operator's action and stops with `stopRadioTransmit` or Escape,
as a tune does. CW stays on the radio's keyer (`sendRadioCw`).

## 8. Licensing

Permissive code only: the app is MPL-2.0.

- FT8/FT4: Karlis Goba's `ft8_lib` (MIT).
- Filters and mixing, past what a kind writes for itself: `liquid-dsp`
  (MIT).
- Not WSJT-X, JTDX or fldigi, which are GPL.

The CW decoder is the app's own; `ggmorse` (MIT) was the alternative.

## 9. Phases

1. **The host and CW receive.** The tap, the host, the CW kind, the tests,
   `ModemService` and the CW Decoder pane. Done.
2. **FT8/FT4 receive**, on slot boundaries timed from the tap's stamps;
   decodes into spots and band annotations.
3. **`host.modems`** (§ 6).
4. **FT8 transmit** (§ 7).
5. **IQ input and a CW skimmer**: the host mixes each stream down from an
   SDR's IQ ring, so the same CW kind reads a band.

## 10. Open

- **The dial at the frame.** A stream's frequency is stamped from the dial
  as the event arrives; a decode heard just before a retune takes the new
  one. The design is for the host to hold the dial and sideband in force
  from a frame on, and stamp each piece of text from the frame it began.
- **The CW pitch.** Drivers fold CW-R into CW and the app has no radio's CW
  pitch, so a CW-mode stream has no frequency. Both belong in the radio's
  state.
- **Audio for a modem alone.** A modem should keep a radio's receive audio
  open while it reads, whether or not the operator listens in the app; on a
  Flex that costs a DAX channel per slice, as listening does.
