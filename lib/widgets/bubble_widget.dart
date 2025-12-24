import 'package:flutter/material.dart';
import 'dart:math' as math;

class BubblePainter extends CustomPainter {
  final double radius;
  final String text;
  final Color bubbleColor;
  final Color textColor;

  BubblePainter({
    required this.radius,
    required this.text,
    required this.bubbleColor,
    required this.textColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    Paint bubblePaint = Paint()..color = bubbleColor;
    Offset center = Offset(size.width - radius * math.sqrt2, radius);

    Path bubblePath = Path()
      ..moveTo(center.dx + radius, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        -math.pi / 4,
        math.pi / 2,
        false,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(bubblePath, bubblePaint);

    TextSpan span = TextSpan(
      style: TextStyle(color: textColor, fontSize: 16),
      text: text,
    );
    TextPainter tp = TextPainter(
      text: span,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(
      canvas,
      Offset(center.dx - (tp.width / 2), center.dy - (tp.height / 2)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class BubbleWidget extends StatelessWidget {
  final double radius;
  final String text;
  final Color bubbleColor;
  final Color textColor;

  const BubbleWidget({super.key, 
    required this.radius,
    required this.text,
    required this.bubbleColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(radius * math.sqrt2 + 100, radius * 2),
      painter: BubblePainter(
        radius: radius,
        text: text,
        bubbleColor: bubbleColor,
        textColor: textColor,
      ),
    );
  }
}