// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How large a message on a LAN link may be.
//
// dart:io puts a message together whole before anything here sees it, and
// checks its own `maxPayloadLength` against one frame: a message split over
// many frames has no end. So the bytes are counted where they come in, on
// the socket under the WebSocket.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' show min;

import 'package:flutter/foundation.dart';

/// The largest message a link takes, give or take [_pieceBytes]. A whole
/// catch-up batch, or a frame of a shared screen, is far smaller.
const int peerMaxMessageBytes = 16 * 1024 * 1024;

/// The same until `PeerLink.expectLarge`, from anything that can reach this
/// device. The largest message before then has the member rows of a shared
/// operation, some 400 of which fit.
const int peerMaxSmallMessageBytes = 256 * 1024;

/// One read can hold megabytes. It is counted, and handed on, a piece this
/// small at a time and no faster than they are taken: a listener that pauses
/// has few messages waiting, and little of a message is ever counted with
/// the one before it.
const int _pieceBytes = 16 * 1024;

/// [_inner], dropped once it has brought in more than [maxMessageBytes]
/// with no message completed ([messageTaken]). The link over it reports that
/// as any lost connection.
class CappedSocket extends StreamView<Uint8List> implements Socket {
  CappedSocket._(this._inner, this.maxMessageBytes, super.stream);

  factory CappedSocket(Socket inner, {int maxMessageBytes = peerMaxSmallMessageBytes}) {
    late final CappedSocket self;
    return self = CappedSocket._(inner, maxMessageBytes, inner.asyncExpand((read) => self._counted(read)));
  }

  final Socket _inner;
  int maxMessageBytes;
  int _held = 0;

  /// A message is whole: its bytes no longer wait on the rest of it.
  void messageTaken() => _held = 0;

  Stream<Uint8List> _counted(Uint8List read) async* {
    for (var at = 0; at < read.length; at += _pieceBytes) {
      // Or thousands of messages are handled before the UI gets its turn.
      if (at > 0) await Future<void>.delayed(Duration.zero);
      final piece = Uint8List.sublistView(read, at, min(at + _pieceBytes, read.length));
      _held += piece.length;
      if (_held > maxMessageBytes) {
        debugPrint('[peer] dropped a link whose message runs past $maxMessageBytes bytes');
        _inner.destroy();
        return;
      }
      yield piece;
    }
  }

  @override
  Encoding get encoding => _inner.encoding;
  @override
  set encoding(Encoding value) => _inner.encoding = value;
  @override
  void add(List<int> data) => _inner.add(data);
  @override
  void addError(Object error, [StackTrace? stackTrace]) => _inner.addError(error, stackTrace);
  @override
  Future<void> addStream(Stream<List<int>> stream) => _inner.addStream(stream);
  @override
  void write(Object? object) => _inner.write(object);
  @override
  void writeAll(Iterable<Object?> objects, [String separator = '']) => _inner.writeAll(objects, separator);
  @override
  void writeCharCode(int charCode) => _inner.writeCharCode(charCode);
  @override
  void writeln([Object? object = '']) => _inner.writeln(object);
  @override
  Future<void> flush() => _inner.flush();
  @override
  Future<void> close() => _inner.close();
  @override
  Future<void> get done => _inner.done;
  @override
  void destroy() => _inner.destroy();
  @override
  InternetAddress get address => _inner.address;
  @override
  InternetAddress get remoteAddress => _inner.remoteAddress;
  @override
  int get port => _inner.port;
  @override
  int get remotePort => _inner.remotePort;
  @override
  bool setOption(SocketOption option, bool enabled) => _inner.setOption(option, enabled);
  @override
  Uint8List getRawOption(RawSocketOption option) => _inner.getRawOption(option);
  @override
  void setRawOption(RawSocketOption option) => _inner.setRawOption(option);
}
