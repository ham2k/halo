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
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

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
/// far above a real log's.
const maxHdxipRecords = 10000;
const _maxLineBytes = 1024 * 1024;

/// The most a header's versions and name may hold: far above a real one's.
const _maxHeaderText = 1000;

/// How long a TCP peer that says nothing keeps its place while others wait.
const _tcpGivesWay = Duration(seconds: 5);

/// What the extension is reckoned to work through in a millisecond: an
/// ordinary contact, of some 2,000 bytes, in five. Nothing tells the app when
/// it is through with one; the app's own takes 1.5 on a desktop, and longer
/// on a phone.
const _bytesWorkedPerMilli = 400;

/// The most a query's answer may hold: a program's whole log, which a first
/// pull asks for. Written as ADIF as it arrives, about 300 bytes a contact.
const maxHdxipQueryRecords = 500000;

/// Peers cannot fill memory, one or all of them. Batches still arriving take a
/// quarter of [maxHeldBytes] between them at most: past it the largest is
/// handed over as far as it has come, and the rest follows. Those handed over
/// may take [maxHeldBytes] while they wait for the extension, over TCP and over
/// UDP each. Past it no TCP peer is read until there is room, which holds the
/// senders back, and a UDP peer goes unanswered.
///
/// [maxConnections] TCP peers are read at once, and [maxWaiting] more wait for
/// one of them to end, or to have said nothing for [_tcpGivesWay]. Of UDP
/// batches [maxUdpBatches] are kept track of: the next takes the place of the
/// one quiet the longest.
Future<HdxipReceiver> bindHdxipReceiver(
  int port, {
  Future<bool> Function(String address)? isAllowedPeer,
  int maxHeldBytes = 128 * 1024 * 1024,
  int maxConnections = 64,
  int maxWaiting = 256,
  int maxUdpBatches = 256,
}) async {
  final allowed = isAllowedPeer ?? (address) async => isProtocolAddress(address);
  final udp = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port);
  final ServerSocket tcp;
  try {
    // The same number for both, the system's choice when [port] is 0.
    tcp = await ServerSocket.bind(InternetAddress.anyIPv4, udp.port);
  } catch (_) {
    udp.close();
    rethrow;
  }
  return _IoHdxipReceiver(udp, tcp, allowed, maxHeldBytes, maxConnections, maxWaiting, maxUdpBatches);
}

/// A batch still arriving.
class _Batch {
  final HdxipHeader header;
  final InternetAddress address;
  final int port;

  /// What has come and is not handed over yet, by SEQ: a TCP peer's records
  /// are numbered as they come.
  final Map<int, Map<String, Object?>> records = {};

  /// How many have come, and what those in [records] take.
  int received = 0;
  int held = 0;

  _Batch(this.header, this.address, this.port);
}

class _UdpBatch extends _Batch {
  /// 1 for each SEQ that has come: one sent again is taken once.
  late final Uint8List seen = Uint8List(math.min(header.recordCount, maxHdxipRecords) + 1);
  bool delivered = false;
  Timer? idle;

  _UdpBatch(super.header, super.address, super.port);
}

class _TcpPeer {
  final Socket socket;
  final InternetAddress address;
  final int port;

  /// What it is sending, null between two batches.
  _Batch? batch;

  /// How long it has said nothing, none of it while it is not read.
  final quiet = Stopwatch();

  _TcpPeer(this.socket) : address = socket.remoteAddress, port = socket.remotePort;
}

/// What was handed over of one transport's batches and the extension has yet to
/// work through, as far as [_bytesWorkedPerMilli] tells.
class _Backlog {
  final _clock = Stopwatch()..start();

  /// When, on [_clock], the extension is through with all of it.
  Duration _end = Duration.zero;

  static Duration _workOver(int bytes) => Duration(microseconds: bytes * 1000 ~/ _bytesWorkedPerMilli);

  void add(int bytes) {
    final now = _clock.elapsed;
    _end = (_end > now ? _end : now) + _workOver(bytes);
  }

  /// How long until it is no more than [bytes]; not above zero when it is.
  Duration until(int bytes) => _end - _workOver(bytes) - _clock.elapsed;
}

/// What a short record counts for, as it is as much work as another.
const _leastBytes = 2000;

/// What [record] takes in memory, near enough: a field takes a hundred bytes
/// beside its text, and a character of that up to two.
int _bytesOf(Map<String, String> record) =>
    math.max(_leastBytes, record.entries.fold(100, (sum, field) => sum + 100 + 2 * (field.key.length + field.value.length)));

bool _isBrief(HdxipHeader header) => header.adifVersion.length + header.programId.length + header.programVersion.length <= _maxHeaderText;

