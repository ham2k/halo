// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Opening a PKCS#12 file (`.p12`) for an extension's `certificate` account
// field: its one RSA private key, the certificate that matches it, and the
// certificate read into the view extensions get (docs/extensions/accounts.md).
// The key never leaves the host; see account_keys.dart for where it
// is kept and how it signs.
//
// The DER reader is this file's own, bounded in depth and size, rather than
// a general ASN.1 library: the input is a file the operator picked, and only
// the handful of structures below are ever read. PointyCastle supplies the
// primitives: hashes, HMAC, the PKCS#12 and PBKDF2 derivations, the ciphers.

import 'dart:convert';
import 'dart:typed_data';

import 'package:pointycastle/export.dart';

/// The largest `.p12` a certificate field takes.
const kMaxPkcs12Bytes = 64 * 1024;

/// The most rounds one password derivation may ask for, and all of a file's
/// derivations together: a file is free to ask for any count, and the
/// derivation runs before anything can tell whether the password is right.
const kMaxKdfRounds = 100000;
const kMaxTotalKdfRounds = 150000;

/// Why a file would not open, in terms the operator can act on.
enum Pkcs12Problem {
  /// Not a PKCS#12 file at all, or one this reader does not take.
  notPkcs12,

  /// The password does not open it.
  password,

  /// It holds no private key.
  noKey,

  /// Its key is not one RSA key with exactly one certificate matching it.
  unsupported,
}

class Pkcs12Exception implements Exception {
  const Pkcs12Exception(this.problem, this.detail);

  final Pkcs12Problem problem;

  /// For the console; never the password, never key material.
  final String detail;

  @override
  String toString() => 'PKCS#12 ${problem.name}: $detail';
}

/// What an opened `.p12` holds: the key, as PKCS#8 DER, and its certificate.
class OpenedPkcs12 {
  const OpenedPkcs12({required this.privateKeyPkcs8, required this.key, required this.certificate});

  final Uint8List privateKeyPkcs8;
  final RSAPrivateKey key;
  final CertificateView certificate;
}

/// A certificate as extensions see it: generic, keyed by OID, so the host
/// needs to know nothing about what any one service puts in its certificates.
class CertificateView {
  const CertificateView({
    required this.der,
    required this.serial,
    required this.notBefore,
    required this.notAfter,
    required this.subject,
    required this.issuer,
    required this.extensions,
  });

  final Uint8List der;

  /// The serial number in decimal.
  final String serial;
  final DateTime notBefore;
  final DateTime notAfter;

  /// Each attribute of the subject (and issuer) name: `{oid, value}`, with
  /// the value as text.
  final List<({String oid, String value})> subject;
  final List<({String oid, String value})> issuer;

  /// Each extension: `{oid, critical, value}`, the value its DER bytes.
  final List<({String oid, bool critical, Uint8List value})> extensions;

  Map<String, Object> toJson() => {
    'der': base64Encode(der),
    'serial': serial,
    'notBefore': notBefore.millisecondsSinceEpoch,
    'notAfter': notAfter.millisecondsSinceEpoch,
    'subject': [
      for (final a in subject) {'oid': a.oid, 'value': a.value},
    ],
    'issuer': [
      for (final a in issuer) {'oid': a.oid, 'value': a.value},
    ],
    'extensions': [
      for (final e in extensions) {'oid': e.oid, 'critical': e.critical, 'value': base64Encode(e.value)},
    ],
  };
}

