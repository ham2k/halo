# Elecraft K4 CAT

The K4 model has `k4-serial`, `k4-tcp` and `k4-remote` variants. They use the K4
configuration of `KenwoodDriver`, sharing framing and keyer queues
with the Kenwood family. K4 mode and power conversions live in `k4_codec.dart`.
The default Kenwood driver and the KX2/KX3 definitions retain their behavior.

## Connections

- **USB:** connect the rear USB-B PC socket, select either unused virtual COM
  port, and match its **Serial USB-PCn: Baud Rate** setting. The form starts
  at 38400; this is a configurable starting value, not auto-detection.
- **Ethernet:** enter the K4's local-network hostname/IP and CAT port **9200**.
  The panadapter opens port **9201** on the same host while visible.
- **Secure Network/WiFi:** enter the address, remote port (default **9204**)
  and K4 network password. CAT, spectrum and audio share one TLS connection.
  Under **EXP AUDIO**, Main and Sub can be heard on this computer and the
  microphone can use the same connection, through the existing engine and
  logging-set choices. The computer's voice keyer also sends its recordings
  over it. See [K4 remote connection](k4-remote.md#live-audio) for ownership,
  formats and hardware-verification limits.
- The serial device path is stored as `port`; the TCP number as `tcpPort`.
  Both variants seed the same editor, so reusing `port` would overwrite one
  connection's settings when switching to the other. TCP still receives the
  canonical `{host, port}` target after configuration is resolved. The secure
  variant uses its own `remotePort` field for the same reason.
- Platform transport limits apply: browser builds cannot open raw TCP sockets;
  the existing iOS serial implementation does not provide USB CAT.

## Protocol choices

Each connection starts with `K40;K31;` before reading state. Local connections
enable `AI2` and poll; remote connections use `RDY`/AI4 push updates.
K40 clears K2 meta mode; K31 selects the documented IF layout with the DATA
submode included. IF supplies frequency, mode/submode and transmit status in
one snapshot. Separate MD/DT notifications trigger a fresh IF read instead
of combining a new mode with a stale submode. Subreceiver notifications do
not change the main VFO.

DATA A maps to DATA-USB (DATA-LSB reversed); AFSK-A and FSK-D map to RTTY
(RTTY-R reversed); PSK-D maps to PSK. Setting RTTY selects FSK-D. PSK rate and
reverse polarity are not represented separately in the app's PSK mode.
FT8 and FT4 select DATA A, so a band change's recalled mode never stands in
for them; HaLo cannot infer FT8 versus FT4 back from the radio's DATA A setting.

Power reads use PCX to require an explicit L/H/X range. L encodes tenths of
a watt, H whole watts, and X tenths of a milliwatt. Everything reported to
the app is in watts. Every power write first asks PCX for the active range;
an X response permits only 0.0001–0.01 W and keeps the X suffix. Other outputs
accept 0.1–110 W, choosing L up to 10 W and H above it. The radio can impose
lower limits for its hardware. Values are rounded to the range's resolution
and read back. A range query expires after two seconds; late replies cannot
execute a stale power change. Disconnect clears pending writes. A refused or
expired write reads the power back at once, so the app shows what the radio
has; the refusal stays up until the next power answer after that read.

## Built-in antenna tuner

The USB, LAN and secure CAT pairings use `AT` to detect a KAT4 and read its
Auto/Bypass mode. On R39 the mode remains in effect across band changes.
HaLo keeps the last reported mode as the band or antenna changes. On a
secure connection Main and Sub share the transmitter's mode. The radio
stores antenna matches separately by band and antenna.

Switching between bypass and auto only changes `AT`, and the tuner keeps
the mode the radio last reported until the radio answers the switch. An
explicit Tune is offered whenever a KAT4 is fitted and uses `TU3` once the
radio confirms an idle transmitter; from Bypass it sends `AT2` first, as the
other Kenwoods' Tune puts their tuner in line. It is refused while HaLo's own
CW or voice message is going, whose gaps read as receiving. Stop and
disconnect use `TU0` for a tune started by that session, sent again on each
Stop until the radio reads idle. The radio reports an ATU search separately
from a plain TUNE or TUNE LP carrier, so HaLo can classify both kinds of
transmission without taking control of a tune started at the radio.

Each `TU3` and `TU0` is followed at once by a `TU` read, since the secure
connection's AI4 never reports this client's own change; there the read adds
`TQ`, as the radio does not report its own TUNE keying either. While any tune
is requested or reported, HaLo reads again every three seconds until it reads
idle, so a missed push cannot leave a tune, and the transmissions classed by
it, running until disconnect. `TU` replies carry no request ID. Reads and
commands are numbered as they go out; a reply that repeats the last state
(or the first, at connecting) answers the oldest read still out, while one
that changes it may be a push and answers none. A read unanswered for ten
seconds counts as lost. The read sent with `TU3` may be answered before the
radio acts on it, so only an idle answer to a later read releases a tune the
radio never showed running. Tune start and stop, and
`TU3` straight after `AT2`, still need verification on a physical K4. Until
then, an `AT` or `TU` reply in another shape, and a `TU3` never read as
tuning, are each noted once per connection in the developer readout.

## Keyers

CW uses the existing Elecraft text/cancel commands and 24-character chunks,
within the K4's 60-character limit, with a K4-specific 8–100 WPM range.
The existing K4 voice dialect exposes eight memories and a 90-second ceiling:
PBn plays, DARM records, and stopping recording sends DA0 then DAMSn to save.

## Verification

`app/test/cat/cat_k4_test.dart` covers protocol fixtures, invalid and partial
input, mode/submode changes, power ranges and expiration, keyers, configuration
switching, and the real CatService over a loopback TCP radio that models the
radio's ER04 refusal and band recall. The fixtures come from the programmer's
reference, not from hardware captures.

## Band changes

With diversity on, an `FA` that crosses bands is refused with ER04, just as
the radio's own FREQ ENT is, while its BAND control succeeds. So for 160 m
through 6 m the driver sends `BN` before `FA` whenever the destination band
differs from the last reported or commanded one. The commanded band is
remembered at once: CatService tunes frequency, mode, frequency on a band
change, and a second `BN` between them would recall the band's stored mode
over the one just set. A front-panel frequency report replaces the remembered
band, and a reconnect clears it. General coverage and user-defined transverter
bands have no `BN` mapping and tune with `FA` alone. The driver never touches
diversity, VFO B, antenna selection or band independence: the K4's band
selection owns the receiver transition.

Avoiding zero beat through XIT is out of this driver's reach: HaLo offsets the
suggestion frequency before it reaches CAT, and `TransceiverSession` has no
XIT capability or separate receive/transmit tuning.

## Hardware checklist

Record the K4 firmware, host OS, and USB port/baud or TCP address/port, then on
each connection:

1. Connect, turn the dial, change modes/submodes, and tune from HaLo.
2. Check fractional QRP and whole-watt power, including radio-enforced limits.
3. Check transmit indication, CW speed/send/cancel and all voice memories;
   verify record/stop/save without overwriting a memory that must be retained.
4. Disconnect/reconnect, interrupt the link, and reconnect after radio restart.
5. Run another CAT client on the other USB port or Ethernet; verify changes
   propagate without disturbing that client's reporting configuration.
6. If using a transverter, verify X-range reads/writes and refusal of watt-range
   requests while the milliwatt output is selected.

## Meters

USB and direct Ethernet probe Main receiver `SMH` at idle-state pace until
a signed answer, then read it on the receive status cadence within the
serial link's byte budget. Secure Ethernet asks
for an initial reading for each connected receiver and uses the K4's AI4
meter updates thereafter. The app accepts signed dBm readings and ignores
the legacy `SM` bar count.

The CAT session requests `TM` updates once per physical connection. Both
secure receivers see the same measured transmit power and SWR. The K4's
`PCX` reply distinguishes tenths of a watt in QRP from whole watts in QRO.
The app reports SWR only when the radio reports forward power. The
transverter `TM` scale and ALC full scale are unspecified. Signed `SMH`
readback in the app's CAT mode and `TM` delivery on all three connections
still need a live radio check, as does whether `TM` is per connection: the
session sends `TM0` when it stops, which would also end transmit meter
updates for other clients if the setting is the radio's. Until then, an `SM`
or `TM` reply in another shape, and a transmission that ends with a `PCX`
unanswered for over a second, are each noted once per connection in the
developer readout.

## LAN spectrum

### App integration

The K4 Ethernet pairing exposes the Main panadapter through a separate,
demand-driven TCP 9201 connection. The connection runs while a visible
spectrum display listens, closes when the last display stops or CAT
disconnects, and retries a failed or stalled stream independently of CAT.
USB and the other Kenwood-family radios retain their existing capabilities.

Main uses `A` packets. Each packet's own center and sample rate place its
bins. The presenter supplies the full sweep to displays by default, as it
does on the secure connection. Each display can zoom over those bins.

The main receiver's `#REF` sets the displayed floor. HaLo reads it over CAT
when a display opens and refreshes it while sweeps arrive if the radio
stops reporting it. The radio's reference already includes its AutoRef
offset. HaLo estimates the floor from the bins until the radio reports
a reference. HaLo's reference adjustment offsets the floor locally and its
display keeps its own dB range and sweep speed.

A Band Scope zoom or pan that needs more coverage can widen the radio's
panadapter with `#SPN`. This changes the K4's displayed span for all clients.
The LAN pairing sends it on the CAT connection. The secure pairing sends it
on the secure CAT connection with the selected receiver's suffix. Both use
the received PAN bin frequencies to determine what is covered. At the end
of a zoom in, HaLo can switch to a narrower PAN tier for finer bin spacing
when no other HaLo display asks for a width of that sweep; a display that
defers to another, such as a band map, asks for none. A double tap on the
axis brings back the sweep from before zooming in, and so does closing that
display or moving it to another radio. Following the dial leaves the
hardware span alone. A tier that has not arrived 3 s after its `#SPN` is
noted once in the developer readout.

Verification covers the captured wire fixtures, crop coordinates, cancellation,
reconnect and a stalled Main stream. The band scope
is available in radio panels, Ham2K's own Band Scope (`ham2k-band-scope`) among
them. Its reference
control adjusts HaLo's display range; the width is the operator's zoom.

The separate [secure network pairing](k4-remote.md) is one device whose Main
and Sub are picked as separate radios, with receiver-aware controls and
independent spectra. Physical
LAN link-loss recovery and absolute level calibration remain unverified.
Capture provenance, observed frequency
comparisons and validation procedures are recorded in the
[spectrum fixture README](../../app/test/cat/fixtures/k4-spectrum/README.md).

### Capture and decoder

`app/lib/services/cat/drivers/k4_spectrum_codec.dart` and
`app/tool/k4_spectrum_capture.dart` implement decoding and capture of the
K4's separate TCP 9201 spectrum stream. Four live R39 captures verify the
framing and checksums for observed `A`, `Y`, `B`, and `Z` packets. The fixture
README records the capture details and the limits of that evidence.
Elecraft's public programmer's reference offers
streaming protocol details and examples on request.

### Wire format

Observed version-2 frames are 4162 bytes. Offsets below are zero-based.
The remaining limits on field interpretation are described below.

| Offset | Bytes | Meaning |
| --- | ---: | --- |
| 0 | 4 | Sync marker `FF FE 01 00` |
| 4 | 1 | Version, expected `2` |
| 5 | 1 | Sequence byte; advanced independently per observed pan on R39 |
| 6 | 1 | ASCII pan ID: `A` main, `B` sub, `Y`/`Z` mini-pans |
| 7 | 6 | ASCII sample rate in Hz |
| 13 | 11 | ASCII center frequency in Hz |
| 24 | 5 | ASCII noise floor / AutoRef in tenths of a dB |
| 29 | 35 | Remaining header; individual fields are not established |
| 64 | 4096 | 2048 signed big-endian 16-bit levels, in tenths of a dB |
| 4160 | 2 | Big-endian CRC |

The sum of all 64 header bytes modulo 256 must be zero. The CRC covers bytes
0–4159, starts at `0xFFFF`, uses reflected polynomial `0x8408`, and ends with
a complement. Its transmitted byte order is big-endian. Metadata must parse
strictly; malformed fields must not become invented frequencies or rates.

The decoder preserves bin order. Main-pan signal comparisons support
ascending, already centered bins with candidate bin-center frequencies
`centerHz + (i - 1024) * sampleRateHz / 2048` for zero-based index `i`.
Exact bin-edge conventions and small frequency offsets remain unverified.
R39 captures confirm sampled width can differ from `#SPN`. `#SPN` denotes a full span;
HaLo's `SpectrumSettings.spanHz` denotes a half-width. The packet's noise field
is a separate measurement from the display reference reported by CAT.
Mini-pan scaling and behavior on other firmware releases remain unverified.
This format is distinct from the remote-access stream on 9204/9205.

## References

- [K4 Programmer's Reference, D12](https://ftp.elecraft.com/K4/Manuals%20Downloads/K4ProgrammersReferencerev.D12.html)
- [QK4 PAN spectrum tier measurements](https://github.com/mikeg-dal/QK4/blob/90eccd169bee03031fb455e8a7ab7964aee7d1d7/docs/k4-protocol-quirks.md#9-pan-spectrum-tiers--the-radio-picks-the-bandwidth-not-the-span)
- [K4 Operating Manual, D14](https://ftp.elecraft.com/K4/Manuals%20Downloads/K4%20Built-In%20Operating%20Manual%20rev%20D14/K4BuiltInOperatingManualrevD14.html)
- [RUMlog K4 connection documentation](https://dl2rum.de/RUMlogNG/docs/en/pages/CAT-K4.html)
