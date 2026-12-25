// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Integrations Panel: Import ADIF; the extensions' integrations
// (docs/extensions/integrations.md), each switched on or off for this
// operation on this device, among them the listeners, switched for the whole
// app, each with the senders it heard under it and the QSOs it holds from
// each, until the operator adds what one sent to this operation. The
// Chasing view opens it on its stand-in operation, without Import ADIF or
// the integrations that work only in an operation, adding what a sender
// sent to the Chasing log.
//
// A Modal Pane like the Exports panel (operation_export_panel.dart), for the
// same reason: a picker the operator visits briefly, not a place, presenting
// as a dialog on desktop and full-screen on phone from one route.

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/extensions/extension_info.dart' show ExtensionSource;
import '../../services/extensions/retired_listeners.dart';
import '../../services/integration_service.dart';
import '../../services/panel_service.dart' show operationHookArgs;
import '../../services/watcher_service.dart';
import '../../settings/settings_target_dialog.dart' show showSettingsForKeys;
import '../../settings/watcher_settings_rows.dart';
import '../extensions_panel.dart';
import 'activities_catalog_tier.dart' show installCatalogExtension;
import 'adif_import_flow.dart';

/// How long a gap between two captures has to be before the operator is
/// asked whether to include what came before it — long enough that a
/// contact's own QSO-to-QSO cadence never trips it, short enough to still
/// read as "since I started the other program".
const _captureGapThreshold = Duration(minutes: 30);

/// A sender row's caret, and how far its QSOs sit in under it: past the
/// caret and the gap before the title, so their icons line up with the
/// sender's name.
const _caretWidth = 24.0;
const _captureIndent = _caretWidth + Space.xl;

/// How far a listener's computers sit in under it: enough to read as its,
/// not so far that their titles leave the listener's behind.
const _senderIndent = Space.xl;

/// [importAdif] false offers Import ADIF disabled, for a member below `manage`
/// (`MemberAccessWatch.imports`).
Future<void> showOperationIntegrationsPanel(BuildContext context, {required HaLoServices services, required Operation operation, bool importAdif = true}) {
  final t = context.t;
  return showModalPane<void>(
    context,
    title: t.operation.import.integrationsTitle,
    closeLabel: t.common.close,
    // The rows scroll; the footer stays pinned under them, and its Done is
    // the way out — so no X in the header (see haloDialogFooterBand).
    scrollable: false,
    closeButton: false,
    builder: (_) => OperationIntegrationsPanel(services: services, operation: operation, importAdif: importAdif),
  );
}

/// The Chasing view's: its integrations, switched on for Chasing on this
/// device. [standIn] is its stand-in operation as it stands now, read again
/// as the settings change; [setOn] writes a switch where Chasing keeps them.
/// Chasing imports through its own sheet, so Import ADIF is not offered
/// here, nor an integration that works only in an operation.
Future<void> showChasingIntegrationsPanel(
  BuildContext context, {
  required HaLoServices services,
  required Operation Function() standIn,
  required Future<void> Function(WatcherDefinition integration, bool on) setOn,
}) {
  final t = context.t;
  return showModalPane<void>(
    context,
    title: t.operation.import.integrationsTitle,
    closeLabel: t.common.close,
    scrollable: false,
    closeButton: false,
    builder: (_) => OperationIntegrationsPanel(services: services, operation: standIn(), standIn: standIn, setOn: setOn),
  );
}

class OperationIntegrationsPanel extends StatefulWidget {
  final HaLoServices services;
  final Operation operation;

  /// Set for an operation the app does not store (Chasing's): where the panel
  /// reads it from as the settings change, instead of watching it by uuid.
  final Operation Function()? standIn;

  /// Set with [standIn]: how a switch is written, there being no operation
  /// row to hold it.
  final Future<void> Function(WatcherDefinition integration, bool on)? setOn;

  /// Whether Import ADIF is enabled; see [showOperationIntegrationsPanel].
  final bool importAdif;

  const OperationIntegrationsPanel({super.key, required this.services, required this.operation, this.standIn, this.setOn, this.importAdif = true});

  @override
  State<OperationIntegrationsPanel> createState() => _OperationIntegrationsPanelState();
}

