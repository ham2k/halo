// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

part of 'logging_panel.dart';

/// What the logging panel's QSO list shows under a find — see
/// `_LoggingPanelState._shown`.
class _LogFindView {
  final List<Qso> source;
  final LogFindQuery? query;

  /// [source] itself, unless a callsign find narrows it to its matches.
  final List<Qso> qsos;

  /// The contact a number find names, when the log has one by that number.
  final Qso? target;

  const _LogFindView._(this.source, this.query, this.qsos, {this.target});

  factory _LogFindView.of(List<Qso> source, LogFindQuery? query) {
    if (query == null) return _LogFindView._(source, query, source);
    if (query.number case final number?) {
      final all = qsoListNumbers(source);
      for (var i = 0; i < source.length; i++) {
        if (source[i].isRealContact && all[i] == number) return _LogFindView._(source, query, source, target: source[i]);
      }
      return _LogFindView._(source, query, source);
    }
    final qsos = [
      for (final qso in source)
        if (!qso.isEvent && query.matchesCall(qso.theirCall)) qso,
    ];
    return _LogFindView._(source, query, qsos);
  }
}
