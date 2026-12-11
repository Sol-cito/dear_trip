import 'dart:io';

import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/notification_fakes.dart';

void main() {
  test(
    'v3 upgrade preserves sealed letters and notification IDs without manufacturing location consent',
    () async {
      final directory = await Directory.systemTemp.createTemp(
        'dear-trip-movement-migration',
      );
      addTearDown(() => directory.delete(recursive: true));
      final file = File('${directory.path}/travel.sqlite');
      final previous = DearTripDatabase.forTesting(NativeDatabase(file));
      final repo = TripRepository(previous);
      final now = DateTime.utc(2027);
      await seed(
        repo,
        'old',
        now.add(const Duration(days: 1)),
        status: 'draft',
      );
      await repo.sealDraft(
        'old',
        '  Keep this\n🌊  ',
        now,
        unlockAtUtc: now.add(const Duration(days: 1)),
      );
      final notificationId =
          (await previous
                  .select(previous.openingNotificationRecords)
                  .getSingle())
              .id;
      await previous.customStatement('DROP TABLE memory_draft_records');
      await previous.customStatement('DROP TABLE memory_cleanup_records');
      await previous.customStatement('DROP TABLE movement_sample_records');
      await previous.customStatement('DROP TABLE movement_consent_records');
      await previous.customStatement('PRAGMA user_version = 3');
      await previous.close();
      final migrated = DearTripDatabase.forTesting(NativeDatabase(file));
      addTearDown(migrated.close);
      final letter = await TripRepository(migrated).findById('old');
      expect(letter!.letterBody, '  Keep this\n🌊  ');
      expect(letter.status, 'sealed');
      expect(
        (await migrated.select(migrated.openingNotificationRecords).getSingle())
            .id,
        notificationId,
      );
      expect(
        await migrated.select(migrated.movementConsentRecords).get(),
        isEmpty,
      );
      expect(
        await migrated.select(migrated.movementSampleRecords).get(),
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
