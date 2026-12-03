import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dear_trip/l10n/app_localizations.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
        leading: IconButton(
          onPressed: () => context.go('/home'),
          icon: const Icon(Icons.arrow_back),
          tooltip: l10n.back,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.setupOnly),
          const SizedBox(height: 24),
          Text(l10n.localFirstNotice),
        ],
      ),
    );
  }
}
