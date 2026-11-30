// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/native_map_credits.dart';

void main() {
  test('the short line keeps the owners whose terms ask to stay in view', () {
    // The style credits its sources as HTML links. Read as markup, the
    // owners' names would not be found, and the short line would drop the
    // credit OpenStreetMap's and Esri's terms require on screen.
    final full = [
      'MapLibre',
      nativeCreditText('<a href="https://openfreemap.org" target="_blank">OpenFreeMap</a> <a href="https://www.openmaptiles.org/">&copy; OpenMapTiles</a>'),
      nativeCreditText('Data from <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>'),
      'Powered by Esri: Esri, Vantor, Earthstar Geographics',
    ];
    expect(full[1], 'OpenFreeMap © OpenMapTiles');
    expect(nativeCreditOwners(full), ['© OpenStreetMap', 'Powered by Esri']);
  });

  test('a credit reads every entity its source writes, not only the common ones', () {
    // A numeric or less common named entity left undecoded shows on the map
    // as markup.
    expect(nativeCreditText('&#169; A &amp; B &#xA9; &quot;C&quot; &lt;D&gt; &eacute;&nbsp;E'), '© A & B © "C" <D> é E');
  });
}