class _OperationIntegrationsPanelState extends State<OperationIntegrationsPanel> {
  /// The captures waiting for the operator, the latest first, and those
  /// added to this operation, as the database last said. Held here rather
  /// than built from streams in place: each listener's row shows its own
  /// share of them, and [_setAdding] needs them as they stand when tapped.
  List<InboundCaptureRow> _pending = const [];
  List<InboundCaptureRow> _addedHere = const [];
  final _captureSubs = <StreamSubscription<List<InboundCaptureRow>>>[];

  /// The operation as it stands: the integrations' switches are its
  /// `localData`, which each flip writes.
  late Operation _operation = widget.operation;
  StreamSubscription<Operation?>? _operationSub;

  @override
  void initState() {
    super.initState();
    if (widget.standIn == null) {
      _operationSub = widget.services.operations.watchOperation(widget.operation.uuid).listen((operation) {
        if (operation != null && mounted) _operationMoved(operation);
      });
    } else {
      widget.services.settings.addListener(_onStandInMoved);
    }
    widget.services.integrations.addListener(_onIntegrationsChanged);
    _describe();
    // Web has no UDP sockets, so the listen feature is hidden there
    // entirely — nothing to react to.
    if (!isWebPlatform) {
      widget.services.settings.addListener(_onChanged);
      widget.services.inboundQsos.addListener(_onChanged);
      final captures = widget.services.inboundCaptures;
      _captureSubs.addAll([
        captures.watchPending().listen((rows) {
          if (mounted) setState(() => _pending = [...rows]..sort((a, b) => b.receivedAtMillis.compareTo(a.receivedAtMillis)));
        }),
        captures.watchAddedTo(_target).listen((rows) {
          if (mounted) setState(() => _addedHere = rows);
        }),
      ]);
    }
  }

  void _onStandInMoved() {
    if (mounted) _operationMoved(widget.standIn!());
  }

  void _operationMoved(Operation operation) {
    final previous = _operation;
    setState(() => _operation = operation);
    // Every write to the operation lands here, its local data moving with
    // each contact scored: an integration is asked again only when what it
    // describes moved, or its switch did.
    final moved = !const DeepCollectionEquality().equals(_describedOf(operation), _describedOf(previous));
    final catalog = widget.services.integrations.catalog;
    _describe(
      moved
          ? catalog
          : [...catalog.where((integration) => IntegrationService.isOnIn(integration, operation) != IntegrationService.isOnIn(integration, previous))],
    );
  }

  @override
  void dispose() {
    unawaited(_operationSub?.cancel());
    for (final sub in _captureSubs) {
      unawaited(sub.cancel());
    }
    if (widget.standIn != null) widget.services.settings.removeListener(_onStandInMoved);
    widget.services.integrations.removeListener(_onIntegrationsChanged);
    if (!isWebPlatform) {
      widget.services.settings.removeListener(_onChanged);
      widget.services.inboundQsos.removeListener(_onChanged);
    }
    super.dispose();
  }

  /// Per sender among the captures, whether it is this device; asked once
  /// per sender until a setting changes, not on every rebuild.
  final _isThisDevice = <String, Future<bool>>{};

  Future<bool> _isThisDeviceFor(String sender) => _isThisDevice[sender] ??= widget.services.inboundQsos.isOwnAddress(sender);

  /// The senders the operator folded away, by [_senderKey]: each starts
  /// open, its waiting QSOs in sight.
  final _folded = <String>{};

  void _onChanged() {
    _isThisDevice.clear();
    if (mounted) setState(() {});
  }

  void _onIntegrationsChanged() {
    _describe();
    _onChanged();
  }

  /// What each integration on in this operation says of itself here, its
  /// hook's `describe`, by id; its own `description` until it answers, when
  /// it answers nothing, and while it is off.
  final _described = <String, String?>{};

  /// Per integration, bumped by each ask, so an answer about the operation or
  /// the settings as they were never lands over one about them as they are.
  /// One count for all would let each ask throw away the others' answers
  /// still on their way.
  final _asked = <String, int>{};

  /// What `describe` is handed of [operation], less its time range: that
  /// moves with every contact logged.
  static Map<String, dynamic> _describedOf(Operation operation) => operationHookArgs(operation)
    ..remove('startAtMillisMin')
    ..remove('startAtMillisMax');

  /// Asks each of [integrations] that is on in this operation what it would
  /// do here, and forgets what those off said: switching one on is what
  /// hands it the operation.
  void _describe([List<WatcherDefinition>? integrations]) {
    final operation = _operation;
    for (final integration in integrations ?? widget.services.integrations.catalog) {
      final id = integration.id;
      final ask = _asked[id] = (_asked[id] ?? 0) + 1;
      if (!IntegrationService.isOnIn(integration, operation)) {
        _described.remove(id);
        continue;
      }
      unawaited(
        widget.services.integrations.describe(integration, operation).then((line) {
          if (mounted && ask == _asked[id]) setState(() => _described[id] = line);
        }),
      );
    }
  }

