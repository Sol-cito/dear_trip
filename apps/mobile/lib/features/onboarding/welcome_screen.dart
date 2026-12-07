import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'welcome_postcard.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final size = MediaQuery.sizeOf(context);
    final margin = size.width < 380 ? 18.0 : 22.0;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: EdgeInsets.fromLTRB(margin, 10, margin, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        const SliverToBoxAdapter(child: _Masthead()),
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _WelcomeMessage(
                                  message: l10n.tagline,
                                  width:
                                      size.width.clamp(0.0, 600.0) - 2 * margin,
                                ),
                                const SizedBox(height: 26),
                                const WelcomePostcard(),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () => context.go('/trip/new'),
                    child: Row(
                      children: [
                        Expanded(child: Text(l10n.writeFirstLetter)),
                        const SizedBox(width: 12),
                        const Icon(Icons.arrow_forward_rounded, size: 22),
                      ],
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

class _Masthead extends StatelessWidget {
  const _Masthead();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      runSpacing: 6,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.rotate(
              angle: -.1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: DearTripColors.cobalt,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: Transform.rotate(
                    angle: -.48,
                    child: const Icon(
                      Icons.send_rounded,
                      color: DearTripColors.paper,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 9),
            Flexible(
              child: Text(
                l10n.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 25,
                  letterSpacing: -1.3,
                ),
              ),
            ),
          ],
        ),
        TextButton.icon(
          onPressed: () => context.go('/home'),
          style: TextButton.styleFrom(
            foregroundColor: DearTripColors.ink,
            backgroundColor: DearTripColors.wash,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            shape: const StadiumBorder(),
          ),
          icon: const Icon(Icons.bookmarks_outlined, size: 17),
          label: Text(l10n.myJourneys),
        ),
      ],
    );
  }
}

class _WelcomeMessage extends StatelessWidget {
  const _WelcomeMessage({required this.message, required this.width});
  final String message;
  final double width;

  @override
  Widget build(BuildContext context) {
    final secondLine = message.indexOf('\n') + 1;
    final size = (width * .098).clamp(27.0, 46.0);
    final style = Theme.of(context).textTheme.headlineLarge?.copyWith(
      fontSize: size,
      height: 1.28,
      letterSpacing: -1.3,
    );
    return Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: message.substring(0, secondLine)),
            TextSpan(
              text: message.substring(secondLine),
              style: const TextStyle(color: DearTripColors.cobalt),
            ),
          ],
        ),
        style: style,
      ),
    );
  }
}
