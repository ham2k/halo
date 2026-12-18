// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The webview map page's own scripts — what tells the host the map is ready,
// and how far it got on the way — run for real in QuickJS against the stand-in
// browser and MapLibre of gl_page.dart. Both live in the page string the
// widget hands the webview, so nothing else in the suite runs them.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_quickjs/halo_quickjs.dart';
import 'package:ham2k_logger/views/map/map_gl_script.dart' show mapDefaultStyleUrl, mapDefaultStyleUrlDark;
import 'package:ham2k_logger/views/map/mapbox_webview_map_view.dart';

import '../support/gl_page.dart' show fakeBrowser;

/// What the stand-in browser lacks for a whole page: the map's container,
/// the page clock, window listeners a test can fire, and a bridge that
/// records each host call once a test puts it up.
const _pageBrowser = r'''
var performance = { now: function () { return now; } };
var windowListeners = {};
window.addEventListener = function (type, fn) { (windowListeners[type] = windowListeners[type] || []).push(fn); };
function fireWindow(type) { (windowListeners[type] || []).forEach(function (fn) { fn({}); }); }
document.getElementById = function () { var c = document.createElement('div'); c.clientWidth = 270; c.clientHeight = 480; return c; };
var hostCalls = [];
function bridgeUp(readyEvent) {
  window.flutter_inappwebview = { callHandler: function () { hostCalls.push(Array.prototype.slice.call(arguments)); return Promise.resolve(); } };
  fireWindow(readyEvent);
}
''';

/// The event each platform plugin's bridge script fires once
/// `window.flutter_inappwebview` is usable: the desktop ones from the patched
/// plugins in this repo, the mobile ones from the pub versions the app
/// resolves. A page waiting on any other name holds what it buffered for
/// good, and a fake bridge firing a name of the test's own choosing passes
/// either way.
final _bridgeScripts = [
  '../packages/flutter_inappwebview_windows_patched/windows/plugin_scripts_js/javascript_bridge_js.h',
  '../packages/flutter_inappwebview_macos_patched/macos/flutter_inappwebview_macos/Sources/flutter_inappwebview_macos/PluginScriptsJS/JavaScriptBridgeJS.swift',
  _inPackage(
    'flutter_inappwebview_android',
    'android/src/main/java/com/pichillilorenzo/flutter_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java',
  ),
  _inPackage('flutter_inappwebview_ios', 'ios/flutter_inappwebview_ios/Sources/flutter_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift'),
];

/// [path] inside [package] as this app resolves it.
String _inPackage(String package, String path) {
  final config = File('.dart_tool/package_config.json');
  final packages = (jsonDecode(config.readAsStringSync()) as Map)['packages'] as List;
  final root = packages.cast<Map>().firstWhere((p) => p['name'] == package)['rootUri'] as String;
  return config.absolute.uri.resolve(root.endsWith('/') ? root : '$root/').resolve(path).toFilePath();
}

String _readyEventIn(String path) => RegExp(r"dispatchEvent\(new Event\('(\w+)'\)\)").firstMatch(File(path).readAsStringSync())!.group(1)!;

final _readyEvent = _readyEventIn(_bridgeScripts.first);

class _Page {
  final _js = HaloQuickJs();

  _Page() {
    run(fakeBrowser);
    run(_pageBrowser);
    final html = MapboxWebviewMapView.pageHtml(false, mapDefaultStyleUrl, mapDefaultStyleUrlDark, false, suppressWindowBlur: false, glSource: '', glCss: '');
    for (final script in RegExp(r'<script>(.*?)</script>', dotAll: true).allMatches(html)) {
      run(script.group(1)!);
    }
  }

  String run(String code) {
    final result = _js.eval(code);
    if (!result.ok) fail('JS threw: ${result.text}');
    return result.text;
  }

  void fire(String event) => run("fakeMap.fire('$event');");

