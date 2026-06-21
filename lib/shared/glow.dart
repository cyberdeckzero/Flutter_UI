import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// A generic blurred gradient glow — configurable width, height, colors.
class Glow extends StatelessWidget {
  const Glow({
    required this.width,
    required this.height,
    required this.colors,
    super.key,
  });

  final double width;
  final double height;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 51, sigmaY: 51),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(513),
          gradient: LinearGradient(colors: colors),
        ),
      ),
    );
  }
}

/// A rotated, blurred ellipse glow used in hero sections (socials & schedule).
class HeroGlow extends StatelessWidget {
  const HeroGlow({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 62.25 * math.pi / 180,
      child: ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          width: 420,
          height: 321,
          decoration: BoxDecoration(
            color: const Color(0x1A130B3C),
            borderRadius: BorderRadius.circular(500),
          ),
        ),
      ),
    );
  }
}
