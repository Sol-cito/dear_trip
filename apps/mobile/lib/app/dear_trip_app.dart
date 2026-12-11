import '../features/movement/movement_host.dart';
import '../features/movement/movement_gate.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:dear_trip/l10n/app_localizations.dart';

import '../core/theme/dear_trip_theme.dart';
import '../features/collection/collection_screen.dart';
import '../features/onboarding/welcome_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/trips/trip_flow.dart';
import '../features/trips/trip_reply_flow_screen.dart';
import '../features/notifications/notification_host.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
    GoRoute(path: '/home', builder: (_, __) => const CollectionScreen()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
    GoRoute(
      path: '/trip/new',
      builder:
          (_, state) => TripDetailsScreen(
            fromHome: state.uri.queryParameters['from'] == 'home',
          ),
    ),
    GoRoute(
      path: '/trip/:id/write',
      builder:
          (_, state) => MovementGate(
            key: ValueKey(state.pathParameters['id']),
            tripId: state.pathParameters['id']!,
            child: LetterScreen(
              key: ValueKey(state.pathParameters['id']),
              tripId: state.pathParameters['id']!,
            ),
          ),
    ),
    GoRoute(
      path: '/trip/:id/open',
      builder:
          (_, state) => TripReplyFlowScreen(
            key: ValueKey(state.pathParameters['id']),
            tripId: state.pathParameters['id']!,
          ),
    ),
    GoRoute(
      path: '/trip/:id/prepare',
      builder:
          (_, state) => TripReplyFlowScreen(
            key: ValueKey('prepare-${state.pathParameters['id']}'),
            tripId: state.pathParameters['id']!,
            review: true,
          ),
    ),
    GoRoute(
      path: '/trip/:id/sealed',
      builder:
          (_, state) => SealedScreen(
            key: ValueKey(state.pathParameters['id']),
            tripId: state.pathParameters['id']!,
          ),
    ),
  ],
);

class DearTripApp extends StatelessWidget {
  const DearTripApp({
    this.enableNotifications = false,
    this.enableMovement = false,
    super.key,
  });
  final bool enableNotifications;
  final bool enableMovement;

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: (context) => AppLocalizations.of(context)!.appName,
    theme: DearTripTheme.light,
    builder:
        (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: DearTripColors.canvas,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
          child: MovementScope(
            enabled: enableMovement,
            child:
                enableMovement
                    ? MovementHost(child: _notificationChild(child!))
                    : _notificationChild(child!),
          ),
        ),
    routerConfig: appRouter,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
  );

  Widget _notificationChild(Widget child) =>
      enableNotifications
          ? NotificationHost(navigate: appRouter.go, child: child)
          : child;
}