  /// In kiosk mode only the contacts that came in are the visitor's to work:
  /// which integrations run, how they are set, and what files come in are the
  /// owner's (docs/design/kiosk.md § Integrations).
  bool get _kiosk => widget.services.kiosk.active;

  /// Where a sender switched on here adds its contacts: this operation, or
  /// for Chasing's stand-in, the Chasing log.
  String get _target => widget.standIn != null ? InboundCaptureRepository.chasing : widget.operation.uuid;

  /// Whether [listener]'s contacts from [sender] are added here.
  bool _adding(String listener, String? sender) => widget.services.inboundQsos.addingTo(listener, sender) == _target;

  /// Whether [row] is one of [listener]'s contacts from [sender].
  static bool _from(InboundCaptureRow row, String listener, String? sender) => row.sender == sender && listenerIdOf(row.source) == listener;

  Future<void> _discard(InboundCaptureRow row) => widget.services.inboundCaptures.discard([row.uuid]);

  /// Switches adding [listener]'s contacts from [sender] to this operation
  /// on, with those already waiting, or off.
  Future<void> _setAdding(String listener, String? sender, bool value) async {
    final inboundQsos = widget.services.inboundQsos;
    if (!value) {
      if (_adding(listener, sender)) await inboundQsos.stopAdding(listener, sender);
      return;
    }
    final toAddNow = await _resolveBacklog([..._pending.where((row) => _from(row, listener, sender))]);
    if (toAddNow == null || !mounted) return; // the operator backed out of the gap dialog
    // Switched on BEFORE the backlog is added: a contact arriving mid-await
    // is then already added as it lands, rather than landing in a buffer
    // this call is about to snapshot past.
    await inboundQsos.startAdding(listener, sender, _target);
    if (toAddNow.isNotEmpty) await inboundQsos.addToOperation(_target, toAddNow);
  }

