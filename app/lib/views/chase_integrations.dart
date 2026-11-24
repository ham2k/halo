// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The integrations switched on for Chasing (docs/extensions/integrations.md).
// Chasing has no operation row to hold them, so they live in its own
// options, on this device as an operation's do, and its stand-in operation
// carries them as its local data.

import 'dart:async';

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../services/halo_services.dart';
import '../services/integration_service.dart';
import '../services/settings_service.dart';
import '../services/watcher_service.dart' show WatcherDefinition;
import 'header_action_button.dart';
import 'operation/operation_integrations_panel.dart' show showChasingIntegrationsPanel;

/// The ids of the integrations switched on for Chasing.
List<String> chaseIntegrationsOn(SettingsService settings) => [
  ...?asQsonList(settings.layoutData(LayoutKeys.chaseOptions)?[IntegrationService.localDataKey])?.whereType<String>(),
];

/// Switches [integration] on or off for Chasing, leaving its other options
/// as they are.
Future<void> setChaseIntegrationOn(SettingsService settings, WatcherDefinition integration, bool on) {
  final ids = chaseIntegrationsOn(settings);
  if (ids.contains(integration.id) == on) return Future.value();
  on ? ids.add(integration.id) : ids.remove(integration.id);
  return settings.setLayoutData(LayoutKeys.chaseOptions, {...?settings.layoutData(LayoutKeys.chaseOptions), IntegrationService.localDataKey: ids});
}

/// The Chasing header's Integrations button, opening the dialog on
/// [standIn], the view's stand-in operation as it stands.
Widget chaseIntegrationsButton(BuildContext context, {required HaLoServices services, required Operation Function() standIn, required bool labeled}) =>
    headerActionButton(
      context,
      icon: MdiIcons.connection,
      label: context.t.activitiesView.integrations,
      labeled: labeled,
      onPressed: () => unawaited(
        showChasingIntegrationsPanel(
          context,
          services: services,
          standIn: standIn,
          setOn: (integration, on) => setChaseIntegrationOn(services.settings, integration, on),
        ),
      ),
    );
