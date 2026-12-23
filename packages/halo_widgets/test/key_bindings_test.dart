// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keyboard shortcuts as data (docs/design/keyboard-shortcuts.md): what a
// chord reads as, what it matches, and which chords may be bound.

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

KeyChord chord(String text) => KeyChord.parse(text)!;

/// Presses [key] with [modifiers] held and returns what [test] answered for
/// the key-down event, asked while the modifiers are still down — which is
/// when every handler asks.
Future<bool> pressing(
  WidgetTester tester,
  LogicalKeyboardKey key,
  bool Function(KeyEvent event) test, {
  List<LogicalKeyboardKey> modifiers = const [],
  PhysicalKeyboardKey? physicalKey,
  String? character,
  String platform = 'android',
}) async {
  bool? answer;
  bool handler(KeyEvent event) {
    if (event is KeyDownEvent && event.logicalKey == key) answer = test(event);
    return false;
  }

  HardwareKeyboard.instance.addHandler(handler);
  addTearDown(() => HardwareKeyboard.instance.removeHandler(handler));
  for (final m in modifiers) {
    await tester.sendKeyDownEvent(m, platform: platform);
  }
  await tester.sendKeyDownEvent(key, platform: platform, physicalKey: physicalKey, character: character);
  await tester.sendKeyUpEvent(key, platform: platform, physicalKey: physicalKey);
  for (final m in modifiers.reversed) {
    await tester.sendKeyUpEvent(m, platform: platform);
  }
  HardwareKeyboard.instance.removeHandler(handler);
  return answer!;
}

