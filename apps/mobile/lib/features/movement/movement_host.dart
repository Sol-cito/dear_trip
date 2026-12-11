import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'movement_providers.dart';

class MovementScope extends InheritedWidget {
  const MovementScope({required super.child, required this.enabled, super.key});
  final bool enabled;
  static bool enabledOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MovementScope>()?.enabled ??
      false;
  @override
  bool updateShouldNotify(MovementScope oldWidget) =>
      enabled != oldWidget.enabled;
}

class MovementHost extends ConsumerStatefulWidget {
  const MovementHost({required this.child, super.key});
  final Widget child;
  @override
  ConsumerState<MovementHost> createState() => _MovementHostState();
}

class _MovementHostState extends ConsumerState<MovementHost>
    with WidgetsBindingObserver {
  Timer? _timer;
  String? _locale;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context).toString();
    if (_locale == locale) return;
    _locale = locale;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref
            .read(movementCoordinatorProvider)
            .setMessages(AppLocalizations.of(context)!);
      }
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => ref.read(movementCoordinatorProvider).reconcile(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final coordinator = ref.read(movementCoordinatorProvider);
      coordinator.foreground =
          WidgetsBinding.instance.lifecycleState == null ||
          WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
      unawaited(coordinator.start(AppLocalizations.of(context)!));
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref
        .read(movementCoordinatorProvider)
        .setForeground(state == AppLifecycleState.resumed);
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
