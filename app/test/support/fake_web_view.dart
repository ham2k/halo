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
