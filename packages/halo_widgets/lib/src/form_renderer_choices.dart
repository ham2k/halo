// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The fields that pick among options: the checkbox group, and the multiselect
// with its editor.

part of 'form_renderer.dart';

/// [FormRendererState]'s option-picking fields. The members declared abstract
/// below are the state's own, which every field type shares.
mixin _ChoiceFields on State<FormRenderer> {
  Map<String, dynamic> get _values;
  Map<String, String> get _errors;
  Map<String, FocusNode> get _focusNodes;
  bool get _isSubmitting;
  EdgeInsetsGeometry get _rowContentPadding;
  Color? _devModeColor(Map<String, dynamic> el);
  Future<void> _handleFieldBlurOrInteraction(String key, dynamic value);

  /// Per `segmented` field, the `moreOptions` that have become segments
  /// while this form is up — the one it opened on, and each one picked from
  /// the menu since.
  Map<String, Set<Object?>> get _segmentedPromoted;

  /// A `fieldType: 'segmented'` field's control. `options` are always
  /// segments; `moreOptions` wait behind a last segment labelled `moreLabel`,
  /// which opens a menu of them, under itself, instead of being selected. A
  /// pick from that menu becomes a segment of its own for as long as the
  /// form is up, so switching to it and back costs no second trip through
  /// the menu — and so does a `moreOptions` value the form opens on, since
  /// that one is already this record's choice. The menu lists only what is
  /// not a segment yet, and its segment goes once every `moreOptions` value
  /// is one. A picked value's segment goes ahead of the option named by
  /// `moreBefore`, or after them all.
  Widget _buildSegmentedButton(Map<String, dynamic> el, List<Map<String, dynamic>> options) {
    final key = el['key'] as String;
    final more = (el['moreOptions'] is List) ? (el['moreOptions'] as List).cast<Map<String, dynamic>>() : const <Map<String, dynamic>>[];
    final current = _values[key];
    // Whatever put a `moreOptions` value here — the form opening on it, a
    // menu pick, an onChange's update — it is a segment from then on: a
    // value with no segment shows nothing selected.
    final promoted = _segmentedPromoted.putIfAbsent(key, () => {});
    if (more.any((opt) => opt['value'] == current)) promoted.add(current);
    // Picks go ahead of the `moreBefore` option where there is one (the
    // equipment editor's "no control"), else after every option.
    final picked = [...more.where((opt) => promoted.contains(opt['value']))];
    final before = options.indexWhere((opt) => el['moreBefore'] != null && opt['value'] == el['moreBefore']);
    final segments = before < 0 ? [...options, ...picked] : [...options.take(before), ...picked, ...options.skip(before)];
    final waiting = [...more.where((opt) => !promoted.contains(opt['value']))];

    void choose(dynamic val) {
      setState(() {
        _values[key] = val;
        _errors.remove(key);
      });
      _handleFieldBlurOrInteraction(key, val);
    }

    Widget button(BuildContext anchor, MenuController? menu) => SegmentedButton<dynamic>(
      segments: [
        for (final opt in segments) ButtonSegment<dynamic>(value: opt['value'], label: Text(opt['label'] as String)),
        if (menu != null) ButtonSegment<dynamic>(value: _moreSegment, label: Text(el['moreLabel'] as String? ?? '…')),
      ],
      selected: {?current},
      emptySelectionAllowed: current == null,
      showSelectedIcon: false,
      onSelectionChanged: _isSubmitting
          ? null
          : (selection) {
              if (selection.isEmpty) return;
              final val = selection.first;
              if (!identical(val, _moreSegment)) {
                // The menu counts its anchor as inside itself, so a tap on
                // another segment would otherwise leave it open.
                menu?.close();
                return choose(val);
              }
              if (menu!.isOpen) return menu.close();
              // Under the menu's own segment, the last. Every segment is as
              // wide as the widest, so its edge is a fraction of the
              // control's width; from the left edge in a right-to-left
              // layout, where the last segment is the leftmost.
              final box = anchor.findRenderObject() as RenderBox?;
              if (box == null || !box.hasSize) return menu.open();
              final rtl = Directionality.of(anchor) == TextDirection.rtl;
              final count = segments.length + 1;
              menu.open(position: Offset(rtl ? 0 : box.size.width * (count - 1) / count, box.size.height));
            },
    );

    if (waiting.isEmpty) return Builder(builder: (context) => button(context, null));
    return MenuAnchor(
      menuChildren: [
        for (final opt in waiting)
          MenuItemButton(
            // As the segments are: a pick mid-submit would show one pairing
            // and save another.
            onPressed: _isSubmitting
                ? null
                : () {
                    setState(() => promoted.add(opt['value']));
                    choose(opt['value']);
                  },
            child: Text(opt['label'] as String),
          ),
      ],
      builder: (context, menu, _) => button(context, menu),
    );
  }

  /// A `fieldType: 'checkboxGroup'` field: every option checked or unchecked
  /// inline, in one wrapping row — unlike `multiselect`, there is no summary
  /// row and no dialog, because the vocabulary this is for (a station's own
  /// enabled bands, say) is short enough to show whole. The dialect: `value`
  /// is a plain string list; `options` is `[{label, value}]`. Selection
  /// order always follows the canonical `options` order, same as
  /// `multiselect`. With `selectAll: true`, a text button at the end of the
  /// list checks every option, and is greyed while every one is.
  Widget _buildCheckboxGroupField(Map<String, dynamic> el, ThemeData theme) {
    final key = el['key'] as String;
    final label = el['label'] as String? ?? '';
    final description = el['description'] as String?;
    final options = (el['options'] is List) ? (el['options'] as List).cast<Map<String, dynamic>>() : const <Map<String, dynamic>>[];
    final errorText = _errors[key];
    final devModeColor = _devModeColor(el);
    final selected = ((_values[key] as List?) ?? const []).toSet();

    void commit(Set<dynamic> newSelected) {
      // Canonical order, same as multiselect's commit — the selection never
      // depends on the order options happened to be tapped in.
      final newValue = [
        for (final opt in options)
          if (newSelected.contains(opt['value'])) opt['value'],
      ];
      setState(() {
        _values[key] = newValue;
        _errors.remove(key);
      });
      _handleFieldBlurOrInteraction(key, newValue);
    }

    void toggle(dynamic value, bool on) => commit(on ? {...selected, value} : ({...selected}..remove(value)));
    final everySelected = options.every((opt) => selected.contains(opt['value']));

    return Focus(
      focusNode: _focusNodes[key],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: devModeColor ?? theme.colorScheme.onSurfaceVariant)),
          if (description != null && description.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: Space.xxs),
              child: Text(description, style: theme.textTheme.bodySmall?.copyWith(color: devModeColor)),
            ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final opt in options)
                // Each option is its own tap target — a Checkbox alone
                // hit-tests only the box, and the label beside it would do
                // nothing when tapped.
                InkWell(
                  onTap: _isSubmitting ? null : () => toggle(opt['value'], !selected.contains(opt['value'])),
                  child: Padding(
                    padding: const EdgeInsets.only(right: Space.sm),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(value: selected.contains(opt['value']), onChanged: _isSubmitting ? null : (val) => toggle(opt['value'], val ?? false)),
                        Text(opt['label'] as String),
                      ],
                    ),
                  ),
                ),
              if (el['selectAll'] == true)
                TextButton(
                  onPressed: _isSubmitting || everySelected ? null : () => commit({for (final opt in options) opt['value']}),
                  child: Text(t.formChrome.selectAll),
                ),
            ],
          ),
          if (errorText != null)
            Padding(
              padding: const EdgeInsets.only(top: Space.xs, left: Space.xs),
              child: Text(errorText, style: TextStyle(color: theme.colorScheme.error, fontSize: 11)),
            ),
        ],
      ),
    );
  }

  /// A `fieldType: 'multiselect'` field: pick several values from a fixed
  /// vocabulary — a single row summarizing the selection as a
  /// comma-separated list, tapping opens [_openMultiselectEditor]. The
  /// dialect: `value` is a plain string list; `options` is
  /// `[{label, value, common?}]` (or an app-resolved `"$system.list"`
  /// name — an unresolved string renders as no options). Options flagged
  /// `common: true` show upfront; the rest sit behind "Show all". The
  /// selection always keeps the canonical order of `options` (`orderable`
  /// is reserved for a future manual-ordering variant).
  Widget _buildMultiselectField(Map<String, dynamic> el, ThemeData theme) {
    if (el['freeform'] == true) return _buildFreeformField(el, theme);
    final key = el['key'] as String;
    final label = el['label'] as String? ?? '';
    final description = el['description'] as String?;
    final icon = el['icon'] as String?;
    final errorText = _errors[key];
    final devModeColor = _devModeColor(el);
    final options = (el['options'] is List) ? (el['options'] as List).cast<Map<String, dynamic>>() : const <Map<String, dynamic>>[];
    final selected = ((_values[key] as List?) ?? const []).cast<String>();
    final labelFor = {for (final opt in options) opt['value']: opt['label'] as String?};
    final summary = [for (final v in selected) labelFor[v] ?? v].join(', ');

    Widget? subtitle;
    if (errorText != null) {
      subtitle = Text(errorText, style: TextStyle(color: theme.colorScheme.error, fontSize: 11));
    } else if (summary.isNotEmpty) {
      subtitle = Text(summary, style: TextStyle(color: devModeColor));
    } else if (description != null && description.isNotEmpty) {
      subtitle = Text(description, style: TextStyle(color: devModeColor));
    }

    return ListTile(
      contentPadding: _rowContentPadding,
      leading: icon != null ? Icon(resolveIconName(icon), color: devModeColor) : null,
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold, color: devModeColor),
      ),
      subtitle: subtitle,
      trailing: Icon(MdiIcons.chevronRight, color: devModeColor ?? theme.colorScheme.onSurfaceVariant),
      onTap: _isSubmitting || options.isEmpty ? null : () => _openMultiselectEditor(el, options),
      mouseCursor: SystemMouseCursors.click,
    );
  }

  /// The multiselect editor dialog: a switch per option, common ones
  /// upfront, the rest behind a disclosure toggle on the action row (two-
  /// or three-tier — see `tierOf` below). Toggles commit immediately in
  /// canonical `options` order; Done just closes.
  Future<void> _openMultiselectEditor(Map<String, dynamic> el, List<Map<String, dynamic>> options) async {
    final key = el['key'] as String;
    final label = el['label'] as String? ?? '';
    final defaultValue = el['defaultValue'] is List ? (el['defaultValue'] as List).toSet() : null;

    // A short, fixed vocabulary (four QSO fields to track, say) reads as
    // sparse and edge-to-edge in the same wide, flush layout that suits
    // Bands or Modes — dozens of options, searched and disclosed in tiers.
    // `compact` opts out of both: the dialog takes only `compactDialogWidth`,
    // and each row keeps its own ListTile inset instead of running flush.
    final compact = el['compact'] == true;

    // Three disclosure tiers: `common: true` options at level 0, unflagged
    // at level 1, `uncommon: true` at level 2. With no uncommon options the
    // toggle is two-state (Show all / Show fewer); with them it cycles
    // Show more → Show all → Show fewer. A vocabulary with no common
    // options at all opens fully expanded with no toggle — collapsing it
    // would leave an empty list.
    int tierOf(Map<String, dynamic> opt) => opt['common'] == true ? 0 : (opt['uncommon'] == true ? 2 : 1);
    final hasCommon = options.any((opt) => tierOf(opt) == 0);
    final hasUncommon = options.any((opt) => tierOf(opt) == 2);
    final hasDisclosure = hasCommon && options.any((opt) => tierOf(opt) > 0);
    var level = hasCommon ? 0 : 2;

    // Vocabularies past browsing size get a search field pinned under the
    // list. While a query is active it matches the ENTIRE vocabulary
    // (ignoring disclosure tiers — that's the point of searching).
    final searchable = options.length > 20;
    final searchController = searchable ? TextEditingController() : null;

    // Uncommon values that earned a place in the common-only view: selected
    // when the dialog opened, or selected at any point while it's open.
    // They stay visible (even deselected, even after "Show fewer") for the
    // dialog's lifetime, so a just-toggled row can't vanish mid-interaction.
    final pinned = ((_values[key] as List?) ?? const []).toSet();

    await showHaloDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          final theme = Theme.of(dialogContext);
          final searchBorder = OutlineInputBorder(borderRadius: BorderRadius.circular(8));
          // Values are treated as opaque (FormFieldOption.value is `any` in
          // the SDK) — membership by equality, never a String cast.
          final currentValue = ((_values[key] as List?) ?? const []);
          final selected = currentValue.toSet();

          // Stored values outside the vocabulary (written by another build,
          // or synced from an app with a newer band/mode table) must
          // neither disappear from the editor nor be silently dropped from
          // the committed value — they render as synthesized rows and are
          // preserved until the user explicitly toggles them off.
          final optionValues = {for (final opt in options) opt['value']};
          List<dynamic> unknownIn(Set<dynamic> values) => [
            for (final v in currentValue)
              if (values.contains(v) && !optionValues.contains(v)) v,
          ];

          Future<void> commit(Set<dynamic> newSelected) async {
            // Canonical order: filter the vocabulary, don't append; unknown
            // selected values keep their stored order at the end.
            final newValue = [
              for (final opt in options)
                if (newSelected.contains(opt['value'])) opt['value'],
              ...unknownIn(newSelected),
            ];
            setState(() {
              _values[key] = newValue;
              _errors.remove(key);
            });
            setDialogState(() {});
            await _handleFieldBlurOrInteraction(key, newValue);
            // The presenter's `onChange` may have put the value back: a list left on what was
            // refused would commit it again with the next toggle.
            if (dialogContext.mounted) setDialogState(() {});
          }

          Future<void> toggle(dynamic value, bool on) {
            final newSelected = {...selected};
            if (on) {
              newSelected.add(value);
              pinned.add(value);
            } else {
              newSelected.remove(value);
            }
            return commit(newSelected);
          }

          final query = searchController?.text.trim().toLowerCase() ?? '';
          final filtering = query.isNotEmpty;
          final unknownRows = [
            for (final v in currentValue)
              if (!optionValues.contains(v)) {'label': v.toString(), 'value': v},
          ];
          final visible = [
            ...filtering
                ? [
                    for (final opt in options)
                      if (matchesWordStart((opt['label'] as String?) ?? opt['value'].toString(), query)) opt,
                  ]
                : [
                    for (final opt in options)
                      if (tierOf(opt) <= level || pinned.contains(opt['value'])) opt,
                  ],
            ...filtering ? unknownRows.where((r) => matchesWordStart(r['label'] as String, query)) : unknownRows,
          ];
          return HaloDialog(
            wide: !compact,
            title: _formDialogTitle(widget.origin, label),
            // The shell's own scroll view is off because this content scrolls
            // itself; its inset is HaloDialog's own either way, with the rows
            // dropping their ListTile padding below so the two don't stack.
            scrollable: false,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final opt in visible)
                          SwitchListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            // Selected values read bold, unselected ones
                            // greyed, so the states scan apart without
                            // hunting for the switch thumbs.
                            title: Text(
                              (opt['label'] as String?) ?? opt['value'].toString(),
                              style: selected.contains(opt['value']) ? const TextStyle(fontWeight: FontWeight.bold) : TextStyle(color: theme.disabledColor),
                            ),
                            value: selected.contains(opt['value']),
                            onChanged: _isSubmitting ? null : (on) => toggle(opt['value'], on),
                          ),
                      ],
                    ),
                  ),
                ),
                // The filter status sits between the list and the search
                // field it describes. Both slots carry keys: when the
                // status row pops in/out the field shifts index, and
                // without a key Flutter would remold the field's element
                // into the status row and recreate the field — dropping
                // its focus mid-typing.
                if (filtering)
                  Padding(
                    key: const ValueKey('multiselect-status'),
                    padding: const EdgeInsets.only(top: Space.md),
                    child: Text(
                      t.formChrome.multiselectStatus(shown: visible.length, total: options.length, selected: selected.length),
                      style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ),
                // A view control over the list, not a verb applied to the
                // selection — so it sits with the search field rather than
                // in the footer, whose slots are for what the dialog DOES
                // (docs/design/user-interface.md §Dialogs). Meaningless
                // while a query overrides the tiers, so it goes then.
                if (searchable || (hasDisclosure && !filtering))
                  Padding(
                    key: const ValueKey('multiselect-search'),
                    padding: const EdgeInsets.only(top: Space.md),
                    child: Row(
                      children: [
                        if (searchable)
                          Expanded(
                            child: TextField(
                              selectAllOnFocus: false,
                              controller: searchController,
                              onChanged: (_) => setDialogState(() {}),
                              decoration: InputDecoration(
                                isDense: true,
                                prefixIcon: const Icon(MdiIcons.magnify, size: 18),
                                suffixIcon: !filtering
                                    ? null
                                    : IconButton(
                                        icon: Icon(MdiIcons.close, size: 18, semanticLabel: t.formChrome.clear),
                                        onPressed: () => setDialogState(() => searchController!.clear()),
                                      ),
                                hintText: t.formChrome.search,
                                border: searchBorder,
                                focusedBorder: haloFocusedBorder(searchBorder, dialogContext),
                              ),
                            ),
                          )
                        else
                          const Spacer(),
                        if (hasDisclosure && !filtering)
                          TextButton.icon(
                            onPressed: () => setDialogState(() {
                              level = switch (level) {
                                0 => hasUncommon ? 1 : 2,
                                1 => 2,
                                _ => 0,
                              };
                            }),
                            icon: Icon(level >= 2 ? MdiIcons.unfoldLessHorizontal : MdiIcons.unfoldMoreHorizontal, size: 18),
                            label: Text(switch (level) {
                              0 when hasUncommon => t.formChrome.showMore,
                              0 => t.formChrome.showAll,
                              1 => t.formChrome.showAll,
                              _ => t.formChrome.showFewer,
                            }),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
            // Restoring defaults is something else to DO with the selection,
            // so it takes the `secondary` slot; Done is the way out and takes
            // `cancel`. Neither may be improvised into `actions:` — a Row of
            // buttons handed to one trailing slot also defeats the footer's
            // stacking, which measures its children one by one.
            secondary: defaultValue == null
                ? null
                // Restored defaults pin so uncommon ones stay visible.
                // Deliberately drops any out-of-vocabulary stored values —
                // Defaults means the declared set.
                : _defaultsButton(
                    onPressed: _isSubmitting
                        ? null
                        : () {
                            pinned.addAll(defaultValue);
                            commit({...defaultValue});
                          },
                  ),
            cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(t.common.done)),
          );
        },
      ),
    );
    searchController?.dispose();
  }

  /// A `multiselect` with `freeform: true`: values the operator types rather than picks, each a
  /// chip with its own delete, and an Add chip asking for one more. `pattern` (a regex) is what a
  /// value must match, `patternError` what is said when one does not; a value already there is
  /// not added twice. App-only: the extension pages do not offer it.
  Widget _buildFreeformField(Map<String, dynamic> el, ThemeData theme) {
    final key = el['key'] as String;
    final label = el['label'] as String? ?? '';
    final description = el['description'] as String?;
    final devModeColor = _devModeColor(el);
    // As stored, which an import or a hand edit can leave with a duplicate or a non-string.
    final values = [
      ...{...((_values[key] as List?) ?? const []).whereType<String>()},
    ];
    final errorText = _errors[key];
    final enabled = !_isSubmitting && el['disabled'] != true;

    void commit(List<String> next) {
      setState(() {
        _values[key] = next;
        _errors.remove(key);
      });
      _handleFieldBlurOrInteraction(key, next);
    }

    return Padding(
      padding: _rowContentPadding,
      child: Focus(
        focusNode: _focusNodes[key],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.labelMedium?.copyWith(color: devModeColor ?? theme.colorScheme.onSurfaceVariant)),
            if (description != null && description.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: Space.xxs),
                child: Text(description, style: theme.textTheme.bodySmall?.copyWith(color: devModeColor)),
              ),
            const SizedBox(height: Space.xs),
            Wrap(
              spacing: Space.xs,
              runSpacing: Space.xs,
              children: [
                for (final value in values)
                  InputChip(
                    key: ValueKey('freeform-$key-$value'),
                    label: Text(value),
                    deleteIcon: const Icon(MdiIcons.close, size: 18),
                    onDeleted: enabled ? () => commit([...values]..remove(value)) : null,
                  ),
                ActionChip(
                  key: ValueKey('freeform-$key-add'),
                  avatar: const Icon(MdiIcons.plus, size: 18),
                  label: Text(t.formChrome.addItem(label: el['itemLabel'] as String? ?? label)),
                  onPressed: enabled
                      ? () async {
                          final added = await _askFreeformValue(el, values);
                          if (added != null && mounted) commit([...values, added]);
                        }
                      : null,
                ),
              ],
            ),
            if (errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: Space.xxs),
                child: Text(errorText, style: TextStyle(color: theme.colorScheme.error, fontSize: 11)),
              ),
          ],
        ),
      ),
    );
  }

  /// One more value for [el]'s freeform field, or null when the operator cancels or types one
  /// already there.
  Future<String?> _askFreeformValue(Map<String, dynamic> el, List<String> values) => showHaloDialog<String>(
    context: context,
    builder: (_) => _FreeformValueDialog(
      fieldKey: el['key'] as String,
      title: t.formChrome.addItem(label: el['itemLabel'] as String? ?? el['label'] as String? ?? ''),
      origin: widget.origin,
      pattern: _freeformPattern(el['pattern']),
      patternError: el['patternError'] as String? ?? '',
      taken: values,
    ),
  );

  /// A freeform field's `pattern`; one that does not compile accepts nothing, rather than letting
  /// in what the form's author meant to keep out.
  static RegExp? _freeformPattern(Object? pattern) {
    if (pattern is! String) return null;
    try {
      return RegExp(pattern);
    } on FormatException {
      return RegExp(r'(?!)');
    }
  }
}

