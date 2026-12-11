import 'dart:io';
import 'dart:ui' as ui;

import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/private_memory_files.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/features/memories/memory_models.dart';
import 'package:dear_trip/features/memories/memory_providers.dart';
import 'package:dear_trip/features/memories/record_selection_wizard.dart';
import 'package:dear_trip/features/memories/record_step_views.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/gallery_fakes.dart';
import 'support/notification_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final body =
        FontLoader(DearTripTheme.bodyFamily)
          ..addFont(rootBundle.load('assets/fonts/IBMPlexSansKR-Regular.ttf'))
          ..addFont(rootBundle.load('assets/fonts/IBMPlexSansKR-SemiBold.ttf'));
    final icons = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
    await Future.wait([body.load(), icons.load()]);
  });
  late DearTripDatabase db;
  late TripRepository repo;
  late TestClock clock;
  late Directory directory;
  late FakeGallery gallery;
  var prepared = 0, exited = 0;
  const previewKey = ValueKey('records-preview');

  setUp(() async {
    db = DearTripDatabase.forTesting(NativeDatabase.memory());
    repo = TripRepository(db);
    clock = TestClock();
    directory = Directory.systemTemp.createTempSync('dear-trip-record-wizard');
    gallery = FakeGallery()..permission = GalleryAccess.denied;
    prepared = 0;
    exited = 0;
    await seed(
      repo,
      'open',
      clock.now.subtract(const Duration(hours: 1)),
      status: 'awaiting_media',
    );
  });
  tearDown(() async {
    await db.close();
    directory.deleteSync(recursive: true);
  });

  Future<void> mount(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    double scale = 1,
  }) async {
    final trip = (await repo.findById('open'))!;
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
        child: MaterialApp(
          theme: DearTripTheme.light,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder:
              (context, child) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(scale),
                  disableAnimations: scale > 1,
                ),
                child: child!,
              ),
          home: RepaintBoundary(
            key: previewKey,
            child: RecordSelectionWizard(
              trip: trip,
              onPrepared: () => prepared++,
              onExit: () => exited++,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  }

  Future<void> settleIO(WidgetTester tester) async {
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
  }

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('records-next')));
    await settleIO(tester);
  }

  Future<void> photoStep(WidgetTester tester) async {
    await next(tester);
    expect(find.byType(PhotoRecordStep), findsOneWidget);
    expect(find.byType(MovementRecordStep), findsNothing);
  }

  Future<void> capture(WidgetTester tester, String name) async {
    if (!const bool.fromEnvironment('RECORDS_SCREENSHOTS')) return;
    await tester.pump();
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byKey(previewKey),
    );
    await tester.runAsync(() async {
      final screenshot = await boundary.toImage(pixelRatio: 2);
      final data = await screenshot.toByteData(format: ui.ImageByteFormat.png);
      File(
        '/tmp/dear_trip_records_$name.png',
      ).writeAsBytesSync(data!.buffer.asUint8List());
      screenshot.dispose();
    });
  }

  testWidgets(
    'one choice per page, disclosure before permission, denied photos remain optional',
    (tester) async {
      await mount(tester);
      expect(find.text('Bring your journey along?'), findsOneWidget);
      expect(find.byType(PhotoRecordStep), findsNothing);
      expect(gallery.requests, 0);
      expect(gallery.queries, 0);
      await photoStep(tester);
      expect(find.textContaining('Small copies stay'), findsNothing);
      await next(tester); // Request an explanation, not native access yet.
      expect(find.text('Choose from your travel dates'), findsOneWidget);
      expect(gallery.requests, 0);
      expect(gallery.queries, 0);
      final allow = find.byKey(const ValueKey('records-usage-confirm'));
      await tester.ensureVisible(allow);
      await tester.pumpAndSettle();
      await tester.tap(allow);
      await tester.pumpAndSettle();
      expect(gallery.requests, 1);
      expect(gallery.queries, 0);
      expect(
        find.text('Photo access is off. You can continue without photos.'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('records-skip-photos')));
      await settleIO(tester);
      expect(find.byType(ConfirmRecordStep), findsOneWidget);
      expect(prepared, 0);
      await next(tester);
      await settleIO(tester);
      expect(prepared, 1);
      expect(
        (await db.select(db.memoryDraftRecords).getSingle()).preparedAtUtc,
        isNotNull,
      );
      expect((await repo.findById('open'))!.status, 'awaiting_media');
      expect(find.text('  My hope\n🌊  '), findsNothing);
      await close(tester);
    },
  );

  testWidgets(
    'dismissing disclosure performs no gallery scan and back returns one step at a time',
    (tester) async {
      await mount(tester);
      await photoStep(tester);
      await next(tester);
      await tester.ensureVisible(find.text('Later'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Later'));
      await tester.pumpAndSettle();
      expect(gallery.requests, 0);
      expect(gallery.queries, 0);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(MovementRecordStep), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(exited, 1);
      await close(tester);
    },
  );

  testWidgets(
    'limited library selection is not treated as full access and can proceed with zero photos',
    (tester) async {
      gallery.permission = GalleryAccess.limited;
      await mount(tester);
      await photoStep(tester);
      await next(tester);
      final allow = find.byKey(const ValueKey('records-usage-confirm'));
      await tester.ensureVisible(allow);
      await tester.pumpAndSettle();
      await tester.tap(allow);
      await settleIO(tester);
      expect(gallery.requests, 0);
      expect(gallery.queries, 1);
      expect(find.text('Selected photos only'), findsOneWidget);
      expect(find.text('No photos found for these dates.'), findsOneWidget);
      await next(tester);
      await settleIO(tester);
      expect(find.byType(ConfirmRecordStep), findsOneWidget);
      expect(prepared, 0);
      await close(tester);
    },
  );

  testWidgets(
    'backtracking retains selected media and GPS; final summary can edit either choice',
    (tester) async {
      await db
          .into(db.movementConsentRecords)
          .insert(
            MovementConsentRecordsCompanion.insert(
              tripId: 'open',
              version: 1,
              acceptedAtUtc: clock.now.subtract(const Duration(days: 1)),
            ),
          );
      await db
          .into(db.movementSampleRecords)
          .insert(
            MovementSampleRecordsCompanion.insert(
              tripId: 'open',
              observedAtMillis: clock.now.millisecondsSinceEpoch - 10000,
              latitude: 37,
              longitude: 127,
              accuracyMeters: 30,
              simulated: false,
            ),
          );
      const batch = '11111111-1111-4111-8111-111111111111';
      const photo = '22222222-2222-4222-8222-222222222222';
      final file = File('${directory.path}/$batch/$photo.jpg');
      file.parent.createSync(recursive: true);
      file.writeAsBytesSync(testPhoto());
      await db
          .into(db.memoryDraftRecords)
          .insert(
            MemoryDraftRecordsCompanion.insert(
              tripId: 'open',
              access: const Value('full'),
              batchId: const Value(batch),
              selectionJson: const Value(
                '[{"id":"$photo","kind":"photo","takenAt":"2027-01-01T00:00:00Z","path":"$batch/$photo.jpg"}]',
              ),
            ),
          );
      await mount(tester);
      await tester.ensureVisible(find.byType(SwitchListTile));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(SwitchListTile));
      await tester.pumpAndSettle();
      await photoStep(tester);
      await settleIO(tester);
      expect(find.byType(MemoryThumbnail), findsOneWidget);
      await next(tester);
      expect(find.byType(ConfirmRecordStep), findsOneWidget);
      expect(find.text('Movement records excluded'), findsOneWidget);
      await tester.ensureVisible(find.byTooltip('Change photo selection'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Change photo selection'));
      await tester.pumpAndSettle();
      expect(find.byType(PhotoRecordStep), findsOneWidget);
      expect(find.byType(MemoryThumbnail), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(
        tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
        isFalse,
      );
      expect(file.existsSync(), isTrue);
      expect(gallery.queries, 0);
      await close(tester);
    },
  );

  for (final scale in [1.0, 2.0]) {
    testWidgets(
      'Korean steps and usage sheet fit a narrow screen at scale $scale',
      (tester) async {
        tester.view.physicalSize = const Size(375, 812);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await mount(tester, locale: const Locale('ko'), scale: scale);
        expect(tester.takeException(), isNull);
        await photoStep(tester);
        await next(tester);
        final allow = find.byKey(const ValueKey('records-usage-confirm'));
        await tester.ensureVisible(allow);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.tap(find.text('나중에'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('records-skip-photos')));
        await settleIO(tester);
        expect(find.byType(ConfirmRecordStep), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(PhotoRecordStep), findsOneWidget);
        await close(tester);
      },
    );
  }
  if (const bool.fromEnvironment('RECORDS_SCREENSHOTS')) {
    for (final step in RecordStep.values) {
      testWidgets('render Korean ${step.name} preview', (tester) async {
        tester.view.physicalSize = const Size(375, 812);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await mount(tester, locale: const Locale('ko'));
        if (step != RecordStep.movement) await photoStep(tester);
        if (step == RecordStep.confirm) {
          await tester.tap(find.byKey(const ValueKey('records-skip-photos')));
          await settleIO(tester);
        }
        await capture(tester, step == RecordStep.movement ? 'gps' : step.name);
        await close(tester);
      });
    }
  }
}
