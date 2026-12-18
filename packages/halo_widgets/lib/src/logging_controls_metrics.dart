// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The logging panel's fixed dimensions, and the vocabulary its main field row
// is laid out in.
//
// Their own file because they are read from every corner of the panel and
// changed almost never — and because the row's sizing rules only make sense
// read together, which they cannot be while they sit a thousand lines apart
// from each other inside the widget that uses them.
//
// Plain logical pixels throughout: the Font Scale setting scales the whole
// interface from one root wrapper (ui-scaling.md), so nothing here is
// multiplied by it.

import 'dart:math' as math;

import 'package:flutter/foundation.dart' show debugPrint, defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';

import 'density.dart';
import 'logging_colors.dart';
import 'spacing.dart';
import 'theme.dart';

/// Horizontal padding around the panel's fields — also handed to
/// `SecondaryControlRow` so its expanded control panel can bleed past it
/// and reach the view's true edges.
const secondaryPanelHorizontalInset = 12.0;

/// How wide a main logging field is, in characters of its own monospace
/// value: never narrower than [min] unless the row runs out of room, [ideal]
/// whenever the row has the room, and no wider than [max] — null for no limit,
/// which only the callsign has. [resolveMainFieldLayout] turns them into
/// pixels; every field states them in characters so that they follow OS text
/// scaling together.
typedef FieldChars = ({int min, int ideal, int? max});

/// A field's [FieldChars] from what it declares, any part of it missing: [min]
/// [defaultFieldMinChars], [ideal] its min, [max] its ideal — and put in order,
/// so a max under the ideal is not a field that shrinks as the row grows.
FieldChars fieldChars({int? min, int? ideal, int? max}) {
  final lo = min ?? defaultFieldMinChars;
  final mid = ideal == null || ideal < lo ? lo : ideal;
  return (min: lo, ideal: mid, max: max == null || max < mid ? mid : max);
}

/// A main field's floor when it declares none. Three characters reads a
/// filled field from an empty one and takes an RST whole — and focusing a
/// field brings it straight back to its ideal, so this is only ever what a
/// field the operator isn't in looks like.
const defaultFieldMinChars = 3;

/// How far under its min a field goes when the row has nothing else left to
/// give: two characters still tell a filled field from an empty one and take
/// a tap.
const fieldFloorChars = 2;

/// The callsign: a full call with a portable suffix (`W1AW/4`) at the least,
/// room for `VP2V/W1AW/P` when there is some, and no limit — past every
/// other field's max, the rest of the row is the callsign's.
const FieldChars callFieldChars = (min: 6, ideal: 10, max: null);

/// The built-in fields after the callsign.
const FieldChars rstFieldChars = (min: 3, ideal: 4, max: 6);
const FieldChars stateFieldChars = (min: 3, ideal: 3, max: 3);
const FieldChars gridFieldChars = (min: 4, ideal: 6, max: 6);

/// The most characters an extension's field may ask for, in any of its
/// counts. Without a ceiling a width written in pixels — `min: 60` — would
/// take a phone's whole row, push the log button off it and look fine on the
/// desktop it was tried on.
const maxFieldChars = 20;

