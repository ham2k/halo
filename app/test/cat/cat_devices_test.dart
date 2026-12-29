// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A device with several receivers, rotors or switches, and the ids a station
// stored before it was one (docs/design/station-model.md § 9).
//
// A station stored by an older build holds a remote K4's Sub and each
// Everyware rotor or switch as a node with a random uuid, which positions,
// layouts and extensions may hold; here each is an entry keyed by its
// capability's address. What these tests defend is that whatever named the
// old id goes on naming the same receiver or rotor, and that a forwarded id
// is never handed to another entry.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/audio/radio_audio.dart' show receiveAudioDelayConfigKey;
import 'package:ham2k_logger/services/audio/radio_audio_settings.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart' show voiceOutputConfigKey;
import 'package:ham2k_logger/services/cat/driver.dart' show splitMixKey;
import 'package:ham2k_logger/services/cat/drivers/flexradio_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_secure_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SettingsService settings;

  Future<CatService> load(
    Map<String, dynamic> blob, {
    Map<String, String> passwords = const {},
    bool keychainRefuses = false,
    EquipmentRegistry? registry,
    Duration flexTidyDelay = Duration.zero,
  }) async {
    SharedPreferences.setMockInitialValues({'stationEquipment': jsonEncode(blob)});
    final prefs = await SharedPreferences.getInstance();
    settings = SettingsService(prefs, secureStorage: FakeSecureStorage(failWrites: keychainRefuses));
    await settings.setExperimentEnabled('so2r', true);
    for (final MapEntry(key: identity, value: password) in passwords.entries) {
      await settings.setEquipmentSecret(identity, 'password', password);
    }
    final cat = CatService(
      settings,
      radio: RadioService(prefs, writeDelay: Duration.zero),
      registry: registry,
      flexTidyDelay: flexTidyDelay,
    );
    addTearDown(cat.dispose);
    return cat;
  }

  Future<Map<String, dynamic>> saved() async => jsonDecode((await SharedPreferences.getInstance()).getString('stationEquipment')!) as Map<String, dynamic>;

  Map<String, dynamic> k4(String receiver, String identity, {String name = 'K4'}) => {
    'typeKey': 'k4-remote',
    'name': name,
    'config': {'host': '192.0.2.4', 'remotePort': 9204, 'receiver': receiver, 'k4ConnectionId': identity},
  };

  group('a remote K4 stored as two nodes', () {
    final blob = {
      'version': 4,
      'nodes': {
        'k4-main': k4('main', 'k4-main'),
        'k4-sub': k4('sub', 'k4-main', name: 'K4 Sub'),
        'paddle': {'typeKey': 'paddle', 'name': 'Paddle'},
      },
      'positions': {
        'a': {
          'radio': {'local': 'k4-main'},
          'slots': <String, dynamic>{},
        },
        'b': {
          'radio': {'local': 'k4-sub'},
          'slots': {'key': 'paddle', 'antenna': null},
        },
      },
      'sets': {'A': 'a', 'B': 'b'},
    };

    test('is one device: the Sub is the Main\'s rx:sub, and what named it names it still', () async {
      final cat = await load(blob);
      expect(cat.nodes.map((node) => node.uuid), ['k4-main', 'k4-main/rx:sub', 'paddle']);
      expect(cat.radio2, 'k4-main/rx:sub', reason: 'set B logged from the Sub, and still does');
      expect(cat.designatedFor('key', radio: 'k4-main/rx:sub'), 'paddle');
      expect(cat.logicalChannelFor('k4-main/rx:sub')?['key'], 'sub');
      // Named as the device it is part of, and picked as which receiver of
      // it: two radios both called "K4" would be told apart by nothing.
      expect(cat.displayNameFor(cat.nodeFor('k4-main/rx:sub')!), 'K4');
      expect(cat.radioNameFor(cat.nodeFor('k4-main/rx:sub')!), 'K4 · Sub');
      expect(cat.radioNameFor(cat.nodeFor('k4-main')!), 'K4 · Main');
      expect(cat.radioNameFor(cat.nodeFor('paddle')!), 'Paddle');
    });

    test('the forwarding is saved, and a reload of what was saved changes nothing', () async {
      final cat = await load(blob);
      await cat.removeNode('paddle');
      final first = await saved();
      expect(first['forwarded'], {'k4-sub': 'k4-main/rx:sub'});
      final again = await load(first);
      expect(again.nodes.map((node) => node.uuid), ['k4-main', 'k4-main/rx:sub']);
      expect(again.radio2, 'k4-main/rx:sub');
    });
  });

  test('a K4 with only a Sub gets a Main under a new id, never the Sub\'s old one, and the same one at every load', () async {
    // The Sub's old id is forwarded to the Sub. Were it the Main's, everything
    // stored since that names the Main would be forwarded to the Sub on the
    // next load. And a station is not saved by loading it: a Main made anew
    // each time would leave a layout that picked it pointing at nothing.
    final subOnly = {
      'version': 4,
      'nodes': {'k4-sub': k4('sub', 'k4-sub')},
      'positions': {
        'a': {
          'radio': {'local': 'k4-sub'},
          'slots': <String, dynamic>{},
        },
      },
      'sets': {'A': 'a'},
    };
    final cat = await load(subOnly, passwords: {'k4-sub': 'secret'});
    final main = cat.nodes.first.uuid;
    expect((await load(subOnly)).nodes.first.uuid, main);
    // The device is its Main, not the connection id: that is the Sub's old
    // id, which names the Sub now.
    expect(cat.logicalDeviceIdFor('$main/rx:sub'), main);
    expect(cat.outputDeviceOf('$main/rx:sub'), cat.outputDeviceOf(main), reason: "the Sub plays on the Main's speaker");
    expect(main, isNot('k4-sub'));
    expect(cat.nodes.map((node) => node.uuid), [main, '$main/rx:sub']);
    expect(cat.radio1, LocalRadio('$main/rx:sub'));
    expect(await cat.storedSecretFields(main), {'password'}, reason: 'the keychain entry stays under the connection id both receivers share');
    expect(await cat.storedSecretFields('$main/rx:sub'), {'password'});
  });

  test('a peer\'s radio keeps its ids, even one equal to an id forwarded here', () async {
    // Two installs copied from one set of settings share node ids, and the
    // other one's radio is named by its own.
    final cat = await load({
      'version': 4,
      'nodes': {'k4-main': k4('main', 'k4-main'), 'k4-sub': k4('sub', 'k4-main')},
      'positions': {
        'a': {
          'radio': {
            'peer': {'deviceId': 'laptop', 'radioId': 'k4-sub'},
          },
          'slots': <String, dynamic>{},
        },
      },
      'sets': {'A': 'a'},
    });
    expect((cat.radio1! as PeerRadio).selection.radioId, 'k4-sub');
  });

  test('a version 2 station\'s peer radio keeps its ids too', () async {
    final cat = await load({
      'version': 2,
      'nodes': {'k4-main': k4('main', 'k4-main'), 'k4-sub': k4('sub', 'k4-main')},
      'remoteRadio1': {'deviceId': 'laptop', 'radioId': 'k4-sub'},
    });
    expect((cat.radio1! as PeerRadio).selection.radioId, 'k4-sub');
  });

  test('a K4 moved off the secure link keeps its Sub when the keychain refuses the edit', () async {
    // The Sub, and what was picked for it, go only with an edit that saved.
    final cat = await load({
      'version': 4,
      'nodes': {'k4-main': k4('main', 'k4-main'), 'k4-sub': k4('sub', 'k4-main')},
    }, keychainRefuses: true);
    final main = cat.nodeFor('k4-main')!;
    await expectLater(cat.updateNode(main.copyWith(typeKey: 'k4-tcp', config: {...main.config, 'password': 'typed'})), throwsA(anything));
    expect(cat.nodeFor('k4-main/rx:sub'), isNotNull);
  });

  group('Flex nodes at one address', () {
    Map<String, dynamic> flex(String slice, {String host = 'flex.local', String name = 'Shack Flex'}) => {
      'typeKey': 'flexradio-tcp',
      'name': name,
      'config': {'host': host, 'port': 4992, 'slice': slice},
    };

    test('are one device: slice A\'s node is the device, and slice B\'s is its rx:1, picks and all', () async {
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': flex('0'),
          'flex-b': flex('1', name: 'Flex B'),
          'paddle': {'typeKey': 'paddle', 'name': 'Paddle'},
        },
        'positions': {
          'a': {
            'radio': {'local': 'flex-a'},
            'slots': <String, dynamic>{},
          },
          'b': {
            'radio': {'local': 'flex-b'},
            'slots': {'key': 'paddle'},
          },
        },
        'sets': {'A': 'a', 'B': 'b'},
      });
      expect(cat.nodes.map((node) => node.uuid), ['flex-a', 'flex-a/rx:1', 'paddle']);
      expect(cat.radio2, 'flex-a/rx:1');
      expect(cat.designatedFor('key', radio: 'flex-a/rx:1'), 'paddle');
      expect(cat.nodeFor('flex-b')?.uuid, 'flex-a/rx:1', reason: 'a layout holding the old id finds the slice');
      expect(cat.radioNameFor(cat.nodeFor('flex-a/rx:1')!), 'Shack Flex · Slice B');
      expect(cat.entriesOf('flex-a'), ['flex-a', 'flex-a/rx:1']);
      // Both sets play on the radio's one speaker and headphones: Audio Mixing shows them once.
      expect(cat.outputDeviceOf('flex-a/rx:1'), cat.outputDeviceOf('flex-a'));
      expect(cat.outputDeviceOf('paddle'), 'paddle');
    });

    test('with no node on slice A get one made from the address, the same at every load', () async {
      final onlyB = {
        'version': 4,
        'nodes': {'flex-b': flex('1')},
        'positions': {
          'a': {
            'radio': {'local': 'flex-b'},
            'slots': <String, dynamic>{},
          },
        },
        'sets': {'A': 'a'},
      };
      final cat = await load(onlyB);
      final device = cat.nodes.first.uuid;
      expect(device, isNot('flex-b'), reason: 'the old id is the slice\'s, forwarded to it');
      expect(cat.nodes.map((node) => node.uuid), [device, '$device/rx:1']);
      expect(cat.radio1, LocalRadio('$device/rx:1'));
      expect((await load(onlyB)).nodes.first.uuid, device);
    });

    test('at two addresses are two radios', () async {
      final cat = await load({
        'version': 4,
        'nodes': {'shack': flex('0'), 'remote': flex('0', host: 'remote.example')},
      });
      expect(cat.nodes.map((node) => node.uuid), ['shack', 'remote']);
    });

    test('offer the slices a live connection says are open, and picking one adds it as an entry', () async {
      // Never from what the radio had open when it was last heard: a slice picked from that list may
      // have closed since, or its number gone to another station's slice.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0'),
            'typeKey': _fakeFlexTypeKey,
            'config': {
              ...flex('0')['config'] as Map<String, dynamic>,
              voiceOutputConfigKey: 'Set A speakers',
              flexKnownSlicesConfigKey: [
                {'key': '0', 'label': 'A'},
                {'key': '1', 'label': 'B', 'usedBy': 'SmartSDR'},
              ],
            },
          },
        },
      }, registry: radio.registry);
      expect(cat.flexSlicesToAdd('flex-a'), isEmpty, reason: 'the radio is off');
      await cat.connect('flex-a');
      radio.say(
        'S1|client 0x2 connected program=Maestro\n'
        'S1|slice 0 in_use=1 index_letter=A\n'
        'S1|slice 2 in_use=1 index_letter=C client_handle=0x2\n',
      );
      await pumpEventQueue();
      expect(cat.flexSlicesToAdd('flex-a').map((slice) => (slice.key, slice.usedBy)), [('2', 'Maestro')], reason: 'slice A has its entry already');
      final added = (await cat.addFlexSlice('flex-a', '2'))!;
      expect(added, 'flex-a/rx:2');
      expect(cat.nodeFor(added)!.config, {'host': 'flex.local', 'port': 4992, 'slice': '2'}, reason: "the radio's settings, not slice A's sound devices");
      expect(cat.flexSlicesToAdd('flex-a'), isEmpty);
      await cat.disconnect('flex-a');
    });

    test("name each slice by the radio's letter and whose it is: this app, or another program and where it runs", () async {
      // Each station letters its own slices from A: under multiFLEX two
      // slices are both "Slice A", and only the holder tells them apart.
      Future<CatService> holding(List<Map<String, String>> open, {String? clientId, String ours = 'Chirimena'}) => load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0'),
            'config': {
              ...flex('0')['config'] as Map<String, dynamic>,
              flexKnownSlicesConfigKey: open,
              flexClientIdConfigKey: ?clientId,
              flexStationNameConfigKey: ours,
            },
          },
          'flex-b': flex('1'),
        },
      });
      var cat = await holding([
        {'key': '0', 'label': 'A', 'holder': 'MOCHIMA', 'app': 'SmartSDR'},
        {'key': '1', 'label': 'B', 'holder': 'MOCHIMA', 'app': 'SmartSDR'},
        {'key': '2', 'label': 'C', 'holder': 'chirimena', 'app': 'AetherSDR'},
        {'key': '3', 'label': 'A', 'holder': 'Chirimena', 'app': 'Ham2K', 'holderId': 'HALO-ID'},
      ], clientId: 'HALO-ID');
      expect(cat.channelNameFor(cat.nodeFor('flex-a')!), 'Slice A on SmartSDR at MOCHIMA');
      expect(cat.radioNameFor(cat.nodeFor('flex-a/rx:1')!), 'Shack Flex · Slice B on SmartSDR at MOCHIMA');
      // This computer's name, however another program on it spells it: "at chirimena" would read as
      // a second computer.
      expect(cat.flexSliceName('flex-a', '2'), 'Slice C on AetherSDR', reason: "the radio's letter, not one from its index");
      expect(cat.flexSliceName('flex-a', '3'), 'Slice A on this app', reason: 'the program is ours, whatever it tells the radio');
      // Slices remembered before the radio said which program holds them.
      cat = await holding([
        {'key': '0', 'label': 'A', 'holder': 'MOCHIMA'},
        {'key': '1', 'label': 'B'},
      ]);
      expect(cat.flexSliceName('flex-a', '0'), 'Slice A at MOCHIMA');
      expect(cat.flexSliceName('flex-a', '1'), 'Slice B');
      // A client that names no station is held under its program, which is no computer.
      cat = await holding([
        {'key': '0', 'label': 'A', 'holder': 'Maestro', 'app': 'Maestro'},
        {'key': '1', 'label': 'B', 'holder': 'SmartSDR-Win', 'app': 'SmartSDR'},
      ]);
      expect(cat.flexSliceName('flex-a', '0'), 'Slice A on Maestro');
      expect(cat.flexSliceName('flex-a', '1'), 'Slice B on SmartSDR');
      // Windows names this computer in full, and SmartSDR-Win by its 15-character NetBIOS name.
      cat = await holding([
        {'key': '0', 'label': 'A', 'holder': 'WORKSTATION-OFF', 'app': 'SmartSDR'},
      ], ours: 'workstation-office.corp.lan');
      expect(cat.flexSliceName('flex-a', '0'), 'Slice A on SmartSDR');
      // With no computer name, HaLo's station is the program's: another unnamed HaLo shares it, and is
      // no program on this computer.
      cat = await holding([
        {'key': '0', 'label': 'A', 'holder': flexProgramName, 'app': 'AetherSDR'},
      ], ours: flexProgramName);
      expect(cat.flexSliceName('flex-a', '0'), 'Slice A on AetherSDR at $flexProgramName');
    });

    test('share one connection to the radio, which no slice opens again', () async {
      // Two connections are two subscriptions, and the second `sub slice
      // all` breaks the first slice's audio in the operator's headphones.
      final radio = _FakeFlexRadio();
      final cat = await load(
        {
          'version': 4,
          'nodes': {
            'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
            'flex-b': {...flex('1'), 'typeKey': _fakeFlexTypeKey},
          },
          // Set B on slice B: a slice entry nothing uses goes once the radio is heard.
          ..._setBOn('flex-b'),
        },
        registry: radio.registry,
        flexTidyDelay: const Duration(minutes: 1),
      );
      await cat.connect('flex-a');
      await cat.connect('flex-a/rx:1');
      expect(radio.opened, 1);
      radio.say(
        'S1|slice 0 in_use=1 RF_frequency=14.074000 mode=DIGU\n'
        'S1|slice 1 in_use=1 RF_frequency=7.030000 mode=CW\n'
        'S1|slice 2 in_use=1 RF_frequency=21.074000 mode=DIGU\n',
      );
      await pumpEventQueue();
      expect(cat.stateFor('flex-a').vfo.freqKHz, 14074);
      expect(cat.stateFor('flex-a/rx:1').vfo.freqKHz, 7030, reason: 'each slice reads its own from the one stream');
      // Slice C is added and not picked: a tidy that ran in the test would drop it.
      final added = (await cat.addFlexSlice('flex-a', '2'))!;
      await pumpEventQueue();
      expect(cat.stateFor(added).status, EquipmentStatus.connected, reason: 'a slice picked while the radio is on joins it');
      expect(radio.opened, 1);
      await cat.disconnect(added);
      await cat.disconnect('flex-a');
      expect(radio.closed, 0, reason: 'slice B still holds it');
      await cat.disconnect('flex-a/rx:1');
      await pumpEventQueue();
      expect(radio.closed, 1);
    });

    // Under multiFLEX a key, the power read back and a DAX channel are each
    // the bound station's: followed through another's binding, a slice keys
    // that station's transmitter and plays its audio.
    test("slices two stations hold ride a connection each, and a slice found to be another station's moves onto its own", () async {
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
          'flex-b': {...flex('1'), 'typeKey': _fakeFlexTypeKey},
        },
        // Set B on slice B: a slice entry nothing uses goes once the radio is heard.
        ..._setBOn('flex-b'),
      }, registry: radio.registry);
      await cat.connect('flex-a');
      await cat.connect('flex-a/rx:1');
      expect(radio.opened, 1, reason: 'neither slice known to be anyone\'s yet');
      radio.say(
        'V1.4.0.0\nH5AC2F980\n'
        'S1|client 0x3DFA9A2A connected client_id=CUBA-ID program=SmartSDR-Win station=CUBAGUA\n'
        'S1|client 0x13A3B2B3 connected client_id=CHIRI-ID program=AetherSDR station=chirimena\n'
        'S1|slice 0 in_use=1 client_handle=0x13A3B2B3 index_letter=A\n'
        'S1|slice 1 in_use=1 client_handle=0x3DFA9A2A index_letter=A\n',
      );
      await pumpEventQueue();
      expect(radio.opened, 3, reason: "each onto its own station's connection");
      expect(cat.stateFor('flex-a').status, EquipmentStatus.connected);
      expect(cat.stateFor('flex-a/rx:1').status, EquipmentStatus.connected);
      // A connection's refresh describes its slices one at a time, and before
      // it lists its stations: read as held by nobody, a slice would move
      // off its station's connection, and back, at every connect.
      radio.say('V1.4.0.0\nH5AC2F980\nS1|slice 1 in_use=1 client_handle=0x3DFA9A2A index_letter=A\n');
      await pumpEventQueue();
      radio.say('S1|client 0x3DFA9A2A connected client_id=CUBA-ID program=SmartSDR-Win station=CUBAGUA\n');
      await pumpEventQueue();
      expect(radio.opened, 3, reason: "no move while the radio is still saying whose each slice is");
      await cat.disconnect('flex-a');
      await cat.disconnect('flex-a/rx:1');
    });

    test("keep an open slice's entry whoever holds it, and lose one closed on the radio once nothing uses it", () async {
      // A set is put on a slice from the radio's one row, which makes its entry when picked: one for
      // a slice the radio closed would pile up, each a slice nothing hears. One for an open slice
      // stays: a peer or a panel may be on it, which nothing here can see, and it is that slice's
      // one choice in the question either way.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
          'flex-b': {...flex('1'), 'typeKey': _fakeFlexTypeKey},
          'flex-c': {
            ...flex('2'),
            'typeKey': _fakeFlexTypeKey,
            'config': {...flex('2')['config'] as Map<String, dynamic>, voiceOutputConfigKey: 'Set B speakers'},
          },
        },
      }, registry: radio.registry);
      await cat.connect('flex-a');
      radio.say('S1|radio slices=1\nS1|slice 0 in_use=1\nS1|slice 1 in_use=1\nS1|slice 2 in_use=0\n');
      await pumpEventQueue();
      await Future<void>.delayed(Duration.zero);
      await pumpEventQueue();
      expect(cat.entriesOf('flex-a'), ['flex-a', 'flex-a/rx:1', 'flex-a/rx:2'], reason: 'slice B is open; slice C keeps its own voice settings');
      radio.say('S1|slice 1 in_use=0\n');
      await pumpEventQueue();
      await Future<void>.delayed(Duration.zero);
      await pumpEventQueue();
      expect(cat.entriesOf('flex-a'), ['flex-a', 'flex-a/rx:2'], reason: 'slice B is closed, and nothing uses it');
      await cat.disconnect('flex-a');
    });

    test("offer a set each open slice once: not HaLo's own slice A twice, nor a closed one kept for its settings", () async {
      // The radio's entry attaches to slice 0 by number, and HaLo's slice A is slice 0 on the radio:
      // listed by entry, the picker would offer "Slice A on this app" twice. And an entry kept for an
      // antenna of its own is still a slice the radio has closed, which no set can listen to.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0'),
            'typeKey': _fakeFlexTypeKey,
            'config': {...flex('0')['config'] as Map<String, dynamic>, flexClientIdConfigKey: 'HALO-ID'},
          },
          'flex-a/rx:own-A': {
            ...flex('0'),
            'typeKey': _fakeFlexTypeKey,
            'config': {'host': 'flex.local', 'port': 4992, flexOwnSliceConfigKey: 'A'},
          },
          'flex-a/rx:3': {...flex('3'), 'typeKey': _fakeFlexTypeKey},
          'dipole': {'typeKey': 'fake-type', 'name': 'dipole'},
        },
        // Set B's radio, kept with SO2R off: no radio of a set's while SO2R is off.
        'sets': {'A': 'a', 'B': 'd'},
        'positions': {
          'a': {
            'radio': {'local': 'flex-a/rx:own-A'},
            'slots': <String, dynamic>{},
          },
          'd': {
            'radio': {'local': 'flex-a/rx:3'},
            'slots': {'antenna': 'dipole'},
          },
        },
      }, registry: radio.registry);
      await settings.setExperimentEnabled('so2r', false);
      await cat.connect('flex-a');
      radio.say(
        'S1|radio slices=2\n'
        'S1|client 0x2 connected client_id=HALO-ID program=Ham2K station=Chirimena\n'
        'S1|slice 0 in_use=1 index_letter=A client_handle=0x2\n'
        'S1|slice 3 in_use=0 index_letter=D\n',
      );
      await pumpEventQueue();
      expect(cat.flexFreeSlices('flex-a'), isNotNull, reason: 'the radio has said what it has open');
      expect(cat.entriesOf('flex-a'), contains('flex-a/rx:3'), reason: 'kept for the antenna picked for it');
      expect(cat.flexEntriesOpen('flex-a'), ['flex-a/rx:own-A']);
      await cat.disconnect('flex-a');
      expect(cat.flexEntriesOpen('flex-a'), ['flex-a/rx:own-A'], reason: 'while it is off, only the slice set A is on, nothing it last said was open');
    });

    test('lose a slice closed on the radio that nothing uses, and keep one a set logs from', () async {
      // Left behind, every slice ever opened and closed in SmartSDR would
      // stay listed, each saying it is not open.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
          'flex-b': {...flex('1'), 'typeKey': _fakeFlexTypeKey},
          'flex-c': {...flex('2'), 'typeKey': _fakeFlexTypeKey},
          'flex-d': {
            ...flex('3'),
            'typeKey': _fakeFlexTypeKey,
            'config': {...flex('3')['config'] as Map<String, dynamic>, voiceOutputConfigKey: 'Set B speakers'},
          },
        },
        'positions': {
          'b': {
            'radio': {'local': 'flex-c'},
            'slots': <String, dynamic>{},
          },
        },
        'sets': {'B': 'b'},
      }, registry: radio.registry);
      expect(cat.radio2, 'flex-a/rx:2');
      for (final id in cat.entriesOf('flex-a')) {
        await cat.connect(id);
      }
      radio.say('S1|slice 0 in_use=0\nS1|slice 1 in_use=0\nS1|slice 2 in_use=0\nS1|slice 3 in_use=0\nS1|slice 1 in_use=1\nS1|slice 1 in_use=0\n');
      await pumpEventQueue();
      expect(cat.entriesOf('flex-a'), [
        'flex-a',
        'flex-a/rx:2',
        'flex-a/rx:3',
      ], reason: "slice A is the radio's, slice C is set B's, slice D holds settings of its own");
      expect(cat.stateFor('flex-a/rx:2').problem, isNotNull, reason: 'kept, and saying why it hears nothing');
      expect((await saved())['nodes'].keys, isNot(contains('flex-a/rx:1')));
    });

    // Kept before the program was, a slice read while the radio is off has only its holder: one with
    // a platform tag is a program's name, and read as a computer it says "at SmartSDR-Win".
    test('a slice kept with no program reads a platform-tagged holder as the program', () async {
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0'),
            'config': {
              ...flex('0')['config'] as Map<String, dynamic>,
              flexKnownSlicesConfigKey: [
                {'key': '1', 'label': 'B', 'holder': 'SmartSDR-Win'},
              ],
            },
          },
        },
      });
      expect(cat.flexSliceName('flex-a', '1'), 'Slice B on SmartSDR');
    });

    test("HaLo's own slice registers its station under the id the radio gave it last time, on a connection of its own", () async {
      // Without the id the radio opens a fresh station, and the slices it
      // kept for HaLo's are never brought back.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0', host: '192.0.2.1'),
            'typeKey': _fakeFlexTypeKey,
            'config': {...flex('0', host: '192.0.2.1')['config'] as Map<String, dynamic>, flexClientIdConfigKey: '1DF30D74'},
          },
          'flex-a/rx:own-A': {
            'typeKey': _fakeFlexTypeKey,
            'name': 'Shack Flex',
            'config': {'host': '192.0.2.1', 'port': 4992, flexOwnSliceConfigKey: 'A'},
          },
        },
      }, registry: radio.registry);
      await cat.connect('flex-a');
      await cat.connect('flex-a/rx:own-A');
      expect(radio.opened, 2, reason: "HaLo's station beside the connection bound to another's");
      radio.say('V1.4.0.0\nH5AC2F980\n');
      await pumpEventQueue();
      expect(radio.sent.where((line) => line.contains('client gui')), [contains('client gui 1DF30D74')]);
      await cat.disconnect('flex-a/rx:own-A');
      await cat.disconnect('flex-a');
    });

    group("HaLo's own slices nothing uses", () {
      Map<String, dynamic> own(String letter, {String name = 'Shack Flex'}) => {
        'typeKey': _fakeFlexTypeKey,
        'name': name,
        'config': {'host': '192.0.2.1', 'port': 4992, flexOwnSliceConfigKey: letter},
      };
      Map<String, dynamic> device() => {
        ...flex('0', host: '192.0.2.1'),
        'typeKey': _fakeFlexTypeKey,
        'config': {...flex('0', host: '192.0.2.1')['config'] as Map<String, dynamic>, flexClientIdConfigKey: '1DF30D74'},
      };

      /// HaLo's station registered over [entry]'s connection, the radio then saying [lines].
      Future<void> register(_FakeFlexRadio radio, CatService cat, String entry, String lines) async {
        await cat.connect(entry);
        radio.say('V1.4.0.0\nH5AC2F980\n');
        await pumpEventQueue();
        final register = radio.sent.lastWhere((line) => line.contains('client gui'));
        radio.say(
          'R${register.substring(1, register.indexOf('|'))}|0|1DF30D74\n'
          'S5AC2F980|client 0x5AC2F980 connected client_id=1DF30D74 program=Ham2K station=Chirimena\n'
          '$lines',
        );
      }

      /// The closes sent, each answered: the next waits on the radio's answer.
      Future<List<String>> closes(_FakeFlexRadio radio) async {
        bool closing(String line) => line.contains('display pan remove') || line.contains('slice remove');
        final answered = <String>{};
        for (var round = 0; round < 4; round++) {
          await pumpEventQueue();
          for (final line in radio.sent.where((line) => closing(line) && answered.add(line)).toList()) {
            radio.say('R${line.substring(1, line.indexOf('|'))}|0|\n');
          }
        }
        await pumpEventQueue();
        return [
          for (final line in radio.sent)
            if (closing(line)) line.substring(line.indexOf('|') + 1).trim(),
        ];
      }

      // A slice open with nothing reading it still plays through the radio's speaker, and the radio
      // keeps HaLo's station's slices for its next connection: left open, it is heard at every
      // launch. The leftover's entry is never connected, since only radios in a role are.
      test('are closed on the radio, a leftover whose entry is not connected included', () async {
        final radio = _FakeFlexRadio();
        final cat = await load({
          'version': 4,
          'nodes': {
            'flex-a': device(),
            'flex-a/rx:own-A': own('A'),
            'flex-a/rx:own-B': own('B'),
            'flex-a/rx:2': {...flex('2', host: '192.0.2.1'), 'typeKey': _fakeFlexTypeKey},
          },
          'positions': {
            'a': {
              'radio': {'local': 'flex-a/rx:own-A'},
              'slots': <String, dynamic>{},
            },
          },
          'sets': {'A': 'a'},
        }, registry: radio.registry);
        await register(
          radio,
          cat,
          'flex-a/rx:own-A',
          'S5AC2F980|slice 0 in_use=1 index_letter=A client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.074000\n'
              'S5AC2F980|slice 1 in_use=1 index_letter=B client_handle=0x5AC2F980 pan=0x40000001 RF_frequency=7.074000\n'
              'S5AC2F980|slice 2 in_use=1 index_letter=C client_handle=0x5AC2F980 pan=0x40000002 RF_frequency=3.574000\n',
        );
        expect(await closes(radio), unorderedEquals(['display pan remove 0x40000001', 'display pan remove 0x40000002']), reason: "slice A is the Main VFO's");
        expect(cat.nodes.map((node) => node.uuid), isNot(contains('flex-a/rx:own-B')));
        expect(cat.nodes.map((node) => node.uuid), isNot(contains('flex-a/rx:2')), reason: 'kept, it offers a slice the radio no longer has');
        expect(cat.nodes.map((node) => node.uuid), contains('flex-a/rx:own-A'));
        await cat.disconnect('flex-a/rx:own-A');
      });

      // The radio removes every slice on a panadapter with it, and a split slice opens on its set's:
      // removing the unused slice's panadapter would take the Main VFO's slice with it.
      test("one on an in-use slice's panadapter goes alone", () async {
        final radio = _FakeFlexRadio();
        final cat = await load({
          'version': 4,
          'nodes': {'flex-a': device(), 'flex-a/rx:own-A': own('A')},
          'positions': {
            'a': {
              'radio': {'local': 'flex-a/rx:own-A'},
              'slots': <String, dynamic>{},
            },
          },
          'sets': {'A': 'a'},
        }, registry: radio.registry);
        await register(
          radio,
          cat,
          'flex-a/rx:own-A',
          'S5AC2F980|slice 0 in_use=1 index_letter=A client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.074000\n'
              'S5AC2F980|slice 1 in_use=1 index_letter=B client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.080000\n',
        );
        expect(await closes(radio), ['slice remove 1']);
        await cat.disconnect('flex-a/rx:own-A');
      });

      // "New Slice" on a radio with no other slice makes slice 0 HaLo's, and the radio's own entry
      // reads slice 0 by number: closed as the unused own-A's, the Main VFO's slice goes.
      test('read by number by an entry in a role is in use', () async {
        final radio = _FakeFlexRadio();
        final cat = await load({
          'version': 4,
          'nodes': {'flex-a': device(), 'flex-a/rx:own-A': own('A')},
          'positions': {
            'a': {
              'radio': {'local': 'flex-a'},
              'slots': <String, dynamic>{},
            },
          },
          'sets': {'A': 'a'},
        }, registry: radio.registry);
        await register(
          radio,
          cat,
          'flex-a/rx:own-A',
          'S5AC2F980|slice 0 in_use=1 index_letter=A client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.074000\n',
        );
        expect(await closes(radio), isEmpty);
        await cat.disconnect('flex-a/rx:own-A');
      });

      // Swapping two SO2R sets' radios through their pickers leaves one slice in no role until the
      // second pick: closed meanwhile, the operator loses its frequency, mode and panadapter.
      test('are closed only once unused for a while', () async {
        final radio = _FakeFlexRadio();
        final cat = await load(
          {
            'version': 4,
            'nodes': {'flex-a': device(), 'flex-a/rx:own-A': own('A'), 'flex-a/rx:own-B': own('B')},
            'positions': {
              'a': {
                'radio': {'local': 'flex-a/rx:own-A'},
                'slots': <String, dynamic>{},
              },
              'b': {
                'radio': {'local': 'flex-a/rx:own-B'},
                'slots': <String, dynamic>{},
              },
            },
            'sets': {'A': 'a', 'B': 'b'},
          },
          registry: radio.registry,
          flexTidyDelay: const Duration(milliseconds: 20),
        );
        await register(
          radio,
          cat,
          'flex-a/rx:own-A',
          'S5AC2F980|slice 0 in_use=1 index_letter=A client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.074000\n'
              'S5AC2F980|slice 1 in_use=1 index_letter=B client_handle=0x5AC2F980 pan=0x40000001 RF_frequency=7.074000\n'
              'S5AC2F980|slice 2 in_use=1 index_letter=C client_handle=0x5AC2F980 pan=0x40000002 RF_frequency=3.574000\n',
        );
        await cat.setRadio2('flex-a/rx:own-A');
        await Future<void>.delayed(const Duration(milliseconds: 100));
        expect(await closes(radio), isEmpty, reason: 'slice B has had no role for a moment only');
        await cat.setRadio1(const LocalRadio('flex-a/rx:own-B'));
        await Future<void>.delayed(const Duration(milliseconds: 400));
        expect(await closes(radio), ['display pan remove 0x40000002']);
        await cat.disconnect('flex-a/rx:own-A');
        await cat.disconnect('flex-a/rx:own-B');
      });

      // Its entry goes, but what the operator set on it is theirs: lost, the slice they open next
      // in that place starts from nothing, and a panel pinned to it finds nothing again.
      test("give back their entry's name, settings and picks to the next slice of their letter", () async {
        final radio = _FakeFlexRadio();
        final cat = await load({
          'version': 4,
          'nodes': {'flex-a': device(), 'flex-a/rx:own-A': own('A'), 'flex-a/rx:own-B': own('B', name: 'Bench B')},
          'positions': {
            'a': {
              'radio': {'local': 'flex-a/rx:own-A'},
              'slots': <String, dynamic>{},
            },
            'b': {
              'radio': {'local': 'flex-a/rx:own-B'},
              'slots': {'antenna': null},
            },
          },
          'sets': {'A': 'a'},
        }, registry: radio.registry);
        await register(
          radio,
          cat,
          'flex-a/rx:own-A',
          'S5AC2F980|slice 0 in_use=1 index_letter=A client_handle=0x5AC2F980 pan=0x40000000 RF_frequency=14.074000\n'
              'S5AC2F980|slice 1 in_use=1 index_letter=B client_handle=0x5AC2F980 pan=0x40000001 RF_frequency=7.074000\n',
        );
        expect(await closes(radio), ['display pan remove 0x40000001']);
        expect(cat.nodeFor('flex-a/rx:own-B'), isNull);
        radio.say(
          'S5AC2F980|slice 1 in_use=0\n'
          'S5AC2F980|slice 1 in_use=1 index_letter=B client_handle=0x5AC2F980 pan=0x40000003 RF_frequency=21.074000\n',
        );
        await pumpEventQueue();
        final id = await cat.addFlexSlice('flex-a', '1');
        await cat.setRadio2(id!);
        expect(id, 'flex-a/rx:own-B', reason: 'the id a pinned panel names');
        expect(cat.nodeFor(id)!.name, 'Bench B');
        final positions = ((await saved())['positions'] as Map).values;
        expect(positions.where((p) => (p as Map)['radio']?['local'] == id).single['slots'], containsPair('antenna', null));
        expect(cat.nodeFor('flex-a')!.config.containsKey(flexClosedSlicesConfigKey), isFalse, reason: 'given back once');
        await cat.disconnect('flex-a/rx:own-A');
      });
    });

    // The radio keeps a GUI client's pans for its next connection: a sweep's
    // pan a dropped connection left would otherwise come back at every one.
    test("a sweep's pan a connection left on the radio is removed by the station's next, and forgotten", () async {
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {
            ...flex('0', host: '192.0.2.1'),
            'typeKey': _fakeFlexTypeKey,
            'config': {
              ...flex('0', host: '192.0.2.1')['config'] as Map<String, dynamic>,
              flexClientIdConfigKey: '1DF30D74',
              flexSweepPansConfigKey: ['0x40000005'],
            },
          },
          'flex-a/rx:own-A': {
            'typeKey': _fakeFlexTypeKey,
            'name': 'Shack Flex',
            'config': {'host': '192.0.2.1', 'port': 4992, flexOwnSliceConfigKey: 'A'},
          },
        },
      }, registry: radio.registry);
      await cat.connect('flex-a');
      await cat.connect('flex-a/rx:own-A');
      radio.say('V1.4.0.0\nH5AC2F980\nS5AC2F980|display pan 0x40000005 client_handle=0x5AC2F980 center=14.100000\n');
      await pumpEventQueue();
      final register = radio.sent.lastWhere((line) => line.contains('client gui'));
      radio.say('R${register.substring(1, register.indexOf('|'))}|0|1DF30D74\n');
      await pumpEventQueue();
      expect(radio.sent, contains(endsWith('display pan remove 0x40000005\n')));
      expect(cat.nodeFor('flex-a')!.config.containsKey(flexSweepPansConfigKey), isFalse);
      await cat.disconnect('flex-a/rx:own-A');
      await cat.disconnect('flex-a');
    });

    // The editor saves the settings it read as it opened: a station id the
    // radio gave meanwhile, lost, leaves HaLo's slices kept on the radio for
    // a station that never comes back, and the sweeps' pans unremoved.
    test("an editor's save keeps what the radio gave HaLo's station while it was open", () async {
      final cat = await load({
        'version': 4,
        'nodes': {'flex-a': flex('0')},
      });
      final opened = cat.nodeFor('flex-a')!;
      await cat.updateNode(
        opened.copyWith(
          config: {
            ...opened.config,
            flexClientIdConfigKey: '1DF30D74',
            flexSweepPansConfigKey: ['0x40000005'],
          },
        ),
      );
      await cat.updateNode(opened.copyWith(config: {...opened.config, flexStationNameConfigKey: 'Shack-Mac'}));
      expect(cat.nodeFor('flex-a')!.config[flexClientIdConfigKey], '1DF30D74');
      expect(cat.nodeFor('flex-a')!.config[flexSweepPansConfigKey], ['0x40000005'], reason: "the sweeps' pans it left would never be removed");
    });

    // The editor shows the buffering at its default: a save of anything else
    // would otherwise drop every radio, mid-QSO.
    test('an edit to the audio buffering reconnects only a radio heard here', () async {
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
        },
      }, registry: radio.registry);
      await cat.connect('flex-a');
      final node = cat.nodeFor('flex-a')!;
      await cat.updateNode(node.copyWith(config: {...node.config, receiveAudioDelayConfigKey: 500}));
      await pumpEventQueue();
      expect(radio.opened, 1, reason: 'nobody hears it here');
      await cat.disconnect('flex-a');
    });

    test("a connected radio whose audio is picked or rebuffered reconnects to take it", () async {
      // Its links to the audio engine are made as it connects: a choice left
      // for the next connect is one the operator does not hear.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
        },
      }, registry: radio.registry);
      // A set's radio: only those are heard, and rebuffered.
      await cat.setRadio1(const LocalRadio('flex-a'));
      await cat.connect('flex-a');
      var node = cat.nodeFor('flex-a')!;
      await cat.updateNode(node.copyWith(config: {...node.config, receiveAudioDelayConfigKey: 40}));
      await pumpEventQueue();
      expect(radio.opened, 1, reason: 'buffering a radio nobody hears here');
      await cat.setHearsInHalo('flex-a', true);
      await pumpEventQueue();
      expect(radio.opened, 2);
      node = cat.nodeFor('flex-a')!;
      await cat.updateNode(node.copyWith(config: {...node.config, receiveAudioDelayConfigKey: 100}));
      await pumpEventQueue();
      expect(radio.opened, 3);
      expect(cat.stateFor('flex-a').status, EquipmentStatus.connected);
      // Out of its set it is muted, not dropped: its CAT, scope and meters
      // stay up.
      await cat.setRadio1(null);
      await pumpEventQueue();
      expect(radio.opened, 3);
      await cat.disconnect('flex-a');
    });

    test('keep the slices the radio says are open, from whichever slice says so, and offer none of them while it is off', () async {
      // Kept to name a set's slice, and whose it is, while the radio is off; never to offer one,
      // which a slice closed since would turn into a set on nothing.
      final radio = _FakeFlexRadio();
      final cat = await load({
        'version': 4,
        'nodes': {
          'flex-a': {...flex('0'), 'typeKey': _fakeFlexTypeKey},
          'flex-b': {...flex('1'), 'typeKey': _fakeFlexTypeKey},
        },
        // Set B on slice B: a slice entry nothing uses goes once the radio is heard.
        ..._setBOn('flex-b'),
      }, registry: radio.registry);
      await cat.connect('flex-a/rx:1');
      radio.say(
        'S1|client 0x2 connected program=Maestro\n'
        'S1|slice 0 in_use=1 index_letter=A\n'
        'S1|slice 1 in_use=1 index_letter=B\n'
        'S1|slice 2 in_use=1 index_letter=C client_handle=0x2\n'
        'S1|slice 3 in_use=0 index_letter=D\n',
      );
      await pumpEventQueue();
      expect((await saved())['nodes']['flex-a']['config'][flexKnownSlicesConfigKey], [
        {'key': '0', 'label': 'A'},
        {'key': '1', 'label': 'B'},
        {'key': '2', 'label': 'C', 'usedBy': 'Maestro', 'holder': 'Maestro', 'app': 'Maestro'},
      ], reason: "slice B's report lands on the device, and only the open slices");
      await cat.disconnect('flex-a/rx:1');
      expect(cat.flexSlicesToAdd('flex-a'), isEmpty, reason: 'what the radio had open is no account of what it has now');
    });

    test('follow the device: an edit to its address is every slice\'s, and removing it removes them all', () async {
      final cat = await load({
        'version': 4,
        'nodes': {'flex-a': flex('0'), 'flex-b': flex('1')},
      });
      final slice = cat.nodeFor('flex-a/rx:1')!;
      await cat.updateNode(slice.copyWith(config: {...slice.config, voiceOutputConfigKey: 'Set B speakers'}));
      final device = cat.nodeFor('flex-a')!;
      await cat.updateNode(device.copyWith(config: {...device.config, 'host': 'flex.lan', voiceOutputConfigKey: 'Set A speakers'}));
      // Left on the old address, slice B would be a radio of its own on the
      // next load. Given the device's sound devices, set B's voice messages
      // would play on set A's.
      expect(cat.nodeFor('flex-a/rx:1')!.config, {'host': 'flex.lan', 'port': 4992, 'slice': '1', voiceOutputConfigKey: 'Set B speakers'});
      // How far behind the radio's audio may fall is set once, in its
      // editor, for every slice: a slice has no editor of its own.
      final edited = cat.nodeFor('flex-a')!;
      await cat.updateNode(edited.copyWith(config: {...edited.config, receiveAudioDelayConfigKey: 250}));
      expect(cat.nodeFor('flex-a/rx:1')!.config[receiveAudioDelayConfigKey], 250);
      await cat.removeNode('flex-a');
      expect(cat.nodes, isEmpty);
    });
  });

  // A slider's every step stored would write the preferences dozens of times
  // a second; stored at the end only, it is heard as it moves all the same.
  test("the mix's volume and each radio's level are heard as they move, and stored as the drag ends", () async {
    final cat = await load({'version': 4, 'nodes': <String, dynamic>{}});
    await cat.setMixVolume(0.3);
    await cat.setMixLevel('flex-a', 0.6);
    expect((cat.mixVolume, cat.mixLevel('flex-a')), (0.3, 0.6));
    expect((settings.stationVolume, settings.radioLevel('flex-a')), (1.0, 1.0), reason: 'not stored mid-drag');
    await cat.setMixVolume(0.4, store: true);
    await cat.setMixLevel('flex-a', 0.7, store: true);
    expect((settings.stationVolume, settings.radioLevel('flex-a')), (0.4, 0.7));
    expect((cat.mixVolume, cat.mixLevel('flex-a')), (0.4, 0.7));
  });

  // While split, the station listens on one side: the side it transmits on starts muted, so going
  // split never doubles what the operator hears. Once they unmute it, that is how they want it,
  // and the next split keeps it; muting it again is the default, and stores nothing.
  test("a split's transmit side is muted in the mix until the operator unmutes it, and stays as they leave it", () async {
    final cat = await load({'version': 4, 'nodes': <String, dynamic>{}});
    expect(cat.mixMuted(splitMixKey('flex-a')), isTrue);
    expect(cat.mixMuted('flex-a'), isFalse, reason: 'the radio itself is heard');
    await cat.setMixMuted(splitMixKey('flex-a'), false);
    expect(settings.radioMuted(splitMixKey('flex-a')), isFalse);
    await cat.setMixMuted(splitMixKey('flex-a'), true);
    expect(settings.radioMuted(splitMixKey('flex-a')), isTrue);
    expect(settings.radioMuted('flex-a'), isFalse);
  });

  test('a remote K4 added is both its receivers, and the Main keeps the VFO', () async {
    final cat = await load({'version': 4, 'nodes': <String, dynamic>{}});
    final added = await cat.addNode(typeKey: 'k4-remote', config: {'host': '192.0.2.4', 'remotePort': 9204});
    expect(cat.nodes.map((node) => node.uuid), [added.uuid, '${added.uuid}/rx:sub']);
    expect(cat.radio1, LocalRadio(added.uuid));
  });

  test('an Everyware rotor and switch are their server\'s, named by what the server calls them', () async {
    final cat = await load({
      'version': 4,
      'nodes': {
        'server': {'typeKey': 'gh-everyware-tcp', 'name': 'WU2X'},
        'rotor-node': {
          'typeKey': 'gh-everyware-rotor',
          'name': 'Tower 1',
          'config': {'everywareServer': 'server', 'everywareDevice': 'Tower 1'},
        },
        'switch-node': {
          'typeKey': 'gh-everyware-directional',
          'name': 'Stack/Dir',
          'config': {'everywareServer': 'server', 'everywareDevice': 'Stack/Dir'},
        },
      },
    });
    // A map switch is a switch on the wire: its kind there, not the rotator
    // it is picked as, is what keeps its id when it is retyped.
    expect(cat.nodes.map((node) => node.uuid), ['server', 'server/rotator:Tower 1', 'server/switch:Stack%2FDir']);
    expect((await saved())['forwarded'], isNull, reason: 'nothing saved yet');
    expect(cat.wiringFeedLabel('server/rotator:Tower 1'), 'Tower 1', reason: "its own name, not its server's");
  });
}

