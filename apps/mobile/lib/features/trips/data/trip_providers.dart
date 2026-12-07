import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/trips/domain/trip_dates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tripDatabaseProvider = Provider<DearTripDatabase>((ref) {
  final database = DearTripDatabase();
  ref.onDispose(database.close);
  return database;
});
final tripRepositoryProvider = Provider<TripRepository>(
  (ref) => TripRepository(ref.watch(tripDatabaseProvider)),
);
final tripDatesProvider = Provider<TripDates>((ref) => TripDates());
final tripsProvider = StreamProvider(
  (ref) => ref.watch(tripRepositoryProvider).watchAll(),
);
