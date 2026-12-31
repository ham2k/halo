// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The map's credits are HTML a tile server sends, and on the web the map is
// in the app's own page: a credit put there as markup runs as the app, with
// its log, its settings and its account keys. Only a browser parses markup
// and runs what it holds, so the QuickJS tests of the script stay green
// through that; this one runs the script against a real document, with a
// stand-in for MapLibre alone.

@TestOn('browser')
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/map/map_gl_script.dart' show mapGlScript;
import 'package:web/web.dart' as web;

/// One layer per source, named after it, and the corner MapLibre makes for
/// its controls.
const _fakeMapLibre = '''
window.maplibregl = {
  Map: function (options) {
    const listeners = {};
    const corner = document.createElement('div');
    corner.className = 'maplibregl-ctrl-bottom-right';
    options.container.appendChild(corner);
    this.sources = {};
    this.hidden = [];
    this.on = function (type, fn) { (listeners[type] = listeners[type] || []).push(fn); };
    this.fire = function (type, event) { (listeners[type] || []).forEach(function (fn) { fn(event || {}); }); };
    this.getZoom = function () { return 5; };
    this.getLayersOrder = function () { return ['background'].concat(Object.keys(this.sources)); };
    this.getLayer = function (id) {
      const map = this;
      return { source: id === 'background' ? undefined : id, isHidden: function () { return map.hidden.indexOf(id) >= 0; } };
    };
    this.getSource = function (id) { return this.sources[id]; };
    this.resize = this.redraw = this.remove = function () {};
    window.fakeMap = this;
  },
};
''';

void _run(String js) {
  final script = web.HTMLScriptElement()..textContent = js;
  web.document.head!.append(script);
  script.remove();
}

/// Has a source called [id] credited as [html], the way a TileJSON's credit
/// arrives.
void _credit(String id, String html) {
  final sources = globalContext.getProperty<JSObject>('fakeMap'.toJS).getProperty<JSObject>('sources'.toJS);
  sources.setProperty(id.toJS, JSObject()..setProperty('attribution'.toJS, html.toJS));
  _run("fakeMap.fire('sourcedata', { sourceDataType: 'metadata' });");
}

void main() {
  late web.HTMLDivElement container;

  web.Element credits() => container.querySelector('.maplibregl-ctrl-attrib')!;
  web.Element full() => container.querySelector('.maplibregl-ctrl-attrib-inner')!;
  web.HTMLElement toggle() => container.querySelector('.polo-credits-toggle')! as web.HTMLElement;
  String line() => toggle().parentElement!.textContent!;
  bool isOpen() => credits().classList.contains('maplibregl-compact-show');

  setUp(() {
    container = web.HTMLDivElement()..id = 'map';
    web.document.body!.append(container);
    _run(_fakeMapLibre);
    _run(mapGlScript);
    _run("window.handle = poloMapGl.create(document.getElementById('map'), 'light-style', 'dark-style', false, function () {}, false, null);");
  });

  tearDown(() {
    _run('handle.remove(); delete window.ranAsTheApp;');
    container.remove();
  });

  test('nothing a credit holds runs in the page, and none of its markup is put there', () async {
    _credit('frame', '<iframe srcdoc="<script>parent.ranAsTheApp = true</script>"></iframe>Framed');
    _credit('image', '<img onx onerror="window.ranAsTheApp = true" src="x">Pictured');
    _credit('link', '<a href="javascript:window.ranAsTheApp = true" onclick="window.ranAsTheApp = true">Linked</a>');
    _credit('web', '<a href="https://192.0.2.1/" onmouseover="window.ranAsTheApp = true" style="position:fixed;inset:0">Styled</a>');

    expect(full().textContent, allOf(contains('Framed'), contains('Pictured'), contains('Linked'), contains('Styled')));
    final elements = full().querySelectorAll('*');
    expect(elements.length, 1, reason: 'only the web link is an element of the page');
    final link = elements.item(0)! as web.Element;
    expect([for (final name in link.getAttributeNames().toDart) name.toDart], unorderedEquals(['href', 'target', 'rel']));

    // An element made in this page runs its handlers without ever being in
    // it, so markup parsed here to be cleaned would already have run. An
    // image that fails after the credit's would have is the wait for that.
    final failed = web.HTMLImageElement()..src = 'x';
    await web.EventStreamProviders.errorEvent.forTarget(failed).first;
    expect(globalContext.has('ranAsTheApp'), isFalse);
  });

  test('a credit keeps its words, its entities and its web links', () {
    // OpenStreetMap asks for the link to its copyright page, and a link that
    // opened in place would take the operator out of the app.
    _credit('basemap', '<a href="https://192.0.2.1/tiles">Tiles</a> &copy; <a href="https://192.0.2.1/copyright"><b>OpenStreetMap</b> contributors</a>');
    expect(full().textContent, 'Tiles © OpenStreetMap contributors');
    final links = full().querySelectorAll('a');
    expect([for (var i = 0; i < links.length; i++) (links.item(i)! as web.HTMLAnchorElement).href], ['https://192.0.2.1/tiles', 'https://192.0.2.1/copyright']);
    expect((links.item(0)! as web.HTMLAnchorElement).target, '_blank');
  });

  test('the owners stay in view, and the rest folds away', () {
    expect(credits().classList.contains('maplibregl-attrib-empty'), isTrue, reason: 'an empty pill over a map with nothing to credit yet');

    _credit('basemap', '&copy; CARTO, &copy; OpenStreetMap contributors');
    _credit('regions', 'US Census Bureau');
    expect(credits().classList.contains('maplibregl-attrib-empty'), isFalse);
    expect(isOpen(), isFalse);
    expect(line(), '© OpenStreetMap · © CARTO · Full dataset credits');

    toggle().click();
    expect(isOpen(), isTrue);
    expect(line(), 'Fewer credits');
    expect(full().textContent, 'US Census Bureau | © CARTO, © OpenStreetMap contributors');

    _run("fakeMap.fire('drag');");
    expect(isOpen(), isFalse, reason: 'the full credits would cover the map being moved');
    expect(line(), contains('© OpenStreetMap'));
  });

  test('only what is on screen is credited, each credit once', () {
    _credit('basemap', '&copy; OpenStreetMap');
    _credit('facilities', '&copy; OpenStreetMap contributors');
    _credit('again', '&copy; OpenStreetMap contributors');
    _credit('imagery', 'Powered by Esri');
    expect(full().textContent, 'Powered by Esri | © OpenStreetMap contributors');

    _run("fakeMap.hidden = ['imagery']; fakeMap.fire('sourcedata', { sourceDataType: 'visibility' });");
    expect(full().textContent, '© OpenStreetMap contributors');
    expect(line(), isNot(contains('Esri')));
  });
}
