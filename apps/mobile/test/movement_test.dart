import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/movement/movement_adapter.dart';
import 'package:dear_trip/features/movement/movement_coordinator.dart';
import 'package:dear_trip/features/movement/movement_repository.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/notification_fakes.dart';
import 'support/movement_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late DearTripDatabase db;
  late TripRepository trips;
  late MovementRepository movements;
  late TestClock clock;
  late FakeMovementAdapter adapter;
  late MovementCoordinator coordinator;
  setUp(() {
    db = DearTripDatabase.forTesting(NativeDatabase.memory());
    trips = TripRepository(db);
    movements = MovementRepository(db);
    clock = TestClock();
    adapter = FakeMovementAdapter();
    coordinator = MovementCoordinator(movements, adapter, clock);
  });
  tearDown(() async {
    await coordinator.reconcile();
    coordinator.dispose();
    await Future<void>.delayed(Duration.zero);
    await adapter.close();
    await db.close();
  });
  Future<void> seal(String id, DateTime end) async {
    await seed(trips, id, end, status: 'draft');
    await movements.consent(id, clock.now);
    expect(
      await trips.sealDraft(
        id,
        'verbatim',
        clock.now,
        unlockAtUtc: end,
        requireMovementConsent: true,
      ),
      isTrue,
    );
  }

  MovementObservation sample(
    DateTime at, {
    double latitude = 37,
    double accuracy = 100,
    bool simulated = false,
  }) => MovementObservation(
    atUtc: at,
    latitude: latitude,
    longitude: 127,
    accuracy: accuracy,
    simulated: simulated,
  );

  test(
    'required consent is versioned and sealing is atomic; legacy sealed trips never start recording',
    () async {
      final end = clock.now.add(const Duration(minutes: 5));
      await seed(trips, 'draft', end, status: 'draft');
      expect(
        await trips.sealDraft(
          'draft',
          'body',
          clock.now,
          unlockAtUtc: end,
          requireMovementConsent: true,
        ),
        isFalse,
      );
      expect((await trips.findById('draft'))!.status, 'draft');
      expect(await db.select(db.openingNotificationRecords).get(), isEmpty);
      await movements.consent('draft', clock.now);
      await movements.stopAndDelete('draft');
      expect(await movements.hasConsent('draft'), isFalse);
      await movements.consent('draft', clock.now);
      expect(await movements.hasConsent('draft'), isTrue);
      await seed(trips, 'legacy', end);
      expect(await movements.windows(clock.now), isEmpty);
      expect(
        await trips.sealDraft(
          'draft',
          'body',
          clock.now,
          unlockAtUtc: end,
          requireMovementConsent: true,
        ),
        isTrue,
      );
      expect((await movements.windows(clock.now)).single.tripId, 'draft');
    },
  );

  test(
    'samples require consent and sealed window; reject invalid/stale/future/mock; deduplicate',
    () async {
      final end = clock.now.add(const Duration(minutes: 5));
      await seal('trip', end);
      for (final invalid in [
        sample(clock.now.subtract(const Duration(seconds: 1))),
        sample(end),
        sample(clock.now, latitude: double.nan),
        sample(clock.now, latitude: 91),
        sample(clock.now, accuracy: -1),
        sample(clock.now, accuracy: 6000),
        sample(clock.now, simulated: true),
      ]) {
        await movements.record(invalid, clock.now, allowSimulated: false);
      }
      expect(await db.select(db.movementSampleRecords).get(), isEmpty);
      await movements.record(
        sample(clock.now),
        clock.now,
        allowSimulated: false,
      );
      await movements.record(
        sample(clock.now),
        clock.now,
        allowSimulated: false,
      );
      expect(await db.select(db.movementSampleRecords).get(), hasLength(1));
      await movements.record(
        sample(end.subtract(const Duration(seconds: 1))),
        end,
        allowSimulated: false,
      );
      expect(await db.select(db.movementSampleRecords).get(), hasLength(1));
      await movements.stopAndDelete('trip');
      await movements.record(
        sample(clock.now),
        clock.now,
        allowSimulated: false,
      );
      expect(await db.select(db.movementSampleRecords).get(), isEmpty);
    },
  );

  test(
    'overlapping letters share stream, deadlines and withdrawal stop writes and do not request permission',
    () async {
      adapter.current = const MovementAccess(
        servicesEnabled: true,
        foreground: true,
        background: true,
      );
      await seal('a', clock.now.add(const Duration(minutes: 2)));
      await seal('b', clock.now.add(const Duration(minutes: 5)));
      await coordinator.start(
        await AppLocalizations.delegate.load(const Locale('en')),
      );
      await coordinator.reconcile();
      expect(adapter.foregroundRequests, 0);
      expect(adapter.backgroundRequests, 0);
      expect(adapter.starts, 1);
      coordinator.setForeground(false);
      adapter.locations.add(sample(clock.now));
      await Future<void>.delayed(Duration.zero);
      await coordinator.reconcile();
      expect(await db.select(db.movementSampleRecords).get(), hasLength(2));
      clock.now = clock.now.add(const Duration(minutes: 2));
      await coordinator.reconcile();
      adapter.locations.add(sample(clock.now));
      await Future<void>.delayed(Duration.zero);
      await coordinator.reconcile();
      expect(await db.select(db.movementSampleRecords).get(), hasLength(3));
      await coordinator.stopAndDelete('b');
      expect(adapter.locations.hasListener, isFalse);
      expect(
        (await db.select(db.movementSampleRecords).get()).single.tripId,
        'a',
      );
      await trips.delete('a');
      await coordinator.reconcile();
      expect(await db.select(db.movementSampleRecords).get(), isEmpty);
      expect(await movements.hasConsent('a'), isFalse);
    },
  );

  test(
    'startup denied stays idle, never starts from background, and revocation stops capture',
    () async {
      await seal('trip', clock.now.add(const Duration(minutes: 5)));
      coordinator.foreground = false;
      await coordinator.start(
        await AppLocalizations.delegate.load(const Locale('en')),
      );
      expect(adapter.starts, 0);
      adapter.current = const MovementAccess(
        servicesEnabled: true,
        foreground: true,
        background: true,
      );
      await coordinator.reconcile();
      expect(adapter.starts, 0);
      coordinator.setForeground(true);
      await coordinator.reconcile();
      expect(adapter.starts, 1);
      adapter.current = const MovementAccess(
        servicesEnabled: false,
        foreground: true,
        background: true,
      );
      await coordinator.reconcile();
      expect(adapter.locations.hasListener, isFalse);
      expect(adapter.foregroundRequests, 0);
      expect(adapter.backgroundRequests, 0);
    },
  );
}
