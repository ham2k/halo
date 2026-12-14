// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keyer keys of a view that logs — the Operation view and Chasing: the
// messages (F1-F8 and ⌥1-⌥8 unless rebound), Enter Sends Messages, PTT, the
// style toggle, and rendering a message against the draft contact.

import 'dart:async';

import 'package:flutter/services.dart' show HardwareKeyboard, KeyDownEvent, KeyEvent, LogicalKeyboardKey;
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/cat/cat_service.dart' show RadioKeyer;
import '../services/cat/computer_voice_keyer.dart' show ComputerVoiceProblem, VoicedMessageRefused;
import '../services/cat/voiced_words.dart' show VoiceTemplateRender;
import '../services/error_reporting_service.dart';
import '../services/extensions/extension_service.dart' show TemplateError;
import '../services/halo_services.dart';
import '../services/panel_service.dart' show operationHookArgs;
import '../services/settings_service.dart';
import 'app_shell/system_back.dart';
import 'dock_host.dart';
import 'keyer_area.dart' show cwKeyerOrSay, keyerOrSay;
import 'tester_overlay.dart' show testerOverlayCovering;
import 'voice_messages_dialog.dart' show computerVoiceProblemText;

/// The keyer keys, for a view hosting a logging panel. The host calls
/// [attachKeying] while it is the view the operator logs in and
/// [detachKeying] when it stops being that, keeps [latestDraftQso] current
/// from its panel's `onQsoChanged` while [keysAgainstDraft], and hands the
/// panel [sendCwMessageFromArea], [sendEsmMessages], [keyingSuperMode] and
/// [cqRequest].
mixin KeyingHost<T extends StatefulWidget> on State<T>, DockHost<T> {
  HaLoServices get _services => dockServices;

  /// Between [attachKeying] and [detachKeying]. A host that stays mounted out
  /// of sight (Chasing, behind another Home destination) is no longer one the
  /// operator logs in, and `mounted` alone keeps its CQ repeating there.
  bool _keyingAttached = false;

  /// Starts answering the keyer keys, the message keys from other controllers,
  /// PTT and the system back, and lends the voiced words this view's draft.
  /// Every handler also checks this view's route is the front-most one.
  void attachKeying() {
    _keyingAttached = true;
    // A HardwareKeyboard handler rather than a Shortcuts widget, because the
    // keys must work whichever field has focus, and the main key handler
    // (main.dart) only looks at modified chords.
    HardwareKeyboard.instance.addHandler(_onCwKeyEvent);
    systemBack.addHandler(_onSystemBack);
    _services.cat.messageKeyRequests.addListener(_onMessageKeyRequest);
    _services.cat.pttKeys.addTarget(_pttTarget);
    _services.cat.keyer('A').voicedWords?.attach(_voiceRender, operatorCall: _voiceOperatorCall, refused: _voiceRefused);
  }

  void detachKeying() {
    _keyingAttached = false;
    HardwareKeyboard.instance.removeHandler(_onCwKeyEvent);
    systemBack.removeHandler(_onSystemBack);
    _services.cat.messageKeyRequests.removeListener(_onMessageKeyRequest);
    _services.cat.pttKeys.removeTarget(_pttTarget);
    _services.cat.keyer('A').voicedWords?.detach(_voiceRender);
  }

  /// Whether a key renders against, or is routed by, the draft — so the host
  /// must keep [latestDraftQso] current: `{{ qso.call }}` in a CW message is
  /// rendered against it, and a voice keyer's MODE is the draft's
  /// ([keyingSuperMode]), so with no draft tracked F1 in SSB would fall
  /// through to a CW keyer that keys nothing, silently.
  bool get keysAgainstDraft => _cwMessagesConfigured || _phoneKeyingPossible;

  /// Whether a key could transmit in a Phone mode — a function key playing a
  /// voice memory, or ['] keying PTT — so the draft is tracked for
  /// [_keyingPhone]. Read at build; the view rebuilds on the CAT service's
  /// notifications, so a radio connecting takes effect on the next one.
  bool get _phoneKeyingPossible {
    final settings = _services.settings;
    return _services.cat.canPlayVoice || (settings.pttKey && _services.cat.canPtt);
  }

  /// Whether a function key would key anything — the draft is worth
  /// tracking for the messages only with a keyer ([CatService.hasKeyer]) and
  /// a message to key. Not a radio that can key right now: one dropping for a
  /// moment would leave the draft unpublished, and the next message keyed
  /// against the contact before it. Read at build, so a message typed
  /// mid-operation takes effect on the next rebuild.
  bool get _cwMessagesConfigured {
    if (!_services.cat.hasKeyer) return false;
    final settings = _services.settings;
    for (var n = 1; n <= SettingsService.cwMessageCount; n++) {
      if (settings.cwMessage(n).trim().isNotEmpty) return true;
    }
    return false;
  }

  /// The draft as of the last keystroke, set by the host ahead of any
  /// debounce of its own: a message keyed in that pause must carry the call
  /// as typed. Read by [_sendCwMessages] and [keyingSuperMode] only.
  Map<String, dynamic>? latestDraftQso;

  /// Bumped when a message key keys message 1, the CQ, on [radio]'s set —
  /// [LoggingPanel.cqRequest].
  ({int serial, String radio})? cqRequest;

  /// A CQ keyed from its key: the set it went out on starts a new entry
  /// (logging-fields.md § Message 1 keyed from its key). Not a repeat's or
  /// ESM's: a repeat goes out while the operator types a caller's call, and
  /// ESM keys it only with the call empty.
  void _cqKeyed(String radio) => setState(() => cqRequest = (serial: (cqRequest?.serial ?? 0) + 1, radio: radio));

  /// Each radio's last Enter Sends Messages CW send — see [sendEsmMessages].
  /// One per radio: a step on one radio never waits on the other's.
  final _esmSending = <String, Future<void>>{};

  /// Whether the function keys play voice memories rather than key CW:
  /// the draft's mode is Phone. From the LATEST draft, and handed to the
  /// keyer area as a value, so the keys and the strip answer from one
  /// snapshot — the strip's rebuild still waits for the debounce, but a
  /// build never disagrees with the keys about which keyer it is. Before the
  /// view has heard a draft, the operator's radio's mode, which is what a
  /// fresh draft takes: turning PTT on mid-operation publishes nothing new to
  /// hear.
  bool get _keyingPhone => keyingSuperMode == 'Phone';

  /// The draft's super-mode, from the same snapshot: the logging panel reads
  /// Phone from it as these keys do, and Digital to disable the keyer's pill.
  String? get keyingSuperMode {
    final vfo = _services.radio.vfo(_services.cat.operatorRadio == 'B' ? 'vfoB' : 'vfoA');
    return superModeForMode((latestDraftQso?['mode'] as String?) ?? vfo.mode);
  }

  /// Which radio the PTT key keys from this view (cat_ptt.dart): the
  /// operator's — radio1, or under SO2R the radio of the set they are in —
  /// while this view is in front and the draft is in a Phone mode.
  String? _pttTarget() {
    final services = _services;
    if (!mounted || testerOverlayCovering.value || !(ModalRoute.of(context)?.isCurrent ?? false)) return null;
    if (!services.settings.pttKey) return null;
    if (!_keyingPhone) return null;
    final cat = services.cat;
    if (!keyerOrSay(context, services, cat.operatorKeyer, () => cat.operatorKeyer.canPtt)) return null;
    return cat.operatorRadio == 'B' ? cat.radio2 : cat.localRadio1;
  }

  /// The message keys (F1-F8 and ⌥1-⌥8 unless rebound) key the matching CW
  /// message through the operator's radio's key — or, while
  /// the draft contact is in a Phone mode, play the matching voice memory
  /// of that radio; Escape stops every message, chain and repeat. Only while
  /// this view is the front-most route — a dialog over it (the message
  /// editors included) owns the keyboard — and only with a radio that can
  /// key (or play), so on a station without one the keys stay free for
  /// whatever else wants them.
  bool _onCwKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (testerOverlayCovering.value) return false;
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
    final services = _services;
    // Not the keyer's: what the operator hears is the SO2R switcher's, and
    // the key stays free while no switcher is switching.
    if (keyBindings.value.claim(so2rStereoCommandId, event) != null && services.cat.toggleSo2rStereo()) return true;
    // The style is what the next contact records, with or without a keyer
    // (logging-fields.md § Operating style).
    if (keyBindings.value.claim(styleToggleCommandId, event) != null) {
      _toggleStyle();
      return true;
    }
    // A keypress by itself stops nothing: what a call typed over a CQ stops
    // is decided by the callsign field (LoggingSession.onCallTyped), which
    // hears every way a call is entered and not only a hardware key.
    final cat = services.cat;
    // Under SO2R, the radio of the set the operator is in.
    final keyer = cat.operatorKeyer;
    final bindings = keyBindings.value;

    // Keyboard mode on or off. Not ⌘K by default, which is the command
    // dialog's (halo_app.dart).
    if (bindings.claim('keyer.keyboardMode', event) != null) {
      // The CW keyer's alone: nothing keys in a Digital mode either.
      if (_keyingPhone || keyingSuperMode == 'Digital') return false;
      if (!cwKeyerOrSay(context, services, keyer)) return keyer.radio == 'B';
      keyer.toggleKeyboardMode();
      return true;
    }

    if (event.logicalKey == LogicalKeyboardKey.escape) {
      final keyboard = HardwareKeyboard.instance;
      if (keyboard.isMetaPressed || keyboard.isControlPressed || keyboard.isAltPressed) return false;
      // Stops a message from wherever focus is. NOT what keeps the logging
      // fields from also acting on the same keystroke — a handler's answer
      // here never stops the focus tree's dispatch — that is
      // LoggingSession.escapeClaimed, wired in logging_panel.dart. With
      // nothing to stop, Escape keeps its usual meaning. Ahead of the
      // capability gate below, and for either keyer whatever the mode: a CW
      // message keyed just before the draft went to SSB is still the one
      // to stop, on a station whose radio plays no voice at all.
      return cat.stopKeying();
    }
    // Escape's job, on a key of the operator's choosing. Unlike Escape it is
    // taken even with nothing to stop: it has no other meaning to fall back to.
    if (bindings.claim(keyerStopCommandId, event) != null) {
      cat.stopKeying();
      return true;
    }

    int? n;
    for (var i = 1; i <= SettingsService.cwMessageCount; i++) {
      final chord = bindings.match('keyer.message$i', event);
      if (chord == null) continue;
      // Not where a field takes the character: on a Spanish, Nordic or German
      // Mac layout ⌥2 is how '@' is typed, and ⌥5-⌥8 are '[' ']' '|' '{' — a
      // note would key a message in their place.
      if (bindings.yieldsToField('keyer.message$i', chord, event)) return false;
      n = i;
      break;
    }

    if (n == null) return false;
    return _keyMessage(n);
  }

  /// A system back stops what Escape stops before it leaves this view: many
  /// tablet keyboards send Back from their Escape key, and the Navigator's
  /// answer to it is closing this view with the message still keying. With
  /// nothing to stop, the back goes on to the Navigator.
  bool _onSystemBack() {
    if (testerOverlayCovering.value) return false;
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
    return _services.cat.stopKeying();
  }

  /// Run ↔ S&P for the set the operator is in. Silent: a key pressed
  /// mid-pileup puts nothing on the status bar — unless the styles are never
  /// tracked, where a change nothing shows or records would leave the key
  /// looking dead.
  void _toggleStyle() {
    final services = _services;
    if (!services.cat.toggleStyle(services.cat.operatorRadio)) {
      services.statusBar.showNotice(key: 'opStyle', icon: 'run', text: t.commands.opStyleTrackingOff, persist: false);
    }
  }

  /// Message [n] from a function key that is not the keyboard's — a MIDI
  /// controller's (CatKeying.messageKeyRequests). Only while this view is in
  /// front, as the keyboard's F-keys are: the message renders against ITS
  /// draft.
  void _onMessageKeyRequest() {
    final request = _services.cat.messageKeyRequests.value;
    if (request == null || testerOverlayCovering.value) return;
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    _keyMessage(request.message);
  }

  /// What a message key [n] does, wherever it was pressed; whether it claimed
  /// the key.
  bool _keyMessage(int n) {
    final services = _services;
    final cat = services.cat;
    final keyer = cat.operatorKeyer;
    // Nothing keys in a Digital mode, where the keyer's pill is disabled too:
    // the key stays free, as one past the radio's last memory does.
    if (keyingSuperMode == 'Digital') return false;
    // Message 1 over its own repeat is the CQ already going out (cat.md §
    // Message 1 can repeat): taken, and nothing done. Sent, it ends the chain
    // and starts another; and it is no new CQ to start a new entry for.
    if (n == 1 && keyer.keyerRepeatActive.value) return true;
    // The DRAFT's mode decides — [_keyingPhone], the same answer the keyer
    // area is built with: the message is for the contact being logged,
    // whatever the rig sits in. Under SO2R, on the radio of the set the
    // operator is in, which takes its turn on the air with the other one
    // (docs/design/cat.md § Radio B, for SO2R).
    final phone = _keyingPhone;
    if (phone) {
      // A recording is not interrupted by a play: the dialog disables its
      // buttons while one runs, and a key must not do what a button cannot
      // — on a K4 the recording would be lost unsaved.
      if (keyer.voiceActivity.value?.recording ?? false) return true;
      // A key past the radio's last memory keys nothing, and stays free.
      if (keyer.canPlayVoice && n > keyer.voiceMemoryCount) return false;
      if (!keyerOrSay(context, services, keyer, () => keyer.canPlayVoice)) return keyer.radio == 'B';
      // Behind what the radio is playing, as CW queues on the key.
      keyer.cancelKeyerRepeat();
      keyer.queueVoiceMemory(n);
      if (n == 1) _cqKeyed(keyer.radio);
      return true;
    }
    final template = services.settings.cwMessage(n);
    if (template.trim().isEmpty) return false;
    if (!cwKeyerOrSay(context, services, keyer)) return keyer.radio == 'B';
    _endChainsForKey(keyer);
    unawaited(_sendCwMessages([(n: n, template: template)], radio: keyer.radio, pressed: services.cat.keyMark));
    if (n == 1) _cqKeyed(keyer.radio);
    return true;
  }

  /// A message key ends whatever repeat or sequence is running on its radio:
  /// another message is the operator moving on, and F1 starts a FRESH chain
  /// with its own five minutes rather than extending the one it lands in.
  /// The other SO2R radio's repeat is left to the turns
  /// ([KeyingStation.clearToSend]).
  void _endChainsForKey(RadioKeyer keyer) {
    keyer.cancelKeyerRepeat();
    keyer.cancelVoiceSequence();
  }

  /// Keys what an Enter picked (logging-fields.md § Enter Sends Messages),
  /// through the keyer the draft's mode picks, as the function keys would.
  /// A slot with nothing in it is skipped rather than refused: a set with no
  /// TU still completes the contact.
  ///
  /// In CW each step keys after the one before it, and a thanks waits for
  /// [logged] too, rendering against the contact as saved, with the entry the
  /// log left behind as `next` (see [EnterSends.send]). Voice keeps one sequence at the keypress: a memory
  /// renders nothing, and a second sequence would cut the first off.
  void sendEsmMessages(String radio, List<EsmMessage> messages, Map<String, dynamic> qso, {Future<EsmLogged?>? logged}) {
    final services = _services;
    final keyer = services.cat.keyer(radio);
    final keys = [for (final message in messages) CwMessageSet.esmKeys[message]!];
    // The operator says the other station's call: no memory can hold it.
    List<int> memories() => [
      for (final n in keys)
        if (n != CwMessageSet.esmKeys[EsmMessage.hisCall] && n <= keyer.voiceMemoryCount) n,
    ];
    final templates = [
      for (final n in keys)
        if (services.settings.cwMessage(n).trim().isNotEmpty) (n: n, template: services.settings.cwMessage(n)),
    ];
    // What a key does before it sends, for an Enter that never passed
    // through [_onCwKeyEvent] — an on-screen keyboard's: nothing, unless
    // there is something to send on the radio.
    if (superModeForMode(qso['mode'] as String?) == 'Phone') {
      if (keyer.voiceActivity.value?.recording ?? false) return;
      if (!keyerOrSay(context, services, keyer, () => keyer.canPlayVoice && memories().isNotEmpty)) return;
      keyer.cancelKeyerRepeat();
      keyer.cancelVoiceSequence();
      keyer.playVoiceSequence(memories());
      return;
    }
    if (templates.isEmpty) return;
    if (!cwKeyerOrSay(context, services, keyer)) return;
    keyer.cancelKeyerRepeat();
    keyer.cancelVoiceSequence();
    final pressed = services.cat.keyMark;
    // Each step renders its messages one by one, so two Enters close
    // together would otherwise race: a TU rendered while the answer before
    // it is still rendering keys first. A step that logs and thanks is the
    // thanks alone (esmStep); S&P's exchange logs too, but keys unwaited.
    _esmSending[radio] = (_esmSending[radio] ?? Future.value()).then((_) async {
      try {
        if (logged == null || !messages.contains(EsmMessage.thanks)) {
          return await _sendCwMessages(templates, radio: radio, qso: qso, once: true, pressed: pressed);
        }
        // Not [once]: every thanks is the same `TU`, and the one still
        // waiting behind the last exchange belongs to the last contact.
        final after = await logged;
        if (after != null && mounted) await _sendCwMessages(templates, radio: radio, qso: after.qso, next: after.next, pressed: pressed);
      } catch (e, st) {
        // Reported rather than left on the chain, where it would stop every
        // later step from keying at all.
        ErrorReportingService.report(e, st, context: 'cw:esm-send');
      }
    });
  }

  /// The keyer area's message buttons: the same send the function keys make,
  /// on [radio]. [repeat] is a repeat chain's own send — see
  /// [_sendCwMessages].
  void _sendCwMessageNumber(int n, {required String radio, bool repeat = false}) {
    final template = _services.settings.cwMessage(n);
    if (template.trim().isEmpty) return;
    unawaited(_sendCwMessages([(n: n, template: template)], radio: radio, repeat: repeat, pressed: _services.cat.keyMark));
  }

  /// A message other than 1 ends a repeat: the operator has moved on to the
  /// exchange, and message 1 is a CQ nobody wants keyed over it. Called
  /// where a keyer area's buttons arrive, since a tap reaches no key
  /// handler — on that area's radio.
  void sendCwMessageFromArea(int n, String radio) {
    if (_services.settings.cwMessage(n).trim().isEmpty) return;
    final keyer = _services.cat.keyer(radio);
    if (!cwKeyerOrSay(context, _services, keyer)) return;
    if (n != 1) keyer.cancelKeyerRepeat();
    _sendCwMessageNumber(n, radio: radio);
  }

  /// Renders each message's template against the operation and the draft
  /// contact (the same context a panel gets — docs/extensions/templates.md),
  /// then hands the text to [radio]'s keyer. A template that does not parse
  /// is the operator's own typo, shown where they will see it rather than
  /// sent as-is with the braces keyed out in Morse.
  ///
  /// Several messages are keyed as ONE — Enter Sends Messages' "his call,
  /// then the exchange" — so they go out back to back
  /// as a single entry in the queue and the keyer area, not as a message and
  /// a second one waiting behind it. [qso] is the draft to render against
  /// when the caller holds a newer one than [latestDraftQso] (ESM's, taken
  /// at the Enter that may log and wipe it, or the contact just logged).
  /// [next] is the entry up next, only beside a [qso] already logged — see
  /// [EnterSends.send]. Any template failing keys nothing at all: half an
  /// exchange is not an exchange.
  ///
  /// [once] is ESM's: a message already keying or waiting — whoever queued
  /// it — is not queued again, so a second Enter before the first CQ or AGN?
  /// has finished doesn't send it twice. A DIFFERENT message still queues.
  ///
  /// [repeat] is a repeat chain's own send, which keys nothing if the chain
  /// ended while it rendered: an Escape, a tap or a QSY landing in that gap
  /// would otherwise key the CQ anyway and arm a fresh chain behind it.
  ///
  /// [pressed] is [CatService.keyMark] at the keypress: an operator's
  /// message the other SO2R radio was keyed over since keys nothing
  /// ([CatService.keyedOverSince]).
  Future<void> _sendCwMessages(
    List<({int n, String template})> messages, {
    required String radio,
    required int pressed,
    Map<String, dynamic>? qso,
    Map<String, dynamic>? next,
    bool once = false,
    bool repeat = false,
  }) async {
    final services = _services;
    final keyer = services.cat.keyer(radio);
    final ctx = panelRenderContext;
    final parts = <String>[];
    for (final (:n, :template) in messages) {
      String? text;
      String? failure;
      try {
        text = await services.extensions.renderTemplate(
          template,
          operation: ctx.operation == null ? null : operationHookArgs(ctx.operation!),
          qso: qso ?? latestDraftQso ?? ctx.qso,
          next: next,
          qsoCount: ctx.qsoCount,
          keyer: {'messages': services.settings.activeCwMessageSet.messages, 'current': n, 'opStyle': ?services.cat.trackedStyleOf(radio)?.value},
        );
      } on TemplateError catch (e) {
        failure = e.message;
      } catch (e, st) {
        // A hook timeout or a dead runtime — reported, and ALSO said here:
        // the operator pressed a key and nothing keyed, which the console
        // alone would leave them to discover on the air.
        // Told only while mounted: nothing awaits between here and the check
        // below that returns before the notice when the view is gone.
        ErrorReportingService.report(e, st, context: 'cw:render-message', told: mounted);
        failure = ErrorReportingService.messageOf(e);
      }
      // Leaving the view while the render was in flight is leaving the
      // message behind too, and its repeat with it — nothing goes on the air
      // from a view that is gone or out of sight.
      if (!mounted || !_keyingAttached) {
        keyer.cancelKeyerRepeat();
        return;
      }
      if (failure != null) {
        services.statusBar.showNotice(
          key: 'cw-message-$n',
          icon: 'alert-circle-outline',
          text: context.t.commands.cwMessageError(n: n, error: failure),
          persist: false,
        );
        keyer.cancelKeyerRepeat();
        return;
      }
      if (text == null) {
        // No runtime to render with (restarting, or failed to load): a key
        // that keys nothing must not look like a key that worked.
        services.statusBar.showNotice(
          key: 'cw-message-$n',
          icon: 'alert-circle-outline',
          text: context.t.commands.cwMessageNotRendered(n: n),
          persist: false,
        );
        keyer.cancelKeyerRepeat();
        return;
      }
      if (text.trim().isNotEmpty) parts.add(text.trim());
    }
    if (repeat && !keyer.keyerRepeating) return;
    if (!repeat && services.cat.keyedOverSince(radio, pressed)) return;
    final text = parts.join(' ');
    // A chain waits for the message to STOP keying before its next send, so
    // a send that keys nothing — a failed render, a dead runtime, a message
    // that sanitizes away, a radio gone between repeats — would leave it
    // armed with nothing to end it, and the keyer area showing neither
    // buttons nor a countdown.
    if (text.trim().isEmpty) {
      keyer.cancelKeyerRepeat();
      return;
    }
    final progress = once && keyer.cwSending ? keyer.cwProgress.value : null;
    final queued = progress != null && progress.holds(text);
    if (!queued) {
      final sent = keyer.sendCw(text, hasMessageOne: messages.any((m) => m.n == 1), repeat: repeat);
      // Radio B gone between the key and the send: the key keyed nothing,
      // which must not look like a key that worked — as [keyerOrSay] says at
      // the key.
      if (!sent && radio == 'B' && mounted) {
        services.statusBar.showNotice(
          key: 'so2r-cannot-key',
          icon: 'alert-circle-outline',
          text: context.t.commands.so2rRadioCannotKey(radio: 'B'),
          persist: false,
        );
      }
      // Nothing keying or waiting its turn after the send is a message the
      // queue dropped (empty once sanitized), a radio that went away, or a
      // peer yet to report — either way there is no end coming to start the
      // next wait on.
      if (!keyer.cwSending && !keyer.waiting.value.any((send) => send.memory == null)) {
        keyer.cancelKeyerRepeat();
        return;
      }
    }
    // Message 1 only — see SettingsService.cwRepeatDelay. Armed after the
    // send, so the wait starts from the message ENDING rather than from the
    // keypress — and armed for one already queued too: the Enter that found
    // it there cancelled the chain it belonged to.
    final delay = services.settings.cwRepeatDelay;
    if (messages.length == 1 && messages.single.n == 1 && delay > Duration.zero) {
      keyer.armKeyerRepeat(
        delay: delay,
        text: text,
        send: () => _sendCwMessageNumber(1, radio: radio, repeat: true),
      );
    }
    return;
  }

  /// Renders a phone message's template for voiced words (voiced_words.dart):
  /// against the draft, as a CW message is ([_sendCwMessages]). Held once so
  /// detaching finds the same function attaching handed over.
  late final VoiceTemplateRender _voiceRender = _renderVoiceTemplate;

  Future<({String text, String operatorCall})> _renderVoiceTemplate(String template, int n) async {
    final services = _services;
    final ctx = panelRenderContext;
    String? text;
    try {
      text = await services.extensions.renderTemplate(
        template,
        operation: ctx.operation == null ? null : operationHookArgs(ctx.operation!),
        qso: latestDraftQso ?? ctx.qso,
        qsoCount: ctx.qsoCount,
        // The operator's set: the one whose voice keyer plays it.
        keyer: {
          'messages': services.settings.activeCwMessageSet.messages,
          'current': n,
          'opStyle': ?services.cat.trackedStyleOf(services.cat.operatorRadio)?.value,
        },
      );
    } on TemplateError catch (e) {
      throw VoicedMessageRefused(ComputerVoiceProblem.templateFailed, e.message);
    } catch (e, st) {
      // A hook timeout or a dead runtime: carried on the refusal, and
      // reported where it is said — [_voiceRefused], or the message editor.
      throw VoicedMessageRefused(ComputerVoiceProblem.templateFailed, ErrorReportingService.messageOf(e), e, st);
    }
    if (text == null) throw VoicedMessageRefused(ComputerVoiceProblem.templateFailed, t.commands.voiceMessageNotRendered);
    return (text: text, operatorCall: _voiceOperatorCall());
  }

  /// Whose words this view's messages are said in: its operation's operator,
  /// else its station.
  String _voiceOperatorCall() {
    final operation = panelRenderContext.operation;
    if (operation == null) return '';
    final operator = operatorCallFor(operation);
    return operator.isNotEmpty ? operator : operation.stationCall;
  }

  void _voiceRefused(int n, VoicedMessageRefused refusal) {
    if (!mounted) {
      if (refusal.cause != null) ErrorReportingService.report(refusal.cause!, refusal.causeStack, context: 'voice:render-message');
      return;
    }
    final key = 'voice-message-$n', icon = 'alert-circle-outline';
    final text = context.t.commands.voiceMessageError(
      n: n,
      error: computerVoiceProblemText(context, refusal.problem, detail: refusal.detail),
    );
    if (refusal.cause != null) {
      // The notice IS the report's: said once, in these words.
      ErrorReportingService.report(
        refusal.cause!,
        refusal.causeStack,
        context: 'voice:render-message',
        notice: ErrorNotice(_services.statusBar, key: key, text: text, icon: icon, persist: false),
      );
    } else {
      _services.statusBar.showNotice(key: key, icon: icon, text: text, persist: false);
    }
  }
}
