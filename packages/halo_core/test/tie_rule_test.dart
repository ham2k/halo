// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/src/repo/tie_rule.dart';
import 'package:test/test.dart';

void main() {
  group('canonicalJson', () {
    // LoFi's canonical_json_test.rb, byte for byte: a device and LoFi that
    // write one record differently pick different winners at one stamp, and
    // the room never converges.
    test('matches LoFi\'s vector: keys sorted, served keys out, deletion said one way, numbers as integers or plain decimals', () {
      final data = <String, dynamic>{
        'their': {'call': 'K1ABC', 'grid': 'FN31'},
        'freq': 7074.0,
        'power': 1.0e-05,
        'rst': 59,
        'band': '40m',
        'notes': 'é\u001f/',
        'refs': [
          {'type': 'pota', 'ref': 'US-0001'},
        ],
        'deleted': 1,
        'status': 'deleted',
        'syncedAtMillis': 1,
        'account': 'x',
        'sharing': null,
      };
      expect(
        canonicalJson(data),
        '{"band":"40m","deleted":true,"freq":7074,"notes":"é\\u001f/","power":0.00001,'
        '"refs":[{"ref":"US-0001","type":"pota"}],"rst":59,"their":{"call":"K1ABC","grid":"FN31"}}',
      );
    });

    test('matches LoFi\'s vector: a live record says nothing of deletion or of an active status', () {
      expect(canonicalJson({'band': '20m', 'freq': 14.074, 'deleted': false, 'status': 'active'}), '{"band":"20m","freq":14.074}');
    });

    test('writes small and large numbers without an exponent', () {
      expect(
        canonicalJson({'a': 1.5e-7, 'b': -2.5e-8, 'c': 1e21, 'd': 123456.789}),
        '{"a":0.00000015,"b":-0.000000025,"c":1000000000000000000000,"d":123456.789}',
      );
    });

    // Dart's compareTo orders by UTF-16 units, which puts a character past
    // U+FFFF before one in U+E000..U+FFFF. LoFi compares UTF-8 bytes.
    test('sorts keys by UTF-8 bytes, not UTF-16 units', () {
      expect(canonicalJson({'\u{1F600}': 1, '！': 2}), '{"！":2,"😀":1}');
    });
  });

  group('winsTie', () {
    final base = <String, dynamic>{'uuid': 'q1', 'updatedAtMillis': 100, 'call': 'K1ABC'};

    test('a deletion wins over a live version', () {
      final deleted = {
        ...base,
        'deleted': true,
        'changedBy': {'dev': '0000'},
      };
      final live = {
        ...base,
        'changedBy': {'dev': 'ffff'},
      };
      expect(winsTie(deleted, live), isTrue);
      expect(winsTie(live, deleted), isFalse);
    });

    test('a status of deleted counts as a deletion', () {
      expect(
        winsTie(
          {...base, 'status': 'deleted'},
          {
            ...base,
            'changedBy': {'dev': 'ffff'},
          },
        ),
        isTrue,
      );
    });

    test('then the higher changedBy.dev, one without a maker lowest', () {
      final a = {
        ...base,
        'changedBy': {'dev': 'aaaa'},
      };
      final b = {
        ...base,
        'call': 'K1AAA',
        'changedBy': {'dev': 'bbbb'},
      };
      expect(winsTie(b, a), isTrue);
      expect(winsTie(a, b), isFalse);
      expect(winsTie(a, {...base, 'call': 'ZZZ'}), isTrue);
    });

    test('then the higher canonical JSON, between two from one device', () {
      final low = {
        ...base,
        'call': 'K1AAA',
        'changedBy': {'dev': 'aaaa'},
      };
      final high = {
        ...base,
        'call': 'K1ZZZ',
        'changedBy': {'dev': 'aaaa'},
      };
      expect(winsTie(high, low), isTrue);
      expect(winsTie(low, high), isFalse);
    });

    test('the same version wins nothing, however LoFi served it', () {
      final served = {...base, 'syncedAtMillis': 5, 'status': 'active', 'deleted': false};
      expect(winsTie(served, base), isFalse);
      expect(winsTie(base, served), isFalse);
    });
  });
}
