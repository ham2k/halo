// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems on the station's radios (docs/design/modems.md § The app). One
// modem per radio and kind, shared by everything that watches it, open
// while anything does and while the radio's receive audio reaches the
// engine; found again each time that audio comes back.

import 'dart:async';

import 'package:halo_audio/halo_audio.dart';
import 'package:flutter/foundation.dart';

import '../audio/radio_audio.dart';
import '../cat/cat_service.dart';
import '../error_reporting_service.dart';
import '../settings_service.dart';

/// Whether modems exist in this build: the experiment on, and an audio
/// engine on this device to tap.
bool modemsAvailable(SettingsService settings) => settings.experimentEnabled('modem') /* stored key, see experiments.yaml */ && HaloAudio.isSupported;

/// Why a [ModemWatch] reads nothing.
enum ModemProblem {
  /// The radio's receive audio does not reach this device: its set's Listen
  /// to Audio is not On This Computer, or it is not connected.
  noAudio,

  /// The modem would not open on that audio.
  failed,
}

/// One stream as a watch shows it: where it is, its figures, and what it
/// has read, latest last.
class ModemStreamView {
  ModemStreamView(this.id);

  final int id;
  ModemStreamState state = ModemStreamState.acquiring;
  double audioHz = 0;
  double widthHz = 0;
  double? snrDb;
  double? wpm;

  /// The radio frequency the stream sits on, while the radio's mode says
  /// how audio maps to it ([rfHzFor]).
  double? rfHz;
  String text = '';
}

/// The radio frequency [audioHz] of audio sits at, with the radio's dial at
/// [dialKHz] in [mode]: above the dial on an upper sideband, below it on a
/// lower one. Null in every other mode: in CW the dial is the carrier the
/// radio's CW pitch is heard at, which the app does not know.
double? rfHzFor(double? dialKHz, String? mode, double audioHz) {
  if (dialKHz == null || dialKHz <= 0) return null;
  final dialHz = dialKHz * 1000;
  return switch (mode) {
    'USB' || 'DATA-USB' => dialHz + audioHz,
    'LSB' || 'DATA-LSB' => dialHz - audioHz,
    _ => null,
  };
}

/// The most of a stream's text a watch keeps.
const kModemTextKept = 600;

/// How many streams a CW search opens at most.
const kCwSearchStreams = 4;

class ModemService {
  ModemService({required this.cat, AudioEndpoint? Function(String radio)? receiveAudio}) : _receiveAudio = receiveAudio ?? ((radio) => _heardFrom(cat, radio));

  final CatService cat;

  /// The endpoint [radio]'s receive audio reaches the engine through, or
  /// null while it reaches none.
  final AudioEndpoint? Function(String radio) _receiveAudio;

  static AudioEndpoint? _heardFrom(CatService cat, String radio) {
    final audio = cat.radioAudio;
    if (audio == null) return null;
    for (final e in audio.loopEndpoints) {
      if (e.role == LoopRole.receive && e.radio == radio && !e.endpoint.isClosed) return e.endpoint;
    }
    return null;
  }

  final _watches = <String, ModemWatch>{};

  /// A lease on the CW modem on [radio] (a station node's uuid). Release it
  /// when done; the modem closes with the last.
  ModemWatch watchCw(String radio) {
    final watch = _watches.putIfAbsent(radio, () => ModemWatch._(this, radio, 'cw'));
    watch._leases++;
    return watch;
  }

  void _drop(ModemWatch watch) {
    if (_watches[watch.radio] == watch) _watches.remove(watch.radio);
  }
}

/// What a modem on one radio reads, kept for whoever shows it. Shared by
/// every [ModemService.watchCw] on that radio.
class ModemWatch extends ChangeNotifier {
  ModemWatch._(this._service, this.radio, this.kind) {
    _service.cat.addListener(_onCat);
    _onCat();
  }

  final ModemService _service;
  final String radio;
  final String kind;
  int _leases = 0;
  Modem? _modem;
  StreamSubscription<ModemEvent>? _events;
  AudioEndpoint? _source;

  /// The audio a modem would not open on, tried again only once the radio's
  /// audio changes: the station reports changes many times a second.
  AudioEndpoint? _failedOn;

  ModemProblem? _problem;
  ModemProblem? get problem => _problem;

  @visibleForTesting
  Modem? get modem => _modem;

  final _streams = <int, ModemStreamView>{};

  /// The streams, lowest pitch first; lost ones are gone.
  List<ModemStreamView> get streams => _streams.values.toList()..sort((a, b) => a.audioHz.compareTo(b.audioHz));

  bool _searching = true;
  double _pitchHz = 600;
  int? _tracked;

