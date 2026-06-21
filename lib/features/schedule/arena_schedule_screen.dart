import 'package:flutter/material.dart';

import '../../core/figma_scaler.dart';
import 'widgets/schedule_canvas.dart';

class ArenaScheduleScreen extends StatelessWidget {
  const ArenaScheduleScreen({super.key});

  static const double _figmaWidth = 375;
  static const double _figmaHeight = 1202;

  @override
  Widget build(BuildContext context) {
    return const FigmaScaler(
      figmaWidth: _figmaWidth,
      figmaHeight: _figmaHeight,
      child: ScheduleCanvas(),
    );
  }
}
