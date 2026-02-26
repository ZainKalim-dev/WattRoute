import 'package:flutter/material.dart';

class DottedLinePainter extends CustomPainter {
  final Color color;
  final double dotSize;   // har dot ki thickness/length
  final double spacing;   // dots ke beech ka gap

  DottedLinePainter({
    this.color = Colors.white,
    this.dotSize = 3.0,
    this.spacing = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.4)  // thoda light kar diya visibility ke liye
      ..strokeWidth = dotSize
      ..strokeCap = StrokeCap.round;    // rounded dots ke liye (nice look)

    double startY = 0.0;
    final centerX = size.width / 2;

    while (startY < size.height) {
      canvas.drawLine(
        Offset(centerX, startY),
        Offset(centerX, startY + dotSize),
        paint,
      );
      startY += dotSize + spacing;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}