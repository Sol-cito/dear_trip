import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

import 'memory_models.dart';

ThumbnailQuality? analyzeThumbnail(Uint8List bytes) {
  if (bytes.length > 2 * 1024 * 1024) return null;
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  final small = img.copyResize(decoded, width: 32, height: 32);
  var mean = 0.0, gradient = 0.0;
  for (var y = 0; y < 31; y++) {
    for (var x = 0; x < 31; x++) {
      final v = img.getLuminance(small.getPixel(x, y));
      mean += v;
      gradient += (v - img.getLuminance(small.getPixel(x + 1, y))).abs();
      gradient += (v - img.getLuminance(small.getPixel(x, y + 1))).abs();
    }
  }
  mean /= 31 * 31;
  final exposure = 1 - (mean - 127.5).abs() / 127.5;
  final sharpness = math.min(gradient / (31 * 31 * 35), 1.0);
  final tiny = img.copyResize(decoded, width: 9, height: 8);
  // 63 bits keeps xor/popcount positive on the Dart VM.
  var hash = 0;
  for (var bit = 0; bit < 63; bit++) {
    final x = bit % 8, y = bit ~/ 8;
    if (img.getLuminance(tiny.getPixel(x, y)) >
        img.getLuminance(tiny.getPixel(x + 1, y))) {
      hash |= 1 << bit;
    }
  }
  return ThumbnailQuality(exposure * 0.45 + sharpness * 0.55, hash);
}

Uint8List? makePrivateDerivative(Uint8List bytes) {
  if (bytes.length > 8 * 1024 * 1024) return null;
  final decoded = img.decodeImage(bytes);
  if (decoded == null || decoded.width * decoded.height > 16000000) return null;
  final oriented = img.bakeOrientation(decoded);
  final resized = img.copyResize(
    oriented,
    width:
        oriented.width >= oriented.height
            ? math.min(oriented.width, 768)
            : null,
    height:
        oriented.height > oriented.width
            ? math.min(oriented.height, 768)
            : null,
  );
  // A fresh RGB buffer deliberately discards EXIF, GPS, ICC and filenames.
  final clean = img.Image(
    width: resized.width,
    height: resized.height,
    numChannels: 3,
  );
  img.fill(clean, color: img.ColorRgb8(255, 255, 255));
  img.compositeImage(clean, resized);
  for (final quality in [85, 70, 55, 40]) {
    final jpeg = img.encodeJpg(clean, quality: quality);
    if (jpeg.length <= 180 * 1024) return jpeg;
  }
  return null;
}
