// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The bottom chrome: status bar, notices, footer, number keys and the
// keyboard accessory, sized together by BottomChromeBudget so the logging
// fields always keep their room above the keyboard.

import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../home_navigation_rail.dart';
import '../home_quick_lookup.dart';

import '../../services/connectivity_service.dart';
import '../offline_indicator.dart';
import '../../services/peer/peer_service.dart';
import '../peers_dialog.dart';
import '../station_config_dialog.dart';
import '../station_panel.dart' show equipmentStatusLabel;
import '../station_panel_audio.dart' show AudioMixingRow;
import '../../services/bottom_chrome_squeezed.dart';

import '../../services/error_reporting_service.dart';
import '../../services/extensions/engine_load_monitor.dart';
import '../../services/cat/cat_service.dart';
import '../../services/cat/equipment.dart';
import '../../services/settings_service.dart';
import '../../services/status_bar_service.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../../config/navigation.dart';
import '../../services/halo_services.dart';
import 'bottom_chrome_budget.dart';
import 'home_rail_state.dart';
import '../extension_markdown_images.dart';

/// Paints the modal barrier over one piece of bottom chrome, and takes its
/// pointers, while a dimming route is up.
///
/// The chrome is drawn OUTSIDE the Navigator — it owns the bottom of the
/// window across every route — so a dialog's own barrier stops at the routes
/// and leaves a lit, pressable footer beside a dimmed window, where a tap
/// opens a second dialog behind the first. Modal means modal.
///
/// [modalBarrierIsVisible] is the app's existing answer to "is something
/// dimming the window?" (it also drives the macOS traffic-light mask), so this
/// and the window chrome cannot disagree about it, and
/// [modalBarrierIsDismissible] carries the top route's own answer, so a dialog
/// that refuses barrier dismissal is not dismissed from down here either. The
/// pop goes through [navigatorKey] because this is drawn above the Navigator
/// and has no Navigator of its own to ask.
///
/// **Never a [ModalBarrier] here**, tempting as it is — the widget whose job
/// this is brings a [BlockSemantics], which drops everything painted BEFORE
/// it, and [HomeRailShell] draws the chrome after the routes. Measured: with
/// one in this slot, opening a dialog left the window with two semantics nodes
/// and none of the dialog's own. So the barrier is hand-rolled, and it takes
/// the chrome out of the semantics tree by covering ITSELF ([ExcludeSemantics]
/// around the child) rather than by blocking what it does not own. That
/// exclusion is not tidiness: with accessibility on, Flutter web hangs a DOM
/// element off every node and that element takes the click before any hit test
/// runs, so a scrim that only absorbed pointers would be clicked through into
/// the bar underneath.
class _ChromeScrim extends StatelessWidget {
  final Widget child;

  const _ChromeScrim({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: modalBarrierIsVisible,
      builder: (context, scrimmed, child) => Stack(
        children: [
          ExcludeSemantics(excluding: scrimmed, child: child!),
          const Positioned.fill(child: _ChromeBarrier()),
        ],
      ),
      child: child,
    );
  }
}

/// The barrier's paint and its tap, while a dimming route is up, and nothing
/// otherwise — the part of [_ChromeScrim] that the notice band lays UNDER its
/// card rather than over it (`NoticeStack.backdrop`).
class _ChromeBarrier extends StatelessWidget {
  const _ChromeBarrier();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([modalBarrierIsVisible, modalBarrierIsDismissible]),
      builder: (context, _) => !modalBarrierIsVisible.value
          ? const SizedBox.shrink()
          : ExcludeSemantics(
              child: GestureDetector(
                // Opaque with no callback still absorbs, which is what a
                // non-dismissible barrier has to do: the chrome under it
                // must not take the tap either way.
                behavior: HitTestBehavior.opaque,
                onTap: modalBarrierIsDismissible.value ? () => navigatorKey.currentState?.maybePop() : null,
                child: ColoredBox(color: haloBarrierColor(context)),
              ),
            ),
    );
  }
}

/// Settings → Developer → Show idle metrics: the extension engine's idle
/// share over the last second, which moves as the operator types. Tapped, it
/// opens to the 1-, 10- and 60-second shares; the 10-second one is the share
/// the report to the backend is judged on ([EngineLoadMonitor.reportWindow]).
/// A developer-mode setting, so leaving developer mode hides it along with
/// the switch that turns it off.
///
/// Listens to [settings] itself, so a settings change rebuilds this and not
/// the whole bar.
class _IdleReadout extends StatefulWidget {
  final EngineLoadMonitor monitor;
  final SettingsService settings;

  const _IdleReadout({required this.monitor, required this.settings});

  @override
  State<_IdleReadout> createState() => _IdleReadoutState();
}

class _IdleReadoutState extends State<_IdleReadout> {
  static const _windows = [Duration(seconds: 1), EngineLoadMonitor.reportWindow, Duration(seconds: 60)];

  bool _expanded = false;

