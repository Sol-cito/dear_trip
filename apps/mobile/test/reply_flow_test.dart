import 'dart:io';

import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/private_memory_files.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/memories/memory_models.dart';
import 'package:dear_trip/features/memories/memory_providers.dart';
import 'package:dear_trip/features/memories/reply_materials_review.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/gallery_fakes.dart';
import 'support/notification_fakes.dart';

void main() {
  late DearTripDatabase db;
  late TripRepository repo;
  late TestClock clock;
  late Directory directory;
  late FakeGallery gallery;

  setUp(() async {
    db = DearTripDatabase.forTesting(NativeDatabase.memory());
    repo = TripRepository(db);
    clock = TestClock();
    directory = Directory.systemTemp.createTempSync('dear-trip-reply-flow');
    gallery = FakeGallery()..permission = GalleryAccess.denied;
    await seed(
      repo,
      'trip',
      clock.now.subtract(const Duration(hours: 1)),
      status: 'awaiting_media',
    );
  });
  tearDown(() async {
    await db.close();
    directory.deleteSync(recursive: true);
  });

  Future<void> pump(WidgetTester tester, String path) async {
    appRouter.go(path);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripDatabaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(clock),
          galleryAdapterProvider.overrideWithValue(gallery),
          privateMemoryFilesProvider.overrideWithValue(
            PrivateMemoryFiles(root: () async => directory),
          ),
        ],
        child: const DearTripApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  testWidgets(
    'unlock asks for records before reading; confirmation opens preparation, not a fake reply',
    (tester) async {
      await db
          .into(db.movementConsentRecords)
          .insert(
            MovementConsentRecordsCompanion.insert(
              tripId: 'trip',
              version: 1,
              acceptedAtUtc: clock.now.subtract(const Duration(days: 1)),
            ),
          );
      await db
          .into(db.movementSampleRecords)
          .insert(
            MovementSampleRecordsCompanion.insert(
              tripId: 'trip',
              observedAtMillis:
                  clock.now
                      .subtract(const Duration(hours: 2))
                      .millisecondsSinceEpoch,
              latitude: 37,
              longitude: 127,
              accuracyMeters: 30,
              simulated: false,
            ),
          );
      await pump(tester, '/trip/trip/open');
      expect(find.text('Bring your journey along?'), findsOneWidget);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      expect(find.byType(SelectableText), findsNothing);
      expect(gallery.requests, 0);
      expect(gallery.queries, 0);
      final switchFinder = find.byType(SwitchListTile);
      await tester.ensureVisible(switchFinder);
      await tester.pumpAndSettle();
      expect(tester.widget<SwitchListTile>(switchFinder).value, isTrue);
      await tester.tap(switchFinder);
      await tester.pumpAndSettle();
      expect(tester.widget<SwitchListTile>(switchFinder).value, isFalse);
      await tester.tap(find.byKey(const ValueKey('records-next')));
      await tester.pumpAndSettle();
      expect(find.text('Add a few moments?'), findsOneWidget);
      await tester.ensureVisible(find.text('Next without photos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next without photos'));
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();
      expect(find.text('Keep these moments?'), findsOneWidget);
      expect(
        (await db.select(db.memoryDraftRecords).getSingle()).preparedAtUtc,
        isNull,
      );
      await tester.tap(find.text('Confirm selection'));
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/trip/prepare',
      );
      expect(find.byType(ReplyMaterialsReview), findsOneWidget);
      expect(find.text('Movement records excluded'), findsOneWidget);
      expect(find.text('  My hope\n🌊  '), findsNothing);
      expect(
        find.textContaining('AI replies are not connected yet.'),
        findsOneWidget,
      );
      final row = await db.select(db.memoryDraftRecords).getSingle();
      expect(row.includeMovement, isFalse);
      expect(row.preparedAtUtc, isNotNull);
      expect((await repo.findById('trip'))!.status, 'awaiting_media');
      expect((await repo.findById('trip'))!.letterBody, '  My hope\n🌊  ');
      await tester.ensureVisible(find.text('Change records'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change records'));
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/trip/open',
      );
      expect(
        tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isFalse,
      );
      await close(tester);
    },
  );

  testWidgets('preparation deep links cannot skip selection or unlock', (
    tester,
  ) async {
    await pump(tester, '/trip/trip/prepare');
    expect(
      appRouter.routeInformationProvider.value.uri.path,
      '/trip/trip/open',
    );
    expect(find.byType(ReplyMaterialsReview), findsNothing);
    expect(find.text('  My hope\n🌊  '), findsNothing);
    await seed(repo, 'future', clock.now.add(const Duration(hours: 1)));
    appRouter.go('/trip/future/prepare');
    await tester.pumpAndSettle();
    expect(
      appRouter.routeInformationProvider.value.uri.path,
      '/trip/future/sealed',
    );
    expect((await repo.findById('future'))!.openedAtUtc, isNull);
    appRouter.go('/trip/deleted/prepare');
    await tester.pumpAndSettle();
    expect(appRouter.routeInformationProvider.value.uri.path, '/home');
    expect(gallery.requests, 0);
    expect(gallery.queries, 0);
    await close(tester);
  });

  testWidgets(
    'failed material preparation stays at selection and reveals no letter',
    (tester) async {
      const batch = '11111111-1111-4111-8111-111111111111';
      const image = '22222222-2222-4222-8222-222222222222';
      await db
          .into(db.memoryDraftRecords)
          .insert(
            MemoryDraftRecordsCompanion.insert(
              tripId: 'trip',
              batchId: const Value(batch),
              access: const Value('full'),
              selectionJson: const Value(
                '[{"id":"$image","kind":"photo","takenAt":"2027-01-01T00:00:00Z","path":"$batch/$image.jpg"}]',
              ),
            ),
          );
      await pump(tester, '/trip/trip/open');
      await tester.tap(find.byKey(const ValueKey('records-next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('records-next')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Confirm selection'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Confirm selection'));
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pumpAndSettle();
      expect(
        appRouter.routeInformationProvider.value.uri.path,
        '/trip/trip/open',
      );
      expect(
        find.textContaining('Couldn’t prepare memories.').hitTestable(),
        findsOneWidget,
      );
      expect(find.text('  My hope\n🌊  '), findsNothing);
      expect(
        (await db.select(db.memoryDraftRecords).getSingle()).preparedAtUtc,
        isNull,
      );
      await close(tester);
    },
  );
}
