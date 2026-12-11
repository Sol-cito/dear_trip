import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/clock/app_clock.dart';
import '../trips/data/trip_providers.dart';
import 'gallery_adapter.dart';
import 'memory_repository.dart';
import 'memory_service.dart';

final galleryAdapterProvider = Provider<GalleryAdapter>(
  (ref) => DeviceGalleryAdapter(),
);
final memoryRepositoryProvider = Provider(
  (ref) => MemoryRepository(ref.watch(tripDatabaseProvider)),
);
final memoryServiceProvider = Provider(
  (ref) => MemoryService(
    ref.watch(memoryRepositoryProvider),
    ref.watch(galleryAdapterProvider),
    ref.watch(privateMemoryFilesProvider),
    ref.watch(clockProvider),
  ),
);
final memoryDraftProvider = StreamProvider.family(
  (ref, String id) => ref.watch(memoryRepositoryProvider).watch(id),
);

final availableMovementProvider = StreamProvider.family(
  (ref, String id) =>
      ref.watch(memoryRepositoryProvider).watchAvailableMovement(id),
);
