import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';

class LeaderboardPanelPainter extends CustomPainter {
  const LeaderboardPanelPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final header = Paint()..color = Colors.white.withValues(alpha: 0.7);
    final blue = Paint()..color = ArenaColors.accentBlue;
    final purple = Paint()..color = ArenaColors.purple;
    final axis = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..strokeWidth = 0.5;
    final line = Paint()
      ..color = ArenaColors.accentBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    canvas.drawRRect(
      RRect.fromLTRBR(4, 6, size.width - 6, 13, const Radius.circular(1.8)),
      header,
    );
    for (var i = 0; i < 3; i++) {
      final y = 22.0 + i * 13;
      canvas.drawCircle(Offset(7, y), 4, i == 0 ? blue : purple);
      canvas.drawRRect(
        RRect.fromLTRBR(
          15,
          y - 3,
          size.width - 5,
          y + 3,
          const Radius.circular(1.5),
        ),
        header,
      );
    }

    final chartTop = size.height * 0.65;
    for (var i = 0; i < 3; i++) {
      canvas.drawLine(
        Offset(5, chartTop + i * 8),
        Offset(size.width - 4, chartTop + i * 8),
        axis,
      );
    }
    final path = Path()
      ..moveTo(5, chartTop + 16)
      ..lineTo(16, chartTop + 10)
      ..lineTo(26, chartTop + 13)
      ..lineTo(36, chartTop + 3)
      ..lineTo(46, chartTop + 8)
      ..lineTo(size.width - 5, chartTop);
    canvas.drawPath(path, line);
  }

  @override
  bool shouldRepaint(covariant LeaderboardPanelPainter oldDelegate) => false;
}
