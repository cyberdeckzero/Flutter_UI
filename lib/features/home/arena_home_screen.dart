import 'package:flutter/material.dart';

import '../../core/figma_scaler.dart';
import 'widgets/arena_canvas.dart';

class ArenaHomeScreen extends StatelessWidget {
  const ArenaHomeScreen({super.key});

  static const double _figmaWidth = 375;
  static const double _figmaHeight = 1746;

  @override
  Widget build(BuildContext context) {
    return const FigmaScaler(
      figmaWidth: _figmaWidth,
      figmaHeight: _figmaHeight,
      child: ArenaCanvas(),
    );
  }
}
