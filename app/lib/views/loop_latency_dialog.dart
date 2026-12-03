// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DEVLATENCY's dialog (docs/design/audio.md § 8): which radio to key and
// which radios heard in HaLo to time, how, and how many times — then each
// run as it ends, and the measurement's summary. A developer's tool, so its
// words are plain English, like dev-commands'.

import 'dart:async';

import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:halo_audio/halo_audio.dart' show AudioEndpoint, AudioEngine;
import 'package:halo_core/halo_core.dart' show DevLog;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/audio/loop_latency.dart';
import '../services/audio/radio_audio.dart' show LoopRole, radioAudioAvailable;
import '../services/cat/cat_service.dart';
import '../services/cat/driver.dart' show CwKeyerSession, FullDuplexSession, TransceiverSession, TransmitTimingSession, cannotTransmitOn;
import '../services/cat/equipment.dart' show EquipmentStatus, VfoReading;
import '../services/settings_service.dart';

/// A pane rather than a dialog: the table grows as runs come in, and the
/// pane holds its height while it does (`fillHeight`). Its footer's Close is
/// the way out, so the header carries no X.
Future<void> showLoopLatencyDialog(BuildContext context, {required CatService cat, required SettingsService settings}) => showModalPane<void>(
  context,
  title: 'Radio Latency Tests',
  scrollable: false,
  closeButton: false,
  fillHeight: true,
  builder: (context) => LoopLatencyDialog(cat: cat, settings: settings),
);

class LoopLatencyDialog extends StatefulWidget {
  const LoopLatencyDialog({super.key, required this.cat, required this.settings});

  final CatService cat;
  final SettingsService settings;

  @override
  State<LoopLatencyDialog> createState() => _LoopLatencyDialogState();
}

class _LoopLatencyDialogState extends State<LoopLatencyDialog> {
  CatService get _cat => widget.cat;

  String? _transmitter;

  /// The radios heard in HaLo left out of the timing; every other one heard
  /// is timed, those heard only after the dialog opened among them.
  final _skipped = <String>{};
  LoopStimulus _stimulus = LoopStimulus.tune;
  int _count = 5;

  /// The mode every radio of it is put in at Start, by the app's name for
  /// it; null leaves the transmitter's and copies it to the receivers. A CW
  /// run is in CW whatever this says.
  String? _mode;
  static const _modes = {null: 'As set', 'USB': 'USB', 'DATA-USB': 'DIGU'};

  LoopLatency? _running;
  String? _status;
  List<LoopRunTimes> _runs = const [];
  LoopLatencyReport? _report;

  /// How the radios were set up, read once the first run has made its
  /// changes to them.
  List<String> _setup = const [];

  static const _counts = [1, 3, 5, 10, 20];

  @override
  void initState() {
    super.initState();
    _transmitter = _cat.localRadio1;
  }

  @override
  void dispose() {
    // Dismissed mid-measurement: the run in hand lets go of the key as it
    // ends, a poll later.
    _running?.stop();
    super.dispose();
  }

  String _name(String uuid) => switch (_cat.nodeFor(uuid)) {
    final node? => _cat.radioNameFor(node),
    null => uuid,
  };

  /// The connected radios it can key: those whose session answers for its
  /// tune and its transmitter.
  List<String> get _transmitters => [
    for (final node in _cat.nodes)
      if (_cat.stateFor(node.uuid).status == EquipmentStatus.connected && _cat.connectedSession(node.uuid) is TransmitTimingSession) node.uuid,
  ];

  /// The radios heard in HaLo now, each once.
  Set<String> get _heard => {
    for (final p in _cat.radioAudio?.loopEndpoints ?? const <({AudioEndpoint endpoint, LoopRole role, String? radio})>[])
      if (p.role == LoopRole.receive) ?p.radio,
  };

