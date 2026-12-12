// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a Wrapped slide is drawn from. A shared image is painted in one pass,
// off screen, where nothing can wait for an asset to load, so everything a
// slide draws that is not text is read here first.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/error_reporting_service.dart';
import '../ham2k_logo.dart';
import '../operation/world_map/world_geometry.dart';

class WrappedAssets {
  /// The Ham2K mark that signs every slide.
  final ({ui.Picture picture, Size size})? logo;

  /// Natural Earth's land, for the map slide.
  final List<Float32List> land;

  /// The current supporter campaign's badge, for the last slide.
  final ui.Image? badge;

  const WrappedAssets({this.logo, this.land = const [], this.badge});

  static const empty = WrappedAssets();

  /// Each piece that cannot be read is left out, and its slide draws without it.
  static Future<WrappedAssets> load({ImageProvider? badge}) async {
    final results = await Future.wait<Object?>([_loadLogo(), _loadLand(), if (badge != null) _decode(badge)]);
    return WrappedAssets(
      logo: results[0] as ({ui.Picture picture, Size size})?,
      land: results[1] as List<Float32List>? ?? const [],
      badge: badge == null ? null : results[2] as ui.Image?,
    );
  }

  static Future<({ui.Picture picture, Size size})?> _loadLogo() async {
    try {
      final info = await vg.loadPicture(SvgAssetLoader(ham2kSquareLogoAsset), null);
      return (picture: info.picture, size: info.size);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'wrapped:logo');
      return null;
    }
  }

  static Future<List<Float32List>?> _loadLand() async {
    try {
      final text = await rootBundle.loadString('assets/geo/world-110m.json');
      return WorldOutlines.fromJson(jsonDecode(text) as Map<String, dynamic>).land;
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'wrapped:land');
      return null;
    }
  }

  static Future<ui.Image?> _decode(ImageProvider provider) {
    final done = Completer<ui.Image?>();
    final stream = provider.resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        stream.removeListener(listener);
        done.complete(info.image);
      },
      onError: (e, st) {
        stream.removeListener(listener);
        ErrorReportingService.report(e, st, context: 'wrapped:badge');
        done.complete(null);
      },
    );
    stream.addListener(listener);
    return done.future;
  }
}

/// Which of three things the last slide says: thanks to a supporter of the
/// current campaign, thanks to a subscriber (who could still add the badge),
/// or an ask to everyone else.
enum WrappedSupportStatus { supporter, subscriber, none }

typedef WrappedSupport = ({
  WrappedSupportStatus status,
  int year,

  /// The campaign's year is over, and its badge about to go off sale.
  bool lastChance,
  Future<void> Function() contribute,
});

/// Everything a slide is drawn from besides its own layout.
class WrappedSlideContext {
  /// Null while the log is still being counted.
  final WrappedStats? stats;
  final int year;
  final String? call;
  final Translations t;

  /// For dates, as the app's language writes them.
  final String locale;
  final WrappedAssets assets;

  /// Null where support is not asked for, and until it is known which of
  /// [WrappedSupportStatus] to say.
  final WrappedSupport? support;
  final bool miles;

  /// How far the count has gone, 0 to 1, while [stats] is null.
  final double progress;

  /// The log could not be read.
  final bool failed;

  const WrappedSlideContext({
    required this.stats,
    required this.year,
    required this.call,
    required this.t,
    required this.locale,
    required this.assets,
    this.support,
    this.miles = false,
    this.progress = 0,
    this.failed = false,
  });

  WrappedStats get counted => stats!;
}
