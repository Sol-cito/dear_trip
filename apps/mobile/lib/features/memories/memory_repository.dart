import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/storage/dear_trip_database.dart';
import 'memory_models.dart';

class MemoryRepository {
  const MemoryRepository(this.database);
  final DearTripDatabase database;
  Stream<MemoryDraftRecord?> watch(String id) =>
      (database.select(database.memoryDraftRecords)
        ..where((r) => r.tripId.equals(id))).watchSingleOrNull();
  Future<MemoryDraftRecord?> find(String id) =>
      (database.select(database.memoryDraftRecords)
        ..where((r) => r.tripId.equals(id))).getSingleOrNull();

  Stream<int> watchAvailableMovement(String id) => database
      .customSelect(
        'SELECT COUNT(*) AS n FROM movement_sample_records s '
        'JOIN movement_consent_records c ON c.trip_id = s.trip_id '
        'WHERE s.trip_id = ? AND c.version = 1 AND c.stopped = 0',
        variables: [Variable.withString(id)],
        readsFrom: {
          database.movementSampleRecords,
          database.movementConsentRecords,
        },
      )
      .watchSingle()
      .map((r) => r.read<int>('n'));

  Future<void> setIncludeMovement(String id, bool include, DateTime now) =>
      database.transaction(() async {
        await eligible(id, now);
        await database
            .into(database.memoryDraftRecords)
            .insertOnConflictUpdate(
              MemoryDraftRecordsCompanion.insert(
                tripId: id,
                includeMovement: Value(include),
                preparedAtUtc: const Value(null),
              ),
            );
      });

  static List<SavedMemory> decode(MemoryDraftRecord? row) {
    if (row == null) return [];
    final json = jsonDecode(row.selectionJson) as List;
    if (json.length > MemorySelector.selectionLimit) {
      throw const FormatException('invalid-memory-count');
    }
    return json
        .map((v) => SavedMemory.fromJson(v as Map<String, dynamic>))
        .toList();
  }

  Future<TripRecord> eligible(String id, DateTime now) async {
    final trip =
        await (database.select(database.tripRecords)
          ..where((r) => r.id.equals(id))).getSingleOrNull();
    if (trip == null ||
        trip.status != 'awaiting_media' ||
        trip.unlockAtUtc.isAfter(now)) {
      throw StateError('letter-not-open');
    }
    return trip;
  }

  Future<String> begin(String id, DateTime now) =>
      database.transaction(() async {
        await eligible(id, now);
        final token = const Uuid().v4();
        await database
            .into(database.memoryDraftRecords)
            .insert(
              MemoryDraftRecordsCompanion.insert(tripId: id),
              mode: InsertMode.insertOrIgnore,
            );
        await (database.update(database.memoryDraftRecords)..where(
          (r) => r.tripId.equals(id),
        )).write(MemoryDraftRecordsCompanion(pendingToken: Value(token)));
        await database
            .into(database.memoryCleanupRecords)
            .insert(
              MemoryCleanupRecordsCompanion.insert(
                relativePath: token,
                state: const Value('writing'),
              ),
            );
        return token;
      });

  Future<void> commit(
    String id,
    String token,
    DateTime now,
    GalleryAccess access,
    List<SavedMemory> memories, {
    required int examined,
    required int available,
    required bool partial,
    bool Function()? isCurrent,
  }) => database.transaction(() async {
    await eligible(id, now);
    final row = await find(id);
    if (row == null || row.pendingToken != token) {
      throw StateError('selection-replaced');
    }
    if (memories.length > MemorySelector.selectionLimit ||
        memories.where((m) => m.kind == MemoryKind.video).length >
            MemorySelector.videoLimit ||
        memories.any((m) => m.path != '$token/${m.id}.jpg') ||
        memories.map((m) => m.id).toSet().length != memories.length) {
      throw const FormatException('invalid-selection');
    }
    final window = MemoryWindow.forTrip(await eligible(id, now), now);
    if (memories.any((m) => !window.contains(m.takenAt))) {
      throw const FormatException('memory-outside-trip');
    }
    if (row.batchId case final old?) await _queue(old);
    if (memories.isEmpty) {
      await _queue(token);
    } else {
      await (database.delete(database.memoryCleanupRecords)
        ..where((r) => r.relativePath.equals(token))).go();
    }
    if (isCurrent != null && !isCurrent()) throw MemoryScanCancelled();
    await (database.update(database.memoryDraftRecords)
      ..where((r) => r.tripId.equals(id))).write(
      MemoryDraftRecordsCompanion(
        pendingToken: const Value(null),
        batchId: Value(memories.isEmpty ? null : token),
        access: Value(access.name),
        selectionJson: Value(
          jsonEncode(memories.map((m) => m.toJson()).toList()),
        ),
        examined: Value(examined),
        available: Value(available),
        partial: Value(partial),
        preparedAtUtc: const Value(null),
      ),
    );
    if (isCurrent != null && !isCurrent()) throw MemoryScanCancelled();
  });

  Future<void> abort(String id, String token) => database.transaction(() async {
    await (database.update(database.memoryDraftRecords)..where(
      (r) => r.tripId.equals(id) & r.pendingToken.equals(token),
    )).write(const MemoryDraftRecordsCompanion(pendingToken: Value(null)));
    await _queue(token);
  });

  Future<void> _queue(String path) => database
      .into(database.memoryCleanupRecords)
      .insertOnConflictUpdate(
        MemoryCleanupRecordsCompanion.insert(
          relativePath: path,
          state: const Value('obsolete'),
        ),
      );

  Future<void> remove(String id, String memoryId, DateTime now) =>
      database.transaction(() async {
        await eligible(id, now);
        final row = await find(id);
        final memories = decode(row);
        final removed = memories.where((m) => m.id == memoryId).toList();
        if (removed.isEmpty) return;
        for (final m in removed) {
          await _queue(m.path);
        }
        memories.removeWhere((m) => m.id == memoryId);
        await (database.update(database.memoryDraftRecords)
          ..where((r) => r.tripId.equals(id))).write(
          MemoryDraftRecordsCompanion(
            selectionJson: Value(
              jsonEncode(memories.map((m) => m.toJson()).toList()),
            ),
            preparedAtUtc: const Value(null),
          ),
        );
      });

  Future<ReplyMaterials> prepare(
    String id,
    DateTime now,
  ) => database.transaction(() async {
    final trip = await eligible(id, now);
    final row = await find(id);
    if (row == null || row.pendingToken != null) {
      throw StateError('selection-not-complete');
    }
    // A count is a factual local summary, not a fabricated itinerary. Stopped or
    // withdrawn movement consent must never contribute to future reply inputs.
    final consent =
        await (database.select(database.movementConsentRecords)
          ..where((r) => r.tripId.equals(id))).getSingleOrNull();
    var count = 0;
    if (row.includeMovement &&
        consent != null &&
        consent.version == 1 &&
        !consent.stopped) {
      final aggregate = database.movementSampleRecords.id.count();
      final query =
          database.selectOnly(database.movementSampleRecords)
            ..addColumns([aggregate])
            ..where(database.movementSampleRecords.tripId.equals(id));
      count = (await query.getSingle()).read(aggregate) ?? 0;
    }
    await (database.update(database.memoryDraftRecords)..where(
      (r) => r.tripId.equals(id),
    )).write(MemoryDraftRecordsCompanion(preparedAtUtc: Value(now)));
    return ReplyMaterials(
      originalLetter: trip.letterBody,
      memories: decode(row),
      movementSampleCount: count,
      includeMovement: row.includeMovement,
    );
  });
}