/// An extension's `text`, `options` or `serial` control, from its
/// `input.chars: { min, ideal, max }` (docs/extensions/activities.md). One that
/// declares none asks for six characters, enough for a zone, a serial or a
/// section name — or its `maxLength`, if that is fewer — and may grow to its
/// `maxLength`. Every count stops at [maxFieldChars].
///
/// A declaration the row cannot take as written — not a map, a part that is
/// no count, one past the ceiling, an ideal under the min — still sizes the
/// field from what it can use, and is named on the console once, for [key]:
/// the field comes out a character or two off what was asked, too little for
/// its author to notice on their own.
FieldChars exchangeFieldChars(Map<dynamic, dynamic>? input, {String? key}) {
  final maxLength = _chars(input?['maxLength']);
  final longest = maxLength == null ? 6 : math.min(maxLength, maxFieldChars);
  final fallback = fieldChars(min: math.min(defaultFieldMinChars, longest), ideal: math.min(6, longest), max: longest);
  final declared = input?['chars'];
  if (declared == null) return fallback;
  if (declared is! Map) {
    _reportChars(key, declared, fallback);
    return fallback;
  }

  var adjusted = false;
  int? count(String name, {int least = 1}) {
    final raw = declared[name];
    if (raw == null) return null;
    final chars = _chars(raw, least: least);
    if (chars == null || chars > maxFieldChars) adjusted = true;
    return chars == null ? null : math.min(chars, maxFieldChars);
  }

  // A min of 0 is an optional field, which the row leaves off when short of
  // room (`LoggingEntryRow`).
  final min = count('min', least: 0);
  final ideal = count('ideal');
  final max = count('max');
  // An optional field's ideal is what it shows at, so one left out takes the
  // default rather than the min: an ideal of 0 is a field with no room at all.
  final result = fieldChars(min: min, ideal: ideal ?? (min == 0 ? fallback.ideal : null), max: max ?? (maxLength == null ? null : longest));
  if ((ideal != null && ideal != result.ideal) || (max != null && max != result.max)) adjusted = true;
  if (adjusted) _reportChars(key, declared, result);
  return result;
}

/// A `text` control declared `editable: false`: a field that shows its
/// descriptor's `value` — something the operator sends but never types, such
/// as our own exchange — disabled, out of the focus walk, and never saved.
bool isDisplayOnlyControl(Map<dynamic, dynamic> control) {
  final input = control['input'];
  return input is Map && input['kind'] == 'text' && input['editable'] == false;
}

/// Whether [control] declares `input.ourExchange`: what we send, drawn after
/// the field's value while the operator includes it
/// ([LoggingPreferences.includeOurExchange]).
bool declaresOurExchange(Map<dynamic, dynamic> control) {
  final input = control['input'];
  return input is Map && input['ourExchange'] is String && (input['ourExchange'] as String).trim().isNotEmpty;
}

/// [control] as the row draws it: with [include], its `ourExchange` follows
/// its `suffix` and its `placeholder`, and widens its `ideal` and `max` by as
/// much, up to [maxFieldChars] — past that a long call clips the end of the
/// exchange rather than being adjusted and named on the console. Without,
/// the field is the one the extension sized for its value alone.
Map<String, dynamic> withOurExchange(Map<String, dynamic> control, {required bool include}) {
  if (!include || !declaresOurExchange(control)) return control;
  final input = (control['input'] as Map).cast<String, dynamic>();
  final ours = (input['ourExchange'] as String).trim();
  final chars = exchangeFieldChars(input, key: control['key'] as String?);
  final placeholder = switch (input['placeholder']) {
    final String placeholder => placeholder,
    _ => '',
  };
  final max = chars.max;
  return {
    ...control,
    'input': {
      ...input,
      'suffix':
          '${switch (input['suffix']) {
            final String suffix => suffix,
            _ => '',
          }} $ours',
      'placeholder': placeholder.isEmpty ? ours : '$placeholder $ours',
      'chars': {
        'min': chars.min,
        'ideal': math.min(maxFieldChars, chars.ideal + ours.length + 1),
        if (max != null) 'max': math.min(maxFieldChars, max + ours.length + 1),
      },
    },
  };
}

/// The line between two segments of one pill: the gap the row leaves
/// between them, with the panel showing through.
const segmentDividerWidth = 1.0;

/// Whether [next] continues [previous]'s pill — both name the same `group`.
bool joinsGroup(Map<dynamic, dynamic> previous, Map<dynamic, dynamic> next) {
  final group = previous['group'];
  return group is String && group.isNotEmpty && group == next['group'];
}

/// An exchange control that may leave the logging row: one whose `chars`
/// declare `min: 0` (the row drops it when the others are short of their
/// mins, and the operator can hide it outright with
/// [LoggingPreferences.showOptionalFields]).
bool isOptionalLoggingControl(Map<dynamic, dynamic> control) {
  final input = control['input'];
  if (input is! Map) return false;
  final kind = input['kind'];
  if (kind != 'text' && kind != 'serial' && kind != 'options') return false;
  return exchangeFieldChars(input, key: control['key'] as String?).min == 0;
}

