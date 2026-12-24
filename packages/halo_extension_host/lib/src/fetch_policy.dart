// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The host's rules for an extension's `host.fetch`: where it goes, how long
// each phase may take, and whose User-Agent goes out.

import 'package:halo_core/halo_core.dart' show ham2kProxyHost, ham2kSsoFetchUri, sotaSsoHost;

import 'local_network.dart';

/// Hosts a WEB build reaches through services.ham2k.net at
/// `https://services.ham2k.net/<host>/…`, because none of them answers a
/// browser's cross-origin request. Kept in step with that Worker's
/// `config.yaml` BY HAND — and some are routed there for one file only, so
/// any other path on them answers 404 from the proxy, not from the source.
///
/// Narrower than the data-file list in the app's DataFileManager: the other
/// hosts there serve a reference file and nothing else.
const servicesProxiedHosts = {
  'api.pota.app',
  'logbook.qrz.com',
  'xmldata.qrz.com',
  'country-files.com',
  'pota.app',
  'www.sotadata.org.uk',
  'sotadata.org.uk',
  'www.hamqsl.com',
  'llota.app',
  // Spot feeds and self-spotting on hosts that send no CORS headers. The
  // remaining spot sources (spots.wwff.co, api-db2.sota.org.uk,
  // api.open-meteo.com, api.wwbota.org, LoFi) answer cross-origin GETs
  // directly.
  'www.cqgma.org',
  'ontheair.nz',
  'www.rozhledny.eu',
  'www.parksnpeaks.org',
  'mobiletracker.stateqso.com',
  // URE's DME map data, the one path the proxy routes on that host.
  'diplomas.ure.es',
};

/// Single paths a WEB build reaches through services.ham2k.net, by host, on
/// hosts whose other paths stay direct. Each route on the Worker hands an
/// upstream redirect back (`redirect: manual` in its `config.yaml`) instead
/// of following it, so a request refusing redirects still sees one and the
/// browser refuses it. Same by-hand pact as [servicesProxiedHosts].
///
/// By path, not host: LoTW's other endpoints take the operator's password
/// in the query, which has no business detouring through Ham2K, and the
/// proxy routes none of them.
const servicesProxiedPaths = {
  'lotw.arrl.org': {'/lotw/upload'},
};

bool _proxiedPath(Uri uri) => servicesProxiedPaths[uri.host]?.contains(uri.path) ?? false;

/// Hosts that serve plain http only, which EVERY build reaches through
/// services.ham2k.net — the host fetches https only, and the proxy is their
/// https front door. Same by-hand pact with the Worker's `config.yaml`.
///
/// Deliberately not every proxied host: a native build fetches those
/// directly, so an `http://` typo for one of them is refused rather than
/// quietly detoured through Ham2K infrastructure along with whatever
/// credentials the request carries.
const servicesHttpOnlyHosts = {'qsopartyhub.com'};

/// Whether a request refusing redirects (`redirect: "error"`) can go to [uri]
/// on this build: not when the build reaches it through Ham2K's proxy and the
/// proxy follows that host's redirects itself, before any reach the app.
bool fetchCanRefuseRedirects(Uri uri, {required bool onWeb}) => extensionFetchUri(uri, onWeb: onWeb).host == uri.host || _proxiedPath(uri);

/// Whether [uri] goes through a proxy route that hands redirects back, on
/// this build: the browser then meets any redirect there itself, and fails
/// it, as it fails a lost connection, when it refuses the redirect or
/// follows it to a host answering no cross-origin request.
bool fetchProxyHandsBackRedirects(Uri uri, {required bool onWeb}) => onWeb && _proxiedPath(uri);

/// [uri] as this build must fetch it: through the proxy for an http-only
/// host, and on web for a proxied one; unchanged everywhere else, for the
/// https check to refuse if it is plain http.
///
/// SOTA's SSO host routes by PATH, not by host, and only on web — see
/// halo_core's [ham2kSsoFetchUri] for why the rest of that host stays direct.
Uri extensionFetchUri(Uri uri, {required bool onWeb}) {
  if (onWeb && uri.host == sotaSsoHost) return ham2kSsoFetchUri(uri, onWeb: true);
  if (servicesHttpOnlyHosts.contains(uri.host) || (onWeb && (servicesProxiedHosts.contains(uri.host) || _proxiedPath(uri)))) {
    return Uri.parse('https://$ham2kProxyHost/${uri.host}${uri.path}${uri.hasQuery ? '?${uri.query}' : ''}');
  }
  return uri;
}

