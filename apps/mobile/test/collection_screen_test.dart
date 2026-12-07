import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/collection/collection_screen.dart';
import 'package:dear_trip/features/settings/settings_screen.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('collection and licenses are reachable with large Korean text', (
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
    appRouter.go('/home');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tripDatabaseProvider.overrideWithValue(db)],
        child: const DearTripApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('여기에 여행의 편지가 모일 거예요.'), findsOneWidget);
    expect(find.text('새 여행').hitTestable(), findsOneWidget);

    await tester.tap(find.byTooltip('설정'));
    await tester.pumpAndSettle();
    final settings = tester.element(find.byType(SettingsScreen));
    final licenses = find.text(
      MaterialLocalizations.of(settings).licensesPageTitle,
    );
    await tester.scrollUntilVisible(licenses.hitTestable(), 160);
    await tester.pumpAndSettle();
    await tester.tap(licenses);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.byType(LicensePage), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('뒤로'));
    await tester.pumpAndSettle();
    expect(find.byType(CollectionScreen), findsOneWidget);

    final date = DateTime.utc(2099, 1, 4);
    const destination = '아주 긴 이름을 가진 목적지';
    const body = '봉투 안의 사적인 편지';
    await db
        .into(db.tripRecords)
        .insert(
          TripRecordsCompanion.insert(
            id: 'sealed',
            destination: destination,
            startDate: date,
            endDate: date,
            timezoneId: 'Asia/Seoul',
            unlockAtUtc: date,
            replyLocale: 'ko',
            letterBody: body,
            status: 'sealed',
            createdAtUtc: date,
            updatedAtUtc: date,
          ),
        );
    await tester.pumpAndSettle();
    expect(find.text(body), findsNothing);
    final options = find.byTooltip('$destination 편지 옵션');
    await tester.scrollUntilVisible(options.hitTestable(), 160);
    await tester.pumpAndSettle();
    expect(tester.getSize(options).shortestSide, greaterThanOrEqualTo(48));
    await tester.tap(options);
    await tester.pumpAndSettle();
    expect(find.text('편지 삭제'), findsOneWidget);
    expect(appRouter.routeInformationProvider.value.uri.path, '/home');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    final viewEnvelope = find.text('봉투 보기');
    await tester.scrollUntilVisible(viewEnvelope.hitTestable(), 160);
    await tester.pumpAndSettle();
    await tester.tap(viewEnvelope);
    await tester.pumpAndSettle();
    expect(
      appRouter.routeInformationProvider.value.uri.path,
      '/trip/sealed/sealed',
    );
    expect(find.text(body), findsNothing);

    // Drift releases the collection stream on the next event-loop turn.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('only confirmed deletion removes a draft or sealed letter', (
    tester,
  ) async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final repo = TripRepository(db);
    final date = DateTime.utc(2099, 1, 4);
    for (final (id, place, status) in [
      ('draft', 'Seoul', 'draft'),
      ('sealed', 'Tokyo', 'sealed'),
    ]) {
      await repo.save(
        TripRecordsCompanion.insert(
          id: id,
          destination: place,
          startDate: date,
          endDate: date,
          timezoneId: 'UTC',
          unlockAtUtc: date,
          replyLocale: 'en',
          letterBody: 'A private letter to $place',
          status: status,
          createdAtUtc: date,
          updatedAtUtc: date,
        ),
      );
    }

    appRouter.go('/home');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tripDatabaseProvider.overrideWithValue(db)],
        child: const DearTripApp(),
      ),
    );
    await tester.pumpAndSettle();

    Future<void> showDeleteDialog(String place) async {
      final options = find.byTooltip('Options for $place');
      await tester.scrollUntilVisible(options.hitTestable(), 180);
      await tester.pumpAndSettle();
      await tester.tap(options);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete letter'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this letter?'), findsOneWidget);
      expect(
        find.text('The letter to $place will be permanently deleted.'),
        findsOneWidget,
      );
      expect(find.text('A private letter to $place'), findsNothing);
    }

    await showDeleteDialog('Seoul');
    await tester.tap(find.text('Cancel', findRichText: true));
    await tester.pumpAndSettle();
    expect(await repo.findById('draft'), isNotNull);
    expect(await repo.findById('sealed'), isNotNull);

    final resumeDraft = find.text('Continue writing');
    await tester.scrollUntilVisible(resumeDraft.hitTestable(), 180);
    await tester.pumpAndSettle();
    await tester.tap(resumeDraft);
    await tester.pumpAndSettle();
    expect(
      appRouter.routeInformationProvider.value.uri.path,
      '/trip/draft/write',
    );
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    await showDeleteDialog('Seoul');
    await tester.tap(find.text('Delete letter'));
    await tester.pumpAndSettle();
    expect(await repo.findById('draft'), isNull);
    expect(await repo.findById('sealed'), isNotNull);
    expect(find.text('1 of 10 travel letters'), findsOneWidget);

    await showDeleteDialog('Tokyo');
    await tester.tap(find.text('Delete letter'));
    await tester.pumpAndSettle();
    expect(await repo.findById('sealed'), isNull);
    expect(find.text('0 of 10 travel letters'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
