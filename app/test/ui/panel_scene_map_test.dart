// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A scene's `map` control: the host draws the world, the scene's markers and
// the great circles between them, and moves the view itself. What reaches
// the extension is a click on a marker or a line (by its id), a click on the
// map (by the place), and where a zoom or a pan settled — a place that is
// off by the projection's inverse sends the operator's click somewhere
// else. Every rule in the document is checked when the scene arrives, so a
// broken one is refused whole rather than drawn with a marker missing.

import 'dart:math' as math;

import 'package:flutter/gestures.dart' show GestureBinding, PointerDeviceKind, PointerScaleEvent, PointerScrollEvent;
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter/semantics.dart' show SemanticsAction, SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show GridLocation;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/panel_content_budgets.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_map.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_model.dart';
import 'package:ham2k_logger/views/operation/world_map/map_camera.dart';
import 'package:ham2k_logger/views/operation/world_map/map_projection.dart';
import 'package:ham2k_logger/views/operation/panel_scene/scene_view.dart';

Map<String, dynamic> _doc({Map<String, dynamic> map = const {}, Map<String, dynamic> values = const {}, String kind = 'map'}) => {
  'version': 1,
  'width': 300,
  'height': 20,
  'values': {'zoom': 0, ...values},
  'layers': [],
  'controls': [
    {
      'id': 'map',
      'kind': kind,
      'label': 'Map',
      'event': 'map',
      'map': {'world': false},
      'home': {'lat': 0, 'lon': 0},
      'zoomValue': 'zoom',
      ...map,
    },
  ],
  'layout': {
    'column': [
      {'control': 'map', 'flex': 1},
    ],
    'crossAxisAlignment': 'stretch',
  },
};

SceneMapSpec _spec(Map<String, dynamic> map) => PanelScene(_doc(map: map)).controlsById['map']!.map!;