/// The exchange fields among [controls]: each `text`, `options` and `serial`
/// control writing to a ref of one of [activeRefTypes], the operation's own.
/// What the logging row draws as primary fields, and what
/// `ctx.getExchangeFields` answers with.
///
/// `options` rides the same pipeline as `text`: it is a typed exchange field
/// that happens to search a known set, so save, restore, focus cycling, the
/// suggestion rule and the explicit-blank rule all come free by joining here
/// rather than by reimplementing any of them.
Iterable<Map<String, dynamic>> exchangeControls(Iterable<Map<String, dynamic>> controls, Set<String> activeRefTypes) => controls.where((control) {
  final input = control['input'];
  if (input is! Map) return false;
  final kind = input['kind'];
  if (kind != 'text' && kind != 'serial' && kind != 'options') return false;
  return activeRefTypes.contains(input['refType']);
});

/// A control holding our side of the exchange rather than theirs: the serial
/// the app numbers for us. The row and the keyboard keep it with Sent, apart
/// from their fields.
bool isOurLoggingControl(Map<dynamic, dynamic> control) {
  final input = control['input'];
  return input is Map && input['kind'] == 'serial';
}

/// A character count from extension JSON, which arrives as `int` or `double`;
/// anything else, or under [least], is not a count.
int? _chars(Object? value, {int least = 1}) => value is num && value >= least ? value.floor() : null;

/// Once per control and declaration, since the row sizes its fields on every
/// layout.
void _reportChars(String? key, Object? declared, FieldChars used) {
  if (_reportedChars.add('$key $declared')) {
    debugPrint('[extensions] logging field ${key ?? '(no key)'}: chars $declared adjusted to min ${used.min}, ideal ${used.ideal}, max ${used.max}');
  }
}

final Set<String> _reportedChars = {};

/// The gap that precedes a main field: [mainFieldGap] between two fields of
/// one side (ours, or theirs), [mainFieldGroupGap] where a side starts, and
/// [logButtonGap] before the log button itself.
const mainFieldGap = 8.0;
const mainFieldGroupGap = 10.0;
const logButtonGap = 12.0;

/// The Radio control's Station Configuration icon — plain [Icon], not
/// [IconButton], so this is its actual glyph size rather than a tap target.
/// The radio name beside it is capped at 3x this, ellipsized past that.
const stationConfigIconSize = 24.0;

/// Strips Material 3's default toggle-button fill from the Band/Mode
/// dropdowns' trailing arrow — see the wrapping `IconButtonTheme` at each
/// `DropdownMenu` for why one exists at all. Shared so the two can't drift.
const dropdownArrowTheme = IconButtonThemeData(
  style: ButtonStyle(
    backgroundColor: WidgetStatePropertyAll(Colors.transparent),
    padding: WidgetStatePropertyAll(EdgeInsets.zero),
    minimumSize: WidgetStatePropertyAll(Size.zero),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  ),
);

/// The left+right `contentPadding` `poloFieldDecoration` (theme.dart) gives a
/// main field, before the text scaler is applied to it.
const mainFieldContentPadding = 8.0;

/// The left+right padding Material adds to every `filled` field **on top of**
/// `contentPadding`, of its own accord: `input_decorator.dart`'s
/// `_kInputExtraPadding`, 4 a side, not text-scaled and not exposed by any
/// `InputDecoration` field.
///
/// The row can still have it back. A **negative** content padding cancels it
/// exactly — nothing in `InputDecorator` requires a positive one — which is
/// what lets a fully squeezed field run its value right to its own edge
/// instead of stopping 8pt short with no way to say otherwise.
const materialFilledInputGap = 8.0;

/// The strip `RenderEditable` keeps clear for the caret — its 1pt gap plus
/// the 2pt cursor. Without it a value that exactly fills its field has its
/// last character scrolled out from under the cursor.
const caretAllowance = 3.0;

