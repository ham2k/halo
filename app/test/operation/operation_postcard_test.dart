// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Operation Postcard promises three things: the picture is the Map tab's
// own framing, not a fresh fit; the image is the preview at twice its logical
// size whatever size the preview happens to be drawn at; and a snapshot waits
// for a map that has actually finished drawing.
//
// The GL half runs the real map_gl_script.dart in QuickJS against a fake
// MapLibre that records what the script asks of it — which pins the script's
// decisions, not the library's rendering.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/map_preferences.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/image_export.dart' show debugImageExportAndroidSdk;
import 'package:ham2k_logger/views/map/map_marker_data.dart';
import 'package:ham2k_logger/views/map/map_zoom_controller.dart';
import 'package:ham2k_logger/views/operation/map_panel.dart' show retonedMapData;
import 'package:ham2k_logger/views/operation/operation_postcard.dart';
import 'package:ham2k_logger/views/operation/postcard_summary.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/error_reporting_fakes.dart';
import '../support/gl_page.dart';

const _markers = "[{id: 'q1', latitude: 40, longitude: -74, kind: 'qso', color: '#ff0000', strokeColor: '#000000'}]";

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('a framed GL map', () {
    late GlPage page;
    tearDown(() => page.dispose());

    test('keeps the camera it was given when its contacts arrive', () {
      page = GlPage(framed: true);
      page.run('handle.setMarkers($_markers)');
      // The pane's map fits its contacts; a framed one refitting would throw
      // away the operator's framing, which is the whole point of reading it.
      expect(page.takeCalls(), isNot(contains('fitBounds')));
      expect(jsonDecode(page.run('JSON.stringify(handle.camera())')), containsPair('zoom', 9.25));
      expect(page.run('String(fakeMap.options.interactive)'), 'false', reason: 'a picture takes no gestures');
      expect(page.run('String(fakeMap.options.attributionControl)'), 'false', reason: 'the credit is drawn into the picture by the host instead');
    });

    test('is laid out at the frame size and scaled to the container, not resized to it', () {
      page = GlPage(framed: true);
      // Laid out at the container's size, a 270-wide preview would show a
      // different extent and label density from the 540-wide picture.
      expect(page.run("fakeMap.options.container.style.width + ' ' + fakeMap.options.container.style.height"), '540px 960px');
      expect(page.run('fakeMap.options.container.style.transform'), 'scale(0.5)');
    });

    test("the Map tab's own map still fits its contacts", () {
      page = GlPage(framed: false);
      page.run('handle.setMarkers($_markers)');
      expect(page.takeCalls(), contains('fitBounds'));
    });

    test("the Map tab's own map says whose popup is open over it", () {
      page = GlPage(framed: false);
      page.run('handle.setMarkers($_markers)');
      Object? camera() => jsonDecode(page.run('JSON.stringify(handle.camera())'));
      expect(mapCameraViewFromJson(camera())?.popup, isNull);
      // A click on the dot, as the map reports one.
      page.run("window.hits = [{ properties: { id: 'q1' } }]; fakeMap.fire('click')");
      expect(mapCameraViewFromJson(camera())?.popup, 'q1', reason: 'a page element over the canvas, which a picture has to draw for itself');
      page.run("window.hits = []; fakeMap.fire('click')");
      expect(mapCameraViewFromJson(camera())?.popup, isNull, reason: 'closed by a click elsewhere');
    });

    test("the Map tab's own map says how big a window it looks through", () {
      page = GlPage(framed: false);
      // Without the size, a zoom says nothing about how much ground the
      // operator framed.
      expect(mapCameraViewFromJson(jsonDecode(page.run('JSON.stringify(handle.camera())')))?.viewport, const Size(270, 480));
    });
  });

  group('a snapshot', () {
    late GlPage page;
    tearDown(() => page.dispose());

    // Pumped: a snapshot starts when the one before it — if any — is done.
    void start() {
      page.run('var result = null, failure = null; handle.snapshot(2).then(function (d) { result = d; }, function (e) { failure = String(e); });');
      page.pumpPromises();
    }

    test('is read at the asked ratio from a frame drawn after the map went idle, then the ratio is given back', () {
      page = GlPage(framed: true);
      page.run('handle.setMarkers($_markers)');
      page.takeCalls();
      start();
      expect(page.takeCalls(), ['setPixelRatio 2']);
      // A frame before 'idle' is one with tiles still missing.
      page.run("fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('String(result)'), 'null');
      page.run("fakeMap.fire('idle')");
      page.run("fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('result'), startsWith('data:image/png;ratio=2;'), reason: 'read before the ratio went back');
      expect(page.takeCalls(), ['setPixelRatio null'], reason: 'the preview is left at the device ratio');
    });

    test('waits out a source still parsing data applied in the same idle', () {
      page = GlPage(framed: true);
      start();
      page.run("sourcesLoaded = false; fakeMap.fire('idle'); fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('String(result)'), 'null', reason: 'that frame would be drawn without the contacts');
      page.run("sourcesLoaded = true; fakeMap.fire('idle'); fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('result'), startsWith('data:image/png;'));
    });

    test("one at a time: a second waits for the first, whose ratio reset would clear the canvas under it", () {
      page = GlPage(framed: true);
      page.run('var first = null, second = null; handle.snapshot(2).then(function (d) { first = d; }); handle.snapshot(3).then(function (d) { second = d; });');
      page.pumpPromises();
      expect(page.takeCalls(), ['setPixelRatio 2'], reason: 'the second has not started');
      page.run("fakeMap.fire('idle'); fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('first'), startsWith('data:image/png;ratio=2;'));
      expect(page.takeCalls(), ['setPixelRatio null', 'setPixelRatio 3']);
      page.run("fakeMap.fire('idle'); fakeMap.fire('render')");
      page.pumpPromises();
      expect(page.run('second'), startsWith('data:image/png;ratio=3;'));
    });

    test('of a map taken down under it fails at once, not when its timeout comes round', () {
      page = GlPage(framed: true);
      start();
      page.run('handle.remove()');
      page.pumpPromises();
      expect(isMapSnapshotOutcome(page.run('failure')), isTrue, reason: 'an outcome the pane tells, not a fault it reports');
    });

    test('of a map that never settles fails, and gives the ratio back', () {
      page = GlPage(framed: true);
      start();
      page.takeCalls();
      page.run('advance(30000)');
      page.pumpPromises();
      expect(page.run('failure'), contains('did not settle'));
      expect(page.takeCalls(), ['setPixelRatio null']);
    });
  });

  group('the overlay text', () {
    Qso contact(String uuid, int startAtMillis, {String band = '20m'}) =>
        Qso(uuid: uuid, operationUuid: 'op', data: {'uuid': uuid, 'startAtMillis': startAtMillis, 'band': band});

    testWidgets('counts contacts only, and spans the first to the last whatever the list order', (tester) async {
      late PostcardText text;
      final t0 = DateTime.utc(2026, 8, 22, 22, 14).millisecondsSinceEpoch;
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                text = PostcardText.of(context, const Operation(uuid: 'op', data: {'stationCall': 'AE4XO'}), [
                  contact('b', t0 + 56 * 60000 + 51000),
                  // An event marker is a row in the log, not a contact.
                  contact('e', t0 + 3 * 3600000, band: 'event'),
                  contact('a', t0),
                ]);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(text.stats, '2 QSOs in 56m 51s');
      expect(text.date, '22:14z Aug 22, 2026');
      expect(text.title, startsWith('AE4XO '));
    });

    Future<PostcardText> textFor(WidgetTester tester, List<Qso> qsos) async {
      late PostcardText text;
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) {
                text = PostcardText.of(context, const Operation(uuid: 'op', data: {'stationCall': 'AE4XO'}), qsos);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      return text;
    }

    testWidgets('a legend lists every band, lowest first, in their markers\' colours', (tester) async {
      final text = await textFor(tester, [
        // Logged highest band first: the legend's order is the bands', not the log's.
        for (var i = 0; i < 7; i++) contact('six$i', i, band: '6m'),
        for (var i = 0; i < 2; i++) contact('twenty$i', i),
        contact('forty', 0, band: '40m'),
        // Not a contact, so neither a count nor a band of its own.
        contact('e', 0, band: 'event'),
      ]);
      expect([for (final b in text.bands) (b.band, b.count)], [('40m', '1 Q'), ('20m', '2 Qs'), ('6m', '7 Qs')]);
      final colors = HaLoColors.light;
      expect([for (final b in text.bands) b.color], [colors.bands['40m'], colors.bands['20m'], colors.bands['6m']]);
    });

    testWidgets('a single band still gets its legend; contacts naming none get no row', (tester) async {
      final text = await textFor(tester, [
        contact('a', 0),
        Qso(uuid: 'n', operationUuid: 'op', data: const {'uuid': 'n', 'startAtMillis': 0}),
        contact('e', 0, band: 'event'),
      ]);
      expect([for (final b in text.bands) (b.band, b.count)], [('20m', '1 Q')]);
    });

    testWidgets('every band the app knows takes its place by frequency, in its own colour; any other band is grey, like its markers', (tester) async {
      // Logged out of order: ordered by the band list rather than by when
      // each was first worked.
      final text = await textFor(tester, [
        contact('a', 0, band: '3cm'),
        contact('b', 0, band: 'weird'),
        contact('c', 0, band: '13cm'),
        contact('d', 0, band: '11m'),
        contact('e', 0, band: '40m'),
        contact('f', 0),
      ]);
      expect([for (final b in text.bands) b.band], ['40m', '20m', '11m', '13cm', '3cm', 'weird']);
      final colors = HaLoColors.light;
      expect(
        [for (final b in text.bands) b.color],
        [
          for (final band in ['40m', '20m', '11m', '13cm', '3cm', 'other']) colors.bands[band],
        ],
      );
    });
  });

  group('the pane', () {
    final operation = const Operation(uuid: 'op', data: {'stationCall': 'N0CALL'});
    const text = PostcardText(title: 'N0CALL at US-1234', subtitle: 'A Park', stats: '12 QSOs in 56m', date: '22:14z Aug 22, 2026');

    Future<SettingsService> freshSettings() async {
      SharedPreferences.setMockInitialValues({});
      return SettingsService(await SharedPreferences.getInstance());
    }

    final lastContactAt = DateTime.utc(2026, 9, 21, 2, 55);

    /// What the pane asked the Map tab to build, latest last.
    final built = <({MapFrame frame, MapStyle style, DateTime? graylineAt})>[];

    Future<void> pumpPanel(
      WidgetTester tester,
      SettingsService settings, {
      required bool mapIsFlutter,
      double width = 420,
      double height = 760,
      MapCameraView view = (camera: const MapCameraPosition(latitude: 40, longitude: -74, zoom: 5), viewport: const Size(800, 600), popup: null),
      bool globe = false,
      List<PostcardMarker> markers = const [],
      MapMarkerData? callout,
      void Function(MapZoomController controller)? attach,
      List<PostcardSummarySection> sections = const [],
      PostcardText text = text,
      Operation? of,
    }) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: Center(
                child: SizedBox(
                  width: width,
                  height: height,
                  child: OperationPostcardPanel(
                    // A fresh State per pump: what it starts in must come from
                    // the settings, not from a State that survived.
                    key: UniqueKey(),
                    operation: of ?? operation,
                    text: text,
                    sections: sections,
                    view: view,
                    markers: markers,
                    callout: callout,
                    globe: globe,
                    mapIsFlutter: mapIsFlutter,
                    mapBuilder: (frame, controller, style, graylineAt) {
                      built.add((frame: frame, style: style, graylineAt: graylineAt));
                      // What a live backend hooks up as it comes up: an OSM
                      // map that says at once it has all its tiles, unless
                      // the test hooks up something else.
                      (attach ?? (c) => c.onSettled ??= () async {})(controller);
                      // A night shaded is a different picture.
                      return ColoredBox(color: graylineAt == null ? Colors.teal : Colors.indigo);
                    },
                    settings: settings,
                    graylineAt: lastContactAt,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    setUp(built.clear);
    // A test runs as Android, and as one new enough for the gallery unless
    // it says otherwise.
    setUp(() => debugImageExportAndroidSdk = 34);
    tearDown(() => debugImageExportAndroidSdk = null);

    /// Both clocks turned [rounds] times, 10ms each.
    Future<void> turn(WidgetTester tester, int rounds) async {
      for (var i = 0; i < rounds; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 10));
      }
    }

    /// Both clocks turned, a bounded while, until [done]: a render starts in
    /// the test's fake zone — the map's picture as the pane opens — and waits
    /// there on timers, while the engine's image work completes only in real
    /// time.
    Future<void> until(WidgetTester tester, bool Function() done, String what) async {
      for (var i = 0; i < 300 && !done(); i++) {
        await turn(tester, 1);
      }
      if (!done()) fail('never: $what');
    }

    bool idle() => find.byType(CircularProgressIndicator).evaluate().isEmpty;

    /// [label] pressed, and let run to its outcome, shown.
    Future<void> press(WidgetTester tester, String label) async {
      await tester.tap(find.bySemanticsLabel(label));
      await tester.pump();
      await until(tester, idle, '$label finished');
      await tester.pumpAndSettle();
    }

    Future<void> copyOnce(WidgetTester tester) => press(tester, 'Copy');

    /// Save's menu opened — Save on a phone is a menu — and [item] picked
    /// from it and let run.
    Future<void> saveTo(WidgetTester tester, String item) async {
      await tester.tap(find.bySemanticsLabel('Save'));
      await tester.pumpAndSettle();
      // A menu item runs once its menu has closed, a frame after the tap:
      // waiting for idle before then waits on nothing.
      await tester.tap(find.bySemanticsLabel(item));
      await tester.pump();
      await tester.pump();
      expect(idle(), isFalse, reason: '$item started');
      await until(tester, idle, '$item finished');
      await tester.pumpAndSettle();
    }

    /// Answers the Photos channel (AppDelegate.swift, PhotosChannel.kt):
    /// [put] for each image.
    void mockPhotos(WidgetTester tester, Future<Object?> Function(MethodCall call) put) {
      const channel = MethodChannel('ham2k/photos');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, put);
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    }

    /// The options dialog's Save, over the pane's own.
    final optionsSave = find.text('Save').last;

    /// The map's page comes first; the summary's pages each have an overlay
    /// of their own.
    PostcardOverlay mapOverlay(WidgetTester tester) => tester.widget<PostcardOverlay>(find.byType(PostcardOverlay).first);

    void mockClipboard(WidgetTester tester, Future<Object?> Function(MethodCall call) handler) {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/image_clipboard'), handler);
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/image_clipboard'), null));
    }

    testWidgets("an OSM picture waits for the map's tiles, rather than keeping one with holes in it", (tester) async {
      final copies = <Object?>[];
      mockClipboard(tester, (call) async => copies.add(call.arguments));
      // Made when the pane asks, in the real zone its render runs in: one
      // made in the test's fake zone would deliver only at the next pump.
      final tiles = Completer<void>();
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, attach: (c) => c.onSettled ??= () => tiles.future);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await turn(tester, 30);
      expect(copies, isEmpty, reason: 'the tiles are still on their way');
      tiles.complete();
      await until(tester, () => copies.isNotEmpty, 'copied once the tiles arrived');
    });

    testWidgets('Copy pressed as the pane opens waits for its map to come up', (tester) async {
      final copies = <Object?>[];
      mockClipboard(tester, (call) async => copies.add(call.arguments));
      late MapZoomController map;
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, attach: (c) => map = c);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await tester.pump(const Duration(milliseconds: 200));
      expect(copies, isEmpty, reason: 'no map yet to take a picture of');
      // The backend hooks itself up only now, as a map still loading does.
      map.onSettled = () async {};
      await until(tester, () => copies.isNotEmpty, 'copied once the map came up');
    });

    testWidgets("says what went wrong in the ordinary way without reporting it — and reports what didn't", (tester) async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        await pumpPanel(
          tester,
          await freshSettings(),
          mapIsFlutter: false,
          attach: (c) => c.onSnapshot = (_) async => throw const MapSnapshotException('offline'),
        );
        await copyOnce(tester);
        expect(find.text("The map didn't finish loading. Check the connection and try again."), findsOneWidget);

        mockClipboard(tester, (call) async => throw PlatformException(code: 'copy_failed', message: 'held by another app'));
        await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);
        await copyOnce(tester);
        expect(find.text("The clipboard didn't take the image. Try again."), findsOneWidget);
        expect(backend.exceptions, isEmpty, reason: 'answers, not faults: a crash report per retry would bury the real ones');

        // Android's own refusal is an answer; a malformed request is ours.
        final saves = <String>[];
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), (call) async {
          saves.add(call.method);
          throw PlatformException(code: saves.length == 1 ? 'save_failed' : 'bad_args', message: 'no room');
        });
        addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), null));
        Future<void> save() => saveTo(tester, 'Save to Files…');

        await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);
        await save();
        expect(find.text('Could not save the postcard: no room'), findsOneWidget);
        expect(backend.exceptions, isEmpty);
        await save();
        expect(backend.exceptions, hasLength(1), reason: 'bad_args is this side asking wrongly');
        backend.exceptions.clear();

        // The control: a failure nobody planned for still goes up.
        await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, attach: (c) => c.onSnapshot = (_) async => throw StateError('broken'));
        await copyOnce(tester);
        expect(find.textContaining('Could not make the postcard'), findsOneWidget);
        expect(backend.exceptions, isNotEmpty);
      });
    });

    testWidgets('work the operator walked away from is not reported when it fails', (tester) async {
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        // Made when the pane asks, in the real zone its render runs in.
        final snapshot = Completer<Uint8List>();
        var asked = false;
        await pumpPanel(
          tester,
          await freshSettings(),
          mapIsFlutter: false,
          attach: (c) => c.onSnapshot = (_) {
            asked = true;
            return snapshot.future;
          },
        );
        await tester.tap(find.bySemanticsLabel('Copy'));
        await until(tester, () => asked, 'the snapshot was asked for');
        // Done: the pane closes, and its map with it.
        await tester.pumpWidget(const SizedBox());
        snapshot.completeError(StateError('The WKWebView was invalidated'));
        await turn(tester, 10);
        expect(backend.exceptions, isEmpty);
      });
    });

    testWidgets('a pane closed while waiting for its map to come up leaves nothing waiting behind it', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(const SizedBox());
      // The test's own end fails on a timer still pending.
    });

    testWidgets('an OSM postcard is light whatever style was saved, having no picker to change it with', (tester) async {
      final settings = await freshSettings();
      await settings.setPostcardMapStyle(MapStyle.darkMatter);
      await pumpPanel(tester, settings, mapIsFlutter: true);
      expect(built.last.style, MapStyle.liberty);
      expect(mapOverlay(tester).isDark, isFalse);
    });

    Future<List<Map<Object?, Object?>>> copyEach(WidgetTester tester, List<PostcardShape?> shapes) async {
      final copies = <Map<Object?, Object?>>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/image_clipboard'), (call) async {
        copies.add(call.arguments as Map<Object?, Object?>);
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/image_clipboard'), null));

      // Drawn far smaller than the image: the size must come from the shape,
      // not from the preview.
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);
      for (final shape in shapes) {
        if (shape != null) {
          await tester.tap(
            find.text(switch (shape) {
              PostcardShape.portrait => 'Portrait',
              PostcardShape.landscape => 'Landscape',
              PostcardShape.square => 'Square',
            }),
          );
          await tester.pumpAndSettle();
        }
        final before = copies.length;
        await tester.tap(find.bySemanticsLabel('Copy'));
        await until(tester, () => copies.length > before, 'the copy reached the clipboard');
        await tester.pumpAndSettle();
      }
      return copies;
    }

    (int, int) pngSize(Object? bytes) {
      final data = ByteData.sublistView(bytes! as Uint8List);
      return (data.getUint32(16), data.getUint32(20));
    }

    testWidgets('makes the chosen shape at twice its logical size, whatever the preview is drawn at', (tester) async {
      final copies = await copyEach(tester, [null, PostcardShape.landscape, PostcardShape.square]);
      // One render per shape: a cache keyed on anything less would hand the
      // portrait picture to a landscape copy.
      expect([for (final copy in copies) pngSize(copy['png'])], [(1080, 1920), (1920, 1080), (1440, 1440)]);
    });

    testWidgets('hands the clipboards that take bitmaps the raw pixels too', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      try {
        final copies = await copyEach(tester, [null]);
        expect(copies.single['width'], 1080);
        expect(copies.single['height'], 1920);
        expect((copies.single['rgba']! as Uint8List).length, 1080 * 1920 * 4);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets("starts in Liberty whatever the Map tab's style, then in the shape and style last picked here", (tester) async {
      final settings = await freshSettings();
      await settings.setMapStyle(MapStyle.voyager);
      await pumpPanel(tester, settings, mapIsFlutter: false);
      expect(built.last.style, MapStyle.liberty, reason: "a postcard's look is its own, not the tab's");
      expect(built.last.frame.width, 540, reason: 'portrait until the operator picks otherwise');

      await tester.tap(find.text('Landscape'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Liberty'));
      await tester.pumpAndSettle();
      // Automatic follows the app's dark mode, which a postcard does not.
      expect(find.text('Automatic'), findsNothing);
      await tester.tap(find.text('Dark Matter').last);
      await tester.pumpAndSettle();
      expect(built.last.style, MapStyle.darkMatter);

      built.clear();
      await pumpPanel(tester, settings, mapIsFlutter: false);
      expect(built.first.style, MapStyle.darkMatter);
      expect(built.first.frame.width, 960);
      // A postcard in Dark Matter is no reason for the operator to log over one.
      expect(settings.mapStyle, MapStyle.voyager);
    });

    testWidgets("frames a marker below the header as it measures it", (tester) async {
      final settings = await freshSettings();
      await settings.setPostcardShape('landscape');
      const camera = MapCameraPosition(latitude: 40, longitude: -74, zoom: 5);
      // 290 of the tab's 300 pixels above its center: in a landscape fitted to
      // the tab's height, under the header.
      final marker = (latitude: camera.atMercatorY(MapCameraPosition.mercatorY(40) - 290 / (512 * math.pow(2, 5))).latitude, longitude: -74.0);
      await pumpPanel(tester, settings, mapIsFlutter: false, view: (camera: camera, viewport: const Size(800, 600), popup: null), markers: [marker]);
      final framed = built.last.frame.camera;
      final y = (MapCameraPosition.mercatorY(marker.latitude) - MapCameraPosition.mercatorY(framed.latitude)) * 512 * math.pow(2, framed.zoom) + 540 / 2;
      final band = tester.getSize(find.descendant(of: find.byType(PostcardOverlay), matching: find.byType(ColoredBox)).first).height;
      expect(band, greaterThan(40), reason: 'the band in the overlay, measured in its own pixels');
      expect(y, greaterThanOrEqualTo(band));
    });

    testWidgets("draws the tab's open popup with its tip on the marker — when the tab showed the marker", (tester) async {
      const camera = MapCameraPosition(latitude: 40, longitude: -74, zoom: 5);
      MapMarkerData dot(double latitude) => MapMarkerData(
        id: 'q1',
        latitude: latitude,
        longitude: -74,
        label: 'EA4IDR',
        kind: MapMarkerKind.qso,
        color: Colors.green,
        strokeColor: Colors.black,
        popupTitle: 'EA4IDR • 5,765 km',
      );
      final shown = dot(40);
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: false,
        view: (camera: camera, viewport: const Size(800, 600), popup: 'q1'),
        markers: [(latitude: 40, longitude: -74)],
        callout: shown,
      );
      final overlay = mapOverlay(tester);
      expect(overlay.callout, shown);
      expect(overlay.calloutAt, postcardPoint(built.last.frame.camera, (latitude: 40, longitude: -74), PostcardShape.portrait.logicalSize, tileSize: 512));
      expect(find.text('EA4IDR • 5,765 km'), findsOneWidget);

      // Its marker off the tab: the popup followed it off, and the operator
      // never saw it.
      final gone = dot(camera.atMercatorY(MapCameraPosition.mercatorY(40) - 2000 / (512 * math.pow(2, 5))).latitude);
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: false,
        view: (camera: camera, viewport: const Size(800, 600), popup: 'q1'),
        markers: [(latitude: gone.latitude, longitude: -74)],
        callout: gone,
      );
      expect(find.text('EA4IDR • 5,765 km'), findsNothing);
    });

    testWidgets('keeps a flat map off the pole, and leaves a globe where it is', (tester) async {
      const north = (camera: MapCameraPosition(latitude: 80, longitude: 0, zoom: 3), viewport: Size(540, 820), popup: null);
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, view: north);
      expect(built.last.frame.camera.latitude, lessThan(80), reason: 'slid south, off the edge of the flat world');
      built.clear();
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, view: north, globe: true);
      // Around a globe is space, drawn on purpose; slid, the operator's
      // framing would move for nothing.
      expect(built.last.frame.camera.latitude, 80);
    });

    testWidgets('puts the style picker beside the shapes where both fit, and under them where not', (tester) async {
      Offset shapesAt() => tester.getCenter(find.byType(SegmentedButton<PostcardShape>));
      Offset styleAt() => tester.getCenter(find.byType(DropdownButtonFormField<MapStyle>));

      // The dialog on a large screen: 650 wide.
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, width: 650);
      expect(styleAt().dx, greaterThan(shapesAt().dx));
      expect((styleAt().dy - shapesAt().dy).abs(), lessThan(Space.xl), reason: 'one row');

      // A phone.
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, width: 375);
      expect(styleAt().dy, greaterThan(shapesAt().dy + Space.xl), reason: 'stacked');
    });

    /// Enough of a summary for two pages after the map's.
    final summary = [
      for (final (key, title) in [('stats', 'Operation Stats'), ('core.bands', 'Bands')])
        PostcardSummarySection(PostcardHeading(title), [for (var i = 0; i < 18; i++) PostcardParagraph.plain('line $i')], key: key),
    ];

    Future<Uint8List> copyPage(WidgetTester tester) async {
      Uint8List? png;
      mockClipboard(tester, (call) async => png = (call.arguments as Map<Object?, Object?>)['png'] as Uint8List);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await until(tester, () => png != null, 'the copy reached the clipboard');
      await tester.pumpAndSettle();
      return png!;
    }

    testWidgets('pages the summary after the map, and copies the page on show — the map veiled under it', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);
      expect(find.bySemanticsLabel('Page 1 of 3'), findsOneWidget);
      final map = await copyPage(tester);

      await tester.tap(find.byIcon(MdiIcons.chevronRight));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Page 2 of 3'), findsOneWidget);
      final page = await copyPage(tester);
      expect(pngSize(page), (1080, 1920), reason: 'the size of the map postcard it follows');
      expect(page, isNot(map));

      // A corner clear of the text: the map (teal here) through the veil,
      // which is the band's light tone at 78%.
      final pixels = await tester.runAsync(() async {
        final image = await decodeImageFromList(page);
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        final at = 4 * (1900 * 1080 + 20);
        image.dispose();
        return [for (var i = 0; i < 3; i++) data!.getUint8(at + i)];
      });
      const teal = Color(0xFF009688), band = Color(0xFFF2F8FA);
      int veiled(double map, double band) => (0.78 * band + 0.22 * map) * 255 ~/ 1;
      for (final (i, (m, b)) in [(teal.r, band.r), (teal.g, band.g), (teal.b, band.b)].indexed) {
        expect(pixels![i], closeTo(veiled(m, b), 3), reason: 'channel $i');
      }
    });

    testWidgets('shows some of the next page beside the one on show, set back or not, in every shape', (tester) async {
      // A phone: the width is what limits every shape's page.
      tester.view.physicalSize = const Size(1200, 2700);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary, width: 400, height: 900);
      final pane = tester.getRect(find.byType(OperationPostcardPanel));
      for (final shape in ['Portrait', 'Landscape', 'Square']) {
        await tester.tap(find.text(shape));
        await tester.pumpAndSettle();
        // Its rect as drawn, shrinking and all.
        final next = tester.getRect(find.byType(PostcardSummaryPage).first);
        expect(pane.right - next.left, greaterThanOrEqualTo(Space.xxl - 0.5), reason: shape);
      }
    });

    testWidgets('sets the map back beside the page on show, as it does the summary pages', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);
      await tester.tap(find.byIcon(MdiIcons.chevronRight));
      await tester.pumpAndSettle();
      final map = tester.getRect(find.byType(PostcardOverlay).first);
      final onShow = tester.getRect(find.byType(PostcardSummaryPage).first);
      expect(map.height / onShow.height, closeTo(0.92, 0.01), reason: 'the same step back as the page on the other side');
    });

    testWidgets('brings a page beside the one on show forward when tapped, the map among them', (tester) async {
      double onShow() => tester.widget<PageView>(find.byType(PageView)).controller!.page!;
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);
      await tester.tapAt(tester.getRect(find.byType(PostcardSummaryPage).first).centerLeft + const Offset(4, 0));
      await tester.pumpAndSettle();
      expect(onShow(), 1);
      // The map's page, peeking at the left.
      await tester.tapAt(tester.getRect(find.byType(PostcardOverlay).first).centerRight - const Offset(4, 0));
      await tester.pumpAndSettle();
      expect(onShow(), 0);
    });

    testWidgets('shows a hand over every page, the map among them, for they drag the carousel', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, sections: summary);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      for (final page in [find.byType(PostcardOverlay).first, find.byType(PostcardSummaryPage).first]) {
        await mouse.moveTo(tester.getRect(page).center);
        await tester.pump();
        expect(RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1), SystemMouseCursors.grab);
      }
    });

    testWidgets("keeps the clicks and drags over its map's page for the carousel, on the web alone", (tester) async {
      // A picture's map takes no input; on the web its element would keep a
      // tap or a swipe over it from the pages.
      PlatformViewShield.debugOnWeb = true;
      addTearDown(() => PlatformViewShield.debugOnWeb = false);
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, sections: summary);
      final shield = find.descendant(of: find.byType(PageView), matching: find.byType(PlatformViewShield));
      expect(shield, findsOneWidget);
      expect(find.descendant(of: shield, matching: find.byKey(const ValueKey('platform-view-blocker'))), findsOneWidget);
    });

    testWidgets('lines the footer actions up from its leading edge, Done at the trailing one, and gives up their labels from the right', (tester) async {
      // A phone's Save opens a menu; a desktop's Save… a dialog, and is wider.
      final save = defaultTargetPlatform == TargetPlatform.android ? 'Save' : 'Save…';
      final labels = ['Share', 'Copy', save];
      var lastBare = 0;
      for (var width = 700.0; width >= 300; width -= 20) {
        await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, width: width);
        final shown = [for (final label in labels) find.text(label).evaluate().isNotEmpty];
        final bare = shown.where((s) => !s).length;
        expect(shown, [for (var i = 0; i < labels.length; i++) i < labels.length - bare], reason: 'the rightmost first, at $width');
        expect(bare, greaterThanOrEqualTo(lastBare), reason: 'no label comes back as the pane narrows, at $width');
        lastBare = bare;
        final pane = tester.getRect(find.byType(OperationPostcardPanel));
        final done = tester.getRect(find.text('Done'));
        final share = tester.getRect(find.bySemanticsLabel('Share'));
        final saveAt = tester.getRect(find.bySemanticsLabel(save));
        expect(share.left, closeTo(pane.left + Space.xxl, 1), reason: 'at the leading edge, at $width');
        expect(saveAt.right, lessThanOrEqualTo(done.left), reason: 'clear of Done, at $width');
        expect(saveAt.center.dy, inInclusiveRange(done.top, done.bottom), reason: 'one row, at $width');
      }
      expect(lastBare, greaterThan(0), reason: 'the case being tested: some narrow width gives a label up');
    }, variant: TargetPlatformVariant({TargetPlatform.android, TargetPlatform.macOS}));

    testWidgets('sets the pages off with a glow of the other tone when they share the pane\'s', (tester) async {
      List<BoxShadow>? glow() => tester
          .widgetList<DecoratedBox>(find.ancestor(of: find.byType(PostcardOverlay).first, matching: find.byType(DecoratedBox)))
          .map((box) => box.decoration)
          .whereType<BoxDecoration>()
          .firstWhere((d) => d.border != null)
          .boxShadow;
      // The test app is light: a light map on it needs the dark shadow.
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false);
      expect(glow()?.single.color, const Color(0x59000000));
      final settings = await freshSettings();
      await settings.setPostcardMapStyle(MapStyle.darkMatter);
      await pumpPanel(tester, settings, mapIsFlutter: false);
      expect(glow(), isNull, reason: 'a dark postcard stands off a light pane on its own');
    });

    testWidgets('lays out the summary sections picked, in the order picked, and keeps what another operation\'s were given', (tester) async {
      final settings = await freshSettings();
      // Picked on another operation, with a POTA tally this one lacks.
      await settings.setPostcardSections(['pota.activation', 'core.bands', 'stats'], {'pota.activation'});
      await pumpPanel(tester, settings, mapIsFlutter: false, sections: summary);
      expect(
        tester.widget<PostcardSummaryPage>(find.byType(PostcardSummaryPage).first).layout.pages.first.first.block,
        isA<PostcardHeading>().having((h) => h.title, 'title', 'Bands'),
      );

      await tester.tap(find.bySemanticsLabel('Postcard Options'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.ancestor(of: find.text('Bands'), matching: find.byType(ListTile)),
          matching: find.byType(Checkbox),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(optionsSave);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel(RegExp(r'^Page \d of 2$')), findsOneWidget, reason: 'the map and the stats alone');
      final picks = settings.postcardSections;
      expect(picks.hidden, {'core.bands', 'pota.activation'});
      expect(picks.order, ['pota.activation', 'core.bands', 'stats'], reason: 'the absent tally keeps its place in what is stored');
    });

    testWidgets('marks the sections button while picks are remembered, until they are reset', (tester) async {
      Color? mark() => tester.widget<Icon>(find.byIcon(MdiIcons.formatListBulleted)).color;
      Future<void> inDialog(Future<void> Function() steps) async {
        await tester.tap(find.bySemanticsLabel('Postcard Options'));
        await tester.pumpAndSettle();
        await steps();
        await tester.pumpAndSettle();
      }

      final settings = await freshSettings();
      await pumpPanel(tester, settings, mapIsFlutter: false, sections: summary);
      expect(mark(), isNull);

      await inDialog(() => tester.tap(optionsSave));
      expect(mark(), isNull, reason: 'saved as it came: nothing to remember');
      expect(settings.postcardSections.order, isEmpty);

      await inDialog(() async {
        expect(tester.widget<TextButton>(find.widgetWithText(TextButton, 'Reset')).onPressed, isNull, reason: 'nothing to reset');
        await tester.tap(
          find.descendant(
            of: find.ancestor(of: find.text('Bands'), matching: find.byType(ListTile)),
            matching: find.byType(Checkbox),
          ),
        );
        await tester.pump();
        await tester.tap(optionsSave);
      });
      expect(mark(), const Color(0xFF00BFA5));

      await settings.setPostcardSections([...settings.postcardSections.order, 'pota.activation'], {...settings.postcardSections.hidden, 'pota.activation'});
      await inDialog(() => tester.tap(find.text('Reset')));
      expect(mark(), isNull);
      expect(settings.postcardSections, (order: const <String>[], hidden: const <String>{}), reason: "every pick forgotten, another operation's too");
      expect(find.bySemanticsLabel(RegExp(r'^Page \d of 3$')), findsOneWidget, reason: 'every section back');
    });

    final banded = PostcardText(
      title: text.title,
      subtitle: text.subtitle,
      stats: text.stats,
      date: text.date,
      bands: [
        for (final band in ['40m', '20m', '6m']) (band: band, color: HaLoColors.light.bands[band]!, count: '4 Qs'),
      ],
    );

    Future<void> toggleLegend(WidgetTester tester) async {
      await tester.tap(find.bySemanticsLabel('Postcard Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show band legend'));
      await tester.pump();
      await tester.tap(optionsSave);
      await tester.pumpAndSettle();
    }

    testWidgets('a Copy after the legend is turned off takes a new picture, not the one it took before', (tester) async {
      final copies = <Object?>[];
      mockClipboard(tester, (call) async => copies.add(call.arguments));
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, text: banded, attach: (c) => c.onSettled ??= () async {});
      await tester.tap(find.bySemanticsLabel('Copy'));
      await until(tester, () => copies.length == 1, 'copied with the legend');
      await toggleLegend(tester);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await until(tester, () => copies.length == 2, 'copied without it');
      expect(copies.last, isNot(equals(copies.first)), reason: 'a picture kept from before shares the legend it no longer has');
    });

    testWidgets('leaves the band legend off the map once it is turned off, and remembers that', (tester) async {
      Color? mark() => tester.widget<Icon>(find.byIcon(MdiIcons.formatListBulleted)).color;
      final settings = await freshSettings();
      // No summary sections: the legend alone is reason enough for the button.
      await pumpPanel(tester, settings, mapIsFlutter: false, text: banded);
      expect(find.text('40m'), findsOneWidget);

      await toggleLegend(tester);

      expect(find.text('40m'), findsNothing);
      expect(settings.postcardBandLegend, isFalse);
      expect(mark(), const Color(0xFF00BFA5), reason: 'a postcard that differs from how it comes');

      await pumpPanel(tester, settings, mapIsFlutter: false, text: banded);
      expect(find.text('40m'), findsNothing, reason: 'the next postcard starts as the last was left');

      await toggleLegend(tester);
      expect(find.text('40m'), findsOneWidget);
      expect(mark(), isNull);
      // Back on is how a postcard comes: nothing stored, so it keeps following that.
      expect(settings.settingValue(SettingsService.generalGroup, 'postcardBandLegend'), isNull);
    });

    testWidgets('shades the night once the grayline is turned on, and remembers that', (tester) async {
      Future<void> toggleGrayline() async {
        await tester.tap(find.bySemanticsLabel('Postcard Options'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Show grayline'));
        await tester.pump();
        await tester.tap(optionsSave);
        await tester.pumpAndSettle();
      }

      Color? mark() => tester.widget<Icon>(find.byIcon(MdiIcons.formatListBulleted)).color;
      final settings = await freshSettings();
      // No sections and no bands: the grayline alone keeps the button live.
      await pumpPanel(tester, settings, mapIsFlutter: true);
      expect(built.last.graylineAt, isNull, reason: "off until picked: a postcard's look is its own, not the tab's");

      await toggleGrayline();
      expect(built.last.graylineAt, lastContactAt, reason: "the operation's night, not the one outside when the postcard is made");
      expect(settings.postcardGrayline, isTrue);
      expect(mark(), const Color(0xFF00BFA5), reason: 'a postcard that differs from how it comes');

      await toggleGrayline();
      expect(built.last.graylineAt, isNull);
      expect(settings.settingValue(SettingsService.generalGroup, 'postcardGrayline'), isNull, reason: 'off is how a postcard comes: nothing stored');
    });

    testWidgets('a Copy after the grayline is turned on takes a new picture, not the one it took before', (tester) async {
      final copies = <Object?>[];
      mockClipboard(tester, (call) async => copies.add(call.arguments));
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);
      await tester.tap(find.bySemanticsLabel('Copy'));
      await until(tester, () => copies.length == 1, 'copied without it');
      await tester.tap(find.bySemanticsLabel('Postcard Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show grayline'));
      await tester.pump();
      await tester.tap(optionsSave);
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Copy'));
      await until(tester, () => copies.length == 2, 'copied with it');
      expect(copies.last, isNot(equals(copies.first)), reason: 'a picture kept from before has no night on it');
    });

    testWidgets("takes the map's picture only while its page is drawn, bringing it back on show for one", (tester) async {
      double onShow() => tester.widget<PageView>(find.byType(PageView)).controller!.page!;
      final tiles = Completer<void>();
      final copies = <Object?>[];
      mockClipboard(tester, (call) async => copies.add(call.arguments));
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary, attach: (c) => c.onSettled ??= () => tiles.future);
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byIcon(MdiIcons.chevronRight));
        await tester.pumpAndSettle();
      }
      expect(onShow(), 2, reason: 'the map two pages off, and not drawn');
      await tester.tap(find.bySemanticsLabel('Copy'));
      await turn(tester, 5);
      tiles.complete();
      await until(tester, () => copies.isNotEmpty, 'copied once the tiles arrived');
      expect(onShow(), 0, reason: 'a picture of a map not drawn is of whatever it drew last');
    });

    testWidgets('counts pages in numbers where their dots would not fit', (tester) async {
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: false,
        sections: [
          for (var i = 0; i < 12; i++)
            PostcardSummarySection(PostcardHeading('S$i'), [for (var l = 0; l < 30; l++) PostcardParagraph.plain('line $l')], key: 's$i'),
        ],
      );
      final counter = find.byWidgetPredicate((w) => w is Text && RegExp(r'^1 / \d+$').hasMatch(w.data ?? ''));
      expect(counter, findsOneWidget);
      expect(int.parse(tester.widget<Text>(counter).data!.split(' / ').last), greaterThan(9), reason: 'the case being tested');
      expect(tester.takeException(), isNull, reason: 'no row of dots running off a phone');
    });

    testWidgets('names its files inside the folder they are saved to, whatever the station call holds', (tester) async {
      final asked = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), (call) async {
        asked.add((call.arguments as Map<Object?, Object?>)['filename'] as String);
        return 'saved.png';
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), null));
      // Windows splits a path on a backslash as on a slash: a call kept with
      // one would put the picture in another folder than the one chosen.
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: true,
        of: const Operation(uuid: 'op', data: {'stationCall': r'..\..\N0CALL/P'}),
      );
      await saveTo(tester, 'Save to Files…');
      expect(asked, hasLength(1));
      expect(asked.single, isNot(matches(RegExp(r'[/\\]'))));
      expect(asked.single, contains('..-..-N0CALL-P'), reason: 'the call still names the file');
    });

    testWidgets('makes the summary pages over the veil alone when the map will not load, and leaves the map out of Save', (tester) async {
      final asked = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), (call) async {
        asked.add((call.arguments as Map<Object?, Object?>)['filename'] as String);
        return 'saved-${asked.length}.png';
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), null));
      // Offline, a try is half a minute's wait before it fails: the first
      // fails, and every later one never ends. An export that waited on one —
      // a try a page, say — would never finish here.
      var tries = 0;
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: false,
        sections: summary,
        attach: (c) => c.onSnapshot = (_) => ++tries == 1 ? Future.error(const MapSnapshotException('offline')) : Completer<Uint8List>().future,
      );

      await tester.tap(find.byIcon(MdiIcons.chevronRight));
      await tester.pumpAndSettle();
      final page = await copyPage(tester);
      expect(pngSize(page), (1080, 1920), reason: 'a summary page, offline');

      await saveTo(tester, 'Save to Files…');
      expect([for (final name in asked) name.split(' ').last], ['2.png', '3.png'], reason: 'the summary pages, as numbered with the map');
      expect(find.textContaining("the map didn't load, so it was left out"), findsOneWidget);
    });

    testWidgets('makes a page drawn over the veil alone again once the map comes', (tester) async {
      final png = (await tester.runAsync(() async {
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawColor(Colors.teal, BlendMode.src);
        final image = await recorder.endRecording().toImage(8, 8);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        image.dispose();
        return data!.buffer.asUint8List();
      }))!;
      var online = false;
      await pumpPanel(
        tester,
        await freshSettings(),
        mapIsFlutter: false,
        sections: summary,
        attach: (c) => c.onSnapshot = (_) async => online ? png : throw const MapSnapshotException('offline'),
      );
      await tester.tap(find.byIcon(MdiIcons.chevronRight));
      await tester.pumpAndSettle();
      final bare = await copyPage(tester);

      online = true;
      // The map's page, beside this one, tries again as it is built.
      await tester.tap(find.byIcon(MdiIcons.chevronLeft));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(MdiIcons.chevronRight));
      await tester.pumpAndSettle();
      await until(tester, () => tester.widget<PostcardSummaryPage>(find.byType(PostcardSummaryPage).first).map != null, 'the map came');
      expect(tester.widget<PageView>(find.byType(PageView)).controller!.page, 1, reason: 'the same page copied again');
      final withMap = await copyPage(tester);
      expect(withMap, isNot(bare), reason: 'not the page kept from before the map came');
    });

    testWidgets('measures its footer once, and keeps no hidden copies of its buttons after', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, width: 700);
      expect(find.byIcon(MdiIcons.contentCopy, skipOffstage: false), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget, reason: 'room for every label');
    });

    testWidgets('goes back to the map when another shape or style is picked', (tester) async {
      double onShow() => tester.widget<PageView>(find.byType(PageView)).controller!.page!;
      Future<void> away() async {
        await tester.tap(find.byIcon(MdiIcons.chevronRight));
        await tester.pumpAndSettle();
        expect(onShow(), 1);
      }

      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, sections: summary);
      await away();
      await tester.tap(find.text('Landscape'));
      await tester.pumpAndSettle();
      expect(onShow(), 0, reason: 'the map is what changed, and it comes up only on show');

      await away();
      await tester.tap(find.text('Liberty'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dark Matter').last);
      await tester.pumpAndSettle();
      expect(onShow(), 0, reason: 'a map restyles only on show too');
      expect(find.bySemanticsLabel(RegExp(r'^Page 1 of ')), findsOneWidget);
    });

    testWidgets('saves every page in order, a dialog each on Android — and a cancelled one abandons the rest', (tester) async {
      final asked = <String>[];
      String? Function(int call) answer = (call) => 'saved-$call.png';
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), (call) async {
        asked.add((call.arguments as Map<Object?, Object?>)['filename'] as String);
        return answer(asked.length);
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), null));
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);

      await saveTo(tester, 'Save to Files…');
      expect([for (final name in asked) name.split(' ').last], ['1.png', '2.png', '3.png']);
      expect(find.text('Saved saved-1.png, saved-2.png, saved-3.png'), findsOneWidget);

      asked.clear();
      answer = (call) => call == 1 ? 'saved-1.png' : null;
      await saveTo(tester, 'Save to Files…');
      expect(asked, hasLength(2), reason: 'no third dialog after the second was cancelled');
      expect(find.text('Saved to saved-1.png'), findsOneWidget, reason: 'what landed, not what was asked for');
    });

    testWidgets('saves every page to the gallery on Android', (tester) async {
      final added = <String>[];
      mockPhotos(tester, (call) async {
        added.add((call.arguments as Map<Object?, Object?>)['name']! as String);
        return null;
      });
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);

      await saveTo(tester, 'Save to Gallery');
      expect([for (final name in added) name.split(' ').last], ['1.png', '2.png', '3.png']);
      expect(find.text('Saved 3 images to the gallery'), findsOneWidget);
    });

    testWidgets('offers no gallery before Android 10, whose gallery takes nothing unasked: its Save goes straight to the dialog', (tester) async {
      debugImageExportAndroidSdk = 28;
      final asked = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), (call) async {
        asked.add(call.method);
        return 'saved.png';
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('ham2k/file_save'), null));
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);

      // The ellipsis, as on a desktop: this Save opens a dialog.
      await press(tester, 'Save…');
      expect(find.text('Save to Gallery'), findsNothing);
      expect(asked, hasLength(1));
      expect(find.text('Saved to saved.png'), findsOneWidget);
    });

    group('on iOS', () {
      final ios = TargetPlatformVariant.only(TargetPlatform.iOS);

      testWidgets('saves every page into Photos, with no dialog to promise', (tester) async {
        final added = <String>[];
        mockPhotos(tester, (call) async {
          expect(call.method, 'addImage');
          added.add((call.arguments as Map<Object?, Object?>)['name']! as String);
          return null;
        });
        await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);

        expect(find.bySemanticsLabel('Save…'), findsNothing, reason: 'an ellipsis promises a dialog; Save opens a menu');
        await saveTo(tester, 'Save to Photos');
        expect([for (final name in added) name.split(' ').last], ['1.png', '2.png', '3.png']);
        expect(find.text('Saved 3 images to Photos'), findsOneWidget);
      }, variant: ios);

      testWidgets("says why Photos refused, names the pages already in when one fails partway, and reports only what Photos did not explain", (tester) async {
        final backend = FakeErrorReportingBackend();
        await withErrorHooks(backend: backend, () async {
          // The answer for each page in turn; null lands it.
          var answers = <PlatformException?>[];
          var put = 0;
          mockPhotos(tester, (call) async {
            final answer = answers[put++];
            if (answer != null) throw answer;
            return null;
          });
          Future<void> save(List<PlatformException?> each) async {
            answers = each;
            put = 0;
            await saveTo(tester, 'Save to Photos');
          }

          await pumpPanel(tester, await freshSettings(), mapIsFlutter: true);
          await save([PlatformException(code: 'denied')]);
          // iOS asks once: after a "Don't Allow", every Save fails this way
          // until the operator finds the setting.
          expect(find.text('Photos access is off for this app — allow Add Photos Only in Settings'), findsOneWidget);
          await save([PlatformException(code: 'restricted')]);
          // Screen Time's lock is not the operator's to lift in Settings.
          expect(find.textContaining('restricted on this device'), findsOneWidget);
          await save([PlatformException(code: 'full', message: 'the disk is full')]);
          expect(find.text('Could not save the postcard: the disk is full'), findsOneWidget);
          expect(backend.exceptions, isEmpty, reason: "the operator's own answers, not faults");

          await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);
          await save([null, null, PlatformException(code: 'failed', message: 'the library is busy', details: 'PHPhotosErrorDomain 3300')]);
          // Without the pages already in, a retry adds them to Photos twice;
          // counted, as Photos shows no file names to match.
          expect(find.text('Could not save the postcard: the library is busy — the first 2 pages had already been saved'), findsOneWidget);
          await save([null, PlatformException(code: 'failed', message: 'the library is busy')]);
          expect(find.text('Could not save the postcard: the library is busy — the first page had already been saved'), findsOneWidget);
          // Access turned off between two pages: what went in still counts.
          await save([null, PlatformException(code: 'denied')]);
          expect(find.text('Photos access is off for this app — allow Add Photos Only in Settings — the first page had already been saved'), findsOneWidget);
          expect(backend.exceptions, hasLength(2), reason: 'an answer Photos gave no reason for goes up');
          // Without Photos' words and code, every such fault reads the same.
          expect('${backend.exceptions.first.error}', allOf(contains('the library is busy'), contains('3300')));
        });
      }, variant: ios);

      testWidgets('saves every page to Files through one picker, and says what landed under the names Files gave them', (tester) async {
        final temp = Directory.systemTemp.createTempSync('postcard_files');
        addTearDown(() => temp.deleteSync(recursive: true));
        const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(pathProvider, (call) async => temp.path);
        addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(pathProvider, null));
        final exported = <List<String>>[];
        final heads = <List<int>>[];
        List<String>? Function(List<String> paths) answer = (paths) => [for (final path in paths) path.split('/').last];
        const files = MethodChannel('ham2k/files');
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(files, (call) async {
          final paths = ((call.arguments as Map<Object?, Object?>)['paths']! as List<Object?>).cast<String>();
          exported.add(paths);
          heads.addAll([for (final path in paths) File(path).readAsBytesSync().take(4).toList()]);
          return answer(paths);
        });
        addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(files, null));
        await pumpPanel(tester, await freshSettings(), mapIsFlutter: true, sections: summary);

        await saveTo(tester, 'Save to Files…');
        expect(exported, hasLength(1), reason: 'one picker for every page, not one each');
        expect([for (final path in exported.single) path.split(' ').last], ['1.png', '2.png', '3.png']);
        // The picker copies what is at each path: an empty or missing file
        // lands as nothing.
        expect(heads, everyElement([0x89, 0x50, 0x4E, 0x47]));
        // Copied by the picker, and megabytes each: none kept after.
        expect(exported.single.where((path) => File(path).existsSync()), isEmpty);

        answer = (paths) => ['renamed.png', 'b.png', 'c.png'];
        await saveTo(tester, 'Save to Files…');
        expect(find.text('Saved renamed.png, b.png, c.png'), findsOneWidget);

        answer = (paths) => null;
        await saveTo(tester, 'Save to Files…');
        expect(find.textContaining('Saved'), findsNothing, reason: 'a cancelled picker saved nothing');

        // A picker that never showed answers with an error, never with
        // silence: the pane would otherwise wait on it for good.
        final backend = FakeErrorReportingBackend();
        await withErrorHooks(backend: backend, () async {
          answer = (paths) => throw PlatformException(code: 'not_shown', message: 'Files could not be shown');
          await saveTo(tester, 'Save to Files…');
          expect(find.text('Could not save the postcard: Files could not be shown'), findsOneWidget, reason: 'the save failed, not the postcard');
          expect(backend.exceptions, isEmpty, reason: "iOS's moment, not a fault");
        });
      }, variant: ios);
    });

    testWidgets('fits its shape labels to a phone, one line each', (tester) async {
      await pumpPanel(tester, await freshSettings(), mapIsFlutter: false, width: 320);
      final label = tester.renderObject<RenderParagraph>(find.text('Landscape'));
      // Wrapped instead, the selector grows a line and the preview shrinks.
      expect(label.maxLines, 1);
      expect(label.didExceedMaxLines, isTrue, reason: 'too narrow for the whole word — so this is the case being tested');
    });
  });

  group("the postcard's framing", () {
    const camera = MapCameraPosition(latitude: 40, longitude: -74, zoom: 5);
    double zoomFor(PostcardShape shape, Size viewport) =>
        postcardCamera((camera: camera, viewport: viewport, popup: null), shape.logicalSize, tileSize: 512).zoom;
    double log2(double x) => math.log(x) / math.ln2;

    /// How far below the Web Mercator world's top edge the image's top edge
    /// falls, in logical pixels — negative is blank above the pole.
    double topEdge(MapCameraPosition framed, PostcardShape shape) =>
        MapCameraPosition.mercatorY(framed.latitude) * 512 * math.pow(2, framed.zoom) - shape.logicalSize.height / 2;

    test("a portrait postcard from a wide tab spans the tab's width", () {
      expect(zoomFor(PostcardShape.portrait, const Size(800, 600)), closeTo(5 + log2(540 / 800), 1e-9));
    });

    test("from a phone's tall tab, it spans the tab's height — the header takes no room of its own", () {
      expect(zoomFor(PostcardShape.portrait, const Size(375, 800)), closeTo(5 + log2(960 / 800), 1e-9));
    });

    test('a landscape one spans the height', () {
      expect(zoomFor(PostcardShape.landscape, const Size(800, 600)), closeTo(5 + log2(540 / 600), 1e-9));
    });

    test("a square one is cut from the tab: the tab's shorter side spans its width", () {
      expect(zoomFor(PostcardShape.square, const Size(800, 600)), closeTo(5 + log2(720 / 600), 1e-9));
      expect(zoomFor(PostcardShape.square, const Size(400, 900)), closeTo(5 + log2(720 / 400), 1e-9));
    });

    test("keeps the tab's center", () {
      final framed = postcardCamera((camera: camera, viewport: const Size(800, 600), popup: null), PostcardShape.portrait.logicalSize, tileSize: 512);
      expect((framed.latitude, framed.longitude), (40, -74));
    });

    test('never reaches past the pole: the image ends where the world does, not in a blank strip', () {
      const north = MapCameraPosition(latitude: 80, longitude: 0, zoom: 3);
      const view = (camera: north, viewport: Size(540, 960), popup: null);
      final fitted = postcardCamera(view, PostcardShape.portrait.logicalSize, tileSize: 512, withinWorld: false);
      expect(topEdge(fitted, PostcardShape.portrait), lessThan(0), reason: 'the case being tested');
      final kept = postcardCamera(view, PostcardShape.portrait.logicalSize, tileSize: 512);
      expect(topEdge(kept, PostcardShape.portrait), closeTo(0, 1e-6));
      expect(kept.zoom, fitted.zoom, reason: 'slid, not zoomed');
    });

    /// Where [latitude] shows down the image, in logical pixels from its top.
    double frameY(MapCameraPosition framed, double latitude, PostcardShape shape) =>
        (MapCameraPosition.mercatorY(latitude) - MapCameraPosition.mercatorY(framed.latitude)) * 512 * math.pow(2, framed.zoom) + shape.logicalSize.height / 2;

    /// The latitude [pixels] logical pixels north of [camera]'s center on its map.
    double north(MapCameraPosition camera, double pixels) =>
        camera.atMercatorY(MapCameraPosition.mercatorY(camera.latitude) - pixels / (512 * math.pow(2, camera.zoom))).latitude;

    test("a square that would crop markers off both ends of the tab's long side zooms out just enough to keep them", () {
      const view = (camera: camera, viewport: Size(400, 900), popup: null);
      final top = (latitude: north(camera, 400), longitude: -74.0);
      final bottom = (latitude: north(camera, -400), longitude: -74.0);
      final cropped = postcardCamera(view, PostcardShape.square.logicalSize, tileSize: 512, header: 100);
      expect(frameY(cropped, top.latitude, PostcardShape.square), lessThan(0), reason: 'the case being tested');
      final kept = postcardCamera(view, PostcardShape.square.logicalSize, tileSize: 512, header: 100, markers: [top, bottom]);
      // Both clear — the top one of the header — and not a pixel further out.
      expect(frameY(kept, top.latitude, PostcardShape.square), closeTo(100 + postcardMarkerMargin, 1e-6));
      expect(frameY(kept, bottom.latitude, PostcardShape.square), closeTo(720 - postcardMarkerMargin, 1e-6));
    });

    test("one marker off the square's edge is panned in, not zoomed out for", () {
      const view = (camera: camera, viewport: Size(400, 900), popup: null);
      final top = (latitude: north(camera, 400), longitude: -74.0);
      final kept = postcardCamera(view, PostcardShape.square.logicalSize, tileSize: 512, header: 100, markers: [top]);
      expect(frameY(kept, top.latitude, PostcardShape.square), closeTo(100 + postcardMarkerMargin, 1e-6));
      expect(kept.zoom, closeTo(5 + log2(720 / 400), 1e-9));
    });

    test("half a dot at the tab's edge counts as shown", () {
      const view = (camera: camera, viewport: Size(400, 900), popup: null);
      // Its center 6 pixels past the tab's top edge; its dot still over it.
      final edge = (latitude: north(camera, 456), longitude: -74.0);
      final kept = postcardCamera(view, PostcardShape.square.logicalSize, tileSize: 512, header: 100, markers: [edge]);
      expect(frameY(kept, edge.latitude, PostcardShape.square), closeTo(100 + postcardMarkerMargin, 1e-6));
    });

    test("keeps the tab's open popup whole and clear of the header, not just its dot", () {
      const view = (camera: camera, viewport: Size(800, 600), popup: null);
      final marker = (latitude: north(camera, 250), longitude: -74.0);
      const card = Size(200, 60);
      final framed = postcardCamera(
        view,
        PostcardShape.landscape.logicalSize,
        tileSize: 512,
        header: 140,
        markers: [marker],
        callout: (at: marker, size: card),
      );
      final at = postcardPoint(framed, marker, PostcardShape.landscape.logicalSize, tileSize: 512);
      expect(at.dy - postcardCalloutGap - card.height, closeTo(140, 1e-6), reason: 'the card, not the dot, is what the header must clear');
      expect(framed.zoom, closeTo(5 + log2(540 / 600), 1e-9), reason: 'one popup: panned, not zoomed out for');
    });

    test("reckons what the tab showed with the tab's rotation, and comes out north-up", () {
      final east = (latitude: 40.0, longitude: -74 + 350 / (512 * math.pow(2, 5)) * 360);
      final turned = const MapCameraPosition(latitude: 40, longitude: -74, zoom: 5, bearing: 90);
      // East at the top: 350 pixels up a tab 400 tall is off it.
      final framed = postcardCamera(
        (camera: turned, viewport: const Size(800, 400), popup: null),
        PostcardShape.square.logicalSize,
        tileSize: 512,
        markers: [east],
      );
      expect(framed.longitude, -74, reason: 'not panned toward a marker the tab did not show');
      expect((framed.bearing, framed.pitch), (0, 0));
      // Unturned, the same marker was on the tab, and is kept.
      final flat = postcardCamera(
        (camera: camera, viewport: const Size(800, 400), popup: null),
        PostcardShape.square.logicalSize,
        tileSize: 512,
        markers: [east],
      );
      expect(flat.longitude, greaterThan(-74));
    });

    test('a marker the tab did not show does not pull the postcard out', () {
      final offScreen = (latitude: north(camera, 1000), longitude: -74.0);
      final framed = postcardCamera(
        (camera: camera, viewport: const Size(400, 900), popup: null),
        PostcardShape.square.logicalSize,
        tileSize: 512,
        markers: [offScreen],
      );
      expect(framed.zoom, closeTo(5 + log2(720 / 400), 1e-9));
      expect((framed.latitude, framed.longitude), (40, -74), reason: 'not panned toward it either');
    });

    test('a lone marker under the header is panned below it, not zoomed out for', () {
      const view = (camera: camera, viewport: Size(800, 600), popup: null);
      final marker = (latitude: north(camera, 290), longitude: -74.0);
      final framed = postcardCamera(view, PostcardShape.landscape.logicalSize, tileSize: 512, header: 140, markers: [marker]);
      expect(frameY(framed, marker.latitude, PostcardShape.landscape), closeTo(140 + postcardMarkerMargin, 1e-6));
      expect(framed.zoom, closeTo(5 + log2(540 / 600), 1e-9));
    });

    test('a whole-world portrait too narrow for its markers centers on them, still without a blank', () {
      const whole = MapCameraPosition(latitude: 10, longitude: 0, zoom: 0.577);
      final framed = postcardCamera(
        (camera: whole, viewport: const Size(503, 764), popup: null),
        PostcardShape.portrait.logicalSize,
        tileSize: 512,
        markers: [(latitude: 34, longitude: -118), (latitude: -32, longitude: 115)],
      );
      expect(512 * math.pow(2, framed.zoom), closeTo(960, 1e-6));
      expect(framed.longitude, closeTo(-1.5, 1e-6));
    });

    test('zooms in rather than leave the world shorter than the image', () {
      const whole = MapCameraPosition(latitude: 0, longitude: 0, zoom: 0.5);
      final kept = postcardCamera((camera: whole, viewport: const Size(400, 900), popup: null), PostcardShape.portrait.logicalSize, tileSize: 512);
      expect(512 * math.pow(2, kept.zoom), greaterThanOrEqualTo(960 - 1e-6));
      expect(topEdge(kept, PostcardShape.portrait), greaterThanOrEqualTo(-1e-6));
    });
  });

  group("the Map tab's contacts, redrawn for a postcard of the other tone", () {
    const lightRing = Color(0xFF1A1A1A);
    const darkRing = Color(0xFFF2F2F2);
    const lightLine = Color(0x99000000);
    const darkLine = Color(0x99FFFFFF);
    const band = Color(0xFF00AA00);

    MapMarkerData marker(String id, MapMarkerKind kind, Color stroke) =>
        MapMarkerData(id: id, latitude: 40, longitude: -74, label: id, kind: kind, color: band, strokeColor: stroke);

    test('swap the lines and the rings, and keep the band fills and the QTH ring', () {
      final retoned = retonedMapData(
        [marker('q1', MapMarkerKind.qso, lightRing), marker('qth', MapMarkerKind.qth, Colors.white)],
        [MapLineData(id: 'q1/0', points: const [], color: lightLine)],
        toDark: true,
      );
      expect([for (final m in retoned.markers) m.strokeColor], [darkRing, Colors.white]);
      expect([for (final m in retoned.markers) m.color], [band, band]);
      expect(retoned.lines.single.color, darkLine, reason: 'a dark line on a dark basemap is not there at all');

      final back = retonedMapData(retoned.markers, retoned.lines, toDark: false);
      expect(back.markers.first.strokeColor, lightRing);
      expect(back.lines.single.color, lightLine);
    });
  });
}
