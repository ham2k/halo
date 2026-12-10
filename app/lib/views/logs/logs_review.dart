// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Logs view showing a Review Set: the set's own bar over the table, and
// each contact's note in a column of its own.

part of '../logs_view.dart';

/// The note column, shown only while a set is: trailing, so it takes the
/// width the other columns leave. Never stored with the operator's columns.
const _reviewColumn = 'review';

/// [set]'s open items whose contact is among [rows], the contacts the log
/// still holds, once read: an item whose contact was deleted has no row,
/// and is not counted as one. The sheet and the set's bar both count this.
int _openReviewItems(ReviewSet set, Set<String>? rows) => set.open.where((item) => rows == null || rows.contains(item.qso)).length;

/// The Review Sets the view lists, and the one it shows.
mixin _LogsReviewSets on State<LogsView> {
  // Owned by the view's state.
  LogFilter get _filter;
  Map<String, int> get _callsigns;
  ValueNotifier<int> get _sheetRevision;
  set _qsosStream(Stream<QsoLogRead>? stream);
  Stream<QsoLogRead>? _streamFor(LogFilter filter);
  void _applyFilter(LogFilter filter, {bool remember = true});
  Future<bool> _settleEditor();
  Future<void> _pickFilter(LogFilter filter);

  /// The set [_filter] shows, once read; null outside one.
  ReviewSet? _reviewSet;
  StreamSubscription<ReviewSet?>? _reviewSetSubscription;

  /// Where closing a Review Set goes back to.
  LogFilter _filterBeforeReview = const LogFilter();

  /// Every set the sheet offers, under `EXP PUSH`.
  List<ReviewSet> _reviewSets = const [];
  StreamSubscription<List<ReviewSet>>? _reviewSetsSubscription;

  /// The contacts [_reviewSets]' open items name that the log still holds,
  /// once read: the sheet counts a set among them, as its bar does.
  Set<String>? _reviewSetRows;
  Set<String> _reviewSetRowsAsked = const {};
  StreamSubscription<QsoLogRead>? _reviewSetRowsSubscription;

  void _startReviewSets() {
    _reviewSetsSubscription = widget.services.reviewSets.watchLive().listen((sets) {
      setState(() => _reviewSets = sets);
      _watchReviewSetRows(sets);
      _sheetRevision.value++;
    }, onError: (Object error, StackTrace stack) => ErrorReportingService.report(error, stack, context: 'logs:review sets'));
    reviewSetRequest.addListener(_takeReviewRequest);
    // A request made before this view mounted: taken once it has, since a
    // filter change is a setState.
    WidgetsBinding.instance.addPostFrameCallback((_) => _takeReviewRequest());
  }

  void _stopReviewSets() {
    unawaited(_reviewSetSubscription?.cancel());
    unawaited(_reviewSetsSubscription?.cancel());
    unawaited(_reviewSetRowsSubscription?.cancel());
    reviewSetRequest.removeListener(_takeReviewRequest);
  }

  /// Follows which of [sets]' contacts the log holds. A contact deleted
  /// after a push refused it is never settled by a later push, since it
  /// owes no delete there, so its item stays in the set until it expires.
  void _watchReviewSetRows(List<ReviewSet> sets) {
    final uuids = {
      for (final set in sets)
        for (final item in set.open) item.qso,
    };
    if (setEquals(uuids, _reviewSetRowsAsked)) return;
    _reviewSetRowsAsked = uuids;
    unawaited(_reviewSetRowsSubscription?.cancel());
    _reviewSetRowsSubscription = widget.services.qsos.watchForUuids(uuids).listen((read) {
      if (!mounted) return;
      _reviewSetRows = {for (final qso in read.qsos) qso.uuid};
      _sheetRevision.value++;
    }, onError: (Object error, StackTrace stack) => ErrorReportingService.report(error, stack, context: 'logs:review set rows'));
  }

  void _takeReviewRequest() {
    final uuid = reviewSetRequest.value;
    if (uuid == null || !mounted) return;
    reviewSetRequest.value = null;
    unawaited(_pickFilter(LogFilter.review(uuid)));
  }

  /// Follows the set [_filter] names: its contacts as they come and go, and
  /// back to the log once it is gone.
  void _watchReviewSet(String uuid) {
    unawaited(_reviewSetSubscription?.cancel());
    _reviewSetSubscription = widget.services.reviewSets.watch(uuid).listen((set) {
      if (!mounted || _filter.reviewSet != uuid) return;
      final before = _reviewSet;
      if (set == null) {
        // Asked for a set already gone: said, since nothing else on screen
        // would. One emptied while shown needs no word.
        if (before == null) widget.services.statusBar.showNotice(key: 'logs:reviewGone', text: context.t.home.logs.review.gone, persist: false);
        // Through the editor, as the operator's own close: a set emptied by
        // a push elsewhere must not take an unsaved edit with it.
        unawaited(_leaveReview());
        return;
      }
      setState(() {
        _reviewSet = set;
        if (before == null || !_sameContacts(before, set)) _qsosStream = _streamFor(_filter);
      });
      _sheetRevision.value++;
    }, onError: (Object error, StackTrace stack) => ErrorReportingService.report(error, stack, context: 'logs:review set'));
  }

  /// Starts or stops following a set as the view switches to [filter].
  void _followReviewSet(LogFilter filter) {
    final review = filter.reviewSet;
    if (review == null) {
      unawaited(_reviewSetSubscription?.cancel());
      _reviewSetSubscription = null;
      return;
    }
    if (_filter.reviewSet == null) _filterBeforeReview = _filter;
    _watchReviewSet(review);
  }

  /// The shown set's contacts, once it has been read.
  Stream<QsoLogRead>? _reviewSetContacts() {
    final set = _reviewSet;
    return set == null ? null : widget.services.qsos.watchForUuids([for (final item in set.items) item.qso]);
  }

  void _dismissReviewItem(String qso, bool dismissed) {
    final set = _reviewSet;
    if (set != null) _writeReview(widget.services.reviewSets.dismiss(set.uuid, qso, dismissed: dismissed), 'dismiss');
  }

  /// [shown] is the set's contacts the log still holds, once read.
  Widget _reviewSetBar(ReviewSet set, {required List<Qso>? shown}) {
    return _ReviewSetBar(
      set: set,
      open: _openReviewItems(set, shown == null ? null : {for (final qso in shown) qso.uuid}),
      onPinned: (pinned) => _writeReview(widget.services.reviewSets.setPinned(set.uuid, pinned), 'pin'),
      onDismissAll: () => _writeReview(widget.services.reviewSets.dismissAll(set.uuid), 'dismiss all'),
      onClose: () => unawaited(_leaveReview()),
    );
  }

  /// A write the operator asked for from the set's bar or a row. Nothing on
  /// screen waits on it: the set's stream shows what it changed.
  void _writeReview(Future<void> write, String what) =>
      unawaited(write.catchError((Object e, StackTrace stack) => ErrorReportingService.report(e, stack, context: 'logs:review $what')));

  /// Closes the set once the editor settles, as for any other filter.
  Future<void> _leaveReview() async {
    if (!await _settleEditor() || !mounted) return;
    _closeReview();
  }

  static bool _sameContacts(ReviewSet a, ReviewSet b) => setEquals({for (final item in a.items) item.qso}, {for (final item in b.items) item.qso});

  /// Back to the log the set was opened over, or, for a set the view opened
  /// on, to where a fresh view would open.
  void _closeReview() {
    final back = _filterBeforeReview;
    final stored = widget.services.settings.layoutData(LayoutKeys.logsFilter)?['call'];
    _applyFilter(
      !back.isEmpty
          ? back
          : _callsigns.length == 1
          ? LogFilter(stationCall: _callsigns.keys.single)
          : stored is String && _callsigns.containsKey(stored)
          ? LogFilter(stationCall: stored)
          : const LogFilter.all(),
      remember: false,
    );
  }
}

