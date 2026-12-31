// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Installing an extension from a `.h2kext` file (HALO-422): pick it, see what
// it wants, agree, install — and the dialogs an extension has after that, its
// details and the way out.
//
// The asking is the point. An extension is code the app will run, arriving as
// a file from anyone, and the only thing between it and the operator is a
// screen that says what it will be able to reach. So the file is INSPECTED
// first and written only after — see InstalledExtensions.inspect.

import 'dart:async';

import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart' show HookCategories, Hooks;
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show localNetworkEntry;
import '../services/extensions/extension_info.dart';
import '../services/extensions/catalog_service.dart' show CatalogEntry, CatalogRelease, CatalogScreenshot, CatalogUpdateCheck;
import '../services/error_reporting_service.dart';
import '../services/file_pick.dart';
import '../services/halo_services.dart';
import '../services/kiosk/kiosk_mode.dart';
import '../services/link_opener.dart' show openExternalUrl;
import '../services/extensions/installed_extensions.dart';
import '../services/protocols/network_protocols.dart' show networkProtocols;
import 'extension_markdown_images.dart';
import 'extension_screenshots.dart';
import '../services/status_bar_service.dart' show StatusBarService;

/// The file types the picker offers.
///
/// Mirrors `adifTypeGroups()`: iOS filters by UTI and THROWS for a group
/// carrying none, and Android's picker offers every file whatever this asks
/// for ([pickFile]). What the operator picks is filtered by its magic bytes
/// anyway.
@visibleForTesting
List<XTypeGroup> h2kextTypeGroups() {
  return const [
    XTypeGroup(
      label: 'Ham2K extension',
      extensions: ['h2kext'],
      // A .h2kext IS a zip, so this is honest — and `public.data` keeps a file
      // the system has not been taught about from being greyed out.
      uniformTypeIdentifiers: ['public.zip-archive', 'public.data'],
      mimeTypes: ['application/zip'],
    ),
  ];
}

/// Picks a bundle, asks, and installs it. Returns the installed extension's
/// name, or null if nothing was installed.
Future<String?> installExtensionFromFile(
  BuildContext context, {
  required InstalledExtensions store,
  required Future<void> Function(InspectedBundle) commit,
  required Future<String?> Function(InspectedBundle) replacedSource,
  bool Function(String key)? isBusy,
}) async {
  final XFile? file;
  try {
    file = await pickFile(acceptedTypeGroups: h2kextTypeGroups());
  } catch (e, stack) {
    ErrorReportingService.report(e, stack, context: 'extension-install:picker');
    if (context.mounted) await showInstallRefusal(context, '$e');
    return null;
  }
  if (file == null) return null;
  if (!context.mounted) return null;
  return installExtensionFromBytes(context, store: store, commit: commit, replacedSource: replacedSource, read: file.readAsBytes, isBusy: isBusy);
}