/// How long a main field takes to reach a new width. Deliberately brief: once
/// the row is squeezed it reflows on every focus move, and anything slower
/// reads as the layout lagging behind the keyboard rather than following it.
const fieldWidthDuration = Duration(milliseconds: 100);

/// One of the main logging fields that follow the callsign, as the row needs
/// it: the gap before it, its width in characters, the node whose focus
/// exempts it from being squeezed, and how to build it at whatever width and
/// inner padding it ends up with.
typedef MainField = ({double gapBefore, FieldChars chars, FocusNode focusNode, Widget Function(double width, double padding, Duration duration) build});

/// One main logging field as everything OUTSIDE the row needs it: what it is
/// called, what the operator has typed into it, and the hint standing in while
/// they have not.
///
/// [hint] is what lets a peer's block tell the operator's own answers from the
/// app's without a second channel saying so: an untouched field carries an
/// empty controller and its suggestion here. A report is the case that needs
/// it — `_rstOrDefault` folds the placeholder into the DRAFT, where a default
/// `59` and a typed `59` become the same three characters.
///
/// [skipFocus] takes the field out of the Space and Tab cycle while leaving it
/// on the row and within reach of the arrow keys — for a field the operator
/// only visits to correct, like the serial number we send
/// (docs/design/logging-fields.md, "Moving between the main fields").
typedef PrimaryField = ({String key, String label, FocusNode focus, TextEditingController controller, String? hint, bool skipFocus});

/// What [resolveMainFieldLayout] settles on for the
/// row: a width for each trailing field, and — once even the floors don't fit
/// — how much of the declared gaps survives and how much horizontal padding is
/// left inside every field, callsign included.
typedef MainFieldLayout = ({List<double> widths, double gapScale, double fieldPadding});

/// Shared look for the main logging row (Their call/Sent/Rcvd and the rest) —
/// same font size across all of them, built on the app-wide field styling
/// (theme.dart), tinted to read against the area's ground.
TextStyle mainFieldStyle(BuildContext context, {required FontWeight fontWeight}) => haloMonoStyle(context, fontSize: 14, fontWeight: fontWeight);

