import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/storage/dear_trip_database.dart';
import '../../l10n/app_localizations.dart';

Future<bool?> showRecordUsageSheet(
  BuildContext context, {
  required TripRecord trip,
  bool requestAccess = false,
  bool movementOnly = false,
  bool partial = false,
}) {
  final l = AppLocalizations.of(context)!;
  final dates = DateFormat.yMMMd(l.localeName);
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder:
        (context) => SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  movementOnly ? l.replyUseMovement : l.recordsPhotoNotice,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                if (movementOnly)
                  Text(l.replyMovementPurpose)
                else ...[
                  Text(
                    '${dates.format(trip.startDate.toUtc())} – ${dates.format(trip.endDate.toUtc())}',
                  ),
                  const SizedBox(height: 12),
                  Text(l.memoriesPrivacy),
                  const SizedBox(height: 12),
                  Text(l.memoriesVideoNote),
                  if (partial) ...[
                    const SizedBox(height: 12),
                    Text(l.memoriesPartial),
                  ],
                ],
                const SizedBox(height: 24),
                FilledButton(
                  key: const ValueKey('records-usage-confirm'),
                  onPressed: () => Navigator.pop(context, true),
                  child: Text(
                    requestAccess
                        ? l.recordsAllowPhotos
                        : MaterialLocalizations.of(context).closeButtonLabel,
                  ),
                ),
                if (requestAccess)
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(l.notificationLater),
                  ),
              ],
            ),
          ),
        ),
  );
}