/// The one install path, whatever the bundle arrived as — picked, dropped, or
/// fetched from a link. Keeping it one path is what stops the consent screen
/// from being the thing that gets forgotten on the route nobody tested.
///
/// [from] names where the bundle came from when that is not the operator's own
/// filesystem — a host, for a link. Shown on the consent screen, because
/// "which file did I just agree to" is a question a link cannot otherwise
/// answer. [link] is the address itself, for a bundle with no catalog
/// listing: who it was published by ([linkPublisherOf]) is what a later
/// update is compared with.
///
/// [provenance] is the catalog listing the bytes must match; the store
/// re-checks the hash before opening them, and the record is what the
/// install writes for the key. [releaseChannel] is the channel the release
/// itself lives on, what the consent screen warns about — the provenance's
/// own when not given, which a track asked for by a link may have widened.
Future<String?> installExtensionFromBytes(
  BuildContext context, {
  required InstalledExtensions store,
  required Future<void> Function(InspectedBundle) commit,
  required Future<List<int>> Function() read,

  /// Where the installed copy this bundle replaces came from, when that is
  /// somewhere else (`ExtensionService.replacedSource`): the operator is then
  /// asked whether it may use that copy's saved logins.
  required Future<String?> Function(InspectedBundle) replacedSource,
  String? from,
  Uri? link,
  BundleProvenance? provenance,
  CatalogChannel? releaseChannel,

  /// The extension's catalog screenshots, shown on the consent screen.
  List<CatalogScreenshot> screenshots = const [],

  /// False only for a bulk update the operator has already asked for as a
  /// whole — see where the screen is shown below. Never for a file, a deep
  /// link, or anything an extension can reach.
  bool askConsent = true,

  /// Whether an install of a key is already under way ([ExtensionInstaller.
  /// isActive]) — for a caller that learns the key only from the bundle. Two
  /// installs of one key overlapping land whichever finishes last, which need
  /// not be the one the operator chose last.
  bool Function(String key)? isBusy,

  /// Runs before a refusal dialog opens, so whatever progress the caller
  /// posted is not left standing behind a sentence saying it failed.
  VoidCallback? beforeRefusal,
}) async {
  if (refusedInKiosk()) return null;
  final InspectedBundle bundle;
  try {
    bundle = await store.inspect(await read(), provenance: provenance, linkPublisher: link == null ? null : linkPublisherOf(link));
  } catch (e, stack) {
    // A BundleException is a sentence about this file and nothing more needs
    // saying. Anything else is a defect — a picker handing back a file that
    // has since gone, a decoder bug, running out of memory — and reporting it
    // is what lets ErrorPolicy decide, instead of this catch deciding for it.
    if (e is! BundleException) {
      ErrorReportingService.report(e, stack, context: 'extension-install:inspect');
    }
    // Logged even with nobody left to tell: a panel closing mid-decode must
    // not make the failure disappear entirely.
    beforeRefusal?.call();
    if (!context.mounted) {
      debugPrint('[extensions] install failed after the panel closed: $e');
      return null;
    }
    await showInstallRefusal(context, e is BundleException ? e.message : '$e');
    return null;
  }

  if (!context.mounted) return null;
  if (isBusy?.call(bundle.key) ?? false) {
    await showInstallRefusal(context, context.t.extensionsPanel.installAlreadyRunning(name: bundle.name));
    return null;
  }
  // Asked for every install, and for every update taken one at a time.
  // Comparing capabilities would let a version through silently on the
  // strength of the key alone — and the code behind that key can have changed
  // completely, since nothing about the code is compared.
  //
  // [askConsent] false is the ONE exception: Update all is a single press on a
  // list the operator is looking at, naming every extension it will take — its
  // confirmation, which also says what each becomes, or an update notice that
  // named them all. Asking five times for the one thing they asked for once is
  // how an operator learns to press through the screen without reading it,
  // which costs more than it buys. Except for an update asking for more than
  // the operator granted the version it replaces: nothing on that list says
  // so, and a grant like `requiresRadioRaw` keys the transmitter.
  //
  // Nor for one from somewhere other than the installed copy: whether it may
  // use that copy's saved logins is the operator's to answer, which nothing
  // on that list asks.
  //
  // Not knowing is not "the same": the install stops rather than take the
  // answer that hands the saved logins over.
  final String? installedSource;
  try {
    installedSource = await replacedSource(bundle);
  } catch (e, stack) {
    ErrorReportingService.report(e, stack, context: 'extension-install:source', told: true);
    beforeRefusal?.call();
    if (context.mounted) await showInstallRefusal(context, context.t.extensionsPanel.installSourceUnknown(name: bundle.name));
    return null;
  }
  if (!context.mounted) return null;
  var committing = bundle;
  if (askConsent || installedSource != null || await _asksMore(store, bundle)) {
    final replacing = await _isInstalled(store, bundle);
    if (!context.mounted) return null;
    if (!await showConsentDialog(
      context,
      bundle: bundle,
      replacing: replacing,
      from: from,
      channel: releaseChannel ?? provenance?.channel,
      screenshots: screenshots,
    )) {
      return null;
    }
    if (installedSource != null) {
      if (!context.mounted) return null;
      switch (await showSecretsQuestion(context, bundle: bundle, installedSource: installedSource)) {
        case null:
          return null;
        case true:
          committing = bundle.keepingSecrets();
        case false:
          break;
      }
    }
    // Asked again: another install of this key can have started while the
    // operator was reading.
    if (isBusy?.call(bundle.key) ?? false) {
      if (context.mounted) await showInstallRefusal(context, context.t.extensionsPanel.installAlreadyRunning(name: bundle.name));
      return null;
    }
  }

  try {
    await commit(committing);
  } on SecretsNotRemoved catch (e, stack) {
    // Nothing was written: the installed copy still runs, so this is not the
    // incomplete install below.
    ErrorReportingService.report(e, stack, context: 'extension-install:secrets', told: true);
    if (context.mounted) await showInstallRefusal(context, context.t.extensionsPanel.secretsNotRemoved(name: bundle.name));
    return null;
  } on SecretsNotCarried catch (e, stack) {
    // Refused before the write, like the case above.
    ErrorReportingService.report(e, stack, context: 'extension-install:carry', told: true);
    if (context.mounted) await showInstallRefusal(context, context.t.extensionsPanel.secretsNotCarried(name: bundle.name));
    return null;
  } catch (e, stack) {
    // The install replaces the extension's directory before writing the new
    // one, so a failure here can leave a previously working extension gone.
    // Saying which one, and that it may need reinstalling, is the least this
    // owes the operator — a bare zone notice names nothing.
    ErrorReportingService.report(e, stack, context: 'extension-install:commit');
    if (context.mounted) await showInstallRefusal(context, context.t.extensionsPanel.installIncomplete(name: bundle.name));
    return null;
  }
  return bundle.name;
}

