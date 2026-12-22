// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP over UDP and TCP (hdxip_codec.dart in halo_core says what the
// messages are; the spec's sections are cited as §n). Both ends of both
// transports: a receiver on one port number takes batches over UDP and TCP
// alike, and a sender delivers one batch to a peer and says how many it
// took.
//
// UDP is the spec's acknowledged exchange (§5.2): the header until it is
// acknowledged, every record with its SEQ until each is, then the closing
// count. TCP is newline-delimited JSON (§4): a header, then its records,
// one per line. Neither carries a query here: this app asks peers for
// records over TCP, and answers nobody's.
//
// Every socket is IPv4 and every peer is on the local network: a datagram
// or a connection from anywhere else is dropped unanswered.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:halo_core/halo_core.dart';

import '../cat/transports/mdns_io.dart' show lookupHost;
import '../error_reporting_service.dart';
import 'hdxip_transport.dart';
import 'protocol_address.dart';

/// How long a sender waits for each answer before sending again, and how
/// many times it sends. A LAN answers in milliseconds; a peer that has not
/// answered in three seconds is not there.
const _udpAnswerWait = Duration(seconds: 1);
const _udpTries = 3;

/// How long a TCP sender waits for the receiver's closing count, which the
/// spec does not require a receiver to send.
const _tcpCountWait = Duration(seconds: 2);

/// How long a TCP query waits for the whole answer.
const _tcpQueryWait = Duration(seconds: 30);

/// How long a UDP batch with records missing waits for the rest before
/// what arrived is handed over, and how long a delivered one is remembered
/// so a retransmission is acknowledged again rather than taken anew.
const _udpBatchIdle = Duration(seconds: 15);
const _udpBatchMemory = Duration(seconds: 60);

/// A TCP connection that says nothing for this long is closed.
const _tcpIdle = Duration(seconds: 60);

/// The most one batch may hold, and the longest line a TCP peer may send:
/// far above a real log's, and what keeps a peer from filling memory.
const maxHdxipRecords = 10000;
const _maxLineBytes = 1024 * 1024;

/// The most a query's answer may hold: a program's whole log, which a first
/// pull asks for. Written as ADIF as it arrives, about 300 bytes a contact.
const maxHdxipQueryRecords = 500000;

/// How many numbers to try when the system picks one: each is free for UDP,
/// and is taken for TCP only by chance.
const _pickedPortAttempts = 8;

/// One number for both transports. With [port] 0 the system picks it for UDP
/// alone, so TCP can already hold it — another program's socket or one of
/// this app's own, which Dart refuses before the OS does, with no OS error to
/// read — and any TCP failure on a pick costs another pick. A [port] named
/// and taken is the caller's conflict, and fails at once. [bindUdp] stands
/// in for the system's pick, which a test cannot steer.
Future<HdxipReceiver> bindHdxipReceiver(
  int port, {
  Future<bool> Function(String address)? isAllowedPeer,
  @visibleForTesting Future<RawDatagramSocket> Function(int port)? bindUdp,
}) async {
  final allowed = isAllowedPeer ?? (address) async => isProtocolAddress(address);
  final udpAt = bindUdp ?? (port) => RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
  for (var attempt = 1; ; attempt++) {
    final udp = await udpAt(port);
    try {
      final tcp = await ServerSocket.bind(InternetAddress.anyIPv4, udp.port);
      return _IoHdxipReceiver(udp, tcp, allowed);
    } on SocketException {
      udp.close();
      if (port != 0 || attempt >= _pickedPortAttempts) rethrow;
    } catch (_) {
      udp.close();
      rethrow;
    }
  }
}

class _UdpBatch {
  final HdxipHeader header;
  final Map<int, Map<String, Object?>> records = {};
  bool delivered = false;
  Timer? idle;
  _UdpBatch(this.header);
}

class _IoHdxipReceiver implements HdxipReceiver {
  final RawDatagramSocket _udp;
  final ServerSocket _tcp;
  final Future<bool> Function(String address) _allowed;
  final _batches = StreamController<HdxipBatch>.broadcast();
  final Map<String, _UdpBatch> _udpBatches = {};
  final Set<Socket> _connections = {};
  bool _closed = false;

  _IoHdxipReceiver(this._udp, this._tcp, this._allowed) {
    _udp.listen(_onUdpEvent, onError: _fail, onDone: close);
    _tcp.listen(_onConnection, onError: _fail, onDone: close);
  }

  @override
  int get port => _tcp.port;

  @override
  Stream<HdxipBatch> get batches => _batches.stream;

  void _fail(Object error, [StackTrace? stack]) {
    if (!_batches.isClosed) _batches.addError(error, stack);
  }

  void _deliver(HdxipBatch batch) {
    if (!_batches.isClosed) _batches.add(batch);
  }

