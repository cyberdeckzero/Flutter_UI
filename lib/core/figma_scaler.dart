import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'arena_colors.dart';

/// Shared wrapper that scales a fixed Figma canvas to fit a responsive width.
///
/// Usage:
/// ```dart
/// FigmaScaler(
///   figmaWidth: 375,
///   figmaHeight: 1746,
///   child: const MyCanvas(),
/// )
/// ```
class FigmaScaler extends StatelessWidget {
  const FigmaScaler({
    required this.figmaWidth,
    required this.figmaHeight,
    required this.child,
    super.key,
  });

  final double figmaWidth;
  final double figmaHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final contentWidth = math.min(constraints.maxWidth, figmaWidth);
        final scale = contentWidth / figmaWidth;

        return ColoredBox(
          color: ArenaColors.pageTail,
          child: SingleChildScrollView(
            child: Center(
              child: SizedBox(
                width: contentWidth,
                height: figmaHeight * scale,
                child: Transform.scale(
                  alignment: Alignment.topCenter,
                  scale: scale,
                  child: SizedBox(
                    width: figmaWidth,
                    height: figmaHeight,
                    child: child,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
