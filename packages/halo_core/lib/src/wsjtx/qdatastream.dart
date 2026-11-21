// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Qt's QDataStream wire format, big-endian, as WSJT-X reads and writes its
// UDP messages (NetworkMessage.hpp). Only the types those messages use.

import 'dart:convert';
import 'dart:typed_data';

/// A read past the end of the bytes: a message cut short, or one from a
/// WSJT-X older than a field.
class QDataStreamTruncated implements Exception {}

class QDataStreamReader {
  final ByteData _data;
  int _offset = 0;

  QDataStreamReader(Uint8List bytes) : _data = ByteData.sublistView(bytes);

  /// Whether every byte has been read.
  bool get atEnd => _offset >= _data.lengthInBytes;

  int readUint8() {
    _require(1);
    return _data.getUint8(_offset++);
  }

  bool readBool() => readUint8() != 0;

  int readUint16() {
    _require(2);
    final value = _data.getUint16(_offset, Endian.big);
    _offset += 2;
    return value;
  }

  int readUint32() {
    _require(4);
    final value = _data.getUint32(_offset, Endian.big);
    _offset += 4;
    return value;
  }

  int readInt32() {
    _require(4);
    final value = _data.getInt32(_offset, Endian.big);
    _offset += 4;
    return value;
  }

  int readUint64() {
    _require(8);
    final value = _data.getUint64(_offset, Endian.big);
    _offset += 8;
    return value;
  }

  double readDouble() {
    _require(8);
    final value = _data.getFloat64(_offset, Endian.big);
    _offset += 8;
    return value;
  }

  /// A QString-as-QByteArray: quint32 byte length, then that many UTF-8
  /// bytes, no terminator. `0xffffffff` marks a null string — read back as
  /// `''`, same as WSJT-X's own empty string, since QSON draws no
  /// distinction between "absent" and "explicitly null" for these fields.
  String readUtf8() {
    final length = readUint32();
    if (length == 0xffffffff) return '';
    _require(length);
    final bytes = Uint8List.sublistView(_data, _offset, _offset + length);
    _offset += length;
    return utf8.decode(bytes, allowMalformed: true);
  }

  /// A QTime: milliseconds since midnight, or null for Qt's null time.
  int? readQTime() {
    final millis = readUint32();
    return millis == 0xffffffff ? null : millis;
  }

  /// QDate as a Julian day number (qint64), QTime as milliseconds since
  /// midnight (quint32), then a quint8 timespec. WSJT-X always sends UTC
  /// (timespec 1); `OffsetFromUTC` (2) carries a trailing qint32 offset,
  /// read and discarded since every field WSJT-X sends is already
  /// UTC-normalized. `TimeZone` (3) is never emitted by WSJT-X and isn't
  /// handled — failing the read is safer than silently misaligning every
  /// field that follows.
  int? readQDateTime() {
    _require(8);
    final julianDay = _data.getInt64(_offset, Endian.big);
    _offset += 8;
    final msSinceMidnight = readUint32();
    final timespec = readUint8();
    if (timespec == 2) readUint32(); // UTC offset seconds, unused
    if (timespec == 3) throw QDataStreamTruncated();

    // Qt represents an invalid/null QDate as Julian day 0 — read back as no
    // date at all, rather than decoding to a real-looking timestamp around
    // 4713 BC.
    if (julianDay <= 0) return null;

    // Julian day 2440588 is 1970-01-01 — the Unix epoch.
    final epochDay = julianDay - 2440588;
    return epochDay * Duration.millisecondsPerDay + msSinceMidnight;
  }

  /// A QColor as `#rrggbb`, or null for an invalid one (Qt's "no colour").
  String? readQColor() {
    final spec = readUint8();
    readUint16(); // alpha
    final red = readUint16();
    final green = readUint16();
    final blue = readUint16();
    readUint16(); // padding
    if (spec == 0) return null;
    String hex(int value) => (value >> 8).toRadixString(16).padLeft(2, '0');
    return '#${hex(red)}${hex(green)}${hex(blue)}';
  }

  void _require(int count) {
    if (_offset + count > _data.lengthInBytes) throw QDataStreamTruncated();
  }
}

class QDataStreamWriter {
  final _bytes = BytesBuilder(copy: false);

  void writeUint8(int value) => _bytes.add([value & 0xff]);

  void writeBool(bool value) => writeUint8(value ? 1 : 0);

  void writeUint16(int value) => _bytes.add((ByteData(2)..setUint16(0, value, Endian.big)).buffer.asUint8List());

  void writeUint32(int value) => _bytes.add((ByteData(4)..setUint32(0, value, Endian.big)).buffer.asUint8List());

  void writeInt32(int value) => _bytes.add((ByteData(4)..setInt32(0, value, Endian.big)).buffer.asUint8List());

  void writeUint64(int value) => _bytes.add((ByteData(8)..setUint64(0, value, Endian.big)).buffer.asUint8List());

  void writeDouble(double value) => _bytes.add((ByteData(8)..setFloat64(0, value, Endian.big)).buffer.asUint8List());

  void writeUtf8(String value) {
    final encoded = utf8.encode(value);
    writeUint32(encoded.length);
    _bytes.add(encoded);
  }

  /// A QColor from `#rrggbb`, or Qt's invalid colour for null.
  void writeQColor(String? hex) {
    final rgb = hex == null ? null : int.parse(hex.substring(1), radix: 16);
    writeUint8(rgb == null ? 0 : 1); // spec: invalid, or RGB
    writeUint16(0xffff); // alpha
    for (final shift in [16, 8, 0]) {
      writeUint16(rgb == null ? 0 : ((rgb >> shift) & 0xff) * 0x101);
    }
    writeUint16(0); // padding
  }

  Uint8List toBytes() => _bytes.toBytes();
}
