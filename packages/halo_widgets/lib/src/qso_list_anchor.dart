// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keeping the operator's place in a scrolled QSO list while the rows change
// height under it.

part of 'qso_list.dart';

/// A row the list keeps in place: its middle, where its text sits, [offset]
/// below the viewport's top edge. Its top would move the text by however
/// much less padding the denser row has.
typedef _Anchor = ({String uuid, double offset});

/// The list's controller, whose position puts an anchor row back in place
/// in the layout that changes the rows' height ([_AnchoredScrollPosition]).
///
/// Scrolled away from the live edge, a list whose rows change height — the
/// density moving with the keyboard, or the text scale — keeps its offset in
/// points, and every row below the top slides: the one the operator was
/// reading, or editing, moves away from under their eye. So the selected
/// row keeps its place on screen, and stays in view; with none on screen,
/// the row beside the logging panel does: the last one wholly on screen, or
/// in a [QsoList.newestFirst] list, whose panel sits above it, the first.
/// At the live edge the list follows the newest contact instead.
///
/// The viewport alone changing — the secondary controls opening, the
/// keyboard rising at a rung it does not change — is not this: the list
/// keeps its offset then, and covers or uncovers its bottom.
class _AnchoredScrollController extends ScrollController {
  _AnchoredScrollController(this._list);

  final _QsoListState _list;

  /// Taken before the rows' height changes, while the old height still
  /// places it; applied by the next layout.
  _Anchor? pending;

  @override
  ScrollPosition createScrollPosition(ScrollPhysics physics, ScrollContext context, ScrollPosition? oldPosition) => _AnchoredScrollPosition(
    this,
    physics: physics,
    context: context,
    initialPixels: initialScrollOffset,
    keepScrollOffset: keepScrollOffset,
    oldPosition: oldPosition,
    debugLabel: debugLabel,
  );
}

/// Applies a [_AnchoredScrollController.pending] anchor where the viewport
/// reports its size, before the slivers are laid out against the new rows:
/// a jump after the frame would show the rows slide and then snap back, once
/// for each step of a keyboard's blend.
class _AnchoredScrollPosition extends ScrollPositionWithSingleContext {
  _AnchoredScrollPosition(
    this._owner, {
    required super.physics,
    required super.context,
    super.initialPixels,
    super.keepScrollOffset,
    super.oldPosition,
    super.debugLabel,
  });

  final _AnchoredScrollController _owner;

  /// An anchor moved the offset in this layout, and the list's new ends
  /// have yet to bound it.
  bool _anchored = false;

  @override
  bool applyViewportDimension(double viewportDimension) {
    final accepted = super.applyViewportDimension(viewportDimension);
    final anchor = _owner.pending;
    _owner.pending = null;
    // Not under a fling or an animated scroll, which set their own offsets
    // and would pull a corrected one straight back.
    if (anchor != null && hasPixels && !(activity?.isScrolling ?? false)) {
      final target = _owner._list._pixelsFor(anchor, viewportDimension);
      if (target != null) {
        correctPixels(target);
        _anchored = true;
      }
    }
    return accepted;
  }

  /// Bounds an anchored offset by the list's new ends, which only this
  /// layout knows. Past an end, the physics leave an offset a correction
  /// moved where it is, and spring it back into range in view.
  @override
  bool applyContentDimensions(double minScrollExtent, double maxScrollExtent) {
    final anchored = _anchored;
    if (anchored) {
      _anchored = false;
      final bounded = math.min(math.max(pixels, minScrollExtent), math.max(minScrollExtent, maxScrollExtent));
      if (bounded != pixels) correctPixels(bounded);
    }
    final accepted = super.applyContentDimensions(minScrollExtent, maxScrollExtent);
    // A correction tells no listener, so the list learns once the frame is
    // done whether it now rests at its newest contact; this frame's metrics
    // notification, queued before it, still judges by where the list began.
    if (anchored) WidgetsBinding.instance.addPostFrameCallback((_) => _owner._list._settleNearLiveEdge());
    return accepted;
  }
}

