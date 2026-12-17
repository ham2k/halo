// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane's FT8 and FT4 transmit (docs/design/modems.md § 9): call
// CQ or a station heard, the QSO run slot by slot, its progress in the
// logging fields, and the QSO logged on 73 when the operator asks.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show bandForFrequency, nowMillis;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/modem/ftx_qso.dart';
import '../../services/modem/ftx_transmit.dart';
import '../../services/modem/modem_service.dart';
import '../voice_messages_dialog.dart' show computerVoiceProblemText;

/// The operation the pane transmits for: who we are, and its logging fields.
class FtxStation {
  const FtxStation({required this.call, required this.grid, required this.fillsFor, required this.fill, required this.log});

  /// The call we send; empty while the operation has none.
  final String Function() call;

  /// Our grid, as the operation has it.
  final String? Function() grid;

  /// Whether the logging fields in front are [radio]'s: under SO2R, only
  /// while the operator is in its set.
  final bool Function(String radio) fillsFor;

  /// Puts [qso] in the logging fields: in place of what is there when
  /// [fresh], a new contact, or laid over it. Whether it took: never over a
  /// logged contact open for editing.
  final bool Function(Map<String, dynamic> qso, {required bool fresh}) fill;

  /// Logs [qso]: the logging fields while they hold it, else on its own.
  /// Whether a contact was written.
  final Future<bool> Function(Map<String, dynamic> qso) log;
}

/// [qso] as the logging fields and the log take it.
Map<String, dynamic> ftxQsoData(FtxQso qso, DecoderKind kind) => {
  'their': {'call': ?qso.their, 'grid': ?qso.theirGrid, 'sent': ?qso.theirReport},
  'our': {'sent': ?qso.ourReport},
  'mode': kind == DecoderKind.ft4 ? 'FT4' : 'FT8',
};

/// Whether the contact in the logging fields, [entry], is still [qso] as
/// the pane filled it: the same station and reports, and its grid, a finer
/// one a lookup found inside it, or none — the fields write a grid only
/// once it is typed in. Unset reads as empty.
bool sameFtxContact(Map<String, dynamic> entry, Map<String, dynamic> qso) {
  String at(Map<String, dynamic> data, String side, String key) => '${(data[side] as Map?)?[key] ?? ''}'.trim().toUpperCase();
  final same = [('their', 'call'), ('their', 'sent'), ('our', 'sent')].every((f) => at(entry, f.$1, f.$2) == at(qso, f.$1, f.$2));
  final grid = at(entry, 'their', 'grid');
  return same && (grid.isEmpty || grid.startsWith(at(qso, 'their', 'grid')));
}

/// The first four characters of [grid], as FT8 and FT4 send one.
String? _fourOf(String? grid) => grid == null || grid.length < 4 ? null : grid.substring(0, 4).toUpperCase();

/// Starts a QSO with the sender of [view], or with whoever it calls us
/// from: a CQ answered, a caller worked as our CQ would have.
FtxQso? ftxQsoFor(ModemDecodeView view, {required String me, required String? grid, required DecoderKind kind}) {
  final decode = view.decode;
  final theirParity = (decode.slotMillis ~/ kind.slot.inMilliseconds) % 2;
  if (view.cq case final cq?) {
    return FtxQso.answer(me: me, grid: _fourOf(grid), their: cq.call, theirParity: theirParity, snrDb: decode.snrDb, theirGrid: cq.grid);
  }
  final parts = ftxPartsOf(decode.message);
  if (parts == null || parts.from == me) return null;
  if (parts.to == me) {
    final qso = FtxQso.cq(me: me, grid: _fourOf(grid), parity: 1 - theirParity);
    qso.heard([(message: decode.message, snrDb: decode.snrDb)]);
    return qso.their == null ? null : qso;
  }
  return FtxQso.answer(me: me, grid: _fourOf(grid), their: parts.from, theirParity: theirParity, snrDb: decode.snrDb);
}

