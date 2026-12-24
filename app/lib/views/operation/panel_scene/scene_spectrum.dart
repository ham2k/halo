// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A scene's `spectrum` control: the radio's panadapter and waterfall, drawn
// by the host from sweeps that never cross the extension bridge
// (docs/design/panel-scenes.md § Spectrum).

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart' show Ticker;
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_svg/flutter_svg.dart' show PictureInfo, SvgStringLoader, vg;
import 'package:halo_core/halo_core.dart' show BandInfo, bands, frequencyMark, nowMillis, realNowMillis;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../../../services/cat/spectrum.dart';
import 'scene_gestures.dart';
import 'scene_model.dart';

part 'scene_spectrum_archery.dart';
part 'scene_spectrum_follow.dart';
part 'scene_spectrum_gestures.dart';
part 'scene_spectrum_layers.dart';
part 'scene_spectrum_levels.dart';
part 'scene_spectrum_marks.dart';
part 'scene_spectrum_text.dart';
part 'scene_spectrum_trace.dart';
part 'scene_spectrum_waterfall.dart';
part 'scene_spectrum_window.dart';

/// Where a scene's spectrum controls get their sweeps, and its `radio.` values
/// their readings. Null on the scene view for a panel that may not read the
/// radio, which then shows the control as unavailable rather than drawing
/// nothing, and the values as no reading.
abstract class SceneSpectrumSource {
  /// The node a control's `radio` names; null names the designated radio.
  /// Null when there is no such radio.
  String? resolve(String? radio);

  /// Subscribing is what starts the radio's scope, so only a pane on screen
  /// subscribes. [owner] is the display, as it names itself to [showWidth]:
  /// its sweeps are those of the scope run for its width.
  Stream<SpectrumFrame> frames(String uuid, Object owner);

  /// Why there is nothing to draw, in words for the operator, or null.
  String? problem(String uuid);

  /// Why [owner], drawing [uuid]'s sweeps narrower than the widest display,
  /// crops a coarser sweep rather than drawing one of its own, in words for
  /// the operator; null when it has its own or needs none. [changes] fires
  /// when it may have changed.
  String? cropped(String uuid, Object owner);

  /// Where the radio is tuned, for the marker.
  double? vfoHz(String uuid);

  /// Fires when [problem], [vfoHz] or what [resolve] answers may have changed.
  Listenable get changes;

  /// The words for a control with no radio, or one waiting for a first sweep.
  String get noRadio;
  String get waiting;

  /// [uuid]'s live numeric readings, by the `radio.` value's name less the
  /// prefix: its meters (without any it has not fresh), its dial and its
  /// transmit state — see [sceneRadioValues] for which are kept while it is
  /// not connected.
  Map<String, num> readings(String uuid);

  /// [uuid]'s live readings that are words, named as [readings]' are; see
  /// [sceneRadioStrings].
  Map<String, String> readingStrings(String uuid);

  /// Fires when [readings] or [readingStrings] may have changed — at meter
  /// rate, so only what draws them listens.
  Listenable get readingChanges;

  /// An antenna switch's or rotator's readings, by the name a scene's source
  /// gives them after its own: a rotator's `sceneRotatorValues`, a switch's
  /// `connected` and each port's `<port>.auto` as numbers, and its
  /// `<port>.antenna` and `<port>.antennaName` as words. Empty for an id that
  /// names no device of [kind] (`rotator` or `antennaSwitch`): a source given
  /// a switch's id for a rotator reads as missing, not as half a rotator.
  ({Map<String, num> numbers, Map<String, String> words}) equipment(String id, String kind);

  /// Fires when [equipment] may have changed, a turning rotator's heading
  /// included.
  Listenable get equipmentChanges;

  /// Every radio's dial — frequency, mode, passband, RIT and XIT, transmitting, PTT,
  /// connection and its set's operating style, never a meter — as a list
  /// equal to an earlier answer exactly when none of them moved: what a
  /// panel's `radio` trigger fires on. Read on [readingChanges].
  List<Object?> dialState();

  /// Whether this panel can move [uuid]'s sweep independently of the dial.
  bool canRecenter(String uuid);

  /// Moves the scope of [uuid]'s that [owner] draws to centre on [centerHz],
  /// for a control that `follow`s the VFO. False where the radio's window is
  /// not the app's to move, or the panel may not command the radio.
  bool recenter(String uuid, Object owner, int centerHz);

  /// The SDR a control's `scope` names, to draw instead of its radio's own
  /// scope; null when it names none this station can draw.
  String? resolveScope(String scope, String? radio);

  /// Why a control naming [radio], as [resolve] takes it, cannot draw SDR
  /// [scope] now, in the operator's words: no such SDR here, or the SDR
  /// following another radio's dial. Null when it can.
  String? scopeWhyNot(String scope, String? radio);

  /// [owner] draws SDR [scope] for [radio], as [resolve] takes it: the SDR
  /// follows that radio's dial. [leaveScope] once it no longer does.
  void followScope(String scope, Object owner, String? radio);
  void leaveScope(String scope, Object owner);

  /// [owner] shows [widthHz] of [uuid]'s sweeps — its `span`, or the
  /// operator's zoom; 0 where it names neither and draws the whole sweep —
  /// or null once it shows none: where the span is the app's to choose, the
  /// scope is run wide enough for the widest. A [secondary] control's width
  /// sizes the scope as any does, and moves no other secondary one.
  /// [pixels] is how many logical pixels wide it draws that width, for a
  /// scope that can make its sweep as fine as the display shows.
  void showWidth(String uuid, Object owner, int? widthHz, {bool secondary = false, int? pixels});

  /// Whether a display other than [owner] that may move [uuid]'s scope shows
  /// its sweeps: one a secondary control leaves the scope to. [changes]
  /// notifies when it may have changed.
  bool ledElsewhere(String uuid, Object owner);

  /// Whether a spectrum's gestures are the host's where its scene names
  /// none: for a bundle declaring extension API 17 or later. Before it a
  /// click only sent the control's event, on which the extension tuned — the
  /// host tuning as well would tune twice.
  bool get nativeGestures;

  /// The widest window, in Hz, [uuid]'s scope can be made to show here:
  /// past the sweep it sends now where the app sizes the scope, or the panel
  /// may command it. Null: no wider than the sweep.
  int? maxWidthHz(String uuid);

  /// The narrowest sweep, in Hz, [uuid]'s scope can be made to send here:
  /// where the app sizes the scope, or the panel may command its span. Null:
  /// no narrower than the sweep it sends now.
  int? minWidthHz(String uuid);

  /// Whether [tune] can reach the radio [uuid]'s sweeps are of: the panel
  /// may command it, and the radio is there to be told.
  bool canTune(String uuid);

  /// Tunes the radio [uuid]'s sweeps are of to [hz]; [dial] for the wheel,
  /// which Smart VFO Snap settles as it does a turned knob. False when the
  /// panel may not command the radio: the click is then the control's event.
  /// [refused] runs if the radio answers no — transmitting, gone, or the
  /// request too long queued — so the dial drawn where the operator put it
  /// goes back at once rather than claiming a frequency the radio never took.
  bool tune(String uuid, double hz, {bool dial = false, void Function()? refused});

  /// Sets a scope whose widths are the radio's own to the narrowest that
  /// shows a window [widthHz] wide and every other display drawing it: wider
  /// for a zoom past the sweep, narrower where a zoom in ends. The window's
  /// middle is [centerHz], [offCenterHz] from the sweep's: a scope whose
  /// edges the app places goes there, and one that stays centred where it is
  /// covers that much more either side to reach it. False where the app
  /// sizes the scope itself, or the panel may not command the radio.
  bool fitSpan(String uuid, int widthHz, {int? centerHz, int offCenterHz = 0});
}

