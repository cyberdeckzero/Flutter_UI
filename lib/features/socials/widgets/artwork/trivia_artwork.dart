import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/arena_assets.dart';

class TriviaArtwork extends StatelessWidget {
  const TriviaArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 44,
          top: -48,
          width: 111,
          height: 111,
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Image.asset(SocialsAssets.questionMark3D, fit: BoxFit.fill),
          ),
        ),
        Positioned(
          left: 23,
          top: 7,
          width: 157,
          height: 157,
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Image.asset(SocialsAssets.triviaOverlay, fit: BoxFit.fill),
          ),
        ),
      ],
    );
  }
}