/// Opens [bytes] with [password]. Throws [Pkcs12Exception], and nothing
/// else for a malformed file.
OpenedPkcs12 openPkcs12(Uint8List bytes, String password) {
  if (bytes.isEmpty || bytes.length > kMaxPkcs12Bytes || password.length > 1024) {
    throw const Pkcs12Exception(Pkcs12Problem.notPkcs12, 'empty, or past the size limit');
  }
  final _Der pfx;
  try {
    pfx = _Der.parse(bytes);
  } on _DerException catch (e) {
    throw Pkcs12Exception(Pkcs12Problem.notPkcs12, e.message);
  }
  try {
    return _open(pfx, password);
  } on Pkcs12Exception {
    rethrow;
  } on _DerException catch (e) {
    throw Pkcs12Exception(Pkcs12Problem.unsupported, e.message);
  } on ArgumentError catch (e) {
    throw Pkcs12Exception(Pkcs12Problem.unsupported, '$e');
  } on StateError catch (e) {
    throw Pkcs12Exception(Pkcs12Problem.unsupported, '$e');
  } on UnsupportedError catch (e) {
    // BigInt's division by zero, on numbers a crafted key chose.
    throw Pkcs12Exception(Pkcs12Problem.unsupported, '$e');
  }
}

/// [message] signed with [key]: RSASSA-PKCS1-v1_5 over its [hash].
Uint8List signPkcs1v15(RSAPrivateKey key, Uint8List message, String hash) {
  final (digest, prefix) = switch (hash) {
    'SHA-1' => (SHA1Digest(), '06052b0e03021a'),
    'SHA-256' => (SHA256Digest(), '0609608648016503040201'),
    _ => throw ArgumentError.value(hash, 'hash', 'not SHA-1 or SHA-256'),
  };
  final signer = RSASigner(digest, prefix)..init(true, PrivateKeyParameter<RSAPrivateKey>(key));
  return signer.generateSignature(message).bytes;
}

/// The RSA key held in [pkcs8] (PrivateKeyInfo DER).
RSAPrivateKey rsaKeyFromPkcs8(Uint8List pkcs8) => _rsaKey(_Der.parse(pkcs8)).key;

// ---------------------------------------------------------------------------

const _oidData = '1.2.840.113549.1.7.1';
const _oidEncryptedData = '1.2.840.113549.1.7.6';
const _oidKeyBag = '1.2.840.113549.1.12.10.1.1';
const _oidShroudedKeyBag = '1.2.840.113549.1.12.10.1.2';
const _oidCertBag = '1.2.840.113549.1.12.10.1.3';
const _oidX509Certificate = '1.2.840.113549.1.9.22.1';
const _oidRsaEncryption = '1.2.840.113549.1.1.1';
const _oidPbes2 = '1.2.840.113549.1.5.13';
const _oidPbkdf2 = '1.2.840.113549.1.5.12';
const _oidKeyUsage = '2.5.29.15';
const _oidBasicConstraints = '2.5.29.19';

Digest _digestFor(String oid) => switch (oid) {
  '1.3.14.3.2.26' => SHA1Digest(),
  '2.16.840.1.101.3.4.2.1' => SHA256Digest(),
  '2.16.840.1.101.3.4.2.2' => SHA384Digest(),
  '2.16.840.1.101.3.4.2.3' => SHA512Digest(),
  _ => throw Pkcs12Exception(Pkcs12Problem.unsupported, 'digest $oid'),
};

Digest _hmacDigestFor(String oid) => switch (oid) {
  '1.2.840.113549.2.7' => SHA1Digest(),
  '1.2.840.113549.2.9' => SHA256Digest(),
  '1.2.840.113549.2.10' => SHA384Digest(),
  '1.2.840.113549.2.11' => SHA512Digest(),
  _ => throw Pkcs12Exception(Pkcs12Problem.unsupported, 'PBKDF2 PRF $oid'),
};

class _Budget {
  int spent = 0;

  int rounds(_Der node) {
    final count = node.integer;
    if (count < BigInt.one || count > BigInt.from(kMaxKdfRounds)) {
      throw Pkcs12Exception(Pkcs12Problem.unsupported, 'derivation of $count rounds');
    }
    return count.toInt();
  }

  void charge(int rounds) {
    spent += rounds;
    if (spent > kMaxTotalKdfRounds) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'derivations past the work limit');
  }
}