/// A source whose shared sweep can change width without moving its centre.
abstract interface class SceneSpectrumHardwareSpan {
  /// The widest sweep [uuid] can provide, in Hz, or null where unavailable.
  int? hardwareMaxWidthHz(String uuid);

  /// Fits the shared sweep to [owner]'s window, whose centre is [offCenterHz]
  /// from the sweep's midpoint. [allowNarrowing] is set when a zoom in ends.
  bool fitHardwareSpan(String uuid, Object owner, int widthHz, {required int offCenterHz, bool allowNarrowing = false});
}

/// How far, in pixels, from where the panadapter meets the waterfall the
/// axis shows the cursor that resizes them.
const _splitReach = 5.0;

/// How long a display goes without a sweep before it says it is waiting,
/// rather than holding the last picture as though it were live.
const _staleAfter = Duration(seconds: 3);

/// Rows of waterfall history kept.
const _waterfallRows = 240;

const _defaultAverage = 40.0;

/// The gap between the panadapter and the waterfall a `scale` leaves when it
/// names none, in logical pixels.
const _defaultGap = 20.0;
const _defaultFps = 15.0;

/// The axis a spectrum gets when its scene names no `scale`: labels in the
/// default gap, ticks from the panadapter's base.
final _defaultScale = SceneSpectrumScale(const {'ticks': true});

class SceneSpectrumView extends StatefulWidget {
  final SceneControl control;
  final SceneSpectrumSource? source;

  /// The radio to show, as [SceneSpectrumSource.resolve] takes it: the control's own `radio`, or
  /// the node its scene's radio source of that name gives (`PanelScene.radioNodeFor`).
  final String? radio;

  /// An SDR to draw the radio through instead of its own scope ([SceneSpectrumSpec.scope]).
  final String? scope;

  /// Off while the pane or the app is hidden: the radio's scope stops with
  /// the last display that is actually seen.
  final bool awake;

  /// The scene's values, for the spec's numbers that name one.
  final Map<String, double> values;
  final void Function(double hz, double db)? onHover;

  /// One of the spec's `widthHz`, `stepHz` or `vfoHz`, named by its scene
  /// value, whenever what it reads changes.
  final void Function(String name, double hz)? onReadout;

  /// A click, or a turn of the wheel, as the control's event: at the
  /// frequency to tune to, already rounded to the step.
  final void Function(double hz)? onTune;

  /// A zoom (the width in Hz) or a pan (the middle in Hz) the scene asked to
  /// hear rather than have the host make: `change` while it moves, `commit`
  /// when it ends.
  final void Function(String gesture, String phase, double value)? onGesture;

  /// Shown but inert: hover reads, nothing else does.
  final bool disabled;

  /// The axis a scrolling scene scrolls this control along; a trackpad swipe
  /// that way is the scroll's, not a pan or a tune. Null where it does not.
  final Axis? scrollAxis;

  /// A click on an annotation with an event or a menu: the [action] (the
  /// event, or the menu's item picked), the frequency it marks, and where
  /// the click landed (`at` in docs/extensions/scenes.md).
  final void Function(SceneSpectrumAnnotation annotation, String action, double hz, Map<String, Object> at)? onAnnotation;

  /// A click on a layer with an event or a menu, at the frequency clicked.
  final void Function(SceneSpectrumLayer layer, String action, double? hz, Map<String, Object> at)? onLayer;

  const SceneSpectrumView({
    super.key,
    required this.control,
    required this.source,
    required this.radio,
    this.scope,
    required this.awake,
    this.values = const {},
    this.onHover,
    this.onReadout,
    this.onTune,
    this.onGesture,
    this.onAnnotation,
    this.onLayer,
    this.disabled = false,
    this.scrollAxis,
  });

  @override
  State<SceneSpectrumView> createState() => _SceneSpectrumViewState();
}

class _SceneSpectrumViewState extends State<SceneSpectrumView> with TickerProviderStateMixin {
  StreamSubscription<SpectrumFrame>? _subscription;
  String? _uuid;
  ({SceneSpectrumSource? source, String? uuid})? _historyIdentity;
  int _subscriptionEpoch = 0;
  int _rowEpoch = 0;

  /// The width last told to a source, which source and node it was told for,
  /// whether as a secondary control, and how many pixels wide it draws: see
  /// [SceneSpectrumSource.showWidth].
  (SceneSpectrumSource, String, int, bool, int)? _shown;

  /// The SDR [_followScope] asked to follow this control's radio, drawn or not.
  (SceneSpectrumSource, String)? _scopeFollowed;

  /// The last sweep in full, its levels averaged.
  SpectrumFrame? _sweep;

  /// [_sweep] is the scene's `window` standing in for one, with no levels:
  /// see [_standIn].
  bool _sweepless = false;

  /// The window shown — the scene's `span`, or the operator's zoom and pan —
  /// which the trace, labels, marks and clicks all work on. Its range only:
  /// its levels are empty, and the trace draws [_sweep]'s bins where their
  /// frequencies fall in it.
  SpectrumFrame? _frame;

  /// The operator's window: its width and its middle, in Hz. Null: the
  /// scene's `span`, and the sweep's middle.
  double? _viewWidth, _viewCenter;

  /// An explicit pan or zoom can wait for a wider sweep while the view draws
  /// only what has arrived. Follow takes over once the dial moves. A width a
  /// pan holds only for that wait ([_panHeldWidth]) goes with it.
  bool _coverGestureWindow = false, _panHeldWidth = false;

  /// The displayed width at the start of a hardware span zoom.
  double? _zoomStartedAtWidth;

  /// The `span` the operator zoomed over: a scene that changes it takes its
  /// width back.
  double? _zoomedOverSpan;

  /// The panadapter's share as the operator dragged it, over the scene's
  /// `split` then: a scene that changes its split takes it back.
  double? _split, _splitOver;

  /// The height the panadapter and waterfall share, as last laid out.
  double _shared = 0;

  void _resplit(double share) => setState(() {
    _split = share;
    _splitOver = _spec.split;
  });

  /// Where the dial was when the operator last panned: `follow` leaves the
  /// window there until the dial moves.
  double? _pannedAtVfo;

  /// Whether the radio moved its scope when last asked; null until asked.
  bool? _recenters;
  int _lastFitMillis = 0;

  /// The sweep's width before this control's zoom first narrowed the radio's
  /// scope: what a reset widens it back to.
  double? _sweepBeforeNarrowing;

  /// The box last laid out, and the spectrum's own frame for it: what the
  /// gestures map the pointer through. [_axis], in that frame, is the strip
  /// a drag zooms on; null with no axis drawn.
  Size _screen = Size.zero, _laidOut = Size.zero;
  Rect? _axis;

  /// The pointer is over something dragged sideways: the axis, or the tuned frequency's line.
  bool _overHandle = false;

  /// Where on the axis, in the spectrum's frame, the panadapter meets the
  /// waterfall: the edge a drag across the axis moves, near which the pointer
  /// says so. Null with only one of them shown.
  double? _splitAt;

  /// The pointer is on the axis near [_splitAt].
  bool _overSplit = false;

  /// The gesture under way, as [scene_spectrum_gestures.dart] reads it.
  /// Held here, not in the recognizers' handlers, which every build replaces.
  _Grip? _grip, _pinch, _trackpad;

  /// A browser's pinch under way: where it took hold, and how far its steps have scaled since.
  _Grip? _signalPinch;
  double _signalScale = 1;

  /// A drag of the tuned frequency's line.
  _Dial? _dial;

  /// The panadapter's floor offset and range and the waterfall's speed and
  /// floor offset, as the operator dragged them on the level strip.
  _Held? _floorHeld, _rangeHeld, _speedHeld, _waterfallFloorHeld;
  _LevelGrip? _levelGrip;

  /// Sweeps a second as they arrive, averaged, and the same held still until
  /// it moves by more than a sixth: the waterfall's time scale where no speed
  /// is set.
  double? _sweepRate, _steadySweepRate;

