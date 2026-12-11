import '../movement/movement_controls.dart';
import '../movement/movement_host.dart';
import '../movement/movement_providers.dart';
import 'dart:async';

import '../notifications/notification_controls.dart';

import 'package:dear_trip/core/clock/app_clock.dart';
import 'package:dear_trip/core/storage/dear_trip_database.dart';
import 'package:dear_trip/core/storage/trip_repository.dart';
import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/features/trips/data/trip_providers.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' show Value;

import 'letter_postcard.dart';
import 'destination_picker.dart';
import 'domain/destination_catalogue.dart';
import 'domain/opening_countdown.dart';
import 'trip_stationery.dart';

String _date(BuildContext context, DateTime value) =>
    DateFormat.yMMMd(Localizations.localeOf(context).toString()).format(value);

class TripDetailsScreen extends ConsumerStatefulWidget {
  const TripDetailsScreen({this.fromHome = false, super.key});

  final bool fromHome;

  @override
  ConsumerState<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

enum _TripStep { destination, departure, returnDate }

class _TripDetailsScreenState extends ConsumerState<TripDetailsScreen> {
  TripDestination? destination;
  _TripStep step = _TripStep.destination;
  DateTime? start;
  DateTime? end;
  String? zone;
  String? error;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    _resolveTimezone();
  }

  Future<void> _resolveTimezone() async {
    final resolved = await ref.read(tripDatesProvider).deviceTimezone();
    if (mounted) setState(() => zone = resolved);
  }

  DateTime _today(DateTime now) {
    final local = ref.read(tripDatesProvider).localDate(now, zone ?? 'UTC');
    return DateTime(local.year, local.month, local.day);
  }

  void _showStep(_TripStep next, {String? message}) {
    FocusScope.of(context).unfocus();
    setState(() {
      step = next;
      error = message;
    });
  }

  void _back() {
    if (saving) return;
    switch (step) {
      case _TripStep.destination:
        context.go(widget.fromHome ? '/home' : '/welcome');
      case _TripStep.departure:
        _showStep(_TripStep.destination);
      case _TripStep.returnDate:
        _showStep(_TripStep.departure);
    }
  }

  Future<void> _continue() async {
    if (saving) return;
    final l = AppLocalizations.of(context)!;
    switch (step) {
      case _TripStep.destination:
        if (destination == null) {
          setState(() => error = l.destinationSelectionRequired);
          return;
        }
        _showStep(_TripStep.departure);
      case _TripStep.departure:
        if (start == null || zone == null) return;
        end ??= start;
        _showStep(_TripStep.returnDate);
      case _TripStep.returnDate:
        await _saveDraft(l);
    }
  }

  Future<void> _saveDraft(AppLocalizations l) async {
    final selectedDestination = destination;
    if (selectedDestination == null) return;
    final departure = start;
    final returnDate = end;
    final timezone = zone;
    if (departure == null || returnDate == null || timezone == null) return;

    final now = ref.read(clockProvider).nowUtc();
    if (departure.isBefore(_today(now))) {
      _showStep(_TripStep.departure, message: l.departureDateExpired);
      return;
    }
    DateTime unlock;
    try {
      unlock = ref
          .read(tripDatesProvider)
          .openingAtWritingTime(returnDate, now, timezone);
    } on FormatException {
      setState(() => error = l.returnDateUnavailable);
      return;
    }
    if (returnDate.isBefore(departure) || unlock.isBefore(now)) {
      setState(() => error = l.returnDateUnavailable);
      return;
    }

    setState(() {
      saving = true;
      error = null;
    });
    final id = const Uuid().v4();
    final locale = Localizations.localeOf(context).toLanguageTag();
    try {
      await ref
          .read(tripRepositoryProvider)
          .save(
            TripRecordsCompanion.insert(
              id: id,
              destination: selectedDestination.displayName,
              countryCode: Value(selectedDestination.country.code),
              countryName: Value(selectedDestination.countryName),
              cityGeonameId: Value(selectedDestination.city?.id),
              cityName: Value(selectedDestination.cityName),
              cityLatitude: Value(selectedDestination.city?.latitude),
              cityLongitude: Value(selectedDestination.city?.longitude),
              startDate: DateTime.utc(
                departure.year,
                departure.month,
                departure.day,
              ),
              endDate: DateTime.utc(
                returnDate.year,
                returnDate.month,
                returnDate.day,
              ),
              timezoneId: timezone,
              unlockAtUtc: unlock,
              replyLocale: locale,
              letterBody: '',
              status: 'draft',
              createdAtUtc: now,
              updatedAtUtc: now,
            ),
          );
      if (mounted) context.go('/trip/$id/write');
    } on TripLimitReached {
      if (mounted) {
        setState(() {
          saving = false;
          error = l.tripLimitReached(TripRepository.maxTrips);
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          saving = false;
          error = l.storageError;
        });
      }
    }
  }

