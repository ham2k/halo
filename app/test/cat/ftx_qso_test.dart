import 'package:flutter_test/flutter_test.dart';
import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/modem/ftx_qso.dart';
import 'package:ham2k_logger/views/operation/decoder_transmit.dart' show sameFtxContact;

List<FtxHeard> said(List<String> messages, {double? snrDb}) => [for (final m in messages) (message: m, snrDb: snrDb)];

/// Each message [qso] sends, one slot at a time, while the other side says
/// [replies] in turn: what goes on the air from our side.
List<String> run(FtxQso qso, List<List<String>> replies) {
  final sent = <String>[];
  for (final reply in replies) {
    final message = qso.message;
    if (message == null) break;
    sent.add(message);
    qso.wentOut(qso.step!);
    qso.heard(said(reply, snrDb: -12));
  }
  if (qso.message case final last?) sent.add(last);
  return sent;
}

void main() {
  test('answering a CQ runs to 73 the way WSJT-X does, sending their report as we heard it', () {
    final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: -7.4);
    expect(qso.parity, 1, reason: 'they listen in the slots they do not call in');
    final sent = run(qso, [
      ['N0DEV K1ABC -12'],
      ['N0DEV K1ABC RR73'],
    ]);
    expect(sent, ['K1ABC N0DEV FN42', 'K1ABC N0DEV R-07', 'K1ABC N0DEV 73']);
    expect(qso.complete, isTrue, reason: 'their RR73 acknowledges our report: the QSO is in the log from there');
    expect((qso.ourReport, qso.theirReport, qso.over), ('-07', '-12', false));
    qso.wentOut(qso.step!);
    expect(qso.over, isTrue);
  });

  test('calling CQ works the first station to answer, and the QSO is done once RR73 goes', () {
    final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 0);
    final sent = run(qso, [
      ['K1ABC W1AW FN31'],
      ['N0DEV K1ABC EM12', 'N0DEV W9XYZ EN52'],
      ['N0DEV K1ABC R-03'],
    ]);
    expect(sent, ['CQ N0DEV FN42', 'CQ N0DEV FN42', 'K1ABC N0DEV -12', 'K1ABC N0DEV RR73']);
    expect((qso.their, qso.theirGrid, qso.theirReport), ('K1ABC', 'EM12', '-03'));
    expect(qso.complete, isFalse, reason: 'not until RR73 has gone out');
    qso.wentOut(qso.step!);
    expect((qso.complete, qso.over), (true, true));
  });

  // A station that answers someone else, or another caller on our
  // frequency, must not move or hijack the QSO.
  test('only the station being worked moves the QSO, and only with what it is due', () {
    final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: -10);
    expect(qso.heard(said(['N0DEV W9XYZ -05', 'W1AW K1ABC -03', 'N0DEV K1ABC RR73'])), isFalse);
    expect(qso.step, FtxStep.grid);
    expect(qso.heard(said(['<N0DEV> K1ABC -03'])), isTrue, reason: 'a hashed call is still ours');
    expect(qso.step, FtxStep.rogerReport);
  });

  test('a station that skips straight to R and a report is answered with RR73', () {
    final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 1, snrDb: -10);
    qso.heard(said(['N0DEV K1ABC R-03']));
    expect((qso.message, qso.theirReport), ('K1ABC N0DEV RR73', '-03'));
  });

  // An answer read late, while the old message is still on the air, moves
  // the QSO on: counting that message as the new step's would end the QSO
  // without our RR73 ever going out.
  test('a message the QSO moved past while it was on the air counts for nothing', () {
    final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 0);
    qso.heard(said(['N0DEV K1ABC FN31']));
    final sending = qso.step!;
    qso.heard(said(['N0DEV K1ABC R-03']));
    qso.wentOut(sending);
    expect((qso.step, qso.complete, qso.message), (FtxStep.rogers, false, 'K1ABC N0DEV RR73'));
  });

  // RR73 has a grid's shape: taken for one, the station just worked
  // repeating it would start a second QSO, logged at a square in the Pacific.
  test('RR73 is an acknowledgment, never a grid calling us', () {
    final qso = FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 0);
    expect(qso.heard(said(['N0DEV K1ABC RR73'])), isFalse);
    expect((qso.their, qso.step), (null, FtxStep.cq));
  });

  // Without the limit the QSO keys the radio every other slot for good.
  test('a message unanswered five times ends the QSO given up, and an answer starts the count again', () {
    final qso = FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: -10);
    for (var i = 0; i < kFtxTriesMax - 1; i++) {
      qso.wentOut(qso.step!);
    }
    qso.heard(said(['N0DEV K1ABC -03']));
    expect((qso.tries, qso.over), (0, false));
    for (var i = 0; i < kFtxTriesMax; i++) {
      expect(qso.over, isFalse);
      qso.wentOut(qso.step!);
    }
    expect((qso.over, qso.gaveUp, qso.complete), (true, true, false));
  });

  test('a report is two digits and a sign, within what a message carries', () {
    expect([ftxReportOf(-7.4), ftxReportOf(3), ftxReportOf(0), ftxReportOf(-40), ftxReportOf(null)], ['-07', '+03', '+00', '-30', '+00']);
  });

  // The messages are only worth anything if the encoder takes them: a report
  // or a shape it refuses would key the radio for nothing.
  test('every message a QSO sends is one FT8 and FT4 can send', () {
    final messages = [
      FtxQso.cq(me: 'N0DEV', grid: 'FN42', parity: 0).message!,
      FtxQso.cq(me: 'N0DEV', grid: null, parity: 0).message!,
      for (final snr in [-30.0, 49.0])
        ...run(FtxQso.answer(me: 'N0DEV', grid: 'FN42', their: 'K1ABC', theirParity: 0, snrDb: snr), [
          ['N0DEV K1ABC -12'],
          ['N0DEV K1ABC RR73'],
        ]),
      'K1ABC N0DEV RR73',
    ];
    for (final kind in ['ft8', 'ft4']) {
      for (final message in messages) {
        expect(Modem.synthesize(kind, message, audioHz: 1500), isNotEmpty, reason: '$kind: $message');
      }
    }
  });

  // Logging on 73 clears the fields only while they still show that QSO:
  // a wipe of what the operator typed since would throw their work away.
  test('the fields hold a logged QSO only while its station and reports are unchanged', () {
    final logged = {
      'their': {'call': 'K1ABC', 'grid': 'FN42', 'sent': '-07'},
      'our': {'sent': '-12'},
    };
    Map<String, dynamic> entry({String call = 'k1abc', String? grid, String rcvd = '-07', String sent = '-12'}) => {
      'their': {'call': call, 'grid': ?grid, 'sent': rcvd},
      'our': {'sent': sent},
    };
    expect(sameFtxContact(entry(), logged), isTrue, reason: 'a grid the fields never wrote is no change');
    expect(sameFtxContact(entry(grid: 'FN42hn'), logged), isTrue, reason: "a lookup's finer grid is the same place");
    expect(sameFtxContact(entry(grid: 'EM10'), logged), isFalse);
    expect(sameFtxContact(entry(call: 'K1ABD'), logged), isFalse);
    expect(sameFtxContact(entry(rcvd: '-08'), logged), isFalse);
    expect(sameFtxContact(entry(sent: '+01'), logged), isFalse);
  });
}