  /// Where the panadapter and the waterfall lie on the screen, as last laid
  /// out, for the level strip beside them.
  Rect? _panBand, _fallBand;

  /// A click on the axis waiting to see whether a second makes it a reset,
  /// and an edge click's glide waiting for the clicks to rest.
  Timer? _axisClick, _edgeGlide;

  /// The window's middle gliding from and to, after a click near an edge
  /// or a move to follow the dial.
  (double, double)? _glideSpan;

  /// Where a glide moved the radio's scope, the window held there until the
  /// sweeps arrive from it, then the sweeps' again.
  double? _releaseAt;
  late final AnimationController _glide;
  Curve _glideCurve = Curves.easeOutCubic;

  /// Where the operator put the dial — a click, the wheel, a drag of the
  /// line — shown ahead of the source's dial: while the line is dragged, and
  /// until the source gives it there — the app's VFO, once the tune is through
  /// the paced queue — or [_heldMillis] is [_dialHold] old.
  double? _heldVfo;

  /// When the panel last tuned, which a click reads to tell adjusting from jumping.
  int _heldMillis = 0;

  /// The tuned frequency as drawn.
  double? get _vfo {
    final uuid = _uuid, reported = uuid == null ? null : widget.source?.vfoHz(uuid);
    final held = _heldVfo;
    if (held != null && (_dial != null || (reported != held && realNowMillis() - _heldMillis < _dialHold))) return held;
    return reported;
  }

  /// The station's other VFOs and the dial's tag, read at paint as [_vfo] is.
  ({SceneVfoMark? own, List<SceneVfoMark> others}) get _vfosBeside {
    final beside = switch ((_uuid, widget.source)) {
      (final uuid?, final SceneSpectrumOtherVfos source) => source.vfosBeside(uuid),
      _ => (own: null, others: const <SceneVfoMark>[]),
    };
    if (_heldBeside.isEmpty) return beside;
    // A mark being dragged is drawn where the pointer has it, ahead of the radio's report.
    return (own: beside.own, others: [for (final m in beside.others) (key: m.key, hz: _heldBeside[m.key] ?? m.hz, tag: m.tag, series: m.series, tx: m.tx)]);
  }

  /// Where a dragged mark beside the dial ([_vfosBeside]) was put, by key, until the radio reports it.
  final Map<String, double> _heldBeside = {};

  /// Where the labels of the marks beside the dial were drawn, on the screen.
  final List<({Rect rect, String key, double hz})> _besideHits = [];

  /// A drag across the axis: the panadapter's share, and where the pointer
  /// was across the frequency, when it took hold.
  (double, double)? _splitGrip;

  /// What a trackpad's gesture became once it moved far enough to tell: a
  /// pinch zooming, a swipe scrolling one way, or nothing. Null until then.
  ({bool zoom, SceneSpectrumScroll? does, bool sideways})? _trackpadMode;
  double _pinchFrom = 0;
  final _touches = <int, double>{};
  (String, double)? _heard;

  /// The native gestures since the last settled, for [_report].
  final _toReport = <String>{};
  Timer? _settleTimer, _tuneTimer;

  /// A mark beside the dial being dragged ([_besideAt]), how far from its line it was taken, and
  /// the newest place it was dragged to that the radio has not been sent yet.
  ({String key, double offset})? _besideGrab;
  ({String key, double hz})? _besidePending;
  Timer? _besideTimer, _besideRelease;
  double? _tunePending, _wheelHz;
  double _wheelTravel = 0;
  int _wheelMillis = 0;

  /// One check a second while subscribed, against the last sweep's arrival
  /// — not a timer per sweep, which would be thirty made and cancelled a
  /// second.
  Timer? _staleTimer;

  /// The crop captions this display has shown ([_cropCaption]), the one up
  /// now, and when it goes.
  final _cropsShown = <String>{};
  String? _cropShowing;
  Timer? _cropTimer;

  void _cropShown() {
    if (mounted) setState(() => _cropShowing = null);
  }

  int _lastFrameMillis = 0;
  final _texts = SpectrumTextCache();
  final _vfoLabelBox = _VfoLabelBox();
  bool _stale = true;

  /// Bumped to repaint without rebuilding the tree — each part on its own
  /// schedule: the trace at [SceneSpectrumSpec.fps], the waterfall per row.
  final _panRepaint = ValueNotifier<int>(0);
  final _waterfallRepaint = ValueNotifier<int>(0);
  final _rows = <_Row>[];

  /// The loudest reading of each bin since the last row, so a waterfall
  /// slower than the sweeps still marks a signal that came and went between —
  /// over [_peakFrame]'s frequencies only: a bin of another range is another
  /// frequency, and its peak would be drawn where it never was.
  Float32List? _rowPeak;
  SpectrumFrame? _peakFrame;
  int _lastRowMillis = 0;
  int _lastPaintMillis = 0;
  int _lastRecenterMillis = 0;

  /// Where [_keepSweepOnDial] last asked the scope's middle to go, and when:
  /// what it measures the dial against until a sweep from there arrives.
  double? _sweepAskedHz;
  int _sweepAskedMillis = 0;

  /// The dial's last move, not yet weighed by [_placeSweepForDial]: whether
  /// it jumped rather than spun.
  bool? _dialMove;

  /// The dial follow last saw, when it last moved, and whether that move
  /// was a step of a spin rather than a jump.
  double? _followedVfo;
  int _vfoMovedMillis = 0;
  bool _spinning = false;

  /// Chases a spinning dial, a frame at a time; [_chasedAt] is the last
  /// frame's time, and [_chaseFree] whether the window was the radio's
  /// sweep when the chase began.
  late final Ticker _chaser = createTicker(_onChase);
  Duration? _chasedAt;
  bool _chaseFree = false;

  /// How many digits past the kHz the dial's label shows: as many as the
  /// dial has, or more while it moves, so a turn through 14.0745 to 14.075
  /// reads 14.0750 rather than jumping a digit shorter and back on each
  /// step; once it stands [_labelSettleMs], as many as it has. Its duration
  /// is for all three digits: a move of one takes a third of it.
  late final AnimationController _labelDigits = AnimationController(
    vsync: this,
    upperBound: 3,
    duration: const Duration(milliseconds: 3 * _labelDigitMs),
  )..addListener(() => _panRepaint.value++);
  Timer? _labelSettle;
  double? _labelledVfo;
  double _labelTarget = 0;

  /// Pans the window under a line dragged near its edge; [_dialPannedAt] is the last frame's time.
  late final Ticker _dialPanner = createTicker(_onDialPan);
  Duration? _dialPannedAt;

  /// How fast that pan last moved the dial, in Hz a millisecond: the step it lands on when it stops.
  double _dialPanSpeed = 0;

  /// The line drawn as a bow's string, and its swing and flight a frame at a time.
  _Bow? _bow;
  late final Ticker _archer = createTicker(_onBow);

  late List<int> _palette = _paletteFor(_spec);

  /// Where the annotations were last drawn, topmost last — what a click and
  /// the pointer's cursor test against.
  final _annotationHits = <_AnnotationHit>[];
  bool _overClickable = false;

  /// The collapsed annotation the pointer is on, drawn whole until it leaves.
  String? _revealed;

  _AnnotationHit? _annotationAt(Offset at) {
    for (final hit in _annotationHits.reversed) {
      if (hit.rect.contains(at)) return hit;
    }
    return null;
  }

  /// Where the clickable layers were last drawn, topmost last: those over
  /// the picture, and those behind it, which a click reaches after them.
  final _layerHits = <_LayerHit>[], _behindLayerHits = <_LayerHit>[];

  SceneSpectrumLayer? _layerAt(Offset at) {
    if (widget.onLayer == null) return null;
    for (final hit in [..._layerHits.reversed, ..._behindLayerHits.reversed]) {
      if (hit.contains(at)) return hit.layer;
    }
    return null;
  }

