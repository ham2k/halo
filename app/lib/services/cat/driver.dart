// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Drivers speak a radio's protocol over an already-open connection. A
// driver never opens or closes anything, never discovers anything, and
// never writes to app state — it is handed a sink and reports through it.
//
// That last part is a deliberate departure from app-polo, whose drivers
// dispatched straight into the redux store: it works for exactly one radio
// and couples every driver to the app's state shape. Reporting to the
// manager is what makes a driver testable with a plain fake sink, and what
// makes a second device a map lookup rather than a rewrite.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ValueListenable;

import 'package:halo_audio/halo_audio.dart' show AudioEndpoint, AudioEngine, AudioOutput, AudioRoute;
import 'package:halo_core/halo_core.dart' show realNowMillis;

import 'drivers/cw_send_queue.dart' show CwSendProgress, morseElements;
import 'capability.dart';
import 'equipment.dart';
import 'drivers/meter_calibration.dart';
import 'so2r_audio.dart';
import 'telemetry_poller.dart';
import 'transport.dart' show ControlLinesConnection, TransmitAudioConnection;
import 'transports/config_field_helpers.dart';

/// What a session is allowed to do: write bytes, and report what it read.
abstract class EquipmentSink {
  /// Never throws — see [EquipmentConnection.send].
  void send(List<int> bytes);

  /// A fresh reading from the equipment.
  void report(VfoReading reading);

  /// A fresh RF output power reading, in watts. Only called by a driver
  /// whose protocol actually answers a power query — one that never asks
  /// never calls this, which is how [EquipmentState.power] tells "unknown"
  /// apart from "the radio said zero".
  void reportPower(num watts);

  /// The radio is keyed, or is not — see [RadioTelemetry.transmitting].
  ///
  /// Its own call rather than a meter, because this one is not a reading to
  /// display: it gates behaviour. Nothing may throw an antenna relay under
  /// RF, and the app's own snap must keep its hands off a transmitting
  /// radio, so "receiving" and "nobody asked" have to be different answers —
  /// which they are only if a driver that cannot tell never calls this.
  void reportTransmitting(bool transmitting);

  /// One meter's current reading, in [meter]'s own unit.
  ///
  /// Called per meter as each answer arrives, rather than a set at a time:
  /// every protocol here reads meters one command at a time, and a driver
  /// batching them would have to hold a partial set across the gaps and
  /// decide when it was complete.
  ///
  /// Like [reportPower], a driver that cannot read a meter never reports it,
  /// so an absent reading is not a zero. Readings are stamped and EXPIRE
  /// ([meterLinger]) rather than being cleared: a driver stops polling the
  /// moment the radio unkeys, which is the normal end of every transmission
  /// and not a reason to blank the panel the operator is looking at.
  void reportMeter(RadioMeter meter, num value);

  /// The radio's keyer speed, in WPM, as the radio reports it — only from a
  /// [CwKeyerSession], and only after asking or being told. Like
  /// [reportPower], never called by a driver whose protocol has no keyer,
  /// which is how [EquipmentState.keyerSpeed] tells "unknown" from a value.
  void reportKeyerSpeed(int wpm);

  /// What the keyer is sending on the app's behalf — as each message starts,
  /// and null when it stops. Only from a [CwKeyerSession]; the status bar
  /// shows it (docs/design/cat.md § CW keying).
  void reportCwProgress(CwSendProgress? progress);

  /// What the radio's voice keyer is doing for the app — playing or
  /// recording a memory — and null once it is idle again. Only from a
  /// [VoiceKeyerSession]; the keyer area shows it (docs/design/cat.md
  /// § Voice keying). Sessions report the end when the radio says so, or
  /// at [voiceActivityCeiling] when it never does.
  void reportVoiceActivity(VoiceActivity? activity);

  /// What the radio itself calls its voice memories and how long each runs
  /// — the whole list each time any of it changes, like [reportChannels].
  /// Only from a [RadioNamedVoiceMemories] session; what it reports outranks
  /// the labels and measured lengths the app keeps for a radio that holds
  /// neither (docs/design/cat.md § Voice keying).
  void reportVoiceMemories(List<VoiceMemory> memories);

  /// Something a DEVELOPER would want to know about this session — what a
  /// protocol negotiated, what a driver had to work out for itself. Not an
  /// error (nothing is wrong) and not a reading (it is about the session, not
  /// the radio's state), which is why it is neither of those.
  ///
  /// Shown in the device's editor and the equipment report, never on a row, and never persisted. A driver that has
  /// nothing to say never calls it, and null clears whatever it last said.
  ///
  /// The point is diagnosing a rig we do not have: the Kenwood driver works
  /// out where the mode sits in an `IF` packet, and if that goes wrong on
  /// someone's radio the alternative to reporting it is a bench session with
  /// hardware nobody on the project owns.
  void reportDiagnostic(String? note);

  /// Connected and answering, but what the operator configured cannot be
  /// honoured — see [EquipmentState.problem]. Null clears it, which is how a
  /// slice that comes back into use stops being reported as missing.
  ///
  /// Not an error: a driver calls this for a condition RECONNECTING WOULD
  /// NOT FIX. Anything a retry could clear belongs in the connection's own
  /// failure path instead.
  void reportProblem(String? message);

  /// The channels this equipment currently offers, for a driver whose
  /// equipment has more than one — see [EquipmentChannel]. Called with the
  /// full list each time any of it changes; a driver with a single channel
  /// never calls it.
  void reportChannels(List<EquipmentChannel> channels);

  /// What an antenna switch is routing where — the full picture each time
  /// any of it changes, like [reportChannels].
  ///
  /// Both lists together rather than one call each, because a port names its
  /// antenna by key and means nothing without the list to resolve it
  /// against. Reported separately, every reconnect would put a frame on
  /// screen where each port points at an antenna that has not arrived yet,
  /// and the panel would draw an empty selection over a switch that is
  /// perfectly well connected.
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports);

  /// The equipment answered, and the answer carried nothing about its state —
  /// a command acknowledgement, a ping reply. Re-arms the silence watch
  /// ([EquipmentState.stale]) and nothing else.
  ///
  /// Only for a driver whose readings travel the SAME path the answer took,
  /// and only for something the RADIO sent. That is why this is a driver's
  /// call and not the manager counting bytes on the connection: a CI-V or
  /// RS-485 bus echoes our own polls back, so a byte counter keeps a
  /// powered-off radio on a serial adapter green forever — the drivers
  /// discard those echoes, and only they know one from an answer. And an
  /// acknowledgement on one channel says nothing about another: `stale`
  /// exists for a live session over a dead reading stream, so a driver
  /// whose control and reading paths differ never calls this. What it does
  /// NOT vouch for even on one socket is the radio's own subscription
  /// table; a driver that relies on it keeps its resync, unless the resync
  /// itself costs the operator something — FlexRadio's breaks a slice's
  /// audio, so there a dead subscription shows as frozen values until the
  /// next connect (`flexRadioPingInterval`). A reading already
  /// counts as life, so calling this for one as well changes nothing — which
  /// lets a driver call it for every frame it accepts from the radio.
  void reportAlive();
}

/// One driver's state for one open connection.
abstract class EquipmentSession {
  /// A raw chunk off the wire. May contain a partial frame, several
  /// frames, or the tail of one and the head of the next — a session that
  /// assumes chunk boundaries are frame boundaries is wrong. (polo's
  /// FlexRadio driver split each chunk on `\n` with no residual buffer;
  /// this port keeps one.)
  void handleData(Uint8List chunk);

  /// Begin receiving state updates — subscribe on a push protocol, start
  /// polling on one that isn't.
  ///
  /// Called on connect, not when a UI subscriber appears: polo gated this
  /// on a subscriber refcount, so a connect with no screen mounted
  /// succeeded and then never asked the radio anything — a green status
  /// with a frozen frequency, and hard to diagnose.
  void startUpdates();

  void stopUpdates();

  /// Say goodbye over a still-open connection: unsubscribe, cancel timers.
  /// The manager calls this *before* closing, in its own guard. polo found
  /// abandoned sessions accumulating on an IC-705 until it refused new
  /// connections — surviving a power cycle.
  void teardown();