/// Install or Update from the catalog — the panel's button and a catalog deep
/// link take this one path. The same consent screen as a file, over bytes the
/// service matches to the listing's sha256 before the store re-checks them,
/// with the provenance the store records for the key; a built-in key is
/// refused before any download, with the sentence a file with that key gets.
/// Returns the installed extension's name, or null if nothing was installed.
///
/// The download and the install post their progress through
/// [ExtensionInstaller], under the release's key from the first byte — which
/// is what the Extensions panel's row for it mirrors. [name] titles that
/// progress until the bundle names itself; the key stands in without one.
///
/// [track] is the channel a link asked for, recorded as the key's track when
/// it is rougher than the release's own: a link to an extension's unstable
/// page that lands on a stable release is still the operator choosing
/// unstable, and its next unstable release must reach them.
///
/// [replacing] is the installed key the catalog says [release]'s replaces —
/// see [ExtensionService.installBundle].
Future<String?> installFromCatalog(
  BuildContext context, {
  required HaLoServices services,
  required CatalogRelease release,
  String? name,
  bool askConsent = true,
  CatalogChannel track = CatalogChannel.stable,
  String? replacing,

  /// The extension's screenshots from the listing that named [release]:
  /// what the consent screen shows of it beside what it can reach.
  List<CatalogScreenshot> screenshots = const [],
}) async {
  if (refusedInKiosk()) return null;
  final store = services.extensions.installed;
  // A press that did nothing at all, with no message and no log, is the one
  // outcome nobody could report.
  if (store == null) {
    debugPrint('[extensions] catalog install of ${release.key} before the installed store was ready');
    return null;
  }
  final installer = services.extensionInstaller;
  final label = name ?? release.key;
  // A second download racing the first lands whichever finishes last. Said,
  // not merely logged: a press from outside the panel (the Activities view)
  // has no row showing the first one under way.
  if (installer.isActive(release.key)) {
    services.statusBar.setMessage(
      key: 'extensions:installBusy',
      text: t.extensionsPanel.installAlreadyRunning(name: label),
      dismissAfter: StatusBarService.completedDismissDelay,
    );
    return null;
  }
  final catalog = services.catalog;
  final provenance = BundleProvenance(host: catalog.host, sha256: release.sha256, version: release.version, channel: release.channel.widen(track));
  try {
    store.checkKeyInstallable(release.key, provenance: provenance);
  } on BundleException catch (e) {
    await showInstallRefusal(context, e.message);
    return null;
  }
  if (!context.mounted) return null;
  // The job belongs to the app, not to the screen it was started from: a
  // download outlives the panel that asked for it, and every step below
  // stops once its context unmounts — closing the Extensions panel part way
  // through Update all would silently drop the updates still to come. The
  // root navigator is there for the life of the app, and its dialogs are the
  // same dialogs.
  final appContext = Navigator.of(context, rootNavigator: true).context;
  final installed = await installer.run(
    release.key,
    () => installExtensionFromBytes(
      appContext,
      store: store,
      read: () async {
        // Posted before the request goes out: the first chunk can be many
        // seconds away, and until it arrives nothing would say anything is
        // happening — from the notice, with no row on screen, nothing at all.
        installer.downloading(release.key, label, null);
        final bytes = await catalog.download(release, onProgress: (fraction) => installer.downloading(release.key, label, fraction));
        // What the row and the footer say while the consent screen is up:
        // the install is waiting on the operator, not on the app.
        if (askConsent) installer.awaitingApproval(release.key, label);
        return bytes;
      },
      from: catalog.host,
      provenance: provenance,
      releaseChannel: release.channel,
      screenshots: screenshots,
      commit: commitThroughInstaller(services, replacing: replacing),
      replacedSource: services.extensions.replacedSource,
      askConsent: askConsent,
      beforeRefusal: () => installer.clearProgress(release.key),
    ),
  );
  if (installed == null) return null;
  // No per-key event: the catalog's keys are whatever anyone published,
  // which is unbounded cardinality and leaks what the operator uses (the
  // same reason settings_view reports every extension panel as one).
  services.track('extension_installed', {});
  return installed;
}

/// The `commit` every install passes: [ExtensionService.installBundle] in the
/// installer's queue, which posts "Installing…" and then "Installed" in the
/// footer under the bundle's key.
///
/// Whatever the bytes came from, the update check hears of it: an offer an
/// install from a file has overtaken is one the notice must stop making.
Future<void> Function(InspectedBundle) commitThroughInstaller(HaLoServices services, {String? replacing}) => (bundle) async {
  await services.extensionInstaller.commit(bundle.key, bundle.name, () => services.extensions.installBundle(bundle, replacing: replacing));
  services.catalogUpdateCheck.noteInstalled(bundle.key, bundle.version);
  if (replacing != null) services.catalogUpdateCheck.noteReplaced(replacing);
};

/// Update all — from the Extensions panel or the update notice: one
/// confirmation naming every extension it will take and what each becomes
/// (none when the notice already named them all — see [named]), then the
/// updates in place.
///
/// The confirmation lives HERE, and not with the callers, because it is what
/// the skipped consent screens rest on: a function that could skip them
/// without it is one call away from installing unseen code.
///
/// [named] is the keys the press that started this already put in front of
/// the operator by name — the update notice's text. When it covers everything
/// taken, that press WAS the confirmation, and the same names again in a
/// dialog is asking twice. A caller passes only what it actually showed.
///
/// [entries] is whatever the caller offers; only what is still behind what is
/// installed, and not already under way, is taken. A check's offer can go
/// stale — an extension updated from a file since — and taking it anyway
/// reinstalls or downgrades without a word.
///
/// Started together, not one after another: the downloads run side by side,
/// and the installer queues the installs, each of which restarts the runtime.
/// Every row then shows where it is from the press on, rather than the list
/// sitting unchanged until each one's turn comes.
Future<void> updateAllFromCatalog(
  BuildContext context, {
  required HaLoServices services,
  required List<CatalogEntry> entries,
  Set<String> named = const {},
}) async {
  final locale = LocaleSettings.currentLocale.languageCode;
  final installed = {
    for (final info in services.extensions.availableExtensions)
      if (info.isInstalled) info.key: info,
  };
  final taken = [
    for (final entry in entries)
      if (installed[entry.key] case final info? when entry.isNewerThan(info.version) && !services.extensionInstaller.isActive(entry.key))
        (entry: entry, info: info),
  ];
  if (taken.isEmpty) {
    // A press that answers nothing is a button that looks broken. Either the
    // offers were overtaken — installed since, from a file or a link — and the
    // notice has nothing left to offer, or what is left is already running.
    final underWay = entries.any((entry) => services.extensionInstaller.isActive(entry.key));
    if (!underWay) services.statusBar.dismissNotice(CatalogUpdateCheck.noticeKey);
    services.statusBar.setMessage(
      key: 'extensions:updateAll',
      text: underWay ? t.extensionsPanel.updatesUnderWay : t.extensionsPanel.updatesNothingLeft,
      dismissAfter: StatusBarService.completedDismissDelay,
    );
    return;
  }
  final confirmed =
      taken.every((update) => named.contains(update.entry.key)) ||
      await _confirmUpdateAll(context, updates: [for (final (:entry, :info) in taken) (name: info.nameFor(locale), from: info.version, to: entry.version)]);
  if (!confirmed || !context.mounted) return;
  // The notice offers this same job; with it under way, that is asking twice.
  services.statusBar.dismissNotice(CatalogUpdateCheck.noticeKey);
  await Future.wait([
    for (final (:entry, :info) in taken)
      // No consent screen per extension: the confirmation above (or the
      // notice) named every one of these, and asking again once per entry
      // makes a five-tap chore of the button that exists to avoid one.
      //
      // Each reported on its own: Future.wait surfaces only the first error,
      // and the rest would leave no trace at all.
      installFromCatalog(
        context,
        services: services,
        release: entry.release,
        name: info.nameFor(locale),
        askConsent: false,
        // Shown only by an update asking for more than was granted (above).
        screenshots: entry.screenshots,
      ).then<void>((_) {}, onError: (Object e, StackTrace stack) => ErrorReportingService.report(e, stack, context: 'extension-update-all')),
  ]);
}

