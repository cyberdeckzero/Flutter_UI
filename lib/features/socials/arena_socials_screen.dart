import 'package:flutter/material.dart';

import '../../core/figma_scaler.dart';
import 'widgets/socials_canvas.dart';

class ArenaSocialsScreen extends StatelessWidget {
  const ArenaSocialsScreen({super.key});

  static const double _figmaWidth = 375;
  static const double _figmaHeight = 857;

  @override
  Widget build(BuildContext context) {
    return const FigmaScaler(
      figmaWidth: _figmaWidth,
      figmaHeight: _figmaHeight,
      child: SocialsCanvas(),
    );
  }
}
