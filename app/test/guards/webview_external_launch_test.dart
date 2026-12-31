// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every web view says what becomes of a link to another program. On Windows
// such a link (`mailto:`, or any scheme an installed program registered) never
// reaches `shouldOverrideUrlLoading`: WebView2 offers it to the operating
// system itself, and asks only `onLaunchingExternalUriScheme`. A web view
// built without that handler looks complete: it compiles, its navigation rules
// hold on every other platform, and on Windows its links stop opening, or,
// with a plugin whose silence is not a cancel, open past the app's scheme
// allowlist and its kiosk.
//
// What each web view answers is kiosk_web_panes_test.dart's.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'source_scan.dart';

final _webView = RegExp(r'\b(?:Headless)?InAppWebView(?:\.\w+)?\(');

/// Where a web view is built in [source] with no `onLaunchingExternalUriScheme`
/// of its own: one named anywhere deeper is some other widget's.
Iterable<int> _unanswered(String source) sync* {
  final code = blankNonCode(source);
  for (final built in _webView.allMatches(code)) {
    final arguments = StringBuffer();
    var depth = 1;
    for (var i = built.end; depth > 0 && i < code.length; i++) {
      final c = code[i];
      if ('([{'.contains(c)) depth++;
      if (depth == 1) arguments.write(c);
      if (')]}'.contains(c)) depth--;
    }
    if (!RegExp(r'\bonLaunchingExternalUriScheme:\s*(?!null\b)\S').hasMatch('$arguments')) yield built.start;
  }
}

void main() {
  test('every web view answers for a link to another program', () {
    final unanswered = <String>[];
    var built = 0;
    for (final root in [Directory('lib'), Directory('../packages/halo_widgets/lib')]) {
      // Loudly, not vacuously, from an unexpected cwd.
      if (!root.existsSync()) fail('expected ${root.path} to exist (cwd: ${Directory.current.path})');
      for (final file in root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
        final source = file.readAsStringSync();
        built += _webView.allMatches(blankNonCode(source)).length;
        for (final at in _unanswered(source)) {
          unanswered.add('${file.path}:${'\n'.allMatches(source.substring(0, at)).length + 1}');
        }
      }
    }
    expect(built, isPositive, reason: 'the scan no longer finds a web view');
    expect(
      unanswered,
      isEmpty,
      reason:
          'Give the web view an onLaunchingExternalUriScheme that cancels, and open what the\n'
          'operator may follow with openExternalUrl (docs/quirks.md, "Windows: WebView2 hands a\n'
          'link to another program to the system").',
    );
  });

  test('the scan sees a web view with no handler', () {
    const handler = 'onLaunchingExternalUriScheme: (c, r) async => cancel';
    expect(_unanswered('InAppWebView(key: k, $handler)'), isEmpty);
    expect(_unanswered('InAppWebView(key: k)'), hasLength(1));
    expect(_unanswered('InAppWebView(onLaunchingExternalUriScheme: null)'), hasLength(1));
    expect(_unanswered('InAppWebView(key: k /* $handler */)'), hasLength(1));
    // One web view's handler is not its neighbor's, nor one it is built around.
    expect(_unanswered('[InAppWebView($handler), HeadlessInAppWebView(key: k)]'), hasLength(1));
    expect(_unanswered('InAppWebView(key: k(InAppWebView($handler)))'), hasLength(1));
  });
}
