// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Each logging set's activity controls as its operating style has them: an
// activity may lay its fields out one way for a run and another for search
// and pounce (docs/extensions/activities.md § Controls).

part of 'logging_panel.dart';

mixin _LoggingPanelStyles on State<LoggingPanel> {
  /// Each set's controls, by radio, as asked for in the style named beside them.
  final _styledControls = <String, ({String style, List<Map<String, dynamic>> controls})>{};

  /// The style each set's controls are being asked for in now.
  final _askingStyle = <String, String>{};

  /// Counts the times the operation's own controls changed: an answer asked for before is dropped.
  int _stylesRound = 0;

  void _startStyles() {
    widget.services.cat.styleChanges.addListener(_styleChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkStyles();
    });
  }

  void _stopStyles() => widget.services.cat.styleChanges.removeListener(_styleChanged);

  /// A set's style moved: by style, its fields swap sides at once, before any activity
  /// answers for the new style, and whether or not one ever does.
  void _styleChanged() {
    if (widget.fieldOrder == LoggingFieldOrder.byStyle) setState(() {});
    _checkStyles();
  }

  /// [radio]'s activity controls: those asked for in the style its set works now, or the
  /// operation's own while the style is untracked or its answer has not come back.
  List<Map<String, dynamic>> _controlsOf(String radio) {
    final style = widget.services.cat.trackedStyleOf(radio)?.value;
    final held = _styledControls[radio];
    return style != null && held != null && held.style == style ? held.controls : widget.loggingControls;
  }

  /// Whether [radio]'s set shows their fields before ours: always, or by style while it
  /// searches and pounces — split included, the pouncing side of a pileup. An untracked style is a
  /// run's layout, ours first. The row
  /// itself moves the fields (`LoggingPreferences.switchSentRcvd`).
  bool _theirsFirst(String radio) => switch (widget.fieldOrder) {
    LoggingFieldOrder.oursFirst => false,
    LoggingFieldOrder.theirsFirst => true,
    LoggingFieldOrder.byStyle => switch (widget.services.cat.trackedStyleOf(radio)) {
      OperatingStyle.normal || OperatingStyle.split => true,
      _ => false,
    },
  };

  /// The operation's controls changed under the panel: each set's were asked for against the old.
  void _stylesStale() {
    _stylesRound++;
    _styledControls.clear();
    _askingStyle.clear();
    _checkStyles();
  }

  /// Asks again for each set whose style is not the one its controls were asked for in: a style
  /// changing, its tracking turned on or off, or SO2R making Radio B a set of its own.
  void _checkStyles() {
    for (final radio in widget.services.cat.styledRadios) {
      final style = widget.services.cat.trackedStyleOf(radio)?.value;
      if (style == null) {
        if (_styledControls.remove(radio) != null) setState(() {});
        continue;
      }
      if (_styledControls[radio]?.style == style || _askingStyle[radio] == style) continue;
      unawaited(_askInStyle(radio, style));
    }
  }

  Future<void> _askInStyle(String radio, String style) async {
    _askingStyle[radio] = style;
    final round = _stylesRound;
    final result = await widget.services.extensions.loggingControls(operationPayloadFor(widget.operation), qso: {'opStyle': style});
    if (!mounted || round != _stylesRound || _askingStyle[radio] != style) return;
    _askingStyle.remove(radio);
    // A failed fetch keeps the operation's own controls, as the panel does for theirs.
    if (result.loadFailed) return;
    setState(() => _styledControls[radio] = (style: style, controls: result.controls));
  }
}