  /// Every radio whose receive audio is set to come to HaLo, with why it is
  /// not heard now; null for one that is.
  List<(String uuid, String? unheard)> get _receivers {
    final heard = _heard;
    return [
      for (final node in _cat.nodes)
        // The transmitting slice hears nothing of its own over: full duplex
        // is another slice's.
        if (node.uuid != _transmitter && (_cat.hearsInHalo(node.uuid) || _cat.heardCard(node.uuid) != null))
          (
            node.uuid,
            heard.contains(node.uuid)
                ? null
                : !radioAudioAvailable(widget.settings)
                ? 'needs EXP AUDIO'
                : !_inASet(node.uuid)
                ? (_so2rOn ? 'Radio 1 and Radio 2 are heard' : 'Radio 2 needs EXP SO2R')
                : _cat.stateFor(node.uuid).status != EquipmentStatus.connected
                ? 'not connected'
                : _cat.stateFor(node.uuid).audioProblem ?? 'not heard yet',
          ),
    ];
  }

  bool _inASet(String uuid) => _cat.isRadio1(uuid) || _cat.isRadio2(uuid);

  /// Radio 2 exists only while the SO2R experiment is on ([CatService.radio2]).
  bool get _so2rOn => widget.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;

  /// [uuid]'s own receive or transmit antenna port, picked on the radio at
  /// once; null for a radio that does not say which ports it has.
  Widget? _antennaPicker(String uuid, {required bool transmit, required bool running}) {
    final antennas = _cat.stateFor(uuid).antennas;
    if (antennas == null) return null;
    final ports = transmit ? antennas.txPorts : antennas.rxPorts;
    final current = transmit ? antennas.tx : antennas.rx;
    if (ports.isEmpty) return null;
    return DropdownButton<String>(
      value: ports.contains(current) ? current : null,
      hint: const Text('—'),
      items: [for (final port in ports) DropdownMenuItem(value: port, child: Text(port))],
      onChanged: running
          ? null
          : (port) {
              // A radio whose one port serves both takes either name.
              if (port != null) transmit ? _cat.setNodeAntenna(uuid, tx: port) : _cat.setNodeAntenna(uuid, rx: port);
            },
    );
  }

  static String _khz(double khz) => khz.toStringAsFixed(1);

  /// [uuid] as it is set up now: frequency, mode, filter and antenna.
  String _radioSetup(String uuid, {required bool transmit}) {
    final state = _cat.stateFor(uuid);
    return [
      _name(uuid),
      if (state.vfo.freqKHz case final khz?) '${_khz(khz)} kHz',
      ?state.vfo.mode,
      if (state.passband case final p?) 'filter ${p.lowHz}–${p.highHz} Hz',
      if (state.antennas case final a?) transmit ? 'TX ${a.tx ?? '?'}' : 'RX ${a.rx ?? '?'}',
    ].join(', ');
  }

  /// The setup a result was measured with, a line each.
  List<String> _readSetup(String transmitter, Set<String> listened) => [
    'Mode: ${_stimulus == LoopStimulus.cw ? 'CW' : _modes[_mode]}',
    'Transmit: ${_radioSetup(transmitter, transmit: true)}',
    for (final uuid in listened) 'Listen: ${_radioSetup(uuid, transmit: false)}',
    if (_cat.connectedSession(transmitter) case final FullDuplexSession radio when radio.fullDuplex.value != null)
      'Full duplex: ${radio.fullDuplex.value! ? 'on' : 'off'}',
  ];

  /// Why it cannot start as set; null when it can.
  String? get _problem {
    if (!radioAudioAvailable(widget.settings)) return 'Turn on EXP AUDIO, and hear a radio in the App.';
    final transmitter = _transmitter;
    if (transmitter == null || !_transmitters.contains(transmitter)) return 'Pick a connected FlexRadio to key.';
    if (cannotTransmitOn(_cat.connectedSession(transmitter)) case final why?) return why;
    if (_heard.where((uuid) => uuid != transmitter && !_skipped.contains(uuid)).isEmpty) return 'Pick a radio to listen on: one heard in the App.';
    if (_stimulus == LoopStimulus.cw && _cat.connectedSession(transmitter) is! CwKeyerSession) return 'CW needs a radio the App can key CW on.';
    if ((_stimulus == LoopStimulus.voice || _stimulus == LoopStimulus.tone) && !_cat.talksThroughHalo(transmitter) && _cat.talkCard(transmitter) == null) {
      return 'Voice and Tone need ${_name(transmitter)} to talk through the App.';
    }
    return null;
  }