  /// How long the manager should expect to wait to hear about a change the
  /// operator has already made — the poll period, live, on a session that
  /// polls. **Null on a session that pushes**, which is a different claim
  /// from a short interval: it says a change is reported as it happens, so
  /// silence means the radio is not moving.
  ///
  /// The manager cannot infer this. Every session looks the same from
  /// outside — readings arrive — and the difference between "nothing has
  /// happened" and "nobody has asked yet" is invisible until a driver says
  /// which it is. Smart VFO Snap needs it to know when a quiet VFO is
  /// actually a settled one (docs/design/cat.md § Smart VFO Snap); the
  /// staleness watchdog wants the same number.
  ///
  /// No default: `implements` would ignore one anyway, and a driver that
  /// forgets to answer would silently claim to push.
  Duration? get expectedUpdateInterval;
}

/// A session for equipment the app tunes: everything with a VFO.
///
/// Split out of [EquipmentSession] rather than left on it because the layer
/// now carries equipment that has no frequency at all — an antenna switch,
/// and the rotators and relay boards docs/design/cat.md expects after it.
/// Left on the base, a switch's session would have to no-op three tuning
/// methods, and "this radio ignores setFrequency" and "this is not a radio"
/// would be the same shape. [CatService] asks with `is` at the three call
/// sites that tune, all of which already act on the designated radio alone.
abstract class TransceiverSession implements EquipmentSession {
  /// Retunes the equipment. Frequency is kHz with decimals.
  void setFrequency(double freqKHz);

  /// Sets the mode. Always a concrete mode — `SSB` is resolved to `USB` or
  /// `LSB` by the manager before it reaches a driver, because no CAT
  /// protocol has an "SSB" mode.
  void setMode(String mode);

  /// Sets the transceiver's RF output power, in watts. A driver whose
  /// protocol represents power as a relative scale (Kenwood's `PC`, CI-V's
  /// 0-255 level) converts against the radio's own rated maximum — see each
  /// driver's own notes on how confident that conversion is.
  void setPower(num watts);
}

/// A transceiver that transmits elsewhere than it listens (split,
/// docs/design/station-model.md § 5.2). It reports its split in every
/// [VfoReading] it can ([VfoReading.split]), and is told it here.
abstract class SplitSession implements TransceiverSession {
  /// Puts the transmitter on [txFreqKHz], or back on the receive frequency
  /// when null. Never moves the receive frequency.
  void setSplit(double? txFreqKHz);

  /// Sets the mode where it transmits while split, which the app keeps the
  /// same as where it listens: one mode for both. A radio whose split has no
  /// mode of its own, or whose protocol cannot set it, does nothing.
  void setSplitMode(String mode);
}

/// A [SplitSession] whose radio can turn out to have no split after all: a backend that refuses
/// the split commands. Once [splitRefused], it is taken as a radio with no split ([splitsNow]).
abstract class SplitRefusingSession implements SplitSession {
  /// Whether the radio refused split, and the session stopped asking.
  bool get splitRefused;
}

/// Whether [session]'s radio reads and sets split. One that does not transmits where it listens:
/// the app's VFO is never split on its behalf, or a contact would log a transmit frequency the
/// radio never went to.
bool splitsNow(EquipmentSession? session) => session is SplitSession && !(session is SplitRefusingSession && session.splitRefused);

/// A transceiver that can be asked where it is now, ahead of its next poll.
/// After a band pick the app holds the radio's reports from other bands until
/// it hears the new one (docs/design/cat.md § Picking a band), and a radio
/// polled every few seconds would otherwise answer after that hold is over.
/// A radio that announces every change itself has nothing to add, and does
/// not implement it.
abstract class ReadBackSession implements TransceiverSession {
  /// Asks for the frequency and mode now, queued behind any command already
  /// sent.
  void readBack();
}

/// A session for equipment that routes antennas to devices.
///
/// Reading is not here: state arrives through [EquipmentSink.reportSwitchState]
/// like every other reading, so a panel that only displays a switch never
/// needs this type. Only changing the routing does.
abstract class AntennaSwitchSession implements EquipmentSession {
  /// Points [portKey]'s device port at [antennaKey].
  ///
  /// Both keys are the equipment's own, as reported in [SwitchPort.key] and
  /// [SwitchAntenna.key] — never an index into either list, which would
  /// silently address the wrong relay on equipment that numbers its ports
  /// from one or leaves a gap.
  ///
  /// A driver REFUSES this while the port is transmitting rather than
  /// queueing it: switching a relay under RF is what destroys one, and a
  /// selection the operator made a moment ago is not worth honouring late.
  void selectAntenna(String portKey, String antennaKey);
}

/// A session for equipment that points an antenna.
///
/// Reading is not here, for [AntennaSwitchSession]'s reason: the heading
/// arrives through [RotatorSink], so a panel that only shows it never needs
/// this type.
abstract class RotatorSession implements EquipmentSession {
  /// Turns to true [azimuth] degrees, and to [elevation] on a rotator that
  /// has one. A null [elevation] leaves it where it is. Returns the true
  /// heading it is turning to, which the node's limits can make another:
  /// that is the target there is any arriving at. Its elevation is null when
  /// no elevation was sent.
  ///
  /// Null when the rotator cannot turn now and nothing was sent — a
  /// controller whose compass has failed drops every turn, and a target set
  /// for one would wait for an arrival no reading can bring.
  RotatorPosition? rotateTo({required num azimuth, num? elevation});

  /// Stops every axis, wherever it has got to.
  void stopRotation();
}

/// Where a [RotatorSession] reports its heading — a sink of its own, as
/// [TunerSink] is, so the many sinks with no use for it need not grow one.
abstract class RotatorSink {
  /// Where the antenna points now, each time the controller says.
  void reportRotator(RotatorPosition position);
}

/// Where a GPS receiver's session reports its fix — a sink of its own, as
/// [RotatorSink] is.
abstract class GpsSink {
  /// What the receiver said, each time it says it — a fix, or that it has
  /// none yet.
  void reportGps(GpsReading reading);
}

/// Where an amplifier's session reports its status — a sink of its own, as
/// [RotatorSink] is.
abstract class AmplifierSink {
  /// What the amplifier said about itself, each time it says it; null once it says it is off.
  void reportAmplifier(AmplifierStatus? status);
}

/// The front-panel keys an amplifier's session presses for the operator.
/// Each is one press, as on the panel: [operate] toggles operate and
/// standby, [antenna], [input] and [level] step to the next, so whoever
/// presses one reads the status back to see where it landed.
enum AmplifierKey { operate, tune, antenna, input, level, bandDown, bandUp }

/// A session for an amplifier (docs/design/cat.md § Amplifiers). Reading is
/// not here, for [AntennaSwitchSession]'s reason: the status arrives through
/// [AmplifierSink].
abstract class AmplifierSession implements EquipmentSession {
  void pressKey(AmplifierKey key);

  /// Whether [powerOn] can switch the amplifier on over this connection.
  bool get canPowerOn;

  /// Switches the amplifier on; false when the connection is gone. With
  /// [answering], the amplifier is already on and only its hold is taken:
  /// nothing that could switch it off on the way. Throws what the port said
  /// when it refused.
  Future<bool> powerOn({bool answering = false});

  /// Switches the amplifier off; false when the connection is gone. Throws
  /// what the port said when it refused.
  Future<bool> powerOff();
}

/// Where a session whose connection moves its control lines while open
/// ([ControlLinesConnection]) reaches them — a sink of its own, as
/// [TransmitAudioSink] is.
abstract class ControlLinesSink {
  /// Null on a connection whose lines cannot move while it is open.
  ControlLinesConnection? get controlLines;
}

/// An SO2R switcher: the box that routes two radios to one operator's
/// headphones (docs/design/cat.md § The SO2R switcher). Audio only, for now.
abstract class So2rSwitchSession implements EquipmentSession {
  /// Puts [audio] in the operator's headphones.
  void setSo2rAudio(So2rAudio audio);

  /// Routes the operator's key, PTT and microphone to [radio], `A` or `B`:
  /// the box's transmit focus.
  void setSo2rTransmit(String radio);
}

/// Where a [So2rSwitchSession] says what the box is set to — its own word,
/// which a front-panel switch can make other than what the app asked for. A
/// sink of its own, as [RotatorSink] is.
abstract class So2rSwitchSink {
  void reportSo2rAudio(So2rAudio audio);
}

