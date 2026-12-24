// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The catalog of panels a customizable view can hold (docs/design/layouts.md).
// Two sources, one list: the app registers its NATIVE panels here, and every
// extension `panel` hook contributes its own (docs/extensions/hooks.md).
//
// This service owns panel IDENTITY — id, title, description, icon, preview,
// what a panel re-renders on, and where its settings live. It deliberately
// owns no widgets: a native panel's widget stays with the view that builds
// it, and an extension panel's content is a document this service fetches
// and `PanelContentView` draws. That split is what lets the Layout Setup
// sheet list panels it has no way to build.

import 'dart:async';

import 'package:collection/collection.dart' show DeepCollectionEquality;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:halo_core/halo_core.dart' show Operation, Qso, QsoLog, operatorCallFor;
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:halo_widgets/halo_widgets.dart' show WallClock;

import 'error_reporting_service.dart';
import 'panel_content_budgets.dart';
import 'panel_menu.dart';

/// An operation as a hook sees it — what a panel's `render` and the
/// `template` hook (a CW message about to be keyed) are handed, so
/// `{{ op.station }}` means the same on both.
Map<String, dynamic> operationHookArgs(Operation operation) => {
  ...operation.data,
  'uuid': operation.uuid,
  // RESOLVED, as `operationQsonFor` sends it: with a position set the
  // operator lives in that position's slot, and only this side knows which
  // seat this device is in. It replaces whatever `operatorCall` the data holds.
  'operatorCall': operatorCallFor(operation),
  // Row COLUMNS, not QSON — `qsonPayloadFor`'s shape carries neither,
  // and a panel is the surface that most wants to say when the
  // operation ran. Without them a template naming the operation's
  // date has nothing to name (see the SDK's `opValues`).
  if (operation.startAtMillisMin != null) 'startAtMillisMin': operation.startAtMillisMin,
  if (operation.startAtMillisMax != null) 'startAtMillisMax': operation.startAtMillisMax,
};

/// What a panel renders against, gathered by the view — and what an assistant
/// is fed (`AssistantService`), so the two wake on the same changes. Compared field by
/// field to decide whether a rebuild is worth a render — the view rebuilds
/// for reasons no panel cares about.
@immutable
class PanelRenderContext {
  /// Null on a view that has no operation open — Home. A panel whose template
  /// names the operation renders that part empty there rather than the view
  /// refusing to place it: the dashboard panels (clock, weather, solar) are
  /// exactly the ones an operator wants on Home, and none of them ask.
  final Operation? operation;
  final Map<String, dynamic>? qso;
  final int qsoCount;

  /// The log as the view holds it: the list its log stream last emitted.
  /// Without it a panel hears only changes to [qsoCount], so an edited time
  /// or operator never reaches one that keeps what it read. See [_logChanged]
  /// for what counts as a change.
  final List<Qso>? log;

  /// Bumped by the view when spots refresh or a lookup resolves — signals
  /// that carry no value of their own into the render args.
  final int spotsRevision;
  final int lookupRevision;

  /// Bumped when an antenna switch's routing or a rotator's target changes
  /// (`equipmentSignature`), never for a heading reading.
  final int equipmentRevision;

  /// Bumped when the claims table changes: a contact taken in or a claim
  /// upgraded, after the log change that caused it.
  final int checklistRevision;

  const PanelRenderContext({
    this.operation,
    this.qso,
    this.qsoCount = 0,
    this.log,
    this.spotsRevision = 0,
    this.lookupRevision = 0,
    this.equipmentRevision = 0,
    this.checklistRevision = 0,
  });

  /// The triggers that fired between [previous] and this — empty means
  /// nothing this panel could have asked for actually changed.
  Set<String> changesFrom(PanelRenderContext previous) => {
    if (_operationChanged(operation, previous.operation)) 'operation',
    if (qso != previous.qso) 'qso',
    if (qsoCount != previous.qsoCount || _logChanged(log, previous.log) || _timesChanged(operation, previous.operation)) 'qsoLogged',
    if (spotsRevision != previous.spotsRevision) 'spots',
    if (lookupRevision != previous.lookupRevision) 'lookup',
    if (equipmentRevision != previous.equipmentRevision) 'equipment',
    if (checklistRevision != previous.checklistRevision) 'checklist',
  };

  /// Whether what [operationHookArgs] sends moved, apart from the contacts'
  /// times, which `qsoLogged` carries. Compared by content: every read of the
  /// row builds a new map, and the row is read again around each contact
  /// logged, as its count and times move, so by identity `operation` would
  /// fire with every contact. Compared as sent, so a value from outside
  /// `data` counts too — `operatorCall`, whose seat a POSITION change moves
  /// without writing anything else.
  static bool _operationChanged(Operation? operation, Operation? previous) {
    if (identical(operation, previous)) return false;
    if (operation == null || previous == null) return true;
    Map<String, dynamic> sent(Operation operation) => operationHookArgs(operation)..removeWhere((key, _) => _timeKeys.contains(key));
    return !const DeepCollectionEquality().equals(sent(operation), sent(previous));
  }

  static const _timeKeys = {'startAtMillisMin', 'startAtMillisMax'};

  /// Whether the operation's first and last contact times moved: what a
  /// contact logged changes on the operation, so `qsoLogged` carries it. The
  /// row and the log come on separate streams; without this, a log that
  /// arrives first fires `qsoLogged` while the old times are still held, and
  /// the row arriving after fires nothing.
  static bool _timesChanged(Operation? operation, Operation? previous) =>
      operation?.uuid == previous?.uuid &&
      (operation?.startAtMillisMin != previous?.startAtMillisMin || operation?.startAtMillisMax != previous?.startAtMillisMax);

  /// Whether the log moved between [previous] and [log]. The stream emits a
  /// new list for every write to the operation's rows — a contact logged,
  /// edited, deleted or merged in, but also each rescore caching its
  /// verdicts, which changes nothing a panel reads and would re-render every
  /// `qsoLogged` panel once more per contact. The digest moves only when a
  /// contact's stamp moves or a contact comes or goes, so it tells the two
  /// apart; where it cannot vouch for a row (one with no stamp), any new list
  /// counts.
  static bool _logChanged(List<Qso>? log, List<Qso>? previous) {
    if (identical(log, previous)) return false;
    if (log is QsoLog && previous is QsoLog && log.unstamped == 0 && previous.unstamped == 0) {
      return log.length != previous.length || log.digest != previous.digest;
    }
    return true;
  }
}

/// Where a panel comes from, which decides how the view gets its content.
enum PanelSource { native, extension }

/// The root views that host a dock, and so the values a native panel's
/// [PanelDefinition.views] is drawn from.
///
/// These reach settings storage indirectly — a view's [LayoutKeys] entries are
/// spelled with the same words — so they are as stable as a panel id.
abstract final class PanelViews {
  static const home = 'home';
  static const operation = 'operation';
  static const logs = 'logs';
  static const chase = 'chase';
}

class PanelDefinition {
  /// Stable across releases — it is persisted inside saved layouts, so
  /// changing one drops that panel out of every arrangement holding it.
  /// Extension panels are namespaced `ext:<hookKey>:<panelKey>`, which is
  /// also what keeps two extensions from colliding on a plain key.
  final String id;
  final String title;
  final String? description;
  final String? icon;

  /// An SVG document or a `data:` URI — never a URL. The sheet that shows
  /// it has to render offline, and a remote preview would be a fetch (and a
  /// beacon) fired by merely opening the panel list.
  final String? preview;

  final PanelSource source;