/// Whether [bundle] asks for more than the version it would replace was
/// granted. A version that cannot be read is taken as granting nothing, so
/// the operator is asked rather than not.
Future<bool> _asksMore(InstalledExtensions store, InspectedBundle bundle) async {
  try {
    final installed = await store.installedBundle(bundle.key);
    return installed == null || bundle.asksMoreThan(installed);
  } catch (e) {
    debugPrint('[extensions] could not read what ${bundle.key} was granted: $e');
    return true;
  }
}

/// Whether [bundle] is replacing something, which is only how the screen is
/// worded. A store that cannot answer says no — the wrong word on a dialog is
/// a smaller failure than refusing to show one.
Future<bool> _isInstalled(InstalledExtensions store, InspectedBundle bundle) async {
  try {
    return await store.isInstalled(bundle.key);
  } catch (e) {
    debugPrint('[extensions] could not tell whether ${bundle.key} is installed: $e');
    return false;
  }
}

/// Why an install did not happen, in the install flow's own dialog — for a
/// refusal decided before the flow starts (a catalog key that is built in)
/// as much as for one it decides itself.
Future<void> showInstallRefusal(BuildContext context, String message) => showHaloDialog<void>(
  context: context,
  builder: (context) => HaloDialog(
    title: Text(context.t.extensionsPanel.installFailed),
    content: Text(message),
    // The way out goes in `cancel:`, not `actions:` — see HaloDialog and
    // dialog_footer_convention_test.
    cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
  ),
);

/// Asks whether [bundle], replacing an installed copy that came from
/// [installedSource] ([installSource]), may use the logins and passwords
/// saved for that copy. True to let it, false to remove them, null to stop
/// the install: a dismissal is neither answer.
Future<bool?> showSecretsQuestion(BuildContext context, {required InspectedBundle bundle, required String installedSource}) => showHaloDialog<bool>(
  context: context,
  builder: (context) {
    final t = context.t.extensionsPanel;
    return HaloDialog(
      title: Text(t.secretsTitle(name: bundle.name)),
      content: Text(t.secretsQuestion(name: bundle.name, source: _sourceName(bundle.source), installedSource: _sourceName(installedSource))),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(t.secretsRemove)),
        FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(t.secretsAllow)),
      ],
    );
  },
);

/// How an [installSource] reads to the operator: a host as itself.
String _sourceName(String source) => switch (source) {
  'ham2k' => t.extensionsPanel.sourceHam2k,
  'file' => t.extensionsPanel.sourceFile,
  _ => source.substring(source.indexOf(':') + 1),
};

/// Shows what [bundle] will be able to reach, and returns whether the operator
/// agreed to it.
Future<bool> showConsentDialog(
  BuildContext context, {
  required InspectedBundle bundle,
  required bool replacing,
  String? from,
  CatalogChannel? channel,
  List<CatalogScreenshot> screenshots = const [],
}) async =>
    await showHaloDialog<bool>(
      context: context,
      builder: (context) => _ConsentDialog(bundle: bundle, replacing: replacing, from: from, channel: channel, screenshots: screenshots),
    ) ??
    false;

/// The consent screen's warning over an unstable or bleeding release.
@visibleForTesting
class PreReleaseWarning extends StatelessWidget {
  final CatalogChannel channel;

  const PreReleaseWarning({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    final t = context.t.extensionsPanel;
    return _WarningBox(text: channel == CatalogChannel.bleeding ? t.bleedingReleaseWarning : t.unstableReleaseWarning);
  }
}

/// A warning the consent screen leads with, in the error container.
class _WarningBox extends StatelessWidget {
  final String text;

  const _WarningBox({required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(color: colors.errorContainer, borderRadius: BorderRadius.circular(8)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(MdiIcons.alertOutline, size: 18, color: colors.onErrorContainer),
          const SizedBox(width: Space.md),
          Expanded(
            child: Text(text, style: TextStyle(color: colors.onErrorContainer)),
          ),
        ],
      ),
    );
  }
}

/// What the extension will be able to reach, and a decision about it.
class _ConsentDialog extends StatelessWidget {
  final InspectedBundle bundle;
  final bool replacing;

  /// Where the bundle came from, when that is not the operator's own disk.
  final String? from;

  /// The catalog channel the release lives on; null for anything that did
  /// not come from the catalog.
  final CatalogChannel? channel;

  /// The catalog's screenshots of the extension; empty for a file.
  final List<CatalogScreenshot> screenshots;

  const _ConsentDialog({required this.bundle, required this.replacing, this.from, this.channel, this.screenshots = const []});

