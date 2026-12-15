// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/station_positions.dart' show kSlotReceiveAntenna;
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/views/antenna_picker.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('closestAntenna', () {
    final nodes = [
      for (final name in ['DX Commander', 'Hexbeam', 'Hex Junior', 'EFHW 40', 'Dummy Load', 'Comet'])
        EquipmentNode(uuid: name, typeKey: 'antenna-none', name: name),
    ];
    String? match(String query) => closestAntenna(nodes, query, (node) => node.name)?.name;

    // A short word typed at a pileup has to land on the antenna the operator means, not on
    // whichever happens to hold those letters first.
    test('the name, then one starting with it, before one only holding it', () {
      expect(match('hex junior'), 'Hex Junior', reason: 'the whole name wins over a prefix');
      expect(match('hex'), 'Hexbeam', reason: 'two start with it: the first listed');
      expect(match('jun'), 'Hex Junior', reason: 'a word of it starts so');
      expect(match('com'), 'Comet', reason: 'a name starting with it wins over a word in a name listed first');
      expect(match('beam'), 'Hexbeam', reason: 'held inside the name');
      expect(match('dxc'), 'DX Commander', reason: 'spaces aside');
      expect(match('dmld'), 'Dummy Load', reason: 'its letters in order');
      expect(match('yagi'), isNull, reason: 'nothing like it is no antenna at all');
    });
  });

  group('ANT, TX and RX', () {
    late HaLoServices services;
    late Map<String, String> ids;

    setUp(() async {
      services = (await makeHaLoServices()).services;
      ids = {};
      for (final (name, bands) in [
        ('Hexbeam', ['20m']),
        ('DX Commander', <String>[]),
        ('EFHW', ['40m']),
        ('Dummy Load', <String>[]),
      ]) {
        final node = await services.cat.addNode(typeKey: 'antenna-none', name: name, config: {'bands': bands});
        ids[name] = node.uuid;
      }
      services.radio.setVfo('vfoA', band: '20m');
    });

    String? picked() => services.cat.designatedFor(kCategoryAntenna);

    test('a name picks the antenna most like it, among those on the band', () async {
      final outcome = antennaCommandAction(services, {'side': 'tx', 'name': 'hex'});
      await pumpEventQueue();
      expect(picked(), ids['Hexbeam']);
      expect(outcome, (text: 'Antenna: Hexbeam', failed: false));
      final efhw = antennaCommandAction(services, {'side': 'tx', 'name': 'efhw'});
      expect(efhw?.failed, isTrue, reason: 'the EFHW is cut for 40m');
      await pumpEventQueue();
      expect(picked(), ids['Hexbeam'], reason: 'a name that matches nothing leaves the antenna alone');
    });

    // The list wraps both ways, so NEXT and PREV bound to keys never dead-end.
    test('NEXT and PREV step through the band list, wrapping', () async {
      antennaCommandAction(services, {'side': 'tx', 'name': 'hexbeam'});
      await pumpEventQueue();
      antennaCommandAction(services, {'side': 'tx', 'step': 'next'});
      await pumpEventQueue();
      expect(picked(), ids['DX Commander']);
      antennaCommandAction(services, {'side': 'tx', 'step': 'prev'});
      await pumpEventQueue();
      antennaCommandAction(services, {'side': 'tx', 'step': 'prev'});
      await pumpEventQueue();
      expect(picked(), ids['Dummy Load'], reason: 'before the first is the last; the EFHW is not on 20m');
    });

    // Routed anyway, a receive pick on a radio with one jack would move the transmit antenna.
    test('RX on a radio that receives on its transmit antenna says so', () async {
      final outcome = antennaCommandAction(services, {'side': 'rx', 'step': 'next'});
      expect(outcome, (text: t.commands.antennaNoReceive, failed: true));
      await pumpEventQueue();
      expect(services.cat.designatedFor(kSlotReceiveAntenna), isNull);
    });
  });
}