  /// Extension panels only: what routes calls back to the registering hook,
  /// and the panel's own key within it.
  final String? hookKey;
  final String? panelKey;

  /// Extension panels only: the extension whose hook registered it, by the
  /// runtime's own record — the one whose `host.updateScene` may change what
  /// its placements show. A panel hook's key says nothing of whose it is.
  final String? extensionKey;

  /// What this panel asks to be re-rendered on ('operation', 'qso',
  /// 'qsoLogged', 'lookup', 'spots', `tick:<seconds>`). Empty means "render
  /// once" — right for static reference material, and the default, so a
  /// panel that says nothing about triggers costs nothing per keystroke.
  final List<String> triggers;

  /// The panel's declarative config fields, in the settings-panel field
  /// schema. Empty when the panel has nothing to configure — which is what
  /// decides whether a settings control appears next to it at all.
  final List<Map<String, dynamic>> formFields;

  /// Every field that holds a value, a `row`'s members among them: what the
  /// panel's config is read, saved and forgotten by. [formFields] is what is
  /// drawn, rows and headers included.
  List<Map<String, dynamic>> get configFields {
    final fields = formValueFields;
    final named = {for (final field in fields) field['key']};
    return [
      ...fields,
      for (final key in configKeys)
        if (!named.contains(key)) {'type': 'field', 'fieldType': 'text', 'key': key},
    ];
  }

  /// The fields of [formFields] that hold a value: what the descriptor's own form shows, and so the
  /// only keys its Save may write. A [configKeys] key is not among them, and a Save that wrote one
  /// would clear what the placement's own form or an event answer keeps there.
  List<Map<String, dynamic>> get formValueFields => [
    for (final element in formFields)
      for (final field in element['type'] == 'row' ? (element['elements'] as List?) ?? const [] : [element])
        if (field is Map && field['key'] is String) field.cast<String, dynamic>(),
  ];

  /// Keys kept in each placement's config beyond [formFields]', with no row
  /// of their own (`PanelDescriptor.config`): what a placement's own form and
  /// an event's `config` answer write.
  final List<String> configKeys;

  /// What a placement's config starts with, copied in the first time it is
  /// read with none of these keys stored ([PanelService.configFor]).
  final Map<String, dynamic> initialConfig;

  /// The config key a pane's menu exports as a file, and the file's
  /// extension (`PanelDescriptor.file`).
  final ({String key, String extension})? file;

  /// Native panels whose settings are assembled from declared settings
  /// targeting them (the logging panel's tune dialog), rather than from a
  /// form of their own.
  final String? settingsTarget;

  /// Whether an arrangement may hold more than one of this panel. Off by
  /// default: most panels are one thing, and two copies of a map or a spot
  /// list would be a mistake to offer. A panel whose content is the
  /// operator's own — a note, a scratchpad — is the case this exists for.
  ///
  /// Each placement gets its own [id] (see [instanceIdFor]), and because
  /// panel config is stored under the panel id, each instance's values are
  /// separately persisted without any storage code of their own.
  final bool multiple;

  /// Which root views may offer this panel (see [PanelViews]).
  ///
  /// Empty means opposite things by [source], and deliberately so — each
  /// direction is the SAFE one for that kind of panel:
  ///
  /// - **Extension**: every view. An extension knows nothing about our views,
  ///   and a dashboard panel is as much at home beside the operation list as
  ///   beside the logging controls.
  /// - **Native**: no view at all. Ours are built out of one view's own state,
  ///   so a native panel that names no view is a registration someone forgot
  ///   to finish. Failing CLOSED makes the expensive mistake impossible: the
  ///   other view can never offer a pane it has no widget for, which would
  ///   land the operator a permanently broken pane whose tab reads like a real
  ///   panel. The cheap mistake is what is left — the panel is missing from
  ///   its own sheet, which whoever added it sees immediately.
  final Set<String> views;

  /// A minimum this panel's own content needs, beyond the dock's default
  /// floor (`dockMinPaneExtent` in halo_widgets) — a map, a table, anything
  /// that genuinely cannot use less. Null on either axis falls back to the
  /// default there.
  ///
  /// Native panels only for now: an extension panel's `panel` hook entry
  /// declares no minimum and always gets the default.
  final double? minWidth;
  final double? minHeight;

  /// Whether a double tap on the pane's title shows it full size
  /// (docs/design/layouts.md). On unless the panel says otherwise: an
  /// extension's descriptor `expandable: false`, for content that only
  /// spreads out over the room rather than using it.
  final bool expandable;

  /// Extension panels only: whether the hook hears where its placements
  /// stand (`onPlacement`). Only one that does is told: every pane mounted
  /// and moved would otherwise be a call into the engine nobody answers.
  final bool hearsPlacement;

  /// Extension panels only: the `key` of an integration its hook key
  /// registers ([integrationId]), whose switch for the operation and whose
  /// settings the pane's settings show after its own fields, and which its
  /// renders are told is on or not.
  final String? integration;

  /// The id the integration [integration] names goes by, or null.
  String? get integrationId => integration == null || hookKey == null ? null : 'integration:$hookKey:$integration';

  const PanelDefinition({
    required this.id,
    required this.title,
    this.description,
    this.icon,
    this.preview,
    required this.source,
    this.hookKey,
    this.panelKey,
    this.extensionKey,
    this.triggers = const [],
    this.formFields = const [],
    this.settingsTarget,
    this.multiple = false,
    this.views = const {},
    this.minWidth,
    this.minHeight,
    this.expandable = true,
    this.hearsPlacement = false,
    this.configKeys = const [],
    this.initialConfig = const {},
    this.file,
    this.integration,
  });

  /// Whether [view] may offer this panel — see [views] for why an empty set
  /// answers yes for an extension panel and no for a native one.
  bool availableIn(String view) => views.isEmpty ? source == PanelSource.extension : views.contains(view);

  bool get hasSettings => formFields.isNotEmpty || settingsTarget != null;

  /// This descriptor as one placement of itself. Only the id moves — the
  /// routing keys, the form and the triggers stay the descriptor's.
  PanelDefinition asInstance(String instanceId) => PanelDefinition(
    id: instanceId,
    title: title,
    description: description,
    icon: icon,
    preview: preview,
    source: source,
    hookKey: hookKey,
    panelKey: panelKey,
    extensionKey: extensionKey,
    triggers: triggers,
    formFields: formFields,
    settingsTarget: settingsTarget,
    multiple: multiple,
    views: views,
    minWidth: minWidth,
    minHeight: minHeight,
    expandable: expandable,
    hearsPlacement: hearsPlacement,
    configKeys: configKeys,
    initialConfig: initialConfig,
    file: file,
    integration: integration,
  );

  /// Value equality so a re-registration with identical content is a no-op:
  /// native panels are registered from `didChangeDependencies`, which runs
  /// far more often than their identity changes, and every notification is
  /// a rebuild of everything listening to the catalog.
  @override
  bool operator ==(Object other) =>
      other is PanelDefinition &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.icon == icon &&
      other.preview == preview &&
      other.source == source &&
      other.hookKey == hookKey &&
      other.panelKey == panelKey &&
      other.extensionKey == extensionKey &&
      other.settingsTarget == settingsTarget &&
      other.multiple == multiple &&
      setEquals(other.views, views) &&
      listEquals(other.triggers, triggers) &&
      _formFieldsEqual.equals(other.formFields, formFields) &&
      other.minWidth == minWidth &&
      other.minHeight == minHeight &&
      other.expandable == expandable &&
      listEquals(other.configKeys, configKeys) &&
      _formFieldsEqual.equals(other.initialConfig, initialConfig) &&
      other.file == file;

