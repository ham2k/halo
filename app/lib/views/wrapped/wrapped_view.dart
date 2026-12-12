// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Wrapped: a vertical deck of slides about the operator's year on the air,
// each one a poster that can be shared as an image.

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../config/navigation.dart';
import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/image_clipboard.dart';
import '../../services/link_opener.dart' show openExternalUrl;
import '../../services/purchase_flows.dart';
import '../../services/purchase_service.dart';
import '../../services/settings_service.dart';
import '../../services/web_download.dart';
import '../../tools/sync_account_identity.dart';
import '../image_export.dart';
import '../operation/postcard_summary.dart' show paintOffscreen;
import '../settings/supporter_row.dart' show supporterBadges;
import 'program_slides.dart';
import 'support_slide.dart';
import 'wrapped_entry.dart' show wrappedOpened;
import 'wrapped_assets.dart';
import 'wrapped_canvas.dart';
import 'wrapped_palette.dart';
import 'wrapped_slides.dart';
import 'world_slides.dart';

/// The year Wrapped looks back on: [year] when it is one anyone could have
/// logged, else the season's. A typed WRAPPED0099 or a stray link asks for
/// no such year.
int wrappedYearFor(int? year) {
  final now = nowUtc();
  return year != null && year >= 1900 && year <= now.year ? year : currentWrappedYear(now);
}

/// Opens Wrapped for [year] (the season's when null). [demo] fills it with
/// made-up contacts, for designing slides, and only for a developer.
/// One deck at a time: a second way in while one is open (a double tap, a
/// repeated link) does nothing.
Future<void> openWrapped(HaLoServices services, {int? year, bool demo = false}) async {
  final navigator = navigatorKey.currentState;
  if (navigator == null || _wrappedOpen) return;
  _wrappedOpen = true;
  try {
    await navigator.push(
      PageRouteBuilder<void>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 250),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (context, _, _) => HoldSizeWhileCovered(
          child: WrappedView(services: services, year: wrappedYearFor(year), demo: demo && (kDebugMode || services.settings.developerMode)),
        ),
        transitionsBuilder: (context, animation, _, child) => FadeTransition(opacity: animation, child: child),
      ),
    );
  } finally {
    _wrappedOpen = false;
  }
}

var _wrappedOpen = false;

/// A slide in the deck: what it is called in a file name, its colors, and how it draws.
typedef WrappedSlide = ({String key, List<Color> colors, Widget Function(WrappedSlideContext slide, {required bool interactive}) build});

const WrappedSlide _intro = (key: 'intro', colors: IntroSlide.colors, build: _buildIntro);

Widget _buildIntro(WrappedSlideContext slide, {required bool interactive}) => IntroSlide(slide: slide, scrolls: !isMobilePlatform);

/// The opener, then once there's a year worth showing, every slide it has.
List<WrappedSlide> wrappedSlides(WrappedStats? stats, WrappedSupport? support) => [
  _intro,
  if (stats != null && stats.eligible)
    for (final entry in _deck)
      if (entry.show(stats, support)) entry.slide,
];