/// The main fields' caret height on iOS and macOS. `RenderEditable` draws an
/// Apple caret 2pt taller than the `cursorHeight` it is given (default: the
/// line height, so 2pt over it), and every other platform's 4pt shorter,
/// centered on the line — null, Flutter's own, already sits inside the
/// digits there. In a [tightFieldsOf] field the Apple caret spans exactly
/// the value's line; in a standard one it stands 2pt short of it, since the
/// default otherwise stands well above the mono digits beside it. Branched on `defaultTargetPlatform`, the same
/// switch `RenderEditable` draws by.
///
/// Cached per style and text scaler: every main field asks on every build,
/// which is every keystroke.
double? mainFieldCursorHeight(BuildContext context) {
  if (defaultTargetPlatform != TargetPlatform.iOS && defaultTargetPlatform != TargetPlatform.macOS) return null;
  final style = Theme.of(context).textTheme.bodyLarge?.merge(mainFieldStyle(context, fontWeight: FontWeight.w500));
  final scaler = MediaQuery.textScalerOf(context);
  final tightness = fieldTightnessOf(context);
  return _cursorHeights.putIfAbsent((style, scaler, tightness), () {
    final painter = TextPainter(
      text: TextSpan(text: ' ', style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    );
    try {
      return painter.preferredLineHeight - (4 - 2 * tightness);
    } finally {
      painter.dispose();
    }
  });
}

/// Bounded in practice: the tightness takes a value between 0 and 1 only
/// for the frames of a keyboard's slide, and those are few and repeat.
final _cursorHeights = <(TextStyle?, TextScaler, double), double>{};

/// The logging panel's theme: [accentTheme] with every field's label and
/// underline reading clearly against the area's tinted ground, without
/// touching the rest of the theme (the log button keeps its own deliberate
/// primaryContainer styling).
///
/// On the dense rungs ([LayoutDensity.isDense]) it also opts the panel's
/// fields into [tightFieldsOf], by [LayoutDensity.denseOf] so it blends while
/// the keyboard moves the panel across that boundary: a compact input
/// `visualDensity` (desktop's own default, and on a phone what holds each
/// field to its rung instead of 8pt taller), the [tightFieldLineHeight] `bodyLarge` a field's
/// value, hint and label build on, and a 13pt resting `labelStyle`. That style
/// never paints where labels always float, but its size sets the gap Material
/// leaves between label and value: at the floating size the gap fits the label
/// that actually paints. A dialog opened from the panel gets the theme from
/// before that ([TightFieldsScope]).
class LoggingPanelTheme extends StatelessWidget {
  final ThemeData accentTheme;
  final Widget child;

  const LoggingPanelTheme({super.key, required this.accentTheme, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = LoggingColors.fromTheme(accentTheme);
    final base = accentTheme.copyWith(
      inputDecorationTheme: accentTheme.inputDecorationTheme.copyWith(
        // Matches app-polo's H2kTextInput, whose fields sit on a near-white
        // `colors.background` fill regardless of the panel's own tinted
        // ground.
        filled: true,
        fillColor: colors.fieldBackground,
        // Plain, in place of the app theme's, which resolves by state and
        // would draw an unfilled field's line under these filled ones: fainter
        // on a closed log's disabled fields (see [haloFilledDecoration]).
        border: const UnderlineInputBorder(),
        labelStyle: TextStyle(color: colors.text.withValues(alpha: 0.85)),
        floatingLabelStyle: TextStyle(color: colors.text),
        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: colors.text.withValues(alpha: 0.4))),
        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: colors.accent, width: 4)),
      ),
    );
    final tightness = LayoutDensity.denseOf(context);
    // The same two widgets whichever the rung: a tree that changed shape as
    // the keyboard moved the density would remount the panel, and its fields
    // would lose their focus and their text.
    return TightFieldsScope(
      untightened: tightness > 0 ? base : null,
      child: Theme(data: tightness > 0 ? _tightened(base, tightness) : base, child: child),
    );
  }

  static ThemeData _tightened(ThemeData base, double tightness) {
    double blend(double from, double to) => from + (to - from) * tightness;
    final bodyLarge = base.textTheme.bodyLarge;
    return base.copyWith(
      textTheme: base.textTheme.copyWith(bodyLarge: bodyLarge?.copyWith(height: blend(bodyLarge.height ?? tightFieldLineHeight, tightFieldLineHeight))),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        visualDensity: VisualDensity.lerp(base.inputDecorationTheme.visualDensity ?? base.visualDensity, VisualDensity.compact, tightness),
        labelStyle: base.inputDecorationTheme.labelStyle?.copyWith(fontSize: blend(bodyLarge?.fontSize ?? 13, 13)),
      ),
      extensions: [...base.extensions.values, FieldTightness(tightness)],
    );
  }
}

/// The logging panel's gap between its info area and its main fields, and
/// below the fields (above them when the panel sits above the log); half of
/// it under the pill strip. Narrower only on the dense rungs: `normal` and
/// above keep the standard [Space.md], a tie the density ladder's
/// strictly-increasing metrics cannot hold.
double loggingRowGapOf(BuildContext context) => LayoutDensity.lerpOf(
  context,
  (density) => switch (density) {
    LayoutDensity.densest => Space.xs,
    LayoutDensity.dense => Space.sm,
    _ => Space.md,
  },
);

/// A main field's decoration, with the label always pinned to the top-left
/// corner (not the "large placeholder until focused" default) so the row's
/// shape doesn't shift as you type.
///
/// [horizontalPadding] is the field's **total** effective left+right inset,
/// the last thing the row gives up when the fields won't fit at their floors
/// (see [resolveMainFieldLayout]). Effective, so [materialFilledInputGap]
/// comes out of it here: at full padding that leaves exactly the content
/// padding the theme asks for, and at zero it leaves a negative one that
/// cancels Material's own.
///
/// The vertical padding is left alone: it sets the row's height, and
/// squeezing that would move every control and the submit button as the
/// panel narrowed.
InputDecoration mainFieldDecoration(BuildContext context, String label, {String? hintText, required double horizontalPadding}) {
  final base = poloFieldDecoration(
    context,
    label,
    labelColor: LoggingColors.of(context).text,
    hintText: hintText,
    // A squeezed field is narrower than its own label ("Their call" over 6
    // characters, "State" over 2), and a label left to wrap makes the
    // decorator taller — which through the row's IntrinsicHeight widens the
    // submit button, taking back more room than the squeeze just found.
    labelMaxLines: 1,
  );
  final side = (horizontalPadding - materialFilledInputGap) / 2;
  final padding = base.contentPadding! as EdgeInsets;
  return base.copyWith(
    contentPadding: padding.copyWith(left: side, right: side),
  );
}