  /// Whether the modem finds its own streams, or reads one at [pitchHz].
  bool get searching => _searching;
  double get pitchHz => _pitchHz;

  /// Reads every tone that stands clear, each on a stream of its own.
  void search() {
    _searching = true;
    _apply();
    notifyListeners();
  }

  /// Reads one stream at [hz].
  void listenAt(double hz) {
    _searching = false;
    _pitchHz = hz;
    _apply();
    notifyListeners();
  }

  /// Ends this lease; the last closes the modem.
  void release() {
    if (--_leases > 0) return;
    _service._drop(this);
    _service.cat.removeListener(_onCat);
    _close();
    dispose();
  }

  void _onCat() {
    final source = _service._receiveAudio(radio);
    if (source != null && identical(source, _source) && _modem != null && !_modem!.isClosed) {
      _restamp();
      return;
    }
    if (source != null && identical(source, _failedOn)) return;
    final hadStreams = _streams.isNotEmpty;
    _close();
    if (source == null) {
      _setProblem(ModemProblem.noAudio);
      return;
    }
    try {
      final modem = source.engine.openModem(source, kind);
      _modem = modem;
      _source = source;
      _events = modem.events.listen(_onEvent, onDone: _onModemDone);
      _setProblem(null);
      if (hadStreams) notifyListeners();
      _apply();
    } on HaloAudioException catch (e, stack) {
      // The pane says so: the watch exists only while a pane shows it.
      ErrorReportingService.report(e, stack, context: 'modem:open', told: true);
      _failedOn = source;
      _setProblem(ModemProblem.failed);
    }
  }

  /// The modem's own settings, as the watch holds them: a search, or one
  /// stream at the pitch.
  void _apply() {
    final modem = _modem;
    if (modem == null || modem.isClosed) return;
    if (_tracked case final id?) modem.untrack(id);
    _tracked = null;
    modem.set('search', _searching ? kCwSearchStreams.toDouble() : 0);
    if (!_searching) _tracked = modem.track(_pitchHz);
  }

  void _onEvent(ModemEvent event) {
    switch (event) {
      case ModemStreamEvent():
        if (event.state == ModemStreamState.lost) {
          _streams.remove(event.id);
        } else {
          final view = _streams.putIfAbsent(event.id, () => ModemStreamView(event.id))
            ..state = event.state
            ..audioHz = event.audioHz
            ..widthHz = event.widthHz;
          if (event.snrDb != null) view.snrDb = event.snrDb;
          if (event.wpm != null) view.wpm = event.wpm;
          view.rfHz = _rfHz(event.audioHz);
        }
      case ModemTextEvent():
        final view = _streams[event.streamId];
        if (view == null) return;
        final text = view.text + event.text;
        view.text = text.length > kModemTextKept ? text.substring(text.length - kModemTextKept) : text;
        if (event.wpm != null) view.wpm = event.wpm;
      case ModemStoppedEvent():
        // Its source closed. The radio's audio may already come in through
        // another, as when the operator picks another sound card to hear it
        // on, and nothing the station reports would say so.
        final stopped = _source;
        _close();
        final again = _service._receiveAudio(radio);
        if (again != null && !identical(again, stopped)) {
          _onCat();
        } else {
          _setProblem(ModemProblem.noAudio);
        }
      case ModemLostEvent():
        // Its events backed up past what it holds: the copy has a hole, a
        // defect of the app's draining, not of the signal.
        debugPrint('[modem] $kind on $radio lost ${event.count} events');
    }
    notifyListeners();
  }

  void _onModemDone() {
    if (_modem != null) {
      _close();
      _setProblem(ModemProblem.noAudio);
      notifyListeners();
    }
  }

  double? _rfHz(double audioHz) {
    final vfo = _service.cat.stateFor(radio).vfo;
    return rfHzFor(vfo.freqKHz, vfo.mode, audioHz);
  }

  /// A retune moves every stream's frequency with it.
  void _restamp() {
    var changed = false;
    for (final view in _streams.values) {
      final rf = _rfHz(view.audioHz);
      if (rf != view.rfHz) {
        view.rfHz = rf;
        changed = true;
      }
    }
    if (changed) notifyListeners();
  }

  void _setProblem(ModemProblem? problem) {
    if (_problem == problem) return;
    _problem = problem;
    notifyListeners();
  }

  /// Closes the modem, and with it its streams: another modem numbers its
  /// own from 1 again, and would write into these.
  void _close() {
    _streams.clear();
    unawaited(_events?.cancel());
    _events = null;
    _modem?.close();
    _modem = null;
    _source = null;
    _tracked = null;
  }
}
