// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Logical addresses (docs/design/station-model.md § 8): what an extension, a scene or a layout
// asks for by role, worked out when it is used. What these defend is that a role names the
// capability the station has for it NOW, and that one this station does not have names nothing,
// never another capability that happens to be there.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<CatService> load({bool so2r = true, Map<String, dynamic> tags = const {}}) async {
    final blob = {
      'version': 4,
      'nodes': {
        'rig-a': {'typeKey': 'ic705-network', 'name': 'Left'},
        'rotor-1': {
          'typeKey': 'simulated-rotator',
          'config': {'tags': tags['rotor-1'] ?? const []},
        },
        'rig-b': {
          'typeKey': 'ic705-network',
          'name': 'Right',
          'config': {'tags': tags['rig-b'] ?? const []},
        },
        'yagi': {'typeKey': 'antenna-none', 'name': 'Yagi'},
        'winkeyer': {'typeKey': 'winkeyer-serial'},
        'rotor-2': {
          'typeKey': 'gs232a-tcp',
          'config': {'tags': tags['rotor-2'] ?? const []},
        },
      },
      // Stored with set B's position first: `position:1` is the first position, whichever set
      // logs from it.
      'positions': {
        'right': {
          'radio': {'local': 'rig-b'},
          'slots': {kCategoryKey: 'winkeyer'},
        },
        'left': {
          'radio': {'local': 'rig-a'},
          'slots': {kCategoryAntenna: 'yagi', kCategoryKey: null},
        },
      },
      'sets': {'A': 'left', 'B': 'right'},
    };
    SharedPreferences.setMockInitialValues({'stationEquipment': jsonEncode(blob)});
    final prefs = await SharedPreferences.getInstance();
    final settings = SettingsService(prefs);
    await settings.setExperimentEnabled('so2r', so2r);
    final cat = CatService(settings, radio: RadioService(prefs, writeDelay: Duration.zero));
    addTearDown(cat.dispose);
    return cat;
  }

  group('by set', () {
    test("a set's radio and its picks, and the operator's set for a bare one", () async {
      final cat = await load();
      expect(cat.resolveAddresses('set:A'), ['rig-a']);
      expect(cat.resolveAddresses('set:A/tx'), ['rig-a']);
      expect(cat.resolveAddresses('set:A/antenna'), ['yagi']);
      // With no receive antenna apart, the set receives on the one it transmits on.
      expect(cat.resolveAddresses('set:A/rx/antenna'), ['yagi']);
      expect(cat.resolveAddresses('set:B/key'), ['winkeyer']);
      // With no SDR picked the set's scope is its radio's own, which is no scope to draw through.
      expect(cat.resolveAddresses('set:A/scope'), ['rig-a']);
      expect(cat.resolveAddress('set:A/scope', category: kCategorySdr), isNull);
      expect(cat.resolveAddresses('set'), ['rig-a']);
      cat.noteOperatorRadio('B');
      expect(cat.resolveAddresses('set'), ['rig-b']);
      expect(cat.resolveAddresses('set/key'), ['winkeyer']);
    });

    test("an operator's None, and a set that is not there, name nothing", () async {
      final cat = await load(so2r: false);
      // Set A's key is None: nothing, not set B's paddle, and not the radio keying for itself.
      expect(cat.resolveAddresses('set:A/key'), isEmpty);
      // Set B keys nothing rather than set A's radio while SO2R is off (§ 8.3).
      expect(cat.resolveAddresses('set:B'), isEmpty);
      expect(cat.resolveAddresses('set:B/antenna'), isEmpty);
      expect(cat.resolveAddresses('set:A/sideways'), isEmpty);
    });
  });

  test('by position, in the order the positions are stored', () async {
    final cat = await load();
    expect(cat.resolveAddresses('position:1'), ['rig-b']);
    expect(cat.resolveAddresses('position:1/key'), ['winkeyer']);
    expect(cat.resolveAddresses('position:2/antenna'), ['yagi']);
    expect(cat.resolveAddresses('position:3'), isEmpty);
  });

  test("by order, each kind in the station's own order, and never the last of a shorter list", () async {
    final cat = await load();
    expect(cat.resolveAddresses('radio#2'), ['rig-b']);
    expect(cat.resolveAddresses('rotator#1'), ['rotor-1']);
    expect(cat.resolveAddresses('rotator#2'), ['rotor-2']);
    expect(cat.resolveAddresses('rotator#3'), isEmpty);
    expect(cat.resolveAddresses('rotator#0'), isEmpty);
    // Past what an int holds: nothing, not a throw inside a scene's build.
    expect(cat.resolveAddresses('rotator#99999999999999999999'), isEmpty);
    expect(cat.resolveAddresses('position:99999999999999999999'), isEmpty);
    // An IC-705 keys CW over its CAT, but it is a radio: the first keyer is the WinKeyer.
    expect(cat.resolveAddresses('keyer#1'), ['winkeyer']);
  });

  test('by tag, every entry carrying it in order, and the first when one is asked', () async {
    final cat = await load(
      tags: {
        'rotor-1': ['rotB'],
        'rotor-2': ['rotA', 'tower'],
        'rig-b': ['tower', 'not a tag'],
      },
    );
    expect(cat.resolveAddresses('tag:tower'), ['rig-b', 'rotor-2']);
    expect(cat.resolveAddress('tag:rotA'), 'rotor-2');
    expect(cat.tagsOf('rig-b'), ['tower']);
    // Matched as given: a tag is an identifier, never a name.
    expect(cat.resolveAddresses('tag:Tower'), isEmpty);
    expect(cat.resolveAddresses('tag:rotC'), isEmpty);
    // A tag on a radio and a rotator names the rotator to whatever turns one, not the radio first
    // in the list; an address naming one physical entry is that entry, whatever it is.
    expect(cat.resolveAddress('tag:tower', category: kCategoryRotator), 'rotor-2');
    expect(cat.resolveAddress('tag:tower', category: kCategoryTransceiver), 'rig-b');
    expect(cat.resolveAddress('tag:tower', category: kCategoryAmplifier), isNull);
    expect(cat.resolveAddress('rig-b', category: kCategoryRotator), 'rig-b');
  });

  // Each receiver of a device names itself: tags set on one entry are not copied to the others.
  test("tags set on an entry are that entry's alone, and saved", () async {
    final cat = await load();
    await cat.setTags('rig-b', ['rxB', 'rxB', 'not a tag']);
    expect(cat.tagsOf('rig-b'), ['rxB']);
    expect(cat.tagsOf('rig-a'), isEmpty);
    final stored = jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;
    expect(((stored['nodes'] as Map)['rig-b'] as Map)['config'], containsPair('tags', ['rxB']));
  });

  test('a physical address passes through, and a malformed logical one names nothing', () async {
    final cat = await load();
    expect(cat.resolveAddresses('rig-b'), ['rig-b']);
    expect(cat.resolveAddresses('<rig>/rx:sub'), ['<rig>/rx:sub']);
    expect(cat.resolveAddresses('set:AB/rx'), isEmpty);
    expect(cat.resolveAddresses('position:two'), isEmpty);
  });
}
