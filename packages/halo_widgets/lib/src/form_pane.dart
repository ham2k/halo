// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The two ways a declared form is PRESENTED: over the surface that opened it,
// as a Modal Pane or as a dialog. The form itself — every element type, and
// the state behind them — is the form_renderer.dart library, it and its parts;
// this is only the shell around one, kept apart because that library's files
// have a size budget and the shell is the part of it that answers to nothing
// else.

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter_markdown/flutter_markdown.dart' show MarkdownSizedImageBuilder;
import 'package:material_ui/material_ui.dart';
import 'package:halo_i18n/halo_i18n.dart';

import 'form_renderer.dart';
import 'halo_dialog.dart';
import 'halo_markdown.dart';
import 'modal_pane.dart';
import 'origin_line.dart';
import 'spacing.dart';

/// [showFormDialog]'s Modal Pane counterpart (see modal_pane.dart): the same
/// form-definition engine presented via [showModalPane], so on XS/S shirt
/// sizes it fills the screen instead of cramming a fixed-width AlertDialog.
/// For pane-sized forms (the QSO full editor); one-or-two-field prompts
/// should keep using [showFormDialog]. Completes with the submitted values,
/// or null on Cancel/close. `barrierDismissible: false` for the same reason
/// showFormDialog passes it to showDialog — a stray tap outside must not
/// discard in-progress edits (the title bar's close button still cancels).
///
/// `scrollable: false` + own Cancel/Save footer, NOT FormRenderer's built-in
/// `showActions` row: that row sits at the bottom of the form content, so on
/// a form taller than the pane it scrolls out of reach — Save must stay
/// pinned below the scrolling fields, same as showFormDialog's action bar.
Future<Map<String, dynamic>?> showFormPane(
  BuildContext context, {
  required Map<String, dynamic> formDefinition,
  required Map<String, dynamic> initialState,
  FormValidator? validator,
  FormTransformer? transformer,
  FormOnChange? onChange,
  FormAction? onAction,
  FormManageAccount? onManageAccount,
  FormOpenLink? onOpenLink,
  bool developerMode = false,
  String? saveLabel,

  /// A destructive action for the footer, beside Cancel and in its own
  /// colour. The PANE CLOSES FIRST and then the callback runs, so the
  /// callback owns only the confirmation. A caller cannot pop it itself
  /// safely: it holds the context it opened the pane from, and popping
  /// through that removes whatever route is topmost — a menu overlay from
  /// one of the form's own select fields, say — leaving the editor open
  /// over equipment that is being deleted underneath it.
  ({String label, VoidCallback onPressed, Color color, IconData? icon})? destructiveAction,

  /// A second thing the operator can do with what they are editing, sitting
  /// beside Save — the equipment editor's "Report this radio".
  ///
  /// Unlike [destructiveAction] the pane STAYS OPEN and the callback runs over
  /// it: this is not a way out of the form, and an operator who reports a
  /// radio and then decides not to report it must find their edits where they
  /// left them. So whatever the callback opens has to be a route of its own.
  ({String label, VoidCallback onPressed})? secondaryAction,

  /// Rebuilds the element list on a timer while the pane is open, for a form
  /// describing something that changes underneath it — the serial port
  /// picker, whose options are whatever is plugged in this second.
  ///
  /// The result is pushed only when it DIFFERS from what is on screen. An
  /// unchanged list must not be republished: it rebuilds every field, which
  /// closes an open dropdown menu under the operator's cursor — so a picker
  /// nobody has touched a cable for stays perfectly still.
  ({Duration every, Future<List<Map<String, dynamic>>> Function() build})? refreshElements,

  /// A form whose [onChange] is the write: each field is heard as it is left, a text field also
  /// once typing in it pauses, and a change still pausing when the pane closes is heard as it goes.
  /// The footer's way out is Done, with no Save or Cancel. Done checks every field as Save does, and
  /// so does every other way out (a tap outside, Escape, the close button): a field that fails
  /// blocks the save of every edit, so the pane stays open on it, saying why. Completes with the
  /// values once they all pass.
  bool savesAsEdited = false,

  /// A form that saves as edited whose edits are taken back as a whole on the way out — the
  /// editor of equipment added a moment ago from a picker, where backing out means "I did not
  /// want it after all". The footer is Cancel and Save instead of Done, and every way out but
  /// Save (a tap outside, Escape, the close button) is Cancel: the PANE CLOSES FIRST, then this
  /// runs, as [destructiveAction] does. Save checks every field, as Done does.
  VoidCallback? onDiscard,
}) {
  assert(
    onDiscard == null || (savesAsEdited && destructiveAction == null),
    'onDiscard is the way out of a form that saves as edited, in place of its destructive action',
  );
  final formKey = GlobalKey<FormRendererState>();
  final submittingNotifier = ValueNotifier<bool>(false);
  // An action (or an actionable select option) can replace the element
  // list mid-edit — a newly-granted device becoming a selectable option,
  // say — so `formDefinition['elements']` can't just be handed to
  // [FormRenderer] once; this is what [FormRenderer.onElementsChanged]
  // pushes into.
  final elementsNotifier = ValueNotifier<List<Map<String, dynamic>>>((formDefinition['elements'] as List?)?.cast<Map<String, dynamic>>() ?? const []);

  return showModalPane<Map<String, dynamic>>(
    context,
    title: formDefinition['title'] as String?,
    // Not a form whose dismissal discards: a stray click beside a device just added would throw
    // it away with everything typed into it. Escape, the close button and Cancel are meant.
    barrierDismissible: savesAsEdited && onDiscard == null,
    scrollable: false,
    closeLabel: t.common.close,
    builder: (context) => ValueListenableBuilder<bool>(
      valueListenable: submittingNotifier,
      // While a submit's async validators/transformers are in flight the
      // pane must not be dismissible — the pane's title-bar close button,
      // Escape, and the XS/S back button would otherwise pop null mid-submit
      // and silently discard edits the user explicitly saved (submit()'s
      // mounted guard drops the result).
      // All three dismissal paths go through Navigator.maybePop (see
      // modal_pane.dart), which this PopScope blocks; the deliberate pops
      // below (Save's onSubmit, the footer's Cancel) call pop() directly
      // and are unaffected.
      // A form that saves as edited is never popped by a dismissal: each one checks the fields
      // first, as Done does, and the submit pops it.
      builder: (context, isSubmitting, child) => PopScope(
        canPop: !isSubmitting && !savesAsEdited,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop || isSubmitting || !savesAsEdited) return;
          if (onDiscard == null) {
            unawaited(formKey.currentState?.submit());
          } else {
            Navigator.of(context).pop(null);
            onDiscard();
          }
        },
        child: child!,
      ),
      // min + Flexible, not max + Expanded: the Column asks for only the
      // height the form needs, so the dialog card shrink-wraps a short form
      // instead of stranding the footer at the bottom of a full-height card.
      // spaceBetween is what keeps the footer pinned when the box is taller
      // than the form anyway (the full-screen presentation, which IS the
      // screen): the slack falls between the fields and the footer.
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            // A sliver viewport, shrink-wrapped: the form's own section bands
            // pin (docs/design/user-interface.md § Settings lists), which a
            // plain scroll view cannot do, while the pane still sizes to a
            // short form rather than filling the card.
            //
            // The horizontal inset rides the row theme rather than padding
            // the viewport: a FILLED band (`style: 'category'`) runs to the
            // pane's edges, and a padded viewport would leave it floating in
            // a gutter. Every row reads the same theme, so they land where
            // the padding used to put them.
            child: ListTileTheme.merge(
              contentPadding: const EdgeInsets.symmetric(horizontal: Space.xxl),
              child: CustomScrollView(
                shrinkWrap: true,
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(vertical: Space.lg),
                    sliver: _PeriodicElements(
                      // Owned by a widget rather than started beside the route:
                      // the timer then dies with the tree that shows the form,
                      // whichever way that tree goes away.
                      refresh: refreshElements,
                      elements: elementsNotifier,
                      child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                        valueListenable: elementsNotifier,
                        builder: (context, elements, _) => FormRenderer(
                          key: formKey,
                          formDefinition: {...formDefinition, 'elements': elements, if (savesAsEdited) 'commitAfterPause': true},
                          initialState: initialState,
                          validator: validator,
                          transformer: transformer,
                          onChange: onChange,
                          onAction: onAction,
                          onElementsChanged: (updated) => elementsNotifier.value = updated,
                          onManageAccount: onManageAccount,
                          onOpenLink: onOpenLink,
                          developerMode: developerMode,
                          // The pane's own title bar already shows formDefinition['title'].
                          showTitle: false,
                          showActions: false,
                          sliver: true,
                          submittingNotifier: submittingNotifier,
                          onSubmit: (values) => Navigator.of(context).pop(values),
                          onCancel: () => Navigator.of(context).pop(null),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: submittingNotifier,
            builder: (context, isSubmitting, _) => Container(
              decoration: haloDialogFooterBandDecoration(context),
              padding: const EdgeInsets.symmetric(horizontal: Space.xxl, vertical: Space.lg),
              child: savesAsEdited && onDiscard != null
                  ? formActionsRow(
                      saveLabel: saveLabel,
                      isSubmitting: isSubmitting,
                      onCancel: () {
                        Navigator.of(context).pop(null);
                        onDiscard();
                      },
                      onSave: () => formKey.currentState?.submit(),
                      secondary: secondaryAction,
                    )
                  : savesAsEdited
                  ? _doneFooter(context, onDone: () => formKey.currentState?.submit(), destructiveAction: destructiveAction, secondaryAction: secondaryAction)
                  : formActionsRow(
                      saveLabel: saveLabel,
                      isSubmitting: isSubmitting,
                      onCancel: () => Navigator.of(context).pop(null),
                      onSave: () => formKey.currentState?.submit(),
                      destructive: destructiveAction == null
                          ? null
                          : (
                              label: destructiveAction.label,
                              color: destructiveAction.color,
                              icon: destructiveAction.icon,
                              // This context is INSIDE the pane, so the pop is
                              // the pane's own, not whatever happens to be on top
                              // of the caller's navigator.
                              onPressed: () {
                                Navigator.of(context).pop(null);
                                destructiveAction.onPressed();
                              },
                            ),
                      // Passed through untouched — no pop, deliberately: see
                      // [secondaryAction]'s doc.
                      secondary: secondaryAction,
                    ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Rebuilds [elements] on a timer for as long as this is in the tree — see
/// [showFormPane]'s `refreshElements`. A widget rather than a timer started
/// beside the route, so it is the TREE's life that bounds it: a pane popped
/// normally and a test tearing the tree down both end it, and neither leaves
/// a timer enumerating hardware for a form nobody is looking at.
class _PeriodicElements extends StatefulWidget {
  final ({Duration every, Future<List<Map<String, dynamic>>> Function() build})? refresh;
  final ValueNotifier<List<Map<String, dynamic>>> elements;
  final Widget child;

  const _PeriodicElements({required this.refresh, required this.elements, required this.child});

  @override
  State<_PeriodicElements> createState() => _PeriodicElementsState();
}

class _PeriodicElementsState extends State<_PeriodicElements> {
  Timer? _timer;
  var _refreshing = false;

  @override
  void initState() {
    super.initState();
    final refresh = widget.refresh;
    if (refresh == null) return;
    _timer = Timer.periodic(refresh.every, (_) => unawaited(_tick(refresh.build)));
  }

  Future<void> _tick(Future<List<Map<String, dynamic>>> Function() build) async {
    // A tick landing while the previous build is still out would enumerate
    // twice over; skipping is right rather than queueing, since the next tick
    // asks the same question again anyway.
    if (_refreshing) return;
    _refreshing = true;
    try {
      final rebuilt = await build();
      // Only once it DIFFERS. An unchanged republish rebuilds every field,
      // which closes an open dropdown menu under the operator's cursor — so a
      // picker nobody has plugged a cable for stays perfectly still.
      if (mounted && !const DeepCollectionEquality().equals(rebuilt, widget.elements.value)) {
        widget.elements.value = rebuilt;
      }
    } catch (e) {
      // Skip the tick, keep the timer. The callback enumerates real hardware
      // and reads live equipment state, so it can throw — and without this
      // every throw is an unhandled async error, repeating for as long as the
      // pane stays open with nothing to stop it. The form goes on showing
      // what it last had, which is the right answer for one missed look.
      debugPrint('[form] periodic element refresh failed: $e');
    } finally {
      _refreshing = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// A [showFormPane] footer that saves as it is edited: [destructiveAction] at the leading edge,
/// closing the pane first as Save's footer does, [secondaryAction] over it, and Done ([onDone]).
Widget _doneFooter(
  BuildContext context, {
  required VoidCallback onDone,
  required ({String label, VoidCallback onPressed, Color color, IconData? icon})? destructiveAction,
  required ({String label, VoidCallback onPressed})? secondaryAction,
}) {
  Widget label(String text) => Text(text, maxLines: 1, softWrap: false, overflow: TextOverflow.ellipsis);
  return haloDialogFooterRow(
    destructive: switch (destructiveAction) {
      null => null,
      final action => TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: action.color),
        onPressed: () {
          Navigator.of(context).pop(null);
          action.onPressed();
        },
        icon: action.icon == null ? null : Icon(action.icon),
        label: label(action.label),
      ),
    },
    secondary: switch (secondaryAction) {
      null => null,
      final action => TextButton(onPressed: action.onPressed, child: label(action.label)),
    },
    cancel: TextButton(onPressed: onDone, child: label(t.common.done)),
  );
}

/// Helper function to display the FormRenderer inside an AlertDialog.
Future<Map<String, dynamic>?> showFormDialog(
  BuildContext context, {
  required Map<String, dynamic> formDefinition,
  required Map<String, dynamic> initialState,
  FormValidator? validator,
  FormTransformer? transformer,
  FormOnChange? onChange,
  FormAction? onAction,
  FormManageAccount? onManageAccount,
  FormOpenLink? onOpenLink,
  bool developerMode = false,
  String? saveLabel,
  bool settingsList = false,

  /// A destructive action for the footer's leading edge, as
  /// `showFormPane`'s: the dialog closes first, completing with null, and
  /// then the callback runs.
  ({String label, VoidCallback onPressed, Color color, IconData? icon})? destructiveAction,

  /// How the form's markdown draws its images: an extension's form, its own
  /// (see [MarkdownImages]). Passed in rather than read from above, because
  /// the dialog's route sits outside the caller's tree. Null draws each as
  /// its alt text.
  MarkdownSizedImageBuilder? markdownImages,

  /// Who the form is from, when that is not the app ([OriginLine]).
  String? origin,
}) {
  final theme = Theme.of(context);
  final formKey = GlobalKey<FormRendererState>();
  final submittingNotifier = ValueNotifier<bool>(false);

  // As showFormPane's: an action can replace the element list mid-edit — a device added from a
  // select's "Add New…" becoming one of its options.
  final elementsNotifier = ValueNotifier<List<Map<String, dynamic>>>((formDefinition['elements'] as List?)?.cast<Map<String, dynamic>>() ?? const []);

  return showHaloDialog<Map<String, dynamic>>(
    context: context,
    barrierDismissible: false,
    builder: (context) => HaloDialog(
      wide: true,
      // The shell supplies the header band, its padding AND the title type
      // (the view-header style), so only the subtitle styles itself.
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (origin != null) OriginLine(origin),
          haloDialogTitleText(Text(formDefinition['title'] as String? ?? t.formChrome.formTitle)),
          if (formDefinition['subtitle'] != null) ...[
            const SizedBox(height: Space.xs),
            Text(formDefinition['subtitle'] as String, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ],
        ],
      ),
      // A settings list takes the shell's own list padding — rows to the
      // card's edges, contents inset — rather than a form's prose padding.
      list: settingsList,
      contentPadding: settingsList ? null : const EdgeInsets.fromLTRB(Space.xxl, Space.xl, Space.xxl, Space.xl),
      // Width comes from the shared sizing, and the shell scrolls the body.
      content: _withMarkdownImages(
        markdownImages,
        ValueListenableBuilder<List<Map<String, dynamic>>>(
          valueListenable: elementsNotifier,
          builder: (context, elements, _) => FormRenderer(
            key: formKey,
            formDefinition: {...formDefinition, 'elements': elements},
            initialState: initialState,
            validator: validator,
            transformer: transformer,
            onChange: onChange,
            onAction: onAction,
            onElementsChanged: (updated) => elementsNotifier.value = updated,
            onManageAccount: onManageAccount,
            onOpenLink: onOpenLink,
            developerMode: developerMode,
            settingsList: settingsList,
            origin: origin,
            showActions: false,
            showTitle: false,
            submittingNotifier: submittingNotifier,
            onSubmit: (values) => Navigator.of(context).pop(values),
            onCancel: () => Navigator.of(context).pop(null),
          ),
        ),
      ),
      // The shell's footer band supplies the background and padding.
      actions: [
        ValueListenableBuilder<bool>(
          valueListenable: submittingNotifier,
          builder: (context, isSubmitting, _) => formActionsRow(
            saveLabel: saveLabel,
            isSubmitting: isSubmitting,
            onCancel: () => Navigator.of(context).pop(null),
            onSave: () => formKey.currentState?.submit(),
            destructive: destructiveAction == null
                ? null
                : (
                    label: destructiveAction.label,
                    color: destructiveAction.color,
                    icon: destructiveAction.icon,
                    // This context is the dialog's own, so the pop is too.
                    onPressed: () {
                      Navigator.of(context).pop(null);
                      destructiveAction.onPressed();
                    },
                  ),
          ),
        ),
      ],
    ),
  );
}

Widget _withMarkdownImages(MarkdownSizedImageBuilder? images, Widget child) => images == null ? child : MarkdownImages(builder: images, child: child);