class FtxControls extends StatefulWidget {
  const FtxControls({super.key, required this.watch, required this.station, required this.dialKHz});

  final ModemWatch watch;
  final FtxStation station;

  /// Where the radio is, for the QSO logged.
  final double? Function() dialKHz;

  @override
  State<FtxControls> createState() => FtxControlsState();
}

/// The pane's hold on a radio's QSO, kept with its transmitter rather than
/// the widget: a layout change mounts the pane anew mid-QSO, and the new
/// one must log on 73 as the switch the operator set says, once.
class _PaneQso {
  bool logOn73 = false;

  /// The QSO in the fields as a new contact, and the one logged on 73 with
  /// whether it was: null while the log is under way.
  FtxQso? filled, logged;
  bool? loggedOk;
}

final _paneOf = Expando<_PaneQso>();

class FtxControlsState extends State<FtxControls> {
  final _hz = TextEditingController();
  int _cqParity = 0;

  FtxTransmitter get _tx => widget.watch.transmitter!;
  _PaneQso get _pane => _paneOf[_tx] ??= _PaneQso();

  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(FtxControls oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(oldWidget.watch, widget.watch)) return;
    _detach(oldWidget.watch.transmitter);
    _attach();
  }

  @override
  void dispose() {
    _detach(widget.watch.transmitter);
    _hz.dispose();
    super.dispose();
  }

  void _attach() {
    _tx
      ..addListener(_changed)
      ..onProgress = _progress;
    _hz.text = _tx.audioHz.round().toString();
  }

  /// Lets go of [tx]. A pane mounted in this one's place takes its QSO over
  /// in the same frame; one gone for good ends it, as nothing else would
  /// show it or stop it while an extension keeps the modem open.
  void _detach(FtxTransmitter? tx) {
    if (tx == null) return;
    tx.removeListener(_changed);
    if (tx.onProgress != _progress) return;
    tx.onProgress = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (tx.onProgress == null) tx.stopQso();
    });
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  /// Calls the station [view] was heard from.
  void call(ModemDecodeView view) {
    final me = widget.station.call();
    if (me.isEmpty) return;
    final qso = ftxQsoFor(view, me: me, grid: widget.station.grid(), kind: widget.watch.kind);
    if (qso != null) _start(qso);
  }

  void _cq() {
    final me = widget.station.call();
    if (me.isEmpty) return;
    _start(FtxQso.cq(me: me, grid: _fourOf(widget.station.grid()), parity: _cqParity));
  }

  void _start(FtxQso qso) {
    _readHz();
    _tx.start(qso);
    _progress(qso);
  }

  /// The QSO moved on: what it knows goes in the fields, and on 73, with
  /// the operator's leave, into the log.
  void _progress(FtxQso qso) {
    final pane = _pane;
    // Logged, it left the fields: its 73 must not put it back in them.
    if (qso.their == null || identical(pane.logged, qso)) return;
    // Where the radio is goes with every fill: a mode in the fields moves
    // the radio to the fields' frequency, and a fresh contact without one
    // would take the radio off the band.
    final kHz = widget.dialKHz();
    final data = {
      ...ftxQsoData(qso, widget.watch.kind),
      if (kHz != null) ...{'freq': kHz, 'band': ?bandForFrequency(kHz)},
    };
    // Another radio's fields (SO2R's other set) are another contact.
    if (widget.station.fillsFor(widget.watch.radio)) {
      final fresh = !identical(pane.filled, qso);
      // Laid over the fields only once it is in them as a new contact: a
      // patch would merge into whatever the operator types after an edit
      // kept the first fill out.
      if (fresh ? widget.station.fill(data, fresh: true) : true) pane.filled = qso;
      if (!fresh) widget.station.fill(data, fresh: false);
    }
    if (pane.logOn73 && qso.complete) {
      pane
        ..logged = qso
        ..loggedOk = null;
      unawaited(
        widget.station.log({...data, 'startAtMillis': nowMillis()}).then((ok) {
          if (!identical(pane.logged, qso)) return;
          pane.loggedOk = ok;
          if (mounted) setState(() {});
        }),
      );
    }
  }

  void _readHz() {
    final typed = double.tryParse(_hz.text.trim());
    if (typed != null && typed >= 200 && typed <= 3000) {
      _tx.audioHz = typed;
    } else {
      _hz.text = _tx.audioHz.round().toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.decoder;
    final theme = Theme.of(context);
    final tx = _tx;
    final qso = tx.qso;
    final noCall = widget.station.call().isEmpty;
    final status = _status(context, tx, qso, noCall: noCall);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: Space.md,
          runSpacing: Space.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton(onPressed: noCall ? null : _cq, child: Text(t.callCq)),
            OutlinedButton(onPressed: tx.busy ? tx.stop : null, child: Text(t.stopSending)),
            SegmentedButton<int>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: 0, label: Text(t.slotFirst)),
                ButtonSegment(value: 1, label: Text(t.slotSecond)),
              ],
              selected: {qso != null && !qso.over ? qso.parity : _cqParity},
              onSelectionChanged: qso != null && !qso.over ? null : (selection) => setState(() => _cqParity = selection.first),
            ),
            SizedBox(
              width: 90,
              child: TextField(
                controller: _hz,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: t.txHz, isDense: true),
                onSubmitted: (_) => _readHz(),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Switch(value: _pane.logOn73, onChanged: (on) => setState(() => _pane.logOn73 = on)),
                const SizedBox(width: Space.sm),
                Text(t.logOn73),
              ],
            ),
          ],
        ),
        if (status != null)
          Padding(
            padding: const EdgeInsets.only(top: Space.sm),
            child: Text(
              status.text,
              style: theme.textTheme.bodyMedium?.copyWith(color: status.problem ? theme.colorScheme.error : (tx.sending ? theme.colorScheme.primary : null)),
            ),
          ),
      ],
    );
  }

  ({String text, bool problem})? _status(BuildContext context, FtxTransmitter tx, FtxQso? qso, {required bool noCall}) {
    final t = context.t.operation.decoder;
    if (noCall) return (text: t.noCall, problem: true);
    final problem = tx.problem;
    if (problem != null && problem != FtxTransmitProblem.stopped) {
      final text = switch (problem) {
        FtxTransmitProblem.noComputerAudio => t.noComputerAudio,
        FtxTransmitProblem.dataOff => t.dataOff,
        FtxTransmitProblem.refused => tx.keyerProblem == null ? t.refused : computerVoiceProblemText(context, tx.keyerProblem!),
        FtxTransmitProblem.unsendable => t.unsendable,
        FtxTransmitProblem.busy => t.busy,
        FtxTransmitProblem.failed => t.failed,
        FtxTransmitProblem.stopped => '',
      };
      return (text: text, problem: true);
    }
    if (qso == null) return (text: t.clickToCall, problem: false);
    final their = qso.their;
    if (qso.over) {
      if (qso.complete && their != null) {
        final pane = _pane;
        if (!identical(pane.logged, qso) || pane.loggedOk == null) return (text: t.qsoComplete(call: their), problem: false);
        return pane.loggedOk! ? (text: t.qsoLogged(call: their), problem: false) : (text: t.qsoNotLogged(call: their), problem: true);
      }
      if (qso.gaveUp) return (text: their == null ? t.noAnswerCq : t.noAnswer(call: their), problem: false);
      return (text: t.stopped, problem: false);
    }
    final message = qso.message ?? '';
    if (tx.sending) return (text: t.sending(message: message), problem: false);
    return (text: t.next(message: message, n: qso.tries + 1, max: kFtxTriesMax), problem: false);
  }
}
