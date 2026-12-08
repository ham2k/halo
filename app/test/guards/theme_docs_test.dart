// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// docs/design/themes.md is the vocabulary a theme author reads, and the token
// table (`ham2kThemeTokens`) is the one the app paints from. Nothing but this
// keeps them the same list: a token added to the table and left off the page
// is a color no author knows to set, and a row whose token was renamed in the
// table documents a name that does nothing.
//
// Names only, both ways. The values on the page are prose ("`surface` and
// `primary`, mixed 14%") and are not compared.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

/// On the page and read by nothing yet. A token joins the table with its
/// first reader, and leaves this list in the same change.
const _designedNotBuilt = {
  'shadow',
  'veryImportant',
  'unexpected',
  'worked',
  'seriesC',
  'seriesD',
  'tab.background',
  'tab.selectedBackground',
  'textFaint',
  'button.background',
  'button.text',
  'spots.boost',
};

final _name = RegExp(r'`([^`]+)`');

List<String> _cells(String row) => [for (final cell in row.split('|').skip(1)) cell.trim()]..removeLast();

/// The tokens [page] gives a row to, in its vocabulary sections (§2 to §5).
///
/// A row names its tokens in backticks in its first cell. Two kinds of table
/// name them another way: a step table (first header cell `Step`, a hue per
/// column) holds `hue` + `step` wherever the cell is not empty, a `derived`
/// step being a token like any other, and the tables under "Bands" hold
/// `band.` + the row's name.
Set<String> documentedTokens(String page) {
  final from = page.indexOf('\n## 2. '), to = page.indexOf('\n## 6. ');
  if (from < 0 || to < from) fail('themes.md no longer has a §2 and a §6 to read between');
  final names = <String>{};
  var heading = '';
  List<String>? header;
  for (final line in page.substring(from, to).split('\n')) {
    if (line.startsWith('#')) heading = line.replaceFirst(RegExp(r'^#+\s*'), '');
    if (!line.startsWith('|')) {
      header = null;
      continue;
    }
    final cells = _cells(line);
    if (header == null) {
      header = cells;
      continue;
    }
    if (cells.every((cell) => RegExp(r'^:?-+:?$').hasMatch(cell))) continue;
    final first = [for (final match in _name.allMatches(cells.first)) match[1]!];
    if (heading == 'Bands') {
      names.addAll(first.map((band) => 'band.$band'));
    } else if (header.first == 'Step') {
      final step = first.isEmpty ? cells.first : first.single;
      for (var column = 1; column < header.length && column < cells.length; column++) {
        final hue = _name.firstMatch(header[column])?[1];
        if (hue == null || cells[column].isEmpty) continue;
        names.add(switch (step) {
          'base' => hue,
          'on…' => 'on${hue[0].toUpperCase()}${hue.substring(1)}',
          _ => '$hue$step',
        });
      }
    } else {
      names.addAll(first);
    }
  }
  return names;
}

void main() {
  test('every token in the table has a row in themes.md, and every row names a token', () {
    final file = File('../docs/design/themes.md');
    if (!file.existsSync()) fail('expected ${file.path} — run this suite from the app package (cwd: ${Directory.current.path})');
    final documented = documentedTokens(file.readAsStringSync());
    final table = ham2kThemeTokens.keys.toSet();
    final problems = [
      for (final name in table.difference(documented)) "'$name' is in the token table and has no row in themes.md",
      for (final name in documented.difference(table).difference(_designedNotBuilt))
        "'$name' has a row in themes.md and is not in the token table: a renamed token, or one to add to _designedNotBuilt",
      for (final name in _designedNotBuilt.intersection(table)) "'$name' is in the token table now: remove it from _designedNotBuilt",
      for (final name in _designedNotBuilt.difference(documented)) "'$name' has no row in themes.md any more: remove it from _designedNotBuilt",
    ];
    expect(problems, isEmpty, reason: problems.join('\n'));
  });

  // A reader that stops seeing a kind of table reports its tokens as missing
  // rows, and the fix that suggests is to document them twice.
  test('the page is read the way it is written', () {
    const page = '''
## 1. Before
| `ignored` | |
## 2. Colors
| Step | Is |
|---|---|
| `…Pale` | faint |

| Step | `primary` | `danger` |
|---|---|---|
| `Pale` | `#BCE9FF` | derived |
| base | `#006783` | `#D04A34` |
| `on…` | `#F0F0F0` | |

### Bands
| Band | Color |
|---|---|
| `20m` | `#49C215` |

### Others
| Token | Light | Is |
|:---|---|---|
| `notice`, `onNotice` | `#FCF4A7` | Refers to `surface` |
| `header.text` | `onPrimary` | |

## 6. After
| `alsoIgnored` | |
''';
    expect(documentedTokens(page), {'primaryPale', 'dangerPale', 'primary', 'danger', 'onPrimary', 'band.20m', 'notice', 'onNotice', 'header.text'});
  });
}
