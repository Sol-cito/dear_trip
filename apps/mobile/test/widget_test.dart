import 'dart:ui' as ui;
import 'dart:io';
import 'package:dear_trip/features/trips/domain/destination_catalogue.dart';
import 'package:dear_trip/features/trips/data/destination_providers.dart';

import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestClock implements AppClock {
  @override
  DateTime nowUtc() => DateTime.utc(2026, 12, 4, 15);
}

final catalogue = DestinationCatalogue.parse(
  File('assets/places/catalogue.json').readAsStringSync(),
);

Future<void> chooseDestination(WidgetTester tester) async {
  final country = find.byKey(const ValueKey('Country'));
  await tester.ensureVisible(country);
  await tester.enterText(country, 'South Korea');
  await tester.pumpAndSettle();
  await tester.tap(find.text('South Korea').last);
  await tester.pumpAndSettle();
  final city = find.byKey(const ValueKey('City (optional)'));
  await tester.ensureVisible(city);
  await tester.enterText(city, 'Seoul');
  await tester.pumpAndSettle();
  await tester.tap(find.text('Seoul').last);
  await tester.pumpAndSettle();
}

void main() {
  const timezone = MethodChannel('dear_trip/timezone');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(timezone, (_) async => 'UTC');
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(timezone, null);
  });
  testWidgets('the first trip step shows only destination and can go back', (
    tester,
  ) async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    appRouter.go('/welcome');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripDatabaseProvider.overrideWithValue(db),
          destinationCatalogueProvider.overrideWith((ref) async => catalogue),
        ],
        child: const DearTripApp(),
      ),
    );
    await tester.tap(find.text('Write my first letter'));
    await tester.pumpAndSettle();

    expect(find.text('Where are we going?'), findsOneWidget);
    expect(find.text('Step 1 of 3'), findsOneWidget);
    expect(find.byType(CalendarDatePicker), findsNothing);
    expect(find.text('Trip timezone'), findsNothing);
    expect(find.textContaining('Reply opens'), findsNothing);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Choose a country from the list.'),
      findsOneWidget,
    );

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Write my first letter'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('calendar paints and moves the selected date fill', (
    tester,
  ) async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    const frameKey = ValueKey('calendar test frame');
    appRouter.go('/trip/new');
    await tester.pumpWidget(
      RepaintBoundary(
        key: frameKey,
        child: ProviderScope(
          overrides: [
            clockProvider.overrideWithValue(_TestClock()),
            destinationCatalogueProvider.overrideWith((ref) async => catalogue),
            tripDatabaseProvider.overrideWithValue(db),
          ],
          child: const DearTripApp(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await chooseDestination(tester);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    final calendar = find.byType(CalendarDatePicker);
    Finder date(String label) =>
        find.descendant(of: calendar, matching: find.text(label));

    Future<Color> fillAboveNumber(Finder day) async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(frameKey),
      );
      final point = boundary.globalToLocal(
        tester.getCenter(day) - const Offset(0, 12),
      );
      final image = boundary.toImageSync();
      try {
        final pixels = await tester.runAsync(
          () => image.toByteData(format: ui.ImageByteFormat.rawRgba),
        );
        final index = (point.dy.floor() * image.width + point.dx.floor()) * 4;
        return Color.fromARGB(
          pixels!.getUint8(index + 3),
          pixels.getUint8(index),
          pixels.getUint8(index + 1),
          pixels.getUint8(index + 2),
        );
      } finally {
        image.dispose();
      }
    }

    final today = date('4');
    final anotherDay = date('10');
    await tester.tap(today);
    await tester.pumpAndSettle();
    expect(await fillAboveNumber(today), DearTripColors.cobalt);

    await tester.tap(anotherDay);
    await tester.pumpAndSettle();
    expect(await fillAboveNumber(anotherDay), DearTripColors.cobalt);
    expect(await fillAboveNumber(today), isNot(DearTripColors.cobalt));

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(await fillAboveNumber(anotherDay), DearTripColors.cobalt);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets(
    'date steps preserve choices when returning and create one draft',
    (tester) async {
      addTearDown(() => tester.binding.setSurfaceSize(null));
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      appRouter.go('/welcome');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            clockProvider.overrideWithValue(_TestClock()),
            destinationCatalogueProvider.overrideWith((ref) async => catalogue),
            tripDatabaseProvider.overrideWithValue(db),
          ],
          child: const DearTripApp(),
        ),
      );

      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.tap(finder);
        await tester.pumpAndSettle();
      }

      await tap(find.text('Write my first letter'));
      await tester.binding.setSurfaceSize(const Size(360, 640));
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      await tester.pumpAndSettle();
      expect(find.text('Where are we going?'), findsOneWidget);
      await chooseDestination(tester);
      await tap(find.text('Next'));
      expect(find.text('When do you leave?'), findsOneWidget);
      expect(find.byType(TextField), findsNothing);
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
      await tap(find.text('10'));
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNotNull,
      );
      await tap(find.text('Next'));

      expect(find.text('When do you get back?'), findsOneWidget);
      final calendar = find.byType(CalendarDatePicker);
      expect(
        tester.widget<CalendarDatePicker>(calendar).firstDate,
        DateTime(2026, 12, 10),
      );
      await tap(find.text('14'));

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('When do you leave?'), findsOneWidget);
      expect(
        tester.widget<CalendarDatePicker>(calendar).initialDate,
        DateTime(2026, 12, 10),
      );
      await tap(find.byTooltip('Back'));
      expect(
        tester
            .widget<TextField>(find.byKey(const ValueKey('City (optional)')))
            .controller!
            .text,
        'Seoul',
      );
      await tap(find.text('Next'));
      await tap(find.text('Next'));
      expect(
        tester.widget<CalendarDatePicker>(calendar).initialDate,
        DateTime(2026, 12, 14),
      );

      await tap(find.text('Continue to letter'));
      expect(find.text('Write a letter'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Dear Seoul,'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Dear Seoul,'), findsOneWidget);
      final trips = await db.select(db.tripRecords).get();
      expect(trips, hasLength(1));
      expect(trips.single.status, 'draft');
      expect(trips.single.destination, 'Seoul');
      expect(trips.single.countryCode, 'KR');
      expect(trips.single.countryName, 'South Korea');
      expect(trips.single.cityGeonameId, 1835848);
      expect(trips.single.cityLatitude, isNotNull);
      expect(trips.single.startDate.toUtc(), DateTime.utc(2026, 12, 10));
      expect(trips.single.endDate.toUtc(), DateTime.utc(2026, 12, 14));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
