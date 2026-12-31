// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// First-run onboarding (Issue #43). The load-bearing rules: the overlay
// shows only while the default profile's operatorCall has NEVER been
// written — an explicit '' (a previous Skip) or a real callsign both count
// as answered — and every exit (Skip or the full flow) writes the callsign
// key so onboarding cannot re-trigger. The full flow must land its answers
// in the places the rest of the app reads: the default profile, the
// privacy group, and the extensions' own settings groups.

import 'dart:math' as math;

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/config/dev_flags.dart' show debugDataDirectoryOverride;
import 'package:ham2k_logger/config/release_notes.dart';
import 'package:ham2k_logger/config/tester_notes.dart';
import 'package:ham2k_logger/config/version.dart';
import 'package:ham2k_logger/services/metrics_service.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/sibling_apps_service.dart';
import 'package:ham2k_logger/views/ham2k_logo.dart';
import 'package:ham2k_logger/views/onboarding_overlay.dart';
import 'package:ham2k_logger/views/release_overlay.dart';
import 'package:ham2k_logger/views/tester_overlay.dart' show testerOverlayCovering;
import 'package:ham2k_logger/views/settings_view.dart';
import 'package:ham2k_logger/views/splash_view.dart';
import 'package:ham2k_logger/views/switch_accounts_dialog.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../support/halo_test_support.dart';

