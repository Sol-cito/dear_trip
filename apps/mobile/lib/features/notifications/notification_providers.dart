import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/clock/app_clock.dart';
import '../trips/data/trip_providers.dart';
import 'notification_coordinator.dart';
import 'notification_scheduler.dart';

final notificationSchedulerProvider = Provider<NotificationScheduler>(
  (ref) => LocalNotificationScheduler(),
);
final notificationCoordinatorProvider =
    ChangeNotifierProvider<NotificationCoordinator>(
      (ref) => NotificationCoordinator(
        ref.watch(tripDatabaseProvider),
        ref.watch(notificationSchedulerProvider),
        ref.watch(clockProvider),
      ),
    );
final notificationSettingsProvider = StreamProvider(
  (ref) =>
      ref
          .watch(tripDatabaseProvider)
          .select(ref.watch(tripDatabaseProvider).notificationSettingsRecords)
          .watchSingleOrNull(),
);
