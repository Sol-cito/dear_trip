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
  void _onNotificationTap(String? payload) {
    if (!mounted) return;
    final id = notificationTripId(payload);
    widget.navigate(
      id == null ? '/home' : '/trip/${Uri.encodeComponent(id)}/open',
    );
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
