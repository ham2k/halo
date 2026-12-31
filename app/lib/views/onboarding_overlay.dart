// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// First-run onboarding: the release overlay's look — full-bleed
// release photo, brand mark, credits — but the bottom band walks the
// app-polo onboarding steps (Welcome → Callsign → Activities → Data &
// Privacy) instead of showing release notes. Two steps are HaLo's own: Cloud
// Sync, just before Data & Privacy; and, between Welcome and Callsign and
// only when another Ham2K logger is installed on the device, an offer to
// link straight across to its account. Linking an account, from there or
// from the Callsign step, goes on through Callsign (the account's call
// filled in), Activities and Data & Privacy — settings stay on the device,
// so the account has none of its answers — and passes over Cloud Sync when
// sync is already on. With `syncOnly` the overlay is the
// Cloud Sync step alone, asked once of an onboarded install whose sync is off
// with no recorded choice (SettingsService.cloudSyncPromptDue). Shown by
// `_OnboardingGate` in
// main.dart whenever the default profile has NEVER had a callsign set
// (undefined — an explicit '' from a previous Skip counts as set, see
// SettingsService.defaultProfileCallsignDefined). Both Skip and Done write
// the callsign (possibly '') so the overlay never re-triggers.

import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../config/release_notes.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../config/navigation.dart';
import '../services/halo_services.dart';
import '../services/error_reporting_service.dart';
import '../services/extensions/extension_catalog_migration.dart' show settleOnboardingExtensions;
import '../services/settings_service.dart';
import '../services/sibling_apps_service.dart';
import '../tools/sync_account_identity.dart' show syncAccountCall;
import 'tester_overlay.dart' show testerOverlayCovering;
import 'settings_view.dart';
import 'switch_accounts_dialog.dart';
import 'release_overlay.dart' show overlayCreditsStyle, overlayVersionHeader, ReleasePhoto;

// Matches release_overlay.dart's fixed light-panel palette — this overlay
// also sits over a photo and never follows dark mode.
const _photoFallbackColor = Color(0xFFBCE9FF);
const _bandColor = Colors.white;
// The Welcome step keeps the band small and translucent (the photo is the
// star); Continue animates to the taller, more opaque working state, same
// collapsed/expanded band language as the release overlay.
const _bandOpacityCollapsed = 0.55;
const _bandOpacityExpanded = 0.85;
const _bandHeightFactorExpanded = 0.55;
const _bandAnimationDuration = Duration(milliseconds: 250);

/// The expanded band never renders shorter than this — on windows too short
/// to give it (an iPad landscape with the virtual keyboard up), the band
/// grows toward — and if needed past — the photo and logo, which simply
/// slide under it: the controls win.
const _bandMinExpandedHeight = 360.0;

/// Below this available height the brand mark shrinks.
const _compactHeightThreshold = 540.0;

enum _OnboardingStep { welcome, foundSibling, callsign, linkAccount, activities, sync, consent }

/// Pins the light theme, and does nothing else.
///
/// The pin is HERE, above the content's own State, rather than inside it —
/// and that placement is the guarantee, not a style choice. A State whose
/// `build` creates the pin has a `context` that is an ANCESTOR of it, so
/// every method on that class resolves the app's ambient brightness instead:
/// in dark mode, dark-mode colors painted onto this deliberately white band,
/// silently, with the light-mode case still perfectly correct. Splitting the
/// pin out means the content's `State.context` sits BELOW it and there is no
/// wrong context left in scope to reach for.
class OnboardingOverlayView extends StatelessWidget {
  final HaLoServices services;

  /// The release entry providing the background photo — the same imagery
  /// the release overlay uses (null falls back to a plain color).
  final ReleaseNotesEntry? release;

  final VoidCallback onDone;

  /// Shows only the Cloud Sync step, with Not now in place of Back and
  /// Continue as the exit.
  final bool syncOnly;

  const OnboardingOverlayView({super.key, required this.services, required this.release, required this.onDone, this.syncOnly = false});

  @override
  Widget build(BuildContext context) {
    // Theme.of BELOW this wrapper, never a bare buildHaLoTheme() read: only
    // Theme.of resolves text geometry (release_overlay.dart documents the
    // null-fontSize trap).
    return Theme(
      data: buildHaLoTheme(Brightness.light),
      child: _OnboardingContent(services: services, release: release, onDone: onDone, syncOnly: syncOnly),
    );
  }
}

class _OnboardingContent extends StatefulWidget {
  final HaLoServices services;
  final ReleaseNotesEntry? release;
  final VoidCallback onDone;
  final bool syncOnly;

  const _OnboardingContent({required this.services, required this.release, required this.onDone, required this.syncOnly});

  @override
  State<_OnboardingContent> createState() => _OnboardingContentState();
}

class _OnboardingContentState extends State<_OnboardingContent> {
  var _step = _OnboardingStep.welcome;