  /// Splits [pending] at its most recent gap over [_captureGapThreshold] and,
  /// if anything sits before that gap, asks the operator whether to include
  /// it too. Returns the rows to add now, or null if they backed out of the
  /// dialog entirely (as opposed to answering "just the recent ones", which
  /// returns a non-null, smaller list).
  Future<List<InboundCaptureRow>?> _resolveBacklog(List<InboundCaptureRow> pending) async {
    if (pending.isEmpty) return const [];
    final sorted = [...pending]..sort((a, b) => a.receivedAtMillis.compareTo(b.receivedAtMillis));

    var splitAt = 0;
    for (var i = 1; i < sorted.length; i++) {
      if (sorted[i].receivedAtMillis - sorted[i - 1].receivedAtMillis > _captureGapThreshold.inMilliseconds) {
        splitAt = i;
      }
    }
    if (splitAt == 0) return sorted;

    final older = sorted.sublist(0, splitAt);
    final recent = sorted.sublist(splitAt);
    final t = context.t.operation.import;
    final includeAll = await showHaloDialog<bool>(
      context: context,
      builder: (dialogContext) => HaloDialog(
        title: Text(t.gapDialogTitle),
        content: Text(t.gapDialogBody(count: older.length)),
        cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(t.gapDialogRecentOnly)),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(t.gapDialogIncludeAll(count: sorted.length)),
          ),
        ],
      ),
    );
    if (includeAll == null) return null;
    return includeAll ? sorted : recent;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Rows to the pane's edges, contents inset — the settings list every
        // other list-shaped surface is (docs/design/user-interface.md
        // § Settings lists).
        Expanded(
          child: SettingsList(
            child: SectionedListView(
              padding: const EdgeInsets.only(bottom: Space.md),
              children: _rows(context),
            ),
          ),
        ),
        // Nothing here waits to be confirmed — every row acts as it is
        // worked — so the footer holds one way out, in the cancel slot. The
        // extensions behind the integrations sit at its leading edge, below
        // however many captures the list runs to.
        haloDialogFooterBand(
          context,
          // The tools slot is Expanded: unaligned, a lone button sits in
          // the middle of it.
          tools: _kiosk
              ? null
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    icon: const Icon(MdiIcons.puzzle),
                    label: Text(context.t.operation.import.manageIntegrationExtensions),
                    onPressed: () => unawaited(_manageIntegrationExtensions()),
                  ),
                ),
          cancel: TextButton(onPressed: () => Navigator.of(context).maybePop(), child: Text(context.t.common.done)),
        ),
      ],
    );
  }

  /// The installed extensions that offer integrations. Switching one on or
  /// off restarts the runtime, which is what refreshes the rows here.
  Future<void> _manageIntegrationExtensions() => showModalPane<void>(
    context,
    title: context.t.activitiesView.manageExtensions,
    closeLabel: context.t.common.close,
    // The list scrolls; the footer stays pinned under it and its Done is the
    // way out — so no X in the header (see haloDialogFooterBand).
    scrollable: false,
    closeButton: false,
    builder: (_) => ExtensionsPanel(services: widget.services, onlyHook: HookCategories.integration, footer: true),
  );

  /// [integration]'s own settings, the rows Settings › Integrations holds
  /// for it: app-wide, though reached from one operation. What they changed
  /// may change what it says of itself.
  Future<void> _showIntegrationSettings(WatcherDefinition integration) async {
    await showSettingsForKeys(context, services: widget.services, keys: watcherFormRowKeys(integration), title: integration.title);
    if (mounted) _describe([integration]);
  }

  /// [listener]'s settings, as a form to type into rather than rows that
  /// each open a dialog of their own: its fields are what the program is
  /// set to send to, read beside the markdown that says how, with this
  /// device's address in it. Kept as Settings › Integrations keeps them.
  Future<void> _showListenerSettings(WatcherDefinition listener) async {
    final services = widget.services;
    final Map<String, dynamic> stored;
    try {
      stored = await services.extensions.readPanelConfig(panelKey: listener.id, fields: listener.formFields);
    } catch (error, stack) {
      // No form: one over settings that could not be read would show the
      // defaults as if they were the operator's, and save them.
      ErrorReportingService.report(error, stack, context: '${listener.id}:settings');
      return;
    }
    final elements = await withThisDevice(listener.formFields);
    if (!mounted) return;
    final values = await showFormDialog(context, formDefinition: {'title': listener.title, 'elements': elements}, initialState: stored);
    if (values == null) return;
    for (final field in listener.formFields) {
      final key = field['key'];
      if (key is! String || !values.containsKey(key) || values[key] == stored[key]) continue;
      await commitWatcherField([listener], services.integrations, services.extensions, watcherFieldRowKey(listener, key), values[key]);
    }
    if (mounted) _describe([listener]);
  }

  /// An extension's listener: its switch, for the whole app, whether it
  /// hears its program, and its settings, which say how to set the program
  /// up.
  Widget _listenerTile(BuildContext context, WatcherDefinition listener) {
    final integrations = widget.services.integrations;
    final on = integrations.isListenerOn(listener);
    final error = on ? integrations.listenerErrors[listener.id] : null;
    return _IntegrationTile(
      integration: listener,
      title: context.t.operation.import.listenFor(program: listener.title),
      described: null,
      on: on,
      onChanged: _kiosk ? null : (value) => unawaited(integrations.setListenerOn(listener, value)),
      onSettings: listener.formFields.isEmpty || _kiosk ? null : () => unawaited(_showListenerSettings(listener)),
      // The port-in-use message is the app's own, worded to stand alone; any
      // other is the extension's or the socket's, and says only what failed.
      error: error == null || error == context.t.operation.import.protocolPortShared ? error : context.t.operation.import.protocolBindError(error: error),
    );
  }

  List<Widget> _rows(BuildContext context) {
    final rows = _rowsHere(context);
    // Every row a kiosk leaves out may be every row there is.
    return rows.isEmpty && _kiosk ? [ListTile(title: Text(context.t.kiosk.nothingWaiting))] : rows;
  }

  List<Widget> _rowsHere(BuildContext context) {
    final t = context.t.operation.import;

    final importAdifRow = ListTile(
      enabled: widget.importAdif,
      leading: const Icon(MdiIcons.import),
      title: Text(t.importAdifAction),
      onTap: () => unawaited(pickAndImportAdif(context, services: widget.services, operation: widget.operation)),
    );

    final integrations = widget.services.integrations;
    // Listeners hear over sockets the web has none of.
    final withListeners = !isWebPlatform;
    // Installed from the catalog, or served while it is being worked on.
    final present = {
      for (final info in widget.services.extensions.availableExtensions)
        if (info.isInstalled || info.source == ExtensionSource.dev) info.key,
    };
    final integrationRows = [
      for (final (_, offered) in watchersByExtension(integrations.catalog, widget.services.extensions))
        for (final integration in offered)
          if (widget.standIn == null || integration.chasing)
            if (integration.listener) ...[
              if (withListeners) ...[
                _listenerTile(context, integration),
                // Off, it hears nothing, and what it heard is out of the way
                // until it is on again.
                if (integrations.isListenerOn(integration)) ..._heardRows(context, integration),
              ],
            ] else
              _IntegrationTile(
                integration: integration,
                described: _described[integration.id],
                on: IntegrationService.isOnIn(integration, _operation),
                onChanged: _kiosk ? null : (on) => unawaited(widget.setOn?.call(integration, on) ?? integrations.setOn(integration, _operation.uuid, on)),
                onSettings: integration.formFields.isEmpty || _kiosk ? null : () => unawaited(_showIntegrationSettings(integration)),
              ),
      // N1MM and WSJT-X, whose extensions the app no longer listens without.
      if (withListeners && !_kiosk)
        for (final (:extension, integration: _, :name) in kRetiredListeners.values)
          if (!present.contains(extension)) _OfferTile(services: widget.services, extensionKey: extension, program: name),
    ];

    // Chasing imports through its own sheet.
    final importRows = [if (widget.standIn == null && !_kiosk) importAdifRow];

    // UDP sockets don't exist on web — there is nothing this feature could
    // ever do there, so it doesn't offer to.
    if (isWebPlatform) return [...importRows, ...integrationRows];

    final theme = Theme.of(context);
    // Contacts held for a listener no longer listed, its extension removed:
    // still the operator's to add or discard.
    final listed = {for (final listener in integrations.listeners) listener.id};
    final unlisted = {for (final row in _pending) listenerIdOf(row.source)}.difference(listed);

    return [
      ...importRows,
      ...integrationRows,
      // A capture insert failure means a QSO the source program will never
      // resend is sitting in a memory-only retry queue — the loudest thing
      // in this panel, for as long as it stays unresolved.
      if (widget.services.inboundQsos.captureError != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(settingsRowInset, Space.md, settingsRowInset, 0),
          child: Text(
            t.captureFailed(error: widget.services.inboundQsos.captureError!),
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
          ),
        ),
      if (unlisted.isNotEmpty) ...[
        SectionHeader(t.heardSectionTitle),
        for (final listener in unlisted) ..._senderRows(context, listener, app: retiredProgramName(listener) ?? listener),
      ],
    ];
  }

  /// The computers [listener] heard, each with its light, or one row saying
  /// it heard none: a light by the switch could only say that something
  /// was heard, not which of the shack's computers it was.
  List<Widget> _heardRows(BuildContext context, WatcherDefinition listener) {
    final senders = _senderRows(context, listener.id, heardBy: listener.hookKey, indent: _senderIndent);
    if (senders.isNotEmpty) return senders;
    return [
      Padding(
        padding: const EdgeInsetsDirectional.only(start: _senderIndent),
        child: ListTile(
          leading: SizedBox(width: _caretWidth, child: _lightIcon(context, active: false, nested: false)),
          title: Text(context.t.operation.import.senderNothingHeard),
        ),
      ),
    ];
  }

  /// [listener]'s senders, each a row [indent] in from the list's edge, with
  /// the QSOs waiting from it under it: whoever sent the latest first, then
  /// whoever adds here with nothing waiting (its button is how it stops),
  /// then whoever [heardBy], its extension, heard within the hour. What a
  /// sender already added here keeps no row: a computer gone from the
  /// network, or one whose address changed, would stay listed for good.
  /// [app] names the listener in each row's title, for rows not under its
  /// own.
  List<Widget> _senderRows(BuildContext context, String listener, {String? heardBy, String? app, double indent = 0}) {
    final inboundQsos = widget.services.inboundQsos;
    final senders = <String?>{
      for (final row in _pending)
        if (listenerIdOf(row.source) == listener) row.sender,
      for (final adding in widget.services.settings.inboundAdding)
        if (adding.listener == listener && _adding(listener, adding.sender)) adding.sender,
      if (heardBy != null)
        for (final MapEntry(key: sender, value: heard) in inboundQsos.heard.entries)
          if (heard.contains(heardBy)) sender,
    };
    final operationStationCall = _operation.stationCalls.length == 1 ? _operation.stationCalls.first : null;
    return [
      for (final sender in senders) ...[
        Padding(
          key: ValueKey(_senderKey(listener, sender)),
          padding: EdgeInsetsDirectional.only(start: indent),
          child: _SenderTile(
            sender: sender,
            name: sender == null ? null : inboundQsos.computerNameOf(sender),
            hears: heardBy == null || sender == null ? null : (heard: inboundQsos.heardAgain, heardAtMillis: () => inboundQsos.heardAtMillis(heardBy, sender)),
            app: app,
            isThisDevice: sender == null ? Future.value(false) : _isThisDeviceFor(sender),
            waiting: _pending.where((row) => _from(row, listener, sender)).length,
            added: _addedHere.where((row) => _from(row, listener, sender)).length,
            adding: _adding(listener, sender),
            addLabel: widget.standIn != null ? context.t.operation.import.senderAddToChasing : context.t.operation.import.senderAddToOperation,
            folded: _folded.contains(_senderKey(listener, sender)),
            onAdding: (value) => unawaited(_setAdding(listener, sender, value)),
            onFold: () => setState(() {
              final key = _senderKey(listener, sender);
              if (!_folded.remove(key)) _folded.add(key);
            }),
          ),
        ),
        if (!_folded.contains(_senderKey(listener, sender)))
          for (final row in _pending)
            if (_from(row, listener, sender))
              Padding(
                padding: EdgeInsetsDirectional.only(start: indent + _captureIndent),
                child: _CaptureTile(
                  row: row,
                  operationStationCall: operationStationCall,
                  chasing: widget.standIn != null,
                  onDiscard: () => unawaited(_discard(row)),
                ),
              ),
      ],
    ];
  }

  static String _senderKey(String listener, String? sender) => '$listener ${sender ?? ''}';
}