  @override
  int get hashCode => Object.hash(id, title, description, icon, preview, source, hookKey, panelKey, settingsTarget, minWidth, minHeight);

  /// A preview over its budget (panel_content_budgets.dart), or one that is
  /// not a string, is dropped with a line, and the row keeps its title: the
  /// operator choosing panels cannot fix an extension's artwork, and a row
  /// that vanished would read as a panel that does not exist.
  static String? _previewWithinBudget(Object? preview, {required String hookKey, required String panelKey}) {
    if (preview == null) return null;
    if (preview is! String) {
      debugPrint('[panels] "$hookKey:$panelKey" preview ignored: not a string');
      return null;
    }
    final refusal = panelPreviewRefusal(preview);
    if (refusal == null) return preview;
    debugPrint('[panels] "$hookKey:$panelKey" preview dropped: ${refusal.message}');
    return null;
  }

  /// Reads one entry of `getExtensionPanels`. Returns null for an entry
  /// missing what a panel cannot work without — an extension bug should
  /// cost that panel, not the whole catalog.
  static PanelDefinition? fromExtensionEntry(Map<String, dynamic> entry) {
    final hookKey = entry['hookKey'] as String?;
    final panelKey = entry['key'] as String?;
    final title = entry['title'] as String?;
    if (hookKey == null || panelKey == null || title == null) return null;
    // `#` separates a descriptor from one of its placements, so a key
    // containing one would be read as an instance of a shorter descriptor
    // that may not exist. Dropped with a line rather than sanitized: an id
    // is persisted inside saved layouts, and quietly rewriting one would
    // strand every arrangement already holding it.
    if (hookKey.contains('#') || panelKey.contains('#')) {
      debugPrint('[panels] ignoring "$hookKey:$panelKey": a panel key may not contain "#"');
      return null;
    }
    return PanelDefinition(
      id: extensionPanelId(hookKey: hookKey, panelKey: panelKey),
      title: title,
      description: entry['description'] as String?,
      icon: entry['icon'] as String?,
      preview: _previewWithinBudget(entry['preview'], hookKey: hookKey, panelKey: panelKey),
      source: PanelSource.extension,
      hookKey: hookKey,
      panelKey: panelKey,
      extensionKey: entry['extensionKey'] as String?,
      hearsPlacement: entry['hearsPlacement'] == true,
      triggers: [
        for (final t in (entry['on'] as List?) ?? const [])
          if (t is String && isKnownPanelTrigger(t))
            t
          else
            ...() {
              debugPrint('[panels] "$panelKey" asked for an unrecognized trigger ($t); it will never fire');
              return const <String>[];
            }(),
      ],
      formFields: [
        for (final f in (entry['form'] as List?) ?? const [])
          // A field with no key renders in the form and can never be saved
          // or handed back as `config`, so the operator would fill in a
          // control that does nothing. A header holds no value: every reader
          // of the fields skips what has no key.
          if (f is Map && f['type'] == 'row')
            {
              ...f.cast<String, dynamic>(),
              'elements': [
                for (final member in (f['elements'] as List?) ?? const [])
                  if (member is Map && member['key'] is String)
                    member.cast<String, dynamic>()
                  else
                    ...() {
                      debugPrint('[panels] dropping a config field with no key from a row in "$panelKey"');
                      return const <Map<String, dynamic>>[];
                    }(),
              ],
            }
          else if (f is Map && (f['key'] is String || f['type'] == 'header'))
            f.cast<String, dynamic>()
          else
            ...() {
              debugPrint('[panels] dropping a config field with no key from "$panelKey"');
              return const <Map<String, dynamic>>[];
            }(),
      ],
      multiple: entry['multiple'] == true,
      expandable: entry['expandable'] != false,
      configKeys: [
        for (final key in _list(entry['config']))
          if (key is String && key.isNotEmpty)
            key
          else
            ...() {
              debugPrint('[panels] "$panelKey" config names $key, which is not a key');
              return const <String>[];
            }(),
      ],
      initialConfig: _initialConfig(entry, panelKey),
      file: _file(entry, panelKey),
      integration: switch (entry['integration']) {
        final String key when key.isNotEmpty => key,
        null => null,
        final other => () {
          debugPrint('[panels] "$panelKey" names $other as its integration, which is not a key');
          return null;
        }(),
      },
    );
  }

  /// [raw] when it is a list: a descriptor's malformed field costs that field, not the catalog.
  static List<dynamic> _list(Object? raw) => raw is List ? raw : const [];

  /// Every config key [entry] declares: its form's fields, a row's members among them, and `config`.
  static Set<Object?> _declaredKeys(Map<String, dynamic> entry) => {
    for (final f in _list(entry['form']))
      if (f is Map) ...[
        f['key'],
        for (final m in _list(f['elements']))
          if (m is Map) m['key'],
      ],
    ..._list(entry['config']),
  };

  /// A descriptor's `initialConfig`, its keys those it declares: a value for
  /// any other could never be read back, nor forgotten with the placement.
  static Map<String, dynamic> _initialConfig(Map<String, dynamic> entry, String panelKey) {
    final raw = entry['initialConfig'];
    if (raw is! Map) return const {};
    final declared = _declaredKeys(entry);
    return {
      for (final MapEntry(:key, :value) in raw.entries)
        if (key is String && declared.contains(key))
          key: value
        else
          ...() {
            debugPrint('[panels] "$panelKey" initialConfig names "$key", which is neither a form field nor in `config`');
            return const <String, dynamic>{};
          }(),
    };
  }

  /// A descriptor's `file`, its key one it declares: any other would export an empty file.
  static ({String key, String extension})? _file(Map<String, dynamic> entry, String panelKey) {
    final raw = entry['file'];
    if (raw == null) return null;
    if (raw is Map &&
        raw['key'] is String &&
        _declaredKeys(entry).contains(raw['key']) &&
        raw['extension'] is String &&
        RegExp(r'^[a-z0-9]{1,16}$').hasMatch(raw['extension'] as String)) {
      return (key: raw['key'] as String, extension: raw['extension'] as String);
    }
    debugPrint('[panels] "$panelKey" file ignored: it is { key, extension }, the key a declared config key, the extension lowercase letters and digits');
    return null;
  }

  /// Deep, because a form's CONTENT is what a re-registration has to be
  /// judged on. A descriptor whose options are live — the Radio panel's list
  /// of configured radios, the label naming whichever one drives VFO A —
  /// rebuilds to the same field COUNT every time, so comparing lengths reads
  /// a changed picker as identical, [registerNative] no-ops, and the operator
  /// is left choosing from a list frozen at whenever the view first mounted.
  ///
  /// The cost is one walk of a handful of small maps per registration, which
  /// happens on `didChangeDependencies` and when a service that feeds a form
  /// notifies — not per build, and not per frame.
  static const _formFieldsEqual = DeepCollectionEquality();

  static String extensionPanelId({required String hookKey, required String panelKey}) => 'ext:$hookKey:$panelKey';

  /// The id of one PLACEMENT of a [multiple] panel — the descriptor's id
  /// with an instance suffix.
  ///
  /// `#` is deliberate, and [fromExtensionEntry] enforces that neither key
  /// contains one, so [descriptorIdOf] splits without ambiguity — and an id
  /// saved before instances existed parses as its own descriptor, which is
  /// what keeps every arrangement already on disk working.
  static String instanceIdFor(String descriptorId, int instance) => '$descriptorId#$instance';