  /// Whether the last step change moved forward — steers the slide
  /// transition's direction (forward: new step enters from the right).
  var _movedForward = true;
  final _callsignController = TextEditingController();

  /// Navigation is ignored while a slide is in flight: reversing
  /// mid-transition would give AnimatedSwitcher an outgoing entry with the
  /// SAME key as the incoming one, and both would classify as incoming in
  /// the transition builder — two copies of the step sliding over each
  /// other.
  bool _navLocked = false;
  Timer? _navLockTimer;

  /// True from the moment Done is tapped until the overlay dismisses —
  /// swaps the consent step's body/buttons for a wait state:
  /// call-notes' data file and any just-enabled extension's own data file
  /// (POTA/SOTA parks/summits) may still be downloading, and letting the
  /// user in before they land means the app looks broken (empty lookups,
  /// no nearby suggestions) rather than still setting up. The sync-only
  /// question uses it just to disable its buttons while sync turns on.
  bool _finishingSetup = false;

  /// The other Ham2K loggers on this device, asked for once on mount; empty
  /// until the answer lands and everywhere it will never come (web,
  /// desktop). Non-empty is what gates the [_OnboardingStep.foundSibling]
  /// step — Welcome goes straight to Callsign otherwise, the flow unchanged.
  List<SiblingApp> _siblings = const [];

  /// The sibling the link-account step should start on, when it was entered
  /// from the found-sibling step rather than the callsign question; and the
  /// step Back from the pane's menu returns to, which is whichever asked.
  SiblingApp? _linkSibling;
  _OnboardingStep _linkReturnStep = _OnboardingStep.callsign;

  /// Once linked, the found-sibling step is passed over both ways: its offer
  /// is a second link, which would count the QSOs the first pulled in as
  /// this device's own (see [_hadLocalQsos]).
  bool get _offerSiblings => _siblings.isNotEmpty && !_linked;

  void _afterWelcome() => _goTo(_offerSiblings ? _OnboardingStep.foundSibling : _OnboardingStep.callsign);

  void _goTo(_OnboardingStep step) {
    if (_navLocked || step == _step) return;
    _navLocked = true;
    _navLockTimer = Timer(_bandAnimationDuration, () => _navLocked = false);
    setState(() {
      _movedForward = step.index > _step.index;
      _step = step;
    });
  }

  /// Enter anywhere acts like the step's primary button (Continue/Next/
  /// Done). A HardwareKeyboard handler — the same app-level hook main.dart
  /// uses for the zoom keys — rather than a focus-chain shortcut, because
  /// most steps have no focusable field and primary focus stays on the
  /// route scope beneath this modal overlay. Returning true also stops the
  /// event from reaching the callsign field's IME, so onSubmitted (kept for
  /// the mobile soft keyboard) can't double-fire.
  bool _handleKeyEvent(KeyEvent event) {
    // HardwareKeyboard handlers dispatch ahead of the focus tree, so the
    // tester overlay covering this flow (fresh installs — it mounts on top,
    // see main.dart's gate nesting) can't swallow Enter before it lands
    // here; without this stand-down one keystroke would dismiss that
    // overlay AND advance this flow.
    if (testerOverlayCovering.value) return false;
    if (event is! KeyDownEvent) return false;
    final key = event.logicalKey;
    if (key != LogicalKeyboardKey.enter && key != LogicalKeyboardKey.numpadEnter) return false;
    _primaryAction();
    return true;
  }

  void _primaryAction() {
    switch (_step) {
      case _OnboardingStep.welcome:
        _afterWelcome();
      case _OnboardingStep.foundSibling:
        _goTo(_OnboardingStep.callsign);
      case _OnboardingStep.callsign:
        _nextFromCallsign();
      case _OnboardingStep.linkAccount:
        break;
      case _OnboardingStep.activities:
        _goTo(_syncAnswered ? _OnboardingStep.consent : _OnboardingStep.sync);
      case _OnboardingStep.sync:
        widget.syncOnly ? _answerSyncPrompt() : _goTo(_OnboardingStep.consent);
      case _OnboardingStep.consent:
        _finish();
    }
  }

  // app-polo's onboarding defaults: POTA pre-checked, the rest off;
  // usage-data consent pre-checked, operation-data off.
  bool _pota = true;
  bool _sota = false;
  bool _wwff = false;
  bool _consentAppData = true;
  bool _consentOpData = false;

  /// Seeded from the setting, never a default of its own:
  /// [SettingsService.seedSyncEnabledDefault] has already decided it for
  /// this install (on for a new one, off in a dev data sandbox). Asked on its
  /// own, the setting is off by definition, and the question starts on — as
  /// a new install's does.
  late bool _sync;

  /// Whether this is the install's first onboarding rather than a DEVONBOARD
  /// replay over an install already in use — decided as it opens, before the
  /// callsign step answers it.
  late final bool _firstRun;

