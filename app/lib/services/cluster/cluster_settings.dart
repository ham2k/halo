// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:halo_core/halo_core.dart';

import '../edition_keychain.dart';
import '../error_reporting_service.dart';
import '../settings_service.dart';

/// A node the operator can pick by name.
@immutable
class ClusterNode {
  const ClusterNode(this.name, this.host, this.port, {this.grid, this.location, this.software});

  /// The node's own callsign, as `show/configuration` names it.
  final String name;
  final String host;
  final int port;

  /// Where it is, for the picker's distance: its locator, from the node
  /// directory it was picked from.
  final String? grid;

  GridLocation? get position => gridToLocation(grid);

  /// Where it is, for the picker: a town, and a state, province or country.
  final String? location;

  /// The cluster program it runs, for the picker.
  final String? software;

  /// [location] and [software] on one line, for a plain-text label.
  String get description => [location, software].nonNulls.join(' · ');

  /// What a password is stored under: per host and port, so switching to
  /// another node and back keeps the first one's.
  String get address => '$host:$port';

  @override
  bool operator ==(Object other) => other is ClusterNode && other.host == host && other.port == port;

  @override
  int get hashCode => Object.hash(host, port);
}

/// Linked nodes open to any call's spot, North America first, then by region
/// (docs/design/cluster.md § Choosing a node). The first is the default.
const knownClusterNodes = [
  ClusterNode('K3LR', 'dx.k3lr.com', 23, grid: 'EN91se', location: 'West Middlesex, PA, USA', software: 'AR-Cluster'),
  ClusterNode('K1TTT', 'k1ttt.net', 7373, grid: 'FN32ll', location: 'Peru, MA, USA', software: 'AR-Cluster'),
  ClusterNode('W3LPL', 'dxc.w3lpl.net', 7373, grid: 'FM19lg', location: 'Glenwood, MD, USA', software: 'DXSpider'),
  ClusterNode('VA3MW-7', 'va3mw.dxcluster.net', 41112, grid: 'FN03hu', location: 'Thornhill, ON, Canada', software: 'DXSpider'),
  ClusterNode('K5DX', 'dxc.tdxs.net', 7373, grid: 'EM20ge', location: 'Houston, TX, USA', software: 'AR-Cluster'),
  ClusterNode('K0XM-5', 'dxc.k0xm.net', 7300, grid: 'EM29ua', location: 'Blue Springs, MO, USA', software: 'CC Cluster'),
  ClusterNode('NC7J', 'dxc.nc7j.com', 7373, grid: 'DN31xb', location: 'Syracuse, UT, USA', software: 'AR-Cluster'),
  ClusterNode('N6WS-6', 'n6ws.ddns.net', 7300, grid: 'CM95ra', location: 'Nipomo, CA, USA', software: 'DXSpider'),
  ClusterNode('K7AR', 'k7ar.net', 7374, grid: 'CN85sp', location: 'Vancouver, WA, USA', software: 'AR-Cluster'),
  ClusterNode('VE7CC-1', 've7cc.net', 23, grid: 'CN89re', location: 'Whonnock, BC, Canada', software: 'CC Cluster'),
  ClusterNode('PY1TSP-1', 'cluster.riodxgroup.com', 7000, grid: 'GG87mo', location: 'Teresópolis, Brazil', software: 'DXSpider'),
  ClusterNode('PY3NZ-8', 'dxc.baependi.com.br', 8000, grid: 'GF49kw', location: 'Porto Alegre, Brazil', software: 'DXSpider'),
  ClusterNode('CX2SA-8', 'cx2sa.net', 7300, grid: 'GF18ao', location: 'Salto, Uruguay', software: 'DXSpider'),
  ClusterNode('GB7DJK', 'gb7djk.dxcluster.net', 7300, grid: 'IO90px', location: 'Midhurst, England', software: 'DXSpider'),
  ClusterNode('DA0BCC-7', 'dx.da0bcc.de', 7300, grid: 'JN58td', location: 'Munich, Germany', software: 'DXSpider'),
  ClusterNode('S50CLX', 's50clx.si', 41112, grid: 'JN66xd', location: 'Cerkno, Slovenia', software: 'DXSpider'),
  ClusterNode('OK2CQR-1', 'hamqth.com', 7300, grid: 'JO70gg', location: 'Neratovice, Czechia', software: 'DXSpider'),
  ClusterNode('R5ACQ-1', 'dxc.r5acq.ru', 7373, grid: 'KO85', location: 'Moscow, Russia', software: 'DXSpider'),
  ClusterNode('UA0APV-1', 'ua0apv.i234.me', 7300, grid: 'NO66la', location: 'Krasnoyarsk, Russia', software: 'DXSpider'),
  ClusterNode('ZS2EZ-3', 'cluster.zs2ez.co.za', 7373, grid: 'KF26ta', location: 'Gqeberha, South Africa', software: 'CC Cluster'),
  ClusterNode('JG1VGX-9', '5925.jp', 7300, grid: 'PM95', location: 'Tokyo, Japan', software: 'DXSpider'),
  ClusterNode('JH1RFM-9', 'jh1rfm.ddo.jp', 7300, grid: 'PM96xk', location: 'Tochigi, Japan', software: 'DXSpider'),
  ClusterNode('6L0NJ', 'dxc.dx.or.kr', 23, grid: 'PM35jd', location: 'Gwangju, South Korea', software: 'AR-Cluster'),
  ClusterNode('9M2PJU-2', '9m2pju.hamradio.my', 7300, grid: 'OJ03', location: 'Kuala Lumpur, Malaysia', software: 'DXSpider'),
  ClusterNode('VK2AZ-2', 'dx.vkspotter.com', 7300, grid: 'QF56if', location: 'Penrith, Australia', software: 'DXSpider'),
  ClusterNode('VK4SE-1', 'vk4se.radio', 7300, grid: 'QG62pc', location: 'Upper Coomera, Australia', software: 'DXSpider'),
  ClusterNode('ZL2ARN-10', 'zl2arn.ddns.net', 7300, grid: 'RE79md', location: 'Waikanae, New Zealand', software: 'DXSpider'),
];

