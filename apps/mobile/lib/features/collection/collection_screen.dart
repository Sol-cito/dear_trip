import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dear_trip/l10n/app_localizations.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            onPressed: () => context.go('/settings'),
            icon: const Icon(Icons.settings_outlined),
            tooltip: l10n.settings,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.myJourneys,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const Spacer(),
              Text(l10n.emptyCollection, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Text(l10n.setupOnly, textAlign: TextAlign.center),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
