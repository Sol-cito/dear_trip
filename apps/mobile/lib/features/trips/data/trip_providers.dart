import 'package:flutter/foundation.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/trips/domain/trip_dates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/letter_opening_schedule.dart';
import '../../../core/storage/private_memory_files.dart';

final tripDatabaseProvider = Provider<DearTripDatabase>((ref) {
  final database = DearTripDatabase();
  ref.onDispose(database.close);
  return database;
});
final privateMemoryFilesProvider = Provider((ref) => PrivateMemoryFiles());
final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => TripRepository(
    ref.watch(tripDatabaseProvider),
    memoryFiles: ref.watch(privateMemoryFilesProvider),
  ),
);
final tripDatesProvider = Provider<TripDates>((ref) => TripDates());
final tripsProvider = StreamProvider(
  (ref) => ref.watch(tripRepositoryProvider).watchAll(),
);

// Session-only developer setting. The saved opening instant survives restarts.
final fiveMinuteOpeningTestProvider = StateProvider<bool>((ref) => false);
final letterOpeningScheduleProvider = Provider<LetterOpeningSchedule>(
  (ref) => LetterOpeningSchedule(
    ref.watch(tripDatesProvider),
    allowTestOverride: kDebugMode,
  ),
);
