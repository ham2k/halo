// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Show idle metrics puts the extension engine's idle share in the status bar,
// on the REAL `StatusBarOverlay` (see status_bar_keyboard_test.dart for why).

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:halo_core/halo_core.dart' show realNowUtc;
import 'package:halo_extension_host/halo_extension_host.dart' show EngineLoadBucket, engineLoadBucketMicros;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the readout shows only while developer mode is on, and opens to every window when tapped', (tester) async {
    // The switch lives in the developer panel. Shown on the setting alone,
    // leaving developer mode would strand the readout on screen with its
    // switch gone.
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          builder: (context, _) => StatusBarOverlay(
            services: services,
            child: const Scaffold(body: SizedBox.expand()),
          ),
          home: const SizedBox.shrink(),
        ),
      ),
    );
    final readout = find.textContaining('% idle');

    await settings.setShowIdleMetrics(true);
    await tester.pump();
    expect(readout, findsNothing);

    await settings.setDeveloperMode(true);
    await tester.pump();
    expect(readout, findsOneWidget);

    await tester.tap(readout);
    await tester.pump();
    expect(find.textContaining('Idle avg: 1s '), findsOneWidget, reason: 'a tap opens the readout to every window');
    expect(find.textContaining('· 10s '), findsOneWidget);
    expect(find.textContaining('· 60s '), findsOneWidget);

    await tester.tap(find.textContaining('Idle avg:'));
    await tester.pump();
    expect(readout, findsOneWidget, reason: 'and a second tap closes it again');

    await settings.setDeveloperMode(false);
    await tester.pump();
    expect(readout, findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  // A share short of headroom is set in the status bar's own warning and
  // critical colors: 50% idle or less is critical, 70% or less a warning.
  testWidgets('each window is colored by how little headroom it shows', (tester) async {
    const warning = Color(0xFFE65100), critical = Color(0xFF7A1FA2);
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setDeveloperMode(true);
    await settings.setShowIdleMetrics(true);

    // The last second 60% busy, the nine before it 30%, nothing before that:
    // 40% idle over 1s, 67% over 10s, 94% over 60s. The monitor reads the real
    // clock, so the busiest stretch runs five seconds past now: for that long
    // the 1s share holds, and the 10s one drifts from 67% to 52%, a warning
    // throughout.
    final load = services.extensions.engineLoad;
    final current = realNowUtc().microsecondsSinceEpoch ~/ engineLoadBucketMicros;
    for (var index = current - 100; index < current + 50; index++) {
      final busy = engineLoadBucketMicros * (index < current - 10 ? 30 : 60) ~/ 100;
      load.add(EngineLoadBucket(index, busyMicros: busy));
    }

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: haloThemeWith({'statusBar.warning': warning.toARGB32(), 'statusBar.critical': critical.toARGB32()}),
          builder: (context, _) => StatusBarOverlay(
            services: services,
            child: const Scaffold(body: SizedBox.expand()),
          ),
          home: const SizedBox.shrink(),
        ),
      ),
    );
    await tester.pump();
    expect(tester.widget<Text>(find.textContaining('% idle')).style?.color, critical, reason: 'closed, it is the last second');

    await tester.tap(find.textContaining('% idle'));
    await tester.pump();
    final spans = <String, Color?>{};
    tester.widget<Text>(find.textContaining('Idle avg:')).textSpan!.visitChildren((span) {
      if (span is TextSpan && span.text != null) spans[span.text!.split(' ').first] = span.style?.color;
      return true;
    });
    expect(spans['1s'], critical);
    expect(spans['10s'], warning);
    expect(spans.containsKey('60s'), isTrue);
    expect(spans['60s'], isNull, reason: 'a window with headroom takes the bar\'s own text color');

    await tester.pumpWidget(const SizedBox.shrink());
  });
}