/// How many contacts are left, and what can be done with the set; the way
/// back to the log stands beside it rather than among them.
class _ReviewSetBar extends StatelessWidget {
  const _ReviewSetBar({required this.set, required this.open, required this.onPinned, required this.onDismissAll, required this.onClose});

  final ReviewSet set;

  /// The items not dismissed that have a row.
  final int open;
  final ValueChanged<bool> onPinned;
  final VoidCallback onDismissAll;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.home.logs.review;
    final color = HaloTokens.fromTheme(theme)['caution.text'];
    return Padding(
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        children: [
          TextButton.icon(icon: const Icon(MdiIcons.arrowLeft), label: Text(t.close), onPressed: onClose),
          const SizedBox(width: Space.md),
          Expanded(
            child: Card(
              margin: EdgeInsets.zero,
              color: HaloTokens.fromTheme(theme)['caution.background'],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: Space.md),
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: Space.md,
                  runSpacing: Space.xs,
                  children: [
                    Icon(MdiIcons.clipboardCheckOutline, color: color),
                    Text(
                      t.count(count: open, n: formatNumber(open)),
                      style: theme.textTheme.bodyMedium?.copyWith(color: color),
                    ),
                    TextButton.icon(
                      icon: Icon(set.pinned ? MdiIcons.pinOff : MdiIcons.pin),
                      label: Text(set.pinned ? t.unpin : t.pin),
                      onPressed: () => onPinned(!set.pinned),
                    ),
                    TextButton.icon(icon: const Icon(MdiIcons.closeCircleOutline), label: Text(t.dismissAll), onPressed: open == 0 ? null : onDismissAll),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A contact's note in its row: what the source said, whether the contact
/// changed since, and the dismiss that sets it aside.
class _ReviewCell extends StatelessWidget {
  const _ReviewCell({required this.qso, required this.item, required this.onDismiss, required this.color});

  final Qso qso;
  final ReviewItem item;
  final void Function(String qso, bool dismissed)? onDismiss;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.home.logs.review;
    final edited = (asQsonNum(qso.data['updatedAtMillis'])?.toInt() ?? 0) > item.atMillis;
    final style = theme.textTheme.bodyMedium?.copyWith(
      color: item.dismissed ? theme.disabledColor : (color ?? theme.colorScheme.error),
      decoration: item.dismissed ? TextDecoration.lineThrough : null,
    );
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(item.message, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
              ),
              if (edited) ...[
                const SizedBox(width: Space.sm),
                Text(
                  t.edited,
                  style: theme.textTheme.labelSmall?.copyWith(color: color, fontStyle: FontStyle.italic),
                ),
              ],
            ],
          ),
        ),
        if (onDismiss case final dismiss?)
          TextButton(
            style: TextButton.styleFrom(visualDensity: VisualDensity.compact),
            onPressed: () => dismiss(qso.uuid, !item.dismissed),
            child: Text(item.dismissed ? t.restore : t.dismiss),
          ),
      ],
    );
  }
}
