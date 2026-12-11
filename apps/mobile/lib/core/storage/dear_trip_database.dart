import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'dear_trip_database.g.dart';

class TripRecords extends Table {
  TextColumn get id => text()();
  TextColumn get destination => text().withLength(min: 1, max: 100)();
  TextColumn get countryCode => text().nullable()();
  TextColumn get countryName => text().nullable()();
  IntColumn get cityGeonameId => integer().nullable()();
  TextColumn get cityName => text().nullable()();
  RealColumn get cityLatitude => real().nullable()();
  RealColumn get cityLongitude => real().nullable()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get timezoneId => text()();
  DateTimeColumn get unlockAtUtc => dateTime()();
  TextColumn get replyLocale => text()();
  TextColumn get letterBody => text()();
  TextColumn get status => text()();
  DateTimeColumn get createdAtUtc => dateTime()();
  DateTimeColumn get updatedAtUtc => dateTime()();
  BoolColumn get notificationEnabled =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get openedAtUtc => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class OpeningNotificationRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tripId => text().unique()();
  DateTimeColumn get targetUtc => dateTime()();
  TextColumn get state =>
      text().withDefault(const Constant('needs_schedule'))();
  TextColumn get contentKey => text().withDefault(const Constant(''))();
}

class NotificationSettingsRecords extends Table {
  IntColumn get id => integer()();
  BoolColumn get startupPrompted =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  BoolColumn get hideDestination =>
      boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {id};
}

class MovementConsentRecords extends Table {
  TextColumn get tripId => text()();
  IntColumn get version => integer()();
  DateTimeColumn get acceptedAtUtc => dateTime()();
  DateTimeColumn get sealedAtUtc => dateTime().nullable()();
  BoolColumn get stopped => boolean().withDefault(const Constant(false))();
  @override
  Set<Column> get primaryKey => {tripId};
}

class MovementSampleRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tripId => text()();
  IntColumn get observedAtMillis => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get accuracyMeters => real()();
  BoolColumn get simulated => boolean()();
  @override
  List<Set<Column>> get uniqueKeys => [
    {tripId, observedAtMillis},
  ];
}

// One saved, reviewable selection per unlocked letter. JSON is a versioned local
// contract; no library identifiers, original paths, or original media are saved.
class MemoryDraftRecords extends Table {
  TextColumn get tripId => text()();
  TextColumn get pendingToken => text().nullable()();
  TextColumn get batchId => text().nullable()();
  TextColumn get selectionJson => text().withDefault(const Constant('[]'))();
  BoolColumn get includeMovement =>
      boolean().withDefault(const Constant(true))();
  TextColumn get access => text().withDefault(const Constant('none'))();
  IntColumn get examined => integer().withDefault(const Constant(0))();
  IntColumn get available => integer().withDefault(const Constant(0))();
  BoolColumn get partial => boolean().withDefault(const Constant(false))();
  DateTimeColumn get preparedAtUtc => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {tripId};
}

// Deletion is durable across an interrupted scan, replacement, or trip deletion.
class MemoryCleanupRecords extends Table {
  TextColumn get relativePath => text()();
  TextColumn get state => text().withDefault(const Constant('obsolete'))();
  @override
  Set<Column> get primaryKey => {relativePath};
}

@DriftDatabase(
  tables: [
    TripRecords,
    OpeningNotificationRecords,
    NotificationSettingsRecords,
    MovementConsentRecords,
    MovementSampleRecords,
    MemoryDraftRecords,
    MemoryCleanupRecords,
  ],
)
class DearTripDatabase extends _$DearTripDatabase {
  DearTripDatabase() : super(_openConnection());

  DearTripDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(tripRecords, tripRecords.countryCode);
        await migrator.addColumn(tripRecords, tripRecords.countryName);
        await migrator.addColumn(tripRecords, tripRecords.cityGeonameId);
        await migrator.addColumn(tripRecords, tripRecords.cityName);
        await migrator.addColumn(tripRecords, tripRecords.cityLatitude);
        await migrator.addColumn(tripRecords, tripRecords.cityLongitude);
      }
      if (from < 3) {
        await migrator.addColumn(tripRecords, tripRecords.notificationEnabled);
        await migrator.addColumn(tripRecords, tripRecords.openedAtUtc);
        await migrator.createTable(openingNotificationRecords);
        await migrator.createTable(notificationSettingsRecords);
      }
      if (from < 4) {
        await migrator.createTable(movementConsentRecords);
        await migrator.createTable(movementSampleRecords);
      }
      if (from < 5) {
        await migrator.createTable(memoryDraftRecords);
        await migrator.createTable(memoryCleanupRecords);
      } else if (from < 6) {
        await migrator.addColumn(
          memoryDraftRecords,
          memoryDraftRecords.includeMovement,
        );
        // Existing saved copies survive; ask users to review the new GPS choice.
        await customStatement(
          'UPDATE memory_draft_records SET prepared_at_utc = NULL',
        );
      }
    },
  );

  static LazyDatabase _openConnection() => LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    return NativeDatabase(File('${directory.path}/dear_trip.sqlite'));
  });
}
