import 'dart:convert';

import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/notifications/notification_controls.dart';
import 'package:dear_trip/features/notifications/notification_providers.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/notification_fakes.dart';

void main() {
  for (final accept in [false, true]) {
    testWidgets(
      'denied startup permission offers once on sealing; accept=$accept',
      (tester) async {
        final db = DearTripDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        final scheduler = FakeScheduler()..allowed = false;
        final clock = TestClock();
        final repo = TripRepository(db);
        await seed(
          repo,
          'draft',
          clock.now.add(const Duration(days: 2)),
          status: 'draft',
        );
        appRouter.go('/trip/draft/write');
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
        expect(scheduler.requests, 1);
        await tester.ensureVisible(find.text('Seal my letter'));
        await tester.tap(find.text('Seal my letter'));
        await tester.pumpAndSettle();
        final confirm = find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        );
        await tester.tap(confirm);
        await tester.pumpAndSettle();
        expect(find.text('Shall we remind you?'), findsOneWidget);
        expect((await repo.findById('draft'))!.status, 'sealed');
        await tester.tap(find.text(accept ? 'Allow notifications' : 'Later'));
        await tester.pumpAndSettle();
        expect(scheduler.requests, accept ? 2 : 1);
        expect(scheduler.settingsOpened, accept ? 1 : 0);
        expect(
          appRouter.routeInformationProvider.value.uri.path,
          '/trip/draft/sealed',
        );
        expect(find.byType(AlertDialog), findsNothing);
        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pumpAndSettle();
        expect(scheduler.requests, accept ? 2 : 1);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
      },
    );
  }

  testWidgets('already allowed permission skips sealing offer', (tester) async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final scheduler = FakeScheduler();
    final container = ProviderContainer(
      overrides: [
        tripDatabaseProvider.overrideWithValue(db),
        notificationSchedulerProvider.overrideWithValue(scheduler),
        clockProvider.overrideWithValue(TestClock()),
      ],
    );
    addTearDown(container.dispose);
    final coordinator = container.read(notificationCoordinatorProvider);
    await coordinator.start(
      await AppLocalizations.delegate.load(const Locale('en')),
      (_) {},
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Consumer(
              builder:
                  (context, ref, _) => TextButton(
                    onPressed: () => offerOpeningNotifications(context, ref),
                    child: const Text('Seal'),
                  ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Seal'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(scheduler.requests, 0);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets(
    'cold notification opens record selection; deleted tap returns to collection',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final clock = TestClock();
      final repo = TripRepository(db);
      await seed(repo, 'letter', clock.now);
      final payload = jsonEncode({
        'version': 1,
        'event': 'unlock',
        'tripId': 'letter',
      });
      final scheduler = FakeScheduler()..launchPayload = payload;
      appRouter.go('/welcome');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            notificationSchedulerProvider.overrideWithValue(scheduler),
            clockProvider.overrideWithValue(clock),
          ],
          child: const DearTripApp(enableNotifications: true),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Bring your journey along?'), findsOneWidget);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      expect((await repo.findById('letter'))!.openedAtUtc, isNotNull);
      await seed(repo, 'second', clock.now);
      final secondPayload = jsonEncode({
        'version': 1,
        'event': 'unlock',
        'tripId': 'second',
      });
      scheduler.onTap!(secondPayload);
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/second/open',
      );
      expect((await repo.findById('second'))!.openedAtUtc, isNotNull);
      await repo.delete('letter');
      scheduler.onTap!(payload);
      await tester.pumpAndSettle();
      expect(appRouter.routeInformationProvider.value.uri.path, '/home');
      scheduler.onTap!('invalid');
      await tester.pumpAndSettle();
      expect(appRouter.routeInformationProvider.value.uri.path, '/home');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