Future<List<Map<String, dynamic>>> _show(WidgetTester tester, {Map<String, dynamic> map = const {}, Size size = const Size(400, 400)}) async {
  final events = <Map<String, dynamic>>[];
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: size.width,
            height: size.height,
            child: PanelSceneView(
              scene: PanelScene(_doc(map: map)),
              home: const GridLocation(40, -100),
              onEvent: (e) async {
                events.add(e);
                return {};
              },
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return events;
}

void main() {
  group('the document', () {
    test('a marker or line takes its style\'s look, and its own fields over it', () {
      final spec = _spec({
        'styles': {
          'qso': {'fill': '#FF0000', 'color': '#FFFFFF', 'radius': 5},
        },
        'markers': [
          {'id': 'a', 'lat': 10, 'lon': 10, 'style': 'qso', 'fill': '#00FF00'},
        ],
      });
      final look = spec.lookOf(spec.markers.single);
      expect(look.fill, const Color(0xFF00FF00));
      expect(look.color, const Color(0xFFFFFFFF));
      expect(look.radius!.at(3), 5);
    });

    test('a radius by zoom is read between its stops as a straight line and held past either end', () {
      final radius = _spec({
        'markers': [
          {
            'id': 'a',
            'lat': 0,
            'lon': 0,
            'radius': [
              [2, 4],
              [6, 12],
            ],
          },
        ],
      }).markers.single.own.radius!;
      expect(radius.at(0), 4);
      expect(radius.at(4), 8);
      expect(radius.at(6), 12);
      expect(radius.at(9), 12);
    });

    test('a line ends at a marker or a place; anything it cannot draw is refused before it is drawn', () {
      Map<String, dynamic> marker(String id) => {'id': id, 'lat': 1, 'lon': 2};
      expect(
        _spec({
          'markers': [marker('a')],
          'lines': [
            {
              'id': 'l',
              'from': 'a',
              'to': {'lat': 50, 'lon': 10},
            },
          ],
        }).lines.single.points.last,
        (lat: 50.0, lon: 10.0),
      );
      for (final (why, map) in <(String, Map<String, dynamic>)>[
        (
          'a line to a marker the map does not have',
          {
            'lines': [
              {'id': 'l', 'from': 'a', 'to': 'b'},
            ],
          },
        ),
        (
          'a style the map does not have',
          {
            'markers': [
              {...marker('a'), 'style': 'nope'},
            ],
          },
        ),
        (
          'two items with one id: an event could not say which was clicked',
          {
            'markers': [marker('a')],
            'lines': [
              {'id': 'a', 'from': 'a', 'to': 'a'},
            ],
          },
        ),
        (
          'zoom stops that do not rise',
          {
            'markers': [
              {
                ...marker('a'),
                'radius': [
                  [4, 2],
                  [2, 6],
                ],
              },
            ],
          },
        ),
        (
          'a circle round a marker the map does not have',
          {
            'circles': [
              {'id': 'c', 'at': 'nope', 'km': 1000},
            ],
          },
        ),
        (
          'a circle wider than half the way round the Earth',
          {
            'circles': [
              {
                'id': 'c',
                'at': {'lat': 0, 'lon': 0},
                'km': 20100,
              },
            ],
          },
        ),
        (
          'a circle of no size',
          {
            'circles': [
              {
                'id': 'c',
                'at': {'lat': 0, 'lon': 0},
                'km': 0,
              },
            ],
          },
        ),
        (
          'a circle with a marker\'s id: an event could not say which was clicked',
          {
            'markers': [marker('a')],
            'circles': [
              {'id': 'a', 'at': 'a', 'km': 100},
            ],
          },
        ),
        ('a projection it does not draw', {'projection': 'orthographic'}),
        (
          'a zoom min past its max',
          {
            'zoom': {'min': 6, 'max': 2},
          },
        ),
        (
          'bounds whose south is past their north',
          {
            'pan': {
              'bounds': {'north': 10, 'south': 20, 'west': 0, 'east': 10},
            },
          },
        ),
        (
          'a line with both ends and points: which way it runs is not the scene\'s to leave open',
          {
            'lines': [
              {
                'id': 'l',
                'from': {'lat': 0, 'lon': 0},
                'to': {'lat': 1, 'lon': 1},
                'points': [
                  {'lat': 0, 'lon': 0},
                  {'lat': 1, 'lon': 1},
                ],
              },
            ],
          },
        ),
        (
          'a line through one point, which is no line',
          {
            'lines': [
              {
                'id': 'l',
                'points': [
                  {'lat': 0, 'lon': 0},
                ],
              },
            ],
          },
        ),
        (
          'a line through a marker the map does not have',
          {
            'lines': [
              {
                'id': 'l',
                'points': [
                  'a',
                  {'lat': 0, 'lon': 0},
                ],
              },
            ],
          },
        ),
        (
          'a line\'s label with no words: a line has no distance to show',
          {
            'lines': [
              {
                'id': 'l',
                'from': {'lat': 0, 'lon': 0},
                'to': {'lat': 1, 'lon': 1},
                'label': true,
              },
            ],
          },
        ),
        (
          'a line\'s label with a circle\'s unit, which it would drop',
          {
            'lines': [
              {
                'id': 'l',
                'from': {'lat': 0, 'lon': 0},
                'to': {'lat': 1, 'lon': 1},
                'label': {'text': 'x', 'unit': 'mi'},
              },
            ],
          },
        ),
        (
          'a circle\'s label placed along it, as a line\'s is: it would sit at the north instead',
          {
            'circles': [
              {
                'id': 'c',
                'at': {'lat': 0, 'lon': 0},
                'km': 100,
                'label': {'along': 0.5},
              },
            ],
          },
        ),
        (
          'a label with no words, which would cut the lines and say nothing',
          {
            'circles': [
              {
                'id': 'c',
                'at': {'lat': 0, 'lon': 0},
                'km': 100,
                'label': ' ',
              },
            ],
          },
        ),
        (
          'a circle\'s distance in a unit the app does not show',
          {
            'circles': [
              {
                'id': 'c',
                'at': {'lat': 0, 'lon': 0},
                'km': 100,
                'label': {'unit': 'nmi'},
              },
            ],
          },
        ),
      ]) {
        expect(() => _spec(map), throwsFormatException, reason: why);
      }
    });

    test('a line runs through its points in order, and on back to the first when closed', () {
      final line = _spec({
        'markers': [
          {'id': 'a', 'lat': 1, 'lon': 2},
        ],
        'lines': [
          {
            'id': 'l',
            'points': [
              'a',
              {'lat': 10, 'lon': 20},
              {'lat': -5, 'lon': 30},
            ],
            'closed': true,
            'label': '14 MHz',
          },
        ],
      }).lines.single;
      expect(line.points, ['a', (lat: 10.0, lon: 20.0), (lat: -5.0, lon: 30.0)]);
      expect(line.closed, isTrue);
      expect(line.label!.text, '14 MHz');
    });

    // Each degree of a step's great circle is a point placed on the screen
    // every frame: counted by places, 4,096 of them a world apart would be
    // 700,000 points on one line.
    test('lines that go further round the Earth in all than the map\'s budget are refused as a budget', () {
      Map<String, dynamic> line(String id, int places) => {
        'id': id,
        'points': [
          for (var i = 0; i < places; i++) {'lat': 0, 'lon': i.isEven ? 0 : 178.5},
        ],
      };
      // 1,464 steps of 178.5°, each 179 steps, is 262,056: the budget less 88.
      expect(
        () => _spec({
          'lines': [line('a', 1465)],
        }),
        returnsNormally,
      );
      expect(
        () => _spec({
          'lines': [line('a', 1466)],
        }),
        throwsA(isA<PanelContentRefusal>()),
        reason: '88 short and 179 more',
      );
      final close = {
        'id': 'c',
        'points': [
          for (var i = 0; i < SceneMapLine.maxPoints; i++) {'lat': 0, 'lon': i / 1000},
        ],
      };
      expect(
        () => _spec({
          'lines': [
            for (var i = 0; i < 64; i++) {...close, 'id': 'c$i'},
          ],
        }),
        returnsNormally,
        reason: '64 lines of 4,096 places, each step a step: 262,080',
      );
      expect(
        () => _spec({
          'lines': [
            for (var i = 0; i < 65; i++) {...close, 'id': 'c$i'},
          ],
        }),
        throwsA(isA<PanelContentRefusal>()),
      );
    });

    test('more points on a line than the budget is refused as a budget', () {
      final points = [
        for (var i = 0; i <= SceneMapLine.maxPoints; i++) {'lat': 0, 'lon': i % 360},
      ];
      expect(
        () => _spec({
          'lines': [
            {'id': 'l', 'points': points},
          ],
        }),
        throwsA(isA<PanelContentRefusal>()),
      );
    });

    // The scene knows the operator's units from the render environment, but
    // a range ring that says "km" to an operator who chose miles is the
    // app's to get right without every extension asking.
    test('a circle\'s distance is in the operator\'s units unless its label names its own, and its words are its own', () {
      SceneMapCircle circle(Object label) => _spec({
        'circles': [
          {
            'id': 'c',
            'at': {'lat': 0, 'lon': 0},
            'km': 1609.344,
            'label': label,
          },
        ],
      }).circles.single;
      final plain = circle(true);
      expect(mapCircleWords(plain, plain.label!, miles: true), contains('1,000'));
      expect(mapCircleWords(plain, plain.label!, miles: false), contains('1,609'));
      final km = circle({'unit': 'km'});
      expect(mapCircleWords(km, km.label!, miles: true), contains('1,609'));
      final words = circle('Skip');
      expect(mapCircleWords(words, words.label!, miles: true), 'Skip');
    });

    // Unbounded, a depth of 10 paints the globe's far side solid black over
    // the world the scene shows there.
    test('a globe\'s depth is 1 unless the scene sets it, from flat at 0 to twice as strong at 2', () {
      expect(_spec({'projection': 'globe'}).depth, 1);
      expect(_spec({'projection': 'globe', 'depth': 0}).depth, 0);
      expect(() => _spec({'projection': 'globe', 'depth': 2.5}), throwsFormatException);
      expect(() => _spec({'projection': 'globe', 'depth': -1}), throwsFormatException);
    });

    // The air is the one thing drawn past the globe's rim, over whatever the
    // panel shows round the map: a scene must be able to turn it off.
    test('a globe\'s atmosphere is the host\'s unless the scene names its own or turns it off', () {
      expect(_spec({'projection': 'globe'}).atmosphere, (color: null, width: 0.08));
      expect(_spec({'projection': 'globe', 'atmosphere': false}).atmosphere, isNull);
      expect(_spec({'projection': 'globe', 'atmosphere': true}).atmosphere, isNotNull);
      final own = _spec({
        'projection': 'globe',
        'atmosphere': {'color': '#80FF8800', 'width': 0.2},
      }).atmosphere!;
      expect(own.color, const Color(0x80FF8800));
      expect(own.width, 0.2);
      expect(
        () => _spec({
          'projection': 'globe',
          'atmosphere': {'width': 1},
        }),
        throwsFormatException,
        reason: 'past half a radius, it reaches off a pane the globe fills',
      );
      expect(() => _spec({'projection': 'globe', 'atmosphere': 'blue'}), throwsFormatException);
    });

    test('more markers than the budget is refused as a budget, naming the bound', () {
      final markers = [
        for (var i = 0; i <= SceneMapSpec.maxMarkers; i++) {'id': 'm$i', 'lat': 0, 'lon': 0},
      ];
      expect(() => _spec({'markers': markers}), throwsA(isA<PanelContentRefusal>()));
    });

    test('the map\'s own fields belong to it: on another kind they are refused, the ones it shares with the rotator map are not', () {
      expect(() => PanelScene(_doc(kind: 'nativeButton', map: {'markers': [], 'map': null, 'home': null, 'zoomValue': null})), throwsFormatException);
      expect(
        _spec({
          'actions': false,
          'gestures': {'zoom': 'off'},
        }).zoomGesture,
        'off',
      );
    });
  });

  group('the control', () {
    // Every signal the map takes is one the scene around it never sees: a
    // sideways swipe taken as a zoom of nothing would stop a scene that
    // scrolls sideways scrolling over the map, and send a zoom and a pan that
    // changed nothing.
    testWidgets('a sideways swipe is left to the scene, and a wheel turned up or down is the map\'s', (tester) async {
      final events = <Map<String, dynamic>>[];
      final outer = <Offset>[];
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: Listener(
                onPointerSignal: (e) {
                  if (e is PointerScrollEvent) GestureBinding.instance.pointerSignalResolver.register(e, (_) => outer.add(e.scrollDelta));
                },
                child: SizedBox(
                  width: 400,
                  height: 400,
                  child: PanelSceneView(
                    scene: PanelScene(_doc()),
                    home: const GridLocation(40, -100),
                    onEvent: (e) async {
                      events.add(e);
                      return {};
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final box = tester.getRect(find.byType(SceneMapView));
      tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(40, 3)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(outer, [const Offset(40, 3)]);
      expect(events, isEmpty);
      tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(0, -40)));
      await tester.pump(const Duration(milliseconds: 400));
      expect(outer, hasLength(1));
      expect(events.map((e) => e['gesture']), contains('zoom'));
    });

    // A browser with its accessibility layer on hands a click on a widget
    // that offers a tap action to that action, at the widget's middle: every
    // click would land there, whatever marker or place was clicked.
    testWidgets('the map offers no tap action, so a click is never taken as one at its middle', (tester) async {
      final semantics = tester.ensureSemantics();
      await _show(tester);
      bool tappable(SemanticsNode node) {
        var found = node.getSemanticsData().hasAction(SemanticsAction.tap);
        node.visitChildren((child) {
          found = found || tappable(child);
          return !found;
        });
        return found;
      }

      expect(tappable(tester.getSemantics(find.byType(SceneMapView))), isFalse);
      semantics.dispose();
    });

    testWidgets('a click on a marker with an event sends it, with the marker\'s id and place', (tester) async {
      final events = await _show(
        tester,
        map: {
          'markers': [
            {'id': 'home', 'lat': 0, 'lon': 0, 'event': 'open'},
          ],
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      await tester.tapAt(box.center + const Offset(3, 2));
      await tester.pump();
      expect(events.single['phase'], 'activate');
      expect(events.single['action'], 'open');
      expect(events.single['layer'], 'home');
      expect((events.single['at'] as Map)['lat'], 0);
    });

    testWidgets('a click off every marker that acts is the scene\'s, at the place clicked', (tester) async {
      final events = await _show(
        tester,
        map: {
          'markers': [
            {'id': 'quiet', 'lat': 0, 'lon': 0},
          ],
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      // Web Mercator at zoom 0 fits 2π in the pane's 396 drawn pixels, home in the middle: 99 pixels east is 90°.
      await tester.tapAt(box.center + const Offset(99, 0));
      await tester.pump();
      final at = events.single['at'] as Map;
      expect(events.single['phase'], 'commit');
      expect(events.single['layer'], isNull, reason: 'a marker with no event is not a target');
      expect(at['lon'] as double, closeTo(90, 0.5));
      expect(at['lat'] as double, closeTo(0, 0.5));
    });

    testWidgets('a pointer resting for the scene\'s `dwell` sends where it rests, and moving on ends it', (tester) async {
      final events = await _show(tester, map: {'dwell': 2000});
      final box = tester.getRect(find.byType(SceneMapView));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: box.center + const Offset(99, 0));
      await mouse.moveTo(box.center + const Offset(99, 1));
      await tester.pump(const Duration(milliseconds: 1500));
      expect(events, isEmpty, reason: 'not yet two seconds');
      await mouse.moveTo(box.center + const Offset(100, 1)); // a hand's tremor, not a move
      await tester.pump(const Duration(milliseconds: 600));
      final dwell = events.single;
      expect([dwell['phase'], dwell['gesture']], ['commit', 'dwell']);
      expect((dwell['at'] as Map)['lon'] as double, closeTo(90, 0.5));
      await mouse.moveTo(box.center + const Offset(-50, 0));
      await tester.pump();
      expect(events.map((e) => e['gesture']), ['dwell', 'dwellEnd']);
      await tester.pump(const Duration(milliseconds: 2100));
      expect(events.map((e) => e['gesture']), ['dwell', 'dwellEnd', 'dwell'], reason: 'resting again where it went');
      await mouse.removePointer();
      await tester.pump();
      expect(events.last['gesture'], 'dwellEnd', reason: 'leaving the map ends it');
    });

    testWidgets('a trackpad\'s scroll or pinch ends a dwell, as the map moves under a still cursor', (tester) async {
      final events = await _show(tester, map: {'dwell': 1000});
      final box = tester.getRect(find.byType(SceneMapView));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: box.center);
      await mouse.moveTo(box.center + const Offset(20, 0));
      await tester.pump(const Duration(milliseconds: 1100));
      expect(events.map((e) => e['gesture']), ['dwell']);
      final pad = TestPointer(3, PointerDeviceKind.trackpad);
      await tester.sendEventToBinding(pad.panZoomStart(box.center + const Offset(20, 0)));
      await tester.pump();
      expect(events.map((e) => e['gesture']), contains('dwellEnd'));
      await tester.sendEventToBinding(pad.panZoomEnd());
      await tester.pump(const Duration(seconds: 2));
      await mouse.removePointer();
    });

    testWidgets('without `dwell` a resting pointer sends nothing', (tester) async {
      final events = await _show(tester);
      final box = tester.getRect(find.byType(SceneMapView));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: box.center);
      await mouse.moveTo(box.center + const Offset(10, 0));
      await tester.pump(const Duration(seconds: 5));
      expect(events, isEmpty);
      await mouse.removePointer();
    });

    testWidgets('a wheel zooms, sends where it settled, and the button takes the view back to the scene\'s', (tester) async {
      final events = await _show(tester);
      final box = tester.getRect(find.byType(SceneMapView));
      tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(0, -400)));
      await tester.pump(const Duration(milliseconds: 400));
      final zoom = events.firstWhere((e) => e['gesture'] == 'zoom');
      expect(zoom['value'] as double, closeTo(2, 1e-9));
      final pan = events.firstWhere((e) => e['gesture'] == 'pan');
      expect((pan['at'] as Map)['lon'] as double, closeTo(0, 1e-6), reason: 'zoomed about the middle, the middle stays put');
      expect(find.byType(IconButton), findsOneWidget);
      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(events.last['gesture'], 'reset');
      expect(find.byType(IconButton), findsNothing);
    });

    // A browser hands a trackpad's pinch over as a scale signal, which the
    // scale gesture never sees: unheard, pinching the map does nothing.
    testWidgets('a pinch the browser sends as a scale zooms by it, about the pointer', (tester) async {
      final events = await _show(tester);
      final box = tester.getRect(find.byType(SceneMapView));
      tester.binding.handlePointerEvent(PointerScaleEvent(position: box.center, scale: 4));
      await tester.pump(const Duration(milliseconds: 400));
      expect(events.lastWhere((e) => e['gesture'] == 'zoom')['value'] as double, closeTo(2, 1e-9));
    });

    // A panel that keeps the operator's view hands back where a gesture
    // settled as its own `home` and zoom, a render later. Taken as the scene
    // moving the view, that echo lets go of the operator's: a scroll already
    // under way when it lands jumps back to where the last one ended.
    testWidgets('a render that hands back where the view settled leaves the operator\'s view alone', (tester) async {
      final events = <Map<String, dynamic>>[];
      Future<void> show(Map<String, dynamic> map) => tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 400,
                height: 400,
                child: PanelSceneView(
                  scene: PanelScene(_doc(map: map)),
                  onEvent: (e) async {
                    events.add(e);
                    return {};
                  },
                ),
              ),
            ),
          ),
        ),
      );
      void wheel(Offset at) => tester.binding.handlePointerEvent(PointerScrollEvent(position: at, scrollDelta: const Offset(0, -200)));

      await show({});
      final box = tester.getRect(find.byType(SceneMapView));
      wheel(box.center);
      await tester.pump(const Duration(milliseconds: 400));
      final settled = events.lastWhere((e) => e['gesture'] == 'zoom')['value'] as double;
      expect(settled, closeTo(1, 1e-9));
      wheel(box.center);
      await tester.pump(const Duration(milliseconds: 10));
      await show({
        'zoom': {'initial': settled},
      });
      wheel(box.center);
      await tester.pump(const Duration(milliseconds: 400));
      expect(events.lastWhere((e) => e['gesture'] == 'zoom')['value'] as double, closeTo(3, 1e-9), reason: 'the scroll between the two goes on counting');
    });

    // A drag that slid the view over a fixed globe would run off its rim a
    // quarter of the way round; turned instead, the globe keeps the place
    // the view moved to in its middle, facing the viewer.
    testWidgets('a drag turns the globe, the place it moved to coming round to the middle, north still up', (tester) async {
      final events = await _show(
        tester,
        map: {
          'projection': 'globe',
          'home': {'lat': 0, 'lon': 0},
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      // The globe is the pane's height across, 200 pixels a radius: 100 pixels is 30° at the middle.
      await tester.dragFrom(box.center, const Offset(-118, 0));
      await tester.pump();
      var at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(at['lon'] as double, closeTo(30, 4));
      expect(at['lat'] as double, closeTo(0, 1));
      // Again: from the turned globe, another 30° on, which a slide would have put most of the way to the rim.
      await tester.dragFrom(box.center, const Offset(-118, 0));
      await tester.pump();
      at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(at['lon'] as double, closeTo(60, 6));
      await tester.dragFrom(box.center, const Offset(0, 118));
      await tester.pump();
      at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(at['lat'] as double, closeTo(30, 4), reason: 'a drag down brings the north round');
      expect(at['lon'] as double, closeTo(60, 6), reason: 'without turning it east or west');
    });

    // Faced, a place past the pole is across it on the far meridian: north
    // kept up, the globe spins half round, and a drag on turns it back
    // against the finger.
    testWidgets('a drag over a pole turns the globe as far as the pole, and back the way it came', (tester) async {
      final events = await _show(
        tester,
        map: {
          'projection': 'globe',
          'home': {'lat': 60, 'lon': 0},
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      for (var i = 0; i < 2; i++) {
        await tester.dragFrom(box.center, const Offset(0, 160));
        await tester.pump();
        final at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
        expect(at['lat'] as double, closeTo(90, 1e-6), reason: 'drag ${i + 1}: held at the pole');
      }
      await tester.dragFrom(box.center, const Offset(0, -118));
      await tester.pump();
      final at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(at['lat'] as double, closeTo(60, 4));
      expect(at['lon'] as double, closeTo(0, 1e-6), reason: 'on the meridian it went up, not the one across the pole');
    });

    // Without the wrap the whole world at zoom 0 cannot be panned at all,
    // and a Robinson map stops where its curved edge comes into view.
    testWidgets('a drag east-west goes on round the world, past the antimeridian, in every projection but the azimuthal', (tester) async {
      for (final projection in ['mercator', 'equirectangular', 'miller', 'patterson', 'robinson']) {
        final events = await _show(
          tester,
          map: {
            'projection': projection,
            'home': {'lat': 0, 'lon': 150},
          },
        );
        final box = tester.getRect(find.byType(SceneMapView));
        // Three quarters of the world's breadth west, less the touch slop: the view goes some 250° east.
        await tester.dragFrom(box.center, const Offset(-297, 0));
        await tester.pump();
        final pan = events.lastWhere((e) => e['gesture'] == 'pan');
        expect((pan['at'] as Map)['lon'] as double, closeTo(60, 25), reason: projection);
        await tester.pumpWidget(const SizedBox());
      }
    });

    // The floor is the pane's height, pole to pole, on every projection: one
    // worked out from the corners of a curved world stops short of it, and
    // more so the wider the pane. Without cover, the whole world shows.
    testWidgets('a map that covers zooms out until the world fills the pane\'s height, and one that does not to the whole world', (tester) async {
      for (final (projection, world) in [
        ('mercator', const MercatorProjection(0).world),
        ('equirectangular', const EquirectangularProjection(0).world),
        ('robinson', const RobinsonProjection(0).world),
      ]) {
        for (final cover in [true, false]) {
          final events = await _show(
            tester,
            size: const Size(800, 200),
            map: {
              'projection': projection,
              'pan': {'cover': cover},
              'zoom': {'initial': 3},
            },
          );
          final box = tester.getRect(find.byType(SceneMapView));
          tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(0, 2000)));
          await tester.pump(const Duration(milliseconds: 400));
          // Zoom 0 fits the world within the pane less 2 pixels a side; covering, the pane's 200 pixels down take its height.
          final fills = math.log(200 / world.height / math.min(796 / world.width, 196 / world.height)) / math.ln2;
          expect(events.lastWhere((e) => e['gesture'] == 'zoom')['value'] as double, closeTo(cover ? fills : 0, 1e-9), reason: '$projection, cover: $cover');
        }
      }
    });

    // A rotator's map keeps the station in its middle: zoomed about the
    // pointer, the wheel would carry the station off toward wherever the
    // mouse happened to be.
    testWidgets('a map that zooms about its middle keeps the place there under a wheel off to one side', (tester) async {
      final events = await _show(
        tester,
        map: {
          'projection': 'equirectangular',
          'home': {'lat': 20, 'lon': 30},
          'zoom': {'initial': 2},
          'gestures': {'zoom': 'center'},
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center + const Offset(120, 80), scrollDelta: const Offset(0, -200)));
      await tester.pump(const Duration(milliseconds: 400));
      final pan = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(pan['lat'] as double, closeTo(20, 1e-6));
      expect(pan['lon'] as double, closeTo(30, 1e-6));
    });

    // Zoomed out in a pane wider than the world, a repeating map shows the
    // world again either side, its markers with it; one that does not shows
    // it once, centered, the spare width empty.
    testWidgets('a map that repeats fills spare width with the world again, and one that does not shows it once', (tester) async {
      for (final repeat in [true, false]) {
        final events = await _show(
          tester,
          size: const Size(800, 200),
          map: {
            'projection': 'equirectangular',
            'pan': {'repeat': repeat},
            'markers': [
              {'id': 'm', 'lat': 0, 'lon': 0, 'radius': 6, 'event': 'open'},
            ],
          },
        );
        final box = tester.getRect(find.byType(SceneMapView));
        await tester.tapAt(box.center);
        await tester.pump();
        expect(events.last['layer'], 'm', reason: 'repeat: $repeat, in the middle');
        // At zoom 0 the 200-pixel pane's height takes π, so the world is 392 pixels across.
        await tester.tapAt(box.center + const Offset(392, 0));
        await tester.pump();
        expect(events.last['layer'], repeat ? 'm' : isNull, reason: 'repeat: $repeat, a world\'s breadth east');
      }
    });

    // Each copy of the world is cut at the world's edge, which zoomed in lies
    // far outside the pane; without a cut at the pane the map paints over
    // the controls beside it.
    testWidgets('zoomed in, the map paints inside its own box', (tester) async {
      await _show(
        tester,
        map: {
          'zoom': {'initial': 6},
          'markers': [
            {'id': 'a', 'lat': 0, 'lon': 0},
          ],
        },
      );
      final painter = find.descendant(of: find.byType(SceneMapView), matching: find.byWidgetPredicate((w) => w is CustomPaint && w.painter != null)).first;
      expect(tester.renderObject(painter), paints..clipRect(rect: Offset.zero & tester.getSize(painter)));
    });

    // A panel that keeps the operator's view renders on every pan; with the
    // stress panel's thousand lines, making every great circle again on each
    // render is most of the cost of one, though the lines have not moved.
    testWidgets('a render makes again only the great circles whose ends moved', (tester) async {
      Map<String, dynamic> map(double tokyoLat) => {
        'markers': [
          {'id': 'ny', 'lat': 40.7, 'lon': -74},
          {'id': 'tokyo', 'lat': tokyoLat, 'lon': 139.7},
          {'id': 'rio', 'lat': -22.9, 'lon': -43.2},
        ],
        'lines': [
          {'id': 'a', 'from': 'ny', 'to': 'tokyo'},
          {'id': 'b', 'from': 'ny', 'to': 'rio'},
          {
            'id': 'c',
            'from': 'rio',
            'to': {'lat': 51.5, 'lon': 0},
          },
        ],
      };
      await _show(tester, map: map(35.7));
      final first = mapGreatCirclesMade;
      await _show(
        tester,
        map: {
          ...map(35.7),
          'zoom': {'initial': 2},
        },
      );
      expect(mapGreatCirclesMade, first, reason: 'the same lines in a new scene');
      await _show(tester, map: map(36));
      expect(mapGreatCirclesMade, first + 1, reason: 'Tokyo moved: its line alone');
    });

    /// The place a click in the pane's middle reports, plus [offset].
    Future<(double, double)> placeAt(WidgetTester tester, Future<List<Map<String, dynamic>>> Function() show, [Offset offset = Offset.zero]) async {
      final events = await show();
      await tester.tapAt(tester.getRect(find.byType(SceneMapView)).center + offset);
      await tester.pump();
      final at = events.lastWhere((e) => e['phase'] == 'commit' && e['gesture'] == null)['at'] as Map;
      return (at['lat'] as double, at['lon'] as double);
    }

    // With no `origin`, the azimuthal map's middle is the scene's view. A
    // panel that keeps the operator's view hands back where the pan settled
    // as its `home`; re-centred on that, the map would also keep the pan,
    // and move the view as far again past it.
    testWidgets('a pan handed back as the azimuthal map\'s home leaves the view where it settled', (tester) async {
      final map = {
        'projection': 'azimuthal',
        'home': {'lat': 40, 'lon': -74},
        'zoom': {'initial': 2},
      };
      final events = await _show(tester, map: map);
      await tester.dragFrom(tester.getRect(find.byType(SceneMapView)).center, const Offset(-120, 40));
      await tester.pump();
      final settled = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      final (lat, lon) = await placeAt(
        tester,
        () => _show(
          tester,
          map: {
            ...map,
            'home': {'lat': settled['lat'], 'lon': settled['lon']},
          },
        ),
      );
      expect(lat, closeTo(settled['lat'] as double, 0.05));
      expect(lon, closeTo(settled['lon'] as double, 0.05));
    });

    // The operator's view is a point in the projection's own units; kept
    // across a change of projection, it stands for another place.
    testWidgets('a change of projection keeps the place in the view\'s middle', (tester) async {
      Map<String, dynamic> map(String projection) => {
        'projection': projection,
        'home': {'lat': 0, 'lon': 0},
        'zoom': {'initial': 2},
      };
      final events = await _show(tester, map: map('mercator'));
      await tester.dragFrom(tester.getRect(find.byType(SceneMapView)).center, const Offset(-150, 120));
      await tester.pump();
      final settled = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      for (final projection in ['equirectangular', 'azimuthal', 'robinson', 'mercator']) {
        final (lat, lon) = await placeAt(tester, () => _show(tester, map: map(projection)));
        expect(lat, closeTo(settled['lat'] as double, 0.1), reason: projection);
        expect(lon, closeTo(settled['lon'] as double, 0.1), reason: projection);
      }
    });

    // A Robinson pan turns the world; turned at the equator's rate, the land
    // under the finger at 60°N slides a fifth of the way back from it.
    testWidgets('a Robinson drag away from the equator keeps the place under the pointer', (tester) async {
      final map = {
        'projection': 'robinson',
        'home': {'lat': 60, 'lon': 0},
        'zoom': {'initial': 2},
      };
      final (_, before) = await placeAt(tester, () => _show(tester, map: map), const Offset(57, 0));
      final center = tester.getRect(find.byType(SceneMapView)).center;
      // The drag starts where the pointer is once it has moved far enough to be one.
      final mouse = await tester.startGesture(center + const Offset(60, 0), kind: PointerDeviceKind.mouse);
      await mouse.moveBy(const Offset(-3, 0));
      await tester.pump();
      for (var i = 0; i < 15; i++) {
        await mouse.moveBy(const Offset(-10, 0));
        await tester.pump();
      }
      await mouse.up();
      await tester.pump();
      final (_, after) = await placeAt(tester, () => _show(tester, map: map), const Offset(-93, 0));
      expect(after, closeTo(before, 0.5));
    });

    Future<void> dragLeft(WidgetTester tester, double pixels) async {
      // The drag starts where the pointer is once it has moved far enough to be one.
      final mouse = await tester.startGesture(tester.getRect(find.byType(SceneMapView)).center + const Offset(60, 0), kind: PointerDeviceKind.mouse);
      await mouse.moveBy(const Offset(-3, 0));
      await tester.pump();
      for (var i = 0; i < pixels ~/ 10; i++) {
        await mouse.moveBy(const Offset(-10, 0));
        await tester.pump();
      }
      await mouse.up();
      await tester.pump();
    }

    // A map that does not repeat has no copy to pan onto: held to its one
    // world, wider than the view, a pan would not move it at all.
    testWidgets('a map that does not repeat turns the world under a pan east or west', (tester) async {
      final map = {
        'projection': 'equirectangular',
        'pan': {'repeat': false},
      };
      Future<List<Map<String, dynamic>>> show() => _show(tester, size: const Size(800, 200), map: map);
      await show();
      await dragLeft(tester, 100);
      final (_, lon) = await placeAt(tester, show);
      // At zoom 0 the world is 392 pixels across.
      expect(lon, closeTo(100 / 392 * 360, 1));
    });

    // The view's middle is held in units that turning sets apart from
    // repeating: read against the other's meridian, it is somewhere else.
    testWidgets('a map that stops repeating keeps the place in the view\'s middle', (tester) async {
      Map<String, dynamic> map(bool repeat) => {
        'projection': 'equirectangular',
        'home': {'lat': 0, 'lon': -100},
        'zoom': {'initial': 2},
        'pan': {'repeat': repeat},
      };
      await _show(tester, map: map(true));
      await dragLeft(tester, 100);
      final (_, before) = await placeAt(tester, () => _show(tester, map: map(true)));
      expect(before, isNot(closeTo(-100, 5)), reason: 'panned away from home');
      final (_, after) = await placeAt(tester, () => _show(tester, map: map(false)));
      expect(after, closeTo(before, 0.1));
    });

    // Looking only at the copies of the world whose own breadth is in view,
    // a marker just across the antimeridian, its circle reaching into the
    // pane, is neither drawn nor clickable.
    testWidgets('a marker just past the antimeridian reaches into the pane from the next copy', (tester) async {
      // Zoom 3 puts 8.8 pixels in a degree and 22.7° either side of the middle: the pane's west edge sits half a degree east of the seam.
      final events = await _show(
        tester,
        map: {
          'home': {'lat': 0, 'lon': -180 + 22.7 + 0.5},
          'zoom': {'initial': 3},
          'markers': [
            {'id': 'm', 'lat': 0, 'lon': 179.9, 'radius': 8, 'event': 'open'},
          ],
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      await tester.tapAt(Offset(box.left + 1, box.center.dy));
      await tester.pump();
      expect(events.last['layer'], 'm');
    });

    // A circle is the places a distance away on the Earth, the one a
    // contact's distance is measured on; and it takes a click on its edge
    // alone, or a range ring round the station would take every click on
    // the map inside it.
    testWidgets('a circle is drawn the distance away, and a click on its edge is its own', (tester) async {
      // 1,000 km along the equator is 8.993°; zoom 6 puts 70 pixels in a degree, so a sphere a few percent off misses by dozens.
      final events = await _show(
        tester,
        map: {
          'home': {'lat': 0, 'lon': 8.993},
          'zoom': {'initial': 6},
          'markers': [
            {'id': 'here', 'lat': 0, 'lon': 0},
          ],
          'circles': [
            {'id': 'ring', 'at': 'here', 'km': 1000, 'event': 'range'},
          ],
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      await tester.tapAt(box.center);
      await tester.pump();
      expect(events.last['layer'], 'ring');
      await tester.tapAt(box.center - const Offset(40, 0));
      await tester.pump();
      expect(events.last['layer'], isNull, reason: 'inside it, the click is the map\'s');
      expect(events.last['phase'], 'commit');
    });

    // Web Mercator draws nothing past 85.05°; dropped there, a station at
    // the South Pole has its line drawn to the edge and no marker to click.
    testWidgets('on Web Mercator, a marker past the cut sits on the edge, where its line ends, and takes a click', (tester) async {
      final events = await _show(
        tester,
        map: {
          'home': {'lat': -84.9, 'lon': 0},
          'zoom': {'initial': 6},
          'markers': [
            {'id': 'pole', 'lat': -89.99, 'lon': 0, 'event': 'open'},
          ],
        },
      );
      const mercator = MercatorProjection(0);
      final box = tester.getRect(find.byType(SceneMapView));
      final camera = MapCamera(box.size, mercator, zoom: 6, center: mercator.toMap(-84.9, 0)!, wraps: true);
      await tester.tapAt(box.topLeft + camera.toScreen(mercator.toMap(-MercatorProjection.cutLatitude, 0)!) - const Offset(0, 2));
      await tester.pump();
      expect(events.last['layer'], 'pole');
    });

    // The wheel's settle comes 300 ms after the last turn; left to fire
    // after the reset, it holds the view the wheel left and sends it, and a
    // panel that keeps the view stores it again.
    testWidgets('the reset button straight after a wheel zoom stays reset', (tester) async {
      final events = await _show(tester);
      final box = tester.getRect(find.byType(SceneMapView));
      tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(0, -200)));
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(find.byType(IconButton));
      await tester.pump(const Duration(milliseconds: 400));
      expect(events.last['gesture'], 'reset');
      expect(find.byType(IconButton), findsNothing);
    });

    // A pan settles without sending a zoom; the last zoom sent, kept, would
    // be taken for an echo when the scene later goes back to it on its own.
    testWidgets('a zoom the scene sets is not taken for an echo of one sent before it moved the zoom itself', (tester) async {
      await _show(tester);
      final box = tester.getRect(find.byType(SceneMapView));
      void wheel() => tester.binding.handlePointerEvent(PointerScrollEvent(position: box.center, scrollDelta: const Offset(0, -200)));
      wheel();
      await tester.pump(const Duration(milliseconds: 400)); // sent: zoom 1
      await _show(
        tester,
        map: {
          'zoom': {'initial': 4},
        },
      );
      await tester.dragFrom(box.center, const Offset(-60, 0));
      await tester.pump();
      final events = await _show(
        tester,
        map: {
          'zoom': {'initial': 1},
        },
      );
      wheel();
      await tester.pump(const Duration(milliseconds: 400));
      expect(events.lastWhere((e) => e['gesture'] == 'zoom')['value'] as double, closeTo(2, 1e-9), reason: 'from the scene\'s 1, not the 4 before it');
    });

    // A marker sized 0 at this zoom is not drawn; still taking clicks, it
    // would answer for empty map, its event sent in place of the map's.
    testWidgets('a marker not drawn at this zoom takes no click', (tester) async {
      final events = await _show(
        tester,
        map: {
          'markers': [
            {
              'id': 'small',
              'lat': 0,
              'lon': 0,
              'event': 'open',
              'radius': [
                [0, 0],
                [4, 5],
              ],
            },
          ],
        },
      );
      await tester.tapAt(tester.getRect(find.byType(SceneMapView)).center);
      await tester.pump();
      expect(events.single['layer'], isNull);
      expect(events.single['phase'], 'commit');
    });

    // The disc fills its box only in part; held to the box, a pan into a
    // corner leaves the view's middle off the Earth, and the place it sends
    // has no latitude for a panel to keep.
    testWidgets('an azimuthal pan into a corner of its box stays on the disc and says where', (tester) async {
      final events = await _show(
        tester,
        map: {
          'projection': 'azimuthal',
          'zoom': {'initial': 3},
        },
      );
      // Zoom 3 puts 1,584 pixels in the disc's radius: 15 steps of 100 take the view into the box's corner.
      final finger = await tester.startGesture(tester.getRect(find.byType(SceneMapView)).center);
      for (var i = 0; i < 15; i++) {
        await finger.moveBy(const Offset(-100, -100));
        await tester.pump();
      }
      await finger.up();
      await tester.pump();
      final at = events.lastWhere((e) => e['gesture'] == 'pan')['at'] as Map;
      expect(at['lat'], isA<double>());
      expect(at['lon'], isA<double>());
    });

    testWidgets('with no home of its own, the map centers on the operation\'s location', (tester) async {
      // Zoomed in: at zoom 0 the whole world fills the pane, and a view as wide as its bounds sits at their middle.
      final events = await _show(
        tester,
        map: {
          'home': null,
          'zoom': {'initial': 3},
        },
      );
      final box = tester.getRect(find.byType(SceneMapView));
      await tester.tapAt(box.center);
      await tester.pump();
      final at = events.single['at'] as Map;
      expect(at['lat'] as double, closeTo(40, 0.5));
      expect(at['lon'] as double, closeTo(-100, 0.5));
    });
  });
}
