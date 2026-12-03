import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dear_trip/l10n/app_localizations.dart';

import '../core/theme/dear_trip_theme.dart';
import '../features/collection/collection_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/settings/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
    GoRoute(path: '/home', builder: (_, __) => const CollectionScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  ],
);

class DearTripApp extends StatelessWidget {
  const DearTripApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,
    theme: DearTripTheme.light,
    routerConfig: appRouter,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
  );
}