/// The host's own allowances for a fetch, and the ceiling an extension's
/// `FetchOptions.timeout` is clamped to.
const fetchHeaderTimeout = Duration(seconds: 15);
const fetchBodyTimeout = Duration(seconds: 30);

/// The header ceiling for a request sending [bodyBytes]: the answer's
/// headers come only once the whole body is sent, so [fetchHeaderTimeout]
/// grows by a second for every 16 KiB, an upload at 128 kbit/s (extension
/// API 35). Without it a file of half a megabyte over a slow uplink times
/// out while it is still going up, on every retry alike.
Duration fetchHeaderTimeoutFor(int bodyBytes) => fetchHeaderTimeout + Duration(milliseconds: bodyBytes * 1000 ~/ 16384);

/// The most a fetch may answer with, counted as it arrives: a body is held
/// whole in the host's memory and handed to the extension as one string, so
/// a server, or a redirect's target, answering without end would take the
/// runtime with it. Sixteen megabytes clears every API an extension reads.
/// A request's body is held to the same, string or bytes: it too is held
/// whole, and crosses the bridge as one JSON string first.
const kMaxFetchBodyBytes = 16 * 1024 * 1024;

/// How many redirects a fetch follows before refusing; each hop is held to
/// the allowlist and to https as the first was.
const kMaxFetchRedirects = 5;

/// How many `host.fetch` calls one extension may have in flight at once. A
/// feed or a lookup needs one or two; a loop that fires without awaiting
/// would otherwise open connections until the server or the OS gives out,
/// with every other extension's requests queued behind them. The ninth is
/// refused rather than queued: a runaway loop fails where it runs.
const kMaxFetchesInFlight = 8;

/// Whether [host] matches a declared allowlist: exact hosts, `*.example.com`
/// for subdomains, a lone `*` for any.
bool allowlistAllows(List<String>? allowlist, String host) {
  for (final entry in allowlist ?? const <String>[]) {
    if (entry == '*') return true;
    if (entry.startsWith('*.')) {
      if (host.endsWith(entry.substring(1))) return true;
    } else if (host == entry) {
      return true;
    }
  }
  return false;
}

/// Why a request to [url] may not be made for an extension.
enum ExtensionUrlRefusal {
  /// Its host is not in the extension's declared `domains`.
  undeclared,

  /// Its host is on the local network, which only an exact `domains` entry,
  /// the `local` entry or developer mode reaches.
  localNetwork,

  /// It is not https, nor a plain-http host the Ham2K proxy fronts.
  notHttps,
}

/// Why [url] may not be requested for an extension that declared [domains],
/// or null when it may: the one rule for every request an extension causes,
/// whoever sends it — `host.fetch`, a data file, a lookup's photo, an OAuth
/// sign-in (docs/design/network.md).
///
/// Its host is in [domains], or [anyHost] admits every host the extension
/// was granted all of; a host on the local network only when [domains] names
/// it exactly or grants the local network whole ([allowlistReachesLocal]),
/// or in [developerMode], whatever [anyHost] says; and https, or a host
/// [extensionFetchUri] sends through the proxy over https. Judged by
/// spelling: where the platform resolves names, [fetchHopGuarded] says
/// whether the connection must be judged again by what the name resolves to.
ExtensionUrlRefusal? extensionUrlRefusal(Uri url, {required List<String>? domains, required bool developerMode, bool anyHost = false}) {
  final host = url.host;
  final local = isLocalNetworkHost(host);
  // The `local` entry declares every local host, and no public one.
  final declared = allowlistAllows(domains, host) || (local && allowlistGrantsLocalNetwork(domains));
  if (!anyHost && !declared) return ExtensionUrlRefusal.undeclared;
  if (local && !developerMode && !allowlistReachesLocal(domains, host)) return ExtensionUrlRefusal.localNetwork;
  if (extensionFetchUri(url, onWeb: false).scheme != 'https') return ExtensionUrlRefusal.notHttps;
  return null;
}

