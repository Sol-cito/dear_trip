import 'dart:async';
import 'package:dear_trip/features/movement/movement_adapter.dart';

class FakeMovementAdapter implements MovementAdapter {
  MovementAccess current = const MovementAccess(
    servicesEnabled: true,
    foreground: false,
    background: false,
  );
  bool grantForeground = true, grantBackground = true;
  int foregroundRequests = 0,
      backgroundRequests = 0,
      settingsOpened = 0,
      starts = 0,
      stops = 0;
  final locations = StreamController<MovementObservation>.broadcast();
  final services = StreamController<void>.broadcast();
  @override
  Future<MovementAccess> access() async => current;
  @override
  Future<MovementAccess> requestForeground() async {
    foregroundRequests++;
    current = MovementAccess(
      servicesEnabled: current.servicesEnabled,
      foreground: grantForeground,
      background: current.background,
    );
    return current;
  }

  @override
  Future<MovementAccess> requestBackground() async {
    backgroundRequests++;
    current = MovementAccess(
      servicesEnabled: current.servicesEnabled,
      foreground: current.foreground,
      background: grantBackground,
    );
    return current;
  }

  @override
  Future<void> openAppSettings() async {
    settingsOpened++;
  }

  @override
  Future<void> openLocationSettings() async {
    settingsOpened++;
  }

  @override
  Stream<void> serviceChanges() => services.stream;
  @override
  Stream<MovementObservation> observations(String title, String body) {
    starts++;
    return locations.stream.transform(
      StreamTransformer.fromHandlers(
        handleData: (value, sink) => sink.add(value),
      ),
    );
  }

  Future<void> close() async {
    await locations.close();
    await services.close();
  }
}
