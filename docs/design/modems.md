# Modems

A **modem** turns a signal into text, or text into a signal: Morse read from
a radio's receive audio, FT8 decoded from a band's worth of it, an FT8 reply
made into audio for the transmitter. The app runs its modems natively, on
threads of their own; the app's views and its extensions drive them and read
what they find.

Status: the host, the tap, CW, RTTY, FT8 and FT4 decoders, the app's
`ModemService`, `host.modems`, FT8 and FT4 transmit, IQ input with CW and
RTTY skimmers, and the Signals and Skimmer panes as built-in extensions
implemented behind **EXP MODEM** (§ 12). The rest is design. Neither tester notes nor release notes mention modems before the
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
- **Continuous text is read on a stream; a framed message is a decode.** A
  stream is one signal: a centre, a width, a state and its figures (SNR,
  speed), its text arriving in pieces (CW, RTTY, PSK). An FT8 or FT4 message
  is said whole once its slot is read, with the slot it was heard in, and
  belongs to no stream: a station is heard again in the next slot as a new
  message, perhaps at another tone.
- **One modem per radio and kind, shared.** The Signals pane and another
  extension reading CW on one radio read one decoder: leases on an
  instance, closed with the last. A skimmer is the exception: each reads
  its own range (§ 10).
- **Modems never spot.** What goes on the spot board is for whoever shows
  what a modem reads: the Signals pane, the Skimmer panel, an extension,
  each through a spots source of its own.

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

