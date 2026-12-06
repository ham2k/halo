// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show HardwareKeyboard, LogicalKeyboardKey;
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../../config/dev_bridge.dart';
import '../../services/hook_payloads.dart';
import 'draft_suggestions_feed.dart';
import '../../services/halo_services.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../../services/cat/equipment.dart';
import '../../services/cat/operating_style.dart';
import '../../services/cat/cat_service.dart';
import '../../services/error_reporting_service.dart';
import '../../services/fyi_service.dart';
import '../../services/link_opener.dart';
import '../../services/local_spots.dart';
import '../../services/logging_scope.dart';
import '../../services/settings_service.dart';
import '../../services/manual_time_settings.dart';
import '../../services/radio_service.dart';
import '../../services/spotting_settings.dart';
import '../../settings/settings_target_dialog.dart';
import '../../tools/call_location_line.dart';
import '../../tools/log_find_query.dart';
import '../../tools/scoring_labels.dart';
import '../../tools/scoring_summaries.dart';
import '../../tools/worked_before_label.dart';
import '../station_config_dialog.dart';
import '../fyi_area.dart';
import '../keyer_area.dart';
import 'extension_panel.dart' show PanelRenderContext;
import 'lazy_qso_list.dart';
import 'log_find_bar.dart';
import 'operation_lifecycle_presentation.dart';
import 'respot_countdown.dart';

part 'logging_panel_so2r.dart';
part 'logging_panel_membership.dart';
part 'logging_panel_styles.dart';

/// Builds the QSO list's day-header/event-row vocabulary for the active
/// locale. Month/weekday abbreviations come from `intl`'s `DateFormat`
/// (already initialized for the app's locales by
/// `GlobalMaterialLocalizations`), so they localize for free; the relative
/// and event words come from the app's own translations. 2024-01-01 is a
/// Monday, so a 7-day walk from it yields Mon…Sun in order.
class LoggingPanel extends StatefulWidget {
  final Operation operation;
  final HaLoServices services;
  final List<Qso> qsos;
  final List<Map<String, dynamic>> loggingControls;
  final CommandActionHandler onCommandAction;
  final bool showRSTFields;
  final bool showStateField;
  final bool showGridField;
  final bool showOptionalFields;
  final bool includeOurExchange;
  final bool showQsoNumbers;

  /// The report an empty Sent/Rcvd stands for, per mode band (Logging
  /// settings). Empty means "the standard one" — `defaultRSTFor` resolves
  /// them, so nothing here has to know what the standard reports are.
  final String defaultReport;
  final String defaultReportCW;
  final String defaultReportFT8;

  /// Whose fields come first — the reports, and an activity's serials — and
  /// focus advancing on a complete report. Both reach the QSO list as well
  /// as the entry row; by style, the list keeps ours first, since its rows
  /// mix contacts made running and pouncing.
  final LoggingFieldOrder fieldOrder;
  final bool autoAdvanceFields;

  /// Which contacts get a country flag in the QSO list (Logging settings).
  final DxFlags dxFlags;

  final String? ourEntityPrefix;

  /// The operator's own ITU region (1/2/3) and lowercase ISO country code
  /// — resolved by `OperationRuntimeState.resolveOurEntity` alongside
  /// [ourEntityPrefix], and passed straight through to LoggingControls so a
  /// typed/commanded frequency gets a band-plan mode guess scoped to where
  /// the operator actually is.
  final int? ourItuRegion;
  final String? ourCountryCode;

  final Map<String, dynamic>? suggestedQso;

  /// An extension's change to the QSO being composed (`host.updateDraft`),
  /// for the active set; passed through as [LoggingSession.draftPatch].
  final ({int serial, Map<String, dynamic> patch})? draftPatch;

  /// All passed straight through to [LoggingControls]'s groups — see their docs.
  final ({int serial, Map<String, dynamic> qso})? logRequest;
  final Future<bool> Function({required bool editing})? confirmLogOverwrite;
  final VoidCallback? onLogRequestHeld;
  final bool suggestedQsoIsTentative;
  final int suggestionSettledSerial;
  final VoidCallback? onCallEdited;

  /// A QSO (or event row) was just written from the controls — the
  /// operation view's own signal that the operator is logging, whatever
  /// keyboard they use.
  final VoidCallback? onQsoLogged;
  final SerialNumberSource? serialNumbers;

  /// Forwards LoggingControls' command output up to the operation view,
  /// which shows it on the Info pane (the wide layout is the operation
  /// view's job — see docs/design/layouts.md).
  final ValueChanged<String?>? onCommandMessageChanged;

  /// The uuid of the QSO picked for editing, or null while composing — for
  /// the Map pane, which frames a picked QSO. Reported after the frame that
  /// changed it, whichever way the pick changed.
  final ValueChanged<String?>? onSelectionChanged;

  /// Forwards the current call-info up to the operation view for the Call Info
  /// detail panel (Info tab / modal). See [LookupHooks.onCallInfoChanged].
  final CallInfoChanged? onCallInfoChanged;

  /// Forwards the QSO being composed up to the operation view, for extension
  /// panels declaring the `qso` trigger. Null unless one of them is actually
  /// in the layout — see [LoggingSession.onQsoChanged], which is only cheap
  /// while this is null.
  final QsoDraftChanged? onQsoChanged;

  /// The active logging set and its draft, for a host that stays mounted
  /// while another view can also change CAT's operator radio.
  final void Function(String radio, Map<String, dynamic> qso)? onKeyingDraftChanged;

  /// Forwards the same draft plus which fields the operator actually filled,
  /// for the peers sharing this operation. Independent of [onQsoChanged]:
  /// what reads it is a panel on ANOTHER device, so the layout here has no
  /// say in whether it is wanted. See [LoggingSession.onPeerDraftChanged].
  final PeerDraftChanged? onPeerDraftChanged;

  /// Fires when the info area is tapped while it shows the call info — the
  /// operation view opens the detail (modal on narrow, focuses the Info tab
  /// on wide).
  final VoidCallback? onCallInfoTap;

  /// Keys CW message [n] (1-based) on [radio] (`A` or `B`) — a keyer area's
  /// message buttons, the same path as F1-F8 (OperationView renders the
  /// template against the draft contact, which only it holds).
  final void Function(int n, String radio)? onSendCwMessage;

  /// Keys on [radio] what an Enter Sends Messages step picked, rendered
  /// against the draft handed over — see [LoggingSession.enterSends]. Null
  /// leaves ESM off whatever its switch says.
  final void Function(String radio, List<EsmMessage> messages, Map<String, dynamic> qso, {Future<EsmLogged?>? logged})? onEnterSends;

  /// What the keyer area's button labels render against — the operation
  /// and the draft contact, the same context the messages themselves get.
  /// A new one arrives with each draft change (debounced upstream).
  final PanelRenderContext? cwTemplateContext;

  /// The draft contact's super-mode (`superModeForMode`), decided by the
  /// operation view, which routes the function keys by the same answer: Phone
  /// makes the keyer the voice keyer's, and Digital disables its pill.
  final String? keyingSuperMode;

  /// Fires when a day header in the QSO list is tapped, or the info area
  /// while it shows anything but the call info — the operation view opens
  /// the operation's own info the same two ways.
  final VoidCallback? onOperationInfoTap;

  /// The controls ABOVE the QSO list instead of below it — the Chasing view's
  /// arrangement (see [LoggingPreferences.aboveLog]). The list then runs
  /// newest first, and every key that walks it follows the screen.
  final bool controlsAboveLog;

  /// A last say over a contact on its way to the log, after the operator and
  /// station info are stamped — for a host whose log has no operation to
  /// carry what every contact shares (the Chasing view's location).
  final Map<String, dynamic> Function(Map<String, dynamic> qso)? stampQso;

  /// Whose arrangement of the panel this is — see [LoggingScope]. The Chasing
  /// view's also puts Spotting after the references by default.
  final LoggingScope scope;

  /// Bumped to put the keyboard back in the main field the operator was last
  /// in (Call, if none) — for a host that hid this panel and is showing it
  /// again, where nothing else would: the field it was in left the focus tree
  /// while hidden, and an autofocus only ever fires once. Not on a phone with
  /// no physical keyboard, by the same rule as that autofocus
  /// (docs/design/logging-fields.md): there it would pop the on-screen
  /// keyboard over the view on every visit.
  final int focusRequest;

  /// Bumped to open the Find bar over the QSO list and put the keyboard in it
  /// — the host's ⌘F/Ctrl+F, or its pane-header button. Bumped while the bar
  /// is already open, it just takes the keyboard back to it.
  final int findRequest;