  @override
  Widget build(BuildContext context) {
    final t = context.t.extensionsPanel;
    final theme = Theme.of(context);
    final about = bundle.aboutFor(LocaleSettings.currentLocale.languageTag);

    return HaloDialog(
      // The extension's own name, and nothing wrapped around it. Whether
      // this is an install or an update is what the primary button says, and
      // saying it twice cost the name the room it needs — some are long, and
      // the name is the thing the operator is actually deciding about.
      title: Text(bundle.name),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (bundle.version.isNotEmpty) Text(t.installVersion(version: bundle.version), style: theme.textTheme.bodySmall),
          // First and in the error container, ahead of anything else to
          // read: the operator is about to run code its publisher has not
          // called finished, and every other line on this screen reads the
          // same for a finished release.
          if (channel case final channel? when channel != CatalogChannel.stable) ...[const SizedBox(height: Space.md), PreReleaseWarning(channel: channel)],
          // Beside the pre-release warning and ahead of the grants: an
          // assistant acts on the operator's session unasked, which no line
          // of the capability list below conveys.
          if (bundle.registersAssistant) ...[const SizedBox(height: Space.md), _WarningBox(text: t.assistantWarning)],
          // The catalog holds a release to its rules and can pull one; a
          // file, or a link to anywhere else, reached this screen past both.
          // Said here and not left to the "Downloaded from" line, which a
          // file has none of and which names a host, not what that means.
          if (channel == null) ...[const SizedBox(height: Space.md), _WarningBox(text: t.notFromCatalog)],
          // Named prominently, not tucked away: a bundle that arrived from a
          // link is one the operator did not choose off their own disk, and
          // where it came from is most of what tells them whether to trust
          // it.
          if (from != null) ...[
            const SizedBox(height: Space.sm),
            _Capability(
              icon: MdiIcons.downloadOutline,
              label: t.installedFrom(source: from!),
            ),
          ],
          if (bundle.description != null) ...[const SizedBox(height: Space.md), Text(bundle.description!)],
          if (screenshots.isNotEmpty) ...[const SizedBox(height: Space.md), ExtensionScreenshotStrip(screenshots: screenshots, title: bundle.name, height: 88)],
          const SizedBox(height: Space.xl),
          // The capabilities, given the most room. The domains list is not a
          // summary of this extension's network access — it IS that access,
          // since host.fetch permits nothing else.
          if (!bundle.claimsCapabilities)
            Text(t.noCapabilities, style: theme.textTheme.bodyMedium)
          else ...[
            Text(t.canReach, style: theme.textTheme.titleSmall),
            const SizedBox(height: Space.sm),
            for (final domain in bundle.domains) _Capability(icon: MdiIcons.web, label: _domainGrantLabel(domain)),
            for (final host in bundle.webSockets) _Capability(icon: MdiIcons.accessPointNetwork, label: _socketGrantLabel(host)),
            for (final MapEntry(key: protocol, value: directions) in _spokenProtocols(bundle.protocols).entries)
              _Capability(icon: MdiIcons.lan, label: _protocolGrantLabel(protocol, directions)),
            if (bundle.requiresLocation) _Capability(icon: MdiIcons.crosshairsGps, label: t.canUseLocation),
            // One line, the strongest one: raw implies write, and write read.
            if (bundle.requiresRadioRaw)
              _Capability(icon: MdiIcons.radio, label: t.canCommandRadioRaw)
            else if (bundle.requiresRadioWrite)
              _Capability(icon: MdiIcons.radio, label: t.canControlRadio)
            else if (bundle.requiresRadioRead)
              _Capability(icon: MdiIcons.radio, label: t.canReadRadio),
            if (bundle.requiresClusterRead)
              _Capability(icon: MdiIcons.accessPointNetwork, label: _clusterGrantLabel(bundle.requiresClusterCommand, bundle.requiresClusterSpot)),
            if (bundle.allowUserAgentOverride) _Capability(icon: MdiIcons.cardAccountDetailsOutline, label: t.canSetUserAgent),
            if (bundle.requiresSettingsWrite) _Capability(icon: MdiIcons.cogOutline, label: t.canChangeSettings),
            if (bundle.requiresDraftWrite) _Capability(icon: MdiIcons.pencilOutline, label: t.canChangeDraft),
            if (bundle.contactClaims.isNotEmpty) _Capability(icon: MdiIcons.noteEditOutline, label: _contactClaimsLabel(bundle.contactClaims)),
            if (bundle.requiresLogWrite) _Capability(icon: MdiIcons.bookPlusOutline, label: t.canLogQsos),
            if (bundle.requiresLayoutControl) _Capability(icon: MdiIcons.viewDashboardOutline, label: t.canControlLayouts),
            if (bundle.requiresThemeControl) _Capability(icon: MdiIcons.paletteOutline, label: t.canControlTheme),
            if (bundle.requiresCapture) _Capability(icon: MdiIcons.playlistPlus, label: t.canCapture),
            if (bundle.requiresAnyDataFileUrl) _Capability(icon: MdiIcons.downloadNetworkOutline, label: t.canDownloadAnyUrl),
          ],
          const SizedBox(height: Space.xl),
          // What no manifest asks for and every extension has. The list above
          // reads as the whole of what is being agreed to, and "asks for
          // nothing outside the app" as nothing at all, unless this says
          // what "inside the app" already includes.
          Text(t.alwaysCan, style: theme.textTheme.titleSmall),
          const SizedBox(height: Space.sm),
          _Capability(icon: MdiIcons.bookOpenVariantOutline, label: t.alwaysLogs),
          _Capability(icon: MdiIcons.accountOutline, label: t.alwaysProfile),
          _Capability(icon: MdiIcons.messageOutline, label: t.alwaysDialogs),
          const SizedBox(height: Space.xl),
          Text(t.sandboxNote, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          // After what it may reach, and folded: the question this screen
          // asks is whether to grant that, and a page of the author's own
          // prose above it would push the answer out of view. Shut, the
          // screen is as tall as it was without one.
          if (about != null) ...[const SizedBox(height: Space.md), _FoldedAbout(markdown: about)],
        ],
      ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
      actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(replacing ? t.updateAction : t.installAction))],
    );
  }
}