/// A transceiver that switches its own audio for SO2R: each SO2R radio a
/// slice of one FlexRadio, the radio itself the switcher.
abstract class So2rRadioAudioSession implements EquipmentSession {
  /// Sets this radio's audio to [ear], or, for null, back to what the
  /// operator had it at before the first switch.
  void setSo2rEar(So2rEar? ear);
}

/// Where a session with an antenna tuner reports it. A sink of its own, as
/// [SpectrumSink] is, so the many sinks with no use for it need not grow one:
/// a driver reports through `if (sink case final TunerSink t)`.
abstract class TunerSink {
  /// What the radio says its tuner is doing; null for a radio that answered
  /// that it has none.
  void reportTuner(TunerStatus? status);
}

/// Where a session reports that the radio's carrier is a tune — a FlexRadio's
/// TUNE, keyed from any client or the radio itself, with or without its ATU
/// — a sink of its own, as [TunerSink] is. A tuner's own tune is
/// [TunerStatus.tuning], not this.
abstract class TuneCarrierSink {
  void reportTuneCarrier(bool on);
}

/// What a radio says of its transmitter, as the loop latency measurement
/// times it (DEVLATENCY, docs/design/audio.md § 8).
enum TransmitReport {
  /// The radio says it is on the air.
  onAir,

  /// The radio says it is receiving.
  receiving,

  /// A reading of its power out, in watts.
  power,
}

/// A radio the loop latency measurement keys with its own tune carrier and
/// watches transmit: a developer's tool, never the operator's Tune.
abstract interface class TransmitTimingSession {
  /// Turns the radio's tune carrier on or off on this session's slice;
  /// [answered] is told whether the radio took it, when it answers.
  void setTuneCarrier(bool on, {void Function(bool accepted)? answered});

  /// Told each transmitter report as it is read off the wire, and nothing
  /// once set back to null; [watts] for [TransmitReport.power] only.
  set transmitReports(void Function(TransmitReport report, double? watts)? listener);
}

/// A radio that can keep receiving on its other receivers while it
/// transmits — a FlexRadio's full duplex.
abstract interface class FullDuplexSession {
  /// Whether it does, as the radio last said; null before it has.
  ValueListenable<bool?> get fullDuplex;

  /// [refused] is called when the radio will not take it, as a multiFLEX
  /// client without the right to change it gets: the switch stays put, and
  /// without a word would read as a click that did nothing.
  void setFullDuplex(bool on, {void Function()? refused});
}

/// Where a session whose connection carries the radio's transmit audio
/// ([TransmitAudioConnection]) reaches it — a sink of its own, as
/// [TunerSink] is.
abstract class TransmitAudioSink {
  /// Null on a connection that carries none.
  TransmitAudioConnection? get transmitAudio;
}

/// Where a session that carries its radio's receive audio itself reaches
/// the audio engine (docs/design/audio.md) — a sink of its own, as
/// [TunerSink] is.
abstract class ReceiveAudioSink {
  /// Null unless the operator wants this radio heard in HaLo and this
  /// device's engine can carry it. Asked as the session's network link
  /// opens; a change takes effect at the next connect.
  RadioAudioLink? get receiveAudio;
}

/// Where a session that hears the side of a split it transmits on as a stream
/// of its own reaches the engine for it: a FlexRadio's split slice, a K4's sub
/// receiver on VFO B. A sink of its own, as [ReceiveAudioSink] is.
abstract class SplitAudioSink {
  /// Null unless this radio is heard in HaLo, as [ReceiveAudioSink.receiveAudio]
  /// is. Mixed under [splitMixKey]: a level and a mute of its own.
  RadioAudioLink? get splitAudio;
}

/// A session that hears its split's transmit side ([SplitAudioSink]) while the radio is split.
abstract interface class SplitAudioSession {
  /// Whether it would now: its radio heard in HaLo, and the means to hear the other side there.
  bool get carriesSplitSide;

  /// The receiver it hears the split side on, as the radio names it ("Slice D", "Sub"); null
  /// while there is none.
  String? get splitSideChannel;
}

/// Where a session that carries its radio's audio itself reports where on the radio it does: what
/// the operator reads beside "Over network" for that radio. Reported again each time a channel is
/// given or taken back, since that can come well after the connect; null when it has none.
abstract class RadioAudioChannelSink {
  void reportAudioChannels(RadioAudioChannels? channels);
}

/// The mix's key for [radio]'s split transmit side ([SplitAudioSink]): muted
/// until the operator unmutes it, and then as they leave it.
String splitMixKey(String radio) => '$radio$_splitMixSuffix';

/// The radio whose split side [key] is, or null for a radio's own key.
String? radioOfSplitMixKey(String key) => key.endsWith(_splitMixSuffix) ? key.substring(0, key.length - _splitMixSuffix.length) : null;

const _splitMixSuffix = ':split';

/// The engine, and the operator's ears in it, as a [ReceiveAudioSink] offers
/// them.
abstract interface class RadioAudioLink {
  AudioEngine get engine;

  /// Whether this radio is still selected for listening. This can turn off
  /// before the link closes, such as when its radio leaves a logging set.
  bool get selectedForListening;

  /// Routes [source] to the operator's output. The route goes with
  /// [source] when it closes. Null, with the reason for the CAT recording
  /// given to [why], when the output will not open.
  AudioRoute? hear(AudioEndpoint source, {required void Function(String reason) why});
}

/// Where a session says why the radio's audio does not go through this
/// computer as the operator asked: shown on the radio's row, as a problem
/// is, and cleared with null once it does.
abstract class AudioProblemSink {
  void reportAudioProblem(String? message);

  /// The radio refused what the app's key on it needs, after the key went
  /// out (the microphone's stream as its transmit source): the app lets go
  /// of the key, as the operator releasing it would.
  void releaseKey();
}

/// Where a session that carries its radio's transmit audio itself reaches
/// the station's microphone in the audio engine (docs/design/audio.md § 5)
/// — a sink of its own, as [ReceiveAudioSink] is.
abstract class TalkAudioSink {
  /// Null unless the operator talks through HaLo on this radio and this
  /// device's engine can carry it. Asked as the session's network link
  /// opens; a change takes effect at the next connect.
  TalkAudioLink? get talkAudio;
}

/// The engine, and the station's microphone in it, as a [TalkAudioSink]
/// offers them.
abstract interface class TalkAudioLink {
  AudioEngine get engine;

  /// Opens the microphone, unless it is held open between overs, and routes
  /// it into [sink] for one over (docs/design/audio.md § 5). Null, with the
  /// reason for the CAT recording given to [why], when the microphone will
  /// not open.
  TalkRoute? speak(AudioEndpoint sink, {required void Function(String reason) why});
}

/// One over's route from the microphone; closing it lets the microphone go,
/// or holds it for the next over.
abstract interface class TalkRoute {
  void close();
}

/// A transceiver HaLo keys for the operator's own voice from the station's
/// microphone, through the engine (docs/design/audio.md § 5), rather than
/// with the radio's own mic input. Only the operator's key: a CAT server
/// client keying for a digital-mode program sends that program's audio.
abstract interface class TalkPttSession implements PttSession {
  /// Whether the operator's key goes through HaLo's microphone: they asked
  /// for it on this radio and the session carries it.
  bool get talksThroughHalo;

  /// Keys with the microphone's audio, or unkeys. False when nothing was
  /// keyed — the radio's stream not granted yet, or the microphone would
  /// not open — rather than keying the radio's own mic, which is not what
  /// the operator is speaking into.
  bool setPttTalking(bool on);
}

/// Where a session whose connection carries binary frames
/// ([BinaryFramesConnection]) reaches them — a sink of its own, as
/// [TunerSink] is.
abstract class BinaryFramesSink {
  /// Null on a connection that carries none.
  Stream<Uint8List>? get binaryFrames;
}

/// Where a session that reads the radio's own antenna ports reports them — a
/// sink of its own, as [TunerSink] is.
abstract class RadioAntennaSink {
  void reportAntennas(RadioAntennas? antennas);
}

/// A transceiver whose CAT picks among its own antenna ports. [rx] and [tx]
/// name ports from [RadioAntennas]; on a radio that is not
/// [RadioAntennas.separate], one port serves both and either names it.
abstract class RadioAntennaSession implements EquipmentSession {
  void setAntenna({String? rx, String? tx});
}

/// Where a session that reads its receive filter reports it — a sink of its
/// own, as [TunerSink] is.
abstract class PassbandSink {
  /// The radio's passband now; null when it stops being knowable (a mode the
  /// driver cannot read it in).
  void reportPassband(Passband? passband);
}

