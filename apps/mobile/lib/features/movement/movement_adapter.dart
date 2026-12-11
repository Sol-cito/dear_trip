import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

class MovementAccess {
  const MovementAccess({
    required this.servicesEnabled,
    required this.foreground,
    required this.background,
    this.permanentlyDenied = false,
  });
  final bool servicesEnabled, foreground, background, permanentlyDenied;
  bool get ready => servicesEnabled && foreground && background;
}

class MovementObservation {
  const MovementObservation({
    required this.atUtc,
    required this.latitude,
    required this.longitude,
    required this.accuracy,
    this.simulated = false,
  });
  final DateTime atUtc;
  final double latitude, longitude, accuracy;
  final bool simulated;
  bool get valid =>
      latitude.isFinite &&
      longitude.isFinite &&
      accuracy.isFinite &&
      latitude >= -90 &&
      latitude <= 90 &&
      longitude >= -180 &&
      longitude <= 180 &&
      accuracy >= 0 &&
      accuracy <= 5000;
}

abstract interface class MovementAdapter {
  Future<MovementAccess> access();
  Future<MovementAccess> requestForeground();
  Future<MovementAccess> requestBackground();
  Future<void> openAppSettings();
  Future<void> openLocationSettings();
  Stream<MovementObservation> observations(String title, String body);
  Stream<void> serviceChanges();
}

class DeviceMovementAdapter implements MovementAdapter {
  @override
  Future<MovementAccess> access() async {
    final foreground = await ph.Permission.locationWhenInUse.status;
    final background = await ph.Permission.locationAlways.status;
    return MovementAccess(
      servicesEnabled: await Geolocator.isLocationServiceEnabled(),
      foreground: foreground.isGranted,
      background: background.isGranted,
      permanentlyDenied:
          foreground.isPermanentlyDenied ||
          foreground.isRestricted ||
          background.isRestricted,
    );
  }

  @override
  Future<MovementAccess> requestForeground() async {
    await ph.Permission.locationWhenInUse.request();
    return access();
  }

  @override
  Future<MovementAccess> requestBackground() async {
    await ph.Permission.locationAlways.request();
    return access();
  }

  @override
  Future<void> openAppSettings() async {
    await ph.openAppSettings();
  }

  @override
  Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }

  @override
  Stream<void> serviceChanges() =>
      Geolocator.getServiceStatusStream().map((_) {});
  @override
  Stream<MovementObservation> observations(String title, String body) {
    final LocationSettings settings;
    if (Platform.isAndroid) {
      settings = AndroidSettings(
        accuracy: LocationAccuracy.medium,
        distanceFilter: 100,
        intervalDuration: const Duration(seconds: 30),
        foregroundNotificationConfig: ForegroundNotificationConfig(
          notificationTitle: title,
          notificationText: body,
          enableWakeLock: true,
        ),
      );
    } else {
      settings = AppleSettings(
        accuracy: LocationAccuracy.medium,
        distanceFilter: 100,
        activityType: ActivityType.other,
        pauseLocationUpdatesAutomatically: true,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
      );
    }
    return Geolocator.getPositionStream(locationSettings: settings).map(
      (p) => MovementObservation(
        atUtc: p.timestamp.toUtc(),
        latitude: p.latitude,
        longitude: p.longitude,
        accuracy: p.accuracy,
        simulated: p.isMocked,
      ),
    );
  }
}
