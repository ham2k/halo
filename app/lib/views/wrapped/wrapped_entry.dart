// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The ways into Wrapped besides WRAPPED and its link: in the season, a
// notice in the status bar for an operator whose year has enough contacts,
// and once that notice is gone, closed or followed, a row in Settings.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/scheduler.dart' show Ticker;
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/status_bar_service.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';
import 'wrapped_slides.dart' show IntroSlide, WrappedWavesPainter;
import 'wrapped_view.dart';

const wrappedNoticeKey = 'wrapped';

const _noticeYearKey = 'wrappedNoticeYear';

/// The year whose notice the operator closed or followed, after which
/// Settings carries Wrapped instead.
int _noticeYear(HaLoServices services) => services.settings.prefs.getInt(_noticeYearKey) ?? 0;

/// Changes when a notice is recorded as closed or followed, for the Settings
/// row to follow.
final wrappedNoticeRecorded = ValueNotifier<int>(0);

void _recordNotice(HaLoServices services, int year) {
  unawaited(services.settings.prefs.setInt(_noticeYearKey, year));
  wrappedNoticeRecorded.value = year;
}

/// Tells the operator their year is ready, once a launch, through the
/// season, until they close the notice or open Wrapped. Not persisted: its
/// button cannot survive a restart, and the next launch asks again.
Future<void> maybeShowWrappedNotice(HaLoServices services) async {
  final now = nowUtc();
  final year = currentWrappedYear(now);
  if (!inWrappedSeason(now) || _noticeYear(services) == year) return;
  final int count;
  try {
    count = await services.qsos.wrappedContactCount(year);
  } catch (e, st) {
    ErrorReportingService.report(e, st, context: 'wrapped:notice');
    return;
  }
  // Wrapped may have been opened while this counted.
  if (count < wrappedMinQsos || _noticeYear(services) == year) return;
  final statusBar = services.statusBar;
  statusBar.showNotice(
    key: wrappedNoticeKey,
    icon: 'gift-outline',
    title: t.wrapped.notice.title,
    text: t.wrapped.notice.text(year: year),
    persist: false,
    actions: [
      StatusBarAction(
        label: t.wrapped.notice.go,
        primary: true,
        onTap: () => unawaited(openWrapped(services, year: year)),
      ),
    ],
    card: (context, onDismiss) => WrappedNoticeCard(
      year: year,
      onGo: () => unawaited(openWrapped(services, year: year)),
      onDismiss: onDismiss,
    ),
  );
  void gone() {
    if (statusBar.activeNotices.any((notice) => notice.key == wrappedNoticeKey)) return;
    statusBar.removeListener(gone);
    _recordNotice(services, year);
  }

  statusBar.addListener(gone);
}

/// The notice, dressed like Wrapped's first slide: drawn in slide units at a
/// fixed proportion, so its words and waves keep their places at any width.
class WrappedNoticeCard extends StatefulWidget {
  final int year;
  final VoidCallback onGo;
  final VoidCallback? onDismiss;

  const WrappedNoticeCard({super.key, required this.year, required this.onGo, required this.onDismiss});

  @override
  State<WrappedNoticeCard> createState() => _WrappedNoticeCardState();
}

class _WrappedNoticeCardState extends State<WrappedNoticeCard> with SingleTickerProviderStateMixin {
  static const _height = 400.0;

  /// How long the waves drift before they settle where they are: the notice
  /// can sit on screen for hours, and drawing it every frame costs battery.
  static const _driftMs = 12000.0;

