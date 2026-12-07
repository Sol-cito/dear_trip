import 'dart:async';
import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/notifications/notification_scheduler.dart';

class TestClock implements AppClock {
  DateTime now = DateTime.utc(2027, 1, 1);
  @override
  DateTime nowUtc() => now;
}

class FakeScheduler implements NotificationScheduler {
  bool allowed = true;
  bool grantOnRequest = false;
  bool failSchedule = false;
  int requests = 0;
  int settingsOpened = 0;
  int registrations = 0;
  String? launchPayload;
  void Function(String?)? onTap;
  Completer<void>? scheduleGate;
  final scheduled = Completer<void>();
  final pending = <int, String>{};
  final scheduledTimes = <int, DateTime>{};
  @override
  Future<String?> initialize(void Function(String?) callback) async {
    onTap = callback;
    return launchPayload;
  }

  @override
  Future<bool> isAllowed() async => allowed;
  @override
  Future<bool> requestPermission() async {
    requests++;
    if (grantOnRequest) allowed = true;
    return allowed;
  }

  @override
  Future<void> openSettings() async {
    settingsOpened++;
  }

  @override
  Future<Set<int>> pendingIds() async => pending.keys.toSet();
  @override
  Future<void> schedule(
    int id,
    String tripId,
    DateTime atUtc,
    String title,
    String body,
    String channelName,
    String channelDescription,
  ) async {
    registrations++;
    if (!scheduled.isCompleted) scheduled.complete();
    if (scheduleGate != null) await scheduleGate!.future;
    if (failSchedule) throw StateError('OS unavailable');
    pending[id] = body;
    scheduledTimes[id] = atUtc;
  }

  @override
  Future<void> cancel(int id) async {
    pending.remove(id);
  }
}

Future<void> seed(
  TripRepository repo,
  String id,
  DateTime target, {
  String status = 'sealed',
}) => repo.save(
  TripRecordsCompanion.insert(
    id: id,
    destination: 'Seoul',
    startDate: target,
    endDate: target,
    timezoneId: 'Asia/Seoul',
    unlockAtUtc: target,
    replyLocale: 'en',
    letterBody: '  My hope\n🌊  ',
    status: status,
    createdAtUtc: DateTime.utc(2027),
    updatedAtUtc: DateTime.utc(2027),
  ),
);