  /// Bumped when message 1, the CQ, is keyed from its key on [radio]'s set:
  /// an empty entry there takes the keyboard to its Call, and while Run and
  /// S&P are tracked at all (any `opStyleTracking` but never) so does a
  /// spot's, wiped with the wipe button's undo
  /// (`LoggingControlsController.startCq`).
  final ({int serial, String radio})? cqRequest;

  const LoggingPanel({
    super.key,
    required this.operation,
    required this.services,
    required this.qsos,
    required this.loggingControls,
    required this.onCommandAction,
    this.showRSTFields = true,
    this.showStateField = false,
    this.showGridField = false,
    this.showOptionalFields = true,
    this.includeOurExchange = true,
    this.showQsoNumbers = true,
    this.defaultReport = '',
    this.defaultReportCW = '',
    this.defaultReportFT8 = '',
    this.fieldOrder = LoggingFieldOrder.oursFirst,
    this.autoAdvanceFields = false,
    this.dxFlags = DxFlags.dx,
    this.ourEntityPrefix,
    this.ourItuRegion,
    this.ourCountryCode,
    this.suggestedQso,
    this.logRequest,
    this.confirmLogOverwrite,
    this.onLogRequestHeld,
    this.suggestedQsoIsTentative = false,
    this.draftPatch,
    this.suggestionSettledSerial = 0,
    this.onCallEdited,
    this.onQsoLogged,
    this.serialNumbers,
    this.onCommandMessageChanged,
    this.onCallInfoChanged,
    this.onSelectionChanged,
    this.onQsoChanged,
    this.onKeyingDraftChanged,
    this.onPeerDraftChanged,
    this.onCallInfoTap,
    this.onSendCwMessage,
    this.onEnterSends,
    this.cwTemplateContext,
    this.keyingSuperMode,
    this.onOperationInfoTap,
    this.controlsAboveLog = false,
    this.stampQso,
    this.scope = LoggingScope.operation,
    this.focusRequest = 0,
    this.findRequest = 0,
    this.cqRequest,
  });

  @override
  State<LoggingPanel> createState() => _LoggingPanelState();
}

class _LoggingPanelState extends State<LoggingPanel> with _LoggingPanelSo2r, _LoggingPanelStyles, _LoggingPanelMembership {
  @override
  Qso? _selectedQso;

  /// What [LoggingPanel.onSelectionChanged] last heard: the pick changes in
  /// half a dozen places, and checking at build catches every one.
  String? _reportedSelection;

  /// The QSO list's box, for [_pageRows] to measure.
  final _listBoxKey = GlobalKey();

  /// Each SO2R set's serial numbers while no peer source coordinates them,
  /// so the two sets never show (and send) the same one.
  late final _setSerials = LocalSetSerialNumbers(widget.services.sequences);

  /// Each set's count down to its next auto-respot, in the FYI area.
  late final _respotCountdown = RespotCountdown(widget.services.fyi);
  // Imperative handle into LoggingControls, used to drive the dev bridge
  // (setField/tap) when it's installed (any non-release build).
  @override
  final _loggingController = LoggingControlsController();
  late List<String> _controlOrder = widget.services.settings.secondaryControlsOrderFor(widget.scope);
  late Set<String> _hiddenControls = widget.services.settings.hiddenSecondaryControlsFor(widget.scope);
  // Read once, not per build: each getter re-parses the logging prefs JSON,
  // and this panel rebuilds on every QSO-stream emission. Fresh values
  // arrive with a fresh panel — the settings view is only reachable from
  // Home, so this state never survives a bands/modes edit.
  @override
  late final List<String> _enabledBands = widget.services.settings.enabledBands;
  @override
  late final List<String> _enabledModes = widget.services.settings.enabledModes;

  // The mobile numbers row. Unlike the per-operation view
  // toggles, these live in the global General settings screen, so they can
  // change while this panel is alive — mirrored here and refreshed via the
  // listener below.
  late bool _showNumbersRow = widget.services.settings.showNumbersRow;
  late bool _showExtraInNumbersRow = widget.services.settings.showExtraInNumbersRow;
  late bool _vibrateNumbersRow = widget.services.settings.vibrateNumbersRow;
  late bool _leftieMode = widget.services.settings.leftieMode;
  late var _spottingSettings = SpottingSettings.read(widget.services.settings);
  late var _manualTimeIncrement = widget.services.settings.manualTimeIncrement;

  /// The manual time this panel last stored. Compared rather than
  /// `widget.operation.localData`, which lags a write until the operation
  /// re-emits: a wipe and its quick undo would otherwise skip the second
  /// write and reopen the operation in the wrong mode.
  late int? _storedManualTime = widget.operation.localData[_manualTimeKey] as int?;

  // Whether the QSO list's empty state should warn to check the radio
  // — mirrors LoggingControls' own `_vfoIsUnset`: no band *and* no
  // frequency, or no mode. Cached and diffed in `_onRadioChanged` for the
  // same reason as the numbers-row settings above — this panel's QsoList is
  // expensive to rebuild, and most VFO changes (e.g. tuning within the same
  // band) don't flip this boolean.
  late bool _needsBandOrMode = _computeNeedsBandOrMode();

  // Whether every saved QSO gets the current power stamped on it
  // (_withStationInfo). The logging controls need this to know that power is
  // being logged even with the Power control out of the row — and it can
  // flip while this panel is alive, from the Radio control's own quick
  // Station Configuration dialog.
  @override
  late bool _trackingPower = _computeTrackingPower();

  bool _computeTrackingPower() {
    final settings = widget.services.settings;
    return settings.trackStationInfo && settings.stationInfoTrackedFields.contains('power');
  }

  bool _computeNeedsBandOrMode() {
    final vfo = widget.services.radio.vfoA;
    return (vfo.freq == null && vfo.band == null) || vfo.mode == null;
  }

  /// Enter Sends Messages, on top of the keyer. Kept in sync by
  /// _onSettingsChanged.
  late bool _esmEnabled = widget.services.settings.experimentEnabled('esm') /* stored key, see experiments.yaml */;

  // Whether the Radio control's icon should read as CAT-configured.
  late bool _hasConfiguredRadio = _computeHasConfiguredRadio();

  /// The keyer control and the FYI area's keyer line, only on a station with
  /// something to key with: on one without, a control that keys nothing.
  late bool _hasKeyer = widget.services.cat.hasKeyer;

  // The ROLE, not locality: a peer's radio the operator picked for the main
  // VFO is a configured radio, whether or not this device holds the session
  // to it. `_radioConnected` below is where locality is the question.
  bool _computeHasConfiguredRadio() => widget.services.cat.radio1 != null;

  // Whether the main VFO's radio is actually reachable right now, as opposed
  // to merely configured — the Station Configuration button's red/green.
  //
  // Asked of whichever kind fills the role, because the pair is read as one:
  // a configured radio that never reads connected is a permanent red alarm,
  // which is what a peer's rig would be if this only ever asked about a
  // local session. For a peer that means the peer is offering it right now —
  // the same fact the Station dialog's row states as availability.
  late bool _radioConnected = _computeRadioConnected();

  bool _computeRadioConnected() => widget.services.radio1IsLive;

  /// Whether a rig reports [radio]'s set's frequency, which a local spot is
  /// made at ([updateLocalSpot]).
  bool _setIsLive(String radio) => radio == 'B' ? _radioBSignature().connected : widget.services.radio1IsLive;

  late bool _radioTransmitting = widget.services.cat.radio1IsTransmitting || widget.services.cat.pttKeys.held.value;

  // The main VFO's display name — the Radio control's own reflection of the
  // same name station_panel.dart's equipment list shows for it.
  late String? _radioName = _computeRadioName();

  String? _computeRadioName() => widget.services.radio1Name;