/// An extension's integration: its switch for this operation, and its
/// settings when it has any.
class _IntegrationTile extends StatelessWidget {
  final WatcherDefinition integration;

  /// What it said of itself in this operation; null shows its `description`.
  final String? described;
  final bool on;

  /// Null shows the switch without letting it be moved.
  final ValueChanged<bool>? onChanged;
  final VoidCallback? onSettings;

  /// Why it cannot do what it is on for, in place of what it says.
  final String? error;

  /// What the row is called, when not the integration's own title.
  final String? title;

  const _IntegrationTile({
    required this.integration,
    required this.described,
    required this.on,
    required this.onChanged,
    required this.onSettings,
    this.error,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final described = this.described;
    final description = integration.description;
    return ListTile(
      leading: Icon(resolveIconName(integration.icon, fallback: MdiIcons.connection)),
      title: Text(title ?? integration.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      // The answer is the extension's to word, asked as the operation moves:
      // held to two lines, a long one cannot push the switches down the
      // dialog.
      subtitle: error != null
          ? Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error))
          : described != null
          ? Text(described, maxLines: 2, overflow: TextOverflow.ellipsis)
          : description == null
          ? null
          : Text(description),
      onTap: switch (onChanged) {
        final change? => () => change(!on),
        null => null,
      },
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Switch(value: on, onChanged: onChanged),
          if (onSettings != null)
            IconButton(
              icon: Icon(MdiIcons.tune, semanticLabel: context.t.operation.import.integrationSettingsButton(title: title ?? integration.title)),
              onPressed: onSettings,
            ),
        ],
      ),
    );
  }
}

