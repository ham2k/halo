// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The RIT and XIT keys — the `radio.rit*`/`xit*` commands — as the Operation and Chasing views
// hear them (docs/design/keyboard-shortcuts.md).

import 'package:flutter/services.dart' show KeyDownEvent, KeyEvent, KeyRepeatEvent, KeyUpEvent;
import 'package:halo_core/halo_core.dart' show superModeForMode;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../kiosk/kiosk_mode.dart' show inViewingKiosk, refusedInKiosk;
import '../status_bar_service.dart';
import 'cat_service.dart';
import 'equipment.dart';

/// One press of a nudge, in Hz: CW and the data modes by the ten, phone by the fifty, as the radio
/// panel's arrows step.
int ritXitStepHz(String? mode) => switch (superModeForMode(mode)) {
  'CW' || 'Digital' => 10,
  _ => 50,
};

/// A RIT or XIT key, for a view that logs while it is the front-most route: changes the clarifiers
/// of [radioUuid], the operator's own radio. True when [event] was one. Taken even with no radio
/// whose clarifiers this app reads, saying so on the status bar: the key would otherwise type
/// into the field under it.
bool onRitXitKey(KeyEvent event, {required CatService cat, required StatusBarService statusBar, required String? radioUuid}) {
  final command = _commandOf(keyBindings.value, event);
  final RitXit Function(RitXit now, int step)? change = switch (command) {
    ritToggleCommandId => (now, _) => now.copyWith(rit: !now.rit),
    xitToggleCommandId => (now, _) => now.copyWith(xit: !now.xit),
    ritXitUpCommandId => (now, step) => now.nudged(step),
    ritXitDownCommandId => (now, step) => now.nudged(-step),
    ritXitClearCommandId => (now, _) => now.cleared(),
    _ => null,
  };
  if (change == null) return false;
  takeKeyEvent(event);
  // A held nudge repeats, as a held VFO key does; a held switch or clear acts once. A release
  // acts on nothing: acted on, it would move the clarifier a second time per press.
  final repeats = command == ritXitUpCommandId || command == ritXitDownCommandId;
  if (event is KeyUpEvent || (event is KeyRepeatEvent && !repeats)) return true;
  if (inViewingKiosk) {
    if (event is KeyDownEvent) refusedInKiosk();
    return true;
  }
  final readable = radioUuid != null && cat.stateFor(radioUuid).ritXit != null;
  if (!readable) {
    // Said once a press: a held key's repeats would restate it each time.
    if (event is KeyDownEvent) {
      statusBar.setMessage(
        key: 'rit-xit-keys:no-radio',
        icon: 'keyboard',
        text: t.operation.ritXitKeysNoRadio,
        dismissAfter: StatusBarService.completedDismissDelay,
      );
    }
    return true;
  }
  // A switch the radio's CAT cannot throw: the panel shows it inert, and a key that silently did
  // nothing would leave the operator wondering whether it was heard.
  final now = cat.stateFor(radioUuid).ritXit!;
  final fixed = switch (command) {
    ritToggleCommandId when !now.ritSwitches => t.operation.layout.panels.radioRit,
    xitToggleCommandId when !now.xitSwitches => t.operation.layout.panels.radioXit,
    _ => null,
  };
  if (fixed != null) {
    statusBar.setMessage(
      key: 'rit-xit-keys:fixed-switch',
      icon: 'keyboard',
      text: t.operation.ritXitKeysFixedSwitch(clarifier: fixed),
      dismissAfter: StatusBarService.completedDismissDelay,
    );
    return true;
  }
  final step = ritXitStepHz(cat.stateFor(radioUuid).vfo.mode);
  cat.changeNodeRitXit(radioUuid, (now) => change(now, step));
  return true;
}

/// The radio the operator works, as the function keys key it: radio1, or under SO2R the radio of
/// the set they are in. Null for a peer's radio, whose clarifiers this station cannot reach.
String? operatorRadioUuid(CatService cat) => cat.operatorRadio == 'B' ? cat.radio2 : cat.localRadio1;

String? _commandOf(KeyBindings bindings, KeyEvent event) {
  for (final id in const [ritToggleCommandId, xitToggleCommandId, ritXitUpCommandId, ritXitDownCommandId, ritXitClearCommandId]) {
    if (bindings.claim(id, event) != null) return id;
  }
  return null;
}