final List<({WrappedSlide slide, bool Function(WrappedStats stats, WrappedSupport? support) show})> _deck = [
  (slide: (key: 'totals', colors: TotalsSlide.colors, build: (s, {required interactive}) => TotalsSlide(slide: s)), show: (_, _) => true),
  (
    slide: (key: 'bands', colors: BandsModesSlide.colors, build: (s, {required interactive}) => BandsModesSlide(slide: s)),
    show: (stats, _) => stats.bands.isNotEmpty && stats.modeFamilies.isNotEmpty,
  ),
  (
    slide: (key: 'activations', colors: ActivationsSlide.colors, build: (s, {required interactive}) => ActivationsSlide(slide: s)),
    show: (stats, _) => stats.activations.isNotEmpty,
  ),
  (
    slide: (key: 'hunting', colors: HuntingSlide.colors, build: (s, {required interactive}) => HuntingSlide(slide: s)),
    show: (stats, _) => stats.hunted.isNotEmpty,
  ),
  (slide: (key: 'people', colors: PeopleSlide.colors, build: (s, {required interactive}) => PeopleSlide(slide: s)), show: (stats, _) => stats.uniqueCalls > 0),
  (slide: (key: 'dxcc', colors: DxccSlide.colors, build: (s, {required interactive}) => DxccSlide(slide: s)), show: (stats, _) => stats.entityCount > 0),
  (slide: (key: 'map', colors: MapSlide.colors, build: (s, {required interactive}) => MapSlide(slide: s)), show: (stats, _) => stats.gridSquareCount > 0),
  (
    slide: (key: 'distance', colors: DistanceSlide.colors, build: (s, {required interactive}) => DistanceSlide(slide: s)),
    show: (stats, _) => stats.distance.totalKm > 0,
  ),
  (slide: (key: 'time', colors: TimeHabitsSlide.colors, build: (s, {required interactive}) => TimeHabitsSlide(slide: s)), show: (_, _) => true),
  (
    slide: (key: 'endings', colors: EndingsSlide.colors, build: (s, {required interactive}) => EndingsSlide(slide: s)),
    show: (stats, _) => stats.endings.isNotEmpty,
  ),
  // Only once it is known whether to thank or to ask.
  (
    slide: (key: 'support', colors: SupportSlide.colors, build: (s, {required interactive}) => SupportSlide(slide: s, interactive: interactive)),
    show: (_, support) => support != null,
  ),
];

const contributeUrl = 'https://ham2k.com/contribute';

class WrappedView extends StatefulWidget {
  final HaLoServices services;
  final int year;
  final bool demo;

  const WrappedView({super.key, required this.services, required this.year, this.demo = false});

  @override
  State<WrappedView> createState() => _WrappedViewState();
}

class _WrappedViewState extends State<WrappedView> with SingleTickerProviderStateMixin {
  /// Animations end by then on every slide but the opener, whose waves drift on.
  static const _settlesAfterMs = 4500.0;

  final _pages = PageController();
  final _focus = FocusNode();
  late final Ticker _ticker = createTicker(_tick);

  /// The slide on show's clock. Every other slide is drawn at its start.
  final _clock = ValueNotifier<double>(0);
  final _still = ValueNotifier<double>(0);

  /// A shared image is the slide with every animation at its end.
  final _settled = ValueNotifier<double>(SlideTime.settled);
  Duration _shownAt = Duration.zero;
  Duration _elapsed = Duration.zero;

  WrappedStats? _stats;
  double _progress = 0;
  bool _failed = false;
  WrappedAssets _assets = WrappedAssets.empty;
  WrappedSupport? _support;
  bool _supportWatched = false;
  int _page = 0;
  bool _swiped = false;
  bool _busy = false;
  bool _photosSave = photosSaveKnownOffered;
  int _lastWheelMillis = 0;

  /// The opener's peek: a first slide that sits still doesn't say there's
  /// more below, so after a moment it lifts a little, as if starting a
  /// swipe, and settles back. A few times, and never after a real swipe.
  final _lift = ValueNotifier<double>(0);

  /// Each slide's shared image, rendered once: on the web a browser shares
  /// and copies only inside the tap that asked, which a render outlasts.
  final _pngs = <String, Future<Uint8List>>{};

  /// The deck's own, so what it says shows over the deck and goes with it.
  final _messenger = GlobalKey<ScaffoldMessengerState>();

  HaLoServices get _services => widget.services;

  @override
  void initState() {
    super.initState();
    _services.track('wrapped_opened', {'year': widget.year});
    // After the frame: the status bar rebuilds when its notice goes, and this
    // runs while the route is being built.
    WidgetsBinding.instance.addPostFrameCallback((_) => wrappedOpened(_services, year: widget.year, demo: widget.demo));
    // The deck covers the whole window, header included, so the header-colored
    // patch behind the macOS traffic lights would float over the slides.
    enterBlurredModal();
    _ticker.start();
    unawaited(_load());
    unawaited(_loadAssetsAndSupport());
    if (!_photosSave) {
      unawaited(
        photosSaveOffered().then((offered) {
          if (mounted && offered) setState(() => _photosSave = true);
        }),
      );
    }
  }

