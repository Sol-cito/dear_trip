import 'dart:io';

import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/features/trips/data/destination_providers.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/features/trips/domain/destination_catalogue.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final catalogue = DestinationCatalogue.parse(
  File('assets/places/catalogue.json').readAsStringSync(),
);

class _Clock implements AppClock {
  @override
  DateTime nowUtc() => DateTime.utc(2026, 12, 4);
}

void main() {
  test(
    'country translations and city aliases search within the selected country',
    () {
      expect(catalogue.searchCountries('한국', 'ko').single.code, 'KR');
      expect(catalogue.searchCountries('日本', 'ja').single.code, 'JP');
      final seoul = catalogue.searchCities('KR', '서울');
      expect(seoul.first.id, 1835848);
      expect(seoul.first.matchingName('서울'), '서울');
      expect(catalogue.searchCities('JP', '서울'), isEmpty);
      expect(catalogue.searchCities('JP', 'Tokyo').first.countryCode, 'JP');
    },
  );

  test('schema v1 migration preserves an existing sealed letter', () async {
    final db = DearTripDatabase.forTesting(
      NativeDatabase.memory(
        setup: (sqlite) {
          sqlite.execute('''CREATE TABLE trip_records (
        id TEXT PRIMARY KEY, destination TEXT NOT NULL,
        start_date INTEGER NOT NULL, end_date INTEGER NOT NULL,
        timezone_id TEXT NOT NULL, unlock_at_utc INTEGER NOT NULL,
        reply_locale TEXT NOT NULL, letter_body TEXT NOT NULL, status TEXT NOT NULL,
        created_at_utc INTEGER NOT NULL, updated_at_utc INTEGER NOT NULL
      )''');
          sqlite.execute('''INSERT INTO trip_records VALUES
        ('old', '제주', 1800000000, 1800000000, 'Asia/Seoul', 1800000000,
        'ko', '그대로 보관할 편지', 'sealed', 1800000000, 1800000000)''');
          sqlite.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(db.close);
    final old = await db.select(db.tripRecords).getSingle();
    expect(old.destination, '제주');
    expect(old.letterBody, '그대로 보관할 편지');
    expect(old.status, 'sealed');
    expect(old.countryCode, isNull);
    expect(old.cityGeonameId, isNull);
    expect(old.notificationEnabled, isTrue);
    expect(old.openedAtUtc, isNull);
    expect(await db.select(db.openingNotificationRecords).get(), isEmpty);
    expect(await db.select(db.notificationSettingsRecords).get(), isEmpty);
    final version = await db.customSelect('PRAGMA user_version').getSingle();
    expect(version.read<int>('user_version'), 3);
  });

  testWidgets(
    'changing country clears city and a country-only trip can be saved',
    (tester) async {
      const channel = MethodChannel('dear_trip/timezone');
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        channel,
        (_) async => 'UTC',
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          channel,
          null,
        ),
      );
      await tester.binding.setSurfaceSize(const Size(392, 820));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      appRouter.go('/trip/new');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            destinationCatalogueProvider.overrideWith((ref) async => catalogue),
            clockProvider.overrideWithValue(_Clock()),
          ],
          child: const DearTripApp(),
        ),
      );
      await tester.pumpAndSettle();

      Future<void> select(String label, String query, String result) async {
        final field = find.byKey(ValueKey(label));
        await tester.ensureVisible(field);
        await tester.enterText(field, query);
        await tester.pumpAndSettle();
        await tester.tap(find.text(result).last);
        await tester.pumpAndSettle();
      }

      Future<void> tap(String label) async {
        await tester.ensureVisible(find.text(label));
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      await select('Country', 'Korea', 'South Korea');
      await select('City (optional)', 'Seoul', 'Seoul');
      await select('Country', 'Japan', 'Japan');
      final cityField = find.byKey(const ValueKey('City (optional)'));
      expect(tester.widget<TextField>(cityField).controller!.text, '');
      await tester.ensureVisible(cityField);
      await tester.enterText(cityField, 'not-a-real-city-xyz');
      await tap('Next');
      expect(find.byType(CalendarDatePicker), findsNothing);
      await tester.ensureVisible(find.byTooltip('Clear city'));
      await tester.tap(find.byTooltip('Clear city'));
      await tester.pumpAndSettle();
      await tap('Next');
      await tap('10');
      await tap('Next');
      await tap('14');
      expect(find.text('When do you get back?'), findsOneWidget);
      expect(find.text('Continue to letter'), findsOneWidget);
      await tap('Continue to letter');
      final stored = await db.select(db.tripRecords).getSingle();
      expect(stored.destination, 'Japan');
      expect(stored.countryCode, 'JP');
      expect(stored.countryName, 'Japan');
      expect(stored.cityName, isNull);
      expect(stored.cityGeonameId, isNull);
      expect(stored.cityLatitude, isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
