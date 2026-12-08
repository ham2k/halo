// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Chasing sheet's goals: the programs being chased, in order, each row
// with the files its program imports and the settings it asks for, and the
// rest offered below them.

import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../services/chase_service.dart';

/// The goals sheet's body: the programs being chased, in order — each
/// dragged by its icon and dropped with its trash button — and, below them,
/// a band offering the rest, the way an operation's sheet offers its
/// activity types.
class ChaseGoalsEditor extends StatefulWidget {
  final List<ChaseGoal> goals;
  final ValueChanged<List<ChaseGoal>> onChanged;
  final VoidCallback onManageExtensions;

  /// The files a goal's program imports, each offered on its row.
  final List<ChasingImporter> Function(String key) importersOf;
  final void Function(String key, ChasingImporter importer) onImport;

  /// A goal's program, for the settings its row asks for, and the values
  /// the operator set for them.
  final ChasingProgram? Function(String key) programOf;
  final Map<String, dynamic> Function(String key) settingsOf;
  final void Function(String key, ChasingSetting setting) onEditSetting;

  /// Whether the extensions band is open — the operator's to decide, and
  /// remembered with the view's other options, like the operation sheet's
  /// own Activity Types band.
  final bool extensionsExpanded;
  final VoidCallback onToggleExtensions;

  const ChaseGoalsEditor({
    super.key,
    required this.goals,
    required this.onChanged,
    required this.onManageExtensions,
    required this.importersOf,
    required this.onImport,
    required this.programOf,
    required this.settingsOf,
    required this.onEditSetting,
    required this.extensionsExpanded,
    required this.onToggleExtensions,
  });

  @override
  State<ChaseGoalsEditor> createState() => ChaseGoalsEditorState();
}

class ChaseGoalsEditorState extends State<ChaseGoalsEditor> {
  /// The activity's icon on its accent, the operation sheet's own treatment
  /// of an activity type.
  static Widget _goalIcon(ChaseGoal goal) {
    final color = resolveExtensionColor(goal.color);
    final icon = Icon(resolveIconName(goal.icon));
    return CircleAvatar(backgroundColor: color?.withValues(alpha: 0.6), child: icon);
  }

  /// One button for a program that imports one kind of file, a menu for
  /// one that imports several, nothing for one that imports none.
  List<Widget> _importButtons(BuildContext context, ChaseGoal goal) {
    final t = context.t.chase.imports;
    final importers = widget.importersOf(goal.key);
    if (importers.isEmpty) return const [];
    if (importers.length == 1) {
      final importer = importers.single;
      return [
        IconButton(
          icon: Icon(MdiIcons.fileImportOutline, semanticLabel: t.importFrom(label: importer.label)),
          onPressed: () => widget.onImport(goal.key, importer),
        ),
      ];
    }
    return [
      PopupMenuButton<ChasingImporter>(
        icon: Icon(MdiIcons.fileImportOutline, semanticLabel: t.importFrom(label: goal.label)),
        onSelected: (importer) => widget.onImport(goal.key, importer),
        itemBuilder: (context) => [
          for (final importer in importers)
            PopupMenuItem(
              value: importer,
              child: Text(t.importFrom(label: importer.label)),
            ),
        ],
      ),
    ];
  }