/// How one `domains` entry reads to the operator. The `local` entry names no
/// host, so it says what it admits instead.
String _domainGrantLabel(String entry) => entry == localNetworkEntry ? t.extensionsPanel.canReachLocalNetwork : entry;

/// How one `webSockets` entry reads to the operator. The `local` entry names
/// no host, so it says what it admits instead.
String _socketGrantLabel(String entry) =>
    entry == localNetworkEntry ? t.extensionsPanel.canHoldLocalConnection : t.extensionsPanel.canHoldConnection(host: entry);

/// The `protocols` entries the app speaks, in the directions it has. What
/// an entry outside them claims is never granted, so it is never shown.
Map<String, List<String>> _spokenProtocols(Map<String, List<String>> protocols) => {
  for (final MapEntry(key: name, value: directions) in protocols.entries)
    if (networkProtocols[name] case final protocol?)
      if (directions.where(protocol.directions.contains).toList() case final spoken when spoken.isNotEmpty) name: spoken,
};

/// How one `protocols` entry reads to the operator: the program, and
/// whether the extension hears it, talks to it, or both.
String _protocolGrantLabel(String protocol, List<String> directions) {
  final program = networkProtocols[protocol]!.program;
  final hears = directions.contains('listen');
  final sends = directions.contains('transmit');
  return hears && sends
      ? t.extensionsPanel.canHearAndSendProgram(program: program)
      : sends
      ? t.extensionsPanel.canSendProgram(program: program)
      : t.extensionsPanel.canHearProgram(program: program);
}

/// The programs whose contacts [claims] lets an extension write as they are
/// saved, each once: a program's activation and hunting types are one to the
/// operator. A qualified claim is named too, since it is written for as well.
String _contactClaimsLabel(List<String> claims) => t.extensionsPanel.canFillContacts(
  programs: {
    for (final claim in claims)
      if (refClaimOf(claim) case (:final type, :final code)?) _programName([activityScopeWord(type), ?code].join('-')),
  }.join(', '),
);

/// One line for the cluster, the strongest level declared: each includes
/// the ones below it.
String _clusterGrantLabel(bool command, bool spot) => command
    ? t.extensionsPanel.canCommandCluster
    : spot
    ? t.extensionsPanel.canSpotCluster
    : t.extensionsPanel.canReadCluster;

class _Capability extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Capability({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(width: Space.md),
          Expanded(child: Text(label)),
        ],
      ),
    );
  }
}

/// Confirms removing an installed extension. Returns true when the operator
/// agreed.
Future<bool> confirmUninstall(BuildContext context, {required String name, String? body}) async {
  return await showHaloDialog<bool>(
        context: context,
        builder: (context) => HaloDialog(
          title: Text(context.t.extensionsPanel.uninstallTitle(name: name)),
          content: Text(body ?? context.t.extensionsPanel.uninstallBody),
          cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
          // Removing is this dialog's whole purpose, so here — unlike the
          // details dialog it was opened from — the destructive verb IS the
          // primary action and takes the trailing edge, with the way out to
          // its left. In the error colour, because it is the press that
          // cannot be undone.
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              child: Text(context.t.extensionsPanel.uninstallAction),
            ),
          ],
        ),
      ) ??
      false;
}

/// The one screen Update all shows, in place of the per-extension consent it
/// skips ([installExtensionFromBytes]'s `askConsent`).
///
/// It names every extension it will take and what each becomes, because the
/// press that opened it may have been on a notice naming two of five. It is
/// still a weaker screen than the one it replaces — it does not say what any
/// of them will be able to reach — so it stays a confirmation of a job the
/// operator started, never a way to start one.
Future<bool> _confirmUpdateAll(BuildContext context, {required List<({String name, String? from, String to})> updates}) async {
  final t = context.t.extensionsPanel;
  final theme = Theme.of(context);
  return await showHaloDialog<bool>(
        context: context,
        builder: (context) => HaloDialog(
          title: Text(t.updateAllTitle(count: updates.length)),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final update in updates)
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.xs),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: update.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: '  ${update.from ?? ''} → ${update.to}',
                          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
          // Confirming is this dialog's whole purpose, so the verb takes the
          // trailing edge and the way out sits to its left — the same shape as
          // the remove confirmation.
          actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(t.updateAllAction))],
        ),
      ) ??
      false;
}

/// What the operator chose in the details dialog, or null if they closed it.
enum ExtensionDetailsAction { uninstall, update, followStable }

/// Everything the app knows about one extension, and what can be done about
/// it — the dialog behind an extension row's info button.
///
/// The row itself carries a name, a description and a switch, which is what
/// an operator scanning the list needs. Everything else about an extension —
/// where it came from, what it can reach, what it plugs into — is here rather
/// than crowding fifty rows with it.
///
/// [update] is the release the catalog offers when that is newer than what is
/// installed; null means there is nothing to move to. [channel] is the
/// catalog track the extension follows. [about] is the extension's longer
/// story in markdown, already in the operator's language, when it has one;
/// [images] is the store an installed one draws its own images from. The dialog only ever ANSWERS: acting
/// is the panel's, which owns the applying state and the status bar.
Future<ExtensionDetailsAction?> showExtensionDetails(
  BuildContext context, {
  required ExtensionInfo info,
  required String locale,
  String? installedFrom,
  IconData? installedFromIcon,
  String? updateVersion,
  CatalogChannel channel = CatalogChannel.stable,
  List<CatalogScreenshot> screenshots = const [],
  String? about,
  InstalledExtensions? images,
}) => showHaloDialog<ExtensionDetailsAction>(
  context: context,
  builder: (context) => _DetailsDialog(
    info: info,
    locale: locale,
    installedFrom: installedFrom,
    installedFromIcon: installedFromIcon,
    updateVersion: updateVersion,
    channel: channel,
    screenshots: screenshots,
    about: about,
    images: images,
  ),
);