class _IoHdxipReceiver implements HdxipReceiver {
  final RawDatagramSocket _udp;
  final ServerSocket _tcp;
  final Future<bool> Function(String address) _allowed;
  final int _maxHeldBytes;
  final int _maxConnections;
  final int _maxWaiting;
  final int _maxUdpBatches;
  final _batches = StreamController<HdxipBatch>.broadcast();

  /// By the sender's address and port, the one quiet the longest first.
  final Map<String, _UdpBatch> _udpBatches = {};

  /// The TCP peers read now, and those that wait for a place among them.
  final Set<_TcpPeer> _tcpPeers = {};
  final Queue<_TcpPeer> _waiting = Queue();
  Timer? _givingWay;

  /// What the batches still arriving take between them.
  int _held = 0;
  final _udpBacklog = _Backlog();
  final _tcpBacklog = _Backlog();
  bool _closed = false;

  _IoHdxipReceiver(this._udp, this._tcp, this._allowed, this._maxHeldBytes, this._maxConnections, this._maxWaiting, this._maxUdpBatches) {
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

  /// Adds a record to [batch], as its ADIF fields alone: anything else in it
  /// would take room no extension sees.
  void _take(_Batch batch, int seq, Map<String, Object?> record) {
    final fields = adifFieldsOfHdxipRecord(record);
    final bytes = _bytesOf(fields);
    batch.records[seq] = fields;
    batch.received++;
    batch.held += bytes;
    _held += bytes;
    if (_held <= _maxHeldBytes ~/ 4) return;
    _handOver([..._udpBatches.values, for (final peer in _tcpPeers) ?peer.batch].fold(batch, (most, other) => other.held > most.held ? other : most));
  }

  /// Hands over what [batch] holds, in SEQ order.
  void _handOver(_Batch batch) {
    final overUdp = batch is _UdpBatch;
    final records = [for (final seq in batch.records.keys.toList()..sort()) batch.records[seq]!];
    (overUdp ? _udpBacklog : _tcpBacklog).add(math.max(_leastBytes, batch.held));
    _forget(batch);
    if (_batches.isClosed) return;
    _batches.add(HdxipBatch(header: batch.header, records: records, sender: batch.address.address, senderPort: batch.port, transport: overUdp ? 'udp' : 'tcp'));
  }

  void _forget(_Batch batch) {
    _held -= batch.held;
    batch.held = 0;
    batch.records.clear();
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
        if (!_isBrief(header)) return;
        final known = _udpBatches[key];
        // A header sent again because its acknowledgement was lost is the
        // same batch: answered, and nothing it already sent is dropped.
        if (known == null || known.delivered || !_sameHeader(known.header, header)) {
          if (!_roomForUdp) return;
          if (known != null) {
            _endUdp(key, known);
          } else if (_udpBatches.length >= _maxUdpBatches) {
            final MapEntry(key: quietest, value: batch) = _udpBatches.entries.first;
            _endUdp(quietest, batch);
          }
          _udpBatches[key] = _UdpBatch(header, address, port);
        }
        _reply(hdxipHeaderAck(), address, port);
        _touchUdp(key);
        if (header.recordCount == 0) _flushUdp(key, _udpBatches[key]!);
      case HdxipRecordDatagram(:final seq, :final record):
        final batch = _udpBatches[key];
        // A record with no header before it belongs to no batch this end
        // knows: unanswered, the sender sends its header again.
        if (batch == null || seq > batch.header.recordCount || seq > maxHdxipRecords) return;
        final isNew = !batch.delivered && batch.seen[seq] == 0;
        if (isNew && !_roomForUdp) {
          // Unanswered, but not quiet: its batch waits for room with it.
          _touchUdp(key);
          return;
        }
        _reply(hdxipRecordAck(seq), address, port);
        if (batch.delivered) return;
        if (isNew) {
          batch.seen[seq] = 1;
          _take(batch, seq, record);
        }
        _touchUdp(key);
        if (batch.received == batch.header.recordCount) _flushUdp(key, batch);
      case HdxipCompletionDatagram():
        final batch = _udpBatches[key];
        if (batch == null) return;
        _reply(hdxipCompletion(expected: batch.header.recordCount, received: batch.received), address, port);
        if (!batch.delivered) _flushUdp(key, batch);
      case HdxipQueryDatagram() || HdxipHeaderAck() || HdxipRecordAck() || null:
        return;
    }
  }

  bool get _roomForUdp => _udpBacklog.until(_maxHeldBytes) <= Duration.zero;

  bool _sameHeader(HdxipHeader a, HdxipHeader b) => a.programId == b.programId && a.programVersion == b.programVersion && a.recordCount == b.recordCount;