  void _onUdpEvent(RawSocketEvent event) {
    if (event != RawSocketEvent.read) return;
    final datagram = _udp.receive();
    if (datagram == null) return;
    final sender = datagram.address.address;
    unawaited(
      _allowed(sender).then((ok) {
        if (ok && !_closed) _onUdpDatagram(datagram.data, datagram.address, datagram.port);
      }),
    );
  }

  void _reply(Map<String, Object?> message, InternetAddress address, int port) {
    if (!_closed) _udp.send(utf8.encode(jsonEncode(message)), address, port);
  }

  void _onUdpDatagram(List<int> data, InternetAddress address, int port) {
    final key = '${address.address}:$port';
    switch (HdxipDatagram.parse(data)) {
      case HdxipHeaderDatagram(:final header):
        final known = _udpBatches[key];
        // A header sent again because its acknowledgement was lost is the
        // same batch: answered, and nothing it already sent is dropped.
        if (known == null || known.delivered || !_sameHeader(known.header, header)) {
          known?.idle?.cancel();
          if (known != null && !known.delivered) _flushUdp(key, known, address, port);
          _udpBatches[key] = _UdpBatch(header);
        }
        _reply(hdxipHeaderAck(), address, port);
        _touchUdp(key, address, port);
        if (header.recordCount == 0) _flushUdp(key, _udpBatches[key]!, address, port);
      case HdxipRecordDatagram(:final seq, :final record):
        final batch = _udpBatches[key];
        // A record with no header before it belongs to no batch this end
        // knows: unanswered, the sender sends its header again.
        if (batch == null || seq > batch.header.recordCount || seq > maxHdxipRecords) return;
        _reply(hdxipRecordAck(seq), address, port);
        if (batch.delivered) return;
        batch.records[seq] = record;
        _touchUdp(key, address, port);
        if (batch.records.length == batch.header.recordCount) _flushUdp(key, batch, address, port);
      case HdxipCompletionDatagram():
        final batch = _udpBatches[key];
        if (batch == null) return;
        _reply(hdxipCompletion(expected: batch.header.recordCount, received: batch.records.length), address, port);
        if (!batch.delivered) _flushUdp(key, batch, address, port);
      case HdxipQueryDatagram() || HdxipHeaderAck() || HdxipRecordAck() || null:
        return;
    }
  }

  bool _sameHeader(HdxipHeader a, HdxipHeader b) => a.programId == b.programId && a.programVersion == b.programVersion && a.recordCount == b.recordCount;

  void _touchUdp(String key, InternetAddress address, int port) {
    final batch = _udpBatches[key];
    if (batch == null) return;
    batch.idle?.cancel();
    batch.idle = Timer(batch.delivered ? _udpBatchMemory : _udpBatchIdle, () {
      if (!identical(_udpBatches[key], batch)) return;
      if (batch.delivered) {
        _udpBatches.remove(key);
      } else {
        _flushUdp(key, batch, address, port);
      }
    });
  }

  /// Hands over what [batch] holds, in SEQ order, once: a batch whose
  /// sender went quiet is handed over with what arrived.
  void _flushUdp(String key, _UdpBatch batch, InternetAddress address, int port) {
    if (batch.delivered) return;
    batch.delivered = true;
    _touchUdp(key, address, port);
    final records = [for (final seq in batch.records.keys.toList()..sort()) batch.records[seq]!];
    if (records.isEmpty && batch.header.recordCount > 0) return;
    _deliver(HdxipBatch(header: batch.header, records: records, sender: address.address, senderPort: port, transport: 'udp'));
  }

  void _onConnection(Socket socket) {
    final address = socket.remoteAddress.address;
    unawaited(
      _allowed(address).then((ok) async {
        if (!ok || _closed) {
          socket.destroy();
          return;
        }
        _connections.add(socket);
        _peerMayLeave(socket);
        await _readTcp(socket).catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'protocols:hdxip-receive')).whenComplete(
          () {
            _connections.remove(socket);
            socket.destroy();
          },
        );
      }),
    );
  }

  Future<void> _readTcp(Socket socket) async {
    final address = socket.remoteAddress.address;
    final port = socket.remotePort;
    HdxipHeader? header;
    final records = <Map<String, Object?>>[];
    void finish() {
      if (header == null) return;
      _deliver(HdxipBatch(header: header!, records: [...records], sender: address, senderPort: port, transport: 'tcp'));
      socket.writeln(jsonEncode(hdxipCompletion(expected: header!.recordCount, received: records.length)));
      header = null;
      records.clear();
    }

    try {
      await for (final line in _lines(socket).timeout(_tcpIdle)) {
        final Object? json;
        try {
          json = jsonDecode(line);
        } on FormatException {
          return;
        }
        if (json is! Map) return;
        final message = json.cast<String, Object?>();
        if (header == null) {
          if (isHdxipQuery(message)) return;
          final opened = HdxipHeader.fromJson(message);
          if (opened == null || opened.recordCount > maxHdxipRecords) return;
          header = opened;
          // A header may carry its records, as an HTTP body does.
          final inline = message['RECORDS'];
          if (inline is List) records.addAll(inline.whereType<Map<Object?, Object?>>().map((record) => record.cast<String, Object?>()).take(maxHdxipRecords));
          if (inline is List || opened.recordCount == 0) finish();
        } else {
          records.add(message);
          if (records.length >= header!.recordCount) finish();
        }
      }
    } on TimeoutException {
      // Quiet too long: what arrived is handed over below.
    } on SocketException {
      // Gone: the same.
    } on _LineTooLong {
      return;
    }
    if (header != null && records.isNotEmpty) {
      _deliver(HdxipBatch(header: header!, records: records, sender: address, senderPort: port, transport: 'tcp'));
    }
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    for (final batch in _udpBatches.values) {
      batch.idle?.cancel();
    }
    _udpBatches.clear();
    _udp.close();
    await _tcp.close();
    for (final socket in [..._connections]) {
      socket.destroy();
    }
    await _batches.close();
  }
}

