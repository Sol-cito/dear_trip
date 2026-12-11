import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/dear_trip_app.dart';
import 'features/memories/memory_providers.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final notice = await rootBundle.loadString(
      'assets/fonts/IBMPlexSansKR-OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(['IBM Plex Sans KR'], notice);
    yield LicenseEntryWithLineBreaks([
      'Nanum Pen Script',
    ], await rootBundle.loadString('assets/fonts/NanumPenScript-OFL.txt'));
    for (final (name, file) in [
      ('GeoNames', 'GeoNames-NOTICE.txt'),
      ('Unicode CLDR', 'Unicode-LICENSE.txt'),
    ]) {
      yield LicenseEntryWithLineBreaks([
        name,
      ], await rootBundle.loadString('assets/places/$file'));
    }
  });
  runApp(
    const ProviderScope(
      child: _MemoryMaintenance(
        child: DearTripApp(enableNotifications: true, enableMovement: true),
      ),
    ),
  );
}

// Start interrupted-file cleanup before any scan, without requesting permission
// or enumerating the gallery at launch.
class _MemoryMaintenance extends ConsumerWidget {
  const _MemoryMaintenance({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(memoryServiceProvider);
    return child;
  }
}
