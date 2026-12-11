import 'package:drift/drift.dart';

import '../../core/storage/dear_trip_database.dart';
import 'movement_adapter.dart';

class MovementWindow {
  const MovementWindow(this.tripId, this.start, this.end);
  final String tripId;
  final DateTime start, end;
  bool contains(DateTime time) => !time.isBefore(start) && time.isBefore(end);
}

class MovementRepository {
  const MovementRepository(this.database);
  final DearTripDatabase database;
  static const consentVersion = 1;

  Future<bool> hasConsent(String id) async {
    final row =
        await (database.select(database.movementConsentRecords)
          ..where((row) => row.tripId.equals(id))).getSingleOrNull();
    return row != null && row.version == consentVersion && !row.stopped;
  }

  Future<void> consent(String id, DateTime at) =>
      database.transaction(() async {
        final trip =
            await (database.select(database.tripRecords)
              ..where((row) => row.id.equals(id))).getSingleOrNull();
        if (trip == null || trip.status != 'draft') {
          throw StateError('trip-unavailable');
        }
        await database
            .into(database.movementConsentRecords)
            .insertOnConflictUpdate(
              MovementConsentRecordsCompanion.insert(
                tripId: id,
                version: consentVersion,
                acceptedAtUtc: at,
                stopped: const Value(false),
                sealedAtUtc: const Value(null),
              ),
            );
      });
  Future<List<MovementWindow>> windows(DateTime now) async {
    final trips = await database.select(database.tripRecords).get();
    final consents =
        await database.select(database.movementConsentRecords).get();
    final byId = {for (final row in consents) row.tripId: row};
    return [
      for (final trip in trips)
        if (byId[trip.id] case final consent?)
          if (consent.version == consentVersion &&
              !consent.stopped &&
              consent.sealedAtUtc != null &&
              (trip.status == 'sealed' || trip.status == 'awaiting_media') &&
              trip.unlockAtUtc.isAfter(now))
            MovementWindow(
              trip.id,
              consent.sealedAtUtc!.toUtc(),
              trip.unlockAtUtc.toUtc(),
            ),
    ];
  }

  Future<void> record(
    MovementObservation sample,
    DateTime now, {
    required bool allowSimulated,
  }) async {
    if (!sample.valid ||
        (sample.simulated && !allowSimulated) ||
        sample.atUtc.isAfter(now.add(const Duration(seconds: 30)))) {
      return;
    }
    await database.transaction(() async {
      // Re-read consent and trip state inside the write transaction to guard deletion/withdrawal races.
      for (final window in await windows(now)) {
        if (!window.contains(sample.atUtc)) continue;
        await database
            .into(database.movementSampleRecords)
            .insert(
              MovementSampleRecordsCompanion.insert(
                tripId: window.tripId,
                observedAtMillis: sample.atUtc.millisecondsSinceEpoch,
                latitude: sample.latitude,
                longitude: sample.longitude,
                accuracyMeters: sample.accuracy,
                simulated: sample.simulated,
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
    });
  }

  Future<void> stopAndDelete(String? id) => database.transaction(() async {
    final consent = database.update(database.movementConsentRecords);
    if (id != null) consent.where((row) => row.tripId.equals(id));
    await consent.write(
      const MovementConsentRecordsCompanion(stopped: Value(true)),
    );
    final samples = database.delete(database.movementSampleRecords);
    if (id != null) samples.where((row) => row.tripId.equals(id));
    await samples.go();
  });
  Stream<int> watchCount(String? id) {
    final count = database.movementSampleRecords.id.count();
    final query = database.selectOnly(database.movementSampleRecords)
      ..addColumns([count]);
    if (id != null) {
      query.where(database.movementSampleRecords.tripId.equals(id));
    }
    return query.watchSingle().map((row) => row.read(count) ?? 0);
  }
}