  /// The host calls since the last take, by handler name.
  List<List<dynamic>> take(String handler) => [
    for (final call in jsonDecode(run('var c = JSON.stringify(hostCalls); hostCalls = []; c')) as List)
      if ((call as List).first == handler) call.sublist(1),
  ];

  void dispose() => _js.dispose();
}

void main() {
  test('every platform plugin announces its bridge with the same event', () {
    expect({for (final path in _bridgeScripts) _readyEventIn(path)}, {_readyEvent});
  });

  late _Page page;
  setUp(() {
    page = _Page();
    page.run("bridgeUp('$_readyEvent');");
  });
  tearDown(() => page.dispose());

  // A page that waits for 'load' instead waits on the tile server too, which
  // on a slow first view is past the pane's grace horizon: the operator is
  // shown "map unavailable" over a basemap that is already drawing.
  test('ready is the first frame drawn with the style in, not every tile landing', () {
    page.fire('render');
    expect(page.take('poloMapReady'), isEmpty, reason: 'a frame before the style is in is a blank one');
    page.fire('style.load');
    expect(page.take('poloMapReady'), isEmpty);
    page.fire('render');
    expect(page.take('poloMapReady'), hasLength(1));
    page.fire('render');
    page.fire('load');
    expect(page.take('poloMapReady'), isEmpty, reason: 'ready is reported once');
  });

  // Ready comes before the tiles, so the projection the host sends with it
  // lands while the basemap is still filling in. Held until every tile is in,
  // it outlasts the payload watchdog on a slow tile server, which then calls
  // the style stuck and puts "map unavailable" over a map that is drawing.
  test('a projection sent at ready applies while the tiles are still loading', () {
    page.run('sourcesLoaded = false; fakeMap.isStyleLoaded = function () { return sourcesLoaded; };');
    page.run("fakeMap.setProjection = function (p) { calls.push('setProjection ' + p.type); };");
    page.fire('style.load');
    page.fire('render');
    expect(page.take('poloMapReady'), hasLength(1));
    page.run("window.poloSetProjection('globe');");
    page.run('advance(11000);');
    expect(page.run('JSON.stringify(calls)'), contains('setProjection globe'));
    expect(page.take('poloMapEvent'), isEmpty);
  });

  // A cached style can draw before the bridge is up; ready is reported once,
  // so a call made then would leave the pane waiting for good.
  test('a first frame drawn before the bridge is up is reported once it is', () {
    final early = _Page();
    addTearDown(early.dispose);
    early.fire('style.load');
    early.fire('render');
    early.run("bridgeUp('$_readyEvent');");
    expect(early.take('poloMapReady'), hasLength(1));
  });

  // A style URL that fails at once fails before the bridge is up; sent
  // straight away, the map's own account of why it is blank would go to a
  // console no release build has.
  test("the map's own first error reaches the host once the bridge is up", () {
    final early = _Page();
    addTearDown(early.dispose);
    early.fire('error');
    early.run("bridgeUp('$_readyEvent');");
    expect(early.take('poloMapEvent').map((e) => e.first), ['gl-error']);
  });

  // The phases are what make a late or never-ready report say WHICH step was
  // slow. The first two pass before the bridge is up: a page that sent them
  // straight away would lose them, and one that held them for the next phase
  // would never send them from a page whose style never loads.
  test('each phase reaches the host with its time, those before the bridge included', () {
    final bridgeless = _Page();
    addTearDown(bridgeless.dispose);
    bridgeless.run('advance(900);');
    bridgeless.run("bridgeUp('$_readyEvent');");
    expect(bridgeless.take('poloMapPhase'), [
      ['page started', 0],
      ['library evaluated', 0],
    ]);
    bridgeless.run('advance(1200);');
    bridgeless.fire('style.load');
    bridgeless.run('advance(100);');
    bridgeless.fire('render');
    bridgeless.run('advance(4000);');
    bridgeless.fire('load');
    expect(bridgeless.take('poloMapPhase'), [
      ['style loaded', 2100],
      ['first render', 2200],
      ['tiles loaded', 6200],
    ]);
  });
}
