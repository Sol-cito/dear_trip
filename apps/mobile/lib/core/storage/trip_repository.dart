import 'package:drift/drift.dart';

import 'dear_trip_database.dart';

class TripLimitReached implements Exception {
  const TripLimitReached();
}

class TripRepository {
  const TripRepository(this.database);

  final DearTripDatabase database;
  static const maxTrips = 10;

  Stream<List<TripRecord>> watchAll() =>
      database.select(database.tripRecords).watch();

  Future<void> save(TripRecordsCompanion trip) async {
    await database.transaction(() async {
      final existing = trip.id.present ? await findById(trip.id.value) : null;
      if (existing == null) {
        final count = database.tripRecords.id.count();
        final query = database.selectOnly(database.tripRecords)
          ..addColumns([count]);
        final total = (await query.getSingle()).read(count)!;
        if (total >= maxTrips) throw const TripLimitReached();
      }
      await database.into(database.tripRecords).insertOnConflictUpdate(trip);
    });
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

  Future<bool> sealDraft(
    String id,
    String body,
    DateTime nowUtc, {
    required DateTime unlockAtUtc,
  }) async {
    final changed = await (database.update(database.tripRecords)..where(
      (table) => table.id.equals(id) & table.status.equals('draft'),
    )).write(
      TripRecordsCompanion(
        status: const Value('sealed'),
        letterBody: Value(body),
        updatedAtUtc: Value(nowUtc),
        unlockAtUtc: Value(unlockAtUtc),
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