/// [label] marked as a field that moves focus on by itself once its value is
/// complete — an `*` after it, the mark the Auto-advance Fields setting's
/// description points to. Only while the setting is on: off, nothing moves,
/// and a mark would promise a move that never comes.
String autoAdvanceLabel(String label, {required bool advances}) => advances ? '$label *' : label;

/// Which of a control's two labels a field [width] wide can actually show.
///
/// A main field is routinely narrower than its own label — that is what
/// [mainFieldDecoration]'s `labelMaxLines: 1` exists for, and an ellipsized
/// "QP Loca…" names the field no better than nothing does. An extension that
/// declares a `shortLabel` gets it used instead, at the width where the full
/// one stops fitting; the ellipsis stays the last resort for a field too narrow
/// for either.
///
/// [horizontalPadding] is the field's FULL inset — the same number
/// [mainFieldDecoration] is given.
///
/// Two corrections stand between that and what the label may paint in, and
/// getting either wrong shows the short label at every width:
///
///  * a FLOATING label is painted at [floatingLabelScale], and `InputDecorator`
///    lays it out at full size and then shrinks it — so it is given
///    `1 / floatingLabelScale` of the room it will occupy, and the measurement
///    here, which is also at full size, is compared against that;
///  * Material's own [materialFilledInputGap] is added to the CONTENT, not to
///    the label, so the label keeps the part of it that
///    [mainFieldDecoration] gave back as negative content padding.
///
/// [mainFieldLabelWidth] is the arithmetic, kept apart because the only honest
/// test of it renders a real field and compares the two.
String mainFieldLabel(BuildContext context, {required String label, String? shortLabel, required double width, required double horizontalPadding}) {
  if (shortLabel == null || shortLabel.isEmpty || shortLabel == label) return label;
  final available = mainFieldLabelWidth(width: width, horizontalPadding: horizontalPadding);
  return textWidth(context, label, poloFieldLabelStyle(context)) <= available ? label : shortLabel;
}

/// What `InputDecorator` gives a [mainFieldDecoration] label to lay out in,
/// measured at the label's own font size rather than the size it paints at.
double mainFieldLabelWidth({required double width, required double horizontalPadding}) =>
    (width - horizontalPadding + materialFilledInputGap) / floatingLabelScale;

/// Material's `_kFinalLabelScale` — private, and the reason
/// [mainFieldLabelWidth] is pinned by a test against a rendered field rather
/// than trusted.
const floatingLabelScale = 0.75;

/// What the row's arithmetic measures once per layout: one character of the
/// main fields' monospace value, and the full padding a field carries — the
/// theme's own content padding, which scales with OS text size, plus
/// Material's fixed extra, which doesn't. The padding is the row's to give
/// away; the characters are not.
///
/// Measured, so every width stated in characters tracks OS/accessibility text
/// scaling together — a 6-character width measured at one scale and
/// hardcoded would be five characters at the next.
typedef MainFieldMetrics = ({double charWidth, double fullPadding});

MainFieldMetrics mainFieldMetrics(BuildContext context) => (
  charWidth: textWidth(context, 'W' * 10, mainFieldStyle(context, fontWeight: FontWeight.w500)) / 10,
  fullPadding: mainFieldContentPadding * MediaQuery.textScalerOf(context).scale(1.0) + materialFilledInputGap,
);