/// Where a session that reads its radio's RIT and XIT reports them.
abstract class RitXitSink {
  /// The clarifiers now; null when they stop being knowable.
  void reportRitXit(RitXit? ritXit);
}

/// A transceiver whose CAT sets its RIT and XIT: switches each, and moves its offset. Handed the
/// whole of what the operator wants, it sends only what differs from what the radio last said.
/// It reports the result as soon as it knows the radio took it: on the radio's acknowledgement
/// where its protocol gives one, at once where it does not, its next read correcting a refusal.
abstract class RitXitSession implements EquipmentSession {
  /// [refused] is called, once, when the radio says it will not take it — a CI-V NG, a `?;`, an
  /// error reply: the next read puts the control back where the radio is, and without a word
  /// that would read as a click that did nothing. A radio whose protocol says nothing of a
  /// refusal never calls it.
  void setRitXit(RitXit ritXit, {void Function()? refused});
}

/// A transceiver whose CAT can set its receive passband.
///
/// The radio decides what it can do: one that sets only a width from a table
/// takes the nearest width to [Passband.widthHz] and keeps its own shift, and
/// its report says where it landed.
abstract class PassbandSession implements EquipmentSession {
  void setPassband(Passband passband);
}

/// Where a session that reads its radio's transmit monitor reports its
/// level — a sink of its own, as [PassbandSink] is.
abstract class MonitorLevelSink {
  /// The monitor level for the mode the radio is in now, 0…1 of the radio's
  /// own range: the voice monitor in phone and data, the sidetone in CW. 0
  /// while that monitor is switched off; null when it stops being knowable.
  void reportMonitorLevel(double? level);
}

/// A transceiver whose CAT sets the level of its own transmit monitor — what
/// the operator hears of their own signal through the radio's audio — for
/// the mode it is in, as [MonitorLevelSink] reports it. A level above 0
/// switches on a monitor that is off; 0 only turns it down.
abstract class MonitorLevelSession implements EquipmentSession {
  void setMonitorLevel(double level);
}

/// Where a session that reads its radio's own volume reports it — a sink of its own, as
/// [MonitorLevelSink] is. Each level is 0…1 of the radio's own range; null when that output's
/// level stops being knowable. Reports only the outputs the radio has: one with a single volume
/// never reports [RadioVolume.speaker].
abstract class RadioVolumeSink {
  void reportRadioVolume(RadioVolume output, double? level);
}

/// A transceiver whose CAT sets the [RadioVolumeSink] levels it reports, for the Audio Mixing
/// panel's Radio Volume while the operator hears the radio on its own speaker or headphones.
abstract class RadioVolumeSession implements EquipmentSession {
  void setRadioVolume(RadioVolume output, double level);
}

/// Where a session reports its receiver's [ReceiverAudio]; null when it stops being knowable.
abstract class ReceiverAudioSink {
  void reportReceiverAudio(ReceiverAudio? audio);
}

/// A transceiver whose CAT sets its receiver's [ReceiverAudio], for the Audio Mixing panel while
/// the operator hears the radio on its own speaker or headphones. Each set is reported at once.
abstract class ReceiverAudioSession implements EquipmentSession {
  void setReceiverLevel(double level);
  void setReceiverBalance(double balance);
  void setReceiverMuted(bool muted);
}

/// Where a session that reads which input its radio transmits from in the voice modes reports
/// it, with the inputs it can pick; null when that stops being knowable.
abstract class RadioMicInputSink {
  void reportMicInputs(RadioMicInputs? inputs);
}

/// A transceiver whose CAT picks the [RadioMicInputSink] input it reports, for the Audio dialog's
/// microphone on the radio. Each pick is reported at once.
abstract class RadioMicInputSession implements EquipmentSession {
  void setMicInput(String input);
}

/// Where a session whose radio mutes an output apart from its [RadioVolumeSink] level reports
/// that mute; null when it stops being knowable. Reports only the outputs with a mute of their own.
abstract class RadioVolumeMuteSink {
  void reportRadioVolumeMuted(RadioVolume output, bool? muted);
}

/// A transceiver whose CAT sets the [RadioVolumeMuteSink] mutes it reports. Its level is kept
/// while muted.
abstract class RadioVolumeMuteSession implements RadioVolumeSession {
  void setRadioVolumeMuted(RadioVolume output, bool muted);
}

/// Which receive levels a [ReceiveLevelSession] takes.
typedef ReceiveLevels = ({bool af, bool rf, bool mute});

/// A transceiver whose CAT can set its AF gain, its RF gain and — where the
/// protocol has one — a mute of its own (docs/design/cat.md § MIDI
/// controllers). Each level is 0…1 of the radio's own range, top meaning
/// loudest and most gain. Write-only: nothing reads a level back, so a
/// knob on the radio itself is not followed.
abstract class ReceiveLevelSession implements EquipmentSession {
  /// What this session sets; a call for one it does not is ignored.
  ReceiveLevels get receiveLevels;
  void setAfGain(double level);
  void setRfGain(double level);
  void setMute(bool muted);
}

/// The radio's own scale for a 0…1 [level]: `0` to [top], rounded.
int receiveLevelOn(double level, int top) => (level.clamp(0, 1) * top).round();

/// A transceiver whose CAT can put its antenna tuner in line or bypass it.
///
/// What "in line" takes is the radio's: an Icom, Kenwood or Yaesu switches
/// its tuner in on the setting it remembers, without transmitting; a
/// FlexRadio has no such switch, and engages its tuner only by TUNING — a
/// carrier on the air, from its memory for the frequency when it has one.
abstract class AntennaTunerSession implements EquipmentSession {
  void setTuner({required bool inline});

  /// Whether [startTune] is a separate act from [setTuner] — false on a
  /// FlexRadio, whose in line already is the tune, and on a radio that has
  /// not shown it has a tuner.
  bool get canStartTune;

  /// Starts a tune: a carrier on the air until the tuner settles. Only ever
  /// an operator's explicit request (cat.md § Tuner) — nothing in the app
  /// calls it on its own. Never into a tune already running: a second start
  /// cancels or restarts it.
  void startTune();

  /// Ends a tune [startTune] began, leaving the tuner in line — sent even
  /// while the radio transmits, which is when it matters.
  void stopTune();
}

/// A sink told when the operator's paddle cut off a message a
/// [CwKeyerSession] was keying for the app — the operator taking over, which
/// ends a repeat as Escape does. A finished message and a cut-off one both end
/// in [EquipmentSink.reportCwProgress] with null; this is the only difference.
abstract class CwBreakInSink {
  void reportCwBreakIn();
}

/// Tells [sink] of a break-in, when it listens for one, then [stop]s the
/// keyer. In that order: the stop reports the message over, and the other
/// way round a repeat's wait starts — its countdown on screen, and reported
/// to a peer — before the break-in cancels it.
void stopCwOnBreakIn(EquipmentSink sink, void Function() stop) {
  if (sink case final CwBreakInSink breakIn) breakIn.reportCwBreakIn();
  stop();
}

/// A session that can key CW from text and set a keyer's speed — a
/// transceiver whose CAT protocol has it (the IC-7300 family's `0x17`, the
/// Yaesu keyer-memory playback, FlexRadio's CWX) or a keyer of its own, a
/// K1EL Winkeyer.
///
/// A capability of its own rather than three more methods on
/// [TransceiverSession], for the same reason [AntennaSwitchSession] is:
/// most radio protocols here (flrig, HRD, N3FJP, Commander) have no such
/// command, and "this radio ignores sendCw" must not look like "this radio
/// keyed nothing because the text was empty" — and a keyer has no VFO to be
/// a transceiver with at all. A transceiver that keys implements both.
/// [CatService] asks with `is` and offers the keying surfaces only when the
/// designated key's session answers yes.
///
/// Whether the radio actually TRANSMITS is the radio's own break-in setting;
/// with break-in off the CAT families key only the sidetone. Deliberately
/// not touched here: an app that flips break-in on so its message goes out
/// has put RF on the air from a radio the operator set up not to.
abstract class CwKeyerSession implements EquipmentSession {
  /// Keys [text] through the radio's keyer, in the order given, after
  /// whatever is already queued. Longer than the radio's own command
  /// buffer is fine — the session splits and paces it (see
  /// cw_send_queue.dart). Characters the keyer has no code for are dropped
  /// rather than sent, since a radio's reaction to one is undocumented.
  void sendCw(String text);

