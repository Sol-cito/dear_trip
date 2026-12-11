import '../movement/movement_controls.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../notifications/notification_controls.dart';
import '../trips/data/trip_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final type = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.appName),
        leading: IconButton(
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
          tooltip: l.back,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              children: [
                Semantics(
                  header: true,
                  child: Text(l.settings, style: type.headlineLarge),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: DearTripColors.wash,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 23,
                        backgroundColor: DearTripColors.mint,
                        child: Icon(
                          Icons.phonelink_lock_outlined,
                          color: DearTripColors.ink,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(l.localFirstNotice, style: type.bodyLarge),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                const NotificationControls(),
                const MovementControls(),
                if (kDebugMode)
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l.fiveMinuteOpeningTest),
                    subtitle: Text(l.fiveMinuteOpeningTestHint),
                    value: ref.watch(fiveMinuteOpeningTestProvider),
                    onChanged:
                        (value) =>
                            ref
                                .read(fiveMinuteOpeningTestProvider.notifier)
                                .state = value,
                  ),
                Material(
                  color: DearTripColors.paper,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: DearTripColors.line),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 6,
                    ),
                    leading: const Icon(
                      Icons.description_outlined,
                      color: DearTripColors.cobalt,
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: DearTripColors.muted,
                    ),
                    title: Text(
                      MaterialLocalizations.of(context).licensesPageTitle,
                      style: type.titleMedium,
                    ),
                    onTap:
                        () => showLicensePage(
                          context: context,
                          applicationName: l.appName,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
