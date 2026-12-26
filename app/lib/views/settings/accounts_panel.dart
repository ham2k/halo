// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Accounts: the connections extensions declare (QRZ, SOTA, …) and the
// dialog that signs one in, by API key or by OAuth in the operator's own
// browser.

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:file_selector/file_selector.dart' show XFile, XTypeGroup;
import 'package:flutter/foundation.dart' show compute, defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart' show NumberFormat;

import '../../config/user_agent.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../extension_markdown_images.dart';
import '../../config/navigation.dart';
import '../../services/halo_services.dart';
import '../../services/deep_link_service.dart';
import '../../services/error_reporting_service.dart';
import '../../services/file_pick.dart';
import '../../services/extensions/pkcs12.dart';
import '../../services/extensions/oauth_clients.dart';
import '../../services/extensions/extension_service.dart';
import '../../services/kiosk/kiosk_mode.dart';
import '../../services/push_service.dart';
import '../extensions_panel.dart';
import '../oauth_browser_login.dart';

/// What to say when secure storage cannot be reached.
///
/// The Linux advice names gnome-keyring/KWallet/KeePassXC, which would be
/// nonsense anywhere else — and this IS reachable elsewhere: the darwin plugin
/// turns any non-`noErr` OSStatus into a PlatformException, including the
/// -34018 this project already meets on macOS. Neither string claims WHY: on
/// Linux each of the plugin's error codes covers more than one of "nothing
/// running", "no default collection" and "locked", so no message may pick one.
String storageUnavailableMessage(BuildContext context) {
  final t = context.t.settings.accounts;
  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.linux) return t.noKeyringInline;
  return t.noSecureStorageInline;
}

class AccountsPanel extends StatefulWidget {
  final HaLoServices services;

  /// A SLIVER — this panel shares one scroll view with its sibling in the
  /// Accounts, Services & Data Sources panel (settings_view.dart).
  const AccountsPanel({super.key, required this.services});

  @override
  State<AccountsPanel> createState() => _AccountsPanelState();
}

class _AccountsPanelState extends State<AccountsPanel> {
  List<Map<String, dynamic>>? _accounts;
  bool _secureStorageUnavailable = false;
  final Map<String, String> _accountIdentities = {};

  /// The accounts whose credentials were read. Storage that fails partway
  /// leaves the rest unknown, and only an account read can be called not
  /// configured.
  final Set<String> _accountsRead = {};

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    final extensions = widget.services.extensions;
    // A failure (null) shows the panel empty — but this panel
    // re-asks on every open and after every save, so it recovers on its own.
    final accounts = await extensions.whenSettled(extensions.getAccounts) ?? const <Map<String, dynamic>>[];
    final identities = <String, String>{};
    final read = <String>{};
    var storageUnavailable = false;
    for (final account in accounts) {
      final kvKey = account['kvKey'] as String;
      // Null means secure storage could not be reached — not that the account is
      // disconnected. Stop asking (every account would fail the same way)
      // and let the pane say so, rather than throwing out of here and leaving
      // `_accounts` null, which would spin the panel's progress indicator forever.
      final creds = await widget.services.extensions.getAccountCredentials(kvKey);
      if (creds == null) {
        storageUnavailable = true;
        break;
      }
      read.add(kvKey);
      if (ExtensionService.hasCredentials(creds)) {
        identities[kvKey] = ExtensionService.identityFromCredentials(creds) ?? t.settings.accounts.connected;
      }
    }
    if (mounted) {
      setState(() {
        _secureStorageUnavailable = storageUnavailable;
        _accounts = accounts;
        _accountIdentities.clear();
        _accountIdentities.addAll(identities);
        _accountsRead
          ..clear()
          ..addAll(read);
      });
    }
  }

  Future<void> _openAccountDialog(Map<String, dynamic> account) async {
    await showModalPane<void>(
      context,
      title: account['label'] as String,
      barrierDismissible: false,
      closeLabel: context.t.common.close,
      builder: (context) => AccountPane(services: widget.services, account: account, onSaved: _loadAccounts),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_accounts == null) {
      return const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
    }

    // Grouped by the category of the extension each account belongs to, and
    // headed the same way the Extensions panel heads its own groups — a flat
    // list of every service the installed extensions offer reads as one
    // undifferentiated pile once there are more than a handful. An account's
    // `kvKey` defaults to its extension's key (docs/extensions/settings.md),
    // which is what ties the two together; anything that doesn't match a
    // known extension falls to "other" rather than being dropped.
    final categoryOf = {for (final info in widget.services.extensions.availableExtensions) info.key: info.category ?? 'other'};
    String categoryFor(Map<String, dynamic> account) => categoryOf[account['kvKey'] as String] ?? 'other';
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (final account in _accounts!) {
      grouped.putIfAbsent(categoryFor(account), () => []).add(account);
    }

    final children = <Widget>[
      // Said once, at
      // the top — beats each row claiming to be disconnected.
      if (_secureStorageUnavailable) ListTile(leading: const Icon(MdiIcons.keyRemove), title: Text(storageUnavailableMessage(context))),
      if (_accounts!.isEmpty)
        ListTile(title: Text(context.t.settings.accounts.none))
      else
        for (final category in extensionCategoriesIn(grouped.keys)) ...[
          SectionHeader(extensionCategoryTitle(category)),
          ...grouped[category]!.map((account) {
            final kvKey = account['kvKey'] as String;
            final label = account['label'] as String;
            final description = account['description'] as String?;
            final identity = _accountIdentities[kvKey];
            final unconfigured = identity == null && _accountsRead.contains(kvKey);
            return ListTile(
              leading: Icon(extensionCategoryIcon(category)),
              title: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: label,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    if (identity != null) TextSpan(text: '  $identity'),
                  ],
                ),
              ),
              // "Not configured" leads, above the description rather than in
              // its place: every account that explains itself would otherwise
              // look the same connected or not. Unreachable storage says
              // nothing about an account it never read, and is said once
              // above.
              // Styled as Station Configuration's rows style it, so the
              // status never reads as the first line of the description.
              subtitle: unconfigured || (description != null && description.isNotEmpty)
                  ? Text.rich(
                      TextSpan(
                        children: [
                          if (unconfigured)
                            TextSpan(
                              text: context.t.settings.accounts.notConfigured,
                              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontStyle: FontStyle.italic),
                            ),
                          if (unconfigured && description != null && description.isNotEmpty) const TextSpan(text: '\n'),
                          if (description != null && description.isNotEmpty) TextSpan(text: description),
                        ],
                      ),
                    )
                  : null,
              onTap: () => _openAccountDialog(account),
              mouseCursor: SystemMouseCursors.click,
            );
          }),
        ],
    ];
    return SliverMainAxisGroup(slivers: sectionSlivers(context, children));
  }
}