/// Asks for one value of a freeform field, said wrong under the box until it matches [pattern].
class _FreeformValueDialog extends StatefulWidget {
  final String fieldKey, title, patternError;
  final RegExp? pattern;
  final List<String> taken;
  final String? origin;

  const _FreeformValueDialog({
    required this.fieldKey,
    required this.title,
    required this.pattern,
    required this.patternError,
    required this.taken,
    this.origin,
  });

  @override
  State<_FreeformValueDialog> createState() => _FreeformValueDialogState();
}

class _FreeformValueDialogState extends State<_FreeformValueDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    if (widget.pattern case final pattern? when !pattern.hasMatch(value)) return setState(() => _error = widget.patternError);
    Navigator.of(context).pop(widget.taken.contains(value) ? null : value);
  }

  @override
  Widget build(BuildContext context) => HaloDialog(
    title: _formDialogTitle(widget.origin, widget.title),
    content: TextField(
      key: ValueKey('freeform-${widget.fieldKey}-input'),
      controller: _controller,
      autofocus: true,
      autocorrect: false,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _submit(),
      decoration: InputDecoration(errorText: _error),
    ),
    cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.common.cancel)),
    actions: [FilledButton(onPressed: _submit, child: Text(t.common.ok))],
  );
}

/// The `segmented` field's menu segment's value: never an option's, so a
/// tap on it can never be mistaken for a choice.
const _moreSegment = #formRendererMoreSegment;