class _LineTooLong implements Exception {}

/// A peer that hangs up before the count or a send's last line reaches it
/// fails the socket's write side, which nothing else awaits: the exchange
/// already learned it from the read side, or from [Socket.flush].
void _peerMayLeave(Socket socket) => unawaited(socket.done.then<void>((_) {}, onError: (Object _) {}));

/// [socket]'s input as lines, refusing one longer than [_maxLineBytes].
///
/// Each line is UTF-8 as HDXIP says, or else Latin-1: a logger on Windows
/// may write its code page, and a name with an accent is no reason to lose
/// the batch it is in.
Stream<String> _lines(Stream<List<int>> socket) async* {
  final pending = BytesBuilder(copy: false);
  String? line() {
    final bytes = pending.takeBytes();
    final end = bytes.isNotEmpty && bytes.last == 13 ? bytes.length - 1 : bytes.length;
    final String text;
    try {
      text = utf8.decode(bytes.sublist(0, end));
    } on FormatException {
      return latin1.decode(bytes.sublist(0, end));
    }
    return text.trim().isEmpty ? null : text;
  }

  await for (final chunk in socket) {
    var start = 0;
    for (var newline = chunk.indexOf(10); newline >= 0; newline = chunk.indexOf(10, start)) {
      pending.add(chunk.sublist(start, newline));
      start = newline + 1;
      if (line() case final text?) yield text;
    }
    pending.add(chunk.sublist(start));
    if (pending.length > _maxLineBytes) throw _LineTooLong();
  }
  if (line() case final text?) yield text;
}

/// [address] as an IPv4 address on the local network, a `.local` name
/// found over mDNS where the OS resolver does not ask it.
Future<InternetAddress> _peer(String address) async {
  final parsed = InternetAddress.tryParse(address);
  if (parsed != null) return parsed;
  final resolved = await lookupHost(address);
  if (!isProtocolAddress(resolved.address)) throw SocketException('$address is ${resolved.address}, which is not on the local network');
  return resolved;
}

Future<HdxipSendResult> sendHdxipUdp(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) async {
  final peer = await _peer(address);
  final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  // Answers wait here until the exchange asks for the next one: a wait that
  // times out must leave nothing pending, or the answer after it is lost.
  final answers = <HdxipDatagram>[];
  Completer<void>? arrived;
  socket.listen((event) {
    if (event != RawSocketEvent.read) return;
    final datagram = socket.receive();
    if (datagram == null || datagram.address != peer) return;
    final answer = HdxipDatagram.parse(datagram.data);
    if (answer == null) return;
    answers.add(answer);
    arrived?.complete();
    arrived = null;
  });
  void send(Map<String, Object?> message) => socket.send(utf8.encode(jsonEncode(message)), peer, port);

  /// The next answer before [until], or null.
  Future<HdxipDatagram?> next(DateTime until) async {
    while (answers.isEmpty) {
      final left = until.difference(DateTime.fromMillisecondsSinceEpoch(realNowMillis()));
      if (left <= Duration.zero) return null;
      try {
        await (arrived ??= Completer<void>()).future.timeout(left);
      } on TimeoutException {
        return null;
      }
    }
    return answers.removeAt(0);
  }

  DateTime deadline() => DateTime.fromMillisecondsSinceEpoch(realNowMillis()).add(_udpAnswerWait);

  try {
    var ready = false;
    for (var attempt = 0; attempt < _udpTries && !ready; attempt++) {
      send(header.toJson());
      final until = deadline();
      for (var answer = await next(until); answer != null; answer = await next(until)) {
        if (answer is HdxipHeaderAck) {
          if (!answer.ready) throw const HdxipRefused('the peer is not ready for records');
          ready = true;
          break;
        }
      }
    }
    if (!ready) throw const HdxipRefused('no answer from the peer');

    final acked = <int>{};
    for (var attempt = 0; attempt < _udpTries && acked.length < records.length; attempt++) {
      for (var seq = 1; seq <= records.length; seq++) {
        if (!acked.contains(seq)) send({...records[seq - 1], 'SEQ': seq});
      }
      final until = deadline();
      for (var answer = await next(until); answer != null && acked.length < records.length; answer = await next(until)) {
        if (answer is HdxipRecordAck && answer.seq >= 1 && answer.seq <= records.length) acked.add(answer.seq);
      }
    }

    int? counted;
    for (var attempt = 0; attempt < _udpTries && counted == null; attempt++) {
      send(hdxipCompletion(expected: records.length, received: acked.length));
      final until = deadline();
      for (var answer = await next(until); answer != null; answer = await next(until)) {
        if (answer is HdxipCompletionDatagram) {
          counted = answer.received ?? acked.length;
          break;
        }
      }
    }
    return HdxipSendResult(
      expected: records.length,
      received: counted ?? acked.length,
      missing: [
        for (var index = 0; index < records.length; index++)
          if (!acked.contains(index + 1)) index,
      ],
    );
  } finally {
    socket.close();
  }
}