  void _touchUdp(String key) {
    final batch = _udpBatches.remove(key);
    if (batch == null) return;
    _udpBatches[key] = batch;
    batch.idle?.cancel();
    batch.idle = Timer(batch.delivered ? _udpBatchMemory : _udpBatchIdle, () {
      if (!identical(_udpBatches[key], batch)) return;
      if (batch.delivered) {
        _udpBatches.remove(key);
      } else {
        _flushUdp(key, batch);
      }
    });
  }

  /// Hands over what [batch] holds, once: a batch whose sender went quiet is
  /// handed over with what arrived.
  void _flushUdp(String key, _UdpBatch batch) {
    if (batch.delivered) return;
    batch.delivered = true;
    _touchUdp(key);
    if (batch.records.isNotEmpty || batch.header.recordCount == 0) _handOver(batch);
  }

  /// Makes room for another batch by ending [batch], with what arrived.
  void _endUdp(String key, _UdpBatch batch) {
    _flushUdp(key, batch);
    batch.idle?.cancel();
    _udpBatches.remove(key);
  }

  void _onConnection(Socket socket) {
    _peerMayLeave(socket);
    final _TcpPeer peer;
    try {
      peer = _TcpPeer(socket);
    } on Exception {
      // Gone already, it has no address any more.
      return socket.destroy();
    }
    unawaited(
      _allowed(peer.address.address).then((ok) {
        if (!ok || _closed || _waiting.length >= _maxWaiting) return socket.destroy();
        _waiting.add(peer);
        _readWaiting();
      }),
    );
  }

  /// Reads the peers that wait, as far as there are places for them.
  void _readWaiting() {
    _givingWay?.cancel();
    if (_closed) return;
    while (_waiting.isNotEmpty && _tcpPeers.length < _maxConnections) {
      final peer = _waiting.removeFirst();
      _tcpPeers.add(peer);
      unawaited(
        _readTcp(peer).catchError((Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'protocols:hdxip-receive')).whenComplete(() {
          if (peer.batch case final batch?) _forget(batch);
          _tcpPeers.remove(peer);
          peer.socket.destroy();
          _readWaiting();
        }),
      );
    }
    if (_waiting.isEmpty) return;
    final quietest = _tcpPeers.reduce((a, b) => b.quiet.elapsed > a.quiet.elapsed ? b : a);
    final left = _tcpGivesWay - quietest.quiet.elapsed;
    if (left > Duration.zero) {
      _givingWay = Timer(left, _readWaiting);
    } else {
      quietest.socket.destroy();
    }
  }

  /// Waits until TCP peers may be read on, false when none will be.
  Future<bool> _roomForTcp() async {
    for (var wait = _tcpBacklog.until(_maxHeldBytes); wait > Duration.zero && !_closed; wait = _tcpBacklog.until(_maxHeldBytes)) {
      await Future<void>.delayed(wait < const Duration(seconds: 1) ? wait : const Duration(seconds: 1));
    }
    return !_closed;
  }

  Future<void> _readTcp(_TcpPeer peer) async {
    final socket = peer.socket;
    void finish(_Batch batch) {
      if (batch.records.isNotEmpty || batch.received == 0) _handOver(batch);
      socket.writeln(jsonEncode(hdxipCompletion(expected: batch.header.recordCount, received: batch.received)));
      peer.batch = null;
    }

    peer.quiet.start();
    try {
      await for (final line in _lines(socket).timeout(_tcpIdle)) {
        peer.quiet
          ..stop()
          ..reset();
        if (!await _roomForTcp()) return;
        final Object? json;
        try {
          json = jsonDecode(line);
        } on FormatException {
          return;
        }
        if (json is! Map) return;
        final message = json.cast<String, Object?>();
        if (peer.batch case final batch?) {
          _take(batch, batch.received + 1, message);
          if (batch.received >= batch.header.recordCount) finish(batch);
        } else {
          if (isHdxipQuery(message)) return;
          final header = HdxipHeader.fromJson(message);
          if (header == null || header.recordCount > maxHdxipRecords || !_isBrief(header)) return;
          final batch = peer.batch = _Batch(header, peer.address, peer.port);
          // A header may carry its records, as an HTTP body does.
          final inline = message['RECORDS'];
          if (inline is List) {
            for (final record in inline.whereType<Map<Object?, Object?>>().take(maxHdxipRecords)) {
              _take(batch, batch.received + 1, record.cast());
            }
          }
          if (inline is List || header.recordCount == 0) finish(batch);
        }
        peer.quiet.start();
      }
    } on TimeoutException {
      // Quiet too long: what arrived is handed over below.
    } on SocketException {
      // Gone: the same.
    } on _LineTooLong {
      return;
    }
    if (peer.batch case final batch? when batch.records.isNotEmpty) _handOver(batch);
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
    _givingWay?.cancel();
    for (final peer in [..._waiting, ..._tcpPeers]) {
      peer.socket.destroy();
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