  /// The id of the pane `host.showPanel` opens [descriptorId] in: a placement
  /// of its own, whose config is kept apart from every placed pane's.
  static String modalIdFor(String descriptorId) => '$descriptorId#modal';

  static bool isModalId(String id) => id.endsWith('#modal');

  /// The descriptor an id belongs to — itself, for a panel placed once.
  static String descriptorIdOf(String id) {
    final cut = id.indexOf('#');
    return cut < 0 ? id : id.substring(0, cut);
  }
}

/// The triggers the host actually fires, plus `tick:<seconds>`. A name
/// outside this set is accepted by the SDK's TypeScript types but would sit
/// in a descriptor doing nothing, so it is rejected at parse time WITH a
/// line in the console — a panel that renders once and never again is
/// otherwise indistinguishable from a panel that meant to.
const knownPanelTriggers = {'operation', 'qso', 'qsoLogged', 'lookup', 'spots', 'radio', 'equipment', 'checklist'};

bool isKnownPanelTrigger(String trigger) {
  if (knownPanelTriggers.contains(trigger)) return true;
  if (!trigger.startsWith('tick:')) return false;
  final seconds = int.tryParse(trigger.substring(5));
  return seconds != null && seconds > 0;
}

/// The minimum idle GAP between one render finishing and the next starting,
/// however often a panel's triggers fire. A trigger is a hint that something
/// changed, not a demand for a frame: 'qso' fires as fast as the operator
/// types, and every render crosses the JS bridge.
///
/// A gap rather than a period, because the runtime is single-threaded: a
/// panel whose render costs more than this would otherwise be allowed to
/// start the next one the instant it returned, holding the bridge and
/// starving every other hook.
const panelRenderThrottle = Duration(milliseconds: 750);

/// Whether the app is on screen enough for a panel to be worth rendering.
///
/// `inactive` counts as visible: on desktop it means the window merely lost
/// focus while still fully on screen, and a panel that stopped updating there
/// would read as broken. Only `hidden`, `paused` and `detached` — minimized, a
/// background browser tab, a suspended mobile app — mean nobody can see it.
///
/// Pure, because the wiring around it cannot be tested here: the test binding
/// restores `resumed` on the next pump, so a lifecycle state set in a widget
/// test does not survive to the moment a trigger arrives.
bool appIsVisibleIn(AppLifecycleState state) => state == AppLifecycleState.resumed || state == AppLifecycleState.inactive;

/// How long a render must wait, given when the last one FINISHED.
///
/// Pure, and separate from the panel, because a widget test cannot see the
/// difference: the throttle runs on the real clock (a Timer does), while
/// `tester.pump` advances only the fake one — so measuring from the START of
/// a render looks identical there. The arithmetic is checkable here; which
/// stamp the call site passes is held by `_lastRenderEndedAt`'s comment.
Duration panelRenderDelay({required DateTime? lastEndedAt, required DateTime now}) {
  if (lastEndedAt == null) return Duration.zero;
  final since = now.difference(lastEndedAt);
  if (since.isNegative) return panelRenderThrottle;
  return since >= panelRenderThrottle ? Duration.zero : panelRenderThrottle - since;
}

/// What to do with a render request that arrived while the panel is busy —
/// mid-render, or inside the idle gap after one.
enum PanelRenderRequest { now, defer, coalesce, drop }

/// A tick is a SAMPLE; every other reason is an EVENT.
///
/// A tick is dropped whenever a render is already coming — one in flight, or
/// one already scheduled by the throttle. Another tick is aimed at the next
/// boundary, and the render that is coming reads fresh context anyway, so the
/// only thing keeping this one achieves is harm: it lands late, off the
/// boundary it existed to hit, and it RELABELS the pending render, telling
/// the panel it is rendering for a tick when a QSO was logged.
///
/// An event has nothing coming to bring it back. Mid-render it coalesces —
/// the render in flight owes one more when it finishes — and inside the idle
/// gap it waits out the remainder.
///
/// [coalesce] and [defer] are distinct because arming a timer for a render
/// that is still running is how the idle gap gets defeated: the gap is
/// measured from the LAST render's end, so mid-render it has usually already
/// elapsed and the timer would be armed for zero.
PanelRenderRequest panelRenderRequest({required String reason, required bool rendering, required bool scheduled, required Duration wait}) {
  final coming = rendering || scheduled;
  if (reason == 'tick') return coming ? PanelRenderRequest.drop : _waitOrNow(wait);
  if (rendering) return PanelRenderRequest.coalesce;
  return _waitOrNow(wait);
}

PanelRenderRequest _waitOrNow(Duration wait) => wait > Duration.zero ? PanelRenderRequest.defer : PanelRenderRequest.now;

/// The period a panel ticks at, given everything it declared — the shortest
/// of them, floored at [minPanelTickSeconds]. Null when it asked for none.
///
/// Pure so that "the declared period is what runs" can be checked at all: the
/// rate itself is not observable in a widget test, because the boundary a
/// tick is aimed at comes from the real clock while the timer runs on the
/// test's fake one.
Duration? panelTickPeriod(Iterable<String> triggers) {
  final seconds = triggers
      .map((t) => t.startsWith('tick:') ? int.tryParse(t.substring(5)) : null)
      .nonNulls
      .fold<int?>(null, (best, s) => best == null ? s : (s < best ? s : best));
  if (seconds == null) return null;
  return Duration(seconds: seconds < minPanelTickSeconds ? minPanelTickSeconds : seconds);
}

/// The shortest REAL interval between two ticks of the same panel, whatever
/// the app clock is doing. [minPanelTickSeconds] is what an author may ask
/// for; this is what a travelled clock cannot get under.
const minPanelTickMillis = 1000;

/// The real milliseconds to wait for [periodMs]'s next boundary.
///
/// The floor widens the PERIOD rather than clamping the wait, and the
/// difference is the whole behaviour: the wait to the next boundary of a
/// one-second period is under a second by definition, so clamping the wait to
/// a second replaces every aligned wait with a flat one, and the panel ticks
/// a second after whenever it mounted for the rest of the session — losing
/// exactly the alignment the boundary aim exists for. Widening keeps the aim
/// and moves the boundary instead.
///
/// So the floor bounds the interval between CONSECUTIVE ticks, which is the
/// rate that costs anything. The single partial wait from arming to the first
/// boundary is whatever the phase makes it, and can be shorter.
int panelTickDelayMillis({required int periodMs, required int nowMillis, required double speed}) {
  // Both arguments to `delayToBoundary` are on the APP clock and its answer is
  // in real time, so the floor has to be converted before it can be compared.
  final virtualFloor = (minPanelTickMillis * speed).ceil();
  final effective = periodMs > virtualFloor ? periodMs : virtualFloor;
  return WallClock.delayToBoundary(periodMs: effective, nowMillis: nowMillis, speed: speed);
}

/// The shortest `tick:<seconds>` a panel may ask for.
///
/// A warm render round-trip measures ~0.3 ms including the config read, so a
/// per-second panel costs about 0.03% of a core and four of them land inside
/// a frame's budget once a second.
///
/// It is still a floor. Below a second the wait stops being meaningfully
/// longer than the work, and a panel wanting smooth motion wants a native
/// pane — which owns its own ticker and never comes through here.
const minPanelTickSeconds = 1;

