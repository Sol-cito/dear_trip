import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dear_trip/l10n/app_localizations.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              const Icon(Icons.mail_outline, size: 104),
              const SizedBox(height: 32),
              Text(
                l10n.appName,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),
              Text(l10n.tagline, textAlign: TextAlign.center),
              const Spacer(),
              FilledButton(
                onPressed: () => context.go('/home'),
                child: Text(l10n.exploreApp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
