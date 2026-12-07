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

  Future<bool> updateDraftLetter(
    String id,
    String body,
    DateTime nowUtc,
  ) async {
    final changed = await (database.update(database.tripRecords)..where(
      (table) => table.id.equals(id) & table.status.equals('draft'),
    )).write(
      TripRecordsCompanion(
        letterBody: Value(body),
        updatedAtUtc: Value(nowUtc),
      ),
    );
    return changed == 1;
  }

  Future<bool> sealDraft(String id, String body, DateTime nowUtc) async {
    final changed = await (database.update(database.tripRecords)..where(
      (table) => table.id.equals(id) & table.status.equals('draft'),
    )).write(
      TripRecordsCompanion(
        status: const Value('sealed'),
        letterBody: Value(body),
        updatedAtUtc: Value(nowUtc),
      ),
    );
    return changed == 1;
  }

  Future<TripRecord?> findById(String id) =>
      (database.select(database.tripRecords)
        ..where((table) => table.id.equals(id))).getSingleOrNull();

  Future<void> delete(String id) async {
    await (database.delete(database.tripRecords)
      ..where((table) => table.id.equals(id))).go();
  }
}