/// Opens [accountKey]'s standalone account dialog from anywhere in the app
/// (declarative `account` actions — e.g. an extension's "reconnect your
/// account" dialog button). `accountKey` matches the account's kvKey.
Future<void> showAccountDialogByKey(HaLoServices services, String accountKey, {String? subkey}) async {
  if (refusedInKiosk()) return;
  // Same as the settings panel's own account field: this is a button press
  // with a dialog expected, so a failed lookup has to say so rather than
  // leave the press looking ignored. Nothing is cached here, so the next
  // press asks again.
  final accounts = await services.extensions.whenSettled(services.extensions.getAccounts);
  if (accounts == null) {
    services.statusBar.setMessage(key: 'accounts:lookup', text: t.settings.accounts.lookupFailed);
    return;
  }
  Map<String, dynamic>? account;
  for (final a in accounts) {
    if (a['kvKey'] == accountKey || a['key'] == accountKey) {
      account = a;
      break;
    }
  }
  if (account == null) {
    debugPrint('[accounts] no account "$accountKey" to open');
    return;
  }
  final context = navigatorKey.currentContext;
  if (context == null || !context.mounted) return;
  await showModalPane<void>(
    context,
    title: account['label'] as String? ?? accountKey,
    barrierDismissible: false,
    closeLabel: context.t.common.close,
    builder: (context) => AccountPane(services: services, account: account!, onSaved: () {}),
  );
}

String _withoutTrailingSlash(String url) => url.endsWith('/') ? url.substring(0, url.length - 1) : url;

/// A sign-in that failed for a reason worth reporting (a provider answering
/// out of protocol), in the operator's words: the status bar shows it as it
/// is, where an [Exception]'s text would lead with "Exception:". An answer
/// rather than a fault is an [OAuthLoginRefused].
class _LoginFailure implements Exception {
  final String message;
  const _LoginFailure(this.message);
  @override
  String toString() => message;
}

/// A sign-in the account pane is waiting on: what the waiting body needs to
/// render, and the completer `_doOAuth` is parked on until something — the
/// relay, a deep link, the operator, or the pane's own disposal — ends it.
class _PendingOAuthLogin {
  final Uri authUri;

  /// The issuer this sign-in was started at: a code a provider says another
  /// issuer gave (RFC 9207's `iss`) is not this sign-in's.
  final String issuer;
  final String? expectedState;
  final Stream<PushEvent>? webhookEvents;
  final Future<List<Map<String, dynamic>>> Function()? fetchWebhookEvents;
  final Completer<String?> completer = Completer<String?>();

  /// Set alongside the completion when the login ended in a message rather
  /// than a code — read once, by the `_doOAuth` the completion wakes.
  String? error;

  /// Whether [error] is an answer (the operator or the service said no, or
  /// another service answered, already reported) rather than a fault.
  bool declined = false;

  _PendingOAuthLogin({required this.authUri, required this.issuer, this.expectedState, this.webhookEvents, this.fetchWebhookEvents});
}

/// The most a `file` account field holds, whatever its `maxBytes` asks: the
/// file is kept in the keychain, synced through iCloud for a synchronizable
/// account, and handed to every hook on `ctx.account`. A TrustedQSL
/// certificate is a few kilobytes.
const kMaxAccountFileBytes = 64 * 1024;

/// Where a `file` field's display name is stored, beside its Base64 bytes
/// under the field's own key (docs/extensions/accounts.md).
String accountFileNameKey(String key) => '$key:name';

/// The picker a `file` field opens; a test answers it with a file of its own.
@visibleForTesting
Future<XFile?> Function({List<XTypeGroup> acceptedTypeGroups, int? maxBytes}) accountFilePicker = pickFile;

/// What a `file` field may hold: its `maxBytes` when that is less than
/// [kMaxAccountFileBytes].
int accountFileCap(Map<String, dynamic> field) {
  final asked = field['maxBytes'];
  return asked is num && asked >= 1 && asked < kMaxAccountFileBytes ? asked.toInt() : kMaxAccountFileBytes;
}

/// [maxBytes] in KB for the operator, rounded down to a tenth: rounded up, a
/// cap of 1,500 bytes reads as "up to 2 KB" to someone holding a 1.8 KB file.
String accountFileSizeLabel(int maxBytes) => NumberFormat('#,##0.#', ui.PlatformDispatcher.instance.locale.toString()).format((maxBytes * 10 ~/ 1024) / 10);

/// Why [name] was refused for a cap of [maxBytes]. Under 1 KB in bytes: in
/// KB rounded down, a cap under 103 bytes reads as "up to 0 KB".
String accountFileTooLarge(String name, int maxBytes) => maxBytes < 1024
    ? t.settings.accounts.fileTooLargeBytes(name: name, size: NumberFormat('#,##0', ui.PlatformDispatcher.instance.locale.toString()).format(maxBytes))
    : t.settings.accounts.fileTooLarge(name: name, size: accountFileSizeLabel(maxBytes));

/// A `certificate` field's certificate: the one stored (the view the host
/// wrote, as JSON), or a file just picked, opened with its password on Save
/// or Test. The file itself is never stored, nor the password.
typedef _Certificate = ({String name, String? stored, Uint8List? picked});

/// [bytes] opened with [password], off the UI thread where there is one: a
/// file may ask for 150,000 rounds of password derivation.
Future<OpenedPkcs12> openAccountCertificate(Uint8List bytes, String password) => compute(_openPkcs12, (bytes, password));

OpenedPkcs12 _openPkcs12((Uint8List, String) args) => openPkcs12(args.$1, args.$2);

/// Why [name] would not open, for the operator.
String accountCertificateProblem(String name, Pkcs12Problem problem) => switch (problem) {
  Pkcs12Problem.password => t.settings.accounts.certificateWrongPassword(name: name),
  Pkcs12Problem.noKey => t.settings.accounts.certificateNoKey(name: name),
  Pkcs12Problem.notPkcs12 => t.settings.accounts.certificateNotPkcs12(name: name),
  Pkcs12Problem.unsupported => t.settings.accounts.certificateUnsupported(name: name),
};

/// A failure the operator is told of in the field, reported once the dialog
/// knows whether it still shows it.
typedef _FileFailure = ({Object error, StackTrace stack, String context});

