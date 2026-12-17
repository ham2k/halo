// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane (docs/design/modems.md § The app): the logging radio's
// CW, RTTY, FT8 or FT4 modem, the kind its mode and dial call for unless the
// operator picks one; a line for each station it reads, or for each message.
// The stations it hears calling CQ go on the board as the pane's own spots.

import 'package:halo_audio/halo_audio.dart' show ModemStreamState;
import 'package:halo_core/halo_core.dart' show fmtFreqToTheHz;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/cat/cat_service.dart';
import '../../services/modem/decoder_spots.dart';
import '../../services/modem/ftx_qso.dart' show ftxPartsOf;
import '../../services/modem/modem_service.dart';
import '../../services/spots_service.dart';
import 'decoder_transmit.dart';

/// Stored in saved layouts, so it stays as it is whatever the pane reads: a
/// new id leaves every saved placement of the pane missing.
const String decoderPanelId = 'cwDecoder';

/// The modes' own names, the same in every language.
const _kindLabels = {DecoderKind.cw: 'CW', DecoderKind.rtty: 'RTTY', DecoderKind.ft8: 'FT8', DecoderKind.ft4: 'FT4'};

class DecoderPanel extends StatefulWidget {
  const DecoderPanel({super.key, required this.modems, this.spots, this.station});

  final ModemService modems;

  /// Where the stations it hears calling CQ go ([DecoderSpots]); nowhere
  /// without it.
  final SpotsService? spots;

  /// The operation FT8 and FT4 transmit for; none reads only.
  final FtxStation? station;

  @override
  State<DecoderPanel> createState() => _DecoderPanelState();
}

class _DecoderPanelState extends State<DecoderPanel> {
  CatService get _cat => widget.modems.cat;
  ModemWatch? _watch;
  DecoderSpots? _spotting;
  final _pitch = TextEditingController();

  /// The kind the operator picked; null reads what the radio's mode calls for.
  DecoderKind? _chosen;

  final _transmit = GlobalKey<FtxControlsState>();

  @override
  void initState() {
    super.initState();
    _cat.addListener(_follow);
    _follow();
  }

  @override
  void dispose() {
    _cat.removeListener(_follow);
    _unwatch();
    _pitch.dispose();
    super.dispose();
  }

  /// The watch follows the logging radio, and its mode and dial, as they
  /// change. A mode or dial not known — the radio connecting, or not yet
  /// polled — keeps the kind being read: the station clears both on every
  /// reconnect, and drivers report the mode before the frequency, so a swap
  /// would drop the copy, the operator's tone, and an FT8 watch's spots.
  void _follow() {
    final radio = _cat.localRadio1;
    if (radio == null && _watch == null) return;
    final vfo = radio == null ? null : _cat.stateFor(radio).vfo;
    final mode = vfo?.mode;
    final dialKHz = vfo?.freqKHz;
    final kind = _chosen ?? (mode != null && dialKHz != null ? decoderKindFor(mode, dialKHz: dialKHz) : (_watch?.kind ?? decoderKindFor(mode)));
    if (radio == _watch?.radio && kind == _watch?.kind) return;
    _unwatch();
    _watch = radio == null ? null : (widget.modems.watch(radio, kind)..addListener(_changed));
    if (_watch case final watch?) {
      _pitch.text = watch.pitchHz.round().toString();
      if (widget.spots case final spots?) _spotting = DecoderSpots(spots, watch);
    }
    if (mounted) setState(() {});
  }

