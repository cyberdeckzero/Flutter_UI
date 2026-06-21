import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';
import '../widgets/feature_tile.dart';

class MiniPanelPainter extends CustomPainter {
  const MiniPanelPainter(this.variant);

  final FeatureVariant variant;

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..strokeWidth = 1;
    final blue = Paint()..color = ArenaColors.accentBlue;
    final purple = Paint()..color = ArenaColors.purple;
    final textBar = Paint()..color = Colors.white.withValues(alpha: 0.55);

    for (var i = 0; i < 4; i++) {
      final y = 8.0 + i * 12;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    switch (variant) {
      case FeatureVariant.schedule:
        canvas.drawCircle(const Offset(12, 20), 7, blue);
        canvas.drawRRect(
          RRect.fromLTRBR(28, 13, 74, 27, const Radius.circular(3)),
          textBar,
        );
        canvas.drawCircle(const Offset(12, 43), 7, purple);
        canvas.drawRRect(
          RRect.fromLTRBR(28, 36, 82, 50, const Radius.circular(3)),
          textBar,
        );
      case FeatureVariant.table:
        for (var i = 0; i < 5; i++) {
          final y = 8.0 + i * 10;
          canvas.drawCircle(Offset(8, y + 3), 2.6, i.isEven ? blue : purple);
          canvas.drawRRect(
            RRect.fromLTRBR(18, y, 86, y + 5, const Radius.circular(2)),
            textBar,
          );
        }
      case FeatureVariant.metrics:
        final stroke = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = ArenaColors.accentBlue;
        final path = Path()
          ..moveTo(size.width * 0.5, 8)
          ..lineTo(size.width - 12, size.height * 0.38)
          ..lineTo(size.width * 0.72, size.height - 10)
          ..lineTo(size.width * 0.28, size.height - 10)
          ..lineTo(12, size.height * 0.38)
          ..close();
        canvas.drawPath(path, stroke);
        canvas.drawCircle(
          Offset(size.width * 0.5, size.height * 0.52),
          15,
          purple..style = PaintingStyle.fill,
        );
      case FeatureVariant.leaderboard:
        for (var i = 0; i < 3; i++) {
          final y = 9.0 + i * 16;
          canvas.drawCircle(Offset(10, y + 5), 5, i == 0 ? blue : purple);
          canvas.drawRRect(
            RRect.fromLTRBR(24, y, 88, y + 10, const Radius.circular(3)),
            textBar,
          );
        }
    }
  }

  @override
  bool shouldRepaint(covariant MiniPanelPainter oldDelegate) =>
      oldDelegate.variant != variant;
}
