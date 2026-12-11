import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/movement/movement_adapter.dart';
import 'package:dear_trip/features/movement/movement_providers.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/notification_fakes.dart';
import 'support/movement_fakes.dart';

void main() {
  for (final granted in [false, true]) {
    testWidgets(
      'no startup location prompt; letter disclosure and sequential grants; success=$granted',
      (tester) async {
        final db = DearTripDatabase.forTesting(NativeDatabase.memory());
        addTearDown(db.close);
        final clock = TestClock();
        await seed(
          TripRepository(db),
          'draft',
          clock.now.add(const Duration(days: 1)),
          status: 'draft',
        );
        final adapter = FakeMovementAdapter()..grantForeground = granted;
        addTearDown(adapter.close);
        appRouter.go('/welcome');
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              tripDatabaseProvider.overrideWithValue(db),
              clockProvider.overrideWithValue(clock),
              movementAdapterProvider.overrideWithValue(adapter),
            ],
            child: const DearTripApp(enableMovement: true),
          ),
        );
        await tester.pumpAndSettle();
        expect(adapter.foregroundRequests, 0);
        expect(adapter.backgroundRequests, 0);
        expect(adapter.starts, 0);
        appRouter.go('/trip/draft/write');
        await tester.pumpAndSettle();
        expect(find.text('Bring your journey into the reply'), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        expect(adapter.foregroundRequests, 0);
        final allow = find.text('Agree and allow location');
        await tester.scrollUntilVisible(allow.hitTestable(), 220);
        await tester.tap(allow);
        await tester.pumpAndSettle();
        expect(adapter.foregroundRequests, 1);
        expect(adapter.backgroundRequests, granted ? 1 : 0);
        expect(find.byType(TextField), granted ? findsOneWidget : findsNothing);
        expect(adapter.starts, 0); // No tracking before the letter is sealed.
        expect(await db.select(db.movementSampleRecords).get(), isEmpty);
        if (granted) {
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.inactive,
          );
          adapter.current = const MovementAccess(
            servicesEnabled: true,
            foreground: false,
            background: false,
          );
          tester.binding.handleAppLifecycleStateChanged(
            AppLifecycleState.resumed,
          );
          await tester.pumpAndSettle();
          expect(find.byType(TextField), findsNothing);
        }
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
      },
    );
  }

  testWidgets(
    'permanent denial opens settings; returning with permission unlocks the editor',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final clock = TestClock();
      await seed(
        TripRepository(db),
        'draft',
        clock.now.add(const Duration(days: 1)),
        status: 'draft',
      );
      final adapter =
          FakeMovementAdapter()
            ..current = const MovementAccess(
              servicesEnabled: true,
              foreground: false,
              background: false,
              permanentlyDenied: true,
            );
      addTearDown(adapter.close);
      appRouter.go('/trip/draft/write');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(clock),
            movementAdapterProvider.overrideWithValue(adapter),
          ],
          child: const DearTripApp(enableMovement: true),
        ),
      );
      await tester.pumpAndSettle();
      final allow = find.widgetWithText(
        FilledButton,
        'Open location permissions',
      );
      await tester.scrollUntilVisible(allow.hitTestable(), 220);
      await tester.tap(allow);
      await tester.pumpAndSettle();
      expect(adapter.settingsOpened, 1);
      expect(adapter.foregroundRequests, 0);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      adapter.current = const MovementAccess(
        servicesEnabled: true,
        foreground: true,
        background: true,
      );
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
  testWidgets(
    'agree, seal, record locally, then stop and delete through the sealed screen',
    (tester) async {
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final clock = TestClock();
      await seed(
        TripRepository(db),
        'draft',
        clock.now.add(const Duration(days: 1)),
        status: 'draft',
      );
      final adapter = FakeMovementAdapter();
      addTearDown(adapter.close);
      appRouter.go('/trip/draft/write');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(clock),
            movementAdapterProvider.overrideWithValue(adapter),
          ],
          child: const DearTripApp(enableMovement: true),
        ),
      );
      await tester.pumpAndSettle();
      final agree = find.text('Agree and allow location');
      await tester.scrollUntilVisible(agree.hitTestable(), 220);
      await tester.tap(agree);
      await tester.pumpAndSettle();
      final seal = find.text('Seal my letter');
      await tester.ensureVisible(seal);
      await tester.tap(seal);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/draft/sealed',
      );
      expect(adapter.starts, 1);
      clock.now = clock.now.add(const Duration(seconds: 1));
      adapter.locations.add(
        MovementObservation(
          atUtc: clock.now,
          latitude: 37,
          longitude: 127,
          accuracy: 100,
        ),
      );
      await tester.pumpAndSettle();
      expect(await db.select(db.movementSampleRecords).get(), hasLength(1));
      final stop = find.text('Stop and delete records');
      await tester.scrollUntilVisible(stop.hitTestable(), 220);
      await tester.tap(stop);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(adapter.locations.hasListener, isFalse);
      expect(await db.select(db.movementSampleRecords).get(), isEmpty);
      expect((await TripRepository(db).findById('draft'))!.status, 'sealed');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
  testWidgets(
    'background denial stays gated and offers settings with large text',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 620));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final db = DearTripDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final clock = TestClock();
      await seed(
        TripRepository(db),
        'draft',
        clock.now.add(const Duration(days: 1)),
        status: 'draft',
      );
      final adapter = FakeMovementAdapter()..grantBackground = false;
      addTearDown(adapter.close);
      appRouter.go('/trip/draft/write');
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripDatabaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(clock),
            movementAdapterProvider.overrideWithValue(adapter),
          ],
          child: const DearTripApp(enableMovement: true),
        ),
      );
      await tester.pumpAndSettle();
      final agree = find.text('Agree and allow location');
      await tester.scrollUntilVisible(agree.hitTestable(), 220);
      await tester.tap(agree);
      await tester.pumpAndSettle();
      expect(find.byType(TextField), findsNothing);
      expect(adapter.foregroundRequests, 1);
      expect(adapter.backgroundRequests, 1);
      final settings = find.widgetWithText(
        FilledButton,
        'Open location permissions',
      );
      await tester.scrollUntilVisible(settings.hitTestable(), 180);
      await tester.tap(settings);
      await tester.pumpAndSettle();
      expect(adapter.settingsOpened, 1);
      expect(adapter.backgroundRequests, 1);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 1));
    },
  );
}
