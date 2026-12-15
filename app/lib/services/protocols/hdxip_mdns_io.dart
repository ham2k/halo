// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Finding HDXIP peers over mDNS, and being found (§7). A peer advertises
// `_hdxip._tcp` and `_hdxip._udp`, with its program, its version and the
// ADIF version it speaks in TXT.
//
// Browsing is the app's own (mdns_io.dart). Advertising goes through the
// platform's responder where it has one an app may ask — NetService on
// iOS and macOS, NsdManager on Android, both behind the `ham2k/bonjour`
// channel — and through the app's own responder on Windows and Linux
// (mdns_responder_io.dart).

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';

import '../cat/transports/mdns_io.dart';
import '../error_reporting_service.dart';
import 'hdxip_mdns.dart';
import 'mdns_responder_io.dart';

const _types = ['_hdxip._tcp', '_hdxip._udp'];

Future<List<HdxipPeer>> discoverHdxipPeers({Duration wait = const Duration(seconds: 2)}) async {
  final found = <String, ({MdnsService service, Set<String> transports})>{};
  Future<void> browse(String type) async {
    final subscription = mdnsBrowse('$type.local').listen((service) {
      final key = service.instance.toLowerCase();
      final known = found[key];
      found[key] = (service: known?.service ?? service, transports: {...?known?.transports, type.substring(type.length - 3)});
    }, onError: (Object e, StackTrace st) => ErrorReportingService.report(HdxipMdnsFailure('browse for $type', e), st, context: 'protocols:hdxip-browse'));
    await Future<void>.delayed(wait);
    await subscription.cancel();
  }

  await Future.wait(_types.map(browse));

  final locals = _advertised.isEmpty ? const <String>{} : await _localAddresses();
  final peers = <HdxipPeer>[];
  for (final (:service, :transports) in found.values) {
    String address;
    try {
      address = (await lookupHost(service.host)).address;
    } catch (_) {
      // Gone between its answer and the lookup: not a peer now.
      continue;
    }
    // This app's own advertisement, whatever name the platform gave it:
    // a responder renames an instance that clashes, and the app's own
    // responder spells it as a DNS label.
    if (locals.contains(address) && _advertised.values.any((ours) => ours.port == service.port)) continue;
    final txt = service.txt;
    peers.add(
      HdxipPeer(
        name: service.instance,
        address: address,
        port: service.port,
        transports: transports.toList()..sort(),
        program: txt['id'],
        programVersion: txt['pver'],
        call: txt['call'],
        adifVersion: txt['adif'],
      ),
    );
  }
  return peers..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
}

/// Every address this device answers on, loopback included.
Future<Set<String>> _localAddresses() async {
  final interfaces = await NetworkInterface.list(includeLoopback: true, type: InternetAddressType.IPv4);
  return {
    for (final interface in interfaces)
      for (final address in interface.addresses) address.address,
  };
}

const _bonjour = MethodChannel('ham2k/bonjour');

final Map<int, ({int port, List<Object> ids})> _advertised = {};
var _nextAdvertisement = 1;

Future<int> advertiseHdxip({required String instance, required int port, required Map<String, String> txt}) async {
  final ids = <Object>[];
  try {
    for (final type in _types) {
      if (Platform.isIOS || Platform.isMacOS || Platform.isAndroid) {
        final id = await _bonjour.invokeMethod<int>('publish', {'type': '$type.', 'name': instance, 'port': port, 'txt': txt});
        if (id == null) throw PlatformException(code: 'no-id', message: 'the platform published nothing');
        ids.add(id);
      } else {
        ids.add(await MdnsResponder.shared.publish(type: type, instance: instance, port: port, txt: txt));
      }
    }
  } catch (_) {
    await _withdraw(ids);
    rethrow;
  }
  final id = _nextAdvertisement++;
  _advertised[id] = (port: port, ids: ids);
  return id;
}

Future<void> stopAdvertisingHdxip(int id) async {
  final advertised = _advertised.remove(id);
  if (advertised != null) await _withdraw(advertised.ids);
}

Future<void> _withdraw(List<Object> ids) async {
  for (final id in ids) {
    if (Platform.isIOS || Platform.isMacOS || Platform.isAndroid) {
      try {
        await _bonjour.invokeMethod<void>('unpublish', {'id': id});
      } on PlatformException catch (e, st) {
        // The others still go: one the platform kept is dropped with the app.
        ErrorReportingService.report(HdxipMdnsFailure('withdrawal', e), st, context: 'protocols:hdxip-unpublish');
      }
    } else {
      await MdnsResponder.shared.unpublish(id as int);
    }
  }
}

/// The TXT an advertisement carries (§7.2).
Map<String, String> hdxipTxt({required String programId, required String programVersion, String? call}) => {
  'version': hdxipDiscoveryVersion,
  'adif': hdxipAdifVersion,
  'id': programId,
  'pver': programVersion,
  if (call != null && call.isNotEmpty) 'call': call,
};