OpenedPkcs12 _open(_Der pfx, String password) {
  final parts = pfx.children;
  if (parts.length < 2 || parts[0].integer != BigInt.from(3)) throw const Pkcs12Exception(Pkcs12Problem.notPkcs12, 'not a PFX');
  final authSafe = parts[1];
  if (authSafe.child(0).oid != _oidData) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'public-key integrity');
  final content = authSafe.child(1).explicit.octets;
  final budget = _Budget();
  if (parts.length < 3) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'no integrity MAC');
  _checkMac(parts[2], content, password, budget);

  final keys = <Uint8List>[];
  final certificates = <Uint8List>[];
  for (final info in _Der.parse(content).children) {
    final type = info.child(0).oid;
    final Uint8List safeContents;
    if (type == _oidData) {
      safeContents = info.child(1).explicit.octets;
    } else if (type == _oidEncryptedData) {
      final encrypted = info.child(1).explicit.child(1);
      safeContents = _decrypt(encrypted.child(1), encrypted.child(2).implicitOctets, password, budget);
    } else {
      throw Pkcs12Exception(Pkcs12Problem.unsupported, 'content $type');
    }
    for (final bag in _Der.parse(safeContents).children) {
      final value = bag.child(1).explicit;
      switch (bag.child(0).oid) {
        case _oidKeyBag:
          keys.add(value.encoded);
        case _oidShroudedKeyBag:
          keys.add(_decrypt(value.child(0), value.child(1).octets, password, budget));
        case _oidCertBag:
          if (value.child(0).oid == _oidX509Certificate) certificates.add(value.child(1).explicit.octets);
        default:
        // A CRL or a secret bag: nothing a signature needs.
      }
      if (certificates.length > 8) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'too many certificates');
    }
  }
  if (keys.isEmpty) throw const Pkcs12Exception(Pkcs12Problem.noKey, 'no key bag');
  if (keys.length > 1) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'more than one key');
  final (:key, :e) = _rsaKey(_Der.parse(keys.single));
  final matching = [
    for (final der in certificates)
      if (_matches(der, key.modulus!, e)) der,
  ];
  if (matching.length != 1) throw Pkcs12Exception(Pkcs12Problem.unsupported, '${matching.length} certificates match the key');
  final certificate = _readCertificate(matching.single);
  return OpenedPkcs12(privateKeyPkcs8: keys.single, key: key, certificate: certificate);
}

void _checkMac(_Der macData, Uint8List content, String password, _Budget budget) {
  final digestInfo = macData.child(0);
  final digest = _digestFor(digestInfo.child(0).child(0).oid);
  final expected = digestInfo.child(1).octets;
  final salt = macData.child(1).octets;
  final rounds = macData.children.length > 2 ? budget.rounds(macData.child(2)) : 1;
  budget.charge(rounds);
  final generator = PKCS12ParametersGenerator(digest)..init(_bmpPassword(password), salt, rounds);
  final macKey = generator.generateDerivedMacParameters(digest.digestSize);
  final hmac = HMac(_freshDigest(digest), digest.byteLength)..init(macKey);
  final actual = hmac.process(content);
  if (!_equal(actual, expected)) throw const Pkcs12Exception(Pkcs12Problem.password, 'the integrity MAC does not verify');
}

Digest _freshDigest(Digest digest) => switch (digest) {
  SHA1Digest() => SHA1Digest(),
  SHA256Digest() => SHA256Digest(),
  SHA384Digest() => SHA384Digest(),
  SHA512Digest() => SHA512Digest(),
  _ => throw StateError('digest ${digest.algorithmName}'),
};