const _fakeFlexTypeKey = 'fake-flex';

/// A Flex the test speaks for, on a link that counts its connections. It
/// never says its handshake, so no subscription, and no meter socket, is
/// opened for it.
class _FakeFlexRadio {
  int opened = 0, closed = 0;

  /// Every command sent, on whichever of its connections.
  final sent = <String>[];
  _FakeConnection? _connection;

  late final _transport = _FakeLink(this);

  late final EquipmentRegistry registry = EquipmentRegistry(
    models: [
      EquipmentModel(
        key: 'fake-flex',
        category: kCategoryTransceiver,
        name: () => 'Fake Flex',
        variants: [EquipmentVariant(key: _fakeFlexTypeKey, driver: const FlexRadioDriver(), transport: _transport)],
      ),
    ],
    transports: {_transport.key: _transport},
  );

  void say(String text) => _connection!._data.add(Uint8List.fromList(utf8.encode(text)));
}

class _FakeLink extends EquipmentTransport {
  final _FakeFlexRadio radio;

  _FakeLink(this.radio);

  @override
  String get key => 'fake-flex-link';

  /// A network link's own fields, as the real one's: what a slice takes from
  /// its radio rather than holding as its own.
  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [
    {'type': 'field', 'key': 'host'},
    {'type': 'field', 'key': 'port'},
  ];

  @override
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel}) async {
    radio.opened++;
    return radio._connection = _FakeConnection(radio);
  }
}

class _FakeConnection implements EquipmentConnection {
  final _FakeFlexRadio radio;
  final _data = StreamController<Uint8List>();
  final _closed = Completer<void>();

  _FakeConnection(this.radio);

  @override
  Stream<Uint8List> get data => _data.stream;
  @override
  Future<void> get closed => _closed.future;
  @override
  void send(List<int> bytes) => radio.sent.add(utf8.decode(bytes));
  @override
  Future<void> close() async {
    if (_closed.isCompleted) return;
    radio.closed++;
    _closed.complete();
    unawaited(_data.close());
  }
}

/// A stored station whose set B is on [node].
Map<String, dynamic> _setBOn(String node) => {
  'positions': {
    'b': {
      'radio': {'local': node},
      'slots': <String, dynamic>{},
    },
  },
  'sets': {'B': 'b'},
};