Future<HdxipSendResult> sendHdxipTcp(String address, int port, HdxipHeader header, List<Map<String, Object?>> records) async {
  final socket = await Socket.connect(await _peer(address), port, timeout: const Duration(seconds: 5));
  _peerMayLeave(socket);
  try {
    final answers = StreamIterator(_lines(socket));
    socket.writeln(jsonEncode(header.toJson()));
    for (final record in records) {
      socket.writeln(jsonEncode(record));
    }
    await socket.flush();
    int? counted;
    try {
      if (await answers.moveNext().timeout(_tcpCountWait)) {
        final answer = jsonDecode(answers.current);
        if (answer is Map && answer['RCVD'] is num) counted = (answer['RCVD'] as num).toInt();
      }
    } on TimeoutException {
      // The spec has the receiver send nothing back: no count is no failure.
    } on FormatException {
      // Neither is an answer this end cannot read.
    }
    return HdxipSendResult(expected: records.length, received: counted ?? records.length, confirmed: counted != null);
  } finally {
    socket.destroy();
  }
}

/// Asks the peer at [address] for its records matching [query], and
/// answers them as one ADIF file. An answer that stops short of the count
/// its header gave is refused: taken as whole, the records it never sent
/// would never be asked for again.
Future<HdxipQueryAnswer> queryHdxipTcp(String address, int port, Map<String, Object?> query) async {
  final socket = await Socket.connect(await _peer(address), port, timeout: const Duration(seconds: 5));
  _peerMayLeave(socket);
  try {
    socket.writeln(jsonEncode(query));
    await socket.flush();
    HdxipHeader? header;
    final adif = StringBuffer();
    var count = 0;
    String? lastQsoDate;
    void take(Map<String, Object?> record) {
      final line = adifRecordOfHdxipRecord(record);
      if (line.isEmpty) return;
      adif.write(line);
      count++;
      final date = record['QSO_DATE']?.toString();
      if (date != null && RegExp(r'^\d{8}$').hasMatch(date) && (lastQsoDate == null || date.compareTo(lastQsoDate!) > 0)) lastQsoDate = date;
    }

    var received = 0;
    await for (final line in _lines(socket).timeout(_tcpQueryWait)) {
      final json = jsonDecode(line);
      if (json is! Map) throw const FormatException('the peer answered with something other than an object');
      final message = json.cast<String, Object?>();
      if (header == null) {
        header = HdxipHeader.fromJson(message);
        if (header == null) throw const FormatException('the peer answered without a header');
        if (header.recordCount > maxHdxipQueryRecords) throw FormatException('the peer offered ${header.recordCount} records, more than $maxHdxipQueryRecords');
        adif.write(adifHeaderOfHdxip(header));
        final inline = message['RECORDS'];
        if (inline is List) {
          for (final record in inline.whereType<Map<Object?, Object?>>()) {
            take(record.cast<String, Object?>());
            received++;
          }
          break;
        }
        if (header.recordCount == 0) break;
      } else {
        take(message);
        received++;
        if (received >= header.recordCount) break;
      }
    }
    if (header == null) throw const HdxipRefused('the peer closed the connection without answering');
    if (received < header.recordCount) throw HdxipRefused('the peer sent $received of the ${header.recordCount} records it offered, then stopped');
    return HdxipQueryAnswer(header: header, count: count, adif: '$adif', lastQsoDate: lastQsoDate);
  } finally {
    socket.destroy();
  }
}
