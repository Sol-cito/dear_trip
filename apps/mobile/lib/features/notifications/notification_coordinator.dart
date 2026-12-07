import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../core/clock/app_clock.dart';
import '../../core/storage/dear_trip_database.dart';
import '../../core/storage/trip_repository.dart';
import '../../l10n/app_localizations.dart';
import 'notification_scheduler.dart';

class NotificationCoordinator extends ChangeNotifier {
  NotificationCoordinator(this.database, this.scheduler, this.clock);
  final DearTripDatabase database;
  final NotificationScheduler scheduler;
  final AppClock clock;
  final List<StreamSubscription<Object?>> _subscriptions = [];
  Future<void> _queue = Future.value();
  AppLocalizations? _messages;
  void Function(String?)? _onTap;
  bool _ready = false;
  bool _disposed = false;
  bool started = false;
  bool? allowed;
  bool hasError = false;

  Future<void> _run(Future<void> Function() operation) {
    final future = _queue.then((_) async {
      if (_disposed) return;
      try {
        await operation();
        hasError = false;
      } catch (_) {
        hasError = true;
      }
      if (!_disposed) notifyListeners();
    });
    _queue = future;
    return future;
  }

  Future<NotificationSettingsRecord> settings() async {
    final table = database.notificationSettingsRecords;
    final current =
        await (database.select(table)
          ..where((row) => row.id.equals(0))).getSingleOrNull();
    if (current != null) return current;
    await database
        .into(table)
        .insert(
          const NotificationSettingsRecordsCompanion(id: Value(0)),
          mode: InsertMode.insertOrIgnore,
        );
    return (database.select(table)
      ..where((row) => row.id.equals(0))).getSingle();
  }

  Future<void> start(
    AppLocalizations messages,
    void Function(String?) onTap,
  ) async {
    if (started) return;
    started = true;
    _messages = messages;
    _onTap = onTap;
    await reconcile();
    if (_disposed) return;
    _subscriptions.add(
      database.select(database.tripRecords).watch().listen((_) => reconcile()),
    );
    _subscriptions.add(
      database
          .select(database.notificationSettingsRecords)
          .watch()
          .listen((_) => reconcile()),
    );
  }

  void setMessages(AppLocalizations messages) {
    _messages = messages;
    if (started) unawaited(reconcile());
  }

  Future<void> reconcile() {
    if (!started) return Future.value();
    return _run(_sync);
  }

