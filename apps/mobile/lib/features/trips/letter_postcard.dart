import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'trip_stationery.dart';

class LetterPostcard extends StatelessWidget {
  const LetterPostcard({
    required this.destination,
    required this.controller,
    required this.maxLength,
    required this.editingLongDraft,
    required this.enabled,
    super.key,
  });

  final String destination;
  final TextEditingController controller;
  final int maxLength;
  final bool editingLongDraft;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final count = controller.text.characters.length;
    final writingStyle = theme.textTheme.bodyLarge!.copyWith(
      fontFamily: 'Nanum Pen Script',
      fontFamilyFallback: const [DearTripTheme.bodyFamily],
      fontSize: 26,
      fontWeight: FontWeight.w400,
      height: 1.5,
      letterSpacing: 0,
    );
    final lineMeasure = TextPainter(
      text: TextSpan(text: ' ', style: writingStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    final lineHeight = lineMeasure.preferredLineHeight;
    lineMeasure.dispose();

    return PostcardPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StampedHeading(
            heading: Text(
              l.dearDestination(destination),
              style: theme.textTheme.headlineSmall?.copyWith(
                color: DearTripColors.ink,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: CustomPaint(
              painter: _WritingLines(lineHeight),
              child: Semantics(
                label: l.letterBodyLabel,
                child: TextField(
                  controller: controller,
                  enabled: enabled,
                  expands: true,
                  maxLines: null,
                  maxLength: maxLength,
                  maxLengthEnforcement:
                      editingLongDraft
                          ? MaxLengthEnforcement.none
                          : MaxLengthEnforcement.truncateAfterCompositionEnds,
                  textCapitalization: TextCapitalization.sentences,
                  keyboardType: TextInputType.multiline,
                  style: writingStyle,
                  decoration: InputDecoration.collapsed(
                    hintText: l.letterPlaceholder,
                    hintMaxLines: 4,
                    hintStyle: writingStyle.copyWith(
                      color: DearTripColors.muted,
                    ),
                  ).copyWith(counterText: ''),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              l.characterCount(count, maxLength),
              style: theme.textTheme.labelMedium?.copyWith(
                color:
                    count > maxLength
                        ? theme.colorScheme.error
                        : DearTripColors.muted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WritingLines extends CustomPainter {
  const _WritingLines(this.lineHeight);

  final double lineHeight;

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = DearTripColors.sky
          ..strokeWidth = .85;
    for (double y = lineHeight - 1; y < size.height; y += lineHeight) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_WritingLines oldDelegate) =>
      oldDelegate.lineHeight != lineHeight;
}
