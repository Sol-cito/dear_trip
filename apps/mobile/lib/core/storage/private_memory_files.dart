import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

import 'dear_trip_database.dart';

class PrivateMemoryFiles {
  PrivateMemoryFiles({Future<Directory> Function()? root})
    : _root = root ?? _defaultRoot;
  final Future<Directory> Function() _root;
  static Future<Directory> _defaultRoot() async {
    // Documents is already excluded from backup by the native application.
    final documents = await getApplicationDocumentsDirectory();
    return Directory('${documents.path}/memories');
  }

  static final _safe = RegExp(r'^[a-f0-9-]{36}(/[a-f0-9-]{36}\.jpg)?$');
  Future<File> file(String relative) async {
    if (!_safe.hasMatch(relative) || !relative.endsWith('.jpg')) {
      throw const FormatException('invalid-private-memory-path');
    }
    return File('${(await _root()).path}/$relative');
  }

  Future<void> write(String relative, Uint8List bytes) async {
    final target = await file(relative);
    await target.parent.create(recursive: true);
    await target.writeAsBytes(bytes, flush: true);
  }

  Future<void> delete(String relative) async {
    if (!_safe.hasMatch(relative)) {
      throw const FormatException('invalid-private-memory-path');
    }
    final path = '${(await _root()).path}/$relative';
    if (relative.endsWith('.jpg')) {
      final target = File(path);
      if (await target.exists()) await target.delete();
    } else {
      final target = Directory(path);
      if (await target.exists()) await target.delete(recursive: true);
    }
  }
}

class MemoryCleanup {
  const MemoryCleanup(this.database, this.files);
  final DearTripDatabase database;
  final PrivateMemoryFiles files;

  Future<void> run({bool recoverInterrupted = false}) async {
    final query = database.select(database.memoryCleanupRecords);
    if (!recoverInterrupted) query.where((r) => r.state.equals('obsolete'));
    for (final row in await query.get()) {
      try {
        await files.delete(row.relativePath);
        await (database.delete(database.memoryCleanupRecords)
          ..where((r) => r.relativePath.equals(row.relativePath))).go();
      } catch (_) {
        // Keep the durable intent for the next foreground/startup retry.
      }
    }
  }
}