  /// Tunes each radio listened on to [transmitter]'s frequency and mode, so
  /// it hears what goes out. Left there after: the operator may want to
  /// listen on.
  void _matchReceivers(String transmitter, Set<String> skipped, {String? inMode}) {
    final VfoReading(:freqKHz, mode: transmitting) = _cat.stateFor(transmitter).vfo;
    final mode = inMode ?? transmitting;
    for (final uuid in _heard) {
      if (uuid == transmitter || skipped.contains(uuid)) continue;
      if (_cat.connectedSession(uuid) case final TransceiverSession receiver) {
        if (mode != null) receiver.setMode(mode);
        if (freqKHz != null) receiver.setFrequency(freqKHz);
      }
    }
  }

  /// Why [uuid] may not be keyed now: the radio says it cannot, or the
  /// other radio of the pair is on the air, whose turn the operator's own
  /// keying would wait out.
  String? _mayKey(String uuid) {
    if (cannotTransmitOn(_cat.connectedSession(uuid)) case final why?) return why;
    for (final (letter, other) in [('A', _cat.localRadio1), ('B', _cat.radio2)]) {
      if (other != null && other != uuid && _cat.isTransmitting(letter)) return '${_name(other)} is on the air';
    }
    return null;
  }

  Future<void> _start() async {
    final uuid = _transmitter!;
    final audio = _cat.radioAudio!;
    final session = _cat.connectedSession(uuid)! as TransmitTimingSession;
    final skipped = {..._skipped};
    final mode = _stimulus == LoopStimulus.cw ? 'CW' : _mode;
    // The transmitter goes back to its own mode after; the receivers stay
    // with what they were matched to.
    final restore = _cat.stateFor(uuid).vfo.mode;
    final radio = _cat.connectedSession(uuid);
    if (mode != null && radio is TransceiverSession) radio.setMode(mode);
    _matchReceivers(uuid, skipped, inMode: mode);
    final run = LoopLatency(
      now: AudioEngine.nowMicros,
      armProbes: (frames) => audio.engine.armProbe(learnFrames: frames),
      disarmProbes: audio.engine.disarmProbe,
      points: () => [
        for (final p in audio.loopEndpoints)
          if (switch (p.role) {
            LoopRole.receive => p.radio != uuid && !skipped.contains(p.radio),
            // Every radio talked to keeps its sink: only this one's is sent.
            LoopRole.transmit => p.radio == null || p.radio == uuid,
            _ => true,
          })
            (
              role: p.role,
              label: p.radio == null ? 'radio' : _name(p.radio!),
              probe: p.endpoint.probe,
              toHeadphonesMs: p.role == LoopRole.receive ? audio.toHeadphonesMs(p.endpoint) : null,
            ),
      ],
      transmitter: session,
      key: (on) {
        // With two keyers a press can wait on the other radio's turn: off
        // takes that back too, or it keys this radio after the run.
        if (_cat.pttHeldOn(uuid) != on || (!on && _cat.pttWaitingOn(uuid))) _cat.togglePtt(uuid);
      },
      mayKey: () => _mayKey(uuid),
      tone: EngineTone(audio),
      cw: switch (radio) {
        final CwKeyerSession keyer => (on) => on ? keyer.sendCw('T') : keyer.stopCw(),
        _ => null,
      },
      prompt: (text) {
        if (mounted) setState(() => _status = text);
      },
      onRun: (runs) {
        if (!mounted) return;
        setState(() {
          if (runs.length == 1) {
            _setup = _readSetup(uuid, {
              for (final r in _heard)
                if (r != uuid && !skipped.contains(r)) r,
            });
          }
          _runs = runs;
        });
      },
    );
    setState(() {
      _running = run;
      _runs = const [];
      _report = null;
      _setup = const [];
      _status = 'Starting';
    });
    try {
      final report = await run.run(_stimulus, count: _count);
      final result = LoopLatencyReport(report.stimulus, report.runs, stopped: report.stopped, setup: _setup);
      DevLog.instance.log('devlatency', {'stimulus': _stimulus.name, 'setup': _setup, 'runs': report.runs, 'stopped': report.stopped});
      if (mounted) setState(() => _report = result);
    } finally {
      if (mode != null && restore != null && restore != mode && radio is TransceiverSession) radio.setMode(restore);
      if (mounted) {
        setState(() {
          _running = null;
          _status = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final running = _running != null;
    final theme = Theme.of(context);
    final report = _report ?? (_runs.isEmpty ? null : LoopLatencyReport(_stimulus, _runs, setup: _setup));
    // A radio's receive stream opens after it connects, which [_cat] does
    // not say: the lists are read again each second.
    return ListenableBuilder(
      listenable: Listenable.merge([_cat, WallClock.seconds]),
      builder: (context, _) {
        final problem = running ? null : _problem;
        final receivers = _receivers;
        final side = haloDialogSideInset(context);
        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(side, Space.md, side, Space.xl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Keys the transmitter and times how long it takes to come back over the air.', style: theme.textTheme.bodySmall),
                    const SizedBox(height: Space.lg),
                    Row(
                      children: [
                        SegmentedButton<LoopStimulus>(
                          segments: const [
                            ButtonSegment(value: LoopStimulus.tune, label: Text('Tune')),
                            ButtonSegment(value: LoopStimulus.voice, label: Text('Voice')),
                            ButtonSegment(value: LoopStimulus.tone, label: Text('Tone')),
                            ButtonSegment(value: LoopStimulus.cw, label: Text('CW')),
                          ],
                          selected: {_stimulus},
                          onSelectionChanged: running ? null : (picked) => setState(() => _stimulus = picked.single),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.sm),
                    Text(switch (_stimulus) {
                      LoopStimulus.tune => 'The radio’s tune carrier: the network and the radio.',
                      LoopStimulus.voice => 'Say “ta” into your microphone when asked: the whole path a word takes.',
                      LoopStimulus.tone => 'A 1 kHz tone in place of your microphone: from the App on, the same every run.',
                      LoopStimulus.cw => 'A dah through the radio’s keyer, in CW: the keyer and the radio. Needs break-in on.',
                    }, style: theme.textTheme.bodySmall),
                    Row(
                      children: [
                        Text('Mode', style: theme.textTheme.bodyMedium),
                        const SizedBox(width: Space.xl),
                        DropdownButton<String?>(
                          value: _stimulus == LoopStimulus.cw ? 'CW' : _mode,
                          items: [
                            if (_stimulus == LoopStimulus.cw)
                              const DropdownMenuItem(value: 'CW', child: Text('CW'))
                            else
                              for (final MapEntry(key: mode, value: label) in _modes.entries) DropdownMenuItem(value: mode, child: Text(label)),
                          ],
                          onChanged: running || _stimulus == LoopStimulus.cw ? null : (mode) => setState(() => _mode = mode),
                        ),
                        const Spacer(),
                        DropdownButton<int>(
                          value: _count,
                          items: [for (final n in _counts) DropdownMenuItem(value: n, child: Text(n == 1 ? '1 run' : '$n runs'))],
                          onChanged: running ? null : (n) => setState(() => _count = n ?? _count),
                        ),
                      ],
                    ),
                    const SizedBox(height: Space.lg),
                    Text('Transmit on', style: theme.textTheme.titleSmall),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButton<String>(
                            value: _transmitters.contains(_transmitter) ? _transmitter : null,
                            hint: const Text('No FlexRadio connected'),
                            isExpanded: true,
                            items: [for (final uuid in _transmitters) DropdownMenuItem(value: uuid, child: Text(_name(uuid)))],
                            onChanged: running ? null : (uuid) => setState(() => _transmitter = uuid),
                          ),
                        ),
                        if (_transmitter case final uuid? when _transmitters.contains(uuid))
                          if (_antennaPicker(uuid, transmit: true, running: running) case final picker?) ...[const SizedBox(width: Space.xl), picker],
                      ],
                    ),
                    if (_transmitter case final uuid? when _transmitters.contains(uuid))
                      if (_cat.connectedSession(uuid) case final FullDuplexSession radio when radio.fullDuplex.value != null)
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          title: Text(context.t.settings.station.fullDuplex),
                          subtitle: Text(radio.fullDuplex.value! ? context.t.settings.station.fullDuplexOn : context.t.settings.station.fullDuplexOff),
                          value: radio.fullDuplex.value!,
                          onChanged: running
                              ? null
                              : (on) => radio.setFullDuplex(
                                  on,
                                  refused: () {
                                    if (mounted) setState(() => _status = context.t.settings.station.fullDuplexRefused);
                                  },
                                ),
                        ),
                    const SizedBox(height: Space.lg),
                    Text('Listen on', style: theme.textTheme.titleSmall),
                    Text('Start tunes these to the transmitter’s frequency and mode.', style: theme.textTheme.bodySmall),
                    if (receivers.isEmpty) Text('No connected radio has its receive audio set to the App.', style: theme.textTheme.bodySmall),
                    for (final (uuid, unheard) in receivers)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(_name(uuid)),
                        subtitle: unheard == null ? null : Text(unheard),
                        // Hearing a radio takes a logging set; setting it as Radio 2
                        // takes over from whatever Radio 2 was.
                        secondary: !running && _so2rOn && !_inASet(uuid)
                            ? TextButton(onPressed: () => unawaited(_cat.setRadio2(uuid)), child: const Text('Make Radio 2'))
                            : _antennaPicker(uuid, transmit: false, running: running),
                        value: unheard == null && !_skipped.contains(uuid),
                        onChanged: running || unheard != null ? null : (on) => setState(() => on == true ? _skipped.remove(uuid) : _skipped.add(uuid)),
                      ),
                    if (problem != null) ...[
                      const SizedBox(height: Space.md),
                      Text(problem, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error)),
                    ],
                    if (_status case final status?) ...[
                      const SizedBox(height: Space.lg),
                      Text(status, style: status.contains('say') ? theme.textTheme.headlineSmall : theme.textTheme.bodyMedium),
                    ],
                    if (report != null && report.legs.isNotEmpty) ...[const SizedBox(height: Space.lg), _LoopReportTable(report: report)],
                    if (_report?.stopped case final why?) ...[const SizedBox(height: Space.sm), Text('Stopped: $why', style: theme.textTheme.bodySmall)],
                  ],
                ),
              ),
            ),
            haloDialogFooterBand(
              context,
              secondary: _report == null
                  ? null
                  : TextButton(
                      onPressed: () => unawaited(Clipboard.setData(ClipboardData(text: _report!.plainReport))),
                      child: const Text('Copy details'),
                    ),
              cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close')),
              actions: [
                if (running)
                  FilledButton(onPressed: _running!.stop, child: const Text('Stop'))
                else
                  FilledButton(onPressed: problem == null ? () => unawaited(_start()) : null, child: const Text('Start')),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Each leg's median, least and most over the runs so far, in ms.
class _LoopReportTable extends StatelessWidget {
  const _LoopReportTable({required this.report});

  final LoopLatencyReport report;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    final bold = style?.copyWith(fontWeight: FontWeight.bold);
    Widget cell(String text, {TextStyle? style, bool end = true}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xxs, horizontal: Space.xs),
      child: Text(text, style: style, textAlign: end ? TextAlign.end : TextAlign.start),
    );
    String ms(double v) => v.toStringAsFixed(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${report.runs.length} ${report.runs.length == 1 ? 'run' : 'runs'}, ms', style: style),
        Table(
          columnWidths: const {0: FlexColumnWidth()},
          defaultColumnWidth: const IntrinsicColumnWidth(),
          children: [
            TableRow(
              children: [
                cell('', end: false),
                cell('median', style: bold),
                cell('min', style: bold),
                cell('max', style: bold),
                cell('runs', style: bold),
              ],
            ),
            for (final leg in report.legs)
              switch (report.summary(leg)) {
                final s? when report.isTotal(leg) => TableRow(
                  children: [
                    cell(leg, style: bold, end: false),
                    cell(ms(s.median), style: bold),
                    cell(ms(s.min), style: bold),
                    cell(ms(s.max), style: bold),
                    cell('${s.count}', style: bold),
                  ],
                ),
                final s? => TableRow(
                  children: [
                    cell(leg, style: style, end: false),
                    cell(ms(s.median), style: style),
                    cell(ms(s.min), style: style),
                    cell(ms(s.max), style: style),
                    cell('${s.count}', style: style),
                  ],
                ),
                null => TableRow(
                  children: [
                    cell(leg, style: style, end: false),
                    cell('—', style: style),
                    cell('—', style: style),
                    cell('—', style: style),
                    cell('0', style: style),
                  ],
                ),
              },
          ],
        ),
      ],
    );
  }
}