/// The width [chars] characters of value paint at, plus the caret's reserved
/// strip — everything a field needs EXCEPT its own horizontal padding, which
/// the row adds because it can take that padding away again.
double mainFieldValueWidth(MainFieldMetrics metrics, int chars) => chars * metrics.charWidth + caretAllowance;

/// Resolves how the main logging row fills [maxWidth], and whether it had to
/// squeeze anything to do it. Every field's [FieldChars] become pixels through
/// [metrics].
///
/// The row is filled in this order:
///
/// 1. **Every field at its min**, the callsign ([call]) included — and the
///    **focused field at its ideal**, so a squeezed row stays usable to type
///    in. That ideal counts as the focused field's min everywhere below: the
///    others wait short of their ideals for it, and short of even that the
///    gaps and padding give way before the callsign's own min does.
/// 2. **The callsign to its ideal.**
/// 3. **The other fields to their ideals**, the room shared in proportion to
///    what each still needs, so they all arrive together.
/// 4. **Every field toward its max**, the callsign included, the room shared
///    in proportion to the width each already has: the wider field gets more
///    of it. A field at its max drops out; the callsign has none, so past
///    every other max the rest of the row is its.
///
/// When even the mins don't fit, the gaps between the fields and the padding
/// inside them go first, together and *gradually* — a single fraction of both,
/// falling with the width rather than snapping off at some breakpoint. With
/// those gone the fields go under their mins, down to [fieldFloorChars], each
/// in proportion to what it has above that so they reach it together; the
/// focused field keeps its ideal. Past that the callsign gives up its own min
/// — the last thing left to give, and a callsign field too narrow reads better
/// than a row of overflow stripes.
///
/// The callsign is never in [fields]: it is `Expanded` over what they leave,
/// so its share here is only reserved, never returned.
///
/// [honorFocus] false lays the row out as if no field had focus — for a
/// decision that must not flip as focus moves along the row.
///
/// `squeezed` says something besides the focused field is under its ideal —
/// another field, the callsign, or the gaps and padding. The row's own focus
/// listener reads it: the focused field renders at its ideal, which only
/// happens if a focus change rebuilds — and off a row where everything has its
/// ideal it would be a rebuild that changes nothing.
({MainFieldLayout layout, bool squeezed}) resolveMainFieldLayout({
  required List<MainField> fields,
  required double maxWidth,
  required double buttonWidth,
  required MainFieldMetrics metrics,
  FieldChars call = callFieldChars,
  bool honorFocus = true,
}) {
  double px(int chars) => mainFieldValueWidth(metrics, chars);
  final fullPadding = metrics.fullPadding;
  var fullGaps = logButtonGap;
  for (final field in fields) {
    fullGaps += field.gapBefore;
  }

  // The gaps and padding, solved rather than iterated: the narrowest this row
  // can be is linear in how much of them it keeps, so the largest fraction
  // that still fits is one division. 1 — nothing given up — whenever the mins
  // fit, which is almost always.
  var incompressible = buttonWidth + px(call.min);
  for (final field in fields) {
    incompressible += px(honorFocus && field.focusNode.hasFocus ? field.chars.ideal : field.chars.min);
  }
  final compressible = fullGaps + (fields.length + 1) * fullPadding;
  final scale = compressible <= 0 ? 1.0 : ((maxWidth - incompressible) / compressible).clamp(0.0, 1.0);
  final padding = fullPadding * scale;

  // Index 0 is the callsign, the fields follow. Value widths, no padding.
  final focused = [false, for (final field in fields) honorFocus && field.focusNode.hasFocus];
  final specs = [call, for (final field in fields) field.chars];
  final ideals = [for (final spec in specs) px(spec.ideal)];
  final caps = [for (final spec in specs) spec.max == null ? double.infinity : px(spec.max!)];
  final widths = [for (var i = 0; i < specs.length; i++) focused[i] ? ideals[i] : px(specs[i].min)];
  var rest = maxWidth - buttonWidth - fullGaps * scale - specs.length * padding - widths.fold(0.0, (sum, w) => sum + w);

  // Short even with the gaps and padding gone: the fields under their mins,
  // toward the floor, in proportion to what each has above it.
  if (rest < 0) {
    final floor = px(fieldFloorChars);
    var givable = 0.0;
    for (var i = 1; i < specs.length; i++) {
      if (!focused[i]) givable += math.max(0.0, widths[i] - floor);
    }
    if (givable > 0) {
      final share = math.min(1.0, -rest / givable);
      for (var i = 1; i < specs.length; i++) {
        if (!focused[i]) widths[i] -= math.max(0.0, widths[i] - floor) * share;
      }
      rest += givable * share;
    }
  }

  // 2. The callsign to its ideal.
  if (rest > 0) {
    final grow = math.min(rest, ideals[0] - widths[0]);
    widths[0] += grow;
    rest -= grow;
  }

  // 3. The fields to their ideals, in proportion to what each still needs.
  if (rest > 0) {
    var needed = 0.0;
    for (var i = 1; i < specs.length; i++) {
      needed += ideals[i] - widths[i];
    }
    if (needed > 0) {
      final share = math.min(1.0, rest / needed);
      for (var i = 1; i < specs.length; i++) {
        widths[i] += (ideals[i] - widths[i]) * share;
      }
      rest -= needed * share;
    }
  }

  // 4. Toward the maxes, in proportion to width. Water-filling: a field that
  // reaches its max gives what it couldn't take back to the next pass. Ends
  // because every pass either places all of it or caps another field; a
  // sub-pixel remainder isn't worth another.
  while (rest > 0.5) {
    final open = [
      for (var i = 0; i < specs.length; i++)
        if (widths[i] < caps[i]) i,
    ];
    if (open.isEmpty) break;
    final total = open.fold(0.0, (sum, i) => sum + widths[i]);
    var placed = 0.0;
    var capped = false;
    for (final i in open) {
      final grant = rest * widths[i] / total;
      final take = math.min(grant, caps[i] - widths[i]);
      if (take < grant) capped = true;
      widths[i] += take;
      placed += take;
    }
    rest -= placed;
    if (!capped) break;
  }

  final squeezed =
      scale < 1 ||
      rest < -0.5 ||
      widths[0] < ideals[0] - 0.5 ||
      [for (var i = 1; i < specs.length; i++) !focused[i] && widths[i] < ideals[i] - 0.5].any((under) => under);
  return (layout: (widths: [for (var i = 1; i < specs.length; i++) widths[i] + padding], gapScale: scale, fieldPadding: padding), squeezed: squeezed);
}

