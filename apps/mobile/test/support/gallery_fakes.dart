import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:dear_trip/features/memories/gallery_adapter.dart';
import 'package:dear_trip/features/memories/memory_models.dart';
import 'package:image/image.dart' as img;

Uint8List testPhoto([int seed = 1]) {
  final photo = img.Image(width: 64, height: 48);
  final random = Random(seed);
  for (var y = 0; y < 48; y++) {
    for (var x = 0; x < 64; x++) {
      photo.setPixelRgb(
        x,
        y,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    }
  }
  return img.encodeJpg(photo);
}

class FakeGallery implements GalleryAdapter {
  GalleryAccess permission = GalleryAccess.full;
  GalleryAccess? grant;
  List<GalleryCandidate> items = [];
  int requests = 0, queries = 0, thumbs = 0, clearCalls = 0;
  Completer<void>? thumbnailGate;
  var thumbnailStarted = Completer<void>();
  bool revokeDuringThumbnail = false;
  final unavailable = <String>{};
  MemoryWindow? window;
  @override
  Future<GalleryAccess> access() async => permission;
  @override
  Future<GalleryAccess> requestAccess() async {
    requests++;
    return permission = grant ?? permission;
  }

  @override
  Future<void> manageAccess() async {}
  @override
  Future<GalleryPage> candidates(
    MemoryWindow range, {
    bool Function()? cancelled,
  }) async {
    queries++;
    window = range;
    return GalleryPage(items, items.length);
  }

  @override
  Future<Uint8List?> thumbnail(GalleryCandidate candidate, int size) async {
    thumbs++;
    if (!thumbnailStarted.isCompleted) thumbnailStarted.complete();
    await thumbnailGate?.future;
    if (revokeDuringThumbnail) permission = GalleryAccess.denied;
    if (unavailable.contains(candidate.id)) return null;
    return testPhoto(candidate.id.codeUnits.fold(0, (a, b) => a + b));
  }

  @override
  Future<void> clearCache() async {
    clearCalls++;
  }
}