  int _percent(Duration window) => (widget.monitor.idle(window) * 100).round();

  /// Each share in its own colour, so an expanded line says which window is
  /// short of headroom.
  ///
  /// The warning states are also set heavier: the critical color is the
  /// lightest that still reads as red on the bar, at 3.78:1.
  static TextStyle? _style(HaloTokens tokens, int percent) {
    final color = percent <= 50 ? tokens['statusBar.critical'] : (percent <= 70 ? tokens['statusBar.warning'] : null);
    return color == null ? null : TextStyle(color: color, fontWeight: FontWeight.w600);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.settings,
    builder: (context, _) {
      if (!widget.settings.developerMode || !widget.settings.showIdleMetrics) return const SizedBox.shrink();
      final s = context.t.settings.developer;
      final tokens = HaloTokens.of(context);
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: Space.sm),
        child: Semantics(
          container: true,
          button: true,
          expanded: _expanded,
          child: InkResponse(
            onTap: () => setState(() => _expanded = !_expanded),
            child: OncePerSecond(
              builder: (context, _) {
                if (!_expanded) {
                  final percent = _percent(_windows.first);
                  return Text(s.idleMetricsReadout(percent: percent), style: _style(tokens, percent));
                }
                final shares = [for (final window in _windows) (seconds: window.inSeconds, percent: _percent(window))];
                return Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: s.idleMetricsAverages),
                      for (final (i, share) in shares.indexed) ...[
                        TextSpan(text: i == 0 ? ' ' : ' · '),
                        TextSpan(
                          text: s.idleMetricsWindow(seconds: share.seconds, percent: share.percent),
                          style: _style(tokens, share.percent),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      );
    },
  );
}

@visibleForTesting
class StatusBarOverlay extends StatefulWidget {
  final HaLoServices services;
  final Widget child;

  const StatusBarOverlay({super.key, required this.services, required this.child});

  @override
  State<StatusBarOverlay> createState() => _StatusBarOverlayState();
}

class _StatusBarOverlayState extends State<StatusBarOverlay> {
  /// What the last frame's budget gave way on, so the console gets one line
  /// per transition rather than one per frame — this rebuilds on every
  /// progress tick of a sync.
  String? _lastSqueeze;

  /// How long a message stays up over a virtual keyboard before the footer
  /// slides away again.
  ///
  /// The band is permanent everywhere else, but over a keyboard it is taking
  /// its height from the field being typed into, so there it earns its place
  /// only while it has something new to say. The item is NOT cleared — it is
  /// still in `StatusBarService` and comes straight back with the keyboard,
  /// so nothing is lost by having read it late.
  static const _keyboardLinger = Duration(seconds: 5);

  Timer? _lingerTimer;
  bool _lingering = false;

  /// Whether the footer's message list is open. Held HERE rather than inside
  /// [StatusBarFooter] because an open list is modal: it puts a scrim over the
  /// rest of the window, and the widget that draws that scrim is a sibling of
  /// the footer, not a descendant of it. (The permanent statuses open a menu
  /// of their own, which brings its own modality and needs none of this.)
  bool _footerExpanded = false;

  /// The item list as it was when the linger last restarted. Compared rather
  /// than counted: a progress bar refreshing on one key is activity that
  /// should hold the bar up, and so is a message replaced in place, neither
  /// of which changes the count.
  String? _itemSignature;

  /// What the two live statuses follow (see [_permaStatuses]). Held rather
  /// than merged in `build`, so the footer's builders keep one subscription
  /// instead of resubscribing on every rebuild of the chrome.
  late final Listenable _peerChanges = Listenable.merge([widget.services.peerService, widget.services.settings]);
  late final Listenable _radioChanges = Listenable.merge([widget.services.cat, widget.services.peerRemoteRadios]);
  late final Listenable _mixChanges = Listenable.merge([widget.services.cat, widget.services.settings]);

  @override
  void initState() {
    super.initState();
    widget.services.statusBar.addListener(_onStatusBarChanged);
    _itemSignature = _signatureOf(widget.services.statusBar);
  }

  @override
  void dispose() {
    widget.services.statusBar.removeListener(_onStatusBarChanged);
    _lingerTimer?.cancel();
    super.dispose();
  }

  /// The listener above and the two merges below are bound to the services
  /// this was mounted with, and nothing here re-binds them: a chrome handed a
  /// different graph would go on following the old one while rendering the
  /// new. The app mounts the chrome once, over one graph.
  @override
  void didUpdateWidget(StatusBarOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    assert(identical(oldWidget.services, widget.services), 'StatusBarOverlay follows the services it was mounted with');
  }

  /// Raises a message the bar has cut short as a notice, where all of it fits.
  ///
  /// Keyed by the message, so a second tap brings back the same notice rather
  /// than stacking a copy, and in front of any notice already up, since the
  /// operator asked for it. Not persisted: it repeats a message that is itself
  /// transient, and a copy of it in a later session's history would be
  /// a record of something that was never a notice. Its text is escaped, since
  /// a notice is markdown and a message is not: `*field-day*` would otherwise
  /// lose its asterisks to italics.
  static void _showFullMessage(StatusBarService statusBar, StatusBarItemData item) {
    final hasBoth = item.title != null && (item.text ?? '').isNotEmpty;
    statusBar.showNotice(
      key: 'footer:full:${item.key}',
      icon: item.icon,
      title: hasBoth ? item.title : null,
      text: _escapeMarkdown(hasBoth ? item.text! : item.title ?? item.text ?? ''),
      persist: false,
      front: true,
    );
  }

  /// Backslash-escapes every ASCII punctuation mark, which CommonMark allows
  /// on any of them, so plain text renders as written.
  static String _escapeMarkdown(String text) => text.replaceAllMapped(RegExp(r'[!-/:-@\[-`{-~]'), (m) => '\\${m[0]}');

  /// The permanent statuses, in the order they take the trailing edge of the
  /// bar.
  ///
  /// Built here rather than posted by whoever owns each state: this is the
  /// only place that can see them all, and their ORDER is a property of the
  /// bar. Connectivity comes first because it is the one that answers "why is
  /// nothing updating?".
  List<StatusBarPerma> _permaStatuses(BuildContext context, bool offline) {
    return [
      StatusBarPermaData(
        key: 'connectivity',
        icon: offline ? MdiIcons.cloudOff : MdiIcons.cloudCheck,
        text: offline ? context.t.offline.statusOffline : context.t.offline.statusOnline,
        onTap: () => showOfflineDetail(
          navigatorKey: navigatorKey,
          onRetry: widget.services.syncEngine.retryNow,
          nextAttemptAt: () => widget.services.syncEngine.nextAttemptAt,
        ),
      ),
      // Only once there is something to count, and only under the experiment
      // that publishes the Peers panel this opens: an operator who has never
      // linked a device is not told "0 devices" — the feature is one they do
      // not use — and a status whose action lands on a panel Settings is
      // hiding is worse than no status.
      //
      // A source: it follows both halves of the count — the linked devices,
      // which the service caches, and the live sessions, which change on
      // their own as a link comes up or drops — and the experiment, and the
      // footer resolves it under a builder of its own, so none of them
      // rebuilds the chrome.
      StatusBarPermaSource(
        changes: _peerChanges,
        resolve: (context) {
          if (!widget.services.settings.experimentEnabled('p2p') /* stored key, see experiments.yaml */ ) return null;
          final linked = widget.services.peerService.groupDeviceIds;
          if (linked.isEmpty) return null;
          final connected = linked.where(widget.services.peerService.hasSession).length;
          return StatusBarPermaData(
            key: 'peers',
            icon: MdiIcons.lanConnect,
            // The badge is the LIVE count and the line is both numbers: at a
            // glance the question is "is my other device reachable right
            // now", and the total is what makes a 0 mean something.
            badge: '$connected',
            // Nothing reaching anything is a true state worth showing — a
            // peer dropping off is exactly when the operator looks — but it
            // is not one to draw at full strength beside a live one.
            muted: connected == 0,
            text: context.t.settings.peers.statusPerma(connected: connected, linked: linked.length),
            onTap: () {
              final navigatorContext = navigatorKey.currentContext;
              if (navigatorContext == null) {
                // Two gestures deep — the menu opened, an entry chosen — so
                // a silent no-op is the operator's action disappearing.
                debugPrint('[status-bar] no navigator for the peers status');
                return;
              }
              showPeersDialog(navigatorContext, widget.services);
            },
          );
        },
      ),
      // Whatever drives the VFO, local rig or peer's: the bar is where
      // "is it talking to me" is answered, and a peer pick going blank
      // here is that question left unanswered for the one radio the
      // operator is actually working through.
      //
      // A source, because CatService notifies on every reading that moves
      // the VFO — several times a second while the rig is tuned — and a
      // peer's rig going away or coming back is peerRemoteRadios' news
      // alone, which CatService hears nothing of: the row would keep saying
      // "Not available" about a rig that is back.
      StatusBarPermaSource(
        changes: _radioChanges,
        resolve: (context) {
          final name = widget.services.radio1Name;
          if (name == null) return null;
          return StatusBarPermaData(
            key: 'radio1',
            icon: MdiIcons.cat,
            // Name AND state, in the Station panel's own words
            // ([equipmentStatusLabel]): the name alone answers "which
            // rig", which is the question the operator already knows the
            // answer to — "is it talking to me" is the one they open the
            // bar for.
            //
            // A peer's rig has no EquipmentState to label, and the
            // question is the same one anyway: whether it is there.
            text: switch (widget.services.cat.radio1) {
              LocalRadio(:final uuid) => '$name: ${equipmentStatusLabel(context, widget.services.cat.stateFor(uuid))}',
              _ => '$name: ${widget.services.radio1IsLive ? t.settings.station.statusConnected : t.settings.station.peerRadioNotAvailable}',
            },
            // Full strength only while it is up and well. Red when the
            // Station panel's connection row is: a failed connect, or a
            // connection that stopped answering or has a problem; dimmed
            // while connecting, dropped, or a peer away. The icon stays
            // either way, since a radio that vanished would read as none
            // configured.
            muted: !widget.services.radio1IsLive,
            alert: switch (widget.services.cat.radio1) {
              LocalRadio(:final uuid) => switch (widget.services.cat.stateFor(uuid)) {
                final state => state.status == EquipmentStatus.error || (state.status == EquipmentStatus.connected && (state.stale || state.problem != null)),
              },
              _ => false,
            },
            // The Radio control's own quick-access pane, not the full
            // Station Configuration page — the same one tapping the
            // logging row's Radio chip opens, so the two ways in do not
            // land somewhere different.
            onTap: () {
              final navigatorContext = navigatorKey.currentContext;
              if (navigatorContext == null) {
                // Two gestures deep — the menu opened, an entry chosen —
                // so a silent no-op here is the operator's action
                // disappearing. It means the chrome outlived the
                // navigator, which is worth knowing about.
                debugPrint('[status-bar] no navigator for the radio status');
                return;
              }
              showStationConfigDialog(navigatorContext, widget.services);
            },
          );
        },
      ),
      // Last, at the bar's right end: the audio mix, while any radio is heard, through this
      // computer or on its own speaker. Its menu line holds the mix's sliders, so a level is set without leaving the
      // log; the line itself opens Station Configuration, whose Audio row opens the mix and its devices.
      StatusBarPermaSource(
        changes: _mixChanges,
        resolve: (context) {
          final cat = widget.services.cat;
          if (!AudioMixingRow.onStatusBar(widget.services)) return null;
          final st = context.t.settings.station;
          final muted = AudioMixingRow.allMuted(cat);
          return StatusBarPermaData(
            key: 'audio',
            icon: muted ? MdiIcons.volumeOff : MdiIcons.volumeHigh,
            text: muted ? st.audioMixAllMuted : st.audioMixing,
            alert: muted,
            onTap: () {
              final navigatorContext = navigatorKey.currentContext;
              if (navigatorContext == null) {
                debugPrint('[status-bar] no navigator for the audio status');
                return;
              }
              showStationConfigDialog(navigatorContext, widget.services);
            },
            panel: (context) => ListenableBuilder(
              listenable: _mixChanges,
              builder: (context, _) => Column(
                mainAxisSize: MainAxisSize.min,
                children: AudioMixingRow.details(
                  context,
                  widget.services,
                  inset: const EdgeInsets.symmetric(horizontal: Space.md),
                  pickers: false,
                  balances: false,
                ),
              ),
            ),
          );
        },
      ),
    ];
  }

  String _signatureOf(StatusBarService statusBar) => statusBar.items.map((item) => '${item.key}@${item.updatedAt.microsecondsSinceEpoch}').join(',');

  /// Restarts the linger whenever the ITEMS changed. The service also
  /// notifies for notices, which have their own stack and must not hold the
  /// footer up.
  void _onStatusBarChanged() {
    final signature = _signatureOf(widget.services.statusBar);
    if (signature == _itemSignature) return;
    _itemSignature = signature;
    _lingerTimer?.cancel();
    _lingerTimer = Timer(_keyboardLinger, () {
      if (mounted) setState(() => _lingering = false);
    });
    if (_lingering) return;
    _lingering = true;
    // Marking this element dirty during a build is refused by the framework —
    // and the service DOES notify during one (see `DockHost`'s notice
    // plumbing). Deferring a frame there rather than relying on the
    // `ListenableBuilder` below to rebuild for us: it listens to the same
    // service, but only a notification that reaches it AFTER this one shows
    // the flag, and a message posted from inside a build that has already
    // passed this element would simply never appear. Same shape as
    // `HomeRailState._set`.
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
      return;
    }
    setState(() {});
  }

  /// Puts the message list away when this frame cannot show it — the band
  /// gone under a keyboard, the window too short to seat a footer, or the
  /// items down to the one that shows in full collapsed anyway.
  ///
  /// CLEARED, not masked. A flag left set behind a band that has gone away
  /// re-opens the list the moment the band returns — a scrim over the window
  /// the operator did not ask for and has no memory of asking for — and no
  /// gesture can correct it in the meantime, because the widget that would
  /// report the change is not on screen to be tapped.
  ///
  /// Deferred a frame because this is decided inside `build`.
  void _closeListIfUnopenable(bool listOpen, bool showFooter) {
    if (!_footerExpanded || (listOpen && showFooter)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _footerExpanded) setState(() => _footerExpanded = false);
    });
  }