/// What every main logging field does instead of `EditableText`'s default
/// end-of-editing behavior.
///
/// That default **unfocuses the field before it calls `onSubmitted`** — so
/// left alone, every Enter blurs the field that submitted it, and the entry
/// row only looked like it kept focus because the ordinary logging paths
/// happen to re-focus afterwards (the wipe after a logged QSO, the can't-log
/// guard otherwise). Any path that didn't — running a command, saving an
/// edit, a second Enter while one is still in flight — left the operator
/// with nothing focused at all.
///
/// Here Enter means "log", never "done editing": the entry row is a loop the
/// keyboard stays inside (docs/design/logging-fields.md § "Enter and focus"),
/// so the field that submitted keeps focus unless something downstream
/// deliberately moves it. Suppressing the blur at the three build sites fixes
/// every submit path at once, rather than making each new branch of the log
/// path remember to put focus back.
///
/// Supplying `onEditingComplete` replaces the branch that did BOTH of those,
/// so the composing-region cleanup is reinstated here by hand. It does not
/// replace everything: `_finalizeEditing`'s trailing
/// `if (shouldUnfocus) _scheduleRestartConnection()` still runs, and
/// actually restarts the platform input connection rather than finding it
/// already closed — which is what keeps the keyboard from blinking per QSO.
///
/// Secondary controls are deliberately not covered — they keep their widget
/// defaults (docs/design/logging-fields.md § "The three parts"), and the
/// radio control's field moves focus to its pill itself on submit.
void finishEditingWithoutBlur(TextEditingController controller) => controller.clearComposing();