/// One sender's row under the listener that heard it: who it is, whether
/// its contacts are added to this operation, with the button that starts or
/// stops that, and whether its QSOs show below it.
class _SenderTile extends StatelessWidget {
  /// The address its contacts came from, or null for those that came
  /// without one.
  final String? sender;

  /// The name [sender]'s computer goes by on the network, when it has one.
  final String? name;

  /// What its light shows, for a row under its listener: ticking as the
  /// listener hears it again, and when it last did.
  final ({Listenable heard, int? Function() heardAtMillis})? hears;
  final Future<bool> isThisDevice;
  final int waiting;

  /// Its contacts in this operation's log.
  final int added;

  /// The listener its contacts came through, for a row not under it.
  final String? app;
  final bool adding;

  /// The button that switches [adding] on: to this operation, or to Chasing.
  final String addLabel;
  final bool folded;
  final ValueChanged<bool> onAdding;
  final VoidCallback onFold;

  const _SenderTile({
    required this.sender,
    required this.name,
    required this.hears,
    required this.isThisDevice,
    required this.waiting,
    required this.added,
    required this.app,
    required this.adding,
    required this.addLabel,
    required this.folded,
    required this.onAdding,
    required this.onFold,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.import;
    final sender = this.sender;
    return FutureBuilder<bool>(
      future: isThisDevice,
      builder: (context, snapshot) {
        final own = snapshot.data ?? false;
        final app = this.app;
        final name = this.name;
        final computer = sender == null || name == null ? sender : t.senderComputer(name: name, address: sender);
        final title = app == null
            ? (computer == null ? t.senderNetwork : (own ? t.senderThisComputer : computer))
            : (computer == null ? t.senderAppsNetwork(apps: app) : (own ? t.senderAppsThisComputer(apps: app) : t.senderApps(apps: app, address: computer)));
        final nested = waiting > 0;
        final hears = this.hears;
        // A caret where there is something to fold, in its light's color;
        // the light alone where there is not. The space is kept either way,
        // so every sender's title lines up.
        final caret = folded ? MdiIcons.chevronRight : MdiIcons.chevronDown;
        // The computer's name takes its light's color too: [active] null is a
        // row with no light.
        //
        // The end clears the listener's settings button, so this button ends
        // under the listener's switch; on a phone that would leave the title
        // a word per line, and the button keeps to the edge instead.
        Widget tile(bool? active) => LayoutBuilder(
          builder: (context, constraints) => ListTile(
            contentPadding: EdgeInsetsDirectional.only(start: Space.xl, end: constraints.maxWidth < 480 ? Space.xs : Space.xxl + kMinInteractiveDimension),
            leading: SizedBox(
              width: _caretWidth,
              child: active == null ? (nested ? Icon(caret) : null) : _lightIcon(context, active: active, nested: nested, caret: caret),
            ),
            title: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: active == null ? null : _lightColor(context, active: active),
              ),
            ),
            subtitle: Text([if (adding) t.senderAdded(count: added), if (!adding || waiting > 0) t.senderWaiting(count: waiting)].join(' · ')),
            onTap: waiting == 0 ? null : onFold,
            trailing: adding
                ? TextButton.icon(onPressed: () => onAdding(false), icon: const Icon(MdiIcons.stopCircleOutline), label: Text(t.senderStopAdding))
                : TextButton.icon(onPressed: () => onAdding(true), icon: const Icon(MdiIcons.plusCircleOutline), label: Text(addLabel)),
          ),
        );
        return hears == null ? tile(null) : _HeardLight(heard: hears.heard, heardAtMillis: hears.heardAtMillis, builder: tile);
      },
    );
  }
}

