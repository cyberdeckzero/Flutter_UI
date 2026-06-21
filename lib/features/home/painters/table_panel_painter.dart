import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class TablePanelPainter extends CustomPainter {
  const TablePanelPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final dividerPaint = Paint()
      ..color = const Color(0xFF50537C)
      ..strokeWidth = 0.3;
    final muted = Paint()..color = Colors.white.withValues(alpha: 0.62);
    final blue = Paint()..color = ArenaColors.accentBlue;
    final purple = Paint()..color = ArenaColors.purple;

    canvas.drawLine(Offset.zero, Offset(size.width, 0), dividerPaint);
    for (var i = 0; i < 10; i++) {
      final y = 6.5 + i * 8.3;
      canvas.drawCircle(Offset(3, y), 1.55, i.isEven ? blue : purple);
      canvas.drawRRect(
        RRect.fromLTRBR(8, y - 1.8, 21, y + 1.8, const Radius.circular(1)),
        muted,
      );
      canvas.drawRRect(
        RRect.fromLTRBR(
          25,
          y - 1.8,
          size.width - 2,
          y + 1.8,
          const Radius.circular(1),
        ),
        muted,
      );
    }
  }

  @override
  bool shouldRepaint(covariant TablePanelPainter oldDelegate) => false;
}