/// A `file` field's `accept` as the picker's type groups. Hints only: Android
/// offers every file whatever they say, and the extension reads what it is
/// handed, so a malformed `accept` offers every file rather than failing the
/// pick. `public.data` because iOS filters by UTI and throws for a group with
/// none, and an extension names extensions, not UTIs.
///
/// No group without extensions: Windows filters by extension alone and throws
/// for a group that names none, which would leave the field unfillable there.
List<XTypeGroup> accountFileTypeGroups(Map<String, dynamic> field) {
  final accept = field['accept'];
  if (accept is! Map) return const [];
  List<String> strings(Object? list) => list is List ? list.whereType<String>().toList() : const [];
  final extensions = strings(accept['extensions']);
  final mimeTypes = strings(accept['mimeTypes']);
  if (extensions.isEmpty) return const [];
  return [
    XTypeGroup(label: field['label'] as String?, extensions: extensions, mimeTypes: mimeTypes, uniformTypeIdentifiers: const ['public.data']),
  ];
}

/// One extension account's credentials, shown as a Modal Pane
/// (docs/design/layouts.md): a dialog on wide layouts, a full screen on
/// phones. The route provides the
/// title and chrome; the action row renders here because it depends on
/// this State (_testing, _loggedIn).
class AccountPane extends StatefulWidget {
  final HaLoServices services;
  final Map<String, dynamic> account;
  final VoidCallback onSaved;

  const AccountPane({super.key, required this.services, required this.account, required this.onSaved});

  @override
  State<AccountPane> createState() => _AccountPaneState();
}

class _AccountPaneState extends State<AccountPane> {
  final Map<String, TextEditingController> _controllers = {};

  /// Each `file` field's file, null when none is chosen. Kept apart from the
  /// stored credentials until Save, as the text fields are.
  final Map<String, ({String name, String base64})?> _files = {};

  /// Each `certificate` field's certificate, null when none is chosen, and
  /// the password of a file just picked.
  final Map<String, _Certificate?> _certificates = {};
  final Map<String, TextEditingController> _certificatePasswords = {};

  /// Why the last pick for a `file` field was refused, by field key.
  final Map<String, String> _fileErrors = {};

  /// The `file` fields whose pick is still open or being read. Save and Test
  /// wait for them: on Android a slow provider's file is still being copied
  /// with the dialog back on screen, and a Save then would store the field
  /// without it, saying nothing.
  final Set<String> _reading = {};

  /// Bumped by [_clear] so a pick that lands after a disconnect is dropped
  /// rather than filling the field again.
  int _fileGeneration = 0;
  bool _testing = false;

  /// A Save in flight: opening a certificate takes long enough to click
  /// again, and a second Save would pop the route under the dialog too.
  bool _saving = false;
  String? _testResult;
  bool _loggedIn = false;
  bool _secureStorageUnavailable = false;

  /// OAuth tokens obtained from a Login that haven't been saved yet — only
  /// persisted when the user presses Save, discarded on Cancel/close.
  Map<String, String>? _pendingCredentials;

  /// The sign-in in flight, or null when none is. Non-null is what puts the
  /// waiting body on screen in place of the Connect button, and what
  /// `_doOAuth` is parked on.
  _PendingOAuthLogin? _oauthLogin;

  /// True from the press of Connect until `_doOAuth` returns. The login has no
  /// on-screen presence during its network prologue — the LoFi registration
  /// and the OIDC discovery fetch — so without this the button stays live
  /// through it, and a second press strands the first attempt: nothing holds
  /// its completer once `_oauthLogin` is overwritten, so its await never
  /// returns and its deep-link subscription is never cancelled.
  bool _startingOAuth = false;

  /// Ends [login], waking the `_doOAuth` parked on it.
  ///
  /// Takes the login rather than reading `_oauthLogin`, so a result can only
  /// end the attempt it belongs to: handing one attempt's code to another's
  /// completer would exchange it against the wrong PKCE verifier.
  ///
  /// Idempotent, and must stay that way: a Completer throws on a second
  /// `complete` where the route pop this replaces was forgiving, and two
  /// results really can race — a deep link the OS delivers while the operator
  /// is already pressing Cancel, or `dispose` after either.
  void _resolveOAuth(_PendingOAuthLogin? login, String? code, {String? error, bool declined = false, String? issuedBy}) {
    if (login == null) return;
    if (login.completer.isCompleted) {
      // Dropping it is right — this login is already over — but dropping it
      // in silence leaves no record that an answer came back after the fact.
      debugPrint('[oauth] a result arrived after its login had already ended');
      return;
    }
    if (code != null && issuedBy != null && _withoutTrailingSlash(issuedBy) != _withoutTrailingSlash(login.issuer)) {
      // An issuer of the extension's own that sent the browser on to another
      // service: the code is that service's, for its client.
      code = null;
      error = _answeredByAnother('a code issued by "$issuedBy" for a sign-in at "${login.issuer}"');
      declined = true;
    }
    login.error = error;
    login.declined = declined;
    login.completer.complete(code);
  }

  String? _fieldError(String key, String value) {
    if (widget.account['key'] == 'qrz' && key == 'username' && value.contains('@')) {
      return "Don't use your email for login.";
    }
    return null;
  }

  /// Where the sign-in goes and for which extension (`signsInAt`), or null
  /// for an issuer that names no host.
  String? _signInLine(BuildContext context) {
    final host = Uri.tryParse(_oauth2?['issuer'] as String? ?? '')?.host;
    if (host == null || host.isEmpty) return null;
    return context.t.settings.accounts.signsInAt(host: host, extension: _ownerName);
  }

  /// The extension that declared this account.
  String? get _ownerKey => widget.account['extensionKey'] as String? ?? widget.account['key'] as String?;

  /// That extension's name, as the operator knows it.
  String get _ownerName =>
      widget.services.extensions.owningExtensionOf(_ownerKey)?.nameFor(LocaleSettings.currentLocale.languageCode) ?? '${widget.account['label']}';

  /// What the operator is told when another service answered this sign-in,
  /// reported as well: the extension's issuer passed the browser on, by
  /// mistake or on purpose, and a retry ends the same way every time.
  /// [detail] names what came back, and is cut short: the provider wrote it.
  String _answeredByAnother(String detail) {
    final clipped = detail.length > 300 ? '${detail.substring(0, 300)}…' : detail;
    ErrorReportingService.report(StateError('[$_ownerKey] $clipped'), StackTrace.current, context: 'oauth:answeredByAnother', told: true);
    return t.settings.accounts.oauthAnsweredByAnother(extension: _ownerName);
  }

