// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A web view platform that draws nothing, so a pane that hosts one can be
/// built, and asked what its real one would ask it.
class FakeWebViews extends InAppWebViewPlatform {
  /// What the first web view was built with. The plugin freezes a view's
  /// callbacks as it is created, so these are the ones a page goes on
  /// reaching however often the pane builds again.
  PlatformInAppWebViewWidgetCreationParams? _created;
  PlatformInAppWebViewWidgetCreationParams get created => _created!;

  final InAppWebViewController controller = _Controller();

  /// The WebView2 runtime this machine has, as Windows names it. Null where it
  /// names none.
  String? runtime = '143.0.3650.58';

  @override
  PlatformWebViewEnvironment createPlatformWebViewEnvironmentStatic() => _Runtime(runtime);

  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(PlatformInAppWebViewWidgetCreationParams params) {
    _created ??= params;
    return _WebView(params);
  }

  /// The answer to a page asking to go to [url].
  Future<NavigationActionPolicy?> navigate(String url, {bool isForMainFrame = true, NavigationType? navigationType}) async =>
      await created.shouldOverrideUrlLoading!(
        controller,
        NavigationAction(
          request: URLRequest(url: WebUri(url)),
          isForMainFrame: isForMainFrame,
          navigationType: navigationType,
        ),
      );

  /// The answer to WebView2 offering [url] to the operating system, which it
  /// does on Windows in place of asking [navigate].
  Future<LaunchingExternalUriSchemeResponse?> launch(String url, {required bool byHand}) async =>
      await created.onLaunchingExternalUriScheme!(controller, LaunchingExternalUriSchemeRequest(uri: WebUri(url), isUserInitiated: byHand));
}

class _Runtime extends PlatformWebViewEnvironment {
  final String? version;

  _Runtime(this.version) : super.implementation(const PlatformWebViewEnvironmentCreationParams());

  @override
  Future<String?> getAvailableVersion({String? browserExecutableFolder}) async => version;

  /// As WebView2 documents it: by number, ignoring a channel's name, and null
  /// for a version it cannot parse.
  @override
  Future<int?> compareBrowserVersions({required String version1, required String version2}) async {
    final [a, b] = [
      for (final version in [version1, version2]) [for (final part in version.split(' ').first.split('.')) int.tryParse(part)],
    ];
    if ([...a, ...b].contains(null) || a.length != 4 || b.length != 4) return null;
    for (var i = 0; i < 4; i++) {
      if (a[i] != b[i]) return a[i]!.compareTo(b[i]!);
    }
    return 0;
  }
}

class _Controller extends Fake implements InAppWebViewController {
  @override
  Future<void> reload() async {}
}

class _WebView extends PlatformInAppWebViewWidget {
  _WebView(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();

  @override
  void dispose() {}

  @override
  T controllerFromPlatform<T>(PlatformInAppWebViewController controller) => throw UnimplementedError();
}
