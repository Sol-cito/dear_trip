import 'dart:async';
import 'dart:io';

import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/private_memory_files.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/features/memories/memory_models.dart';
import 'package:dear_trip/features/memories/memory_repository.dart';
import 'package:dear_trip/features/memories/memory_service.dart';
import 'package:dear_trip/features/memories/thumbnail_processor.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import 'support/gallery_fakes.dart';
import 'support/notification_fakes.dart';

void main() {
  late DearTripDatabase db;
  late TripRepository trips;
  late MemoryRepository repo;
  late PrivateMemoryFiles files;
  late MemoryService service;
  late Directory directory;
  late FakeGallery gallery;
  late TestClock clock;
  GalleryCandidate candidate(
    String id, {
    int day = 1,
    MemoryKind kind = MemoryKind.photo,
  }) => GalleryCandidate(
    id: id,
    kind: kind,
    takenAt: DateTime.utc(2027, 1, day, 12),
  );

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('dear-trip-memories');
    db = DearTripDatabase.forTesting(NativeDatabase.memory());
    files = PrivateMemoryFiles(root: () async => directory);
    trips = TripRepository(db, memoryFiles: files);
    repo = MemoryRepository(db);
    gallery = FakeGallery();
    clock = TestClock()..now = DateTime.utc(2027, 1, 4);
    await trips.save(
      TripRecordsCompanion.insert(
        id: 'trip',
        destination: 'Seoul',
        startDate: DateTime.utc(2027),
        endDate: DateTime.utc(2027, 1, 3),
        timezoneId: 'UTC',
        unlockAtUtc: clock.now.subtract(const Duration(hours: 1)),
        replyLocale: 'ko',
        letterBody: '  나의 소망\n🌊  ',
        status: 'awaiting_media',
        createdAtUtc: DateTime.utc(2026),
        updatedAtUtc: clock.now,
      ),
    );
    service = MemoryService(repo, gallery, files, clock);
    await service.ready;
  });
  tearDown(() async {
    await db.close();
    await directory.delete(recursive: true);
  });

  test(
    'movement use is chosen before preparation and survives text-only selection and restart',
    () async {
      await db
          .into(db.movementConsentRecords)
          .insert(
            MovementConsentRecordsCompanion.insert(
              tripId: 'trip',
              version: 1,
              acceptedAtUtc: DateTime.utc(2027),
            ),
          );
      await db
          .into(db.movementSampleRecords)
          .insert(
            MovementSampleRecordsCompanion.insert(
              tripId: 'trip',
              observedAtMillis: DateTime.utc(2027, 1, 2).millisecondsSinceEpoch,
              latitude: 37,
              longitude: 127,
              accuracyMeters: 30,
              simulated: false,
            ),
          );
      expect(await repo.watchAvailableMovement('trip').first, 1);
      await service.setIncludeMovement('trip', false);
      await service.textOnly('trip');
      var materials = await service.prepare('trip');
      expect(materials.includeMovement, isFalse);
      expect(materials.movementSampleCount, 0);
      expect(materials.originalLetter, '  나의 소망\n🌊  ');
      final resumed = MemoryService(repo, gallery, files, clock);
      await resumed.ready;
      expect((await repo.find('trip'))!.includeMovement, isFalse);
      await resumed.setIncludeMovement('trip', true);
      expect((await repo.find('trip'))!.preparedAtUtc, isNull);
      materials = await resumed.prepare('trip');
      expect(materials.includeMovement, isTrue);
      expect(materials.movementSampleCount, 1);
      await (db.update(db.movementConsentRecords)..where(
        (r) => r.tripId.equals('trip'),
      )).write(const MovementConsentRecordsCompanion(stopped: Value(true)));
      expect(await repo.watchAvailableMovement('trip').first, 0);
      expect((await resumed.prepare('trip')).movementSampleCount, 0);
      expect((await trips.findById('trip'))!.status, 'awaiting_media');
    },
  );

  test(
    'travel calendar dates include the final day across DST and clamp to now',
    () async {
      await (db.update(db.tripRecords)
        ..where((r) => r.id.equals('trip'))).write(
        TripRecordsCompanion(
          startDate: Value(DateTime.utc(2027, 3, 14)),
          endDate: Value(DateTime.utc(2027, 3, 14)),
          timezoneId: const Value('America/New_York'),
        ),
      );
      final trip = (await trips.findById('trip'))!;
      final window = MemoryWindow.forTrip(trip, DateTime.utc(2027, 3, 16));
      expect(window.end.difference(window.start), const Duration(hours: 23));
      expect(window.contains(window.start), isTrue);
      expect(window.contains(window.end), isFalse);
      final early = MemoryWindow.forTrip(
        trip,
        window.start.add(const Duration(hours: 2)),
      );
      expect(early.end.difference(early.start), const Duration(hours: 2));
    },
  );

  test(
    'denial never enumerates gallery, text path retains letter verbatim without granting AI consent',
    () async {
      gallery.permission = GalleryAccess.denied;
      expect(
        await service.scan('trip', requestPermission: true),
        GalleryAccess.denied,
      );
      expect(gallery.requests, 1);
      expect(gallery.queries, 0);
      expect(gallery.thumbs, 0);
      await service.textOnly('trip');
      final materials = await service.prepare('trip');
      expect(materials.originalLetter, '  나의 소망\n🌊  ');
      expect(materials.memories, isEmpty);
      expect(materials.movementSampleCount, 0);
      expect((await repo.find('trip'))!.preparedAtUtc!.toUtc(), clock.now);
      expect((await trips.findById('trip'))!.status, 'awaiting_media');
    },
  );

  test(
    'limited grant scans only accessible candidates in travel dates and persists private sanitized copies',
    () async {
      gallery.permission = GalleryAccess.limited;
      gallery.items = [
        candidate('one'),
        candidate('two', day: 2),
        candidate('outside', day: 7),
      ];
      await service.scan('trip', requestPermission: true);
      expect(gallery.requests, 0);
      final row = (await repo.find('trip'))!;
      final memories = MemoryRepository.decode(row);
      expect(row.access, 'limited');
      expect(memories.length, inInclusiveRange(1, 2));
      expect(
        memories.every((m) => gallery.window!.contains(m.takenAt)),
        isTrue,
      );
      for (final m in memories) {
        final bytes = await (await files.file(m.path)).readAsBytes();
        final decoded = img.decodeJpg(bytes)!;
        expect(decoded.width, lessThanOrEqualTo(768));
        expect(bytes.length, lessThanOrEqualTo(180 * 1024));
        expect(decoded.exif.imageIfd.values, isEmpty);
        expect(m.path.contains('outside'), isFalse);
      }
      expect(await db.select(db.memoryCleanupRecords).get(), isEmpty);
    },
  );

  test(
    'selection removes near duplicates and screenshots and respects video/count caps',
    () {
      final input = <RankedMemory>[];
      // Large hamming distances, deterministic unique hashes.
      for (var i = 0; i < 40; i++) {
        final photo = candidate(
          '$i',
          kind: i < 20 ? MemoryKind.video : MemoryKind.photo,
        );
        var hash = i + 1;
        for (var n = 0; n < 6; n++) {
          hash = ((hash * 1103515245 + 12345) & 0x7fffffffffffffff);
        }
        input.add(RankedMemory(photo, ThumbnailQuality(0.9, hash)));
      }
      input.add(RankedMemory(candidate('duplicate'), input.first.quality));
      input.add(
        RankedMemory(
          GalleryCandidate(
            id: 'screenshot',
            kind: MemoryKind.photo,
            takenAt: clock.now,
            screenshot: true,
          ),
          const ThumbnailQuality(1, 0x7777777777777777),
        ),
      );
      final selected = MemorySelector().select(input);
      expect(selected.length, MemorySelector.selectionLimit);
      expect(
        selected.where((r) => r.candidate.kind == MemoryKind.video).length,
        lessThanOrEqualTo(5),
      );
      expect(selected.any((r) => r.candidate.screenshot), isFalse);
      for (var i = 0; i < selected.length; i++) {
        for (var j = i + 1; j < selected.length; j++) {
          expect(
            MemorySelector.hashDistance(
              selected[i].quality.hash,
              selected[j].quality.hash,
            ),
            greaterThan(5),
          );
        }
      }
    },
  );

  test(
    'inaccessible assets produce an honest empty draft, never fabricated scenery',
    () async {
      gallery.items = [candidate('cloud')];
      gallery.unavailable.add('cloud');
      await service.scan('trip', requestPermission: false);
      final row = (await repo.find('trip'))!;
      expect(MemoryRepository.decode(row), isEmpty);
      expect(row.partial, isTrue);
      expect((await service.prepare('trip')).memories, isEmpty);
    },
  );

  test(
    'opening gate prevents gallery reads before unlock or for drafts',
    () async {
      await (db.update(db.tripRecords)
        ..where((r) => r.id.equals('trip'))).write(
        TripRecordsCompanion(
          unlockAtUtc: Value(clock.now.add(const Duration(seconds: 1))),
        ),
      );
      await expectLater(
        service.scan('trip', requestPermission: true),
        throwsStateError,
      );
      expect(gallery.queries, 0);
      expect(gallery.requests, 0);
    },
  );

  test(
    'deleting during a scan prevents commit and cleans partial files',
    () async {
      gallery.items = [candidate('one')];
      gallery.thumbnailGate = Completer<void>();
      final pending = service.scan('trip', requestPermission: false);
      await gallery.thumbnailStarted.future;
      await trips.delete('trip');
      gallery.thumbnailGate!.complete();
      await expectLater(pending, throwsStateError);
      expect(await repo.find('trip'), isNull);
      expect(await directory.list().toList(), isEmpty);
      expect(await db.select(db.memoryCleanupRecords).get(), isEmpty);
    },
  );

  test('cancelled/revoked scans cannot retain private derivatives', () async {
    gallery.items = [candidate('one')];
    gallery.revokeDuringThumbnail = true;
    await expectLater(
      service.scan('trip', requestPermission: false),
      throwsStateError,
    );
    expect(MemoryRepository.decode(await repo.find('trip')), isEmpty);
    expect(await directory.list().toList(), isEmpty);
    gallery.revokeDuringThumbnail = false;
    gallery.permission = GalleryAccess.full;
    gallery.thumbnailGate = Completer<void>();
    gallery.thumbnailStarted = Completer<void>();
    final pending = service.scan('trip', requestPermission: false);
    await gallery.thumbnailStarted.future;
    service.cancel('trip');
    gallery.thumbnailGate!.complete();
    await expectLater(pending, throwsA(isA<MemoryScanCancelled>()));
    expect(await directory.list().toList(), isEmpty);
  });

  test(
    'removing memories and deleting trip only delete app copies; prepared state resets',
    () async {
      gallery.items = [candidate('one'), candidate('two', day: 2)];
      await service.scan('trip', requestPermission: false);
      await service.prepare('trip');
      final first = MemoryRepository.decode(await repo.find('trip')).first;
      await service.remove('trip', first.id);
      expect(await (await files.file(first.path)).exists(), isFalse);
      expect((await repo.find('trip'))!.preparedAtUtc, isNull);
      await trips.delete('trip');
      expect(await repo.find('trip'), isNull);
      expect(await directory.list().toList(), isEmpty);
    },
  );

  test(
    'startup recovers abandoned writing batches and path traversal is rejected',
    () async {
      final token = await repo.begin('trip', clock.now);
      final path = '$token/11111111-1111-4111-8111-111111111111.jpg';
      await files.write(path, testPhoto());
      final recovered = MemoryService(repo, gallery, files, clock);
      await recovered.ready;
      expect(await (await files.file(path)).exists(), isFalse);
      await expectLater(
        files.delete('../dear_trip.sqlite'),
        throwsFormatException,
      );
    },
  );

  test(
    'derivative processing strips EXIF/GPS, bounds dimensions and fails on corrupt inputs',
    () {
      final original = img.Image(width: 1500, height: 800);
      original.exif.imageIfd.imageDescription = 'private original';
      original.exif.gpsIfd[1] = img.IfdValueAscii('N');
      final source = img.encodeJpg(original);
      final result = makePrivateDerivative(source)!;
      final clean = img.decodeJpg(result)!;
      expect(clean.width, 768);
      expect(clean.height, lessThanOrEqualTo(768));
      expect(clean.exif.imageIfd.imageDescription, isNull);
      expect(clean.exif.gpsIfd.values, isEmpty);
      expect(result.length, lessThanOrEqualTo(180 * 1024));
      expect(makePrivateDerivative(source.sublist(0, 10)), isNull);
    },
  );
}
