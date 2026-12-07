import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/trips/domain/trip_dates.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calendar D-day uses trip timezone over DST transition', () {
    final dates = TripDates();
    final unlock = dates.atLocalTime(
      DateTime(2027, 3, 15),
      20,
      0,
      'America/New_York',
    );
    final now = DateTime.utc(2027, 3, 13, 23);
    expect(dates.calendarDaysUntil(now, unlock, 'America/New_York'), 2);
    expect(unlock, DateTime.utc(2027, 3, 16));
  });

  test('invalid spring-forward local time is rejected', () {
    final dates = TripDates();
    expect(
      () => dates.atLocalTime(DateTime(2027, 3, 14), 2, 30, 'America/New_York'),
      throwsFormatException,
    );
  });

  test('opening follows writing time in trip timezone across DST', () {
    final dates = TripDates();
    expect(
      dates.openingAtWritingTime(
        DateTime.utc(2027, 3, 15),
        DateTime.utc(2027, 3, 12, 20, 23, 40),
        'America/New_York',
      ),
      DateTime.utc(2027, 3, 15, 19, 23, 40),
    );
    final sameDay = DateTime.utc(2027, 1, 1, 23, 42);
    expect(
      dates.openingAtWritingTime(
        DateTime.utc(2027, 1, 2),
        sameDay,
        'Asia/Seoul',
      ),
      sameDay,
    );
    expect(
      () => dates.openingAtWritingTime(
        DateTime.utc(2027, 3, 14),
        DateTime.utc(2027, 3, 12, 7, 30),
        'America/New_York',
      ),
      throwsFormatException,
    );
  });

  test('draft persists and sealed letter cannot be overwritten', () async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = TripRepository(db);
    final now = DateTime.utc(2027, 1, 1);
    await repo.save(
      TripRecordsCompanion.insert(
        id: 't1',
        destination: 'Seoul',
        startDate: DateTime.utc(2027, 1, 2),
        endDate: DateTime.utc(2027, 1, 5),
        timezoneId: 'Asia/Seoul',
        unlockAtUtc: DateTime.utc(2027, 1, 5, 11),
        replyLocale: 'ko',
        letterBody: '',
        status: 'draft',
        createdAtUtc: now,
        updatedAtUtc: now,
      ),
    );
    expect(await repo.updateDraftLetter('t1', '첫 편지', now), isTrue);
    expect((await repo.findById('t1'))!.letterBody, '첫 편지');
    expect(
      await repo.sealDraft(
        't1',
        '첫 편지',
        now,
        unlockAtUtc: DateTime.utc(2027, 1, 5),
      ),
      isTrue,
    );
    expect(await repo.updateDraftLetter('t1', 'changed', now), isFalse);
    expect(
      await repo.sealDraft(
        't1',
        'changed',
        now,
        unlockAtUtc: DateTime.utc(2027, 1, 6),
      ),
      isFalse,
    );
    final sealed = await repo.findById('t1');
    expect(sealed!.status, 'sealed');
    expect(sealed.letterBody, '첫 편지');
    expect(sealed.unlockAtUtc.toUtc(), DateTime.utc(2027, 1, 5));
  });
}