/// The narrow slice of [ExtensionService] the catalog uses. Named so the
/// catalog's own rules — what a failed read means, what a malformed
/// descriptor costs — can be tested without booting a JS runtime, which is
/// the difference between testing them and asserting they were written.
abstract interface class PanelExtensionSource {
  /// Ticks after every successful runtime (re)start, which is the path an
  /// extension enable/disable toggle takes. The panels a runtime offers are
  /// only knowable by asking it, so without this a catalog read before the
  /// runtime came up would stay unresolved for the session.
  Listenable get runtimeGeneration;

  /// Null when the runtime could not be asked at all.
  Future<List<Map<String, dynamic>>?> getExtensionPanels();

  Future<Map<String, dynamic>?> renderPanel({required String hookKey, required String panelKey, required Map<String, dynamic> args});

  Future<Map<String, dynamic>> readPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields});

  Future<void> forgetPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields});
}

/// Optional capability: a source that can write a placement's config itself, for its
/// `initialConfig` and an event's `config` answer, rather than only through the settings form.
abstract interface class PanelConfigSink {
  Future<void> writePanelConfig({required String panelKey, required List<Map<String, dynamic>> fields, required Map<String, dynamic> values});
}

/// Optional capability: a source whose extensions change what a placement
/// shows in place (`host.updateScene`), each call handed to [sceneUpdates]
/// with the caller's extension as the runtime records it.
abstract interface class PanelSceneUpdateSource {
  set sceneUpdates(bool Function(String? extensionKey, Map<String, dynamic> params)? handler);
}

/// Optional capability: a source whose extensions show their placements full
/// size (`host.showFullSize`), each call handed to [fullSizeRequests] with
/// the caller's extension as the runtime records it.
abstract interface class PanelFullSizeSource {
  set fullSizeRequests(Map<String, dynamic> Function(String? extensionKey, Map<String, dynamic> params)? handler);
}

/// Where `host.showPanel` opens an extension's panel: a pane over the view in
/// front, which only the views can build.
abstract interface class PanelModals {
  /// Why [extensionKey]'s panel [key] cannot open now (`invalid`, `open`,
  /// `unavailable`), or null.
  String? refusal(String? extensionKey, String key);

  /// Opens it, completing once it closes; or at once with the refusal, the
  /// view in front having gone while the call waited for the dialog surface.
  Future<String?> open(String? extensionKey, String key, {String? title});
}

/// Optional capability: a source whose extensions hear where each placement
/// stands (`onPlacement`), as [PanelService.placementOf] says. Resolves
/// with whether the extension heard it; a failure is reported there.
abstract interface class PanelPlacementSink {
  Future<bool> panelPlacement({required String hookKey, required String panelKey, required Map<String, dynamic> args});
}

/// Where a placement stands: in a view's layout or not, on screen or not, on
/// the full-size card or not, across every pane showing it.
typedef PanelPlacement = ({bool placed, bool visible, bool fullSize});

const _unplaced = (placed: false, visible: false, fullSize: false);

/// Optional capability so ordinary panel sources need not implement events.
abstract interface class PanelEventSource {
  Future<Map<String, dynamic>?> panelEvent({required String hookKey, required String panelKey, required Map<String, dynamic> args});
}

class PanelService extends ChangeNotifier {
  final PanelExtensionSource extensions;

  PanelService(this.extensions) {
    extensions.runtimeGeneration.addListener(_onRuntimeReplaced);
    if (extensions case final PanelSceneUpdateSource source) source.sceneUpdates = updateScene;
    if (extensions case final PanelFullSizeSource source) source.fullSizeRequests = showFullSize;
  }

  /// The panes showing each placement, by id, as they take an update to its
  /// scene: each answers whether it applied it. A placement's id is the same
  /// in every view's layout, and a view stays mounted under the one opened
  /// over it, so more than one pane can show it at once.
  final _sceneUpdates = <String, List<bool Function(Map<String, dynamic> update)>>{};

  /// [apply] takes the updates to placement [id]'s scene until [stopSceneUpdates].
  void listenForSceneUpdates(String id, bool Function(Map<String, dynamic> update) apply) => (_sceneUpdates[id] ??= []).add(apply);

  void stopSceneUpdates(String id, bool Function(Map<String, dynamic> update) apply) {
    final panes = _sceneUpdates[id];
    // By equality: a pane hands its method torn off, and two tear-offs of one
    // method on one object are equal but never identical.
    panes?.remove(apply);
    if (panes != null && panes.isEmpty) _sceneUpdates.remove(id);
  }

  /// `host.updateScene`: [update] (`instanceId`, `base`, `revision`, `patch`)
  /// for every pane showing that placement; true when any applied it.
  /// Refused for a placement whose panel another extension registered; false
  /// when no pane shows it, or the catalog does not hold its panel just now —
  /// between a runtime's start and the panels it offers being read again, the
  /// owner's own update would otherwise be refused as another's.
  bool updateScene(String? extensionKey, Map<String, dynamic> update) {
    final id = update['instanceId'];
    if (id is! String) throw const FormatException('updateScene names the placement\'s instanceId');
    final panel = this[id];
    if (panel == null) return false;
    if (panel.extensionKey == null || panel.extensionKey != extensionKey) {
      throw ExtensionHostException("updateScene blocked: extension '${extensionKey ?? 'unknown'}' does not own the panel '$id'");
    }
    var applied = false;
    for (final apply in [...?_sceneUpdates[id]]) {
      if (apply(update)) applied = true;
    }
    return applied;
  }

  /// The panes showing each placement, by id, as they take a request to show
  /// it full size or put it back: each answers its refusal, or null.
  final _fullSizeRequests = <String, List<String? Function(bool show)>>{};

  void listenForFullSize(String id, String? Function(bool show) take) => (_fullSizeRequests[id] ??= []).add(take);

  void stopFullSize(String id, String? Function(bool show) take) {
    final panes = _fullSizeRequests[id];
    panes?.remove(take);
    if (panes != null && panes.isEmpty) _fullSizeRequests.remove(id);
  }

  /// `host.showFullSize`: placement `instanceId` shown full size, or put back
  /// with `show: false`, by its pane in the view in front. Showing answers
  /// the operator, so only while the caller's `panel.onEvent` answers a
  /// click (`duringPanelEvent`, the kernel's stamp): from a timer, a socket,
  /// a render or a gesture it would put a pane over what the operator is
  /// doing with nothing on screen asking for it. Putting one back takes nothing from them, and
  /// is open to any call. Throws for that, and for a placement whose panel
  /// another extension registered; answers a refusal otherwise.
  Map<String, dynamic> showFullSize(String? extensionKey, Map<String, dynamic> params) {
    final id = params['instanceId'], show = params['show'] ?? true;
    if (id is! String || show is! bool) throw const FormatException('showFullSize names the placement\'s instanceId, and whether to show it');
    final panel = this[id];
    if (panel == null) return _refused('missing');
    if (panel.extensionKey == null || panel.extensionKey != extensionKey) {
      throw ExtensionHostException("showFullSize blocked: extension '${extensionKey ?? 'unknown'}' does not own the panel '$id'");
    }
    if (show && params['duringPanelEvent'] != true) {
      throw ExtensionHostException("showFullSize blocked: extension '$extensionKey' called it outside its panel's onEvent");
    }
    if (show && !panel.expandable) return _refused('unexpandable');
    final reason = _takeFullSize([id], show);
    return reason == null ? {'accepted': true} : _refused(reason);
  }

