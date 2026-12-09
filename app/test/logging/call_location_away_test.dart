// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How a station away from home is operating rides AFTER the place, as a tag.
// The tempting shortcut — putting "Portable" where the location goes — makes
// the line read "350 km to Portable", which names nowhere and pushes the
// country (or the state a park placed the station in) off the line.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/tools/call_location_line.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<String?> line(WidgetTester tester, Map<String, dynamic> guess, {GridLocation? ourLocation}) async {
    String? result;
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (context) {
              result = withAwayTag(
                context,
                callLocationLine(context, guess, ourLocation: ourLocation, miles: false, showBearing: false, ourEntityPrefix: 'K'),
                guess,
              );
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    return result;
  }

  testWidgets('a DX station away from home is measured to its country, tagged with how it operates', (tester) async {
    final text = await line(tester, {'awayIndicator': 'P', 'country': 'England', 'entityPrefix': 'G'}, ourLocation: gridToLocation('FN31pr'));
    expect(text, matches(RegExp(r'^~[\d,]+ km to England \(Portable\)$')));
  });

  testWidgets('a state a reference placed the station in is the place, ahead of the tag', (tester) async {
    final text = await line(tester, {'awayIndicator': 'P', 'state': 'NY', 'grid': 'FN30', 'entityPrefix': 'K'}, ourLocation: gridToLocation('FN31pr'));
    expect(text, matches(RegExp(r'^[\d,.]+ km to NY \(Portable\)$')));
  });

  testWidgets('with no place known at all, the line is just how the station operates, emoji first', (tester) async {
    expect(await line(tester, {'awayIndicator': 'MM', 'entityPrefix': 'K'}), '🚢 Maritime Mobile');
    expect(await line(tester, {'awayIndicator': 'AM', 'entityPrefix': 'K'}), '✈️ Aeronautical Mobile');
    expect(await line(tester, {'awayIndicator': 'PM', 'entityPrefix': 'K'}), '🪂 Parachute Mobile');
    expect(await line(tester, {'awayIndicator': 'M', 'entityPrefix': 'K'}), 'Mobile');
  });

  // The state stands in only for a missing location — reversed, every
  // callbook "Newington, CT" would shrink to "CT".
  testWidgets('a location outranks the state it lies in', (tester) async {
    expect(await line(tester, {'location': 'Newington, CT', 'state': 'CT', 'entityPrefix': 'K'}), 'Newington, CT');
  });

  testWidgets('a station at home gets no tag', (tester) async {
    expect(await line(tester, {'location': 'Newington, CT', 'entityPrefix': 'K'}), 'Newington, CT');
    expect(await line(tester, {'entityPrefix': 'K'}), isNull);
  });
}