// WCAG 2.1 contrast ratio — the focus-indicator test below pins an actual
// accessibility threshold rather than a specific color.
double _linear(double c) => c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();
double _luminance(Color c) => 0.2126 * _linear(c.r) + 0.7152 * _linear(c.g) + 0.0722 * _linear(c.b);
double _contrast(Color a, Color b) {
  final la = _luminance(a), lb = _luminance(b);
  final hi = math.max(la, lb), lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

class _RecordingMetrics implements MetricsService {
  final events = <(String, Map<String, Object?>)>[];
  @override
  void logEvent(String name, {Map<String, Object?> properties = const {}}) => events.add((name, properties));
  @override
  void setUserProperty(String name, String? value) {}
}

Future<HaLoServices> makeServices({
  Map<String, Object> prefs = const {},
  ExtensionService? extensions,
  SiblingAppsService? siblingApps,
  MetricsService? metrics,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final settings = SettingsService(await SharedPreferences.getInstance(), secureStorage: FakeSecureStorage());
  final db = HaLoDatabase(NativeDatabase.memory());
  final effectiveExtensions = extensions ?? (ExtensionServiceWithFakeHost(FakeExtensionHost({}))..settings = settings);
  if (extensions != null) {
    extensions.settings = settings;
  }
  return HaLoServices(db, settings, extensions: effectiveExtensions, siblingApps: siblingApps, metrics: metrics);
}

Future<void> pumpApp(WidgetTester tester, HaLoServices services) async {
  tester.view.physicalSize = const Size(1000, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
  await tester.pumpAndSettle();
}

Future<void> drainTimers(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

/// What a fresh install starts with: sync on (SettingsService.seedSyncEnabledDefault).
const _freshInstall = <String, Object>{'syncEnabled': true};

/// Every link from onboarding goes on to the rest of the setup: the Callsign
/// step with the account's call filled in ([shown]; empty when it has none,
/// and [enter] typed over it), Favorite Activities, then Data & Privacy, and
/// Done. Settings stay on the device, so a flow that closed at the link would
/// leave this device's activities and privacy answers at defaults nobody
/// chose. Sync is on, as on every fresh install, so Cloud Sync has nothing
/// to ask.
Future<void> finishSetupAfterLink(WidgetTester tester, HaLoServices services, {required String shown, String? enter}) async {
  expect(find.byType(OnboardingOverlayView), findsOneWidget, reason: 'the activities and privacy questions are still unasked');
  expect(find.text("What's your callsign?"), findsOneWidget);
  final callsign = find.widgetWithText(TextField, "Operator's Callsign");
  expect(tester.widget<TextField>(callsign).controller?.text, shown);
  expect(find.text('Already have an account?'), findsNothing, reason: 'a second link would count the pulled QSOs as local');
  if (enter != null) await tester.enterText(callsign, enter);
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
  expect(find.text('Favorite Activities'), findsOneWidget);
  await tester.tap(find.text('Continue'));
  await tester.pumpAndSettle();
  expect(find.text('Cloud Sync'), findsNothing);
  expect(find.text('Data & Privacy'), findsOneWidget);
  await tester.tap(find.text('Done'));
  await tester.pumpAndSettle();
  expect(find.byType(OnboardingOverlayView), findsNothing);
  expect(services.settings.syncEnabled, isTrue);
  // The round the link ran schedules the next; its timer would outlive the test.
  services.syncEngine.dispose();
  services.sharedSync.dispose();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    setReleaseNotesForTesting(const []);
    setTesterNotesForTesting(const []);
  });

  testWidgets('shows only while the default profile callsign is undefined', (tester) async {
    // Undefined → onboarding.
    final services = await makeServices();
    await pumpApp(tester, services);
    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    await drainTimers(tester);

    // Explicitly empty (a previous Skip) → no onboarding.
    final skipped = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": ""}}', 'syncEnabled': true});
    await pumpApp(tester, skipped);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);

    // A real callsign → no onboarding.
    final defined = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': true});
    await pumpApp(tester, defined);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('stepping back to Welcome lays out cleanly while the callsign step slides out', (tester) async {
    // The trap is that both steps are fine AT REST — only the
    // frames between them fail, so a test that settles after each tap sees
    // nothing. On Welcome the band's SizedBox height goes null (unbounded)
    // and the switcher's Stack goes loose, while AnimatedSwitcher keeps the
    // OUTGOING callsign step as a retained widget it never rebuilds — so a
    // flex captured from the previous build meets unbounded constraints
    // mid-slide. Mutating `flex`/`mainAxisSize` back to the passed-in
    // isHeightConstrained must fail this.
    final services = await makeServices();
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pump(); // the transition starts; both steps are now mounted
    await tester.pump(const Duration(milliseconds: 120)); // mid-slide
    expect(tester.takeException(), isNull);

    await tester.pumpAndSettle();
    await drainTimers(tester);
  });

  testWidgets('BootGate: a broken release-notes asset does not block boot for a first run', (tester) async {
    // Regression test for main.dart's BootGateState: _prepareOnboardingPhoto
    // (loadReleaseNotes + precacheImage) used to run outside the try/catch
    // that exists to stop non-bootstrap errors from being mislabeled as a
    // bootstrap failure — a broken release-notes.yaml took down the whole
    // app (BootErrorScreen) instead of onboarding just showing without its
    // photo.
    setReleaseNotesFailureForTesting(Exception('malformed release-notes.yaml'));
    final services = await makeServices();
    await tester.pumpWidget(TranslationProvider(child: BootGate(servicesFuture: Future.value(services))));
    // A couple of plain pumps first, not just pumpAndSettle: BootGate's
    // servicesFuture.then chain needs a few microtask turns (including the
    // rejected release-notes future) before it calls _switchTo, which is
    // what starts the fade animation pumpAndSettle actually waits for.
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.byType(BootErrorScreen), findsNothing);
    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('on Welcome, tapping anywhere advances to the callsign step', (tester) async {
    final services = await makeServices();
    await pumpApp(tester, services);

    // The brand mark is well outside the band and its buttons.
    await tester.tap(find.byType(Ham2kBrandMark));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('DEVONBOARD force-shows even with a callsign defined, and re-shows after dismissal', (tester) async {
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': true});
    await pumpApp(tester, services);
    expect(find.byType(OnboardingOverlayView), findsNothing);

    services.devOnboardTrigger.trigger();
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsNothing);

    // A second trigger must work — the overlay entry is per-showing.
    services.devOnboardTrigger.trigger();
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await drainTimers(tester);
  });

  testWidgets('a re-shown onboarding seeds the callsign and activity toggles from saved settings', (tester) async {
    // A callsign is saved and SOTA has been enabled (POTA left at its default).
    // DEVONBOARD re-shows the flow, which must reflect that saved state rather
    // than resetting to the first-run defaults.
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': true});
    await services.settings.setExtensionOverrides({'sota': true});
    await pumpApp(tester, services);

    services.devOnboardTrigger.trigger();
    await tester.pumpAndSettle();

    // Welcome → Callsign: the field is prefilled with the saved callsign.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    final callField = tester.widget<TextField>(find.widgetWithText(TextField, "Operator's Callsign"));
    expect(callField.controller!.text, 'KI2D');

    // Activities: the SOTA toggle reflects the saved override (on).
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Favorite Activities'), findsOneWidget);
    final sota = tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, 'Summits On The Air'));
    expect(sota.value, isTrue);

    await drainTimers(tester);
  });

  // An install that onboarded before the Cloud Sync step existed is asked it
  // alone — but only when its sync is off by default, never when the
  // operator turned it off. The stored flag reads the same either way; what
  // tells them apart is a recorded answer, or a sync that has run.

  testWidgets('an onboarded install with sync off by default is asked Cloud Sync alone; Continue turns it on', (tester) async {
    final metrics = _RecordingMetrics();
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': false}, metrics: metrics);
    await services.settings.updateSettingsGroup(SettingsService.privacyGroup, {'consentAppData': true});
    await pumpApp(tester, services);

    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    expect(find.text('Cloud Sync'), findsOneWidget);
    expect(find.text('Welcome to Ham2K Power Logger!'), findsNothing);
    expect(find.text('Back'), findsNothing, reason: 'there is no earlier step to go back to');
    // Starts on, as a new install's does: Continue alone is a yes.
    expect(tester.widget<SwitchListTile>(find.widgetWithText(SwitchListTile, 'Enable Cloud Sync')).value, isTrue);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(services.settings.syncEnabled, isTrue);
    expect(services.settings.activeProfile.operatorCall, 'KI2D', reason: 'the question alone must not touch the rest of onboarding');
    // The prompt's take-up is only measurable if its yes says where it came from.
    expect(
      [
        for (final (name, props) in metrics.events)
          if (name.startsWith('sync_')) (name, props['via']),
      ],
      [('sync_enabled', 'prompt')],
    );
    // No QSOs here, so nothing for the engine to park on: no detour to Settings.
    expect(find.byType(SettingsView), findsNothing);
    services.syncEngine.dispose();
    services.sharedSync.dispose();
    await drainTimers(tester);
  });

  testWidgets('Not now leaves sync off and the question is never asked again', (tester) async {
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': false});
    await pumpApp(tester, services);

    await tester.tap(find.text('Not now'));
    // Enter mid-fade: the overlay's key handler is still registered, and the
    // switch still reads on — a decline must not become a yes.
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(services.settings.syncEnabled, isFalse);
    expect(services.settings.cloudSyncPromptDue, isFalse);
    await drainTimers(tester);
  });

  testWidgets('the Cloud Sync question is not asked where sync was chosen, is on, or is a dev sandbox', (tester) async {
    const onboarded = '{"default": {"operatorCall": "KI2D"}}';

    // Sync has run on this device and is now off: turned off on purpose.
    final turnedOff = await makeServices(prefs: {'profiles': onboarded, 'syncEnabled': false, 'syncState': '{"lastSyncAccountUUID": "acct-1"}'});
    await pumpApp(tester, turnedOff);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);

    // Sync reached an account and parked on combine/replace, then was turned off.
    final parked = await makeServices(prefs: {'profiles': onboarded, 'syncEnabled': false, 'syncState': '{"pendingAccountUUID": "acct-1"}'});
    await pumpApp(tester, parked);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);

    // Already answered (here, or by a toggle in the Sync panel).
    final answered = await makeServices(prefs: {'profiles': onboarded, 'syncEnabled': false, 'onboarding': '{"cloud-sync": {"shownCount": 1}}'});
    await pumpApp(tester, answered);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);

    // Already on.
    final on = await makeServices(prefs: {'profiles': onboarded, 'syncEnabled': true});
    await pumpApp(tester, on);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);

    // A dev data sandbox shares the developer's real sync device key.
    debugDataDirectoryOverride = '/tmp/halo-dev';
    addTearDown(() => debugDataDirectoryOverride = null);
    final sandbox = await makeServices(prefs: {'profiles': onboarded, 'syncEnabled': false});
    await pumpApp(tester, sandbox);
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('Continue on the Cloud Sync question opens Settings › Sync when the device has QSOs', (tester) async {
    // With local QSOs the engine parks on combine-or-replace, asked only by
    // the Sync panel's banner. Closing the prompt without going there leaves
    // an operator who said yes believing a log is backed up that never syncs.
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': false});
    final op = await services.operations.create(stationCall: 'KI2D');
    await services.qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
    });
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(find.byType(SettingsView), findsOneWidget);
    services.syncEngine.dispose();
    services.sharedSync.dispose();
    await drainTimers(tester);
  });

  testWidgets('what\'s new waits for a launch the Cloud Sync question is not on', (tester) async {
    // On the update launch both are due; stacked, answering one fades straight
    // into the other. Mutating ReleaseOverlayGate's cloudSyncPromptDue check
    // away shows the release overlay under the question here.
    setReleaseNotesForTesting([
      ReleaseNotesEntry(version: kPublicVersion, name: 'Test', photoCaption: '', changes: ['A change']),
    ]);

    // Control: sync on, so no question — what's new shows.
    final control = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': true});
    await control.settings.setLastSeenReleaseVersion('0.0.0');
    await pumpApp(tester, control);
    expect(find.byType(ReleaseOverlayView), findsOneWidget);
    await drainTimers(tester);

    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': false});
    await services.settings.setLastSeenReleaseVersion('0.0.0');
    await pumpApp(tester, services);
    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    expect(find.byType(ReleaseOverlayView), findsNothing);

    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(find.byType(ReleaseOverlayView), findsNothing);
    // Unstamped, so the next launch still shows it.
    expect(services.settings.lastSeenReleaseVersion, '0.0.0');
    expect(services.settings.cloudSyncPromptDue, isFalse);
    await drainTimers(tester);
  });

  test('turning sync off anywhere answers the Cloud Sync question', () async {
    // The Sync panel's toggle reaches HaLoServices.setSyncEnabled; an operator
    // who turned sync off there before it ever ran must not be asked to turn
    // it back on.
    final services = await makeServices(prefs: {'profiles': '{"default": {"operatorCall": "KI2D"}}', 'syncEnabled': false});
    expect(services.settings.cloudSyncPromptDue, isTrue);
    await services.setSyncEnabled(false);
    expect(services.settings.cloudSyncPromptDue, isFalse);
  });

  test('applyOnboardAsSpec (ONBOARD_AS) sets the callsign and enables the listed activities', () async {
    final services = await makeServices();
    await applyOnboardAsSpec(services, 'ki2d, pota , sota');
    expect(services.settings.activeProfile.operatorCall, 'KI2D');
    expect(services.settings.defaultProfileCallsignDefined, isTrue);
    // On the twin that runs, and on the built-in key the twin inherits from
    // should it arrive later.
    expect(services.settings.extensionOverrides, {'pota': true, 'sota': true, 'ham2k-pota': true, 'ham2k-sota': true});
  });

  test('applyOnboardAsSpec with only a callsign enables no activities', () async {
    final services = await makeServices();
    await applyOnboardAsSpec(services, 'KI2D');
    expect(services.settings.activeProfile.operatorCall, 'KI2D');
    expect(services.settings.extensionOverrides, isEmpty);
  });

  testWidgets('the overlay keeps its fixed light palette when the app is in dark mode', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final services = await makeServices();
    await pumpApp(tester, services);
    expect(find.byType(OnboardingOverlayView), findsOneWidget);

    // Without the light-theme pin the panel keeps its white band and black
    // text but its controls resolve dark-mode colors — the Skip chip paints
    // the dark surfaceContainerHighest under teal text.
    //
    // This asserts the pin EXISTS, and only that. It cannot tell whether the
    // overlay actually resolved through it: every context in the tree is
    // below the pin, so this reads light either way. The callsign-field test
    // below is what covers the resolution.
    final ambient = Theme.of(tester.element(find.text('Skip')));
    expect(ambient.brightness, Brightness.light);
    await drainTimers(tester);
  });

  testWidgets('in dark mode the callsign field still focuses DARK, against the overlay\'s white band', (tester) async {
    // The pin above is only half the guarantee. A step builder that resolves a
    // color from the state's own context reads the AMBIENT brightness — that
    // context is an ancestor of the pin, not a descendant — and hands this
    // field a white focus border on a white panel: invisible, and nothing
    // throws. Reading the ambient Theme at a widget in the tree (as the test
    // above does) cannot catch it, because every such context is below the pin.
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    final services = await makeServices();
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(find.widgetWithText(TextField, "Operator's Callsign"));
    final side = field.decoration!.focusedBorder!.borderSide;
    final panel = Theme.of(tester.element(find.text('Continue'))).colorScheme.surface;
    expect(_contrast(side.color, panel), greaterThanOrEqualTo(3.0));
    await drainTimers(tester);
  });

  testWidgets('Skip marks the callsign as explicitly empty and finishes', (tester) async {
    final services = await makeServices();
    await pumpApp(tester, services);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(services.settings.defaultProfileCallsignDefined, isTrue);
    expect(services.settings.activeProfile.operatorCall, '');
    await drainTimers(tester);
  });

  testWidgets('the full flow writes callsign, activity picks, sync, and consents', (tester) async {
    // Sync seeded on, as boot seeds it for a new install: the step must start
    // from that and an opt-out must land — a toggle defaulting on its own, or
    // a write skipped, reads back true here.
    final services = await makeServices(prefs: {'syncEnabled': true});
    await pumpApp(tester, services);

    // Welcome → Callsign.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, "Operator's Callsign"), 'ki2d');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Activities: POTA pre-checked; also turn SOTA on.
    expect(find.text('Favorite Activities'), findsOneWidget);
    await tester.tap(find.widgetWithText(SwitchListTile, 'Summits On The Air'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Cloud Sync: on from the seed; turn it off, which warns.
    const warning = 'WARNING: this increases your chances of losing operation data, for example if your device crashes or is lost.';
    expect(find.text('Cloud Sync'), findsOneWidget);
    expect(find.text(warning), findsNothing);
    await tester.tap(find.widgetWithText(SwitchListTile, 'Enable Cloud Sync'));
    await tester.pumpAndSettle();
    expect(find.text(warning), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Consent: usage pre-checked; also turn operation data on; Done.
    expect(find.text('Data & Privacy'), findsOneWidget);
    await tester.ensureVisible(find.widgetWithText(SwitchListTile, 'Share Operation Data'));
    await tester.tap(find.widgetWithText(SwitchListTile, 'Share Operation Data'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    final settings = services.settings;
    expect(settings.activeProfile.operatorCall, 'KI2D');
    expect(settings.defaultProfileCallsignDefined, isTrue);
    expect(settings.consentAppData, isTrue);
    expect(settings.consentOpData, isTrue);
    expect(settings.syncEnabled, isFalse);
    // Turned off right here, so it was chosen: never asked again on its own.
    expect(settings.cloudSyncPromptDue, isFalse);
    // Activity picks are real extension enable/disable overrides — not
    // settings-group keys — on the twin that runs, and on the built-in key the
    // twin inherits from should it arrive later.
    expect(settings.extensionOverrides, {'pota': true, 'sota': true, 'wwff': false, 'ham2k-pota': true, 'ham2k-sota': true, 'ham2k-wwff': false});
    expect(settings.settingValue('extension_pota', 'enabled'), isNull);
    await drainTimers(tester);
  });

  testWidgets('Done shows a finishing-setup wait state before dismissing (issue #379)', (tester) async {
    final services = await makeServices();
    await pumpApp(tester, services);

    // Walk to the consent (final) step.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, "Operator's Callsign"), 'ki2d');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Data & Privacy'), findsOneWidget);

    await tester.tap(find.text('Done'));
    // A single frame, not pumpAndSettle: catches the wait state mid-flight,
    // before the (mocked, near-instant) data-file sync resolves and the
    // overlay dismisses — proving Done actually pauses rather than just
    // eventually finishing.
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Downloading reference data…'), findsOneWidget);
    // The privacy choices are gone from the screen, so its title must not still claim them.
    expect(find.text('Finishing setup…'), findsOneWidget);
    expect(find.text('Data & Privacy'), findsNothing);
    expect(find.byType(OnboardingOverlayView), findsOneWidget, reason: 'must still be up mid-sync');
    // Both buttons disabled while finishing — no way to back out or double-tap.
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Done')).onPressed, isNull);
    expect(tester.widget<TextButton>(find.widgetWithText(TextButton, 'Back')).onPressed, isNull);

    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('Done still finishes onboarding if enabling extensions/syncing data files throws', (tester) async {
    // A restart failure (e.g. disposing the outgoing runtime) must not strand
    // the user on the finishing-setup wait state with no way out.
    final services = await makeServices(extensions: ThrowingExtensionService());
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, "Operator's Callsign"), 'ki2d');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Data & Privacy'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('Enter advances every step like its primary button', (tester) async {
    final services = await makeServices();
    await pumpApp(tester, services);

    // Welcome → Callsign — even with no text field focused, Enter must
    // reach the overlay's shortcut.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, "Operator's Callsign"), 'ki2d');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Favorite Activities'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Cloud Sync'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Data & Privacy'), findsOneWidget);

    // Done: the flow finishes with the answers persisted.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(services.settings.activeProfile.operatorCall, 'KI2D');
    await drainTimers(tester);
  });

  testWidgets('Enter is inert while the tester overlay covers the flow', (tester) async {
    // Onboarding's Enter shortcut is a HardwareKeyboard handler, which
    // dispatches ahead of the focus tree — the tester overlay mounted on
    // top (fresh installs) cannot swallow it, so the handler stands down
    // via testerOverlayCovering instead. Without that, one Enter dismisses
    // the overlay AND advances this flow past the welcome step.
    final services = await makeServices();
    await pumpApp(tester, services);
    addTearDown(() => testerOverlayCovering.value = false);

    testerOverlayCovering.value = true;
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsNothing);

    testerOverlayCovering.value = false;
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('Already have an account link flows to Link Account Menu, and email linking goes on with the setup', (tester) async {
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
      'qsos': {'total': 0},
      'operations': {'total': 0},
    };

    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions);
    await pumpApp(tester, services);

    // Welcome → Callsign
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Callsign → Link Account Menu
    expect(find.text('Already have an account?'), findsOneWidget);
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    expect(find.text('Link with a QR code'), findsOneWidget);
    expect(find.text('Link with an email address'), findsOneWidget);

    // Link Account Menu → Link with Email
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the email address of the account you want this device to use.'), findsOneWidget);

    // Enter email and submit
    var linkCalled = false;
    mockExtensions.onLinkClient = (email) {
      expect(email, 'test@example.com');
      linkCalled = true;
      return {
        'permission': {'status': 'pending', 'challenge_token': '123456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };

    await tester.enterText(find.widgetWithText(TextField, 'Email address'), 'test@example.com');
    await tester.tap(find.text('Link account'));
    await tester.pumpAndSettle();

    expect(linkCalled, isTrue);
    expect(find.text('123456'), findsOneWidget); // Challenge code on screen
    expect(find.text('Waiting for confirmation…'), findsOneWidget);

    // Simulate other device approving (polling detects new UUID)
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'W1AW'},
      'accounts': [],
    };

    // Fast-forward or trigger polling tick. Since onboarding overlay uses Timer.periodic with 5s,
    // we can pump with duration to trigger the timer.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    // The account's call is the profile's as soon as the link lands, and the
    // setup goes on from there.
    expect(services.settings.activeProfile.operatorCall, 'W1AW');
    await finishSetupAfterLink(tester, services, shown: 'W1AW');
    expect(services.settings.activeProfile.operatorCall, 'W1AW');
    await drainTimers(tester);
  });

  testWidgets('Already have an account link redirects to settings if app has existing QSOs', (tester) async {
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
      'qsos': {'total': 0},
      'operations': {'total': 0},
    };

    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions);
    final op = await services.operations.create(stationCall: 'KI2D');
    await services.qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
    });

    await pumpApp(tester, services);

    // Welcome → Callsign
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Callsign → Link Account Menu
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();

    // Link Account Menu → Link with Email
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();

    // Enter email and submit
    mockExtensions.onLinkClient = (email) {
      return {
        'permission': {'status': 'pending', 'challenge_token': '123456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };

    await tester.enterText(find.widgetWithText(TextField, 'Email address'), 'test@example.com');
    await tester.tap(find.text('Link account'));
    await tester.pumpAndSettle();

    // Simulate other device approving
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'K2DEF'},
      'accounts': [],
    };

    // Trigger polling tick
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    expect(services.settings.activeProfile.operatorCall, 'K2DEF');
    expect(find.byType(SettingsView), findsNothing, reason: 'not before the setup finishes');
    await finishSetupAfterLink(tester, services, shown: 'K2DEF');

    // The engine parks on combine/replace, whose banner lives in Settings › Sync.
    expect(find.byType(SettingsView), findsOneWidget);
    expect(find.text('Cloud Sync'), findsWidgets);

    await drainTimers(tester);
  });

  testWidgets('Already have an account link: QR flow renders deep link and Back returns to Callsign step', (tester) async {
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (email) {
      expect(email, isNull);
      return {
        'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };

    final services = await makeServices(extensions: mockExtensions);
    await pumpApp(tester, services);

    // Welcome → Callsign → Link Account
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();

    // Tap QR flow
    await tester.tap(find.text('Link with a QR code'));
    await tester.pumpAndSettle();

    // Verify QR code is displayed
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.textContaining('Scan this QR code'), findsOneWidget);

    // ONE Back per level, retracing the way in. The step has no chrome of
    // its own, so the pane carries both the way back to its menu and the way
    // back to the callsign question — spelled the same, they must never be on
    // screen together, or the step offers two "Back" buttons going to
    // different places with nothing to tell them apart.
    expect(find.text('Back'), findsOneWidget);
    await tester.ensureVisible(find.text('Back'));
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Link with a QR code'), findsOneWidget);

    expect(find.text('Back'), findsOneWidget);
    await tester.ensureVisible(find.text('Back'));
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);

    await drainTimers(tester);
  });

  testWidgets('a fresh install that links is not sent to Settings for the QSOs the first round pulled', (tester) async {
    // The sync engine's own rounds keep running under onboarding, and the
    // one that first sees the new account adopts it silently (nothing
    // local) and pulls its log — routinely before the pane's poll notices
    // the grant. Whether this device HAD data is decided when the link flow
    // starts; the mutation to catch is counting at success, which reads the
    // server's log as local and sends an empty install to combine/replace.
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'challenge_token': '123456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Email address'), 'test@example.com');
    await tester.tap(find.text('Link account'));
    await tester.pumpAndSettle();

    // The engine got there first: the account's QSOs are already local by
    // the time the poll sees the changed account.
    final op = await services.operations.create(stationCall: 'K2DEF');
    await services.qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
    });
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'K2DEF'},
      'accounts': [],
    };
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await finishSetupAfterLink(tester, services, shown: 'K2DEF');
    expect(find.byType(SettingsView), findsNothing, reason: 'nothing of its own to combine — straight to the home screen');
    await drainTimers(tester);
  });

  testWidgets('a link to an account with no callsign goes on to ask for one, and Done still owes Settings › Sync', (tester) async {
    // Closing here leaves the profile with no callsign and onboarding
    // unanswered: the first operation opened then asks for a callsign, and
    // its answer can land on a log pulled from the account. The device had
    // QSOs of its own, so the engine parks on combine/replace, and the link's
    // trip to Settings › Sync must still happen once the flow finishes.
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'challenge_token': '123456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions);
    final op = await services.operations.create(stationCall: 'KI2D');
    await services.qsos.add(op.uuid, {
      'their': {'call': 'W1AW'},
    });
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Email address'), 'test@example.com');
    await tester.tap(find.text('Link account'));
    await tester.pumpAndSettle();

    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2'},
      'accounts': [],
    };
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    expect(services.settings.defaultProfileCallsignDefined, isFalse);
    await finishSetupAfterLink(tester, services, shown: '', enter: 'EA3IZQ');
    expect(services.settings.activeProfile.operatorCall, 'EA3IZQ');
    expect(find.byType(SettingsView), findsOneWidget);
    await drainTimers(tester);
  });

  // A sibling Ham2K app on the device turns Welcome's Continue into
  // an offer. The mutations these catch: a gate that shows the step for an
  // EMPTY list; a link built by hand instead of by linkClientQrUrl; a return
  // trip that leaves "waiting" on screen with nothing else to press.
  testWidgets('with no sibling app, Welcome goes straight to the callsign step', (tester) async {
    final services = await makeServices(siblingApps: FakeSiblingApps(const []));
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);
    expect(find.text('Link an existing account?'), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('a sibling app is offered after Welcome; Set up fresh falls through to the callsign step', (tester) async {
    final services = await makeServices(siblingApps: FakeSiblingApps(const [_polo]));
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Link an existing account?'), findsOneWidget);
    expect(find.textContaining('We found an older version of Ham2K Portable Logger'), findsOneWidget);
    expect(find.text('Link with account in older version'), findsOneWidget);

    await tester.tap(find.text('Set up fresh'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);
    // Back from the callsign step retraces through the offer, not past it.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Link an existing account?'), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('linking with a sibling hands it the QR link, and a resume with the grant goes on with the setup', (tester) async {
    final siblings = FakeSiblingApps(const [_polo]);
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
      'qsos': {'total': 0},
      'operations': {'total': 0},
    };
    String? requestedEmail = 'unset';
    mockExtensions.onLinkClient = (email) {
      requestedEmail = email;
      return {
        'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };
    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pumpAndSettle();

    // The same orphaned permission the QR flow requests (no email), and the
    // very same link — one builder, so the two readers can't drift.
    expect(requestedEmail, isNull);
    expect(siblings.opened, [(_polo, linkClientQrUrl(clientUuid: 'client-123', challengeToken: 'token-456'))]);
    expect(find.textContaining('Approve the request in Ham2K Portable Logger'), findsOneWidget);
    expect(find.text('Waiting for confirmation…'), findsOneWidget);
    expect(find.textContaining("Didn't work?"), findsNothing);

    // The operator approves over there and switches back: the resume polls
    // at once rather than waiting out the 5s tick.
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'W1AW'},
      'accounts': [],
    };
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(services.settings.activeProfile.operatorCall, 'W1AW');

    // Back from the Callsign step, and on again from Welcome, passes over the
    // sibling offer: it is a second link, which would count the QSOs the
    // first pulled in as this device's own.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Link with account in older version'), findsNothing);
    await finishSetupAfterLink(tester, services, shown: 'W1AW');
    await drainTimers(tester);
  });

  testWidgets('on iOS a sibling is offered by email code, and is handed no link', (tester) async {
    // Any iOS app may claim the scheme that says "PoLo is here". Wired to
    // open, this step gives whichever app that is a token that joins this
    // device, with everything it logs, to an account of that app's choosing.
    final siblings = FakeSiblingApps(const [_polo]);
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    var requests = 0;
    mockExtensions.onLinkClient = (_) {
      requests++;
      return {
        'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };
    final services = await makeServices(extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pumpAndSettle();

    expect(find.text('Enter the email address of the account you want this device to use.'), findsOneWidget);
    expect(siblings.opened, isEmpty);
    expect(requests, 0);

    // The link step has no chrome of its own: Back must reach the menu, and
    // from there the offer.
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Link with a QR code'), findsOneWidget);
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Link an existing account?'), findsOneWidget);
    await drainTimers(tester);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a link on a device with sync off still asks Cloud Sync, and leaves it off unless turned on', (tester) async {
    // A dev data sandbox seeds sync off because it shares the developer's
    // real sync device key: a link that turned sync on by itself would run a
    // second engine on that key. Passing over Cloud Sync there would leave
    // the operator no place in the flow to turn it on either.
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'challenge_token': '123456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(extensions: mockExtensions);
    expect(services.settings.syncEnabled, isFalse);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Email address'), 'test@example.com');
    await tester.tap(find.text('Link account'));
    await tester.pumpAndSettle();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'W1AW'},
      'accounts': [],
    };
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    expect(find.text("What's your callsign?"), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Cloud Sync'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Data & Privacy'), findsOneWidget);
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Cloud Sync'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingOverlayView), findsNothing);
    expect(services.settings.syncEnabled, isFalse);
    await drainTimers(tester);
  });

  testWidgets('a link that lands while the step is still sliding in still moves on to the callsign step', (tester) async {
    // The link pane closes itself before it reports the link, so a step
    // change the navigation lock dropped would leave the operator on a link
    // step with no way off it. A resume answers at once, inside the slide.
    final siblings = FakeSiblingApps(const [_polo]);
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(prefs: _freshInstall, extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));

    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'W1AW'},
      'accounts': [],
    };
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text("What's your callsign?"), findsOneWidget);
    services.syncEngine.dispose();
    services.sharedSync.dispose();
    await drainTimers(tester);
  });

  testWidgets('a resume with nothing granted offers Set up fresh, which lands on the callsign step', (tester) async {
    final siblings = FakeSiblingApps(const [_polo]);
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pumpAndSettle();

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.textContaining("Didn't work?"), findsOneWidget);
    // Still polling: a late grant must still be noticed.
    expect(find.text('Waiting for confirmation…'), findsOneWidget);

    await tester.ensureVisible(find.text('Set up fresh'));
    await tester.tap(find.text('Set up fresh'));
    await tester.pumpAndSettle();
    expect(find.text("What's your callsign?"), findsOneWidget);
    // The poll is gone with the step: five more seconds fetch nothing that
    // could dismiss the overlay from under the callsign question.
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-2', 'call': 'W1AW'},
      'accounts': [],
    };
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingOverlayView), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('a sibling that will not open says so, and can be tried again', (tester) async {
    final siblings = FakeSiblingApps(const [_polo])..openSucceeds = false;
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
    };
    mockExtensions.onLinkClient = (_) => {
      'permission': {'status': 'pending', 'client': 'client-123', 'challenge_token': 'token-456', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
    };
    final services = await makeServices(extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pumpAndSettle();
    expect(find.text('Could not open Ham2K Portable Logger.'), findsOneWidget);

    siblings.openSucceeds = true;
    await tester.ensureVisible(find.text('Open Ham2K Portable Logger again'));
    await tester.tap(find.text('Open Ham2K Portable Logger again'));
    await tester.pumpAndSettle();
    expect(siblings.opened, hasLength(2));
    expect(find.text('Could not open Ham2K Portable Logger.'), findsNothing);
    await drainTimers(tester);
  });

  testWidgets('a sibling started before the account was known offers Try again, not a link that cannot succeed', (tester) async {
    // The poll declares success on a CHANGE from the baseline; a baseline
    // first learned after the sibling approved is the new account, and the
    // change is never seen. So with no baseline the request must not go out.
    final siblings = FakeSiblingApps(const [_polo]);
    final mockExtensions = MockExtensionService();
    var reachable = false;
    var requests = 0;
    mockExtensions.onAccountData = () => reachable
        ? {
            'current_account': {'uuid': 'acct-1'},
            'accounts': [],
          }
        : null;
    mockExtensions.onLinkClient = (_) {
      requests++;
      return {
        'permission': {'status': 'pending', 'client': 'c', 'challenge_token': 't', 'challenge_expires_at': '2026-12-31T23:59:59Z'},
      };
    };
    final services = await makeServices(extensions: mockExtensions, siblingApps: siblings);
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with account in older version'));
    await tester.pumpAndSettle();
    expect(requests, 0);
    expect(siblings.opened, isEmpty);
    expect(find.text('Could not reach the sync server. Try again later.'), findsOneWidget);

    reachable = true;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(requests, 1);
    expect(siblings.opened, hasLength(1));
    expect(find.text('Waiting for confirmation…'), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('two PoLo flavors are offered by name; a lone PoLo as the older version', (tester) async {
    const beta = SiblingApp(id: 'com.ham2k.polo.beta', name: 'Ham2K Portable Logger (Beta)');
    final services = await makeServices(siblingApps: FakeSiblingApps(const [_polo, beta]));
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Link with account in older version'), findsNothing);
    expect(find.text('Link with Ham2K Portable Logger'), findsOneWidget);
    expect(find.text('Link with Ham2K Portable Logger (Beta)'), findsOneWidget);
    await drainTimers(tester);
  });

  testWidgets('the sibling rows also sit on the link-account menu reached from the callsign step', (tester) async {
    final services = await makeServices(siblingApps: FakeSiblingApps(const [_polo]));
    await pumpApp(tester, services);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set up fresh'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    expect(find.text('Link with account in older version'), findsOneWidget);
    expect(find.text('Link with a QR code'), findsOneWidget);
    await drainTimers(tester);
  });

  // The two tests below both catch the same mutation: any step of the band
  // whose widget TYPE changes with the keyboard — a `Container` whose height
  // goes null, an `Expanded` that becomes a bare child — re-inflates the step
  // and destroys whatever State it owns. On a phone that reads as the keyboard
  // opening for a few frames and closing again, taking the step's progress
  // with it; on desktop, where viewInsets never move, it is invisible.
  testWidgets('the callsign field survives the keyboard it opens', (tester) async {
    final services = await makeServices();
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final field = find.widgetWithText(TextField, "Operator's Callsign");
    await tester.enterText(field, 'KI2D');
    await tester.pumpAndSettle();

    final editable = find.descendant(of: field, matching: find.byType(EditableText));
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);
    // Identity, captured BEFORE the change. Text and focus alone would not
    // prove survival here: the controller is the overlay State's own field,
    // and `autofocus: true` hands focus straight back to a freshly inflated
    // field — so a re-inflated step reads identical on both unless the test
    // pins the State object itself.
    final before = tester.state<EditableTextState>(editable);

    // The soft keyboard arriving: viewInsets grow from the bottom.
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    expect(tester.state<EditableTextState>(editable), same(before));
    expect(tester.widget<EditableText>(editable).controller.text, 'KI2D');
    expect(tester.widget<EditableText>(editable).focusNode.hasFocus, isTrue);

    await drainTimers(tester);
  });

  testWidgets('the link-account pane stays on the step the keyboard was opened for', (tester) async {
    final mockExtensions = MockExtensionService();
    mockExtensions.mockAccountData = {
      'current_account': {'uuid': 'acct-1'},
      'accounts': [],
      'qsos': {'total': 0},
      'operations': {'total': 0},
    };

    final services = await makeServices(extensions: mockExtensions);
    await pumpApp(tester, services);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Link with an email address'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the email address of the account you want this device to use.'), findsOneWidget);

    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    // The pane owns the email/QR/code mode in its own State: losing it drops
    // the user back to the menu, which reads as an uninvited Back.
    expect(find.text('Enter the email address of the account you want this device to use.'), findsOneWidget);
    expect(find.text('Link with an email address'), findsNothing);

    await drainTimers(tester);
  });
}

