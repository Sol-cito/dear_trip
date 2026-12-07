import 'package:dear_trip/core/theme/dear_trip_theme.dart';
import 'package:dear_trip/core/theme/travel_postage.dart';
import 'package:flutter/material.dart';

/// The abstract coastline is the welcome artwork for every destination.
class WelcomePostcard extends StatelessWidget {
  const WelcomePostcard({super.key});

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: 360 / 252,
        child: FittedBox(
          child: SizedBox(
            width: 360,
            height: 252,
            child: Stack(
              children: [
                const Positioned.fill(child: CustomPaint(painter: _Postcard())),
                Positioned(
                  right: 18,
                  top: 19,
                  child: Transform.rotate(
                    angle: .104,
                    child: const TravelPostage(width: 57),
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

class _Postcard extends CustomPainter {
  const _Postcard();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(180, 129);
    canvas.rotate(.045);
    const back = Rect.fromLTWH(-168, -103, 336, 207);
    canvas.drawRRect(
      RRect.fromRectAndRadius(back, const Radius.circular(7)),
      Paint()..color = const Color(0xFF99ADF5),
    );
    canvas.restore();

    canvas.translate(178, 123);
    canvas.rotate(-.039);
    canvas.translate(-170, -110);
    const card = Rect.fromLTWH(0, 0, 340, 220);
    final outline = RRect.fromRectAndRadius(card, const Radius.circular(7));
    canvas.drawShadow(
      Path()..addRRect(outline),
      const Color(0x481B3E85),
      4,
      false,
    );
    canvas.clipRRect(outline);
    canvas.drawRect(card, Paint()..color = DearTripColors.paper);
    final print = card.deflate(4);
    canvas.clipRRect(RRect.fromRectAndRadius(print, const Radius.circular(4)));
    canvas.drawRect(
      print,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFD7F4FF), Color(0xFFB2BEFF)],
        ).createShader(print),
    );

    // One oversize sun and three broad coastlines give the print its depth.
    canvas.drawCircle(
      const Offset(80, 35),
      69,
      Paint()..color = DearTripColors.tangerine,
    );
    final horizon =
        Path()
          ..moveTo(-12, 119)
          ..cubicTo(38, 74, 78, 75, 133, 92)
          ..cubicTo(191, 111, 223, 67, 267, 72)
          ..cubicTo(298, 77, 316, 86, 352, 77)
          ..lineTo(352, 224)
          ..lineTo(-12, 224)
          ..close();
    canvas.drawPath(horizon, Paint()..color = const Color(0xFF91B6FF));

    final swell =
        Path()
          ..moveTo(-12, 136)
          ..cubicTo(46, 81, 90, 87, 139, 119)
          ..cubicTo(183, 148, 222, 136, 269, 117)
          ..cubicTo(310, 101, 334, 104, 352, 105)
          ..lineTo(352, 224)
          ..lineTo(-12, 224)
          ..close();
    canvas.drawPath(swell, Paint()..color = DearTripColors.cobalt);

    final nearShore =
        Path()
          ..moveTo(-12, 204)
          ..cubicTo(36, 191, 65, 144, 99, 143)
          ..cubicTo(135, 141, 158, 195, 202, 193)
          ..cubicTo(243, 190, 282, 154, 309, 151)
          ..quadraticBezierTo(337, 145, 354, 148)
          ..lineTo(354, 227)
          ..lineTo(-12, 227)
          ..close();
    canvas.drawPath(nearShore, Paint()..color = DearTripColors.mint);

    // The long white route crosses the frame and loops back across the water.
    final route =
        Path()
          ..moveTo(-18, 163)
          ..cubicTo(31, 180, 82, 173, 105, 147)
          ..cubicTo(129, 120, 106, 114, 103, 132)
          ..cubicTo(98, 159, 171, 172, 212, 161)
          ..cubicTo(272, 146, 292, 110, 357, 124);
    canvas.drawPath(
      route,
      Paint()
        ..color = DearTripColors.paper
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round,
    );

    final postmark =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.45
          ..strokeCap = StrokeCap.round
          ..color = const Color(0xB3334782);
    for (final y in [30.0, 35.0, 40.0]) {
      canvas.drawPath(
        Path()
          ..moveTo(224, y)
          ..cubicTo(235, y - 7, 243, y + 5, 255, y)
          ..quadraticBezierTo(267, y - 6, 280, y + 1),
        postmark,
      );
    }
  }

  @override
  bool shouldRepaint(_Postcard oldDelegate) => false;
}
