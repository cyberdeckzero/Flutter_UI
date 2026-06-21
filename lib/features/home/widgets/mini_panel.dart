import 'package:flutter/material.dart';

import '../painters/mini_panel_painter.dart';
import 'feature_tile.dart';

class MiniPanel extends StatelessWidget {
  const MiniPanel({required this.variant, super.key});

  final FeatureVariant variant;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      height: variant == FeatureVariant.metrics ? 86 : 62,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0x99111115),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
          width: 0.5,
        ),
      ),
      child: CustomPaint(painter: MiniPanelPainter(variant)),
    );
  }
}
