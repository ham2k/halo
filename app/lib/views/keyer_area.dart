// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keyer's two surfaces (docs/design/cat.md § CW keying).
//
// The keyer line, the keyer's item in a set's FYI area
// (docs/design/logging-fields.md § The FYI area — [FyiArea] hosts it as that
// radio's operational item): while that set's radio keys for the app, the
// message going out with the characters already sent set apart and a bar
// under it pacing through the message's estimated duration, then whatever
// waits behind it. Estimated — the radio reports nothing about its progress
// — so this shows the same arithmetic the send queue paces by, and is right
// to the extent that is. In a Phone mode — the draft contact's — it is the
// memory playing (or recording) in the message's place (docs/design/cat.md
// § Voice keying). [KeyerLineModel] decides WHEN the item is there: while
// anything goes out — a message, a memory, a repeat's wait, what waits for
// the other SO2R radio, keyboard mode — and a second after nothing does; a
// stop takes it away at once. [KeyerLineItem] draws it.
//
// The keyer control (keyerHostControl, KeyerControls), one of the logging
// panel's secondary controls: its chip reads the speed or "Voice", and its
// panel holds what starts a message — ESM, a button per message, keyboard
// mode's field in their place while it is on, the repeat and the messages'
// settings.
//
// Driven by AnimationControllers rather than a clock: the bar advances per
// frame for a few seconds and stops with the message, which is neither a
// per-second UI (WallClock's job) nor anything time travel should move.

import 'dart:async';
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../services/halo_services.dart';
import 'cw_messages_dialog.dart';
import 'cw_typing_field.dart';
import 'voice_messages_dialog.dart';
import '../services/cat/cat_service.dart';
import '../services/cat/cw_live_typing.dart';
import '../services/cat/driver.dart' show VoiceActivity;
import '../services/error_reporting_service.dart';
import '../services/cat/drivers/cw_send_queue.dart';
import '../services/settings_service.dart';
import 'operation/extension_panel.dart' show PanelRenderContext, operationHookArgs;

part 'keyer_voice_line.dart';

/// The room under a line of text for its bar ([Space.xxs] tall): the bar
/// and a pixel between it and the text. The FYI area's other items pad
/// themselves by the same amount, so their text sits level with a message
/// keying beside them.
const lineBarBelowText = Space.xxs + 1;

/// Whether the keyer line is there, and what it holds while it lingers —
/// one per radio, owned by that set's [FyiArea], which reveals the area
/// while this is [active] and draws [KeyerLineItem] in it.
class KeyerLineModel extends ChangeNotifier {
  KeyerLineModel({required this.cat, required this.radio, required TickerProvider vsync}) {
    _linger = AnimationController(vsync: vsync, duration: _lingerFor)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) _close();
      });
    _listen();
    _onProgress();
  }

  final CatService cat;

  /// The SO2R radio whose line this is: it shows that radio's keyer
  /// ([CatService.keyer]) — `A` alone outside SO2R.
  final String radio;

  /// This line's radio's keyer.
  RadioKeyer get keyer => cat.keyer(radio);

  /// Whether the item is (or is lingering) there — from something going out
  /// until it has lingered a second past the last of it.
  bool get active => _active;
  bool _active = false;

  /// True while the logging panel is editing a logged QSO: the item goes
  /// and stays away until editing ends, then comes back if something is
  /// still keying. Messages are for the contact in progress, not for one
  /// being corrected.
  bool get suppressed => _suppressed;
  bool _suppressed = false;
  set suppressed(bool value) {
    if (_suppressed == value) return;
    _suppressed = value;
    _onProgress();
  }

  void _listen() {
    final k = keyer;
    for (final listenable in [k.cwProgress, k.voiceActivity, k.keyerRepeatActive, k.waiting, k.cwTyping]) {
      listenable.addListener(_onProgress);
    }
    k.cwStops.addListener(_onStopped);
    cat.addListener(_onCatChanged);
  }

  void _unlisten() {
    final k = keyer;
    for (final listenable in [k.cwProgress, k.voiceActivity, k.keyerRepeatActive, k.waiting, k.cwTyping]) {
      listenable.removeListener(_onProgress);
    }
    k.cwStops.removeListener(_onStopped);
    cat.removeListener(_onCatChanged);
  }

  @override
  void dispose() {
    _unlisten();
    // What was typed still goes out — the line going away is not an Escape.
    finishTyping();
    _linger.dispose();
    super.dispose();
  }

  /// Ends keyboard mode the way Enter would, letting what was typed go out.
  /// The draft going to Phone or Digital calls it: keyboard mode is the CW
  /// keyer's.
  void finishTyping() => keyer.cwTyping.value?.finish();

  /// The key going away ends keyboard mode: `sendCw` is a no-op without
  /// one, and the field would go on bolding words as sent that went nowhere.
  void _onCatChanged() {
    if (!keyer.canKeyCw) keyer.cwTyping.value?.cancel();
  }

  /// How long the line stays once nothing is going out: a radio reports a
  /// memory ended a little before its audio does, and a line gone before the
  /// last word reads as the message cut short.
  static const _lingerFor = Duration(seconds: 1);

  /// Runs while the line lingers, and takes it away when it runs out. An
  /// animation rather than a timer: it keeps to the frames the line is
  /// drawn by, and says it ran out in the frame it does.
  late final AnimationController _linger;

  /// Whether the item is showing what LAST went out, after it ended.
  bool get lingering => _linger.isAnimating;

  /// What the line last showed, for it to go on showing while it lingers.
  CwSendProgress? _heldProgress;
  VoiceActivity? _heldVoice;

  /// The message going out — while lingering, the one that last did.
  CwSendProgress? get progress => keyer.cwProgress.value ?? (lingering ? _heldProgress : null);

  /// The memory playing or recording — while lingering, the one that last was.
  VoiceActivity? get voice => keyer.voiceActivity.value ?? (lingering ? _heldVoice : null);

  /// The memory that last played while the line has been up, or while a
  /// repeat has run — what the repeat's wait names it by, in the words it
  /// went out with.
  VoiceActivity? get lastPlayed => _lastPlayed;
  VoiceActivity? _lastPlayed;

  /// Shows the item while something is going out — a message, a voice
  /// memory, the wait in a repeat or for the other SO2R radio, or keyboard
  /// mode — and takes it away [_lingerFor] after nothing is. The controls
  /// that start one are the keyer control's, in the strip of secondary
  /// controls ([KeyerControls]).
  void _onProgress() {
    final k = keyer;
    if (_suppressed) {
      _linger.stop();
      _close();
      return;
    }
    final active =
        k.cwProgress.value != null || k.voiceActivity.value != null || k.keyerRepeatActive.value || k.waiting.value.isNotEmpty || k.cwTyping.value != null;
    if (active) {
      _linger.stop();
      // Something new going out is no longer what was stopped.
      final progress = k.cwProgress.value;
      if (_stopped && (k.voiceActivity.value != null || (progress != null && progress.id != _stoppedId))) _stopped = false;
      if (!_stopped) _heldProgress = progress;
      _heldVoice = k.voiceActivity.value;
      if (k.voiceActivity.value case final voice? when !voice.recording) _lastPlayed = voice;
      if (!_active) {
        _active = true;
        notifyListeners();
      }
    } else if (_stopped) {
      _stopped = false;
      _linger.stop();
      _close();
    } else if (_active && !_linger.isAnimating) {
      _linger.forward(from: 0);
    }
  }

  /// A stop is not a message finishing: what was cut short is not shown
  /// going on as if it had gone out, so the line drops it and leaves at once
  /// once nothing else is going out. Counted before the message clears, so
  /// it is remembered for the moment it does.
  bool _stopped = false;
  int? _stoppedId;

  void _onStopped() {
    _heldProgress = null;
    _stopped = true;
    _stoppedId = keyer.cwProgress.value?.id;
    _onProgress();
  }

  /// Takes the item away. A message still keying keeps going; its next
  /// report brings it back.
  void _close() {
    if (!_active) return;
    // What was typed still goes out.
    finishTyping();
    _active = false;
    _heldProgress = null;
    _heldVoice = null;
    // Kept while the chain runs: the line closed for a QSO being edited
    // comes back mid-wait, and the countdown still names the memory by the
    // words it went out with.
    if (!keyer.keyerRepeatActive.value) _lastPlayed = null;
    notifyListeners();
  }
}