  /// Abandons whatever [sendCw] still has to send. Also aborts the message
  /// the radio is keying right now on a protocol that can (CI-V); a
  /// protocol that cannot finishes the current chunk and stops there.
  void stopCw();

  /// Whether a message is still going out — queued here, or estimated to
  /// still be keying on the radio.
  bool get cwSending;

  /// Drops one message waiting behind the current one, by the [id] the last
  /// report's `pendingIds` gave it — an id rather than a position, so a tap
  /// that lands after the queue moved on drops nothing rather than the
  /// wrong one. The rest, and what is keying, are left alone.
  void dropQueuedCw(int id);

  /// Sets the radio's keyer speed, in WPM, clamped to [keyerSpeedRange].
  /// The radio's reply — or the session's own read-back — comes up through
  /// [EquipmentSink.reportKeyerSpeed], never assumed from the set.
  void setKeyerSpeed(int wpm);

  /// The speeds the radio's keyer accepts, inclusive, from its CAT manual.
  ({int min, int max}) get keyerSpeedRange;

  /// Asks the radio for its keyer speed again. Sessions read it once on
  /// connect and never poll it — neither protocol announces a knob turn —
  /// so a surface about to show the value asks first.
  void refreshKeyerSpeed();
}

/// A [CwKeyerSession] whose keyer documents an alphabet of its own rather
/// than the shared [morseElements] its queue would otherwise sanitize with
/// — so keyboard mode takes the keystrokes this keyer sends, and only those
/// (cw_live_typing.dart). A session without it keys the shared alphabet.
abstract class CwAlphabetSession {
  Map<String, String> get cwAlphabet;
}

/// One voice memory the radio is busy with on the app's behalf.
class VoiceActivity {
  /// The memory, 1-based, as the radio numbers it.
  final int memory;

  /// Recording into [memory] rather than playing it.
  final bool recording;

  /// The radio said it was over before it ever said it was going: a
  /// refused play (the memory empty, the radio not in a voice mode) or a
  /// very short one, which no protocol here tells apart. Shown with a
  /// question mark for [voiceDoubtLinger], then gone.
  final bool doubtful;

  /// How long the message runs, in milliseconds, where nothing measured it
  /// before it started — one made from the operator's words as it plays.
  /// Null for the rest, whose length is the memory's measured duration.
  final int? lengthMs;

  /// What a message made from the operator's words says as it goes, timed
  /// from this report as [lengthMs] is.
  final VoiceScript? script;

  /// Which of the messages played back to back under one key this is, from
  /// 0: the same memory queued behind itself is a new play, with a bar of
  /// its own.
  final int take;

  const VoiceActivity({required this.memory, this.recording = false, this.doubtful = false, this.lengthMs, this.script, this.take = 0});

  VoiceActivity asDoubtful() => VoiceActivity(memory: memory, recording: recording, doubtful: true, lengthMs: lengthMs, script: script, take: take);

  @override
  bool operator ==(Object other) =>
      other is VoiceActivity &&
      other.memory == memory &&
      other.recording == recording &&
      other.doubtful == doubtful &&
      other.lengthMs == lengthMs &&
      identical(other.script, script) &&
      other.take == take;

  @override
  int get hashCode => Object.hash(memory, recording, doubtful, lengthMs, identityHashCode(script), take);

  @override
  String toString() => 'VoiceActivity(${recording ? 'recording' : 'playing'} $memory${doubtful ? '?' : ''})';
}

/// What a message made from the operator's words says: [text] as the
/// keyer line shows it, and for each word or letter the moment it starts,
/// in milliseconds, with how much of [text] has been said once it has.
class VoiceScript {
  final String text;
  final List<({int atMs, int said})> marks;

  const VoiceScript(this.text, this.marks);

  /// How much of [text] is said [elapsedMs] in, through the word being said.
  int saidAt(num elapsedMs) {
    var said = 0;
    for (final mark in marks) {
      if (mark.atMs > elapsedMs) break;
      said = mark.said;
    }
    return said;
  }

  /// The same words, starting [delay] later: the keyer's lead before the
  /// first sample.
  VoiceScript delayedBy(Duration delay) => VoiceScript(text, [for (final mark in marks) (atMs: mark.atMs + delay.inMilliseconds, said: mark.said)]);
}

/// The config key a catalogue entry pins a radio's voice memory count
/// under, for any driver whose sessions are [VoiceKeyerSession]s — zero for
/// a rig on a line whose driver otherwise assumes one (an IC-706 on the
/// CI-V driver). Absent means the driver's own default. A GENERIC entry
/// pins nothing and prefills zero, and shows the field under developer
/// mode: the catalogue does not know which rig is behind it, so a
/// developer says (docs/design/cat.md § Voice keying).
const voiceMemoriesConfigKey = 'voiceMemories';

/// The most memories any surface offers: one per function key, and the
/// number of labels stored (`voiceMessageLabel1..8`). A count above it is
/// clamped here rather than crashing a strip indexing eight icons.
const maxVoiceMemories = 8;

/// The config key under which a catalogue entry says whether the radio's
/// CAT keys CW — `true`/`false` on a driver that keys by default (Icom,
/// Yaesu), where absent means it does, and on rigctld, where absent means it
/// does not; the Kenwood driver keys only with a dialect named (`cwDialect`,
/// kenwood_driver.dart). Like
/// [voiceMemoriesConfigKey]: pinned on the named entries, asked under
/// developer mode on the generics.
const cwKeyerConfigKey = 'cwKeyer';

/// Where a keyer's speed is remembered for the equipment that cannot say
/// what its own speed is — see [EquipmentDriver.remembersKeyerSpeed]. Stored
/// in the node's config but never a FIELD: it is what the operator last
/// picked, not something to edit in a form.
const keyerSpeedConfigKey = 'keyerSpeed';

/// [voiceMemoriesConfigKey]'s value as a count, or [fallback] when absent —
/// a number field stores a num, a pinned override an int, and a value typed
/// into a text-shaped form arrives as a String.
int voiceMemoriesFromConfig(Map<String, dynamic> config, {required int fallback}) {
  final raw = config[voiceMemoriesConfigKey];
  final count = raw is num ? raw.round() : (raw is String ? int.tryParse(raw.trim()) : null);
  return (count != null && count >= 0 ? count : fallback).clamp(0, maxVoiceMemories);
}

/// [cwKeyerConfigKey] as a bool: absent is [fallback], and a checkbox
/// stores a bool.
bool cwKeyerFromConfig(Map<String, dynamic> config, {required bool fallback}) => switch (config[cwKeyerConfigKey]) {
  final bool on => on,
  'true' => true,
  'false' => false,
  _ => fallback,
};

/// The longest a session lets a memory play or record without the radio
/// confirming it is over, when nothing better is known: a memory is a CQ or
/// an exchange, seconds long, and a radio whose protocol never answers
/// "still playing?" clears at this — and is told to stop — rather than
/// showing a message playing on. A radio whose memory length IS known
/// ([voiceCeilingConfigKey], [VoiceKeyerSession.voiceMemoryCeiling]) gets
/// that instead: the memory cannot run longer than it holds.
const voiceActivityCeiling = Duration(seconds: 15);

/// The config key a catalogue entry pins how long the radio's memories hold,
/// in seconds — from its manual (an IC-7300's 90, an FT-891's 20, a KX3's
/// 15). Absent means [voiceActivityCeiling]: a generic entry, or a radio
/// whose manual has not been read for it.
const voiceCeilingConfigKey = 'voiceCeilingSeconds';

/// [voiceCeilingConfigKey] as a duration, or [voiceActivityCeiling].
Duration voiceCeilingFromConfig(Map<String, dynamic> config) {
  final raw = config[voiceCeilingConfigKey];
  final seconds = raw is num ? raw.round() : (raw is String ? int.tryParse(raw.trim()) : null);
  return seconds != null && seconds > 0 ? Duration(seconds: seconds) : voiceActivityCeiling;
}

/// How long a doubtful activity shows its question mark before clearing.
const voiceDoubtLinger = Duration(seconds: 1);