  @override
  void initState() {
    super.initState();
    _firstRun = !widget.services.settings.defaultProfileCallsignDefined;
    // Seed from any values already saved in settings, so a re-shown flow (a
    // DEVONBOARD preview, or onboarding reached with a callsign/activities
    // already set) reflects the current state instead of resetting to the
    // first-run defaults above. Unset values keep those defaults.
    final settings = widget.services.settings;
    final call = settings.activeProfile.operatorCall;
    _callsignController.value = TextEditingValue(
      text: call,
      selection: TextSelection.collapsed(offset: call.length),
    );
    final overrides = settings.extensionOverrides;
    final extensions = widget.services.extensions;
    _pota = overrides[extensions.offeredKeyFor('pota')] ?? overrides['pota'] ?? _pota;
    _sota = overrides[extensions.offeredKeyFor('sota')] ?? overrides['sota'] ?? _sota;
    _wwff = overrides[extensions.offeredKeyFor('wwff')] ?? overrides['wwff'] ?? _wwff;
    _consentAppData = (settings.settingValue(SettingsService.privacyGroup, 'consentAppData') as bool?) ?? _consentAppData;
    _consentOpData = (settings.settingValue(SettingsService.privacyGroup, 'consentOpData') as bool?) ?? _consentOpData;
    _sync = widget.syncOnly || settings.syncEnabled;
    if (widget.syncOnly) _step = _OnboardingStep.sync;

    // Drop whatever held focus beneath the overlay (a DEVONBOARD re-show
    // can arrive over a focused call field, whose own Enter shortcut would
    // fire alongside _handleKeyEvent) — matches first-run conditions, where
    // nothing is focused yet.
    FocusManager.instance.primaryFocus?.unfocus();
    HardwareKeyboard.instance.addHandler(_handleKeyEvent);
    unawaited(_findSiblings());
  }

