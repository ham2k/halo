// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A rule looser than this one leaves an extension's word to be run as the
// app's; a stricter one has the operator's own command refused.

import 'package:flutter_test/flutter_test.dart';

import 'package:ham2k_logger/views/offered_text.dart';

void main() {
  /// Whether [row]'s text is still its extension's after [edits], each of them
  /// all that the field then holds. With [selectAll] the first replaces a
  /// selection of the whole field.
  bool held(String row, List<String> edits, {bool selectAll = false}) {
    OfferedText? text = OfferedText(row, by: 'visitor');
    var replaced = selectAll ? row : '';
    for (final edit in edits) {
      text = text?.after(edit, replaced: replaced);
      replaced = '';
    }
    return text != null;
  }

  group('still the extension\'s', () {
    for (final (row, edits) in [
      // Left alone, or typed around.
      ('DX', ['DX K1ABC']),
      ('DX', ['QDX']),
      // Backspace, Delete, and both.
      ('DEVMODEX', ['DEVMODE']),
      ('DEVMODE', ['DEVMOD', 'DEVMO', 'DEV', 'D']),
      ('XDEVMODEX', ['DEVMODEX', 'DEVMODE']),
      ('DEVXMODE', ['DEVMODE']),
      // A letter typed and deleted along with the row's own.
      ('DEVMODEX', ['DEVMODEXY', 'DEVMODE']),
      // A parameter typed, and then the row's text cut to a command's.
      ('XEXP ', ['XEXP F', 'XEXP FO', 'EXP FO']),
      // A space is no part of a command, typed after a cut or anywhere.
      ('DEVMODEX', ['DEVMODE', 'DEVMODE ']),
      ('DEV MODE', ['DEVMODE']),
      // Cut, and made whole again.
      ('DEVMODE', ['DEVMOD', 'DEVMODE']),
      // As the field's formatters leave the text at the next keystroke.
      ('devmodex', ['DEVMODE']),
      ('dx  k1ab', ['DX k1abC']),
      ('KI2D.PX', ['KI2D/P']),
    ]) {
      test('"$row", then ${edits.join(', ')}', () => expect(held(row, edits), isTrue));
    }

    test('"devmode", all of it selected and put in capitals', () => expect(held('devmode', ['DEVMODE'], selectAll: true), isTrue));
  });

  group('the operator\'s own', () {
    for (final (row, edits) in [
      ('SATMODE', ['']),
      // Typed over it, which no selection has to tell.
      ('SATMODE', ['AM']),
      ('SATMODE', ['S', 'SA']),
      ('SATMODE', ['A', 'AM']),
      ('DX', ['D', 'DE']),
      ('DEVMODX', ['DEVMOD', 'DEVMODE']),
      ('DEVMODE', ['DEVMODX']),
      // It stays theirs, whatever they go on to type.
      ('DX', ['', 'D', 'DX']),
      ('DEVMODE', ['D', 'DE', 'DEVMODE']),
      // Typed after it, and the row's text deleted from in front.
      ('SAT ', ['SAT 20M', '20M']),
      ('SATMODE', ['SATMODE AM', 'AM']),
      ('  ', ['  D']),
    ]) {
      test('"$row", then ${edits.join(', ')}', () => expect(held(row, edits), isFalse));
    }

    // Each of these reads like the row's text cut short, or like all of it.
    for (final (row, typed) in [('20MX', '20M'), ('DX', 'D'), ('100', '100W')]) {
      test('"$typed" typed over all of "$row"', () => expect(held(row, [typed], selectAll: true), isFalse));
    }
  });
}