/// Whatever plays a radio's voice messages: the radio's own memories
/// ([VoiceKeyerSession]), or the computer playing recordings into the
/// radio's sound device while keying it (computer_voice_keyer.dart). Every
/// voice surface reaches one through `CatKeying.voiceKeyerFor` and cannot
/// tell the two apart.
abstract class VoiceKeyer {
  /// How many memories this radio has, 1-based up to here. Zero means
  /// none: a driver shared across a line (Kenwood CAT) creates sessions
  /// that implement this for rigs that have no voice keyer at all.
  int get voiceMemoryCount;

  /// Whether [recordVoiceMemory] does anything — the Yaesu line and the
  /// K4 record over CAT, Icom's is front-panel only.
  bool get canRecordVoice;

  /// The longest a memory can play or record on this radio — its memory
  /// length when the entry pinned one ([voiceCeilingConfigKey]),
  /// [voiceActivityCeiling] otherwise. Past it a session stops the radio
  /// and clears what it showed (voice_activity_tracker.dart).
  Duration get voiceMemoryCeiling;

  /// Plays memory [n] through the transmitter. Reported through
  /// [EquipmentSink.reportVoiceActivity] as it starts and when the radio
  /// says it is over.
  void playVoiceMemory(int n);

  /// Starts recording into memory [n] from the radio's own microphone;
  /// [stopVoice] ends it. Nothing on a session whose [canRecordVoice] is
  /// false.
  void recordVoiceMemory(int n);

  /// Stops whatever is playing or recording.
  void stopVoice();
}

/// A transceiver whose CAT can play — and sometimes record — the voice
/// memories it holds itself. The counterpart of [CwKeyerSession] for Phone
/// modes: the messages are audio in the radio, so the app keys a memory
/// NUMBER, never text, and the only thing it stores is a label.
///
/// A capability, like the CW one, and for the same reasons: most protocols
/// here have no such command, and "this radio has no voice memories" must
/// never look like "the memory was empty". Unlike CW there is no break-in
/// question — a voice memory transmits — which is why the surfaces that
/// play one exist only in a Phone mode.
abstract class VoiceKeyerSession implements EquipmentSession, VoiceKeyer {}

/// A voice keyer whose memories carry their names and lengths ON THE RADIO
/// — a FlexRadio's DVK — and report them through
/// [EquipmentSink.reportVoiceMemories]. Naming one is then the radio's
/// business too: a name kept in the app as well would be a second answer to
/// "what is memory 3", and every other client of the radio sees the radio's.
abstract class RadioNamedVoiceMemories implements VoiceKeyerSession {
  /// Names memory [n] on the radio; an empty [name] gives it back the
  /// radio's own default.
  void renameVoiceMemory(int n, String name);
}

/// A transceiver whose CAT can key and unkey the transmitter outright —
/// what the operator's ['] does in a Phone mode (docs/design/cat.md § PTT).
///
/// A capability of its own for the same reason the keyers are: several
/// protocols here (HRD, Commander, N3FJP) have no documented PTT set, and
/// "this radio ignores setPtt" must not look like "the radio was keyed".
///
/// Whether the radio IS transmitting comes up through
/// [EquipmentSink.reportTransmitting] like any other TX report, never
/// assumed from the set: the radio can refuse (TX inhibit, out of band) or
/// drop it by itself (its own time-out timer).
///
/// A session that keyed the radio unkeys it in [EquipmentSession.teardown],
/// ahead of anything queued: no protocol here has a dead-man's switch, and a
/// connection closed with PTT held leaves a transmitter on the air with
/// nothing left to unkey it.
abstract class PttSession implements EquipmentSession {
  /// Keys ([on]) or unkeys the transmitter.
  void setPtt(bool on);
}

/// A session that can tell what it keys would go out somewhere else: a
/// FlexRadio slice that is not open on the radio, whose `xmit` keys the
/// slice holding the transmit flag, on that slice's frequency. Keying treats
/// it as a radio that cannot key, and the session refuses a key regardless.
abstract interface class TransmitGatedSession {
  /// Why nothing keyed here would go out where this session is, in the
  /// operator's words — or null while it would.
  String? get cannotTransmit;
}

/// [TransmitGatedSession.cannotTransmit] for [session], null for one that
/// cannot tell.
String? cannotTransmitOn(EquipmentSession? session) => switch (session) {
  final TransmitGatedSession gated => gated.cannotTransmit,
  _ => null,
};

/// A radio that can tell its CW would sound only in its own sidetone: an
/// Elecraft K3 with VOX off in CW, where neither `KY` nor its key jack
/// transmits without PTT. Keying warns rather than refuses, unlike
/// [TransmitGatedSession]: a footswitch on the radio's PTT still puts the CW
/// on the air, and voice and PTT keying are unaffected.
abstract interface class CwSidetoneSession {
  /// Why CW keyed now would stay off the air, in the operator's words — or
  /// null while it would go out, or while the session cannot tell.
  String? get cwSidetoneOnly;
}

/// A keyer that keys the radio's PTT around what it sends, which puts CW on
/// the air whatever a [CwSidetoneSession] says.
abstract interface class KeyerPttSession {
  bool get keysPtt;
}

/// A transceiver whose CAT can key it with its transmit audio taken from
/// the computer rather than its microphone — what the computer's voice keyer
/// keys with, so a radio set up for the operator's mic sends the recording
/// rather than an idle mic (docs/design/cat.md § The computer's voice
/// keyer).
abstract class ComputerAudioPttSession implements PttSession {
  /// Whether [setPttWithComputerAudio] switches the source at all — false
  /// for a driver serving a model whose command for it nobody has confirmed,
  /// whose operator sets the source on the radio instead.
  bool get switchesToComputerAudio;

  /// Keys with the transmit audio from the computer, or unkeys and puts the
  /// source back to what it was. A session that switched it and is torn
  /// down while keyed puts it back too, after its unkey.
  ///
  /// [refused] is called when the switch did not take and the session
  /// unkeyed for it: the radio was sending its mic, and the message stops.
  /// A [TransmitGatedSession] that cannot transmit calls it without keying. A
  /// session that carries the audio itself loses its output instead
  /// ([NetworkTransmitAudioSession]).
  void setPttWithComputerAudio(bool on, {void Function()? refused});
}

/// What an Icom's built-in USB audio codec calls itself to the computer, inside whatever the
/// system wraps around it ("Speakers (USB Audio CODEC)"): the device the USB source plays from.
/// Interfaces on the radio's jacks built on the same chip call themselves the same, so the name
/// alone does not make a device the radio's ([SoundCardTransmitSession]).
const icomUsbCodecName = 'USB Audio CODEC';

/// A [ComputerAudioPttSession] whose switch depends on the sound device the computer's voice
/// keyer plays into: a radio's own USB codec takes another source than an interface on its jacks,
/// which the switch must leave alone.
abstract interface class SoundCardTransmitSession {
  /// The sound device the next message plays into, and whether it is the radio's own rather than
  /// another of the same name; null for none, or for the radio's own network stream. Told before
  /// each key, and cleared after the unkey.
  set computerAudioDevice(({String name, bool radiosOwn})? device);
}

/// An output the radio has to be fed for as long as it is keyed, silence
/// included — a FlexRadio on DAX transmits noise when nothing arrives on it.
abstract interface class SilenceFedOutput implements AudioOutput {
  /// Starts sending silence, ahead of a key; the next play, of [next],
  /// follows on. [next] is decoded here, before the key: decoded as it
  /// plays, the feed stops for as long as that takes, and the radio
  /// transmits noise. Throws `HaloAudioException` when it will not open.
  void startSilence(String next);

  /// How long after a sample goes the operator hears it — through the
  /// radio's buffer, and back in its monitor. The keyer line times a
  /// message's words by it.
  Duration get heardAfter;
}

/// An audio file as interleaved float samples at [rate] Hz and [channels]
/// channels; throws `HaloAudioException` when it will not open.
typedef PcmDecoder = Float32List Function(String path, {required int rate, required int channels});

/// A transceiver that takes transmit audio over its own network link — a
/// FlexRadio's DAX, an Icom's LAN audio stream — so the computer's voice
/// keyer plays a recording into the radio itself, with no sound device
/// between them.
abstract class NetworkTransmitAudioSession implements ComputerAudioPttSession {
  /// Whether this connection can carry the audio at all — false where it
  /// has no UDP link (the web, an Icom on a serial port), or the radio's
  /// source for it cannot be switched. What the output picker offers the
  /// radio on, so it is never offered where it would play into nothing.
  bool get sendsTransmitAudio;