- **One worker thread per modem.** Its tap holds 10 s, the most a tap
  holds: a busy FT8 slot's decode holds the thread for a second or more on
  a slow machine, and what arrives meanwhile waits there. It reads the tap
  up to 100 ms at a time, sleeping 20 ms when it is empty, and decimates with a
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
{"t":"decode","mode":"FT8","slot":1765800000000,"dt":0.3,"hz":1234.0,"snr":-12.0,"text":"CQ K1ABC FN42"}
{"t":"slot","mode":"FT8","slot":1765800000000,"decodes":1}
{"t":"stopped","why":"source"}
{"t":"impulses","on":true}
{"t":"lost","events":12}
```

- A stream is `acquiring`, `locked` or `lost`; `lost` is its last event.
- `frame` counts 48 kHz frames on the tap's timeline; `us` is when that
  frame arrived on the engine's monotonic clock (`AudioEngine.nowMicros`),
  absent when the tap had not yet stamped.
- A decode's `slot` is its slot's start in UTC milliseconds since 1970, and
  `dt` its start in seconds from half a second past it, where a station on
  time starts (§ 6).
- A `slot` follows a framed slot's decodes once it is read, one for a
  slot that held nothing too: what a reply waits on (§ 9).
- `impulses` is a skimmer's: on when its search finds impulses in every
  frame it looks at, off once it has looked past them for 2 s (§ 10).
- Figures absent from an event are not known yet, never zero.
- Numbers are written as integers and a three-digit fraction, never
  through `printf`'s `%f` or `%g`: those follow the process's locale, which
  GTK sets from the desktop's, and a decimal comma is not JSON.

In Dart, `AudioEngine.openModem(source, kind)` opens one on a source, and
`Modem.offline(kind)` one to feed; both give a `Modem` with an `events`
stream of `ModemStreamEvent`, `ModemTextEvent`, `ModemDecodeEvent`,
`ModemSlotEvent`, `ModemStoppedEvent`, `ModemImpulsesEvent` and
`ModemLostEvent`.
`Modem.synthesize(kind, message)` makes an FT8 or FT4 message into the
audio a station sends, for transmit (§ 9) and the tests. The stream delivers asynchronously, so a listener may
close the modem from inside its handler.

## 4. CW

`halo_modem_cw.c`, written for the app rather than taken from a library
(§ 11). It runs at 8 kHz. Each stream:

- **Filters.** A mixer to baseband, then a 6th-order Butterworth low-pass
  (three biquads) at half the stream's width, so a neighbour's key clicks
  stay out; power in 4 ms blocks.
- **Finds its floor and peak.** The floor follows the median of the blocks'
  power in dB (fast while settling, slow while keyed), read 1.6 dB above it.
  A stream opened on a station already keying, more mark than space as a
  call is, would settle on the marks and read nothing until a long pause:
  where the first 0.4 s's median stands more than 10 dB over their lowest
  fifth, that fifth, the spaces, is the floor.
  The peak rises only on blocks 10 dB over the floor. A stream keys only with
  10 dB between them (`set("min_snr", db)`, 3 to 40; 0 is the 10). A peak
  no block has stood that clear of for 0.8 s is forgotten: one that only
  decayed would key the noise under it as `E`, `I` and `S`.
- **Keys** at the peak less half the SNR (6 dB at most), with hysteresis,
  and holds a change for a quarter of a dot.
- **Learns its speed** from its last 16 marks, split in two clusters (dots
  and dashes, at least 1.7 apart, believed from four marks on), weighed
  against the speed a station is expected at (`set("wpm", n)`, 20 unless
  set) and the range one is normally keyed in (`wpm_low`, `wpm_high`, 0.8
  and 1.25 times it unless set): in log units, the reading weighs by the
  marks heard since the speed was forgotten (64 at most) over a mark's
  spread, 0.25 once dots and dashes are apart and 0.6 while every mark is
  one kind, and the expectation by the range's width on the side the
  reading falls. A burst of noise's few short marks reads near the
  expected speed, not at 60 wpm; a station keyed past the range reads at
  its own speed once it has sent a few words. The range is no limit. Until it has a split, a new station's
  keying is held and replayed once it does, so the first characters read
  right; a first word with no split at all is replayed at its word gap.
  A mark longer than a dash at 5 WPM is a carrier or a tune and is never
  learnt, and so is one longer than six dots at the speed learnt, unless a
  second comes within 16 marks: then the speed is wrong, not the keying
  (read too fast, a slow station's dots are dashes and its dashes too
  long to learn), and it is learnt again from that mark. Three seconds
  without a mark forget the speed.
- **Reads mark by mark** a character gap at two dots and a word gap at
  five, and the prosigns `<AR>` `<SK>` `<KN>` `<HH>` `<BK>` `<AS>` `<SN>`
  `<CL>`, at the speed it
  learns, centred once a word is read on the speed of the station that
  sent the last word. What it reads so is not final: it is said whole as
  one text that the next replaces.
- **Reads words.** At a word gap at that speed (or at the gap the last
  word read needs, at its own), the marks and spaces since the last final
  word are read again as words, where they part chosen with them: the 24
  longest spaces two dots or more at the quickest speed heard are tried as
  word gaps, a word spanning at most 20 of them, and each word between two
  is read at every speed from half to twice each station's, with its
  fist, and at 32 from 5 to 60 WPM as a station not heard before, its
  letters three dots apart or, for 0.5 more, 4.2. Each reading costs 1.5
  a word, so a word does not part for its pieces' bonuses; what its marks'
  and spaces' lengths cost against a dot's, a dash's, its fist's letter
  gap and its word gap (seven dots, or 7/3 of a letter gap past three)
  (log-normal, spread 0.3; a word gap only under its length; a word gap
  inside the word 8; a pattern that is no character 6); what its speed
  costs against its station's (log-normal,
  spread 0.3), or for a new station past the normal range (nothing inside
  it, spread 0.25 outside), plus 2 beside a known one; what its level and
  pitch cost against its station's (spread 6 dB, 8 Hz); less what it
  earns for looking like CW: 4 for a word of exchanges and QSOs (CQ, TEST,
  DE, TU, 5NN, 599, AGN, QRZ, POTA...), 5 for one an extension hinted,
  2.5 for a callsign's shape, 1 for a number, a word under three
  characters a third of that per character. At each speed the four marks
  or spaces nearest the line between their two kinds (under 1.5 apart)
  are read both ways: a gap run short between two letters. A word's
  confidence is its reading's share of all of them, weighed by their
  costs, then by its level over the floor (0.6 to 1). The words are read
  once in each gap five dots long at the speed read mark by mark. A word
  is final once five characters follow it: a long letter gap read at a
  wrong speed is a word's end, and only the letters after it show the
  speed right. A 1.5 s pause makes them all final.
- **Two stations on a stream.** A stream keeps up to two voices, each a
  speed, a level and a pitch (the baseband's turn over each mark) from the
  words it sent, and a fist: its letter gap, learnt from its words (3 to
  5.5 dots), so a hand fist's long letter gaps stay inside its words. Each
  word goes to the one that reads it best, or a new one, the least
  recently heard giving way, and teaches it; a new one within 0.15 of a
  voice's speed and inside its level and pitch is that voice. Each word is
  read at its own speed, so a 5NN keyed fast does not move how the rest
  of the exchange reads. Text events carry the voice's id.
- **The operator's own sending.** The radio's sidetone or monitor puts
  what the operator sends in its receive audio, at their pitch, where it
  joins the stream of the station being worked. A CW watch looks at
  whether its radio is on the air every 50 ms, whenever its station
  changes, and before it judges a word (its set's rig, PTT or keyer, or
  for a radio no set works, its rig's report), and keeps when, on the
  engine's clock: the rig's word as of the look that saw it, the app's
  own keyer's as of the moment it flipped, which a look held up behind a
  stall still learns. A word that began from half a second before a
  transmission to 0.2 s after it is marked `own`. The lead covers a rig
  that reports a paddle's keying a CAT poll late; a rig's report that
  reaches the app late, behind a stall, still moves its edge.
- **Hinted words.** `halo_modem_hint` gives a CW modem, or each channel
  of the CW skimmer, the words its operation expects (calls worked and
  spotted, the exchange), replacing those given before; the app passes on
  what an extension sets with `setHints`, as it does a speed. A word
  hinted earns 5 where a callsign's shape earns 2.5, enough to read a call
  with a dash keyed short as the call rather than one a dot away. The
  lexicon holds the built-in words and up to 2048 hinted.
- **Doubts one kind.** A word all dots or all dashes reads as well three
  times slower (TTT is S): its confidence is 0.4 of what it would be,
  unless its station's speed is confirmed by eight marks of words that mix
  the two, and the word is within a fifth of it.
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
`set("shift", hz)` moves every found stream that many Hz, as the stations
move when the dial does, and the search starts its window afresh; a stream
moved past 300 to 1200 Hz is lost there, its last pitch out of range so a
reader can tell it was tuned away. A tracked stream stays at its pitch.

Stations in a pile-up call 20 to 40 Hz apart, and one station's keying
makes a peak beside its own (a sideband, a click, a chirp). The two are
told apart by **when** they key, not by how far apart they are:

- **Narrowing.** A found stream is 1.4 times as wide as the distance to
  its nearest neighbour, 40 to 100 Hz.
- **Blocks in step.** Every stream's 4 ms blocks fall on one clock, and
  each is read 16 ms late, so it is set against its neighbours' blocks
  around it. A block a stream within 120 Hz heard 6 dB louder, then or in
  the 48 ms before, is that neighbour's leaking in: it keys nothing, and
  the floor only falls on it.
- **A newcomer is quiet.** A stream the search opens within 120 Hz of
  another says nothing, and holds its keying, until it has keyed 0.4 s
  on its own and four marks, with at most half of it while the other was
  keyed too. Then it shows, its held keying read.
- **Two in step are one.** Two streams within 120 Hz that each keyed 0.4 s
  and four marks, three quarters of the quieter's keying with the other's,
  are one station: the stream the operator tracks stays, or else the one
  heard louder, and the search opens no stream on the other's peak for
  10 s.
- **Clicks.** A loud station's key clicks reach well past 120 Hz, as a
  mark at each edge of its keying, too short for Morse: Es and Is in step
  with its copy. A mark on a stream 15 dB under another, starting within
  12 ms of that one's edge and lasting at most 32 ms, is that one's click.
  A found stream beside a stream 15 dB louder says nothing until six
  marks show at most half of them clicks; four clicks in a row close a
  found stream. One still held says nothing; one already shown says what
  it read up to its last mark longer than a click, its station's last
  words, which the clicks kept from ending at a pause. The search may
  open a stream there again, judged afresh.

## 5. RTTY

`halo_modem_rtty.c`, the app's own like the CW decoder. Amateur RTTY alone:
45.45 baud, a 170 Hz shift, ITA2 with the US figures (a bell at S, an
apostrophe at J); other speeds and shifts are not read. It runs at 8 kHz.
A stream's frequency is its **mark**, the one a log or a spot gives.

- **Tones.** The mark and the space each mixed to baseband and low-passed
  (a 4th-order Butterworth at 40 Hz, the other tone 50 dB down), the space
  170 Hz above the mark, or below it once `set("reverse", 1)`: an upper
  sideband hears the mark, RTTY's higher frequency, as the higher tone.
- **Mark or space**, every sample, from each tone's envelope over its own
  peak, never over less than a quarter of the stronger's: a tone that fades
  is not read as the other, and the idle tone's noise is not keying.
- **Framing.** A character starts at a space after half a bit of mark; each
  bit is read over its middle half; the stop bit must be a mark, and every
  bit's keyed tone must stand at 0.4 of its peak, or the station has gone
  and noise is framing. Unshift-on-space: a space shifts back to letters.
  Carriage returns say nothing, and line feeds in a row say one.
- **Figures.** SNR is the keyed tone's power over the other's, in its own
  filter, over the last few characters. A character's confidence is its
  least clear bit, weighed by the SNR.
- **Locks** once three characters in a row frame at 8 dB or more
  (`set("min_snr", db)` as CW's), each bit
  of them with its tones 2.3 to 1 apart, and says them then: noise that
  frames as a station keys up, its last bits the station's mark, would
  otherwise be a character before the first. Locked, it says each that
  frames, and goes back to `acquiring` after four that do not, or 5 s with
  none.
- **A loss in the tap** ends the character being read and what was held to
  lock on; the shift, levels and lock stay.

**Search** (`set("search", n)`): the spectrum from 300 to 2900 Hz in the
CW search's way. A station is two peaks a shift apart (within 20 Hz), each
12 dB over the median and 6 dB over the point between them: noise filling a
radio's narrow RTTY filter stands over the median everywhere, but has no
valley. Two marks nearer than 50 Hz are one station, the stronger: each
stream's filters pass the other's tones, so two there read the same keying
twice or garble both. Streams claim and follow stations as CW's do, within
50 Hz of the mark; a found stream closes after 15 s without a character.

## 6. FT8 and FT4

`halo_modem_ftx.c`, on Karlis Goba's `ft8_lib` (§ 11), vendored in
`src/ft8_lib/` with its patches listed in `PATCH.md`. Both kinds run at
12 kHz and read 100 to 3200 Hz.

- **Slots are UTC's.** Each time the tap stamps, the host takes the system
  clock's UTC at that frame — the real clock, never the app's: developer
  time travel must not move a slot off the air's schedule
  ([time.md](time.md)). From there frames count forward. A stamp is when
  audio arrived, late by however long a network or a driver held it, by a
  different amount each time: each moves the host's clock a thirty-second
  of the way, and only one off by half a second (the system's clock
  stepped) resets it. The kind places every block on its slot by that
  clock, and takes its place again when the frame index jumps (a loss) or
  the clock and the count part by more than 20 ms. What was lost stays
  silent in the slot.
- **A slot is decoded** once its waterfall is full (FT8: 93 blocks of a
  symbol, 14.9 s; FT4: 7.5 s), or, cut short, at the next slot; either way
  only if at least half of it was heard. Before the tap first stamps there
  is no UTC, and nothing is gathered.
- **Decoding.** `ft8_lib`'s candidate search (200 at most) and LDPC
  decoder, then **subtraction**: each message decoded is made again as the
  signal it was (its tones through the same Gaussian filter), its time
  refined within a quarter symbol and its tone within half a bin by the
  phase-coherent fit, and the fitted signal taken out of the audio. The fit
  works its frequencies a symbol's worth of trigonometry at a time, never a
  whole message's per trial: a hundred stations take about 0.6 s. The
  waterfall is made again from what is left and searched again, three
  passes at most, so a weak station under a strong one is read on the
  next pass.
- **Figures.** `dt` is where the candidate starts, less the half second; `hz`
  its lowest tone. SNR is the fitted signal's power over the noise in
  2500 Hz, as WSJT-X gives it, the noise read from the median of what is
  left once every decode is taken out.
- **Hashed calls.** A call too long for its message's field is sent as a
  hash. Each modem keeps the calls it has heard in full, 256 at most, for
  40 slots since each was last heard, and a hash it knows reads as
  `<CALL>`; one it does not, as `<...>`.
- **Sensitivity.** In the tests, FT8 reads to about −18 dB in 2500 Hz and FT4
  to about −13, some 3 dB short of WSJT-X: that is `ft8_lib`'s demodulator,
  and more passes or a lower candidate score gain nothing over it.

## 7. The app

`ModemService` (`app/lib/services/modem/`), one per app in
`HaLoServices.modems`.

- `watch(radio, kind)` leases the watch of that kind on a station node;
  `release()` ends the lease, and the last closes the modem.
- A watch follows the station: its modem opens on the radio's receive
  endpoint (`RadioAudio.loopEndpoints`, role `receive`) while one exists,
  opens again on the new one after a reconnect, and says `noAudio` in
  between. A radio is read only while its receive audio reaches the
  engine, a Receive Audio picked for it; while its Data is None
  ([audio.md](audio.md) § 11.3) nothing reads or sends on it, and the
  watch and its transmitter say `dataOff`.
- It keeps each stream's figures and its last 600 characters, and either
  searches (four streams) or reads one stream at a pitch. A stream the
  search found shows once it has locked: in a data passband the search
  opens streams on FT8 and its like, whose tones pair as RTTY's do, and
  they never read.
- **A stream's frequency** is the dial plus its pitch on an upper sideband
  and minus it on a lower one (`rfHzFor`), restamped as the dial moves. In
  RTTY (`RTTY` or `RTTY-LSB`, as drivers name it after the radio, and
  `RTTY-R` or `RTTY-USB` reversed) the dial shows the mark, taken to be
  heard at the make's default (`rttyMarkHzOf`): 915 Hz on an Elecraft,
  its PITCH, and 2125 Hz on every other. A tone higher than the mark is
  lower on the air, and higher in RTTY-R. A watch reads its one stream
  at that mark until the operator types another. In CW the dial
  is where the radio hears its own CW pitch, which the app does not know,
  so a CW-mode stream shows its pitch instead.
- **A CW watch moves its stations with the dial.** As the dial moves in a
  mode that names a sideband, the watch shifts the modem's found streams
  by as much (`toneShiftHz`): against the dial on an upper sideband, CW's
  own included, and with it on CW-R, CW-L and the lower ones. Left where
  they were, they would hear nothing, and the search would open new ones
  on the same stations. A change of mode moves nothing.
- **A stream's text** is its final copy and then what is still pending,
  which each piece that is not final replaces.
- **An RTTY watch** tells its modem the tones are reversed while the
  radio's mode is USB, DATA-USB, RTTY-R or RTTY-USB, and turns them as the
  mode does.
- **An FT8 or FT4 watch** keeps the last 600 decodes, each placed on the
  dial as it was while its slot was heard: decodes arrive seconds after the
  slot ends, when an operator hopping bands has moved on. The watch keeps a
  minute of the dial's changes, on the system's clock, for that.
`modemsAvailable(settings)` is the gate: the `modem` experiment, on a device
with the engine.

**The Signals pane** is the built-in extension `extensions/core/signals`,
behind the same experiment, a panel on `host.modems` (§ 8) with its
controls in a scene. Each placement reads Radio A with the kind
`host.modems.kindFor` names for its mode and dial (Auto) unless the
operator picks one, and asks again every two seconds and as the operation
changes; while the radio does not say, as through a reconnect, it keeps the
kind it reads. In CW or RTTY it reads all stations or one at a pitch (a
mark, in RTTY), at the Min SNR its bar sets (Auto, 6 to 30 dB), a line for each: its frequency or pitch, speed and SNR, and
the last three lines of its text. In FT8 or FT4 it lists each decode as
WSJT-X's band activity does — UTC, dB, DT, tone and message, the newest at
the bottom, a rule between slots, CQs marked out.

**Its spots** go on the board under its own source, `signals`, by the rule
the Skimmer pane spots by (`extensions/shared/cqSpotter.ts`): one spot per
call, band and mode, put again at most once a minute while the station
calls, off ten minutes after its last CQ, and all of a placement's off when
it reads another kind, loses its audio or leaves the layout: nothing hears
then whether they still call. An FT8 or FT4 CQ (`ftxCqOf`: `CQ`, perhaps a
word such as `DX` or `POTA`, the call, perhaps a grid) is spotted on the
dial, as any FT8 spot is: every station in the passband is worked from
there. It spots no CW or RTTY: the Skimmer pane does (§ 10), and two panes
spotting one CQ by two readings would put the station up twice. The
sources `signals` and `skimmer` are the app's own: refused to any
extension that is not, and shown in an operation without assistance, as
the local spots are: the station's own radio heard them. Where the board
meets their spot and another source's report of the same station
(`mergeSpotsByCallAndFreq`), the row is theirs, its frequency, time, icon
and label, and the other reports add only their references (a park, a
summit); the operator's own local spot keeps its row.

## 8. Extensions: `host.modems`

```ts
const cw = host.modems.open("cw", { radio: "A" })
cw.onstate = (s) => {}   // { kind, problem, searching?, audioHz? }
cw.onstream = (s) => {}  // { id, state, tracked, audioHz, widthHz, rfHz?, snr?, wpm? }
cw.ontext = (t) => {}    // { streamId, text, final, timeMillis, audioHz, rfHz?, snr?, confidence?, wpm? }
const id = await cw.track({ audioHz: 600 })
await cw.search()
```

- **A lease on the app's watch** (§ 7), shared by every extension reading
  that radio and kind, or for `cwSkimmer` and `rttySkimmer` a skimmer of the handle's own (§ 10)
  (`ModemHostCalls`, `app/lib/services/extensions/modem_host_calls.dart`,
  reached through `RadioHostCalls` as a radio read).
  The watch tells its leaseholders what it hears one event at a time
  (`ModemWatch.heard`, synchronous, so each is read before the next changes
  the views); the host calls turn each into a handle's event at once and
  send it on a microtask, so an extension's handler never runs inside the
  watch's own event. A modem that closes says each stream `lost` first:
  the next one numbers its streams from 1 again. A handle opened on a
  modem already reading is sent its streams as they are.
- **Steering is shared.** `track()` and `search()` call the watch's
  `listenAt` and `search`, so they change what every extension on it
  reads, and the last change holds; each leaseholder hears the change as a
  `state` event. No arbitration between leaseholders: two extensions both
  steer one modem, as two operators would one radio. `kindFor(radio?)`
  names the kind the watch would read the radio with as tuned
  (`decoderKindFor`), or none while the radio does not say.
- **How weak a station is read** is the operator's, one setting a kind:
  `setMinSnr(db)` (3 to 40, null for the decoder's own) sets it for
  every CW or RTTY modem on every radio, the pane's included, or for
  every skimmer of that kind, and `ModemService` keeps it in the radio
  settings (`modemMinSnr`). Each `state` event carries it as `minSnr`.
- **The CW speed expected** is steering, not a setting: `setSpeed({ wpm,
  lowWpm?, highWpm? })` (5 to 60, the range either side of `wpm`) sets
  `ModemWatch.setSpeed` for every reader of the radio's CW modem, the last
  set holding, or a skimmer's for the channels it opens next; null is the
  decoder's own. The app keeps none: the extension that wants one sets it
  as it opens the modem. `state` carries it as `speed`.
- **FT8 and FT4 decodes** carry WSJT-X's `decode` field names (`time`,
  `snr`, `deltaTime`, `deltaFrequency`, `mode`, `message`), so an extension
  that reads WSJT-X over UDP reads the built-in decoder with the same code;
  `mode` is `FT8` or `FT4`, where WSJT-X writes a symbol. They take no
  steering.
- **The lifecycle of `host.protocols.listen`**: events arrive outside hook
  calls, under a socket id the kernel reserves; a runtime restart closes
  handles with no `onclose` (reopen from `onActivation`); a bundle holds at
  most 8; and an open refused — no modems in the build, as on the web, an
  unknown kind or radio — ends in `onerror` then `onclose`.
- **`requiresRadioRead` is the grant**: a modem reads what the radio hears,
  which the operator already lets such an extension read. No capability of
  its own.
- It lands in API 35, with its page in `docs/extensions/radio.md`.

## 9. Transmit

FT8 and FT4 transmit; CW stays on the radio's keyer (`sendRadioCw`), and
RTTY does not.

- **The audio is a voice message's.** `Modem.synthesize` makes a message's
  tones (`ft8_lib`'s encoder, GFSK-shaped), scaled to half of full scale,
  written as a WAV and played by the radio's `ComputerVoiceKeyer` through
  `playMade`: the same output device, PTT, lead and tail, and the same
  refusals, as the operator's voice messages. While the radio's Phone
  Keying plays voice messages from this computer, that keyer plays FT8 too;
  otherwise a keyer of FT8's own does (`CatService.computerVoiceKeyerFor`),
  for any connected radio this computer can key — Phone Keying picks where
  voice messages come from, not whether this computer's audio reaches the
  radio. Never both on one radio, or they would key over each other. Keyed
  for a message, the radio counts as transmitting, as it does for a voice
  message, so an antenna switch waits. A message made for one transmission
  shows in no voice memory and is followed by nothing.
- **Timing is the air's.** A message keys at its slot's start plus
  `kFtxStart` (0.5 s, WSJT-X's) less the keyer's lead, on `realNowMillis()`,
  never the app clock, or developer time travel would move it off the
  air's schedule ([time.md](time.md)). Asked for late in the slot, it goes
  in that slot up to `kFtxLateStart` (1 s) late, the rest of the message
  still fitting; later, in the next. The limit is the slot's, never a
  second from whenever a timer fired.
- **A reply waits for its slot to be read.** The decoder reads a slot once
  its audio is whole, about half a second into the next, and says so with
  a `slot` event after its decodes (`ModemSlotEvent`, `HeardSlot`), one for
  a slot that held nothing too. The Signals pane sends a QSO's next message
  on that event, and the app keys it up to `kFtxLateStart` late. A slot
  whose read has not come 0.7 s into ours (well inside the app's cut-off,
  1.5 s less the keyer's lead) counts as heard empty: the
  message due goes again and counts a try, so a QSO whose audio went away
  gives up as an unanswered one does. A message asked for ahead of a slot
  that then moves the QSO on is taken off (`stop()`) for the answer;
  without both, the answer would either go before the report it answers
  is decoded, or wait on decodes that never come.
- **The sequence** (`extensions/core/signals/src/ftxQso.ts`) is the
  standard one: CQ, grid, report, R-report, RR73, 73, answering or calling,
  from whichever step the other station's message puts it at. Only
  messages to us from the station worked move it, and `RR73` is never a
  grid; a message unanswered goes again, five times, then the QSO gives
  up. It is complete once the reports are exchanged and our RR73 or 73 is
  out. A message counts for the step it was sent for: an answer read while
  it was on the air moves the QSO on, and what is due then has not gone
  out yet. The Signals pane runs it, one QSO per placement, on its
  handle's `transmit()`, `onslot` and `stop()`.
- **The operator's surface** is the Signals pane's: Call CQ, a click on a
  decode to call its sender (a CQ answered, a station calling us worked as
  our CQ would have), the slot to call in, the tone, Stop, and *Log on 73*.
  Each step fills the logging fields through `host.updateDraft` (call,
  grid, reports, mode, and the dial's frequency and band, so the fill never
  moves the radio) as it learns them: the first as a new contact, which
  brings the logging pane forward, the rest as patches; only while Radio A
  is the one the operator logs on, and only into the operation the QSO
  started in. With *Log on 73* on, a complete QSO is
  logged once, through `host.logQso`: the fields, as their Log button does,
  while they still hold it (the same call and reports), so the refs and
  notes the operator added go in; on its own when the operator has since
  made the fields another contact, which stays. A log the fields refuse, as
  a contest's missing exchange does, stays in them and the pane says it was
  not logged. The QSO lives with the placement: it ends when the placement
  leaves the layout, or the pane reads another kind.
- **Escape stops it.** The transmitter registers in
  `CatService.scheduledKeying`, which `stopKeying` runs, as it runs a
  waiting PTT: a message on the air stops its voice, one waiting for its
  slot never keys, and its `transmit()` answers `stopped`. Every FT8 and
  FT4 watch then tells its leaseholders (`HeardStop`, a handle's `onstop`),
  whether or not a message was waiting: a QSO is between its messages most
  of the time, and the pane's ends there. A message sent in the last two
  slots counts as one stopped, once, so that Escape does nothing else
  ([logging-fields.md](logging-fields.md)): the next press is the fields'.
- **Extensions** transmit one message at a time through a modem handle,
  under `requiresRadioWrite`, which already lets them key the radio, as
  receiving needs only `requiresRadioRead` (§ 8); there is no modem
  capability of its own. The app sends; sequencing is the extension's. A
  message counts for its handle alone: `stop()` and closing the handle
  stop it, waiting or on the air. A radio holds one transmission among its
  FT8 and FT4 transmitters, which share its keyer: a message is refused,
  `busy`, while another holds the radio, and each `transmit()` answers
  with its own outcome.
- **Logging** is `host.logQso` (API 35), under `requiresLogWrite`, a grant
  of its own: filling the draft (`requiresDraftWrite`) leaves the operator
  at the Log button, and logging without them is more than that.

## 10. IQ and the skimmers

A skimmer reads every CW or RTTY station in a range of a radio's IQ, where a
watch reads the radio's audio passband.

- **IQ modems** are a second table of kinds (`ModemIqKind`: `create`,
  `destroy`, `set`, `retune`, `process`, `gap`), opened with
  `halo_modem_open_iq` and fed by `halo_modem_write_iq`: interleaved I and
  Q at the IQ's rate, around its centre in Hz. A write copies into the
  modem's ring (a second of IQ, 2^20 frames at most) under its lock; a new
  rate or centre drops what was not read and has the kind `retune`. The
  modem's thread reads up to 16384 frames at a time, and a ring that
  overflowed is a `gap`. An IQ kind's events carry their frequency on the
  air: its `hz` is the IQ's, not a tone. `halo_modem_new_iq` and
  `_feed_iq` are the offline pair, as for audio. In Dart:
  `AudioEngine.openIqModem(kind)`, `Modem.writeIq`, and
  `Modem.offlineIq` with `feedIq`.
- **`cwskim` and `rttyskim`** (`halo_modem_skim.c`) read `from` to `to`,
  in Hz on the air. Either 0 is the IQ's edge, 0.45 of its rate either side of the
  centre, past which the radio's own filter rolls off; past 250 kHz wide it
  reads the middle 250. Each time it is set or the IQ moves, a `range`
  event says the range it reads, clipped to the IQ, or no range when none
  of it lies there. It mixes the range's middle to zero and halves the
  rate with 23-tap half-band filters while the next rate is still twice
  the range: any closer, and a station just past the range folds back
  into it through the filters' skirts.
  - **Crashes.** Before all that, at the IQ's own rate, a noise blanker
    zeroes lightning's impulses: a sample with 16 times the power of the
    band (a reference rising to it over 50 ms and falling over 3 s, so it
    holds through a station's pauses) and 16 times that of the last
    0.2 ms. A crash is a train of such impulses, each a fraction of a ms;
    through the channels' filters, unblanked, each would be a mark tens of
    ms long at every station. A station keying on rises over its key's
    edge and is seldom sudden enough. One keyed hard, or so far over the
    band that its edge is, loses its first 2 ms: a run over is judged
    2 ms at a time, and one that is a tone (each sample turned from the
    one before, as a carrier's is and a crash's noise is not) is a
    station, its power the reference after it. A run over for 50 ms, tone
    or not, is no crash either, and sets the reference the same way. A
    blanked hole breaks every carrier, spreading its power across the IQ
    as a hard key does, so the search leaves out any frame with one, and
    takes those only when every frame since the last search had one, as
    under a power line's or an engine's impulses. Then it says so, an
    `impulses` event, and says they passed once 8 searches in a row have
    had a frame without: through their splatter some stations go unfound,
    and the operator is told why. A crash holes a frame or two of a
    search, not all of them, and says nothing. A crash's impulses under
    a loud station's power go through: the blanker cannot hear them there.
  - **Finding stations.** Every quarter second, a Hann-windowed FFT with
    bins of 25 Hz or less, its power averaged and smoothed, finds the
    peaks 12 dB (`threshold`) over the median, placed between bins by a
    parabola. A station within 60 Hz of a channel is that channel's: none
    opens closer to another.
  - **Sidebands.** A loud station's keying puts peaks either side of it,
    clear of the floor: some 60 dB under it a few hundred Hz off for a
    shaped key, out past 5 kHz for a hard one, and as wide for unshaped
    RTTY. Its **skirt** is how far under it they may stand: 25 dB near
    it, else 50 dB at 1 kHz, 20 dB more a decade on, as a hard key's
    clicks fall away. A peak further under a stronger one than its skirt
    is that one's, and no station; a station as deep is lost in them.
    For CW the skirt reaches 2 kHz: past it a shaped key's sidebands are
    long gone, and a peak that deep is judged as a click is, not dropped.
  - **Clicks** (`cwskim`). A peak within 20 dB of a louder station's
    skirt, and 15 dB under it, or under the skirt past its reach, may be a
    harder key's click. Its channel opens held: its decoder hears its marks
    against the four loudest such channels' keying, at the same moment on
    each, as the CW kind does its neighbours' (§ 4). It shows once its
    marks are its own, and four clicks in a row close it, to be found and
    judged again. Eight are held at most, the strongest first: a hard
    key's clicks, closed and found again in turn, would hold every channel
    there is.
  - **Reading them.** Each carrier gets a channel, up to `streams` (64, the
    most), the nearest channel claiming it, and the channel follows it
    by half its error each look: mixed to zero, filtered down to its own
    rate, through a 500 Hz Butterworth there, brought to 8 kHz, and up to
    a 1000 Hz tone that a `cw`
    kind of its own reads as one stream (§ 4), starting at `wpm`. The
    channels share one transform of the front end's stream, filtered by
    overlap-save: each takes the 128 bins around its own, at least 8 kHz
    of them, through a 2 kHz Blackman low-pass taken to those bins, and
    turns them back at its own rate, 8 to 16 kHz, so a channel costs what
    it hears and not the front end's rate. It is narrowed before it is
    brought to 8 kHz: the straight line between samples that does that
    folds what lies the rate less 8 kHz off the middle onto it, a
    neighbour well inside the 2 kHz. `packages/halo_audio/tool/skim_bench.dart`
    times the skimmer on a band of keyed stations. A
    channel not seen for 15 s closes, its stream `lost`; a new range or a
    retune closes them all.
  - **RTTY** (`rttyskim`): a station is two clear peaks 170 Hz apart, give
    or take 20, the weaker within 10 dB of the stronger, placed at its
    mark, the higher on the air. Its channel is mixed to the pair's middle,
    so it hears the mark 85 Hz above the 1000 Hz tone and the space 85
    below, and an RTTY kind of its own (§ 5) reads it, reversed, as an
    upper sideband hears it. Two CW stations a shift apart pair too, and
    never lock. It takes no `wpm`; 45.45 baud at 170 Hz is the one RTTY
    it reads.
- **The radio's IQ.** `CatService.listenIq(node, listener)` hands a
  listener the IQ the node's scope is transformed from (`IqSession`: an
  rtl_tcp or USB SDR, a TCI server's IQ, a Flex's DAX IQ). It counts as a
  display does: the scope runs and an SDR stays connected while one
  listens, through reconnects. `hearsIq` says whether the IQ reaches its
  listeners; a scope the radio sweeps itself, or a server that sends
  sweeps, has none.
- **`ModemService.skim(radio, {kind, fromHz, toHz, streams})`** opens a
  CW or RTTY `SkimmerWatch` on the radio's scope node (`spectrumNodeFor`,
  an SDR picked for it, followed as the pick changes). It is its own, not shared,
  beside the radio's watches and other skimmers: a CW watch on the dial
  and skimmers on two bands run at once. It says `noIq` while there is no
  IQ to read, and `outOfRange` while its range lies outside the IQ there
  is, and its streams carry `rfHz` and no tone. It spots nothing.
- **`host.modems.open("cwSkimmer" | "rttySkimmer", { fromKHz?, toKHz?, maxStreams? })`**
  opens one for an extension (§ 8), and `setRange()` moves it; it takes
  no `track()`, `search()` or `transmit()`.
- **The Skimmer panel** is the built-in extension `extensions/core/skimmer`,
  behind the same experiment. Each placement of its pane (it may be placed
  more than once) runs one skimmer, on the radio, mode and range its form
  names, from the moment a layout holds it until no layout does: the
  panel's `onPlacement` says so, whether or not the pane is on screen, so a
  pane behind a tab keeps spotting. Its Min SNR sets every skimmer's of its kind. It lists the stations it reads by
  frequency, and spots the ones calling CQ by the Signals pane's rule
  (§ 7), under a source of its own, `skimmer`; a spot goes once no placed
  pane heard it. A station is calling CQ once it has sent `CQ`, then within
  six words, with nothing but `DE`, the call and who the CQ is for between,
  its call twice, and nothing since (`cwCqIn`): `CQ DE K1ABC K1ABC`, `CQ POTA K1ABC
  K1ABC`. A call heard once is as likely a misread as a station. The spot's
  label is how it was heard and the CQ, past any lone letter, as likely a
  misread: `Heard 17 dB 24 WPM - CQ POTA`. The pane says in itself why a
  click did nothing (the radio transmitting, no operation in front) rather
  than failing it.
  A click on a station's frequency tunes the pane's radio there, in the
  pane's mode where the radio has it; one on its call puts it in the
  logging fields as a spot's tap does (`host.suggestQso`).

## 11. Licensing

Permissive code only: the app is MPL-2.0.

- FT8/FT4: Karlis Goba's `ft8_lib` (MIT), vendored with the KISS FFT it
  carries (BSD-3-Clause).
- Filters and mixing, past what a kind writes for itself: `liquid-dsp`
  (MIT).
- Not WSJT-X, JTDX or fldigi, which are GPL.

The CW decoder is the app's own; `ggmorse` (MIT) was the alternative.

## 12. Phases

1. **The host and CW receive.** The tap, the host, the CW kind, the tests,
   `ModemService` and the pane. Done.
2. **RTTY receive** (§ 5), and the pane reading CW or RTTY. Done.
3. **FT8/FT4 receive** (§ 6), the pane listing decodes, and CQs as spots.
   Done.
4. **`host.modems`** (§ 8). Done.
5. **FT8 and FT4 transmit** (§ 9): auto-sequenced QSOs in the pane, and
   `transmit()` for extensions. Done.
6. **IQ input with CW and RTTY skimmers** (§ 10): several modems on a radio, the
   pane spotting for itself, modems not at all. Done.
7. **The Skimmer panel**, a built-in extension on `host.modems` showing
   and spotting what a skimmer reads. Done.
8. **The Signals pane as an extension**, off the app's native views, with
   `host.logQso` and `host.modems.kindFor`. Done.

## 13. Open

- **The dial at the frame.** A stream's frequency is stamped from the dial
  as the event arrives; a decode heard just before a retune takes the new
  one. The design is for the host to hold the dial and sideband in force
  from a frame on, and stamp each piece of text from the frame it began.
- **The RTTY mark.** A radio set to another mark than its make's default
  (1275 or 1615 Hz, say) has its stations placed off the dial by the
  difference, and its one stream read where no station is. The mark
  belongs in the radio's state, read over CAT where the radio says it.
- **The CW pitch.** Drivers fold CW-R into CW and the app has no radio's CW
  pitch, so a CW-mode stream has no frequency. Both belong in the radio's
  state.
- **Decodes as band annotations.** The stations heard, marked on the band
  scope at their frequencies, as spots are; left for a later stage.
- **Band plan gaps.** `modeForFrequency` has no FT4 window at 3575 or
  24919 kHz, FT4's calling frequencies there: Auto reads FT8 on the
  first and CW or RTTY on the second until the band plan has them.
- **Audio for a modem alone.** A modem should keep a radio's receive audio
  open while it reads, whether or not the operator listens in the app; on a
  Flex that costs a DAX channel per slice, as listening does.
