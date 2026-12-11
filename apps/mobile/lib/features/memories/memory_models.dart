import 'dart:math' as math;

import 'package:timezone/timezone.dart' as tz;

import '../../core/storage/dear_trip_database.dart';
import '../trips/domain/trip_dates.dart';

enum GalleryAccess { none, full, limited, denied, restricted }

extension GalleryAccessRead on GalleryAccess {
  bool get canRead =>
      this == GalleryAccess.full || this == GalleryAccess.limited;
}

class MemoryScanCancelled implements Exception {}

enum MemoryKind { photo, video }

class MemoryWindow {
  const MemoryWindow(this.start, this.end);
  final DateTime start, end;
  bool contains(DateTime time) => !time.isBefore(start) && time.isBefore(end);

  factory MemoryWindow.forTrip(TripRecord trip, DateTime now) {
    TripDates(); // Initialize the bundled timezone database.
    final zone = tz.getLocation(trip.timezoneId);
    // Date-only fields are encoded as UTC calendar components in SQLite.
    final first = trip.startDate.toUtc(), last = trip.endDate.toUtc();
    final start =
        tz.TZDateTime(zone, first.year, first.month, first.day).toUtc();
    // Calendar arithmetic preserves 23/25-hour days across DST boundaries.
    final nextDay =
        tz.TZDateTime(zone, last.year, last.month, last.day + 1).toUtc();
    final end = now.isBefore(nextDay) ? now.toUtc() : nextDay;
    return MemoryWindow(start, end);
  }
}

class GalleryCandidate {
  const GalleryCandidate({
    required this.id,
    required this.kind,
    required this.takenAt,
    this.favorite = false,
    this.screenshot = false,
  });
  final String id;
  final MemoryKind kind;
  final DateTime takenAt;
  final bool favorite, screenshot;
}

class GalleryPage {
  const GalleryPage(this.items, this.available);
  final List<GalleryCandidate> items;
  final int available;
}

class ThumbnailQuality {
  const ThumbnailQuality(this.score, this.hash);
  final double score;
  final int hash;
}

class RankedMemory {
  const RankedMemory(this.candidate, this.quality);
  final GalleryCandidate candidate;
  final ThumbnailQuality quality;
}

class MemorySelector {
  static const candidateLimit = 120;
  static const selectionLimit = 12;
  static const videoLimit = 5;

  static int hashDistance(int a, int b) {
    var bits = a ^ b, count = 0;
    while (bits != 0) {
      bits &= bits - 1;
      count++;
    }
    return count;
  }

  // Quality + temporal diversity. This is an on-device heuristic, not AI
  // recognition of places, people, or the emotional importance of a memory.
  List<RankedMemory> select(List<RankedMemory> input) {
    final remaining = input.where((r) => !r.candidate.screenshot).toList();
    final selected = <RankedMemory>[];
    var videos = 0;
    while (remaining.isNotEmpty && selected.length < selectionLimit) {
      double score(RankedMemory r) {
        if (selected.isEmpty) return r.quality.score;
        final nearestHours = selected
            .map(
              (s) =>
                  s.candidate.takenAt
                      .difference(r.candidate.takenAt)
                      .inMinutes
                      .abs() /
                  60,
            )
            .reduce(math.min);
        return r.quality.score + math.min(nearestHours / 6, 1) * 0.45;
      }

      remaining.sort((a, b) {
        final order = score(b).compareTo(score(a));
        return order != 0 ? order : a.candidate.id.compareTo(b.candidate.id);
      });
      final next = remaining.removeAt(0);
      if (next.candidate.kind == MemoryKind.video && videos >= videoLimit) {
        continue;
      }
      if (selected.any(
        (s) => hashDistance(s.quality.hash, next.quality.hash) <= 5,
      )) {
        continue;
      }
      selected.add(next);
      if (next.candidate.kind == MemoryKind.video) videos++;
    }
    selected.sort((a, b) => a.candidate.takenAt.compareTo(b.candidate.takenAt));
    return selected;
  }
}

class SavedMemory {
  const SavedMemory({
    required this.id,
    required this.kind,
    required this.takenAt,
    required this.path,
  });
  final String id, path;
  final MemoryKind kind;
  final DateTime takenAt;
  Map<String, Object> toJson() => {
    'id': id,
    'kind': kind.name,
    'takenAt': takenAt.toUtc().toIso8601String(),
    'path': path,
  };
  factory SavedMemory.fromJson(Map<String, dynamic> json) => SavedMemory(
    id: json['id'] as String,
    kind: MemoryKind.values.byName(json['kind'] as String),
    takenAt: DateTime.parse(json['takenAt'] as String).toUtc(),
    path: json['path'] as String,
  );
}

// Local material preparation only. No network adapter is constructed here.
// A future AI adapter must separately gate consent, quotas, and production flags.
class ReplyMaterials {
  const ReplyMaterials({
    required this.originalLetter,
    required this.memories,
    required this.movementSampleCount,
    required this.includeMovement,
  });
  final String originalLetter;
  final List<SavedMemory> memories;
  final int movementSampleCount;
  final bool includeMovement;
}