  Future<void> _sync() async {
    final messages = _messages!;
    final repo = TripRepository(database);
    final now = clock.nowUtc();
    await repo.refreshOpeningStates(now);
    if (!_ready) {
      final payload = await scheduler.initialize(
        (payload) => _onTap?.call(payload),
      );
      _ready = true;
      if (payload != null) _onTap?.call(payload);
    }
    var preferences = await settings();
    allowed = await scheduler.isAllowed();
    if (!preferences.startupPrompted) {
      await (database.update(database.notificationSettingsRecords)
        ..where((row) => row.id.equals(0))).write(
        const NotificationSettingsRecordsCompanion(
          startupPrompted: Value(true),
        ),
      );
      if (allowed != true && preferences.enabled) {
        await scheduler.requestPermission();
        allowed = await scheduler.isAllowed();
      }
      preferences = await settings();
    }

    final trips = await database.select(database.tripRecords).get();
    for (final trip in trips.where(
      (trip) => trip.status == 'sealed' || trip.status == 'awaiting_media',
    )) {
      final existing =
          await (database.select(database.openingNotificationRecords)
            ..where((row) => row.tripId.equals(trip.id))).getSingleOrNull();
      if (existing == null &&
          trip.unlockAtUtc.isAfter(now) &&
          trip.openedAtUtc == null) {
        await database
            .into(database.openingNotificationRecords)
            .insert(
              OpeningNotificationRecordsCompanion.insert(
                tripId: trip.id,
                targetUtc: trip.unlockAtUtc,
              ),
              mode: InsertMode.insertOrIgnore,
            );
      }
    }
    final byId = {for (final trip in trips) trip.id: trip};
    final records =
        await database.select(database.openingNotificationRecords).get();
    records.sort((a, b) => a.targetUtc.compareTo(b.targetUtc));
    final pending = await scheduler.pendingIds();
    var upcoming = 0;
    var failed = false;
    for (final record in records) {
      try {
        final trip = byId[record.tripId];
        final eligible =
            trip != null &&
            (trip.status == 'sealed' || trip.status == 'awaiting_media') &&
            trip.openedAtUtc == null &&
            trip.notificationEnabled &&
            preferences.enabled &&
            allowed == true;
        if (!eligible || record.state == 'cancel_pending') {
          await scheduler.cancel(record.id);
          await _setState(record.id, 'retired');
          continue;
        }
        if (!record.targetUtc.isAfter(now)) {
          // Keep an already registered delayed OS request until it is opened or disabled.
          continue;
        }
        if (++upcoming > 60) {
          await scheduler.cancel(record.id);
          await _setState(record.id, 'needs_schedule');
          continue;
        }
        final title = messages.openingNotificationTitle;
        final body =
            preferences.hideDestination
                ? messages.openingNotificationPrivateBody
                : messages.openingNotificationBody(trip.destination);
        final contentKey = jsonEncode([
          record.targetUtc.toIso8601String(),
          title,
          body,
          messages.openingNotificationChannel,
          messages.openingNotificationDescription,
        ]);
        if (record.state == 'scheduled' &&
            record.contentKey == contentKey &&
            pending.contains(record.id)) {
          continue;
        }
        await scheduler.schedule(
          record.id,
          trip.id,
          record.targetUtc,
          title,
          body,
          messages.openingNotificationChannel,
          messages.openingNotificationDescription,
        );
        // A delete or preference change may have committed while the OS call was running.
        final latest = await repo.findById(trip.id);
        final latestPreferences = await settings();
        if (latest == null ||
            latest.openedAtUtc != null ||
            !latest.notificationEnabled ||
            !latestPreferences.enabled) {
          await scheduler.cancel(record.id);
          await _setState(record.id, 'retired');
        } else {
          await (database.update(database.openingNotificationRecords)
            ..where((row) => row.id.equals(record.id))).write(
            OpeningNotificationRecordsCompanion(
              state: const Value('scheduled'),
              contentKey: Value(contentKey),
            ),
          );
        }
      } catch (_) {
        // Leave the durable intent available for a later retry, and process other letters.
        failed = true;
      }
    }
    if (failed) throw StateError('notification-sync-failed');
  }

  Future<int> _setState(int id, String value) => (database.update(
    database.openingNotificationRecords,
  )..where((row) => row.id.equals(id))).write(
    OpeningNotificationRecordsCompanion(
      state: Value(value),
      contentKey: value == 'retired' ? const Value('') : const Value.absent(),
    ),
  );

  Future<void> requestAccess({bool openSettingsIfDenied = false}) =>
      _run(() async {
        if (!started) return;
        if (!_ready) {
          final payload = await scheduler.initialize(
            (payload) => _onTap?.call(payload),
          );
          _ready = true;
          if (payload != null) _onTap?.call(payload);
        }
        await scheduler.requestPermission();
        allowed = await scheduler.isAllowed();
        if (allowed != true && openSettingsIfDenied) {
          await scheduler.openSettings();
        }
      });

  Future<bool> shouldOfferAtSeal() async {
    if (!started) return false;
    var offer = false;
    await _run(() async {
      await _sync();
      final preferences = await settings();
      offer = allowed != true && preferences.enabled;
    });
    return offer;
  }

  Future<void> setEnabled(bool enabled) => _run(() async {
    await settings();
    await (database.update(database.notificationSettingsRecords)..where(
      (row) => row.id.equals(0),
    )).write(NotificationSettingsRecordsCompanion(enabled: Value(enabled)));
    if (started) await _sync();
  });

  Future<void> setHideDestination(bool hidden) => _run(() async {
    await settings();
    await (database.update(database.notificationSettingsRecords)
      ..where((row) => row.id.equals(0))).write(
      NotificationSettingsRecordsCompanion(hideDestination: Value(hidden)),
    );
    if (started) await _sync();
  });

  Future<void> setTripEnabled(String id, bool enabled) => _run(() async {
    await (database.update(database.tripRecords)..where(
      (row) => row.id.equals(id),
    )).write(TripRecordsCompanion(notificationEnabled: Value(enabled)));
    if (started) await _sync();
  });

  @override
  void dispose() {
    _disposed = true;
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }
}