class _CaptureTile extends StatelessWidget {
  final InboundCaptureRow row;
  final String? operationStationCall;

  /// Whether [operationStationCall] is the chasing station's, not an
  /// operation's.
  final bool chasing;
  final VoidCallback onDiscard;

  const _CaptureTile({required this.row, required this.operationStationCall, required this.chasing, required this.onDiscard});

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.import;
    final qso = row.qso;
    final their = (qso['their'] as Map?)?.cast<String, dynamic>() ?? const {};
    final our = asQsonMap(qso['our']) ?? const {};
    final call = asQsonString(their['call']) ?? '?';
    final band = asQsonString(qso['band']);
    final mode = asQsonString(qso['mode']);
    // Same check ADIF import uses (`qso_merge.dart`'s `foreignStationCalls`)
    // to warn about a call that doesn't match the operation it's landing in.
    final mismatch = operationStationCall != null && operationStationCall!.isNotEmpty && foreignStationCalls([qso], operationStationCall!).isNotEmpty;

    return ListTile(
      leading: mismatch ? Icon(MdiIcons.alertCircleOutline, color: Theme.of(context).colorScheme.error) : const Icon(MdiIcons.radio),
      title: Text([call, band, mode].whereType<String>().join(' · ')),
      subtitle: Text(
        mismatch
            ? (chasing ? t.stationMismatchChasing : t.stationMismatch)(call: asQsonString(our['call']) ?? '?')
            : fmtTimeBetween(row.receivedAtMillis, nowMillis()),
      ),
      trailing: IconButton(
        icon: Icon(MdiIcons.closeCircleOutline, semanticLabel: t.discardAction),
        onPressed: onDiscard,
      ),
    );
  }
}

/// How long a computer's light stays green after its listener last heard it.
const _recentDataWindow = Duration(seconds: 60);

