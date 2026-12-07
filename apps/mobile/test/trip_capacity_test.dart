import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

TripRecordsCompanion trip(String id, {String status = 'draft'}) {
  final date = DateTime.utc(2030, 1, 1);
  return TripRecordsCompanion.insert(
    id: id,
    destination: id,
    startDate: date,
    endDate: date,
    timezoneId: 'UTC',
    unlockAtUtc: date,
    replyLocale: 'en',
    letterBody: '',
    status: status,
    createdAtUtc: date,
    updatedAtUtc: date,
  );
}

void main() {
  test(
    'concurrent creations respect capacity and deletion frees a slot',
    () async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = TripRepository(db);
      await repo.save(trip('first'));
      await repo.save(trip('second', status: 'sealed'));
      expect(TripRepository.maxTrips, 10);
      for (var i = 2; i < 9; i++) {
        await repo.save(trip('existing-$i'));
      }
      final results = await Future.wait(
        ['third', 'fourth'].map((id) async {
          try {
            await repo.save(trip(id));
            return true;
          } on TripLimitReached {
            return false;
          }
        }),
      );
      expect(results.where((saved) => saved), hasLength(1));
      expect(await db.select(db.tripRecords).get(), hasLength(10));
      await repo.save(trip('first'));
      expect(
        await repo.updateDraftLetter(
          'first',
          'Continue this draft',
          DateTime.utc(2029),
        ),
        isTrue,
      );
      await repo.delete('second');
      await repo.save(trip('replacement'));
      expect(await db.select(db.tripRecords).get(), hasLength(10));
    },
  );

  testWidgets(
    'existing letters above capacity remain accessible and new route is blocked',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      // Simulate data created before the cap was introduced.
      for (final id in [
        'one',
        'two',
        'three',
        'four',
        ...List.generate(7, (i) => 'existing-$i'),
      ]) {
        await db.into(db.tripRecords).insert(trip(id));
      }
      final repo = TripRepository(db);
      await repo.save(trip('four'));
      await expectLater(
        repo.save(trip('five')),
        throwsA(isA<TripLimitReached>()),
      );
      appRouter.go('/trip/new');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [tripDatabaseProvider.overrideWithValue(db)],
          child: const DearTripApp(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsNothing);
      expect(find.textContaining('up to 10 travel letters'), findsOneWidget);
      await tester.tap(find.text('My journeys'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('four').hitTestable(), 180);
      await tester.pumpAndSettle();
      expect(find.text('four'), findsOneWidget);
      expect(
        tester
            .widget<FilledButton>(
              find.byWidgetPredicate((widget) => widget is FilledButton),
            )
            .onPressed,
        isNull,
      );
      await tester.tap(find.text('four'));
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
