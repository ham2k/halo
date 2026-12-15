// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Multicast DNS responder (RFC 6762) for the services the app advertises
// where the platform gives an app no responder to ask: Windows and Linux.
// Apple's platforms and Android publish through their own (NetService,
// NsdManager; hdxip_mdns_io.dart), which also own port 5353 there.
//
// It answers for one host name of its own, `<this computer>-ham2k.local`,
// so it never contends with the OS's answers for the machine's own name,
// and for each service instance published under it. Each instance name is
// probed for first and renamed `NR0Q-Ham2K (2)` when another responder
// answers for it (§8.1, §9), as NetService and NsdManager rename theirs;
// then it is announced, and says goodbye as it is withdrawn (§8.3, §10.1).

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../cat/transports/mdns_codec.dart';

/// RFC 6762 §10's TTLs: short for what names this host, long for what
/// names the service.
const _hostTtl = 120;
const _serviceTtl = 4500;

const _servicesQuery = '_services._dns-sd._udp.local';

/// §8.1: three probes, 250 ms apart.
const _probes = 3;
const _probeGap = Duration(milliseconds: 250);

class _Published {
  /// `_hdxip._tcp.local`.
  final String type;

  /// `NR0Q-Ham2K._hdxip._tcp.local`, in the case it is published in.
  final String instance;
  final int port;
  final Map<String, String> txt;

  const _Published(this.type, this.instance, this.port, this.txt);
}

class MdnsResponder {
  static final shared = MdnsResponder();

  final Map<int, _Published> _published = {};
  var _nextId = 1;
  RawDatagramSocket? _socket;
  Future<RawDatagramSocket>? _binding;
  List<String> _addresses = const [];

  /// Instance names being probed for, each true once another responder
  /// has answered for it.
  final Map<String, bool> _probing = {};

  /// This responder's own host name.
  final String host = '${_label(Platform.localHostname)}-ham2k.local';

  /// Publishes [instance] (`NR0Q-Ham2K`) of [type] (`_hdxip._tcp`) on
  /// [port], announcing it at once. Answers an id for [unpublish].
  Future<int> publish({required String type, required String instance, required int port, Map<String, String> txt = const {}}) async {
    final RawDatagramSocket socket;
    try {
      socket = await (_binding ??= _bind());
    } catch (_) {
      // The next publish binds afresh: the network may be back by then.
      _binding = null;
      rethrow;
    }
    final service = _Published('$type.local', await _unclaimed(socket, _label(instance), '$type.local'), port, txt);
    final id = _nextId++;
    _published[id] = service;
    await _refreshAddresses();
    _announce(socket, service, ttl: null);
    // Twice, a second apart (§8.3): one datagram on Wi-Fi is easily lost.
    Timer(const Duration(seconds: 1), () {
      if (identical(_published[id], service)) _announce(socket, service, ttl: null);
    });
    return id;
  }

  Future<void> unpublish(int id) async {
    final service = _published.remove(id);
    final socket = _socket;
    if (service == null || socket == null) return;
    _announce(socket, service, ttl: 0);
    if (_published.isEmpty) {
      _socket = null;
      _binding = null;
      // After the goodbye has left.
      Timer(const Duration(milliseconds: 200), socket.close);
    }
  }

  /// `[label].[type]`, or the first of `[label] (2)`, `[label] (3)`, ...
  /// that no other responder answers for while it is probed.
  Future<String> _unclaimed(RawDatagramSocket socket, String label, String type) async {
    for (var n = 1; n <= 20; n++) {
      final suffix = n == 1 ? '' : ' ($n)';
      final candidate = '${label.length + suffix.length > 63 ? label.substring(0, 63 - suffix.length) : label}$suffix.$type';
      final key = normalizeMdnsName(candidate);
      if (_published.values.any((service) => normalizeMdnsName(service.instance) == key)) continue;
      _probing[key] = false;
      for (var probe = 0; probe < _probes && _probing[key] == false; probe++) {
        _send(socket, buildMdnsQuery([(name: candidate, type: mdnsTypeAny)]), InternetAddress(mdnsGroup), mdnsPort);
        await Future<void>.delayed(_probeGap);
      }
      if (_probing.remove(key) == false) return candidate;
    }
    throw StateError('mDNS: every name for $label.$type is taken on this network');
  }

  /// Marks each name being probed for that [datagram] answers for.
  void _hearProbeAnswers(Datagram datagram) {
    for (final record in parseMdnsResponse(datagram.data)) {
      if (_probing.containsKey(record.name)) _probing[record.name] = true;
    }
  }

