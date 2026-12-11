import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/storage/dear_trip_database.dart';
import '../../core/theme/dear_trip_theme.dart';
import '../../l10n/app_localizations.dart';
import '../trips/data/trip_providers.dart';
import 'memory_models.dart';

class _StepHeading extends StatelessWidget {
  const _StepHeading(this.title, this.subtitle);
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.headlineLarge),
      ),
      const SizedBox(height: 10),
      Text(
        subtitle,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: DearTripColors.muted),
      ),
      const SizedBox(height: 32),
    ],
  );
}

class MovementRecordStep extends StatelessWidget {
  const MovementRecordStep({
    required this.count,
    required this.include,
    required this.loading,
    required this.enabled,
    required this.onChanged,
    super.key,
  });
  final int count;
  final bool include, loading, enabled;
  final ValueChanged<bool> onChanged;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StepHeading(l.recordsGpsTitle, l.recordsGpsSubtitle),
        Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: DearTripColors.paper,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: DearTripColors.line),
          ),
          child: Column(
            children: [
              const ExcludeSemantics(
                child: CircleAvatar(
                  radius: 42,
                  backgroundColor: DearTripColors.sky,
                  child: Icon(
                    Icons.route_outlined,
                    size: 40,
                    color: DearTripColors.cobalt,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (loading)
                const CircularProgressIndicator()
              else if (count == 0)
                Text(
                  l.replyNoMovement,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                )
              else ...[
                Text(
                  NumberFormat.decimalPattern(l.localeName).format(count),
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  l.recordsGpsSaved,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (!loading && count > 0)
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            title: Text(l.replyUseMovement),
            value: include,
            onChanged: enabled ? onChanged : null,
          ),
      ],
    );
  }
}

class PhotoRecordStep extends StatelessWidget {
  const PhotoRecordStep({
    required this.trip,
    required this.memories,
    required this.access,
    required this.denied,
    required this.reviewed,
    required this.partial,
    required this.busy,
    required this.done,
    required this.total,
    required this.onRescan,
    required this.onRemove,
    required this.onCancel,
    required this.onManage,
    required this.onDetails,
    super.key,
  });
  final TripRecord trip;
  final List<SavedMemory> memories;
  final GalleryAccess access;
  final bool denied, reviewed, partial, busy;
  final int done, total;
  final VoidCallback onRescan, onCancel, onManage, onDetails;
  final ValueChanged<String> onRemove;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final date = DateFormat.yMMMd(l.localeName);
    final start = trip.startDate.toUtc(), end = trip.endDate.toUtc();
    final range =
        DateUtils.isSameDay(start, end)
            ? date.format(start)
            : '${date.format(start)} – ${(start.year == end.year ? DateFormat.MMMd(l.localeName) : date).format(end)}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StepHeading(l.recordsPhotosTitle, range),
        if (busy) ...[
          const LinearProgressIndicator(),
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(
              total > 0 ? l.memoriesProgress(done, total) : l.movementChecking,
            ),
          ),
          TextButton(onPressed: onCancel, child: Text(l.memoriesCancel)),
        ],
        if (memories.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            decoration: BoxDecoration(
              color: DearTripColors.wash,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              children: [
                const ExcludeSemantics(
                  child: Icon(
                    Icons.photo_library_outlined,
                    size: 64,
                    color: DearTripColors.cobalt,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  denied
                      ? l.recordsPhotosDenied
                      : reviewed
                      ? l.recordsPhotosEmpty
                      : l.recordsPhotosSubtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ],
            ),
          )
        else ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  l.memoriesSelected(memories.length),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              IconButton(
                onPressed: busy ? null : onRescan,
                tooltip: l.memoriesRescan,
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 420 ? 3 : 2;
              final width =
                  (constraints.maxWidth - (columns - 1) * 10) / columns;
              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (var i = 0; i < memories.length; i++)
                    SizedBox(
                      width: width,
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: MemoryThumbnail(memory: memories[i]),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: IconButton.filledTonal(
                                tooltip: l.memoriesRemove(i + 1),
                                onPressed:
                                    busy
                                        ? null
                                        : () => onRemove(memories[i].id),
                                icon: const Icon(Icons.close),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
        const SizedBox(height: 12),
        if (access == GalleryAccess.limited)
          TextButton.icon(
            onPressed: busy ? null : onManage,
            icon: const Icon(Icons.photo_outlined),
            label: Text(l.recordsLimitedShort),
          )
        else if (denied || access == GalleryAccess.restricted)
          TextButton(
            onPressed: busy ? null : onManage,
            child: Text(l.memoriesPermissions),
          ),
        if (partial)
          TextButton.icon(
            onPressed: onDetails,
            icon: const Icon(Icons.info_outline_rounded, size: 18),
            label: Text(l.recordsPartialShort),
          ),
        if (reviewed && memories.isEmpty && !busy)
          TextButton(onPressed: onRescan, child: Text(l.memoriesRescan)),
      ],
    );
  }
}

class ConfirmRecordStep extends StatelessWidget {
  const ConfirmRecordStep({
    required this.memories,
    required this.movementCount,
    required this.includeMovement,
    required this.onMovement,
    required this.onPhotos,
    super.key,
  });
  final List<SavedMemory> memories;
  final int movementCount;
  final bool includeMovement;
  final VoidCallback onMovement, onPhotos;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _StepHeading(l.recordsConfirmTitle, l.recordsConfirmSubtitle),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: DearTripColors.paper,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: DearTripColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SummaryRow(
                icon: Icons.route_outlined,
                label:
                    includeMovement
                        ? l.movementSampleCount(movementCount)
                        : l.replyMovementExcluded,
                editLabel: l.recordsEditGps,
                onEdit: onMovement,
              ),
              const Divider(height: 32),
              _SummaryRow(
                icon: Icons.photo_library_outlined,
                label:
                    memories.isEmpty
                        ? l.recordsNoPhotos
                        : l.memoriesSelected(memories.length),
                editLabel: l.recordsEditPhotos,
                onEdit: onPhotos,
              ),
              if (memories.isNotEmpty) ...[
                const SizedBox(height: 20),
                Row(
                  children: [
                    for (var i = 0; i < memories.length.clamp(0, 3); i++)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            end: i == memories.length.clamp(0, 3) - 1 ? 0 : 8,
                          ),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: MemoryThumbnail(memory: memories[i]),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          l.recordsTransferNote,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: DearTripColors.muted),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.editLabel,
    required this.onEdit,
  });
  final IconData icon;
  final String label, editLabel;
  final VoidCallback onEdit;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: DearTripColors.cobalt),
      const SizedBox(width: 12),
      Expanded(
        child: Text(label, style: Theme.of(context).textTheme.titleSmall),
      ),
      IconButton(
        onPressed: onEdit,
        tooltip: editLabel,
        icon: const Icon(Icons.edit_outlined, size: 20),
      ),
    ],
  );
}

class MemoryThumbnail extends ConsumerWidget {
  const MemoryThumbnail({required this.memory, super.key});
  final SavedMemory memory;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        fit: StackFit.expand,
        children: [
          FutureBuilder<File>(
            future: ref.read(privateMemoryFilesProvider).file(memory.path),
            builder: (context, snapshot) {
              if (snapshot.data == null) {
                return const ColoredBox(color: DearTripColors.wash);
              }
              return Image.file(
                snapshot.data!,
                fit: BoxFit.cover,
                semanticLabel:
                    memory.kind == MemoryKind.video
                        ? l.memoriesVideo
                        : l.memoriesPhoto,
                errorBuilder:
                    (_, __, ___) => Semantics(
                      label: l.memoriesUnavailable,
                      child: const ColoredBox(
                        color: DearTripColors.wash,
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: DearTripColors.muted,
                        ),
                      ),
                    ),
              );
            },
          ),
          if (memory.kind == MemoryKind.video)
            const Positioned(
              bottom: 8,
              left: 8,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.videocam_outlined,
                  size: 22,
                  color: DearTripColors.ink,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
