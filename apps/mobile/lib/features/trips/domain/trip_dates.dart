import 'package:flutter/services.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class TripDates {
  TripDates() {
    tz_data.initializeTimeZones();
  }

  static const choices = [
    'UTC',
    'America/New_York',
    'America/Los_Angeles',
    'Europe/London',
    'Europe/Paris',
    'Asia/Seoul',
    'Asia/Tokyo',
    'Asia/Shanghai',
    'Asia/Singapore',
    'Australia/Sydney',
    'Pacific/Auckland',
  ];

  List<String> get allZones =>
      tz.timeZoneDatabase.locations.keys.toList()..sort();

  Future<String> deviceTimezone() async {
    try {
      final id = await const MethodChannel(
        'dear_trip/timezone',
      ).invokeMethod<String>('deviceTimezone');
      if (id != null) {
        tz.getLocation(id);
        return id;
      }
    } catch (_) {
      // Flutter widget tests have no native channel.
    }
    return 'UTC';
  }

  DateTime atLocalTime(DateTime date, int hour, int minute, String zone) {
    final location = tz.getLocation(zone);
    final local = tz.TZDateTime(
      location,
      date.year,
      date.month,
      date.day,
      hour,
      minute,
    );
    if (local.year != date.year ||
        local.month != date.month ||
        local.day != date.day ||
        local.hour != hour ||
        local.minute != minute) {
      throw const FormatException('invalid-local-time');
    }
    return local.toUtc();
  }

  DateTime localDate(DateTime utc, String zone) =>
      tz.TZDateTime.from(utc, tz.getLocation(zone));

  DateTime openingAtWritingTime(
    DateTime returnDate,
    DateTime writtenAtUtc,
    String zone,
  ) {
    final written = localDate(writtenAtUtc, zone);
    if (returnDate.year == written.year &&
        returnDate.month == written.month &&
        returnDate.day == written.day) {
      return writtenAtUtc;
    }
    return atLocalTime(returnDate, written.hour, written.minute, zone).add(
      Duration(
        seconds: written.second,
        milliseconds: written.millisecond,
        microseconds: written.microsecond,
      ),
    );
  }

  int calendarDaysUntil(DateTime nowUtc, DateTime unlockUtc, String zone) {
    final now = localDate(nowUtc, zone);
    final unlock = localDate(unlockUtc, zone);
    return DateTime.utc(
      unlock.year,
      unlock.month,
      unlock.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
  }
}
