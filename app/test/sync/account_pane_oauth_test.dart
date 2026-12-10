// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The account pane's half of the OAuth login: starting one, holding the
// completer the answer arrives on, and ending it.
// `oauth_browser_login_test.dart` covers the waiting body the pane hosts;
// this covers the pane that drives it.
//
// Everything here has to get through `_doOAuth`'s network prologue first —
// the OIDC discovery GET is a top-level `package:http` call with no
// injection point, so these run inside an `HttpOverrides` zone that answers
// the discovery and token endpoints. `oauthUsesWebhookRelay()` reports
// `android` under `flutter test`, so this is the DEEP-LINK path throughout:
// the code comes home through `HaLoServices.deepLinks`, faked here, which is
// the only way the completed-login path can be exercised at all.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/deep_link_service.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/oauth_browser_login.dart';
import 'package:ham2k_logger/views/settings/accounts_panel.dart';

import '../support/halo_test_support.dart';

const _issuer = 'https://sso.example.org/auth/realms/TEST';
const _redirect = 'com.ham2k.logger.test.auth://testsso';

/// A JWT whose payload names an identity — the pane has no username to show
/// for an OAuth account, so this is what "logged in as" reads out of.
final _idToken = 'x.${base64Url.encode(utf8.encode(jsonEncode({'preferred_username': 'N0DEV'}))).replaceAll('=', '')}.y';

/// Feeds `_doOAuth` the two endpoints it fetches. Counting is the point for
/// the double-tap test: a second login is invisible in the UI (the first's
/// waiting body is already up) but shows here as a second discovery GET.
class _OAuthHttpOverrides extends HttpOverrides {
  int discoveryFetches = 0;
  int tokenExchanges = 0;

  /// Where the discovery document points the endpoints; the issuer's own
  /// realm when null.
  String? endpointBase;

  /// What the token endpoint answers instead of tokens, when set.
  ({int status, String body})? tokenRefusal;

  /// Holds the token endpoint's answer until completed, when set.
  Completer<void>? tokenHeld;

  @override
  HttpClient createHttpClient(SecurityContext? context) => _FakeHttpClient(this);
}

class _FakeHttpClient implements HttpClient {
  final _OAuthHttpOverrides owner;
  _FakeHttpClient(this.owner);

