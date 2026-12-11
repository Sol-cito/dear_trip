import 'dart:async';
import 'dart:convert';

import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/notifications/notification_coordinator.dart';
import 'package:dear_trip/features/notifications/notification_scheduler.dart';
import 'package:dear_trip/features/trips/domain/opening_resolver.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/notification_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late DearTripDatabase db;
  late TripRepository repo;
  late FakeScheduler scheduler;
  late TestClock clock;
  late NotificationCoordinator coordinator;
  late AppLocalizations messages;
  setUp(() async {
    db = DearTripDatabase.forTesting(NativeDatabase.memory());
    repo = TripRepository(db);
    scheduler = FakeScheduler();
    clock = TestClock();
    messages = await AppLocalizations.delegate.load(const Locale('en'));
    coordinator = NotificationCoordinator(db, scheduler, clock);
  });
  tearDown(() async {
    await coordinator.reconcile();
    coordinator.dispose();
    await Future<void>.delayed(Duration.zero);
    await db.close();
  });

  test(
    'startup asks once across launches; denied permission schedules nothing',
    () async {
      scheduler.allowed = false;
      await seed(repo, 'letter', DateTime.utc(2027, 1, 2));
      await coordinator.start(messages, (_) {});
      await coordinator.reconcile();
      await coordinator.reconcile();
      expect(scheduler.requests, 1);
      expect(scheduler.pending, isEmpty);
      coordinator.dispose();
      coordinator = NotificationCoordinator(db, scheduler, clock);
      await coordinator.start(messages, (_) {});
      expect(scheduler.requests, 1);
      await coordinator.requestAccess(openSettingsIfDenied: true);
      expect(scheduler.requests, 2);
      expect(scheduler.settingsOpened, 1);
      scheduler.allowed = true;
      await coordinator.reconcile();
      expect(scheduler.pending, hasLength(1));
    },
  );

  test(
    'same ID avoids duplicate registration; locale and privacy replace content',
    () async {
      await seed(repo, 'letter', DateTime.utc(2027, 1, 2));
      await coordinator.start(messages, (_) {});
      await coordinator.reconcile();
      expect(scheduler.registrations, 1);
      final id = scheduler.pending.keys.single;
      expect(scheduler.pending[id], contains('Seoul'));
      await coordinator.setHideDestination(true);
      expect(scheduler.pending.keys.single, id);
      expect(scheduler.pending[id], isNot(contains('Seoul')));
      coordinator.setMessages(
        await AppLocalizations.delegate.load(const Locale('ko')),
      );
      await coordinator.reconcile();
      expect(scheduler.pending[id], '답장에 담을 여행 기록을 골라보세요.');
      expect(scheduler.pending[id], isNot(contains('My hope')));
    },
  );

  test(
    'missing OS request and schedule failure recover on reconciliation',
    () async {
      await seed(repo, 'letter', DateTime.utc(2027, 1, 2));
      scheduler.failSchedule = true;
      await coordinator.start(messages, (_) {});
      expect(coordinator.hasError, isTrue);
      scheduler.failSchedule = false;
      await coordinator.reconcile();
      expect(coordinator.hasError, isFalse);
      final id = scheduler.pending.keys.single;
      scheduler.pending.clear();
      await coordinator.reconcile();
      expect(scheduler.pending.keys.single, id);
    },
  );

  test(
    'per-letter/global settings and permission loss cancel and restore',
    () async {
      await seed(repo, 'letter', DateTime.utc(2027, 1, 2));
      await coordinator.start(messages, (_) {});
      final id = scheduler.pending.keys.single;
      await coordinator.setTripEnabled('letter', false);
      expect(scheduler.pending, isEmpty);
      await coordinator.setTripEnabled('letter', true);
      expect(scheduler.pending.keys.single, id);
      await coordinator.setEnabled(false);
      expect(scheduler.pending, isEmpty);
      await coordinator.setEnabled(true);
      scheduler.allowed = false;
      await coordinator.reconcile();
      expect(scheduler.pending, isEmpty);
      scheduler.allowed = true;
      await coordinator.reconcile();
      expect(scheduler.pending.keys.single, id);
    },
  );

  test(
    'deleting while OS registration is pending cancels the stale request',
    () async {
      await seed(repo, 'letter', DateTime.utc(2027, 1, 2));
      scheduler.scheduleGate = Completer<void>();
      final startup = coordinator.start(messages, (_) {});
      await scheduler.scheduled.future;
      await repo.delete('letter');
      scheduler.scheduleGate!.complete();
      await startup;
      await coordinator.reconcile();
      expect(scheduler.pending, isEmpty);
      final tombstone =
          await db.select(db.openingNotificationRecords).getSingle();
      expect(tombstone.state, 'retired');
      await seed(repo, 'replacement', DateTime.utc(2027, 1, 3));
      await coordinator.reconcile();
      expect(scheduler.pending.keys.single, greaterThan(tombstone.id));
    },
  );

  test(
    'past letters open without catch-up alerts; delayed requests survive until read',
    () async {
      await seed(repo, 'past', clock.now.subtract(const Duration(seconds: 1)));
      await seed(repo, 'future', clock.now.add(const Duration(seconds: 1)));
      await coordinator.start(messages, (_) {});
      expect(scheduler.registrations, 1);
      clock.now = clock.now.add(const Duration(seconds: 1));
      await coordinator.reconcile();
      expect(scheduler.pending, hasLength(1));
      expect((await repo.findById('future'))!.status, 'awaiting_media');
      final resolution = await OpeningResolver(repo, clock).resolve('future');
      expect(resolution.destination, OpeningDestination.opened);
      expect(resolution.trip!.letterBody, '  My hope\n🌊  ');
      expect(resolution.trip!.openedAtUtc!.toUtc(), clock.now);
      await coordinator.reconcile();
      expect(scheduler.pending, isEmpty);
      expect(scheduler.registrations, 1);
    },
  );

  test(
    'opening resolver guards future, exact boundary, draft and deleted letters',
    () async {
      await seed(repo, 'letter', clock.now.add(const Duration(seconds: 1)));
      await seed(repo, 'draft', clock.now, status: 'draft');
      final resolver = OpeningResolver(repo, clock);
      expect(
        (await resolver.resolve('letter')).destination,
        OpeningDestination.sealed,
      );
      expect((await repo.findById('letter'))!.openedAtUtc, isNull);
      expect(
        (await resolver.resolve('draft')).destination,
        OpeningDestination.draft,
      );
      clock.now = clock.now.add(const Duration(seconds: 1));
      expect(
        (await resolver.resolve('letter')).destination,
        OpeningDestination.opened,
      );
      await repo.delete('letter');
      expect(
        (await resolver.resolve('letter')).destination,
        OpeningDestination.collection,
      );
    },
  );

  test(
    'cold and warm taps use minimal versioned payload; malformed payload is rejected',
    () async {
      final payload = jsonEncode({
        'version': 1,
        'event': 'unlock',
        'tripId': 'letter',
      });
      scheduler.launchPayload = payload;
      final taps = <String?>[];
      await coordinator.start(messages, taps.add);
      scheduler.onTap!(payload);
      expect(taps, [payload, payload]);
      expect(notificationTripId(payload), 'letter');
      for (final invalid in [
        null,
        '',
        '[]',
        '{}',
        '{"version":2,"event":"unlock","tripId":"x"}',
        '{"version":1,"event":"unlock","tripId":""}',
      ]) {
        expect(notificationTripId(invalid), isNull);
      }
    },
  );

  test(
    'sealing persists one notification intent atomically; deletion preserves cancellation',
    () async {
      await seed(repo, 'draft', DateTime.utc(2027, 1, 2), status: 'draft');
      expect(
        await repo.sealDraft(
          'draft',
          'verbatim',
          clock.now,
          unlockAtUtc: DateTime.utc(2027, 1, 3),
        ),
        isTrue,
      );
      expect(
        await repo.sealDraft(
          'draft',
          'changed',
          clock.now,
          unlockAtUtc: DateTime.utc(2027, 1, 4),
        ),
        isFalse,
      );
      final intent = await db.select(db.openingNotificationRecords).getSingle();
      expect(intent.targetUtc.toUtc(), DateTime.utc(2027, 1, 3));
      await repo.delete('draft');
      expect(
        (await db.select(db.openingNotificationRecords).getSingle()).state,
        'cancel_pending',
      );
      expect(await repo.findById('draft'), isNull);
    },
  );
}