  /// A command's `showFullSize` action: [extensionKey]'s panel [panelKey],
  /// whichever of its placements the view in front shows, full size. The
  /// operator ran the command, which is what asks. The refusal, or null.
  String? showPanelFullSize(String? extensionKey, String panelKey) {
    final panel = _extensionPanels.where((p) => p.extensionKey != null && p.extensionKey == extensionKey && p.panelKey == panelKey).firstOrNull;
    if (panel == null) return 'missing';
    if (!panel.expandable) return 'unexpandable';
    return _takeFullSize(_fullSizeRequests.keys.where((id) => PanelDefinition.descriptorIdOf(id) == panel.id).toList(), true);
  }

  /// Every pane showing one of [ids] is asked; only the one in a view in
  /// front, on a dock, takes it. Its refusal wins over the others' `missing`.
  String? _takeFullSize(List<String> ids, bool show) {
    String? reason = 'missing';
    for (final id in ids) {
      for (final take in [...?_fullSizeRequests[id]]) {
        final answer = take(show);
        if (answer == null) return null;
        if (reason == 'missing') reason = answer;
      }
    }
    return reason;
  }

  static Map<String, dynamic> _refused(String reason) => {'accepted': false, 'reason': reason};

  /// A fresh runtime carries a different set of extensions, so the panels it
  /// offers have to be re-read rather than served from the old set's answer.
  /// Without this a view that stays mounted across a trip to Settings would
  /// notice a newly enabled extension's panels only when something else
  /// asks, such as the Layout Setup sheet opening.
  void _onRuntimeReplaced() {
    // A runtime that starts knows of no placement: every one placed is told
    // again, once the panels it offers are read. Told from the old set's
    // answer, an extension the restart left out (turned off, or its
    // experiment) would be told of a pane it has no hook for any more.
    _toldPlacements.clear();
    _catalogStale = true;
    unawaited(refreshExtensionPanels());
  }

  /// Whether the catalog is the answer of a runtime since replaced: no
  /// placement is told until the new one's is read.
  bool _catalogStale = false;

  /// The next ask after a replaced runtime's panels could not be read.
  Timer? _staleRetry;

  /// Each mounted pane's own standing, by the pane.
  final _mounts = <Object, ({String id, bool visible, bool fullSize})>{};

  /// What each placement's extension was last told; absent is unplaced.
  final _toldPlacements = <String, PanelPlacement>{};
  bool _placementsDue = false;

  // One telling at a time, in order: a config read is awaited between two,
  // and a newer standing sent ahead of an older one would be overtaken by it.
  bool _tellingPlacements = false;
  bool _placementsAgain = false;

  /// [pane] shows placement [id] until [unplace]: [visible] when it is on
  /// screen, [fullSize] when on the full-size card. Called again as either changes.
  void place(Object pane, String id, {required bool visible, required bool fullSize}) {
    _mounts[pane] = (id: id, visible: visible, fullSize: fullSize);
    _schedulePlacements();
  }

  void unplace(Object pane) {
    if (_mounts.remove(pane) != null) _schedulePlacements();
  }

  /// Where placement [id] stands across every pane showing it: a view stays
  /// mounted under the one opened over it, and both may show one placement.
  PanelPlacement placementOf(String id) {
    var placed = false, visible = false, fullSize = false;
    for (final mount in _mounts.values) {
      if (mount.id != id) continue;
      placed = true;
      visible |= mount.visible;
      fullSize |= mount.fullSize;
    }
    return (placed: placed, visible: visible, fullSize: fullSize);
  }

  // Told once the frame is done, not as each pane mounts: a pane moved to
  // another dock (a named layout, the wide and the narrow layout) is disposed
  // and mounted again in one frame, and its extension hears no removal for it.
  void _schedulePlacements() {
    if (_placementsDue || _disposed) return;
    _placementsDue = true;
    scheduleMicrotask(_tellPlacements);
  }

  Future<void> _tellPlacements() async {
    _placementsDue = false;
    if (_tellingPlacements) {
      _placementsAgain = true;
      return;
    }
    _tellingPlacements = true;
    try {
      await _tellPlacementsNow();
    } finally {
      _tellingPlacements = false;
      if (_placementsAgain) {
        _placementsAgain = false;
        _schedulePlacements();
      }
    }
  }

  Future<void> _tellPlacementsNow() async {
    final source = extensions;
    if (source is! PanelPlacementSink || _disposed || _catalogStale) return;
    for (final id in {..._toldPlacements.keys, for (final mount in _mounts.values) mount.id}) {
      final now = placementOf(id);
      final was = _toldPlacements[id] ?? _unplaced;
      if (was == now) continue;
      final panel = this[id];
      // A disabled extension's placement, or one whose hook does not hear
      // placements, has no one to tell; it is told once there is.
      if (panel == null || panel.source != PanelSource.extension || !panel.hearsPlacement) continue;
      _recordTold(id, now);
      final Map<String, dynamic> config;
      try {
        // Bounded as the pane's own read is: a config with a secret field
        // reaches the keychain, which has no timeout of its own, and one that
        // never returned would hold every later telling behind it.
        config = now.placed ? await configFor(panel).timeout(const Duration(seconds: 5)) : const <String, dynamic>{};
      } catch (e, stack) {
        _forgetTold(id, told: now, was: was);
        debugPrint('[panels] config for $id failed: $e');
        ErrorReportingService.reportIfRepeated('panel:config:$id', e, stack, context: 'panel:config:$id', threshold: 1);
        continue;
      }
      if (_disposed) return;
      if (_catalogStale) {
        // The runtime was replaced while the config was read: this panel
        // may be gone from it, and the new catalog's pass tells it.
        _forgetTold(id, told: now, was: was);
        return;
      }
      unawaited(
        (source as PanelPlacementSink)
            .panelPlacement(
              hookKey: panel.hookKey!,
              panelKey: panel.panelKey!,
              args: {'instanceId': id, 'placed': now.placed, 'visible': now.visible, 'fullSize': now.fullSize, 'config': config},
            )
            .then((heard) {
              if (!heard) _forgetTold(id, told: now, was: was);
            }),
      );
    }
  }

  void _recordTold(String id, PanelPlacement standing) {
    if (standing.placed) {
      _toldPlacements[id] = standing;
    } else {
      _toldPlacements.remove(id);
    }
  }

  /// A telling that did not reach its extension is not what it was told:
  /// the next pass (a change, a refreshed catalog, a restart of the
  /// extensions) tells it again. Not retried at once, where a hook that
  /// always throws would be called without end.
  void _forgetTold(String id, {required PanelPlacement told, required PanelPlacement was}) {
    if ((_toldPlacements[id] ?? _unplaced) == told) _recordTold(id, was);
  }

  @override
  void dispose() {
    _disposed = true;
    _staleRetry?.cancel();
    extensions.runtimeGeneration.removeListener(_onRuntimeReplaced);
    super.dispose();
  }

  /// A refresh already awaiting the bridge cannot be cancelled, and reaching
  /// `notifyListeners()` on a disposed ChangeNotifier throws — out of an
  /// unawaited call, where ErrorPolicy would show the operator a notice for
  /// an ordinary teardown. A flag, not a try/catch: swallowing at the throw
  /// site is what error-reporting.md forbids.
  bool _disposed = false;

  final _native = <String, PanelDefinition>{};
  List<PanelDefinition> _extensionPanels = const [];
  final _configRevisions = <String, int>{};

  /// Counts refresh passes so a slower one cannot install its answer over a
  /// newer one's. Two restarts in quick succession — a toggle landing on a
  /// crash recovery — otherwise race on a 10-second bridge call, and the
  /// loser's catalog would stand for the rest of the session.
  int _refreshSeq = 0;

