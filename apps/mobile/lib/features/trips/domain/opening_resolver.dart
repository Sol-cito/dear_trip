import '../../../core/clock/app_clock.dart';
import '../../../core/storage/dear_trip_database.dart';
import '../../../core/storage/trip_repository.dart';

enum OpeningDestination { collection, draft, sealed, opened }

class OpeningResolution {
  const OpeningResolution(this.destination, this.trip);
  final OpeningDestination destination;
  final TripRecord? trip;
}

class OpeningResolver {
  const OpeningResolver(this.repository, this.clock);
  final TripRepository repository;
  final AppClock clock;

  Future<OpeningResolution> resolve(String id) async {
    final now = clock.nowUtc();
    await repository.refreshOpeningStates(now);
    var trip = await repository.findById(id);
    if (trip == null) {
      return const OpeningResolution(OpeningDestination.collection, null);
    }
    if (trip.status == 'draft') {
      return OpeningResolution(OpeningDestination.draft, trip);
    }
    if (trip.unlockAtUtc.isAfter(now)) {
      return OpeningResolution(OpeningDestination.sealed, trip);
    }
    // Acknowledge entry to the unlocked capsule and dismiss its reminder.
    // This does not mark an AI reply as generated or read.
    await repository.markOpened(id, now);
    trip = await repository.findById(id);
    return trip == null
        ? const OpeningResolution(OpeningDestination.collection, null)
        : OpeningResolution(OpeningDestination.opened, trip);
  }
}
