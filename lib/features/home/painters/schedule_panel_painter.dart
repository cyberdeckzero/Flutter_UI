import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class SchedulePanelPainter extends CustomPainter {
  const SchedulePanelPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.13)
      ..strokeWidth = 0.45;
    final labelPaint = Paint()..color = Colors.white.withValues(alpha: 0.78);
    final blue = Paint()..color = ArenaColors.accentBlue;
    final purple = Paint()..color = ArenaColors.purple;

    canvas.drawLine(Offset(0, 7), Offset(size.width, 7), gridPaint);
    canvas.drawLine(
      Offset(0, size.height * 0.52),
      Offset(size.width, size.height * 0.52),
      gridPaint,
    );

    for (final row in [size.height * 0.25, size.height * 0.67]) {
      canvas.drawRRect(
        RRect.fromLTRBR(2, row - 7, 20, row + 7, const Radius.circular(2)),
        labelPaint,
      );
      canvas.drawCircle(
        Offset(31, row),
        6,
        row < size.height * 0.5 ? blue : purple,
      );
      canvas.drawRRect(
        RRect.fromLTRBR(
          42,
          row - 5,
          size.width - 8,
          row + 5,
          const Radius.circular(2.5),
        ),
        labelPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant SchedulePanelPainter oldDelegate) => false;
}
