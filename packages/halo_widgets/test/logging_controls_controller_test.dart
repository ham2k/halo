// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  const chord = KeyDownEvent(physicalKey: PhysicalKeyboardKey.keyZ, logicalKey: LogicalKeyboardKey.keyZ, timeStamp: Duration.zero);

  test('delegates to the attached LoggingControls, and no-ops when detached', () async {
    final controller = LoggingControlsController();

    // Before attach (or after detach) every call is a safe no-op — the widget
    // may not be mounted when the bridge fires.
    expect(controller.isAttached, isFalse);
    expect(() => controller.setField('call', 'W1AW'), returnsNormally);
    await controller.submit();
    expect(() => controller.wipe(), returnsNormally);
    expect(controller.isFieldsLocked, isFalse);
    // Ignored, not handled: a detached controller must leave the key to
    // whoever is next, or Cmd/Ctrl+Z dies above an unmounted panel.
    expect(controller.handleChord(chord), KeyEventResult.ignored);
    expect(() => controller.focusCall(), returnsNormally);
    expect(() => controller.focusSecondaryControls(), returnsNormally);
    expect(() => controller.focusLastPrimaryField(), returnsNormally);
    expect(() => controller.openControl('radio'), returnsNormally);
    expect(controller.takeEntry(), isNull);
    expect(() => controller.putEntry(const LoggingEntry(data: {}, guesses: (forCall: null, guessed: []))), returnsNormally);
    expect(() => controller.startCq(wipe: true), returnsNormally);
    expect(await controller.logIfHolds((_) => true), isNull);

    String? field;
    String? value;
    var submitted = false;
    var wiped = false;
    bool? submitFocused;
    var logs = true;
    Map<String, dynamic>? composing;
    var locked = false;
    var focusedCall = false;
    var focusedPills = false;
    var focusedLastField = false;
    String? opened;
    const entry = LoggingEntry(data: {'freq': 7025.0}, guesses: (forCall: null, guessed: []));
    LoggingEntry? put;
    Map<String, dynamic>? restored;
    var cq = false;
    controller.attach(
      setField: (f, v) {
        field = f;
        value = v;
      },
      submit: ({focusCall = true}) async {
        submitted = true;
        submitFocused = focusCall;
        if (logs) composing = null;
      },
      wipe: () => wiped = true,
      composing: () => composing,
      isFieldsLocked: () => locked,
      handleChord: (event) => KeyEventResult.handled,
      focusCall: () => focusedCall = true,
      focusSecondaryControls: () => focusedPills = true,
      focusLastPrimaryField: () => focusedLastField = true,
      openControl: (key) => opened = key,
      takeEntry: () => entry,
      putEntry: (e) => put = e,
      restoreEntry: (data) => restored = data,
      startCq: ({required wipe}) => cq = wipe,
    );

    expect(controller.isAttached, isTrue);
    controller.setField('call', 'W1AW');
    expect(field, 'call');
    expect(value, 'W1AW');
    await controller.submit();
    expect(submitted, isTrue);
    controller.wipe();
    expect(wiped, isTrue);
    // A contact another surface finished is logged from the fields only
    // while they hold it — with what the operator added — and leaves the
    // keyboard where they are working.
    submitted = false;
    expect(await controller.logIfHolds((_) => true), isNull, reason: 'nothing composed');
    const k1abc = {
      'their': {'call': 'K1ABC'},
      'notes': 'POTA too',
    };
    composing = k1abc;
    expect(await controller.logIfHolds((e) => (e['their'] as Map)['call'] == 'K1ABD'), isNull);
    expect(submitted, isFalse, reason: 'another contact than the one finished stays');
    expect(await controller.logIfHolds((e) => (e['their'] as Map)['call'] == 'K1ABC'), isTrue);
    expect((submitted, submitFocused), (true, false));
    // Refused by the log, the entry is still there: said logged, the pane
    // would claim a contact nobody wrote.
    logs = false;
    composing = k1abc;
    expect(await controller.logIfHolds((e) => (e['their'] as Map)['call'] == 'K1ABC'), isFalse);
    locked = true;
    expect(controller.isFieldsLocked, isTrue);
    expect(controller.handleChord(chord), KeyEventResult.handled);
    // The focus ladder's two ends (APP-19): Escape from the list hands the
    // keyboard back to the call field, Enter on a row back to whichever main
    // field the operator was last in, and walking off the newest row onto
    // the pills.
    controller.focusCall();
    expect(focusedCall, isTrue);
    controller.focusSecondaryControls();
    expect(focusedPills, isTrue);
    controller.focusLastPrimaryField();
    expect(focusedLastField, isTrue);
    // A host's own tap answered with a control — the FYI area's No Band
    // pill opening the Radio control.
    controller.openControl('radio');
    expect(opened, 'radio');
    // SWAP's two halves, which the host calls on both sets.
    expect(controller.takeEntry(), same(entry));
    controller.putEntry(entry);
    expect(put, same(entry));
    // A kept entry put back after a restart.
    controller.restoreEntry(const {'notes': 'pileup'});
    expect(restored, {'notes': 'pileup'});
    // F1's CQ, which the host sends to the set the operator keyed it on.
    controller.startCq(wipe: true);
    expect(cq, isTrue);
    // Forwarded as given: a host that never tracks Run must not have its spot entries wiped.
    controller.startCq(wipe: false);
    expect(cq, isFalse);

    controller.detach();
    expect(controller.isAttached, isFalse);
    field = null;
    controller.setField('call', 'K1ABC'); // detached → no-op, doesn't reach the widget
    expect(field, isNull);
    focusedCall = false;
    controller.focusCall();
    expect(focusedCall, isFalse);
    expect(controller.isFieldsLocked, isFalse);
    expect(controller.handleChord(chord), KeyEventResult.ignored);
    expect(controller.takeEntry(), isNull, reason: 'a detached set holds no entry to take');
  });
}
