// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'scene_view.dart';

/// Where a field sits with no width of its own — a row child without `flex`
/// or `width`. A text field or dropdown is as wide as it is told; told
/// nothing, Flutter throws rather than guess.
const _unboundedFieldWidth = 200.0;

/// One `native…` control: a Material widget, themed by the app.
///
/// The bound value arrives as [number] or [text]; the widget reports through
/// the same change/commit pair the drawn controls use, so the queue, the
/// pending state and the rollback treat both alike.
class _NativeControlView extends StatefulWidget {
  final SceneControl control;
  final double number;
  final String? text;
  final bool disabled;

  /// A text field holds edits the document has not heard about yet; while it
  /// does, a refresh must not overwrite them. [commit] sends them, for an
  /// action that must not overtake them.
  final void Function(bool editing, [VoidCallback? commit]) onEditing;
  final ValueChanged<Object> onChange;
  final VoidCallback onCommit;
  final ValueChanged<String> onSelect;
  const _NativeControlView({
    super.key,
    required this.control,
    required this.number,
    required this.text,
    required this.disabled,
    required this.onEditing,
    required this.onChange,
    required this.onCommit,
    required this.onSelect,
  });
  @override
  State<_NativeControlView> createState() => _NativeControlViewState();
}

class _NativeControlViewState extends State<_NativeControlView> {
  TextEditingController? _field;
  FocusNode? _fieldFocus;

