import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/clock/app_clock.dart';
import '../trips/data/trip_providers.dart';
import 'movement_adapter.dart';
import 'movement_coordinator.dart';
import 'movement_repository.dart';

final movementAdapterProvider = Provider<MovementAdapter>(
  (ref) => DeviceMovementAdapter(),
);
final movementRepositoryProvider = Provider(
  (ref) => MovementRepository(ref.watch(tripDatabaseProvider)),
);
final movementCoordinatorProvider = ChangeNotifierProvider(
  (ref) => MovementCoordinator(
    ref.watch(movementRepositoryProvider),
    ref.watch(movementAdapterProvider),
    ref.watch(clockProvider),
  ),
);
final movementCountProvider = StreamProvider.family<int, String?>(
  (ref, id) => ref.watch(movementRepositoryProvider).watchCount(id),
);
