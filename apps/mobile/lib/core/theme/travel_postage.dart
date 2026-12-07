import 'package:flutter/material.dart';

import 'dear_trip_theme.dart';

/// A decorative airmail stamp shared by stationery throughout the app.
class TravelPostage extends StatelessWidget {
  const TravelPostage({super.key, this.width = 76});

  final double width;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        height: width * .72,
        child: const CustomPaint(painter: _AirmailStamp()),
      ),
    );
  }
}

class _AirmailStamp extends CustomPainter {
  const _AirmailStamp();

  static final _paper = _cutPerforations();

  static Path _cutPerforations() {
    const paper = Rect.fromLTWH(1, 1, 98, 70);
    final holes = Path();
    void punch(double x, double y) =>
        holes.addOval(Rect.fromCircle(center: Offset(x, y), radius: 2.8));
    for (var i = 0; i < 8; i++) {
      final x = paper.left + paper.width * (i + .5) / 8;
      punch(x, paper.top);
      punch(x, paper.bottom);
    }
    for (var i = 0; i < 6; i++) {
      final y = paper.top + paper.height * (i + .5) / 6;
      punch(paper.left, y);
      punch(paper.right, y);
    }
    return Path.combine(
      PathOperation.difference,
      Path()..addRect(paper),
      holes,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100, size.height / 72);
    canvas.drawShadow(_paper, const Color(0x60203776), 1.5, false);
    canvas.drawPath(_paper, Paint()..color = DearTripColors.paper);
    const plate = Rect.fromLTWH(8, 8, 84, 56);
    canvas.drawRect(plate, Paint()..color = DearTripColors.cobalt);
    canvas.clipRect(plate);
    // The two sails of the paper plane read as one mark even at 35 dp.
    final upperWing =
        Path()
          ..moveTo(21, 34)
          ..lineTo(83, 14)
          ..lineTo(53, 38)
          ..lineTo(43, 49)
          ..close();
    final lowerWing =
        Path()
          ..moveTo(83, 14)
          ..lineTo(65, 57)
          ..lineTo(50, 43)
          ..close();
    final fold =
        Path()
          ..moveTo(43, 49)
          ..lineTo(53, 38)
          ..lineTo(83, 14)
          ..lineTo(50, 43)
          ..close();
    canvas.drawPath(upperWing, Paint()..color = DearTripColors.paper);
    canvas.drawPath(fold, Paint()..color = const Color(0xFF9CAFFF));
    canvas.drawPath(lowerWing, Paint()..color = DearTripColors.mint);
    final breeze =
        Paint()
          ..color = DearTripColors.sky
          ..strokeWidth = 1.5
          ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(13, 53), const Offset(30, 47), breeze);
    canvas.drawLine(const Offset(21, 57), const Offset(35, 52), breeze);
  }

  @override
  bool shouldRepaint(_AirmailStamp oldDelegate) => false;
}