  Widget _calendar(DateTime today) {
    final isDeparture = step == _TripStep.departure;
    final lastDate = DateUtils.addDaysToDate(today, 3650);
    final firstDate = !isDeparture && start!.isAfter(today) ? start! : today;
    final selected = isDeparture ? start : end;
    final initialDate =
        selected != null &&
                !selected.isBefore(firstDate) &&
                !selected.isAfter(lastDate)
            ? selected
            : null;
    // Calendar day fills paint as ink on their nearest Material.
    return Material(
      color: DearTripColors.paper,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: DearTripColors.line),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: CalendarDatePicker(
        initialDate: initialDate,
        currentDate: today,
        firstDate: firstDate,
        lastDate: lastDate,
        onDateChanged: (date) {
          if (saving) return;
          setState(() {
            if (isDeparture) {
              start = date;
              if (end != null && end!.isBefore(date)) end = null;
            } else {
              end = date;
            }
            error = null;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final trips = ref.watch(tripsProvider);
    if (!trips.hasValue ||
        trips.requireValue.length >= TripRepository.maxTrips) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l.newJourney),
          leading: IconButton(
            tooltip: l.back,
            icon: const BackButtonIcon(),
            onPressed: _back,
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: trips.when(
                    data:
                        (_) => Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l.tripLimitReached(TripRepository.maxTrips),
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 24),
                            FilledButton(
                              onPressed: () => context.go('/home'),
                              child: Text(l.myJourneys),
                            ),
                          ],
                        ),
                    loading: () => const CircularProgressIndicator(),
                    error: (_, __) => Text(l.storageError),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }
    final theme = Theme.of(context);
    final today = _today(ref.read(clockProvider).nowUtc());
    final canContinue =
        !saving &&
        switch (step) {
          _TripStep.destination => true,
          _TripStep.departure =>
            zone != null && start != null && !start!.isBefore(today),
          _TripStep.returnDate => zone != null && end != null,
        };
    final title = switch (step) {
      _TripStep.destination => l.whereGoing,
      _TripStep.departure => l.whenDeparting,
      _TripStep.returnDate => l.whenReturning,
    };

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.newJourney),
          leading: IconButton(
            tooltip: l.back,
            icon: const BackButtonIcon(),
            onPressed: saving ? null : _back,
          ),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.tripStep(step.index + 1),
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: DearTripColors.cobalt,
                            ),
                          ),
                        ),
                        for (final item in _TripStep.values)
                          Container(
                            width: 24,
                            height: 4,
                            margin: const EdgeInsetsDirectional.only(start: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color:
                                  item.index <= step.index
                                      ? DearTripColors.cobalt
                                      : DearTripColors.line,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration:
                          MediaQuery.disableAnimationsOf(context)
                              ? Duration.zero
                              : const Duration(milliseconds: 200),
                      layoutBuilder:
                          (current, _) => current ?? const SizedBox.shrink(),
                      child: SingleChildScrollView(
                        key: ValueKey(step),
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                title,
                                style: theme.textTheme.headlineLarge,
                              ),
                            ),
                            const SizedBox(height: 24),
                            if (step == _TripStep.destination)
                              PostcardPaper(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    StampedHeading(
                                      heading: Text(
                                        l.addressYourLetter,
                                        style: theme.textTheme.labelLarge
                                            ?.copyWith(
                                              color: DearTripColors.cobalt,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    DestinationPicker(
                                      initialValue: destination,
                                      onChanged:
                                          (value) => setState(() {
                                            destination = value;
                                            error = null;
                                          }),
                                    ),
                                  ],
                                ),
                              )
                            else ...[
                              _TripNote(
                                icon: Icons.place_outlined,
                                text: destination?.address ?? '',
                              ),
                              const SizedBox(height: 12),
                              _calendar(today),
                            ],
                            if (step == _TripStep.returnDate) ...[
                              const SizedBox(height: 14),
                              _TripNote(
                                icon: Icons.lock_outline,
                                text: l.automaticOpeningNote,
                              ),
                            ],
                            if (error != null) ...[
                              const SizedBox(height: 12),
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  error!,
                                  style: TextStyle(
                                    color: theme.colorScheme.error,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
                    child: FilledButton(
                      onPressed: canContinue ? _continue : null,
                      child: Text(
                        step == _TripStep.returnDate
                            ? l.continueToLetter
                            : l.nextStep,
                      ),
                    ),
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

class LetterScreen extends ConsumerStatefulWidget {
  const LetterScreen({required this.tripId, super.key});
  final String tripId;
  @override
  ConsumerState<LetterScreen> createState() => _LetterScreenState();
}

class _LetterScreenState extends ConsumerState<LetterScreen>
    with WidgetsBindingObserver {
  static const _letterLimit = 100;

  final body = TextEditingController();
  TripRecord? trip;
  Timer? debounce;
  bool loading = true;
  bool sealing = false;
  bool editingLongDraft = false;
  String? error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  Future<void> _load() async {
    final found = await ref
        .read(tripRepositoryProvider)
        .findById(widget.tripId);
    if (!mounted) return;
    if (found == null || found.status != 'draft') {
      context.go('/home');
      return;
    }
    body.text = found.letterBody;
    body.addListener(_changed);
    setState(() {
      trip = found;
      editingLongDraft = body.text.characters.length > _letterLimit;
      loading = false;
    });
  }

  void _changed() {
    debounce?.cancel();
    setState(() {
      if (body.value.composing.isCollapsed &&
          body.text.characters.length <= _letterLimit) {
        editingLongDraft = false;
      }
    });
    debounce = Timer(const Duration(milliseconds: 300), _save);
  }

  Future<void> _save() async {
    final current = trip;
    if (current == null || sealing) return;
    try {
      await ref
          .read(tripRepositoryProvider)
          .updateDraftLetter(
            current.id,
            body.text,
            ref.read(clockProvider).nowUtc(),
          );
    } catch (_) {
      if (mounted) {
        setState(() => error = AppLocalizations.of(context)!.storageError);
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _save();
  }

  @override
  void dispose() {
    debounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    body.dispose();
    super.dispose();
  }

  Future<void> _seal() async {
    if (MovementScope.enabledOf(context)) {
      final coordinator = ref.read(movementCoordinatorProvider);
      final access = await coordinator.check();
      final consent = await ref
          .read(movementRepositoryProvider)
          .hasConsent(widget.tripId);
      if (!mounted) return;
      if (access?.ready != true || !consent) {
        context.go('/trip/${Uri.encodeComponent(widget.tripId)}/write');
        return;
      }
    }
    final l = AppLocalizations.of(context)!;
    final count = body.text.characters.length;
    if (count > _letterLimit || body.text.trim().isEmpty) {
      setState(() => error = l.letterError(_letterLimit));
      return;
    }
    FocusScope.of(context).unfocus();
    debounce?.cancel();
    await _save();
    if (!mounted) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            scrollable: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: DearTripColors.line),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.mark_email_unread_outlined,
                  color: DearTripColors.cobalt,
                  size: 30,
                ),
                const SizedBox(height: 14),
                Text(
                  l.sealConfirmTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            content: Text(l.sealConfirmBody),
            actionsAlignment: MainAxisAlignment.end,
            actionsOverflowAlignment: OverflowBarAlignment.end,
            actionsOverflowButtonSpacing: 8,
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
                child: Text(l.back),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
                child: Text(l.sealMyLetter),
              ),
            ],
          ),
    );
    if (confirm != true || !mounted) return;
    setState(() => sealing = true);
    try {
      if (MovementScope.enabledOf(context)) {
        final access = await ref.read(movementCoordinatorProvider).check();
        if (!mounted) return;
        if (access?.ready != true) {
          setState(() => sealing = false);
          return;
        }
      }
      final now = ref.read(clockProvider).nowUtc();
      final unlock = ref
          .read(letterOpeningScheduleProvider)
          .atSeal(
            trip!.endDate.toUtc(),
            now,
            trip!.timezoneId,
            testInFiveMinutes: ref.read(fiveMinuteOpeningTestProvider),
          );
      if (unlock.isBefore(now)) {
        setState(() {
          sealing = false;
          error = l.futureTripError;
        });
        return;
      }
      final sealed = await ref
          .read(tripRepositoryProvider)
          .sealDraft(
            widget.tripId,
            body.text,
            now,
            unlockAtUtc: unlock,
            requireMovementConsent: MovementScope.enabledOf(context),
          );
      if (mounted) {
        if (sealed) {
          if (MovementScope.enabledOf(context)) {
            await ref.read(movementCoordinatorProvider).reconcile();
          }
          if (!mounted) return;
          await offerOpeningNotifications(context, ref);
          if (!mounted) return;
          context.go('/trip/${widget.tripId}/sealed');
        } else {
          setState(() {
            sealing = false;
            error = l.tripUnavailable;
          });
        }
      }
    } on FormatException {
      if (mounted) {
        setState(() {
          sealing = false;
          error = l.returnDateUnavailable;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          sealing = false;
          error = l.storageError;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l.writeLetter),
        leading: IconButton(
          tooltip: l.back,
          icon: const Icon(Icons.arrow_back),
          onPressed: () async {
            await _save();
            if (context.mounted) context.go('/home');
          },
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Leave room for composing when the keyboard fills a short screen.
                final pinAction =
                    constraints.maxHeight >
                    200 + MediaQuery.textScalerOf(context).scale(54);
                final action = FilledButton(
                  onPressed: sealing ? null : _seal,
                  child: Text(l.sealMyLetter),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: CustomScrollView(
                        slivers: [
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                            sliver: SliverFillRemaining(
                              hasScrollBody: false,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Semantics(
                                    header: true,
                                    child: Text(
                                      l.beforeWeMeet,
                                      style:
                                          Theme.of(
                                            context,
                                          ).textTheme.headlineLarge,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Expanded(
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        minHeight: 320,
                                      ),
                                      child: LetterPostcard(
                                        destination: trip!.destination,
                                        controller: body,
                                        maxLength: _letterLimit,
                                        editingLongDraft: editingLongDraft,
                                        enabled: !sealing,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  _TripNote(
                                    icon: Icons.lock_outline,
                                    text: l.sealWarning,
                                  ),
                                  if (error != null)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Semantics(
                                        liveRegion: true,
                                        child: Text(
                                          error!,
                                          style: TextStyle(
                                            color:
                                                Theme.of(
                                                  context,
                                                ).colorScheme.error,
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (!pinAction) ...[
                                    const SizedBox(height: 16),
                                    action,
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (pinAction)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                        child: action,
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class SealedScreen extends ConsumerStatefulWidget {
  const SealedScreen({required this.tripId, super.key});
  final String tripId;
  @override
  ConsumerState<SealedScreen> createState() => _SealedScreenState();
}

class _SealedScreenState extends ConsumerState<SealedScreen>
    with WidgetsBindingObserver {
  Timer? timer;
  bool get _foreground =>
      WidgetsBinding.instance.lifecycleState == null ||
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;

  void _startTimer() {
    timer?.cancel();
    if (!_foreground) return;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _foreground) setState(() {});
    });
  }

  late final Future<TripRecord?> tripFuture;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    timer?.cancel();
    if (state == AppLifecycleState.resumed && mounted) {
      _startTimer();
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    tripFuture = ref.read(tripRepositoryProvider).findById(widget.tripId);
    WidgetsBinding.instance.addObserver(this);
    _startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return FutureBuilder<TripRecord?>(
      future: tripFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData &&
            snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final trip = snapshot.data;
        if (trip == null || trip.status == 'draft') {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(l.tripUnavailable)),
          );
        }
        final now = ref.read(clockProvider).nowUtc();
        if (!trip.unlockAtUtc.isAfter(now) && _foreground) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _foreground) {
              context.go('/trip/${Uri.encodeComponent(widget.tripId)}/open');
            }
          });
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final days = ref
            .read(tripDatesProvider)
            .calendarDaysUntil(now, trip.unlockAtUtc, trip.timezoneId);
        final countdown = OpeningCountdown(now, trip.unlockAtUtc);
        final numbers = NumberFormat(
          '00',
          Localizations.localeOf(context).toString(),
        );
        final countdownParts = [
          l.countdownHours(numbers.format(countdown.hours)),
          l.countdownMinutes(numbers.format(countdown.minutes)),
          l.countdownSeconds(numbers.format(countdown.seconds)),
        ];
        final localUnlock = ref
            .read(tripDatesProvider)
            .localDate(trip.unlockAtUtc, trip.timezoneId);
        final openingTime = DateFormat.jm(
          Localizations.localeOf(context).toString(),
        ).format(localUnlock);
        final theme = Theme.of(context);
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
                constraints: const BoxConstraints(maxWidth: 520),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l.sealedTo(trip.destination),
                        style: theme.textTheme.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Semantics(
                      label: l.sealedLetter,
                      image: true,
                      child: const SealedEnvelopeArt(),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      l.untilReplyOpens,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: DearTripColors.muted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (days > 0) ...[
                      Text(
                        l.daysUntil(days),
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                    ],
                    Semantics(
                      label: countdownParts.join(' '),
                      excludeSemantics: true,
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          for (final part in countdownParts)
                            Text(
                              part,
                              style: theme.textTheme.headlineLarge?.copyWith(
                                color: DearTripColors.cobalt,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(height: 1, color: DearTripColors.line),
                    const SizedBox(height: 16),
                    _TripNote(
                      icon: Icons.calendar_today_outlined,
                      text:
                          '${_date(context, trip.startDate.toUtc())} – ${_date(context, trip.endDate.toUtc())}',
                    ),
                    const SizedBox(height: 12),
                    _TripNote(
                      icon: Icons.mark_email_read_outlined,
                      text: l.openingPreview(
                        '${_date(context, localUnlock)} · $openingTime',
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1, color: DearTripColors.line),
                    const SizedBox(height: 20),
                    NotificationControls(tripId: widget.tripId),
                    MovementControls(tripId: widget.tripId),
                    const SizedBox(height: 20),
                    Text(
                      l.letterTuckedAway,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: DearTripColors.muted,
                      ),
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

class _TripNote extends StatelessWidget {
  const _TripNote({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Icon(icon, size: 18, color: DearTripColors.cobalt),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          text,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: DearTripColors.muted),
        ),
      ),
    ],
  );
}
