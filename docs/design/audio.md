# Audio

HaLo carries a radio's audio itself: the radio's receive audio to the
operator's headphones, and the operator's microphone and the voice keyer's
recordings to the radio's transmitter. It does so over the radio's own network
link where it has one (a FlexRadio's DAX, an Elecraft K4's remote connection,
an Icom's LAN audio stream) and through a sound device where it does not (a
K3, an IC-7300 on USB). No virtual sound device sits between HaLo and a radio:
no DAX driver, no BlackHole, no Loopback. The same machinery carries audio
between two HaLo devices, and between HaLo and a program that is not HaLo —
a Jitsi meeting among them, through a page in the operator's browser.

Status: implemented in part behind **EXP AUDIO**. Flex DAX and the K4 secure
connection use the engine for live listening and microphone routes. K4 live
audio remains source-derived and unverified on hardware. The computer's
voice keyer keeps its existing recording and file-transmit paths
([cat.md § The computer's voice keyer](cat.md#the-computers-voice-keyer)).
The peer and external endpoint work below remains design, in the phases of § 12.

## 1. Scope

- **Desktop** (macOS, Windows, Linux) builds the engine. The C is kept
  portable — miniaudio runs on iOS and Android — but the mobile builds, with
  their audio sessions, permissions and background modes, come with the peer
  phase, when a phone as the listening end is the use. **The web** has no
  engine: it has no UDP and no FFI.
- **WebRTC is not in the app.** `flutter_webrtc` costs 12–29 MB per platform
  on an app of 70 MB zipped. Where WebRTC is the only way in (a Jitsi
  meeting), the operator's own browser runs it (§ 10).
- **Behind an experiment** (`audio`) until it ships. Neither tester notes
  nor release notes mention it before then.

## 2. The engine

`packages/halo_audio` grows from playing and recording files into a live
audio engine: miniaudio and a C core, driven from Dart over FFI.

**Dart configures; C moves samples.** Dart opens and closes endpoints, builds
the routes between them, sets gains, opens and shuts the transmit gate, and
runs every protocol's control plane — a Flex's `stream create`, an Icom's
handshake, a peer's offer — as the drivers do today. Every per-sample and
per-packet step runs on native threads: device callbacks, mixing, resampling,
jitter buffers, codecs, and the sending and receiving of audio datagrams. A
Dart isolate cannot hold a deadline of a few milliseconds: it shares its heap,
and its pauses, with the UI isolate, and its thread has no raised priority.
For live audio, whatever a sender holds ahead is added latency, so the
longest stall of the thread that sends sets the floor under mouth-to-ear
delay. A native sender needs one packet ahead; a Dart one, by estimate, three
or four.

The K4 secure connection is an exception to this native packet path. CAT,
PAN and audio share one Dart-owned TLS connection. Its raw audio decoder,
12-to-48 kHz receive interpolation, microphone FIR decimation and 60 ms
packet pacing stay in Dart. The native engine owns its sound devices,
routes and clock bridges as usual. This reuses the secure connection's
ownership and framing, with the timing limits of a Dart sender. Flex's UDP
receive and transmit endpoint stays native.

**Threads.** Each sound device runs on miniaudio's real-time callback thread.
Each network endpoint has a receive thread (a blocking receive with a short
timeout, so it can be told to stop) and, when it transmits, a sender thread
that paces packets against the monotonic clock at raised priority
(`mach_wait_until` / `clock_nanosleep(TIMER_ABSTIME)` / a high-resolution
waitable timer). None of them allocates, locks a mutex, or calls into Dart.
They meet in single-producer single-consumer lock-free rings. Configuration
from Dart is posted to them as a new immutable route table, swapped in
atomically between periods; the old one is freed off the audio thread.

**Back to Dart only at human rates.** Levels for the meters, an endpoint's
statistics (depth, late and lost packets, the resampler's ratio) and its
failures are posted through a `NativeCallable.listener`, a few times a second
at most — never per packet.

**One internal format.** 48 kHz, 32-bit float. A source is mono or stereo;
the operator's mix is stereo. Every endpoint converts at its own edge: a
Flex's 24 kHz big-endian floats, a K4's 12 kHz 16-bit, an Icom's 48 kHz
16-bit, a sound card at whatever rate it runs.

## 3. The clocking rule

**Every boundary between two independent clocks has exactly one clock
bridge**: a jitter buffer feeding an adaptive resampler. A radio's sample
clock, each sound card's, each peer's and the host's monotonic clock are all
different crystals, tens of parts per million apart. Without a bridge, a
buffer between two of them fills or drains by a few milliseconds a minute,
and over a contest it drops out or grows a delay nobody chose.

**Every route is a bridge** (`halo_audio_engine.c`): a ring the source's
thread writes and the sink's thread reads through a cubic interpolator,
whose ratio — up to 2000 ppm either side of nominal, 3.5 cents, which no ear
hears on a voice — is steered to hold the ring's depth at a target. Two
routes from one source are two rings, so a sink that stops reading never
holds up another. The depth is measured at each read, averaged over half a
second, and steered by a proportional term (1000 ppm per 10 ms of error)
plus an integrator that learns the two clocks' steady drift; without it the
depth sits off its target by the drift, 2 ms at 200 ppm.

**The target is measured, not configured.** In one-second windows the
bridge records how far the depth dips below its average at the end of a
read (a packetized writer's sawtooth and the read period) and, when the ring
runs dry, how long the writer stalled (the depth it held plus the silence
after). The target is a 2 ms margin plus the deepest dip plus the longest
stall of the last twenty windows: a stall raises it at once, a repeat of it
finds the ring deep enough, and twenty seconds without one let it drain back
by resampling, never by cutting. A wired LAN settles it at a few
milliseconds; Wi-Fi's power-save bursts of 50–100 ms push it up, and that is
the right trade on Wi-Fi. How far it may go is the radio's Receive Audio Max
Buffering, on its equipment node under More: 40, 100, 250 (the default) or
500 ms, the route's maximum twice that. It is per radio because it is set
by the network the radio is reached over, and the operator is the one who
hears whether the delay or the dropouts are worse. A radio whose packets
outlast the shortest choice offers only the ones it holds to (its driver's
`shortestReceiveAudioDelay`): a K4's 60 ms packet lands on a 40 ms target
past its 80 ms maximum, and the route would cut into every one. A choice
saved below that is heard at the next one up.

**Samples are dropped or inserted only at a fault, and never with a
click.** An empty ring holds the last value and fades it out over a
millisecond, then fills again: the first time to the route's start depth,
after that to its target, the wait past the start not counted as a stall.
Refilled only to the start, a ring grows back toward its target at
the steering's 2 ms a second, and a stall whose audio never comes runs it
dry again long before it gets there (Opus's loss concealment takes this
place for an Opus stream). A ring past the route's
maximum fades out, is cut back to its target, and fades in. A writer that
finds the ring full fades out the end of what fits and fades in when it can
write again; it keeps a fade's worth of room behind every whole write so
that the write that does not fit always has room to fade out. Each is
counted in the route's statistics.

What paces each side:

- **Receive** (radio → headphones) is paced by the output device: its
  callback pulls the mix, and each source's route is its bridge into it.
- **Transmit** (microphone → radio) is paced by the radio, which plays what
  arrives as it arrives. Where the radio also sends a stream, the rate its
  packets arrive at over many seconds is the radio's clock, and the sender
  can be slaved to it — the rate, not a timestamp: a Flex's `dax_rx`
  carries fill where its timestamps belong (§ 6). Until then the sender
  paces against the host's monotonic clock and re-anchors at every key,
  which a radio's buffer absorbs over an over's length. The bridge sits
  between the microphone and the sender.

## 4. Endpoints

An **endpoint** is anything audio enters or leaves the engine through. Each
says:

- its direction (source, sink or both), channels and native rate;
- its clock: a device, a remote clock it can estimate, or none it can see;
- its frame size, and how far ahead it must be fed (a sink) or how deep its
  bridge starts (a source);
- what it does with silence: a Flex on DAX transmits noise when nothing
  arrives and must be fed silence while keyed; a K4 keys on every audio
  packet and must be fed nothing outside the over (cat.md § The computer's
  voice keyer);
- its failures, posted to Dart with a reason the operator can act on, and
  routed through `ErrorPolicy` like the voice keyer's (`VoiceAudioFailure`).

A **tap** is a sink of its own kind that copies a source on the source's
clock for a reader on another thread: how a modem reads a radio
([modems.md § 2](modems.md#2-the-tap)).

The endpoint contract sits at the engine's rings. Framing a protocol's
packets is the endpoint's own business, so moving one endpoint's framing from
Dart to C (or back) changes nothing about routes, mixing or the UI.

**The engine owns an audio endpoint's socket.** A radio sends its audio to
the same UDP port as other traffic: a Flex's meters arrive on the client's
`udpport` with its `dax_rx`, and an Icom's audio session carries its own
handshake and keepalives. So the engine's datagram socket claims the packets
of the streams it has been told about (by VITA stream id, by session) and
queues every other datagram for Dart, which drains it as it drains a
`RawDatagramSocket` today. Dart sends its own datagrams (a keepalive, a
retransmit answer) through the same socket. A Flex session's meter socket
and an Icom's audio session move onto it.

## 5. Routes

A **route** joins a source to a sink with a gain and a mute. Two kinds of
route per radio:

- **Receive**: the radio's receive audio to the operator's output device.
  Under SO2R the ears are decided by the rule that already exists,
  `wantedSo2rAudio` and `so2rEarFor` (`so2r_audio.dart`), applied to each
  radio's receive route as pan and mute. That works for any two radios whose
  audio HaLo carries — a Flex and a K4 with no switcher box — and it joins
  the Station Configuration's switcher pick as a third kind beside a box and
  **Built into** a Flex.
- **Transmit**: the operator's microphone, and the voice keyer's recordings,
  to the radio's transmit audio, through the **transmit gate**.

**The transmit gate** opens only while HaLo holds that radio's key for the
operator's voice — the PTT key, a footswitch through HaLo, a voice keyer
message — as `CatKeying` already tracks it, and shuts when the key drops or
the radio reports it has dropped it. It ramps over 5 ms either way, so a gate
never clicks on the air. A live microphone never reaches a radio with the
gate shut, whatever the route says. Switching the radio's transmit source to
the computer (a Flex's `dax`, an Icom's DATA OFF MOD, a K4's `MI` or `EM`)
stays with the driver's `ComputerAudioPttSession`, with its read-back and its
owed restores, as it is for the voice keyer today.

**The operator talks through HaLo per radio, into one microphone.** The
microphone is the operator's, picked beside the positions
(station-model.md § 6.1), because they speak into one microphone whichever
radio is keyed. Each position's transmit audio (`txAudio`, the set's
**Microphone**) says whether the operator's key on its radio sends that
microphone. The operator's key means the PTT key and anything else they key
through HaLo.
A CAT server client's key stays a plain key, since a digital-mode program
sends its own DAX audio and HaLo's stream would take its place. On a Flex
the session owns a `dax_tx` stream on the engine's socket once it is bound
(`flex_dax_talk.dart`). The key claims it (`stream set tx=1`), starts
sending silence, opens the microphone and routes it in, then turns DAX on,
sends `xmit 1` and opens the gate. The unkey shuts the gate first, takes
the microphone's route away once the gate's ramp is through, and keeps
feeding silence for 150 ms past the `xmit 0`. If the stream is not granted,
or the microphone will not open, nothing is keyed. The radio's own mic is
not what the operator is speaking into. The operator hears whatever the
radio's monitor puts on the slice's audio; HaLo adds nothing of its own.
The sender runs on the computer's clock and is not slaved to the radio's:
with the key capped at a minute, 50 ppm comes to 3 ms.

**The microphone stays open between overs in a phone mode.** Opening a
device at each key takes long enough to clip the first syllable, and a
Bluetooth headset switches profiles, its sound changing, every time its
microphone opens or closes. So once an over ends on a radio connected in a
phone mode that takes the operator's voice through this computer
(`CatService.holdsMicrophone`), the microphone stays open for five minutes,
counted again from each over, and the next over routes the same device in.
A voice message starting on such a radio opens it ahead of time, since the
operator may break in at any moment. Anywhere else it closes with the
over, so the system shows it listening only while HaLo transmits or is
about to: it closes at once when the radio leaves the phone modes or
drops, or the operator picks another microphone
(`RadioAudio.reviewMicrophoneHold`), and a device that goes away is opened
again at the next over. So is one that stops delivering while held, as a
device the system left started across a sleep, or under a sound server
that restarted, can: its frame count (`AudioEndpoint.framesIn`) standing
still for a quarter second, where its peak could not tell it from a muted
microphone. Reused, it would carry every over as silence with nothing to
say so. A held microphone is no part of the loop latency
measurement (§ 8) until an over routes it.

**The voice keyer becomes a source.** A recording plays into the transmit
route through the gate like the microphone does, and `PacedTransmitAudio`'s
Dart pacing is retired once the live path has carried a message on air.

**CW sidetone is local.** The engine generates it from HaLo's own keying,
into the operator's mix, and never waits for the radio's monitor to come back
— over a peer or a meeting that round trip would be heard as lag.

## 6. Radio endpoints

| Radio | Receive | Transmit | Format | Evidence |
| --- | --- | --- | --- | --- |
| FlexRadio, `dax_rx` / `dax_tx` | per slice, a DAX channel | `dax_tx` stream owned by HaLo | 24 kHz stereo float32 BE, 128 frames; RX VITA type 3, TX type 1 | TX on air, RX captured over Wi-Fi (FLEX-6600) |
| FlexRadio, `remote_audio_rx` / `_tx` | the radio's own headphone mix | the mic through the radio's TX chain | Opus, or uncompressed | not captured |
| Elecraft K4, remote (9204) | Main = left, Sub = right, each heard on its own | mono microphone copied to both channels | EM1 S16LE stereo, 12 kHz; TX 720 frames | QK4 source and protocol observations, live audio unverified on hardware |
| Icom, LAN audio (50003) | the audio session's stream | the same | 48 kHz 16-bit LE mono, 480 frames | from wfview's source, not met on hardware |
| Any radio, USB codec | a sound device | a sound device | the device's | miniaudio |

**FlexRadio receive uses DAX first.** A slice's `dax_rx` is the format already
captured, and it is per slice, so the engine mixes and the SO2R ears rule
applies to it like to any radio. It costs a DAX channel per slice, which the
operator's GUI client shows and which a digital-mode program may already be
using. So a slice already on a DAX channel is heard on that channel and
left on it; a slice on none gets the lowest channel no other slice holds
(`slice set <n> dax=<channel>`), and is taken off it when the stream stops
(flex_dax_rx.dart). A slice the operator moves to another channel is
followed there; one they take off DAX is let go, not put back. The take-off
is sent as the session stops; a link that dies first leaves the slice on the
channel — owing it by radio and slice for the next session, as the SO2R
switcher owes its restores, is still to do. The radio keeps playing its own
headphone mix to the GUI client; the operator mutes that there.

**The operator asks for it per receiver**, under the `audio` experiment:
the Audio, Band Scope, Keying & Data dialog's Device Configuration offers each set's radio **Receive
Audio** and **Transmit Audio**: the radio's own stream (**Over network**), a sound card, or
(under Custom, § 11.3) **On The Radio**, for a radio whose `audio` brings channels in or sends them out
(station-model.md § 4). They are its position's `rxAudio` and `txAudio`
slots, picking the radio's own audio or None (station-model.md § 5.1). Per
receiver because a slice of a Flex is an entry of its own, which the radio's
editor does not reach; the editor keeps only how far behind the radio's
audio may fall, which every slice of it takes. Where HaLo plays what it
hears is the operator's, not a radio's: their headphones, which every radio
heard in HaLo is mixed into. Only a radio in a logging set is heard, and
takes the microphone: one that leaves its set is silenced at once and keeps
its connection, and its stream closes at its next connect. **Audio Mixing**,
a dialog opened by the mixer button at the end of Current Configuration's
Audio, Band Scope, Keying & Data row (in the slot the other rows give their
plug, red while anything in the mix is muted) once any radio's audio goes
through this computer, lists those radios by the letter the logging panel gives each and the
channel heard (`A: FLEX-6600 Slice C`), and holds the mix's volume, each
radio's level (a route's gain is the two together, applied as a slider
moves and stored as its drag ends), a mute beside each slider that keeps
the level to come back at (dragging a muted slider unmutes it), a balance
beside it that turns the far ear down (snapping to the centre from 40
to 60%). The operator's headphones and microphone are in the Audio dialog
(§ 11.3). The status
bar's speaker opens the same sliders, without balances or devices, and
turns red while the whole mix is muted — the mute is kept across launches,
so a station that comes back silent says why. The Mute key (⌘M, Ctrl+M
off a Mac; `app.toggleMute`) and the MUTE command mute the whole mix or
bring it back, each radio's own level and mute kept; ⌘M is the app's on a
Mac, whose Window menu's Minimize has no key. Last come the radios' own
transmit monitors (`A: Monitor`), each for a radio whose driver reads it for
the mode it is in: the radio's level, set on the radio and followed when
it changes there, with no mute or balance of the mix's
([cat.md](cat.md) § The transmit monitor). A set's radio the operator hears
on its own speaker or headphones, not through this computer, has its own
volume there instead, for a driver that reads it: **Radio Volume**, or a
FlexRadio's **Radio Speaker** and **Radio Headphones** (`A: Radio Volume`
under SO2R, once for both sets when they are two slices or receivers of one
radio, whose outputs are one), set on the radio and followed when it changes there, with a
mute where the radio has one (a FlexRadio's outputs) and no balance. Under
them, a radio that mixes its receivers itself — a FlexRadio's slices — has
a row for its own, named as in the mix, with the slice's level, pan and
mute ([cat.md](cat.md) § The radio's own volume); while SO2R switches the
slices on the radio, their mute and pan are the switcher's, and the row
holds the level alone. Audio Mixing
shows for them alone, under the audio experiment, even with nothing
through this computer; the mix's own Volume and the devices wait for a
radio that is, and so does "All muted": the mix's mute silences nothing
heard on a radio's speaker. The status bar holds the mix while a radio is
heard, here or on its speaker, not for one only talked to through here. While a
radio heard in HaLo is split, the side it transmits on is a row of its own
under it (`B: FLEX-6600 Slice D`, its letter the radio's VFO), mixed under
`splitMixKey` and in the radio's ear: muted until the operator unmutes it,
then kept as they leave it, so going split never doubles what they hear. A
session that hears it says so (`SplitAudioSession`) and asks its sink for
the link (`SplitAudioSink`): a FlexRadio opens the split slice's own
`dax_rx` stream, on a channel of its own, and gives it back as the split
ends; a K4 plays its sub receiver's channel, VFO B, turning the sub on as a
split begins if it is off and off again as the split ends if it turned it on.
The row is there only while that stream plays: a Flex with no DAX channel
left for it says so as the radio's audio problem. A K4 sub heard as a
receiver of its own takes over from that row. The session asks its sink for the engine
(`ReceiveAudioSink`) as it opens its UDP socket, so the meters' socket is
the engine's from the start — the slice's audio arrives on it — and a
change reconnects the receiver to take it. The stream is made only once the session is bound to the GUI
client and the slice has stated its channel.

**What a `dax_rx` stream carries**, captured on a FLEX-6600 (4.3.16) with
AetherSDR as the GUI client and slice A already on DAX 1: a bound client's
`stream create type=dax_rx dax_channel=1` answers `0x04000008`, and
`stream remove 0x04000008` ends it. Packets come to the client's `udpport`
at 187.5 a second — VITA type 3, class `0x00001C2D`/`0x534C03E3`, 263
words, 128 frames of 24 kHz stereo float32, big-endian — but the words
where the UTC seconds and the sample count belong hold fill (`0xa5a5a5a5`).
The header's 4-bit packet counter is the only sequence number.

**Over Wi-Fi the stream loses packets and holds them back.** Twenty seconds
of it, three times, from a Mac on Wi-Fi to that radio: 4–6.5% of the
packets never came (runs of 1 to 13 the counter sees, and longer ones it
cannot), and 63 gaps of more than 20 ms — up to 200 ms — held packets back
with nothing lost, then delivered them at once. The bridge's depth covers
the holding back (§ 3). The loss the endpoint covers itself: the counter
says how many packets are missing, and that many packets' worth of the
last one, repeated, take their place so the stream keeps its timeline.
Each repeat crossfades from the end of the one before over 1.3 ms, the
part of each packet held back for it, and the next packet crossfades in
from the repeat, so a lost packet or two sounds like the sound going on.
The repeat fades to silence after about 11 ms: longer, it is heard as a
buzz at its 4 ms period. Arrival time cannot stand in for the counter: a
gap of 200 ms with nothing lost looks like one with forty packets lost.
A run of sixteen or more lost reads as fewer, and the timeline is that
much shorter, which the bridge sees as a stall.

**`remote_audio_rx` / `_tx` come second**, from a read-only capture first:
whether a bound non-GUI client may open them at all, what `compression=none`
delivers, and whether the radio's speech processor and transmit EQ apply to
`remote_audio_tx` and not to `dax_tx`. For voice, that last answer may make
`remote_audio_tx` the better transmit path.

**K4 live audio uses the secure connection.** Under **EXP AUDIO**, Main and
Sub use the same per-receiver choices, engine, operator devices and
logging-set gate as Flex. Each set hears its selected receiver, Main
from the stream's left channel and Sub from its right. The shared session selects and
verifies `EM1` for listening or talking and holds it while any receiver,
microphone or voice-keyer message uses it. It restores the connection's
previous encoding after the last user ends.

Receive samples get the source-derived gain of 32 and linear interpolation
from 12 kHz to the engine's 48 kHz rate, with interpolation history reset at
sequence gaps. The engine route supplies its ordinary jitter and drift
handling. The microphone's mono 48 kHz route passes through a 63-tap
low-pass FIR before 4:1 decimation, then becomes EM1 stereo with the same
mono samples in each channel. A Dart timer sends a 720-frame packet every
60 ms while keyed. The packets key the K4 with the microphone's audio.
Release stops the stream, which lets the radio return to receive. Recording a message keeps
the existing recording path. The channel layout and formats are derived
from QK4's source and observations. Live receive, microphone use and runtime
EM changes remain unverified on hardware
([k4-remote.md § Live audio](k4-remote.md#live-audio)).

**An Icom's receive audio** is already streaming once the audio session is
open, and dropped unread; the endpoint reads it instead. The session opens
for receive when a route wants it, not just for the voice keyer.

Every probe that keys a radio needs the operator's go-ahead each time, reads
`rfpower` first and says the figure. A Flex probe binds to the GUI client
(`client bind client_id=<gui>`) before reading or setting anything under
`transmit`. Protocol facts come from captures and vendors' public documents.

## 7. Sound-device endpoints

A sound device is an endpoint whose clock is its own: the operator's
headphones and microphone, and a radio's USB codec. Each is opened at its
native rate, in mono for the microphone and in stereo otherwise, and bridged
to the engine's format. Devices are
named as the voice keyer names them — miniaudio's id written as hex, with the
name stored beside it — and matched the same way (by id, then by a name no
two devices share). A device that goes away stops its routes and is looked
for again; the system default never stands in for a device the operator
picked.

**A radio on a USB codec** has one of this computer's sound cards in its
position's audio slots (station-model.md § 5.1). Its receive audio is the
card's input, opened in stereo, as a codec carries a radio's two receivers
left and right, and routed to the operator's headphones while the radio is
connected (`RadioAudio.hearCard`): a radio switched off is not heard as its
codec's hiss. A card that is not there, or will not open, is said on the
radio's row, and looked for again at the radio's next connect. Its transmit
audio is the card's output: the operator's key on the radio routes their
microphone (§ 5) into the card for the over and keys the radio with its computer
audio (`ComputerAudioPttSession`), as the voice keyer does, and a source the
radio refuses lets go of the key and says so on the radio's row. Offered only
on a radio whose session says it switches to computer audio, so known once it
is connected; one that stops saying so keys as any other. The unkey ends the
over whatever changed during it, since a latched key outlives a change of
pick or set. The operator's
key only: a CAT server client's stays plain, since a digital-mode program
sends its own audio into the card.

## 8. Latency

Targets, mouth to ear, one direction; the measured figures replace these as
each phase lands.

| Path | Target |
| --- | --- |
| Microphone → Flex on the same wired LAN | ≤ 25 ms plus the radio's own |
| Flex → headphones | ≤ 25 ms plus the radio's own |
| HaLo → HaLo, wired LAN | 20–35 ms |
| HaLo → HaLo, Wi-Fi | what the jitter buffer settles at |

A device period of 5 ms (miniaudio's low-latency profile) on each sound
device, the packets a native sender keeps ahead, and a bridge's depth on
each receive are the budget's parts.

**A native sender wakes within a millisecond of its deadline.** The
`dax_tx` sender (`halo_audio_net.c`) sleeps to an absolute deadline every
5.33 ms on a thread miniaudio raises to real-time priority. On the
development Mac, idle, it woke 0.5 ms late on average and 0.7 ms at worst
over 400 ms (`net_test.dart` prints the figures each run); under load, and
on Windows and Linux, it is not yet measured. Most of that half
millisecond is a constant offset, not jitter, so two packets of silence
ahead of the first (10.7 ms) are a margin the radio's own buffer may make
unnecessary.

**The loop is measured over the air** (DEVLATENCY, developer mode). Its
dialog keys the radio picked a few times. Each time, it measures how long
the signal takes to come back on the radios picked among those heard in
HaLo: another slice of the same Flex in full duplex, or a second radio. Start
tunes those receivers to the transmitter's frequency and mode, and leaves them
there. Before each run keys anything, it checks the radio may transmit and
that the other radio of an SO2R pair is not on the air: a tune or a dah
goes straight to the radio, past the turns the operator's own keying waits
for. Stop, or closing the dialog, takes the key off at once. Every time is
on the engine's monotonic clock:

- The radio's reports (its answer to the command, its interlock going to
  TRANSMITTING, its first FWDPWR reading of half a watt or more) are timed
  as they are read off the wire.
- Each endpoint's arrival is timed by the engine's **onset probe**
  (`halo_audio_engine_probe_arm`). Armed, every endpoint's own thread first
  learns its floor over 300 ms: the loudest 1 ms block, and the loudest
  each of 14 pitches between 200 Hz and 2.8 kHz reached over a 5 ms
  window. It then notes the first block 6 dB over either: as it was
  captured, for a microphone; as its packet arrives or is sent, for a
  radio's stream. A receiver's AGC holds a carrier at the loudness of the
  noise it replaces, so a carrier stands out by its pitch alone, found up
  to a few ms late, never early.
- The headphones are timed as the first radio to hear the signal, plus
  that radio's route on to them as the engine measures its ring. Measured
  at the headphones themselves, every other radio in the mix would hide
  what that one brings.

A run is started in one of four ways:

- **TUNE** keys the radio's tune carrier, `transmit tune`. It measures the
  network and the radio, with none of HaLo's audio on the way out.
- **VOICE** keys the operator's PTT and asks them to say "ta". It measures
  everything from the microphone on.
- **TONE** puts a 1 kHz tone where the microphone would be. It measures
  from the engine on, the same way every run. Its "sent to the radio"
  includes the 10 ms the tone is fed ahead.
- **CW** sends a dah through the radio's own keyer, in CW. It measures the
  keyer and the radio. A keyer with break-in off keys only its sidetone,
  and the measurement stops saying so.

Start can put the transmitter and the receivers in one mode — USB, or DIGU
for a FlexRadio's data filters — and puts the transmitter back in its own
after. The dialog also sets the Flex's full duplex, the radio's own
setting, kept after it closes.

A TUNE run sends the radio no audio, so it has no "sent to the radio".
What the headphones time leaves out is the playback device's own buffer,
which the engine cannot see.

The table shows each run as steps, each from the step before it, with a
total from the start to the audio output: a receiver is timed from the
audio sent to the radio, or with none from the radio going on the air, and
"Heard to sent to audio output" is the App's own buffer.

Each run also times the end, in steps of its own and a total: a probe that has
fired goes on marking the last block that stands out, and a sound has
ended there once nothing has for 300 ms. A TUNE run's end is timed from
the tune-off command; a TONE or VOICE run's from where the sound ended at
its source, with the key held until it has ended at every probe, so what
is timed is the sound's end and not the key's. The headphones fall silent
once the last receiver has, plus its route. A CW run times no end: the
dah ends when the radio's keyer has sent it, which nothing here sees.

## 9. The peer and external audio protocol

HaLo-to-HaLo audio uses **UDP**, with the control on the existing peer link
(`peer_link_io.dart`). TCP would hold every later packet behind a lost one,
and for live audio a late packet is worth nothing.

**Control** messages travel on the peer WebSocket:

- `audioOffer`: what a device can send and take for each radio it offers
  (`catOffer`, `peer_remote_radios.dart`) — receive, transmit, the codecs.
  A peer offering a radio offers its audio with it.
- `audioOpen` / `audioOpened`: a stream's direction, codec, frame length,
  the UDP address and port each side sends from and listens on, a random
  stream id, and — for a sealed stream — a 32-byte key.
- `audioStats`: once a second from the receiver — loss, late packets, the
  bridge's depth — so the sender can change codec or frame length.
- `audioClose`.

**Datagrams**, all integers big-endian:

| Offset | Size | Field |
| --- | --- | --- |
| 0 | 2 | magic `0x4841` ("HA") |
| 2 | 1 | version, 1 |
| 3 | 1 | codec: 0 PCM s16, 1 PCM float32, 2 Opus |
| 4 | 4 | stream id, from `audioOpen` |
| 8 | 4 | sequence, wrapping |
| 12 | 4 | sample clock: the first frame's index at 48 kHz, wrapping |
| 16 | 1 | flags: bit 0 transmit gate open, bit 1 last packet of a stream, bit 2 sealed |
| 17 | 1 | channels |
| 18 | 2 | frames per channel |
| 20 | n | payload |
| 20 + n | 16 | authentication tag, on a sealed stream only |

**Sealing is optional, per stream.** A sealed stream encrypts its payload
with ChaCha20-Poly1305 (Mbed TLS, already vendored in
`packages/halo_tls_psk`) under the stream's key, with the header as
associated data and the stream id and sequence as the nonce; it is reopened
under a new key before its sequence wraps. **Encrypt audio**, a station
setting, is on by default. Between two HaLo devices a stream is sealed when
either side's setting asks for it, so turning it off takes both ends. An
external program may open a stream unsealed — a protocol it can speak with
nothing but a socket — and HaLo accepts that only while its own setting is
off. Loopback is never sealed: it never leaves the machine. Unsealed, the
audio is in the clear on the LAN, which is no more than the air carries once
it is transmitted.

**What is guarded either way is the transmitter**: a stream takes datagrams
only from the address and port its `audioOpen` named, carrying its random
stream id (and, sealed, a valid tag), and drops everything else uncounted, so
a stray sender on the LAN cannot put audio on the air. A key sent over the
peer link, which is plain WebSocket, keeps out a sender who cannot read the
link, not one who can read the LAN. **Opus** runs in its restricted-low-delay mode with
10 ms frames, in-band FEC on when the receiver reports loss; raw PCM is
offered for a wired LAN, where 768 kbit/s per mono stream costs nothing and
saves the codec's few milliseconds.

A stream exists only between devices the peer link has admitted (the
trusted-device confirmation, shared-operations.md § 6.6). **Phase 3 is LAN
only**, like the peer link.

**External programs** use the same datagrams on UDP. A browser has no UDP,
so on loopback the same datagrams travel as binary WebSocket messages, one
per message, from a listener HaLo binds to `127.0.0.1` alone. That listener
admits a page that presents the per-launch token in its URL and whose Origin
is the page HaLo served; unlike the peer listener, which refuses any request
carrying an Origin, it exists for browser pages.

## 10. The Jitsi adapter

A meeting on a Jitsi server carries a station's audio in and out — N2QV's
runs on a self-hosted Jitsi Meet — and HaLo joins it as an equipment node,
**Jitsi audio**, with the meeting's URL, paired with that station's radio
(for N2QV, its Serial over TCP CAT). The node is an endpoint like a radio's:
its receive is the meeting's audio, its transmit what HaLo sends into it.

**The meeting runs in the operator's browser.** HaLo serves a page on
loopback; opening the node opens it. The page loads the server's own
`lib-jitsi-meet`, joins the meeting, and moves audio between the meeting and
HaLo over the loopback WebSocket of § 9, through an AudioWorklet. The
outgoing track is synthesized from what HaLo sends, never captured from a
microphone, so the browser's echo cancellation, noise suppression and gain
control never touch it.

**HaLo proxies the Jitsi server.** The page reaches the server's scripts,
`config.js` and `xmpp-websocket` through HaLo at the page's own origin, and
HaLo forwards them to the server. A page on loopback fetching from the server
directly meets three walls at once: XMPP servers commonly refuse a
cross-origin WebSocket, the browser's private-network rules, and a
self-signed certificate (N2QV's is) that the browser has not been told to
accept. Through the proxy, the page sees one origin, and HaLo accepts the
node's certificate by its fingerprint, which the operator confirms on the
first connect and the node keeps. The media itself — WebRTC's UDP to the server's videobridge, or to a peer
— goes direct from the browser and is not proxied.

**Joining puts the operator in front of the meeting's other members, and
what it sends may go on the air.** Testing against a real station's meeting
asks the operator first, every time.

Unproven until a spike: Safari's AudioWorklet and WebRTC timing; how far
the browser's own jitter buffer adds to HaLo's; whether a meeting with P2P
on behaves differently with two members than with three.

## 11. The operator's setup: Audio, Band Scope, Keying & Data

Status: stages 1 and 2 built (§ 11.6); the rest is design. The dialog asks
Audio Routing and Data, and they decide what is heard, sent and run; Device
Configuration lists a set's Receive Audio and Transmit Audio, two dropdowns of every sound
card on the computer beside the radio's own audio. The operator is still
asked for devices the connection already names, and CW and Voice messages
are still their pickers. Stage 3 names devices only where nothing else does.

### 11.1 What the radio's connection already says

A radio's audio follows how it is connected, which the operator picked in its
editor: an IC-705 on the network streams its audio, the same radio on USB has
a USB sound device. So the setup never asks how a radio carries audio. It
reads it from the pairing:

| Pairing | Receive and transmit audio | Asked |
| --- | --- | --- |
| A network protocol (Flex DAX, K4, Icom LAN) | The radio's own streams, by channel | Nothing |
| A radio with a built-in USB codec | That codec, found by its name | Nothing, unless two identical radios leave it ambiguous |
| A known interface (a Digirig, an AIOC) | That interface's sound device, and its PTT line | Nothing, unless ambiguous |
| A radio with no sound device of its own | The operator's adapter | The device, and Stereo, Left or Right where the device is not one the app knows |
| A peer's radio, or a service HaLo carries later | The peer link, or the service's channel assigned to the radio | The channel, once such a service exists |

A pick is a device and a channel. Known devices are unwrapped by their
drivers (a K4's USB audio is its main receiver on the left and its sub on the
right); only a device the app does not know asks for its channel.

### 11.2 The row

Current Configuration shows one row after the sets' radios and before the
equipment the antennas depend on (switches, rotators, amplifiers), as if the
audio routing were one more piece of equipment:

```
Audio, Band Scope, Keying & Data
On the radio, plus CW and data here
```

The second line is said from the answers: "All on the radio", "All on this
computer", "Listening here, plus CW and data here", "Custom mix". Under SO2R it
covers both sets, naming them only where they differ. The row opens the
dialog.

### 11.3 The dialog

The questions come in the order each informs the next, and a group shows only
when an earlier answer makes it relevant:

1. **Audio Routing** ("Where do you want audio to come from?"): All on the radio; Listen on this computer, mic on the
   radio; All on this computer; Custom. The operator's choice for the
   arrangement in use (§ 11.4). Absent without the audio experiment, where
   only All on the radio is possible.
2. **Your Audio**, when the operator listens here: Headphones, and Microphone when
   they talk here too. These are the operator's own picks
   (station-model.md § 6.1), and replace Audio Mixing's Output and
   Microphone pickers; Audio Mixing keeps its mixing.
3. **Two radios**, under SO2R: the switcher, and how the headphones follow
   the sets. Before the keying groups, since the switcher decides what can
   key both sets (an OTRSP box routes one keyer to either radio).
4. **Band Scope**: where each radio's spectrum and waterfall come from. A
   radio with a scope of its own, or an IQ feed the app reads (a Flex's
   panadapter, an IC-705's scope over the network), shows that, and the
   question is only asked when there is something else to pick. A radio
   without one, or an operator who prefers another, picks another receiver
   on the station: an SDR, or a Flex's panadapter, tuned to follow the radio
   (Spectrum From, behind the `fall` experiment). Room is left here for what
   that pick raises next: which antenna the SDR hears, how it follows the
   radio's frequency and band, and whether its IQ also feeds a modem or a
   skimmer.
5. **CW Keying**: the radio's own keyer; a keyer of its own (a WinKeyer), with its
   options; or, once built, direct keying on a serial port's lines.
6. **Voice messages**: the radio's message memories; played from this
   computer; or none.
7. **Data**: none; or modems on this computer, which receive and transmit.
   On, the radio's receive audio is opened for the modems even while the
   operator listens on the radio, muted in the mix; off, no modem runs on it
   and none transmits, and the modem panel says Data is None. On until the
   operator answers. Shown only under the modems' experiment. The modems send
   as the computer's voice messages do, through the radio's voice-keyer
   output (the radio's own stream, or the device its editor names), switching
   the radio's input for each transmission where its session can (cat.md
   § The computer's voice keyer): never the operator's microphone, which goes
   to the radio only on their own key.
8. **Device Configuration**, always shown, so the setup reads as what it is:
   per radio, Receive Audio and Transmit Audio, the channel a stereo card is
   heard from, and PTT. Outside Custom, a direction the answer sends through
   this computer reads as where its audio goes once the connection settles
   it: the radio's own stream is stated as "Over network", with the radio's
   channel for it where the session names one ("Over network, DAX 1") — a
   report of the radio's state, since a FlexRadio's channel comes once the GUI
   client binds, which can be after the dialog is open; a card
   picked or paired on its own reads "Over" its name, with its channel when
   it is one ("Over USB Audio CODEC · Left"), and still opens to the cards,
   since a pairing can be the wrong one. A radio on a USB serial port is
   heard on its own from this computer's one `USB Audio CODEC` once Audio
   Routing is answered to hear it here (or Data is on, for the modems), with
   nothing picked and no other set's radio heard from it; with two of that
   name, which is the radio's is the operator's to say. Never while Audio
   Routing is unanswered, where a pick would read as Custom and put the radio
   in the operator's ears, and never the microphone, which is the operator's
   own pick. It is tried as the radio connects and as the answers change, and
   while a connected radio waits on a card as this computer's cards change.
   A radio waits only on what a card plugged in can settle: a codec to pair
   with where none is listed, or its picked card where it is not listed. Two
   codecs, one another set's radio has, or a card listed that will not open
   are left to the operator. Nothing tells the app a card was plugged in, so
   the list of cards (not the counted one, which probes each card) is read
   again every few seconds while one waits, and never otherwise. A picked
   card that turns up is heard, and the problem said about it goes. A direction nothing settles, or any while the radio
   reports a problem with its audio, is a picker in the caution color, so
   the dialog agrees with the radio's row, and the problem itself is said under
   the radio's fields in the same color: a channel whose stream the radio
   refused stays named, as the slice is still on it. One the answer keeps on the radio
   says so: "Speaker/Headset on radio", "Microphone on radio", shown even
   where there is no device to pick. Where the radio's driver reads its mic
   input (a FlexRadio's `mic_selection`, a K4's `MI`), the microphone is a
   picker of the inputs the radio offers, reading as the one in use ("BAL on
   radio") and setting it on the radio. Each input goes by the name the
   radio's own controls give it (MIC, BAL, LINE, ACC; FRONT, REAR, LINE IN),
   never one of ours: which jack is where differs from model to model, and a
   FlexRadio's MIC is on the back of some. A FlexRadio's PC input, SmartSDR's
   own microphone, is listed only while it is the one in use. The
   speaker side stays as it is: a FlexRadio's line-out and headphones both
   play, with nothing to pick between them. Under Custom every direction is a
   picker. A stereo card heard here has a Channel picker:
   Stereo, or its Left or Right alone in both ears (a codec's main receiver,
   or an interface wired to one side), kept as the pick's port. PTT is stated:
   over CAT and its connection, and the keyer that keys it for CW where one
   does. This computer's Monitor and Voice recording stay where they are.
9. **More receivers**: another of the station's receivers heard beside a
   set's radio and never logged from (station-model.md § 5.2), and later an
   SDR added for a modem's IQ data.

Answers that carry audio through the computer are offered only where the
engine is (§ 1), and behind its experiment until it ships.

### 11.4 Where the answers live

The answers follow the radio picked as the current one, as its antennas and
its audio devices already do (station-model.md § 5): selecting the FLEX brings
back its setup, selecting the FT-891 brings back the 891's, and a radio added
on a port of a switch the FLEX already uses inherits everything upstream of
it, since the wiring is the station's, not a radio's (station-model.md § 7).

- **CW, Voice messages and Data are each position's.** CW is the position's
  key in use and Voice messages its phone keying source, shown as answers
  over the picks they always were; neither is stored twice. The phone keying
  source moves from the set (A, B) to the position, so a FLEX alone and its
  second slice working as Radio B each keep their own.
- **Audio Routing is the arrangement's**, stored on the current radio's position
  until station modes (SO2R, satellite cross-band) make the mode part of what
  an arrangement is keyed by, and named station configurations bundle them.
  Under SO2R both sets share it: either both radios are heard through this
  computer, or both through the SO2R device, which the answers then name:
  "All through the SO2R device", "Listen on this computer, mic through the
  SO2R device". Radio B holds no answer of its own.
- **Device Configuration is each radio's**, under whatever Audio Routing says: which sound
  device, which channel, which input.
- **The headphones and the microphone are this computer's**, the operator's
  own picks beside the positions (station-model.md § 6.1), whichever radio is
  current.

**The radio's input follows the use.** A radio that selects its transmit
input (a Flex's MIC, BAL, LINE, ACC and PC; an Icom's DATA MOD; a Yaesu's data
port) is set by the app: voice from the operator's input when the operator
talks on the radio, data from the computer when the app keys data. Shown in
Device Configuration, and a picker only under Custom.

**One receive stream serves the operator and the modems.** Listening here with
data on, the decoders hear what the operator hears; listening on the radio,
the modems still take the radio's receive audio, and Device Configuration
says so.

**CW sidetone stays on the radio's**: it is the one that matches what is sent,
and network audio would put latency between the paddle and the ear.

### 11.5 What moves

- Full Duplex goes to the Flex's own editor, where its other radio-wide
  settings are.
- The CW key picker and phone keying lines go to CW and Voice messages; the
  SO2R switcher line goes to Two radios.
- A set's scope source and second receivers go to More receivers; whether
  HaLo adjusts an Icom's bandscope goes to the radio's editor.
- The logged key, shown when the operator tracks it, stays in Current
  Configuration: it is a logging choice, not a setup.
- More Details, left with nothing, goes.

### 11.6 Stages

1. **The row and the dialog over today's settings.** Built
   (`station_panel_setup.dart`): everything above that exists today is in
   the dialog, More Details is gone, and the second line is said from the
   existing picks.
2. **The answers drive the keying.** Built: Audio Routing and Data are
   stored on the position (§ 11.4) and decide what is heard, sent and run;
   the phone keying source moves from the set to the position; Devices lists
   devices only, with On The Radio under Custom and Not used where the
   answer keeps a direction on the radio.
3. **Devices stated or asked.** The pairing's audio read as in § 11.1, the
   channel asked only where ambiguous, and the radio's input switched with
   the use where the session cannot yet (an Icom over USB, a Yaesu); the
   keyer's output asked in Voice messages where the operator's microphone
   stays on the radio, and Transmit Audio where it does not, while the
   radio's own stream can carry it (asked again in Voice messages when its
   link refuses it); CW and Voice messages
   asked as answers over their picks; Audio Routing's SO2R form (through this
   computer or the SO2R device).
4. **Band Scope and more receivers.** Deferred. Band Scope holds Spectrum
   From today; the questions an SDR standing in for a radio's own scope
   raises (§ 11.3 item 4) come here, with an SDR's IQ for the modems.

## 12. What changes in the code

- `NetworkTransmitAudioSession` (`driver.dart`) grows into a two-way live
  radio audio session: an endpoint for receive and transmit, with the file
  path folded into it as a source.
- `flex_dax_tx.dart`'s stream handling moves onto the engine's socket and
  sender; the Flex session's meter packets arrive from the engine's queue.
- `icom_lan_audio.dart`'s session runs on the engine's socket, reading its
  receive stream instead of dropping it.
- `k4_shared_session_audio.dart` routes each K4 receiver's channel into a
  pushed engine source and owns the shared EM1 setting. `k4_remote_talk.dart`
  reads the microphone route, filters and decimates it, and paces packets
  through the Dart TLS connection. Its 60 ms packets allow a larger budget
  than Flex's UDP packets, while remaining exposed to Dart scheduler stalls.
- `cat_so2r_audio.dart` gains the engine as a switcher.

## 13. Phases

1. **The engine and the Flex.** Live rings, routes, the bridge, devices,
   the transmit gate, the native datagram socket and sender; Flex `dax_rx`
   per slice to the headphones, the live microphone to `dax_tx`. Done when
   the operator hears a slice in HaLo and talks on the air from HaLo with no
   DAX driver or virtual device on the machine, and the bridge's drift and
   the measured latency are written here.
2. **K4 live audio and Icom receive**, and Flex `remote_audio` captured
   (and built if it wins for voice). K4 receive and microphone routing are
   implemented with raw EM1, pending hardware validation. Opus remains future
   work for the peer path.
3. **The peer protocol**: a station-side HaLo beside the radio, the
   operator's HaLo elsewhere on the LAN; mobile builds of the engine.
4. **The external endpoint and the Jitsi adapter.**

## 14. Open

- Whether DAX transmit audio passes the Flex's speech processor and transmit
  EQ (a listen on air, with the operator's go-ahead).
- Whether a bound non-GUI client may open `remote_audio_rx` / `_tx`.
- The DAX channel commands for a slice, from the wiki, confirmed by a capture
  that asks first.
- Whether a K4 takes EM changed mid-connection, and whether it streams
  receive audio at EM1.
- Peer audio beyond the LAN, which waits on the peer link itself.
