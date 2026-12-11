import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'movement_host.dart';
import 'movement_providers.dart';

class MovementControls extends ConsumerWidget {
  const MovementControls({this.tripId, super.key});
  final String? tripId;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!MovementScope.enabledOf(context)) return const SizedBox.shrink();
    final l = AppLocalizations.of(context)!;
    final coordinator = ref.watch(movementCoordinatorProvider);
    final count = ref.watch(movementCountProvider(tripId)).valueOrNull ?? 0;
    final active =
        tripId == null
            ? coordinator.activeTrips.isNotEmpty
            : coordinator.activeTrips.contains(tripId);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.movementRecords,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Text(l.movementSampleCount(count)),
          Text(
            active && coordinator.access?.ready == true
                ? l.movementRecording
                : l.movementNotRecording,
          ),
          if (coordinator.hasError) Text(l.movementError),
          TextButton(
            onPressed: coordinator.reconcile,
            child: Text(l.movementRefresh),
          ),
          TextButton(
            onPressed: () async {
              final accepted = await showDialog<bool>(
                context: context,
                builder:
                    (context) => AlertDialog(
                      scrollable: true,
                      title: Text(l.movementStopTitle),
                      content: Text(l.movementStopBody),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: Text(l.back),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(l.movementStopAndDelete),
                        ),
                      ],
                    ),
              );
              if (accepted == true) await coordinator.stopAndDelete(tripId);
            },
            child: Text(l.movementStopAndDelete),
          ),
        ],
      ),
    );
  }
}
