import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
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
    await tester.ensureVisible(find.text(destination));
    await tester.pumpAndSettle();
    await tester.tap(find.text(destination));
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
}
