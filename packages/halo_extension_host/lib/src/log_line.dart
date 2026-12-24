// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

final _lineBreaks = RegExp(r'\r\n|[\r\u0085\u2028\u2029]');
final _unindentedBreak = RegExp(r'\n(?! {4})');
final _controls = RegExp(r'[\u0000-\u0008\u000b-\u001f\u007f-\u009f]');

/// [message] as a line of the extension log may read: no text after a line
/// break starts a line of its own, and no control character reaches a
/// terminal. The kernel's `log` writes its lines this way already; this is
/// the same rule for the lines the host writes itself around a bundle's text
/// — an unhandled rejection's reason, an error thrown into a delivery — and
/// leaves a line the kernel wrote as it is.
String logLineText(String message) => message
    .replaceAll(_lineBreaks, '\n')
    .replaceAll(_unindentedBreak, '\n    ')
    .replaceAllMapped(_controls, (match) => '\\x${match[0]!.codeUnitAt(0).toRadixString(16).padLeft(2, '0')}');
