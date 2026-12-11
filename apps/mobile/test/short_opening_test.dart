import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/notifications/notification_providers.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/features/trips/domain/letter_opening_schedule.dart';
import 'package:dear_trip/features/trips/domain/trip_dates.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notification_fakes.dart';

void main() {
  test('five-minute override is opt-in and disabled outside debug builds', () {
    final now = DateTime.utc(2027, 1, 1, 18, 32, 40);
    final end = DateTime.utc(2027, 1, 5);
    final dates = TripDates();
    for (final allowTest in [false, true]) {
      final schedule = LetterOpeningSchedule(
        dates,
        allowTestOverride: allowTest,
      );
      for (final enabled in [false, true]) {
        expect(
          schedule.atSeal(
            end,
            now,
            'America/New_York',
            testInFiveMinutes: enabled,
          ),
          allowTest && enabled
              ? now.add(const Duration(minutes: 5))
              : dates.openingAtWritingTime(end, now, 'America/New_York'),
        );
      }
    }
  });

  testWidgets(
    'settings test switch seals with a five-minute durable reminder and guarded opening',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final clock = TestClock();
      final scheduler = FakeScheduler();
      final repo = TripRepository(db);
      await seed(
        repo,
        'quick',
        clock.now.add(const Duration(days: 5)),
        status: 'draft',
      );
      appRouter.go('/settings');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(clock),
            notificationSchedulerProvider.overrideWithValue(scheduler),
          ],
          child: const DearTripApp(enableNotifications: true),
        ),
      );
      await tester.pumpAndSettle();
      final label = find.text('Developer test · Open 5 minutes after sealing');
      await tester.ensureVisible(label);
      final toggle = find.ancestor(
        of: label,
        matching: find.byType(SwitchListTile),
      );
      expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
      await tester.tap(label);
      await tester.pumpAndSettle();
      expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
      appRouter.go('/trip/quick/write');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Seal my letter'));
      await tester.tap(find.text('Seal my letter'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.pumpAndSettle();
      final target = clock.now.add(const Duration(minutes: 5));
      expect((await repo.findById('quick'))!.unlockAtUtc.toUtc(), target);
      expect(scheduler.scheduledTimes.values.single.toUtc(), target);
      expect(scheduler.pending, hasLength(1));
      clock.now = target.subtract(const Duration(seconds: 1));
      appRouter.go('/trip/quick/open');
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/quick/sealed',
      );
      expect(find.text('  My hope\n🌊  '), findsNothing);
      clock.now = target;
      appRouter.go('/trip/quick/open');
      await tester.pumpAndSettle();
      expect(find.text('Bring your journey along?'), findsOneWidget);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
