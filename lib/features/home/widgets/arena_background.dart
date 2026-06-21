import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../core/arena_colors.dart';
import '../../../shared/glow.dart';
import '../painters/star_glow_painter.dart';

class ArenaBackground extends StatelessWidget {
  const ArenaBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: ArenaColors.deepViolet),
      child: Stack(
        children: [
          Positioned(
            top: -90,
            right: -140,
            child: Transform.rotate(
              angle: 1.1,
              child: const Glow(
                width: 430,
                height: 330,
                colors: [Color(0x662D6DFF), Color(0x6652B4F5)],
              ),
            ),
          ),
          const Positioned(
            top: 139,
            left: -65.6,
            width: 256.65,
            height: 256.65,
            child: StarGlow(),
          ),
          const Positioned(
            top: 69.81,
            left: -4,
            child: Glow(
              width: 393.19,
              height: 437.33,
              colors: [Color(0x00235CF3), Color(0x00307CF1)],
            ),
          ),
        ],
      ),
    );
  }
}

class StarGlow extends StatelessWidget {
  const StarGlow({super.key});

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ui.ImageFilter.blur(sigmaX: 20.53, sigmaY: 20.53),
      child: CustomPaint(painter: const StarGlowPainter()),
    );
  }
}
