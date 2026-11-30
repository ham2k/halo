// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native map's credits, as the GL map's line reads (map_gl_script.dart's
// `renderCredits`) and the OSM map's strip (osm_map_view.dart) is drawn: the
// owners whose terms ask to stay in view, and a link that opens every
// source's credit in full. The engine's credits arrive as the style's HTML;
// they are shown as text, as the OSM strip shows its own.

import 'package:halo_i18n/halo_i18n.dart';
import 'package:html/parser.dart' show parseFragment;
import 'package:halo_widgets/halo_widgets.dart' show Space;
import 'package:material_ui/material_ui.dart';
import 'package:maplibre/maplibre.dart' as ml;

/// The owners named on the short line, by what names them in the full one,
/// as the GL map picks them.
const _owners = {'OpenStreetMap': '© OpenStreetMap', 'CARTO': '© CARTO', 'Esri': 'Powered by Esri'};

/// [html]'s text, every entity decoded: a style credits its sources as links.
String nativeCreditText(String html) => (parseFragment(html).text ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();

/// The short line's owners among [full], each once, in [_owners]' order.
List<String> nativeCreditOwners(List<String> full) {
  final text = full.join(' ');
  return [
    for (final MapEntry(:key, :value) in _owners.entries)
      if (text.contains(key)) value,
  ];
}

/// How far in from a map's corner its credits sit: MapLibre GL's
/// `.maplibregl-ctrl` margin, which the native credits keep too, clear of a
/// pane's rounded corner.
const mapCreditsInset = 10.0;

/// In a [ml.MapLibreMap]'s children, where the style's credits are at hand.
class NativeMapCredits extends StatefulWidget {
  /// The outlines' credit ([mapOutlinesCredit]), when any are drawn: they are
  /// HaLo's layers, which the style knows nothing about.
  final String? outlines;

  /// The overlays' credits ([mapOverlaysCredits]): their sources carry none,
  /// as the engine would list them whether or not a layer draws them.
  final List<String> overlays;

  final Alignment alignment;

  const NativeMapCredits({super.key, this.outlines, this.overlays = const [], this.alignment = Alignment.bottomRight});

  @override
  State<NativeMapCredits> createState() => _NativeMapCreditsState();
}

class _NativeMapCreditsState extends State<NativeMapCredits> {
  bool _full = false;

  @override
  Widget build(BuildContext context) {
    final style = ml.StyleController.maybeOf(context);
    if (style == null) return const SizedBox.shrink();
    // MapLibre first, as the GL map credits the library that draws it.
    final full = [
      'MapLibre',
      for (final html in style.attributions) nativeCreditText(html),
      ...widget.overlays,
      ?widget.outlines,
    ].where((text) => text.isNotEmpty).toList();
    final credits = _full ? full : nativeCreditOwners(full);
    final theme = Theme.of(context);
    final t = context.t.map;
    return SafeArea(
      minimum: const EdgeInsets.all(mapCreditsInset),
      child: Align(
        alignment: widget.alignment,
        // The GL map's compact credits: a pill.
        child: DecoratedBox(
          decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: Space.xxs),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _full = !_full),
              child: Text.rich(
                TextSpan(
                  children: [
                    if (credits.isNotEmpty) TextSpan(text: '${credits.join(' · ')} · '),
                    TextSpan(
                      text: _full ? t.fewerCredits : t.fullCredits,
                      style: const TextStyle(decoration: TextDecoration.underline),
                    ),
                  ],
                ),
                style: theme.textTheme.bodySmall,
                maxLines: _full ? null : 1,
                overflow: _full ? null : TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