/// [data] decrypted per [algorithm] (an AlgorithmIdentifier).
Uint8List _decrypt(_Der algorithm, Uint8List data, String password, _Budget budget) {
  final oid = algorithm.child(0).oid;
  final params = algorithm.child(1);
  final BlockCipher engine;
  final CipherParameters keyParams;
  if (oid == _oidPbes2) {
    final kdf = params.child(0);
    if (kdf.child(0).oid != _oidPbkdf2) throw Pkcs12Exception(Pkcs12Problem.unsupported, 'PBES2 KDF ${kdf.child(0).oid}');
    final kdfParams = kdf.child(1).children;
    final salt = kdfParams[0].octets;
    final rounds = budget.rounds(kdfParams[1]);
    var prf = '1.2.840.113549.2.7';
    for (final extra in kdfParams.skip(2)) {
      if (extra.tag == _Der.sequence) prf = extra.child(0).oid;
    }
    final scheme = params.child(1);
    final (cipher, keyLength) = switch (scheme.child(0).oid) {
      '2.16.840.1.101.3.4.1.2' => (AESEngine() as BlockCipher, 16),
      '2.16.840.1.101.3.4.1.22' => (AESEngine(), 24),
      '2.16.840.1.101.3.4.1.42' => (AESEngine(), 32),
      '1.2.840.113549.3.7' => (DESedeEngine(), 24),
      final other => throw Pkcs12Exception(Pkcs12Problem.unsupported, 'PBES2 cipher $other'),
    };
    // HMAC-based PBKDF2 costs two compressions a round.
    budget.charge(2 * rounds);
    final pbkdf2 = PBKDF2KeyDerivator(HMac(_hmacDigestFor(prf), _hmacDigestFor(prf).byteLength))..init(Pbkdf2Parameters(salt, rounds, keyLength));
    final key = pbkdf2.process(Uint8List.fromList(utf8.encode(password)));
    engine = cipher;
    keyParams = ParametersWithIV(KeyParameter(key), scheme.child(1).octets);
  } else {
    final (cipher, keyLength, rc2Bits) = switch (oid) {
      '1.2.840.113549.1.12.1.3' => (DESedeEngine() as BlockCipher, 24, 0),
      '1.2.840.113549.1.12.1.4' => (DESedeEngine(), 16, 0),
      '1.2.840.113549.1.12.1.5' => (RC2Engine(), 16, 128),
      '1.2.840.113549.1.12.1.6' => (RC2Engine(), 5, 40),
      final other => throw Pkcs12Exception(Pkcs12Problem.unsupported, 'encryption $other'),
    };
    final salt = params.child(0).octets;
    final rounds = budget.rounds(params.child(1));
    // Key and IV are derived separately: three passes in all.
    budget.charge(3 * rounds);
    final generator = PKCS12ParametersGenerator(SHA1Digest())..init(_bmpPassword(password), salt, rounds);
    final derived = generator.generateDerivedParametersWithIV(keyLength, 8);
    final key = (derived.parameters! as KeyParameter).key;
    engine = cipher;
    keyParams = ParametersWithIV(rc2Bits == 0 ? KeyParameter(key) : RC2Parameters(key, bits: rc2Bits), derived.iv);
  }
  final cipher = PaddedBlockCipherImpl(PKCS7Padding(), CBCBlockCipher(engine))..init(false, PaddedBlockCipherParameters(keyParams, null));
  try {
    return cipher.process(data);
  } on ArgumentError {
    // Bad padding: a wrong password that got past the MAC, which only a
    // file whose MAC and encryption passwords differ can do.
    throw const Pkcs12Exception(Pkcs12Problem.password, 'the content does not decrypt');
  }
}

/// PKCS#12's password encoding: UTF-16BE with a two-byte terminator.
Uint8List _bmpPassword(String password) {
  final units = password.codeUnits;
  final out = Uint8List(units.length * 2 + 2);
  for (var i = 0; i < units.length; i++) {
    out[2 * i] = units[i] >> 8;
    out[2 * i + 1] = units[i] & 0xff;
  }
  return out;
}

({RSAPrivateKey key, BigInt e}) _rsaKey(_Der info) {
  if (info.child(1).child(0).oid != _oidRsaEncryption) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'not an RSA key');
  final fields = _Der.parse(info.child(2).octets).children;
  if (fields.length < 9) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'malformed RSA key');
  final [_, n, e, d, p, q, dP, dQ, qInv, ...] = [for (final f in fields) f.integer];
  final bits = n.bitLength;
  if (bits < 1024 ||
      bits > 4096 ||
      [n, e, d, p, q, dP, dQ, qInv].any((part) => part <= BigInt.zero || part.bitLength > bits) ||
      e <= BigInt.one ||
      e.bitLength > 32 ||
      e.isEven ||
      p <= BigInt.one ||
      q <= BigInt.one ||
      p == q ||
      p * q != n ||
      d % (p - BigInt.one) != dP ||
      d % (q - BigInt.one) != dQ ||
      (e * d) % (p - BigInt.one) != BigInt.one ||
      (e * d) % (q - BigInt.one) != BigInt.one ||
      (q * qInv) % p != BigInt.one) {
    throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'an RSA key this host does not sign with');
  }
  return (key: RSAPrivateKey(n, d, p, q), e: e);
}

