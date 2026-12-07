import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/core/theme/travel_postage.dart';
import 'package:flutter/material.dart';

/// The writing side of the card has the same stock for the address and letter.
class PostcardPaper extends StatelessWidget {
  const PostcardPaper({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: DearTripColors.paper,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: DearTripColors.line),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
      child: child,
    ),
  );
}

/// Keeps a generous writing width as the salutation and address scale up.
class StampedHeading extends StatelessWidget {
  const StampedHeading({required this.heading, super.key});

  final Widget heading;

  @override
  Widget build(BuildContext context) {
    const stamp = TravelPostage(width: 68);
    if (MediaQuery.textScalerOf(context).scale(20) >= 30) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Align(alignment: AlignmentDirectional.centerEnd, child: stamp),
          const SizedBox(height: 10),
          heading,
        ],
      );
    }
    return Row(
      children: [Expanded(child: heading), const SizedBox(width: 12), stamp],
    );
  }
}

class SealedEnvelopeArt extends StatelessWidget {
  const SealedEnvelopeArt({super.key});

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 1.8,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: const RepaintBoundary(
        child: CustomPaint(painter: _EnvelopePoster()),
      ),
    ),
  );
}

class _EnvelopePoster extends CustomPainter {
  const _EnvelopePoster();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 360, size.height / 200);
    final fill = Paint()..color = DearTripColors.sky;
    canvas.drawRect(const Rect.fromLTWH(0, 0, 360, 200), fill);

    // A single ribbon twists across the sky behind the envelope.
    final ribbon =
        Path()
          ..moveTo(-15, 83)
          ..cubicTo(62, 39, 96, 42, 170, 120)
          ..cubicTo(241, 195, 284, 173, 377, 101)
          ..lineTo(377, 157)
          ..cubicTo(291, 229, 226, 228, 145, 147)
          ..cubicTo(77, 78, 52, 71, -15, 116)
          ..close();
    canvas.drawPath(ribbon, fill..color = DearTripColors.cobalt);
    canvas.drawCircle(
      const Offset(320, 29),
      17,
      fill..color = DearTripColors.mint,
    );

    canvas.translate(176, 100);
    canvas.rotate(-.11);
    const paper = Rect.fromLTWH(-106, -62, 212, 124);
    final cut =
        Path()
          ..addRRect(RRect.fromRectAndRadius(paper, const Radius.circular(6)));
    final crease =
        Paint()
          ..color = DearTripColors.cobalt
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.35
          ..strokeJoin = StrokeJoin.round;
    canvas.save();
    canvas.clipPath(cut);
    canvas.drawPath(cut, fill..color = DearTripColors.wash);
    final pocket =
        Path()
          ..moveTo(-109, 65)
          ..lineTo(-4, -11)
          ..quadraticBezierTo(0, -14, 4, -11)
          ..lineTo(109, 65)
          ..close();
    canvas.drawPath(pocket, fill..color = DearTripColors.paper);
    canvas.drawPath(pocket, crease);
    final flap =
        Path()
          ..moveTo(-109, -63)
          ..lineTo(109, -63)
          ..lineTo(5, 10)
          ..quadraticBezierTo(0, 14, -5, 10)
          ..close();
    canvas.drawPath(flap, fill);
    canvas.drawPath(flap, crease);
    canvas.restore();
    canvas.drawPath(cut, crease);
    canvas.translate(0, 8);
    canvas.drawCircle(Offset.zero, 18, fill..color = DearTripColors.tangerine);
    final plane =
        Path()
          ..moveTo(-10, -1)
          ..lineTo(11, -7)
          ..lineTo(4, 10)
          ..lineTo(-1, 3)
          ..close();
    canvas.drawPath(plane, fill..color = DearTripColors.paper);
    canvas.drawLine(
      const Offset(-1, 3),
      const Offset(10, -6),
      Paint()
        ..color = DearTripColors.tangerine
        ..strokeWidth = 1.25,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_EnvelopePoster oldDelegate) => false;
}
