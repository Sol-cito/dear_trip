import 'dart:convert';

import 'package:dear_trip/features/notifications/notification_scheduler.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'native adapter passes UTC instant, inexact mode, minimal payload and cancellation ID',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      const channel = MethodChannel(
        'dexterous.com/flutter/local_notifications',
      );
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            if (call.method == 'initialize') return true;
            if (call.method == 'pendingNotificationRequests') {
              return [
                <String, dynamic>{
                  'id': 7,
                  'title': 'Title',
                  'body': 'Body',
                  'payload': null,
                },
              ];
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      final adapter = LocalNotificationScheduler();
      expect(await adapter.initialize((_) {}), isNull);
      final instant = DateTime.utc(2027, 3, 15, 19, 23, 40);
      tz.setLocalLocation(tz.getLocation('Asia/Seoul'));
      await adapter.schedule(
        7,
        'letter',
        instant,
        'Title',
        'Body',
        'Channel',
        'Description',
      );
      tz.setLocalLocation(tz.getLocation('America/New_York'));
      await adapter.schedule(
        7,
        'letter',
        instant,
        'Title',
        'Body',
        'Channel',
        'Description',
      );
      final schedules =
          calls.where((call) => call.method == 'zonedSchedule').toList();
      expect(schedules, hasLength(2));
      for (final call in schedules) {
        final arguments = call.arguments as Map;
        expect(arguments['id'], 7);
        expect(arguments['timeZoneName'], 'UTC');
        expect(arguments['scheduledDateTime'], '2027-03-15T19:23:40');
        expect(
          (arguments['platformSpecifics'] as Map)['scheduleMode'],
          'inexactAllowWhileIdle',
        );
        expect(jsonDecode(arguments['payload'] as String), {
          'version': 1,
          'tripId': 'letter',
          'event': 'unlock',
        });
      }
      expect(await adapter.pendingIds(), {7});
      await adapter.cancel(7);
      expect(calls.last.method, 'cancel');
      expect((calls.last.arguments as Map)['id'], 7);
    },
  );
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    test(
      'native $platform launch details and live tap forward the letter payload',
      () async {
        debugDefaultTargetPlatformOverride = platform;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        if (platform == TargetPlatform.android) {
          AndroidFlutterLocalNotificationsPlugin.registerWith();
        } else {
          IOSFlutterLocalNotificationsPlugin.registerWith();
        }
        const channel = MethodChannel(
          'dexterous.com/flutter/local_notifications',
        );
        final payload = jsonEncode({
          'version': 1,
          'event': 'unlock',
          'tripId': 'native-letter',
        });
        final response = {
          'notificationId': 7,
          'notificationResponseType': 0,
          'payload': payload,
        };
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        messenger.setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'initialize') return true;
          if (call.method == 'getNotificationAppLaunchDetails') {
            return {
              'notificationLaunchedApp': true,
              'notificationResponse': response,
            };
          }
          return null;
        });
        addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
        final taps = <String?>[];
        final adapter = LocalNotificationScheduler();
        expect(await adapter.initialize(taps.add), payload);
        await messenger.handlePlatformMessage(
          channel.name,
          const StandardMethodCodec().encodeMethodCall(
            MethodCall('didReceiveNotificationResponse', response),
          ),
          (_) {},
        );
        expect(taps, [payload]);
        expect(notificationTripId(taps.single), 'native-letter');
      },
    );
  }
}
