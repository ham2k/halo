// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// One FT8 or FT4 QSO as WSJT-X sequences it (docs/design/modems.md § 9):
// the standard messages, which one goes next, and when the QSO is over.
// Pure: what it hears comes in a slot at a time, and it is asked what to
// send at each of its own.

/// The most times a message goes out with no answer before the QSO is given
/// up: a station that has not heard it five times is not there for it.
const kFtxTriesMax = 5;

/// The most an FT8 or FT4 report carries.
const _reportLow = -30, _reportHigh = 49;

final _grid = RegExp(r'^[A-R]{2}[0-9]{2}$');
final _report = RegExp(r'^[+-][0-9]{2}$');
final _rogerReport = RegExp(r'^R[+-][0-9]{2}$');

/// A standard message's parts: who it is to, who it is from, and what it
/// says (a grid, a report, `R` and a report, `RRR`, `RR73` or `73`), or
/// nothing. Null for a CQ and for any message of another shape. A call sent
/// as its hash reads as the call in it, its brackets taken off.
({String to, String from, String? says})? ftxPartsOf(String message) {
  final words = message.trim().split(RegExp(r'\s+'));
  if (words.length < 2 || words.length > 3 || words.first == 'CQ') return null;
  String call(String word) => word.startsWith('<') && word.endsWith('>') ? word.substring(1, word.length - 1) : word;
  return (to: call(words[0]), from: call(words[1]), says: words.length == 3 ? words[2] : null);
}

/// [snrDb] as a report: two digits and a sign, within what a message carries.
String ftxReportOf(double? snrDb) {
  final db = (snrDb ?? 0).round().clamp(_reportLow, _reportHigh);
  return '${db < 0 ? '-' : '+'}${db.abs().toString().padLeft(2, '0')}';
}

/// What a QSO sends next, in WSJT-X's order.
enum FtxStep {
  /// `CQ ME GRID`.
  cq,

  /// `THEM ME GRID`: answering their CQ.
  grid,

  /// `THEM ME -05`: their report, answering their call to our CQ.
  report,

  /// `THEM ME R-05`: their report, having had ours.
  rogerReport,

  /// `THEM ME RR73`: theirs had, ours acknowledged.
  rogers,

  /// `THEM ME 73`.
  signoff,
}

/// One message a slot heard: its text, and how strong it came in.
typedef FtxHeard = ({String message, double? snrDb});

class FtxQso {
  /// Calling CQ, in slots of [parity] (0 the first of each pair, 1 the
  /// second). The first station to answer is the one worked.
  FtxQso.cq({required this.me, required this.grid, required this.parity}) : _step = FtxStep.cq;

  /// Answering [their] CQ, heard in slots of [theirParity] at [snrDb]: in
  /// the other slots, as they listen in those.
  FtxQso.answer({required this.me, required this.grid, required String this._their, required int theirParity, double? snrDb, this._theirGrid})
    : parity = 1 - theirParity,
      _sent = ftxReportOf(snrDb),
      _step = FtxStep.grid;

  final String me;

  /// Our grid, four characters, as a CQ and a first answer send it.
  final String? grid;

  /// The slots we send in.
  final int parity;

  String? _their, _theirGrid, _sent, _received;
  FtxStep? _step;
  int _tries = 0;
  bool _complete = false, _gaveUp = false;

  /// The station worked, once there is one.
  String? get their => _their;
  String? get theirGrid => _theirGrid;

  /// The report we send them, and the one they sent us.
  String? get ourReport => _sent;
  String? get theirReport => _received;

  /// What goes out next; null once the QSO is over.
  FtxStep? get step => _step;

  /// How many times the message now due has gone out.
  int get tries => _tries;

  /// Whether both reports went across and were acknowledged: a QSO to log.
  bool get complete => _complete;

  /// Whether it ended unanswered ([kFtxTriesMax]).
  bool get gaveUp => _gaveUp;

  bool get over => _step == null;

  /// The message due now, or null once the QSO is over.
  String? get message {
    final their = _their;
    final grid = this.grid;
    return switch (_step) {
      null => null,
      FtxStep.cq => grid == null ? 'CQ $me' : 'CQ $me $grid',
      FtxStep.grid => grid == null ? '$their $me' : '$their $me $grid',
      FtxStep.report => '$their $me $_sent',
      FtxStep.rogerReport => '$their $me R$_sent',
      FtxStep.rogers => '$their $me RR73',
      FtxStep.signoff => '$their $me 73',
    };
  }

  /// What one of the other side's slots said: the messages to us move the
  /// QSO on. Whether it moved.
  bool heard(Iterable<FtxHeard> slot) {
    if (_step == null) return false;
    for (final heard in slot) {
      final parts = ftxPartsOf(heard.message);
      if (parts == null || parts.to != me || parts.from == me) continue;
      if (_their != null && parts.from != _their) continue;
      if (_answer(parts.from, parts.says, heard.snrDb)) {
        _tries = 0;
        return true;
      }
    }
    return false;
  }

  bool _answer(String from, String? says, double? snrDb) {
    // RR73 has a grid's shape, a square in the Pacific: FT8 sends it as the
    // acknowledgment, and a station repeating it is not calling us.
    final grid = says != null && says != 'RR73' && _grid.hasMatch(says);
    final report = says != null && _report.hasMatch(says);
    final rogerReport = says != null && _rogerReport.hasMatch(says);
    final rogers = says == 'RRR' || says == 'RR73' || says == '73';
    switch (_step) {
      case FtxStep.cq:
        // Called: with a grid or nothing as WSJT-X's first answer is, or
        // straight with a report.
        if (!grid && !report && says != null) return false;
        _their = from;
        if (grid) _theirGrid = says;
        _sent = ftxReportOf(snrDb);
        if (report) {
          _received = says;
          _step = FtxStep.rogerReport;
        } else {
          _step = FtxStep.report;
        }
        return true;
      case FtxStep.grid:
        if (report || rogerReport) {
          _received = report ? says : says.substring(1);
          _step = report ? FtxStep.rogerReport : FtxStep.rogers;
          return true;
        }
        return false;
      case FtxStep.report:
        if (report || rogerReport) {
          _received = report ? says : says.substring(1);
          _step = FtxStep.rogers;
          return true;
        }
        return false;
      case FtxStep.rogerReport:
        if (rogers) {
          _complete = true;
          _step = FtxStep.signoff;
          return true;
        }
        return false;
      case FtxStep.rogers || FtxStep.signoff || null:
        return false;
    }
  }

  /// The message for [sent] went out once. RR73 and 73 end the QSO, both
  /// reports across; any other message left unanswered [kFtxTriesMax] times
  /// ends it given up. A message the QSO moved past while it was on the air
  /// counts for nothing: what is due now has not gone out yet.
  void wentOut(FtxStep sent) {
    if (sent != _step) return;
    switch (_step) {
      case null:
        return;
      case FtxStep.rogers || FtxStep.signoff:
        _complete = true;
        _step = null;
      default:
        if (++_tries >= kFtxTriesMax) {
          _gaveUp = true;
          _step = null;
        }
    }
  }

  /// Ends the QSO where it is: the operator stopped it.
  void stop() => _step = null;
}