void main() {
  group('a chord as text', () {
    test('reads back as it was written, modifiers in a fixed order', () {
      expect('${chord('shift+cmd+d')}', 'cmd+shift+D');
      expect('${chord('alt+1')}', 'alt+1');
      expect('${chord('F5')}', 'F5');
    });

    test('takes the names a person writing a file by hand would use', () {
      expect(chord('option+command+K'), chord('cmd+alt+K'));
      expect(chord('control+Win+K'), chord('ctrl+meta+K'));
      expect(chord('super+K'), chord('meta+K'));
    });

    test('names the plus key so it does not read as a separator', () {
      expect(chord('cmd++'), chord('cmd+Plus'));
      expect('${chord('cmd++')}', 'cmd+Plus');
    });

    test('refuses what is not a chord rather than guessing', () {
      for (final text in ['', 'cmd+', 'cmd+cmd+K', 'hyper+K', 'cmd+NotAKey', 'fn+K']) {
        expect(KeyChord.parse(text), isNull, reason: text);
      }
    });

    test('reads as each platform writes its shortcuts', () {
      expect(chord('cmd+shift+D').label(TargetPlatform.macOS), '⇧⌘D');
      expect(chord('ctrl+alt+shift+cmd+K').label(TargetPlatform.macOS), '⌃⌥⇧⌘K', reason: "Apple's own modifier order");
      expect(chord('ctrl+shift+D').label(TargetPlatform.windows), 'Ctrl+Shift+D');
      expect(chord('meta+K').label(TargetPlatform.windows), 'Win+K');
      expect(chord('meta+K').label(TargetPlatform.linux), 'Super+K');
    });
  });

  // The app's fonts hold none of these symbols, and the color emoji font
  // holds `↩`: drawn as text, Return would be an emoji.
  test('draws the Mac symbols as icons, and never spells Return as ↩', () {
    final parts = chord('cmd+Enter').labelParts(TargetPlatform.macOS);
    expect([for (final p in parts) p.icon], [MdiIcons.appleKeyboardCommand, MdiIcons.subdirectoryArrowLeft]);
    expect(chord('cmd+Enter').label(TargetPlatform.macOS), '⌘Return');
    expect(chord('ctrl+Enter').labelParts(TargetPlatform.windows).map((p) => p.icon), everyElement(isNull), reason: 'Windows spells its keys out');
  });

  group('a chord against a key press', () {
    testWidgets('wants exactly its modifiers, so ⌘K and ⌘⇧K can be two commands', (tester) async {
      final k = chord('cmd+K');
      expect(await pressing(tester, LogicalKeyboardKey.keyK, k.matches, modifiers: [LogicalKeyboardKey.metaLeft]), isTrue);
      expect(await pressing(tester, LogicalKeyboardKey.keyK, k.matches, modifiers: [LogicalKeyboardKey.metaLeft, LogicalKeyboardKey.shiftLeft]), isFalse);
      expect(await pressing(tester, LogicalKeyboardKey.keyK, k.matches, modifiers: [LogicalKeyboardKey.controlLeft]), isFalse);
    });

    testWidgets('reads cmd and meta as the one key they are', (tester) async {
      expect(await pressing(tester, LogicalKeyboardKey.keyK, chord('meta+K').matches, modifiers: [LogicalKeyboardKey.metaLeft]), isTrue);
      expect(chord('cmd+K').samePressAs(chord('meta+K')), isTrue);
    });

    // In a browser on a Mac, ⌥K arrives as the logical key '˚'.
    testWidgets('finds an ⌥ chord by where the key sits', (tester) async {
      const ringAbove = LogicalKeyboardKey(0x2DA);
      expect(
        await pressing(
          tester,
          ringAbove,
          chord('alt+K').matches,
          modifiers: [LogicalKeyboardKey.altLeft],
          physicalKey: PhysicalKeyboardKey.keyK,
          platform: 'web',
        ),
        isTrue,
      );
    });

    // On AZERTY the key in A's place types Q: Ctrl+Q there is not Ctrl+A.
    testWidgets('does not find a chord by position without ⌥ or ⇧', (tester) async {
      expect(
        await pressing(
          tester,
          LogicalKeyboardKey.keyQ,
          chord('ctrl+A').matches,
          modifiers: [LogicalKeyboardKey.controlLeft],
          physicalKey: PhysicalKeyboardKey.keyA,
        ),
        isFalse,
      );
    });

    // On AZERTY the key in W's place is Z: ⌥Z there must not wipe as ⌥W.
    testWidgets('does not take a key that names a key of its own for the one in its place', (tester) async {
      expect(
        await pressing(tester, LogicalKeyboardKey.keyZ, chord('alt+W').matches, modifiers: [LogicalKeyboardKey.altLeft], physicalKey: PhysicalKeyboardKey.keyW),
        isFalse,
      );
    });

    // PTT's ['] is typed with ⇧ on a German layout, and US ⇧['] is ["].
    testWidgets("matches a bare typing key by the character typed, ⇧ or not", (tester) async {
      final apostrophe = chord("'");
      expect(
        await pressing(
          tester,
          LogicalKeyboardKey.numberSign,
          apostrophe.matches,
          modifiers: [LogicalKeyboardKey.shiftLeft],
          physicalKey: PhysicalKeyboardKey.backslash,
          character: "'",
          platform: 'web',
        ),
        isTrue,
      );
      expect(
        await pressing(
          tester,
          LogicalKeyboardKey.quoteSingle,
          apostrophe.matches,
          modifiers: [LogicalKeyboardKey.shiftLeft],
          physicalKey: PhysicalKeyboardKey.quote,
          character: '"',
          platform: 'web',
        ),
        isFalse,
      );
      expect(
        await pressing(
          tester,
          LogicalKeyboardKey.quoteSingle,
          apostrophe.matches,
          modifiers: [LogicalKeyboardKey.metaLeft],
          physicalKey: PhysicalKeyboardKey.quote,
          character: "'",
          platform: 'web',
        ),
        isFalse,
        reason: '⌘[\'] is a chord, never PTT',
      );
    });
  });

  group('the defaults', () {
    for (final platform in [TargetPlatform.macOS, TargetPlatform.windows, TargetPlatform.linux]) {
      test('bind no key twice on ${platform.name}', () {
        expect(KeyBindings.resolve(platform: platform).conflicts, isEmpty);
      });

      test('can all be bound on ${platform.name} — none is a key the app keeps for itself', () {
        for (final spec in keyCommandSpecs) {
          for (final c in spec.defaultChords(platform)) {
            expect(keyChordRefusal(c, spec.id, platform: platform), isNull, reason: '${spec.id}: $c');
          }
        }
      });
    }

    test('mute on ⌘M, or Ctrl+M off a Mac', () {
      expect(KeyBindings.resolve(platform: TargetPlatform.macOS).chordsFor(muteCommandId), [chord('cmd+M')]);
      expect(KeyBindings.resolve(platform: TargetPlatform.windows).chordsFor(muteCommandId), [chord('ctrl+M')]);
    });

    test("use the platform's own command key, never both", () {
      expect(KeyBindings.resolve(platform: TargetPlatform.macOS).chordsFor('app.commandDialog'), contains(chord('cmd+K')));
      expect(KeyBindings.resolve(platform: TargetPlatform.macOS).chordsFor('app.commandDialog'), isNot(contains(chord('ctrl+K'))));
      expect(KeyBindings.resolve(platform: TargetPlatform.windows).chordsFor('app.commandDialog'), contains(chord('ctrl+K')));
    });

    // A handler that takes ⌘R keeps the browser from reloading the page.
    test('leave ⌘R to the browser on the web', () {
      final spec = keyCommandSpec(antennaRxCommandId)!;
      expect(spec.defaultChords(TargetPlatform.macOS, true), isEmpty);
      expect(spec.defaultChords(TargetPlatform.macOS, false), [chord('cmd+R')]);
      for (final other in keyCommandSpecs) {
        for (final platform in [TargetPlatform.macOS, TargetPlatform.windows]) {
          expect(other.defaultChords(platform, true), isNot(anyOf(contains(chord('cmd+R')), contains(chord('ctrl+R')))), reason: other.id);
        }
      }
    });

    test('give each keyer message its function key and its ⌥-digit', () {
      for (var n = 1; n <= keyerMessageKeyCount; n++) {
        expect(KeyBindings.resolve().chordsFor('keyer.message$n'), [chord('F$n'), chord('alt+$n')]);
      }
    });
  });

  group('the default keys, pressed', () {
    // ⌃K kills to the end of the line in a Mac's text fields.
    testWidgets('leave Ctrl to text editing on a Mac', (tester) async {
      final bindings = KeyBindings.resolve(platform: TargetPlatform.macOS);
      bool dialogKey(KeyEvent e) => bindings.matches('app.commandDialog', e);
      expect(await pressing(tester, LogicalKeyboardKey.keyK, dialogKey, modifiers: [LogicalKeyboardKey.controlLeft]), isFalse);
      expect(await pressing(tester, LogicalKeyboardKey.keyK, dialogKey, modifiers: [LogicalKeyboardKey.metaLeft]), isTrue);
    });

    // Matched as any bare key is, with no modifier held, it would never fire
    // on a layout that needs one to type it.
    testWidgets("take SO2R stereo's backslash by the character, typed with ⌥ or AltGr as most layouts type it", (tester) async {
      final bindings = KeyBindings.resolve();
      bool backslash(KeyEvent e) => bindings.matches(so2rStereoCommandId, e);
      expect(await pressing(tester, LogicalKeyboardKey.backslash, backslash, character: r'\'), isTrue);
      // AltGr's Ctrl+Alt on Windows.
      expect(
        await pressing(tester, LogicalKeyboardKey.digit7, backslash, modifiers: [LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.altLeft], character: r'\'),
        isTrue,
      );
    });

    // Alt+\ and Ctrl+\ carry the same character, and are chords of their own:
    // answering to them too would run two commands on one press, with no
    // conflict shown.
    testWidgets('take no Alt or Ctrl chord on the backslash for the bare key', (tester) async {
      final bindings = KeyBindings.resolve();
      bool backslash(KeyEvent e) => bindings.matches(so2rStereoCommandId, e);
      for (final modifier in [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.controlLeft]) {
        expect(
          await pressing(tester, LogicalKeyboardKey.backslash, backslash, modifiers: [modifier], character: r'\'),
          isFalse,
          reason: modifier.keyLabel,
        );
      }
    });

    testWidgets('take the backslash a German Mac types with ⌥⇧7', variant: TargetPlatformVariant.only(TargetPlatform.macOS), (tester) async {
      final bindings = KeyBindings.resolve();
      bool backslash(KeyEvent e) => bindings.matches(so2rStereoCommandId, e);
      expect(
        await pressing(tester, LogicalKeyboardKey.digit7, backslash, modifiers: [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.shiftLeft], character: r'\'),
        isTrue,
      );
      expect(await pressing(tester, LogicalKeyboardKey.backslash, backslash, modifiers: [LogicalKeyboardKey.controlLeft], character: r'\'), isFalse);
    });

    // N1MM's Run/S&P key. On a Mac ⌥U is the umlaut dead key: matched by the
    // letter it reports, it would never fire there.
    testWidgets('take the style\'s ⌥U by position, and leave it to a text field as a character', (tester) async {
      final bindings = KeyBindings.resolve();
      bool styleKey(KeyEvent e) => bindings.claim(styleToggleCommandId, e) != null;
      Future<bool> umlaut() => pressing(
        tester,
        const LogicalKeyboardKey(0x000000a8),
        styleKey,
        modifiers: [LogicalKeyboardKey.altLeft],
        physicalKey: PhysicalKeyboardKey.keyU,
        character: '¨',
        platform: 'web',
      );
      expect(await umlaut(), isTrue);
      final focus = FocusNode();
      final controller = TextEditingController();
      addTearDown(focus.dispose);
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: EditableText(
            controller: controller,
            focusNode: focus,
            style: const TextStyle(),
            cursorColor: const Color(0xFF000000),
            backgroundCursorColor: const Color(0xFF000000),
          ),
        ),
      );
      focus.requestFocus();
      await tester.pump();
      expect(await umlaut(), isFalse, reason: 'ü in a note');
    });

    /// Which of [ids] a press of [key] with [modifiers] held is.
    Future<List<String>> matched(WidgetTester tester, Iterable<String> ids, LogicalKeyboardKey key, List<LogicalKeyboardKey> modifiers) async {
      final bindings = KeyBindings.resolve();
      final found = <String>[];
      await pressing(tester, key, (e) {
        found.addAll(ids.where((id) => bindings.matches(id, e)));
        return true;
      }, modifiers: modifiers);
      return found;
    }

    // ⌥↑ steps DOWN: read as turning a dial, not as pointing up the band.
    // Defaults named by the arrow's direction would swap every press.
    testWidgets('step the VFO down on ⌥↑ and up on ⌥↓, coarse with ⇧', (tester) async {
      const vfoIds = [vfoFineUpCommandId, vfoFineDownCommandId, vfoCoarseUpCommandId, vfoCoarseDownCommandId];
      Future<List<String>> ids(LogicalKeyboardKey key, List<LogicalKeyboardKey> modifiers) => matched(tester, vfoIds, key, modifiers);

      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.altLeft]), [vfoFineDownCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowDown, [LogicalKeyboardKey.altLeft]), [vfoFineUpCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.shiftLeft]), [vfoCoarseDownCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowDown, [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.shiftLeft]), [vfoCoarseUpCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.altLeft, LogicalKeyboardKey.metaLeft]), isEmpty);
      expect(await ids(LogicalKeyboardKey.arrowUp, []), isEmpty);
    });

    // ⌘↓ goes UP the band, as ⌥↓ tunes up it.
    testWidgets('go up the band on ⌘↓ and down it on ⌘↑, to a new multiplier with ⇧', (tester) async {
      const spotIds = [spotsNextCommandId, spotsPreviousCommandId, spotsNextMultCommandId, spotsPreviousMultCommandId];
      Future<List<String>> ids(LogicalKeyboardKey key, List<LogicalKeyboardKey> modifiers) => matched(tester, spotIds, key, modifiers);

      // The test platform is not Apple's, so the defaults' ⌘ is Ctrl.
      expect(await ids(LogicalKeyboardKey.arrowDown, [LogicalKeyboardKey.controlLeft]), [spotsNextCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.controlLeft]), [spotsPreviousCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowDown, [LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.shiftLeft]), [spotsNextMultCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.shiftLeft]), [spotsPreviousMultCommandId]);
      expect(await ids(LogicalKeyboardKey.arrowUp, [LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.altLeft]), isEmpty);
    });
  });

  // Flutter pages a list on Ctrl+↑/↓ (⌘↑/↓ on Apple's), the spot keys'
  // defaults, and its Shortcuts hand the scroll an intent, never the event:
  // the flag is all it has to stand down by. Left set past the press, every
  // later scroll key would stop working.
  testWidgets('a key a command took reads as taken while the focus tree hears it, and no longer', (tester) async {
    final heard = <bool>[];
    bool take(KeyEvent event) {
      if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowDown) takeKeyEvent(event);
      return false;
    }

    HardwareKeyboard.instance.addHandler(take);
    addTearDown(() => HardwareKeyboard.instance.removeHandler(take));
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      Focus(
        focusNode: focus,
        autofocus: true,
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent) heard.add(keyEventInFlightTaken);
          return KeyEventResult.ignored;
        },
        child: const SizedBox(),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(keyEventInFlightTaken, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    expect(heard, [true, false]);
  });

  group('which chords may be bound', () {
    test('never Escape, nor a field key on its own', () {
      for (final text in ['Escape', 'cmd+Escape', 'Enter', 'Space', 'Tab', 'shift+Tab', 'Up', 'PageDown', 'Backspace']) {
        expect(keyChordRefusal(chord(text), 'app.toggleTheme'), KeyChordRefusal.fixed, reason: text);
      }
    });

    test("never the QSO list's walk, nor undo", () {
      expect(keyChordRefusal(chord('alt+Up'), 'app.toggleTheme'), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('cmd+Down'), 'app.toggleTheme'), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('meta+Up'), 'app.toggleTheme'), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('cmd+Z'), 'app.toggleTheme', platform: TargetPlatform.macOS), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('ctrl+Z'), 'app.toggleTheme', platform: TargetPlatform.windows), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('ctrl+Z'), 'app.toggleTheme', platform: TargetPlatform.macOS), isNull, reason: 'Ctrl+Z is no undo on a Mac');
    });

    // Only the VFO's commands stand aside where ⌥↑ is the list's and mark a
    // press they took: any other command there would page the list under it.
    test("leave the walk's ⌥ page to the VFO's commands alone", () {
      expect(keyChordRefusal(chord('alt+Up'), vfoFineDownCommandId), isNull);
      expect(keyChordRefusal(chord('alt+Down'), vfoCoarseUpCommandId), isNull);
      expect(keyChordRefusal(chord('alt+Down'), 'logging.wipe'), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('cmd+Up'), vfoFineDownCommandId), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('shift+alt+Up'), 'app.toggleTheme'), isNull, reason: 'the walk leaves ⇧ to the field');
    });

    // ⌘↑/⌘↓ are the walk's ends; only the spot keys stand aside for it while
    // a logged contact is loaded, as the VFO's do for ⌥.
    test("leave the walk's ⌘ ends to the spot keys alone", () {
      expect(keyChordRefusal(chord('cmd+Down'), spotsNextCommandId), isNull);
      expect(keyChordRefusal(chord('meta+Up'), spotsPreviousCommandId), isNull);
      expect(keyChordRefusal(chord('cmd+Up'), vfoFineDownCommandId), KeyChordRefusal.fixed);
      expect(keyChordRefusal(chord('alt+Up'), spotsPreviousCommandId), KeyChordRefusal.fixed, reason: "⌥ is the VFO's");
    });

    // Every callsign is typed with these: taken by a command, a call could
    // not be entered at all.
    test('no callsign key on its own, for any command — by its name or by what the press typed', () {
      for (final text in ['A', 'shift+A', '7', ',', '.', '/', 'Numpad5', 'NumpadDecimal', 'NumpadDivide']) {
        expect(keyChordRefusal(chord(text), pttCommandId), KeyChordRefusal.callsignKey, reason: text);
      }
      // A refusal by the key's name alone misses what another layout types
      // with a key the table knows otherwise: ⇧' is `?` on a Spanish layout,
      // ⇧; is `.` on AZERTY, and a call needs both.
      expect(keyChordRefusal(chord("shift+'"), pttCommandId, typed: '?'), KeyChordRefusal.callsignKey, reason: 'the ? of a partial call');
      expect(keyChordRefusal(chord('shift+;'), pttCommandId, typed: '.'), KeyChordRefusal.callsignKey);
      expect(keyChordRefusal(chord("shift+'"), pttCommandId, typed: '"'), isNull, reason: 'the same key typing something a call does not need');
      expect(keyChordRefusal(chord('cmd+/'), pttCommandId, typed: '?'), isNull, reason: 'a command modifier types nothing, whatever the event reports');
    });

    test('any other key on its own, for any command — the field rule decides where it fires', () {
      for (final text in [']', '[', r'\', ';', "'", '=', '-', '`', 'shift+]', 'NumpadAdd', 'F9']) {
        expect(keyChordRefusal(chord(text), 'app.toggleTheme'), isNull, reason: text);
      }
      expect(keyChordRefusal(chord('alt+A'), 'app.toggleTheme'), isNull, reason: 'a held ⌥ makes it a chord');
      expect(keyChordRefusal(chord('ctrl+7'), 'app.toggleTheme'), isNull);
    });

    test('a system chord, with a warning', () {
      expect(isReservedKeyChord(chord('cmd+Q'), TargetPlatform.macOS), isTrue);
      expect(isReservedKeyChord(chord('alt+F4'), TargetPlatform.windows), isTrue);
      expect(isReservedKeyChord(chord('cmd+J'), TargetPlatform.macOS), isFalse);
      // The app's Window menu leaves ⌘M to Mute: warned of there, the default
      // would read as a key the system takes first.
      expect(isReservedKeyChord(chord('cmd+M'), TargetPlatform.macOS), isFalse);
    });

    // Judged by what the press typed, never by the chord's name: ⇧= is `+`
    // on a US layout, and a bound `shift+=` takes that `+` from the call
    // field as a bare `-` takes its `-`. A check on the key alone would miss
    // every shifted one.
    test("a key the call field's filter admits, with a warning", () {
      expect(takesCallFieldKey(chord('-'), '-'), isTrue);
      expect(takesCallFieldKey(chord('NumpadSubtract'), '-'), isTrue);
      expect(takesCallFieldKey(chord('shift+='), '+'), isTrue, reason: '⇧= types + on a US layout');
      expect(takesCallFieldKey(chord('shift+;'), ':'), isTrue);
      expect(takesCallFieldKey(chord(']'), ']'), isFalse, reason: 'the filter drops it: no call loses anything');
      expect(takesCallFieldKey(chord('alt+-'), '-'), isFalse, reason: 'a held ⌥ makes it a chord, whatever character the platform reports');
      expect(takesCallFieldKey(chord('alt+1'), '1'), isFalse);
      expect(takesCallFieldKey(chord('shift+;'), '.'), isFalse, reason: "a callsign character is the refusal's, never a warning's");
      expect(takesCallFieldKey(chord('NumpadSubtract'), null), isTrue, reason: "a press reporting no character: the key's own, which it matches by");
      expect(takesCallFieldKey(chord(']'), null), isFalse);
      expect(takesCallFieldKey(chord('cmd+-'), '-'), isFalse, reason: 'a command modifier types nothing, whatever the event reports');
    });
  });

  group('the operator’s changes', () {
    test('carry only what differs from the defaults', () {
      final moved = const KeyBindingOverrides().withCommand('logging.wipe', [chord('F9')]);
      expect(moved.commands.keys, ['logging.wipe']);
      final back = moved.withCommand('logging.wipe', keyCommandSpec('logging.wipe')!.defaultChords());
      expect(back.isEmpty, isTrue, reason: 'a file of changes must not pin every default it passed through');
    });

    test('keep a command with every key taken from it', () {
      final none = const KeyBindingOverrides().withCommand('app.toggleTheme', const []);
      expect(none.resolve().chordsFor('app.toggleTheme'), isEmpty);
      expect(none.toJson(), {
        'commands': {'app.toggleTheme': <String>[]},
      });
    });

    // Command text is listed because the operator added it, key or not.
    test('keep added command text with no key until it is removed', () {
      final added = const KeyBindingOverrides().withText('20M; CW', const []);
      expect(added.text, {'20M; CW': isEmpty});
      expect(added.resolve().chordsFor(textCommandId('20M; CW')), isEmpty);
      expect(added.withoutText('20M; CW').text, isEmpty);
    });

    test('drop a chord that does not read, and say which', () {
      final unreadable = <String>[];
      final read = KeyBindingOverrides.fromJson({
        'commands': {
          'app.toggleTheme': ['cmd+shift+T', 'hyper+T'],
        },
      }, unreadable: unreadable);
      expect(read.commands['app.toggleTheme'], [chord('cmd+shift+T')]);
      expect(unreadable, ['hyper+T']);
    });

    // A key a newer version names, read by this one, must not take the
    // command's defaults with it — and a later save would make that stick.
    test('keep the defaults of a command none of whose chords read', () {
      final read = KeyBindingOverrides.fromJson({
        'commands': {
          'logView.find': ['cmd+NotAKey'],
          'app.toggleTheme': <String>[],
        },
      });
      expect(read.commands.containsKey('logView.find'), isFalse);
      expect(read.commands['app.toggleTheme'], isEmpty, reason: 'an empty list given as such still means no key');
    });

    test('show where a command and typed text share a key', () {
      final bindings = KeyBindingOverrides(
        text: {
          '20M': [chord('alt+W') /* the wipe's default */],
        },
      ).resolve();
      final clash = bindings.conflicts.single;
      expect(clash.ids, unorderedEquals(['logging.wipe', textCommandId('20M')]));
    });

    test('translate every modifier at once, so cmd and ctrl can trade places', () {
      final swapped = chord('cmd+ctrl+K').translated({KeyModifier.cmd: KeyModifier.ctrl, KeyModifier.ctrl: KeyModifier.cmd});
      expect(swapped, chord('cmd+ctrl+K'));
      expect(chord('cmd+K').translated({KeyModifier.cmd: KeyModifier.ctrl}), chord('ctrl+K'));
      expect(chord('cmd+K').translated({KeyModifier.cmd: null}), isNull, reason: 'null leaves the shortcut out');
      expect(chord('alt+K').translated({KeyModifier.cmd: KeyModifier.ctrl}), chord('alt+K'), reason: 'alt is never translated');
    });
  });

  group('a key that types', () {
    Future<void> field(WidgetTester tester, FocusNode focus) => tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: EditableText(
          controller: TextEditingController(),
          focusNode: focus,
          style: const TextStyle(),
          cursorColor: const Color(0xFF000000),
          backgroundCursorColor: const Color(0xFF000000),
        ),
      ),
    );

    // A shortcut on `]` that fired in a note would make `]` untypeable there.
    testWidgets('is the focused field\'s, not the shortcut\'s, in a field that takes it', (tester) async {
      final bindings = KeyBindings.resolve();
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await field(tester, focus);
      bool yields(KeyEvent e) => bindings.yieldsToField('app.toggleTheme', chord(']'), e);

      expect(await pressing(tester, LogicalKeyboardKey.bracketRight, yields, character: ']'), isFalse, reason: 'nothing focused takes it');
      focus.requestFocus();
      await tester.pump();
      expect(await pressing(tester, LogicalKeyboardKey.bracketRight, yields, character: ']'), isTrue);
      expect(
        await pressing(
          tester,
          LogicalKeyboardKey.bracketRight,
          (e) => bindings.yieldsToField('app.toggleTheme', chord('ctrl+]'), e),
          modifiers: [LogicalKeyboardKey.controlLeft],
          character: ']',
        ),
        isFalse,
        reason: 'a ⌘ or Ctrl chord types nothing',
      );
      expect(await pressing(tester, LogicalKeyboardKey.f9, yields), isFalse, reason: 'a key that types nothing never yields');
    });

    /// Whether [id]'s ⌥ chord on [key] stands aside for a note with the keyboard.
    Future<bool> yieldsInNote(WidgetTester tester, String id, LogicalKeyboardKey key, {String? character}) async {
      final bindings = KeyBindings.resolve(
        textBindings: {
          'NOTE': [chord('alt+E')],
        },
      );
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await field(tester, focus);
      focus.requestFocus();
      await tester.pump();
      return pressing(
        tester,
        key,
        (e) {
          final matched = id.startsWith(textCommandPrefix) ? bindings.textCommandFor(e)?.chord : bindings.match(id, e);
          return bindings.yieldsToField(id, matched!, e);
        },
        modifiers: [LogicalKeyboardKey.altLeft],
        character: character,
      );
    }

    // macOS and browsers report a dead key with no character. Taken for a key
    // that types nothing, the shortcut would run and the ü or é be lost.
    testWidgets('is a dead key too, on a Mac', variant: TargetPlatformVariant.only(TargetPlatform.macOS), (tester) async {
      expect(await yieldsInNote(tester, styleToggleCommandId, LogicalKeyboardKey.keyU, character: ''), isTrue);
      expect(await yieldsInNote(tester, textCommandId('NOTE'), LogicalKeyboardKey.keyE, character: ''), isTrue);
    });

    // Off a Mac Alt with a letter types nothing, though its event carries the
    // letter: left to the field, the press would do nothing at all.
    testWidgets('is no Alt chord off a Mac', (tester) async {
      expect(await yieldsInNote(tester, antennaTxNextCommandId, LogicalKeyboardKey.keyT, character: 't'), isFalse);
      expect(await yieldsInNote(tester, 'logging.wipe', LogicalKeyboardKey.keyW, character: 'w'), isFalse);
    });

    // The logging panel's own ⌥ keys are claimed wherever they are pressed in
    // it (docs/design/logging-fields.md); ⌥T is a † like any other.
    testWidgets("is not the panel's own ⌥ keys on a Mac, whatever they type", variant: TargetPlatformVariant.only(TargetPlatform.macOS), (tester) async {
      expect(await yieldsInNote(tester, 'logging.wipe', LogicalKeyboardKey.keyW, character: '∑'), isFalse);
      expect(await yieldsInNote(tester, 'logging.nextSuggestion', LogicalKeyboardKey.keyY, character: '¥'), isFalse);
      expect(await yieldsInNote(tester, 'keyer.keyboardMode', LogicalKeyboardKey.keyK, character: '˚'), isFalse);
      expect(await yieldsInNote(tester, antennaTxNextCommandId, LogicalKeyboardKey.keyT, character: '†'), isTrue);
    });

    // ⌥1-⌥8 in a note key a message in place of a character, on any layout.
    testWidgets("is a keyer message's ⌥-digit in a note, on every platform", (tester) async {
      expect(await yieldsInNote(tester, 'keyer.message2', LogicalKeyboardKey.digit2, character: '2'), isTrue);
    });
  });

  group('free text', () {
    testWidgets('is a text field outside the entry row', (tester) async {
      final focus = FocusNode();
      addTearDown(focus.dispose);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: EditableText(
            controller: TextEditingController(),
            focusNode: focus,
            style: const TextStyle(),
            cursorColor: const Color(0xFF000000),
            backgroundCursorColor: const Color(0xFF000000),
          ),
        ),
      );
      expect(focusInFreeText(), isFalse);
      focus.requestFocus();
      await tester.pump();
      expect(focusInFreeText(), isTrue);
    });
  });

  group('a command pressed by something that is not a key', () {
    const down = CommandKeyDownEvent('logView.find', physicalKey: PhysicalKeyboardKey(0x00ff0001), logicalKey: LogicalKeyboardKey(0x0e00000001));

    test('matches its own command and no other, whatever their chords', () {
      // Its key is on no keyboard: matched by chord it would match nothing,
      // and every handler would ignore the press.
      final bindings = KeyBindings.resolve(overrides: {'logView.find': []});
      expect(bindings.match('logView.find', down), isNotNull);
      expect(bindings.match('app.commandDialog', down), isNull);
    });

    test('never yields to a focused field', () {
      // A field taking it as a character would swallow a MIDI F1 whenever
      // the call field has focus, which is always.
      final bindings = KeyBindings.resolve();
      expect(bindings.claim('logView.find', down), isNotNull);
    });

    test('runs bound command text', () {
      const typed = CommandKeyDownEvent('text:20M', physicalKey: PhysicalKeyboardKey(0x00ff0002), logicalKey: LogicalKeyboardKey(0x0e00000002));
      expect(KeyBindings.resolve().textCommandFor(typed)?.text, '20M');
    });

    testWidgets('a press reaches keyboard handlers, and its release follows', (tester) async {
      final seen = <String>[];
      bool handler(KeyEvent event) {
        if (keyBindings.value.match('radio.ptt', event) != null) seen.add(event is KeyDownEvent ? 'down' : 'up');
        return event is CommandKeyEvent;
      }

      HardwareKeyboard.instance.addHandler(handler);
      addTearDown(() => HardwareKeyboard.instance.removeHandler(handler));
      expect(KeyCommandPresser.instance.press('pedal', 'radio.ptt'), isTrue);
      expect(HardwareKeyboard.instance.physicalKeysPressed, isNotEmpty);
      KeyCommandPresser.instance.release('pedal');
      // A held PTT unkeys on the release: without it, a footswitch let go
      // would leave the radio on the air.
      expect(seen, ['down', 'up']);
      expect(HardwareKeyboard.instance.physicalKeysPressed, isEmpty);
    });
  });

  group('MIDI controls bound to commands', () {
    test('one control presses one command', () {
      final overrides = const KeyBindingOverrides().withMidi('logView.find', ['note:1:60']).withMidi('logging.wipe', ['note:1:60']);
      expect(overrides.midiCommandFor('note:1:60'), 'logging.wipe');
      expect(overrides.midi.containsKey('logView.find'), isFalse);
    });

    test('survive storage and the keyboard changes made beside them', () {
      final stored = KeyBindingOverrides.fromJson(const KeyBindingOverrides().withMidi('logView.find', ['cc:2:64']).toJson());
      // Rebinding a key rebuilds the overrides; a MIDI binding dropped there
      // would vanish the first time the operator touched any shortcut.
      final edited = stored.withCommand('logView.find', [chord('cmd+G')]).withText('20M', [chord('F9')]);
      expect(edited.midiCommandFor('cc:2:64'), 'logView.find');
    });

    test('what replacing the keys keeps: every control but those on command text that is gone', () {
      // A control left on text no row lists would press it with nothing on
      // screen to say why.
      final overrides = const KeyBindingOverrides()
          .withText('20M', [])
          .withText('40M', [])
          .withMidi('logView.find', ['cc:2:64'])
          .withMidi('text:20M', ['note:1:61'])
          .withMidi('text:40M', ['note:1:62']);
      expect(overrides.midiKeptWith({'40M': const []}), {
        'logView.find': ['cc:2:64'],
        'text:40M': ['note:1:62'],
      });
      expect(overrides.midiKeptWith(const {}), {
        'logView.find': ['cc:2:64'],
      });
    });

    test('removing command text takes its MIDI controls with it', () {
      final overrides = const KeyBindingOverrides().withText('20M', []).withMidi('text:20M', ['note:1:61']);
      expect(overrides.withoutText('20M').midiCommandFor('note:1:61'), isNull);
    });
  });
}