  @override
  void dispose() {
    exitBlurredModal();
    _ticker.dispose();
    _pages.dispose();
    _focus.dispose();
    _clock.dispose();
    _still.dispose();
    _settled.dispose();
    _lift.dispose();
    if (_supportWatched) _supportSources.removeListener(_supportChanged);
    super.dispose();
  }

  void _tick(Duration elapsed) {
    _elapsed = elapsed;
    final shown = (elapsed - _shownAt).inMicroseconds / 1000;
    if (_page != 0 && shown > _settlesAfterMs) {
      if (_clock.value != SlideTime.settled) _clock.value = SlideTime.settled;
    } else {
      _clock.value = shown;
    }
    _lift.value = _stats?.eligible == true && _page == 0 && !_swiped ? _peekAt(elapsed.inMicroseconds / 1000) : 0;
  }

  /// How far up the opener sits, in screen pixels, [ms] into the deck.
  static double _peekAt(double ms) {
    for (var k = 0; k < 4; k++) {
      final local = ms - (3000 + k * 3500);
      if (local < 0) return 0;
      if (local < 220) return 20 * Curves.easeOutQuad.transform(local / 220);
      if (local < 340) return 20;
      if (local < 660) return 20 * (1 - Curves.easeInOutQuad.transform((local - 340) / 320));
    }
    return 0;
  }

