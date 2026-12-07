import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/clock/app_clock.dart';
import '../../core/theme/dear_trip_theme.dart';
import '../../l10n/app_localizations.dart';
import 'data/trip_providers.dart';
import 'domain/opening_resolver.dart';
import 'trip_stationery.dart';

class OpenedLetterScreen extends ConsumerStatefulWidget {
  const OpenedLetterScreen({required this.tripId, super.key});
  final String tripId;
  @override
  ConsumerState<OpenedLetterScreen> createState() => _OpenedLetterScreenState();
}

class _OpenedLetterScreenState extends ConsumerState<OpenedLetterScreen> {
  late Future<OpeningResolution> _resolution;
  @override
  void initState() {
    super.initState();
    _resolution = _load();
  }

  Future<OpeningResolution> _load() => OpeningResolver(
    ref.read(tripRepositoryProvider),
    ref.read(clockProvider),
  ).resolve(widget.tripId);

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return FutureBuilder<OpeningResolution>(
      future: _resolution,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(
              leading: BackButton(onPressed: () => context.go('/home')),
            ),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.storageError),
                  TextButton(
                    onPressed: () => setState(() => _resolution = _load()),
                    child: Text(l.notificationRetry),
                  ),
                ],
              ),
            ),
          );
        }
        final result = snapshot.data;
        if (result == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final path = switch (result.destination) {
          OpeningDestination.collection => '/home',
          OpeningDestination.draft =>
            '/trip/${Uri.encodeComponent(widget.tripId)}/write',
          OpeningDestination.sealed =>
            '/trip/${Uri.encodeComponent(widget.tripId)}/sealed',
          OpeningDestination.opened => null,
        };
        if (path != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) context.go(path);
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final trip = result.trip!;
        return Scaffold(
          appBar: AppBar(
            title: Text(l.myJourneys),
            leading: IconButton(
              tooltip: l.back,
              icon: const BackButtonIcon(),
              onPressed: () => context.go('/home'),
            ),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text(
                      l.openedLetter,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 24),
                    PostcardPaper(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          StampedHeading(
                            heading: Text(
                              l.dearDestination(trip.destination),
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                          ),
                          const SizedBox(height: 28),
                          SelectableText(
                            trip.letterBody,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge?.copyWith(
                              fontFamily: 'Nanum Pen Script',
                              fontFamilyFallback: const [
                                DearTripTheme.bodyFamily,
                              ],
                              fontSize: 26,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 80),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l.openedLetterNext,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
