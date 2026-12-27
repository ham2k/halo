// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a DX cluster node says and what it is told, independent of the
// socket (docs/design/cluster.md). DXSpider, AR-Cluster and CC Cluster all
// speak the same line-oriented telnet dialect to a user: a login prompt, an
// optional password prompt, then `<call> de <node> … >` prompts between
// whatever the node sends.

import 'dart:convert';

import 'cluster_node_filter.dart';
import 'pattern_cost.dart';

/// Turns a node's bytes into lines: telnet negotiation dropped, `\r`
/// dropped, split on `\n`. What follows the last `\n` is held as [partial],
/// because a prompt — `login: `, `KI2D de K1TTT 15-Oct 0354Z arc6>` — is
/// sent with no newline after it, and has to be recognized while it waits.
class ClusterLineDecoder {
  final _pending = StringBuffer();

  /// Far past any real line; reached only when the node never ends one, and
  /// holding what it sends would only grow.
  static const _maxPending = 64 * 1024;

  /// Telnet command state carried across chunks: an `IAC` at the very end
  /// of one read is the first byte of a command finished in the next.
  _Iac _iac = _Iac.none;

  /// The unterminated text since the last newline.
  String get partial => _pending.toString();

  /// Feeds one read; returns the lines it completed.
  List<String> add(List<int> bytes) {
    final text = StringBuffer();
    for (final byte in bytes) {
      switch (_iac) {
        case _Iac.none:
          if (byte == _iacByte) {
            _iac = _Iac.command;
          } else if (byte != 0x0D && byte != 0x00) {
            text.writeCharCode(byte);
          }
        case _Iac.command:
          // WILL/WONT/DO/DONT carry one option byte; SB runs to IAC SE; an
          // escaped 0xFF is a data byte; anything else is a bare command.
          _iac = switch (byte) {
            >= 251 && <= 254 => _Iac.option,
            250 => _Iac.subnegotiation,
            _ => _Iac.none,
          };
          if (byte == _iacByte) text.writeCharCode(byte);
        case _Iac.option:
          _iac = _Iac.none;
        case _Iac.subnegotiation:
          if (byte == _iacByte) _iac = _Iac.subnegotiationIac;
        case _Iac.subnegotiationIac:
          _iac = byte == 240 ? _Iac.none : _Iac.subnegotiation;
      }
    }
    _pending.write(text);
    final all = _pending.toString();
    final cut = all.lastIndexOf('\n');
    if (cut < 0) {
      if (all.length > _maxPending) _pending.clear();
      return const [];
    }
    _pending
      ..clear()
      ..write(all.substring(cut + 1));
    return all.substring(0, cut).split('\n');
  }

  /// Takes [partial] as a line of its own — once it has been recognized as
  /// a prompt, so it is not glued to the front of whatever comes next.
  String takePartial() {
    final text = _pending.toString();
    _pending.clear();
    return text;
  }
}

const _iacByte = 255;

enum _Iac { none, command, option, subnegotiation, subnegotiationIac }

/// `login: ` or `Please enter your call: ` — every node probed asks one of
/// these, ending on the word and a colon. Both are required because a
/// banner arrives split across reads at any point: "At the login prompt
/// please enter your amateur radio callsign." (K1TTT, W3LPL) and NC7J's
/// "Enter your callsign" line, cut after "login" or "callsign", would
/// otherwise send the call before the node is listening for one.
final _loginPrompt = RegExp(r'\b(call(sign)?|login)\s*:\s*$', caseSensitive: false);

/// `password:` — with the colon, unlike the call prompt: a welcome text
/// split after "set/password" would otherwise send the stored password as a
/// command, and the node's reply echoing it lands in the scrollback every
/// reading extension sees.
final _passwordPrompt = RegExp(r'\bpassword\s*:\s*$', caseSensitive: false);

bool isLoginPrompt(String text) => _loginPrompt.hasMatch(text.trimRight()) && !isPasswordPrompt(text);

bool isPasswordPrompt(String text) => _passwordPrompt.hasMatch(text.trimRight());

/// Whether a COMPLETED line can be a prompt: some nodes end theirs with a
/// newline (K3LR's `Please enter your call:  `). Only with the colon — the
/// banner sentence that names the callsign ends in a full stop — and only
/// as the last thing the node sent, which the caller checks.
bool isPromptLine(String line) => line.trimRight().endsWith(':');

