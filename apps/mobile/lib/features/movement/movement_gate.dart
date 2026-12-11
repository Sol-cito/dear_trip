import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/dear_trip_theme.dart';
import '../../l10n/app_localizations.dart';
import '../trips/data/trip_providers.dart';
import 'movement_host.dart';
import 'movement_providers.dart';

class MovementGate extends ConsumerStatefulWidget {
  const MovementGate({required this.tripId, required this.child, super.key});
  final String tripId;
  final Widget child;
  @override
  ConsumerState<MovementGate> createState() => _MovementGateState();
}

class _MovementGateState extends ConsumerState<MovementGate>
    with WidgetsBindingObserver {
  bool _loading = true,
      _busy = false,
      _ready = false,
      _acknowledged = false,
      _localError = false,
      _askedForBackground = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && MovementScope.enabledOf(context)) _refresh();
    });
  }

  Future<void> _refresh() async {
    try {
      final coordinator = ref.read(movementCoordinatorProvider);
      final trip = await ref
          .read(tripRepositoryProvider)
          .findById(widget.tripId);
      if (!mounted) return;
      if (trip == null || trip.status != 'draft') {
        context.go('/home');
        return;
      }
      final access = await coordinator.check();
      if (_acknowledged && access?.ready == true) {
        await coordinator.consent(widget.tripId);
      }
      final consent = await ref
          .read(movementRepositoryProvider)
          .hasConsent(widget.tripId);
      if (mounted) {
        setState(() {
          _loading = false;
          _localError = false;
          _ready = access?.ready == true && consent;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _ready = false;
          _localError = true;
        });
      }
    }
  }

  Future<void> _allow() async {
    setState(() {
      _busy = true;
      _acknowledged = true;
    });
    try {
      final coordinator = ref.read(movementCoordinatorProvider);
      await coordinator.check();
      final access = coordinator.access;
      if (access?.servicesEnabled == false) {
        await coordinator.openSettings(locationServices: true);
      } else if (access?.permanentlyDenied == true ||
          (_askedForBackground &&
              access?.foreground == true &&
              access?.background != true)) {
        await coordinator.openSettings();
      } else {
        if (access?.foreground != true) await coordinator.requestForeground();
        if (coordinator.access?.foreground == true &&
            coordinator.access?.background != true) {
          _askedForBackground = true;
          await coordinator.requestBackground();
        }
      }
      if (mounted) await _refresh();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        !_busy &&
        MovementScope.enabledOf(context)) {
      _refresh();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!MovementScope.enabledOf(context)) return widget.child;
    final l = AppLocalizations.of(context)!;
    final coordinator = ref.watch(movementCoordinatorProvider);
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_ready && coordinator.access?.ready == true) return widget.child;
    return Scaffold(
      appBar: AppBar(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundColor: DearTripColors.wash,
                          child: Icon(
                            Icons.route_rounded,
                            size: 30,
                            color: DearTripColors.cobalt,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          l.movementConsentTitle,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l.movementConsentPurpose,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: DearTripColors.wash,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            children: [
                              _ConsentNote(
                                icon: Icons.phonelink_lock_outlined,
                                text: l.movementConsentStorage,
                              ),
                              const SizedBox(height: 16),
                              _ConsentNote(
                                icon: Icons.pause_circle_outline,
                                text: l.movementConsentLimits,
                              ),
                            ],
                          ),
                        ),
                        if (coordinator.access?.servicesEnabled == false) ...[
                          const SizedBox(height: 16),
                          Text(l.movementServicesOff),
                        ],
                        if (coordinator.access?.foreground == true &&
                            coordinator.access?.background == false) ...[
                          const SizedBox(height: 16),
                          Text(l.movementBackgroundNeeded),
                        ],
                        if (coordinator.hasError || _localError) ...[
                          const SizedBox(height: 16),
                          Text(
                            l.movementError,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 14, 24, 12),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: DearTripColors.line)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FilledButton(
                        onPressed: _busy ? null : _allow,
                        child: Text(
                          _busy
                              ? l.movementChecking
                              : (coordinator.access?.permanentlyDenied ==
                                          true ||
                                      coordinator.access?.servicesEnabled ==
                                          false ||
                                      (_askedForBackground &&
                                          coordinator.access?.background !=
                                              true)
                                  ? l.movementOpenSettings
                                  : l.movementAgree),
                        ),
                      ),
                      TextButton(
                        onPressed: _busy ? null : () => context.go('/home'),
                        child: Text(l.back),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConsentNote extends StatelessWidget {
  const _ConsentNote({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: 22, color: DearTripColors.cobalt),
      const SizedBox(width: 12),
      Expanded(
        child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ),
    ],
  );
}