class _DetailsDialog extends StatelessWidget {
  final ExtensionInfo info;
  final String locale;
  final String? installedFrom;

  /// The icon for [installedFrom] — a download is not what a pre-installed
  /// bundle did, and the caller is the only thing that knows which it was.
  final IconData? installedFromIcon;
  final String? updateVersion;
  final CatalogChannel channel;
  final List<CatalogScreenshot> screenshots;
  final String? about;

  const _DetailsDialog({
    required this.info,
    required this.locale,
    required this.installedFrom,
    required this.installedFromIcon,
    required this.updateVersion,
    required this.channel,
    required this.screenshots,
    required this.about,
    required this.images,
  });

  /// Where an installed extension's `about` draws its own images from; null
  /// draws none.
  final InstalledExtensions? images;

  @override
  Widget build(BuildContext context) {
    final t = context.t.extensionsPanel;
    final theme = Theme.of(context);
    final description = info.descriptionFor(locale);
    // The app's own extensions are at whatever version the app is, which is
    // not a version anybody can act on — the row says so instead of a number,
    // and so does this.
    final version = info.isInstalled ? info.version : null;
    final contactClaims = contactWriteClaims(info.hooks);
    // The same things `InspectedBundle.claimsCapabilities` asks of a bundle
    // at install, asked of the extension afterwards.
    final claimsCapabilities =
        info.domains.isNotEmpty ||
        info.webSockets.isNotEmpty ||
        _spokenProtocols(info.protocols).isNotEmpty ||
        info.requiresLocation ||
        info.requiresRadioRead ||
        info.requiresRadioWrite ||
        info.requiresRadioRaw ||
        info.requiresClusterRead ||
        info.requiresClusterSpot ||
        info.requiresClusterCommand ||
        info.requiresSettingsWrite ||
        info.requiresDraftWrite ||
        contactClaims.isNotEmpty ||
        info.requiresLogWrite ||
        info.requiresLayoutControl ||
        info.requiresThemeControl ||
        info.requiresCapture ||
        info.requiresAnyDataFileUrl ||
        info.allowUserAgentOverride;
    final hookLabels = extensionHookLabels(info.hooks, t);

    return HaloDialog(
      title: Text(info.nameFor(locale)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (version != null) Text(t.installVersion(version: version), style: theme.textTheme.bodySmall),
          if (description != null) ...[const SizedBox(height: Space.md), Text(description)],
          if (screenshots.isNotEmpty) ...[
            const SizedBox(height: Space.md),
            ExtensionScreenshotStrip(screenshots: screenshots, title: info.nameFor(locale), height: 88),
          ],
          if (about case final about?) ...[
            const SizedBox(height: Space.md),
            if (images case final images?)
              ExtensionMarkdownImages(
                store: images,
                extensionKey: info.key,
                child: ExtensionAbout(markdown: about),
              )
            else
              ExtensionAbout(markdown: about),
          ],
          const SizedBox(height: Space.xl),
          // Where it came from, in the same words the consent screen used
          // when it arrived. For an extension the app ships there is nothing
          // to say beyond that it does.
          _Capability(icon: installedFromIcon ?? MdiIcons.packageVariantClosed, label: installedFrom ?? t.builtIn),
          // The track, and the way back off it, together: the line is what
          // makes the button make sense, and stable has neither.
          if (channel != CatalogChannel.stable) ...[
            _Capability(icon: MdiIcons.flaskOutline, label: channel == CatalogChannel.bleeding ? t.followsBleeding : t.followsUnstable),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(onPressed: () => Navigator.of(context).pop(ExtensionDetailsAction.followStable), child: Text(t.followStableAction)),
            ),
          ],
          const SizedBox(height: Space.xl),
          // The same capability list the operator agreed to at install, so
          // "what did I let this reach" is answerable afterwards and not only
          // in the moment.
          if (!claimsCapabilities)
            Text(t.noCapabilities, style: theme.textTheme.bodyMedium)
          else ...[
            Text(t.canReach, style: theme.textTheme.titleSmall),
            const SizedBox(height: Space.sm),
            for (final domain in info.domains) _Capability(icon: MdiIcons.web, label: _domainGrantLabel(domain)),
            for (final host in info.webSockets) _Capability(icon: MdiIcons.accessPointNetwork, label: _socketGrantLabel(host)),
            for (final MapEntry(key: protocol, value: directions) in _spokenProtocols(info.protocols).entries)
              _Capability(icon: MdiIcons.lan, label: _protocolGrantLabel(protocol, directions)),
            if (info.requiresLocation) _Capability(icon: MdiIcons.crosshairsGps, label: t.canUseLocation),
            if (info.requiresRadioRaw)
              _Capability(icon: MdiIcons.radio, label: t.canCommandRadioRaw)
            else if (info.requiresRadioWrite)
              _Capability(icon: MdiIcons.radio, label: t.canControlRadio)
            else if (info.requiresRadioRead)
              _Capability(icon: MdiIcons.radio, label: t.canReadRadio),
            if (info.requiresClusterRead || info.requiresClusterSpot || info.requiresClusterCommand)
              _Capability(icon: MdiIcons.accessPointNetwork, label: _clusterGrantLabel(info.requiresClusterCommand, info.requiresClusterSpot)),
            if (info.allowUserAgentOverride) _Capability(icon: MdiIcons.cardAccountDetailsOutline, label: t.canSetUserAgent),
            if (info.requiresSettingsWrite) _Capability(icon: MdiIcons.cogOutline, label: t.canChangeSettings),
            if (info.requiresDraftWrite) _Capability(icon: MdiIcons.pencilOutline, label: t.canChangeDraft),
            if (contactClaims.isNotEmpty) _Capability(icon: MdiIcons.noteEditOutline, label: _contactClaimsLabel(contactClaims)),
            if (info.requiresLogWrite) _Capability(icon: MdiIcons.bookPlusOutline, label: t.canLogQsos),
            if (info.requiresLayoutControl) _Capability(icon: MdiIcons.viewDashboardOutline, label: t.canControlLayouts),
            if (info.requiresThemeControl) _Capability(icon: MdiIcons.paletteOutline, label: t.canControlTheme),
            if (info.requiresCapture) _Capability(icon: MdiIcons.playlistPlus, label: t.canCapture),
            if (info.requiresAnyDataFileUrl) _Capability(icon: MdiIcons.downloadNetworkOutline, label: t.canDownloadAnyUrl),
          ],
          if (hookLabels.isNotEmpty) ...[
            const SizedBox(height: Space.xl),
            Text(t.detailsWhatItDoes, style: theme.textTheme.titleSmall),
            const SizedBox(height: Space.sm),
            Text(hookLabels.join(' · '), style: theme.textTheme.bodySmall),
          ],
        ],
      ),
      // Removing destroys what the extension stored, so it goes in
      // `destructive:` — the leading edge, as far from the way out as the
      // footer allows — and in the error colour, which is the one thing on
      // this dialog that cannot be undone.
      destructive: info.isInstalled
          ? TextButton(
              onPressed: () => Navigator.of(context).pop(ExtensionDetailsAction.uninstall),
              style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
              child: Text(t.uninstallAction),
            )
          : null,
      // Update is something else to DO with the extension rather than a way
      // out of the dialog, which is exactly what `secondary:` is for.
      secondary: updateVersion == null
          ? null
          : FilledButton(onPressed: () => Navigator.of(context).pop(ExtensionDetailsAction.update), child: Text(t.updateAction)),
      // Done, not Close: the footer convention retires Close, and this dialog
      // has nothing to commit (docs/design/user-interface.md §Dialogs). With
      // no `actions:` it lands on the trailing edge itself — the last button
      // on the right, which is where the way out of a dialog that only
      // reports belongs.
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
    );
  }
}