  /// An output that plays files into the radio's transmit audio, decoding
  /// each with [decode]. Null while the link it needs is not up.
  AudioOutput? openTransmitAudio(PcmDecoder decode);
}

/// A session that takes an extension's raw commands (`host.sendRadioRaw`).
/// A transceiver session without it answers them as unsupported.
///
/// A protocol whose driver keeps one question on the wire and reads the next
/// reply as its answer — CI-V, Yaesu's binary protocol, HRD, Commander,
/// flrig — queues the raw commands behind its own, and SmartSDR numbers them
/// as it does its own. Written to the connection as given, a raw command's
/// answer would be read as the answer to the driver's question, and every
/// answer after it as the one before's.
abstract class RawCommandSession implements EquipmentSession {
  /// Sends [bytes] as this protocol's commands.
  ///
  /// Answers how many answers will come to [onAnswer], one per command and
  /// in order — an empty one for a command that got none in the protocol's
  /// time — or null where the bytes are written as given and the protocol's
  /// replies need not be told apart from the rest of its traffic (each names
  /// what it answers), for the caller to collect what arrives instead.
  /// Throws [FormatException] for bytes that are not this protocol's
  /// commands. Without [onAnswer] the caller wants no reply.
  int? sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer});
}

/// [text] as the one-per-line commands of a protocol that takes them so
/// (SmartSDR, HRD), trimmed and without the blank ones. Throws
/// [FormatException] when none is left.
List<String> rawCommandLines(List<int> text) {
  final lines = [
    for (final line in utf8.decode(text, allowMalformed: true).split('\n'))
      if (line.trim().isNotEmpty) line.trim(),
  ];
  if (lines.isEmpty) throw const FormatException('no command');
  return lines;
}

/// How long after an extension's raw command a refusal is left uncounted.
const rawRefusalGrace = Duration(seconds: 1);

/// For a protocol whose refusals name no command (`?;`, `RPRT -1`): whether a
/// refusal heard now may be an extension's raw command's. Counted against the
/// driver, one would cost a read that happened to be out, or retire a meter,
/// for the whole connection.
class RawRefusalGrace {
  int? _sentAt;

  /// A raw command went out. Real time: a protocol's answer does not travel.
  void sent() => _sentAt = realNowMillis();

  bool get active => _sentAt != null && realNowMillis() - _sentAt! < rawRefusalGrace.inMilliseconds;
}

abstract class EquipmentDriver {
  const EquipmentDriver();

  /// Stable id, e.g. `flexradio`.
  String get key;

  /// Display name of the protocol/radio family.
  String get name;

  /// Which meters this driver can read, if the radio answers — see
  /// [EquipmentSink.reportMeter]. Empty for a driver that reads none, and
  /// for everything that is not a transceiver.
  ///
  /// Declared without a session, like [canKeyCw], so a panel can lay out
  /// the readings a radio WILL have before it has any: a strip that grew a
  /// column mid-transmission would move the number the operator is watching
  /// at the moment they are watching it. It is a claim about the protocol,
  /// not a promise about the rig — a radio on a generic entry may answer
  /// none of them, which is what expiry covers.
  Set<RadioMeter> get telemetryMeters => const {};

  /// How many bytes one turn of this driver's TELEMETRY costs on the wire,
  /// question and answer together — the TX watch, and the meter cycle where
  /// there is one. Zero for a driver that watches nothing, and for one whose
  /// link has no measurable speed anyway.
  ///
  /// Declared here rather than left inside the session because the EDITOR
  /// needs it: the cadence field shows the default it would use as its
  /// placeholder, and that number comes from the same arithmetic the session
  /// runs (telemetry_poller.dart).
  int get telemetryWatchBytes => 0;
  int get telemetryCycleBytes => 0;

  /// The cadence this driver falls back to for a node configured like
  /// [config] when the operator states none.
  ///
  /// The SLOWEST of the two cadences, deliberately. A blank field means a
  /// different number for the watch and for the meters — each is clamped to
  /// its own budget — and the one worth showing is the one the operator
  /// would otherwise be surprised by: the meter cycle on a slow link is
  /// several times the 200 ms they would have assumed.
  Duration defaultTelemetryInterval(Map<String, dynamic> config) => telemetryIntervalFor(
    // Not [config]'s own value: this is what a BLANK field would do, and
    // reading the operator's answer here would make the placeholder echo
    // the number already in the box.
    const {},
    cycleBytes: telemetryWatchBytes > telemetryCycleBytes ? telemetryWatchBytes : telemetryCycleBytes,
    baudRate: serialBaudRateOrNull(config),
  );

  /// The calibration this driver assumes when a node's entry names none —
  /// see [calibrationForConfig]. Null for a driver whose meter scales differ
  /// radio by radio, which is every Yaesu.
  String? get defaultMeterInfoKey => null;

  /// The tables describing a node on this driver, or null when nothing does.
  MeterCalibration? calibrationFor(Map<String, dynamic> config) => calibrationForConfig(config, fallbackKey: defaultMeterInfoKey);

  /// [telemetryMeters] for ONE node: [config] is its merged configuration,
  /// the entry's overrides included. The service and the panel ask THIS,
  /// never the bare getter.
  ///
  /// A driver whose meters are a per-ENTRY fact answers from it — a Yaesu
  /// can only show what its calibration file describes, and a generic Yaesu
  /// entry, which does not know which radio is behind it, can show nothing.
  /// The same split [canKeyCwWith] draws, for the same reason: the catalogue
  /// knows things about a radio that its protocol cannot answer.
  Set<RadioMeter> telemetryMetersWith(Map<String, dynamic> config) => telemetryMeters;

  /// Whether this driver's sessions are [CwKeyerSession]s — known without a
  /// session, so the "key in use" pick can offer a radio's own keyer while
  /// the radio is not connected. A driver that says true here must create
  /// sessions that are.
  bool get canKeyCw => false;

  /// How many channels of their radio's receive audio this driver's
  /// sessions carry to the audio engine themselves ([ReceiveAudioSink]):
  /// what its `audio` capability lists as coming in. Zero for a driver
  /// whose sessions carry none.
  int get receiveAudioChannels => 0;

  /// The shortest receive buffering, in milliseconds, this driver's audio
  /// holds to without cuts: a packet with room for the next one late.
  int get shortestReceiveAudioDelay => 0;

  /// How many channels of the station's microphone this driver's sessions
  /// carry to their radio themselves ([TalkPttSession]): what its `audio`
  /// capability lists as going out.
  int get talkAudioChannels => 0;

  /// What the editor offers "Hear this radio in HaLo" on.
  bool get carriesReceiveAudio => receiveAudioChannels > 0;

  /// What the editor offers "Talk through HaLo" on.
  bool get carriesTalkAudio => talkAudioChannels > 0;

  /// [canKeyCw] for one node: [config] is the node's merged configuration
  /// (the entry's overrides included), and a driver whose keyer is a
  /// per-entry fact — [cwKeyerConfigKey] — answers from it. The service
  /// asks THIS, never the bare getter: a generic Icom picked for a rig with
  /// no keyer must not be offered as the key in use.
  bool canKeyCwWith(Map<String, dynamic> config) => canKeyCw;

  /// How many voice memories a node configured like [config] holds — known
  /// without a session, the way [canKeyCwWith] is, so a panel can offer the
  /// voice messages of a radio that is not connected.
  ///
  /// Zero for every driver whose sessions are not [VoiceKeyerSession]s, and
  /// for a node on a driver that keys voice but whose entry pins no count:
  /// a generic entry does not know which rig is behind it. A driver
  /// answering above zero must create sessions whose [
  /// VoiceKeyerSession.voiceMemoryCount] agrees — the session is what plays,
  /// and a panel that offered memories the session does not have would open
  /// an editor onto nothing.
  int voiceMemoryCountWith(Map<String, dynamic> config) => 0;

  /// The physical radio, and the receiver on it, a node configured like
  /// [config] switches SO2R audio on, for a driver whose sessions are
  /// [So2rRadioAudioSession]s — null for every other. Two SO2R radios on one
  /// radio and different receivers here are a radio that can be its own
  /// switcher (docs/design/cat.md § The SO2R switcher). The receiver as the
  /// session will read it, not as stored: two spellings of one slice are one.
  ({String radio, int receiver})? so2rAudioReceiverWith(Map<String, dynamic> config) => null;