  final _now = ValueNotifier<double>(0);
  late final Ticker _ticker = createTicker((elapsed) {
    _now.value = elapsed.inMicroseconds / 1000;
    if (_now.value > _driftMs) _ticker.stop();
  });

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _now.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.wrapped.notice;
    final ink = IntroSlide.colors.last;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: slideWidth / _height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // The words are read here; the buttons below are reached on their own.
            Semantics(
              label: '${t.title} ${t.text(year: widget.year)}',
              excludeSemantics: true,
              child: FittedBox(
                child: SizedBox(
                  width: slideWidth,
                  height: _height,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: IntroSlide.colors),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: RepaintBoundary(
                            child: ValueListenableBuilder<double>(
                              valueListenable: _now,
                              builder: (context, now, _) => CustomPaint(painter: WrappedWavesPainter(now, top: 285, scale: 0.35)),
                            ),
                          ),
                        ),
                        SlideText(t.title, x: 64, y: 100, style: SlideFonts.body(66, wrappedWhite)),
                        SlideText(t.text(year: widget.year), x: 64, y: 215, style: SlideFonts.title(112, wrappedYellow)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: Space.md,
              bottom: Space.md,
              child: FilledButton(
                onPressed: widget.onGo,
                style: FilledButton.styleFrom(
                  backgroundColor: wrappedYellow,
                  foregroundColor: ink,
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                  visualDensity: VisualDensity.compact,
                ),
                child: Text(t.go),
              ),
            ),
            if (widget.onDismiss != null)
              Positioned(
                top: Space.xs,
                right: Space.xs,
                child: IconButton(
                  onPressed: widget.onDismiss,
                  icon: Icon(MdiIcons.close, size: 18, semanticLabel: context.t.common.close),
                  visualDensity: VisualDensity.compact,
                  style: IconButton.styleFrom(foregroundColor: wrappedWhite, hoverColor: wrappedWhite.withValues(alpha: 0.16)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Opening the season's Wrapped, however it was opened, is following its
/// notice, posted yet or not. Another year's, or a demo, isn't.
void wrappedOpened(HaLoServices services, {required int year, required bool demo}) {
  final now = nowUtc();
  if (demo || !inWrappedSeason(now) || year != currentWrappedYear(now)) return;
  services.statusBar.dismissNotice(wrappedNoticeKey);
  _recordNotice(services, year);
}

/// Wrapped a tap away in Settings for the rest of the season, once the
/// notice is gone, dressed like its first slide.
class WrappedSettingsRow extends StatelessWidget {
  static const _colors = WrappedGradients.intro;

  final HaLoServices services;

  const WrappedSettingsRow({super.key, required this.services});

  /// Whether the row shows at all.
  static bool shown(HaLoServices services) {
    final now = nowUtc();
    final year = currentWrappedYear(now);
    return inWrappedSeason(now) && _noticeYear(services) == year && !services.statusBar.activeNotices.any((notice) => notice.key == wrappedNoticeKey);
  }

  @override
  Widget build(BuildContext context) {
    final year = currentWrappedYear(nowUtc());
    final t = context.t.wrapped.settingsRow;
    final title = t.title(year: year);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.lg, vertical: Space.sm),
      child: Semantics(
        button: true,
        label: '$title. ${t.description}',
        excludeSemantics: true,
        child: Material(
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.circular(12),
          child: Ink(
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: _colors),
            ),
            child: InkWell(
              onTap: () => unawaited(openWrapped(services, year: year)),
              mouseCursor: SystemMouseCursors.click,
              child: CustomPaint(
                painter: const _SmallWavesPainter(),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(Space.lg, Space.md, Space.lg, Space.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'RobotoSlab',
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          fontVariations: [FontVariation('wght', 900)],
                          color: wrappedYellow,
                        ),
                      ),
                      Text(t.description, style: const TextStyle(color: wrappedWhite)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The opener's three waves, small and still, along the row's foot.
class _SmallWavesPainter extends CustomPainter {
  static const _waves = [
    (color: wrappedYellow, cycles: 3, amplitude: 4.0, y: 0.78),
    (color: wrappedGreen, cycles: 5, amplitude: 3.0, y: 0.84),
    (color: wrappedRed, cycles: 8, amplitude: 2.0, y: 0.90),
  ];

  const _SmallWavesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    for (final wave in _waves) {
      final path = Path();
      for (var x = 0.0; x <= size.width; x += 3) {
        final y = size.height * wave.y + math.sin(x / size.width * wave.cycles * 2 * math.pi) * wave.amplitude;
        x == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = wave.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_SmallWavesPainter oldDelegate) => false;
}
