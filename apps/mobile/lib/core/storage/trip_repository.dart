import 'package:drift/drift.dart';

import 'dear_trip_database.dart';

class TripRepository {
  const TripRepository(this.database);

  final DearTripDatabase database;

  Stream<List<TripRecord>> watchAll() =>
      database.select(database.tripRecords).watch();

  Future<void> save(TripRecordsCompanion trip) async {
    await database.into(database.tripRecords).insertOnConflictUpdate(trip);
  }

  Future<TripRecord?> findById(String id) =>
      (database.select(database.tripRecords)
        ..where((table) => table.id.equals(id))).getSingleOrNull();

  Future<void> delete(String id) async {
    await (database.delete(database.tripRecords)
      ..where((table) => table.id.equals(id))).go();
  }
}
