import 'dart:convert';

import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/notifications/notification_providers.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notification_fakes.dart';

void main() {
  for (final cold in [false, true]) {
    testWidgets(
      'notification waits for resumed frame before opening; cold=$cold',
      (tester) async {
        final db = DearTripDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        final repo = TripRepository(db);
        final clock = TestClock();
        await seed(repo, 'from-notification', clock.now);
        final payload = jsonEncode({
          'version': 1,
          'event': 'unlock',
          'tripId': 'from-notification',
        });
        final scheduler =
            FakeScheduler()..launchPayload = cold ? payload : null;
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        appRouter.go('/home');
        if (cold) {
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.inactive,
          );
        }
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
        if (!cold) {
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.paused,
          );
          scheduler.onTap!(payload);
          await tester.pumpAndSettle();
        }
        expect(appRouter.routeInformationProvider.value.uri.path, '/home');
        expect((await repo.findById('from-notification'))!.openedAtUtc, isNull);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pumpAndSettle();
        expect(
          appRouter.routeInformationProvider.value.uri.path,
          '/trip/from-notification/open',
        );
        expect(find.text('Bring your journey along?'), findsOneWidget);
        expect(find.text('  My hope\n🌊  '), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
      },
    );
  }
}
