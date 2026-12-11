import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:drift/drift.dart';
import '../../core/storage/dear_trip_database.dart';
import 'package:uuid/uuid.dart';

import '../../core/clock/app_clock.dart';
import '../../core/storage/private_memory_files.dart';
import 'gallery_adapter.dart';
import 'memory_models.dart';
import 'memory_repository.dart';
import 'thumbnail_processor.dart';

class MemoryService {
  MemoryService(this.repository, this.gallery, this.files, this.clock) {
    _ready = _recover();
  }
  final MemoryRepository repository;
  final GalleryAdapter gallery;
  final PrivateMemoryFiles files;
  final AppClock clock;
  late final Future<void> _ready;
  final _jobs = <String, Object>{};
  Future<void> get ready => _ready;
  Future<void> _recover() async {
    await MemoryCleanup(
      repository.database,
      files,
    ).run(recoverInterrupted: true);
    await repository.database
        .update(repository.database.memoryDraftRecords)
        .write(const MemoryDraftRecordsCompanion(pendingToken: Value(null)));
  }

  void cancel(String id) => _jobs.remove(id);
  Future<void> cleanup() => MemoryCleanup(repository.database, files).run();

  Future<GalleryAccess> scan(
    String id, {
    required bool requestPermission,
    void Function(int, int)? progress,
    void Function()? permissionResolved,
  }) async {
    final job = Object();
    _jobs[id] = job;
    void check() {
      if (_jobs[id] != job) throw MemoryScanCancelled();
    }

    String? token;
    try {
      await _ready;
      check();
      final trip = await repository.eligible(id, clock.nowUtc());
      var access = await gallery.access();
      check();
      if (requestPermission && !access.canRead) {
        access = await gallery.requestAccess();
      }
      check();
      permissionResolved?.call();
      if (!access.canRead) return access;
      token = await repository.begin(id, clock.nowUtc());
      check();
      final window = MemoryWindow.forTrip(trip, clock.nowUtc());
      final budget = Stopwatch()..start();
      final page = await gallery
          .candidates(window, cancelled: () => _jobs[id] != job)
          .timeout(const Duration(seconds: 30));
      check();
      final candidates =
          page.items
              .where((c) => window.contains(c.takenAt) && !c.screenshot)
              .take(MemorySelector.candidateLimit)
              .toList();
      final ranked = <RankedMemory>[];
      var failures = 0, examined = 0;
      for (final candidate in candidates) {
        check();
        if (budget.elapsed > const Duration(seconds: 60)) {
          failures++;
          break;
        }
        try {
          final bytes = await gallery
              .thumbnail(candidate, 192)
              .timeout(const Duration(seconds: 5));
          check();
          final quality =
              bytes == null ? null : await compute(analyzeThumbnail, bytes);
          if (quality == null) {
            failures++;
          } else {
            ranked.add(
              RankedMemory(
                candidate,
                ThumbnailQuality(
                  quality.score + (candidate.favorite ? 0.15 : 0),
                  quality.hash,
                ),
              ),
            );
          }
        } on MemoryScanCancelled {
          rethrow;
        } catch (_) {
          failures++;
        }
        examined++;
        progress?.call(examined, candidates.length);
      }
      final selected = MemorySelector().select(ranked);
      final saved = <SavedMemory>[];
      var totalBytes = 0;
      for (final item in selected) {
        check();
        if (budget.elapsed > const Duration(seconds: 60)) {
          failures++;
          break;
        }
        try {
          final bytes = await gallery
              .thumbnail(item.candidate, 768)
              .timeout(const Duration(seconds: 5));
          check();
          final jpeg =
              bytes == null
                  ? null
                  : await compute(makePrivateDerivative, bytes);
          check();
          if (jpeg == null || totalBytes + jpeg.length > 6 * 1024 * 1024) {
            failures++;
            continue;
          }
          final memoryId = const Uuid().v4();
          final path = '$token/$memoryId.jpg';
          await files.write(path, jpeg);
          check();
          totalBytes += jpeg.length;
          saved.add(
            SavedMemory(
              id: memoryId,
              kind: item.candidate.kind,
              takenAt: item.candidate.takenAt,
              path: path,
            ),
          );
        } on MemoryScanCancelled {
          rethrow;
        } catch (_) {
          failures++;
        }
      }
      check();
      // Permission may have changed while a native picker/settings screen was
      // visible. Fail closed; the user can rescan their newly allowed range.
      if (await gallery.access() != access) {
        throw StateError('gallery-access-changed');
      }
      check();
      await repository.commit(
        id,
        token,
        clock.nowUtc(),
        access,
        saved,
        examined: examined,
        available: page.available,
        partial: page.available > examined || failures > 0,
        isCurrent: () => _jobs[id] == job,
      );
      token = null;
      await cleanup();
      return access;
    } finally {
      if (_jobs[id] == job) _jobs.remove(id);
      if (token != null) {
        await repository.abort(id, token);
        await cleanup();
      }
      // Native thumbnail cache only; never delete user originals.
      try {
        await gallery.clearCache();
      } catch (_) {}
    }
  }

  Future<void> textOnly(String id) async {
    await _ready;
    cancel(id);
    final token = await repository.begin(id, clock.nowUtc());
    try {
      await repository.commit(
        id,
        token,
        clock.nowUtc(),
        GalleryAccess.none,
        [],
        examined: 0,
        available: 0,
        partial: false,
      );
    } catch (_) {
      await repository.abort(id, token);
      rethrow;
    } finally {
      await cleanup();
    }
  }

  Future<void> remove(String id, String memoryId) async {
    await _ready;
    cancel(id);
    await repository.remove(id, memoryId, clock.nowUtc());
    await cleanup();
  }

  Future<void> setIncludeMovement(String id, bool include) async {
    await _ready;
    cancel(id);
    await repository.setIncludeMovement(id, include, clock.nowUtc());
  }

  Future<ReplyMaterials> prepare(String id) async {
    await _ready;
    final row = await repository.find(id);
    // Missing/corrupted private derivatives require review/rescan, never silently
    // send a smaller selection than the one the traveler approved.
    var total = 0;
    for (final memory in MemoryRepository.decode(row)) {
      final file = await files.file(memory.path);
      final size = await file.length();
      if (size > 180 * 1024 || size == 0) {
        throw StateError('memory-unavailable');
      }
      total += size;
    }
    if (total > 6 * 1024 * 1024) throw StateError('memory-budget-exceeded');
    return repository.prepare(id, clock.nowUtc());
  }
}
