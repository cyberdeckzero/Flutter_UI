import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/arena_assets.dart';

class FactsArtwork extends StatelessWidget {
  const FactsArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 45,
          top: -12,
          width: 131.779,
          height: 131.779,
          child: Center(
            child: Transform.rotate(
              angle: 21.43 * math.pi / 180,
              child: ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: Image.asset(
                  SocialsAssets.factsTarget,
                  width: 101.66,
                  height: 101.66,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