  /// The layers' artwork by its source, drawn once loaded.
  final _pictures = <String, PictureInfo>{};
  final _loading = <String>{};

  void _loadArt(String svg) {
    if (!_loading.add(svg)) return;
    vg.loadPicture(SvgStringLoader(svg), null).then(
      (art) {
        if (!mounted || !_spec.layers.any((l) => l.svg == svg)) return art.picture.dispose();
        _pictures[svg] = art;
        _panRepaint.value++;
      },
      // Left undrawn: the scene's artwork passed the same checks every scene's does, so this is a
      // picture that will not render, which a retry would not change.
      onError: (Object e) => debugPrint('[panel scene] spectrum layer artwork failed: $e'),
    );
  }

  SceneSpectrumSpec get _spec => widget.control.spectrum!;

  double? _number(SceneNumber? n) => n?.resolve(widget.values);

  @override
  void initState() {
    super.initState();
    _glide = AnimationController(vsync: this, duration: const Duration(milliseconds: 300))..addListener(_onGlide);
    widget.source?.changes.addListener(_onSourceChanged);
    _follow();
  }

  @override
  void didUpdateWidget(SceneSpectrumView old) {
    super.didUpdateWidget(old);
    if (old.source != widget.source) {
      old.source?.changes.removeListener(_onSourceChanged);
      widget.source?.changes.addListener(_onSourceChanged);
    }
    final was = old.control.spectrum!;
    // A scene that moves the window's middle takes it back from the operator's pan.
    if (was.centerHz != _spec.centerHz) {
      _viewCenter = null;
      if (_coverGestureWindow && _panHeldWidth) _viewWidth = null;
      _coverGestureWindow = false;
    }
    // A dial held for one radio is not another's.
    if (old.source != widget.source || old.radio != widget.radio) _heldVfo = null;
    if (was.palette != _spec.palette || !listEquals(was.waterfallColors, _spec.waterfallColors)) _palette = _paletteFor(_spec);
    _recolorRows();
    // Artwork a scene no longer draws is let go: a scene that changes its layers' svg as it updates
    // would otherwise keep every picture it ever drew.
    final drawn = {for (final layer in _spec.layers) ?layer.svg};
    _loading.removeWhere((svg) => !drawn.contains(svg));
    _pictures.removeWhere((svg, art) {
      if (drawn.contains(svg)) return false;
      art.picture.dispose();
      return true;
    });
    _follow();
  }

  void _onSourceChanged() {
    // A scope that would not move may now: a radio reconnected, its capabilities reported.
    if (_recenters == false && !_sweepless) _recenters = null;
    _follow();
    if (!mounted) return;
    if (_uuid case final uuid? when widget.source?.problem(uuid) != null) _forgetCrops();
    _noteCrop();
    _labelDial();
    _keepInView(realNowMillis());
    _tellReadouts();
    setState(() {});
  }

  /// Subscribes to the radio this control names, while it is seen.
  void _follow() {
    // Asked first: whether the SDR follows this control's radio is what [_subscribe] draws by.
    _followScope();
    _subscribe();
    _showWidth();
    _standIn();
  }

