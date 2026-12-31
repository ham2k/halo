// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What is installed and what loads: the available-extension index, `.h2kext`
// installs and uninstalls, dev-served bundles, and the enable/availability
// rules that decide the runtime's bundle set.

part of 'extension_service.dart';

/// Whether a dev-loop reload of one extension can be swapped into the running
/// runtime, or whether the runtime has to be restarted around it.
///
/// [alreadyDevServed] is the one that is easy to leave out and expensive to get
/// wrong. Build secrets are resolved ONCE, when the runtime starts, and a
/// reload deliberately does not re-resolve them — so an extension whose slot
/// was filled from the app's own assets is holding the secrets that come with
/// that, and swapping dev code into it hands them over. The reachable path is
/// not exotic: an extension that fails its FIRST build is left out of the dev
/// server's index, so the app loads that key from assets, and the author's next
/// successful save is a reload of a key that already holds real credentials
/// (HALO-425). Restarting re-resolves them against the dev provenance, which is
/// the only thing that makes them absent.
///
/// [capabilitiesUnchanged] covers the manifest flags a reload cannot carry:
/// `domains` travels with the bundle, but the rest are start-time allowlists
/// in the host ([ExtensionInfo.sameStartTimeCapabilities]).
@visibleForTesting
bool canHotSwapDevBundle({required bool runtimeAlive, required bool alreadyLoaded, required bool alreadyDevServed, required bool capabilitiesUnchanged}) =>
    runtimeAlive && alreadyLoaded && alreadyDevServed && capabilitiesUnchanged;

/// The extensions the app offers with a dev server connected: each [dev] entry
/// REPLACES the asset extension of the same key — which is what lets an author
/// iterate on a core extension itself rather than only on something new — and
/// a dev extension with a key nothing ships is appended.
///
/// Asset order is preserved, so connecting a dev server does not reshuffle the
/// Extensions panel under the operator. Two dev entries claiming one key cannot
/// happen: they arrive from a map keyed by exactly that.
List<ExtensionInfo> mergeDevExtensions(List<ExtensionInfo> fromAssets, List<ExtensionInfo> dev) {
  if (dev.isEmpty) return fromAssets;
  final byKey = {for (final info in dev) info.key: info};
  final unplaced = {...byKey.keys}..removeAll(fromAssets.map((info) => info.key));
  return [for (final info in fromAssets) byKey[info.key] ?? info, for (final key in unplaced) byKey[key]!];
}

/// Why a release build refuses to load [key] from a dev server, or null when
/// it may.
///
/// What the app holds for an extension follows its key, not where its code
/// came from: its stored logins, its settings, and for `ham2k-lofi` the sync
/// device key. In a release build the dev server is whatever address the
/// operator typed, so it may serve only a key nothing else answers to: none
/// in [taken] (the extensions the app ships and the ones installed), and none
/// of the names reserved for Ham2K's own extensions. A debug build waives
/// this, which is what lets the in-repo loop iterate on `pota` itself
/// (docs/extensions/in-repo.md#the-dev-server).
@visibleForTesting
String? devKeyRefusal(String key, {required Set<String> taken}) {
  if (key.startsWith(kReservedKeyPrefix) || key == kReservedBareKey) {
    return '"$key" is a name reserved for Ham2K\'s own extensions';
  }
  if (taken.contains(key)) {
    return '"$key" is already an extension in this app; uninstall it to serve it from a dev server';
  }
  return null;
}