/// Where the cluster connection's settings live, in their own group.
abstract final class ClusterSettings {
  static const group = 'cluster';

  /// A [knownClusterNodes] name, or [custom].
  static const nodeKey = 'node';
  static const customHostKey = 'customHost';
  static const customPortKey = 'customPort';
  static const scrollbackKey = 'scrollback';

  /// False keeps the app off every node: nothing connects, and a session
  /// already open closes.
  static const connectKey = 'connect';

  /// False keeps the app from setting filters on the node: they belong to
  /// the call there, so they narrow the operator's other clients too.
  static const nodeFiltersKey = 'nodeFilters';

  static const custom = 'custom';

  static const scrollbackOptions = [500, 1000, 2000, 5000];
  static const defaultScrollback = 1000;

  /// The node the settings name. A custom node with no usable host falls
  /// back to the default rather than to nothing: a half-typed address must
  /// not leave the spotter with nowhere to post.
  static ClusterNode node(SettingsService settings) {
    final name = settings.settingValue(group, nodeKey);
    if (name == custom) {
      final host = '${settings.settingValue(group, customHostKey) ?? ''}'.trim();
      final raw = settings.settingValue(group, customPortKey);
      final port = raw is num ? raw.toInt() : int.tryParse('${raw ?? ''}'.trim());
      if (host.isNotEmpty) return ClusterNode(host, host, port != null && port >= 1 && port <= 65535 ? port : 23);
    }
    return knownClusterNodes.where((n) => n.name == name).firstOrNull ?? knownClusterNodes.first;
  }

  static bool connects(SettingsService settings) => settings.settingValue(group, connectKey) != false;

  static bool setsNodeFilters(SettingsService settings) => settings.settingValue(group, nodeFiltersKey) != false;

  static int scrollback(SettingsService settings) {
    final raw = settings.settingValue(group, scrollbackKey);
    final size = raw is num ? raw.toInt() : int.tryParse('${raw ?? ''}');
    return scrollbackOptions.contains(size) ? size! : defaultScrollback;
  }
}

/// Each node's password, in the platform keychain, per `host:port` — so
/// switching to another node and back keeps the first one's.
class ClusterPasswords {
  ClusterPasswords([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          // macOS: this edition's own FILE keychain service (edition_keychain.dart).
          EditionSecureStorage();

  final FlutterSecureStorage _storage;

  String _key(ClusterNode node) => 'cluster.${node.address}.password';

  /// Null when none is stored, or when secure storage is unavailable — which
  /// the node then reports as a password it was not given.
  Future<String?> read(ClusterNode node) async {
    try {
      return await _storage.read(key: _key(node));
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cluster:password-read');
      return null;
    }
  }

  /// Stores [value], or clears it when empty. Returns whether it landed.
  Future<bool> write(ClusterNode node, String? value) async {
    try {
      if (value == null || value.isEmpty) {
        await _storage.delete(key: _key(node));
      } else {
        await _storage.write(key: _key(node), value: value);
      }
      return true;
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cluster:password-write');
      return false;
    }
  }
}