  void _subscribe() {
    final resolved = _resolved;
    final identity = (source: widget.source, uuid: resolved);
    final changed = identity != _historyIdentity;
    if (changed) {
      if (_historyIdentity case (:final source, :final uuid)) _restoreNarrowedSweep(source, uuid);
      _historyIdentity = identity;
      _clearHistory();
    }
    final uuid = widget.awake ? resolved : null;
    if (!changed && uuid == _uuid && (_subscription != null) == (uuid != null)) return;
    final epoch = ++_subscriptionEpoch;
    _subscription?.cancel();
    _subscription = null;
    _staleTimer?.cancel();
    _staleTimer = null;
    // Hidden, or on another radio: the scope may stop and start again meanwhile, unseen.
    if (uuid != _uuid) _forgetCrops();
    _uuid = uuid;
    if (uuid == null) return;
    _subscription = widget.source!.frames(uuid, this).listen((frame) {
      if (epoch == _subscriptionEpoch) _onFrame(frame);
    });
    _staleTimer?.cancel();
    _staleTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && !_stale && realNowMillis() - _lastFrameMillis > _staleAfter.inMilliseconds) {
        setState(() {
          _stale = true;
          _standIn();
          _noteCrop();
        });
      }
    });
  }

  /// Redraws the window shown now, between sweeps: a gesture moves it at the pointer's pace.
  void _reframe() {
    if (_sweep case final sweep?) _frame = _window(sweep);
    _recolorRows();
    _tellReadouts();
    _panRepaint.value++;
    _waterfallRepaint.value++;
  }

  /// What [SceneSpectrumView.onReadout] was last told, by scene value.
  final _told = <String, double>{};

  void _tellReadouts() {
    final tell = widget.onReadout;
    if (tell == null) return;
    void say(String? name, double? hz) {
      if (name == null || hz == null || _told[name] == hz) return;
      _told[name] = hz;
      tell(name, hz);
    }

    final frame = _frame;
    if (frame != null && frame.highHz > frame.lowHz) say(_spec.widthHz, (frame.highHz - frame.lowHz).toDouble());
    say(_spec.stepHz, _fineStep());
    say(_spec.vfoHz, _vfo);
  }

  void _onFrame(SpectrumFrame sweep) {
    if (!mounted) return;
    final wasStale = _stale;
    if (_sweepless) {
      // The window was the stand-in's, and its scope one the app could not move.
      _sweepless = false;
      _sweep = null;
      _viewWidth = _viewCenter = _pannedAtVfo = _recenters = null;
      _coverGestureWindow = false;
      _zoomStartedAtWidth = null;
    }
    _sweep = _averaged(sweep);
    if (_releaseAt case final at?
        when _glideSpan == null && !_chaser.isActive && ((sweep.lowHz + sweep.highHz) / 2 - at).abs() <= (sweep.highHz - sweep.lowHz) / 100) {
      _releaseAt = null;
      _viewCenter = null;
    }
    // The trace, follow and labels work on the window shown; the waterfall keeps whole sweeps,
    // each row drawn where its frequencies sit in the window, so a zoom or a pan keeps the history.
    _frame = _window(_sweep!);
    _tellReadouts();
    _stale = false;
    final cropMoved = _noteCrop();
    // The real clock: a frame rate is about the screen in front of the
    // operator, and must not travel with the app clock.
    final now = realNowMillis();
    if (_lastFrameMillis > 0 && now > _lastFrameMillis) {
      final rate = 1000 / (now - _lastFrameMillis), was = _sweepRate;
      final average = _sweepRate = was == null ? rate : was * .8 + rate * .2;
      final steady = _steadySweepRate;
      if (steady == null || (average - steady).abs() > steady / 6) _steadySweepRate = average;
    }
    _lastFrameMillis = now;
    _labelDial();
    _keepInView(now);
    if (_spec.waterfall) _feedWaterfall(sweep, now);
    if (wasStale || cropMoved) {
      setState(() {});
    } else if (now - _lastPaintMillis >= 1000 / (_number(_spec.fps) ?? _defaultFps).clamp(1, 60)) {
      _lastPaintMillis = now;
      _panRepaint.value++;
    }
  }

  /// An exponential average per bin, carried along when the sweep moves by
  /// whole bins and restarted when the bins change width — a new span.
  /// Restarted on a move too, every pan of a sweep cut from IQ (a Flex's DAX
  /// IQ, an SDR) would draw one unaveraged sweep, its peaks leaping above the
  /// averaged ones and falling back.
  SpectrumFrame _averaged(SpectrumFrame frame) {
    final previous = _sweep;
    final keep = (_number(_spec.average) ?? _defaultAverage).clamp(0, 99) / 100;
    final n = frame.levels.length;
    if (previous == null || keep == 0 || n < 2 || previous.levels.length != n) return frame;
    final binHz = (frame.highHz - frame.lowHz) / (n - 1);
    if (binHz <= 0 || ((previous.highHz - previous.lowHz) - (frame.highHz - frame.lowHz)).abs() > binHz / 2) return frame;
    final shift = ((frame.lowHz - previous.lowHz) / binHz).round();
    if (shift.abs() >= n) return frame;
    final levels = Float32List(n);
    for (var i = 0; i < n; i++) {
      final from = i + shift;
      // A bin the last sweep did not reach starts from this sweep alone.
      levels[i] = from < 0 || from >= n ? frame.levels[i] : previous.levels[from] * keep + frame.levels[i] * (1 - keep);
    }
    return SpectrumFrame(
      lowHz: frame.lowHz,
      highHz: frame.highHz,
      levels: levels,
      floorDb: frame.floorDb,
      ceilingDb: frame.ceilingDb,
      noiseDb: frame.noiseDb,
      atMillis: frame.atMillis,
    );
  }

  void _feedWaterfall(SpectrumFrame frame, int now) {
    final levels = frame.levels;
    final last = _peakFrame;
    if (last == null || last.levels.length != levels.length || last.lowHz != frame.lowHz || last.highHz != frame.highHz) _rowPeak = null;
    _peakFrame = frame;
    final peak = _rowPeak ??= Float32List.fromList(levels);
    for (var i = 0; i < levels.length; i++) {
      if (levels[i] > peak[i]) peak[i] = levels[i];
    }
    final speed = _speedNow;
    if (speed != null && now - _lastRowMillis < 1000 / speed) return;
    _lastRowMillis = now;
    _rowPeak = null;
    _addRow(peak, frame);
  }

  /// The waterfall's time scale: the age labels' and what a layer's seconds measure.
  double? _secondsPerPixel() {
    final rows = _rowsPerSecond, fall = _fallBand;
    if (rows == null || rows <= 0 || fall == null) return null;
    return 1 / (rows * math.max(1.0, fall.height / _waterfallRows));
  }

  (double, double) _panScale(SpectrumFrame frame) => _panScaleOn(frame.floorDb, frame.ceilingDb);

  (double, double) _panScaleOn(double floorDb, double ceilingDb) => (floorDb + (_floorNow ?? 0), _rangeNow ?? ceilingDb - floorDb);

  /// The scene's waterfall window is measured on the spectrum's as the level strip leaves it, so a
  /// drag that lifts the noise or stretches the contrast does the same down the waterfall: a window
  /// fixed to the radio's scale would leave the operator no way to brighten it.
  (double, double) _waterfallScale(SpectrumFrame frame) => _waterfallScaleOn(frame.floorDb, frame.ceilingDb);

  (double, double) _waterfallScaleOn(double floorDb, double ceilingDb) {
    final (floor, range) = _panScaleOn(floorDb, ceilingDb);
    final full = ceilingDb - floorDb;
    final stretch = full > 0 ? range / full : 1.0;
    return (
      floor + (_waterfallFloorNow ?? 0) * stretch,
      switch (_number(_spec.waterfallRange)) {
        final own? => own * stretch,
        null => range,
      },
    );
  }

  /// What the waterfall's colors are drawn on: its window as the level strip and the scene leave
  /// it, and the palette. Each row keeps its own sweep's floor and ceiling, so a radio's noise
  /// floor moving on stays where it was down the history.
  Object _rowsKey() => (_floorNow, _rangeNow, _waterfallFloorNow, _number(_spec.waterfallRange), _palette);

  /// A recoloring of the history in flight, which, and since when (real millis): one runs at a
  /// time, and the one that ends starts another if the window moved meanwhile, so a drag redraws
  /// as fast as rows decode. A row whose decode fails never answers, so a run older than
  /// [_recolorGiveUpMillis] is let go — held, the history would keep its old colors for good.
  bool _recoloring = false;
  int _recolorRun = 0, _recolorStartedMillis = 0;
  static const _recolorGiveUpMillis = 2000;

  /// Redraws every row of the history drawn on another window or palette than the one in force:
  /// a level drag, the scene's own numbers, a new palette reach the whole waterfall at once, not
  /// only the rows still to come. By each row's own [_Row.drawnOn], so a row still decoding when a
  /// redraw starts is caught by the next one rather than kept in the old colors.
  void _recolorRows() {
    final now = realNowMillis();
    if (_recoloring && now - _recolorStartedMillis < _recolorGiveUpMillis) return;
    final key = _rowsKey();
    final stale = [
      for (final row in _rows)
        if (row.drawnOn != key) row,
    ];
    if (stale.isEmpty) return;
    _recoloring = true;
    _recolorStartedMillis = now;
    final (run, epoch) = (++_recolorRun, _rowEpoch);
    var left = stale.length;
    for (final row in stale) {
      final (floor, range) = _waterfallScaleOn(row.floorDb, row.ceilingDb);
      final pixels = _rowPixels(row.levels, floor, range, _palette);
      final background = waterfallRowBackground(row.levels, pixels);
      ui.decodeImageFromPixels(pixels.buffer.asUint8List(), row.levels.length, 1, ui.PixelFormat.rgba8888, (image) {
        if (mounted && epoch == _rowEpoch && _rows.contains(row)) {
          row.image.dispose();
          row.image = image;
          row.background = background;
          row.drawnOn = key;
        } else {
          image.dispose();
        }
        if (--left > 0 || run != _recolorRun) return;
        _recoloring = false;
        if (!mounted) return;
        _waterfallRepaint.value++;
        _recolorRows();
      });
    }
  }

  void _addRow(Float32List levels, SpectrumFrame frame) {
    _recolorRows();
    final (floor, range) = _waterfallScale(frame);
    final (pixels, key) = (_rowPixels(levels, floor, range, _palette), _rowsKey());
    final background = waterfallRowBackground(levels, pixels);
    // When it was taken, which places it down the waterfall: a change of speed re-spaces the history at once.
    final (lowHz, highHz, at, floorDb, ceilingDb) = (frame.lowHz, frame.highHz, realNowMillis(), frame.floorDb, frame.ceilingDb);
    final epoch = _rowEpoch;
    ui.decodeImageFromPixels(pixels.buffer.asUint8List(), levels.length, 1, ui.PixelFormat.rgba8888, (image) {
      if (!mounted || epoch != _rowEpoch) {
        image.dispose();
        return;
      }
      _rows.insert(0, _Row(image, background, levels, floorDb, ceilingDb, lowHz, highHz, at, drawnOn: key));
      while (_rows.length > _waterfallRows) {
        _rows.removeLast().image.dispose();
      }
      _waterfallRepaint.value++;
    });
  }

  void _clearRows() {
    _rowEpoch++;
    _recolorRun++;
    _recoloring = false;
    for (final row in _rows) {
      row.image.dispose();
    }
    _rows.clear();
  }

  void _clearHistory() {
    _clearRows();
    _sweep = null;
    _sweepless = false;
    _frame = null;
    _viewWidth = null;
    _viewCenter = null;
    _coverGestureWindow = false;
    _zoomStartedAtWidth = null;
    _pannedAtVfo = null;
    _recenters = null;
    _sweepBeforeNarrowing = null;
    // Another radio's: a dial held, a wheel's run, a browser's pinch, a tune or a glide on its way would land on this one.
    _heldVfo = _wheelHz = _tunePending = _releaseAt = _followedVfo = _labelledVfo = null;
    _signalPinch = null;
    _tuneTimer?.cancel();
    _stopGlide();
    _rowPeak = null;
    _peakFrame = null;
    _stale = true;
    _lastFrameMillis = 0;
    _lastRowMillis = 0;
    _lastPaintMillis = 0;
    _lastRecenterMillis = 0;
    _annotationHits.clear();
    _overClickable = false;
  }

  @override
  void dispose() {
    _besideTimer?.cancel();
    _besideRelease?.cancel();
    _subscriptionEpoch++;
    if (_historyIdentity case (:final source, :final uuid)) _restoreNarrowedSweep(source, uuid);
    widget.source?.changes.removeListener(_onSourceChanged);
    _subscription?.cancel();
    if (_shown case (final source, final uuid, _, _, _)) source.showWidth(uuid, this, null);
    if (_scopeFollowed case (final source, final uuid)) source.leaveScope(uuid, this);
    _staleTimer?.cancel();
    _cropTimer?.cancel();
    _settleTimer?.cancel();
    _tuneTimer?.cancel();
    _glide.dispose();
    _chaser.dispose();
    _labelDigits.dispose();
    _labelSettle?.cancel();
    _dialPanner.dispose();
    _archer.dispose();
    _axisClick?.cancel();
    _edgeGlide?.cancel();
    _texts.dispose();
    for (final art in _pictures.values) {
      art.picture.dispose();
    }
    _clearRows();
    _panRepaint.dispose();
    _waterfallRepaint.dispose();
    super.dispose();
  }

  /// How far along the sweep [at] is, 0 to 1, whichever way it flows.
  double? _fractionAt(Offset at, Size size) {
    final way = (flow: _spec.flow, reversed: _spec.reversed);
    final width = _canonical(way, size).width;
    if (width <= 0) return null;
    return (_toCanonical(way, size, at).dx / width).clamp(0.0, 1.0);
  }

  double? _hzAt(Offset at, Size size) {
    final frame = _frame, fraction = _fractionAt(at, size);
    if (frame == null || fraction == null) return null;
    return frame.lowHz + fraction * (frame.highHz - frame.lowHz);
  }

  /// Draws the collapsed annotation [id] whole, or none.
  void _reveal(String? id) {
    if (id == _revealed) return;
    _revealed = id;
    _panRepaint.value++;
  }

  void _hover(Offset at, Size size) {
    final hit = _annotationAt(at);
    _reveal((hit?.annotation?.opens ?? false) ? hit!.annotation!.id : null);
    final clickable =
        ((hit?.annotation?.clickable ?? false) && widget.onAnnotation != null) ||
        ((hit?.away ?? false) && _gestures.pan == SceneSpectrumGesture.native) ||
        _layerAt(at) != null;
    // The axis and the tuned frequency's line are dragged sideways; the axis by the edge where the
    // panadapter meets the waterfall across, the cursor saying which. Either drag works anywhere on
    // the axis whatever the cursor says.
    final splitAt = _splitAt;
    final split = splitAt != null && _onAxis(at) && _gestures.split != SceneSpectrumGesture.off && (_canonicalAt(at).dy - splitAt).abs() <= _splitReach;
    final handle = !split && ((_onAxis(at) && _gestures.zoom != SceneSpectrumGesture.off) || _dialAt(at) != null || _besideAt(at) != null);
    if (clickable != _overClickable || handle != _overHandle || split != _overSplit) {
      setState(() {
        _overClickable = clickable;
        _overHandle = handle;
        _overSplit = split;
      });
    }
    final sweep = _sweep, hz = _hzAt(at, size);
    if (sweep == null || hz == null || widget.onHover == null || sweep.levels.length < 2 || sweep.highHz <= sweep.lowHz) return;
    final n = sweep.levels.length;
    final bin = ((hz - sweep.lowHz) / (sweep.highHz - sweep.lowHz) * (n - 1)).round().clamp(0, n - 1);
    widget.onHover!(hz, sweep.levels[bin].toDouble());
  }

  BorderSide _side(SceneSpectrumBorder? border) {
    final width = _number(border?.width) ?? 1;
    if (border == null || border.color == null || width <= 0) return BorderSide.none;
    return BorderSide(color: border.color!, width: width);
  }

  @override
  Widget build(BuildContext context) {
    final source = widget.source;
    final uuid = _uuid ?? _resolved;
    final message = _sweepless
        ? null
        : source == null
        ? context.t.settings.station.spectrumUnavailable
        : uuid == null
        ? _scopeWhyNot ?? source.noRadio
        : source.problem(uuid) ?? (_stale ? source.waiting : null);
    final scheme = Theme.of(context).colorScheme;
    final spec = _spec;
    final look = spec.trace, trace = look.color ?? scheme.primary;
    final _Style style = (
      look: (
        trace: trace,
        traceColors: look.colors,
        width: _number(look.width) ?? 1,
        dashed: look.dashed ?? false,
        fill: look.fill ?? trace.withValues(alpha: .25),
        fillBottom: look.fillBottom,
        fillColors: look.fillColors,
      ),
      smooth: _number(look.smooth) ?? 0,
      grid: spec.gridColor ?? scheme.outlineVariant.withValues(alpha: .5),
      gridDashed: spec.gridDashed,
      waterfallGrid: spec.waterfallGridColor,
      marker: scheme.error.withValues(alpha: .7),
    );
    final marks = (spec: spec, number: _number, vfoHz: _drawnDial, others: () => [for (final m in _vfosBeside.others) m.hz], strung: () => _bow != null);
    // A scene that names no scale gets the host's axis, from API 17; `false` is none.
    final scale = spec.scale ?? (spec.noScale || !(source?.nativeGestures ?? true) ? null : _defaultScale);
    return Semantics(
      label: widget.control.label,
      child: LayoutBuilder(
        builder: (context, box) {
          final _Way way = (flow: spec.flow, reversed: spec.reversed);
          // The level strip takes its width from beside the spectrum, which lays out in the rest.
          final levels = _levelScaleFor(way), turned = _turned(way);
          // Sideways it lies along the top or bottom, as deep as a label is tall.
          final strip = levels == null ? 0.0 : (_number(levels.width) ?? (turned ? 24 : 40)).clamp(0.0, (turned ? box.maxHeight : box.maxWidth) / 3);
          final beside = levels?.over ?? true ? 0.0 : strip;
          final size = turned ? Size(box.maxWidth, box.maxHeight - beside) : Size(box.maxWidth - beside, box.maxHeight);
          _screen = size;
          final laidOut = _canonical(way, size);
          // Told after the frame: telling the source may start or resize a scope, which notifies.
          if (laidOut.width.round() != _laidOut.width.round()) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) _showWidth();
            });
          }
          _laidOut = laidOut;
          final spectrum = MouseRegion(
            cursor: _overClickable
                ? SystemMouseCursors.click
                : _overSplit
                ? (_turned(way) ? SystemMouseCursors.resizeLeftRight : SystemMouseCursors.resizeUpDown)
                : _overHandle
                ? (_turned(way) ? SystemMouseCursors.resizeUpDown : SystemMouseCursors.resizeLeftRight)
                : MouseCursor.defer,
            onHover: (e) => _hover(e.localPosition, size),
            onExit: (_) => _reveal(null),
            // Outside the gesture arena: a pinch and the wheel take nothing a scrolling scene's own drag needs.
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerSignal: _signal,
              onPointerPanZoomStart: _trackpadStart,
              onPointerPanZoomUpdate: _trackpadUpdate,
              onPointerPanZoomEnd: _trackpadEnd,
              onPointerDown: _touchDown,
              onPointerMove: _touchMove,
              onPointerUp: _touchUp,
              onPointerCancel: _touchUp,
              child: RawGestureDetector(
                behavior: HitTestBehavior.opaque,
                // A click is a frequency. Offered as a tap action, a browser with its
                // accessibility layer on delivers every click as one at the middle,
                // tuning the radio there whatever was clicked; the label above stays.
                excludeFromSemantics: true,
                gestures: _recognizers(axis: scale != null),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(color: spec.backgroundColor ?? scheme.surfaceContainerLowest),
                    ...() {
                      // Laid out as if flowing down, then mapped onto the box.
                      final frame = _canonical(way, size);
                      final toScreen = _flowMatrix(way, size);
                      final gap = scale == null ? 0.0 : (_number(scale.gap) ?? _defaultGap).clamp(0.0, frame.height);
                      // Over the picture, the axis takes no height of its own: it lies across the
                      // waterfall's head, or the panadapter's foot — whichever the scene says, and
                      // is there.
                      final over = scale?.over != null;
                      final rest = frame.height - (over ? 0 : gap);
                      _shared = rest;
                      final panHeight = !spec.pan ? 0.0 : (spec.waterfall ? rest * _panShare : rest);
                      final fallTop = over ? panHeight : panHeight + gap;
                      final onPan = spec.pan && (scale?.over == 'spectrum' || !spec.waterfall);
                      final axisTop = over && onPan ? panHeight - gap : panHeight;
                      // What labels and ticks measure from: the axis's top over the picture; else under
                      // the panadapter, or atop the waterfall.
                      final base = over ? axisTop : (spec.pan ? panHeight : gap);
                      // The strip a drag zooms on: the axis, or a finger's width about the labels' base.
                      _splitAt = spec.pan && spec.waterfall ? panHeight : null;
                      _axis = scale == null
                          ? null
                          : gap >= 12
                          ? Rect.fromLTWH(0, axisTop, frame.width, gap)
                          : Rect.fromLTRB(0, base - 12, frame.width, base + gap + 12);
                      Rect place(double top, double height) => _toScreen(toScreen, Rect.fromLTWH(0, top, frame.width, height));
                      _panBand = spec.pan ? place(0, panHeight) : null;
                      _fallBand = spec.waterfall ? place(fallTop, frame.height - fallTop) : null;
                      // The gap's own top and bottom, wherever the flow turns them.
                      final (nearSide, farSide) = (_side(scale?.borderTop), _side(scale?.borderBottom));
                      final border = switch (way.flow) {
                        SceneSpectrumFlow.down => Border(top: nearSide, bottom: farSide),
                        SceneSpectrumFlow.up => Border(bottom: nearSide, top: farSide),
                        SceneSpectrumFlow.right => Border(left: nearSide, right: farSide),
                        SceneSpectrumFlow.left => Border(right: nearSide, left: farSide),
                      };
                      final labelStyle = Theme.of(context).textTheme.labelSmall ?? const TextStyle();
                      // The dial's label takes the line's own color, where the panadapter draws the line; from API 17.
                      final tokens = HaloTokens.of(context);
                      final scopeBackground = spec.backgroundColor ?? scheme.surfaceContainerLowest;
                      final vfoLabel = !spec.pan || spec.noVfoLabel || !(source?.nativeGestures ?? true) || (spec.center != null && spec.center!.pan == null)
                          ? null
                          : spec.center?.pan?.color ?? style.marker;
                      final _Parts parts = (
                        spectrum: spec.pan ? (top: 0.0, bottom: panHeight) : null,
                        axis: scale != null && gap > 0 ? (top: axisTop, bottom: axisTop + gap) : null,
                        waterfall: spec.waterfall ? (top: fallTop, bottom: frame.height) : null,
                      );
                      // Behind: over the background, under the spectrum's grid, areas and trace.
                      Widget layers({required bool behind}) => Positioned.fill(
                        child: IgnorePointer(
                          child: CustomPaint(
                            painter: _LayerPainter(
                              repaint: _panRepaint,
                              way: way,
                              frame: () => _frame,
                              layers: [
                                for (final layer in spec.layers)
                                  if (layer.behind == behind) layer,
                              ],
                              values: widget.values,
                              vfoHz: _drawnDial,
                              parts: parts,
                              levels: _panScale,
                              secondsPerPixel: _secondsPerPixel,
                              texts: _texts,
                              text: labelStyle,
                              ink: scheme.onSurface,
                              pictures: _pictures,
                              load: _loadArt,
                              hits: behind ? _behindLayerHits : _layerHits,
                            ),
                          ),
                        ),
                      );
                      final (front, back) = (spec.layers.any((layer) => !layer.behind), spec.layers.any((layer) => layer.behind));
                      // A painter no longer drawn leaves its last hits: clicks there would reach layers that are gone.
                      if (!front) _layerHits.clear();
                      if (!back) _behindLayerHits.clear();
                      // With no annotations' painter there is no dial label for the axis to keep clear of.
                      if (spec.annotations.isEmpty && vfoLabel == null) _vfoLabelBox.rect = null;
                      return [
                        if (back) layers(behind: true),
                        if (spec.pan)
                          Positioned.fromRect(
                            rect: place(0, panHeight),
                            child: ClipRect(
                              child: CustomPaint(
                                painter: _PanPainter(
                                  repaint: _panRepaint,
                                  way: way,
                                  frame: () => _stale && !_sweepless ? null : _frame,
                                  sweep: () => _sweep,
                                  scale: _panScale,
                                  marks: marks,
                                  style: style,
                                ),
                              ),
                            ),
                          ),
                        if (spec.waterfall)
                          Positioned.fromRect(
                            rect: place(fallTop, frame.height - fallTop),
                            child: ClipRect(
                              child: CustomPaint(
                                painter: _WaterfallPainter(
                                  repaint: _waterfallRepaint,
                                  way: way,
                                  rows: _rows,
                                  rowsPerSecond: () => _rowsPerSecond,
                                  frame: () => _frame,
                                  marks: marks,
                                  style: style,
                                ),
                              ),
                            ),
                          ),
                        // After both parts, so over the picture it is drawn on top of them.
                        if (scale != null && gap > 0)
                          Positioned.fromRect(
                            rect: place(axisTop, gap),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: over ? _seeThrough(scale.background ?? spec.backgroundColor ?? scheme.surfaceContainerLowest) : scale.background,
                                border: border,
                              ),
                            ),
                          ),
                        if (_tunesNatively)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: _BowPainter(
                                  repaint: _panRepaint,
                                  way: way,
                                  bow: () => _bow,
                                  frame: () => _frame,
                                  color: (spec.center?.pan ?? spec.center?.waterfall)?.color ?? style.marker,
                                  width: _number((spec.center?.pan ?? spec.center?.waterfall)?.width) ?? 1,
                                ),
                              ),
                            ),
                          ),
                        if (front) layers(behind: false),
                        if (spec.annotations.isNotEmpty || vfoLabel != null)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: _AnnotationPainter(
                                  texts: _texts,
                                  repaint: _panRepaint,
                                  way: way,
                                  frame: () => _frame,
                                  marks: marks,
                                  panBottom: spec.pan ? panHeight : null,
                                  waterfallTop: spec.waterfall ? fallTop : null,
                                  parts: parts,
                                  levels: _panScale,
                                  secondsPerPixel: _secondsPerPixel,
                                  hits: _annotationHits,
                                  vfoLabelBox: _vfoLabelBox,
                                  text: labelStyle.copyWith(color: scheme.onSurface),
                                  background: scheme.surface.withValues(alpha: .8),
                                  vfoLabel: vfoLabel,
                                  vfoDigits: () => spec.vfoLabel.hzDigits?.toDouble() ?? _labelDigits.value,
                                  vfoLabelHz: () => _labelHz,
                                  vfoTag: vfoLabel == null ? null : () => _pillOf(_vfosBeside.own, vfoLabel, scopeBackground, tokens),
                                  beside: vfoLabel == null
                                      ? null
                                      : () => [
                                          for (final m in _vfosBeside.others)
                                            if (_pillOf(m, vfoLabel, scopeBackground, tokens) case final pill?) (key: m.key, hz: m.hz, pill: pill),
                                        ],
                                  besideHits: _besideHits,
                                  vfoLabelBackground: (spec.backgroundColor ?? scheme.surfaceContainerLowest).withValues(alpha: .7),
                                  revealed: () => _revealed,
                                  clear: levels == null || !levels.over ? null : _stripRect(size, strip, start: levels.start, turned: turned),
                                ),
                              ),
                            ),
                          ),
                        if (scale != null && (scale.labels != null || scale.ticks != null))
                          Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: _ScalePainter(
                                  styled: widget.source?.nativeGestures ?? true,
                                  vfoLabel: _vfoLabelBox,
                                  texts: _texts,
                                  repaint: _panRepaint,
                                  way: way,
                                  frame: () => _frame,
                                  base: base,
                                  gap: gap,
                                  labels: scale.labels,
                                  ticks: scale.ticks,
                                  number: _number,
                                  text: labelStyle.copyWith(color: scheme.onSurfaceVariant),
                                  clear: levels == null || !levels.over ? null : _stripRect(size, strip, start: levels.start, turned: turned),
                                ),
                              ),
                            ),
                          ),
                      ];
                    }(),
                    if (message == null && !_sweepless) ?_cropCaption(context, uuid),
                    if (message != null)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(Space.md),
                          child: Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
          if (levels == null) return spectrum;
          final side = _levelStrip(levels, scale, way, strip, scheme, Theme.of(context).textTheme.labelSmall ?? const TextStyle());
          // Over the picture the strip is a sibling on top, so its drags and double clicks never
          // reach the spectrum's own clicks and pans beneath it.
          if (levels.over) {
            return Stack(
              fit: StackFit.expand,
              children: [
                spectrum,
                Positioned.fromRect(
                  rect: _stripRect(size, strip, start: levels.start, turned: turned),
                  child: side,
                ),
              ],
            );
          }
          return Flex(
            direction: turned ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: levels.start ? [side, Expanded(child: spectrum)] : [Expanded(child: spectrum), side],
          );
        },
      ),
    );
  }
}

