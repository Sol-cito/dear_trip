import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../core/clock/app_clock.dart';
import '../../l10n/app_localizations.dart';
import 'movement_adapter.dart';
import 'movement_repository.dart';

class MovementCoordinator extends ChangeNotifier {
  MovementCoordinator(this.repository, this.adapter, this.clock);
  final MovementRepository repository;
  final MovementAdapter adapter;
  final AppClock clock;
  final _subscriptions = <StreamSubscription<Object?>>[];
  StreamSubscription<MovementObservation>? _positions;
  Timer? _deadline;
  Future<void> _queue = Future.value();
  AppLocalizations? _messages;
  String? _streamLocale;
  void setMessages(AppLocalizations messages) {
    _messages = messages;
    if (started) unawaited(reconcile());
  }

  bool started = false, foreground = true, hasError = false, disposed = false;
  MovementAccess? access;
  Set<String> activeTrips = {};

  Future<void> _run(Future<void> Function() operation) {
    return _queue = _queue.then((_) async {
      if (disposed) return;
      try {
        await operation();
        hasError = false;
      } catch (_) {
        hasError = true;
      }
      if (!disposed) notifyListeners();
    });
  }

  Future<void> start(AppLocalizations messages) async {
    if (started) return;
    started = true;
    _messages = messages;
    _subscriptions.add(
      repository.database
          .select(repository.database.tripRecords)
          .watch()
          .listen((_) => reconcile()),
    );
    _subscriptions.add(
      repository.database
          .select(repository.database.movementConsentRecords)
          .watch()
          .listen((_) => reconcile()),
    );
    _subscriptions.add(
      adapter.serviceChanges().listen(
        (_) => reconcile(),
        onError: (_) => _failed(),
      ),
    );
    await reconcile();
  }

  void _failed() {
    if (!disposed) {
      hasError = true;
      notifyListeners();
    }
  }

  Future<void> reconcile() => _run(() async {
    if (!started) return;
    final windows = await repository.windows(clock.nowUtc());
    _deadline?.cancel();
    if (windows.isEmpty) {
      final old = _positions;
      _positions = null;
      activeTrips = {};
      await old?.cancel();
      access = await adapter.access();
      return;
    }
    try {
      access = await adapter.access();
    } catch (_) {
      final old = _positions;
      _positions = null;
      activeTrips = {};
      await old?.cancel();
      rethrow;
    }
    if (access?.ready != true) {
      final old = _positions;
      _positions = null;
      activeTrips = {};
      await old?.cancel();
      return;
    }
    activeTrips = windows.map((w) => w.tripId).toSet();
    final end = windows
        .map((w) => w.end)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    _deadline = Timer(
      end.difference(clock.nowUtc()).isNegative
          ? Duration.zero
          : end.difference(clock.nowUtc()),
      () => reconcile(),
    );
    if (_positions != null &&
        foreground &&
        _streamLocale != _messages!.localeName) {
      final old = _positions;
      _positions = null;
      await old?.cancel();
    }
    if (_positions == null && foreground) {
      _streamLocale = _messages!.localeName;
      _positions = adapter
          .observations(
            _messages!.movementNotificationTitle,
            _messages!.movementNotificationBody,
          )
          .listen(
            (sample) {
              unawaited(
                _run(() async {
                  // Expired intervals are rejected even if the OS delayed the deadline timer.
                  if ((await adapter.access()).ready) {
                    await repository.record(
                      sample,
                      clock.nowUtc(),
                      allowSimulated: kDebugMode,
                    );
                  }
                }),
              );
              if (!sample.atUtc.isBefore(end)) unawaited(reconcile());
            },
            onError: (_) {
              final old = _positions;
              _positions = null;
              activeTrips = {};
              unawaited(old?.cancel());
              _failed();
            },
            onDone: () {
              _positions = null;
              activeTrips = {};
              _failed();
            },
          );
    }
  });
  Future<MovementAccess?> check() async {
    await _run(() async {
      access = null;
      access = await adapter.access();
    });
    return access;
  }

  Future<void> requestForeground() => _run(() async {
    access = await adapter.requestForeground();
  });
  Future<void> requestBackground() => _run(() async {
    access = await adapter.requestBackground();
  });
  Future<void> openSettings({bool locationServices = false}) => _run(() async {
    if (locationServices) {
      await adapter.openLocationSettings();
    } else {
      await adapter.openAppSettings();
    }
  });
  Future<void> consent(String id) =>
      _run(() => repository.consent(id, clock.nowUtc()));
  Future<void> stopAndDelete(String? id) async {
    await _run(() => repository.stopAndDelete(id));
    await reconcile();
  }

  void setForeground(bool value) {
    foreground = value;
    if (value) unawaited(reconcile());
  }

  @override
  void dispose() {
    disposed = true;
    _deadline?.cancel();
    unawaited(_positions?.cancel());
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    super.dispose();
  }
}
