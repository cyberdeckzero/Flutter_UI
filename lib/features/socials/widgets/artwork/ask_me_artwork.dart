import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/arena_assets.dart';

class AskMeArtwork extends StatelessWidget {
  const AskMeArtwork({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 46,
          top: -13,
          width: 133,
          height: 133,
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Image.asset(
              SocialsAssets.askMeIllustration,
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
    );
  }
}
