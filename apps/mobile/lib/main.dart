import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/dear_trip_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final notice = await rootBundle.loadString(
      'assets/fonts/IBMPlexSansKR-OFL.txt',
    );
    yield LicenseEntryWithLineBreaks(['IBM Plex Sans KR'], notice);
  });
  runApp(const ProviderScope(child: DearTripApp()));
}