  /// [config] is the node's stored configuration — the same map the type's
  /// `configElements` collected. Most drivers ignore it; a CI-V driver needs
  /// it, because the radio's bus address is per-radio and settable on the
  /// radio itself, and app-polo's IC-705 attempt is on record as having lost
  /// bench time to a wrong address it had no way to change.
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config);

  /// FormRenderer elements for this driver's own protocol settings (a CI-V
  /// bus address, for one). Nothing about how the bytes get there — that's
  /// [EquipmentTransport.configElements].
  ///
  /// See [EquipmentTransport.configElements] for what [overrides] and
  /// [restrictions] mean; a key this driver doesn't recognize is silently
  /// ignored — it belongs to the transport instead.
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [];

  /// The modes this driver can put the radio in, named as its session
  /// reports them — what the Station dialog's radio-mode picker offers, in
  /// [radioModeOrder]. Drawn from the same table its `setMode` sends from,
  /// so the list and the commands cannot drift apart. Empty for equipment
  /// with no mode.
  List<String> settableModes(Map<String, dynamic> config) => const [];

  /// Per-field version, for the editor. Null for a key this driver doesn't
  /// own.
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => null;

  /// Every config key this driver reads, whether or not it shows a field
  /// for it — see [EquipmentTransport.recognizedConfigKeys]. The IC-705's
  /// network controller address is the reason this exists: read directly
  /// in [createSession], on every pairing, never shown as a field on any
  /// of them.
  Set<String> get recognizedConfigKeys => configElements().where((e) => e['type'] == 'field').map((e) => e['key'] as String).toSet();

  /// Whether the app must REMEMBER this keyer's speed, because the equipment
  /// cannot be asked what it is.
  ///
  /// False for a radio: `refreshKeyerSpeed` reads its keyer menu, so the RIG
  /// is the record and a copy stored beside it would only go stale against
  /// the front panel. True for a keyer with nothing to read back — a
  /// WinKeyer with no speed pot — where an unremembered speed is silently
  /// replaced by a default on every reconnect.
  ///
  /// [CatService] writes [keyerSpeedConfigKey] into the node's config on an
  /// explicit set when this holds, and the driver reads it at
  /// [createSession].
  bool get remembersKeyerSpeed => false;

  /// The config field that picks which of the equipment's channels this
  /// node tracks, for equipment that has more than one — `slice` on a
  /// FlexRadio. Null for every other driver, where one target is one node.
  ///
  /// Two things read this. [CatService] uses it to tell two nodes on the
  /// SAME radio apart, so adding the second one is not mistaken for a
  /// duplicate of the first; the Station panel uses it to find the field
  /// whose options it should annotate with what each channel is doing.
  String? get channelKey => null;

  /// Every value [channelKey]'s field may take, in the order they are
  /// offered. Empty when [channelKey] is null.
  ///
  /// The FIRST is what a node that names no channel is tracking — a record
  /// written before the setting existed, which must keep pointing at the
  /// same channel it always did. Both this driver and [CatService] rely on
  /// that, so the order is a contract, not a presentation choice.
  ///
  /// Declared rather than read back out of [configElements] so the service
  /// can reason about free channels without parsing form definitions.
  List<String> get channelValues => const [];

  /// The equipment's own name for what a node configured like [config] is
  /// on it — the key of the receiver, rotator or switch the node offers
  /// (docs/design/station-model.md § 4.2). The [channelKey] value for
  /// equipment with several, [capabilityDefaultKey] for everything with one.
  ///
  /// As the SESSION will read it, not as stored: two spellings of one slice
  /// are one key, since an address holding it outlives the spelling, and a
  /// value that is no channel is the first one, as a record naming none is.
  String offerKeyWith(Map<String, dynamic> config) {
    final channelKey = this.channelKey;
    if (channelKey == null) return capabilityDefaultKey;
    final stored = '${config[channelKey] ?? ''}';
    return channelValues.contains(stored) ? stored : channelValues.first;
  }

  /// Whether the equipment behind a node configured like [config] has a
  /// scope — known without a session, the way [canKeyCwWith] is. A driver
  /// answering true must create sessions that are `SpectrumSession`s. It is
  /// not a claim that this connection can run it: a link too slow for the
  /// sweeps still offers the scope, and its session says why it cannot
  /// (`SpectrumSession.spectrumUnavailable`).
  bool offersScopeWith(Map<String, dynamic> config) => false;

  /// Whether the equipment behind a node configured like [config] streams
  /// IQ samples the app computes a scope from — known without a session, as
  /// [offersScopeWith] is, and true only where that holds too.
  bool offersIqWith(Map<String, dynamic> config) => false;

  /// How many antenna ports this equipment has when nobody has asked it yet.
  ///
  /// Zero for everything that is not an antenna switch. A switch reports its
  /// real inventory over the wire, and that always wins — this is only what
  /// the editor offers to map antennas onto while the switch is
  /// disconnected, which is exactly when an operator sets one up for the
  /// first time.
  ///
  /// A catalogue fact rather than a config field: an 8x2 has eight antenna
  /// ports whatever the operator does with them, and asking would be asking
  /// them to read a number off the box that the box already told us.
  int get antennaPortCount => 0;

  /// [antennaPortCount] for equipment that has said what it is in [state] without listing its
  /// ports: an amplifier whose report names its model.
  int antennaPortCountFor(EquipmentState state) => antennaPortCount;

  /// How many device ports this equipment has when nobody has asked it yet —
  /// where the radios plug in. Zero for everything that is not a switch.
  ///
  /// Same standing as [antennaPortCount]: what the switch reports always
  /// wins, and this is only what a first-time setup is offered.
  int get devicePortCount => 0;

  /// The front-panel keys an amplifier has, of those [AmplifierSession.pressKey] presses: its
  /// editor shows these, and a key outside them is `unsupported`.
  Set<AmplifierKey> get amplifierKeys => const {...AmplifierKey.values};

  /// Whether an amplifier's Power On holds it on by the port's DTR line, which the node then stores
  /// for every connect to raise again (an SPE Expert); false where a command switches it on.
  bool get powerHeldByLine => false;

  /// The device ports a switch configured as [config] reports, before it has: the keys its
  /// wiring is stored against. Numbered from 1 unless the driver says otherwise.
  List<({String key, String label})> devicePorts(Map<String, dynamic> config) => [
    for (var i = 1; i <= (devicePortCount < 1 ? 1 : devicePortCount); i++) (key: '$i', label: '$i'),
  ];

  /// An optional trailing fragment for the equipment list's one-line
  /// summary — e.g. ` · CI-V A4`. Null for a driver with nothing to add.
  ///
  /// [overrides] is the same map [configElements] gets — a driver that
  /// hardcodes the value this suffix would show (never a field the user
  /// sees) should suppress the suffix too, the same way it suppresses the
  /// field.
  String? describeSuffix(Map<String, dynamic> config, {Map<String, dynamic> overrides = const {}}) => null;

  /// Which of this radio's [channelKey] channels a node is on, as a bare
  /// label — "Slice A", not " · Slice A". Null for equipment that has one of
  /// whatever it has, which is everything without a [channelKey].
  ///
  /// Separate from [describeSuffix] because a channel is a fact about the
  /// EQUIPMENT and not about where it is: the panel puts this beside the
  /// radio's name and leaves the address line to say only the address. A
  /// driver whose suffix IS its channel builds one from the other rather
  /// than spelling the label twice.
  String? describeChannel(Map<String, dynamic> config, {Map<String, dynamic> overrides = const {}}) => null;
}

/// [modes] in the order a radio's own mode button walks them: voice, then
/// CW, then AM/FM, then the data and digital modes. Anything unlisted
/// trails, alphabetically.
List<String> radioModeOrder(Iterable<String> modes) {
  const order = [
    'LSB',
    'USB',
    'CW',
    'CW-R',
    'AM',
    'AM-N',
    'FM',
    'FM-N',
    'WFM',
    'RTTY',
    'RTTY-R',
    'RTTY-LSB',
    'RTTY-USB',
    'DATA-LSB',
    'DATA-USB',
    'DATA-FM',
    'PSK',
    'DV',
  ];
  int rank(String mode) => order.contains(mode) ? order.indexOf(mode) : order.length;
  return modes.toSet().toList()..sort((a, b) => rank(a) != rank(b) ? rank(a).compareTo(rank(b)) : a.compareTo(b));
}