  /// Registered by the app at startup, before any view asks for a catalog.
  /// Re-registering an id replaces it — the app owns these outright, so a
  /// second registration is a correction, not a conflict.
  void registerNative(PanelDefinition panel) {
    assert(panel.source == PanelSource.native);
    // `#` separates a descriptor from a placement of it, so a native id
    // carrying one would resolve as an instance of a descriptor nothing
    // registered. These ids are ours, so this is a coding error rather than
    // the data problem `fromExtensionEntry` handles.
    assert(!panel.id.contains('#'), 'a native panel id may not contain "#"');
    if (_native[panel.id] == panel) return;
    _native[panel.id] = panel;
    notifyListeners();
  }

  /// Every panel, native first in registration order and extension panels
  /// after — a view's own panes are the ones an operator is looking for.
  ///
  /// Every view's, though: this is the catalog an id is resolved against, and
  /// a saved arrangement may name a panel the current view does not offer.
  /// What a view puts in front of the operator is [catalogFor].
  List<PanelDefinition> get catalog => [..._native.values, ..._extensionPanels];

  /// The panels [view] may offer — what its Add a Panel sheet lists. Native
  /// panels belonging to another view are filtered out; extension panels name
  /// no view and so survive for every one.
  List<PanelDefinition> catalogFor(String view) => catalog.where((panel) => panel.availableIn(view)).toList();

  /// The panel an id names. An instance id (`…#2`) resolves to its
  /// descriptor, but what comes back carries the INSTANCE id — config is
  /// stored under it, so two Custom Text panes must not share a key.
  /// Everything that routes a call to the extension reads `hookKey` and
  /// `panelKey`, which an instance inherits unchanged.
  ///
  /// Instances are not an extension-only idea: the clock is a native panel an
  /// operator places several of, one per zone.
  PanelDefinition? operator [](String id) {
    final exact = _native[id] ?? _extensionPanels.where((p) => p.id == id).firstOrNull;
    if (exact != null) return exact;
    final descriptorId = PanelDefinition.descriptorIdOf(id);
    if (descriptorId == id) return null;
    final descriptor = _native[descriptorId] ?? _extensionPanels.where((p) => p.id == descriptorId).firstOrNull;
    // A suffix on a descriptor that does not offer instances is a layout
    // naming something this catalog cannot explain, and the pane says so —
    // better than silently serving the descriptor and letting two placements
    // share one config.
    if (descriptor == null) return null;
    final modal = descriptor.source == PanelSource.extension && id == PanelDefinition.modalIdFor(descriptorId);
    if (!descriptor.multiple && !modal) return null;
    return descriptor.asInstance(id);
  }

  /// An instance id for [descriptorId] that nothing in [inLayout] is using.
  /// Numbered rather than random: these end up in a saved arrangement and in
  /// settings keys, where being readable is worth more than being
  /// unguessable.
  static String nextInstanceId(String descriptorId, Iterable<String> inLayout) {
    final taken = inLayout.where((id) => PanelDefinition.descriptorIdOf(id) == descriptorId).toSet();
    for (var i = 1; ; i++) {
      final candidate = PanelDefinition.instanceIdFor(descriptorId, i);
      if (!taken.contains(candidate)) return candidate;
    }
  }

  /// Re-reads what the extensions offer — on every runtime (re)start, and
  /// whenever a caller wants to be certain (the layout sheet asks on open).
  /// Cheap to repeat: one bridge call.
  Future<void> refreshExtensionPanels() async {
    final seq = ++_refreshSeq;
    final entries = await extensions.getExtensionPanels();
    // A newer pass started while this one was on the bridge; its answer
    // describes a later runtime than this one does.
    if (seq != _refreshSeq || _disposed) return;
    if (entries == null) {
      // Could not ask. Leave whatever the catalog already holds rather than
      // publishing an empty one as fact — a pane whose panel is missing from
      // the catalog shows a placeholder, and there is no reason to show one
      // for every extension panel just because a call failed.
      debugPrint('[panels] could not read extension panels; keeping what the catalog had');
      notifyListeners();
      // A replaced runtime's placements wait on its panels: asked again
      // rather than told from the old set's.
      if (_catalogStale) {
        _staleRetry ??= Timer(const Duration(seconds: 2), () {
          _staleRetry = null;
          if (!_disposed) unawaited(refreshExtensionPanels());
        });
      }
      return;
    }
    final panels = <PanelDefinition>[];
    final seen = <String>{};
    for (final entry in entries) {
      final panel = PanelDefinition.fromExtensionEntry(entry);
      if (panel == null) {
        // An extension author whose panel simply never appears has no other
        // way to find out why.
        debugPrint('[panels] ignoring an entry from "${entry['hookKey']}": needs a key and a title');
        continue;
      }
      // Two panels claiming one id would give the dock two tabs addressing
      // one pane; first registration wins, as it does for hooks — but not
      // silently, since the loser has no call of its own to fail at.
      if (!seen.add(panel.id)) {
        debugPrint('[panels] "${panel.id}" is already claimed; ignoring the duplicate');
        continue;
      }
      panels.add(panel);
    }
    _extensionPanels = panels;
    _catalogStale = false;
    notifyListeners();
    // A panel that hears placements now may not have before.
    _schedulePlacements();
  }

  /// Bumped when a panel's own config is edited, so the panel showing
  /// content rendered against the old values knows to ask again — its form
  /// is host-persisted, so nothing else would tell it.
  int configRevision(String id) => _configRevisions[id] ?? 0;

  void markConfigChanged(String id) {
    _configRevisions[id] = configRevision(id) + 1;
    notifyListeners();
  }

  final _refreshRequests = <String, int>{};

  /// Bumped when something asks ONE placement to reload what it is showing —
  /// the Web Site pane's "Refresh Now" button, which lives in that pane's
  /// settings sheet.
  ///
  /// A counter rather than a callback because the asker is a dialog and the
  /// answerer is a pane: the dialog has no handle on the pane's web view
  /// controller, and giving it one would mean the pane registering itself
  /// somewhere for the dialog to find. This is the same shape
  /// [configRevision] already uses for the same reason.
  ///
  /// Distinct from [configRevision] on purpose: reloading a page is not a
  /// config change, and folding it into that counter would make every reload
  /// re-read storage and rebuild the pane rather than reload the page.
  int refreshRequest(String id) => _refreshRequests[id] ?? 0;

  void requestRefresh(String id) {
    _refreshRequests[id] = refreshRequest(id) + 1;
    notifyListeners();
  }

  /// What each PLACEMENT asked for in its last render, on top of what its
  /// descriptor declared (`PanelContent.triggers`).
  final _declaredTriggers = <String, List<String>>{};

  /// Records one placement's runtime triggers, and reports whether they
  /// changed — the caller restarts its ticker on true, and listeners re-read
  /// [triggersFor] so the view can start producing a signal nobody wanted
  /// until now (a template that names the QSO being typed).
  ///
  /// Unknown names are dropped here, the same way and for the same reason as
  /// a descriptor's: a trigger the host never fires would leave a panel
  /// rendered once and silent forever, looking exactly like one that meant
  /// to be.
  bool declareTriggers(String id, List<String> triggers) {
    final accepted = {...triggers.where(isKnownPanelTrigger)};
    // Compared as a SET, and the rejects are reported only when the answer
    // changes. This runs on EVERY render — a `tick:5` panel reaches it once
    // per five seconds, a `qso` one once per keystroke pause — so a line
    // printed per call would drown the console that is the operator's only
    // window on error-policy'd failures, and a set that merely arrived in a
    // different order would restart tickers and rebuild the view for nothing.
    final previous = _declaredTriggers[id] ?? const <String>[];
    if (setEquals(previous.toSet(), accepted)) return false;
    for (final rejected in triggers.toSet().difference(accepted)) {
      debugPrint('[panels] "$id" rendered an unrecognized trigger ($rejected); it will never fire');
    }
    if (accepted.isEmpty) {
      _declaredTriggers.remove(id);
    } else {
      _declaredTriggers[id] = accepted.toList();
    }
    notifyListeners();
    return true;
  }