  void _unwatch() {
    _spotting?.dispose();
    _spotting = null;
    _watch?.removeListener(_changed);
    _watch?.release();
    _watch = null;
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
              // mode's: null is "Auto".
              SegmentedButton<DecoderKind?>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: null, label: Text(t.byMode)),
                  for (final kind in DecoderKind.values) ButtonSegment(value: kind, label: Text(_kindLabels[kind]!)),
                ],
                selected: {_chosen},
                onSelectionChanged: (selection) => _choose(selection.first),
              ),
              if (!watch.kind.framed)
                SegmentedButton<bool>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: true, label: Text(t.allStations)),
                    ButtonSegment(value: false, label: Text(rtty ? t.atMark : t.atPitch)),
                  ],
                  selected: {watch.searching},
                  onSelectionChanged: (selection) => selection.first ? watch.search() : watch.listenAt(_pitchValue(watch)),
                ),
              if (!watch.kind.framed && !watch.searching)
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
          if (widget.station case final station? when watch.kind.framed) ...[
            const SizedBox(height: Space.md),
            FtxControls(key: _transmit, watch: watch, station: station, dialKHz: () => _cat.stateFor(watch.radio).vfo.freqKHz),
          ],
          const SizedBox(height: Space.md),
          Expanded(
            child: switch (watch.problem) {
              ModemProblem.noAudio => note(t.noAudio),
              ModemProblem.dataOff => note(t.dataOff),
              // The IQ problems are a skimmer's, never this pane's watch.
              ModemProblem.failed || ModemProblem.noIq || ModemProblem.outOfRange => note(t.failed),
              null when watch.kind.framed && watch.decodes.isEmpty => note(t.listening(mode: _kindLabels[watch.kind]!)),
              null when watch.kind.framed => ModemDecodeList(
                decodes: watch.decodes,
                me: widget.station?.call(),
                onPick: widget.station == null ? null : (view) => _transmit.currentState?.call(view),
              ),
              null when watch.streams.isEmpty => note(t.listening(mode: _kindLabels[watch.kind]!)),
              null => ListView(children: [for (final stream in watch.streams) _StreamLine(stream: stream)]),
            },
          ),
        ],
      ),
    );
  }

  /// The tone typed, within [pitchRangeOf]; the last one kept when what is
  /// typed is none.
  double _pitchValue(ModemWatch watch) {
    final typed = double.tryParse(_pitch.text.trim());
    final (:low, :high) = pitchRangeOf(watch.kind);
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

/// FT8 and FT4 decodes, a line each, as WSJT-X lists its band activity: the
/// newest at the bottom, a rule between slots, and stations calling CQ
/// marked out. The list stays at its bottom as decodes come in; scrolled up
/// to read, it holds the lines being read where they are.
class ModemDecodeList extends StatefulWidget {
  const ModemDecodeList({super.key, required this.decodes, this.me, this.onPick});

  /// Oldest first.
  final List<ModemDecodeView> decodes;

  /// Our call: the lines sent to it stand out.
  final String? me;

  /// A line tapped: its station called.
  final void Function(ModemDecodeView view)? onPick;

  @override
  State<ModemDecodeList> createState() => _ModemDecodeListState();
}

class _ModemDecodeListState extends State<ModemDecodeList> {
  final _scroll = ScrollController();

  @override
  void didUpdateWidget(ModemDecodeList old) {
    super.didUpdateWidget(old);
    // Reversed, the list's offset counts from its newest line: each new one
    // would push the lines above up by its height. The watch drops its
    // oldest as it adds, so what is new is what follows the last newest.
    if (!_scroll.hasClients || _scroll.position.pixels <= 0 || old.decodes.isEmpty) return;
    final newest = old.decodes.last;
    final at = widget.decodes.lastIndexWhere((view) => identical(view, newest));
    final added = at < 0 ? widget.decodes.length : widget.decodes.length - 1 - at;
    if (added > 0) _scroll.jumpTo(_scroll.position.pixels + added * _lineHeight);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.decoder;
    final theme = Theme.of(context);
    const mono = TextStyle(fontFamily: 'RobotoMono', fontSize: 14, height: _lineHeight / 14);
    final header = mono.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6));
    final cqStyle = mono.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold);
    final toUsStyle = mono.copyWith(color: theme.colorScheme.error, fontWeight: FontWeight.bold);
    final me = widget.me;
    final rule = BorderSide(color: theme.colorScheme.outlineVariant);
    final decodes = widget.decodes;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _DecodeRow(time: t.utc, snr: t.decibels, dt: t.deltaTime, hz: t.audioHz, message: t.message, style: header),
        Expanded(
          child: ListView.builder(
            controller: _scroll,
            reverse: true,
            // Every line the same height, a slot's rule drawn inside it:
            // what holds the list still counts lines, not their heights.
            itemExtent: _lineHeight,
            itemCount: decodes.length,
            itemBuilder: (context, index) {
              final at = decodes.length - 1 - index;
              final view = decodes[at];
              final decode = view.decode;
              final newSlot = at > 0 && decodes[at - 1].decode.slotMillis != decode.slotMillis;
              final toUs = me != null && me.isNotEmpty && ftxPartsOf(decode.message)?.to == me;
              final row = DecoratedBox(
                decoration: BoxDecoration(border: newSlot ? Border(top: rule) : null),
                child: _DecodeRow(
                  time: _utc(decode.slotMillis),
                  snr: decode.snrDb == null ? '' : decode.snrDb!.round().toString(),
                  dt: decode.deltaTime.toStringAsFixed(1),
                  hz: decode.audioHz.round().toString(),
                  message: decode.message,
                  style: toUs ? toUsStyle : (view.cq != null ? cqStyle : mono),
                ),
              );
              final pick = widget.onPick;
              return pick == null ? row : InkWell(onTap: () => pick(view), child: row);
            },
          ),
        ),
      ],
    );
  }

  static String _utc(int millis) {
    final at = DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(at.hour)}${two(at.minute)}${two(at.second)}';
  }
}

class _DecodeRow extends StatelessWidget {
  const _DecodeRow({required this.time, required this.snr, required this.dt, required this.hz, required this.message, required this.style});

  final String time;
  final String snr;
  final String dt;
  final String hz;
  final String message;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    Widget cell(String text, double width) => SizedBox(
      width: width,
      child: Text(text, style: style, textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.clip),
    );
    return Row(
      children: [
        cell(time, 60),
        cell(snr, 36),
        cell(dt, 40),
        cell(hz, 48),
        const SizedBox(width: Space.md),
        Expanded(
          child: Text(message, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