  Future<void> _load() async {
    final year = widget.year;
    try {
      if (widget.demo) {
        final demo = demoWrappedData(year);
        final stats = computeWrappedStats(qsos: demo.qsos, year: year, operations: demo.operations, priorEntities: demo.priorEntities);
        if (mounted) setState(() => _stats = stats);
        _prerenderSoon();
        return;
      }
      final log = await _services.qsos.wrappedYearLog(year);
      if (!mounted) return;
      // Reading the log is the first quarter of the progress, counting the rest.
      setState(() => _progress = 0.25);
      final stats = await computeWrappedStatsGradually(
        qsos: log.qsos,
        year: year,
        operations: log.operations,
        priorEntities: log.priorEntities,
        onProgress: (fraction) {
          if (mounted) setState(() => _progress = 0.25 + 0.75 * fraction);
        },
        isCancelled: () => !mounted,
      );
      if (mounted && stats != null) setState(() => _stats = stats);
      _prerenderSoon();
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'wrapped:load', told: true);
      if (mounted) setState(() => _failed = true);
    }
  }

  SupporterArt? get _art => _services.purchases.isAvailable ? _services.purchases.supporterArt : null;

  Listenable get _supportSources => Listenable.merge([_services.purchases.entitlements, _services.flags, _services.settings]);

  Future<void> _loadAssetsAndSupport() async {
    final art = _art;
    final assets = await WrappedAssets.load(badge: art?.badges.lastOrNull?.image);
    if (!mounted) return;
    // Anything rendered before the logo and the land arrived goes without them.
    setState(() {
      _assets = assets;
      _pngs.clear();
    });
    _prerenderSoon();
    // Where the store can say who gave, the last slide waits for its answer,
    // so nobody who already gave is asked. Where it can't, the slide goes by
    // what this device knows.
    if (art != null && art.badges.isNotEmpty) {
      try {
        if (await identifyPurchaser(_services)) await _services.purchases.refreshEntitlements();
      } catch (e, st) {
        ErrorReportingService.report(e, st, context: 'wrapped:support');
      }
      if (!mounted) return;
    }
    _supportSources.addListener(_supportChanged);
    _supportWatched = true;
    _supportChanged();
  }

  void _supportChanged() {
    if (!mounted) return;
    final art = _art;
    final campaign = art?.badges.lastOrNull;
    final earned = campaign != null && supporterBadges(art!, _services.flags.flags, _services.purchases.entitlements.value).contains(campaign);
    final status = earned
        ? WrappedSupportStatus.supporter
        : (syncAccountSubscribed(_services.settings.syncState['accountData']) ? WrappedSupportStatus.subscriber : WrappedSupportStatus.none);
    if (_support?.status == status) return;
    final year = campaign?.year ?? widget.year;
    setState(() {
      _support = (status: status, year: year, lastChance: nowUtc().year > year, contribute: _contribute);
      _pngs.remove('support');
    });
    _prerenderSoon();
  }

  /// Contributions go through the website on every platform, store or not.
  Future<void> _contribute() async => openExternalUrl(contributeUrl);

  List<WrappedSlide> _slides() => wrappedSlides(_stats, _support);

  WrappedSlideContext _context(BuildContext context) => WrappedSlideContext(
    stats: _stats,
    year: widget.year,
    call: _services.settings.activeProfile.operatorCall.isEmpty ? null : _services.settings.activeProfile.operatorCall,
    t: context.t,
    locale: Localizations.localeOf(context).toLanguageTag(),
    assets: _assets,
    support: _support,
    miles: _services.settings.distanceUnits == DistanceUnits.miles,
    progress: _progress,
    failed: _failed,
  );

  void _onPageChanged(int page) {
    if (page != 0) _swiped = true;
    setState(() => _page = page);
    _shownAt = _elapsed;
    _clock.value = 0;
    _prerenderSoon();
  }

  void _goTo(int page) {
    final slides = _slides();
    if (page < 0 || page >= slides.length || !_pages.hasClients) return;
    unawaited(_pages.animateToPage(page, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic));
  }

  /// A wheel or trackpad flick turns one page, however far it scrolls.
  void _onPointerSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (event) {
      final dy = (event as PointerScrollEvent).scrollDelta.dy;
      if (dy.abs() < 4) return;
      final now = realNowMillis();
      if (now - _lastWheelMillis < 450) return;
      _lastWheelMillis = now;
      _goTo(_page + (dy > 0 ? 1 : -1));
    });
  }

  // ---------------------------------------------------------------------------
  // Sharing

  bool get _canShareSlide {
    final slides = _slides();
    if (_stats?.eligible != true || _page >= slides.length) return false;
    // An ask isn't something to share; a supporter's thank-you is.
    return slides[_page].key != 'support' || _support?.status == WrappedSupportStatus.supporter;
  }

  /// A failed render is not kept, so the next tap tries again.
  Future<Uint8List> _png(WrappedSlide slide, WrappedSlideContext context, ui.FlutterView view) {
    if (_pngs[slide.key] case final cached?) return cached;
    final render = _render(slide, context, view);
    _pngs[slide.key] = render;
    unawaited(
      render.then<void>(
        (_) {},
        onError: (Object _) {
          if (identical(_pngs[slide.key], render)) _pngs.remove(slide.key);
        },
      ),
    );
    return render;
  }

  Future<Uint8List> _render(WrappedSlide slide, WrappedSlideContext context, ui.FlutterView view) async {
    final image = await paintOffscreen(
      Directionality(
        textDirection: TextDirection.ltr,
        child: SlideTime(clock: _settled, child: slide.build(context, interactive: false)),
      ),
      size: slideSize,
      pixelRatio: 1,
      view: view,
    );
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) throw StateError('the slide could not be encoded');
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    } finally {
      image.dispose();
    }
  }

  /// On the web, renders the slide on show ahead of a tap, after this frame:
  /// a browser shares and copies only inside the tap that asked.
  void _prerenderSoon() {
    if (!kIsWeb) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _prerender();
    });
  }

  void _prerender() {
    if (!_canShareSlide) return;
    final slide = _slides()[_page];
    _png(slide, _context(context), View.of(context)).ignore();
  }

  String _fileName(String slide) => '${safeExportFilename(context.t.wrapped.fileName(year: widget.year, slide: slide))}.png';

  /// Runs [action] for the slide on show, starting its render before the
  /// first await, and tells the operator how it went. [work] says whether
  /// anything was shared, copied or saved, and what to tell the operator.
  Future<void> _run(String action, Future<({bool done, String? message})> Function(WrappedSlide slide, Future<Uint8List> png) work) async {
    if (!_canShareSlide || _busy) return;
    final t = context.t.wrapped;
    final slide = _slides()[_page];
    final png = _png(slide, _context(context), View.of(context));
    setState(() => _busy = true);
    String? message;
    try {
      final outcome = await work(slide, png);
      message = outcome.message;
      if (outcome.done) _services.track('wrapped_shared', {'year': widget.year, 'slide': slide.key, 'via': action});
    } on ImageClipboardException catch (e) {
      message = t.copyFailed;
      debugPrint('[wrapped] $action: $e');
    } on ImageExportRefused catch (e) {
      message = e.message;
      debugPrint('[wrapped] $action: ${e.cause}');
    } catch (e, st) {
      message = action == 'share' ? t.shareFailed : t.saveFailed(error: '$e');
      ErrorReportingService.report(e, st, context: 'wrapped:$action', told: mounted);
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (message != null) _messenger.currentState?.showSnackBar(haloSnackBar(message));
  }

  void _share() {
    // The iPad share sheet is a popover and needs an anchor.
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize ? null : box.localToGlobal(Offset.zero) & box.size;
    final text = context.t.wrapped.shareMessage(year: widget.year);
    final failed = context.t.wrapped.shareFailed;
    unawaited(
      _run('share', (slide, png) async {
        final shared = await shareImages([await png], [_fileName(slide.key)], origin: origin, text: text, failed: failed);
        return (done: shared, message: null);
      }),
    );
  }

  void _copy() {
    final copied = context.t.map.postcard.copied;
    unawaited(
      _run('copy', (slide, png) async {
        await copyImageToClipboard(png);
        return (done: true, message: copied);
      }),
    );
  }

  void _save({bool toPhotos = false}) {
    unawaited(
      _run('save', (slide, png) async {
        final saved = await saveImages([await png], [_fileName(slide.key)], toPhotos: toPhotos, reportAs: 'wrapped:save', told: () => mounted);
        return (done: saved != null, message: saved);
      }),
    );
  }

  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final slides = _slides();
    final slideContext = _context(context);
    final t = context.t;
    final postcard = t.map.postcard;
    final ios = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    final canShare = kIsWeb ? browserCanShareImages() : defaultTargetPlatform != TargetPlatform.linux;
    final buttonStyle = IconButton.styleFrom(
      foregroundColor: wrappedWhite,
      disabledForegroundColor: wrappedWhite.withValues(alpha: 0.4),
      hoverColor: wrappedWhite.withValues(alpha: 0.16),
      highlightColor: wrappedWhite.withValues(alpha: 0.24),
    );

    Widget action(IconData icon, String label, VoidCallback? onPressed) => IconButton(
      onPressed: _busy ? null : onPressed,
      icon: Icon(icon),
      // The label is for screen readers; the deck shows only icons.
      style: buttonStyle,
    ).withSemanticsLabel(label);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowDown): () => _goTo(_page + 1),
        const SingleActivator(LogicalKeyboardKey.pageDown): () => _goTo(_page + 1),
        const SingleActivator(LogicalKeyboardKey.space): () => _goTo(_page + 1),
        const SingleActivator(LogicalKeyboardKey.arrowUp): () => _goTo(_page - 1),
        const SingleActivator(LogicalKeyboardKey.pageUp): () => _goTo(_page - 1),
        const SingleActivator(LogicalKeyboardKey.space, shift: true): () => _goTo(_page - 1),
        const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.of(context).maybePop(),
      },
      child: Focus(
        focusNode: _focus,
        autofocus: true,
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: ScaffoldMessenger(
            key: _messenger,
            child: Scaffold(
              backgroundColor: IntroSlide.colors.last,
              body: Stack(
                children: [
                  MediaQuery.withNoTextScaling(
                    child: ScrollConfiguration(
                      // A mouse drags the deck like a finger does.
                      behavior: ScrollConfiguration.of(context).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
                      child: PageView.builder(
                        controller: _pages,
                        scrollDirection: Axis.vertical,
                        itemCount: slides.length,
                        onPageChanged: _onPageChanged,
                        itemBuilder: (context, index) {
                          final slide = slides[index];
                          Widget page = _SlidePage(
                            colors: slide.colors,
                            child: SlideTime(clock: index == _page ? _clock : _still, child: slide.build(slideContext, interactive: true)),
                          );
                          if (index == 0) {
                            page = ValueListenableBuilder<double>(
                              valueListenable: _lift,
                              builder: (context, lift, child) => Transform.translate(offset: Offset(0, -lift), child: child),
                              child: page,
                            );
                          }
                          return Listener(onPointerSignal: _onPointerSignal, child: page);
                        },
                      ),
                    ),
                  ),
                  if (_page > 0)
                    SafeArea(
                      child: Align(alignment: Alignment.topCenter, child: action(MdiIcons.chevronUp, t.wrapped.previous, () => _goTo(_page - 1))),
                    ),
                  if (_page < slides.length - 1)
                    SafeArea(
                      child: Align(alignment: Alignment.bottomCenter, child: action(MdiIcons.chevronDown, t.wrapped.next, () => _goTo(_page + 1))),
                    ),
                  SafeArea(
                    child: Padding(
                      // The macOS traffic lights sit in this corner, centered in a
                      // header-high band (MainFlutterWindow.swift), so the button
                      // goes below that band, lined up under them.
                      padding: isMacOSChromelessWindow && !MacOSFullScreenScope.of(context)
                          ? EdgeInsets.only(left: Space.md, top: Theme.of(context).appBarTheme.toolbarHeight ?? kToolbarHeight)
                          : EdgeInsets.zero,
                      child: Align(alignment: Alignment.topLeft, child: action(MdiIcons.close, t.wrapped.close, () => Navigator.of(context).maybePop())),
                    ),
                  ),
                  if (_canShareSlide)
                    SafeArea(
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (canShare) action(MdiIcons.shareVariant, postcard.share, _share),
                            action(MdiIcons.contentCopy, postcard.copy, _copy),
                            if (kIsWeb)
                              action(MdiIcons.download, postcard.download, _save)
                            else if (_photosSave)
                              PopupMenuButton<bool>(
                                enabled: !_busy,
                                style: buttonStyle,
                                icon: Icon(MdiIcons.contentSave),
                                onSelected: (toPhotos) => _save(toPhotos: toPhotos),
                                itemBuilder: (context) => [
                                  PopupMenuItem(value: true, child: Text(ios ? postcard.saveToPhotos : postcard.saveToGallery)),
                                  PopupMenuItem(value: false, child: Text(postcard.saveToFiles)),
                                ],
                              ).withSemanticsLabel(t.common.save)
                            else
                              action(MdiIcons.contentSave, postcard.save, _save),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension on Widget {
  Widget withSemanticsLabel(String label) => Semantics(
    label: label,
    button: true,
    child: ExcludeSemantics(child: this),
  );
}

/// A slide fit to the screen, its background carried on past the poster's
/// edges so a screen taller or wider than 9:16 shows no bands. The gradient
/// runs over the poster's own height, and solid color carries on above and
/// below it.
class _SlidePage extends StatelessWidget {
  final List<Color> colors;
  final Widget child;

  const _SlidePage({required this.colors, required this.child});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = math.min(constraints.maxWidth / slideWidth, constraints.maxHeight / slideHeight);
      final height = slideHeight * scale;
      final top = (constraints.maxHeight - height) / 2;
      return Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _BackgroundPainter(colors, top, height)),
          Center(
            child: SizedBox(
              width: slideWidth * scale,
              height: height,
              child: FittedBox(child: child),
            ),
          ),
        ],
      );
    },
  );
}

class _BackgroundPainter extends CustomPainter {
  final List<Color> colors;
  final double top;
  final double height;

  const _BackgroundPainter(this.colors, this.top, this.height);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = colors.last);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, top), Paint()..color = colors.first);
    final poster = Rect.fromLTWH(0, top, size.width, height);
    canvas.drawRect(poster, Paint()..shader = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors).createShader(poster));
  }

  @override
  bool shouldRepaint(_BackgroundPainter oldDelegate) => oldDelegate.colors != colors || oldDelegate.top != top || oldDelegate.height != height;
}
