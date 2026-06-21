import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/arena_assets.dart';

class MetricsArtwork extends StatelessWidget {
  const MetricsArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 32,
          top: -11,
          width: 149,
          height: 142,
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 2.6, sigmaY: 2.6),
            child: Image.asset(SocialsAssets.glassCapsule, fit: BoxFit.fill),
          ),
        ),
      ],
    );
  }
}
