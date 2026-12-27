// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The call field's reading rules on their own: which call the operator means
// depends on the text AND the cursor, and every consumer must agree.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/src/call_field_text.dart';

CallFieldText _at(String text, int cursor, {bool stacking = true}) => CallFieldText(text, cursor: cursor, stacking: stacking);

void main() {
  test('a plain call is the whole field, uppercased, wherever the cursor is', () {
    expect(_at(' w1aw ', 2).callAtCursor, 'W1AW');
    expect(_at('w1aw', -1).callAtCursor, 'W1AW');
    expect(_at('w1aw', 2).callList, ['W1AW']);
  });

  // Read as the whole text, `KI2D:` would take back the park KI2D's lookup
  // guessed, and `KI2D:SPOT` would spot KI2D without it.
  test('a command on a station is about that station', () {
    expect(_at('ki2d:spot pota: hi', 3).callAtCursor, 'KI2D');
    expect(_at('KI2D:', 5).callsInField, ['KI2D']);
    expect(_at('VE3/KI2D:?', 10).callAtCursor, 'VE3/KI2D');
    expect(_at('KI2D:SPOT', 9).call, 'KI2D:SPOT', reason: 'what would log, were no command to take it, is still the text');
    expect(_at('12:34', 5).callAtCursor, '12:34', reason: 'a time command names no station');
    expect(_at('KI2D:SPOT', 9, stacking: false).callAtCursor, 'KI2D:SPOT', reason: 'no command runs on a contact being edited');
  });

  test('a comma list follows the cursor, and an unfocused field means the last entry', () {
    expect(_at('W1AW, K1ABC', 2).callAtCursor, 'W1AW');
    expect(_at('W1AW, K1ABC', 4).callAtCursor, 'W1AW', reason: 'the cursor at a segment end is still in it');
    expect(_at('W1AW, K1ABC', 6).callAtCursor, 'K1ABC');
    expect(_at('W1AW, K1ABC', -1).callAtCursor, 'K1ABC');
    expect(_at('W1AW, K1ABC', 0).callList, ['W1AW', 'K1ABC']);
    expect(_at('W1AW, K1ABC', 0).callsInField, ['W1AW', 'K1ABC']);
  });

  test('a stack picks the first callsign-shaped segment scanning left from the cursor', () {
    final t = _at('K1ABC//W1AW', 9);
    expect(t.isStack, isTrue);
    final picked = t.pickStackedCall()!;
    expect(picked.calls, ['W1AW']);
    expect(picked.remainder, 'K1ABC');
    expect(picked.index, 1);
    expect(t.callAtCursor, 'W1AW');
    expect(t.callsInField, ['K1ABC', 'W1AW']);
    // A fragment under the cursor is skipped in favour of the call before it.
    expect(_at('K1ABC//1AB', 9).pickStackedCall()?.calls, ['K1ABC']);
    expect(_at('K1ABC//1AB', 9).callAtCursor, 'K1ABC');
  });

  test('a stack picks an incomplete call under the cursor rather than skipping past it', () {
    // Without this, Enter on the `?` the operator just typed logs the call
    // before it in the stack instead — a different station.
    expect(_at('K1ABC//W1A?', 10).pickStackedCall()?.calls, ['W1A?']);
    expect(_at('K1ABC//W1A?', 10).pickStackedCall()?.remainder, 'K1ABC');
    expect(_at('K1ABC//1AB', 9).pickStackedCall()?.calls, ['K1ABC'], reason: 'an unmarked fragment is still skipped');
  });

  test('a stacked segment that is itself a list follows the cursor inside it', () {
    // "KI2D//W1AB,W1AC" — the shape a mid-stack note expansion leaves.
    expect(_at('KI2D//W1AB,W1AC', 8).callAtCursor, 'W1AB');
    expect(_at('KI2D//W1AB,W1AC', 13).callAtCursor, 'W1AC');
    // The cursor parked between the two slashes belongs to the segment after
    // them, and reads its FIRST entry — not, via a negative offset, its last.
    expect(_at('KI2D//W1AB,W1AC', 5).callAtCursor, 'W1AB');
    expect(_at('KI2D//W1AB,W1AC', -1).callAtCursor, 'W1AC', reason: 'unfocused: the last entry');
    expect(_at('KI2D//W1AB,W1AC', 8).pickStackedCall()?.calls, ['W1AB', 'W1AC']);
  });

  test('a leading "//" is a note key, not a segment the cursor can be in', () {
    final t = _at('//KEY//W1AW', 0);
    expect(t.stackSegments().cursorIndex, 1);
    expect(t.stackSegments().segments, ['', 'KEY', 'W1AW']);
    expect(t.stackSegments().starts, [0, 2, 7]);
    expect(t.callsInField, ['KEY', 'W1AW']);
  });

  test('text that holds a call to log is told from text a command may read', () {
    for (final calls in ['W1AW', ' w1aw ', 'VE3/W1AW/P', 'W1A?', 'W1AW, K1ABC', 'W1AW,', 'K1ABC//W1AW', 'KI2D//W1AB,W1AC']) {
      expect(_at(calls, -1).isForTheLog, isTrue, reason: calls);
    }
    // Enter logs the whole call of a stack while the other is being typed.
    for (final unfinished in ['KI2D//1AB', 'K1ABC//W1', 'KN2//KI2D', 'W1AW//', 'W1AW,K1']) {
      expect(_at(unfinished, -1).isForTheLog, isTrue, reason: unfinished);
    }
    for (final other in ['', '//', '//W1AW', '//1AB//W1AW', 'KI2D:SPOT', 'W1AW 599', 'NOTE see qrz.com//W1AW', '14.285', '20M', 'NOTE', 'K1']) {
      expect(_at(other, -1).isForTheLog, isFalse, reason: other);
    }
  });

  test('stacking is off while editing an existing QSO', () {
    final t = _at('K1ABC//W1AW', 9, stacking: false);
    expect(t.isStack, isFalse);
    expect(t.pickStackedCall(), isNull);
    expect(t.callAtCursor, 'K1ABC//W1AW');
  });

  test('the expansion input names the cursor segment, and refuses the whole field or a spent key', () {
    final t = _at('KI2D//1AB', 9);
    final stack = t.stackSegments();
    expect(t.expansionInputFor(stack, alreadyExpanded: null), '//1AB');
    expect(t.expansionInputFor(stack, alreadyExpanded: '//1AB'), isNull, reason: 'a key expands once per draft');
    expect(
      _at('//1AB', 4).expansionInputFor(_at('//1AB', 4).stackSegments(), alreadyExpanded: null),
      isNull,
      reason: 'the whole-field command path already asked',
    );
    expect(
      _at('KI2D//', 6).expansionInputFor(_at('KI2D//', 6).stackSegments(), alreadyExpanded: null),
      isNull,
      reason: 'an empty segment has nothing to expand',
    );
  });

  test('command input keeps the case typed; the call does not', () {
    expect(_at('note Called Bob', 0).commandInput, 'note Called Bob');
    expect(_at('note Called Bob', 0).call, 'NOTE CALLED BOB');
  });

  // A CW message keys `{{ qso.call }}` on the air: the raw field would send
  // every slash and fragment in Morse, and a `nextCall` that disagreed with
  // what the following Enter logs would tell the wrong station they're next.
  test('templateCalls names the call Enter logs, the one after it, and the fragment left over', () {
    const field = 'KN2//KI2D//NK2Y//FR';
    expect(_at(field, field.length).templateCalls, (call: 'NK2Y', nextCall: 'KI2D', nextPartial: 'FR'));
    expect(_at(field, 8).templateCalls, (call: 'KI2D', nextCall: 'NK2Y', nextPartial: 'FR'), reason: 'the cursor on KI2D picks it');
    expect(_at('KI2D//NK2Y', 10).templateCalls, (call: 'NK2Y', nextCall: 'KI2D', nextPartial: 'KI2D'), reason: 'a full call left over is still the fragment');
    expect(_at('KI2D//', 6).templateCalls, (call: 'KI2D', nextCall: '', nextPartial: ''), reason: 'nothing left after it');
    expect(_at('KI2D//NK2Y//', 12).templateCalls, (call: 'NK2Y', nextCall: 'KI2D', nextPartial: 'KI2D'), reason: 'a separator just typed is not a fragment');
  });

  // A CW message keys `call` as it stands: a stack read whole sends every
  // slash in Morse, and a blank one sends a report with no call in front.
  test('templateCalls never names more than one entry, nor a blank one', () {
    const field = 'KN2//KI2D//NK2Y//FR';
    expect(_at(field, 1).templateCalls.call, 'KN2', reason: 'no call to pick: the partial under the cursor, for "{{ qso.call }}?"');
    expect(_at('KR//', 4).templateCalls.call, 'KR', reason: 'a "//" just typed opens an empty segment; the partial before it is still the call');
    expect(_at('W1AW,', 5).templateCalls.call, 'W1AW', reason: 'a trailing comma names the entry before it');
    expect(_at('KI2D//W1AB,', 11).templateCalls.call, 'W1AB', reason: 'inside a stacked list too');
    expect(_at('KI2D//W1AB,W1AC', 13).templateCalls.call, 'W1AC', reason: 'the cursor entry of a stacked list');
  });

  test('templateCalls outside a stack is the call at the cursor, with nothing next', () {
    expect(_at('w1aw', 2).templateCalls, (call: 'W1AW', nextCall: '', nextPartial: ''));
    expect(_at('W1AW, K1ABC', 8).templateCalls, (call: 'K1ABC', nextCall: '', nextPartial: ''));
    expect(_at('KI2D//NK2Y', 3, stacking: false).templateCalls.nextCall, '', reason: 'editing never stacks');
  });

  group('pickCallAtCursor, for an entry that numbers its contacts', () {
    // A list logged whole numbers every call past the cursor's from the log
    // alone; one at a time, each is sent the number shown on its turn.
    test('a list gives up the call under the cursor and keeps the rest in order', () {
      final picked = _at('W1AW,K1ABC,N1XYZ', 6).pickCallAtCursor()!;
      expect(picked.calls, ['K1ABC']);
      expect(picked.remainder, 'W1AW,N1XYZ');
      expect(_at('W1AW,K1ABC', -1).pickCallAtCursor()!.calls, ['K1ABC'], reason: 'no cursor: the last, as a stack plays out');
    });

    test("a stacked list's other calls stay in its place in the stack", () {
      final picked = _at('KI2D//W1AB,W1AC//N1XYZ', 8).pickCallAtCursor()!;
      expect(picked.calls, ['W1AB']);
      expect(picked.remainder, 'KI2D//W1AC//N1XYZ');
    });

    test('one call, or a list with a part still being typed, is no pick', () {
      expect(_at('W1AW', -1).pickCallAtCursor(), isNull);
      expect(_at('W1AW,K1', -1).pickCallAtCursor(), isNull);
    });
  });
}
