import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/core/theme/travel_postage.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final trips = ref.watch(tripsProvider);
    final type = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.appName),
        leading: IconButton(
          tooltip: l.back,
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/welcome'),
        ),
        actions: [
          IconButton(
            onPressed: () => context.go('/settings'),
            icon: const Icon(Icons.settings_outlined),
            tooltip: l.settings,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                  sliver: SliverToBoxAdapter(
                    child: Semantics(
                      header: true,
                      child: Text(l.myJourneys, style: type.headlineLarge),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  sliver: trips.when(
                    data:
                        (items) =>
                            items.isEmpty
                                ? SliverToBoxAdapter(
                                  child: _EmptyCollection(
                                    message: l.emptyCollection,
                                  ),
                                )
                                : SliverList.separated(
                                  itemCount: items.length,
                                  separatorBuilder:
                                      (_, __) => const SizedBox(height: 14),
                                  itemBuilder:
                                      (_, index) => _JourneyCard(
                                        trip: items[index],
                                        nowUtc:
                                            ref.read(clockProvider).nowUtc(),
                                      ),
                                ),
                    loading:
                        () => const SliverToBoxAdapter(
                          child: Center(child: CircularProgressIndicator()),
                        ),
                    error:
                        (_, __) =>
                            SliverToBoxAdapter(child: Text(l.storageError)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Align(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (trips.hasValue) ...[
                    Text(
                      trips.requireValue.length >= TripRepository.maxTrips
                          ? l.tripLimitReached(TripRepository.maxTrips)
                          : l.tripSlotsUsed(
                            trips.requireValue.length,
                            TripRepository.maxTrips,
                          ),
                      style: type.bodySmall,
                    ),
                    const SizedBox(height: 8),
                  ],
                  FilledButton.icon(
                    onPressed:
                        trips.hasValue &&
                                trips.requireValue.length <
                                    TripRepository.maxTrips
                            ? () => context.go('/trip/new?from=home')
                            : null,
                    icon: const Icon(Icons.add, size: 20),
                    label: Text(l.newJourney),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  const _JourneyCard({required this.trip, required this.nowUtc});

  final TripRecord trip;
  final DateTime nowUtc;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final type = Theme.of(context).textTheme;
    final sealed = trip.status == 'sealed';
    final status =
        sealed
            ? (trip.unlockAtUtc.isAfter(nowUtc) ? l.sealedLetter : l.openingDay)
            : l.draftLetter;
    final dates = DateFormat.yMMMd(Localizations.localeOf(context).toString());
    final start = dates.format(trip.startDate.toUtc());
    final end = dates.format(trip.endDate.toUtc());
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: const BorderSide(color: DearTripColors.line),
    );
    return Material(
      color: DearTripColors.paper,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        customBorder: shape,
        onTap:
            () => context.go('/trip/${trip.id}/${sealed ? 'sealed' : 'write'}'),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 20, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color:
                            sealed ? DearTripColors.mint : DearTripColors.wash,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: Text(
                          status,
                          style: type.labelMedium?.copyWith(
                            color:
                                sealed
                                    ? DearTripColors.ink
                                    : DearTripColors.cobalt,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ExcludeSemantics(
                    child:
                        sealed
                            ? Transform.rotate(
                              angle: .08,
                              child: const TravelPostage(width: 50),
                            )
                            : const CircleAvatar(
                              radius: 20,
                              backgroundColor: DearTripColors.wash,
                              child: Icon(
                                Icons.edit_outlined,
                                size: 21,
                                color: DearTripColors.cobalt,
                              ),
                            ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(trip.destination, style: type.headlineMedium),
              const SizedBox(height: 18),
              const Divider(height: 1, color: DearTripColors.line),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      start == end ? start : '$start – $end',
                      style: type.bodyMedium?.copyWith(
                        color: DearTripColors.muted,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 19,
                    color: DearTripColors.cobalt,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCollection extends StatelessWidget {
  const _EmptyCollection({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: DearTripColors.sky,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        child: Column(
          children: [
            ExcludeSemantics(
              child: SizedBox(
                height: 170,
                width: double.infinity,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(
                    width: 250,
                    height: 162,
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: CustomPaint(painter: _PostcardStackPainter()),
                        ),
                        Positioned(
                          top: 58,
                          left: 167,
                          child: Transform.rotate(
                            angle: .105,
                            child: const TravelPostage(width: 35),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _PostcardStackPainter extends CustomPainter {
  const _PostcardStackPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final shape = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-77, -47, 154, 94),
      const Radius.circular(9),
    );
    final paint = Paint();
    canvas.save();
    canvas.translate(106, 72);
    canvas.rotate(-.28);
    canvas.drawRRect(shape, paint..color = DearTripColors.cobalt);
    canvas.clipRRect(shape);
    for (int i = 0; i < 6; i++) {
      final x = -95.0 + i * 32;
      canvas.drawCircle(Offset(x, -47), 9, paint..color = DearTripColors.mint);
    }
    canvas.restore();

    canvas.save();
    canvas.translate(132, 78);
    canvas.rotate(-.08);
    canvas.drawRRect(shape, paint..color = DearTripColors.mint);
    canvas.restore();

    canvas.save();
    canvas.translate(142, 100);
    canvas.rotate(.105);
    canvas.drawRRect(shape, paint..color = DearTripColors.paper);
    canvas.drawRRect(
      shape,
      Paint()
        ..color = DearTripColors.line
        ..style = PaintingStyle.stroke,
    );
    final addressLine =
        Paint()
          ..color = DearTripColors.cobalt
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      const Offset(5, -30),
      const Offset(5, 30),
      Paint()..color = DearTripColors.line,
    );
    for (int i = 0; i < 3; i++) {
      final y = 6.0 + i * 8;
      canvas.drawLine(Offset(17, y), Offset(58, y), addressLine);
    }
    final heart =
        Path()
          ..moveTo(-36, 12)
          ..cubicTo(-62, -7, -49, -23, -36, -10)
          ..cubicTo(-24, -23, -10, -7, -36, 12)
          ..close();
    canvas.drawPath(heart, paint..color = DearTripColors.tangerine);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PostcardStackPainter oldDelegate) => false;
}