  @override
  Future<void> _openStationConfigDialog(BuildContext context) => showStationConfigDialog(context, widget.services);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _metrics = LayoutDensity.metricsOf(context);
  }

  /// The resolved dimensions, refreshed by [didChangeDependencies].
  ///
  /// Cached for the same reason `QsoList` caches its own: [_pageRows] runs
  /// from key handlers, outside build, where depending on an inherited widget
  /// is not allowed. The two caches resolve from contexts one widget apart,
  /// which is what keeps a page jump stepping by the height the rows really
  /// have — see [_pageRows].
  late LayoutMetrics _metrics;

  @override
  void initState() {
    super.initState();
    widget.services.settings.addListener(_onSettingsChanged);
    _suggestions['A'] = (qso: widget.suggestedQso, tentative: widget.suggestedQsoIsTentative, settled: widget.suggestionSettledSerial);
    _logRequests['A'] = widget.logRequest;
    _draftPatches['A'] = widget.draftPatch;
    _startSo2rLink();
    // The QSO list's empty state warns when the VFO needs attention
    // — rebuild so it clears the moment the operator answers via
    // the Radio control, without waiting for an unrelated rebuild.
    widget.services.radio.addListener(_onRadioChanged);
    widget.services.cat.addListener(_onCatChanged);
    _startStyles();
    // A peer's rig going away or coming back is this notifier's news
    // alone — CatService hears nothing, so without this the chip keeps
    // whatever colour it had when the link dropped.
    widget.services.peerRemoteRadios.addListener(_onCatChanged);
    // Route the dev bridge's actions to this panel's LoggingControls — only
    // when the bridge is installed (any non-release build), so nothing runs
    // in a release.
    if (DevBridge.instance.installed) {
      DevBridge.instance.setFieldHandler = _loggingController.setField;
      DevBridge.instance.actionHandler = _devAction;
    }
  }

  void _devAction(String id) {
    switch (id) {
      case 'log':
        _loggingController.submit();
      case 'wipe':
        _loggingController.wipe();
    }
  }

  /// When this panel last logged a contact — see [operationLifecycleSpec]. Not when a row arrived:
  /// the first load, sync, show-deleted and lifecycle events all add rows with nobody at the radio.
  int? _loggedAtMillis;

  @override
  void didUpdateWidget(LoggingPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusRequest != oldWidget.focusRequest && (!isMobilePlatform || hardwareKeyboardAttached.value)) {
      // After the frame: the host lifts whatever kept the panel out of the
      // focus tree in the same rebuild that bumped this.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.focusLastPrimaryField();
      });
    }
    if (widget.findRequest != oldWidget.findRequest) _openFind();
    if (widget.cqRequest case final cq? when cq.serial != oldWidget.cqRequest?.serial) {
      // After the frame: the wipe sets the controls' state, which may not
      // change while this panel builds.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final wipe = widget.services.settings.opStyleTracking != OpStyleTracking.never;
        (cq.radio == 'B' ? _loggingControllerB : _loggingController).startCq(wipe: wipe);
      });
    }
    if (!identical(widget.suggestedQso, oldWidget.suggestedQso)) _suggestionSet = _so2r ? _so2rLink.active : 'A';
    _suggestions[_so2r ? _suggestionSet : 'A'] = (qso: widget.suggestedQso, tentative: widget.suggestedQsoIsTentative, settled: widget.suggestionSettledSerial);
    if (widget.logRequest?.serial != oldWidget.logRequest?.serial) _logRequests[_so2r ? _so2rLink.active : 'A'] = widget.logRequest;
    if (widget.draftPatch?.serial != oldWidget.draftPatch?.serial) _draftPatches[_so2r ? _so2rLink.active : 'A'] = widget.draftPatch;
    _draftSuggestions.operationUuid = widget.operation.uuid;
    if (!identical(widget.loggingControls, oldWidget.loggingControls) || widget.operation.uuid != oldWidget.operation.uuid) _stylesStale();
  }

  @override
  void dispose() {
    _respotCountdown.dispose();
    widget.services.settings.removeListener(_onSettingsChanged);
    _so2rLink.activeSet.removeListener(_onSo2rLinkChanged);
    _so2rLink.dispose();
    _disposeSo2r();
    widget.services.radio.removeListener(_onRadioChanged);
    widget.services.cat.removeListener(_onCatChanged);
    _stopStyles();
    widget.services.peerRemoteRadios.removeListener(_onCatChanged);
    // Only clear if still ours — a newer logging panel may have taken over.
    if (DevBridge.instance.actionHandler == _devAction) {
      DevBridge.instance.setFieldHandler = null;
      DevBridge.instance.actionHandler = null;
    }
    _findTimer?.cancel();
    _draftSuggestions.dispose();
    _findController.dispose();
    _findFocus.dispose();
    _lockedWalkFocus.dispose();
    super.dispose();
  }

  // ── Find in the log ──────────────────────────────────────────────────────

  bool _findOpen = false;
  final _findController = TextEditingController();
  final _findFocus = FocusNode(debugLabel: 'logFind');

  /// What the list is filtered by or pointed at. Trails the field's text by
  /// [_findDebounce] for a callsign — see [_findTyped].
  LogFindQuery? _findQuery;
  Timer? _findTimer;

  /// A callsign find refilters the whole log and the list re-measures what it
  /// is left with, so a short pause in the typing comes first. A number only
  /// scrolls, and follows each keystroke.
  static const _findDebounce = Duration(milliseconds: 250);

  _LogFindView? _findView;

  /// The callsign an exact find last named, with its contacts from outside
  /// the log, oldest first. Read once per callsign, and shown only while the
  /// find still names that callsign exactly.
  ({String call, List<Qso> qsos})? _otherQsos;

  List<Qso> get _shownOtherQsos {
    final query = _findQuery;
    final others = _otherQsos;
    return query != null && query.exact && others != null && others.call == query.call ? others.qsos : const [];
  }

  Future<void> _loadOtherQsos(String call) async {
    final history = await widget.services.qsos.historyForCall(call);
    final query = _findQuery;
    // A find that moved on while this read ran keeps what it has.
    if (!mounted || query == null || !query.exact || query.call != call) return;
    // Outside the log is whatever the log does not hold, not another
    // operation's: Chasing's log is the loose contacts of one period and
    // station, and its past chases are loose contacts too.
    final inLog = {for (final qso in widget.qsos) qso.uuid};
    setState(
      () => _otherQsos = (
        call: call,
        qsos: [
          for (final qso in history.reversed)
            if (!inLog.contains(qso.uuid)) qso,
        ],
      ),
    );
  }

  /// What the list shows under the find, cached against the log and the
  /// query by identity: it is a pass over the whole log, and the list keys
  /// its own measuring pass on the identity of the rows it is handed.
  _LogFindView get _shown {
    final cached = _findView;
    if (cached != null && identical(cached.source, widget.qsos) && identical(cached.query, _findQuery)) return cached;
    return _findView = _LogFindView.of(widget.qsos, _findQuery);
  }

  /// Opens the bar — on [query], applied at once, when one is given — and
  /// puts the keyboard in it, the caret after what it holds. Without [focus]
  /// the keyboard stays where it is: a pill tapped mid-contact shows the
  /// station's other contacts without taking the operator out of the call
  /// field, or popping a phone's keyboard over the log.
  void _openFind({String? query, bool focus = true}) {
    if (query != null) {
      _findController.text = query.toUpperCase();
      _applyFind(LogFindQuery.parse(query));
    }
    if (!_findOpen) setState(() => _findOpen = true);
    if (!focus) return;
    // On web the field the request came from lets go first. Otherwise the
    // frame that builds the bar still reports that field focused, the browser
    // re-focuses its accessibility input, and that focus arrives after the
    // bar's and takes the keyboard back — what a FIND typed into the call
    // field does.
    if (kIsWeb && !_findFocus.hasFocus) FocusManager.instance.primaryFocus?.unfocus();
    // After the frame: a bar opened just now has no field to focus yet.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_findOpen) return;
      _findFocus.requestFocus();
      _findController.selection = TextSelection.collapsed(offset: _findController.text.length);
    });
  }

  /// FIND and its aliases (`operation-commands`): the bar opens on whatever
  /// followed the word; `KI2D:?` opens it with the keyboard left in the call
  /// field (`focus: false`). Every other action is the host's.
  Future<void> _onCommandAction(String action, [Map<String, dynamic>? params]) async {
    if (action != 'findInLog') return widget.onCommandAction(action, params);
    final query = params?['query'];
    _openFind(query: query is String ? query : null, focus: params?['focus'] != false);
  }

  void _findTyped(String text) {
    _findTimer?.cancel();
    final query = LogFindQuery.parse(text);
    if (query == null || query.number != null) {
      _applyFind(query);
    } else {
      _findTimer = Timer(_findDebounce, () => _applyFind(query));
    }
  }

  void _applyFind(LogFindQuery? query) {
    _findTimer?.cancel();
    _findTimer = null;
    if (!mounted) return;
    setState(() => _findQuery = query);
    if (query != null && query.exact && _otherQsos?.call != query.call) unawaited(_loadOtherQsos(query.call));
  }

  /// Applies what was typed now, if its pause is still running — a key that
  /// acts on the find must act on the text on screen. Nothing pending
  /// changes nothing: a new query, even an equal one, would rebuild the list.
  void _flushFind() {
    if (_findTimer != null) _applyFind(LogFindQuery.parse(_findController.text));
  }

  /// Enter: the contact the find landed on — the one a number names, else
  /// the one already walked to, else the newest match — loads with the
  /// keyboard in the callsign field, and the walk keys carry on from there.
  /// A number's bar closes; a callsign's filter stays up. Nothing to land on
  /// keeps the keyboard in the bar.
  void _findSubmitted(String text) {
    _flushFind();
    final shown = _shown;
    final query = shown.query;
    if (query == null) return;
    final walkedTo = _navigable.slot >= 0 ? _selectedQso : null;
    final pick = query.number != null ? shown.target : walkedTo ?? shown.qsos.lastOrNull;
    if (pick == null) return;
    if (query.number != null) _closeFind(returnFocus: false);
    setState(() => _selectedQso = pick);
    _focusFieldsAfterLoad(call: true);
  }

  /// A walk key in the Find bar: the row it lands on loads with the keyboard
  /// in the callsign field, as arriving from the pills does, and the walk
  /// goes on from there — no Enter needed. With no row of the list loaded,
  /// or a number naming another, only Down starts a walk: on the contact a
  /// number names, or else on the row nearest the bar — the top one,
  /// whichever way up the list runs.
  bool _walkFromFind(QsoListWalk walk) {
    _flushFind();
    final named = _shown.query?.number != null ? _shown.target : null;
    if (_navigable.slot >= 0 && (named == null || named.uuid == _selectedQso?.uuid)) {
      if (_walkIntoFind(walk)) return true;
      if (!_walk(walk)) return false;
    } else {
      if (walk != QsoListWalk.down) return false;
      final shown = _shown;
      final rows = shown.qsos;
      final pick = shown.target ?? (rows.isEmpty ? null : (widget.controlsAboveLog ? rows.last : rows.first));
      if (pick == null) return false;
      setState(() => _selectedQso = pick);
    }
    // A step past the newest loads nothing, and leaves the keyboard in the bar.
    if (_selectedQso != null) _focusFieldsAfterLoad(call: true);
    return true;
  }

  /// Escape in the field, or its close button: the find is cleared and the
  /// bar hidden. A keyboard that was in the bar goes back to the main field
  /// the operator was last in — not on a phone with no physical keyboard,
  /// where that would pop the on-screen one (docs/design/logging-fields.md).
  void _closeFind({bool returnFocus = true}) {
    _findTimer?.cancel();
    _findTimer = null;
    final hadFocus = _findFocus.hasFocus;
    _findController.clear();
    setState(() {
      _findOpen = false;
      _findQuery = null;
      _otherQsos = null;
    });
    if (returnFocus && hadFocus && (!isMobilePlatform || hardwareKeyboardAttached.value)) _controller.focusLastPrimaryField();
  }

  /// The bar's word on its find: how many contacts a callsign matched, or
  /// that nothing did. A number that names a contact needs none — the list
  /// is already showing it.
  String? _findResult(BuildContext context, _LogFindView shown) {
    final query = shown.query;
    if (query == null) return null;
    final noMatches = context.t.qsoList.find.noMatches;
    if (query.number != null) return shown.target == null ? noMatches : null;
    final info = context.t.loggingControls.info;
    final count = shown.qsos.length;
    if (count == 0) return noMatches;
    return count == 1 ? info.qsoCountOne : info.qsoCountOther(count: formatNumber(count));
  }

  // ── Walking the QSO list ─────────────────────────────────────────────────
  //
  // The list never takes the keyboard. Arriving in it — Up off the pills, a
  // tap on a row, Down or Enter in the Find bar — loads a row, and the walk
  // keys (qsoListWalkFor) then step through the list from the field the
  // keyboard is already in: a main logging field, or the Find bar.

  /// The rows the walk can land on, and where the current selection sits
  /// among them.
  ///
  /// Every row the list shows is navigable, including event and annotation
  /// markers (operation start/break/end, NOTE/TODO/SOLAR/WEATHER) — selecting
  /// one loads `LoggingControls`' inline event editor the same way a tap
  /// does (`Qso.isEvent`), same as any other row.
  ///
  /// `slot` is the selection's position in `indices`, or -1 when nothing is
  /// selected or the selection has since left the list (deleted, filtered
  /// out by the view menu, or by the Find bar). Found in the same pass that
  /// builds the list, since this runs on every walk key — including
  /// auto-repeat — over a log that can hold tens of thousands of contacts.
  ({List<int> indices, int slot}) get _navigable {
    final selectedUuid = _selectedQso?.uuid;
    final shown = _shown.qsos;
    final indices = <int>[];
    var slot = -1;
    for (var i = 0; i < shown.length; i++) {
      final qso = shown[i];
      if (selectedUuid != null && qso.uuid == selectedUuid) slot = indices.length;
      indices.add(i);
    }
    return (indices: indices, slot: slot);
  }

  /// Holds the keyboard while a locked row is loaded — a deleted contact
  /// shown for restore, or any row of an operation this device may not write
  /// to. Its fields take no focus (docs/design/logging-fields.md § When the
  /// form is read-only), so without this the walk would end on it with the
  /// keyboard nowhere. A key handler, so the focus backstop reads it as a
  /// claim.
  final _lockedWalkFocus = FocusNode(debugLabel: 'lockedRowWalk');

  KeyEventResult _onLockedWalkKey(FocusNode node, KeyEvent event) {
    if (!node.hasPrimaryFocus) return KeyEventResult.ignored;
    final walk = qsoListWalkFor(event);
    return walk != null && _walkFromField(walk) ? KeyEventResult.handled : KeyEventResult.ignored;
  }

  /// Loads a row without touching focus. Unlike a tap ([_handleSelectQso])
  /// this never toggles: walking onto a row means "this one", never "none".
  void _selectQsoAt(int index) {
    setState(() => _selectedQso = _shown.qsos[index]);
  }

  /// Puts the keyboard in the main field the operator was last in — or with
  /// [call], the callsign field — once the row just loaded has rebuilt the
  /// fields: an event row swaps the callsign field for its own, which is
  /// where the keyboard goes while one is loaded.
  void _focusFieldsAfterLoad({bool call = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_controller.isFieldsLocked) {
        _lockedWalkFocus.requestFocus();
      } else if (call && !(_selectedQso?.isEvent ?? false)) {
        _controller.focusCall();
      } else {
        _controller.focusLastPrimaryField();
      }
    });
  }

  /// Up off the pills: the row already loaded or, much more often, the
  /// newest, with the keyboard back in the main field the operator was last
  /// in — the walk goes on from there. Returns whether it landed anywhere:
  /// nothing navigable (an empty operation) leaves focus where it was and
  /// returns false, so a caller that already gave up its own focus (a
  /// closing secondary control) knows to fall back instead.
  bool _handleNavigateToQsoList() {
    final (:indices, :slot) = _navigable;
    if (indices.isEmpty) return false;
    if (slot < 0) _selectQsoAt(indices.last);
    _focusFieldsAfterLoad();
    return true;
  }

  /// A walk key in a main field ([LoggingSession.onWalkQsoList]): only while
  /// a row of the list is loaded. With nothing loaded the keys are the
  /// field's, and Up the ladder's.
  bool _walkFromField(QsoListWalk walk) {
    final from = _selectedQso;
    if (from == null) return false;
    if (_walkIntoFind(walk)) return true;
    if (!_walk(walk)) return false;
    // A step between a contact and an event row swaps the field the keyboard
    // is in for the other kind's. Left alone, focus falls back to whatever
    // held it before that field — the pill the ladder crossed, as likely as
    // not. A step onto or off a deleted row locks or unlocks the fields.
    final to = _selectedQso;
    // Under SO2R a step onto a row the other radio logged moves the edit to
    // the other set, and the keyboard goes with it.
    if ((to?.isEvent ?? false) != from.isEvent || from.deleted || (to?.deleted ?? false) || (to != null && _setFor(to) != _setFor(from))) {
      _focusFieldsAfterLoad();
    }
    return true;
  }

  /// Up off the row drawn at the top while the Find bar is open: the bar is
  /// what sits above it, so the keyboard goes there with the caret at the
  /// end, and the row unloads — Down from the bar comes back onto it rather
  /// than the one after. This outranks the step past the newest when the
  /// newest is the top row: either way nothing stays loaded.
  bool _walkIntoFind(QsoListWalk walk) {
    if (!_findOpen || walk != QsoListWalk.up) return false;
    final (:indices, :slot) = _navigable;
    if (slot < 0 || slot != (widget.controlsAboveLog ? indices.length - 1 : 0)) return false;
    setState(() => _selectedQso = null);
    _findFocus.requestFocus();
    _findController.selection = TextSelection.collapsed(offset: _findController.text.length);
    return true;
  }

  /// One step of the walk; the keyboard stays wherever it is.
  ///
  /// Steps come in screen terms and go older or newer by which way up the
  /// list is drawn. A single step past the newest drops the selection, back
  /// to the contact being composed — where the walk started from; a page or
  /// an end key stops at the edge instead, since nobody presses Page Down
  /// meaning "and then stop editing". A selection the list no longer shows
  /// starts over at the newest row rather than guessing where it had got to.
  bool _walk(QsoListWalk walk) {
    final (:indices, :slot) = _navigable;
    if (indices.isEmpty) return false;
    if (slot < 0) {
      _selectQsoAt(indices.last);
      return true;
    }
    final topIsNewest = widget.controlsAboveLog;
    // How far toward the newer end [rows] screen rows up (or down) is.
    int newer(int rows, {required bool up}) => up == topIsNewest ? rows : -rows;
    final int target;
    switch (walk) {
      case QsoListWalk.up || QsoListWalk.down:
        final next = slot + newer(1, up: walk == QsoListWalk.up);
        if (next >= indices.length) {
          setState(() => _selectedQso = null);
          return true;
        }
        target = next < 0 ? 0 : next;
      case QsoListWalk.pageUp || QsoListWalk.pageDown:
        target = (slot + newer(_pageRows, up: walk == QsoListWalk.pageUp)).clamp(0, indices.length - 1);
      case QsoListWalk.top || QsoListWalk.bottom:
        target = (walk == QsoListWalk.top) == topIsNewest ? indices.length - 1 : 0;
    }
    if (target != slot) _selectQsoAt(indices[target]);
    return true;
  }

  /// How many rows a page key moves: as many as the list can show, less one so
  /// a row of context carries over — the convention every list follows.
  ///
  /// Measured off the list's own box, divided by a row's height. Before the
  /// first layout there is nothing to measure, so a modest jump stands in.
  int get _pageRows {
    final box = _listBoxKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return 10;
    // The cached metrics, not a fresh lookup: this runs from a key handler,
    // and `LayoutDensity.of` depends on an inherited widget, which outside
    // build registers a permanent dependency and asserts once the element is
    // deactivated. Reading the same rung QsoList paints with is what keeps a
    // page jump stepping by the height the rows really have.
    final rows = (box.size.height / QsoList.rowHeightFor(_metrics)).floor() - 1;
    return rows < 1 ? 1 : rows;
  }

  /// Escape anywhere in this panel but a logging field — the QSO list, the
  /// controls' scope focused for want of a field, or nowhere at all — and
  /// not spent on anything closer.
  ///
  /// It only ever deselects, never toggles: a second press must not
  /// re-select the QSO the first had just dropped (an undo on a second
  /// press would fight the focus ladder, where Escape is
  /// uniformly the way *out* of wherever the keyboard is — walking back
  /// *in* is the one thing it must never do).
  ///
  /// A locked (staged-delete or deleted) QSO's fields are always disabled, so
  /// its view can never hold focus and `LoggingControls`' own Escape guard
  /// never gets a chance to run — this mirrors that guard here so Escape
  /// doesn't close the read-only view it's meant to protect.
  ///
  /// Answers whether the press was spent here; one with nothing to deselect
  /// goes on to whatever holds the panel, a full-size card closing.
  /// Whether the keyboard is in a logging field, whose controls have had the
  /// Escape and left it alone. Not this panel's to spend on a deselect: with
  /// SO2R, one pressed in the idle set would drop the QSO the other set is
  /// editing. A scope focused for want of a field is not a field.
  bool _escapeFromLoggingField() {
    final node = FocusManager.instance.primaryFocus;
    if (node == null || node is FocusScopeNode) return false;
    return node.context?.findAncestorWidgetOfExactType<LoggingControls>() != null;
  }

  bool _handlePanelEscape() {
    // An Escape OperationView's key handler spent on stopping keying is spent
    // here too — the same rule LoggingSession.escapeClaimed carries into the
    // fields.
    if (widget.services.cat.escapeStoppedKeying) return true;
    if (_selectedQso == null || _controller.isFieldsLocked) return false;
    setState(() => _selectedQso = null);
    return true;
  }

  /// Only rebuild when a numbers-row setting actually changes —
  /// SettingsService also notifies on frequent sync-state writes, and this
  /// panel's QsoList is expensive to rebuild.
  void _onSettingsChanged() {
    final s = widget.services.settings;
    final esm = s.experimentEnabled('esm') /* stored key, see experiments.yaml */;
    if (esm != _esmEnabled) setState(() => _esmEnabled = esm);
    final so2r = s.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
    if (so2r != _so2r) {
      setState(() => _so2r = so2r);
      widget.services.cat.noteOperatorRadio(so2r ? _so2rLink.active : 'A');
    }
    final trackingPower = _computeTrackingPower();
    if (trackingPower != _trackingPower) setState(() => _trackingPower = trackingPower);
    if (s.showNumbersRow != _showNumbersRow ||
        s.showExtraInNumbersRow != _showExtraInNumbersRow ||
        s.vibrateNumbersRow != _vibrateNumbersRow ||
        s.leftieMode != _leftieMode) {
      setState(() {
        _showNumbersRow = s.showNumbersRow;
        _showExtraInNumbersRow = s.showExtraInNumbersRow;
        _vibrateNumbersRow = s.vibrateNumbersRow;
        _leftieMode = s.leftieMode;
      });
    }
    final spotting = SpottingSettings.read(s);
    if (!SpottingSettings.same(spotting, _spottingSettings)) setState(() => _spottingSettings = spotting);
    final increment = s.manualTimeIncrement;
    if (increment != _manualTimeIncrement) setState(() => _manualTimeIncrement = increment);
  }

  /// Rebuilds the QSO list's empty-state warning the moment the operator
  /// answers it via the Radio control, rather than waiting for an unrelated
  /// rebuild to catch up.
  void _onRadioChanged() {
    final needs = _computeNeedsBandOrMode();
    if (needs != _needsBandOrMode) {
      setState(() => _needsBandOrMode = needs);
    }
  }

  /// Enter Sends Messages as it stands at this Enter: on, and [radio]'s key
  /// for the draft's mode (never Digital) able to send — else off; Enter logs.
  EnterSends? _enterSends(String radio) {
    final send = widget.onEnterSends;
    if (send == null || !_esmEnabled || widget.keyingSuperMode == 'Digital') return null;
    final cat = widget.services.cat;
    final esm = cat.enterSends.value;
    if (!esm.on) return null;
    final keyer = cat.keyer(radio);
    if (!(widget.keyingSuperMode == 'Phone' ? keyer.canPlayVoice : keyer.canKeyCw)) return null;
    return EnterSends(
      running: cat.isRunning(radio),
      send: (messages, qso, {logged}) => send(radio, messages, qso, logged: logged),
    );
  }

  /// Rebuilds the Radio control's icon when CAT equipment is added, removed,
  /// designated as `radio1`, or connects/disconnects — not a VFO update,
  /// that's [_onRadioChanged].
  void _onCatChanged() {
    final has = _computeHasConfiguredRadio();
    final connected = _computeRadioConnected();
    final name = _computeRadioName();
    final transmitting = widget.services.cat.radio1IsTransmitting || widget.services.cat.pttKeys.held.value;
    final radioB = _radioBSignature();
    if (radioB != _radioB) setState(() => _radioB = radioB);
    final hasKeyer = widget.services.cat.hasKeyer;
    if (hasKeyer != _hasKeyer) setState(() => _hasKeyer = hasKeyer);
    if (has != _hasConfiguredRadio || connected != _radioConnected || name != _radioName || transmitting != _radioTransmitting) {
      setState(() {
        _hasConfiguredRadio = has;
        _radioConnected = connected;
        _radioName = name;
        _radioTransmitting = transmitting;
      });
    }
  }

  /// A tap on a row: selects it, or deselects it if it was already the one.
  /// Selecting leaves the keyboard in the callsign field, where the walk keys
  /// then step through the list — not on a phone with no physical keyboard,
  /// where focusing it would pop the on-screen one.
  void _handleSelectQso(Qso qso) {
    final selecting = _selectedQso?.uuid != qso.uuid;
    setState(() => _selectedQso = selecting ? qso : null);
    if (!selecting || (isMobilePlatform && !hardwareKeyboardAttached.value)) return;
    // Onto or off a locked row, the fields lock or unlock only once they
    // rebuild: a request now goes to a disabled field, which ignores it.
    if (qso.deleted || _controller.isFieldsLocked) {
      _focusFieldsAfterLoad(call: true);
    } else {
      _controller.focusCall();
    }
  }

  void _handleControlsSettingsChanged(List<String> order, Set<String> hidden) {
    setState(() {
      _controlOrder = order;
      _hiddenControls = hidden;
    });
    widget.services.settings.setSecondaryControlsOrderFor(widget.scope, order);
    widget.services.settings.setHiddenSecondaryControlsFor(widget.scope, hidden);
  }

  /// The call-info panel's line-1 location string, against THIS operation
  /// and this device's own units — see [callLocationLine], which the peer
  /// positions panel composes the same line with.
  String? _callLocationLine(BuildContext context, Map<String, dynamic> guess) => callLocationLine(
    context,
    guess,
    ourLocation: widget.operation.location,
    miles: widget.services.settings.distanceUnits == DistanceUnits.miles,
    showBearing: widget.services.settings.showBearing,
    showReverseBearing: widget.services.settings.showReverseBearing,
    ourEntityPrefix: widget.ourEntityPrefix,
  );

  /// The typed call's chasing verdicts: what working it from this station
  /// would claim. Null where chasing does not show, or when judging fails —
  /// the pills then carry scoring's notices alone rather than none.
  Future<List<ChaseJudgement>?> _judgeTypedCall(Map<String, dynamic> qso) async {
    final chase = widget.services.chase;
    if (widget.scope != LoggingScope.chase && !chase.enabled) return null;
    try {
      final judged = await chase.judge({
        'call': {
          ...qso,
          'our': withPlaceFrom({...?asQsonMap(qso['our']), 'call': widget.operation.stationCalls.firstOrNull ?? ''}, widget.operation.data),
        },
      });
      return judged['call'] ?? const [];
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'chase:judgeCall');
      return null;
    }
  }

  /// [scored] with [judgements] folded in, as a spot's are on the board
  /// ([ChaseService.withNotices]).
  Map<String, dynamic>? _withChaseNotices(Map<String, dynamic>? scored, List<ChaseJudgement>? judgements) {
    if (judgements == null) return scored;
    List<String> keys(String side) => ((scored?[side] as List?) ?? const []).whereType<String>().toList();
    final merged = widget.services.chase.withNotices(
      scored == null ? null : (notices: keys('notices'), alerts: keys('alerts')),
      judgements,
      chasing: widget.scope == LoggingScope.chase,
    );
    return {...?scored, 'notices': merged.notices, 'alerts': merged.alerts};
  }

  /// One set of logging controls — the panel's only one, or under SO2R
  /// [so2r]'s set (docs/design/logging-fields.md § SO2R).
  Widget _buildControls(BuildContext context, OperationLifecycleSpec? lifecycle, {So2rSet? so2r}) {
    final radio = so2r?.radio ?? 'A';
    final editingHere = so2r == null || _editingSet == radio;
    // The set the keyboard is in speaks for the panel: its draft and call
    // info are what the Info pane and the peers see.
    final active = so2r == null || _so2rLink.active == radio;
    final suggestion = _suggestions[radio] ?? (qso: null, tentative: false, settled: 0);
    return LoggingControls(
      key: ValueKey('set-$radio'),
      so2r: so2r,
      log: LogHooks(
        operation: widget.operation,
        qsosRepository: widget.services.qsos,
        lifecycle: lifecycle,
        qsos: widget.qsos,
        decorateQsoBeforeSave: (qso, seg) {
          final stamped = qsoWithOperator(
            _withStyle(_withStationInfo(so2r == null ? qso : _withSo2rRadio(qso, so2r.radio), radio: radio), radio),
            widget.operation,
            segment: seg,
          );
          return widget.services.extensions.decorateQsoBeforeSave(widget.stampQso?.call(stamped) ?? stamped, seg, operationUuid: widget.operation.uuid);
        },
        onWriteError: (error, stack, {required context, required told}) => ErrorReportingService.report(error, stack, context: context, told: told),
        operationsRepository: widget.services.operations,
        member: _member,
        serialNumbers: widget.serialNumbers ?? (so2r == null ? null : _setSerials.forSet(radio)),
        onLogged: (qso) {
          // Event rows (NOTE/TODO/SOLAR/WEATHER annotations, operation
          // start/break/end) also arrive here via the command `addQso`
          // action — they're not contacts and must not count as QSOs.
          // _selectedQso is still set here for a save-of-edit; it only
          // clears below — that's what tells the two events apart.
          // Under SO2R the other set may be the one editing: this set's log is
          // then a new contact, and the edit stays loaded where it is.
          if (!qso.isEvent) {
            widget.services.track(editingHere && _selectedQso != null ? 'qso_edited' : 'qso_added', _qsoTrackProps(qso));
          }
          final contact = !qso.isEvent && !(editingHere && _selectedQso != null);
          if (contact || editingHere) {
            setState(() {
              if (contact) _loggedAtMillis = nowMillis();
              if (editingHere) _selectedQso = null;
            });
          }
          widget.onQsoLogged?.call();
        },
        onQsoDeleted: (qso) {
          if (!qso.isEvent) widget.services.track('qso_deleted', _qsoTrackProps(qso));
        },
        onQsoUndeleted: (qso) {
          if (!qso.isEvent) widget.services.track('qso_undeleted', _qsoTrackProps(qso));
        },
        // A comma-separated call list logs several QSOs at
        // once — one rescore for the whole batch, not one per call.
        onCallListLogged: () => widget.services.scoring.rescoreOperation(widget.operation),
      ),
      session: LoggingSession(
        controller: so2r?.radio == 'B' ? _loggingControllerB : _loggingController,
        // Only with CAT: the strip reads CatService.cwProgress, which
        // nothing writes without a keyer-capable radio.
        // Escape stops every message, chain and repeat before it closes
        // or cancels anything — see LoggingSession.escapeClaimed. The
        // stop itself is OperationView's key handler's, which runs first.
        escapeClaimed: () => widget.services.cat.escapeStoppedKeying,
        // A call typed over a CQ stops it — see CatService.stopMessageOne.
        // Under SO2R only that set's radio's: a call typed on the other
        // radio's set is the operator working it while this one CQs.
        onCallTyped: widget.services.cat.keyer(radio).stopMessageOne,
        enterSends: () => _enterSends(radio),
        onEsmFacts: _esmEnabled ? (facts) => _esmFacts[radio]!.value = facts : null,
        editingQso: editingHere ? _selectedQso : null,
        suggestedQso: suggestion.qso,
        logRequest: _logRequests[radio],
        draftPatch: _draftPatches[radio],
        draftSuggestions: _draftSuggestions.sets[radio],
        confirmLogOverwrite: widget.confirmLogOverwrite,
        onLogRequestHeld: widget.onLogRequestHeld,
        suggestedQsoIsTentative: suggestion.tentative,
        suggestionSettledSerial: suggestion.settled,
        onCallEdited: widget.onCallEdited,
        onEditCanceled: () {
          setState(() => _selectedQso = null);
          // A restored row unloads with the keyboard still on the list, where
          // nothing loaded leaves the walk keys nothing to step from.
          if (_lockedWalkFocus.hasPrimaryFocus) _focusFieldsAfterLoad();
        },
        onNavigateToQsoList: _handleNavigateToQsoList,
        onWalkQsoList: _walkFromField,
        onQsoChanged: active
            ? switch (widget.onKeyingDraftChanged) {
                final publish? when _hasKeyer => (qso) => publish(radio, qso),
                _ => widget.onQsoChanged,
              }
            : null,
        onPeerDraftChanged: active ? widget.onPeerDraftChanged : null,
        // Every set's: each works its own station.
        onDraftSpot: (key, qso) => updateLocalSpot(
          widget.services.spots,
          key,
          qso,
          enabled: SpottingSettings.localSpots(widget.services.settings),
          live: _setIsLive(radio),
          running: widget.services.cat.trackedStyleOf(radio) == OperatingStyle.run,
        ),
        onBandTag: (text, at) => putBandTag(widget.services.spots, text, at, enabled: SpottingSettings.localSpots(widget.services.settings)),
        onClearLocalSpots: (at) => clearLocalSpotsAt(widget.services.spots, at),
      ),
      radio: radio == 'B'
          ? _radioBHookup(context)
          : RadioHookup(
              enabledBands: _enabledBands,
              enabledModes: _enabledModes,
              radioService: widget.services.radio,
              // Same object, as a Listenable — so the Radio control follows a connected rig (CAT)
              // instead of only reading the VFO when it seeds; under SO2R, its vfoA alone. See RadioHookup.radioUpdates.
              radioUpdates: so2r == null ? widget.services.radio : _vfoUpdates['A'],
              hasConfiguredRadio: _hasConfiguredRadio,
              radioConnected: _radioConnected,
              radioTransmitting: so2r == null ? _radioTransmitting : _so2rTransmitting.value.a,
              readStatus: () => (
                connected: widget.services.radio1IsLive,
                transmitting: so2r == null
                    ? widget.services.cat.radio1IsTransmitting || widget.services.cat.pttKeys.held.value
                    : widget.services.cat.isTransmitting('A'),
              ),
              // Offered with no radio configured too: the dialog is where
              // one gets configured.
              onOpenStationConfig: () => _openStationConfigDialog(context),
              onConnectRadio: _hasConfiguredRadio ? radio1ConnectAction(widget.services.cat, connected: _radioConnected) : null,
              radioName: _radioName,
              ourItuRegion: widget.ourItuRegion,
              ourCountryCode: widget.ourCountryCode,
              trackingPower: _trackingPower,
            ),
      lookups: LookupHooks(
        // Call notes carry socials and URLs, styled as links; this makes
        // them open.
        onOpenLink: openExternalUrl,
        lookup: widget.services.extensions.lookupCall,
        settleLookup: widget.services.extensions.resolveCallInfo,
        enqueueLookup: widget.services.lookupQueue.enqueue,
        settleSaved: widget.services.lookupQueue.settle,
        // force: false — unlike the explicit "Lookup all QSOs" action, a SEED
        // batch shouldn't force-refresh a QSO that (somehow) already carries real online lookup data.
        enqueueAllLookups: (qsos) => widget.services.lookupQueue.enqueueAll(qsos, force: false),
        operationStatsLines: operationStatsLinesFor(context, lifecycle),
        callLocationLine: (guess) => _callLocationLine(context, guess),
        // Wrapped rather than torn off, to inject the activities this
        // operation has hunted — an operation that activates nothing names
        // no activity on its own refs, so without this the pills fall back
        // to the core dupe rule and call a station worked at another park a
        // plain duplicate (docs/design/activities.md §4).
        scoreQso: ({required operation, required qso, excludeUuid, segments}) async {
          // The last rescore's checkpoints, when the log this panel holds
          // is exactly what they folded plus appended contacts — so the
          // pills resume from a cached sheet instead of re-folding a
          // long log on every keystroke (liveResumeFor says when).
          final (:hold, :resume) = await widget.services.scoring.liveResumeAfterPasses(widget.operation, widget.qsos, excludeUuid: excludeUuid);
          // Judged alongside the scoring, not after it: each is a crossing
          // into the runtime, and the pills wait for both.
          final judging = _judgeTypedCall(qso);
          if (hold) return _withChaseNotices(null, await judging);
          final scored = await widget.services.extensions.scoreQso(
            operation: operation,
            qso: qso,
            excludeUuid: excludeUuid,
            segments: segments,
            huntedRefTypes: ((widget.operation.localData['huntedRefTypes'] as List?) ?? const []).whereType<String>().toSet(),
            resume: resume,
          );
          return _withChaseNotices(scored, await judging);
        },
        // A held score asks again once the pass it held for has ended; one
        // that was answered resumes from the new end in a millisecond or two.
        rescoreRequests: widget.services.scoring.passesEnded,
        scoreNoticeLabel: (key) => scoreNoticeLabel(context, key, programs: widget.services.chase.programs),
        workedBefore: (call, {excludingQsoUuid}) => widget.services.qsos.historyStartTimesForCall(call, excludingUuid: excludingQsoUuid),
        workedBeforeLabel: (times) => workedBeforeLabel(context, times),
        onCallInfoChanged: active ? widget.onCallInfoChanged : null,
        onCallInfoTap: widget.onCallInfoTap,
        // The exact call: the trailing period is the Find bar's "this whole
        // callsign", so K1AB's history doesn't list K1ABC's contacts too.
        onFindCall: (call) => _openFind(query: '$call.', focus: false),
        onOperationInfoTap: widget.onOperationInfoTap,
        onMissingRadioState: (missing) => _postMissingRadio(radio, missing),
      ),
      activities: ActivityHooks(
        activityControls: _controlsOf(radio),
        refreshActivityControls: (qso) => widget.services.extensions
            .loggingControls(operationPayloadFor(widget.operation), qso: _withStyle(qso, radio))
            .then((result) => result.loadFailed ? null : result.controls),
        decorateRef: widget.services.extensions.decorateRef,
      ),
      commands: CommandHooks(
        interpretCommand: widget.services.extensions.interpretCommand,
        interpretationUpdates: widget.services.extensions.commandInterpretationUpdates,
        onCommandMessageChanged: (message) {
          if (_so2rLink.active == radio) widget.onCommandMessageChanged?.call(message);
        },
        onCommandAction: _withSwap(_onCommandAction),
        // Lets the ⌘K dialog apply a command to this panel — see
        // HaLoServices.currentCommandDispatch. Attached to this
        // operation's own stack entry, so a disposing panel can't detach a
        // still-live one's dispatcher.
        onDispatcherChanged: (dispatch) {
          _dispatchers[radio] = dispatch;
          _publishDispatch();
        },
      ),
      strip: ControlStripSettings(
        infoAreaFooter: _fyiArea(radio, editingHere: editingHere, keyer: _hasKeyer),
        controlOrder: _controlOrder,
        hiddenControlKeys: _hiddenControls,
        spottingAfterReferences: widget.scope == LoggingScope.chase,
        hostControls: [
          if (_hasKeyer && radio == 'A')
            keyerHostControl(
              services: widget.services,
              superMode: widget.keyingSuperMode,
              radio: widget.onKeyingDraftChanged == null ? null : (_so2r ? _so2rLink.active : 'A'),
              onSendMessage: widget.onSendCwMessage,
              templateContext: widget.cwTemplateContext,
              enterSends: _esmEnabled && widget.onEnterSends != null,
              esmFacts: _esmFacts,
            ),
        ],
        onControlsSettingsChanged: _handleControlsSettingsChanged,
      ),
      spotting: SpottingSettings.hooks(
        _spottingSettings,
        suggestSpotSources: widget.services.extensions.suggestSpotSources,
        // The profile's operator as the spotter, for a QSO with no call of
        // its own to spot from (POTA's `our.call ?? spotterCall`).
        sendSpot: ({required sources, required operation, qso, freq, mode, comment, spotterCall}) {
          if (qso == null) widget.services.cat.operatingStyle.selfSpotted(radio, comment: comment, freq: freq);
          return widget.services.extensions.sendSpot(
            sources: sources,
            operation: operation,
            qso: qso,
            freq: freq,
            mode: mode,
            comment: comment,
            spotterCall: spotterCall ?? widget.services.settings.activeProfile.operatorCall,
          );
        },
        onOpenSettings: () => showSettingsForTarget(context, services: widget.services, target: 'spotting', title: t.settings.spotting.title),
        onRespotDue: (due) => _respotCountdown.due(radio, due),
      ),
      prefs: LoggingPreferences(
        // Leftie Mode is a one-handed-phone layout; a desktop or web session
        // carrying a stored `true` (restored from a phone) has no toggle to
        // clear it, so the platform gates the layout, not just the setting.
        leftieMode: isMobilePlatform && _leftieMode,
        showRSTFields: widget.showRSTFields,
        showStateField: widget.showStateField,
        showGridField: widget.showGridField,
        showOptionalFields: widget.showOptionalFields,
        includeOurExchange: widget.includeOurExchange,
        defaultReport: widget.defaultReport,
        defaultReportCW: widget.defaultReportCW,
        defaultReportFT8: widget.defaultReportFT8,
        switchSentRcvd: _theirsFirst(radio),
        autoAdvanceFields: widget.autoAdvanceFields,
        keyboardAccessory: widget.services.keyboardAccessory,
        showNumbersRow: _showNumbersRow,
        showExtraInNumbersRow: _showExtraInNumbersRow,
        vibrateNumbersRow: _vibrateNumbersRow,
        // What the save path would stamp on a contact that names neither
        // — the pane offers them as placeholders, not as values.
        defaultOperatorCall: operatorCallFor(widget.operation),
        defaultPosition: multiIdentifierFor(widget.operation),
        showPositionField: operationHasPositions(widget.operation),
        aboveLog: widget.controlsAboveLog,
      ),
      manualTime: ManualTimeHooks(
        startAtMillis: _storedManualTime,
        onChanged: (millis) {
          // Compared first: every write rebuilds the Operation View.
          if (_storedManualTime == millis) return;
          _storedManualTime = millis;
          unawaited(widget.services.operations.updateLocalData(widget.operation.uuid, {_manualTimeKey: millis}));
        },
        increment: _manualTimeIncrement,
        onIncrementChanged: (increment) => unawaited(widget.services.settings.setManualTimeIncrement(increment)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedQso?.uuid != _reportedSelection) {
      _reportedSelection = _selectedQso?.uuid;
      final selection = _reportedSelection;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onSelectionChanged?.call(selection);
      });
    }
    // Built once and read twice — the entry row and the stats line ask the same question, and two
    // calls could answer it either side of a minute boundary. None when chasing: no operation of its own.
    final lifecycle = widget.scope == LoggingScope.chase
        ? null
        : operationLifecycleSpec(context, widget.services, widget.operation, loggedAtMillis: _loggedAtMillis, quiet: _member?.atLeast('manage') ?? true);
    // Cached by `ScoringService.rescoreOperation` into `Operation.localData`
    // (never synced — DESIGN.md §4); absent until the first rescore lands.
    final scoring = widget.operation.localData['scoring'] as Map<String, dynamic>?;
    // Keyed by scorer, so this folds every
    // active scorer's sections into one day-keyed list (see
    // app/lib/tools/scoring_summaries.dart).
    final daySections = mergedDaySections(scoring);
    final shown = _shown;
    final filtering = !identical(shown.qsos, widget.qsos);
    final others = _shownOtherQsos;
    final findStrings = context.t.qsoList.find;
    final othersCount = formatNumber(others.length);
    final list = QsoList(
      qsos: shown.qsos,
      log: filtering ? widget.qsos : null,
      highlightedUuid: shown.target?.uuid,
      noQsosLabel: !filtering
          ? context.t.qsoList.empty
          : others.isEmpty
          ? findStrings.noMatches
          : (widget.scope == LoggingScope.chase ? findStrings.noPeriodQsos : findStrings.noOperationQsos),
      // The warning is about an empty log, and a filter that matches nothing
      // is not one.
      needsBandOrMode: !filtering && _needsBandOrMode,
      bandOrModeWarningLabel: context.t.qsoList.bandOrModeWarning,
      selectedUuid: _selectedQso?.uuid,
      onSelect: _handleSelectQso,
      onTapDayHeader: widget.onOperationInfoTap,
      showRSTFields: widget.showRSTFields,
      switchSentRcvd: widget.fieldOrder == LoggingFieldOrder.theirsFirst,
      showQsoNumbers: widget.showQsoNumbers,
      activityControls: widget.loggingControls,
      ourEntityPrefix: widget.ourEntityPrefix,
      dxFlags: widget.dxFlags,
      daySections: daySections,
      newestFirst: widget.controlsAboveLog,
      otherQsos: others,
      // Chasing has no operation for the others to be outside of.
      otherQsosLabel: widget.scope == LoggingScope.chase
          ? (others.length == 1 ? findStrings.pastQsosOne : findStrings.pastQsosOther(count: othersCount))
          : (others.length == 1 ? findStrings.outsideQsosOne : findStrings.outsideQsosOther(count: othersCount)),
    );

    // Escape deselecting a QSO regardless of what has focus (e.g. the QSO
    // was selected via a list tap, which never focuses anything inside
    // LoggingControls). LoggingControls' own key handler, closer to the
    // compose form's fields, has Escape first whenever focus IS there
    // (discard-typed-changes), and this one leaves alone what it passed on.
    final listBox = KeyedSubtree(
      key: _listBoxKey,
      child: Focus(
        focusNode: _lockedWalkFocus,
        skipTraversal: true,
        onKeyEvent: _onLockedWalkKey,
        child: LazyQsoList(
          // Only worth deferring a large log's expensive first build —
          // a short one (including a brand-new, empty operation) is
          // cheap enough that showing it immediately, empty-state
          // message and all, beats replacing it with a spinner first.
          // A field on the SAME widget type, not a ternary between two
          // different ones at this tree slot: logging (or deleting) a
          // QSO can cross the threshold while the panel is open, and a
          // changed runtimeType here would discard and remount
          // _QsoListState — silently throwing an operator's scroll
          // position and jumping back to the bottom mid-review.
          largeEnough: widget.qsos.length >= lazyQsoListThreshold,
          child: list,
        ),
      ),
    );
    final listPane = Expanded(
      child: Column(
        children: [
          // At the top of the list whichever way up the panel is drawn: it
          // is the list's bar, not one of the panel's rungs.
          if (_findOpen)
            LogFindBar(
              controller: _findController,
              focusNode: _findFocus,
              onChanged: _findTyped,
              onSubmitted: _findSubmitted,
              onClose: _closeFind,
              onWalk: _walkFromFind,
              escapeClaimed: () => widget.services.cat.escapeStoppedKeying,
              result: _findResult(context, shown),
            ),
          Expanded(child: listBox),
        ],
      ),
    );
    // One tree either way: turning SO2R on or off keeps set A mounted, where
    // a remount's dispose detaches what the new set A has just attached.
    final controls = ListenableBuilder(
      listenable: _so2rPills,
      builder: (context, _) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!_so2r) _buildControls(context, lifecycle),
          if (_so2r)
            for (final radio in widget.controlsAboveLog ? const ['B', 'A'] : const ['A', 'B']) _buildControls(context, lifecycle, so2r: _so2rSet(radio)),
        ],
      ),
    );
    // Not a CallbackShortcuts, which claims Escape whether or not anything
    // happened: one with nothing to deselect goes on, to a full-size card.
    final panel = Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) {
        if (!const SingleActivator(LogicalKeyboardKey.escape).accepts(event, HardwareKeyboard.instance)) return KeyEventResult.ignored;
        if (_escapeFromLoggingField()) return KeyEventResult.ignored;
        return _handlePanelEscape() ? KeyEventResult.handled : KeyEventResult.ignored;
      },
      child: Column(children: widget.controlsAboveLog ? [controls, listPane] : [listPane, controls]),
    );

    // LoggingControls' modifier chords, for the same reason as Escape above:
    // with a delete staged its fields are disabled, so the keyboard is in the
    // list (or nowhere) exactly when Cmd/Ctrl+Z has something to take back.
    return Focus(canRequestFocus: false, skipTraversal: true, onKeyEvent: (node, event) => _controller.handleChord(event), child: panel);
  }

  /// The qso_* events' shared properties — same two app-polo sends: the
  /// contact's DXCC prefix and the ref types on the QSO. Never the callsign
  /// or any other identifying detail.
  Map<String, Object?> _qsoTrackProps(Qso qso) => {'their_prefix': qso.theirEntityPrefix, 'refs': qso.refs.map((r) => r['type']).join(',')};
}

/// Where the operation keeps manual time entry's clock — device-local, like
/// the rest of `localData`: it describes this operator's session at the
/// keyboard, not the log.
const _manualTimeKey = 'manualTimeMillis';

/// What the logging panel's QSO list shows under a find — see
/// `_LoggingPanelState._shown`.
class _LogFindView {
  final List<Qso> source;
  final LogFindQuery? query;

  /// [source] itself, unless a callsign find narrows it to its matches.
  final List<Qso> qsos;

  /// The contact a number find names, when the log has one by that number.
  final Qso? target;

  const _LogFindView._(this.source, this.query, this.qsos, {this.target});

  factory _LogFindView.of(List<Qso> source, LogFindQuery? query) {
    if (query == null) return _LogFindView._(source, query, source);
    if (query.number case final number?) {
      final all = qsoListNumbers(source);
      for (var i = 0; i < source.length; i++) {
        if (source[i].isRealContact && all[i] == number) return _LogFindView._(source, query, source, target: source[i]);
      }
      return _LogFindView._(source, query, source);
    }
    final qsos = [
      for (final qso in source)
        if (!qso.isEvent && query.matchesCall(qso.theirCall)) qso,
    ];
    return _LogFindView._(source, query, qsos);
  }
}