bool _matches(Uint8List der, BigInt modulus, BigInt exponent) {
  final tbs = _Der.parse(der).child(0);
  final spki = tbs.children[tbs.child(0).tag == 0xa0 ? 6 : 5];
  if (spki.child(0).child(0).oid != _oidRsaEncryption) return false;
  final public = _Der.parse(spki.child(1).bitString).children;
  return public[0].integer == modulus && public[1].integer == exponent;
}

CertificateView _readCertificate(Uint8List der) {
  final tbs = _Der.parse(der).child(0);
  final fields = tbs.children;
  final offset = fields[0].tag == 0xa0 ? 1 : 0;
  final serial = fields[offset].integer;
  final validity = fields[offset + 3];
  final extensions = <({String oid, bool critical, Uint8List value})>[];
  for (final field in fields.skip(offset + 6)) {
    if (field.tag != 0xa3) continue;
    for (final extension in field.explicit.children) {
      final critical = extension.children.length > 2 && extension.child(1).tag == _Der.boolean && extension.child(1).value.first != 0;
      extensions.add((oid: extension.child(0).oid, critical: critical, value: extension.children.last.octets));
    }
  }
  for (final e in extensions) {
    if (e.oid == _oidBasicConstraints) {
      final parts = _Der.parse(e.value).children;
      if (parts.isNotEmpty && parts[0].tag == _Der.boolean && parts[0].value.first != 0) {
        throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'a CA certificate');
      }
    } else if (e.oid == _oidKeyUsage) {
      // digitalSignature is bit 0: the top bit of the first byte after the
      // unused-bits count.
      final bits = _Der.parse(e.value).value;
      if (bits.length < 2 || bits[1] & 0x80 == 0) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'a certificate not for signing');
    }
  }
  if (serial <= BigInt.zero) throw const Pkcs12Exception(Pkcs12Problem.unsupported, 'serial number');
  return CertificateView(
    der: der,
    serial: serial.toString(),
    notBefore: validity.child(0).time,
    notAfter: validity.child(1).time,
    subject: _name(fields[offset + 4]),
    issuer: _name(fields[offset + 2]),
    extensions: extensions,
  );
}

List<({String oid, String value})> _name(_Der name) => [
  for (final rdn in name.children)
    for (final attribute in rdn.children) (oid: attribute.child(0).oid, value: attribute.child(1).text),
];

bool _equal(Uint8List a, Uint8List b) {
  if (a.length != b.length) return false;
  var diff = 0;
  for (var i = 0; i < a.length; i++) {
    diff |= a[i] ^ b[i];
  }
  return diff == 0;
}

class _DerException implements Exception {
  const _DerException(this.message);
  final String message;

  @override
  String toString() => 'malformed DER: $message';
}

/// One DER element: its tag, its content, and the bytes it was read from.
class _Der {
  _Der._(this.tag, this.value, this.encoded, this._depth);

  static const boolean = 0x01;
  static const sequence = 0x30;
  static const _maxDepth = 32;

  final int tag;
  final Uint8List value;
  final Uint8List encoded;
  final int _depth;

  factory _Der.parse(Uint8List bytes) {
    final (element, end) = _read(bytes, 0, 0);
    if (end != bytes.length) throw const _DerException('trailing bytes');
    return element;
  }

