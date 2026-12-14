// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:io';

import 'package:ham2k_logger/services/sets/offered_themes.dart';
import 'package:ham2k_logger/services/settings_service.dart';

/// The ids of the themes that come with the app.
const nightOpsId = 'ext:sample-themes:night-ops',
    ironOxideId = 'ext:sample-themes:iron-oxide',
    parkRangerId = 'ext:sample-themes:park-ranger',
    beachfrontId = 'ext:sample-themes:beachfront';

/// The documents the app's own `sample-themes` extension answers, as it holds them.
List<Map<String, dynamic>> sampleThemeDocuments() {
  final file = File('../extensions/core/sample-themes/src/themes.json');
  if (!file.existsSync()) throw StateError('expected ${file.path} to exist — run this suite from the app package (cwd: ${Directory.current.path})');
  return [for (final document in jsonDecode(file.readAsStringSync()) as List) (document as Map).cast<String, dynamic>()];
}

/// The id of [clubTheme].
const clubThemeId = 'ext:club-themes:club';

/// A theme an installed extension named "Club Themes" offers: unlike the
/// app's own, listed with its extension's name.
OfferedTheme clubTheme() => OfferedThemes.parse(
  {
    'ham2k-theme': 1,
    'key': 'club',
    'name': 'Club Colors',
    'colors': {'surface': '#102030'},
  },
  hookKey: 'club-themes',
  owner: 'club-themes',
  ownerName: 'Club Themes',
);

/// Offers the themes that come with the app as the `sample-themes` extension does
/// once it has activated — a core extension, so under no extension's name —
/// then [also], for a test with no runtime to ask.
Future<void> offerSampleThemes(SettingsService settings, {List<OfferedTheme> also = const []}) => settings.setOfferedThemes(
  OfferedThemes([
    for (final document in sampleThemeDocuments()) OfferedThemes.parse(document, hookKey: 'sample-themes', owner: 'sample-themes', ownerName: null),
    ...also,
  ]),
);