/// Where a level strip [strip] deep lies over a spectrum of [size]: at its
/// left or right upright, its top or bottom sideways.
Rect _stripRect(Size size, double strip, {required bool start, required bool turned}) =>
    turned ? Rect.fromLTWH(0, start ? 0 : size.height - strip, size.width, strip) : Rect.fromLTWH(start ? 0 : size.width - strip, 0, strip, size.height);

/// An axis's background drawn over the picture: the trace shows through it.
Color _seeThrough(Color color) => color.withValues(alpha: color.a * .7);

/// Which way a spectrum lies: the waterfall's [flow], and whether
/// frequency runs against the way that flow gives it.
typedef _Way = ({SceneSpectrumFlow flow, bool reversed});

/// The spectrum's own frame — frequency rising along x, the panadapter, gap
/// and waterfall stacked down y — mapped onto a [screen] box for [way]. A
/// mirror for `up`; for `right` and `left`, frequency runs down the screen.
/// Reversed, frequency is mirrored first.
Matrix4 _flowMatrix(_Way way, Size screen) {
  Matrix4 rows(List<double> x, List<double> y) => Matrix4.zero()
    ..setEntry(0, 0, x[0])
    ..setEntry(0, 1, x[1])
    ..setEntry(0, 3, x[2])
    ..setEntry(1, 0, y[0])
    ..setEntry(1, 1, y[1])
    ..setEntry(1, 3, y[2])
    ..setEntry(2, 2, 1)
    ..setEntry(3, 3, 1);
  final (w, h) = (screen.width, screen.height);
  final turn = switch (way.flow) {
    SceneSpectrumFlow.down => Matrix4.identity(),
    SceneSpectrumFlow.up => rows([1, 0, 0], [0, -1, h]),
    SceneSpectrumFlow.right => rows([0, 1, 0], [1, 0, 0]),
    SceneSpectrumFlow.left => rows([0, -1, w], [1, 0, 0]),
  };
  return way.reversed ? (turn..multiply(rows([-1, 0, _canonical(way, screen).width], [0, 1, 0]))) : turn;
}

