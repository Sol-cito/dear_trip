import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/features/notifications/notification_providers.dart';
import 'package:dear_trip/features/trips/domain/opening_countdown.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notification_fakes.dart';

void main() {
  test(
    'remaining hours/minutes/seconds use UTC elapsed time, ceil and zero clamp',
    () {
      final opens = DateTime.utc(2027, 3, 14, 7, 0, 1);
      final remaining = OpeningCountdown(
        opens.subtract(const Duration(hours: 27, minutes: 2, seconds: 3)),
        opens,
      );
      expect(
        [remaining.hours, remaining.minutes, remaining.seconds],
        [27, 2, 3],
      );
      expect(
        OpeningCountdown(
          opens.subtract(const Duration(microseconds: 1)),
          opens,
        ).seconds,
        1,
      );
      expect(OpeningCountdown(opens, opens).isOpen, isTrue);
      expect(
        OpeningCountdown(
          opens.add(const Duration(hours: 5)),
          opens,
        ).totalSeconds,
        0,
      );
      final equivalent = opens.toLocal();
      expect(
        OpeningCountdown(
          equivalent.subtract(const Duration(seconds: 1)),
          opens,
        ).totalSeconds,
        1,
      );
    },
  );

  testWidgets(
    'countdown ticks each second, pauses in background and opens on resume',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repo = TripRepository(db);
      final clock = TestClock();
      final scheduler = FakeScheduler();
      final target = clock.now.add(
        const Duration(hours: 1, minutes: 2, seconds: 3),
      );
      await seed(repo, 'countdown', target);
      appRouter.go('/trip/countdown/sealed');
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
      expect(find.text('01h'), findsOneWidget);
      expect(find.text('02m'), findsOneWidget);
      expect(find.text('03s'), findsOneWidget);
      clock.now = clock.now.add(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('02s'), findsOneWidget);
      expect(find.text('03s'), findsNothing);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      clock.now = target.add(const Duration(seconds: 10));
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();
      expect(scheduler.pending, hasLength(1));
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/countdown/sealed',
      );
      expect((await repo.findById('countdown'))!.openedAtUtc, isNull);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.text('Bring your journey along?'), findsOneWidget);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );

  testWidgets('Korean countdown wraps at large text size on a small screen', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 620));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.platformDispatcher.localesTestValue = const [Locale('ko')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final clock = TestClock();
    await seed(
      TripRepository(db),
      'large',
      clock.now.add(const Duration(hours: 100, minutes: 59, seconds: 59)),
    );
    appRouter.go('/trip/large/sealed');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripDatabaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(clock),
        ],
        child: const DearTripApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('59초'), 160);
    expect(find.text('100시간'), findsOneWidget);
    expect(find.text('59분'), findsOneWidget);
    expect(find.text('59초'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
