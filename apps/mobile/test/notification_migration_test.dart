import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'schema v2 upgrade preserves destination and letter and adds notification defaults',
    () async {
      final db = DearTripDatabase.forTesting(
        NativeDatabase.memory(
          setup: (sqlite) {
            sqlite.execute('''CREATE TABLE trip_records (
        id TEXT PRIMARY KEY, destination TEXT NOT NULL, country_code TEXT, country_name TEXT,
        city_geoname_id INTEGER, city_name TEXT, city_latitude REAL, city_longitude REAL,
        start_date INTEGER NOT NULL, end_date INTEGER NOT NULL,
        timezone_id TEXT NOT NULL, unlock_at_utc INTEGER NOT NULL,
        reply_locale TEXT NOT NULL, letter_body TEXT NOT NULL, status TEXT NOT NULL,
        created_at_utc INTEGER NOT NULL, updated_at_utc INTEGER NOT NULL
      )''');
            sqlite.execute('''INSERT INTO trip_records VALUES
        ('old', '서울', 'KR', '대한민국', 1835848, '서울', 37.5, 126.9,
        1800000000, 1800000000, 'Asia/Seoul', 1800000000,
        'ko', '  나의 편지\n🌊  ', 'sealed', 1800000000, 1800000000)''');
            sqlite.execute('PRAGMA user_version = 2');
          },
        ),
      );
      addTearDown(db.close);
      final old = await db.select(db.tripRecords).getSingle();
      expect(old.letterBody, '  나의 편지\n🌊  ');
      expect(old.cityGeonameId, 1835848);
      expect(old.countryCode, 'KR');
      expect(old.status, 'sealed');
      expect(old.notificationEnabled, isTrue);
      expect(old.openedAtUtc, isNull);
      expect(await db.select(db.openingNotificationRecords).get(), isEmpty);
      expect(await db.select(db.notificationSettingsRecords).get(), isEmpty);
      expect(
        (await db.customSelect('PRAGMA user_version').getSingle()).read<int>(
          'user_version',
        ),
        3,
      );
    },
  );
}