  /// Says out loud that the window could not seat all of the bottom chrome.
  ///
  /// Nothing else would: the pieces are simply absent, at the one moment the
  /// operator is looking at a field rather than at the chrome, and the setting
  /// that publishes the numbers row still reads ON. Reported from a post-frame
  /// callback because this is decided inside `build`, and reporting there is a
  /// side effect during layout.
  void _reportSqueeze(BottomChromeBudget bottom) {
    final gave = [if (!bottom.showFooter) 'the status footer', if (!bottom.showNumbersRow) 'the numbers row', if (!bottom.seatsNotice) 'a readable notice'];
    final detail = gave.isEmpty ? null : gave.join(' and ');
    if (detail == _lastSqueeze) return;
    _lastSqueeze = detail;
    if (detail == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ErrorReportingService.report(BottomChromeSqueezed('no room above the keyboard for $detail'), StackTrace.current, context: 'bottom-chrome');
    });
  }

  @override
  Widget build(BuildContext context) {
    // The offline state is a Stream rather than a Listenable, and it belongs
    // OUTSIDE the merged listenable below for a reason the budget makes
    // load-bearing: the indicator opens the footer on its own, so a change to
    // it changes how the bottom of the window is divided up, and a stale read
    // here would hand the notice room the footer has already taken.
    return StreamBuilder<bool>(
      stream: ConnectivityService.offlineChanges,
      initialData: ConnectivityService.isOffline,
      builder: (context, offlineSnapshot) => _buildChrome(context, offlineSnapshot.data ?? false),
    );
  }

  Widget _buildChrome(BuildContext context, bool offline) {
    return ListenableBuilder(
      // All three, because the budget below has to see the numbers row and the
      // home layer: whether a row is published and whether Quick Lookup is on
      // screen both change how much room the notice and the footer get, and
      // listening only to the status bar would leave that stale.
      listenable: Listenable.merge([
        widget.services.statusBar,
        widget.services.keyboardAccessory,
        homeRail,
        widget.services.kiosk,
        // The open list's scrim stands down while a dialog is up — see it.
        modalBarrierIsVisible,
        // NOT the CAT or peer services. The two statuses that read them
        // follow them on their own (see [_permaStatuses]), and nothing the
        // budget below decides depends on them — a radio reporting a reading
        // several times a second while it is tuned must not rebuild the
        // chrome and the rail for a glyph that does not change.
      ]),
      builder: (context, _) {
        final statusBar = widget.services.statusBar;
        final items = [
          for (final item in statusBar.items)
            StatusBarItemData(
              key: item.key,
              icon: item.icon,
              title: item.title,
              text: item.text,
              progressValue: item.progressValue,
              isIndeterminateProgress: item.isIndeterminateProgress,
              warning: item.warning,
            ),
        ];
        final notices = [
          for (final notice in statusBar.activeNotices)
            if (notice.inKiosk || !widget.services.kiosk.active)
              StatusBarNoticeData(
                key: notice.key,
                icon: notice.icon,
                title: notice.title,
                text: notice.text,
                actions: [
                  // None for someone who may only look.
                  if (widget.services.kiosk.lock?.canLog ?? true)
                    for (final action in notice.actions) StatusBarActionData(label: action.label, onTap: action.onTap, primary: action.primary),
                ],
                createdAt: notice.createdAt,
                images: extensionImagesFor(widget.services.extensions, notice.extensionKey),
                origin: notice.extensionKey == null ? null : widget.services.extensions.originLineFor(notice.extensionKey),
                card: notice.card,
              ),
        ];

        // This widget owns the bottom of the window while the on-screen
        // keyboard is up — it both RESERVES the keyboard's height and CONSUMES
        // the inset, and the two have to go together.
        //
        // Reserving: this Column's bottom edge is the WINDOW's
        // bottom edge and anything placed there is behind the keyboard. The
        // footer is chrome the operator needs precisely while typing (a
        // sync's progress,
        // a command's output), so instead the keyboard's height is held back
        // below the footer and the footer rides above it. The strip is painted
        // in the app-bar colour — the one the footer and the mobile numbers row
        // already use — so the chrome reads as continuing behind the keyboard
        // instead of flashing a gap during its animation.
        //
        // Consuming: everything below this point must NOT reserve the keyboard
        // again. `removeViewInsets` is what makes that true by construction
        // rather than by asking each descendant to remember. Without it the
        // inset is still in the MediaQuery the routes read, so every stock
        // `Scaffold` (only Home and Operation opt out of resizing) shrinks its
        // own body a second time, and anything padding by `viewInsets.bottom`
        // double-pads — measured as a form squeezed to a third of its height
        // with a keyboard-tall blank band above the keyboard.
        //
        // The two consumers that legitimately still need to know the keyboard
        // is up read the raw `FlutterView` instead (`virtualKeyboardIsUp`,
        // `LoggingControls._bottomReserve`), which this cannot and should not
        // hide from them.
        //
        // Not gated on platform: a desktop window simply reports no bottom
        // inset, while mobile WEB does report one (and the Home Scaffold opts
        // out of resizing there too, so nothing else would hold it back). An
        // iPad's hardware-keyboard accessory bar reports a small one, and
        // reserving for that is right as well — it obscures the bottom exactly
        // like a keyboard does, just less of it.
        final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

        // How much of the window the chrome below the app may take, divided
        // between the two pieces that can grow. If everything down here
        // sized itself against the WHOLE window independently — the notice at
        // 40% of it, the expanded footer at another 40%, the numbers row at
        // whatever it is — their sum could exceed the strip they share and
        // the Column would overflow, crushing the app to nothing. Capping
        // one piece just moves the overflow to the next; the
        // sum is the thing that has to be bounded, so it is worked out once,
        // here, by the only widget that can see all of them.
        // Over a virtual keyboard the footer is transient: it rises above the
        // keyboard for a new message and slides back under it once that has
        // been read (see [_keyboardLinger]). Everywhere else — every desktop
        // window, and a phone with the keyboard down — the band is permanent,
        // so the bottom edge of the app does not move as messages come and go.
        //
        // Under the keyboard the band stays exactly as it rests with the
        // keyboard down, and the keyboard covers it ([_UnderKeyboard]). So it
        // never moves while the keyboard does: the app above slides with the
        // keyboard and lands on the band in one motion. A band that collapsed
        // under the keyboard instead would have to grow back once it was
        // gone, and the app would reach the window's edge first and then be
        // pushed back up.
        final keyboardUp = keyboardInset > 0;
        final footerHidden = keyboardUp && !_lingering;
        // The footer refuses to expand a list of one — a single message shows
        // in full collapsed — so the scrim has to answer to the same rule or
        // it outlives what it covers: dismiss one of two open messages and the
        // band snaps shut while a full-window barrier stays painted over a
        // window with nothing modal in it.
        final listOpen = _footerExpanded && !footerHidden && items.length > 1;
        final footerItems = items;
        final perma = _permaStatuses(context, offline);

        final accessory = widget.services.keyboardAccessory.value;
        // Half-folded, the row stretches over the whole strip between the
        // keyboard and the fold, so the fields above it end at the fold. Zero
        // strip everywhere else.
        final numbersRowHeight = math.max(NumberKeys.heightOf(context), stripBelowFoldOf(context));
        // Under the keyboard the band takes only what the keyboard leaves of
        // it: nothing once the keyboard is past it, a sliver at either end of
        // a slide. It rests there in the window's own safe area
        // ([_UnderKeyboard]), which the keyboard has taken out of this
        // MediaQuery, so it is measured as [StatusBarFooter.drawnHeightOf]
        // would with that strip — on a foldable's display a few points over,
        // which leaves a gap above the band for those frames, never an
        // overflow.
        final restingFooter =
            StatusBarFooter.collapsedHeightOf(context) +
            (StatusBarFooter.reachesBottomEdgeOf(context) && footerItems.isEmpty ? 0 : MediaQuery.viewPaddingOf(context).bottom);
        final uncoveredFooter = math.max(0.0, restingFooter - keyboardInset);
        final hasStatusItems = footerHidden || !keyboardUp || footerItems.isNotEmpty || perma.isNotEmpty;
        final bottom = BottomChromeBudget.of(
          windowHeight: MediaQuery.sizeOf(context).height,
          keyboardInset: keyboardInset,
          hasNumbersRow: accessory != null,
          hasStatusItems: hasStatusItems,
          numbersRowHeight: numbersRowHeight,
          // The band's own safe area is part of what a drawn footer takes:
          // it holds the home indicator for the whole window (see
          // [footerHoldsBottomInset]), so a charge of the bar alone leaves
          // the notice and the expanded list a strip of an iPhone that is
          // already spent. Zero for a band risen above the keyboard; under
          // it, the band rests in its own safe area, which is in
          // `uncoveredFooter`.
          // Charged at the lifted height the moment a message arrives,
          // though the bar takes [StatusBarFooter.liftDuration] to get
          // there: a budget that followed the animation would rebuild the
          // whole chrome on every frame of it. Under the keyboard, only what
          // the keyboard leaves of it: charged in full there, a keyboard that
          // leaves no room for it drops it, and it grows back in from nothing
          // once the keyboard has gone.
          footerHeight: footerHidden ? uncoveredFooter : StatusBarFooter.drawnHeightOf(context, hasMessage: footerItems.isNotEmpty),
          // Quick Lookup is chrome for the home layer and nothing else, so it
          // is charged exactly while that layer is showing — a view that owns
          // the window replaces it, and charging for it there would take the
          // room from the notice for a bar that is not on screen. Home draws
          // it itself; what is reserved here is the room it needs.
          //
          // The bar alone, with no safe area added: the home indicator's strip
          // belongs to whoever is drawn over it, and that is the footer
          // whenever there IS a strip to hold (see [footerHoldsBottomInset] —
          // it is the keyboard that takes the strip otherwise, and then the
          // safe area is zero anyway).
          homeChromeHeight: homeRail.homeChromeShowing && !widget.services.kiosk.active ? HomeQuickLookup.heightOf(context) : 0,
          // One readable notice, floored the way the footer floors its own
          // expanded cap: the notice is the surface ErrorPolicy raises to, and
          // a share-of-what-is-left that works out to a few points renders the
          // error as a sliver nobody can read and nothing logs.
          noticeFloor: NoticeStack.minHeightOf(context),
        );
        _reportSqueeze(bottom);
        _closeListIfUnopenable(listOpen, bottom.showFooter);

        // A drawn footer paints over the bottom safe area and holds it with a
        // `SafeArea` of its own, so nothing ABOVE it may reserve that strip a
        // second time — a view that does leaves a band of its own background
        // between its last row and the footer. Whether the footer is DRAWN is
        // the whole condition: the widget holds the strip from outside its own
        // switcher, so an empty band still covers it and the two cannot
        // disagree for a frame. Passed to the shell rather than applied here
        // because the rail is the shell's child, not the routes': Quick Lookup
        // and the rail's Settings cap sit side by side across the foot of the
        // home layer and have to answer to this together.
        final footerHoldsBottomInset = bottom.showFooter;

        // The rail runs the full height beside this whole strip, so a status
        // item shortens the views and never the navigation.
        return MediaQuery.removeViewInsets(
          context: context,
          removeBottom: true,
          child: HomeRailShell(
            services: widget.services,
            routes: widget.child,
            bottomInsetHeldByChrome: footerHoldsBottomInset,
            // An open list is modal: the operator opened it to read it, and a
            // tap anywhere else means "put it away" rather than whatever that
            // spot would otherwise do. Painted, not invisible — a window that
            // silently eats one tap is worse than one that says why.
            // Nothing while a dialog is up. This layer is drawn ABOVE the
            // routes — dialogs included — so a list left holding it would
            // paint over the very dialog its own row just opened. The dialog
            // is the modal thing at that point, its own barrier covers the
            // window, and `_ChromeScrim` covers the bar; the list's scrim
            // comes back when it closes.
            scrim: listOpen && bottom.showFooter && !modalBarrierIsVisible.value
                // A real [ModalBarrier], and here it is the right widget where
                // in the chrome band it is the wrong one: the BlockSemantics
                // it brings drops what was painted BEFORE it, which inside
                // this Stack is the routes and the rail — exactly what it
                // covers — and leaves the band below untouched. That block is
                // load-bearing: with accessibility on, Flutter web hangs a DOM
                // element off every node and that element takes the click
                // before any hit test runs, so a scrim that only absorbed
                // POINTERS would be clicked straight through.
                // Shielded: on the web a map under the scrim would otherwise
                // take the tap that puts the list away.
                ? PlatformViewShield(
                    child: ModalBarrier(color: haloBarrierColor(context), dismissible: true, onDismiss: () => setState(() => _footerExpanded = false)),
                  )
                : null,
            // Keyed by what each holds, so the footer keeps its element as a
            // notice comes and goes above it: mounted afresh, it loses every
            // animation in flight (its lift off the home indicator lands in
            // one frame).
            chrome: [
              // The band dims with the window and a tap on it does what a tap
              // on the dialog's barrier does, but the CARD is never scrimmed,
              // unlike the footer below. A notice is what ErrorPolicy raises
              // to, often about the very dialog that is open; dimmed and dead,
              // it is a message the operator can read and cannot put away
              // until the dialog closes. Its actions stay live too: one that
              // opens something pushes it over the dialog, not behind it.
              if (notices.isNotEmpty)
                NoticeStack(
                  key: const ValueKey(NoticeStack),
                  backdrop: const _ChromeBarrier(),
                  notices: notices,
                  onDismiss: statusBar.dismissNotice,
                  maxHeight: bottom.noticeMax,
                  dismissLabel: context.t.common.dismiss,
                ),
              // Modal means modal for the footer. Its rows open dialogs of
              // their own (the full message, peers, station config), so a lit,
              // pressable footer beside a dimmed window stacks a second dialog
              // on the first from a strip that looks like part of the window
              // the dialog is meant to be holding.
              if (bottom.showFooter)
                _ChromeScrim(
                  key: const ValueKey(StatusBarFooter),
                  child: _UnderKeyboard(
                    keyboard: keyboardInset,
                    over: keyboardUp && !footerHidden,
                    restingBottom: MediaQuery.viewPaddingOf(context).bottom,
                    child: StatusBarFooter(
                      items: footerItems,
                      perma: perma,
                      trailing: _IdleReadout(monitor: widget.services.extensions.engineLoad, settings: widget.services.settings),
                      // Above the keyboard the band is borrowed space, held
                      // only for something to say.
                      showWhenEmpty: !keyboardUp || footerHidden,
                      // See [_closeListIfUnopenable]: the flag behind this is
                      // cleared rather than masked, so a list the band took away
                      // does not come back by itself when the band does.
                      expanded: listOpen,
                      onExpandedChanged: (expanded) => setState(() => _footerExpanded = expanded),
                      onDismiss: statusBar.clear,
                      onShowFull: (item) => _showFullMessage(statusBar, item),
                      maxExpandedHeight: bottom.footerMax,
                      dismissLabel: context.t.common.dismiss,
                    ),
                  ),
                ),
            ],
            keyboard: [
              // The mobile numbers row, published by whichever field has focus
              // (KeyboardAccessoryController). Drawn HERE, below the footer and
              // directly on the keyboard: it reads as an extension of the
              // keyboard, so nothing may come between the two — and the footer
              // is status, which belongs above both. A route cannot achieve
              // that order itself, since the footer is one level up from it.
              //
              // Read straight off the controller rather than through a nested
              // builder: this whole subtree already rebuilds when it changes
              // (see the merged listenable above), and the budget must be
              // computed from the SAME value this renders — a nested builder
              // could show a row the budget above had not accounted for.
              if (accessory != null && bottom.showNumbersRow)
                NumberKeys(
                  height: numbersRowHeight,
                  onKey: accessory.onKey,
                  extraKey: accessory.extraKey,
                  vibrate: accessory.vibrate,
                  backgroundColor: Color(accessory.backgroundColor),
                  foregroundColor: Color(accessory.foregroundColor),
                ),
              if (keyboardInset > 0)
                SizedBox(
                  width: double.infinity,
                  height: keyboardInset,
                  child: ColoredBox(color: HaloTokens.of(context)['statusBar.background']),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// The status footer as it rests with the keyboard down, wherever the keyboard
/// is: laid out in the window's own bottom safe area ([restingBottom], which
/// the keyboard's inset otherwise takes out of the MediaQuery), with the part
/// the keyboard covers taken off its bottom. The band stands still and the
/// keyboard slides over it, so the app above ends at whichever of the two is
/// taller.
///
/// [over] lifts the band out from under a keyboard that is up, easing it there
/// and back: that is a message arriving or going, not the keyboard moving.
/// Above the keyboard, and on its way under, the band takes the MediaQuery it
/// is given, whose safe area the keyboard has already taken.
class _UnderKeyboard extends StatelessWidget {
  static const _rise = Duration(milliseconds: 200);

  final double keyboard;
  final bool over;
  final double restingBottom;
  final Widget child;

  const _UnderKeyboard({required this.keyboard, required this.over, required this.restingBottom, required this.child});

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final resting = media.copyWith(
      padding: media.padding.copyWith(bottom: restingBottom),
      viewPadding: media.viewPadding.copyWith(bottom: restingBottom),
    );
    // The same widgets in every state: remounted, the footer would lose its
    // own animations in flight. Its semantics stay put under the keyboard as
    // well; the footer keeps one node on purpose (see [StatusBarFooter]'s
    // build), and one that came and went with the keyboard would churn the
    // semantics tree exactly while a field has the focus.
    return TweenAnimationBuilder<double>(
      tween: Tween(end: over ? 0 : 1),
      duration: _rise,
      curve: Curves.fastOutSlowIn,
      // The resting safe area only once the band is all the way under: on its
      // way there it is still the band above the keyboard, and the window's
      // whole strip arriving on its first frame would stand it that much
      // taller for a moment (48pt of Android's three-button bar).
      builder: (context, covered, child) => _Covered(
        cover: keyboard * covered,
        child: MediaQuery(data: covered == 1 ? resting : media, child: child!),
      ),
      child: child,
    );
  }
}

/// Lays [child] out as offered and takes [cover] off its bottom: the height it
/// claims, the part of it painted, and the part that takes a tap.
class _Covered extends SingleChildRenderObjectWidget {
  final double cover;

  const _Covered({required this.cover, required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderCovered(cover);

  @override
  void updateRenderObject(BuildContext context, _RenderCovered renderObject) => renderObject.cover = cover;
}

class _RenderCovered extends RenderProxyBox {
  _RenderCovered(this._cover);

  double _cover;
  set cover(double value) {
    if (value == _cover) return;
    _cover = value;
    markNeedsLayout();
  }

  final _clip = LayerHandle<ClipRectLayer>();

  Size _uncovered(Size child) => Size(child.width, math.max(0, child.height - _cover));

  @override
  void performLayout() {
    child!.layout(constraints, parentUsesSize: true);
    size = constraints.constrain(_uncovered(child!.size));
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.constrain(_uncovered(child!.getDryLayout(constraints)));

  @override
  double computeMinIntrinsicHeight(double width) => math.max(0, super.computeMinIntrinsicHeight(width) - _cover);

  @override
  double computeMaxIntrinsicHeight(double width) => math.max(0, super.computeMaxIntrinsicHeight(width) - _cover);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (size.isEmpty) {
      _clip.layer = null;
      return;
    }
    _clip.layer = context.pushClipRect(needsCompositing, offset, Offset.zero & size, super.paint, oldLayer: _clip.layer);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) => size.contains(position) && super.hitTest(result, position: position);

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }
}
