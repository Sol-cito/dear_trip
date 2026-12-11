import 'dart:io';

import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:drift/native.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';

import 'support/notification_fakes.dart';

void main() {
  test(
    'v5 upgrade preserves selected media and invalidates confirmation for the new GPS choice',
    () async {
      final directory = await Directory.systemTemp.createTemp('dear-trip-v5');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/travel.sqlite');
      final previous = DearTripDatabase.forTesting(NativeDatabase(file));
      await seed(
        TripRepository(previous),
        'old',
        DateTime.utc(2027),
        status: 'awaiting_media',
      );
      const selection =
          '[{"id":"kept","kind":"photo","takenAt":"2027-01-01T12:00:00Z","path":"kept.jpg"}]';
      await previous
          .into(previous.memoryDraftRecords)
          .insert(
            MemoryDraftRecordsCompanion.insert(
              tripId: 'old',
              selectionJson: const Value(selection),
              preparedAtUtc: Value(DateTime.utc(2027)),
            ),
          );
      await previous.customStatement(
        'ALTER TABLE memory_draft_records DROP COLUMN include_movement',
      );
      await previous.customStatement('PRAGMA user_version = 5');
      await previous.close();
      final migrated = DearTripDatabase.forTesting(NativeDatabase(file));
      addTearDown(migrated.close);
      final kept =
          await migrated.select(migrated.memoryDraftRecords).getSingle();
      expect(kept.selectionJson, selection);
      expect(kept.includeMovement, isTrue);
      expect(kept.preparedAtUtc, isNull);
      expect(
        (await TripRepository(migrated).findById('old'))!.letterBody,
        '  My hope\n🌊  ',
      );
    },
  );

  test(
    'v4 upgrade preserves letters and movement consent without authorizing gallery access',
    () async {
      final directory = await Directory.systemTemp.createTemp('dear-trip-v4');
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/travel.sqlite');
      final previous = DearTripDatabase.forTesting(NativeDatabase(file));
      await seed(TripRepository(previous), 'old', DateTime.utc(2027));
      await previous
          .into(previous.movementConsentRecords)
          .insert(
            MovementConsentRecordsCompanion.insert(
              tripId: 'old',
              version: 1,
              acceptedAtUtc: DateTime.utc(2026),
            ),
          );
      await previous.customStatement('DROP TABLE memory_draft_records');
      await previous.customStatement('DROP TABLE memory_cleanup_records');
      await previous.customStatement('PRAGMA user_version = 4');
      await previous.close();
      final migrated = DearTripDatabase.forTesting(NativeDatabase(file));
      addTearDown(migrated.close);
      expect(
        (await TripRepository(migrated).findById('old'))!.letterBody,
        '  My hope\n🌊  ',
      );
      expect(
        await migrated.select(migrated.movementConsentRecords).get(),
        hasLength(1),
      );
      expect(await migrated.select(migrated.memoryDraftRecords).get(), isEmpty);
      expect(
        await migrated.select(migrated.memoryCleanupRecords).get(),
        isEmpty,
      );
      expect(
        (await migrated.customSelect('PRAGMA user_version').getSingle())
            .read<int>('user_version'),
        6,
      );
    },
  );
}
