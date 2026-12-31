// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the extension service reaches back through — the repositories, the
// radio, the spots, and the callbacks that need the whole services graph —
// handed over once that graph exists.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show HaloTokens;

import '../config/navigation.dart' show navigatorKey;
import '../settings/cluster_settings_group.dart';
import '../settings/settings_command.dart';
import '../settings/settings_target_dialog.dart';
import '../settings/spotting_settings_group.dart';
import '../views/dock_host.dart' show DockLayoutControl, DockPanelModals;
import '../views/settings/accounts_panel.dart';
import '../tools/distance_format.dart' show kLargeEntities;
import 'cat/equipment.dart';
import 'chase_station.dart';
import 'location_service.dart' show LocationStatus;
import 'checklists_for_extensions.dart';
import 'cat/cat_service.dart' show CatAddresses, CatDevices, CatService, CatServiceFlexFollow;
import 'cluster/cluster_service.dart';
import 'cluster/cluster_settings.dart';
import 'extensions/extension_catalog_migration.dart';
import 'halo_services.dart';
import 'modem/modem_service.dart' show modemsAvailable;
import 'panel_equipment_service.dart';
import 'spots_for_extensions.dart';
import 'spotting_settings.dart';

/// Hands [services]' extension service everything it reaches back through.
///
/// Reads every collaborator off the built [services], never from inside
/// HaLoServices' constructor body: several of them have a same-named
/// constructor parameter holding the test override, which is null in every
/// production build and shadows the field there. Wiring one of those up from
/// the constructor silently hands over the null — nothing reaches the
/// service, and the feature behind it simply never happens.
void wireExtensions(HaLoServices services) {
  final extensions = services.extensions;
  extensions.settings = services.settings;
  extensions.lookups = services.lookups;
  extensions.statusBar = services.statusBar;
  extensions.fyi = services.fyi;
  extensions.operations = services.operations;
  extensions.qsos = services.qsos;
  extensions.location = services.location;
  extensions.radioCalls.radio = services.panelRadio;
  services.panelRadio.openSettings = () {
    final context = navigatorKey.currentContext;
    if (context == null) throw StateError('No active navigation context found');
    unawaited(showSettingsForTarget(context, services: services, target: 'current-radio', title: t.settings.station.currentRadioSettings));
  };
  extensions.radioCalls.equipment = PanelEquipmentService(services.cat);
  extensions.radioCalls.resolve = services.cat.resolveAddress;
  extensions.radioCalls.modems
    ..service = services.modems
    ..available = (() => modemsAvailable(services.settings))
    ..radioNode = ((radio) => services.panelRadio.readFor(radio)['id'] as String?);
  services.systemLists.equipment = (kind) =>
      equipmentChoices(services.cat, kind, sdrs: services.settings.experimentEnabled('fall') /* stored key, see experiments.yaml */);
  services.systemLists.so2r = () => services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
  _wireOpStyle(services);
  _wireCluster(services);
  (services.settingsRegistry[SpottingSettings.group]! as SpottingSettingsGroup)
    ..destinations = extensions.getSpotDestinations
    ..destinationChanges = extensions.runtimeGeneration;
  extensions.spots = services.spots;
  extensions.catalog = services.catalog;
  extensions.onOpenAccount = (key, {subkey}) => unawaited(showAccountDialogByKey(services, key, subkey: subkey));
  extensions.onSearchSettings = (args, kind, callerKey) => searchSettingsForCommand(services, args: args, kind: kind, callerKey: callerKey);
  extensions.appCalls
    ..settings = ((key, value, callerKey) => writeSettingForExtension(services, key: key, value: value, callerKey: callerKey))
    ..layouts = DockLayoutControl(services)
    ..statusBar = services.statusBar
    ..themesDrawn = (() => services.themes.enabled);
  extensions.panelModals = DockPanelModals(services);
  extensions.onGetSpots = ExtensionSpotsReader(services).read;
  // Built per call, so wiring constructs neither service before something asks.
  extensions.onGetChecklist = (params) =>
      ExtensionChecklistReader(chase: services.chase, claims: services.claims, builtVersions: services.claimsService.builtVersions).read(params);
  extensions.onGetTheme = () => HaloTokens.fromTheme(services.themes.themeFor(services.themes.brightness));
  extensions.onSuggestQso = (qso, operationUuid) {
    final front = services.frontOperationContext;
    final suggest = front?.suggestSpot;
    // The operation the panel belongs to, or none: filling another one's
    // fields would put the station in a log the operator is not looking at.
    if (suggest == null || (operationUuid != null && front!.uuid != operationUuid)) return false;
    suggest(qso);
    return true;
  };
  extensions.onUpdateDraft = (patch, operationUuid, {required replace, set}) {
    final front = services.frontOperationContext;
    final update = front?.updateDraft;
    // The operation the extension was called about, or the one in front: a
    // draft in an operation the operator is not looking at is not changed.
    if (update == null || (operationUuid != null && front!.uuid != operationUuid)) return false;
    return update(patch, replace: replace, set: set);
  };
  extensions.onLogQso = (qso, operationUuid, {set}) async {
    final front = services.frontOperationContext;
    final log = front?.logQso;
    // As updateDraft: a contact goes only into the log the operator is in.
    if (log == null || (operationUuid != null && front!.uuid != operationUuid)) return false;
    return log(qso, set: set);
  };
  extensions.onReadDraft = (operationUuid, set) {
    final front = services.frontOperationContext;
    final read = front?.readDraft;
    if (read == null || (operationUuid != null && front!.uuid != operationUuid)) return null;
    return read(set);
  };
  extensions.frontOperationUuid = () => services.frontOperationContext?.uuid;
  extensions.openOperationUuids = () => services.openOperationUuids;
  extensions.onScoreCandidates = (candidates, operationUuid) async {
    final front = services.frontOperationContext;
    final score = front?.scoreCandidates;
    // As updateDraft: the operation the extension asked about, or the one in
    // front, judged against the log that view holds.
    if (score == null || (operationUuid != null && front!.uuid != operationUuid)) return null;
    return score(candidates);
  };
  extensions.onExchangeFields = (qso, operationUuid) async {
    final front = services.frontOperationContext;
    final fields = front?.exchangeFields;
    if (fields == null || (operationUuid != null && front!.uuid != operationUuid)) return null;
    return fields(qso);
  };
  // The boot starts the runtime before the services exist, so one quick to
  // come up has already run its catch-up — and stood it down, with no
  // settings to carry choices or record installs in. Without this that
  // session runs on the core extensions alone.
  if (extensions.ready && !extensions.firstCatchUpSettled) unawaited(catchUpOnCatalogExtensions(extensions));
}

