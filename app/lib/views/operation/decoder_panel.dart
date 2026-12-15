// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Decoder pane (docs/design/modems.md § The app): the logging radio's
// CW or RTTY modem, the kind its mode calls for unless the operator picks
// one, a line for each station it reads.

import 'package:halo_audio/halo_audio.dart' show ModemStreamState;
import 'package:halo_core/halo_core.dart' show fmtFreqToTheHz;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/cat/cat_service.dart';
import '../../services/modem/modem_service.dart';

/// Stored in saved layouts, so it stays as it is whatever the pane reads: a
/// new id leaves every saved placement of the pane missing.
const String decoderPanelId = 'cwDecoder';

/// The modes' own names, the same in every language.
const _kindLabels = {DecoderKind.cw: 'CW', DecoderKind.rtty: 'RTTY'};

class DecoderPanel extends StatefulWidget {
  const DecoderPanel({super.key, required this.modems});

  final ModemService modems;

  @override
  State<DecoderPanel> createState() => _DecoderPanelState();
}

class _DecoderPanelState extends State<DecoderPanel> {
  CatService get _cat => widget.modems.cat;
  ModemWatch? _watch;
  final _pitch = TextEditingController();

  /// The kind the operator picked; null reads what the radio's mode calls for.
  DecoderKind? _chosen;

  @override
  void initState() {
    super.initState();
    _cat.addListener(_follow);
    _follow();
  }

  @override
  void dispose() {
    _cat.removeListener(_follow);
    _watch?.removeListener(_changed);
    _watch?.release();
    _pitch.dispose();
    super.dispose();
  }

  /// The watch follows the logging radio, and its mode, as they change. A
  /// mode not known — the radio connecting, or not yet polled — keeps the
  /// kind being read: the station clears it on every reconnect, and a swap
  /// would drop the copy and the operator's tone.
  void _follow() {
    final radio = _cat.localRadio1;
    if (radio == null && _watch == null) return;
    final mode = radio == null ? null : _cat.stateFor(radio).vfo.mode;
    final kind = _chosen ?? (mode == null ? (_watch?.kind ?? DecoderKind.cw) : decoderKindFor(mode));
    if (radio == _watch?.radio && kind == _watch?.kind) return;
    _watch?.removeListener(_changed);
    _watch?.release();
    _watch = radio == null ? null : (widget.modems.watch(radio, kind)..addListener(_changed));
    if (_watch case final watch?) _pitch.text = watch.pitchHz.round().toString();
    if (mounted) setState(() {});
  }

  void _choose(DecoderKind? kind) {
    setState(() => _chosen = kind);
    _follow();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.decoder;
    final theme = Theme.of(context);
    final watch = _watch;
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6));
    Widget note(String text) => Padding(
      padding: const EdgeInsets.all(Space.lg),
      child: Text(text, style: muted),
    );
    if (watch == null) return note(t.noRadio);
    final rtty = watch.kind == DecoderKind.rtty;
    return Padding(
      padding: EdgeInsets.all(Space.md).add(PaneSafeArea.paddingOf(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: Space.md,
            runSpacing: Space.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // A set of one, so the operator's pick reads apart from the
              // mode's: null is "By Mode".
              SegmentedButton<DecoderKind?>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: null, label: Text(t.byMode)),
                  for (final kind in DecoderKind.values) ButtonSegment(value: kind, label: Text(_kindLabels[kind]!)),
                ],
                selected: {_chosen},
                onSelectionChanged: (selection) => _choose(selection.first),
              ),
              SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: true, label: Text(t.allStations)),
                  ButtonSegment(value: false, label: Text(rtty ? t.atMark : t.atPitch)),
                ],
                selected: {watch.searching},
                onSelectionChanged: (selection) => selection.first ? watch.search() : watch.listenAt(_pitchValue(watch)),
              ),
              if (!watch.searching)
                SizedBox(
                  width: 110,
                  child: TextField(
                    controller: _pitch,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: rtty ? t.markHz : t.pitchHz, isDense: true),
                    onSubmitted: (_) => watch.listenAt(_pitchValue(watch)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.md),
          Expanded(
            child: switch (watch.problem) {
              ModemProblem.noAudio => note(t.noAudio),
              ModemProblem.failed => note(t.failed),
              null when watch.streams.isEmpty => note(t.listening(mode: _kindLabels[watch.kind]!)),
              null => ListView(children: [for (final stream in watch.streams) _StreamLine(stream: stream)]),
            },
          ),
        ],
      ),
    );
  }

  /// The tone typed, within the 200 to 3000 Hz a receiver passes, and in
  /// RTTY with the space, 170 Hz either side, inside it too; the last one
  /// kept when what is typed is none.
  double _pitchValue(ModemWatch watch) {
    final typed = double.tryParse(_pitch.text.trim());
    final (low, high) = watch.kind == DecoderKind.rtty ? (370.0, 2830.0) : (200.0, 3000.0);
    if (typed == null || typed < low || typed > high) {
      _pitch.text = watch.pitchHz.round().toString();
      return watch.pitchHz;
    }
    return typed;
  }
}

const double _lineHeight = 19;

class _StreamLine extends StatelessWidget {
  const _StreamLine({required this.stream});

  final ModemStreamView stream;

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.decoder;
    final theme = Theme.of(context);
    final locked = stream.state == ModemStreamState.locked;
    final figures = [
      if (stream.rfHz case final rf?) fmtFreqToTheHz(rf / 1000) else t.pitch(hz: stream.audioHz.round()),
      if (locked && stream.wpm != null) t.speed(wpm: stream.wpm!.round()),
      if (locked && stream.snrDb != null) t.snr(db: stream.snrDb!.round()),
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            figures,
            style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: locked ? 0.8 : 0.5)),
          ),
          // The latest three lines: the copy grows at the bottom and the
          // oldest of it scrolls off the top.
          SizedBox(
            height: 3 * _lineHeight,
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.bottomLeft,
                maxHeight: double.infinity,
                child: Text(
                  stream.text,
                  style: const TextStyle(fontFamily: 'RobotoMono', fontSize: 14, height: _lineHeight / 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