/// A device with other Ham2K loggers on it. [opened] records every link
/// handed across, in order.
class FakeSiblingApps extends SiblingAppsService {
  final List<SiblingApp> installed;
  final opened = <(SiblingApp, String)>[];
  bool openSucceeds = true;

  FakeSiblingApps(this.installed);

  @override
  Future<List<SiblingApp>> list() async => installed;

  @override
  Future<bool> open(SiblingApp app, String url) async {
    opened.add((app, url));
    return openSucceeds;
  }
}

const _polo = SiblingApp(id: 'com.ham2k.polo.prod', name: 'Ham2K Portable Logger');

class MockExtensionService extends ExtensionServiceWithFakeHost {
  Map<String, dynamic>? mockAccountData;
  Map<String, dynamic>? Function()? onAccountData;
  Map<String, dynamic>? Function(String?)? onLinkClient;
  Map<String, dynamic>? Function(String)? onLinkClientWithEmail;

  MockExtensionService() : super(FakeExtensionHost({}));

  @override
  Future<Map<String, dynamic>?> syncAccountData({Duration timeout = const Duration(seconds: 10)}) async =>
      onAccountData != null ? onAccountData!() : mockAccountData;

  @override
  Future<Map<String, dynamic>?> syncLinkClient(String? email) async {
    if (onLinkClient != null) return onLinkClient!(email);
    return null;
  }

  @override
  Future<Map<String, dynamic>?> syncLinkClientWithEmail(String email) async {
    if (onLinkClientWithEmail != null) return onLinkClientWithEmail!(email);
    return null;
  }
}

/// Simulates a runtime-restart failure (e.g. disposing the outgoing host)
/// from onboarding's extension-enable step.
class ThrowingExtensionService extends ExtensionServiceWithFakeHost {
  ThrowingExtensionService() : super(FakeExtensionHost({}));

  @override
  Future<void> setExtensionsEnabled(Map<String, bool> changes) async {
    throw StateError('simulated runtime restart failure');
  }
}