  Future<HttpClientRequest> _open(String method, Uri url) async {
    if (url.path.endsWith('/.well-known/openid-configuration')) {
      owner.discoveryFetches++;
      return _FakeRequest(
        url,
        method,
        jsonEncode({
          'issuer': _issuer,
          'authorization_endpoint': '${owner.endpointBase ?? _issuer}/protocol/openid-connect/auth',
          'token_endpoint': '${owner.endpointBase ?? _issuer}/protocol/openid-connect/token',
        }),
      );
    }
    if (url.path.endsWith('/token')) {
      owner.tokenExchanges++;
      await owner.tokenHeld?.future;
      if (owner.tokenRefusal case final refusal?) return _FakeRequest(url, method, refusal.body, status: refusal.status);
      return _FakeRequest(url, method, jsonEncode({'access_token': 'ACCESS', 'refresh_token': 'REFRESH', 'id_token': _idToken}));
    }
    return _FakeRequest(url, method, '{}', status: 404);
  }

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) => _open(method, url);
  @override
  Future<HttpClientRequest> getUrl(Uri url) => _open('GET', url);
  @override
  Future<HttpClientRequest> postUrl(Uri url) => _open('POST', url);
  @override
  void close({bool force = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeRequest implements HttpClientRequest {
  @override
  final Uri uri;
  @override
  final String method;
  final String body;
  final int status;
  @override
  final HttpHeaders headers = _FakeHeaders();

  _FakeRequest(this.uri, this.method, this.body, {this.status = 200});

  @override
  Future<HttpClientResponse> close() async => _FakeResponse(body, status);
  @override
  void add(List<int> data) {}
  @override
  void write(Object? obj) {}
  @override
  Future<void> addStream(Stream<List<int>> stream) async {}
  @override
  Future<HttpClientResponse> get done async => _FakeResponse(body, status);
  // IOClient sets followRedirects, maxRedirects, contentLength and
  // persistentConnection before closing the request. Throwing on those (the
  // default noSuchMethod) surfaces as "Login failed: NoSuchMethodError"
  // through _doOAuth's catch, which reads exactly like a login that never
  // started.
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeHeaders implements HttpHeaders {
  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {}
  @override
  void add(String name, Object value, {bool preserveHeaderCase = false}) {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakeResponse extends Stream<List<int>> implements HttpClientResponse {
  final String body;
  @override
  final int statusCode;
  _FakeResponse(this.body, this.statusCode);

  @override
  int get contentLength => body.length;
  @override
  HttpHeaders get headers => _FakeHeaders();
  @override
  bool get isRedirect => false;
  @override
  bool get persistentConnection => false;
  @override
  String get reasonPhrase => '';
  @override
  List<Cookie> get cookies => const [];
  @override
  List<RedirectInfo> get redirects => const [];
  @override
  HttpClientResponseCompressionState get compressionState => HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(void Function(List<int> event)? onData, {Function? onError, void Function()? onDone, bool? cancelOnError}) =>
      Stream<List<int>>.value(utf8.encode(body)).listen(onData, onError: onError, onDone: onDone, cancelOnError: cancelOnError);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Stands in for the OS delivering a `com.ham2k.*.auth://` redirect.
class _FakeDeepLinkService extends DeepLinkService {
  final _controller = StreamController<Uri>.broadcast();
  @override
  Stream<Uri> get links => _controller.stream;
  void deliver(Uri uri) => _controller.add(uri);
  Future<void> dispose() => _controller.close();
}

/// Keeps credentials in memory so Save and the "already connected" read are
/// real rather than a null "storage unavailable" answer.
class _AccountExtensionService extends ExtensionServiceWithFakeHost {
  _AccountExtensionService(super.mockHost);
  final Map<String, Map<String, String>> store = {};

  @override
  Future<Map<String, String>> getAccountCredentials(String kvKey) async => store[kvKey] ?? const {};
  @override
  Future<void> setAccountCredentials(String kvKey, Map<String, String> credentials) async {
    store[kvKey] = credentials;
  }

  /// Every `refreshWebhookToken` this pane asked for, in order.
  final registrationRefreshes = <bool>[];

  @override
  Future<LofiClientRegistration?> ensureLofiClientRegistered({bool refreshWebhookToken = false}) async {
    registrationRefreshes.add(refreshWebhookToken);
    return (pushChannelName: 'client-test-channel', webhookClientToken: 'signed--token');
  }

  /// What LoFi's relay holds for this device: every provider's answer, as
  /// the provider's redirect carried it.
  final relayEvents = <Map<String, dynamic>>[];

  @override
  Future<List<Map<String, dynamic>>> fetchLofiWebhookEvents() async => [...relayEvents];
}

final _accountDefinition = {
  'key': 'testsso',
  'ok': true,
  'value': {
    'key': 'testsso',
    'extensionKey': 'testsso',
    'kvKey': 'testsso',
    'label': 'Test SSO',
    'oauth2': {
      'issuer': _issuer,
      'clientId': 'com.ham2k.logger.test',
      'redirectUrl': _redirect,
      'webhookRedirectUrl': 'https://relay.example.net/oauth',
      'scopes': ['openid'],
    },
  },
};

typedef _Harness = ({HaLoServices services, _FakeDeepLinkService links, _OAuthHttpOverrides http, _AccountExtensionService extensions});

/// The extension behind the account, declaring [domains]: the sign-in's
/// issuer and endpoints are requests it causes, held to them.
Future<_Harness> _harness(_OAuthHttpOverrides overrides, {List<String> domains = const ['sso.example.org'], Map<String, dynamic>? account}) async {
  SharedPreferences.setMockInitialValues({});
  final settings = SettingsService(await SharedPreferences.getInstance());
  final extensions = _AccountExtensionService(
    FakeExtensionHost({
      'account:*:getDefinition': [account ?? _accountDefinition],
    }),
  );
  extensions.settings = settings;
  extensions.debugSetAvailableExtensions([ExtensionInfo(key: 'testsso', file: 'testsso.js', core: false, name: 'Test SSO', domains: domains)]);
  final links = _FakeDeepLinkService();
  final services = HaLoServices(HaLoDatabase(NativeDatabase.memory()), settings, extensions: extensions, deepLinks: links);
  return (services: services, links: links, http: overrides, extensions: extensions);
}

/// Opens the account pane and presses Connect, stopping while the login is
/// still waiting for the browser.
///
/// Bounded pumps rather than `pumpAndSettle`: the waiting body's
/// indeterminate progress indicator never settles.
Future<void> _pump(WidgetTester tester, {int times = 12}) async {
  for (var i = 0; i < times; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Lets the REAL event loop run, then rebuilds.
///
/// Everything that ends a login lands here rather than in `tester.pump`:
/// `_doOAuth` resumes from its completer onto the real loop, and its
/// `finally` — which clears `_oauthLogin` and re-enables Connect — plus the
/// token exchange after it are invisible to fake async. Without this the
/// wait appears to end while `_startingOAuth` is still set, so the NEXT
/// press of Connect silently does nothing.
///
/// Turns of the loop, not a stretch of real time: that work is completers
/// and an in-memory HTTP fake, done in a bounded number of turns however
/// slow the machine, where a fixed sleep is a bet on its speed.
Future<void> _flush(WidgetTester tester) async {
  await tester.runAsync(() => pumpEventQueue(times: 100));
  await _pump(tester);
}

/// Hands the pane a redirect the way the OS would, and lets it be acted on.
Future<void> _deliver(WidgetTester tester, _FakeDeepLinkService links, String uri) async {
  links.deliver(Uri.parse(uri));
  await _flush(tester);
}

Future<_Harness> _openPane(
  WidgetTester tester,
  _OAuthHttpOverrides overrides, {
  List<String> domains = const ['sso.example.org'],
  Map<String, dynamic>? account,
}) async {
  final h = await _harness(overrides, domains: domains, account: account);
  await tester.pumpWidget(
    TranslationProvider(
      // showAccountDialogByKey opens on the app's root navigator, so it needs
      // the navigatorKey main.dart wires up rather than this test's context.
      child: MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: SizedBox()),
      ),
    ),
  );
  unawaited(showAccountDialogByKey(h.services, 'testsso'));
  await tester.pumpAndSettle();
  return h;
}

Finder get _connect => find.widgetWithText(OutlinedButton, t.settings.accounts.connect);
Finder get _cancelLogin => find.widgetWithText(TextButton, t.settings.accounts.cancelLogin);
Finder get _save => find.widgetWithText(FilledButton, t.common.save);
Finder get _footerCancel => find.widgetWithText(TextButton, t.common.cancel);

bool _enabled(WidgetTester tester, Finder f) => (tester.widget(f) as ButtonStyleButton).onPressed != null;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // `_doOAuth` stamps every request with `ham2kUserAgent()`, which THROWS
  // when package_info_plus's channel can't answer — headless tests exactly.
  // Without this the login aborts in the prologue and never reaches the
  // waiting body, which looks identical to the login simply not starting.
  PackageInfo.setMockInitialValues(appName: 'Ham2K Logger', packageName: 'com.ham2k.logger.test', version: '0.1.0', buildNumber: '1', buildSignature: '');

  testWidgets('the authorization code comes home and the pane offers to keep it', (tester) async {
    // The one path that has never run against a real provider: HALO-372 means
    // every live attempt dies at "Client not found" before a code exists. If
    // the deep-link listener, the completer, the token exchange and the
    // credential hand-off do not connect to each other, this is the only
    // place it shows.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);

      expect(find.text(t.settings.accounts.browserLoginTitle), findsOneWidget);

      final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
      await _deliver(tester, h.links, '$_redirect?code=THE_CODE&state=${Uri.encodeQueryComponent(state)}');

      expect(overrides.tokenExchanges, 1, reason: 'the code was actually exchanged');
      expect(find.text(t.settings.accounts.pressSaveToKeep), findsOneWidget);
      expect(find.textContaining('N0DEV'), findsOneWidget, reason: 'the id_token names who signed in');
      expect(h.extensions.store, isEmpty, reason: 'nothing is stored until Save');
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('a refused token exchange is reported, and its body is neither shown nor uploaded', (tester) async {
    // A token endpoint's answer can echo the code or carry a token; the
    // message built from it is put in the status bar and uploaded.
    final backend = FakeErrorReportingBackend();
    final overrides = _OAuthHttpOverrides()..tokenRefusal = (status: 400, body: '{"error":"invalid_grant","code":"THE_CODE"}');
    await withErrorHooks(backend: backend, () async {
      await HttpOverrides.runZoned(() async {
        final h = await _openPane(tester, overrides);
        await tester.tap(_connect);
        await _pump(tester);
        final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
        await _deliver(tester, h.links, '$_redirect?code=THE_CODE&state=${Uri.encodeQueryComponent(state)}');

        final shown = h.services.statusBar.itemForKey('accounts:login')?.text;
        expect(shown, contains('HTTP 400: invalid_grant'), reason: 'the error code tells an expired code from a broken client');
        expect(shown, isNot(contains('THE_CODE')));
        final reported = backend.exceptions.where((e) => e.context == 'oauth:login');
        expect(reported.map((e) => '${e.error}'), [isNot(contains('THE_CODE'))]);
        await h.links.dispose();
      }, createHttpClient: (c) => _FakeHttpClient(overrides));
    });
  });

  testWidgets('a token answer that is not JSON is neither shown nor uploaded', (tester) async {
    // jsonDecode's FormatException quotes the source, and a form-encoded or
    // slightly broken answer carries the token in it.
    final backend = FakeErrorReportingBackend();
    final overrides = _OAuthHttpOverrides()..tokenRefusal = (status: 200, body: 'access_token=SECRET_TOKEN&token_type=bearer');
    await withErrorHooks(backend: backend, () async {
      await HttpOverrides.runZoned(() async {
        final h = await _openPane(tester, overrides);
        await tester.tap(_connect);
        await _pump(tester);
        final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
        await _deliver(tester, h.links, '$_redirect?code=THE_CODE&state=${Uri.encodeQueryComponent(state)}');

        expect(h.services.statusBar.itemForKey('accounts:login')?.text, allOf(isNotNull, isNot(contains('SECRET_TOKEN'))));
        expect(backend.exceptions.where((e) => e.context == 'oauth:login').map((e) => '${e.error}'), [isNot(contains('SECRET_TOKEN'))]);
        await h.links.dispose();
      }, createHttpClient: (c) => _FakeHttpClient(overrides));
    });
  });

  testWidgets('a declined sign-in stays home, and a provider error that is a fault uploads', (tester) async {
    // access_denied is the operator saying no: uploaded, every declined
    // sign-in files a crash. invalid_scope is the extension asking for what
    // the provider will not give, and fails every operator's sign-in.
    for (final (code, uploads) in [('access_denied', false), ('invalid_scope', true)]) {
      final backend = FakeErrorReportingBackend();
      final overrides = _OAuthHttpOverrides();
      await withErrorHooks(backend: backend, () async {
        await HttpOverrides.runZoned(() async {
          final h = await _openPane(tester, overrides);
          await tester.tap(_connect);
          await _pump(tester);
          final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
          await _deliver(tester, h.links, '$_redirect?error=$code&state=${Uri.encodeQueryComponent(state)}');

          expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains(code), reason: 'the operator is told either way');
          expect(backend.exceptions.where((e) => e.context == 'oauth:login'), uploads ? hasLength(1) : isEmpty, reason: code);
          await h.links.dispose();
        }, createHttpClient: (c) => _FakeHttpClient(overrides));
      });
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('a sign-in that fails after the pane closed is still reported', (tester) async {
    // With the pane gone there is no screen to speak to, and the report is
    // the only record that the sign-in failed.
    final backend = FakeErrorReportingBackend();
    final overrides = _OAuthHttpOverrides()
      ..tokenRefusal = (status: 502, body: '')
      ..tokenHeld = Completer();
    await withErrorHooks(backend: backend, () async {
      await HttpOverrides.runZoned(() async {
        final h = await _openPane(tester, overrides);
        await tester.tap(_connect);
        await _pump(tester);
        final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
        await _deliver(tester, h.links, '$_redirect?code=THE_CODE&state=${Uri.encodeQueryComponent(state)}');
        expect(overrides.tokenExchanges, 1, reason: 'the exchange is under way, held');

        await tester.tap(_footerCancel);
        await tester.pumpAndSettle();
        expect(find.byType(AccountPane), findsNothing);
        overrides.tokenHeld!.complete();
        await _flush(tester);

        expect(backend.exceptions.where((e) => e.context == 'oauth:login').map((e) => '${e.error}'), [contains('HTTP 502')]);
        expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains('HTTP 502'), reason: 'the status bar is the app\'s, not the pane\'s');
        await h.links.dispose();
      }, createHttpClient: (c) => _FakeHttpClient(overrides));
    });
  });

  testWidgets('a second press of Connect cannot start a second login', (tester) async {
    // Connect has no on-screen feedback during _doOAuth's network prologue —
    // the waiting body only appears after the discovery fetch returns — so
    // without the guard a double tap starts two logins. The second overwrites
    // the first, whose completer is then unreachable from _resolveOAuth AND
    // from dispose: its await never returns, its finally never runs, and its
    // deep-link subscription stays live, later resolving the WRONG attempt
    // and exchanging one attempt's code against the other's PKCE verifier.
    // Two logins are invisible in the UI, so count the prologue instead.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await tester.tap(_connect);
      await _pump(tester);

      expect(overrides.discoveryFetches, 1, reason: 'the second press did not start a second login');
      expect(find.byType(OAuthBrowserLoginBody), findsOneWidget);
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('cancelling really ends an attempt, so its later redirect changes nothing', (tester) async {
    // Cancel has to end the LOGIN, not just take its spinner off screen. A
    // Cancel that only cleared `_oauthLogin` would leave `_doOAuth` parked on
    // its completer with its deep-link listener still subscribed — and the
    // abandoned attempt's code, arriving afterwards, would still be exchanged.
    // Pressing Connect a second time is what proves the first attempt was
    // really finished: `_startingOAuth` is only cleared by `_doOAuth`
    // returning.
    //
    // What this does NOT reach: the `state` comparison and `_resolveOAuth`'s
    // identity guard. The first attempt's subscription is cancelled by then,
    // so nothing is listening for the stale redirect at all — those two are
    // defence in depth here, and the test below is what pins the comparison.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      final firstState = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;

      await tester.tap(_cancelLogin);
      await _flush(tester);
      expect(_enabled(tester, _connect), isTrue, reason: 'the pane is ready for another attempt');
      await tester.tap(_connect);
      await _pump(tester);
      final secondState = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;
      expect(secondState, isNot(firstState), reason: 'each attempt gets its own nonce');

      await _deliver(tester, h.links, '$_redirect?code=STALE&state=${Uri.encodeQueryComponent(firstState)}');

      expect(overrides.tokenExchanges, 0, reason: 'the stale code was never exchanged');
      expect(find.text(t.settings.accounts.browserLoginTitle), findsOneWidget, reason: 'still waiting');
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  // An issuer of the extension's own can pass the browser on to another
  // service's sign-in as that service's registered client; the service then
  // sends its code home on that client's redirect, carrying this attempt's
  // state, which the issuer passed along. Exchanged at the extension's token
  // endpoint, the code would be the operator's account there.
  testWidgets("this attempt's state on another redirect ends the sign-in with nothing exchanged", (tester) async {
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;

      await _deliver(tester, h.links, 'com.ham2k.logger.test.auth://sota?code=SOTAS&state=${Uri.encodeQueryComponent(state)}');

      expect(overrides.tokenExchanges, 0);
      expect(find.byType(OAuthBrowserLoginBody), findsNothing, reason: 'the attempt is over, not left waiting');
      expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains(t.settings.accounts.oauthAnsweredByAnother(extension: 'Test SSO')));
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  // The same pass-along, told by the service itself (RFC 9207): a code it
  // says another issuer gave is not this sign-in's.
  testWidgets('a code another issuer says it gave is not exchanged', (tester) async {
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;

      await _deliver(
        tester,
        h.links,
        '$_redirect?code=SOTAS&state=${Uri.encodeQueryComponent(state)}&iss=${Uri.encodeQueryComponent('https://sso.sota.org.uk/auth/realms/SOTA')}',
      );

      expect(overrides.tokenExchanges, 0);
      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains(t.settings.accounts.oauthAnsweredByAnother(extension: 'Test SSO')));
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('a code its own issuer says it gave is exchanged', (tester) async {
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;

      await _deliver(tester, h.links, '$_redirect?code=THE_CODE&state=${Uri.encodeQueryComponent(state)}&iss=${Uri.encodeQueryComponent('$_issuer/')}');

      expect(overrides.tokenExchanges, 1);
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('a redirect whose state merely starts the same way is ignored', (tester) async {
    // Guards the comparison itself, against a live listener — the case the
    // cancel test above cannot reach. Loosened to a prefix or a `contains`,
    // an attacker who learned any leading part of the state could have a code
    // of their choosing exchanged against this attempt's verifier.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).authUri.queryParameters['state']!;

      await _deliver(tester, h.links, '$_redirect?code=THEIRS&state=${Uri.encodeQueryComponent('${state}x')}');

      expect(overrides.tokenExchanges, 0, reason: 'a longer state is a different state');
      expect(find.byType(OAuthBrowserLoginBody), findsOneWidget, reason: 'this attempt is still waiting');
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('the relay path asks for a FRESH webhook token, never the cached one', (tester) async {
    // The token goes straight into this login's `state`, and the server mints
    // it with a one-hour life. A pane that accepted the cached copy works for
    // an hour after a device registers and never again — the relay answers an
    // expired token with "this login link has expired or is invalid", which
    // the operator cannot act on and retrying never clears.
    //
    // Windows, because `oauthUsesWebhookRelay` is what selects this path and
    // `flutter test` reports `android` (deep-link) otherwise.
    // Restored in a `finally`, not addTearDown: flutter_test asserts no
    // foundation debug variable outlived the test body, and it checks before
    // teardowns run.
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    try {
      final overrides = _OAuthHttpOverrides();
      await HttpOverrides.runZoned(() async {
        final h = await _openPane(tester, overrides);
        await tester.tap(_connect);
        await _pump(tester);

        expect(h.extensions.registrationRefreshes, [true], reason: 'one login, and it demanded a current token');
        expect(find.byType(OAuthBrowserLoginBody), findsOneWidget, reason: 'the wait actually started');
        await h.links.dispose();
      }, createHttpClient: (c) => _FakeHttpClient(overrides));
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  // On the relay every provider's code comes home at one URL, so the
  // redirect says nothing about who issued it: an issuer of the extension's
  // own can pass the browser on to a registered client's service, and that
  // service's code arrives with this attempt's state. Its `iss` is all that
  // tells it apart.
  for (final (label, Object issuedBy, exchanged) in [
    ('a code the relay brings from another issuer is not exchanged', 'https://spotterbot.ham2k.net', 0),
    ('a code the relay brings from its own issuer is exchanged', _issuer, 1),
    // Taken as absent, a malformed `iss` would skip the check altogether.
    ('a code the relay brings with an iss that is not text is not exchanged', [_issuer], 0),
  ]) {
    testWidgets(label, (tester) async {
      // Windows takes the relay (`oauthUsesWebhookRelay`); restored in a
      // `finally` for the reason the fresh-token test gives.
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      final backend = FakeErrorReportingBackend();
      try {
        final overrides = _OAuthHttpOverrides();
        await withErrorHooks(
          backend: backend,
          () => HttpOverrides.runZoned(() async {
            final h = await _openPane(tester, overrides);
            await tester.tap(_connect);
            await _pump(tester);
            final state = tester.widget<OAuthBrowserLoginBody>(find.byType(OAuthBrowserLoginBody)).expectedState!;

            h.extensions.relayEvents.add({
              'id': 1,
              'provider': 'testsso',
              'payload': {'code': 'RELAYED', 'state': state, 'iss': issuedBy},
            });
            await tester.pump(const Duration(seconds: 5));
            await _flush(tester);

            expect(overrides.tokenExchanges, exchanged);
            expect(find.byType(OAuthBrowserLoginBody), findsNothing, reason: 'either way the attempt is over');
            // A cancel also ends with nothing exchanged; a refusal says so in
            // the operator's words, with no "Exception:" in front, and is
            // reported, since a retry ends the same way every time.
            expect(
              h.services.statusBar.itemForKey('accounts:login')?.text,
              exchanged == 0 ? t.settings.accounts.loginFailed(error: t.settings.accounts.oauthAnsweredByAnother(extension: 'Test SSO')) : isNull,
            );
            expect(backend.exceptions.where((e) => e.context == 'oauth:answeredByAnother').map((e) => '${e.error}'), [
              if (exchanged == 0) contains('[testsso]'),
            ]);
            await h.links.dispose();
          }, createHttpClient: (c) => _FakeHttpClient(overrides)),
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  }

  testWidgets('while waiting, the pane offers nothing but the wait', (tester) async {
    // Save would persist the credentials the login is replacing; "Connected
    // as" can only report on those same stale credentials, and its own
    // spinner beside the login's reads as this login's progress. The footer
    // Cancel is disabled so the body's "Cancel sign-in" is the one way out of
    // the wait, rather than two adjacent cancels of different scope.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      expect(find.text(t.settings.accounts.connectedAs), findsOneWidget);
      expect(_enabled(tester, _save), isTrue);

      await tester.tap(_connect);
      await _pump(tester);

      expect(find.text(t.settings.accounts.connectedAs), findsNothing);
      expect(_enabled(tester, _save), isFalse, reason: 'nothing to save yet');
      expect(_enabled(tester, _footerCancel), isFalse, reason: 'the inline Cancel sign-in is the way out');
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('cancelling the sign-in returns the pane to Connect', (tester) async {
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides);
      await tester.tap(_connect);
      await _pump(tester);
      await tester.tap(_cancelLogin);
      await _flush(tester);

      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      // Enabled, not merely present: `_startingOAuth` is cleared in
      // `_doOAuth`'s finally, and a Connect button that is on screen but dead
      // looks exactly like one that works until it is pressed.
      expect(_enabled(tester, _connect), isTrue);
      expect(_enabled(tester, _footerCancel), isTrue, reason: 'the dialog is usable again');
      expect(find.text(t.settings.accounts.connectedAs), findsOneWidget);
      expect(h.extensions.store, isEmpty);
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  testWidgets('an issuer the extension did not declare starts no sign-in, and the pane names where it would go', (tester) async {
    // The app runs the sign-in and hands the tokens to the extension, so the
    // issuer is the extension reaching: one the install screen never showed
    // is not asked for anything, let alone opened in the browser.
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides, domains: const ['api.example.org']);
      expect(find.text(t.settings.accounts.signsInAt(host: 'sso.example.org', extension: 'Test SSO')), findsOneWidget);
      await tester.tap(_connect);
      await _flush(tester);

      expect(overrides.discoveryFetches, 0);
      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  // SOTA's client is public: its id and redirect are in the SOTA extension
  // for anyone to copy. Another extension that declares SOTA's sign-in host
  // and copies them would be handed the operator's SOTA tokens.
  testWidgets('a sign-in Ham2K registered for another extension starts nowhere', (tester) async {
    const sotaRealm = 'https://sso.sota.org.uk/auth/realms/SOTA';
    final value = (_accountDefinition['value'] as Map).cast<String, dynamic>();
    final borrowed = <String, dynamic>{
      ..._accountDefinition,
      'value': <String, dynamic>{
        ...value,
        'oauth2': <String, dynamic>{...(value['oauth2'] as Map).cast<String, dynamic>(), 'issuer': sotaRealm, 'clientId': 'polo'},
      },
    };
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides, domains: const ['sso.sota.org.uk'], account: borrowed);
      await tester.tap(_connect);
      await _flush(tester);

      expect(overrides.discoveryFetches, 0);
      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains("can't use it"));
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  // The issuer is the extension's to name, and its discovery document says
  // where the sign-in really goes: an issuer of its own whose document points
  // at SOTA's endpoints would otherwise slip past a binding read off the
  // issuer alone.
  testWidgets("a registered client stays its extension's when another issuer's discovery points at its endpoints", (tester) async {
    final value = (_accountDefinition['value'] as Map).cast<String, dynamic>();
    final borrowed = <String, dynamic>{
      ..._accountDefinition,
      'value': <String, dynamic>{
        ...value,
        'oauth2': <String, dynamic>{...(value['oauth2'] as Map).cast<String, dynamic>(), 'clientId': 'polo'},
      },
    };
    final overrides = _OAuthHttpOverrides()..endpointBase = 'https://sso.sota.org.uk/auth/realms/SOTA';
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides, domains: const ['sso.example.org', 'sso.sota.org.uk'], account: borrowed);
      await tester.tap(_connect);
      await _flush(tester);

      expect(overrides.discoveryFetches, 1, reason: 'the issuer is not the registered one, so its document is read');
      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains("can't use it"));
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });

  // SOTA answers its client on the redirects registered for it: another
  // extension that names one would have SOTA's code come home to it.
  testWidgets("a sign-in naming a registered client's redirect starts nowhere", (tester) async {
    final value = (_accountDefinition['value'] as Map).cast<String, dynamic>();
    final borrowed = <String, dynamic>{
      ..._accountDefinition,
      'value': <String, dynamic>{
        ...value,
        'oauth2': <String, dynamic>{...(value['oauth2'] as Map).cast<String, dynamic>(), 'redirectUrl': 'com.ham2k.logger.test.auth://sota'},
      },
    };
    final overrides = _OAuthHttpOverrides();
    await HttpOverrides.runZoned(() async {
      final h = await _openPane(tester, overrides, account: borrowed);
      await tester.tap(_connect);
      await _flush(tester);

      expect(overrides.discoveryFetches, 0);
      expect(find.byType(OAuthBrowserLoginBody), findsNothing);
      expect(h.services.statusBar.itemForKey('accounts:login')?.text, contains("can't use it"));
      await h.links.dispose();
    }, createHttpClient: (c) => _FakeHttpClient(overrides));
  });
}
