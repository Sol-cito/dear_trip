import 'dart:math' as math;
import 'dart:typed_data';

import 'package:photo_manager/photo_manager.dart';

import 'memory_models.dart';

abstract class GalleryAdapter {
  Future<GalleryAccess> access();
  Future<GalleryAccess> requestAccess();
  Future<void> manageAccess();
  Future<GalleryPage> candidates(
    MemoryWindow window, {
    bool Function()? cancelled,
  });
  Future<Uint8List?> thumbnail(GalleryCandidate candidate, int size);
  Future<void> clearCache();
}

class DeviceGalleryAdapter implements GalleryAdapter {
  static const _options = PermissionRequestOption(
    androidPermission: AndroidPermission(
      type: RequestType.common,
      mediaLocation: false,
    ),
  );
  GalleryAccess _map(PermissionState state) => switch (state) {
    PermissionState.authorized => GalleryAccess.full,
    PermissionState.limited => GalleryAccess.limited,
    PermissionState.restricted => GalleryAccess.restricted,
    PermissionState.denied => GalleryAccess.denied,
    PermissionState.notDetermined => GalleryAccess.none,
  };
  @override
  Future<GalleryAccess> access() async =>
      _map(await PhotoManager.getPermissionState(requestOption: _options));
  @override
  Future<GalleryAccess> requestAccess() async =>
      _map(await PhotoManager.requestPermissionExtend(requestOption: _options));
  @override
  Future<void> manageAccess() => PhotoManager.openSetting();
  @override
  Future<void> clearCache() => PhotoManager.clearFileCache();

  @override
  Future<GalleryPage> candidates(
    MemoryWindow window, {
    bool Function()? cancelled,
  }) async {
    if (!window.end.isAfter(window.start)) return const GalleryPage([], 0);
    if (!(await access()).canRead) {
      throw StateError('gallery-access-unavailable');
    }
    final paths = await PhotoManager.getAssetPathList(
      onlyAll: true,
      type: RequestType.common,
      filterOption: FilterOptionGroup(
        createTimeCond: DateTimeCond(min: window.start, max: window.end),
        orders: [
          const OrderOption(type: OrderOptionType.createDate, asc: true),
        ],
      ),
    );
    if (paths.isEmpty) return const GalleryPage([], 0);
    final album = paths.first;
    final total = await album.assetCountAsync;
    final assets = <AssetEntity>[];
    // Spread the inspection budget across the entire date range, including
    // large libraries. Never silently inspect only the newest 120 items.
    const chunkSize = 4;
    final chunks = math.min(30, (total / chunkSize).ceil());
    for (var i = 0; i < chunks; i++) {
      if (cancelled?.call() ?? false) throw MemoryScanCancelled();
      final start =
          chunks == 1
              ? 0
              : (i * math.max(total - chunkSize, 0) / (chunks - 1)).round();
      assets.addAll(
        await album.getAssetListRange(
          start: start,
          end: math.min(start + chunkSize, total),
        ),
      );
    }
    final unique = {for (final asset in assets) asset.id: asset};
    return GalleryPage([
      for (final asset in unique.values)
        if (window.contains(asset.createDateTime.toUtc()) &&
            (asset.type == AssetType.image || asset.type == AssetType.video))
          GalleryCandidate(
            id: asset.id,
            kind:
                asset.type == AssetType.video
                    ? MemoryKind.video
                    : MemoryKind.photo,
            takenAt: asset.createDateTime.toUtc(),
            favorite: asset.isFavorite,
            // PHAssetMediaSubtypePhotoScreenshot (iOS). Android's subtype is 0.
            screenshot: asset.subtype & (1 << 2) != 0,
          ),
    ], total);
  }

  @override
  Future<Uint8List?> thumbnail(GalleryCandidate candidate, int size) async {
    final asset = await AssetEntity.fromId(candidate.id);
    if (asset == null || !(await asset.isLocallyAvailable())) return null;
    // Do not read originals, audio, filenames, EXIF GPS, or whole videos.
    // Cloud-only items are skipped rather than triggering bulk downloads.
    return asset.thumbnailDataWithSize(ThumbnailSize(size, size), quality: 90);
  }
}
