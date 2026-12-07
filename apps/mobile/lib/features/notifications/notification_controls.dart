import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../trips/data/trip_providers.dart';
import 'notification_providers.dart';

Future<void> offerOpeningNotifications(
  BuildContext context,
  WidgetRef ref,
) async {
  final coordinator = ref.read(notificationCoordinatorProvider);
  final offer = await coordinator.shouldOfferAtSeal();
  if (!context.mounted || !offer) {
    return;
  }
  final l = AppLocalizations.of(context)!;
  final accepted = await showDialog<bool>(
    context: context,
    builder:
        (context) => AlertDialog(
          scrollable: true,
          title: Text(l.notificationOfferTitle),
          content: Text(l.notificationOfferBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.notificationLater),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.allowNotifications),
            ),
          ],
        ),
  );
  if (accepted == true) {
    await coordinator.requestAccess(openSettingsIfDenied: true);
    await coordinator.reconcile();
  }
}

class NotificationControls extends ConsumerWidget {
  const NotificationControls({this.tripId, super.key});
  final String? tripId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final coordinator = ref.watch(notificationCoordinatorProvider);
    final preferences = ref.watch(notificationSettingsProvider).valueOrNull;
    final trips = ref.watch(tripsProvider).valueOrNull ?? [];
    final matching = trips.where((trip) => trip.id == tripId);
    final trip = matching.isEmpty ? null : matching.first;
    final enabled = preferences?.enabled ?? true;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(l.openingReminder),
          subtitle: Text(l.openingReminderHint),
          value: tripId == null ? enabled : (trip?.notificationEnabled ?? true),
          onChanged:
              tripId != null && (trip == null || !enabled)
                  ? null
                  : (value) async {
                    if (tripId == null) {
                      await coordinator.setEnabled(value);
                    } else {
                      await coordinator.setTripEnabled(tripId!, value);
                    }
                    if (value &&
                        context.mounted &&
                        coordinator.allowed != true) {
                      await coordinator.requestAccess(
                        openSettingsIfDenied: true,
                      );
                      await coordinator.reconcile();
                    }
                  },
        ),
        if (tripId == null)
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(l.hideDestination),
            value: preferences?.hideDestination ?? false,
            onChanged: coordinator.setHideDestination,
          ),
        if (coordinator.allowed == false && enabled) ...[
          Text(l.notificationAccessOff),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              icon: const Icon(Icons.notifications_outlined),
              label: Text(l.notificationSettings),
              onPressed: () async {
                await coordinator.requestAccess(openSettingsIfDenied: true);
                await coordinator.reconcile();
              },
            ),
          ),
        ],
        if (coordinator.hasError) ...[
          Text(
            l.notificationError,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          TextButton(
            onPressed: coordinator.reconcile,
            child: Text(l.notificationRetry),
          ),
        ],
      ],
    );
  }
}
