import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import 'notification_providers.dart';
import 'notification_scheduler.dart';

class NotificationHost extends ConsumerStatefulWidget {
  const NotificationHost({
    required this.child,
    required this.navigate,
    super.key,
  });
  final Widget child;
  final void Function(String path) navigate;
  @override
  ConsumerState<NotificationHost> createState() => _NotificationHostState();
}

class _NotificationHostState extends ConsumerState<NotificationHost>
    with WidgetsBindingObserver {
  Timer? _timer;
  String? _locale;
  String? _pendingPath;
  bool _navigationScheduled = false;

  void _onNotificationTap(String? payload) {
    final id = notificationTripId(payload);
    _pendingPath =
        id == null ? '/home' : '/trip/${Uri.encodeComponent(id)}/open';
    _openPendingNotification();
  }

  void _openPendingNotification() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (!mounted ||
        _pendingPath == null ||
        _navigationScheduled ||
        (lifecycle != null && lifecycle != AppLifecycleState.resumed)) {
      return;
    }
    _navigationScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigationScheduled = false;
      if (!mounted) return;
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (lifecycle != null && lifecycle != AppLifecycleState.resumed) return;
      final path = _pendingPath;
      _pendingPath = null;
      if (path != null) widget.navigate(path);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      unawaited(ref.read(notificationCoordinatorProvider).reconcile());
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(
        ref
            .read(notificationCoordinatorProvider)
            .start(AppLocalizations.of(context)!, _onNotificationTap),
      );
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context).toString();
    if (_locale != locale) {
      _locale = locale;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref
              .read(notificationCoordinatorProvider)
              .setMessages(AppLocalizations.of(context)!);
        }
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _openPendingNotification();
      unawaited(ref.read(notificationCoordinatorProvider).reconcile());
    }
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