/// Green while a listener heard a computer within [_recentDataWindow], red
/// otherwise; it turns red on its own, with nothing new heard.
class _HeardLight extends StatefulWidget {
  /// Ticks as a listener hears a computer again.
  final Listenable heard;

  /// When this one was last heard, by the real clock.
  final int? Function() heardAtMillis;

  /// What shows the light, green when [active].
  final Widget Function(bool active) builder;

  const _HeardLight({required this.heard, required this.heardAtMillis, required this.builder});

  @override
  State<_HeardLight> createState() => _HeardLightState();
}

class _HeardLightState extends State<_HeardLight> {
  Timer? _fade;

  @override
  void initState() {
    super.initState();
    widget.heard.addListener(_onHeard);
  }

  @override
  void didUpdateWidget(_HeardLight old) {
    super.didUpdateWidget(old);
    if (old.heard != widget.heard) {
      old.heard.removeListener(_onHeard);
      widget.heard.addListener(_onHeard);
    }
  }

  void _onHeard() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.heard.removeListener(_onHeard);
    _fade?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.operation.import;
    final heardAt = widget.heardAtMillis();
    // Real time on both sides: the remainder becomes a timer, which a
    // travelled clock would not move (docs/design/time.md).
    final left = heardAt == null ? 0 : heardAt + _recentDataWindow.inMilliseconds - realNowMillis();
    final active = left > 0;
    _fade?.cancel();
    _fade = active ? Timer(Duration(milliseconds: left), _onHeard) : null;
    // No hover tooltips in this app (docs/design/user-interface.md): the
    // color is the sighted signal, Semantics the accessible one.
    return Semantics(label: active ? t.protocolStatusReceiving : t.protocolStatusNoData, child: widget.builder(active));
  }
}

/// A computer's light, in its row's caret place: green for heard lately,
/// red for not. A row with QSOs to fold shows its [caret] in that color; one
/// without, a dot.
Widget _lightIcon(BuildContext context, {required bool active, required bool nested, IconData caret = MdiIcons.chevronDown}) =>
    Icon(nested ? caret : MdiIcons.circleMedium, color: _lightColor(context, active: active));

Color _lightColor(BuildContext context, {required bool active}) {
  final theme = Theme.of(context);
  if (!active) return theme.colorScheme.error;
  return HaloTokens.fromTheme(theme)['connected'];
}

/// What came of offering an extension the catalog would not give.
enum _Offer { installing, unreachable, notListed }

/// N1MM or WSJT-X, whose extension is not installed: the app listens for
/// neither without it, so the row offers it.
class _OfferTile extends StatefulWidget {
  final HaLoServices services;
  final String extensionKey;
  final String program;

  const _OfferTile({required this.services, required this.extensionKey, required this.program});

  @override
  State<_OfferTile> createState() => _OfferTileState();
}

class _OfferTileState extends State<_OfferTile> {
  _Offer? _offer;

  /// Installs the extension from the catalog, through its consent screen.
  Future<void> _install() async {
    setState(() => _offer = _Offer.installing);
    final services = widget.services;
    final entries = await services.catalog.fetchCatalog(geo: services.flags.operatorGeo);
    final entry = entries?.where((entry) => entry.key == widget.extensionKey).firstOrNull;
    if (!mounted) return;
    if (entry == null) {
      setState(() => _offer = entries == null ? _Offer.unreachable : _Offer.notListed);
      return;
    }
    // False is a cancel, or a refusal or failure the install has already
    // told the operator of: the row offers it again.
    await installCatalogExtension(context, services: services, entry: entry);
    if (!mounted) return;
    setState(() => _offer = null);
  }

  @override
  Widget build(BuildContext context) {
    final layout = context.t.operation.layout;
    final theme = Theme.of(context);
    void install() => unawaited(_install());
    return ListTile(
      leading: const Icon(MdiIcons.puzzleOutline),
      title: Text(
        context.t.operation.import.listenFor(program: widget.program),
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(context.t.operation.import.listenerOffer(program: widget.program)),
      trailing: switch (_offer) {
        _Offer.installing => const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)),
        _Offer.notListed => Text(layout.missingExtensionNotInCatalog, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        _Offer.unreachable => TextButton(onPressed: install, child: Text(layout.missingExtensionCatalogUnreachable)),
        null => TextButton(onPressed: install, child: Text(layout.missingExtensionInstall)),
      },
    );
  }
}
