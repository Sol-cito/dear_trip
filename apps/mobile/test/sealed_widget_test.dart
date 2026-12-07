import 'package:flutter/material.dart';
import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';

void main() {
  testWidgets('sealed envelope does not render the private letter', (
    tester,
  ) async {
    final db = DearTripDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final now = DateTime.utc(2027, 1, 1);
    await db
        .into(db.tripRecords)
        .insert(
          TripRecordsCompanion.insert(
            id: 'private',
            destination: 'Seoul',
            startDate: DateTime.utc(2027, 1, 2),
            endDate: DateTime.utc(2027, 1, 5),
            timezoneId: 'Asia/Seoul',
            unlockAtUtc: DateTime.utc(2027, 1, 5, 11),
            replyLocale: 'en',
            letterBody: 'Private hope hidden in the letter',
            status: 'sealed',
            createdAtUtc: now,
            updatedAtUtc: now,
          ),
        );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tripDatabaseProvider.overrideWithValue(db)],
        child: const DearTripApp(),
      ),
    );
    appRouter.go('/trip/private/sealed');
    await tester.pumpAndSettle();
    expect(find.text('Private hope hidden in the letter'), findsNothing);
    expect(find.textContaining('Seoul'), findsWidgets);
    await tester.scrollUntilVisible(find.textContaining('Opens:'), 160);
    final localTime = DateFormat.jm('en').format(DateTime(2027, 1, 5, 20));
    expect(find.text('Opens: Jan 5, 2027 · $localTime'), findsOneWidget);
    expect(find.textContaining('Asia/Seoul'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}
