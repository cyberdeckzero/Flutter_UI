import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class MetricsPanelPainter extends CustomPainter {
  const MetricsPanelPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final textPaint = Paint()..color = const Color(0xFFCCCCCC);
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;
    final blueStroke = Paint()
      ..color = ArenaColors.accentBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final purpleStroke = Paint()
      ..color = ArenaColors.purple
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final fill = Paint()..color = ArenaColors.purple.withValues(alpha: 0.52);

    canvas.drawRRect(
      RRect.fromLTRBR(
        size.width * 0.26,
        8,
        size.width * 0.75,
        12,
        const Radius.circular(1),
      ),
      textPaint,
    );

    final center = Offset(size.width * 0.5, size.height * 0.58);
    for (final radius in [31.0, 23.0, 15.0]) {
      final path = Path();
      for (var i = 0; i < 6; i++) {
        final angle = -1.5708 + i * 1.0472;
        final point =
            center + Offset(math.cos(angle), math.sin(angle)) * radius;
        if (i == 0) {
          path.moveTo(point.dx, point.dy);
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      path.close();
      canvas.drawPath(path, gridPaint);
    }

    final bluePath = Path()
      ..moveTo(center.dx, center.dy - 30)
      ..lineTo(center.dx + 25, center.dy - 5)
      ..lineTo(center.dx + 10, center.dy + 25)
      ..lineTo(center.dx - 20, center.dy + 18)
      ..lineTo(center.dx - 28, center.dy - 8)
      ..close();
    final purplePath = Path()
      ..moveTo(center.dx, center.dy - 21)
      ..lineTo(center.dx + 17, center.dy - 2)
      ..lineTo(center.dx + 6, center.dy + 16)
      ..lineTo(center.dx - 14, center.dy + 12)
      ..lineTo(center.dx - 16, center.dy - 7)
      ..close();

    canvas.drawPath(bluePath, blueStroke);
    canvas.drawPath(purplePath, fill);
    canvas.drawPath(purplePath, purpleStroke);
  }

  @override
  bool shouldRepaint(covariant MetricsPanelPainter oldDelegate) => false;
}