bool _turned(_Way way) => way.flow == SceneSpectrumFlow.right || way.flow == SceneSpectrumFlow.left;

/// The spectrum's own frame for a [screen] box.
Size _canonical(_Way way, Size screen) => _turned(way) ? screen.flipped : screen;

Offset _toCanonical(_Way way, Size screen, Offset at) {
  final turned = switch (way.flow) {
    SceneSpectrumFlow.down => at,
    SceneSpectrumFlow.up => Offset(at.dx, screen.height - at.dy),
    SceneSpectrumFlow.right => Offset(at.dy, at.dx),
    SceneSpectrumFlow.left => Offset(at.dy, screen.width - at.dx),
  };
  return way.reversed ? Offset(_canonical(way, screen).width - turned.dx, turned.dy) : turned;
}

Rect _toScreen(Matrix4 m, Rect canonical) => MatrixUtils.transformRect(m, canonical);

/// Draws a part in its own frame: [paint] gets the canonical size.
void _inFlow(Canvas canvas, Size screen, _Way way, void Function(Size size) paint) {
  canvas.save();
  canvas.transform(_flowMatrix(way, screen).storage);
  paint(_canonical(way, screen));
  canvas.restore();
}

typedef _Style = ({_Look look, double smooth, Color grid, bool gridDashed, Color? waterfallGrid, Color marker});