/// Whether [allowlist] names [host] itself: an entry equal to it, not a
/// wildcard that happens to match. The one form of consent that reaches the
/// local network — `*` grants the internet and `*.local` grants nothing local
/// — because a wildcard is written without knowing what it will match, and
/// the install screen shows the operator the entry, not its reach. Equal as
/// the allowlist match is: a `Uri.host` is lowercase, and so is an entry.
bool allowlistNamesHost(List<String>? allowlist, String host) => allowlist?.contains(host) ?? false;

/// Whether [allowlist] grants the local network as a whole
/// ([localNetworkEntry]): the other form of consent that reaches it, for gear
/// whose address only the operator knows. The install screen shows the entry
/// as what it is, devices on the local network.
bool allowlistGrantsLocalNetwork(List<String>? allowlist) => allowlist?.contains(localNetworkEntry) ?? false;

/// Whether a request to [host] under [allowlist] may end on the local
/// network: the host is named itself, or the local network is granted whole.
bool allowlistReachesLocal(List<String>? allowlist, String host) => allowlistNamesHost(allowlist, host) || allowlistGrantsLocalNetwork(allowlist);

/// Whether a hop goes out on the guarded transport, which resolves the name
/// itself and refuses a local answer (fetch_client_io.dart). Every hop a
/// wildcard admitted does, unless the extension [reachesLocal]
/// ([allowlistReachesLocal]). A host the extension named itself takes the
/// plain transport wherever the name resolves: the name is the consent the
/// install screen showed, and a self-hosted server behind split DNS is the
/// case exact naming exists for. So does every hop of an extension granted
/// the local network: the guard has nothing left to refuse it, and a public
/// name answering with a local address is one it could have asked for
/// outright. Developer mode opens everything.
bool fetchHopGuarded({required bool developerMode, required bool reachesLocal}) => !developerMode && !reachesLocal;

/// How long this phase of a fetch may still take: what remains of the
/// caller's [requested] millisecond budget after [elapsed], capped at the
/// host's [ceiling] for the phase.
///
/// Downward only. An extension may declare a request not worth waiting the
/// default for; it may not award itself a longer leash than the host allows,
/// which is the whole reason the host sets one.
///
/// One budget for the whole call, not one per phase. Giving each phase the
/// full ask would let a 3s request take 3s waiting for headers and 3s more
/// reading the body — and 12s once the DNS retry doubles it — so a caller
/// that carefully bounded an optional request would still cost its fan-out
/// everything it was trying to save.
///
/// A zero or negative ask is a caller's bug rather than a request to fail
/// instantly, and falls back to [ceiling] rather than making every fetch
/// throw. A budget genuinely spent DOES return zero: the caller said how long
/// this was worth, and the request is already on the wire by then, so the
/// timeout has something real to interrupt.
Duration remainingFetchTimeout({required int? requested, required Duration elapsed, required Duration ceiling}) {
  if (requested == null || requested <= 0) return ceiling;
  final left = Duration(milliseconds: requested) - elapsed;
  if (left >= ceiling) return ceiling;
  return left.isNegative ? Duration.zero : left;
}

/// The `User-Agent` a `host.fetch` should send. HaLo's [canonical] UA wins,
/// so every request identifies the app consistently — *unless* the calling
/// [extensionKey] is in [overrides] (the manifest's `allowUserAgentOverride`)
/// and [callerHeaders] already carries a `User-Agent`, in which case that one
/// is kept. A whitelisted extension that sets none still gets [canonical], so
/// the request is never left unidentified. See docs/design/network.md.
String? resolveFetchUserAgent({
  required String? canonical,
  required String? extensionKey,
  required Set<String> overrides,
  required Map<String, String> callerHeaders,
}) {
  String? callerUA;
  for (final entry in callerHeaders.entries) {
    if (entry.key.toLowerCase() == 'user-agent') {
      callerUA = entry.value;
      break;
    }
  }
  final mayOverride = extensionKey != null && overrides.contains(extensionKey) && callerUA != null;
  if (mayOverride) return callerUA;
  return canonical ?? callerUA;
}
