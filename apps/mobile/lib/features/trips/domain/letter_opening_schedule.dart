import 'trip_dates.dart';

class LetterOpeningSchedule {
  const LetterOpeningSchedule(this.dates, {required this.allowTestOverride});

  final TripDates dates;
  final bool allowTestOverride;
  static const testDelay = Duration(minutes: 5);

  DateTime atSeal(
    DateTime returnDate,
    DateTime sealedAtUtc,
    String zone, {
    required bool testInFiveMinutes,
  }) {
    if (allowTestOverride && testInFiveMinutes) {
      return sealedAtUtc.add(testDelay);
    }
    return dates.openingAtWritingTime(returnDate, sealedAtUtc, zone);
  }
}
