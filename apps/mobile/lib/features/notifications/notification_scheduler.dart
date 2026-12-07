import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

abstract interface class NotificationScheduler {
  Future<String?> initialize(void Function(String?) onTap);
  Future<bool> isAllowed();
  Future<bool> requestPermission();
  Future<void> openSettings();
  Future<Set<int>> pendingIds();
  Future<void> schedule(
    int id,
    String tripId,
    DateTime atUtc,
    String title,
    String body,
    String channelName,
    String channelDescription,
  );
  Future<void> cancel(int id);
}

String? notificationTripId(String? payload) {
  try {
    final decoded = jsonDecode(payload ?? '') as Map<String, dynamic>;
    final id = decoded['tripId'];
    if (decoded['version'] != 1 ||
        decoded['event'] != 'unlock' ||
        id is! String ||
        id.isEmpty ||
        id.length > 100) {
      return null;
    }
    return id;
  } catch (_) {
    return null;
  }
}

class LocalNotificationScheduler implements NotificationScheduler {
  final _plugin = FlutterLocalNotificationsPlugin();

  @override
  Future<String?> initialize(void Function(String?) onTap) async {
    tz_data.initializeTimeZones();
    await _plugin.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('ic_stat_letter'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) => onTap(response.payload),
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    return launch?.didNotificationLaunchApp == true
        ? launch?.notificationResponse?.payload
        : null;
  }

  @override
  Future<bool> isAllowed() async {
    if (Platform.isAndroid) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >()
              ?.areNotificationsEnabled() ??
          false;
    }
    if (Platform.isIOS) {
      return (await _plugin
                  .resolvePlatformSpecificImplementation<
                    IOSFlutterLocalNotificationsPlugin
                  >()
                  ?.checkPermissions())
              ?.isEnabled ??
          false;
    }
    return false;
  }

  @override
  Future<bool> requestPermission() async {
    if (Platform.isAndroid) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >()
              ?.requestNotificationsPermission() ??
          false;
    }
    if (Platform.isIOS) {
      return await _plugin
              .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin
              >()
              ?.requestPermissions(alert: true, badge: false, sound: true) ??
          false;
    }
    return false;
  }

  @override
  Future<void> openSettings() => const MethodChannel(
    'dear_trip/notifications',
  ).invokeMethod<void>('openSettings');

  @override
  Future<Set<int>> pendingIds() async =>
      (await _plugin.pendingNotificationRequests())
          .map((item) => item.id)
          .toSet();

  @override
  Future<void> schedule(
    int id,
    String tripId,
    DateTime atUtc,
    String title,
    String body,
    String channelName,
    String channelDescription,
  ) => _plugin.zonedSchedule(
    id,
    title,
    body,
    tz.TZDateTime.from(atUtc, tz.UTC),
    NotificationDetails(
      android: AndroidNotificationDetails(
        'letter_openings_v1',
        channelName,
        channelDescription: channelDescription,
        icon: 'ic_stat_letter',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        visibility: NotificationVisibility.private,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
      ),
    ),
    androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    payload: jsonEncode({'version': 1, 'tripId': tripId, 'event': 'unlock'}),
  );

  @override
  Future<void> cancel(int id) => _plugin.cancel(id);
}