  static (_Der, int) _read(Uint8List bytes, int start, int depth) {
    if (depth > _maxDepth) throw const _DerException('nested too deep');
    if (start + 2 > bytes.length) throw const _DerException('truncated');
    final tag = bytes[start];
    if (tag & 0x1f == 0x1f) throw const _DerException('high tag number');
    var length = bytes[start + 1];
    var offset = start + 2;
    if (length & 0x80 != 0) {
      final count = length & 0x7f;
      if (count == 0 || count > 3 || offset + count > bytes.length) throw const _DerException('length');
      length = 0;
      for (var i = 0; i < count; i++) {
        length = (length << 8) | bytes[offset + i];
      }
      offset += count;
    }
    final end = offset + length;
    if (end > bytes.length) throw const _DerException('truncated');
    return (_Der._(tag, Uint8List.sublistView(bytes, offset, end), Uint8List.sublistView(bytes, start, end), depth), end);
  }

  late final List<_Der> children = () {
    if (tag & 0x20 == 0) throw const _DerException('not constructed');
    final out = <_Der>[];
    var offset = 0;
    while (offset < value.length) {
      final (element, end) = _read(value, offset, _depth + 1);
      out.add(element);
      offset = end;
    }
    return out;
  }();

  _Der child(int index) {
    final list = children;
    if (index >= list.length) throw const _DerException('missing element');
    return list[index];
  }

  /// The one element inside an EXPLICIT context tag.
  _Der get explicit {
    if (tag & 0xc0 != 0x80) throw const _DerException('not a context tag');
    return child(0);
  }

  Uint8List get octets {
    if (tag != 0x04) throw const _DerException('not an OCTET STRING');
    return value;
  }

  /// The content of an IMPLICIT [0] OCTET STRING, primitive or constructed.
  Uint8List get implicitOctets {
    if (tag == 0x80) return value;
    if (tag == 0xa0) return Uint8List.fromList([for (final part in children) ...part.octets]);
    throw const _DerException('not an implicit OCTET STRING');
  }

  Uint8List get bitString {
    if (tag != 0x03 || value.isEmpty || value[0] != 0) throw const _DerException('not a whole BIT STRING');
    return Uint8List.sublistView(value, 1);
  }

  BigInt get integer {
    if (tag != 0x02 || value.isEmpty) throw const _DerException('not an INTEGER');
    var result = BigInt.zero;
    for (final byte in value) {
      result = (result << 8) | BigInt.from(byte);
    }
    if (value[0] & 0x80 != 0) result -= BigInt.one << (8 * value.length);
    return result;
  }

  String get oid {
    if (tag != 0x06 || value.isEmpty) throw const _DerException('not an OID');
    final parts = <int>[];
    var current = 0;
    for (final byte in value) {
      current = (current << 7) | (byte & 0x7f);
      if (current > 0xffffffff) throw const _DerException('OID arc too large');
      if (byte & 0x80 == 0) {
        parts.add(current);
        current = 0;
      }
    }
    final first = parts.first < 80 ? parts.first ~/ 40 : 2;
    return [first, parts.first - first * 40, ...parts.skip(1)].join('.');
  }

  /// A string value: UTF8String, PrintableString, IA5String, T61String or
  /// BMPString.
  String get text => switch (tag) {
    0x0c => utf8.decode(value, allowMalformed: true),
    0x13 || 0x16 || 0x14 => latin1.decode(value),
    0x1e => String.fromCharCodes([for (var i = 0; i + 1 < value.length; i += 2) value[i] << 8 | value[i + 1]]),
    _ => throw _DerException('not a string (tag $tag)'),
  };

  DateTime get time {
    final s = latin1.decode(value);
    final match = switch (tag) {
      0x17 => RegExp(r'^(\d\d)(\d\d)(\d\d)(\d\d)(\d\d)(\d\d)Z$').firstMatch(s),
      0x18 => RegExp(r'^(\d{4})(\d\d)(\d\d)(\d\d)(\d\d)(\d\d)Z$').firstMatch(s),
      _ => null,
    };
    if (match == null) throw _DerException('not a time: $s');
    var year = int.parse(match[1]!);
    if (tag == 0x17) year += year < 50 ? 2000 : 1900;
    return DateTime.utc(year, int.parse(match[2]!), int.parse(match[3]!), int.parse(match[4]!), int.parse(match[5]!), int.parse(match[6]!));
  }
}
