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

@DriftDatabase(
  tables: [
    TripRecords,
    OpeningNotificationRecords,
    NotificationSettingsRecords,
  ],
)
class DearTripDatabase extends _$DearTripDatabase {
  DearTripDatabase() : super(_openConnection());

  DearTripDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 3;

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
    },
  );

  static LazyDatabase _openConnection() => LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    return NativeDatabase(File('${directory.path}/dear_trip.sqlite'));
  });
}