extension on _QsoListState {
  /// The row to keep in place, laid out with the current rows: the selected
  /// one when it is on screen, else the one beside the logging panel, wholly
  /// on screen. Null at the live edge, mid-reveal, or with no row on screen
  /// to keep.
  _Anchor? _currentAnchor() {
    if (_wasNearLiveEdge || _revealInFlight || !_scrollController.hasClients) return null;
    final position = _scrollController.position;
    if (!position.hasPixels || !position.hasViewportDimension) return null;
    final log = widget.qsos;
    if (log.isEmpty) return null;
    final pixels = position.pixels;
    final viewport = position.viewportDimension;
    final row = _rowHeight(_metrics) * _rowHeightScale;
    final selected = widget.selectedUuid;
    final index = selected == null ? -1 : log.indexWhere((qso) => qso.uuid == selected);
    if (index >= 0) {
      final top = _estimatedTopOf(index);
      if (top + row > pixels && top < pixels + viewport) return (uuid: selected!, offset: top + row / 2 - pixels);
    }
    // Below the pinned day header, and not cut by the viewport's far edge.
    final header = _metrics.sectionHeaderHeight * _rowHeightScale;
    final beside = widget.newestFirst ? _rowAtOrBelow(log, pixels + header) : _lastRowEndingBy(log, pixels + viewport);
    if (beside == null || beside.top < pixels + header || beside.top + row > pixels + viewport) return null;
    return (uuid: beside.uuid, offset: beside.top + row / 2 - pixels);
  }

  /// The last row of an oldest-first [log] whose bottom is at or above the
  /// scroll offset [edge], with its top.
  ({String uuid, double top})? _lastRowEndingBy(List<Qso> log, double edge) {
    final row = _rowHeight(_metrics) * _rowHeightScale;
    final header = _metrics.sectionHeaderHeight * _rowHeightScale;
    ({String uuid, double top})? found;
    var offset = 0.0;
    int? lastDay;
    for (final qso in log) {
      final millis = qso.startAtMillis ?? 0;
      final day = millis - (millis % _dayInMillis);
      if (day != lastDay) {
        offset += header;
        lastDay = day;
      }
      if (offset + row > edge) break;
      found = (uuid: qso.uuid, top: offset);
      offset += row;
    }
    return found;
  }

  /// The offset that puts [anchor] back in place, laid out with the current
  /// rows in a viewport [viewport] tall — and keeps a selected row in view.
  double? _pixelsFor(_Anchor anchor, double viewport) {
    final index = widget.qsos.indexWhere((qso) => qso.uuid == anchor.uuid);
    if (index < 0) return null;
    final top = _estimatedTopOf(index);
    final row = _rowHeight(_metrics) * _rowHeightScale;
    final target = top + row / 2 - anchor.offset;
    if (anchor.uuid != widget.selectedUuid) return target;
    return math.max(target, top + row - viewport);
  }

  /// Called before [_QsoListState.didChangeDependencies] re-reads the rows'
  /// height; returns what to call once it has. Only a row or a day header
  /// changing height takes an anchor for the next layout, so the walk over
  /// the log that finds one is not paid for any other dependency.
  VoidCallback _holdAnchorThroughMetrics() {
    if (!_scrollController.hasClients) return () {};
    final metrics = _metrics;
    final scale = _rowHeightScale;
    return () {
      final rowKept = _rowHeight(_metrics) * _rowHeightScale == _rowHeight(metrics) * scale;
      if (rowKept && _metrics.sectionHeaderHeight * _rowHeightScale == metrics.sectionHeaderHeight * scale) return;
      // Found among the rows as they are still laid out.
      final next = _metrics;
      final nextScale = _rowHeightScale;
      _metrics = metrics;
      _rowHeightScale = scale;
      final anchor = _currentAnchor();
      _metrics = next;
      _rowHeightScale = nextScale;
      _scrollController.pending = anchor;
    };
  }

  /// Whether an anchored offset left the list at its newest contact, which
  /// a scroll would have told [_QsoListState._onScrollNotification].
  void _settleNearLiveEdge() {
    if (mounted) _wasNearLiveEdge = _isNearLiveEdge();
  }

  /// Where a pending anchor puts the view in a viewport [viewport] tall.
  double? _pendingAnchorPixels(double viewport) {
    final anchor = _scrollController.pending;
    return anchor == null ? null : _pixelsFor(anchor, viewport);
  }
}