/// `ctx.opStyle` moves with no setting saved — message 1, a QSY, a spot —
/// so a set's style changing drops the cached hook context.
void _wireOpStyle(HaLoServices services) {
  services.cat.styleChanges.addListener(services.extensions.invalidateHookContext);
}

/// The DX cluster connection extensions post spots through
/// (docs/design/cluster.md), and its section of Settings' Spotting category. Built on first use;
/// it connects only when an extension sends or subscribes.
void _wireCluster(HaLoServices services) {
  final extensions = services.extensions;
  final settings = services.settings;
  final passwords = ClusterPasswords();
  ClusterService? cluster;
  // The operator of the operation in front, or the profile's with none open.
  String operatorCall() {
    final call = services.frontOperationContext?.operatorCall ?? '';
    return call.isNotEmpty ? call : settings.activeProfile.operatorCall;
  }

  ClusterService clusterService() => cluster ??= services.closedOnExit<ClusterService>(
    'cluster',
    ClusterService(
      settings: settings,
      loginCall: operatorCall,
      password: passwords.read,
      operatorLocation: () => _operatorLocationHeld(services),
      operatorLocationLookup: () => _operatorLocationLookedUp(services, operatorCall()),
    )..deliver = (subscriber, lines) => extensions.deliverClusterLines(subscriber, [for (final line in lines) line.toJson()]),
    (cluster) => cluster.closeForExit(),
  );
  extensions.clusterCalls.cluster = clusterService;
  (services.settingsRegistry[SpottingSettings.group]! as SpottingSettingsGroup).cluster = ClusterSettingsGroup(
    settings,
    passwords: passwords,
    cluster: clusterService,
    offered: () => extensions.clusterCalls.offered,
    changes: () => extensions.runtimeGeneration,
  );
}

/// Where the operator is, from what the app holds, best first: the operation
/// in front, Chasing's location, the device's last fix
/// (docs/design/cluster.md § Choosing a node).
Future<GridLocation?> _operatorLocationHeld(HaLoServices services) async {
  final front = services.frontOperationContext;
  final operation = front == null || front.chasing ? null : await services.operations.get(front.uuid);
  return operation?.location ??
      chasingStandIn(services.settings).location ??
      (services.location.status == LocationStatus.available ? services.location.location : null);
}

/// Where the operator is by a lookup of [call]: its grid or coordinates, or
/// failing those its state's or country's centre. Null when the best of
/// those is the centre of a country too big for it to mean anything.
Future<GridLocation?> _operatorLocationLookedUp(HaLoServices services, String call) async {
  if (call.isEmpty) return null;
  final guess = asQsonMap((await services.extensions.lookupCall(call, qso: const {}, operation: const {}))?['guess']);
  if (guess == null) return null;
  final entity = asQsonString(guess['entityPrefix']);
  final found = locationForQsoInfoWithSource(
    exact: locationFromGuess(guess),
    grid: asQsonString(guess['grid']),
    entityPrefix: entity,
    state: asQsonString(guess['state']),
  );
  if (found == null || (found.source == QsoLocationSource.entity && kLargeEntities.contains(entity))) return null;
  return found.location;
}

/// [SystemLists.equipment] for [cat]'s station: its equipment of one kind (`radio`, `rotator`,
/// `antennaSwitch`, `amplifier`, `scope`, the last its SDRs and each Flex's follow scope), each `{label, value}`
/// with its id as the value. No scopes without [sdrs]: a band scope naming one would draw nothing.
List<Map<String, dynamic>> equipmentChoices(CatService cat, String kind, {required bool sdrs}) {
  if (kind == 'scope' && !sdrs) return const [];
  final category = switch (kind) {
    'radio' => kCategoryTransceiver,
    'rotator' => kCategoryRotator,
    'amplifier' => kCategoryAmplifier,
    'scope' => kCategorySdr,
    _ => kCategoryAntennaSwitch,
  };
  return [
    for (final node in cat.nodes)
      if (cat.typeFor(node)?.category == category) {'label': cat.radioNameFor(node), 'value': node.uuid},
    if (kind == 'scope')
      for (final flex in cat.flexFollowScopes()) {'label': flex.label, 'value': flex.scope},
  ];
}