  /// Markdown the account's extension wrote, drawing its own images.
  Widget _markdown(String data) => ExtensionMarkdownImages.owning(widget.services.extensions, _ownerKey, child: HaloMarkdown(data: data));

  List<Map<String, dynamic>> get _fields => (widget.account['fields'] as List? ?? const []).cast<Map<String, dynamic>>();

  Map<String, dynamic>? get _oauth2 => widget.account['oauth2'] as Map<String, dynamic>?;

  String get _kvKey => widget.account['kvKey'] as String;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    // Null is "secure storage is unreachable", and it must not stop the rest of
    // this: the controllers below are what the fields render from, so throwing
    // here would leave the dialog with no fields at all.
    final stored = await widget.services.extensions.getAccountCredentials(_kvKey);
    final creds = stored ?? const <String, String>{};
    setState(() {
      _secureStorageUnavailable = stored == null;
      _loggedIn = creds.isNotEmpty;
    });
    for (final field in _fields) {
      final key = field['key'] as String;
      if (field['type'] == 'file') {
        final data = creds[key];
        _files[key] = (data == null || data.isEmpty) ? null : (name: creds[accountFileNameKey(key)] ?? '', base64: data);
      } else if (field['type'] == 'certificate') {
        final stored = creds[key];
        final name = creds[accountFileNameKey(key)] ?? '';
        _certificates[key] = (stored == null || stored.isEmpty) ? null : (name: name, stored: stored, picked: null);
        _certificatePasswords[key] = TextEditingController();
        if (stored != null && stored.isNotEmpty) unawaited(_checkKeyHeld(key, name));
      } else {
        _controllers[key] = TextEditingController(text: creds[key] ?? '');
      }
    }
    // Existing credentials get verified right away, so the "Connected as"
    // area reflects reality without a manual Test.
    if (creds.isNotEmpty) await _test();
  }

  /// Says under a stored certificate's field when this device has no key
  /// for it: credentials an account synchronizes reach devices the key
  /// never does, and there every signature would fail.
  Future<void> _checkKeyHeld(String key, String name) async {
    final bool held;
    try {
      held = await widget.services.extensions.accountKeys.holds(_kvKey, key);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'accounts:key-held');
      return;
    }
    if (!held && mounted && _certificates[key]?.stored != null) {
      setState(() => _fileErrors[key] = t.settings.accounts.certificateNotOnDevice(name: name));
    }
  }

  @override
  void dispose() {
    // A login still parked on its completer would strand `_doOAuth`'s await
    // for the life of the isolate once this pane is gone.
    _resolveOAuth(_oauthLogin, null);
    for (final c in [..._controllers.values, ..._certificatePasswords.values]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      if (_oauth2 == null) {
        final entered = await _enteredCredentials();
        if (entered == null) return;
        await _saveWithKeys(entered);
      } else if (_pendingCredentials != null) {
        await widget.services.extensions.setAccountCredentials(_kvKey, _pendingCredentials!);
      }
    } catch (e, stack) {
      ErrorReportingService.report(
        e,
        stack,
        context: 'accounts:save',
        notice: ErrorNotice(
          widget.services.statusBar,
          key: 'accounts:save',
          text: t.settings.accounts.saveFailed(error: ErrorReportingService.messageOf(e)),
        ),
      );
      return;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
    widget.onSaved();
    if (mounted) Navigator.of(context).pop();
  }

  /// The keys first: credentials naming a certificate whose key is not there
  /// yet would sign with nothing. Credentials that then fail to save put the
  /// keys back, or every upload would send the old certificate signed with
  /// the new key; when even that fails, the account's keys go, so it signs
  /// nothing rather than signing wrong, and the fields say which certificates
  /// to choose again. Only an account with a certificate field has keys to
  /// keep or drop. After its stored credentials failed to load, the fields
  /// show none, so a Save adds the keys of files picked since and drops
  /// nothing: a key it never saw is one only the original file can bring back.
  Future<void> _saveWithKeys(({Map<String, String> credentials, Map<String, Uint8List> keys, Set<String> kept}) entered) async {
    final extensions = widget.services.extensions;
    if (_certificates.isEmpty) return extensions.setAccountCredentials(_kvKey, entered.credentials);
    final keep = _secureStorageUnavailable ? _certificates.keys.toSet() : entered.kept;
    final undo = await extensions.accountKeys.update(_kvKey, entered.keys, keep: keep);
    try {
      await extensions.setAccountCredentials(_kvKey, entered.credentials);
    } catch (_) {
      try {
        await undo();
      } catch (e, stack) {
        ErrorReportingService.report(e, stack, context: 'accounts:restore-keys');
        await _dropKeys();
      }
      rethrow;
    }
  }

  Future<void> _dropKeys() async {
    try {
      await widget.services.extensions.accountKeys.remove(_kvKey);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'accounts:drop-keys');
      return;
    }
    for (final MapEntry(:key, value: certificate) in _certificates.entries) {
      if (certificate?.stored != null) unawaited(_checkKeyHeld(key, certificate!.name));
    }
  }

  /// Bumped by [_clear] so an in-flight test's result can't repopulate the
  /// "Connected as" area after a disconnect.
  int _testGeneration = 0;

  Future<void> _clear() async {
    // Update the UI first — the keychain call shouldn't delay the visible
    // disconnect.
    _testGeneration++;
    setState(() {
      _loggedIn = false;
      _testing = false;
      _testResult = null;
      _pendingCredentials = null;
      _files.updateAll((_, _) => null);
      _certificates.updateAll((_, _) => null);
      _fileErrors.clear();
      _fileGeneration++;
    });
    for (final c in [..._controllers.values, ..._certificatePasswords.values]) {
      c.clear();
    }
    await widget.services.extensions.clearAccount(_kvKey);
    widget.onSaved();
  }

  /// What the fields hold now: each text field trimmed, each chosen file as
  /// its Base64 bytes with its name beside them, and each certificate as the
  /// host reads it. A certificate just picked is opened here, its key handed
  /// back in `keys` for Save to keep; `kept` are the fields whose stored key
  /// stays. Null, with the reason under the field, when one will not open.
  Future<({Map<String, String> credentials, Map<String, Uint8List> keys, Set<String> kept})?> _enteredCredentials() async {
    final credentials = {
      for (final MapEntry(:key, value: controller) in _controllers.entries) key: controller.text.trim(),
      for (final MapEntry(:key, value: file) in _files.entries)
        if (file != null) ...{key: file.base64, accountFileNameKey(key): file.name},
    };
    final keys = <String, Uint8List>{};
    final kept = <String>{};
    var opened = true;
    for (final MapEntry(:key, value: certificate) in _certificates.entries) {
      if (certificate == null) continue;
      final String view;
      if (certificate.picked case final bytes?) {
        try {
          final result = await openAccountCertificate(bytes, _certificatePasswords[key]?.text ?? '');
          view = jsonEncode(result.certificate.toJson());
          keys[key] = result.privateKeyPkcs8;
        } catch (e, stack) {
          // A wrong password or a file with no key is the operator's to fix,
          // and says so. A file this reader does not take, or a failure it
          // never expected, is ours to learn about: which cipher, which shape.
          final problem = e is Pkcs12Exception ? e.problem : Pkcs12Problem.unsupported;
          if (problem == Pkcs12Problem.unsupported) {
            ErrorReportingService.report(e, stack, context: 'accounts:open-certificate', told: mounted);
          } else {
            debugPrint('[accounts] $e');
          }
          if (mounted) setState(() => _fileErrors[key] = accountCertificateProblem(certificate.name, problem));
          opened = false;
          continue;
        }
        if (mounted) setState(() => _fileErrors.remove(key));
      } else {
        view = certificate.stored!;
        kept.add(key);
      }
      credentials[key] = view;
      credentials[accountFileNameKey(key)] = certificate.name;
    }
    return opened ? (credentials: credentials, keys: keys, kept: kept) : null;
  }

  /// Asks the operator for a file for [field], and holds it until Save. A
  /// cancel changes nothing; a refused file leaves the one already chosen.
  Future<void> _chooseFile(Map<String, dynamic> field) async {
    final key = field['key'] as String;
    final generation = _fileGeneration;
    setState(() => _reading.add(key));
    ({String name, String base64})? picked;
    String? error;
    _FileFailure? failure;
    try {
      (picked, error, failure) = await _readFile(field);
    } catch (e, stack) {
      // Nothing in the read is meant to throw. Left to the zone, it would
      // leave the field reading, and Save and Test off, until the dialog closed.
      error = t.settings.accounts.fileUnreadable(error: ErrorReportingService.messageOf(e));
      failure = (error: e, stack: stack, context: 'accounts:choose-file');
    }
    // A pick that lands after Disconnect, or after the dialog closed, shows
    // nothing: reported as told, it would reach no one at all.
    if (failure != null) {
      ErrorReportingService.report(failure.error, failure.stack, context: failure.context, told: mounted && generation == _fileGeneration);
    }
    if (!mounted) return;
    setState(() {
      _reading.remove(key);
      if (generation != _fileGeneration) return;
      if (picked != null && field['type'] == 'certificate') {
        _certificates[key] = (name: picked.name, stored: null, picked: base64Decode(picked.base64));
        _certificatePasswords[key]?.clear();
      } else if (picked != null) {
        _files[key] = picked;
      }
      if (error != null) {
        _fileErrors[key] = error;
      } else if (picked != null) {
        _fileErrors.remove(key);
      }
    });
  }

  /// The file the operator picks for [field], or why it was refused, with
  /// the failure to report when it was one; none of them for a cancel.
  Future<(({String name, String base64})?, String?, _FileFailure?)> _readFile(Map<String, dynamic> field) async {
    final maxBytes = accountFileCap(field);
    final XFile? file;
    try {
      file = await accountFilePicker(acceptedTypeGroups: accountFileTypeGroups(field), maxBytes: maxBytes);
    } on PickedFileTooLarge catch (e) {
      // Android's channel refuses it while copying, before there is a file.
      return (null, accountFileTooLarge(e.name ?? field['label'] as String? ?? '', maxBytes), null);
    } catch (e, stack) {
      return (null, t.settings.accounts.fileUnreadable(error: ErrorReportingService.messageOf(e)), (error: e, stack: stack, context: 'accounts:pick-file'));
    }
    if (file == null) return (null, null, null);
    try {
      final bytes = await readPickedFile(file, maxBytes: maxBytes);
      // Stored, an empty file reads back as no file at all, while the
      // operator saw it chosen.
      if (bytes.isEmpty) return (null, t.settings.accounts.fileEmpty(name: file.name), null);
      return ((name: file.name, base64: base64Encode(bytes)), null, null);
    } on PickedFileTooLarge {
      return (null, accountFileTooLarge(file.name, maxBytes), null);
    } catch (e, stack) {
      return (null, t.settings.accounts.fileUnreadable(error: ErrorReportingService.messageOf(e)), (error: e, stack: stack, context: 'accounts:read-file'));
    }
  }

  Widget _fileField(BuildContext context, Map<String, dynamic> field) {
    final theme = Theme.of(context);
    final key = field['key'] as String;
    final certificate = _certificates[key];
    final isCertificate = field['type'] == 'certificate';
    final String? name = isCertificate ? certificate?.name : _files[key]?.name;
    final reading = _reading.contains(key);
    final chooser = InputDecorator(
      decoration: poloFieldDecoration(context, field['label'] as String).copyWith(errorText: _fileErrors[key], errorMaxLines: 3),
      // Wraps, so on a narrow phone the buttons drop under the name, and
      // under each other, rather than overflow the row.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            name == null ? context.t.settings.accounts.noFileChosen : (name.isEmpty ? context.t.settings.accounts.fileChosen : name),
            style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (reading)
                const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
              else if (name != null)
                TextButton(
                  onPressed: () => setState(() {
                    if (isCertificate) {
                      _certificates[key] = null;
                    } else {
                      _files[key] = null;
                    }
                    _fileErrors.remove(key);
                  }),
                  child: Text(context.t.settings.accounts.removeFile),
                ),
              TextButton(onPressed: reading ? null : () => _chooseFile(field), child: Text(context.t.settings.accounts.chooseFile)),
            ],
          ),
        ],
      ),
    );
    // A file just picked asks for its password; a stored certificate needs
    // none, since the host keeps its key opened.
    final password = _certificatePasswords[key];
    if (!isCertificate || certificate?.picked == null || password == null) return chooser;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        chooser,
        const SizedBox(height: Space.md),
        SecretTextField(
          controller: password,
          style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14),
          decoration: poloFieldDecoration(context, context.t.settings.accounts.certificatePassword),
          onChanged: (_) => setState(() => _fileErrors.remove(key)),
        ),
      ],
    );
  }

  Future<void> _test() async {
    final generation = _testGeneration;
    setState(() {
      _testing = true;
      _testResult = null;
    });

    final Map<String, String> creds;
    var keys = const <String, Uint8List>{};
    if (_oauth2 != null) {
      final stored = _pendingCredentials ?? await widget.services.extensions.getAccountCredentials(_kvKey);
      if (stored == null) {
        // The read failed. Resetting `_testing` is the point: left true, it
        // disables Test AND Connect for as long as the dialog stays open.
        if (mounted && generation == _testGeneration) {
          setState(() {
            _testing = false;
            _secureStorageUnavailable = true;
          });
        }
        return;
      }
      creds = stored;
    } else {
      final entered = await _enteredCredentials();
      if (entered == null) {
        // A certificate would not open, and says why under its field.
        if (mounted && generation == _testGeneration) setState(() => _testing = false);
        return;
      }
      creds = entered.credentials;
      keys = entered.keys;
    }

    // A certificate just picked signs with its own key, which Save has not
    // kept yet.
    final res = await widget.services.extensions.accountKeys.withKeys(
      _kvKey,
      keys,
      () => widget.services.extensions.testCredentials(widget.account['key'] as String, creds),
    );

    if (mounted && generation == _testGeneration) {
      setState(() {
        _testing = false;
        _testResult = res;
      });
    }
  }

  Future<void> _doOAuth() async {
    if (_startingOAuth) return;
    setState(() => _startingOAuth = true);
    final oauth2 = _oauth2!;
    final issuer = oauth2['issuer'] as String;
    final clientId = oauth2['clientId'] as String;
    final scopes = (oauth2['scopes'] as List).cast<String>();
    // Every platform opens the sign-in page in the operator's own browser.
    // What differs is only how the code comes home: Web, Linux and Windows go
    // through LoFi's webhook relay, everywhere else the OS delivers the
    // native com.ham2k.*.auth:// redirect as a deep link. Web and Linux have
    // no choice; Windows registers the schemes and takes the relay anyway,
    // deliberately — oauth_browser_login.dart's header has the whole rule.
    final useRelay = oauthUsesWebhookRelay();
    final redirectUrl = (useRelay ? oauth2['webhookRedirectUrl'] : oauth2['redirectUrl']) as String?;

    // A client Ham2K registered for one extension signs in for that one
    // alone: the tokens it gets are the operator's account there
    // (oauth_clients.dart). Asked of the issuer and both redirects before
    // anything is fetched, and again of the endpoints the issuer's discovery
    // document names.
    bool registeredToAnother(String? registeredTo) {
      if (registeredTo == null || registeredTo == _ownerKey) return false;
      final locale = LocaleSettings.currentLocale.languageCode;
      widget.services.statusBar.setMessage(
        key: 'accounts:login',
        text: t.settings.accounts.oauthClientRegisteredTo(
          owner: widget.services.extensions.owningExtensionOf(registeredTo)?.nameFor(locale) ?? registeredTo,
          extension: _ownerName,
        ),
      );
      return true;
    }

    try {
      if (registeredToAnother(
        registeredOAuthClientOwner([Uri.parse(issuer)], clientId) ??
            registeredOAuthRedirectOwner(oauth2['redirectUrl'] as String?) ??
            registeredOAuthRedirectOwner(oauth2['webhookRedirectUrl'] as String?),
      )) {
        return;
      }
      if (redirectUrl == null) {
        // Only reachable if some future OAuth2 hook doesn't declare
        // webhookRedirectUrl — SOTA always does. Fail with the same relay
        // message rather than a null-check crash three lines down. A defect in
        // the extension, so it uploads.
        throw _LoginFailure(t.settings.accounts.relayLoginUnavailable);
      }

      // Only the relay path needs this device's LoFi identity — the native
      // deep-link path (used on macOS/Android/iOS) never
      // touches LoFi at all. Goes through
      // `connectLofiRealtime` itself (register-and-subscribe, same as boot
      // does) rather than re-deriving that sequence inline — boot may not
      // have reached it yet on a fresh device, so it's still called here,
      // just through the one place that knows how, not a second copy of it.
      LofiClientRegistration? registration;
      if (useRelay) {
        // A CURRENT webhook token, not the cached one: it goes straight into
        // this login's `state`, and the relay refuses an expired one with a
        // message the operator cannot act on.
        registration = await widget.services.connectLofiRealtime(refreshWebhookToken: true);
        if (registration == null) {
          throw OAuthLoginRefused(t.settings.accounts.relayLoginUnavailable);
        }
      }

      final userAgent = await ham2kUserAgent();
      // Each address below is one the extension caused, held to what it
      // declared: the issuer it names, and the endpoints that issuer's
      // discovery document names (extension_requests.dart).
      final grant = widget.services.extensions.networkGrantFor(_ownerKey);
      checkedOAuthUrl(issuer, grant);
      final discoveryUrl = Uri.parse('$issuer/.well-known/openid-configuration');
      final discoveryClient = ExtensionClient(grant);
      final http.Response response;
      try {
        response = await discoveryClient.get(discoveryUrl, headers: {'User-Agent': userAgent});
      } finally {
        discoveryClient.close();
      }
      if (response.statusCode != 200) throw _LoginFailure('Failed to load OIDC discovery: ${response.statusCode}');
      final endpoints = oauthEndpointsFrom(issuer: issuer, discovery: jsonDecode(response.body) as Map<String, dynamic>, grant: grant);
      if (registeredToAnother(registeredOAuthClientOwner([endpoints.authorization, endpoints.token], clientId))) return;

      final codeVerifier = _randomString(64);
      final codeChallenge = _sha256Challenge(codeVerifier);
      // On the relay path, `state` carries two jobs at once: a per-attempt
      // CSRF nonce (`n`, so a stale/replayed redirect from a previous
      // attempt can't be mistaken for this one — the whole encoded blob is
      // what gets compared, not just `n` in isolation), and this device's
      // signed webhook-relay token (`t`), which is how LoFi's public
      // callback endpoint knows which client's channel to notify
      // — every compliant OAuth provider is required to echo `state` back
      // unmodified, which is what makes this portable across providers
      // without a per-provider wildcard-redirect negotiation. On the
      // native path `state` is just a plain CSRF nonce, same as always —
      // the redirect_uri itself already identifies this device.
      final state = useRelay
          ? base64Url.encode(utf8.encode(jsonEncode({'n': _randomString(16), 't': registration!.webhookClientToken, 'p': widget.account['key']})))
          : _randomString(16);

      final authUri = endpoints.authorization.replace(
        queryParameters: {
          'response_type': 'code',
          'client_id': clientId,
          'redirect_uri': redirectUrl,
          'scope': scopes.join(' '),
          'state': state,
          'code_challenge': codeChallenge,
          'code_challenge_method': 'S256',
        },
      );

      if (!mounted) return;

      final login = _PendingOAuthLogin(
        authUri: authUri,
        issuer: issuer,
        // The waiting body only resolves a login on the relay platforms; on
        // the deep-link ones the listener below is what ends it, so it gets
        // no relay wiring at all.
        expectedState: useRelay ? state : null,
        webhookEvents: useRelay ? widget.services.webhookEvents : null,
        fetchWebhookEvents: useRelay ? widget.services.extensions.fetchLofiWebhookEvents : null,
      );

      StreamSubscription<Uri>? linkSub;
      if (!useRelay) {
        // The sign-in page opens in the operator's own browser, same as the
        // relay platforms; here the provider redirects to a
        // com.ham2k.*.auth:// URL these platforms register, and the OS hands
        // it back through DeepLinkService. This listener is what completes
        // the login — the waiting body carries no relay wiring and never
        // resolves on its own.
        final sentTo = Uri.parse(redirectUrl);
        linkSub = widget.services.deepLinks.links.listen((uri) {
          if (!DeepLinkService.isAuthCallback(uri)) return;
          if (uri.queryParameters['state'] != state) {
            // A redirect from an attempt the operator abandoned, or one meant
            // for another login. Dropping it is right; dropping it in silence
            // leaves a pane waiting with no record that anything came back.
            debugPrint('[oauth] ignoring an auth callback for a different attempt');
            return;
          }
          if (uri.scheme != sentTo.scheme || uri.host.toLowerCase() != sentTo.host.toLowerCase() || uri.path != sentTo.path) {
            // This attempt's state on another redirect: the service sent
            // another client's code home, after an issuer of the extension's
            // own passed the browser on to it.
            _resolveOAuth(
              login,
              null,
              error: _answeredByAnother('a callback on ${uri.replace(query: '')}, not the redirect "$redirectUrl" this sign-in sent'),
              declined: true,
            );
            return;
          }
          final callbackCode = uri.queryParameters['code'];
          final callbackError = uri.queryParameters['error_description'] ?? uri.queryParameters['error'];
          _resolveOAuth(
            login,
            callbackCode,
            // A redirect whose state matched but that carries neither a code
            // nor an error is the same incomplete answer the relay path
            // names, and it ends the login the same way: with a message,
            // rather than returning the operator to Connect with nothing
            // said and nothing to try differently.
            error: callbackError ?? (callbackCode == null ? t.settings.accounts.loginIncompleteResponse : null),
            declined: oauthErrorIsAnAnswer(uri.queryParameters['error']),
            issuedBy: uri.queryParameters['iss'],
          );
        }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'deep-link:auth-callback'));
      }

      String? code;
      setState(() => _oauthLogin = login);
      try {
        code = await login.completer.future;
      } finally {
        // The UI comes back FIRST, and a cancel that misbehaves cannot stop
        // it: `linkSub` rides a plugin event channel, and one that throws (or
        // never returns) would otherwise leave the spinner up for good, with
        // Connect unreachable behind it and "login failed" in the status bar
        // beside it. Not `mounted` when the pane was closed mid-login:
        // `dispose` resolved the completer on the way out, and there is no
        // State left to update.
        if (mounted) setState(() => _oauthLogin = null);
        try {
          await linkSub?.cancel();
        } catch (e, stack) {
          ErrorReportingService.report(e, stack, context: 'oauth:cancelLinkSub');
        }
      }
      final authError = login.error;

      if (code == null) {
        // A provider's other error codes, and an incomplete answer, are
        // faults: a broken client or scope fails every operator's sign-in.
        if (authError != null) throw login.declined ? OAuthLoginRefused(authError) : _LoginFailure(authError);
        return;
      }

      // The pane (an Escape-dismissible ModalPaneRoute) can have been closed
      // while the system-browser login above was in progress —
      // nothing left to update, and no Save button left to hold
      // `_pendingCredentials` for.
      if (!mounted) return;
      setState(() => _testing = true);

      // Through Ham2K's CORS proxy on web, direct everywhere else — SOTA's
      // Keycloak sends this endpoint no Access-Control-Allow-Origin, so a
      // browser refuses the exchange after the sign-in has already
      // succeeded. The extension's own refresh grant takes the same route
      // (halo_extension_host's extensionFetchUri). Judged as the endpoint the
      // discovery document named, not the proxy's address.
      final tokenClient = ExtensionClient(grant, named: endpoints.token, followRedirects: false);
      final http.Response tokenResponse;
      try {
        tokenResponse = await tokenClient.post(
          ham2kSsoFetchUri(endpoints.token, onWeb: kIsWeb),
          headers: {'Content-Type': 'application/x-www-form-urlencoded', 'User-Agent': userAgent},
          body: {'grant_type': 'authorization_code', 'client_id': clientId, 'code': code, 'redirect_uri': redirectUrl, 'code_verifier': codeVerifier},
        );
      } finally {
        tokenClient.close();
      }

      // Never the body itself, nor a FormatException quoting it: a token
      // endpoint's answer can echo the code or carry a token, and this
      // message is shown and uploaded. Only its RFC 6749 §5.2 `error` code,
      // which tells an expired code from a broken client registration.
      final status = tokenResponse.statusCode;
      Map<String, dynamic>? oauthReply;
      try {
        oauthReply = jsonDecode(tokenResponse.body) as Map<String, dynamic>;
      } catch (_) {}
      final errorCode = oauthReply?['error'];
      final replyCode = errorCode is String && RegExp(r'^[A-Za-z0-9_.-]{1,64}$').hasMatch(errorCode) ? errorCode : null;
      if (status != 200 || oauthReply?['access_token'] is! String) {
        if (replyCode != null) throw _LoginFailure(t.settings.accounts.tokenExchangeFailedCode(status: status, code: replyCode));
        if (status != 200) throw _LoginFailure(t.settings.accounts.tokenExchangeFailed(status: status));
        throw _LoginFailure(t.settings.accounts.tokenReplyUnreadable);
      }
      final credentials = <String, String>{};
      final reply = oauthReply!;
      credentials['accessToken'] = reply['access_token'] as String;
      if (reply['refresh_token'] != null) credentials['refreshToken'] = reply['refresh_token'] as String;
      if (reply['id_token'] != null) credentials['idToken'] = reply['id_token'] as String;

      // Same reason as above — the pane may have closed during the token
      // exchange itself.
      if (!mounted) return;
      // Held until the user presses Save — nothing is persisted yet.
      setState(() {
        _pendingCredentials = credentials;
        _testing = false;
      });
      // Verify the fresh tokens right away, same as opening with stored ones.
      await _test();
    } catch (e, stack) {
      // Said and reported whether or not the pane is still here: the status
      // bar is the app's, and closed mid-exchange, it is the only record
      // that the sign-in failed. Untold, it would raise the generic notice.
      if (mounted) setState(() => _testing = false);
      widget.services.statusBar.setMessage(
        key: 'accounts:login',
        text: t.settings.accounts.loginFailed(error: e),
      );
      ErrorReportingService.report(e, stack, context: 'oauth:login', told: true);
    } finally {
      if (mounted) {
        setState(() => _startingOAuth = false);
      } else {
        _startingOAuth = false;
      }
    }
  }

  String _randomString(int length) {
    final rand = Random.secure();
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~';
    return List.generate(length, (index) => chars[rand.nextInt(chars.length)]).join();
  }

  String _sha256Challenge(String verifier) {
    final bytes = utf8.encode(verifier);
    final digest = sha256.convert(bytes);
    return base64Url.encode(digest.bytes).replaceAll('=', '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final oauthLogin = _oauthLogin;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_oauth2 != null) ...[
          if (oauthLogin != null) ...[
            OAuthBrowserLoginBody(
              // A second attempt is a fresh wait, not the previous one
              // carrying over its timers, its launch failure and its
              // 90-seconds-of-silence message.
              key: ObjectKey(oauthLogin),
              authUri: oauthLogin.authUri,
              expectedState: oauthLogin.expectedState,
              webhookEvents: oauthLogin.webhookEvents,
              fetchWebhookEvents: oauthLogin.fetchWebhookEvents,
              onCode: (code, issuedBy) => _resolveOAuth(oauthLogin, code, issuedBy: issuedBy),
              onError: (error, {declined = false}) => _resolveOAuth(oauthLogin, null, error: error, declined: declined),
              onCancel: () => _resolveOAuth(oauthLogin, null),
            ),
          ] else if (_pendingCredentials != null) ...[
            Text(
              context.t.settings.accounts.loggedInAs(identity: ExtensionService.identityFromCredentials(_pendingCredentials!) ?? '${widget.account['label']}'),
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.md),
            Text(context.t.settings.accounts.pressSaveToKeep, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
          ] else if (_secureStorageUnavailable) ...[
            Text(storageUnavailableMessage(context), style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
          ] else if (_loggedIn) ...[
            Text(
              context.t.settings.accounts.connectedTo(label: '${widget.account['label']}'),
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ] else ...[
            // Who is asking, and where the operator is about to sign in: the
            // issuer is the extension's choice, and the tokens go to it.
            if (_signInLine(context) case final line?) ...[
              Text(line, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
              const SizedBox(height: Space.sm),
            ],
            OutlinedButton(onPressed: (_testing || _startingOAuth) ? null : _doOAuth, child: Text(context.t.settings.accounts.connect)),
          ],
        ] else ...[
          ..._fields.map((field) {
            final key = field['key'] as String;
            final preface = field['preface'] as String?;
            final postface = field['postface'] as String?;
            final controller = _controllers[key];
            final isFile = (field['type'] == 'file' && _files.containsKey(key)) || (field['type'] == 'certificate' && _certificates.containsKey(key));

            if (controller == null && !isFile) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.only(bottom: Space.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (preface != null && preface.isNotEmpty) ...[_markdown(preface), const SizedBox(height: Space.md)],
                  if (isFile)
                    _fileField(context, field)
                  else if (field['type'] == 'secret')
                    SecretTextField(
                      controller: controller!,
                      style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14),
                      decoration: poloFieldDecoration(context, field['label'] as String).copyWith(errorText: _fieldError(key, controller.text)),
                      onChanged: (_) => setState(() {}),
                    )
                  else
                    TextField(
                      selectAllOnFocus: false,
                      controller: controller!,
                      style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14),
                      keyboardType: field['type'] == 'email' ? TextInputType.emailAddress : TextInputType.text,
                      decoration: poloFieldDecoration(context, field['label'] as String).copyWith(errorText: _fieldError(key, controller.text)),
                      onChanged: (_) => setState(() {}),
                    ),
                  if (postface != null && postface.isNotEmpty) ...[const SizedBox(height: Space.md), _markdown(postface)],
                ],
              ),
            );
          }),
        ],
        if (_loggedIn && _pendingCredentials == null) ...[
          const SizedBox(height: Space.md),
          Center(
            child: OutlinedButton(onPressed: _clear, child: Text(context.t.settings.accounts.disconnect)),
          ),
        ],
        // Hidden while a sign-in is in flight: it can only report on the
        // credentials this dialog opened with, which are the ones being
        // replaced — and a stale verdict beside a spinner reads as this
        // login's own progress.
        if (oauthLogin == null) ...[
          const SizedBox(height: Space.xl),
          const Divider(),
          const SizedBox(height: Space.md),
          Text(context.t.settings.accounts.connectedAs, style: theme.textTheme.titleSmall?.copyWith(color: HaloTokens.of(context)['accent'])),
          const SizedBox(height: Space.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(Space.md),
                  decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
                  child: _testing
                      ? const SizedBox(
                          height: 20,
                          child: Center(child: SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))),
                        )
                      : _markdown(_testResult ?? '—'),
                ),
              ),
              const SizedBox(width: Space.md),
              TextButton(onPressed: _testing || _saving || _reading.isNotEmpty ? null : _test, child: Text(context.t.settings.accounts.test)),
            ],
          ),
        ],
        const SizedBox(height: Space.xxl),
        haloDialogFooterRow(
          // Disabled during a sign-in, like Save: closing the whole dialog
          // abandons the login through `dispose`, which reads as the same
          // gesture as the waiting body's own "Cancel sign-in" and is not.
          // The pane's header close button remains, so this is about telling
          // the two apart, not about trapping the operator in the wait.
          cancel: TextButton(onPressed: oauthLogin == null ? () => Navigator.of(context).pop() : null, child: Text(context.t.common.cancel)),
          actions: [
            FilledButton(
              onPressed: oauthLogin == null && _reading.isEmpty && !_saving ? _save : null,
              child: _saving ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)) : Text(context.t.common.save),
            ),
          ],
        ),
      ],
    );
  }
}