  /// What the placement [id]'s own last render asked for.
  List<String> declaredTriggers(String id) => _declaredTriggers[id] ?? const [];

  /// Everything that re-renders the placement [id]: its descriptor's
  /// triggers plus the ones its own last render asked for.
  ///
  /// For callers that hold only an id. A widget that holds the
  /// [PanelDefinition] itself must union with THAT rather than with the
  /// catalog's copy: a pane whose extension is being restarted keeps
  /// rendering from the definition it was built with, while `this[id]`
  /// answers null for as long as the runtime is down.
  ///
  /// A panel the catalog cannot explain wants NOTHING, whatever it once
  /// declared. Its pane is showing a placeholder rather than rendering, so
  /// every signal produced for it is produced for nobody — and the
  /// expensive one is real: a disabled extension whose pane had asked for
  /// `qso` would otherwise keep the whole operation view rebuilding the QSO
  /// draft on every keystroke for the rest of the session. The declaration
  /// is kept rather than deleted, so re-enabling the extension restores it
  /// without waiting for a render.
  Set<String> triggersFor(String id) {
    final panel = this[id];
    if (panel == null) return const {};
    return {...panel.triggers, ..._declaredTriggers[id] ?? const []};
  }

  /// One extension panel's content. Native panels never come through here —
  /// they are widgets, and the view builds them itself.
  Future<Map<String, dynamic>?> render(PanelDefinition panel, Map<String, dynamic> args) {
    assert(panel.source == PanelSource.extension);
    return extensions.renderPanel(hookKey: panel.hookKey!, panelKey: panel.panelKey!, args: {...args, 'instanceId': panel.id});
  }

  Future<Map<String, dynamic>?> event(PanelDefinition panel, Map<String, dynamic> args) {
    final source = extensions;
    if (source is! PanelEventSource) {
      throw StateError('Panel events unavailable');
    }
    return (source as PanelEventSource).panelEvent(hookKey: panel.hookKey!, panelKey: panel.panelKey!, args: {...args, 'instanceId': panel.id});
  }

  /// A placement's config. One with none of its descriptor's `initialConfig` keys stored has them
  /// copied in first, so from then on they are its own: a later extension's defaults leave it alone.
  Future<Map<String, dynamic>> configFor(PanelDefinition panel) async {
    final config = await extensions.readPanelConfig(panelKey: panel.id, fields: panel.configFields);
    final initial = panel.initialConfig;
    if (initial.isEmpty || initial.keys.any(config.containsKey)) return config;
    if (extensions is PanelConfigSink) await writeConfig(panel, initial, notify: false);
    return {...config, ...initial};
  }

  /// Writes [values] into [panel]'s own config, keys it declares only (form fields and
  /// `config`), and tells its pane to render again. THROWS naming a key it does not declare: an
  /// answer that cannot be kept must not read as kept.
  Future<void> writeConfig(PanelDefinition panel, Map<String, dynamic> values, {bool notify = true}) async {
    final sink = extensions;
    if (sink is! PanelConfigSink) throw StateError('Panel config cannot be written here');
    checkConfigKeys(panel, values);
    await (sink as PanelConfigSink).writePanelConfig(panelKey: panel.id, fields: panel.configFields, values: values);
    if (notify) markConfigChanged(panel.id);
  }

  /// Throws for a key of [values] that [panel] does not declare, as [writeConfig] does: for a caller
  /// that must know the write would be refused before it does anything else.
  void checkConfigKeys(PanelDefinition panel, Map<String, dynamic> values) {
    final declared = {for (final field in panel.configFields) field['key']};
    for (final key in values.keys) {
      if (!declared.contains(key)) throw FormatException('"${panel.id}" has no config key "$key"; declare it in the descriptor\'s form or `config`');
    }
  }

  /// Each placement's own menu, from its last render ([PanelPlacementMenu]).
  final _menus = <String, PanelPlacementMenu>{};

  /// Records the menu [id]'s last render carried; null for none. Notifies only on a change, so the
  /// tab's settings button is rebuilt when there is something new to offer.
  void declareMenu(String id, PanelPlacementMenu? menu) {
    if (_menus[id] == menu) return;
    if (menu == null) {
      _menus.remove(id);
    } else {
      _menus[id] = menu;
    }
    notifyListeners();
  }

  PanelPlacementMenu? menuOf(String id) => _menus[id];

  /// Events the pane's menu sent, waiting for the pane to take them ([takeEvents]): the menu is on
  /// the tab, and the render arguments an event is sent with are the pane's.
  final _queuedEvents = <String, List<QueuedPanelEvent>>{};

  /// Completes when the pane has sent [event] and kept its answer, or THROWS with why not: a menu
  /// entry has no control to snap back, so its sender is the one to say it failed.
  Future<void> queueEvent(String id, Map<String, dynamic> event) {
    final done = Completer<void>();
    (_queuedEvents[id] ??= []).add((event: event, done: done));
    notifyListeners();
    return done.future;
  }

  List<QueuedPanelEvent> takeEvents(String id) => _queuedEvents.remove(id) ?? const [];

  /// Throws away what a removed pane held, for INSTANCES only.
  ///
  /// The distinction is the whole rule. An instance id is an anonymous slot
  /// — `#1` is not a thing the operator named, it is wherever the next
  /// placement happens to land, since [nextInstanceId] reuses the lowest
  /// free number. Left behind, one pane's notes reappear inside the next
  /// pane somebody adds, under its old tab name.
  ///
  /// A panel placed once is the opposite case and is deliberately NOT
  /// forgotten: its configuration belongs to the panel, not to that pane, and
  /// an operator who removes the pane and puts it back expects their setup
  /// intact.
  Future<void> forgetInstanceConfig(String id) async {
    // Ahead of every guard below, because none of their reasoning applies to
    // this: trigger declarations are runtime state, not the operator's
    // configuration. An instance id is a slot `nextInstanceId` hands to the
    // next placement, and a pane added behind a dock tab does not render
    // until it is looked at — so a static-text pane could otherwise inherit
    // the previous occupant's `qso` declaration and hold the whole view on
    // the per-keystroke draft path for the session.
    _declaredTriggers.remove(id);
    // Same reasoning: a stale count left against a reused id makes the next
    // pane in that slot reload once on arrival, for a button nobody pressed.
    _refreshRequests.remove(id);
    _menus.remove(id);
    for (final queued in _queuedEvents.remove(id) ?? const <QueuedPanelEvent>[]) {
      queued.done.completeError(StateError('The pane was removed'));
    }

    final descriptorId = PanelDefinition.descriptorIdOf(id);
    if (descriptorId == id) return;
    // The DESCRIPTOR, not the instance: `this[id]` returns null while the
    // owning extension is disabled, or if the descriptor has stopped
    // offering instances — and a pane removed in either state would leave
    // its contents behind for the next placement to inherit, which is the
    // one outcome this must not have.
    final panel = this[descriptorId];
    if (panel == null || panel.configFields.isEmpty) return;
    await extensions.forgetPanelConfig(panelKey: id, fields: panel.configFields);
    _configRevisions.remove(id);
  }
}
