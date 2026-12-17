// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a radio's phone messages come from, kept on its position (docs/design/audio.md § 11.4),
// and the per-set picks of older builds moved there.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<CatService> load(Map<String, dynamic> blob, {Map<String, Object?> radioSettings = const {}}) async {
    SharedPreferences.setMockInitialValues({'stationEquipment': jsonEncode(blob)});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    for (final MapEntry(:key, :value) in radioSettings.entries) {
      await settings.setSettingValue(SettingsService.radioGroup, key, value);
    }
    final cat = CatService(settings, radio: RadioService(prefs, writeDelay: Duration.zero));
    addTearDown(cat.dispose);
    return cat;
  }

  Map<String, dynamic> rig(String name) => {'typeKey': 'kenwood-serial', 'name': name, 'config': const {}};

  // The trap: one pick for the set, whichever radio fills it. Recordings played on the FLEX's
  // DAX would go to the FT-891 picked in its place, which has no way to carry them, and the
  // FLEX would come back silent.
  test('each radio keeps its own Phone Keying, which comes back with it', () async {
    final cat = await load({
      'version': 4,
      'nodes': {'flex': rig('Flex'), 'ft891': rig('891')},
      'positions': {
        'p-flex': {
          'radio': {'local': 'flex'},
          'slots': <String, String?>{},
        },
      },
      'sets': {'A': 'p-flex'},
    });
    await cat.selectVoiceKeyingSource(VoiceKeyingSource.computer);
    expect(cat.voiceSourceFor(radio: 'flex'), VoiceKeyingSource.computer);

    await cat.setRadio1(LocalRadio('ft891'));
    expect(cat.keyer('A').voiceKeyingSource, VoiceKeyingSource.radio, reason: 'a radio never asked plays its own memories');
    await cat.selectVoiceKeyingSource(VoiceKeyingSource.none);

    await cat.setRadio1(LocalRadio('flex'));
    expect(cat.keyer('A').voiceKeyingSource, VoiceKeyingSource.computer);
    expect(cat.voiceSourceFor(radio: 'ft891'), VoiceKeyingSource.none);
  });

  // The trap: the move run on every load, or over a pick made since. Either undoes what the
  // operator chose after the upgrade.
  test("an older build's per-set picks move to the radios the sets log from, once", () async {
    final cat = await load(
      {
        'version': 4,
        'nodes': {'flex': rig('Flex'), 'ft891': rig('891')},
        'positions': {
          'p-flex': {
            'radio': {'local': 'flex'},
            'slots': <String, String?>{},
          },
          'p-891': {
            'radio': {'local': 'ft891'},
            'slots': <String, String?>{},
          },
        },
        'sets': {'A': 'p-flex', 'B': 'p-891'},
      },
      radioSettings: {VoiceMessageSet.sourceKeyFor('A'): 'computer', VoiceMessageSet.sourceKeyFor('B'): 'none'},
    );
    expect(cat.voiceSourceFor(radio: 'flex'), VoiceKeyingSource.computer);
    expect(cat.voiceSourceFor(radio: 'ft891'), VoiceKeyingSource.none);

    await cat.setVoiceSourceFor(VoiceKeyingSource.radio, radio: 'flex');
    final reloaded = await load(
      jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>,
      radioSettings: {VoiceMessageSet.sourceKeyFor('A'): 'computer'},
    );
    expect(reloaded.voiceSourceFor(radio: 'flex'), VoiceKeyingSource.radio, reason: 'the pick made since stands');
    expect(
      (jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!)['positions'] as Map).values.map((p) => p['slots'][kSlotVoiceSource]),
      containsAll(['radio', 'none']),
    );
  });

  // The trap: the move left unmarked. The old per-set keys stay for an older build, so a radio
  // that fills set A later, its Phone Keying never touched, would take A's old pick at the next
  // launch: Audio from this computer on a radio with no way to carry it.
  test('a radio that fills a set after the move keeps its own default', () async {
    final blob = {
      'version': 4,
      'nodes': {'flex': rig('Flex'), 'k3': rig('K3')},
      'positions': {
        'p-flex': {
          'radio': {'local': 'flex'},
          'slots': <String, String?>{},
        },
      },
      'sets': {'A': 'p-flex'},
    };
    final legacy = {VoiceMessageSet.sourceKeyFor('A'): 'computer'};
    final cat = await load(blob, radioSettings: legacy);
    expect(cat.voiceSourceFor(radio: 'flex'), VoiceKeyingSource.computer);
    await cat.setRadio1(const LocalRadio('k3'));
    final reloaded = await load(
      jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>,
      radioSettings: legacy,
    );
    expect(reloaded.voiceSourceFor(radio: 'k3'), VoiceKeyingSource.radio);
    expect(reloaded.voiceSourceFor(radio: 'flex'), VoiceKeyingSource.computer);
  });
}
