import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/clock/app_clock.dart';
import '../../l10n/app_localizations.dart';
import 'data/trip_providers.dart';
import 'domain/opening_resolver.dart';
import '../memories/record_selection_wizard.dart';
import '../memories/reply_materials_review.dart';

class TripReplyFlowScreen extends ConsumerStatefulWidget {
  const TripReplyFlowScreen({
    required this.tripId,
    this.review = false,
    super.key,
  });
  final bool review;
  final String tripId;
  @override
  ConsumerState<TripReplyFlowScreen> createState() =>
      _TripReplyFlowScreenState();
}

class _TripReplyFlowScreenState extends ConsumerState<TripReplyFlowScreen> {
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
        if (!widget.review) {
          return RecordSelectionWizard(
            key: ValueKey(trip.id),
            trip: trip,
            onExit: () => context.go('/home'),
            onPrepared:
                () =>
                    context.go('/trip/${Uri.encodeComponent(trip.id)}/prepare'),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(trip.destination),
            leading: IconButton(
              tooltip: l.back,
              icon: const BackButtonIcon(),
              onPressed:
                  () => context.go(
                    widget.review
                        ? '/trip/${Uri.encodeComponent(widget.tripId)}/open'
                        : '/home',
                  ),
            ),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [ReplyMaterialsReview(tripId: trip.id)],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