  Future<void> _findSiblings() async {
    final found = await widget.services.siblingApps.list();
    if (!mounted || found.isEmpty) return;
    setState(() => _siblings = found);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleKeyEvent);
    _navLockTimer?.cancel();
    _callsignController.dispose();
    super.dispose();
  }

  /// Skip (from Welcome): mark the callsign as explicitly empty — but only
  /// when it was never answered, so a DEVONBOARD preview (or a Back after
  /// the callsign step already wrote a value) can't wipe a real callsign —
  /// and finish.
  Future<void> _skip() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!widget.services.settings.defaultProfileCallsignDefined) {
      await widget.services.settings.setProfileOperatorCall(SettingsService.defaultProfileId, '');
    }
    // Answered now, so the shipped extensions on by default are due.
    unawaited(settleOnboardingExtensions(widget.services.extensions, firstRun: _firstRun));
    if (_linked) _openSyncForLocalQsos();
    widget.onDone();
  }

  Future<void> _nextFromCallsign() async {
    final value = _callsignController.text.trim().toUpperCase();
    // app-polo's easter egg: typing DEVMODE (or KONAMI) turns on developer
    // mode instead of advancing.
    if (value == 'DEVMODE' || value == 'KONAMI') {
      await widget.services.settings.setDeveloperMode(true);
      _callsignController.clear();
      return;
    }

    final keyboardIsOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    if (keyboardIsOpen) {
      FocusManager.instance.primaryFocus?.unfocus();
    }

    try {
      // Written even when empty — that's what marks onboarding as answered
      // (see defaultProfileCallsignDefined). Goes through HaLoServices so
      // sync credentials pick the callsign up too.
      await widget.services.setOperatorCall(value);
      // The moment onboarding counts as answered, the remaining steps'
      // current (default) choices are persisted too — abandoning the app
      // mid-flow must not leave them unwritten, since onboarding never
      // re-offers. Done overwrites them with the final toggles.
      await _persistChoices();
    } catch (e, st) {
      // The profile write happens first inside setOperatorCall; a keychain
      // or extension-bridge failure seeding sync credentials must not
      // strand the user on this step (credentials re-seed at next boot).
      debugPrint('[onboarding] persisting callsign step failed: $e');
      ErrorReportingService.report(e, st, context: 'onboarding:persist-callsign-step');
    }

    if (keyboardIsOpen) {
      // Wait for the keyboard slide-down and container resize to finish first
      // so the horizontal step slide is clean and stable.
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }

    if (!mounted) return;
    _goTo(_OnboardingStep.activities);
  }

  Future<void> _persistChoices() async {
    final settings = widget.services.settings;
    // The activity picks are real extension enable/disable overrides
    // (Extensions settings panel). Awaited: _finish syncs data files right
    // after, which needs the runtime restart this triggers to have already
    // loaded a newly-enabled extension, or its dataFile hook wouldn't be
    // there to ask yet.
    await widget.services.extensions.setExtensionsEnabled({'pota': _pota, 'sota': _sota, 'wwff': _wwff});
    await settings.updateSettingsGroup(SettingsService.privacyGroup, {'consentAppData': _consentAppData, 'consentOpData': _consentOpData});
    // Through HaLoServices, as the Sync panel's toggle does: turning sync on
    // also establishes the device key and starts the engine.
    if (_sync != settings.syncEnabled) await widget.services.setSyncEnabled(_sync, via: 'onboarding');
  }

  Future<void> _finish() async {
    if (_finishingSetup) return;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() => _finishingSetup = true);
    try {
      await _persistChoices();
      // The pre-load waits for onboarding, so this is what installs the
      // activities just picked — before the sync below asks them for data.
      await settleOnboardingExtensions(widget.services.extensions, firstRun: _firstRun);
      // Waits for call-notes' data file and any now-enabled extension's own
      // (POTA/SOTA parks/summits) to finish downloading —
      // already a no-op for anything fresh (see syncAllDataFiles' staleness
      // check), so this only actually waits on what genuinely still needs
      // fetching. Failures MUST notify: per-file download failures never
      // escape syncAllDataFiles (its internal catch reports and moves on),
      // so the status-bar notice raised in processDataFile is the ONLY
      // signal a user onboarding offline gets that their parks/notes data
      // is missing — it outlives this overlay, and the once-per-boot sync
      // that follows is deliberately silent.
      await widget.services.dataFiles.syncAllDataFiles();
    } catch (e, st) {
      // setExtensionsEnabled's runtime restart can throw (e.g. disposing the
      // outgoing host) outside of its own internal retry handling — must not
      // strand the user on the wait state with both buttons disabled and no
      // way out. Finish anyway; a failed restart/sync just means the app
      // sorts itself out on next boot, same as any other transient failure.
      debugPrint('[onboarding] finishing setup failed: $e');
      ErrorReportingService.report(e, st, context: 'onboarding:finishing-setup');
    }
    if (!mounted) return;
    if (_linked) _openSyncForLocalQsos();
    widget.onDone();
  }

  /// Not now on the sync-only question. Needs no write — the gate records the
  /// question as answered when it dismisses — but does need [_finishingSetup]:
  /// the Enter handler stays registered through the dismissal fade, and an
  /// Enter there would otherwise reach [_answerSyncPrompt] with the switch
  /// still on, turning sync on for an operator who just declined it.
  void _declineSyncPrompt() {
    if (_finishingSetup) return;
    setState(() => _finishingSetup = true);
    widget.onDone();
  }

  /// Continue on the sync-only question.
  ///
  /// An install with QSOs of its own does not sync on a yes alone: the
  /// engine parks on whether to combine them with the account or replace
  /// them, and the banner that asks lives in Settings › Sync — so go there,
  /// as the link flow does (see [_hadLocalQsos]). Counted BEFORE enabling,
  /// for the same reason.
  Future<void> _answerSyncPrompt() async {
    if (_finishingSetup) return;
    setState(() => _finishingSetup = true);
    var hadLocalQsos = false;
    if (_sync) {
      try {
        hadLocalQsos = (await widget.services.qsos.syncCounts()).total > 0;
      } catch (e, st) {
        // Never in the way of the yes: the gate marks the question answered
        // on dismissal, so a yes that does not land is never asked again.
        // Assumed true, the cost is a visit to Settings › Sync.
        hadLocalQsos = true;
        ErrorReportingService.report(e, st, context: 'onboarding:count-qsos');
      }
      try {
        await widget.services.setSyncEnabled(true, via: 'prompt');
      } catch (e, st) {
        // A keychain failure must not strand the operator on the question;
        // setSyncEnabled writes the setting before anything that can throw.
        debugPrint('[onboarding] enabling sync failed: $e');
        ErrorReportingService.report(e, st, context: 'onboarding:enable-sync');
      }
    }
    if (!mounted) return;
    if (hadLocalQsos) {
      unawaited(
        navigatorKey.currentState?.push(
          MaterialPageRoute<void>(
            builder: (_) => SettingsView(services: widget.services, initialPanel: 'sync'),
          ),
        ),
      );
    }
    widget.onDone();
  }

  /// Whether this device held QSOs of its own when the link flow began.
  ///
  /// Read HERE and not at success: the sync engine runs its own rounds
  /// throughout, and the one that first sees the new account adopts it
  /// silently when the local log is empty and pulls that account's QSOs
  /// straight in — routinely before the pane's poll has even noticed the
  /// grant. Counted afterwards, the server's log reads as local data and a
  /// fresh install is sent to the combine/replace screen for QSOs it never
  /// had. Before a permission exists, nothing can arrive.
  bool _hadLocalQsos = false;

  void _startLinkingFlow({SiblingApp? sibling}) {
    _linkSibling = sibling;
    _linkReturnStep = sibling == null ? _OnboardingStep.callsign : _OnboardingStep.foundSibling;
    unawaited(widget.services.qsos.syncCounts().then((counts) => _hadLocalQsos = counts.total > 0));
    _goTo(_OnboardingStep.linkAccount);
  }

  Future<void> _handleLinkingSuccess() async {
    // 1. The linked account's callsign becomes the profile's. Read fresh, not
    // from the stored account data: most of the pane's ways to succeed store
    // none, so what is stored can still be the account this device just left.
    final call = syncAccountCall(await widget.services.extensions.syncAccountData());
    if (call != null) {
      try {
        await widget.services.setOperatorCall(call);
      } catch (e, st) {
        // As at the callsign step: the profile write happens first, and a
        // failure seeding sync credentials must not strand the operator on
        // this step with the link already made.
        ErrorReportingService.report(e, st, context: 'onboarding:link-callsign');
      }
    }

    // 2. Trigger a sync round immediately.
    //
    // Reachable travelled, via DEVTT then DEVONBOARD. Rounds themselves run on
    // a travelled clock now, but the reconciliation this flow ends in
    // (`resolveAccountChange`) still refuses — it WIPES local data and relies
    // on a later round to refill it, which is not something a dev tool should
    // trigger by accident. Without this the flow would close reporting success
    // having reconciled nothing, leaving an unanswered account banner behind.
    if (widget.services.syncEngine.travelRefusesSync) {
      widget.services.statusBar.showNotice(
        key: 'clock:onboardingNeedsRealClock',
        icon: 'clock-alert',
        title: 'Account not linked',
        text:
            'Linking an account replaces local data, which is refused while time travelling.'
            ' Run DEVTT to return to real time, then link it from Settings › Sync.',
        persist: false,
      );
      widget.onDone();
      return;
    }
    unawaited(widget.services.syncEngine.runOneRound());

    // 3. Go on with the rest of the setup from the Callsign step, the
    // account's call filled in to confirm or change, and the box empty to
    // answer when the account has none. The activities and privacy answers
    // are this device's own settings, which no account carries, so a link
    // that closed here would leave them at defaults nobody chose.
    _linked = true;
    _syncAnswered = widget.services.settings.syncEnabled;
    // The pane has closed itself, so a step change the navigation lock drops
    // would leave the operator on a link step with no way off it: wait the
    // slide out instead.
    if (_navLocked) await Future<void>.delayed(_bandAnimationDuration);
    if (!mounted) return;
    if (call != null) {
      _callsignController.value = TextEditingValue(
        text: call,
        selection: TextSelection.collapsed(offset: call.length),
      );
    }
    _goTo(_OnboardingStep.callsign);
  }

  /// The link step went through: the Callsign step offers no second link, and
  /// [_finish] owes the link's last step.
  bool _linked = false;

  /// Linked with sync on, which every fresh install has: the Cloud Sync step
  /// has nothing left to ask and is passed over. With sync off — a dev data
  /// sandbox, kept off unless asked (SettingsService.seedSyncEnabledDefault),
  /// or onboarding re-shown on a device that turned it off — the step still
  /// asks, its switch off. Fixed at the link, so turning it on there doesn't
  /// make Back pass over the step that turned it on.
  bool _syncAnswered = false;

  /// Local data means the engine will park on the combine/replace question
  /// rather than adopt the account on its own, and the banner that asks it
  /// lives in Settings › Sync — so go there. With nothing local (see
  /// [_hadLocalQsos]) the engine adopts silently, whether it already has or
  /// the round the link kicked will; there is nothing to resolve from here.
  void _openSyncForLocalQsos() {
    if (!_hadLocalQsos) return;
    unawaited(
      navigatorKey.currentState?.push(
        MaterialPageRoute<void>(
          builder: (_) => SettingsView(services: widget.services, initialPanel: 'sync'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The whole overlay resolves against the light theme regardless of the
    // app's mode: the panel palette is fixed (see header comment), and any
    // control left reading the ambient theme paints dark-mode colors onto the
    // white band — a #40484C Skip chip under teal text, a pale TextField
    // label. [OnboardingOverlayView] pins that theme above this State, so
    // `State.context` — which is this parameter, the same element — already
    // resolves it. The context that would NOT is the wrapper's own, and that
    // one is not in scope anywhere on this class.
    final theme = Theme.of(context);
    final creditsStyle = overlayCreditsStyle(theme);
    final release = widget.release;
    final caption = release?.photoCaption ?? '';
    final expanded = _step != _OnboardingStep.welcome;

    return Material(
      color: _photoFallbackColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // The keyboard (iPad landscape being the worst case) eats into
          // the height the band may use; the band itself lifts above it.
          // viewInsets are window-relative, but in the wide modal this view
          // is a centered card whose bottom floats above the window's — the
          // gap between the two comes off the inset first.
          final windowHeight = MediaQuery.sizeOf(context).height;
          final cardBottomGap = math.max(0.0, (windowHeight - constraints.maxHeight) / 2);
          final keyboardInset = math.max(0.0, MediaQuery.viewInsetsOf(context).bottom - cardBottomGap);
          final available = math.max(0.0, constraints.maxHeight - keyboardInset);

          // Compact is based on constraints.maxHeight (screen size) instead of available
          // screen height - keyboardInset so that opening the virtual keyboard does NOT
          // trigger resizing the logo in the background.
          final compact = constraints.maxHeight < _compactHeightThreshold;

          // Consistent band height when no virtual keyboard is displayed.
          final bandHeight = math.min(available, math.max(available * _bandHeightFactorExpanded, _bandMinExpandedHeight));
          final bandOpacity = expanded ? _bandOpacityExpanded : _bandOpacityCollapsed;

          final isKeyboardOpen = keyboardInset > 0;
          final isHeightConstrained = !(isKeyboardOpen || _step == _OnboardingStep.welcome);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _step == _OnboardingStep.welcome ? _afterWelcome : null,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (release != null)
                  Positioned.fill(
                    child: ReleasePhoto(
                      imageAssetPath: release.imageAssetPath,
                      errorBuilder: (context, error, stackTrace) => const ColoredBox(color: _photoFallbackColor),
                    ),
                  ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: Space.xxl, vertical: Space.xl),
                    child: overlayVersionHeader(context, logoWidth: compact ? 90 : 140),
                  ),
                ),
                // Caption + band in one bottom column, same as the release
                // overlay: the caption fades away as the band expands over the
                // photo, and the whole column sits above the keyboard.
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (caption.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(Space.xxl, 0, Space.xxl, Space.md),
                          child: AnimatedOpacity(
                            duration: _bandAnimationDuration,
                            curve: Curves.easeInOut,
                            opacity: expanded ? 0 : 1,
                            child: Text(
                              caption,
                              textAlign: TextAlign.center,
                              style: creditsStyle.copyWith(fontFamily: 'RobotoMono', fontSize: creditsStyle.fontSize! * 0.85),
                            ),
                          ),
                        ),
                      AnimatedSize(
                        duration: _bandAnimationDuration,
                        curve: Curves.easeInOut,
                        // SizedBox + ColoredBox, never a Container: a Container
                        // emits its ConstrainedBox only when it HAS constraints,
                        // so a height that goes null when the soft keyboard opens
                        // changes the tree's shape and re-inflates everything
                        // below — the step loses its State mid-typing, closing
                        // the keyboard it just opened. SizedBox always emits one.
                        child: SizedBox(
                          height: (isKeyboardOpen || _step == _OnboardingStep.welcome) ? null : bandHeight + keyboardInset,
                          child: ColoredBox(
                            color: _bandColor.withValues(alpha: bandOpacity),
                            // Material (not just the animated color) so the step's
                            // tiles and switches paint their ink on the band.
                            child: Material(
                              type: MaterialType.transparency,
                              child: SafeArea(
                                top: false,
                                child: Padding(
                                  padding: EdgeInsets.fromLTRB(Space.xxl, Space.xl, Space.xxl, Space.xl + keyboardInset),
                                  // Steps slide horizontally: forward navigation
                                  // enters from the right (and exits left), Back
                                  // the mirror image. StackFit.expand keeps both
                                  // children band-sized during the transition;
                                  // ClipRect keeps the slide inside the band.
                                  child: AnimatedSwitcher(
                                    duration: _bandAnimationDuration,
                                    switchInCurve: Curves.easeInOut,
                                    switchOutCurve: Curves.easeInOut,
                                    layoutBuilder: (currentChild, previousChildren) => ClipRect(
                                      child: Stack(fit: isHeightConstrained ? StackFit.expand : StackFit.loose, children: [...previousChildren, ?currentChild]),
                                    ),
                                    transitionBuilder: (child, animation) {
                                      final incoming = child.key == ValueKey(_step);
                                      final fromRight = incoming == _movedForward;
                                      return SlideTransition(
                                        position: Tween(begin: Offset(fromRight ? 1 : -1, 0), end: Offset.zero).animate(animation),
                                        child: child,
                                      );
                                    },
                                    child: KeyedSubtree(key: ValueKey(_step), child: _buildStep(theme)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStep(ThemeData theme) {
    final s = context.t.onboarding;
    final titleStyle = theme.textTheme.titleLarge?.copyWith(fontFamily: 'RobotoSlab', fontWeight: FontWeight.bold, color: Colors.black);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(fontSize: (theme.textTheme.bodyMedium?.fontSize ?? 13) * 1.2, color: Colors.black);

    switch (_step) {
      case _OnboardingStep.welcome:
        return _stepScaffold(
          title: Text(s.welcomeHeading, style: titleStyle),
          body: Text(s.welcomeBody, style: bodyStyle),
          secondaryLabel: s.skip,
          onSecondary: _skip,
          secondaryButtonStyle: TextButton.styleFrom(backgroundColor: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.65)),
          primaryLabel: s.kContinue,
          onPrimary: _afterWelcome,
        );
      case _OnboardingStep.foundSibling:
        return _stepScaffold(
          title: Text(s.foundSiblingTitle, style: titleStyle),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // PoLo is named as "an older version" — it is the app most
              // operators are coming from; another HaLo edition is named
              // as itself.
              Text(switch (_siblings) {
                [SiblingApp(edition: null)] => s.foundPoloBody,
                [final only] => s.foundSiblingBody(app: only.name),
                _ => s.foundSiblingsBody,
              }, style: bodyStyle),
              const SizedBox(height: Space.lg),
              for (final sibling in _siblings)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(MdiIcons.cellphoneLink, color: Colors.black),
                  title: Text(
                    sibling.edition == null && onlyPolo(_siblings) ? s.linkWithPolo : s.linkWithApp(app: sibling.name),
                    style: bodyStyle?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(MdiIcons.chevronRight, color: Colors.black),
                  onTap: () => _startLinkingFlow(sibling: sibling),
                  mouseCursor: SystemMouseCursors.click,
                ),
            ],
          ),
          secondaryLabel: s.back,
          onSecondary: () => _goTo(_OnboardingStep.welcome),
          primaryLabel: s.setUpFresh,
          onPrimary: () => _goTo(_OnboardingStep.callsign),
        );
      case _OnboardingStep.callsign:
        const callsignBorder = OutlineInputBorder();
        return _stepScaffold(
          title: Text(s.callsignTitle, style: titleStyle),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(s.callsignBody, style: bodyStyle),
              const SizedBox(height: Space.xl),
              TextField(
                selectAllOnFocus: false,
                controller: _callsignController,
                autofocus: true,
                textCapitalization: TextCapitalization.characters,
                inputFormatters: const [UpperCaseTextFormatter()],
                style: const TextStyle(fontFamily: 'RobotoMono', color: Colors.black),
                decoration: InputDecoration(
                  labelText: s.callsignLabel,
                  hintText: 'N0CALL',
                  border: callsignBorder,
                  // Black whatever the app's brightness, like every other
                  // focus cue in this flow — including the SwitchAccountsPane
                  // field a later step embeds. This State sits below the pin
                  // (see [OnboardingOverlayView]), so its context resolves the
                  // light theme even when the app is dark.
                  focusedBorder: haloFocusedBorder(callsignBorder, context),
                ),
                onSubmitted: (_) => _nextFromCallsign(),
              ),
              // Already linked: a second pass would count the QSOs the link
              // pulled in as this device's own (see [_hadLocalQsos]).
              if (!_linked) ...[
                const SizedBox(height: Space.xl),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(onPressed: () => _startLinkingFlow(), child: Text(s.alreadyHaveAccount)),
                ),
              ],
            ],
          ),
          secondaryLabel: s.back,
          onSecondary: () => _goTo(_offerSiblings ? _OnboardingStep.foundSibling : _OnboardingStep.welcome),
          primaryLabel: s.kContinue,
          onPrimary: _nextFromCallsign,
        );
      case _OnboardingStep.linkAccount:
        return _stepScaffold(
          title: Text(s.alreadyHaveAccount, style: titleStyle),
          body: SwitchAccountsPane(
            // Keyed on the sibling: a pane entered for one app and, after
            // Back, for another must start over rather than keep the first
            // request's state.
            key: ValueKey(_linkSibling?.id),
            fetchAccountData: widget.services.extensions.syncAccountData,
            linkClient: widget.services.extensions.syncLinkClient,
            linkClientWithEmail: widget.services.extensions.syncLinkClientWithEmail,
            siblings: _siblings,
            openSibling: widget.services.siblingApps.linkOpener,
            initialSibling: _linkSibling,
            fallbackLabel: s.setUpFresh,
            onFallback: () => _goTo(_OnboardingStep.callsign),
            hideAccountsList: true,
            cancelLabel: s.back,
            onLinked: _handleLinkingSuccess,
            onCancel: () => _goTo(_linkReturnStep),
          ),
          secondaryLabel: '',
          onSecondary: () {},
          primaryLabel: '',
          onPrimary: () {},
        );
      case _OnboardingStep.activities:
        return _stepScaffold(
          title: Text(s.activitiesTitle, style: titleStyle),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(s.activitiesBody, style: bodyStyle),
              const SizedBox(height: Space.md),
              SwitchListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(s.activityPota, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                value: _pota,
                onChanged: (v) => setState(() => _pota = v),
              ),
              SwitchListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(s.activitySota, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                value: _sota,
                onChanged: (v) => setState(() => _sota = v),
              ),
              SwitchListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(s.activityWwff, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                value: _wwff,
                onChanged: (v) => setState(() => _wwff = v),
              ),
              const SizedBox(height: Space.md),
              Text(s.activitiesFooter, style: bodyStyle?.copyWith(fontSize: (bodyStyle.fontSize ?? 15) * 0.8)),
            ],
          ),
          secondaryLabel: s.back,
          onSecondary: () => _goTo(_OnboardingStep.callsign),
          primaryLabel: s.kContinue,
          onPrimary: () => _goTo(_syncAnswered ? _OnboardingStep.consent : _OnboardingStep.sync),
        );
      case _OnboardingStep.sync:
        return _stepScaffold(
          title: Text(s.syncTitle, style: titleStyle),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(s.syncBody, style: bodyStyle),
              const SizedBox(height: Space.md),
              Text(s.syncPricing, style: bodyStyle),
              const SizedBox(height: Space.md),
              SwitchListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(s.syncLabel, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                value: _sync,
                onChanged: (v) => setState(() => _sync = v),
              ),
              if (!_sync) ...[
                const SizedBox(height: Space.sm),
                Text(
                  s.syncOffWarning,
                  style: bodyStyle?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.error),
                ),
              ],
            ],
          ),
          secondaryLabel: widget.syncOnly ? s.notNow : s.back,
          onSecondary: _finishingSetup ? null : (widget.syncOnly ? _declineSyncPrompt : () => _goTo(_OnboardingStep.activities)),
          primaryLabel: s.kContinue,
          onPrimary: _finishingSetup ? null : (widget.syncOnly ? _answerSyncPrompt : () => _goTo(_OnboardingStep.consent)),
        );
      case _OnboardingStep.consent:
        return _stepScaffold(
          title: Text(_finishingSetup ? s.finishingSetupTitle : s.consentTitle, style: titleStyle),
          body: _finishingSetup
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: Space.xxl),
                    const CircularProgressIndicator(),
                    const SizedBox(height: Space.xl),
                    Text(s.finishingSetup, style: bodyStyle, textAlign: TextAlign.center),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(s.consentUsageBody, style: bodyStyle),
                    SwitchListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(s.consentUsageLabel, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                      value: _consentAppData,
                      onChanged: (v) => setState(() => _consentAppData = v),
                    ),
                    const SizedBox(height: Space.md),
                    Text(s.consentOperationBody, style: bodyStyle),
                    SwitchListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(s.consentOperationLabel, style: bodyStyle?.copyWith(fontWeight: FontWeight.bold)),
                      value: _consentOpData,
                      onChanged: (v) => setState(() => _consentOpData = v),
                    ),
                  ],
                ),
          secondaryLabel: s.back,
          onSecondary: _finishingSetup ? null : () => _goTo(_syncAnswered ? _OnboardingStep.activities : _OnboardingStep.sync),
          primaryLabel: s.done,
          onPrimary: _finishingSetup ? null : _finish,
        );
    }
  }

  Widget _stepScaffold({
    Key? key,
    required Widget title,
    required Widget body,
    required String secondaryLabel,
    required VoidCallback? onSecondary,
    required String primaryLabel,
    required VoidCallback? onPrimary,
    ButtonStyle? secondaryButtonStyle,
  }) {
    final bodyWidget = SingleChildScrollView(child: body);
    // Caps the step's fields/buttons at the ideal reading width, centered,
    // same convention as settings_view.dart and status_bar.dart — otherwise
    // the callsign TextField and activity/consent switches would stretch
    // edge-to-edge on a wide window.
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: idealPaneWidth),
        // Whether the band is bounded is read from the constraints this step
        // is ACTUALLY given, never from a flag passed down at build time.
        // AnimatedSwitcher keeps the outgoing step as a retained widget and
        // does not rebuild it, so on the way back to Welcome — where the
        // band's SizedBox height goes null and the switcher's Stack goes
        // loose — a build-time flag would still claim `max`/flex 1 while the
        // constraints have gone unbounded underneath it. Reading them here
        // means a retained subtree re-answers under whatever it is handed.
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bounded = constraints.hasBoundedHeight;
            return Column(
              key: key,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: bounded ? MainAxisSize.max : MainAxisSize.min,
              children: [
                title,
                const SizedBox(height: Space.lg),
                // One Flexible in both cases, never `bounded ? Expanded(body)
                // : body`: swapping the widget AT this slot re-inflates the
                // whole body, and the soft keyboard opening is exactly what
                // flips the band. A step with State of its own — the callsign
                // field's focus, the link-account pane's mode — would be
                // reset by the keystroke that opened the keyboard. flex 0
                // keeps the body inflexible when the band is unbounded, which
                // a flexible child in an unbounded Column is not allowed to
                // be.
                Flexible(flex: bounded ? 1 : 0, fit: bounded ? FlexFit.tight : FlexFit.loose, child: bodyWidget),
                const SizedBox(height: Space.md),
                Row(
                  children: [
                    // An empty label means the step has no button for that
                    // slot, same as the primary below — a TextButton around
                    // empty text is invisible but still takes a tap.
                    if (secondaryLabel.isNotEmpty) TextButton(onPressed: onSecondary, style: secondaryButtonStyle, child: Text(secondaryLabel)),
                    if (primaryLabel.isNotEmpty) ...[const Spacer(), FilledButton(onPressed: onPrimary, child: Text(primaryLabel))],
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
