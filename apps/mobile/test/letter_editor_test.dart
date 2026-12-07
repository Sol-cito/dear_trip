import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/features/trips/letter_postcard.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestClock implements AppClock {
  DateTime current = DateTime.utc(2026, 12, 4);
  @override
  DateTime nowUtc() => current;
}

void main() {
  testWidgets('shorten a long draft and confirm sealing in Korean', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(400, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.platformDispatcher.localesTestValue = const [Locale('ko')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final clock = _TestClock();
    final now = clock.nowUtc();
    final longDraft = '가' * 112;
    await db
        .into(db.tripRecords)
        .insert(
          TripRecordsCompanion.insert(
            id: 'draft',
            destination: '제주',
            startDate: DateTime.utc(2026, 12, 5),
            endDate: DateTime.utc(2026, 12, 6),
            timezoneId: 'Asia/Seoul',
            unlockAtUtc: DateTime.utc(2026, 12, 6, 11),
            replyLocale: 'ko',
            letterBody: longDraft,
            status: 'draft',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );

    appRouter.go('/trip/draft/write');
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clockProvider.overrideWithValue(clock),
          tripDatabaseProvider.overrideWithValue(db),
        ],
        child: const DearTripApp(),
      ),
    );
    await tester.pumpAndSettle();

    final paper = find.byType(LetterPostcard);
    final initialHeight = tester.getSize(paper).height;
    await tester.binding.setSurfaceSize(const Size(400, 980));
    await tester.pumpAndSettle();
    expect(tester.getSize(paper).height, greaterThan(initialHeight));
    await tester.binding.setSurfaceSize(const Size(400, 780));
    await tester.pumpAndSettle();
    tester.view.viewInsets = FakeViewPadding(
      bottom: 320 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final editor = find.byType(TextField);
    final seal = find.widgetWithText(FilledButton, '편지 봉인하기');
    final pageScroll = find.byType(Scrollable).first;
    expect(tester.widget<TextField>(editor).controller!.text, longDraft);

    Future<void> edit(String text) async {
      await tester.scrollUntilVisible(editor, -160, scrollable: pageScroll);
      await tester.enterText(editor, text);
      await tester.pumpAndSettle();
    }

    Future<void> tapSeal() async {
      await tester.scrollUntilVisible(seal, 160, scrollable: pageScroll);
      await tester.tap(seal);
      await tester.pumpAndSettle();
    }

    await edit('가' * 106);
    expect(tester.widget<TextField>(editor).controller!.text, '가' * 106);
    await tapSeal();
    expect(find.byType(AlertDialog), findsNothing);
    expect((await db.select(db.tripRecords).getSingle()).status, 'draft');

    await edit('제주야, 이번에는 바다 앞에서 천천히 걸을게.');
    final shortBody = '🌊' * 100;
    await edit('$shortBody!');
    expect(tester.widget<TextField>(editor).controller!.text, shortBody);
    await tapSeal();

    final dialog = find.byType(AlertDialog);
    final back = find.descendant(of: dialog, matching: find.byType(TextButton));
    final confirm = find.descendant(
      of: dialog,
      matching: find.byType(FilledButton),
    );
    expect(tester.getCenter(back).dy, tester.getCenter(confirm).dy);
    clock.current = DateTime.utc(2026, 12, 4, 6, 17);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    final trip = await db.select(db.tripRecords).getSingle();
    expect(trip.status, 'sealed');
    expect(trip.letterBody, shortBody);
    expect(trip.unlockAtUtc.toUtc(), DateTime.utc(2026, 12, 6, 6, 17));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
