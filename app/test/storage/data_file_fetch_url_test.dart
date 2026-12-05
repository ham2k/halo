// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/data_file_fetch_url.dart';

void main() {
  group('dataFileFetchUrl', () {
    const sch = 'https://supercheckhistory.com/downloads/N1MM/ARRL-SS-CW.txt';

    test('on web, a host without CORS headers goes through the proxy, path and query intact', () {
      expect(dataFileFetchUrl(sch, isWeb: true), 'https://services.ham2k.net/supercheckhistory.com/downloads/N1MM/ARRL-SS-CW.txt');
      expect(
        dataFileFetchUrl('https://www.cqgma.org/download/summits.csv?v=2', isWeb: true),
        'https://services.ham2k.net/www.cqgma.org/download/summits.csv?v=2',
      );
    });

    test('on web, any other host is fetched directly', () {
      const gist = 'https://gist.githubusercontent.com/someone/abc/raw/notes.txt';
      expect(dataFileFetchUrl(gist, isWeb: true), gist);
    });

    test('off the web, every host is fetched directly', () {
      expect(dataFileFetchUrl(sch, isWeb: false), sch);
    });
  });
}