/// A step of 1, 2 or 5 × 10ⁿ Hz that puts four to ten lines across [span].
double _gridStep(double span) {
  var step = math.pow(10, (math.log(span / 8) / math.ln10).floor()).toDouble();
  for (final factor in const [1, 2, 5, 10]) {
    if (span / (step * factor) <= 10) return step * factor;
  }
  return step * 10;
}

void _line(Canvas canvas, Offset a, Offset b, Paint paint, {bool dashed = false}) {
  if (!dashed) return canvas.drawLine(a, b, paint);
  final length = (b - a).distance;
  if (length == 0) return;
  final unit = (b - a) / length;
  for (var d = 0.0; d < length; d += 6) {
    canvas.drawLine(a + unit * d, a + unit * math.min(d + 3, length), paint);
  }
}

void _paintFrequencyLines(Canvas canvas, Size size, SpectrumFrame frame, Color color, {bool dashed = false}) {
  final span = (frame.highHz - frame.lowHz).toDouble();
  if (span <= 0) return;
  final step = _gridStep(span);
  final paint = Paint()..color = color;
  for (var hz = (frame.lowHz / step).ceil() * step; hz <= frame.highHz; hz += step) {
    final x = (hz - frame.lowHz) / span * size.width;
    _line(canvas, Offset(x, 0), Offset(x, size.height), paint, dashed: dashed);
  }
}

class _PanPainter extends CustomPainter {
  final _Way way;
  final SpectrumFrame? Function() frame;

  /// The bins, drawn where their frequencies fall in [frame]'s window.
  final SpectrumFrame? Function() sweep;
  final (double, double) Function(SpectrumFrame) scale;
  final _Marks marks;
  final _Style style;

  _PanPainter({
    required Listenable repaint,
    required this.way,
    required this.frame,
    required this.sweep,
    required this.scale,
    required this.marks,
    required this.style,
  }) : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size screen) => _inFlow(canvas, screen, way, (size) => _paint(canvas, size));

  void _paint(Canvas canvas, Size size) {
    final current = frame();
    if (current == null) return;
    final (floor, range) = scale(current);
    final gridPaint = Paint()..color = style.grid;
    for (var db = 10.0; db < range; db += 10) {
      final y = size.height - db / range * size.height;
      _line(canvas, Offset(0, y), Offset(size.width, y), gridPaint, dashed: style.gridDashed);
    }
    _paintFrequencyLines(canvas, size, current, style.grid, dashed: style.gridDashed);
    _paintMarks(canvas, size, current, marks, style, pan: true, front: false);
    final bins = sweep();
    if (bins != null && bins.levels.length >= 2 && current.highHz > current.lowHz) _paintTrace(canvas, size, bins, current, floor, range, style, marks);
    _paintMarks(canvas, size, current, marks, style, pan: true, front: true);
  }

  // Rebuilt only when the tree is: a tuning, a scene value, a theme.
  @override
  bool shouldRepaint(_PanPainter old) => true;
}