  /// Typed since the last commit, or a slider mid-drag. Focus alone is not
  /// editing: a field that was only clicked into follows the document, and
  /// commits nothing on blur.
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    if (widget.control.kind == 'nativeTextField') {
      _field = TextEditingController(text: widget.text);
      _fieldFocus = FocusNode()
        ..addListener(() {
          if (!_fieldFocus!.hasFocus && _editing) _submit();
        });
    }
  }

  @override
  void didUpdateWidget(_NativeControlView old) {
    super.didUpdateWidget(old);
    final field = _field;
    if (field != null && !_editing && field.text != widget.text) {
      field.value = TextEditingValue(
        text: widget.text ?? '',
        selection: TextSelection.collapsed(offset: widget.text?.length ?? 0),
      );
    }
  }

  @override
  void dispose() {
    // Removed mid-typing or mid-drag (Flutter sends no onChangeEnd to an
    // unmounted slider): the edit goes with it, and so must the claim on its
    // value, or no render or patch would ever update that value again.
    if (_editing) widget.onEditing(false);
    _field?.dispose();
    _fieldFocus?.dispose();
    super.dispose();
  }

  void _submit() {
    _editing = false;
    widget.onChange(_field!.text);
    widget.onCommit();
  }

  void _set(Object value) {
    widget.onChange(value);
    widget.onCommit();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.control;
    final enabled = !widget.disabled;
    final icon = c.icon == null ? null : Icon(resolveIconName(c.icon));
    Widget captioned(Widget control, VoidCallback? onTap) => LayoutBuilder(
      builder: (context, box) {
        final caption = Text(c.label, maxLines: 1, overflow: TextOverflow.ellipsis);
        return MergeSemantics(
          child: InkWell(
            onTap: onTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                control,
                const SizedBox(width: Space.sm),
                if (box.hasBoundedWidth) Flexible(child: caption) else caption,
              ],
            ),
          ),
        );
      },
    );
    Widget sized(Widget field) => LayoutBuilder(
      builder: (context, box) => box.hasBoundedWidth ? field : SizedBox(width: _unboundedFieldWidth, child: field),
    );
    final selected = c.options?.map((o) => o.value).where((v) => c.multi ? (widget.text ?? '').split(',').contains(v) : v == widget.text).toSet();
    switch (c.kind) {
      case 'nativeButton':
        Widget button(VoidCallback? onPressed) {
          final label = Text(c.label, maxLines: 1, overflow: TextOverflow.ellipsis);
          return switch (c.variant) {
            // The label is still its name, for a screen reader; there are no tooltips to show it.
            'icon' => IconButton(
              onPressed: onPressed,
              icon: Icon(resolveIconName(c.icon), semanticLabel: c.label),
            ),
            'tonal' => FilledButton.tonalIcon(onPressed: onPressed, icon: icon, label: label),
            'outlined' => OutlinedButton.icon(onPressed: onPressed, icon: icon, label: label),
            'text' => TextButton.icon(onPressed: onPressed, icon: icon, label: label),
            _ => FilledButton.icon(onPressed: onPressed, icon: icon, label: label),
          };
        }
        if (c.menu == null) return button(enabled ? widget.onCommit : null);
        return MenuAnchor(
          menuChildren: [for (final item in c.menu!) MenuItemButton(onPressed: () => widget.onSelect(item.event), child: Text(item.label))],
          builder: (context, menu, _) => button(enabled ? () => menu.isOpen ? menu.close() : menu.open() : null),
        );
      case 'nativeSlider':
        final steps = ((c.max - c.min) / c.step).round();
        return MergeSemantics(
          child: Semantics(
            label: c.label,
            child: Slider(
              value: c.clamp(widget.number),
              min: c.min,
              max: c.max,
              // Past a hundred, tick marks are a grey smear; `_change` still
              // snaps every value to the step.
              // Only when the steps divide the range: otherwise the ticks and
              // `_change`'s snapping disagree and the thumb jumps back.
              divisions: steps > 0 && steps <= 100 && (steps * c.step - (c.max - c.min)).abs() < 1e-9 * (c.max - c.min) ? steps : null,
              label: c.valueLabels == null ? null : c.describe(widget.number),
              onChangeStart: (_) => widget.onEditing(_editing = true),
              onChanged: enabled ? (v) => widget.onChange(v) : null,
              onChangeEnd: (_) {
                _editing = false;
                widget.onCommit();
              },
            ),
          ),
        );
      case 'nativeTextField':
        return sized(
          TextField(
            controller: _field,
            focusNode: _fieldFocus,
            enabled: enabled,
            selectAllOnFocus: false,
            decoration: poloFieldDecoration(context, c.label, hintText: c.placeholder),
            inputFormatters: [LengthLimitingTextInputFormatter(sceneStringMaxLength)],
            onChanged: (text) {
              if (!_editing) widget.onEditing(_editing = true, _submit);
              if (c.continuous) widget.onChange(text);
            },
            onSubmitted: (_) => _submit(),
          ),
        );
      case 'nativeDropdown':
        // A DropdownButton, not a DropdownButtonFormField: the value is the
        // document's, and a FormField keeps one of its own.
        return sized(
          InputDecorator(
            decoration: poloFieldDecoration(context, c.label),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selected!.firstOrNull,
                hint: c.placeholder == null ? null : Text(c.placeholder!),
                isDense: true,
                isExpanded: true,
                icon: dropdownTrailingIcon,
                menuMaxHeight: dropdownMenuMaxHeight(context),
                items: [
                  for (final o in c.options!)
                    DropdownMenuItem(
                      value: o.value,
                      child: Text(o.label, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: enabled ? (v) => v == null ? null : _set(v) : null,
              ),
            ),
          ),
        );
      case 'nativeSwitch':
        final on = widget.number != 0;
        return captioned(Switch(value: on, onChanged: enabled ? (v) => _set(v ? 1.0 : 0.0) : null), enabled ? () => _set(on ? 0.0 : 1.0) : null);
      case 'nativeCheckbox':
        final on = widget.number != 0;
        return captioned(Checkbox(value: on, onChanged: enabled ? (v) => _set(v == true ? 1.0 : 0.0) : null), enabled ? () => _set(on ? 0.0 : 1.0) : null);
      case 'nativeRadio':
        return Semantics(
          label: c.label,
          container: true,
          child: RadioGroup<String>(
            groupValue: selected!.firstOrNull,
            onChanged: (v) => v == null || !enabled ? null : _set(v),
            child: Wrap(
              spacing: Space.md,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final o in c.options!)
                  MergeSemantics(
                    child: InkWell(
                      onTap: enabled ? () => _set(o.value) : null,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Radio<String>(value: o.value, enabled: enabled),
                          Text(o.label),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      case 'nativeSegmented':
        return Semantics(
          label: c.label,
          container: true,
          child: SegmentedButton<String>(
            // MDI-only UI: no framework check mark on the selected segment.
            showSelectedIcon: false,
            segments: [for (final o in c.options!) ButtonSegment(value: o.value, label: Text(o.label))],
            selected: selected!,
            multiSelectionEnabled: c.multi,
            emptySelectionAllowed: c.multi || selected.isEmpty,
            // Joined in option order, whatever order they were tapped in.
            onSelectionChanged: enabled ? (picked) => _set(c.options!.map((o) => o.value).where(picked.contains).join(',')) : null,
          ),
        );
      case 'nativeChip':
        final avatar = icon;
        if (c.value == null) return ActionChip(avatar: avatar, label: Text(c.label), onPressed: enabled ? widget.onCommit : null);
        return FilterChip(
          avatar: avatar,
          // Material paints the check over the avatar; with an icon, the
          // selected fill alone says it is on.
          showCheckmark: avatar == null,
          label: Text(c.label),
          selected: widget.number != 0,
          onSelected: enabled ? (v) => _set(v ? 1.0 : 0.0) : null,
        );
      default: // nativeText
        final n = widget.number;
        final shown = c.value == null ? c.label : widget.text ?? (n == n.roundToDouble() ? n.toInt().toString() : n.toString());
        return Text(
          shown,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: switch (c.align) {
            'center' => TextAlign.center,
            'end' => TextAlign.end,
            _ => TextAlign.start,
          },
          style: panelTextRole(context, c.style ?? 'body'),
        );
    }
  }
}