  Future<RawDatagramSocket> _bind() async {
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, mdnsPort, reuseAddress: true, reusePort: Platform.isLinux);
    final group = InternetAddress(mdnsGroup);
    for (final interface in await NetworkInterface.list(type: InternetAddressType.IPv4)) {
      try {
        socket.joinMulticast(group, interface);
      } on SocketException catch (e) {
        debugPrint('[mdns-responder] join on ${interface.name} refused: $e');
      } on OSError catch (e) {
        debugPrint('[mdns-responder] join on ${interface.name} refused: $e');
      }
    }
    socket
      ..multicastLoopback = true
      ..listen((event) {
        if (event != RawSocketEvent.read) return;
        final datagram = socket.receive();
        if (datagram == null) return;
        if (_probing.isNotEmpty) _hearProbeAnswers(datagram);
        _answer(socket, datagram);
      }, onError: (Object e) => debugPrint('[mdns-responder] socket failed: $e'));
    _socket = socket;
    return socket;
  }

  Future<void> _refreshAddresses() async {
    _addresses = [
      for (final interface in await NetworkInterface.list(type: InternetAddressType.IPv4))
        for (final address in interface.addresses)
          if (!address.isLoopback && !address.isLinkLocal) address.address,
    ];
  }

  List<MdnsAnswer> _hostRecords(int? ttl) => [
    for (final address in _addresses) MdnsAnswer(name: host, type: mdnsTypeA, ttl: ttl ?? _hostTtl, address: address),
  ];

  List<MdnsAnswer> _serviceRecords(_Published service, int? ttl) => [
    MdnsAnswer(name: service.instance, type: mdnsTypeSrv, ttl: ttl ?? _hostTtl, target: host, port: service.port),
    MdnsAnswer(name: service.instance, type: mdnsTypeTxt, ttl: ttl ?? _serviceTtl, txt: service.txt),
  ];

  void _announce(RawDatagramSocket socket, _Published service, {required int? ttl}) {
    final packet = buildMdnsResponse([
      MdnsAnswer(name: service.type, type: mdnsTypePtr, ttl: ttl ?? _serviceTtl, target: service.instance),
      ..._serviceRecords(service, ttl),
      // The host's address goes with a goodbye only when nothing else is
      // published under it.
      if (ttl != 0 || _published.isEmpty) ..._hostRecords(ttl),
    ]);
    _send(socket, packet, InternetAddress(mdnsGroup), mdnsPort);
  }

  void _send(RawDatagramSocket socket, Uint8List packet, InternetAddress to, int port) {
    try {
      socket.send(packet, to, port);
    } on SocketException catch (e) {
      debugPrint('[mdns-responder] send to ${to.address} failed: $e');
    }
  }

  void _answer(RawDatagramSocket socket, Datagram datagram) {
    final (:id, :questions) = parseMdnsQuery(datagram.data);
    if (questions.isEmpty || _published.isEmpty) return;
    final answers = <MdnsAnswer>[];
    final additional = <MdnsAnswer>[];
    void add(List<MdnsAnswer> into, Iterable<MdnsAnswer> records) {
      for (final record in records) {
        final duplicate = [...answers, ...additional].any(
          (known) =>
              known.type == record.type &&
              normalizeMdnsName(known.name) == normalizeMdnsName(record.name) &&
              known.target == record.target &&
              known.address == record.address,
        );
        if (!duplicate) into.add(record);
      }
    }

    final asked = <MdnsQuestion>[];
    for (final question in questions) {
      final before = answers.length;
      final any = question.type == mdnsTypeAny;
      if (question.name == _servicesQuery && (any || question.type == mdnsTypePtr)) {
        add(
          answers,
          {
            for (final service in _published.values) service.type,
          }.map((type) => MdnsAnswer(name: _servicesQuery, type: mdnsTypePtr, ttl: _serviceTtl, target: type)),
        );
      }
      for (final service in _published.values) {
        if (question.name == service.type && (any || question.type == mdnsTypePtr)) {
          add(answers, [MdnsAnswer(name: service.type, type: mdnsTypePtr, ttl: _serviceTtl, target: service.instance)]);
          add(additional, [..._serviceRecords(service, null), ..._hostRecords(null)]);
        } else if (question.name == normalizeMdnsName(service.instance)) {
          add(answers, [
            for (final record in _serviceRecords(service, null))
              if (any || record.type == question.type) record,
          ]);
          add(additional, _hostRecords(null));
        }
      }
      if (question.name == normalizeMdnsName(host) && (any || question.type == mdnsTypeA)) add(answers, _hostRecords(null));
      if (answers.length > before) asked.add(question);
    }
    if (answers.isEmpty) return;

    // A one-shot querier, asking from a port of its own, takes the answer
    // there with its id and questions echoed (§6.7); one that set the QU
    // bit takes it by unicast; everyone else hears it on the group.
    if (datagram.port != mdnsPort) {
      _send(socket, buildMdnsResponse(answers, additional: additional, id: id, questions: asked), datagram.address, datagram.port);
    } else if (asked.every((question) => question.unicast)) {
      _send(socket, buildMdnsResponse(answers, additional: additional), datagram.address, mdnsPort);
    } else {
      _send(socket, buildMdnsResponse(answers, additional: additional), InternetAddress(mdnsGroup), mdnsPort);
    }
  }
}

/// [name] as one DNS label: no dots, at most 63 bytes.
String _label(String name) {
  final label = name.split('.').first.replaceAll(RegExp(r'[^A-Za-z0-9 _-]'), '-');
  return label.length > 63 ? label.substring(0, 63) : (label.isEmpty ? 'ham2k' : label);
}