/// The node's command prompt for [call]: `KI2D de K1TTT 15-Oct 0354Z arc6>`
/// (AR-Cluster), `… dxspider >` (DXSpider), `… CCC >` (CC Cluster). What
/// ends a command's reply.
bool isCommandPrompt(String text, String call) {
  final trimmed = text.trim();
  if (!trimmed.endsWith('>')) return false;
  final words = trimmed.split(RegExp(r'\s+'));
  return words.length >= 3 && words[0].toUpperCase() == call.toUpperCase() && words[1].toLowerCase() == 'de';
}

/// The program a command prompt names: AR-Cluster ends it `arc6>`, DXSpider
/// `dxspider >`, CC Cluster `CCC >`. Null for any other, whose filter
/// commands the app does not know.
ClusterProgram? clusterProgramFromPrompt(String prompt) {
  final line = prompt.trim();
  if (RegExp(r'\barc\d*\s*>$', caseSensitive: false).hasMatch(line)) return ClusterProgram.arCluster;
  if (RegExp(r'\bdxspider\s*>$', caseSensitive: false).hasMatch(line)) return ClusterProgram.dxSpider;
  if (RegExp(r'\bCCC\s*>$').hasMatch(line)) return ClusterProgram.ccCluster;
  return null;
}

/// The node's own call in its command prompt: `W3LPL` in
/// `KI2D de W3LPL 29-Nov-2026 1648Z dxspider >`.
String? clusterNodeCallFromPrompt(String prompt) {
  final words = prompt.trim().split(RegExp(r'\s+'));
  return words.length >= 3 ? words[2] : null;
}

/// The version a banner or welcome line states, as each program words it:
/// `Running AR-Cluster Version: 6.6.247.15`, `running DXSpider V1.57 build
/// 687`, `Running CC Cluster software version 3.397`.
final _versionLine = RegExp(r'\b(?:AR-Cluster|DXSpider|CC Cluster)\b\D{0,20}?\bv?(\d+(?:\.\d+)+)', caseSensitive: false);

String? clusterVersionFrom(String line) => _versionLine.firstMatch(line)?.group(1);

/// A node's own refusals, as a reply line — a spot that is a duplicate, off
/// any band, or from a call that must register first.
final _refusal = RegExp(r'^\s*(sorry|error|invalid|not allowed|you (are|need)|frequency .* not in band)', caseSensitive: false);

bool isRefusal(String line) => _refusal.hasMatch(line);

/// A node refusing a filter command: a [isRefusal] line, or DXSpider's
/// `token 'by_cont' not recognised`.
bool isFilterRefusal(String line) => isRefusal(line) || line.contains('not recognised');

/// What a node passes on from the network, interleaved with any reply: a
/// spot, a WWV or WCY report, an announcement. Never an answer to the
/// session's own command.
final _broadcast = RegExp(r'^\s*(DX|WWV|WCY|To \S+) de ', caseSensitive: false);

bool isBroadcast(String line) => _broadcast.hasMatch(line);

final _callPattern = RegExp(r'^[A-Z0-9]+(/[A-Z0-9]+){0,2}$');

/// The longest comment a spot carries. Nodes show the first 30 characters in
/// an 80-column `DX de` line, but carry and forward the rest, and the web
/// aggregators show all of it — so the cut is a guard against a runaway
/// comment, not the display width.
const maxSpotCommentLength = 60;

/// `DX <freq> <call> <comment>`, or null with [error] saying why the spot
/// cannot be sent. [freqKHz] is in kHz, as HaLo keeps frequencies.
({String? command, String? error}) spotCommand({required double freqKHz, required String call, String? comment}) {
  final dx = call.trim().toUpperCase();
  if (!_callPattern.hasMatch(dx)) return (command: null, error: 'invalidCall');
  if (!freqKHz.isFinite || freqKHz <= 0) return (command: null, error: 'invalidFrequency');
  final freq = freqKHz == freqKHz.roundToDouble() ? freqKHz.toStringAsFixed(0) : freqKHz.toStringAsFixed(1);
  final text = sanitizeClusterText(comment ?? '');
  final cut = text.length > maxSpotCommentLength ? text.substring(0, maxSpotCommentLength).trimRight() : text;
  return (command: ['DX', freq, dx, if (cut.isNotEmpty) cut].join(' '), error: null);
}

/// [text] as one line a node can take: control characters and newlines
/// gone (a newline would end the command and start another), runs of space
/// collapsed, anything outside Latin-1 replaced — the wire is 8-bit.
String sanitizeClusterText(String text) =>
    text.replaceAll(RegExp(r'[\x00-\x1F\x7F]'), ' ').replaceAll(RegExp(r'[^\x20-\xFF]'), '?').replaceAll(RegExp(r'\s+'), ' ').trim();