  /// A pill for each setting the goal's program asks for, under its name:
  /// the value, or "Set …" in the error color while a required one has
  /// none. Null for a program that asks for nothing.
  Widget? _settingPills(BuildContext context, ChaseGoal goal) {
    final program = widget.programOf(goal.key);
    if (program == null || program.settings.isEmpty) return null;
    final t = context.t.chase.goals;
    final theme = Theme.of(context);
    final language = LocaleSettings.currentLocale.languageCode;
    final values = widget.settingsOf(goal.key);
    return Padding(
      padding: const EdgeInsets.only(top: Space.xs),
      child: Wrap(
        spacing: Space.sm,
        runSpacing: Space.xs,
        children: [
          for (final setting in program.settings)
            Builder(
              builder: (context) {
                final label = program.settingLabelFor(setting, language);
                final value = values[setting.key] is String ? values[setting.key] as String : null;
                final missing = setting.required && value == null;
                final color = missing ? theme.colorScheme.error : null;
                return ActionChip(
                  avatar: Icon(missing ? MdiIcons.mapMarkerAlertOutline : MdiIcons.mapMarkerOutline, size: 16, color: color),
                  label: value == null
                      ? Text(
                          t.setSetting(label: label),
                          style: TextStyle(color: color),
                        )
                      : Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: '$label  '),
                              TextSpan(
                                text: value,
                                style: const TextStyle(fontFamily: 'RobotoMono'),
                              ),
                            ],
                          ),
                        ),
                  side: missing ? BorderSide(color: theme.colorScheme.error) : null,
                  visualDensity: VisualDensity.compact,
                  onPressed: () => widget.onEditSetting(goal.key, setting),
                );
              },
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.chase.goals;
    final theme = Theme.of(context);
    final rowColor = haloSheetRowColor(context);
    final bandColor = haloDialogBandColor(context);
    final onBandColor = theme.colorScheme.onSurfaceVariant;
    final chased = [
      for (final goal in widget.goals)
        if (goal.on) goal,
    ];
    final available = [
      for (final goal in widget.goals)
        if (!goal.on) goal,
    ];
    // Stored as ONE list, chased first: dropping a goal moves it out of the
    // order, and adding one puts it at the end of what is chased.
    void save(List<ChaseGoal> chasedNow, List<ChaseGoal> availableNow) => widget.onChanged([...chasedNow, ...availableNow]);

    return Material(
      color: haloSheetListBackground(context),
      child: LayoutBuilder(
        builder: (context, constraints) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Everything the extensions band does not take.
            Expanded(
              child: ReorderableListView(
                buildDefaultDragHandles: false,
                onReorderItem: (from, to) {
                  final reordered = [...chased];
                  reordered.insert(to, reordered.removeAt(from));
                  save(reordered, available);
                },
                children: [
                  for (final (index, goal) in chased.indexed)
                    ListTile(
                      key: ValueKey(goal.key),
                      tileColor: rowColor,
                      leading: ReorderableDragStartListener(
                        index: index,
                        child: MouseRegion(cursor: SystemMouseCursors.grab, child: _goalIcon(goal)),
                      ),
                      title: Text(goal.label),
                      subtitle: _settingPills(context, goal),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ..._importButtons(context, goal),
                          IconButton(
                            icon: Icon(MdiIcons.trashCanOutline, semanticLabel: t.remove(name: goal.label)),
                            onPressed: () => save(
                              [
                                for (final g in chased)
                                  if (g.key != goal.key) g,
                              ],
                              [goal.withOn(false), ...available],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            CollapsibleSection.band(
              title: Padding(
                padding: const EdgeInsets.only(right: Space.xl),
                child: Text(
                  t.extensionsTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(color: onBandColor, fontWeight: FontWeight.w600),
                ),
              ),
              expanded: widget.extensionsExpanded,
              onToggle: widget.onToggleExtensions,
              headerColor: bandColor,
              onHeaderColor: onBandColor,
              trailing: TextButton.icon(
                onPressed: widget.onManageExtensions,
                icon: Icon(MdiIcons.toyBrick, size: 18, color: onBandColor),
                label: Text(context.t.activitiesView.manage, style: TextStyle(color: onBandColor)),
                style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: Space.lg)),
              ),
              // Only as tall as its rows, and never more than half the sheet —
              // past that it scrolls, so the chased list keeps the rest.
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: constraints.maxHeight / 2),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  // Its own ink layer inside the viewport, so a row scrolled out
                  // of it doesn't paint its background over the list above (see
                  // the operation sheet's Activity Types).
                  child: Material(
                    type: MaterialType.transparency,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final goal in available)
                          ListTile(
                            tileColor: rowColor,
                            leading: _goalIcon(goal),
                            title: Text(goal.label),
                            onTap: () => save(
                              [...chased, goal.withOn(true)],
                              [
                                for (final g in available)
                                  if (g.key != goal.key) g,
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
