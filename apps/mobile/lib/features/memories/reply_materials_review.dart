import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/dear_trip_theme.dart';
import '../../l10n/app_localizations.dart';
import 'memory_providers.dart';
import 'memory_repository.dart';
import 'memory_models.dart';

// Confirmed input preview, never a simulated reply or generation progress view.
class ReplyMaterialsReview extends ConsumerWidget {
  const ReplyMaterialsReview({required this.tripId, super.key});
  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final draft = ref.watch(memoryDraftProvider(tripId));
    final movement = ref.watch(availableMovementProvider(tripId));
    final type = Theme.of(context).textTheme;
    if (draft.isLoading || movement.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (draft.hasError || movement.hasError) {
      return Column(
        children: [
          Text(l.memoriesError),
          TextButton(
            onPressed: () {
              ref.invalidate(memoryDraftProvider(tripId));
              ref.invalidate(availableMovementProvider(tripId));
            },
            child: Text(l.notificationRetry),
          ),
        ],
      );
    }
    final row = draft.valueOrNull;
    // A direct/deep link cannot bypass record confirmation; edits invalidate it.
    if (row == null || row.preparedAtUtc == null || row.pendingToken != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          context.go('/trip/${Uri.encodeComponent(tripId)}/open');
        }
      });
      return const Center(child: CircularProgressIndicator());
    }
    List<SavedMemory> memories;
    try {
      memories = MemoryRepository.decode(row);
    } catch (_) {
      return Column(
        children: [
          Text(l.memoriesError),
          TextButton(
            onPressed:
                () => context.go('/trip/${Uri.encodeComponent(tripId)}/open'),
            child: Text(l.replyChangeRecords),
          ),
        ],
      );
    }
    final count = row.includeMovement ? movement.valueOrNull ?? 0 : 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: CircleAvatar(
            radius: 28,
            backgroundColor: DearTripColors.mint,
            child: Icon(
              Icons.check_rounded,
              color: DearTripColors.ink,
              size: 30,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(l.replyPreparationTitle, style: type.headlineSmall),
        ),
        const SizedBox(height: 12),
        Text(l.replyPreparationBody, style: type.bodyMedium),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l.memoriesSelected(memories.length),
                  style: type.titleMedium,
                ),
                const SizedBox(height: 12),
                Text(
                  row.includeMovement
                      ? l.movementSampleCount(count)
                      : l.replyMovementExcluded,
                  style: type.bodyMedium,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(l.memoriesAiPending, style: type.bodyMedium),
        const SizedBox(height: 24),
        OutlinedButton(
          onPressed:
              () => context.go('/trip/${Uri.encodeComponent(tripId)}/open'),
          child: Text(l.replyChangeRecords),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => context.go('/home'),
          child: Text(l.myJourneys),
        ),
      ],
    );
  }
}