/// [line] as the bytes sent for it. A 0xFF (`ÿ`) is doubled, as telnet
/// requires of a data byte equal to its command byte: sent alone it would
/// start a telnet command to the node.
List<int> encodeClusterLine(String line) => [
  for (final byte in latin1.encode('${sanitizeClusterText(line)}\r\n')) ...(byte == 0xFF ? const [0xFF, 0xFF] : [byte]),
];

/// The lines a reader asked for: those any of [patterns] finds something in,
/// or every line when there are none. What an extension subscribes with
/// (`host.clusterSubscribe({ match })`), so the lines it has no use for —
/// thousands an hour from the skimmers on a contest weekend — never cross to
/// the extension runtime at all.
class ClusterLineFilter {
  ClusterLineFilter(this.patterns);

  final List<RegExp> patterns;

  /// Bounds on what an extension may ask for: every pattern runs on every
  /// line the node sends.
  static const maxPatterns = 20;
  static const maxPatternLength = 200;

  /// The most of a line a pattern looks at. A node's lines are 80 columns;
  /// past this is not a line worth matching, and a pattern's time grows with
  /// what it is run on.
  static const maxMatchedLength = 256;

  /// The most steps a filter's patterns may take together on the longest
  /// line, matching it nowhere ([clusterPatternSteps]): about a few tenths
  /// of a second on the app's main isolate, a few milliseconds for a node's
  /// 80 columns. The estimate catches the usual slow shapes, not every one;
  /// a pattern it misses costs only the operator who installed the
  /// extension, and catalog review is where it is caught.
  static const maxLineSteps = 1.6e8;

  bool matches(String text) {
    if (patterns.isEmpty) return true;
    final line = text.length > maxMatchedLength ? text.substring(0, maxMatchedLength) : text;
    return patterns.any((pattern) => pattern.hasMatch(line));
  }

  /// The filter `match` describes, or null for none (every line). Each
  /// pattern is a regular expression's source, as a string, or as
  /// `{source, flags}` — the SDK sends a `RegExp` that way. Of the flags,
  /// `i`, `m`, `s` and `u` mean what they do in JavaScript; `g` and `y` say
  /// nothing about whether a line matches and are ignored. A malformed one
  /// throws [FormatException].
  static ClusterLineFilter? fromJson(Object? match) {
    if (match == null) return null;
    if (match is! List) throw const FormatException('cluster: `match` must be a list of patterns');
    if (match.length > maxPatterns) throw const FormatException('cluster: `match` takes at most $maxPatterns patterns');
    if (match.isEmpty) return null;
    final patterns = [for (final pattern in match) _pattern(pattern)];
    final steps = patterns.fold(0.0, (sum, p) => sum + p.steps);
    if (steps > maxLineSteps) {
      throw const FormatException('cluster: `match` patterns together could take too long on one line; use fewer that repeat `.*`');
    }
    return ClusterLineFilter([for (final p in patterns) p.regExp]);
  }

  static ({RegExp regExp, double steps}) _pattern(Object? pattern) {
    final (source, flags) = switch (pattern) {
      String source => (source, ''),
      {'source': String source, 'flags': String flags} => (source, flags),
      {'source': String source} => (source, ''),
      _ => throw const FormatException('cluster: a `match` pattern must be a string or a RegExp'),
    };
    if (source.isEmpty || source.length > maxPatternLength) {
      throw const FormatException('cluster: a `match` pattern must be 1 to $maxPatternLength characters');
    }
    final unknown = flags.split('').where((flag) => !'imsugy'.contains(flag));
    if (unknown.isNotEmpty) throw FormatException("cluster: unknown flag '${unknown.first}' on `match` pattern /$source/");
    final RegExp compiled;
    try {
      compiled = RegExp(source, caseSensitive: !flags.contains('i'), multiLine: flags.contains('m'), dotAll: flags.contains('s'), unicode: flags.contains('u'));
    } on FormatException catch (e) {
      throw FormatException('cluster: `match` pattern /$source/ is not a regular expression: ${e.message}');
    }
    final double steps;
    try {
      steps = clusterPatternSteps(source, flags, maxMatchedLength);
    } on FormatException catch (e) {
      throw FormatException('cluster: `match` pattern /$source/ ${e.message}');
    }
    if (steps > maxLineSteps) {
      throw FormatException(
        'cluster: `match` pattern /$source/ could take too long on one line: a repeat followed by something that could '
        'continue it (`.*X`, `a*a`) tries every place it could stop, and repeats of those multiply',
      );
    }
    return (regExp: compiled, steps: steps);
  }
}