/// What an extension's declared [hooks] say it does, in the operator's words.
///
/// Most of the hook vocabulary is plumbing — how an extension attaches to the
/// app, not anything anybody chose it for — and those are dropped rather than
/// shown as their identifiers. A hook nobody has given words to is dropped for
/// the same reason: the list is what this extension is FOR, and an identifier
/// in it reads as a defect.
///
/// A reference hook names a program, and the pair is what says which side of
/// it: `ref:wwffActivation` is activating one and `ref:wwff` is hunting one —
/// but only when the activation twin is in the same list, since a contest
/// declares the plain form alone and is neither hunted nor activated.
///
/// A QUALIFIED claim (`ref:qp/ny`) is dropped: it is how an extension reaches
/// back for references logged under a type it does not publish, not something
/// anybody would choose it for, and its plain claim is in the same list
/// saying what it is. Shown, it reads as `QP/NY`.
List<String> extensionHookLabels(List<String> hooks, Translations$extensionsPanel$en t) {
  const activationSuffix = 'Activation';
  final labels = <String>[];
  for (final hook in hooks) {
    final code = Hooks.refTypeOf(hook);
    if (code == null) {
      final label = switch (hook) {
        HookCategories.account => t.hookAccount,
        HookCategories.callNotes => t.hookCallNotes,
        HookCategories.dataFile => t.hookDataFile,
        HookCategories.export => t.hookExport,
        HookCategories.lookup => t.hookLookup,
        HookCategories.scoring => t.hookScoring,
        HookCategories.spots => t.hookSpots,
        _ => null,
      };
      if (label != null) labels.add(label);
      continue;
    }
    if (refClaimOf(hook)?.code != null) continue;
    if (code.endsWith(activationSuffix)) {
      labels.add(t.hookActivating(program: _programName(code.substring(0, code.length - activationSuffix.length))));
    } else if (hooks.contains(hook + activationSuffix)) {
      labels.add(t.hookHunting(program: _programName(code)));
    } else {
      labels.add(_programName(code));
    }
  }
  return labels;
}

/// A reference type as a program is written: an abbreviation hams read in
/// capitals, with the hyphens a hook name needs turned back into spaces.
String _programName(String code) => code.replaceAll('-', ' ').toUpperCase();

/// An extension's `about`: markdown its author wrote. Links leave for the
/// browser, as a panel's do. An image is its alt text unless an
/// [ExtensionMarkdownImages] above draws it — the details of an installed
/// extension draw its own `assets/` and `data:` images; the install screen,
/// with nothing installed yet, draws none. Opening either never fetches from
/// anywhere the manifest names: pictures from elsewhere are the catalog's
/// screenshots, which it serves itself.
@visibleForTesting
class ExtensionAbout extends StatelessWidget {
  final String markdown;

  const ExtensionAbout({super.key, required this.markdown});

  @override
  Widget build(BuildContext context) => HaloMarkdown(
    data: markdown,
    selectable: true,
    onTapLink: (text, href, title) {
      if (href != null) openExternalUrl(href);
    },
  );
}

/// The install screen's `about`: shut until the operator opens it, so the
/// capabilities stay what the screen is about.
class _FoldedAbout extends StatefulWidget {
  final String markdown;

  const _FoldedAbout({required this.markdown});

  @override
  State<_FoldedAbout> createState() => _FoldedAboutState();
}

class _FoldedAboutState extends State<_FoldedAbout> {
  var _expanded = false;

  @override
  Widget build(BuildContext context) => CollapsibleSection.row(
    title: context.t.extensionsPanel.aboutSection,
    expanded: _expanded,
    onToggle: () => setState(() => _expanded = !_expanded),
    child: ExtensionAbout(markdown: widget.markdown),
  );
}
