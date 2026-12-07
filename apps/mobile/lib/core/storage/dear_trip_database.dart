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

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [TripRecords])
class DearTripDatabase extends _$DearTripDatabase {
  DearTripDatabase() : super(_openConnection());

  DearTripDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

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
    },
  );

  static LazyDatabase _openConnection() => LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    return NativeDatabase(File('${directory.path}/dear_trip.sqlite'));
  });
}