mixin _ExtensionInstalls {
  // Owned by the class or by another part of this library.
  ExtensionHost? get host;
  ExtensionHost? get _host;
  SettingsService? get settings;
  StatusBarService? get statusBar;
  FyiService? get fyi;
  DraftSuggestionsService get draftSuggestions;
  ExtensionThemeLayers get themeLayers;
  bool Function(String ns) _ownedBy(String bundle);
  void _dropHeldFor(Iterable<String> keys);
  CatalogService? get catalog;
  ValueNotifier<int> get runtimeGeneration;
  Future<void> writePanelConfig({required String panelKey, required List<Map<String, dynamic>> fields, required Map<String, dynamic> values});
  Set<String> get _loadedExtensionKeys;
  set _commandCatalog(List<Map<String, dynamic>>? value);
  Future<void>? get _restartFuture;
  Future<void> restartRuntime({bool fresh});
  Future<void> _restartAround(Future<void> Function() work);
  void invalidateHookContext();
  FlutterSecureStorage get _secureStorage;
  Future<({MacOsOptions mOptions, IOSOptions iOptions})> _accountItemOptions(String name);
  AccountKeyStore get accountKeys;
  Future<bool> _deleteAccountItem(String key, ({MacOsOptions mOptions, IOSOptions iOptions}) o);
  Future<void> copyExtensionSecrets({required String from, required String to});

  /// One extension's JS, from wherever that extension came from.
  Future<String> _sourceFor(ExtensionInfo info) async {
    final dev = _devBundles[info.key];
    final (origin, source) = dev != null
        ? ('devServer', dev.source)
        : info.isInstalled
        ? ('installed', await _requireInstalledStore().sourceFor(info.key))
        : ('asset', await rootBundle.loadString('assets/extensions/${info.file}'));
    _noteBundle(_readBundles, info.key, info.file, origin, source);
    return source;
  }

  /// What the running runtime loaded, by bundle (the kernel's too): where
  /// the source came from (`asset`, `installed`, `devServer`), its file, and
  /// the SHA-256 of the source — so the dev bridge can tell a bundle rebuilt
  /// on disk since launch from the one actually running. Filled only once a
  /// runtime is up with them, and empty after a start that failed: a bundle
  /// read for a runtime that never ran is not running. Recorded only while
  /// the dev bridge is installed; a release build hashes nothing.
  Map<String, Map<String, String>> get loadedBundles => Map.unmodifiable(_loadedBundles);
  final Map<String, Map<String, String>> _loadedBundles = {};

  /// The bundles read for the runtime being started, until it is up.
  final Map<String, Map<String, String>> _readBundles = {};

  void _noteBundle(Map<String, Map<String, String>> into, String key, String file, String origin, String source) {
    if (DevBridge.instance.installed) {
      into[key] = {'origin': origin, 'file': file, 'sha256': sha256.convert(utf8.encode(source)).toString()};
    }
  }

  /// Reads the list again — after anything that changes what is installed.
  /// The one held is kept until the new one is in hand: dropped first, every
  /// reader sees no extensions at all for the length of the read.
  Future<void> reloadAvailableExtensions() => loadAvailableExtensions(force: true);

  /// The catalog's copy of every retired built-in the operator had ON.
  Future<({bool landed, bool complete})> adoptTwins() => adoptCatalogTwins(
    store: _installed,
    settings: settings,
    catalog: catalog,
    available: availableExtensions,
    recordInstall: _recordInstall,
    copySecrets: copyExtensionSecrets,
    writePanelConfig: writePanelConfig,
  );

  /// The extensions the operator installed that the store does not hold
  /// (`SettingsService.extensionsInstalled`), and where each could come
  /// back from. None while the store cannot be read: that is a store
  /// failing, and offering everything back into it would fail every time.
  List<MissingExtension> missingExtensions() {
    final currentSettings = settings;
    final present = _installed?.storedKeys;
    if (currentSettings == null || present == null) return const [];
    final records = currentSettings.extensionInstalledFrom;
    final catalogHost = catalog?.host;
    return [
      for (final MapEntry(:key, value: name) in currentSettings.extensionsInstalled.entries)
        if (!present.contains(key))
          MissingExtension(
            key: key,
            name: name,
            from: switch (BundleProvenance.fromJson(records[key])?.host) {
              null => MissingFrom.file,
              kPreloadHost => MissingFrom.shipped,
              final host when host == catalogHost => MissingFrom.catalog,
              _ => MissingFrom.otherCatalog,
            },
          ),
    ];
  }

  /// Installs [entry]'s release as an extension the operator already had —
  /// never fresh, since their settings and on/off choice are still under its
  /// key — without restarting the runtime.
  Future<void> reinstallFromCatalog(CatalogEntry entry) =>
      installCatalogEntry(store: _requireInstalledStore(), catalog: catalog!, entry: entry, recordInstall: _recordInstall);

  /// Drops a missing extension from what the operator has installed, with
  /// everything it stored — the uninstall of one that is already gone, and
  /// like one, it leaves a shipped bundle switched off.
  Future<void> forgetMissingExtension(String key) async {
    await _forgetSettings(key);
    await _leaveShippedSwitchedOff(key);
    await _forgetSecrets(key);
  }

  /// Installs the `.h2kext` bundles the app ships, and answers whether
  /// anything landed — the caller re-reads the store when it did.
  Future<bool> preloadShippedExtensions() async {
    final currentSettings = settings;
    final store = _installed;
    if (currentSettings == null || store == null) return false;
    return installShippedExtensions(
      store: store,
      settings: currentSettings,
      installedVersions: {
        for (final info in availableExtensions)
          if (info.isInstalled) info.key: info.version,
      },
      recordInstall: (bundle, {required bool fresh}) => _recordInstall(bundle, fresh: fresh),
      copySecrets: copyExtensionSecrets,
      restoring: {
        for (final missing in missingExtensions())
          if (missing.from == MissingFrom.shipped) missing.key,
      },
    );
  }

  /// Installs an inspected `.h2kext` and reboots the runtime so it loads.
  ///
  /// The consent the operator gave belongs to the caller — this is the commit,
  /// and by here the asking has happened.
  ///
  /// [replacing] is an installed key the catalog says this one replaces
  /// (catalog SPEC §8.3 `redirects`): its settings, credentials, docked panels
  /// and on/off choice move onto this one, and it is uninstalled in the same
  /// restart ([_moveToReplacement]). Only AFTER this one is in the store and on
  /// record as the catalog's: carried sooner, an install that stops half-way
  /// leaves the logins under a key nothing holds, for whichever bundle next
  /// claims it ([replacedSource]).
  Future<void> installBundle(InspectedBundle bundle, {String? replacing}) async {
    final store = _requireInstalledStore();
    // Asked BEFORE the write: afterwards the key is always there.
    final fresh = !await store.isInstalled(bundle.key);
    // Gone before the new code is written, so it never runs with them — and
    // nothing is written while one may be left: the operator refused it
    // them, and only the old copy can say what they are where the keychain
    // will not list.
    if (!bundle.keepsSecrets && await replacedSource(bundle) != null) {
      final declared = await _declaredSecretNames(bundle.key);
      // Refused before anything is removed when nothing can say what there is.
      if (declared == null && !await keychainLists(_secureStorage)) throw SecretsNotRemoved(bundle.name);
      if (!await _forgetKeychainItems(bundle.key, declared: declared, declaredIsEverything: declared != null)) throw SecretsNotRemoved(bundle.name);
    }
    // Only on a FRESH install of catalog bytes: an update has its own state
    // already, and a file install of a `ham2k-` key never reaches here.
    // A replacement carries from what it replaces instead, below.
    final carried =
        fresh &&
        replacing == null &&
        bundle.provenance != null &&
        await carryPredecessorRecords(key: bundle.key, settings: settings, copySecrets: copyExtensionSecrets);
    // The extension for a program the app listened for itself, installed
    // from the catalog by any route: it takes the port and group the operator
    // set, and answers the adoption, which would otherwise fetch it again
    // after they removed it.
    final listenedFor = settings;
    if (fresh && replacing == null && bundle.provenance != null && listenedFor != null && retiredListenerTwins(listenedFor).contains(bundle.key)) {
      await carryRetiredListener(bundle.key, listenedFor, writePanelConfig: writePanelConfig);
      await listenedFor.setExtensionAdopted({...listenedFor.extensionAdopted, bundle.key: bundle.provenance!.version});
    }
    // Before the write, not only with the rest of the record: a write that
    // stops half-way leaves this bundle's code under the key, and the record
    // would go on calling it the catalog's ([isCatalogCopy]).
    final undoSource = bundle.provenance == null ? await _recordSourceAhead(bundle, store) : null;
    try {
      await store.install(bundle);
    } catch (_) {
      await undoSource?.call();
      rethrow;
    }
    // `fresh` drops a stale on/off choice; one just carried is not stale, and
    // one a replacement finds under its key wins over the one it carries.
    await _recordInstall(bundle, fresh: fresh && replacing == null && !carried);
    // But the operator just chose to install it from the catalog, which is
    // choosing to run it: a switch carried from a built-in they had off, or
    // kept from a removal that left their settings in place, would land it
    // switched off. Not for a replacement: the switch it carries is the
    // operator's choice about this very extension under its old name.
    final currentSettings = settings;
    if (fresh && replacing == null && bundle.provenance != null && currentSettings != null && currentSettings.extensionOverrides[bundle.key] == false) {
      await currentSettings.setExtensionOverrides({...currentSettings.extensionOverrides, bundle.key: true});
    }
    if (replacing != null) {
      if (await _moveToReplacement(from: replacing, to: bundle.key, fresh: fresh)) return;
      // [SecretsNotCarried] says that nothing was installed.
      throw fresh ? SecretsNotCarried(bundle.name) : StateError('the saved logins of $replacing did not all reach ${bundle.key}, which stays installed');
    }
    // Re-read, not merely dropped: an empty list for the length of the
    // restart is every panel reading it losing all its rows until the new
    // generation is up, and the restart's own sweep deciding which
    // extensions return against nothing at all.
    await _reloadBeforeRestart();
    // [fresh]: a restart already in flight (a toggle's, another install's)
    // began before this bundle was written, and would load without it.
    await restartRuntime(fresh: true);
  }

  /// Copies [from]'s settings and credentials onto [to], and its on/off
  /// choice — the one it RUNS by, which for an extension never toggled is its
  /// manifest default, and would otherwise give way to [to]'s. Copied rather
  /// than moved, like a predecessor's, and never over what [to] has: a carry
  /// that stops half-way leaves [from] installed and still configured, and
  /// the next one finishes it.
  Future<void> _carryReplaced({required String from, required String to}) async {
    final currentSettings = settings;
    if (!await carryPredecessorRecords(key: to, from: from, settings: currentSettings, copySecrets: copyExtensionSecrets)) return;
    final old = extensionInfo(from);
    final overrides = currentSettings!.extensionOverrides;
    if (old != null && !overrides.containsKey(to)) await currentSettings.setExtensionOverrides({...overrides, to: isExtensionSwitchedOn(old)});
  }

  /// Whether what answers to [key] is the catalog's own copy, or a pre-load
  /// of it: installed, on record as the catalog's, and with no dev server's
  /// bundle in front. The only copy a replaced extension's logins may move
  /// onto: any other is another publisher's, whatever its key.
  bool isCatalogCopy(String key) => (extensionInfo(key)?.isInstalled ?? false) && _isRecordedFromCatalog(key);

  bool _isRecordedFromCatalog(String key) =>
      BundleProvenance.fromJson(settings?.extensionInstalledFrom[key])?.isTrackOf(catalog?.host ?? kCatalogHost) ?? false;

  /// [from] retired in favour of [to], which is already installed — the
  /// replacement a catalog redirect offers, without the install: what [from]
  /// stored and its place on screen move to [to], and [from] is uninstalled.
  /// Refused, with nothing carried, unless [to] is the catalog's own copy
  /// ([isCatalogCopy]).
  Future<void> replaceInstalledExtension({required String from, required String to}) async {
    if (!isCatalogCopy(to) || !await _moveToReplacement(from: from, to: to, fresh: false)) throw SecretsNotCarried(extensionInfo(to)?.name ?? to);
  }

  /// Moves what [from] stored and its place on screen to [to], installed and
  /// on record as the catalog's, uninstalls [from], and restarts the runtime.
  /// Answers false, with [from] left as it was, when its logins did not all
  /// copy: [to] is then taken out again if it was installed for this ([fresh]).
  ///
  /// All of it while no runtime is up. The one before may run other code that
  /// is given whatever is stored under [to]: an earlier copy from a link or a
  /// file, a dev server's bundle, or one whose own key begins [to]'s, which
  /// defines extensions under it until a runtime starts that has [to]
  /// installed (`reservedKeys`). And the one after finds the logins at its
  /// first activation: an account hook that finds none reports itself
  /// disconnected, and the operator is asked to log in again.
  Future<bool> _moveToReplacement({required String from, required String to, required bool fresh}) async {
    final store = _requireInstalledStore();
    var copied = false;
    await _restartAround(() async {
      try {
        try {
          // Asked again here: another copy can be installed over [to] while
          // the runtime goes down. And a release build's dev server may not
          // stand in front of an installed extension ([devKeyRefusal]): it
          // would run with the logins.
          if (_isRecordedFromCatalog(to) && (devServerMayReplace || !isDevExtension(to))) {
            await _carryReplaced(from: from, to: to);
            copied = await _secretsCopied(from: from, to: to);
          }
        } finally {
          // As if it was never installed. The copies go first: with nothing
          // installed under [to], the next bundle there gets them unasked
          // ([replacedSource]).
          if (!copied && fresh) {
            await _forgetSettings(to);
            await _forgetKeychainItems(to);
            await store.uninstall(to);
            await settings?.forgetExtensionInstalls({to});
          }
        }
        if (copied) {
          await settings?.moveExtensionPanels(from: from, to: to);
          await store.uninstall(from);
          await settings?.forgetExtensionInstalls({from});
        }
      } finally {
        await _reloadBeforeRestart();
      }
      if (copied) await _forgetUninstalled(from);
    });
    return copied;
  }

  /// [reloadAvailableExtensions] ahead of a restart that must happen whatever
  /// it finds: a failure here leaves the list dropped for the boot to re-read,
  /// rather than skipping the restart that loads what was just written.
  Future<void> _reloadBeforeRestart() async {
    try {
      await reloadAvailableExtensions();
    } catch (e, stack) {
      // Dropped, so the boot re-reads it: the list still held predates what
      // was just written, and a boot from it would load without it.
      _availableExtensions = null;
      ErrorReportingService.report(e, stack, context: 'extensions:reload-before-restart');
    }
  }

  /// Records where [bundle] came from. The provenance record is written for
  /// catalog bytes and cleared for any other: a file install of a key the
  /// catalog once served must not inherit the `ham2k-` waiver. Written on the
  /// track the key already follows, or the release's own when that is
  /// rougher — never narrower, which is what keeps an unstable install taking
  /// unstable releases after a stable one updates it.
  Future<void> _recordSource(InspectedBundle bundle) async {
    final currentSettings = settings;
    if (currentSettings == null) return;
    final records = {...currentSettings.extensionInstalledFrom};
    final provenance = bundle.provenance;
    if (provenance == null) {
      if (records.remove(bundle.key) != null) await currentSettings.setExtensionInstalledFrom(records);
    } else {
      records[bundle.key] = provenance.followingAtLeast(BundleProvenance.fromJson(records[bundle.key])).toJson();
      await currentSettings.setExtensionInstalledFrom(records);
    }
    final linkPublishers = {...currentSettings.extensionLinkPublishers};
    final linkPublisher = bundle.linkPublisher;
    if (linkPublisher == null ? linkPublishers.remove(bundle.key) != null : linkPublishers[bundle.key] != linkPublisher) {
      if (linkPublisher != null) linkPublishers[bundle.key] = linkPublisher;
      await currentSettings.setExtensionLinkPublishers(linkPublishers);
    }
  }

  /// [_recordSource] ahead of the write, and what puts the records back when
  /// that write fails with the installed copy still whole, as a refused one
  /// does on the web: called a file's from then on, the catalog's copy would
  /// have the next file take its logins unasked ([replacedSource]).
  Future<Future<void> Function()?> _recordSourceAhead(InspectedBundle bundle, InstalledExtensions store) async {
    final currentSettings = settings;
    final key = bundle.key;
    final from = currentSettings?.extensionInstalledFrom[key];
    final linkPublisher = currentSettings?.extensionLinkPublishers[key];
    if (currentSettings == null || (from == null && linkPublisher == null)) {
      await _recordSource(bundle);
      return null;
    }
    Future<(String?, String?)> code() async => (await store.storage.readText(key, kManifestEntry), await store.storage.readText(key, kBundleEntry));
    final whole = await code();
    await _recordSource(bundle);
    return () async {
      if (await code() != whole) return;
      if (from != null) await currentSettings.setExtensionInstalledFrom({...currentSettings.extensionInstalledFrom, key: from});
      final linkPublishers = {...currentSettings.extensionLinkPublishers}..remove(key);
      await currentSettings.setExtensionLinkPublishers({...linkPublishers, key: ?linkPublisher});
    };
  }

  /// The settings an install touches: where it came from ([_recordSource]). A
  /// revocation of another version is over. And a catalog install of a key the
  /// store did not have — the built-in that moved to the catalog, switched off
  /// by the operator while it was built in — drops the operator's override so
  /// it runs; an UPDATE keeps it, because a switch the operator turned off is
  /// not a newer version's to turn on. Any install clears the gone-since
  /// stamp: installed, the extension is here.
  Future<void> _recordInstall(InspectedBundle bundle, {required bool fresh}) async {
    final currentSettings = settings;
    if (currentSettings == null) return;
    await _recordSource(bundle);
    await liftInstallRecordsForNewVersion(currentSettings, bundle.key, bundle.version);
    final intended = currentSettings.extensionsInstalled;
    if (intended[bundle.key] != bundle.name) await currentSettings.setExtensionsInstalled({...intended, bundle.key: bundle.name});
    // Installed, it is here: an uninstall's stamp would purge its data at the
    // next launch.
    final goneSince = currentSettings.extensionGoneSince;
    if (goneSince.remove(bundle.key) != null) await currentSettings.setExtensionGoneSince(goneSince);
    if (bundle.provenance == null || !fresh) return;
    final overrides = currentSettings.extensionOverrides;
    if (overrides.remove(bundle.key) != null) await currentSettings.setExtensionOverrides(overrides);
  }

  /// Removes an installed extension and reboots without it.
  ///
  /// Everything it stored goes with it — its settings group and the operator's
  /// enable/disable override — which is what makes this an uninstall rather
  /// than an update. Left behind, they come back silently on a reinstall: old
  /// credentials, and an extension that lands disabled with nothing to say
  /// why.
  ///
  /// Except a bundle the app ships, whose switch is left off
  /// ([_leaveShippedSwitchedOff]). A catalog reinstall still lands on
  /// ([installBundle]).
  Future<void> uninstallExtension(String key) async {
    await _requireInstalledStore().uninstall(key);
    final currentSettings = settings;
    // At once: recorded as installed and gone from the store, it is missing,
    // and a catch-up a restart starts meanwhile puts it back.
    await currentSettings?.forgetExtensionInstalls({key});
    // Re-read, not merely dropped — see [installBundle]. And BEFORE its
    // override goes: forgetting it notifies the panel, and a row still listed
    // with no override reads as on — its switch flipping on for as long as
    // the keychain takes to clear.
    await _reloadBeforeRestart();
    await _forgetUninstalled(key);
    await restartRuntime(fresh: true);
  }

  /// [SettingsService.forgetExtension] for [key], and for every extension its
  /// bundle defined under it: each kept a settings group of its own, and the
  /// bundle's key is the only handle left on them once it is gone.
  Future<void> _forgetSettings(String key) async {
    final settings = this.settings;
    if (settings == null) return;
    final owns = _ownedBy(key);
    const prefix = 'extension_';
    for (final group in settings.extensionSettingsGroups().keys.toList()) {
      final defined = group.substring(prefix.length);
      if (defined != key && owns(defined)) await settings.forgetExtension(defined);
    }
    await settings.forgetExtension(key);
  }

  /// Everything an uninstalled [key] stored, once the list no longer has it.
  Future<void> _forgetUninstalled(String key) async {
    await _forgetSettings(key);
    await _leaveShippedSwitchedOff(key);
    await _forgetSecrets(key);
    statusBar?.clearNamespace(key, owns: _ownedBy(key));
    fyi?.clearExtension(key, owns: _ownedBy(key));
    draftSuggestions.clearExtension(key, owns: _ownedBy(key));
    themeLayers.clearExtension(key, owns: _ownedBy(key));
  }

  /// Removes [key]'s keychain items, and those of the retired built-in it
  /// took over from (`ham2k-qrz`'s `qrz`): left behind, a later install of
  /// [key] from the catalog would carry them back. The built-in's are tried
  /// whatever the boot sweep recorded — but not while a macOS keychain move
  /// is pending, for the reason [forgetRetiredSecrets] gives. They are left
  /// to its sweep after the move, on its conditions: a twin still to be
  /// fetched keeps them, and the adoption that fetches it carries them back,
  /// as a reinstall does before the move.
  Future<void> _forgetSecrets(String key) async {
    await _forgetKeychainItems(key);
    if (MacKeychainMove.pending) return;
    if (predecessorBuiltInKey(key) case final builtIn?) {
      if (await _forgetKeychainItems(builtIn)) await _recordRetiredSecretsForgotten({builtIn});
    }
  }

  /// [forgetExtensionKeychainItems] for [key], with the secret names the app
  /// recorded writing and any [declared] by the extension itself; answers
  /// whether every item is known to be gone.
  Future<bool> _forgetKeychainItems(String key, {Set<String>? declared, bool declaredIsEverything = true}) async {
    final complete = await forgetExtensionKeychainItems(
      _secureStorage,
      key,
      deleteOne: (name) async => _deleteAccountItem(name, await _accountItemOptions(name)),
      named: {...?declared, ...?settings?.extensionSecretNames},
      namedIsEverything: declaredIsEverything,
    );
    try {
      await accountKeys.forgetExtension(key);
    } catch (e, stack) {
      // A private key outliving the extension that owned it is the thing
      // this exists to prevent, so a failure here is one worth knowing about.
      ErrorReportingService.report(e, stack, context: 'extension-uninstall:keys');
      return false;
    }
    if (complete) await settings?.forgetExtensionSecretNames((name) => isExtensionKeychainItemOf(name, key));
    return complete;
  }

  Future<String?> _readAccountItem(String name) async {
    final o = await _accountItemOptions(name);
    return _secureStorage.read(key: name, mOptions: o.mOptions, iOptions: o.iOptions);
  }

  Future<void> _recordRetiredSecretsForgotten(Set<String> builtIns) async {
    final currentSettings = settings;
    if (currentSettings == null) return;
    final forgotten = currentSettings.extensionRetiredSecretsForgotten;
    if (!forgotten.containsAll(builtIns)) await currentSettings.setExtensionRetiredSecretsForgotten({...forgotten, ...builtIns});
  }

  /// Removes the keychain items still stored under a retired built-in's key
  /// once nothing is left to carry them to ([twinsStillWanted]): the
  /// operator had it switched off, it has no twin, or its twin was installed
  /// — and then only once the twin is seen to hold a copy of every one, so a
  /// carry that failed, or a login the operator has since removed from the
  /// twin, leaves them where they are. A built-in is recorded only once its
  /// items are known to be gone, and tried again next launch otherwise. Its
  /// plain settings stay.
  ///
  /// Not while a macOS keychain move is pending ([MacKeychainMove]): the
  /// items are then under the name every edition shares, and the ones found
  /// there may be another edition's — still in use by it, and refused to this
  /// one anyway (errSecInvalidOwnerEdit). The first catch-up after the move
  /// sweeps; until the move completes, a fresh install of a twin carries
  /// them over.
  Future<void> forgetRetiredSecrets() async {
    final currentSettings = settings;
    if (currentSettings == null || MacKeychainMove.pending) return;
    final installed = {
      for (final info in availableExtensions)
        if (info.isInstalled) info.key,
    };
    final wanted = twinsStillWanted(currentSettings, availableExtensions).toSet();
    final forgotten = currentSettings.extensionRetiredSecretsForgotten;
    final done = <String>{};
    for (final builtIn in kRetiredBuiltIns.keys) {
      final twin = twinOf(builtIn);
      if (forgotten.contains(builtIn) || wanted.contains(twin)) continue;
      if (installed.contains(twin) && !await _secretsCopied(from: builtIn, to: twin)) continue;
      if (await _forgetKeychainItems(builtIn)) done.add(builtIn);
    }
    if (done.isNotEmpty) await _recordRetiredSecretsForgotten(done);
  }

  /// Whether everything [from] keeps in the keychain and the account key
  /// store has its copy under [to]: what makes [from]'s safe to remove.
  Future<bool> _secretsCopied({required String from, required String to}) async {
    if (!await keychainItemsCopied(_secureStorage, from: from, to: to, readOne: _readAccountItem)) return false;
    try {
      return await accountKeys.extensionCopied(from: from, to: to);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'extensions:keys-copied');
      return false;
    }
  }

  /// Where the installed copy [bundle] would replace came from
  /// ([installSource]), when that is not where [bundle] comes from — the
  /// catalog's copy replaced by a link's, a link's by a file's — and null
  /// otherwise. Such a bundle installs without the keychain items the
  /// installed copy stored unless the operator lets it keep them
  /// ([InspectedBundle.keepingSecrets]): nothing ties two bundles claiming
  /// one key to the same publisher but where they came from, and a stored
  /// login is the operator's trust in the extension they installed, not in
  /// the key.
  ///
  /// A copy the store has lost but the operator still has installed
  /// ([missingExtensions]) counts: its records and its secrets are all
  /// still there.
  Future<String?> replacedSource(InspectedBundle bundle) async {
    final currentSettings = settings;
    final store = _installed;
    if (currentSettings == null || store == null) return null;
    if (!currentSettings.extensionsInstalled.containsKey(bundle.key) && !await store.isInstalled(bundle.key)) return null;
    final installed = installSource(
      provenance: BundleProvenance.fromJson(currentSettings.extensionInstalledFrom[bundle.key]),
      linkPublisher: currentSettings.extensionLinkPublishers[bundle.key],
    );
    return installed == bundle.source ? null : installed;
  }

  /// The keychain items [key]'s running copy declares: its settings panels'
  /// secret fields and its accounts. Null when it cannot be asked — not
  /// loaded, or a call failed — which on a keychain that cannot be listed
  /// leaves nothing to say what it holds.
  Future<Set<String>?> _declaredSecretNames(String key) async {
    final host = this.host;
    if (host == null || !_loadedExtensionKeys.contains(key)) return null;
    bool owns(Object? hookKey) => hookKey is String && (hookKey == key || hookKey.startsWith('${key}_'));
    try {
      final names = <String>{};
      for (final entry in await host.invokeAll(Hooks.settingsPanelGetPanels, timeout: const Duration(seconds: 2))) {
        if (!owns(entry['key'])) continue;
        if (entry['ok'] != true) return null;
        final panels = entry['value'] is List ? entry['value'] as List : [entry['value']];
        for (final panel in panels.whereType<Map<Object?, Object?>>()) {
          final panelKey = panel['panelKey'];
          if (panelKey is! String) continue;
          final definition = await host.invoke(
            Hooks.settingsPanelGetDefinition,
            key: entry['key'] as String,
            args: {'panelKey': panelKey},
            timeout: const Duration(seconds: 5),
          );
          if (definition is! Map) return null;
          for (final element in (definition['elements'] as List? ?? const []).whereType<Map<Object?, Object?>>()) {
            if (element['type'] == 'field' && element['fieldType'] == 'secret' && element['key'] is String) {
              names.add('settingsPanel_secret_${panelKey}_${element['key']}');
            }
          }
        }
      }
      for (final entry in await host.invokeAll(Hooks.accountGetDefinition, timeout: const Duration(seconds: 2))) {
        if (!owns(entry['key'])) continue;
        if (entry['ok'] != true) return null;
        if (entry['value'] case {'kvKey': final String kvKey}) names.addAll(['account_creds_$kvKey', 'account_session_$kvKey', 'account_keys_$kvKey']);
      }
      return names;
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'extension-install:declared-secrets');
      return null;
    }
  }

  /// Records [key] switched off when it is a bundle the app pre-loads or a
  /// retired built-in's twin. The pre-load reads no switch as on — falling
  /// back to the built-in's, for a twin — so without it an app update
  /// carrying a newer copy, or the next launch for a twin the pre-load never
  /// recorded, installs again what the operator removed.
  Future<void> _leaveShippedSwitchedOff(String key) async {
    final currentSettings = settings;
    if (currentSettings == null) return;
    if (!currentSettings.extensionPreloaded.containsKey(key) && predecessorBuiltInKey(key) == null) return;
    await currentSettings.setExtensionOverrides({...currentSettings.extensionOverrides, key: false});
  }

  /// Takes [keys]' bundles out of the store, keeping the operator's settings,
  /// credentials and switch for each for whenever it comes back — but not
  /// where it came from ([SettingsService.forgetExtensionInstalls]) — and
  /// answers which came out. One that will not costs only
  /// itself, and is reported. Neither re-reads the list nor restarts: the
  /// caller does both, once.
  Future<Set<String>> removeKeepingSettings(Set<String> keys) async {
    final store = _requireInstalledStore();
    final removed = <String>{};
    for (final key in keys) {
      try {
        await store.uninstall(key);
        removed.add(key);
      } catch (e, stack) {
        ErrorReportingService.report(e, stack, context: 'extensions:remove-keeping-settings');
      }
    }
    if (removed.isNotEmpty) await settings?.forgetExtensionInstalls(removed);
    return removed;
  }

  /// The installed store, or a failure that names what was missing. A bare `!`
  /// here reports "Null check operator used on a null value", which says
  /// nothing about extensions to whoever reads it.
  InstalledExtensions _requireInstalledStore() {
    final store = _installed;
    if (store == null) {
      throw StateError('no installed-extension store yet — loadAvailableExtensions has not run');
    }
    return store;
  }

  /// The extensions the build index declares, with their user-facing
  /// metadata — readable without booting (or evaluating) any JS, so the
  /// Extensions panel can list DISABLED extensions and still render when
  /// the runtime is down. Memoized; [index] lets [_start] reuse its own
  /// parse, and [force] reads afresh past the memo.
  Future<List<ExtensionInfo>> loadAvailableExtensions({Map<String, dynamic>? index, bool force = false}) async {
    if (!force && _availableExtensions != null) return _availableExtensions!;
    final parsed = index ?? jsonDecode(await rootBundle.loadString('assets/extensions/index.json')) as Map<String, dynamic>;
    final fromAssets = [for (final entry in (parsed['extensions'] as List).cast<Map<String, dynamic>>()) ExtensionInfo.fromJson(entry)];
    _hostSharedModules = ((parsed['sharedModules'] as Map?) ?? const {}).cast<String, String>();
    // Built from the asset index, because what an installed bundle may NOT
    // call itself is exactly what the app already ships.
    final store = _installed ??= InstalledExtensions(
      builtInKeys: () => {for (final info in fromAssets) info.key},
      hostSharedModules: _hostSharedModules,
      // Read live too: the record is written by installBundle and
      // cleared by uninstall, and the store outlives both.
      reservedPrefixAllowed: (String key) => BundleProvenance.fromJson(settings?.extensionInstalledFrom[key])?.isReservedPrefixAllowed ?? false,
    );
    // A damaged store must not cost the operator the app's own extensions.
    var fromDisk = const <ExtensionInfo>[];
    var listed = false;
    try {
      fromDisk = await store.list();
      listed = true;
    } catch (e, stack) {
      // Reported, not merely logged. `list` already skips a single unreadable
      // extension, so anything reaching here is the STORE failing — every
      // installed extension gone at once, with the app otherwise behaving
      // normally. Deciding here that it doesn't matter is the ad-hoc policy
      // ErrorPolicy exists to prevent (docs/design/error-reporting.md).
      ErrorReportingService.report(e, stack, context: 'installed-extensions:list');
    }
    // Once, for an install that predates the record: what it holds is what
    // its operator installed. After that only installs and uninstalls write
    // it — a store found short is exactly what it must not follow. Never from
    // a store that could not be read.
    final currentSettings = settings;
    if (listed && currentSettings != null && !currentSettings.extensionsInstalledRecorded) {
      await currentSettings.setExtensionsInstalled({for (final info in fromDisk) info.key: info.name});
    }
    return _availableExtensions = mergeDevExtensions([...fromAssets, ...fromDisk], [for (final entry in _devBundles.values) entry.info]);
  }

  /// The already-loaded metadata, or empty before [loadAvailableExtensions]
  /// first resolves.
  List<ExtensionInfo> get availableExtensions => _availableExtensions ?? const [];
  List<ExtensionInfo>? _availableExtensions;

  /// The one of [availableExtensions] called [key], if any.
  ExtensionInfo? extensionInfo(String key) => availableExtensions.where((info) => info.key == key).firstOrNull;

  /// Whether a lookup's photo at [url] loads by itself, waits for the
  /// operator to ask for it, or never loads (extension_requests.dart).
  ///
  /// The lookup pipeline merges every source's answer, so which extension
  /// named the photo is not known. One loads unasked when its host is one an
  /// extension the runtime loaded names in its `domains`: that extension may
  /// already send anything there through `host.fetch`, so the request tells
  /// that host nothing the operator did not consent to. A bare `*` is not
  /// that consent — it is the declaring extension's alone. Any other https
  /// host waits for a tap; plain http and the local network never load.
  LookupPhoto lookupPhoto(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !uri.hasAuthority) return LookupPhoto.refused;
    if (extensionUrlRefusal(uri, domains: const [], developerMode: settings?.developerMode ?? false, anyHost: true) != null) return LookupPhoto.refused;
    for (final info in availableExtensions) {
      if (!_loadedExtensionKeys.contains(info.key)) continue;
      final named = info.domains.where((entry) => entry != '*').toList();
      if (allowlistAllows(named, uri.host)) return LookupPhoto.loads;
    }
    return LookupPhoto.asks;
  }

  /// Every extension key the app holds something for: the available ones,
  /// and every install in the store, the ones it holds back at start among
  /// them (an API level or a shared library this build cannot satisfy).
  /// Such an install is in no list and loads nothing, and what it stored is
  /// still its own. Whose a stored thing is, and which keys no loaded bundle
  /// may define under, are asked among these: among the available alone, a
  /// held-back `w7abc-notes` reads as a part of `w7abc`.
  Set<String> get knownExtensionKeys => {for (final info in availableExtensions) info.key, ...?_installed?.storedKeys};

  /// Whose a key is among [knownExtensionKeys], by the grants' rule
  /// ([CapabilityGrant.ownerOf]).
  CapabilityGrant get _keyOwners => CapabilityGrant(bundles: knownExtensionKeys);

  /// The extension of [availableExtensions] that [extensionKey], as the
  /// kernel stamped it, belongs to (`owningExtension`).
  ExtensionInfo? owningExtensionOf(String? extensionKey) =>
      extensionKey == null ? null : owningExtension(extensionKey, availableExtensions, (ExtensionInfo info) => info.key);

  /// What [extensionKey], as the kernel stamped it, may have the app reach
  /// for it (extension_requests.dart): its bundle's declared `domains` and
  /// data-file grant, and developer mode. An extension the app does not
  /// know reaches nothing.
  ExtensionNetworkGrant networkGrantFor(String? extensionKey) {
    final info = owningExtensionOf(extensionKey);
    return ExtensionNetworkGrant(
      extensionKey: extensionKey ?? 'unknown',
      domains: info?.domains ?? const [],
      anyDataFileHost: info?.requiresAnyDataFileUrl ?? false,
      developerMode: settings?.developerMode ?? false,
    );
  }

  @visibleForTesting
  void debugSetAvailableExtensions(List<ExtensionInfo> extensions) => _availableExtensions = extensions;

  /// Installed `.h2kext` extensions (HALO-422). Null until the index has been
  /// read, since it needs the built-in keys and the host's shared-module
  /// versions to validate anything.
  InstalledExtensions? _installed;

  /// The store, once the extension index has been read — null before the
  /// first [loadAvailableExtensions].
  InstalledExtensions? get installed => _installed;

  /// Supplies the store up front, so a test can point it at a directory of its
  /// own — the real one resolves through `appDataDirectory()`, which reaches a
  /// platform channel.
  @visibleForTesting
  set debugInstalledStore(InstalledExtensions store) => _installed = store;

  /// What this build's kernel carries, from index.json — the versions an
  /// installed bundle's `sharedDependencies` are checked against.
  Map<String, String> _hostSharedModules = const {};

  /// Extensions currently served by a dev server, by key: the built source and
  /// the manifest metadata that came with it. An entry here OVERRIDES the
  /// asset extension of the same key, which is what lets an author iterate on
  /// `pota` itself rather than only on something new.
  final Map<String, ({String source, ExtensionInfo info})> _devBundles = {};

  /// Which dev server serves each key in [_devBundles]. Several run at once —
  /// one per extension project an author has open — and each owns the keys it
  /// brought: a second server offering a key the first holds is refused, so
  /// one project's saves can never replace another's code.
  final Map<String, String> _devServerOf = {};

  /// Whether [key] is currently being served by a dev server.
  bool isDevExtension(String key) => _devBundles.containsKey(key);

  /// Whether a dev server may replace an extension the app already has
  /// ([devKeyRefusal]): in a debug build only.
  @visibleForTesting
  bool devServerMayReplace = kDebugMode;

  /// Why dev server [server] may not serve [key] in this build, or null when
  /// it may: another dev server holds it, or [devKeyRefusal] says no.
  Future<String?> devServerRefusal(String key, {String server = ''}) async {
    final held = _heldByAnother(key, server);
    if (held != null) return held;
    if (devServerMayReplace) return null;
    final available = _availableExtensions ?? await loadAvailableExtensions();
    return devKeyRefusal(
      key,
      taken: {
        for (final info in available)
          if (info.source != ExtensionSource.dev) info.key,
        ...?settings?.extensionsInstalled.keys,
      },
    );
  }

  /// Throws what [devServerRefusal] says about any of [keys]. Checked here as
  /// well as by the dev client, since this is where a dev bundle takes a key.
  Future<void> _refuseDevKeys(Iterable<String> keys, String server) async {
    for (final key in keys) {
      final refusal = await devServerRefusal(key, server: server);
      if (refusal != null) throw FormatException(refusal);
    }
  }

  /// Throws when another dev server holds any of [keys]. Synchronous, and
  /// called right before the keys are written: [_refuseDevKeys] awaits, and
  /// two servers offering the same key would both pass it in that gap, the
  /// second then taking the key from the first.
  void _claimDevKeys(Iterable<String> keys, String server) {
    for (final key in keys) {
      final held = _heldByAnother(key, server);
      if (held != null) throw FormatException(held);
    }
  }

  /// Why [server] may not serve [key] when another dev server holds it.
  String? _heldByAnother(String key, String server) {
    final holder = _devServerOf[key];
    return holder != null && holder != server ? '"$key" is already served by another dev server' : null;
  }

  /// Replaces everything dev server [server] serves and reboots the runtime;
  /// what other dev servers serve stays. Used on connect and disconnect —
  /// both change WHICH extensions exist, which a per-extension reload cannot
  /// express. A server that served nothing and still serves nothing changes
  /// nothing, and reboots nothing: a dev client retrying a failed connect
  /// would otherwise restart every extension each time it tries.
  ///
  /// The reboot is [restartRuntime]'s `fresh` one: with several dev servers,
  /// another's reboot may already be under way, and it began before these
  /// bundles were added.
  Future<void> setDevBundles(Map<String, ({String source, ExtensionInfo info})> bundles, {String server = ''}) async {
    await _refuseDevKeys(bundles.keys, server);
    _claimDevKeys(bundles.keys, server);
    final previous = [..._devServerOf.keys.where((key) => _devServerOf[key] == server)];
    if (previous.isEmpty && bundles.isEmpty) return;
    for (final key in previous) {
      _devServerOf.remove(key);
      _devBundles.remove(key);
    }
    _devBundles.addAll(bundles);
    for (final key in bundles.keys) {
      _devServerOf[key] = server;
    }
    _availableExtensions = null; // the index it was memoized from just changed
    await restartRuntime(fresh: true);
  }

  /// Swaps ONE dev extension's code in the running runtime — the hot path, on
  /// every save.
  ///
  /// Falls back to a full restart when the extension isn't loaded yet: a key
  /// the runtime has never seen has no hooks to replace, and its very
  /// existence changes what the app offers (an activity in Operation Setup, a
  /// settings panel), which only a reboot re-reads.
  Future<void> applyDevBundle(String key, {required String source, required ExtensionInfo info, String server = ''}) async {
    await _refuseDevKeys([key], server);
    _claimDevKeys([key], server);
    // Read BEFORE the insert below: what matters is how this key was loaded
    // into the RUNNING runtime, not what it is about to become.
    final previous = _devBundles[key];
    _devBundles[key] = (source: source, info: info);
    _devServerOf[key] = server;
    // Read back now, never left empty across the reload: the reloaded bundle
    // activates inside it, and a host call it makes there is answered by who
    // the list says it is — its own settings, its domains, the line over its
    // dialog. With no list it is nobody. The same read places the settings
    // panels below, which go by their owner's manifest.
    await loadAvailableExtensions(force: true);
    final host = _host;
    if (host == null ||
        !canHotSwapDevBundle(
          runtimeAlive: !host.isDead,
          alreadyLoaded: _loadedExtensionKeys.contains(key),
          alreadyDevServed: previous != null,
          capabilitiesUnchanged: previous != null && previous.info.sameStartTimeCapabilities(info),
        )) {
      await restartRuntime(fresh: true);
      return;
    }
    // The previous code's transient UI is nobody's to clear once its hooks are
    // gone — a progress bar it left behind would sit there for the session.
    _dropHeldFor([key]);
    statusBar?.clearNamespace(key, owns: _ownedBy(key));
    fyi?.clearExtension(key, owns: _ownedBy(key));
    draftSuggestions.clearExtension(key, owns: _ownedBy(key));
    themeLayers.clearExtension(key, owns: _ownedBy(key));
    await host.reloadBundle(
      ExtensionBundle(key: key, source: source, api: info.runtimeApi),
      domains: info.domains,
    );
    _noteBundle(_loadedBundles, key, info.file, 'devServer', source);
    // Panels, settings panels and the command catalog are all cached against
    // this counter; the reloaded extension may contribute a different set.
    _commandCatalog = null;
    runtimeGeneration.value++;
  }

  /// Core extensions are always on; the rest follow the user's override,
  /// falling back to the build index's default — except a release the
  /// catalog revoked or the flags force-disable, which is off whatever the
  /// override says: the switch is the operator's intent, and neither is
  /// theirs to undo. A null [settings] (tests, benches) resolves to
  /// defaults. Enabled is the user's intent only — whether the extension
  /// actually loads also requires [isExtensionAvailable].
  bool isExtensionEnabled(ExtensionInfo info) =>
      info.core || (!isExtensionRevoked(info) && !isExtensionForceDisabled(info) && !isExtensionRefused(info) && isExtensionSwitchedOn(info));

  /// The operator's own choice for [info] — its override, else the build
  /// index's default — whatever the app then does with it. Differs from
  /// [isExtensionEnabled] exactly for a revoked, force-disabled or refused release, where
  /// offering the switch again cannot help: it is already on.
  bool isExtensionSwitchedOn(ExtensionInfo info) => settings?.extensionOverrides[info.key] ?? info.enabledByDefault;

  /// Whether the INSTALLED version of [info] is one the engine would not
  /// evaluate (`SettingsService.extensionRefused`).
  ///
  /// Here rather than in [isExtensionAvailable], for the reason revocation is:
  /// unavailable hides the row, and an extension that stopped working is
  /// exactly the one the operator comes to the panel to ask about. This keeps
  /// it listed, badged, and updatable — which is how the refusal is lifted,
  /// since it is judged by version.
  bool isExtensionRefused(ExtensionInfo info) => isBundleRefused(settings, info);

  /// See [isBundleRevoked].
  bool isExtensionRevoked(ExtensionInfo info) => isBundleRevoked(settings, info);

  /// See [isBundleForceDisabled].
  bool isExtensionForceDisabled(ExtensionInfo info) => isBundleForceDisabled(settings, info, early: _earlyForceDisabled);

  /// The force-disable that covers [info], with its note, or null.
  ExtensionForceDisable? forceDisableOf(ExtensionInfo info) =>
      isExtensionForceDisabled(info) ? (settings?.extensionForceDisabled[info.key] ?? _earlyForceDisabled[info.key]) : null;

  /// What the flags force-disable as the boot read it before settings reach
  /// this service (`forceDisabledBeforeStart`). The first runtime start waits
  /// for it: that start can beat the settings, and with none every installed
  /// extension loads — the one the flags stop included, on the very launch
  /// it would break. Held until a complete flags refresh speaks
  /// ([dropEarlyForceDisabled]).
  Future<Map<String, ExtensionForceDisable>>? earlyForceDisabled;
  Map<String, ExtensionForceDisable> _earlyForceDisabled = const {};

  /// Waits for [earlyForceDisabled], once; the start's own step.
  Future<void> _awaitEarlyForceDisabled() async {
    final early = earlyForceDisabled;
    if (early != null) _earlyForceDisabled = await early;
  }

  /// The start's wait, for a test that runs no start.
  @visibleForTesting
  Future<void> debugAwaitEarlyForceDisabled() => _awaitEarlyForceDisabled();

  /// A complete flags refresh replaces what the boot read; answers whether it
  /// held anything, so the caller knows to re-apply what loads.
  bool dropEarlyForceDisabled() {
    final held = _earlyForceDisabled.isNotEmpty;
    earlyForceDisabled = null;
    _earlyForceDisabled = const {};
    return held;
  }

  /// Whether [info] is offered at all: every experiment its manifest
  /// declares (experiments.yaml keys) must be enabled. An unavailable
  /// extension is hidden from the Extensions panel and never loaded, but
  /// its stored override is deliberately KEPT — one enabled before the
  /// experiment turned off comes back enabled when it turns on again. A
  /// null [settings] (tests, benches) resolves to available.
  bool isExtensionAvailable(ExtensionInfo info) {
    final currentSettings = settings;
    if (currentSettings == null) return true;
    return info.experiments.every(currentSettings.experimentEnabled);
  }

  /// Whether [info] actually loads: offered ([isExtensionAvailable]) AND
  /// switched on ([isExtensionEnabled]). Every load-set computation must go
  /// through this one predicate — a gate applied at only some sites makes
  /// the desired and loaded sets disagree, and then a needed restart
  /// silently never happens.
  bool isExtensionActive(ExtensionInfo info) => isExtensionAvailable(info) && isExtensionEnabled(info);

  /// The key the app offers for [key]: the catalog twin of a retired
  /// built-in, else [key] itself.
  ///
  /// For callers that name an extension by its built-in key — onboarding's
  /// activity picks, `ONBOARD_AS`. A choice written under `pota` alone would
  /// reach nothing: `ham2k-pota` is what runs.
  String offeredKeyFor(String key) => kRetiredBuiltIns.containsKey(key) ? twinOf(key) : key;

  /// Persists enable/disable choices and applies them by restarting the
  /// runtime with the filtered bundle set. The overrides land BEFORE any
  /// restart, so a quit mid-apply loses nothing.
  ///
  /// A retired built-in's key is written as given AND under [offeredKeyFor]'s
  /// twin. Both, because the twin may not be installed yet: its own is what
  /// the pre-load asks first (`shippedBundleSwitchedOn`), and the built-in's
  /// is what the adoption asks and the move carries across.
  Future<void> setExtensionsEnabled(Map<String, bool> changes) async {
    final currentSettings = settings;
    if (currentSettings == null || changes.isEmpty) return;
    await currentSettings.setExtensionOverrides({
      ...currentSettings.extensionOverrides,
      ...changes,
      for (final MapEntry(:key, :value) in changes.entries) offeredKeyFor(key): value,
    });
    await applyExtensionAvailability();
  }

  /// Recomputes which extensions should be loaded (overrides + experiment
  /// gates), prunes the choices of extensions no longer here, and restarts the runtime — but only
  /// when the effective set actually changes (and the runtime is up; a
  /// pending boot picks the fresh state up on its own). Call after flipping
  /// an experiment; most toggles gate nothing and return cheaply.
  Future<void> applyExtensionAvailability() async {
    final currentSettings = settings;
    if (currentSettings == null) return;
    // Every experiment flip lands here, and HookContext carries the enabled
    // set: without this, an EXP preview within the kernel cache's TTL of a
    // flip still offers the direction the flip just took.
    invalidateHookContext();
    await pruneForgottenExtensionChoices(settings: currentSettings, available: availableExtensions);
    // Judged after any replacement in flight — an install's, another toggle's.
    // That one read the set before this change landed: compared against
    // now, its host is null and the change looks like a boot's to pick up,
    // and it loads without it.
    await _restartFuture?.catchError((_) {});
    final desired = {
      for (final info in availableExtensions)
        if (isExtensionActive(info)) info.key,
    };
    if (_host == null || setEquals(desired, _loadedExtensionKeys)) return;
    await restartRuntime();
  }

  Future<void> setExtensionEnabled(String key, bool enabled) => setExtensionsEnabled({key: enabled});

  /// The activated extensions of the LIVE runtime, with versions — served
  /// by the kernel's own `kernel-info` extension (the one place versions
  /// exist). Empty when the runtime is down.
  Future<List<Map<String, dynamic>>> listActiveExtensions() async {
    final host = this.host;
    if (host == null) return const [];
    try {
      final result = await host.invoke(Hooks.runtimeListExtensions, key: 'kernel', timeout: const Duration(seconds: 2));
      return result is List ? result.cast<Map<dynamic, dynamic>>().map((e) => e.cast<String, dynamic>()).toList() : const [];
    } on ExtensionHostException catch (e) {
      debugPrint('[extensions] listActiveExtensions failed: $e');
      return const [];
    }
  }
}