/// The keyer line's content, from its [model]: the message keying under its
/// bar, the memory playing, what waits for the other SO2R radio, or the
/// repeat's countdown. Its icon is the FYI area's to draw, as every item's
/// is. Tapping the message stops it; tapping the countdown ends the repeat.
class KeyerLineItem extends StatelessWidget {
  final KeyerLineModel model;

  /// For the voice memories' labels.
  final HaLoServices services;

  const KeyerLineItem({super.key, required this.model, required this.services});

  @override
  Widget build(BuildContext context) {
    final k = model.keyer;
    // Keyboard mode puts its field BESIDE the message rather than in its
    // place: the operator typing ahead of the keyer needs to see where it
    // has got to. The message stays the first child in both modes, so the
    // mode coming or going leaves its progress view where it is — a view
    // that moved would be a new one, whose bar starts over and reads as the
    // message going out again.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: ListenableBuilder(
            listenable: Listenable.merge([k.cwProgress, k.voiceActivity, k.keyerRepeat, k.keyerRepeatActive, k.waiting, model]),
            builder: (context, _) {
              final progress = model.progress;
              final voice = model.voice;
              // What waits for the other SO2R radio to fall quiet.
              final held = k.waiting.value;
              return Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  // Keyed on the message's id, so a new one restarts the
                  // animation from its own beginning — while a re-report of
                  // the SAME message (the queue behind it changed) keeps the
                  // animation where it is.
                  if (progress != null) _CwProgressView(key: ValueKey(progress.id), progress: progress, keyer: k),
                  if (voice != null && progress == null) _VoiceActivityView(activity: voice, keyer: k, services: services),
                  // A send waiting its turn: this radio's own wait is
                  // over, and the other radio is still on the air.
                  if (progress == null && voice == null && held.isNotEmpty) _WaitingView(send: held.first, keyer: k),
                  // The wait between a repeat and the next send. Only
                  // while nothing is keying: the moment the message
                  // goes again its own bar takes the slot back.
                  if (progress == null && voice == null && held.isEmpty)
                    ValueListenableBuilder<KeyerRepeatWait?>(
                      valueListenable: k.keyerRepeat,
                      builder: (context, wait, _) =>
                          wait == null ? const SizedBox.shrink() : _CwRepeatView(key: ValueKey(wait), wait: wait, keyer: k, lastPlayed: model.lastPlayed),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

/// The keyer as one of the logging panel's secondary controls: its chip
/// says which keyer by its icon and how fast ("25 WPM", "Voice"); its panel
/// holds what starts a message — ESM, a button per message (keyboard mode's
/// field in their place while it is on), keyboard mode, the repeat and the
/// messages' settings. One strip for both SO2R radios, so it is the keyer of
/// the set the operator is in ([CatService.operatorKeyer]). What is going
/// out shows in each radio's FYI area, as its keyer line ([KeyerLineItem]).
///
/// [superMode] is the draft contact's (`superModeForMode`): Phone makes it
/// the voice keyer's, and in a Digital mode the chip stays in the row,
/// plainly "Keyer" and disabled — a chip that vanished with the mode would
/// move every pill after it.
HostControl keyerHostControl({
  required HaLoServices services,
  required String? superMode,
  void Function(int n, String radio)? onSendMessage,
  PanelRenderContext? templateContext,
  bool enterSends = false,
  Map<String, ValueListenable<EsmFacts?>>? esmFacts,
}) {
  final cat = services.cat;
  final phone = superMode == 'Phone';
  final digital = superMode == 'Digital';
  String summary() {
    final k = t.settings.radio.keyerControl;
    if (digital) return k.label;
    if (phone) return k.voice;
    final speed = cat.operatorKeyer.keyerSpeed;
    return speed == null ? k.cw : k.cwSpeed(wpm: speed);
  }

  return HostControl(
    key: keyerControlKey,
    icon: MdiIcons.key,
    label: t.settings.radio.keyerControl.label,
    // KEYER, or keyboard mode starting on either radio: its field is here.
    openRequests: Listenable.merge([
      cat.keyerOpenRequests,
      for (final radio in ['A', 'B']) cat.keyer(radio).keyboardModeRequests,
    ]),
    spec: () => SecondaryControlSpec(
      key: keyerControlKey,
      icon: phone ? MdiIcons.microphone : MdiIcons.key,
      summary: summary(),
      liveSummary: summary,
      enabled: !digital,
      expandedBuilder: (context) => KeyerControls(
        services: services,
        phone: phone,
        onSendMessage: onSendMessage,
        templateContext: templateContext,
        enterSends: enterSends,
        esmFacts: esmFacts,
      ),
    ),
  );
}

const keyerControlKey = 'keyer';

/// The keyer control's panel — see [keyerHostControl]. On the strip's
/// accent ground, so the buttons outlined in the accent take its contrast
/// colour instead.
class KeyerControls extends StatelessWidget {
  final HaLoServices services;
  final bool phone;
  final void Function(int n, String radio)? onSendMessage;
  final PanelRenderContext? templateContext;
  final bool enterSends;
  final Map<String, ValueListenable<EsmFacts?>>? esmFacts;

  const KeyerControls({
    super.key,
    required this.services,
    required this.phone,
    this.onSendMessage,
    this.templateContext,
    this.enterSends = false,
    this.esmFacts,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final logging = LoggingColors.fromTheme(theme);
    final cat = services.cat;
    // Rebuilt as the operator moves between SO2R sets: the panel is that
    // set's radio's.
    return ListenableBuilder(
      listenable: cat,
      builder: (context, _) {
        final keyer = cat.operatorKeyer;
        final radio = keyer.radio;
        final facts = enterSends ? (esmFacts?[radio]) : null;
        final send = onSendMessage;
        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(onSurface: logging.onAccent),
            extensions: [
              ...theme.extensions.values,
              logging.copyWith(accent: logging.onAccent),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (enterSends) ...[_EnterSendsPill(cat: cat, radio: radio), const SizedBox(width: Space.md)],
              Flexible(
                child: phone
                    ? _VoiceButtons(services: services, keyer: keyer, esmFacts: facts)
                    // Keyboard mode's field over the buttons, at their width,
                    // so the buttons after them stay where they are.
                    : ValueListenableBuilder<CwLiveTyping?>(
                        valueListenable: keyer.cwTyping,
                        builder: (context, typing, buttons) => typing == null
                            ? buttons!
                            : _OverButtons(
                                minHeight: LayoutDensity.metricsOf(context).controlPanelMinHeight,
                                // Short of the last button's gap to what follows.
                                endGap: Space.sm,
                                buttons: Visibility(visible: false, maintainSize: true, maintainAnimation: true, maintainState: true, child: buttons!),
                                field: Theme(
                                  data: theme,
                                  child: CwTypingField(key: ObjectKey(typing), typing: typing),
                                ),
                              ),
                        child: _MessageButtons(
                          services: services,
                          keyer: keyer,
                          onSendMessage: send == null ? null : (n) => send(n, radio),
                          templateContext: templateContext,
                          esmFacts: facts,
                        ),
                      ),
              ),
              // Outside the scrolling row, so they stay in reach however many
              // messages there are.
              if (!phone)
                ValueListenableBuilder<CwLiveTyping?>(
                  valueListenable: keyer.cwTyping,
                  builder: (context, current, _) {
                    final typing = current != null;
                    return IconButton(
                      icon: Icon(
                        typing ? MdiIcons.keyboard : MdiIcons.keyboardOutline,
                        size: 18,
                        color: logging.onAccent,
                        semanticLabel: context.t.settings.radio.cwMessages.keyboard,
                      ),
                      isSelected: typing,
                      visualDensity: VisualDensity.compact,
                      onPressed: !keyer.canKeyCw && !typing
                          ? null
                          : () {
                              if (typing || cwKeyerOrSay(context, services, keyer)) keyer.toggleKeyboardMode();
                            },
                    );
                  },
                ),
              _RepeatButton(services: services, phone: phone),
              IconButton(
                icon: Icon(
                  MdiIcons.tune,
                  size: 18,
                  color: logging.onAccent,
                  semanticLabel: phone ? context.t.settings.radio.voiceMessages.title : context.t.settings.radio.cwMessages.title,
                ),
                visualDensity: VisualDensity.compact,
                onPressed: () => phone ? showVoiceMessagesDialog(context, services, radio: radio) : showCwMessagesDialog(context, services, radio: radio),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// How long after the last draft change a templated label is re-rendered.
/// On top of the draft's own debounce upstream, so a keystroke burst costs
/// the bridge one render per label, not one per letter.
const cwLabelRenderDelay = Duration(milliseconds: 300);

/// The messages the next Enter keys, by number — none while ESM is off or
/// that Enter keys nothing (docs/design/logging-fields.md § Enter Sends
/// Messages) — and [logs], the last of them when that Enter also logs the
/// contact. [phone] leaves out their call, which no memory holds.
({Set<int> keys, int? logs}) _esmNext(CatService cat, String radio, EsmFacts? facts, {bool phone = false}) {
  final esm = (on: cat.enterSends.value.on, running: cat.isRunning(radio));
  final step = facts == null || !esm.on ? null : esmStepFor(facts, running: esm.running);
  if (step == null) return (keys: const {}, logs: null);
  final keys = [
    for (final message in step.send)
      if (!phone || message != EsmMessage.hisCall) CwMessageSet.esmKeys[message]!,
  ];
  return (keys: keys.toSet(), logs: step.then == EsmThen.log ? keys.lastOrNull : null);
}

/// While nothing is keying: one outlined button per message that has text,
/// its key's number and its label (the key itself when there is none) —
/// the function keys for a mouse or a finger. A label written as a template
/// renders like the message would, against the draft contact, so
/// `{{ qso.call }} 5NN` reads as the call in the field.
class _MessageButtons extends StatefulWidget {
  final HaLoServices services;
  final RadioKeyer keyer;
  final void Function(int n)? onSendMessage;
  final PanelRenderContext? templateContext;
  final ValueListenable<EsmFacts?>? esmFacts;

  const _MessageButtons({required this.services, required this.keyer, required this.onSendMessage, required this.templateContext, required this.esmFacts});

  @override
  State<_MessageButtons> createState() => _MessageButtonsState();
}

class _MessageButtonsState extends State<_MessageButtons> {
  /// Rendered label text by message, with the template it was rendered from
  /// ([_labelKey]), and the draft it was rendered against. Shared by every
  /// mount of the buttons: the keyer control's panel mounts them each time it
  /// opens, and a render per open would cross the bridge again for a draft
  /// that has not moved.
  static final _rendered = <int, ({String key, String text})>{};
  static PanelRenderContext? _renderedFor;
  Timer? _debounce;
  int _renderGeneration = 0;

  /// Only a label with an expression in it is rendered; any other reads as
  /// written.
  static bool _isTemplate(String label) => label.contains('{{');

  /// The operator's own label for message [n], as written — empty for none.
  static String _labelTemplate(SettingsService settings, int n) => settings.cwMessageLabel(n).trim();

  /// What a rendered label is cached against: its template, and for one that
  /// names `keyer` the messages too. The template stays the same when a
  /// message it includes is edited, and the key would go on reading the old
  /// one.
  static String _labelKey(SettingsService settings, int n) {
    final label = _labelTemplate(settings, n);
    return label.contains('keyer.') ? [label, ...settings.activeCwMessageSet.messages].join('\u0000') : label;
  }

  /// The 16 message/label values and the keying set's style as last
  /// rendered against — settings notify for a theme change too, and that is
  /// no reason to cross the bridge.
  String _fingerprint = '';

  String _currentFingerprint() {
    final settings = widget.services.settings;
    return [
      for (var n = 1; n <= SettingsService.cwMessageCount; n++) ...[settings.cwMessage(n), settings.cwMessageLabel(n)],
      widget.services.cat.trackedStyleOf(widget.keyer.radio)?.value ?? '',
    ].join('\u0000');
  }

  void _onSettings() {
    final now = _currentFingerprint();
    if (now == _fingerprint) return;
    _fingerprint = now;
    _scheduleRender();
  }

  @override
  void initState() {
    super.initState();
    _fingerprint = _currentFingerprint();
    widget.services.settings.addListener(_onSettings);
    // A label may read `keyer.opStyle`, which changes with no setting saved.
    widget.services.cat.styleChanges.addListener(_onSettings);
    // At once rather than after the debounce: the buttons wait for it.
    if (!_rendersCurrent || !_sameContext(_renderedFor, widget.templateContext)) unawaited(_render());
  }

  /// Whether every templated label has a render of its current template —
  /// for some draft, if not this one: until then the buttons stay hidden,
  /// rather than showing a template and then what it says.
  bool get _rendersCurrent {
    final settings = widget.services.settings;
    for (var n = 1; n <= SettingsService.cwMessageCount; n++) {
      if (!_isTemplate(_labelTemplate(settings, n))) continue;
      if (_rendered[n]?.key != _labelKey(settings, n)) return false;
    }
    return true;
  }

  @override
  void didUpdateWidget(_MessageButtons old) {
    super.didUpdateWidget(old);
    if (!_sameContext(old.templateContext, widget.templateContext)) _scheduleRender();
    // Under SO2R the buttons stay and the keyer moves to the other set,
    // whose style a label may read.
    if (old.keyer.radio != widget.keyer.radio) _onSettings();
  }

  /// PanelRenderContext is rebuilt on every view build and has no equality
  /// of its own, so this looks at what a label could actually read: the
  /// draft (one object per debounced draft change) and the operation.
  static bool _sameContext(PanelRenderContext? a, PanelRenderContext? b) {
    if (identical(a, b)) return true;
    if (a == null || b == null) return false;
    return identical(a.qso, b.qso) && identical(a.operation, b.operation) && a.qsoCount == b.qsoCount;
  }

  @override
  void dispose() {
    widget.services.settings.removeListener(_onSettings);
    widget.services.cat.styleChanges.removeListener(_onSettings);
    _debounce?.cancel();
    super.dispose();
  }

  void _scheduleRender() {
    _debounce?.cancel();
    _debounce = Timer(cwLabelRenderDelay, _render);
  }

  Future<void> _render() async {
    final ctx = widget.templateContext;
    if (ctx == null) return;
    final settings = widget.services.settings;
    final generation = ++_renderGeneration;
    // Every templated label in ONE crossing of the bridge, not one each.
    final numbers = <int>[];
    final labels = <String>[];
    final keys = <String>[];
    for (var n = 1; n <= SettingsService.cwMessageCount; n++) {
      final label = _labelTemplate(settings, n);
      if (!_isTemplate(label)) continue;
      numbers.add(n);
      labels.add(label);
      keys.add(_labelKey(settings, n));
    }
    if (labels.isEmpty) return;
    List<({String? text, String? error})>? rendered;
    try {
      rendered = await widget.services.extensions.renderTemplates(
        labels,
        operation: ctx.operation == null ? null : operationHookArgs(ctx.operation!),
        qso: ctx.qso,
        qsoCount: ctx.qsoCount,
        keyer: {'messages': settings.activeCwMessageSet.messages, 'opStyle': ?widget.services.cat.trackedStyleOf(widget.keyer.radio)?.value},
      );
    } catch (e, st) {
      // A hook timeout or a dead runtime: the labels show as written until
      // the next draft pause tries again.
      ErrorReportingService.report(e, st, context: 'cw:render-labels');
    }
    // A newer render was scheduled while this one was on the bridge; its
    // answers are for a draft that has moved on.
    if (!mounted || generation != _renderGeneration) return;
    final results = <int, ({String key, String text})>{};
    for (var i = 0; i < numbers.length; i++) {
      // A label that does not parse (`error`) shows as written — the
      // operator's own typo, visible where they will fix it.
      final text = rendered != null && i < rendered.length ? rendered[i].text : null;
      results[numbers[i]] = (key: keys[i], text: (text ?? labels[i]).trim());
    }
    setState(() {
      _rendered
        ..clear()
        ..addAll(results);
      _renderedFor = ctx;
    });
  }

  /// The operator's label as it reads — rendered, for a template — and
  /// empty for none, or one that renders to nothing.
  String _shownLabel(int n) {
    final settings = widget.services.settings;
    final label = _labelTemplate(settings, n);
    if (!_isTemplate(label)) return label;
    final rendered = _rendered[n];
    return rendered != null && rendered.key == _labelKey(settings, n) ? rendered.text : '';
  }

  /// [_shownLabel]; [key] for a message with none; nothing for no message
  /// and no label.
  String _labelFor(int n, String key) {
    final label = _shownLabel(n);
    if (label.isNotEmpty) return label;
    return widget.services.settings.cwMessage(n).trim().isEmpty ? '' : key;
  }

  @override
  Widget build(BuildContext context) {
    final services = widget.services;
    final settings = services.settings;
    final m = context.t.settings.radio.cwMessages;
    return ListenableBuilder(
      listenable: Listenable.merge([settings, services.cat, services.cat.enterSends, services.cat.runningB, ?widget.esmFacts]),
      builder: (context, _) {
        // Nothing to key CW with at all, connected or not — say so where the
        // buttons would be, rather than drawing buttons that can never work.
        if (!widget.keyer.designatedKeyIsKeyer) return _NotSupported(text: context.t.settings.station.keyerNotSupported);
        final enabled = widget.keyer.canKeyCw && widget.onSendMessage != null;
        final next = enabled ? _esmNext(services.cat, widget.keyer.radio, widget.esmFacts?.value) : (keys: const <int>{}, logs: null);
        // Hidden, at its size, until the templated labels are rendered: which
        // buttons show, and what they say, waits on what the labels read.
        return Visibility(
          visible: widget.templateContext == null || _rendersCurrent,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: _ButtonScroll(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Up to the last message with anything in it, one with nothing
                // to send disabled: a gap that closed up would move every
                // button after it as it was written.
                for (
                  var n = 1;
                  n <= _lastDefined(SettingsService.cwMessageCount, (n) => settings.cwMessage(n).trim().isNotEmpty || _shownLabel(n).isNotEmpty);
                  n++
                )
                  _MessageButton(
                    n: n,
                    label: _labelFor(n, m.key(n: n)),
                    enabled: enabled && settings.cwMessage(n).trim().isNotEmpty,
                    next: next,
                    repeats: n == 1 && settings.cwRepeatDelay > Duration.zero,
                    onTap: () => widget.onSendMessage!(n),
                    onEdit: () => showCwMessageDialog(context, services, n),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// One message's button: its number, the repeat mark on message 1, its
/// label, and the submit icon when the next Enter logs after it. Outlined
/// in the chips' accent rather than filled — these ACT, the pill only shows
/// — with the label in the text colour other buttons use. What the next
/// Enter keys gets a faint wash of the accent and a heavier outline.
class _MessageButton extends StatelessWidget {
  final int n;
  final String label;
  final bool enabled;
  final ({Set<int> keys, int? logs}) next;
  final bool repeats;
  final VoidCallback onTap;

  /// Opens the message's own dialog — a long press, or a right click —
  /// whether or not it can be sent right now: a message is fixed before the
  /// radio that sends it is back.
  final VoidCallback onEdit;

  const _MessageButton({
    required this.n,
    required this.label,
    required this.enabled,
    required this.next,
    required this.repeats,
    required this.onTap,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final logging = LoggingColors.fromTheme(theme);
    var color = logging.accent;
    var textColor = theme.colorScheme.onSurface;
    if (!enabled) {
      color = color.withValues(alpha: 0.5);
      textColor = textColor.withValues(alpha: 0.5);
    }
    final borderRadius = BorderRadius.circular(8);
    final esm = enabled && next.keys.contains(n);
    return Padding(
      padding: const EdgeInsets.only(right: Space.sm),
      child: Material(
        color: esm ? logging.accent.withValues(alpha: 0.18) : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(color: color, width: esm ? 2 : 1),
        ),
        child: InkWell(
          borderRadius: borderRadius,
          onTap: enabled ? onTap : null,
          onLongPress: onEdit,
          onSecondaryTap: onEdit,
          mouseCursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(cwMessageNumberIcons[n - 1], size: 14, color: textColor),
                // Only on 1, because only 1 repeats — the icon beside its
                // number is where an operator sees that a CQ they press will
                // keep going.
                if (repeats) ...[const SizedBox(width: Space.xxs), Icon(MdiIcons.repeat, size: 14, color: textColor)],
                if (label.isNotEmpty) ...[
                  const SizedBox(width: Space.xs),
                  Text(
                    label,
                    style: TextStyle(fontFamily: 'RobotoCondensed', fontSize: 11, fontWeight: FontWeight.w500, color: textColor),
                  ),
                ],
                // The submit button's icon: this Enter logs too.
                if (enabled && next.logs == n) ...[const SizedBox(width: Space.xs), Icon(MdiIcons.upload, size: 14, color: textColor)],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Keyboard mode's field over the message buttons: at the buttons' width,
/// short of [endGap], so what follows them stays where it is, and as tall
/// as the taller of the two and [minHeight] — the room every open panel
/// keeps for one text field — with both centred in that height.
///
/// Neither child alone can size it. Sized by the buttons, which are shorter
/// than a field, the field's label runs into its text; held to [minHeight],
/// which is a field's height only at the normal text size, a larger text
/// size cuts the field at its top and bottom. And a text field takes all the
/// width it is offered, so it cannot be the one that sets the width.
class _OverButtons extends MultiChildRenderObjectWidget {
  final double minHeight;
  final double endGap;

  _OverButtons({required Widget buttons, required Widget field, required this.minHeight, required this.endGap}) : super(children: [buttons, field]);

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderOverButtons(minHeight, endGap);

  @override
  void updateRenderObject(BuildContext context, _RenderOverButtons renderObject) {
    renderObject
      ..minHeight = minHeight
      ..endGap = endGap;
  }
}

class _OverButtonsParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderOverButtons extends RenderBox
    with ContainerRenderObjectMixin<RenderBox, _OverButtonsParentData>, RenderBoxContainerDefaultsMixin<RenderBox, _OverButtonsParentData> {
  _RenderOverButtons(this._minHeight, this._endGap);

  double _minHeight;
  set minHeight(double value) {
    if (value == _minHeight) return;
    _minHeight = value;
    markNeedsLayout();
  }

  double _endGap;
  set endGap(double value) {
    if (value == _endGap) return;
    _endGap = value;
    markNeedsLayout();
  }

  RenderBox get _buttons => firstChild!;
  RenderBox get _field => childAfter(firstChild!)!;

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _OverButtonsParentData) child.parentData = _OverButtonsParentData();
  }

  BoxConstraints _fieldConstraints(double width, BoxConstraints constraints) {
    final fieldWidth = (width - _endGap).clamp(0.0, double.infinity);
    return BoxConstraints(minWidth: fieldWidth, maxWidth: fieldWidth, maxHeight: constraints.maxHeight);
  }

  Size _sizeFor(BoxConstraints constraints, Size buttons, Size field) =>
      constraints.constrain(Size(buttons.width, [_minHeight, buttons.height, field.height].reduce((a, b) => a > b ? a : b)));

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final buttons = _buttons.getDryLayout(constraints.loosen());
    final width = constraints.constrainWidth(buttons.width);
    return _sizeFor(constraints, buttons, _field.getDryLayout(_fieldConstraints(width, constraints)));
  }

  @override
  void performLayout() {
    _buttons.layout(constraints.loosen(), parentUsesSize: true);
    final width = constraints.constrainWidth(_buttons.size.width);
    _field.layout(_fieldConstraints(width, constraints), parentUsesSize: true);
    size = _sizeFor(constraints, _buttons.size, _field.size);
    for (final child in [_buttons, _field]) {
      (child.parentData! as _OverButtonsParentData).offset = Offset(0, (size.height - child.size.height) / 2);
    }
  }

  @override
  double computeMinIntrinsicWidth(double height) => _buttons.getMinIntrinsicWidth(height);

  @override
  double computeMaxIntrinsicWidth(double height) => _buttons.getMaxIntrinsicWidth(height);

  @override
  double computeMinIntrinsicHeight(double width) =>
      [_minHeight, _buttons.getMinIntrinsicHeight(width), _field.getMinIntrinsicHeight(width - _endGap)].reduce((a, b) => a > b ? a : b);

  @override
  double computeMaxIntrinsicHeight(double width) =>
      [_minHeight, _buttons.getMaxIntrinsicHeight(width), _field.getMaxIntrinsicHeight(width - _endGap)].reduce((a, b) => a > b ? a : b);

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) => defaultHitTestChildren(result, position: position);
}

/// A row of message buttons, scrolled sideways by dragging it with a mouse
/// as well as a finger or trackpad: the strip's chips scroll the same way,
/// and a desk without a horizontal wheel has no other way along the row.
class _ButtonScroll extends StatelessWidget {
  final Widget child;

  const _ButtonScroll({required this.child});

  @override
  Widget build(BuildContext context) => ScrollConfiguration(
    behavior: ScrollConfiguration.of(context).copyWith(dragDevices: PointerDeviceKind.values.toSet(), scrollbars: false),
    child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: child),
  );
}

/// The highest of 1..[count] that [defined], 0 for none.
int _lastDefined(int count, bool Function(int n) defined) {
  for (var n = count; n >= 1; n--) {
    if (defined(n)) return n;
  }
  return 0;
}

/// Message 1's repeat, on or off — the keyer's own, CW's or Phone's. Lit
/// while on; the cooldown is set in the messages dialog.
class _RepeatButton extends StatelessWidget {
  final HaLoServices services;
  final bool phone;

  const _RepeatButton({required this.services, required this.phone});

  @override
  Widget build(BuildContext context) {
    final settings = services.settings;
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final on = phone ? settings.voiceRepeat : settings.cwRepeat;
        return IconButton(
          icon: Icon(
            on ? MdiIcons.repeat : MdiIcons.repeatOff,
            size: 18,
            color: theme.colorScheme.onSurface,
            semanticLabel: context.t.settings.radio.cwMessages.repeat,
          ),
          isSelected: on,
          visualDensity: VisualDensity.compact,
          onPressed: () {
            // Off ends a chain already counting down.
            if (on) {
              for (final radio in ['A', 'B']) {
                services.cat.keyer(radio).cancelKeyerRepeat();
              }
            }
            unawaited(phone ? settings.setVoiceRepeat(!on) : settings.setCwRepeat(!on));
          },
        );
      },
    );
  }
}

/// Whether memory [n] holds audio, as far as the app can tell: a recording
/// on this computer, or a memory the radio lists, has a length; a radio that
/// says nothing about its memories may hold any of them; a message said from
/// the operator's words is made as it plays.
bool _voiceRecorded(RadioKeyer keyer, int n) =>
    !(keyer.voiceMessagesFromComputer || keyer.voiceMessagesNamedOnRadio) || keyer.voiceMessageDuration(n) > 0 || keyer.voiceMessageVoiced(n);

/// Memory [n]'s label; [key] for one recorded with none; nothing for neither.
String _voiceLabel(RadioKeyer keyer, int n, String key) {
  final label = keyer.voiceMessageShownLabel(n).trim();
  if (label.isNotEmpty) return label;
  return _voiceRecorded(keyer, n) ? key : '';
}

/// Where the message buttons would be, when the radio in use cannot send
/// them: in the buttons' own dimmed accent, so it reads as their absence.
class _NotSupported extends StatelessWidget {
  final String text;

  const _NotSupported({required this.text});

  @override
  Widget build(BuildContext context) => Text(
    text,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(fontFamily: 'RobotoCondensed', fontSize: 11, color: LoggingColors.of(context).accent.withValues(alpha: 0.5)),
  );
}

/// While nothing is playing, in a Phone mode: one outlined button per voice
/// memory of the radio — the function keys for a mouse or a finger — with
/// its label, or its key when it has none. Without a radio that can play,
/// the memories that have a label, disabled: the names the operator set are
/// worth seeing before the rig is on.
class _VoiceButtons extends StatelessWidget {
  final HaLoServices services;
  final RadioKeyer keyer;
  final ValueListenable<EsmFacts?>? esmFacts;

  const _VoiceButtons({required this.services, required this.keyer, required this.esmFacts});

  @override
  Widget build(BuildContext context) {
    final settings = services.settings;
    final cat = services.cat;
    final m = context.t.settings.radio.voiceMessages;
    return ListenableBuilder(
      listenable: Listenable.merge([settings, cat, cat.enterSends, cat.runningB, ?esmFacts]),
      builder: (context, _) {
        // A radio with no voice memories to play — see the CW buttons.
        if (!keyer.radio1HasVoiceMemories) {
          return _NotSupported(text: keyer.phoneKeyingOff ? context.t.settings.station.phoneKeyingOff : context.t.settings.station.keyerNotSupported);
        }
        final enabled = keyer.canPlayVoice;
        final next = enabled ? _esmNext(cat, keyer.radio, esmFacts?.value, phone: true) : (keys: const <int>{}, logs: null);
        final count = enabled ? keyer.voiceMemoryCount : SettingsService.voiceMessageCount;
        return _ButtonScroll(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Up to the last memory recorded or named, one with nothing
              // recorded disabled — see the CW buttons.
              for (var n = 1; n <= _lastDefined(count, (n) => _voiceRecorded(keyer, n) || keyer.voiceMessageLabel(n).trim().isNotEmpty); n++)
                _MessageButton(
                  n: n,
                  label: _voiceLabel(keyer, n, m.key(n: n)),
                  enabled: enabled && _voiceRecorded(keyer, n),
                  next: next,
                  repeats: n == 1 && settings.voiceRepeatDelay > Duration.zero,
                  onTap: () {
                    if (keyerOrSay(context, services, keyer, () => keyer.canPlayVoice)) keyer.queueVoiceMemory(n);
                  },
                  onEdit: () => showVoiceMessageDialog(context, services, n, radio: keyer.radio),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Enter Sends Messages, and which side of the exchange it plays: a tap
/// steps Off → Run → S&P → Off, the states an operator moves between
/// mid-contest without looking away from the call field for long. Shown for
/// either keyer — ESM plays voice memories in Phone the way it keys messages
/// in CW (docs/design/logging-fields.md § Enter Sends Messages). Under SO2R
/// its Run / S&P is the radio of the set the operator is in. Run / S&P is
/// the set's operating style, which outlives ESM: switching ESM off leaves
/// it at S&P. Switching it on sets Run because the cycle is the pill's
/// whole promise — coming on in S&P would make S&P → Off → S&P a loop that
/// never reaches Run. The ESM command and the dialogs' switch, which say
/// nothing about a side, leave the style alone.
class _EnterSendsPill extends StatelessWidget {
  final CatService cat;

  /// Whose Run / S&P it steps, `A` or `B`.
  final String radio;

  const _EnterSendsPill({required this.cat, required this.radio});

  void _step() {
    final esm = cat.enterSends.value;
    if (!esm.on) {
      cat.pickRunning(radio, true);
      cat.setEnterSends(on: true);
    } else if (cat.isRunning(radio)) {
      cat.pickRunning(radio, false);
    } else {
      cat.setEnterSends(on: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final logging = LoggingColors.fromTheme(theme);
    final borderRadius = BorderRadius.circular(8);
    final strings = context.t.settings.radio.enterSends;
    return ListenableBuilder(
      listenable: Listenable.merge([cat.enterSends, cat.runningB]),
      builder: (context, _) {
        final esm = cat.enterSends.value;
        final label = !esm.on
            ? strings.pillOff
            : cat.isRunning(radio)
            ? strings.pillRun
            : strings.pillSp;
        var foreground = logging.text;
        var background = logging.chip;
        if (!esm.on) {
          foreground = foreground.withValues(alpha: 0.5);
          background = background.withValues(alpha: 0.5);
        }
        return Semantics(
          button: true,
          label: strings.semantics(state: label),
          excludeSemantics: true,
          child: Material(
            color: background,
            borderRadius: borderRadius,
            child: InkWell(
              borderRadius: borderRadius,
              onTap: _step,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.xs),
                child: Text(
                  label,
                  style: TextStyle(fontFamily: 'RobotoCondensed', fontSize: 11, fontWeight: FontWeight.w500, color: foreground),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CwProgressView extends StatefulWidget {
  final CwSendProgress progress;
  final RadioKeyer keyer;

  const _CwProgressView({super.key, required this.progress, required this.keyer});

  @override
  State<_CwProgressView> createState() => _CwProgressViewState();
}

class _CwProgressViewState extends State<_CwProgressView> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      // A message of control characters alone (a K4's lone EOT) is timed
      // at zero, which the controller refuses.
      duration: widget.progress.total > Duration.zero ? widget.progress.total : const Duration(milliseconds: 1),
    );
    // A keyer that reports what it keyed needs no estimate running.
    if (widget.progress.sentCount == null) _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.progress;
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium ?? const TextStyle();
    final color = style.color ?? theme.colorScheme.onSurface;
    return Semantics(
      label: context.t.commands.cwSending(text: progress.text),
      liveRegion: true,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            // What the keyer reported when it reports (a Winkeyer echoes each
            // character), the estimate otherwise.
            final reported = progress.sentCount;
            final sent = reported ?? progress.sentAt(progress.total * _controller.value);
            final fraction = reported == null ? _controller.value : (progress.text.isEmpty ? 1.0 : reported / progress.text.length);
            // The text sizes the stack, and the bar is positioned across
            // its full width — so the bar is exactly as wide as the message
            // above it, and no wider under a short one. (An IntrinsicWidth
            // cannot do this: the bar's fill has no intrinsic width at all.)
            // What waits behind it follows in the row, outside the bar: the
            // bar paces THIS message, and a queued one has no timeline yet.
            final current = Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: lineBarBelowText),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        // Sent characters at full weight, the rest faded: the
                        // boundary between them is the cursor.
                        TextSpan(
                          text: progress.text.substring(0, sent),
                          style: style.copyWith(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: progress.text.substring(sent),
                          style: style.copyWith(color: color.withValues(alpha: 0.55)),
                        ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: Space.xxs,
                  child: Stack(
                    children: [
                      Container(color: color.withValues(alpha: 0.25)),
                      FractionallySizedBox(
                        widthFactor: fraction,
                        child: Container(color: color),
                      ),
                    ],
                  ),
                ),
              ],
            );
            // Tapping the message keying stops it and everything behind it
            // (Esc's other form); tapping a queued one drops only that one.
            // As wide as what it shows, and no wider: the FYI area's other
            // items follow it on the line.
            return Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: widget.keyer.stopCw, child: current),
                ),
                // Outside `current`, like the queue behind it and for the
                // same reason: the bar is as wide as the message it paces,
                // and an icon inside that stack would stretch it past the
                // text. Armed, not merely configured — this says THIS
                // message goes again, which is only ever message 1.
                if (widget.keyer.keyerRepeating)
                  Padding(
                    padding: const EdgeInsets.only(left: Space.xs, bottom: lineBarBelowText),
                    child: Icon(MdiIcons.repeat, size: 14, color: color.withValues(alpha: 0.55)),
                  ),
                if (progress.pending.isNotEmpty)
                  Flexible(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: lineBarBelowText),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final (index, text) in progress.pending.indexed)
                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () => widget.keyer.dropQueuedCw(progress.pendingIds[index]),
                                child: Text(' · $text', style: style.copyWith(color: color.withValues(alpha: 0.4)), maxLines: 1, softWrap: false),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The countdown to message 1 going again, in the shape of the message
/// going out ([_VoiceActivityView]): a return arrow where the play icon
/// stands, then what will go again — named as it was shown going out — and
/// the repeat icon, under a bar that EMPTIES rather than fills: the wait is
/// running out, not building up, and the two read differently at a glance.
/// The buttons stand down for the wait the same way they do for a message
/// on the air. Tapping it ends the repeats, the same way tapping a message
/// keying stops it.
class _CwRepeatView extends StatefulWidget {
  final KeyerRepeatWait wait;
  final RadioKeyer keyer;

  /// The memory that last played ([KeyerLineModel.lastPlayed]), for a voice
  /// repeat to read as it went out.
  final VoiceActivity? lastPlayed;

  const _CwRepeatView({super.key, required this.wait, required this.keyer, this.lastPlayed});

  @override
  State<_CwRepeatView> createState() => _CwRepeatViewState();
}

class _CwRepeatViewState extends State<_CwRepeatView> with SingleTickerProviderStateMixin {
  /// What is waiting to go again, as the line showed it going out: the
  /// message for CW; for voice, the words the memory was made from, or its
  /// label, "Message 3" for one with none. Resolved here rather than stored
  /// on the wait, since a label the operator renames mid-chain should read
  /// as its new name.
  String _text(BuildContext context) {
    final memory = widget.wait.memory;
    // As the queue keys it, and the line showed it keying.
    if (memory == null) return sanitizeCwText(widget.wait.text, alphabet: widget.keyer.cwAlphabet);
    if (widget.lastPlayed case VoiceActivity(memory: final played, :final script?) when played == memory) return script.text;
    return voiceMessageLabelFor(widget.keyer, memory, context.t.settings.radio.voiceMessages.message(n: memory));
  }

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.wait.delay)..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium ?? const TextStyle();
    final color = style.color ?? theme.colorScheme.onSurface;
    return Semantics(
      label: context.t.settings.radio.cwMessages.repeatWait,
      liveRegion: true,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.keyer.cancelKeyerRepeat,
          // The bar is as wide as the row above it and no wider, as the
          // voice message's is — the stack takes its width from the row.
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: lineBarBelowText),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(MdiIcons.keyboardReturn, size: 16, color: color),
                    const SizedBox(width: Space.xs),
                    Flexible(
                      child: Text(
                        _text(context),
                        style: style.copyWith(color: color.withValues(alpha: 0.55)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        softWrap: false,
                      ),
                    ),
                    const SizedBox(width: Space.xs),
                    // At full strength while the message itself is faded:
                    // nothing is on the air, and the icons are what still
                    // say what happens next.
                    Icon(MdiIcons.repeat, size: 14, color: color),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: Space.xxs,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => Stack(
                    children: [
                      Container(color: color.withValues(alpha: 0.25)),
                      FractionallySizedBox(
                        widthFactor: 1 - _controller.value,
                        child: Container(color: color.withValues(alpha: 0.55)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Whether [keyer] can do what [can] asks — saying so when SO2R's Radio B's
/// cannot: a key from set B never falls back to radio A, and its refusal is
/// not the silence of a station with no keyer at all, so a key handler
/// claims the key exactly when [RadioKeyer.radio] is `B`. Either radio says
/// why when its radio would key somewhere else ([RadioKeyer.cannotTransmit]):
/// a radio connected and answering that keys nothing looks broken otherwise.
bool keyerOrSay(BuildContext context, HaLoServices services, RadioKeyer keyer, bool Function() can) {
  if (can()) return true;
  if (keyer.cannotTransmit case final reason?) {
    services.statusBar.showNotice(key: 'cannot-transmit', icon: 'alert-circle-outline', text: reason, persist: false);
  } else if (keyer.radio == 'B') {
    services.statusBar.showNotice(
      key: 'so2r-cannot-key',
      icon: 'alert-circle-outline',
      text: services.cat.radio2 == null ? context.t.commands.so2rNoRadioB : context.t.commands.so2rRadioCannotKey(radio: 'B'),
      persist: false,
    );
  }
  return false;
}

/// [keyerOrSay] for CW, which also says when the radio would sound it in its
/// sidetone only ([RadioKeyer.cwSidetoneOnly]) — said, and sent anyway: PTT
/// held on the radio still puts it on the air.
bool cwKeyerOrSay(BuildContext context, HaLoServices services, RadioKeyer keyer) {
  if (!keyerOrSay(context, services, keyer, () => keyer.canKeyCw)) return false;
  if (keyer.cwSidetoneOnly case final reason?) {
    services.statusBar.showNotice(key: 'cw-sidetone-only', icon: 'alert-circle-outline', text: reason, persist: false);
  }
  return true;
}

/// A message or memory waiting for the other SO2R radio to fall quiet
/// ([RadioKeyer.waiting]), in the message's place: under an indeterminate
/// bar, since how long the other radio has left to send is not something
/// this one can know — unlike a repeat's own wait, which counts down.
class _WaitingView extends StatelessWidget {
  final WaitingSend send;
  final RadioKeyer keyer;

  const _WaitingView({required this.send, required this.keyer});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.bodyMedium ?? const TextStyle();
    final color = style.color ?? theme.colorScheme.onSurface;
    final memory = send.memory;
    final text = memory == null ? send.text ?? '' : voiceMessageLabelFor(keyer, memory, context.t.settings.radio.voiceMessages.message(n: memory));
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: lineBarBelowText),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  text,
                  style: style.copyWith(fontWeight: FontWeight.bold, color: color.withValues(alpha: 0.7)),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  softWrap: false,
                ),
              ),
              if (send.repeat) ...[const SizedBox(width: Space.xs), Icon(MdiIcons.repeat, size: 14, color: color.withValues(alpha: 0.55))],
              // The memories held to follow it in the same turn, faded as a
              // queue behind a memory playing is.
              for (final n in send.then)
                Flexible(
                  child: Text(
                    ' · ${voiceMessageLabelFor(keyer, n, context.t.settings.radio.voiceMessages.message(n: n))}',
                    style: style.copyWith(color: color.withValues(alpha: 0.4)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    softWrap: false,
                  ),
                ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: Space.xxs,
          child: LinearProgressIndicator(minHeight: Space.xxs, backgroundColor: color.withValues(alpha: 0.25), color: color),
        ),
      ],
    );
  }
}
