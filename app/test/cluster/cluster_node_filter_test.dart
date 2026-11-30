// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cluster/cluster_node_filter.dart';
import 'package:ham2k_logger/services/cluster/cluster_protocol.dart';

void main() {
  const twentyAndForty = ClusterSpotFilter(bands: {'40m', '20m'}, skimmers: {ClusterSkimmers.cw}, spotterContinents: {'NA'});

  group('fromJson', () {
    test('reads the fields extensions send', () {
      final filter = ClusterSpotFilter.fromJson({
        'bands': ['20m', '40m'],
        'skimmers': ['cw'],
        'spotterContinents': ['na'],
      });
      expect(filter, twentyAndForty);
    });

    test('refuses what it cannot set, rather than setting less than was asked', () {
      // Each would otherwise be dropped silently, and the node filter built
      // from what is left could be narrower than the subscriber meant.
      for (final bad in [
        {
          'bands': ['20 m'],
        },
        {
          'skimmers': ['ft8'],
        },
        {
          'spotterContinents': ['Europe'],
        },
        {
          'modes': ['cw'],
        },
        {'bands': <String>[]},
        {'spotterContinents': <String>[]},
        {'bands': '20m'},
      ]) {
        expect(() => ClusterSpotFilter.fromJson(bad), throwsFormatException, reason: '$bad');
      }
    });
  });

  group('union', () {
    test('a field one subscriber leaves open stays open', () {
      // Intersecting instead would set the node to what only some asked for,
      // starving the subscriber that wanted every band.
      final union = ClusterSpotFilter.union([
        twentyAndForty,
        const ClusterSpotFilter(spotterContinents: {'EU'}),
      ]);
      expect(union!.bands, isNull);
      expect(union.spotterContinents, {'NA', 'EU'});
      expect(union.skimmers, {ClusterSkimmers.cw});
    });

    test('bands and skimmers add up', () {
      final union = ClusterSpotFilter.union([
        twentyAndForty,
        const ClusterSpotFilter(bands: {'10m'}, skimmers: {ClusterSkimmers.ft}, spotterContinents: {'NA'}),
      ]);
      expect(union, const ClusterSpotFilter(bands: {'40m', '20m', '10m'}, skimmers: {ClusterSkimmers.cw, ClusterSkimmers.ft}, spotterContinents: {'NA'}));
    });

    test('no filters is no union: the node is left as it is', () {
      expect(ClusterSpotFilter.union(const []), isNull);
    });
  });

  group('commands', () {
    // The commands below are the ones each node took on the wire.

    test('AR-Cluster gets one expression, which opts out of FT spots unless named', () {
      final built = clusterNodeFilterCommands(ClusterProgram.arCluster, twentyAndForty);
      expect(built.commands, [
        'SET DX FILTER ((Freq>=7000 And Freq<=7300) Or (Freq>=14000 And Freq<=14350)) And SpotterCont=[NA] And (Not Skimmer Or (Skimmer And Mode=[CW]))',
      ]);
      expect(built.applied, twentyAndForty);
      expect(clusterNodeFilterCommands(ClusterProgram.arCluster, const ClusterSpotFilter(skimmers: {ClusterSkimmers.ft})).commands, [
        'SET DX FILTER (Not Skimmer Or FtSkimmer)',
      ]);
    });

    test('DXSpider clears first, then sets ranges, zones and skimmer categories', () {
      final built = clusterNodeFilterCommands(ClusterProgram.dxSpider, twentyAndForty);
      expect(built.commands, ['clear/spots all', 'accept/spots 1 on 7000/7300,14000/14350 and by_zone 1,2,3,4,5,6,7,8,40', 'set/skimmer cw beacon']);
      expect(clusterNodeFilterCommands(ClusterProgram.dxSpider, const ClusterSpotFilter()).commands, ['clear/spots all', 'unset/skimmer']);
    });

    test('DXSpider zones cover every zone a continent has stations in', () {
      // Zone 20 holds the Balkans (EU) and Turkey and Cyprus (AS); zone 40
      // Iceland (EU) and Greenland (NA). Missing one drops that spotter.
      String zones(String continent) => clusterNodeFilterCommands(ClusterProgram.dxSpider, ClusterSpotFilter(spotterContinents: {continent})).commands[1];
      expect(zones('EU'), contains('by_zone 14,15,16,17,20,40'));
      expect(zones('AS'), contains('20,21'));
      expect(zones('NA'), endsWith(',40'));
      expect(zones('OC'), contains('by_zone 12,'), reason: 'Easter Island is in zone 12');
    });

    test('CC Cluster rejects only the bands not asked for, never a wanted one', () {
      final built = clusterNodeFilterCommands(ClusterProgram.ccCluster, twentyAndForty);
      final reject = built.commands.firstWhere((c) => c.startsWith('SET/FILTER DXBM/REJECT '));
      final pairs = reject.substring('SET/FILTER DXBM/REJECT '.length).split(',');
      expect(pairs.where((p) => p.startsWith('20-') || p.startsWith('40-')), isEmpty);
      expect(pairs, containsAll(['160-CW', '160-SSB', '30-CW', '30-RTTY', '60-SSB']));
      // Pairs the node answers "Invalid Filter" to, which would read as a
      // refusal and leave the filter unset.
      expect(pairs, isNot(anyOf(contains('160-RTTY'), contains('60-CW'), contains('30-SSB'))));
      expect(built.commands.first, 'SET/NOFILTER');
      expect(built.commands[1], 'SET/FILTER DXBM/OFF', reason: "the reset puts back the sysop's band filter, which rejects wanted spots");
      expect(built.commands.sublist(3), ['SET/SKIMMER', 'SET/CW', 'SET/NOFT8', 'SET/NOFT4']);
    });

    test('CC Cluster reports what it could not narrow as open', () {
      final applied = clusterNodeFilterCommands(ClusterProgram.ccCluster, twentyAndForty).applied;
      expect(applied.spotterContinents, isNull, reason: 'it has no continent filter');
      // A band it has no token for is never rejected, so it comes through.
      expect(applied.bands, containsAll(['40m', '20m', '4m', '23cm']));
      expect(applied.bands, isNot(contains('80m')));
    });

    test('digital skimmers without CW turn the CW skimmers off on CC Cluster', () {
      final commands = clusterNodeFilterCommands(ClusterProgram.ccCluster, const ClusterSpotFilter(skimmers: {ClusterSkimmers.digital})).commands;
      expect(commands, containsAllInOrder(['SET/SKIMMER', 'SET/NOCW']));
    });
  });

  test("DXSpider's refusal of a filter term counts as one", () {
    // Its wording starts with none of the usual refusal words: missed, the
    // filter would read as set while the node kept the old one.
    expect(isFilterRefusal("token 'by_cont' not recognised"), isTrue);
    expect(isFilterRefusal('Filter 1 updated for KI2D.pl'), isFalse);
  });

  group('node info', () {
    test('the prompt names the program and the node, and the banner the version', () {
      expect(clusterProgramFromPrompt('KI2D de K3LR 29-Nov 1655Z arc6>'), ClusterProgram.arCluster);
      expect(clusterProgramFromPrompt('KI2D de W3LPL 29-Nov-2026 1648Z dxspider >'), ClusterProgram.dxSpider);
      expect(clusterProgramFromPrompt('KI2D de VE7CC-1 29-Nov-2026 1648Z   CCC >'), ClusterProgram.ccCluster);
      expect(clusterProgramFromPrompt('KI2D de N0DE 29-Nov 1655Z clx >'), isNull);
      expect(clusterNodeCallFromPrompt('KI2D de VE7CC-1 29-Nov-2026 1648Z   CCC >'), 'VE7CC-1');
      expect(clusterVersionFrom('|           Running AR-Cluster Version: 6.6.247.15'), '6.6.247.15');
      expect(clusterVersionFrom('running DXSpider V1.57 build 687'), '1.57');
      expect(clusterVersionFrom('Running CC Cluster software version 3.397'), '3.397');
      expect(clusterVersionFrom('Welcome to the W3LPL-Beta DX-Spider Telnet Server'), isNull);
    });
  });
}
